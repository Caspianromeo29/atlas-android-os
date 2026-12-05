#!/usr/bin/env bash
# Optional Cuttlefish boot smoke test. Requires matching host KVM architecture.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AOSP="${ATLAS_AOSP_DIR:-$HOME/atlas-work/aosp}"
[ -r /dev/kvm ] && [ -w /dev/kvm ] || { echo '/dev/kvm is not accessible' >&2; exit 1; }
[ -f "$AOSP/build/envsetup.sh" ] || { echo 'AOSP tree missing' >&2; exit 1; }
case "$(uname -m)" in
  aarch64|arm64) PRODUCT=atlas_cf_arm64_only_phone ;;
  x86_64) PRODUCT=atlas_cf_x86_64_only_phone ;;
  *) echo 'Unsupported Cuttlefish host architecture' >&2; exit 2;;
esac
cd "$AOSP"
set +u
# shellcheck disable=SC1091
source build/envsetup.sh
lunch "${PRODUCT}-${ATLAS_RELEASE:-trunk_staging}-${ATLAS_VARIANT:-userdebug}" >/dev/null
set -u
OUT="$(get_build_var PRODUCT_OUT)"
HOST_OUT="$(get_build_var HOST_OUT)"
LAUNCH="$HOST_OUT/bin/launch_cvd"
ADB="$HOST_OUT/bin/adb"
[ -x "$LAUNCH" ] || { echo "Missing Cuttlefish launcher: $LAUNCH" >&2; exit 1; }
[ -x "$ADB" ] || { echo "Missing adb: $ADB" >&2; exit 1; }
[ -s "$OUT/system.img" ] || { echo 'Build virtual target first' >&2; exit 1; }
EV="$AOSP/atlas-evidence/${PRODUCT}-boot"
mkdir -p "$EV"
"$LAUNCH" --daemon --report_anonymous_usage_stats=n --system_image_dir="$OUT" 2>&1 | tee "$EV/launcher.log"
# Only address an explicit local VM endpoint; never select a USB device implicitly.
SERIAL="${ATLAS_CF_ADB_SERIAL:-127.0.0.1:6520}"
[[ "$SERIAL" =~ ^127\.0\.0\.1:[0-9]+$ ]] || { echo 'Set a loopback Cuttlefish ADB endpoint only.' >&2; exit 2; }
"$ADB" connect "$SERIAL"
VM=("$ADB" -s "$SERIAL")
timeout 180 "${VM[@]}" wait-for-device
case "$PRODUCT" in
  atlas_cf_arm64_only_phone) EXPECTED_MODEL='Atlas OS Virtual Device ARM64' ;;
  atlas_cf_x86_64_only_phone) EXPECTED_MODEL='Atlas OS Virtual Device x86_64' ;;
esac
ACTUAL_MODEL="$("${VM[@]}" shell getprop ro.product.model | tr -d '\r')"
[ "$ACTUAL_MODEL" = "$EXPECTED_MODEL" ] || { echo "Unexpected VM model: $ACTUAL_MODEL" >&2; exit 1; }
for n in 1 2 3; do
  if [ "$n" -gt 1 ]; then "${VM[@]}" reboot; sleep 5; fi
  timeout 180 "${VM[@]}" wait-for-device
  pass=0
  for attempt in $(seq 1 90); do
    state="$("${VM[@]}" shell getprop sys.boot_completed 2>/dev/null | tr -d '' || true)"
    if [ "$state" = 1 ]; then pass=1; break; fi
    sleep 2
  done
  [ "$pass" = 1 ] || { echo "BOOT FAIL $n/3" | tee -a "$EV/summary.log"; exit 1; }
  echo "BOOT PASS $n/3" | tee -a "$EV/summary.log"
done
"${VM[@]}" shell getprop ro.product.model | tee "$EV/model.txt"
"${VM[@]}" shell getenforce | tee "$EV/selinux.txt"
"${VM[@]}" logcat -d > "$EV/logcat.txt" || true
printf 'Virtual boot verification completed. Evidence: %s
' "$EV"
