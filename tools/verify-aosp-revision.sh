#!/usr/bin/env bash
# Check the manifest repository itself, not XML fragments or an inferred revision.
set -euo pipefail
AOSP="${1:?Usage: verify-aosp-revision.sh AOSP_DIRECTORY}"
MANIFESTS="$AOSP/.repo/manifests"
TAG=android-16.0.0_r4
expected="$(git -C "$MANIFESTS" rev-parse --verify "refs/tags/$TAG^{commit}" 2>/dev/null)" || {
  echo "Cannot verify manifest tag $TAG. Fetch the official tag in .repo/manifests and retry." >&2
  exit 1
}
actual="$(git -C "$MANIFESTS" rev-parse --verify HEAD)"
[ "$actual" = "$expected" ] || {
  echo "Manifest checkout $actual does not match $TAG ($expected). Reinitialize and sync the pinned manifest." >&2
  exit 1
}
echo "Manifest revision matches $TAG ($actual). Individual project revisions still require validation."
