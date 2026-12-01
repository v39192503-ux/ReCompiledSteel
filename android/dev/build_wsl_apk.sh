#!/usr/bin/env bash
# Full local Android build for ReCompiled Steel using private game files.
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SRC="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/android/sdk}"
export ANDROID_NDK="$ANDROID_HOME/ndk/29.0.14206865"
export REX_ANDROID="${REX_ANDROID:-$HOME/android/rexglue-android-arm64}"
export REX_HOST="${REX_HOST:-$HOME/android/rexglue-linux-amd64}"
export SDL_JAVA="${SDL_JAVA:-$HOME/rexglue-host-src/thirdparty/sdl3/android-project/app/src/main/java}"
export JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/java-17-openjdk-amd64}"
export REALSTEEL_ANDROID_BUILD_ROOT="${REALSTEEL_ANDROID_BUILD_ROOT:-$HOME/realsteel-android-build}"
export JOBS="${JOBS:-4}"
[[ -f "$REX_HOST/bin/rexglue" ]] || { echo "Host SDK missing: $REX_HOST/bin/rexglue" >&2; exit 1; }
[[ -f "$REX_ANDROID/lib/cmake/rexglue/rexglueConfig.cmake" ]] || { echo "Android SDK missing: $REX_ANDROID" >&2; exit 1; }
[[ -f "$SRC/generated/shader_cache.cpp" ]] || { echo "Shader cache missing; build it first." >&2; exit 1; }
[[ -f "$SRC/work/game/default.xex" ]] || { echo "Private game files not staged in work/game." >&2; exit 1; }
echo "== Android native compilation =="
bash "$SRC/android/build_android.sh"
echo "== APK package/sign/verify =="
bash "$SRC/android/dev/package_apk_wsl.sh"
echo "APK build script finished; artifact is copied into the source release directory."
