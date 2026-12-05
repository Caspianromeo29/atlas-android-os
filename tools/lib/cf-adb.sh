#!/usr/bin/env bash
# Bounded ADB connection retry; source from boot-cf.sh.
atlas_wait_for_adb() {
  local adb="$1" serial="$2" attempts="${3:-30}" delay="${4:-2}" state
  local i
  for ((i=1; i<=attempts; i++)); do
    timeout 5 "$adb" connect "$serial" >&2 || true
    state="$(timeout 5 "$adb" -s "$serial" get-state 2>/dev/null | tr -d '\r' || true)"
    if [ "$state" = device ]; then return 0; fi
    if [ "$i" -lt "$attempts" ]; then sleep "$delay"; fi
  done
  echo "ADB endpoint $serial never reached device state after $attempts attempts." >&2
  return 1
}
