#!/bin/sh
# Fetch the sources for orbit-bluealsa (official Ubuntu archive mirrors) and check them.
# Usage: fetch.sh WORKDIR
set -e
mkdir -p "$1/dl" "$1/s"; cd "$1/dl"
O=http://old-releases.ubuntu.com/ubuntu/pool; P=http://ports.ubuntu.com/pool
for u in $O/universe/b/bluez-alsa/bluez-alsa_4.0.0.orig.tar.xz $P/universe/libf/libfreeaptx/libfreeaptx_0.1.1.orig.tar.gz \
  $O/main/g/glib2.0/glib2.0_2.68.4.orig.tar.xz $O/main/s/sbc/sbc_1.5.orig.tar.gz $O/main/b/bluez/bluez_5.55.orig.tar.xz \
  $O/main/libf/libffi/libffi_3.4.2.orig.tar.gz $O/main/z/zlib/zlib_1.2.11.dfsg.orig.tar.gz \
  $O/multiverse/f/fdk-aac/fdk-aac_2.0.1.orig.tar.gz $O/universe/libl/libldac/libldac_2.0.2.3+git20200429+ed310a0.orig.tar.xz; do
    [ -f "${u##*/}" ] || curl -sSf -O "$u"
done
sha256sum -c <<'SUMS'
19a7642e44c80bf988b688d8ab2e45070fdbce4f030e95b891755b3c685f7905  bluez-alsa_4.0.0.orig.tar.xz
c0d32242f85431d392ac522ae93f86713a9e9ef01a2b96bc875f219ee240768f  libfreeaptx_0.1.1.orig.tar.gz
62fd061d08a75492617e625a73e2c05e259f831acbb8e1f8b9c81f23f7993a3b  glib2.0_2.68.4.orig.tar.xz
51d4e385237e9d4780c7b20e660e30fb6a7a6d75ca069f1ed630fa6105232aba  sbc_1.5.orig.tar.gz
8863717113c4897e2ad3271fc808ea245319e6fd95eed2e934fae8e0894e9b88  bluez_5.55.orig.tar.xz
540fb721619a6aba3bdeef7d940d8e9e0e6d2c193595bc243241b77ff9e93620  libffi_3.4.2.orig.tar.gz
a4142815d8d52d0e798212a5adea54ecf42bcd4eec8092b37a8cb615ace91dc6  fdk-aac_2.0.1.orig.tar.gz
c74b49b80878beee77bfc6a7e24d718e7bee6a6ce68dbf863566ebd969fdc2d0  libldac_2.0.2.3+git20200429+ed310a0.orig.tar.xz
SUMS
for f in *.tar.*; do tar xf "$f" -C ../s; done
