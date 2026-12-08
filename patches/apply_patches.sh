#!/usr/bin/env bash
# Re-apply volcano's local changes to AERA's source after a repo sync.
# Safe to run more than once: patches that are already applied are skipped.
set -euo pipefail
shopt -s nullglob

TOP="${ANDROID_BUILD_TOP:-$HOME/android/aera}"
HERE="$(cd "$(dirname "$0")" && pwd)"
REC="$TOP/bootable/recovery"

[ -d "$REC/.git" ] || { echo "ERROR: $REC is not a git repo" >&2; exit 1; }

for p in "$HERE"/bootable_recovery/*.patch; do
  name="$(basename "$p")"
  if git -C "$REC" apply --check -R "$p" 2>/dev/null; then
    echo "already applied: $name"
  elif git -C "$REC" apply --check "$p" 2>/dev/null; then
    git -C "$REC" apply "$p"
    echo "applied:         $name"
  else
    echo "ERROR: $name does not fit the current source; fix it by hand" >&2
    exit 1
  fi
done

# Drop the 4.6 MB Chinese fallback font from the ramdisk (patch 0002 points
# Chinese at NotoSansCJKjp instead). Moved, not deleted, so it can come back.
FONTS="$REC/aeraui/localization/fonts"
if [ -f "$FONTS/assets/wqy-microhei.ttf" ]; then
  mkdir -p "$FONTS/_excluded"
  mv "$FONTS/assets/wqy-microhei.ttf" "$FONTS/_excluded/"
  echo "moved:           wqy-microhei.ttf -> fonts/_excluded/"
else
  echo "already moved:   wqy-microhei.ttf"
fi
