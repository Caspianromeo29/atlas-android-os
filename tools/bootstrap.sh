#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-}"
case "$TARGET" in cf|gsi|all) ;; *) echo "Usage: tools/bootstrap.sh cf|gsi|all"; exit 2;; esac
export ATLAS_AOSP_DIR="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
mkdir -p "$ATLAS_AOSP_DIR"
cd "$ATLAS_AOSP_DIR"
if [ ! -d .repo ]; then
repo init -u https://android.googlesource.com/platform/manifest -b refs/tags/android-16.0.0_r4
fi
repo sync -c -j"${ATLAS_SYNC_JOBS:-8}" --fail-fast
"$ROOT/tools/stage-overlay.sh"
python3 "$ROOT/tests/static/check.py"
if [ "$TARGET" = all ]; then
"$ROOT/tools/build.sh" cf
"$ROOT/tools/build.sh" gsi
else
"$ROOT/tools/build.sh" "$TARGET"
fi
