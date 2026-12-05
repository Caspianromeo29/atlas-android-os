<div align="center">

# Atlas OS

**An experimental, general-purpose Android 16 distribution.**

AOSP foundation · ARM64 Generic System Image · Cuttlefish virtual development

![Status](https://img.shields.io/badge/status-pre--alpha-orange)
![Base](https://img.shields.io/badge/base-Android%2016-blue)
![Architecture](https://img.shields.io/badge/architecture-ARM64-informational)

</div>

> [!IMPORTANT]
> Atlas OS is in pre-alpha development. No compiled image, successful boot or physical-device compatibility has been verified.

## Overview

Atlas OS explores a modular Android system layer based on the Android Open Source Project (AOSP). Its design separates common system configuration from hardware-specific kernel, boot and vendor components.

## Architecture

| Planned target | Purpose |
| --- | --- |
| `atlas_gsi_arm64` | ARM64 Project Treble Generic System Image |
| `atlas_cf_arm64_only_phone` | ARM64 Cuttlefish virtual development |
| `atlas_cf_x86_64_only_phone` | x86-64 virtual development fallback |

The reference AOSP revision is `android-16.0.0_r4`, pending validation against an upstream checkout. Generic does not mean universal: physical-device support depends on compatible vendor interfaces, kernel and boot chain.

## Development roadmap

- Publish the modular source scaffold and build tooling.
- Validate product registration and the AOSP build graph.
- Compile the generic system image and virtual targets.
- Record repeatable virtual boot results and image hashes.
- Document verified compatibility and security limitations.

## Project status

Source preparation is underway. Build and boot verification are pending. No installable release is available.

## Maintainer

[Caspianromeo29](https://github.com/Caspianromeo29)

## Licensing

The intended license for repository-authored code is Apache 2.0. Upstream AOSP and third-party components retain their respective licenses. Atlas OS is an independent project and is not affiliated with Google.
