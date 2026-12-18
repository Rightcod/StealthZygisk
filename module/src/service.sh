#!/system/bin/sh

MODDIR=${0%/*}

cd "$MODDIR"

CPU_ABIS_PROP1=$(resetprop ro.system.product.cpu.abilist)
CPU_ABIS_PROP2=$(resetprop ro.product.cpu.abilist)

if [ "${#CPU_ABIS_PROP2}" -gt "${#CPU_ABIS_PROP1}" ]; then
  CPU_ABIS=$CPU_ABIS_PROP2
else
  CPU_ABIS=$CPU_ABIS_PROP1
fi

if [[ "$CPU_ABIS" == *"arm64-v8a"* || "$CPU_ABIS" == *"x86_64"* ]]; then
  ./bin/perf_mon64 ctl exit >/dev/null 2>&1 || true
else
  ./bin/perf_mon32 ctl exit >/dev/null 2>&1 || true
fi

chmod 0600 /dev/socket/perf_rt/status.json >/dev/null 2>&1 || true

exit 0
