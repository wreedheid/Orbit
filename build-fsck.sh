#!/bin/sh
# Build fsck.fat (card repair) from dosfstools 4.2, unchanged, with FiiO's SDK gcc.
# Usage: build-fsck.sh WORKDIR SDK_REPO
# libisl.so.19 must be on LD_LIBRARY_PATH if the host is newer.
set -e
src=$(cd "$(dirname "$0")" && pwd)/dosfstools-4.2.tar.gz
mkdir -p "$1"; W=$(cd "$1" && pwd); SDK=$(cd "$2" && pwd)
tar xzf "$src" -C "$W"
cd "$W/dosfstools-4.2"
CC=$SDK/toolchain/bin/mips-linux-gnu-gcc
./configure --host=mips-linux-gnu CC="$CC" CFLAGS="-Os -D_FILE_OFFSET_BITS=64" >/dev/null
make >/dev/null
"$SDK"/toolchain/bin/mips-linux-gnu-strip -o "$W/fsck.fat" src/fsck.fat
