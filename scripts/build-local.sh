#!/usr/bin/env bash
# 在本地 Linux（或服务器）上编译 LineageOS 22.2 for polaris
# 用法: ./scripts/build-local.sh [systemimage|bacon]
set -euo pipefail

TARGET="${1:-systemimage}"
WORK="${WORK_DIR:-$HOME/orbitui-build}"
JOBS="${JOBS:-$(nproc)}"

mkdir -p "$WORK" && cd "$WORK"

if [ ! -d .repo ]; then
  repo init -u https://github.com/LineageOS/android.git -b lineage-22.2 --depth=1
  mkdir -p .repo/local_manifests
  cp "$(dirname "$0")/../manifest/orbitui.xml" .repo/local_manifests/
fi

repo sync -c -j"$JOBS" --force-sync --no-clone-bundle --no-tags

source build/envsetup.sh
breakfast polaris
repo sync -c -j"$JOBS" --no-clone-bundle --no-tags

export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL=C
export USE_CCACHE=1
export CCACHE_DIR="$WORK/.ccache"
ccache -M 50G >/dev/null

if [ "$TARGET" = "bacon" ]; then
  mka bacon -j"$JOBS"
else
  mka systemimage -j"$JOBS"
fi

echo "产物目录: $WORK/out/target/product/polaris"
