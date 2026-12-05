# Build guide (experimental)

## Host prerequisites

- Ubuntu Linux 24.04 is the reference platform for the build scripts.
- Recommended: 64 GB memory, 400+ GB free SSD, 8+ CPU cores, reliable internet.
- `git`, `repo`, Python 3, `curl`, `rsync`, Java and AOSP host prerequisites.
- Cuttlefish boot testing also requires accessible KVM and installed host tools.

Use the [official AOSP build documentation](https://source.android.com/docs/setup/build/building)
for host package installation and system requirements. Verify package versions against
the selected AOSP release instead of assuming every dependency is stable.

## Workspaces

The repository is **not** the AOSP checkout. It is an overlay containing Atlas-specific
files. The build script initializes AOSP under `ATLAS_AOSP_DIR` (by default,
`$HOME/atlas-work/aosp`) and copies only the necessary Atlas files there.
This avoids placeholder Git URLs and multiple empty project repositories.

```bash
export ATLAS_AOSP_DIR="$HOME/atlas-work/aosp"
export ATLAS_RELEASE=trunk_staging
export ATLAS_VARIANT=userdebug
export ATLAS_JOBS=8

# First validate repository-owned code.
python3 tests/static/check.py

# Fetch AOSP android-16.0.0_r4, stage Atlas files, configure and build GSI.
./tools/bootstrap.sh --target gsi

# Separate virtual build (automatically chooses the host's architecture).
./tools/bootstrap.sh --target cf --skip-sync

# Attempt VM boot only with working KVM and Cuttlefish host binaries.
./tools/bootstrap.sh --target cf --skip-sync --boot
```

`--target all` compiles both targets sequentially, but does not boot unless `--boot`
is specified. `--skip-sync` requires an already cloned AOSP checkout.

## Expected artifacts

Files are written by the AOSP build system to its `out/target/product/<device>/`
directory. Script logs and hashes are stored in `$ATLAS_AOSP_DIR/atlas-evidence/`.
No outputs are included with this repository. Use `file`, `sha256sum`, and actual
build logs to establish what exists before distributing anything.

## Known limitations

Product inheritance and lunch strings have not been compiled against the target AOSP
tag. If the AOSP product paths have moved, resolve the error against that exact checkout,
commit the fix, and provide validation logs. The build helper cannot manufacture missing
proprietary drivers or physical-device boot permissions.
