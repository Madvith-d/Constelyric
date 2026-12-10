#!/usr/bin/env bash
# Stage the built app into (a) an AppDir for AppImage and (b) a Debian package tree.
# Usage: VERSION=x.y.z packaging/linux/stage.sh
# Expects dist/constelyric/ (PyInstaller output, lower-case binary name).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
VERSION="${VERSION:-0.0.0}"
STAGE="$ROOT/dist/stage"
APPDIR="$ROOT/dist/AppDir"

rm -rf "$STAGE" "$APPDIR"
mkdir -p "$STAGE/usr/bin" "$STAGE/opt/Constelyric" "$STAGE/usr/share/applications" \
         "$STAGE/usr/share/icons/hicolor/512x512/apps" "$STAGE/DEBIAN" \
         "$APPDIR/usr/bin"

# --- shared payload: PyInstaller onedir bundle --------------------------------
cp -r "$ROOT/dist/constelyric/." "$STAGE/opt/Constelyric/"
cp -r "$ROOT/dist/constelyric/." "$APPDIR/usr/bin/"
chmod 755 "$STAGE/opt/Constelyric/constelyric" "$APPDIR/usr/bin/constelyric"

# --- desktop entry + icon ------------------------------------------------------
sed "s/^Exec=constelyric$/Exec=\/opt\/Constelyric\/constelyric/" \
    "$ROOT/packaging/linux/constelyric.desktop" > "$STAGE/usr/share/applications/constelyric.desktop"
cp "$ROOT/packaging/linux/constelyric.png" "$STAGE/usr/share/icons/hicolor/512x512/apps/constelyric.png"
cp "$ROOT/packaging/linux/constelyric.desktop" "$APPDIR/constelyric.desktop"
cp "$ROOT/packaging/linux/constelyric.png" "$APPDIR/constelyric.png"

# --- /usr/bin launcher for the .deb (the AppImage uses its own AppRun) ---------
cat > "$STAGE/usr/bin/constelyric" <<'EOF'
#!/bin/sh
exec /opt/Constelyric/constelyric "$@"
EOF
chmod 755 "$STAGE/usr/bin/constelyric"

# --- Debian control ------------------------------------------------------------
cat > "$STAGE/DEBIAN/control" <<EOF
Package: constelyric
Version: $VERSION
Section: sound
Priority: optional
Architecture: amd64
Depends: libc6, libgl1, libegl1, libx11-6, libx11-xcb1, libxkbcommon0, libxkbcommon-x11-0, libxcb-cursor0, libxcb-icccm4, libxcb-image0, libxcb-keysyms1, libxcb-randr0, libxcb-render0, libxcb-render-util0, libxcb-shape0, libxcb-shm0, libxcb-sync1, libxcb-xfixes0, libxcb-xkb1, libxcb1, libxext6, libxfixes3, libxrender1, libsm6, libice6, libglib2.0-0, libdbus-1-3, libfontconfig1, libfreetype6
Maintainer: Constelyric <noreply@github.com>
Description: Word-by-word lyrics that bloom into constellations on your screen
 Constelyric shows the lyrics of whatever is playing (Spotify, browsers, VLC,
 mpv, ...) with each word lighting up as it is sung, in five display styles:
 Stack, Focus, Fisheye, Code and Constellation.
Homepage: https://github.com/Madvith-d/Constelyric
License: GPL-3.0-only
EOF

echo "Staged:"
echo "  deb tree : $STAGE"
echo "  AppDir   : $APPDIR"
