#!/usr/bin/env python3
"""Exercise build shell state with a mock AOSP checkout, not Android binaries."""
import os
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
with tempfile.TemporaryDirectory() as tmp:
    p = Path(tmp)
    (p / "build").mkdir()
    (p / "out").mkdir()
    (p / "build/envsetup.sh").write_text("""lunch() { export MOCK_SELECTED="$1"; }
m() {
  [[ "${MOCK_SELECTED:-}" == atlas_gsi_arm64-trunk_staging-userdebug ]] || return 19
  if [[ "$1" != nothing ]]; then printf 'fixture only' > out/system.img; fi
}
get_build_var() { [[ "$1" == PRODUCT_OUT ]] && printf '%s/out\\n' "$PWD"; }
""")
    env = dict(os.environ, ATLAS_AOSP_DIR=tmp, ATLAS_RELEASE="trunk_staging",
               ATLAS_VARIANT="userdebug", ATLAS_JOBS="1")
    subprocess.run(["bash", str(root / "tools/build.sh"), "gsi"], env=env, check=True)
    assert (p / "atlas-evidence/atlas_gsi_arm64-system.sha256").is_file()
    (p / "build/envsetup.sh").write_text("lunch() { return 23; }\nm() { touch unexpected-build; }\n")
    failed = subprocess.run(["bash", str(root / "tools/build.sh"), "gsi"], env=env)
    assert failed.returncode != 0 and not (p / "unexpected-build").exists()
print("Mock build-shell regression passed (no Android compilation performed).")
