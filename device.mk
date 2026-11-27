# A/B with Virtual A/B
AB_OTA_UPDATER := true
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Emulated storage and GSI keys
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk)

PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier \
    f2fs_io \
    check_f2fs

# fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_CHARACTERISTICS := nosdcard

# Recovery ramdisk files
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(DEVICE_PATH)/recovery/root/,$(TARGET_COPY_OUT_RECOVERY)/root/)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

PRODUCT_PROPERTY_OVERRIDES += persist.sys.fuse.passthrough.enable=true

# API levels: volcano launched on Android 16 (ro.product.first_api_level=36);
# its vendor side is built on Android 14 (volcano_g_vext/volcano:14).
PRODUCT_SHIPPING_API_LEVEL := 36
BOARD_SHIPPING_API_LEVEL := 34
SHIPPING_API_LEVEL := 36

# Prebuilt kernel has no readable config; recovery carries no kernel anyway.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

# 16 KB page-size check off: volcano runs a 4 KB-page GKI kernel, and AERA's
# prebuilt magiskboot is 4 KB-aligned (the check is only on because API level is 36).
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false
