<div align="center">

# Atlas OS

**An experimental, general-purpose Android 16 distribution.**

*AOSP foundation · ARM64 Generic System Image · Cuttlefish virtual device · reproducible build tooling*

![Status](https://img.shields.io/badge/status-pre--alpha-orange)
![Base](https://img.shields.io/badge/base-AOSP%20Android%2016-blue)
![Architecture](https://img.shields.io/badge/architecture-ARM64-informational)
![License](https://img.shields.io/badge/license-Apache--2.0-green)

</div>

> [!IMPORTANT]
> **This repository is an uncompiled source scaffold, not a downloadable operating system.**
> No Atlas OS build, virtual boot, or physical-device compatibility has been verified.
> The base revision and target-specific paths must be validated against a real AOSP checkout.

## Overview

Atlas OS is an open-source project exploring how to package a clean Android-based
system layer for multiple compatible devices. It builds on the Android Open Source
Project (AOSP) and keeps common system configuration separate from hardware-specific
boot, kernel, and vendor components.

**The system is generic, not universal.** An ARM64 Treble GSI can potentially use
compatible hardware interfaces already provided by a device's stock vendor image.
It cannot provide missing proprietary drivers, unlock a bootloader, or guarantee
that every ARM64 device will boot.

## Build targets

| Target | Purpose | Hardware dependencies | Verification |
| --- | --- | --- | --- |
| `atlas_gsi_arm64` | Android 16-based ARM64 GSI | Compatible stock vendor, kernel, and boot chain | Not built or booted |
| `atlas_cf_arm64_only_phone` | ARM64 Cuttlefish virtual development | ARM64 KVM host | Not built or booted |
| `atlas_cf_x86_64_only_phone` | x86_64 virtual development fallback | x86_64 KVM host | Not built or booted |

Virtual targets enable framework testing; the GSI is a distinct generic-system product.
Successful Cuttlefish boots do **not** prove compatibility with physical devices.

## Quick start

The scripts require a Linux machine with enough CPU, memory, storage, network access,
and the official Android `repo` tool. The reference AOSP revision is
`android-16.0.0_r4`, subject to upstream availability and compatibility validation.

```bash
# Validate this repository without downloading AOSP.
python3 tests/static/check.py

# Set up a separate AOSP source checkout (large download).
./tools/bootstrap.sh --target gsi

# With a suitable KVM-capable host, virtual builds and boot attempts are optional.
./tools/bootstrap.sh --target cf --boot
```

See [Build Guide](docs/BUILD.md) for prerequisites, requirements and detailed commands.
Do not run these commands expecting guaranteed success: they have not yet been exercised
against the pinned AOSP tree.

## Repository layout

```text
atlas/                 Hardware-independent product layer
  products/            AOSP product makefiles
device/atlas/           Product registration
hwdb/                  Target metadata and verification status
tools/                 Build, staging, virtual boot, packaging
tests/static/          Offline consistency checks
.github/workflows/     Repository-level lightweight CI
docs/                  Architecture, build, compatibility, roadmap
```

## Project status

| Stage | Status |
| --- | --- |
| Source package and Git layout | Provided |
| Offline consistency checks | Available; results are environment-specific |
| AOSP build graph resolution | Unverified |
| Compiled GSI image | Not produced |
| Cuttlefish successful boot | Not demonstrated |
| Physical-device compatibility | Unverified |

See [STATUS.md](STATUS.md) for evidence rules and [ROADMAP.md](ROADMAP.md) for milestones.

## Community and security

Contributions are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md).
For vulnerabilities, follow [SECURITY.md](SECURITY.md).
This project is independently maintained and is not affiliated with Google.

## Maintainer

[Caspianromeo29](https://github.com/Caspianromeo29)

## Licensing

Repository-authored content is distributed under the [Apache License 2.0](LICENSE),
except where separately indicated. AOSP components and third-party dependencies
retain their own licenses; the repository does not redistribute Google's entire AOSP tree.
