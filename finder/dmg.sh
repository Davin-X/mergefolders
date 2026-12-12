#!/usr/bin/env bash
# Packs finder/build/MergeFolders.app into finder/build/MergeFolders.dmg, next
# to an Applications shortcut to drag it onto. Run build.sh --build-only first.
set -euo pipefail

build=$(cd -- "$(dirname -- "$0")" && pwd)/build
stage=$(mktemp -d "$build/dmg.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
ditto "$build/MergeFolders.app" "$stage/MergeFolders.app"
ln -s /Applications "$stage/Applications"
hdiutil create -quiet -ov -format UDZO -volname "Merge Folders" -srcfolder "$stage" "$build/MergeFolders.dmg"
hdiutil verify -quiet "$build/MergeFolders.dmg"
echo "Built $build/MergeFolders.dmg"
