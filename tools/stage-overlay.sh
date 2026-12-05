#!/usr/bin/env bash
# Copy Atlas-specific source modules into an existing AOSP checkout.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AOSP="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
[ -f "$AOSP/build/envsetup.sh" ] || { echo "No AOSP checkout at $AOSP" >&2; exit 1; }
"$ROOT/tools/verify-aosp-revision.sh" "$AOSP"
command -v rsync >/dev/null || { echo 'rsync required' >&2; exit 1; }
mkdir -p "$AOSP/atlas" "$AOSP/device/atlas"
rsync -a --delete "$ROOT/atlas/" "$AOSP/atlas/"
rsync -a --delete "$ROOT/device/atlas/" "$AOSP/device/atlas/"
printf 'Staged Atlas source into %s
' "$AOSP"
