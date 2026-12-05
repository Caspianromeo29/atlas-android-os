#!/usr/bin/env bash
# Build an Atlas AOSP target. Records actual logs and file hashes.
set -euo pipefail
WHICH="${1:?Usage: tools/build.sh cf|gsi}"; shift
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AOSP="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
[ -f "$AOSP/build/envsetup.sh" ] || { echo "Missing AOSP tree: $AOSP" >&2; exit 1; }
case "$WHICH" in
  gsi) PRODUCT=atlas_gsi_arm64 ;;
  cf)
    case "$(uname -m)" in
      aarch64|arm64) PRODUCT=atlas_cf_arm64_only_phone ;;
      x86_64) PRODUCT=atlas_cf_x86_64_only_phone ;;
      *) echo 'Unsupported Cuttlefish host architecture' >&2; exit 2;;
    esac ;;
  *) echo 'Expected cf or gsi' >&2; exit 2;;
esac
RELEASE="${ATLAS_RELEASE:-trunk_staging}"
VARIANT="${ATLAS_VARIANT:-userdebug}"
JOBS="${ATLAS_JOBS:-8}"
LOGDIR="$AOSP/atlas-evidence"
mkdir -p "$LOGDIR"
cd "$AOSP"
# AOSP shell setup is not guaranteed to work under nounset.
set +u
# shellcheck disable=SC1091
source build/envsetup.sh
if ! lunch "${PRODUCT}-${RELEASE}-${VARIANT}" >"$LOGDIR/${PRODUCT}-lunch.log" 2>&1; then
  cat "$LOGDIR/${PRODUCT}-lunch.log" >&2
  exit 1
fi
cat "$LOGDIR/${PRODUCT}-lunch.log"
set -u
printf 'Building %s against android-16.0.0_r4
' "$PRODUCT"
m nothing 2>&1 | tee "$LOGDIR/${PRODUCT}-graph.log"
if [ "${ATLAS_GRAPH_ONLY:-0}" = 1 ]; then
  echo "Build graph completed; image compilation was not requested."
  exit 0
fi
m -j"$JOBS" "$@" 2>&1 | tee "$LOGDIR/${PRODUCT}-build.log"
set +u
OUT="$(get_build_var PRODUCT_OUT)"
set -u
[ -s "$OUT/system.img" ] || { echo "Missing expected system image: $OUT/system.img" >&2; exit 1; }
IMAGE="$(realpath "$OUT/system.img")"
sha256sum "$IMAGE" | tee "$LOGDIR/${PRODUCT}-system.sha256"
printf '%s\n' "$IMAGE" > "$LOGDIR/${PRODUCT}-system.path"
echo "Built image in $OUT (not boot-verified)"
