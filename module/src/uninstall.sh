#!/system/bin/sh

rm -rf /dev/socket/perf_rt /data/adb/rezygisk
rm -f /data/adb/service.d/snz_cleanup.sh /data/adb/service.d/rezygisk.sh

rmdir /data/adb/service.d >/dev/null 2>&1 || true

exit 0
