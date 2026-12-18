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
  CTL_BIN=./bin/perf_mon64
else
  CTL_BIN=./bin/perf_mon32
fi

# Wait asynchronously for perf_mon's built-in auto-detach (fires 2s after BOTH
# 64-bit and 32-bit Zygotes report injected) instead of aborting early while
# zygote64 is still finishing initialization.
(
  i=0
  while [ "$i" -lt 25 ]; do
    if ! pidof perf_mon64 >/dev/null 2>&1 && ! pidof perf_mon32 >/dev/null 2>&1; then
      break
    fi
    sleep 1
    i=$((i + 1))
  done

  if pidof perf_mon64 >/dev/null 2>&1 || pidof perf_mon32 >/dev/null 2>&1; then
    "$CTL_BIN" ctl exit >/dev/null 2>&1 || true
  fi

  chmod 0600 /dev/socket/perf_rt/status.json >/dev/null 2>&1 || true
) &

exit 0
