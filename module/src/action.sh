#!/system/bin/sh

echo "=== StealthZygisk Status ==="
echo "PID 1 TracerPid: $(awk '/^TracerPid:/{print $2}' /proc/1/status 2>/dev/null)"
echo "perf_svcd64: $(pidof perf_svcd64 || echo none)"
echo "perf_svcd32: $(pidof perf_svcd32 || echo none)"
echo "perf_mon64:  $(pidof perf_mon64 || echo none)"
if [ -f /dev/socket/perf_rt/status.json ]; then
  echo "--- status.json ---"
  cat /dev/socket/perf_rt/status.json
fi
echo "==========================="
