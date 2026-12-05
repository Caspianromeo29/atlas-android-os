# Compatibility model

The ARM64 system image is intended for Android devices that satisfy the specific
Project Treble and VINTF requirements of the selected Android release.

**ARM64 alone is insufficient.** Actual compatibility also depends on vendor interface
versions, kernel, partitions, SELinux mappings, runtime requirements, and boot-chain
policies. The host's original vendor image and kernel remain device-specific.

There is currently no validated physical-device compatibility list. Never advertise
"runs on any Android device" or infer support from a model's chipset alone.

## Device-side checks

For an owned, authorized device, collect the ABI, Android/vendor versions, Treble
support, VINTF level, dynamic partition layout, and bootloader/AVB requirements.
Do not recommend erasing partitions without a tested recovery procedure.

Refer to the [AOSP GSI documentation](https://source.android.com/docs/setup/create/gsi)
for officially maintained prerequisites and installation concepts. The project
currently distributes no verified flashable images.
