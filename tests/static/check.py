from pathlib import Path
import subprocess
root = Path(__file__).resolve().parents[2]
for p in (root / "tools").glob("*.sh"):
    subprocess.run(["bash", "-n", str(p)], check=True)
for d, name in [("cf_arm64","atlas_cf_arm64_only_phone"),("cf_x86_64","atlas_cf_x86_64_only_phone"),("gsi_arm64","atlas_gsi_arm64")]:
    assert name in (root / "device/atlas" / d / "AndroidProducts.mk").read_text()
    assert "PRODUCT_NAME := " + name in (root / "atlas/products" / (name+".mk")).read_text()
core = (root / "atlas/products/atlas_core.mk").read_text()
for token in ("BOARD_", "TARGET_COPY_OUT_VENDOR", "device/google/cuttlefish"):
    assert token not in core
print("Offline checks passed; AOSP compilation and boot are unverified.")
