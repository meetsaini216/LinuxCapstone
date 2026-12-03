#!/bin/bash
# Shared helpers
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$BASE_DIR/config/toolkit.conf"
LOG_DIR="$BASE_DIR/logs"; BACKUP_DIR="$BASE_DIR/backups"
mkdir -p "$LOG_DIR" "$BACKUP_DIR"
LOG_FILE="$LOG_DIR/toolkit.log"
log() { echo "$(date '+%Y-%m-%d %H:%M:%S') [$1] $2" | tee -a "$LOG_FILE"; }
