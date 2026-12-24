#!/bin/sh
# Build orbit-bluealsa: BlueALSA 4.0.0 with SBC, AAC, LDAC, aptX and aptX HD, with FiiO's SDK gcc.
# Everything is linked in statically except glibc and the DISC's own AAC and LDAC libraries
# (/usr/lib/libfdk-aac.so.2, libldacBT_enc.so.2, libldacBT_abr.so.2): those are used where they are,
# never copied or shipped. Only their headers are used here; empty stand-ins satisfy the linker.
# Usage: build.sh WORKDIR SDK_REPO     (run fetch.sh WORKDIR first)
# Host needs: meson ninja pkg-config gdbus-codegen; libisl.so.19 on LD_LIBRARY_PATH if the host is newer.
set -e
W=$(cd "$1" && pwd); SDK=$(cd "$2" && pwd)
S=$W/s; B=$W/build; P=$B/prefix; mkdir -p "$B" "$P/lib" "$P/include"
CC=$SDK/toolchain/bin/mips-linux-gnu-gcc
AR=$SDK/toolchain/bin/mips-linux-gnu-ar; RANLIB=$SDK/toolchain/bin/mips-linux-gnu-ranlib
STRIP=$SDK/toolchain/bin/mips-linux-gnu-strip
CF="-O2 -pipe -ffunction-sections -fdata-sections"
J=$(nproc)

[ -f "$P/lib/libz.a" ] || { cd "$S"/zlib-1.2.11*; CC=$CC AR=$AR RANLIB=$RANLIB CFLAGS="$CF" ./configure --static --prefix="$P" >/dev/null; make -s -j$J libz.a >/dev/null; make -s install >/dev/null; }
[ -f "$P/lib/libffi.a" ] || { cd "$S"/libffi-3.4.2; ./configure --host=mipsel-linux-gnu CC="$CC" AR="$AR" RANLIB="$RANLIB" CFLAGS="$CF" --prefix="$P" --libdir="$P/lib" --disable-shared --disable-docs >/dev/null; make -s -j$J >/dev/null; make -s install >/dev/null; }

export PKG_CONFIG_LIBDIR="$P/lib/pkgconfig" PKG_CONFIG_PATH=
cat > "$B/cross.ini" <<INI
[binaries]
c = '$CC'
ar = '$AR'
strip = '$STRIP'
pkgconfig = 'pkg-config'
[host_machine]
system = 'linux'
cpu_family = 'mips'
cpu = 'mips32r2'
endian = 'little'
[built-in options]
c_args = ['-O2', '-ffunction-sections', '-fdata-sections', '-I$P/include']
c_link_args = ['-L$P/lib']
INI
# the SDK has no C++ compiler; GLib only names C++ for its tests
sed -i "s/^project('glib', 'c', 'cpp',/project('glib', 'c',/" "$S"/glib-2.68.4/meson.build
sed -i "s/^cxx = meson.get_compiler('cpp')/cxx = cc/" "$S"/glib-2.68.4/meson.build
[ -f "$P/lib/libgio-2.0.a" ] || { rm -rf "$B/glib"; meson setup "$B/glib" "$S"/glib-2.68.4 --cross-file "$B/cross.ini" --prefix="$P" --libdir=lib \
    --default-library=static --buildtype=plain -Dinternal_pcre=true -Dlibmount=disabled -Dselinux=disabled -Dxattr=false \
    -Dnls=disabled -Dglib_debug=disabled -Dtests=false; ninja -C "$B/glib" >/dev/null; meson install -C "$B/glib" >/dev/null; }

lib() { # lib NAME DIR FILES...
    n=$1; d=$2; shift 2; mkdir -p "$B/o/$n"
    for f in "$@"; do $CC $CF -w -I"$d" -I"$d/.." -I"$P/include" -DVERSION='"5.55"' -D_GNU_SOURCE -c "$d/$f" -o "$B/o/$n/$(basename "$f" .c).o"; done
    rm -f "$P/lib/lib$n.a"; $AR rcs "$P/lib/lib$n.a" "$B/o/$n"/*.o
}
# sbc 1.5 calls an x86-only builtin on every CPU
sed -i 's/^\t__builtin_cpu_init();/#if defined(__x86_64__) || defined(__i386__)\n\t__builtin_cpu_init();\n#endif/' "$S"/sbc-1.5/sbc/sbc_primitives.c
( cd "$S"/sbc-1.5/sbc && lib sbc "$PWD" sbc.c sbc_primitives*.c )
mkdir -p "$P/include/sbc" "$P/include/bluetooth"
cp "$S"/sbc-1.5/sbc/sbc.h "$P/include/sbc/"
cp "$S"/bluez-5.55/lib/*.h "$P/include/bluetooth/"
lib bluetooth "$S"/bluez-5.55/lib bluetooth.c hci.c uuid.c sdp.c
lib freeaptx "$S"/libfreeaptx-0.1.1 freeaptx.c
cp "$S"/libfreeaptx-0.1.1/freeaptx.h "$P/include/openaptx.h"   # same API as libopenaptx

F=$(ls -d "$S"/fdk-aac-2.0.1); L=$(ls -d "$S"/libldac-2.0.2.3*)
mkdir -p "$P/include/fdk-aac"
cp "$F"/libAACenc/include/aacenc_lib.h "$F"/libAACdec/include/aacdecoder_lib.h "$F"/libSYS/include/FDK_audio.h \
   "$F"/libSYS/include/machine_type.h "$F"/libSYS/include/genericStds.h "$F"/libSYS/include/syslib_channelMapDescr.h "$P/include/fdk-aac/" 2>/dev/null || true
cp "$L"/inc/ldacBT.h "$L"/abr/inc/ldacBT_abr.h "$P/include/"

mkdir -p "$B/ba"
cat > "$B/ba/config.h" <<'H'
#define ENABLE_AAC 1
#define ENABLE_LDAC 1
#define ENABLE_APTX 1
#define ENABLE_APTX_HD 1
#define WITH_LIBOPENAPTX 1
#define PACKAGE_NAME "BlueALSA"
#define PACKAGE_VERSION "v4.0.0"
#define VERSION "v4.0.0"
H
src=$S/bluez-alsa-4.0.0/src
# D-Bus glue: generate when the tarball does not carry it
for x in bluealsa bluez; do
    [ -f "$src/$x-iface.c" ] || echo "note: missing $x-iface.c" >&2
done
GINC="-I$P/include/glib-2.0 -I$P/lib/glib-2.0/include -I$P/include/gio-unix-2.0"
objs=
for f in shared/a2dp-codecs shared/ffb shared/log shared/rt shared/nv a2dp a2dp-sbc a2dp-aac a2dp-ldac a2dp-aptx a2dp-aptx-hd codec-aptx at audio \
    ba-adapter ba-device ba-rfcomm ba-transport bluealsa-config bluealsa-dbus bluealsa-iface bluealsa-skeleton \
    bluez bluez-iface bluez-skeleton codec-sbc dbus hci hfp io rtp sco utils main; do
    o=$B/ba/$(basename $f).o
    $CC $CF -pthread -std=gnu11 -D_GNU_SOURCE -DHAVE_CONFIG_H -I"$B/ba" -I"$src" -I"$src/.." -I"$P/include" $GINC -c "$src/$f.c" -o "$o"
    objs="$objs $o"
done
# stand-ins for the DISC's libraries: the same names and the symbols used, nothing inside
stub() { # stub SONAME SYMBOL-PREFIX-REGEX
    "$SDK"/toolchain/bin/mips-linux-gnu-nm -u $objs | awk '{print $NF}' | grep -E "$2" | sort -u | sed 's/.*/void &(void) {}/' > "$B/ba/stub_$1.c"
    $CC -shared -fPIC -w -Wl,-soname,$1 "$B/ba/stub_$1.c" -o "$B/ba/$1"
}
stub libfdk-aac.so.2 '^aac'
stub libldacBT_enc.so.2 '^ldacBT_'
stub libldacBT_abr.so.2 '^ldac_ABR_'
$CC -pthread -no-pie -Wl,--gc-sections -Wl,--dynamic-linker=/lib/ld-linux-mipsn8.so.1 $objs -L"$P/lib" \
    -Wl,--start-group -lgio-2.0 -lgobject-2.0 -lgmodule-2.0 -lglib-2.0 -lffi -lz -lbluetooth -lsbc -lfreeaptx -Wl,--end-group \
    "$B/ba/libfdk-aac.so.2" "$B/ba/libldacBT_enc.so.2" "$B/ba/libldacBT_abr.so.2" \
    -lm -ldl -lresolv -lrt -o "$B/orbit-bluealsa.sym"
$STRIP -o "$B/orbit-bluealsa" "$B/orbit-bluealsa.sym"
ls -l "$B/orbit-bluealsa"
