# ARM64 GSI. Inherit AOSP's reference generic system image product intact.
# This target neither creates nor substitutes vendor/kernel/boot firmware.
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_arm64.mk)
$(call inherit-product, atlas/products/atlas_core.mk)

PRODUCT_NAME := atlas_gsi_arm64
PRODUCT_MODEL := Atlas OS Generic ARM64
