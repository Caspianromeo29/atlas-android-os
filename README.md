<div align="center">

# Atlas OS

**A developer-focused, general-purpose operating system project based on Android 16.**

*AOSP foundation · ARM64 Generic System Image · Cuttlefish virtual development*

![Development](https://img.shields.io/badge/development-source%20preview-blue)
![Base](https://img.shields.io/badge/base-Android%2016-blue)
![Architecture](https://img.shields.io/badge/architecture-ARM64-informational)
![Static checks](https://github.com/Caspianromeo29/atlas-android-os/actions/workflows/ci.yml/badge.svg)
![License](https://img.shields.io/badge/license-Apache--2.0-green)

</div>

## Overview

Atlas OS explores a modular approach to Android distribution development. Built
around the Android Open Source Project (AOSP), its architecture separates a
common system layer from the kernel, boot chain and vendor interfaces required
by individual hardware platforms.

The goal is to provide a transparent foundation for developers interested in
Android portability, system integration and reproducible builds.

This repository is a **Developer Preview (source only)**, intended for engineers
who can build AOSP, investigate integration issues and contribute validation
results. The first compiled image and boot results are still pending; no
installable release is available.

## Why Atlas OS?

Atlas OS aims to make Android platform experimentation approachable by keeping
Atlas-specific source small, hardware-neutral and independently reviewable.
Rather than shipping separate ROM trees for each device, it explores a shared
system layer, explicit upstream inheritance, and evidence-driven portability.

These are design goals, not claims of unique features already delivered.
The immediate milestone is the first reproducible Android 16 build and boot
record. Follow the [open engineering tasks](https://github.com/Caspianromeo29/atlas-android-os/issues)
to help establish that foundation.

## Project focus

- A hardware-neutral common product layer.
- An ARM64 Project Treble Generic System Image (GSI) target.
- Independent Cuttlefish virtual targets for framework development.
- Build automation, offline consistency checks and reproducible evidence collection.
- A contribution-driven approach to platform and device validation.

## Build targets

| Target | Purpose | Requirements |
| --- | --- | --- |
| `atlas_gsi_arm64` | Generic Android system image | ARM64 device with compatible vendor, kernel and boot chain |
| `atlas_cf_arm64_only_phone` | ARM64 virtual development | ARM64 KVM host for boot testing |
| `atlas_cf_x86_64_only_phone` | x86-64 virtual development | x86-64 KVM host for boot testing |

Generic does not mean universal: physical compatibility depends on the device's
existing hardware interfaces and boot policies. Virtual testing and physical
device validation are separate milestones.

## Get started

Use a dedicated Linux AOSP build host with adequate memory, storage, internet
access and the Android `repo` tool. The reference AOSP revision is
`android-16.0.0_r4`.

```bash
git clone https://github.com/Caspianromeo29/atlas-android-os.git
cd atlas-android-os

# Run repository-level consistency checks.
python3 tests/static/check.py

# Attempt the ARM64 GSI build.
./tools/bootstrap.sh --target gsi

# Alternatively, build and attempt to boot the host-matched virtual target.
./tools/bootstrap.sh --target cf --boot
```

See the [Build Guide](docs/BUILD.md) for host prerequisites, environment
configuration and troubleshooting. The build commands are provided for developer
validation and have not yet been exercised against the reference AOSP tree.

## Repository layout

```text
atlas/                 Common product configuration
  products/            AOSP product definitions
device/atlas/           Product registration
hwdb/                  Target metadata
tools/                 Source staging, build, boot and packaging
tests/static/          Offline consistency checks
.github/workflows/     Repository-level CI
docs/                  Architecture, build and compatibility guides
```

## Help shape Atlas OS

Developers with an AOSP-capable build environment are particularly welcome.
Start with a virtual target or the GSI build, then share the outcome through
an issue or pull request. Successful results and actionable failure reports
are equally useful.

Priority contribution areas include Android 16 product integration, build
automation, Cuttlefish boot validation, Treble compatibility research and
system security.

See [CONTRIBUTING.md](CONTRIBUTING.md) for report guidelines,
[ROADMAP.md](ROADMAP.md) for milestones and [STATUS.md](STATUS.md) for the
technical validation record.

## Documentation

| Guide | Purpose |
| --- | --- |
| [Architecture](docs/ARCHITECTURE.md) | System design and target separation |
| [Build guide](docs/BUILD.md) | Host setup and build commands |
| [Cloud builds](docs/CLOUD-BUILD.md) | Manual GitHub Actions build on dedicated infrastructure |
| [Compatibility](docs/COMPATIBILITY.md) | Hardware requirements and test reporting |
| [Release engineering](docs/RELEASES.md) | Evidence and release requirements |
| [Security](SECURITY.md) | Responsible reporting and security principles |

## Maintainer

[Caspianromeo29](https://github.com/Caspianromeo29)

## License

Repository-authored content is distributed under the [Apache License 2.0](LICENSE),
except where separately indicated. AOSP and third-party components retain their
respective licenses. Atlas OS is independently maintained and is not affiliated
with Google.
