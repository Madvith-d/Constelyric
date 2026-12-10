<p align="center">
  <img src="assets/logo.png" width="112" alt="Constelyric logo: a glowing four-point star">
</p>

<h1 align="center">Constelyric</h1>
<p align="center">Word-by-word lyrics that bloom into constellations on your screen.</p>

---

Constelyric shows the lyrics of whatever is playing (Spotify, Apple Music, YouTube in a browser, VLC...) with each word lighting up as it is sung.
On Windows it follows the system media controls (SMTC); on Linux it follows any MPRIS player (Spotify, browsers, VLC, mpv...).

**Five styles**
- **Stack** - three lines that glide up as the song moves on, with a karaoke wipe across each word.
- **Focus** - one line at a time; upcoming words float up into place.
- **Fisheye** - fullscreen, one word at a time: the previous word small and italic above, the current word big in
  the middle, the next word as a small orange box below. Words glide up a slot at a time, the box fills in as the word
  reaches the middle, and fast moves stretch and motion-blur. A new line starts with its first word waiting as an orange
  block. Small icons (a heart, an arrow, a person...) appear beside matching words, and a lock-screen style clock sits on top.
- **Code** - fullscreen, lyrics typed out like code in a monospace font with a red block cursor. When the next line starts,
  the finished line becomes `dotted.words`, a `// comment` or a `call(args);` and everything scrolls up with motion blur.
- **Constellation** - fullscreen: every word becomes a star, linked into a growing constellation, inside a soft ambient glow.

## Install

### Windows

1. Open the [**Releases**](../../releases/latest) page.
2. Download **Constelyric-Setup-x.y.z.exe** and run it. No Python and no admin rights needed.
3. If Windows shows *"Windows protected your PC"*: click **More info -> Run anyway**.
   (New, unsigned apps trigger this. Code signing is on the to-do list.)
4. Play a song, then click the star icon in the system tray (near the clock, maybe under the `^`).

Prefer no installer? Download the **portable zip**, unzip it, and run `Constelyric.exe`.
To uninstall: Windows Settings -> Apps -> Constelyric (or delete the portable folder).

### Linux

Grab a package from the [**Releases**](../../releases/latest) page:

| Distro / format | File | Install |
|---|---|---|
| Any (portable) | `Constelyric-x.y.z-x86_64.AppImage` | `chmod +x` and run (needs FUSE) |
| Debian / Ubuntu / Mint | `constelyric_x.y.z_amd64.deb` | `sudo apt install ./constelyric_*.deb` |
| Fedora / RHEL / openSUSE | `constelyric-x.y.z-1.x86_64.rpm` | `sudo dnf install ./constelyric-*.rpm` |
| Arch Linux | `constelyric-x.y.z-1-any.pkg.tar.zst` | `sudo pacman -U constelyric-*.pkg.tar.zst` |

Requirements: X11 (on Wayland the overlay may not show over fullscreen apps) and a player
that exposes MPRIS (Spotify, browsers, VLC, mpv, ...). Play a song, then click the star
icon in the system tray.

Building from source on Linux: `./build-linux.sh` (bundles the app with PyInstaller
and, if `dpkg-deb` is available, also builds a `.deb`). Settings live in
`~/.config/Constelyric/settings.json`; custom word icons in `~/.config/Constelyric/icons.json`.

## Using it

- **Tray icon:** click to open the panel, right-click to quit.
- **Display:** Stack, Focus, Fisheye, Code or Constellation (the last three are fullscreen - press **Esc** to leave).
- **Options:** show/hide lyrics, colours from the album art, border glow; under *More options*: keep the display awake,
  album-art backdrop (Fisheye), word icons, lock-screen clock, lyrics sources and colours. Check for updates is in the panel too.
- Windows doesn't let apps draw over the lock screen, so lyrics appear on the desktop.
- On Linux, Wayland's security model keeps apps from drawing over other windows' fullscreens
  and the lock screen, so lyrics appear on the desktop (an X11 session works best).

## Updates

Constelyric checks GitHub Releases shortly after launch and every 6 hours. When a newer version exists a pop-up offers
**Download**, **Later** or **Skip version**. You can also click **Check for updates** in the panel or tray menu.
Release builds stamp their own version and repo automatically (`tools/set_version.py`); if you build by hand, set
`GITHUB_REPO` near the top of `constelyric.py`.

## Word icons (Fisheye)

About 30 ideas and 900 words across English, Hindi/Urdu/Punjabi (romanised and Devanagari), Spanish, French, Portuguese,
German, Italian, Turkish, Russian, Arabic, Korean, Japanese and Chinese get a small icon. Add your own in `symbols.py`
(and send a pull request!) or without touching code in `%APPDATA%\Constelyric\icons.json`:

```json
{ "tumhare": "👤", "samundar": "≈" }
```

## Lyrics sources

Constelyric tries your enabled sources **in order** and uses the first one that has *word-by-word* timing
(otherwise the first line-by-line result). Open **Lyrics sources -> Choose...** in the panel to switch sources
on or off and reorder them. The panel also shows which service the current lyrics came from.

| Source | Timing | Notes |
|---|---|---|
| [lrc.red](https://lrc.red) | word | community database |
| BiniLyrics (`lyrics-api.binimum.org`) | word | Apple-style TTML |
| LyricsPlus (`lyricsplus.binimum.org` + mirrors) | word | several mirrors, tried in turn |
| KuGou | word (KRC) / line | strong for Chinese and other Asian songs |
| [BetterLyrics](https://github.com/better-lyrics/api) | word | a small community server - please be gentle |
| Musixmatch | word / line | **official API, bring your own key**; synced lyrics usually need a paid plan |
| [LRCLIB](https://lrclib.net) | line | open database |

**Privacy:** the song title, artist and length are sent to each *enabled* service to look the lyrics up. Nothing else
is sent and nothing is written to disk (lyrics are only cached in memory). Turn sources off if you prefer.

**Not included, on purpose:** the *Paxsenix Spotify-Lyrics-API* is a self-hosted project that needs your personal
Spotify login cookie and a Spotify track ID, which a shared desktop app can't provide; *Genius* has no lyrics in its
official API and its lyrics are not time-synced.

These are unofficial community services, so they can change or disappear. The app skips a source for 10 minutes after
three failures in a row. Lyrics belong to their rights holders.

## Troubleshooting

| Problem | Fix |
|---|---|
| No lyrics for a song | Try enabling more sources (panel -> Lyrics sources). Coverage differs by language. You can also contribute lyrics to [LRCLIB](https://lrclib.net). |
| Nothing happens after launch | Look for the star icon under the `^` next to the clock. |
| Song not detected | Windows: check that your player appears in the media controls (volume flyout). Linux: check that your player appears in a media widget/playerctl (`playerctl -l` must list it) or is paused in another player. |

## Build from source

```
git clone https://github.com/<you>/constelyric
cd constelyric
build.bat          # Windows: Python 3.10-3.12; add Inno Setup to also build the installer
build-linux.sh     # Linux: PyInstaller bundle (+ .deb if dpkg-deb is available)
```

Or run directly: `pip install -r requirements.txt` then `python constelyric.py`.

**Releasing:** `git tag v1.0.0 && git push --tags`. GitHub Actions builds the Windows installer and portable zip
(`release.yml`), and the Linux AppImage, `.deb`, `.rpm` and Arch package
(`release-linux.yml`), and attaches all of them to a new Release.

## Contributing

Issues and pull requests are welcome - especially new display styles, translations, and better word-timing sources.

## Credits & legal

- Lyrics come from the community services listed above. They belong to their rights holders;
  Constelyric doesn't store or redistribute them.
- Built with Qt (PyQt6), the Windows media-session API (SMTC) and MPRIS over D-Bus on Linux.
- Not affiliated with any other lyrics app.
- Licensed under the **GNU GPL v3** (see [LICENSE](LICENSE)); PyQt6 is GPL-licensed.
