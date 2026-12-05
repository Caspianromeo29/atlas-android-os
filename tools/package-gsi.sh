#!/usr/bin/env bash
# Compress and checksum a previously built GSI. No hardware compatibility claims.
set -euo pipefail
AOSP="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTDIR="${1:-$ROOT/dist}"
mkdir -p "$OUTDIR"
OUTDIR="$(realpath "$OUTDIR")"
[ -f "$AOSP/build/envsetup.sh" ] || { echo 'Missing AOSP checkout' >&2; exit 1; }
cd "$AOSP"
set +u
source build/envsetup.sh
lunch "atlas_gsi_arm64-${ATLAS_RELEASE:-trunk_staging}-${ATLAS_VARIANT:-userdebug}" >/dev/null
OUT="$(get_build_var PRODUCT_OUT)"
set -u
[ -n "$OUT" ] || { echo 'PRODUCT_OUT is empty' >&2; exit 1; }
IMAGE="$(realpath -e "$OUT/system.img")"
[ -s "$IMAGE" ] || { echo "Missing $IMAGE" >&2; exit 1; }
# Refuse to package an unrelated/stale image sharing the generic output path.
EVIDENCE="$AOSP/atlas-evidence/atlas_gsi_arm64-system.sha256"
[ -s "$EVIDENCE" ] || { echo 'Missing recorded Atlas GSI build hash; run tools/build.sh gsi first.' >&2; exit 1; }
read -r expected _ < "$EVIDENCE"
actual="$(sha256sum "$IMAGE")"
[ "${actual%% *}" = "$expected" ] || { echo 'Image differs from recorded Atlas GSI build.' >&2; exit 1; }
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
