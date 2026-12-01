#!/usr/bin/env bash
# Provision Android build tools in Ubuntu/WSL for ReCompiledSteel.
set -euo pipefail
ANDROID_HOME="${ANDROID_HOME:-$HOME/android/sdk}"
TOOLS="$ANDROID_HOME/cmdline-tools/latest"
mkdir -p "$TOOLS"
if [[ ! -x "$TOOLS/bin/sdkmanager" ]]; then
  TMP="$(mktemp -d)"
  wget -q https://dl.google.com/android/repository/commandlinetools-linux-15859902_latest.zip -O "$TMP/cmdtools.zip"
  unzip -q "$TMP/cmdtools.zip" -d "$TMP/extracted"
  cp -a "$TMP/extracted/cmdline-tools/." "$TOOLS/"
  rm -rf "$TMP"
fi
export ANDROID_HOME
export PATH="$TOOLS/bin:$ANDROID_HOME/platform-tools:$PATH"
(yes || true) | sdkmanager --licenses
sdkmanager --install "platform-tools" "platforms;android-35" "build-tools;35.0.0" "ndk;29.0.14206865"
echo "Android toolchain ready at $ANDROID_HOME"
