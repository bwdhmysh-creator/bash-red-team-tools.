#!/bin/bash

# ---------- Colors ----------
GREEN="\033[0;32m"
RED="\033[0;31m"
BLUE="\033[0;34m"
NC="\033[0m"

# ---------- Helper: separator ----------
separator() {
    printf '%0.s-' {1..60}; echo
}

# ---------- Banner ----------
print_banner() {
    separator
    printf "${BLUE}%s${NC}\n" "  RED TEAM PORT SCANNER  v1.0"
    printf "${BLUE}%s${NC}\n" "  Structured Output Module"
    separator
}

# ---------- Main ----------
ip="${1:-127.0.0.1}"
ports=(21 22 80 443 3306 8080)
open_count=0
closed_count=0

print_banner
printf "${BLUE}%s${NC} %s\n" "Target :" "$ip"
printf "${BLUE}%s${NC} %s\n" "Started:" "$(date '+%Y-%m-%d %H:%M:%S')"
separator

for port in "${ports[@]}"; do
    if timeout 1 bash -c "echo > /dev/tcp/$ip/$port" 2>/dev/null; then
        printf "${GREEN}[OPEN]${NC}   %s:%s\n" "$ip" "$port"
        ((open_count++))
    else
        printf "${RED}[CLOSED]${NC} %s:%s\n" "$ip" "$port"
        ((closed_count++))
    fi
done

separator
printf "${BLUE}%s${NC} ${GREEN}%s open${NC} | ${RED}%s closed${NC}\n" "Summary:" "$open_count" "$closed_count"
separator