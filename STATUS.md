# Verification and development status

Atlas OS is **pre-alpha**. The original source package contained text representations
of files and explicitly reported no compilation or boots. This repository separates
those files and simplifies the project into a single overlay-based checkout.

| Claim | Status | Required evidence |
| --- | --- | --- |
| Files materialized into standalone paths | Yes | Repository tree |
| Offline syntax / contract checks | Run locally and record outputs | CI logs |
| AOSP `lunch` resolves all products | Not verified | Real `lunch` output |
| `m nothing` completes | Not verified | Real build log |
| `system.img` exists | Not verified | Image and SHA-256 |
| Cuttlefish boots | Not verified | Real `adb` and VM logs |
| ARM64 GSI works on a physical device | Not verified | Device-specific report and logs |

Do not infer build or boot success from the existence of scripts or configuration files.
Do not change a target status without preserving dated evidence. A booted generic virtual
image provides no evidence for proprietary physical hardware support.
