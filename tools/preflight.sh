#!/usr/bin/env bash
# Non-destructive preflight for a fresh AOSP checkout on a dedicated Linux host.
set -euo pipefail
where="${1:-$PWD}"
[ -d "$where" ] || { echo "Build directory does not exist: $where" >&2; exit 2; }
[ "$(uname -s)" = Linux ] && [ "$(uname -m)" = x86_64 ] || {
  echo 'This CI recipe requires an x86-64 Linux build host.' >&2; exit 1;
}
failed=0
for tool in git repo python3 rsync curl java make sha256sum realpath; do
  if command -v "$tool" >/dev/null; then echo "OK: $tool"; else echo "Missing: $tool"; failed=1; fi
done
disk="$(df -B1 --output=avail "$where" | tail -1 | tr -d ' ')"
ram="$(awk '/^MemTotal:/ {print $2 * 1024; exit}' /proc/meminfo | xargs printf '%.0f')"
printf 'Available disk bytes: %s\nHost RAM bytes: %s\nCPU cores: %s\n' "$disk" "$ram" "$(nproc)"
if [ "$disk" -lt 400000000000 ]; then echo 'Need at least 400 GB free for fresh AOSP checkout and build.'; failed=1; fi
if [ "$ram" -lt 32000000000 ]; then echo 'CI policy: at least 32 GB RAM; 64 GB recommended.'; failed=1; fi
if [ "$failed" != 0 ]; then exit 1; fi
echo 'Host preflight passed; this does not establish AOSP build success.'
