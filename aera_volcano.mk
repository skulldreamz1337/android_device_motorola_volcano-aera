# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit some common recovery stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

DEVICE_PATH := device/motorola/volcano

$(call inherit-product, $(DEVICE_PATH)/device.mk)

PRODUCT_DEVICE := volcano
PRODUCT_NAME := twrp_volcano
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola razr 2026
PRODUCT_MANUFACTURER := motorola
