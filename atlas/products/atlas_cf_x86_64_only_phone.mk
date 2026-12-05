# x86_64 Cuttlefish host fallback for testing the same hardware-neutral Atlas layer.
$(call inherit-product, device/google/cuttlefish/vsoc_x86_64_only/phone/aosp_cf.mk)
$(call inherit-product, atlas/products/atlas_core.mk)

PRODUCT_NAME := atlas_cf_x86_64_only_phone
PRODUCT_MODEL := Atlas OS Virtual Device x86_64
