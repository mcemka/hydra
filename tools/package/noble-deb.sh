#!/usr/bin/env bash
# Build the native Ubuntu 24.04 amd64 installer.
set -euo pipefail
cd "$(dirname "$0")/../.."
export HYDRA_FFMPEG_PREFIX="${HYDRA_FFMPEG_PREFIX:-$HOME/.local/hydra-ffmpeg}"
export PKG_CONFIG_PATH="$HYDRA_FFMPEG_PREFIX/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
export LD_LIBRARY_PATH="$HYDRA_FFMPEG_PREFIX/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
bash tools/package/build-ffmpeg-linux.sh
CARGO_TARGET_DIR=target/overlay cargo build --locked -p hydra-overlay-vulkan --release -j2
CARGO_PROFILE_DEV_DEBUG=0 CARGO_PROFILE_DEV_INCREMENTAL=false \
  cargo --config 'profile.dev.package."*".opt-level=0' build --locked -p hydra-gpui
HYDRA_NOBLE_DEB=1 bash tools/package/package-linux.sh --formats deb --debug \
  --skip-build --skip-legendary --deb-level 2
