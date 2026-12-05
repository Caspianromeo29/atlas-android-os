# AOSP integration record

Reference: android-16.0.0_r4.

## Source path review

The upstream [Cuttlefish product registry](https://android.googlesource.com/device/google/cuttlefish/+/refs/tags/android-16.0.0_r4/AndroidProducts.mk) maps the ARM64-only and x86_64-only virtual products to their corresponding phone/aosp_cf.mk files. The registry uses trunk_staging for listed userdebug lunch examples. Its tagged commit is 4d368849922b04124e66b1aad48f93b3209f3c8d.

The [tagged platform/build product directory](https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/target/product/) lists aosp_arm64.mk and gsi_release.mk. Tagged platform/build commit: b815dded1eafbf06191a6ae306956bb6ed6fb415.

These establish that the immediate product paths exist; they do not establish that the Atlas aliases resolve correctly. The exact leaf file contents could not be retrieved during this review. Current upstream HEAD's aosp_arm64.mk conditionally enables release settings based on TARGET_PRODUCT; the exact pinned version must be inspected before deciding whether Atlas needs explicit GSI release inheritance. Do not infer that the HEAD implementation is identical to the pinned tag.

## Remaining checks

On a synchronized checkout, stage Atlas and run lunch for all three Atlas targets. Inspect PRODUCT_DEVICE, PRODUCT_NAME, relevant GSI image flags and architecture with get_build_var. For each target run m nothing and retain the output, the pinned manifest, and source commit hashes. Review conditional product-name checks in inherited files. This source-path review is partial; issue #2 remains open until configuration correctness is established.
