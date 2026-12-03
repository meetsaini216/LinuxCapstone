#!/bin/bash
# Checks disk usage of each partition against threshold
source "$(dirname "$0")/common.sh"
echo "===== DISK USAGE MONITOR (threshold ${DISK_THRESHOLD}%) ====="
df -h -x tmpfs -x devtmpfs -x overlay 2>/dev/null | awk 'NR>1' | while read -r fs size used avail pct mount; do
  p=${pct%\%}
  if [ "$p" -ge "$DISK_THRESHOLD" ]; then
    log ALERT "Disk $mount at ${pct} (above ${DISK_THRESHOLD}%)"
  else
    printf "%-20s %6s used of %6s  -> OK\n" "$mount" "$pct" "$size"
  fi
done
log INFO "Disk check completed"
