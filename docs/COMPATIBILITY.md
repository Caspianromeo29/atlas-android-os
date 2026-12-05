# Compatibility and device research

The ARM64 GSI target is intended for devices that meet the relevant Android
Project Treble and VINTF requirements.

Compatibility depends on ABI, vendor interface versions, kernel, partition
layout, SELinux mappings, runtime requirements and boot-chain policies.
The original kernel and vendor implementation remain device-specific.

## Community validation

Device research is a contribution opportunity. The project has not yet
established a physical-device compatibility list or produced a verified
flashable image.

For owned and authorized test devices, record the ABI, Android/vendor versions,
Treble support, VINTF level, partition layout and boot-chain requirements.
Never erase partitions without a tested recovery procedure.

See the [official AOSP GSI guide](https://source.android.com/docs/setup/create/gsi)
for platform requirements. Share results with exact device information and
sanitized evidence; do not infer compatibility solely from a chipset or a
successful virtual boot.
