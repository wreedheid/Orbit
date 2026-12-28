# Orbit
Orbit Player for the Snowsky Disc

A music player for the FiiO SNOWSKY DISC that plays the files on your TF card.
**Unofficial. Not affiliated with or endorsed by FiiO. Install and use it at your own risk:**
there is no warranty, and the author accepts no liability if your DISC, TF card, files,
speakers or hearing are damaged. See [Terms](#terms).

![Orbit screens: library lists, album roulette in the cover flow, Now Playing and seek, home, A-Z strip, settings, USB storage and web setup](showcase.gif)

Screens are from the desktop simulator, with a made-up music library.

## What's in it

- Your own files, with cover flow, album roulette, playlists and an album finale animation.
- Covers are prepared in the background and saved on the card.
- An album magazine: the cover with buttons for the story, the artist, the tracks and the facts about the record.
- A web player: play the music on the DISC in your computer's browser.
- Bluetooth scan and tap, with an optional switch for LDAC, aptX HD, aptX, AAC and SBC.
- Internet radio, news, and playback to Bluetooth, AirPlay, Chromecast and UPnP speakers.
- USB DAC and USB storage modes, a five-slider equaliser and volume limits, per output if you like.
- Brightness that can follow the sun, a charging screen and start and headphone sounds.

## Download

**[Download Orbit 7.30.2](https://raw.githubusercontent.com/wreedheid/Orbit/updates/orbit-7.30.2.zip)**

Orbit uses FiiO's hardware library `libdisc_hw.so.1`, which is not in the download. The
[DISC app SDK documentation](https://github.com/GoldMinerFangFish/snowsky_disc_third_party_application/blob/main/docs/disc_hardware_sdk.en.md)
says the DISC firmware already installs it, so the download should work as it is.
This has not been tried on a new DISC.

## Relay (formerly Beam)

Relay is a separate, small app that shows your albums and plays them on a UPnP, Cast or AirPlay speaker. It is new.
It was called Beam until version 1.19. Its folder on the card is still `apps/beam`, so updates and settings carry over.

- From Orbit: Settings > Updates > **Install Beam** (Orbit 7.30 still uses the old name). Then open the File browser, go to
  `apps/beam` and tap `app.json` once.
- By hand: [download Relay 1.20](https://raw.githubusercontent.com/wreedheid/Orbit/updates/beam-1.20.zip), copy
  `apps/beam` to the TF card, and add FiiO's `libdisc_hw.so.1` to that folder yourself.

The same [terms](#terms) as for Orbit apply to Relay. Its third-party notices are inside the download.

## Nimbus

Nimbus is a separate, small weather app: rain and snow for the next 2 hours, a 12 hour and 5 day view and official
warnings in Europe, plus pages for sun strength, air quality, sun and moon, and tonight's sky for stargazing. The forecast
comes from Open-Meteo worldwide (KNMI's weather model in and around the Netherlands), with MET Norway as
back-up. Without Wi-Fi it shows the last saved forecast. No account or key is needed. It is new.

- From Orbit: Settings > Updates > **Install Nimbus**. Then open the File browser, go to
  `apps/nimbus` and tap `app.json` once.
- By hand: [download Nimbus 1.13](https://raw.githubusercontent.com/wreedheid/Orbit/updates/nimbus-1.13.zip), copy
  `apps/nimbus` to the TF card, and add FiiO's `libdisc_hw.so.1` to that folder yourself.

To get the weather, Nimbus sends the position of the place you pick (Amsterdam until you pick one) to
[Open-Meteo](https://open-meteo.com), sends it to [MET Norway](https://api.met.no) when Open-Meteo does not answer, asks MeteoAlarm for
warnings, and sends the names you search for to Open-Meteo. If you say yes to **Near you** (off until then), it also sends the addresses
of nearby Wi-Fi routers, their signal strength, and your internet address to [beaconDB](https://beacondb.net) to estimate where you are;
the result is rounded to about a kilometre. Forecasts can be wrong or late: check your national weather service
before relying on them.

The same [terms](#terms) as for Orbit apply to Nimbus. Data credits and third-party notices are inside the download.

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

## Using Orbit

- Home: Artists, Albums, Genres, Favorites, Songs, Folders, Playlists and Settings.
- Hold a song, or an album in the cover flow, to add it to a playlist.
- Album magazine: in an album, open the pie menu, then More > Magazine, and tap a button.
- aptX HD: Settings > Connect > Bluetooth audio > All codecs, aptX HD too. It then picks the codec per headphones.
- Album roulette: tap its card in the album cover flow. The covers flip past and the album they land on plays.
- Now Playing: drag along the rim ring to seek.
- Drag in from the left edge to go back. Swipe down from the top edge for the quick panel.
- Play key: one press plays or pauses, two skips forward, three goes back.
- The power key works as the DISC normally does. Power off and Exit are in the pie menu.
- To save battery, turn on Battery saver in Settings > System > Power.

## Updates

From version 6.7.5, Orbit can update itself over Wi-Fi.

- Automatic update check is on by default. Orbit looks at every start, once Wi-Fi is up,
  and then every hour. It does not switch Wi-Fi on by itself.
- To check by hand: Settings > Updates > Check for updates.
- Settings > Updates > **Update all** updates the installed apps (Relay, Nimbus) and then Orbit in one go.
- Settings > Updates > **Services** shows which online services Orbit uses are up or down. Opening that page
  contacts each of them once, so each sees your public IP address.
- Nothing is installed until you press **Install**. The battery must be at 30 % or more.
- The download must come over a verified connection and match the listed size and checksum.
  Updates are not signed, so you are trusting this GitHub account.
- If a new version fails to start twice in a row, the previous one is put back.

Version 6.7.3 or older: copy the new version to the card by hand, as under Install.

## Setup from a computer

1. On the DISC: open Settings and tap **Web setup** under the cards.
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
  When MusicBrainz or the Cover Art Archive does not answer, Orbit looks for the cover on the album's Wikipedia page
  and then in Apple's iTunes Search, which see the same artist and album names. Apple's source has its own switch in
  Settings. It is used outside Apple's stated promotional terms, and Orbit is not affiliated with or endorsed by Apple.
- **Follow the sun** (100 % by day, dimming through dusk to 35 % at night) needs your place. You can type it on the setup page; otherwise the DISC can ask
  GeoJS once, which sees your public IP address. Only a position rounded to 0.1 degree is kept, on the DISC.
- **Stars in the air** (on by default from 7.21; a one-time note has the off switch, and it is also in
  Settings > System > About Orbit): once a week the DISC fetches a
  tiny file from GitHub so that it is counted, and reads the total back. No name or ID is sent; GitHub sees your
  public IP address.

## Good to know

- Orbit is developed on one DISC. Installing it on someone else's has not been tried.
- Deep sleep is switched off, because it made the DISC restart.
- The all-codecs Bluetooth switch and the web player are new and have not been tried on a DISC.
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
Montserrat, Font Awesome and others. Online covers from MusicBrainz and the Cover Art Archive, with Wikipedia and
Apple's iTunes Search as back-ups.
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
