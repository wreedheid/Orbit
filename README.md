# Source for orbit-bluealsa

`orbit-bluealsa` is the Bluetooth audio service that Orbit 7.3 uses for SBC, AAC, LDAC, aptX and aptX HD. It is a separate program from
Orbit itself.

It is built from BlueALSA 4.0.0 (MIT), libfreeaptx 0.1.1, SBC 1.5 and GLib 2.68.4 (LGPL-2.1-or-later), files from
the BlueZ 5.55 library (GPL-2.0-or-later), libffi (MIT) and zlib (zlib licence). Because it includes the BlueZ
files, **`orbit-bluealsa` as a whole is distributed under the GNU GPL, version 2 or later** (`GPL-2.0.txt`).
Orbit's own terms do not apply to it: you may use, modify and share it under the GPL.

The source archives are here, unmodified, with the licence texts. `build.sh` rebuilds the program from them (it
applies two small changes to GLib and SBC, shown in the script). `fetch.sh` downloads the same archives from the
Ubuntu mirrors and checks them. You need the MIPS compiler from the DISC app SDK.

For AAC and LDAC the program loads, at run time, libraries that are part of the DISC's own firmware:
`libfdk-aac.so.2` (Fraunhofer FDK AAC Codec Library licence) and `libldacBT_enc.so.2` / `libldacBT_abr.so.2`
(LDAC, Apache 2.0, Sony). They are not included here or in Orbit's download. To build, only their public headers are
needed: `fetch.sh` downloads fdk-aac 2.0.1 and libldac 2.0.2.3 from the Ubuntu archive, and `build.sh` makes empty
stand-in libraries with the same names for the linker.

# Source for fsck.fat

`fsck.fat` is the card repair program that Orbit uses from 7.46. It is a separate program, taken unchanged from
dosfstools 4.2 (https://github.com/dosfstools/dosfstools), licensed under the **GNU GPL, version 3 or later**
(`GPL-3.0.txt`). Orbit's own terms do not apply to it. The source is `dosfstools-4.2.tar.gz`, and `build-fsck.sh`
builds it with the MIPS compiler from the DISC app SDK.
