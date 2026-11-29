# AERA Recovery device tree for the Motorola razr 2026 (volcano)

- SoC: MediaTek Dimensity 7300 (MT6878)
- Model: XT2657-3
- Recovery lives in the **recovery ramdisk of vendor_boot** (no recovery partition).
- Based on stock firmware W3WCS36.20-55-4-3.

## Stock files in this tree (from W3WCS36.20-55-4-3)
- `prebuilt/kernel` : kernel from stock boot.img (LZ4)
- `prebuilt/dtb/volcano.dtb` : dtb from stock vendor_boot.img (DT table)
- `recovery/root/vendor/lib/modules/1.1/*.ko` : touch modules from vendor_dlkm
- `recovery/root/vendor/firmware/*.bin` : Goodix touch firmware from vendor

## Build
```
export AERA_BUILD_DEVICE=volcano
source build/envsetup.sh
lunch twrp_volcano-bp2a-eng
mka adbd vendorbootimage
```

## Status
First build: boot, display and touch. No decryption yet.
