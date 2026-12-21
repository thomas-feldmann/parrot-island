#!/usr/bin/env bash
# Builds the Linux and Windows release archives into build/.
# Needs Godot 4.7.2 and its export templates (Editor > Manage Export Templates).
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION="${1:?usage: tools/build.sh <version>}"
GODOT="${GODOT:-godot}"
rm -rf build && mkdir -p build/linux build/windows
"$GODOT" --headless --import --path . >/dev/null 2>&1 || true
"$GODOT" --headless --path . --export-release "Linux" build/linux/parrot-island.x86_64
"$GODOT" --headless --path . --export-release "Windows" build/windows/parrot-island.exe
for os in linux windows; do
  cp LICENSE THIRD_PARTY.md "build/$os/"
  (cd build && zip -qr "parrot-island-$VERSION-$os-x86_64.zip" "$os")
done
(cd build && sha256sum ./*.zip > SHA256SUMS.txt && cat SHA256SUMS.txt)
