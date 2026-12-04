#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FOOT_REPO="${FOOT_REPO:-https://codeberg.org/dnkl/foot.git}"
FOOT_REF="${1:-master}"
WORK_DIR="${BUILD_DIR:-$(mktemp -d)}"

git clone --depth 1 --branch "$FOOT_REF" "$FOOT_REPO" "$WORK_DIR/foot"
cd "$WORK_DIR/foot"
git apply --check "$ROOT/windows-mouse.patch"
git apply "$ROOT/windows-mouse.patch"

meson setup build --wipe --buildtype=release
meson compile -C build

echo "Built: $WORK_DIR/foot/build/foot"
echo "Source: $WORK_DIR/foot"
