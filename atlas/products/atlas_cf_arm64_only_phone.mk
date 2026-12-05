# AOSP Cuttlefish ARM64 target with the common Atlas distribution layer.
# Reuse the upstream reference product, including its HALs and board configuration.
$(call inherit-product, device/google/cuttlefish/vsoc_arm64_only/phone/aosp_cf.mk)
$(call inherit-product, atlas/products/atlas_core.mk)

PRODUCT_NAME := atlas_cf_arm64_only_phone
PRODUCT_MODEL := Atlas OS Virtual Device ARM64
