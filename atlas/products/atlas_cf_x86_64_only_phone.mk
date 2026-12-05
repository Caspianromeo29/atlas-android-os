# x86_64 Cuttlefish host fallback for testing the same hardware-neutral Atlas layer.
$(call inherit-product, device/google/cuttlefish/vsoc_x86_64_only/phone/aosp_cf.mk)
$(call inherit-product, atlas/products/atlas_core.mk)

# Mirror the release-controlled Cuttlefish mode for the Atlas alias.
PRODUCT_SOONG_ONLY := $(RELEASE_SOONG_ONLY_CUTTLEFISH)

PRODUCT_NAME := atlas_cf_x86_64_only_phone
PRODUCT_MODEL := Atlas OS Virtual Device x86_64
