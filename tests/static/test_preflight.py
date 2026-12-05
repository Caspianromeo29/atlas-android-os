import importlib.util
from pathlib import Path
import unittest
from unittest.mock import patch

spec = importlib.util.spec_from_file_location("preflight", Path(__file__).resolve().parents[2] / "tools/preflight.py")
p = importlib.util.module_from_spec(spec)
spec.loader.exec_module(p)

class HostTests(unittest.TestCase):
    def setUp(self):
        self.good = dict(os="Linux", arch="x86_64", disk=p.MIN_DISK, ram=p.MIN_RAM, cores=16, missing=[], kvm=None)

    def test_compile_needs_no_kvm(self):
        self.assertEqual(p.evaluate(self.good), [])

    def test_arm64_hosts(self):
        for arch in ("aarch64", "arm64"):
            self.assertEqual(p.evaluate(dict(self.good, arch=arch)), [])
            self.assertEqual(p.evaluate(dict(self.good, arch=arch, kvm=True), boot=True), [])

    def test_unknown_arch(self):
        self.assertTrue(p.evaluate(dict(self.good, arch="riscv64")))

    def test_boot_needs_kvm(self):
        self.assertTrue(p.evaluate(self.good, boot=True))
        self.assertEqual(p.evaluate(dict(self.good, kvm=True), boot=True), [])

    def test_insufficient_resources(self):
        self.assertEqual(len(p.evaluate(dict(self.good, disk=1, ram=1))), 2)

    def test_wrong_host_and_missing_tools(self):
        self.assertEqual(len(p.evaluate(dict(self.good, os="Windows", missing=["repo", "java"]))), 3)

    def test_collect_does_not_probe_kvm_for_compile(self):
        with patch.object(p.shutil, "which", return_value="/mock/bin/tool"), patch.object(p.os, "access") as access:
            p.collect(".", boot=False)
            access.assert_not_called()

if __name__ == "__main__":
    unittest.main()
