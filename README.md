# Orbit
Orbit Player for the Snowsky Disc

A music player for the FiiO SNOWSKY DISC that plays the files on your TF card.
It is a hobby project and is not made or endorsed by FiiO.

## Download

**[Download Orbit 6.7.6](https://raw.githubusercontent.com/wreedheid/Orbit/updates/orbit-6.7.6.zip)**

**The download is not complete on its own.** Orbit needs FiiO's hardware library
`libdisc_hw.so.1`, which is not ours to share. Without it Orbit is not expected to start.
You can find it in the `lib` folder of the
[DISC third-party app SDK](https://github.com/GoldMinerFangFish/snowsky_disc_third_party_application).

## What you need

- A SNOWSKY DISC with firmware 2.73 or later
- A TF card with your music
- `libdisc_hw.so.1` (see above)

## Install

1. Unzip the download. (Safari may already have done this.)
2. Copy the folder `apps/orbit` to the TF card, so that it sits at `apps/orbit/`.
   If that folder already exists, copy the files **into** it. Do not replace the folder:
   on a Mac, replacing it in Finder deletes your settings, library and stations.
3. Copy `libdisc_hw.so.1` into `apps/orbit/`.
4. Eject the card and put it in the DISC.
5. On the DISC, open the File browser, go to `apps/orbit` and tap `app.json`.
6. Orbit now appears in the app launcher.

The first start reads the whole card, so it takes longer than later starts.

## Using Orbit

- Home: Artists, Albums, Genres, Songs, Folders and Settings.
- Now Playing: drag along the rim ring to seek.
- Drag in from the left edge to go back. Swipe down from the top edge for the quick panel.
- Play key: one press plays or pauses, two skips forward, three goes back.
- Hold the power key for 1.5 seconds to switch the DISC off.

## Updates

From version 6.7.5, Orbit can update itself over Wi-Fi.

- Automatic update check is on by default. Orbit looks at every start, once Wi-Fi is up,
  and then every hour. It does not switch Wi-Fi on by itself.
- To check by hand: Settings > About Orbit > Check for updates.
- Nothing is installed until you press **Install**. The battery must be at 30 % or more.
- The download must come over a verified connection and match the listed size and checksum.
  Updates are not signed, so you are trusting this GitHub account.
- If a new version fails to start twice in a row, the previous one is put back.

Version 6.7.3 or older: copy the new version to the card by hand, as under Install.

## Setup from a computer

1. On the DISC: Settings > USB & computer > Setup from computer.
2. On a computer on the same Wi-Fi, open the address the DISC shows.
3. Press **Connect** on the page, check that both show the same five stars,
   then press **Allow** on the DISC.

The page can change settings, search radio stations and connect Last.fm. It can also be
used over HTTPS with the DISC's own certificate; the page explains how to trust it.

## Good to know

- Orbit is developed on one DISC. Installing it on someone else's has not been tried.
- Downloading an update from GitHub has not yet been confirmed on a DISC.
- Deep sleep is switched off, because it made the DISC restart.
- aptX HD and starting straight into Orbit at power-on are not available.
- If something goes wrong, `apps/orbit/orbit.log` records what happened.

What changed in each version is in `CHANGELOG.txt` inside the download.
