#!/system/bin/sh

set -e

# Installed to /data/adb/service.d/snz_cleanup.sh so module.prop stays clean when disabled.
MODDIR=/data/adb/modules/sysnote_rt

if [ ! -f "$MODDIR/disable" ]; then
  exit 0
fi

cp "$MODDIR/module.prop.bak" "$MODDIR/module.prop"

exit 0
