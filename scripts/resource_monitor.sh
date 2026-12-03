#!/bin/bash
# Monitors CPU and memory usage
source "$(dirname "$0")/common.sh"
echo "===== CPU & MEMORY MONITOR ====="
cores=$(nproc)
load=$(awk '{print $1}' /proc/loadavg)
cpu=$(awk -v l="$load" -v c="$cores" 'BEGIN{printf "%.0f", (l/c)*100}')
mem=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
echo "Load average : $load ($cores cores) -> CPU ~ ${cpu}%"
echo "Memory used  : ${mem}%"
[ "$cpu" -ge "$CPU_THRESHOLD" ] && log ALERT "High CPU: ${cpu}%" || log INFO "CPU OK: ${cpu}%"
[ "$mem" -ge "$MEM_THRESHOLD" ] && log ALERT "High memory: ${mem}%" || log INFO "Memory OK: ${mem}%"
echo "--- Top 5 processes by memory ---"
ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -6
