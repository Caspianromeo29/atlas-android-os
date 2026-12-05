#!/usr/bin/env bash
set -eo pipefail
case "${1:-}" in
gsi) PRODUCT=atlas_gsi_arm64 ;;
cf) case "$(uname -m)" in
aarch64|arm64) PRODUCT=atlas_cf_arm64_only_phone ;;
x86_64) PRODUCT=atlas_cf_x86_64_only_phone ;;
*) exit 2 ;;
esac ;;
*) echo "Usage: tools/build.sh cf|gsi"; exit 2 ;;
esac
cd "${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
source build/envsetup.sh
lunch "${PRODUCT}-${ATLAS_RELEASE:-trunk_staging}-userdebug"
mkdir -p atlas-evidence
m nothing 2>&1 | tee "atlas-evidence/$PRODUCT-graph.log"
m -j"${ATLAS_JOBS:-8}" 2>&1 | tee "atlas-evidence/$PRODUCT-build.log"
OUT="$(get_build_var PRODUCT_OUT)"
test -s "$OUT/system.img"
sha256sum "$OUT/system.img" | tee "atlas-evidence/$PRODUCT.sha256"
