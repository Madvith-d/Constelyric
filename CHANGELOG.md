# Changelog

## Unreleased

- **Linux support** - the media session now follows MPRIS over D-Bus (Spotify, browsers, VLC, mpv, ...),
  settings and custom word icons live under `~/.config/Constelyric/`, and the display is kept awake via
  the `org.freedesktop.ScreenSaver` D-Bus API instead of `SetThreadExecutionState`.
- **Linux packages** - releases now ship an AppImage, a `.deb` (Debian/Ubuntu), an `.rpm` (Fedora/RHEL/openSUSE)
  and an Arch Linux package (`packaging/linux/`, built by `.github/workflows/release-linux.yml`).
- **Fixed on Linux** - the MPRIS backend could never connect (wrong `bus_type`), proxies were created without
  introspection and metadata `Variant` values were not unwrapped, so no player was ever detected; the overlay
  window stayed empty. Now verified end-to-end against a real D-Bus session bus with a mock MPRIS player.
- **New style: Fisheye** - one word at a time (previous small and italic, current big, next as an orange box), words
  glide a slot at a time with motion blur and a stretch, the first word of a new line waits as an orange block, small
  icons beside matching words, and an optional lock-screen clock. Optional album-art backdrop.
- **New style: Code** - lyrics typed like code with a red block cursor; finished lines become `dotted.words`,
  `// comments` or `call(args);` and scroll up with motion blur.
- The panel folds its less-used options and colours under *More options* so it stays short.

- **More lyrics sources:** lrc.red, BiniLyrics, LyricsPlus, KuGou (word-by-word KRC), BetterLyrics and Musixmatch
  (your own API key) join LRCLIB. A new *Lyrics sources* window lets you switch them on/off and reorder them; the
  panel shows which service was used. Word-by-word results are preferred over line-by-line ones.
- **Smoother constellation:** words come into focus (blur-in) as they appear, the old sky melts away instead of
  disappearing, stars drift gently, and the current word gets a soft out-of-focus halo.
- Tests for the lyrics sources (`python -m unittest tests.test_sources`).

## v1.0.0-bug-fixes

- **Updates:** Constelyric now checks GitHub Releases at launch and every 6 hours and shows a pop-up
  (Download / Later / Skip version) when a newer release exists. There is also a *Check for updates*
  link in the panel and the tray menu.
- **Fixed:** labelled releases such as `1.0.0-bug-fixes` are now recognised as newer than a plain `1.0.0`,
  so people on the first release are told about this one.
- **Fixed:** the installer now closes the running tray app before replacing it, so updating over an open
  copy works.
- **Website:** download page in `docs/` (GitHub Pages) with a glass design and a "star the repo" pop-up.

## v1.0.0

- First public release: Stack, Focus and Constellation styles, ambient border glow, album-art colours.
