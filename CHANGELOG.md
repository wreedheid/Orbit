# Changelog

## 6.8 - 23 Dec 2026

- New setting Display > Pop-up style: Comet (default) or Horizon. It changes the toast messages and every
  update screen. Comet bends the text along the bottom rim with a small comet running round it; Horizon
  lifts a dome from the bottom edge with the text in it.
- The update screen shows the real download percentage (rim arc or rising planet), then Installing, then
  Exit Orbit / Later.
- Battery: Battery saver (brightness at most 30 %, dim before the screen goes off, screen off within 30 s,
  radios off after 5 idle minutes, 20 fps on battery); Dim before screen off; Lower frame rate on battery
  (20 fps instead of 30, every animation still plays); shorter Screen off times (10 and 15 seconds);
  Idle power off now also 5 and 15 minutes. All of them are on the setup page too.
- The setup page's Connect panel is now round like the DISC's Allow screen, with the same five stars, and its
  ring turns green when the DISC has allowed it. It has a Cancel button.
- Holding the power key: every power-key event is written to orbit.log (value, code, time held), a release
  after 1.5 s also powers off, and the power-off step falls back to the kernel call if the poweroff program fails.
- The download now has a correct README (it names libdisc_hw.so.1, which has to be added from the DISC),
  THIRD-PARTY-NOTICES.md, and FreeType, Montserrat, Font Awesome and the Mozilla CA list in Credits.

## 6.7.6 - 23 Dec 2026

- Only the version number changed. This version exists to test the update from 6.7.5
  (Settings > About Orbit > Check for updates).

## 6.7.5 - 23 Dec 2026

- Updates are now plain files on GitHub (the "updates" branch of wreedheid/Orbit); signing is gone,
  and so is update.pub. The connection to GitHub must have a fully valid certificate, the file
  must match the size and SHA-256 in the list, and only a newer version is offered.
  With "Automatic update check" on, Orbit looks at every start as soon as Wi-Fi is up, then hourly.
  With it off, use Settings > About Orbit > Check for updates. Nothing installs until you press Install.
  The rollback starter from 6.7.3 stays. The first 6.7.5 install is copied to the card by hand.
- Artists: the A-Z letters now sit on an arch along the bottom, so touching "A" no longer starts the
  pull-down from the top. Letters grow around your finger and the chosen letter shows in a bubble.
  Albums, Songs and Genres keep the side strip.
- News: the rim ring is no longer cut by the fades at the top and bottom of the text.
- Deep sleep is switched off and hidden, together with the two suspend tests. Suspending made the
  DISC restart itself. "Radios off when idle" (Settings > Power, default Off) now works on its own:
  after the chosen minutes with the screen off and nothing playing, Wi-Fi and Bluetooth switch off
  and come back when the screen turns on.
- USB DAC screen: switching to the Horizon look showed "--" as the sample rate. Fixed.
- Two on-screen mentions of a speaker brand are now neutral.
- Not in this version: aptX HD, starting straight into Orbit at power-on.

## 6.7.4 - 23 Dec 2026

- Only the version number changed. This version exists to test the update over GitHub
  (Settings > About Orbit > Check for updates, from 6.7.3).

## 6.7.3 - 23 Dec 2026

- Updates from GitHub. Settings > About Orbit > Check for updates (and "Automatic update check",
  on by default: it looks when Wi-Fi connects, then hourly, and never switches Wi-Fi on itself).
  Nothing installs by itself. A new version is downloaded only when you press Install; the file's
  size, SHA-256 and a signature are checked first, and the battery must be at 30 % or more.
  The signature key (update.pub) is copied once into the apps/orbit folder; Orbit remembers it
  after the first good check. The first 6.7.3 install has to be copied to the card by hand.
- A small starter file ("orbit") now starts the real program ("orbit-app"). If a new version
  fails to start twice in a row, the previous version is put back by itself (backup folder).
- Setup page: press Connect on the page and Allow on the DISC (Deny is there too). Both show the
  same five stars, so you can see the right computer is asking. The unlock animation ends with the
  rim ring glowing green. Three denials close setup.
- Setup page over HTTPS with the DISC's own certificate. Open the page once over http, download
  the certificate, double-click it, set Always Trust in Keychain Access, then use the https address.
  Needed once per Mac.
- Radio tab: search stations by keyword (only streams Orbit can play) and add them with one tap.
- Last.fm tab: enter your Last.fm API key and secret, approve Orbit on Last.fm's own site,
  see the connected status, disconnect. No Last.fm password is typed into Orbit, and the secret
  is never shown again or written to the logs.
- Holding the power key for 1.5 s now switches the DISC off instead of leaving Orbit. If Orbit
  itself freezes, holding power for 6 s forces a power-off.
- The "A page at ... wants in" text no longer overlaps the button on the DISC.
- Setup page polish: tabs in a tidy grid, aligned labels and swatches, clearer pie wedge heading.
- Not in this version: aptX HD, starting straight into Orbit at power-on, the News black block.

## 6.7.2 - 23 Dec 2026

- USB DAC screen redone, two looks (tap the big sample rate to switch; the choice is
  remembered): "Orbit" (fine tick arcs for L and R hug the round edge, a glowing
  dot holds each peak) and "Horizon" (two long tick bars across the middle). Both
  show: L and R level with a steady fall-back (about 33 dB per second, the peak
  dot waits 1.2 s), the sample rate, the bit depth really used, the bitrate
  (rate x bits x 2), the signal path computer > DISC > DAC (each dot lights when
  that link is up), the DAC filter and the buffer with a health dot (green, amber
  for 10 s after a dropout, red on an output problem), battery and charging. The
  old second page, the volume line and the Screen off button are gone: tap the
  bottom line to switch the screen off (a key wakes it).
- Clip warning: a peak at full scale turns the top ticks and the held peak red
  for 2 s and the top line says "CLIP L", "CLIP R" or "CLIP L R". In the first
  Horizon mock-up the word CLIP sat on top of the big digits; now it takes the
  place of the battery in the top line, so nothing overlaps.
- News reader (Smooth mode): the text follows the circle. Every line is wrapped
  once at 300 px and centred; while you scroll, a line near the top or bottom
  steps down in font size (down to 8) so it fits the width of the circle at its
  height. Words never jump between lines. The font cache grew from 40 to 80 sizes
  for this. Fixed pages are unchanged.
- Setup from computer: a ring on the rim fills over the 10 minutes the page stays
  open, with the code and "closes in 9:42" inside. When it closes (time out or
  Close on the page) the screen says "Connection closed".
- Easier setup page: no code any more. On the page press Go, then press the Go
  button that appears on the DISC (it names the computer's address). Only that
  press on the DISC logs the page in; a second page that asks meanwhile is refused;
  a Go that is not answered within 60 s lapses. The old 6-digit login is switched
  off. "Setup page" is now a wedge of the Settings pie (it replaced "Sound", which
  stays under More) and an option in the pie editor. New setting "Setup page
  always reachable" (Settings > USB & computer, and on the page): the page opens by
  itself when Wi-Fi is up and does not close after 10 minutes; Go is still needed.
- Menu builder on the setup page (new tab "Menus"): arrange the Home list and the
  Settings sections yourself. Drag a setting from the list into a section (or use
  + and the arrows), rename sections, add a sub-section inside a section (one level),
  remove what you do not want. Save writes menu.cfg on the card; until you save, the
  built-in layout stays. "Reset on the DISC" removes it again. Unknown or empty
  entries are dropped, at most 12 sections with 24 rows each, Settings always stays
  on the Home list. The pie menus keep their own tab (wedges and the built-in
  sub-pies); custom sub-menus inside a pie are not part of this.
- Left out on request: the GitHub updater and update checks (waiting for the
  account), the upload script and aptX HD. The new default menu structure is
  yours to arrange with the builder.
- Not built: the News "black block" (no screenshot reached me).

## 6.7.1 - 23 Dec 2026

- AirPlay 2 stream for a Mac. If the Mac refuses the classic ANNOUNCE inside the
  encrypted channel, Orbit now does the AirPlay 2 setup: a binary-plist SETUP
  for the session (timing port), a second SETUP for one realtime audio stream
  (ALAC, 352 frames, type 96, a random 32-byte key), then RECORD. Every RTP
  packet is sealed with ChaCha20-Poly1305 (header, cipher, 16-byte tag, 8-byte
  nonce) and the retransmits are sealed the same way. If the Mac does take the
  classic ANNOUNCE, nothing changes. Written from what the open AirPlay 2
  sender implementations describe, tested only against my own mock receiver
  (1787 sealed packets read back, 0 bad, resends included). NOT known: whether a
  real Mac accepts these fields, the NTP timing choice (a Mac may want PTP), or
  plays sound. The log shows each answer ("AirPlay 2 session ok / stream ok").
- Real Mac result from the 6.7 log: a Mac (AirTunes 1015.8.1, sf 0x204)
  answered 403 to the transient pair-setup AND to pair-pin-start, before any
  pairing message was read. That looks like an access rule on the Mac (the
  AirPlay Receiver setting), not a pairing error. 6.7.1 now asks the Mac
  GET /info and OPTIONS after such a refusal and logs the answers, and shows
  "The Mac refused: set AirPlay Receiver to Anyone on the same network".
  The screenshot the tester sent confirms the cause: the Mac was set to "Current user"
  (only devices signed in with the same Apple Account) with "Ask for password"
  on. Orbit is not signed in, so the Mac refuses it. Set "Allow AirPlay for" to
  "Anyone on the same network". With a password on, the PIN keypad now takes
  any text ("PIN or password") and passes it to the pairing as the code; whether
  a Mac accepts that for its password is NOT known (not tested on a real Mac).
- When a Mac refuses pairing (403), a help page opens on the Output screen:
  System Settings > General > AirDrop & Handoff > AirPlay Receiver, allow
  AirPlay for "Anyone on the same network", password off or typed in Orbit.
- The Mac's prompts showed the sender as '' (empty). Orbit now sends
  "X-Apple-Client-Name: Orbit" with every request and "Orbit" as the name in the
  AirPlay 2 SETUP. The header is a GUESS (where the Mac reads the name from is
  not documented anywhere I could verify); the next Mac prompt will show.
- Drawing log: the 5-minute "draw by screen" line now lists a screen with its pie
  open as "<screen>+pie" and, per screen, the average number of invalidated
  areas and the share of the page they cover per drawing pass.

## 6.7 - 23 Dec 2026

- EQ editor (Settings > Sound > EQ editor, or the EQ pie): a round dial. The
  frequency runs round the rim (20 Hz to 20 kHz), the gain is the distance from
  the middle, up to 10 bands. Drag a dot, tap the ring to pick a band, tap the
  middle for the band card (type Low/Peak/High, frequency, gain, Q with - and +),
  volume keys nudge the gain. Pie: Add band, Remove band, Compare (EQ off/on),
  Save as. Edits are heard live without clicks (tools/dsp_edit_test: no step
  larger than normal audio). The preamp follows the biggest boost
  automatically. Own presets live in eq.txt; the first edit of a built-in
  preset makes your own copy. Hand-written comments in eq.txt are replaced by
  the standard header when Orbit saves it.
- AirPlay to a Mac (AirPlay Receiver): Orbit now pairs the way macOS expects
  (HomeKit-style: SRP, Ed25519, ChaCha20-Poly1305). It first tries transient
  pairing (no PIN); if the Mac asks for a PIN the keypad opens ("PIN from the
  Mac"), the pairing key is saved on the DISC (ap2.keys, owner-only, never
  logged) and later connections only verify. All RTSP then runs in the
  encrypted channel. Tested against the pair_ap reference server and a mock
  receiver. NOT known: whether a real Mac accepts it and plays sound; the stream
  itself is still classic RTP/ALAC. Logs show every answer the Mac gives.
- Optimisations (3 reviewers, majority vote; gains are estimates, not
  measured on the DISC): tile dirty grid, ring invalidation cap, one shared
  66 ms beat, effects frozen under the pie/volume overlay, no string building
  when nothing changed, cover thread priority, fonts created during the
  splash, event loop clamp 5-30 ms, power.log every 5 min with screen off,
  Wi-Fi stop async, resampler scratch buffer static and no multiply at unity
  gain, shipped CA bundle only (system bundles only if it fails), -O3 for dsp,
  resample and fbdev, fsync instead of sync, bold glyph cache (fixes the slow
  bold text). Rejected: shadow page, and 10 others (see notes).
- Logging: logs/sleep.log journal for deep sleep (suspend, return, slept
  seconds, battery before/after, drain per hour, woke by key/other);
  sleep.state detects an unclean suspend at next start and adds the relevant
  dmesg lines; "power:" lines in orbit.log for screen on/off, radios cut/back,
  idle power off, charger plug/unplug and each battery % step with Wi-Fi/BT
  state; power.log gained capacity, plugged and boot-seconds columns.
- Credits: Monocypher (BSD-2/CC0) and pair_ap (MIT, reference only).
- Boot into Orbit and online updates are 6.8.

Release notes from before 6.7 are not listed.
