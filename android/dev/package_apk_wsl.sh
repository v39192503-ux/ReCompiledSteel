#!/usr/bin/env bash
# Package APK from a short Linux-side source path to avoid Windows path spaces
# breaking Java @-file compilation. The game data stays in the native build root.
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SRC="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
APK_SRC="${REALSTEEL_APK_SOURCE:-$HOME/realsteel-apk-src}"
BUILD_ROOT="${REALSTEEL_ANDROID_BUILD_ROOT:-$HOME/realsteel-android-build}"
SDL_JAVA="${SDL_JAVA:-$HOME/rexglue-host-src/thirdparty/sdl3/android-project/app/src/main/java}"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/android/sdk}"
export ANDROID_NDK="$ANDROID_HOME/ndk/29.0.14206865"
export REX_ANDROID="${REX_ANDROID:-$HOME/android/rexglue-android-arm64}"
export JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/java-17-openjdk-amd64}"
export REALSTEEL_ANDROID_BUILD_ROOT="$BUILD_ROOT"
export SDL_JAVA
mkdir -p "$APK_SRC/tools" "$APK_SRC/packaging/licenses" "$APK_SRC/src" "$APK_SRC/release"
# Remove stale versioned artifacts so the just-built APK is the one copied back.
rm -f "$APK_SRC/release/"ReCompiledSteel-android-arm64-*.apk "$APK_SRC/release/"ReCompiledSteel-android-arm64-*.apk.idsig
rsync -a --delete --exclude="dev" --exclude="local-sdk-artifact" "$SRC/android/" "$APK_SRC/android/"
rsync -a --delete "$SRC/tools/setup/" "$APK_SRC/tools/setup/"
rsync -a --delete "$SRC/tools/primport/" "$APK_SRC/tools/primport/"
rsync -a --delete "$SRC/packaging/licenses/" "$APK_SRC/packaging/licenses/"
cp "$SRC/LICENSE" "$APK_SRC/LICENSE"
cp "$SRC/src/realsteel_version.h" "$APK_SRC/src/realsteel_version.h"
echo "== APK packaging from short path =="
bash "$APK_SRC/android/build_apk.sh"
APK="$(find "$APK_SRC/release" -maxdepth 1 -type f -name 'ReCompiledSteel-android-arm64-*.apk' -print -quit)"
[[ -n "$APK" ]] || { echo "APK output not found" >&2; exit 1; }
mkdir -p "$SRC/release"
rm -f "$SRC/release/"ReCompiledSteel-android-arm64-*.apk
cp "$APK" "$SRC/release/"
echo "APK_READY: $SRC/release/$(basename "$APK")"
