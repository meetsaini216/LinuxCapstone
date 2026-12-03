#!/bin/bash
# User management: list / add / delete / lock users (needs root for changes)
source "$(dirname "$0")/common.sh"
action=$1; user=$2
case "$action" in
  list)   echo "===== NORMAL USERS (UID >= 1000) ====="
          awk -F: '$3>=1000 && $3<65534 && $6 ~ /^\/home/ {printf "%-15s UID=%-6s HOME=%s\n",$1,$3,$6}' /etc/passwd ;;
  add)    [ -z "$user" ] && { echo "Usage: $0 add <username>"; exit 1; }
          if id "$user" &>/dev/null; then log WARN "User $user already exists"
          else useradd -m "$user" && log INFO "User $user created"; fi ;;
  delete) [ -z "$user" ] && { echo "Usage: $0 delete <username>"; exit 1; }
          userdel -r "$user" 2>/dev/null && log INFO "User $user deleted" || log WARN "Could not delete $user" ;;
  lock)   usermod -L "$user" && log INFO "User $user locked" ;;
  *)      echo "Usage: $0 {list|add|delete|lock} [username]" ;;
esac
