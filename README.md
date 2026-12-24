# Source for orbit-bluealsa

`orbit-bluealsa` is the Bluetooth audio service that Orbit 7.2 uses for aptX HD. It is a separate program from
Orbit itself.

It is built from BlueALSA 4.0.0 (MIT), libfreeaptx 0.1.1, SBC 1.5 and GLib 2.68.4 (LGPL-2.1-or-later), files from
the BlueZ 5.55 library (GPL-2.0-or-later), libffi (MIT) and zlib (zlib licence). Because it includes the BlueZ
files, **`orbit-bluealsa` as a whole is distributed under the GNU GPL, version 2 or later** (`GPL-2.0.txt`).
Orbit's own terms do not apply to it: you may use, modify and share it under the GPL.

The source archives are here, unmodified, with the licence texts. `build.sh` rebuilds the program from them (it
applies two small changes to GLib and SBC, shown in the script). `fetch.sh` downloads the same archives from the
Ubuntu mirrors and checks them. You need the MIPS compiler from the DISC app SDK.
