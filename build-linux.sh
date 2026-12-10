#!/usr/bin/env bash
# Linux local build: bundles the app with PyInstaller and (optionally) builds a .deb.
# The official AppImage / .deb / .rpm / Arch packages are built by CI on tag push
# (.github/workflows/release-linux.yml).
set -e
cd "$(dirname "$0")"

python3 -m venv .venv
# shellcheck disable=SC1091
. .venv/bin/activate
pip install -r requirements.txt pyinstaller

v="$(git describe --tags --abbrev=0 2>/dev/null | sed 's/^v//' || true)"
[ -n "$v" ] && python tools/set_version.py "$v"

pyinstaller --noconfirm --noconsole --name constelyric --collect-all PyQt6 constelyric.py

if command -v dpkg-deb >/dev/null; then
  VERSION="${v:-0.0.0}" packaging/linux/stage.sh
  dpkg-deb --root-owner-group --build dist/stage "dist/constelyric_${v:-0.0.0}_amd64.deb"
  echo
  echo "App built: dist/constelyric/constelyric"
  echo "Deb built: dist/constelyric_${v:-0.0.0}_amd64.deb"
else
  echo
  echo "App built: dist/constelyric/constelyric (dpkg-deb not found - no .deb)"
fi
