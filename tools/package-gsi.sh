#!/usr/bin/env bash
# Compress and checksum a previously built GSI. No hardware compatibility claims.
set -euo pipefail
AOSP="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTDIR="${1:-$ROOT/dist}"
IMAGE="$AOSP/out/target/product/generic_arm64/system.img"
# On some AOSP revisions PRODUCT_OUT may differ; use get_build_var if needed.
[ -s "$IMAGE" ] || { echo "Missing $IMAGE; find actual output via get_build_var PRODUCT_OUT" >&2; exit 1; }
mkdir -p "$OUTDIR"
DEST="$OUTDIR/atlas-gsi-arm64-UNVERIFIED.img.xz"
xz -T0 -6 -c "$IMAGE" > "$DEST"
(cd "$OUTDIR" && sha256sum "$(basename "$DEST")" > "$(basename "$DEST").sha256")
cat > "$OUTDIR/README.txt" <<EOF
Atlas OS ARM64 Generic System Image — EXPERIMENTAL
Source base: AOSP android-16.0.0_r4
Status: Image compiled, but not boot- or device-verified by this packaging step.
Compatibility with any physical device is unverified.
Read docs/COMPATIBILITY.md before considering installation.
EOF
printf 'Packaged: %s
' "$DEST"
