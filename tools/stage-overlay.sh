#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AOSP="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
[ -f "$AOSP/build/envsetup.sh" ] || { echo "Missing AOSP checkout"; exit 1; }
mkdir -p "$AOSP/atlas" "$AOSP/device/atlas"
rsync -a "$ROOT/atlas/" "$AOSP/atlas/"
rsync -a "$ROOT/device/atlas/" "$AOSP/device/atlas/"
