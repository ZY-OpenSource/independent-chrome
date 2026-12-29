#!/bin/sh
set -eu
cd "$(dirname "$0")"
[ "$(uname)" = Darwin ] || { echo "The Dock launcher requires macOS."; exit 1; }
mkdir -p dist
stage=$(mktemp -d "$PWD/dist/build.XXXXXX")
app="$stage/Independent Chrome.app"
res="$app/Contents/Resources"
mkdir -p "$res/node_modules" "$app/Contents/MacOS"
cp Info.plist "$app/Contents/"
cp browser.cjs LICENSE "$res/"
cp -R node_modules/playwright-core "$res/node_modules/"
runtime=$(node -p "process.execPath")
cp "$runtime" "$app/Contents/MacOS/node"
cp "${NODE_LICENSE:-$(dirname "$runtime")/../LICENSE}" "$res/Node-LICENSE.txt"
codesign --force --sign - "$app/Contents/MacOS/node"
swiftc -module-cache-path "$PWD/dist/modules" main.swift -o "$app/Contents/MacOS/IndependentChrome"
codesign --force --sign - "$app"
codesign --verify --strict --deep "$app"
if [ -e "dist/Independent Chrome.app" ]; then
  mv "dist/Independent Chrome.app" "$stage/previous.app"
fi
mv "$app" dist/
echo "Built dist/Independent Chrome.app"
