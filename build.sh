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
node -e 'process.stdout.write(process.execPath)' > "$res/node-path"
swiftc -module-cache-path "$PWD/dist/modules" main.swift -o "$app/Contents/MacOS/IndependentChrome"
codesign --force --sign - "$app"
codesign --verify --strict --deep "$app"
if [ -e "dist/Independent Chrome.app" ]; then
  mv "dist/Independent Chrome.app" "$stage/previous.app"
fi
mv "$app" dist/
echo "Built dist/Independent Chrome.app"
