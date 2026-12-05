import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]

class ToolTests(unittest.TestCase):
    def test_adb_retry_checks_state_not_connect_exit(self):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d)
            adb = p / "adb"
            adb.write_text('#!/bin/sh\nif [ "$1" = connect ]; then echo connected; exit 0; fi\nn=$(cat "$COUNTER" 2>/dev/null || echo 0)\nn=$((n+1))\necho "$n" > "$COUNTER"\nif [ "$n" -ge 3 ]; then echo device; else echo offline; fi\n')
            adb.chmod(0o755)
            env = dict(os.environ, COUNTER=str(p / "count"))
            cmd = ['bash', '-c', 'source "$1"; atlas_wait_for_adb "$2" 127.0.0.1:6520 "$3" 0', '_', str(ROOT / 'tools/lib/cf-adb.sh'), str(adb)]
            failed = subprocess.run(cmd + ['2'], env=env, capture_output=True)
            self.assertNotEqual(failed.returncode, 0)
            (p / "count").unlink()
            passed = subprocess.run(cmd + ['3'], env=env, capture_output=True)
            self.assertEqual(passed.returncode, 0, passed.stderr)
            self.assertEqual((p / "count").read_text().strip(), "3")

    def test_manifest_revision_guard(self):
        with tempfile.TemporaryDirectory() as d:
            m = Path(d) / ".repo/manifests"
            m.mkdir(parents=True)
            def git(*args):
                subprocess.run(["git", "-C", str(m), *args], check=True, capture_output=True)
            git("init")
            git("-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid", "commit", "--allow-empty", "-m", "base")
            cmd = ["bash", str(ROOT / "tools/verify-aosp-revision.sh"), d]
            self.assertNotEqual(subprocess.run(cmd, capture_output=True).returncode, 0)
            git("tag", "android-16.0.0_r4")
            self.assertEqual(subprocess.run(cmd, capture_output=True).returncode, 0)
            git("-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid", "commit", "--allow-empty", "-m", "different")
            self.assertNotEqual(subprocess.run(cmd, capture_output=True).returncode, 0)

    def test_packaging_dynamic_path(self):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d)
            (p / "build").mkdir()
            (p / "different/output").mkdir(parents=True)
            img = p / "different/output/system.img"
            img.write_bytes(b"synthetic image")
            (p / "build/envsetup.sh").write_text('lunch() { [ "$1" = atlas_gsi_arm64-trunk_staging-userdebug ]; }\nget_build_var() { echo different/output; }\n')
            ev = p / "atlas-evidence"
            ev.mkdir()
            import hashlib
            (ev / "atlas_gsi_arm64-system.sha256").write_text(hashlib.sha256(img.read_bytes()).hexdigest() + "  " + str(img) + "\n")
            env = dict(os.environ, ATLAS_AOSP_DIR=d, ATLAS_RELEASE="trunk_staging", ATLAS_VARIANT="userdebug")
            cmd = ["bash", str(ROOT / "tools/package-gsi.sh"), str(p / "dist")]
            result = subprocess.run(cmd, env=env, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            import lzma
            self.assertEqual(lzma.decompress((p / "dist/atlas-gsi-arm64-UNVERIFIED.img.xz").read_bytes()), b"synthetic image")
            img.write_bytes(b"changed")
            self.assertNotEqual(subprocess.run(cmd, env=env, capture_output=True).returncode, 0)

if __name__ == "__main__":
    unittest.main()
