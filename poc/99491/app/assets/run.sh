#!/system/bin/sh
# CVE-2026-99491 S26U (SM-S948U) one-shot runner.
# Runs the exploit binary staged by the app. The binary handles:
#  - wacom HID UAF -> cred/cap patch (CAP_SYS_MODULE)
#  - pinned-module SHA/KMI/manager gating
#  - ko_patch + finit_module(allow_shell=1)
#  - ksud stage/install + su verification + SELinux enforcing restore
set -eu

D=$(cd "$(dirname "$0")" && pwd)
cd "$D"
export TMPDIR="$D"

log() { echo "$*"; }

log "[*] CVE-2026-99491 S26U"
log "[*] uname=$(uname -r)"
log "[*] uid=$(id -u) ctx=$(cat /proc/self/attr/current 2>/dev/null || echo unknown)"

if [ ! -x "$D/s26u_99491" ]; then
  log "FAIL=missing_binary"
  exit 1
fi
if [ ! -f "$D/ko-syms.txt" ]; then
  log "FAIL=missing_ko_syms"
  exit 1
fi
if [ ! -f "$D/ksu_module.bin" ]; then
  log "FAIL=missing_pinned_module"
  exit 1
fi

export CVE99491_MODULE="$D/ksu_module.bin"
export CVE99491_SYMS="$D/ko-syms.txt"
export CVE99491_KSUD_STAGE="$D/ksud"

# Run exploit. It prints ROOT DONE on success.
"$D/s26u_99491" 2>&1
rc=$?
if [ $rc -ne 0 ]; then
  log "FAIL=exploit_rc_$rc"
  exit "$rc"
fi
exit 0
