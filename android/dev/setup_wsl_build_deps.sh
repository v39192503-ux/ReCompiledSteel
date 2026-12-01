#!/usr/bin/env bash
# Native ReCompiledSteel Android/host codegen dependencies for Ubuntu 24.04 WSL.
set -euo pipefail
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
  cmake ninja-build git python3 python3-pip rsync unzip wget openjdk-17-jdk \
  clang-19 g++-14 libstdc++-14-dev \
  libx11-xcb-dev libxkbcommon-dev libwayland-dev libdrm-dev libgbm-dev \
  libpulse-dev libasound2-dev libudev-dev libusb-1.0-0-dev libunwind-19-dev
echo "WSL build dependencies installed"
