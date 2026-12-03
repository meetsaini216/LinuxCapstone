#!/bin/bash
# Checks whether important services/processes are running
source "$(dirname "$0")/common.sh"
echo "===== SERVICE STATUS ====="
for s in $SERVICES; do
  if command -v systemctl &>/dev/null && systemctl is-active --quiet "$s" 2>/dev/null; then
    log INFO "Service $s is RUNNING"
  elif pgrep -x "${s}d" &>/dev/null || pgrep -x "$s" &>/dev/null; then
    log INFO "Service $s is RUNNING"
  else
    log WARN "Service $s is NOT running"
  fi
done
