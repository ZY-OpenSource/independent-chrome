#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p release
stage=$(mktemp -d "$PWD/dist/dmg.XXXXXX")
ditto "dist/Independent Chrome.app" "$stage/Independent Chrome.app"
ln -s /Applications "$stage/Applications"
image="release/IndependentChrome-Mac-$(uname -m).dmg"
hdiutil create -ov -volname 'Independent Chrome' -srcfolder "$stage" -format UDZO "$image"
hdiutil verify "$image"
