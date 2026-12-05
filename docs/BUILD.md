# Developer build guide

This guide provides an entry point for developers with an AOSP-capable build
environment. Build integration is the next project milestone; the commands
below are intended for validation and have not yet been exercised against
the reference AOSP checkout.

## Host prerequisites

- Ubuntu Linux 24.04 reference platform.
- Recommended: 64 GB RAM, 400+ GB free SSD, 8+ CPU cores and reliable internet.
- Git, Android `repo`, Python 3, curl, rsync, Java and AOSP host prerequisites.
- Cuttlefish boot testing also requires accessible KVM and matching host tools.

Follow the [official AOSP build documentation](https://source.android.com/docs/setup/build/building)
for release-specific dependencies.

## Workspace and commands

Atlas OS is a source overlay, not a complete AOSP checkout. The bootstrap
script initializes AOSP in `ATLAS_AOSP_DIR` and stages the Atlas source files.

```bash
export ATLAS_AOSP_DIR="$HOME/atlas-work/aosp"
export ATLAS_RELEASE=trunk_staging
export ATLAS_VARIANT=userdebug
export ATLAS_JOBS=8

python3 tests/static/check.py
./tools/bootstrap.sh --target gsi
./tools/bootstrap.sh --target cf --skip-sync
./tools/bootstrap.sh --target cf --skip-sync --boot
```

Use `--target all` to attempt both builds sequentially. Virtual boot testing
is optional via `--boot`. Use `--skip-sync` only with a prepared AOSP checkout.

## Expected artifacts and troubleshooting

A successful build should produce images in the AOSP output directory.
Logs and hashes are collected under `$ATLAS_AOSP_DIR/atlas-evidence/`.
If product resolution or compilation fails, inspect the first causal error
and compare the configuration against AOSP `android-16.0.0_r4`.

Please report results with the source revision, target and sanitized logs.
No physical-device driver support can be inferred from a virtual build.

## Dedicated build infrastructure

For a manually dispatched GitHub Actions build, see [Cloud and dedicated-runner builds](CLOUD-BUILD.md). Use graph-only validation before full image compilation. No runner is provisioned by the repository.

## Read-only host preflight

Run `./tools/preflight.sh /path/to/existing/build-directory` before a fresh checkout. Add `--boot` only when checking a dedicated virtual boot host. It reports resource and tool checks without requiring AOSP or modifying the host. Run `python3 tests/static/test_preflight.py` for the mocked checks.

## Setup and revision guard

Run `tools/install-prereqs.sh` to print suggested host setup commands. It does not execute package installation. Before staging, the manifest repository HEAD must match the pinned tag android-16.0.0_r4. If a shallow manifest checkout lacks the tag, fetch it from the official manifest remote, verify it, and retry. This guard is not proof that every checked-out project matches the manifest; retain `repo manifest -r` for build evidence.

ARM64 Linux is accepted by the host preflight for experimental native Cuttlefish development; the dedicated CI build remains x86-64. Native ARM64 AOSP compilation support must be checked independently. The packaging helper resolves PRODUCT_OUT via lunch and requires the recorded Atlas GSI image hash.
