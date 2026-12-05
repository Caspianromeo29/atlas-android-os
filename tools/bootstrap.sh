#!/usr/bin/env bash
# Initialize a dedicated AOSP checkout, overlay Atlas source, and compile a target.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET=''
SYNC=1
BOOT=0
while [ "$#" -gt 0 ]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    --target=*) TARGET="${1#*=}"; shift ;;
    --skip-sync) SYNC=0; shift ;;
    --boot) BOOT=1; shift ;;
    -h|--help) echo 'Usage: tools/bootstrap.sh --target cf|gsi|all [--skip-sync] [--boot]'; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done
case "$TARGET" in cf|gsi|all) ;; *) echo 'Select --target cf|gsi|all' >&2; exit 2;; esac
export ATLAS_AOSP_DIR="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
if [ "$SYNC" = 1 ]; then
  command -v repo >/dev/null || { echo 'Install Android repo tool first.' >&2; exit 1; }
  mkdir -p "$ATLAS_AOSP_DIR"
  cd "$ATLAS_AOSP_DIR"
  if [ ! -d .repo ]; then
    repo init -u https://android.googlesource.com/platform/manifest -b refs/tags/android-16.0.0_r4
  fi
  repo sync -c -j"${ATLAS_SYNC_JOBS:-8}" --fail-fast
fi
"$ROOT/tools/stage-overlay.sh"
python3 "$ROOT/tests/static/check.py"
if [ "$TARGET" = all ]; then
  "$ROOT/tools/build.sh" cf
  "$ROOT/tools/build.sh" gsi
else
  "$ROOT/tools/build.sh" "$TARGET"
fi
if [ "$BOOT" = 1 ]; then
  [ "$TARGET" != gsi ] || { echo 'GSI has no standalone VM boot target.' >&2; exit 2; }
  "$ROOT/tools/boot-cf.sh"
fi
