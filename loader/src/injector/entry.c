#include "daemon.h"
#include "logging.h"
#include "misc.h"

#include <sys/stat.h>

#include "hook.h"
#include "ptrace_clear.h"

__attribute__((visibility("default")))
void entry(void *addr, size_t size, int tango_flag, int clear_ptrace_msg) {
  LOGD("PerfRT%s loaded (%s)", tango_flag ? " [T]" : "", ZKSU_VERSION);

  start_addr = addr;
  block_size = size;

  struct stat self_stat;
  if (stat("/data/adb/modules/sysnote_rt/lib" LP_SELECT("", "64") "/libperf_rt.so", &self_stat) != 0) {
    PLOGE("Failed to stat self library");

    return;
  }

  self_dev = self_stat.st_dev;
  self_ino = self_stat.st_ino;

  LOGD("start plt hooking");
  hook_functions();

  if (clear_ptrace_msg) {
    LOGD("Stale ptrace_message detected, sending seccomp event");

    perform_ptrace_message_clear();
  }

  if (!rezygiskd_zygote_injected()) {
    LOGE("PerfSvcd is not running");

    return;
  }

  LOGD("Zygisk library execution done, addr: %p, size: %zu", addr, size);
}
