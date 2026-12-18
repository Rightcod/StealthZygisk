#!/system/bin/sh

set -e

MODDIR=${0%/*}

cd "$MODDIR"

create_ipc_dir() {
  mkdir -p "$1"
  chmod 711 "$1"
  chcon u:object_r:perf_rt_file:s0 "$1"
}

export TMP_PATH=/dev/socket/perf_rt
rm -rf "$TMP_PATH"

create_ipc_dir "$TMP_PATH"

# Reset module.prop to clean baseline before monitor updates status
cp "$MODDIR/module.prop.bak" "$MODDIR/module.prop"

CPU_ABIS_PROP1=$(getprop ro.system.product.cpu.abilist)
CPU_ABIS_PROP2=$(getprop ro.product.cpu.abilist)

if [ "${#CPU_ABIS_PROP2}" -gt "${#CPU_ABIS_PROP1}" ]; then
  CPU_ABIS=$CPU_ABIS_PROP2
else
  CPU_ABIS=$CPU_ABIS_PROP1
fi

if [[ "$CPU_ABIS" == *"arm64-v8a"* || "$CPU_ABIS" == *"x86_64"* ]]; then
  ./bin/perf_mon64 monitor &
else
  ./bin/perf_mon32 monitor &
fi

exit 0
