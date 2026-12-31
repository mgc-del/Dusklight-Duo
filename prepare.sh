#!/bin/bash
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
dest=${1:-"$root/local/source"}
if [[ -e "$dest" || -L "$dest" ]]; then
  echo "Destination already exists. Choose a new folder to protect your work." >&2
  exit 2
fi
mkdir -p "$dest"
cd "$dest"
git init -q
git remote add origin https://github.com/igawa6/dusklight.git
git fetch --depth=1 origin edaf1f405ee8477d2074c36a3fbf0a32aade75c0
git -c advice.detachedHead=false checkout --detach FETCH_HEAD
test "$(git rev-parse HEAD)" = "edaf1f405ee8477d2074c36a3fbf0a32aade75c0"
git submodule update --init --recursive
test "$(git -C extern/aurora rev-parse HEAD)" = "d5d8939c367ef709d1b023d915ea2fc929be42bc"
git -C extern/aurora apply --check "$root/aurora.patch"
git -C extern/aurora apply "$root/aurora.patch"
git apply --check "$root/game.patch"
git apply "$root/game.patch"
sed -i '' "/<key>CFBundleDisplayName<\/key>/{n;s|<string>.*</string>|<string>Twilight Princess</string>|;}" platforms/ios/Info.plist.in
grep -Fq "<string>Twilight Princess</string>" platforms/ios/Info.plist.in
catalog="$PWD/duo/Assets.xcassets"
mkdir -p "$catalog/AppIcon.appiconset" "$PWD/duo/compiled"
cp "$root/Icon.png" "$catalog/AppIcon.appiconset/AppIcon.png"
echo '{"info":{"author":"xcode","version":1}}' > "$catalog/Contents.json"
echo '{"images":[{"filename":"AppIcon.png","idiom":"universal","platform":"ios","size":"1024x1024"}],"info":{"author":"xcode","version":1}}' > "$catalog/AppIcon.appiconset/Contents.json"
xcrun actool --compile "$PWD/duo/compiled" --platform iphoneos --minimum-deployment-target 14.0 --target-device iphone --target-device ipad --app-icon AppIcon --output-partial-info-plist "$PWD/duo/icons.plist" "$catalog"
cp duo/compiled/Assets.car platforms/ios/
printf 'Patched source ready in %s\n' "$PWD"
