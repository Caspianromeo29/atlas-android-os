#!/usr/bin/env python3
"""Read-only host checks. No AOSP checkout, package installation or settings changes."""
import argparse
import os
import platform
import shutil
import sys
from pathlib import Path

MIN_DISK = 400_000_000_000
MIN_RAM = 32_000_000_000
SUPPORTED_ARCHES = {"x86_64", "aarch64", "arm64"}
REQUIRED = ("git", "repo", "python3", "rsync", "curl", "java", "make", "sha256sum", "realpath")

def collect(path, boot=False):
    ram = 0
    try:
        for line in Path("/proc/meminfo").read_text().splitlines():
            if line.startswith("MemTotal:"):
                ram = int(line.split()[1]) * 1024
                break
    except (OSError, ValueError):
        pass
    return dict(os=platform.system(), arch=platform.machine(), disk=shutil.disk_usage(path).free,
                ram=ram, cores=os.cpu_count(), missing=[t for t in REQUIRED if shutil.which(t) is None],
                kvm=os.access("/dev/kvm", os.R_OK | os.W_OK) if boot else None)

def evaluate(info, boot=False):
    errors = []
    if info["os"] != "Linux" or info["arch"] not in SUPPORTED_ARCHES:
        errors.append("Host requires Linux x86-64 or ARM64; detected {os} {arch}.".format(**info))
    if info["disk"] < MIN_DISK:
        errors.append("Need at least 400 GB free for a fresh AOSP checkout and build.")
    if info["ram"] < MIN_RAM:
        errors.append("Need at least 32 GB RAM by project policy; 64 GB recommended.")
    errors.extend("Missing required command: " + name for name in info["missing"])
    if boot and not info["kvm"]:
        errors.append("Virtual boot requires readable and writable /dev/kvm.")
    return errors

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", nargs="?", default=".")
    parser.add_argument("--boot", action="store_true", help="also check KVM for virtual boot")
    args = parser.parse_args()
    if not Path(args.directory).is_dir():
        parser.error("build directory does not exist: " + args.directory)
    info = collect(args.directory, args.boot)
    print("Host: {os} {arch}; CPU cores: {cores}".format(**info))
    print("Free storage: {disk} bytes; RAM: {ram} bytes".format(**info))
    for name in REQUIRED:
        print(("MISSING: " if name in info["missing"] else "OK: ") + name)
    print("KVM: " + ("accessible" if info["kvm"] else "unavailable") if args.boot else "KVM: not requested")
    errors = evaluate(info, args.boot)
    for error in errors:
        print("FAIL: " + error, file=sys.stderr)
    if not errors:
        print("Host preflight passed; Android build remains a separate test.")
        if info["arch"] != "x86_64":
            print("ARM64 host support is experimental; verify native AOSP host tools before compiling.")
    return int(bool(errors))

if __name__ == "__main__":
    sys.exit(main())
