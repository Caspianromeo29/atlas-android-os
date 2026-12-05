# ARM64 GSI. Inherit AOSP's reference generic system image product intact.
# This target neither creates nor substitutes vendor/kernel/boot firmware.
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_arm64.mk)
# The upstream aosp_arm64 name gate does not run for the Atlas alias.
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := relaxed
MODULE_BUILD_FROM_SOURCE ?= true
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_release.mk)
PRODUCT_SOONG_DEFINED_SYSTEM_IMAGE := aosp_system_image
USE_SOONG_DEFINED_SYSTEM_IMAGE := true
# Do not set obsolete Treble/property override variables. GSI release
# configuration and current AOSP vendor-interface policy supply the baseline.
$(call inherit-product, atlas/products/atlas_core.mk)

PRODUCT_NAME := atlas_gsi_arm64
PRODUCT_MODEL := Atlas OS Generic ARM64
