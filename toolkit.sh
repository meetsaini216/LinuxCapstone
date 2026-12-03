#!/bin/bash
# Linux Admin Toolkit - main menu
# Author: Meet (2601940065), MCA AI/ML
D="$(cd "$(dirname "$0")" && pwd)/scripts"
while true; do
  echo ""
  echo "======== LINUX ADMIN TOOLKIT ========"
  echo "1) System information"
  echo "2) Disk usage monitor"
  echo "3) CPU & memory monitor"
  echo "4) User management"
  echo "5) Backup a directory"
  echo "6) Clean old logs"
  echo "7) Service status check"
  echo "8) Full health report"
  echo "9) Exit"
  read -rp "Choose an option: " c
  case $c in
    1) bash "$D/system_info.sh" ;;
    2) bash "$D/disk_monitor.sh" ;;
    3) bash "$D/resource_monitor.sh" ;;
    4) read -rp "Action (list/add/delete/lock): " a; read -rp "Username (blank for list): " u
       bash "$D/user_manager.sh" "$a" "$u" ;;
    5) read -rp "Directory to back up (blank = sample_data): " s; bash "$D/backup.sh" $s ;;
    6) bash "$D/log_cleanup.sh" ;;
    7) bash "$D/service_check.sh" ;;
    8) bash "$D/health_report.sh" ;;
    9) echo "Goodbye!"; exit 0 ;;
    *) echo "Invalid option" ;;
  esac
done
