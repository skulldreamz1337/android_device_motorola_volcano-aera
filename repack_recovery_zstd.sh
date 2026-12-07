#!/usr/bin/env bash
# Repack the built AERA recovery ramdisk fragment with zstd for volcano.
# Why: the build system can only make gzip, LZ4 or XZ ramdisks. gzip is too
# big for the volcano bootloader (about 36 MB limit), and the kernel can't
# unpack XZ. zstd -19 fits and boots.
# Flash the result from fastbootd:
#   fastboot flash vendor_boot_a:recovery <output>/recovery.cpio.zst
set -euo pipefail

TOP="${ANDROID_BUILD_TOP:-$HOME/android/aera}"
IMG="$TOP/out/target/product/volcano/vendor_boot.img"
UNPACK="$TOP/system/tools/mkbootimg/unpack_bootimg.py"
WORK="$HOME/aera-repack-$(date +%Y%m%d-%H%M%S)"
LIMIT=36000000

die() { echo "ERROR: $*" >&2; exit 1; }

[ -f "$IMG" ] || die "built image not found: $IMG"
[ -f "$UNPACK" ] || die "unpack tool not found: $UNPACK"
mkdir "$WORK" || die "could not create $WORK"

echo "Unpacking $IMG"
python3 "$UNPACK" --boot_img "$IMG" --out "$WORK/unpack" > "$WORK/unpack.log"

FRAG="$WORK/unpack/vendor-ramdisk-by-name/ramdisk_recovery"
[ -e "$FRAG" ] || die "no fragment named recovery in $IMG"
gzip -t "$FRAG" || die "recovery fragment is not gzip"

echo "Decompressing gzip"
gzip -dc "$FRAG" > "$WORK/recovery.cpio"
cpio -it < "$WORK/recovery.cpio" > "$WORK/recovery.list" 2>/dev/null
grep -qx 'init.recovery.mt6878.rc' "$WORK/recovery.list" \
  || die "init.recovery.mt6878.rc missing from ramdisk"

echo "Compressing with zstd -19"
zstd -19 -q "$WORK/recovery.cpio" -o "$WORK/recovery.cpio.zst"
zstd -t -q "$WORK/recovery.cpio.zst" || die "zstd test failed"

SIZE=$(stat -c %s "$WORK/recovery.cpio.zst")
[ "$SIZE" -le "$LIMIT" ] || die "zstd fragment is $SIZE bytes, over $LIMIT"

echo
echo "Done: $WORK/recovery.cpio.zst ($SIZE bytes)"
sha256sum "$WORK/recovery.cpio.zst"
echo
echo "Flash from fastbootd:"
echo "  fastboot flash vendor_boot_a:recovery $WORK/recovery.cpio.zst"
