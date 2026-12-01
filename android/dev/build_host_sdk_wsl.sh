#!/usr/bin/env bash
# Build the pinned ReXGlue host codegen binary in WSL and install it locally.
set -euo pipefail
SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
SDK_SRC="${REXGLUE_HOST_SOURCE:-$HOME/rexglue-host-src}"
BUILD="${REXGLUE_HOST_BUILD:-$HOME/rexglue-host-build}"
INSTALL="${REX_HOST:-$HOME/android/rexglue-linux-amd64}"
JOBS="${JOBS:-4}"
rm -rf "$BUILD" # generated CMake cache only; ensure the compiler/stdlib switch is clean
[[ -d "$SDK_SRC/.git" ]] || { echo "Host SDK source missing: $SDK_SRC" >&2; exit 1; }
cd "$SDK_SRC"
git checkout 509ed5bffcffefbdf77ad7132db8dbc2dd570b32
git submodule update --init --recursive
cmake -S "$SDK_SRC" -B "$BUILD" -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_COMPILER=clang-19 -DCMAKE_CXX_COMPILER=clang++-19 \
  -DCMAKE_C_FLAGS=-mssse3 \
  -DCMAKE_CXX_FLAGS="-mssse3 -nostdinc++ -isystem /usr/include/c++/14 -isystem /usr/include/x86_64-linux-gnu/c++/14 -isystem /usr/include/c++/14/backward -L/usr/lib/gcc/x86_64-linux-gnu/14" \
  -DCMAKE_EXE_LINKER_FLAGS=-L/usr/lib/gcc/x86_64-linux-gnu/14 \
  -DREXGLUE_ENABLE_TRACY=OFF -DREXGLUE_BUILD_TESTS=OFF -DREXGLUE_ENABLE_PERF_COUNTERS=OFF
cmake --build "$BUILD" --target rexglue --parallel "$JOBS"
mkdir -p "$INSTALL/bin"
cp "$SDK_SRC/out/linux-amd64/rexglue" "$INSTALL/bin/rexglue"
chmod +x "$INSTALL/bin/rexglue"
"$INSTALL/bin/rexglue" --help
echo "HOST_REXGLUE_CODEGEN_READY: $INSTALL/bin/rexglue"
