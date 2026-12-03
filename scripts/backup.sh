#!/bin/bash
# Creates a compressed, timestamped backup of a directory
source "$(dirname "$0")/common.sh"
SRC=${1:-$BASE_DIR/sample_data}
[ -d "$SRC" ] || { log ERROR "Source $SRC not found"; exit 1; }
name="backup_$(basename "$SRC")_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$BACKUP_DIR/$name" -C "$(dirname "$SRC")" "$(basename "$SRC")" \
  && log INFO "Backup created: $name ($(du -h "$BACKUP_DIR/$name" | cut -f1))" \
  || log ERROR "Backup failed for $SRC"
# keep only latest 5 backups
ls -1t "$BACKUP_DIR"/backup_*.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm -f
