# Orbit
Orbit Player for the Snowsky Disc

A music player for the FiiO SNOWSKY DISC that plays the files on your TF card.
**Unofficial. Not affiliated with or endorsed by FiiO. Install and use it at your own risk:**
there is no warranty, and the author accepts no liability if your DISC, TF card, files,
speakers or hearing are damaged. See [Terms](#terms).

![Orbit on the SNOWSKY DISC: Now Playing, cover flow, album magazine, equaliser, settings and the charging screen on one ring](orbit-hero.png)

The screens come from the desktop simulator, with a sample library and generated covers.

**Jump to:** [Download](#download) · [Features](#features) · [Controls](#controls) · [Relay](#relay) · [Nimbus](#nimbus) · [Install](#install) · [Privacy](#going-online)

## Features

### Your library

![The home menu and the A-Z dial](pictures/strip-library.png)

- Plays the files on your TF card. It picks up FLAC, MP3, WAV, AAC and M4A, ALAC, Ogg, Opus, APE, WavPack,
  AIFF, DSD and WMA files. Decoding is done by the DISC's own library, and not every format has been tried.
- Browse by Artists, Albums, Genres, Favorites, Playlists or Folders.
- A-Z dial for long artist lists: slide along the bottom and let go.
- The first start reads the whole card. Later starts are quick, and new music is found in the background.

### Covers

![Cover flow and the album magazine](pictures/strip-covers.png)

- **Cover flow:** flick through your albums. Show covers in CD jewel cases, as plain squares, as files or as
  MiniDiscs, turned away at the sides. MiniDisc also shows on Now Playing, with the disc turning. Buttons jump to the
  start and the end.
- **Album roulette:** the first card of the cover flow. The covers flip past and the album they land on plays.
- **Choose a cover:** hold an album > Cover, and pick the picture from the file, the folder or online.
- Missing covers can be fetched online. Covers are prepared in the background and kept on the card.
- **Album magazine:** a page for the record with round buttons for the story, the artist, the tracks and the facts. Hold the cover on
  Now Playing to get those buttons there, and hold again to go back.

### Now Playing

![Now Playing and the equaliser](pictures/strip-sound.png)

- Cover, title and artist, with shuffle, repeat, favourite and the track list one tap away.
- The format of the song is shown at the top. A green dot next to it means it reaches the output bit-perfect.
- The rim shows the progress. To seek, swipe down from the top and pick Seek in the round menu, or hold previous or next. Tap the top
  of the screen for details about the sound.
- A soft mist in your accent colour behind it, which you can switch off.
- Square cover or a spinning round record, and two looks for a paused song.
- Queue songs to play next, shuffle, repeat one or all, and a sleep timer that pauses or powers off.
- Gapless playback, optional crossfade, and ReplayGain per track or per album.
- Songs without ReplayGain tags can be measured while charging, so they play at an even volume.
- A short animation when an album ends.

### Sound
- Five-slider equaliser with presets (Flat, Bass boost, Warm, Analytical, Bright, Vocal, V-shape, Harman-ish,
  Late night).
- A parametric equaliser on the setup page: up to 10 bands with frequency, gain and Q, saved as your own presets.
- Crossfeed for headphones, Space (Off, Room, Wide) and loudness that follows the volume.
- The sound settings are matched in volume, so switching them does not jump in level.
- DAC filter choice, low or high gain, and DAC power saving.
- Volume limit, and a remembered volume for each output.

### Headphones and speakers
- Bluetooth: scan and tap to pair. Battery level of the headphones, and song info on car and speaker screens,
  where the device supports it.
- Choice of Bluetooth quality, and an optional switch that adds aptX HD and aptX next to LDAC, AAC and SBC.
- Send music to a network speaker with AirPlay, Chromecast or UPnP.
- USB DAC, Storage and Web setup open on a double tap, so a stray touch does not start them.
- **USB DAC:** use the DISC as your computer's sound card. It follows the computer's sample rate.
- **USB storage:** open the card on your computer without taking it out. Orbit first puts a zip of its logs
  on the card, with passwords blanked. After you eject it and tap Done, Orbit opens again.

### Radio and news
- Built-in stations: KINK and its Distortion, 80s and 90s channels, Cream, Poolsuite FM, Radio Paradise
  (also in FLAC), FIP, Groove Salad and Space Station Soma.
- Search for more stations on the setup page, or add your own in a text file.
- **News:** today's stories in English from Kagi News, in the sections you pick. Read while the music plays. Stories are kept on
  the card, so News opens at once, also without Wi-Fi.

### From your computer
Double tap **Web setup** on the DISC, and visit the address it shows.
- Change the settings of the DISC from a bigger screen.
- Play the music on the DISC in your browser.
- Make and edit playlists, and search and save radio stations.
- Shape the sound with the parametric equaliser.
- Rearrange the menus by drag and drop: move, hide and rename entries.
- Download the logs, or upload an update.
- A tab each for Relay and Nimbus, when installed: brightness, screen-off, startup animation and uninstall.

![The setup page in a computer browser, with sample values](pictures/webconfig.jpg)

### Screen, power and looks

![Settings cards and the charging screen](pictures/strip-screen.png)

- Accent colours: White, Amber, Teal, Pink, Lime, Blue and Aurora. The launcher icon follows.
- Follow the sun: full brightness by day, dimming through dusk at night.
- Screen-off time, dim before the screen goes off, and double tap to wake it for a while afterwards.
- While charging: a charging screen, and after a minute a desk clock that dims at night.
- Battery percentage on Home, Now Playing and the pie menu, with a bolt while charging. Off the charger a dot
  goes from green to red as the battery drains.
- The Home list stops at both ends. Settings > Screen > Look > Home screen loops makes it go round.
- Battery saver, a lower frame rate on battery, Wi-Fi and Bluetooth off after five minutes of dark screen when idle,
  and power off when idle.
- Start and exit with a plain fade and short sounds. The animations can be switched on in Settings > Look.

## Controls

| Do this | And |
| --- | --- |
| Drag up and down, tap a row | Browse and open |
| Drag along the right edge of a list | Fly through a long list |
| Swipe in from the left edge | Go back |
| Swipe in from the right edge | Now Playing |
| Swipe down from the top | Round menu: actions for the screen you are on (such as Seek), power off, exit |
| Hold an album | Cover, magazine or add to playlist |
| Play key: once, twice, three times | Play or pause, next, previous |
| Volume keys | Volume, press or hold |
| Power key | Screen on and off, as the DISC normally does |
| Power in the round menu: tap 3 times | Exit Orbit |
| Power in the round menu: tap 6 times | Power off |

Settings are cards you flick through: Sound, Updates, Connect, Screen, Music & news and System. Longer lists end in a Go to top button, and
System > Beta holds experiments, starting with a short sleep test.

## Download

**[Download Orbit 7.40](https://raw.githubusercontent.com/wreedheid/Orbit/updates/orbit-7.40.zip)**

Orbit uses FiiO's hardware library `libdisc_hw.so.1`, which is not in the download. The
[DISC app SDK documentation](https://github.com/GoldMinerFangFish/snowsky_disc_third_party_application/blob/main/docs/disc_hardware_sdk.en.md)
says the DISC firmware already installs it, so the download should work as it is.
This has not been tried on a new DISC.

![The three apps: Orbit for your music, Relay to send it to a speaker, Nimbus for the weather](orbit-apps.png)

## Relay

A separate, small app that shows your albums and plays them on an AirPlay, Cast or UPnP speaker.

- Swipe through your covers, tap Connect and pick a speaker. A-Z dial for jumping through the albums.
- A player with track list, volume screen and progress round the rim.
- The same cover styles as Orbit (jewel case, square, file, MiniDisc): swipe down, **Display**, **Cover style**.
- **Even volume** sends the music over AirPlay with ReplayGain applied. Hold the speaker's name for
  **full quality**, where a UPnP or Cast speaker fetches your file itself.
- It never turns a speaker up by itself: on connecting it lowers a loud speaker to 25.
- Shows the same covers as Orbit and uses the Wi-Fi networks Orbit saved.
- It does not play on the DISC's own headphone output.

**Get it:** in Orbit, Settings > Updates > **Install Relay**. Then open the File browser, go to `apps/relay` and tap
`app.json` once. By hand: [download Relay 1.29](https://raw.githubusercontent.com/wreedheid/Orbit/updates/relay-1.29.zip),
copy `apps/relay` to the TF card, and add FiiO's `libdisc_hw.so.1` to that folder yourself.

The same [terms](#terms) as for Orbit apply. Third-party notices are inside the download.

## Nimbus

A separate, small weather app made for the round screen. No account or key needed.

- **Rain and snow ring:** the next 2 hours round the rim, with an answer in the middle such as "Rain at 16:00".
  Drag round the rim to look ahead.
- Moving weather behind it: rain, snow, clouds, fog, sun or stars.
- More pages: next 12 hours, 5 days, sun strength, air quality, sun and moon, and whether tonight is good for stargazing.
- Official weather warnings in Europe.
- Several places, and it can pick the place that belongs to the Wi-Fi network you are on.
- Keeps the last forecast, so it still shows something without a connection.
- Forecasts from Open-Meteo (KNMI's model in and around the Netherlands), with MET Norway as back-up.

**Get it:** in Orbit, Settings > Updates > **Install Nimbus**. Then open the File browser, go to `apps/nimbus` and tap
`app.json` once. By hand: [download Nimbus 1.16](https://raw.githubusercontent.com/wreedheid/Orbit/updates/nimbus-1.16.zip),
copy `apps/nimbus` to the TF card, and add FiiO's `libdisc_hw.so.1` to that folder yourself.

To get the weather, Nimbus sends the position of the place you pick (Amsterdam until you pick one) to
[Open-Meteo](https://open-meteo.com), sends it to [MET Norway](https://api.met.no) when Open-Meteo does not answer, asks MeteoAlarm for
warnings, and sends the names you search for to Open-Meteo. If you say yes to **Near you** (off until then), it also sends the addresses
of nearby Wi-Fi routers, their signal strength, and your internet address to [beaconDB](https://beacondb.net) to estimate where you are;
the result is rounded to about a kilometre. Forecasts can be wrong or late: check your national weather service
before relying on them.

The same [terms](#terms) as for Orbit apply. Data credits and third-party notices are inside the download.

## What you need

- A SNOWSKY DISC with firmware 2.73 or later
- A TF card with your music

## Install

1. Unzip the download. (Safari may already have done this.)
2. Copy the folder `apps/orbit` to the TF card, so that it sits at `apps/orbit/`.
   If that folder already exists, copy the files **into** it. Do not replace the folder:
   on a Mac, replacing it in Finder deletes your settings, library and stations.
3. Eject the card and put it in the DISC.
4. On the DISC, open the File browser, go to `apps/orbit` and tap `app.json`.
5. Orbit now appears in the app launcher.

If Orbit does not start, copy `libdisc_hw.so.1` from the `lib` folder of the
[DISC app SDK](https://github.com/GoldMinerFangFish/snowsky_disc_third_party_application)
into `apps/orbit/` and try again.

The first start reads the whole card, so it takes longer than later starts.

## Updates

From version 6.7.5, Orbit can update itself over Wi-Fi.

- Automatic update check is on by default. Orbit looks at every start, once Wi-Fi is up,
  and then every hour. It does not switch Wi-Fi on by itself.
- To check by hand: Settings > Updates > Check for updates.
- Settings > Updates > **Update all** updates the installed apps (Relay, Nimbus) and then Orbit in one go.
- Settings > Updates > **Services** shows which online services Orbit uses are up or down. Opening that page
  contacts each of them once, so each sees your public IP address.
- Nothing is installed until you press **Install**. The battery must be at 30 % or more.
- Updates from 7.33 on download only the files that changed. The full zip is still there for installing by hand.
- The download must come over a verified connection and match the listed size and checksum.
  Updates are not signed, so you are trusting this GitHub account.
- If a new version fails to start twice in a row, the previous one is put back.

Version 6.7.3 or older: copy the new version to the card by hand, as under Install.

## Setup from a computer

1. On the DISC: open Settings and double tap **Web setup** under the cards.
2. On a computer on the same Wi-Fi, open the address the DISC shows.
3. Press **Connect** on the page, check that both show the same five stars,
   then press **Allow** on the DISC.

While setup is open you can also try `http://disc.local`. It does not work on every computer, so the
address on the DISC is the fallback.

The page can change settings, search radio stations and manage playlists, and its Music tab plays
the music on the DISC in your browser. It can also be
used over HTTPS with the DISC's own certificate; the page explains how to trust it.

## Going online

Orbit uses Wi-Fi only for what you use: radio, news, speakers, updates and the setup page. In addition:

- **Online covers** (for albums without one, and for radio songs) sends the artist and the album or song
  name to MusicBrainz and the Cover Art Archive. The album magazine also gets the label and date there, and
  gets its story and artist texts from Wikipedia. This is fetched ahead when an album starts playing and, while
  the charger is in, for **your whole library**, so those services then see the artist and album names of
  everything on your card. It can all be switched off in Settings > Music & news.
  For a cover, Orbit asks Apple's iTunes Search first (radio songs included), then MusicBrainz and the Cover Art Archive, then the
  album's Wikipedia page. Each one asked sees the same artist and album names. Apple's source has its own switch
  in Settings, and the setup page shows a "Listen on Apple Music" badge for the newest of those albums. Covers come from Apple's iTunes Search. Each one links to its album on Apple Music.
- **Follow the sun** (100 % by day, dimming through dusk to 35 % at night) needs your place. You can type it on the setup page; otherwise the DISC can ask
  GeoJS once, which sees your public IP address. Only a position rounded to 0.1 degree is kept, on the DISC.
- **Stars in the air** (on by default from 7.21; a one-time note has the off switch, and it is also in
  Settings > System > About Orbit): once a week the DISC fetches a
  tiny file from GitHub so that it is counted, and reads the total back. No name or ID is sent; GitHub sees your
  public IP address.

## Good to know

- Orbit is developed on one DISC. Installing it on someone else's has not been tried.
- Deep sleep is switched off, because it made the DISC restart.
- Features are built and checked in a simulator first. Not every one has been tried on a real DISC.
- Starting straight into Orbit at power-on is not available.
- If something goes wrong, `apps/orbit/orbit.log` records what happened.

What changed in each version is in the [changelog](CHANGELOG.md).

## Reporting a bug

[Open an issue](https://github.com/wreedheid/Orbit/issues) with your Orbit version, what you did
and what happened.

**Do not attach logs or the log zip to an issue.** Issues are public, and logs can contain
personal details such as network names, device names, addresses and file names.
Say in the issue that you have logs, and we will arrange a private way to send them.

## Going back to stock

Orbit does not replace or modify the DISC's firmware. It runs as an app from the TF card.

1. Leave Orbit.
2. On the DISC, go to Settings > App management and remove Orbit. This removes it from the launcher.
3. Delete the folder `apps/orbit` from the TF card. Removing the app does not delete its files.

Orbit also keeps a few things on the DISC itself, in `/usr/data/disckit` (such as saved
Wi-Fi keys and speaker pairings). Deleting the card folder does not remove them, and no way
to remove them from the DISC has been tested.

## Credits and third-party notices

News by [Kagi News](https://news.kagi.com) (CC BY-NC 4.0). Built with LVGL, FreeType, Mbed TLS,
Montserrat, Font Awesome and others. Online covers from Apple's iTunes Search, MusicBrainz and the
Cover Art Archive, and Wikipedia.
Magazine texts from Wikipedia (CC BY-SA).
`orbit-bluealsa` (the optional all-codecs Bluetooth service) is a separate program under the GNU GPL; its
[source is on the third-party branch](https://github.com/wreedheid/Orbit/tree/third-party). See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Terms

- Orbit is free for personal use.
- Do not redistribute it, in whole or in part. Link to this page instead.
- It is provided "as is", without warranty of any kind. To the extent the law allows, the author
  is not liable for any damage or loss from installing or using it, including a DISC that stops
  working.
- Third-party parts keep their own licences. In particular, the two "free for personal use" and
  "do not redistribute" lines above do not apply to `orbit-bluealsa`, which is under the GPL.

These terms are meant to be opened up once Orbit is stable.
