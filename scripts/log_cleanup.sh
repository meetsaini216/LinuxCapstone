#!/bin/bash
# Deletes old log files and reports space freed
source "$(dirname "$0")/common.sh"
TARGET=${1:-$LOG_DIR}
echo "===== LOG CLEANUP (older than $LOG_RETENTION_DAYS days in $TARGET) ====="
files=$(find "$TARGET" -name "*.log" -type f -mtime +"$LOG_RETENTION_DAYS" ! -name toolkit.log)
if [ -z "$files" ]; then log INFO "No old logs to remove"; exit 0; fi
echo "$files" | while read -r f; do echo "Removing: $(basename "$f")"; rm -f "$f"; done
log INFO "Removed $(echo "$files" | wc -l) old log file(s)"
