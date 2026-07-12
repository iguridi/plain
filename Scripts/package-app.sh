#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD_DIR="$ROOT/.build"
APP="$ROOT/dist/Plain.app"

CLANG_MODULE_CACHE_PATH="$BUILD_DIR/clang-module-cache" \
SWIFTPM_MODULECACHE_OVERRIDE="$BUILD_DIR/swift-module-cache" \
swift build -c release --package-path "$ROOT"

mkdir -p "$APP/Contents/MacOS"
cp "$BUILD_DIR/release/Plain" "$APP/Contents/MacOS/Plain"
cp "$ROOT/Support/Info.plist" "$APP/Contents/Info.plist"
codesign --force --sign - "$APP"

echo "$APP"
