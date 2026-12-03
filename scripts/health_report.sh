#!/bin/bash
# Runs all checks and saves a combined report (use with cron)
source "$(dirname "$0")/common.sh"
D="$(dirname "$0")"
OUT="$LOG_DIR/health_report_$(date +%Y%m%d_%H%M).txt"
{ echo "HEALTH REPORT - $(date)"; bash "$D/system_info.sh"; bash "$D/disk_monitor.sh";
  bash "$D/resource_monitor.sh"; bash "$D/service_check.sh"; } > "$OUT" 2>&1
log INFO "Health report saved: $(basename "$OUT")"
