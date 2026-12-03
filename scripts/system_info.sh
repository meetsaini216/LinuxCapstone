#!/bin/bash
# Shows basic system information
source "$(dirname "$0")/common.sh"
echo "===== SYSTEM INFORMATION ====="
echo "Hostname   : $(hostname)"
echo "OS         : $(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '\"')"
echo "Kernel     : $(uname -r)"
echo "Uptime     : $(uptime -p 2>/dev/null || uptime)"
echo "CPU Cores  : $(nproc)"
echo "Total RAM  : $(free -h | awk '/Mem:/ {print $2}')"
echo "Logged User: $(whoami)"
log INFO "System info report generated"
