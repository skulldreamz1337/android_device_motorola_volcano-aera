# Display (main screen)
TARGET_SCREEN_DENSITY := 420
TARGET_SCREEN_HEIGHT := 2640
TARGET_SCREEN_WIDTH := 1080
AERA_THEME := portrait_hdpi
# Start at 60 Hz for the first boot; raise to 120 once everything works.
AERA_FRAMERATE := 60
# MediaTek LED class backlight. Real max_brightness is 16000 (checked on the phone; the dtb value 2047 was wrong).
# Verify on first boot: cat /sys/class/leds/lcd-backlight/max_brightness
AERA_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
AERA_MAX_BRIGHTNESS := 16000
AERA_DEFAULT_BRIGHTNESS := 8000
AERA_STATUS_ICONS_ALIGN := center
# CPU temperature sensor: set after first boot (thermal zones need root to list).

# Recovery UI and tools
AERA_DEFAULT_LANGUAGE := en
AERA_EXTRA_LANGUAGES := false
AERA_USE_TOOLBOX := true
AERA_EXCLUDE_APEX := true
AERA_INCLUDE_FASTBOOTD := true
AERA_INCLUDE_NTFS_3G := true
AERA_INCLUDE_FUSE_EXFAT := true
AERA_INCLUDE_FUSE_NTFS := true
AERA_INCLUDE_REPACKTOOLS := true
AERA_INCLUDE_RESETPROP := true
AERA_INCLUDE_LIBRESETPROP := true
AERA_INTERNAL_STORAGE_PATH := "/data/media/0"

# Touch: Goodix modules bundled in recovery/root/vendor/lib/modules/1.1
# (with their own modules.dep), in dependency order.
AERA_LOAD_VENDOR_MODULES := "sensors_class.ko mmi_relay.ko mmi_info.ko touchscreen_u_mmi.ko goodix_brl_u_mmi.ko goodix_gt96x_u_mmi.ko aw86927.ko"
AERA_LOAD_VENDOR_MODULES_EXCLUDE_GKI := true

# USB (our own init.recovery.usb.rc, MediaTek controller 11201000.usb0)
AERA_EXCLUDE_DEFAULT_USB_INIT := true
AERA_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true

AERA_OVERRIDE_SYSTEM_PROPS := \
    "ro.build.fingerprint=ro.vendor.build.fingerprint;ro.build.version.incremental"

# Encryption: off for the first build.

# Debug
TARGET_USES_LOGD := true
AERA_INCLUDE_LOGCAT := true
