#!/bin/bash
# Task 6: Functions - Reusable Port Check

check_port() {
    local ip=$1
    local port=$2

    (echo >/dev/tcp/"$ip"/"$port") 2>/dev/null \
        && echo "[OPEN] $ip:$port" \
        || echo "[CLOSED] $ip:$port"
}

check_port "192.168.1.10" 22
check_port "192.168.1.10" 80
check_port "192.168.1.10" 443
