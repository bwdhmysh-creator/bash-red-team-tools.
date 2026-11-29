#!/bin/bash
# Task 7: Command-Line Arguments - Configurable Tool

check_port() {
    local ip=$1
    local port=$2

    (echo >/dev/tcp/"$ip"/"$port") 2>/dev/null \
        && echo "[OPEN] $ip:$port" \
        || echo "[CLOSED] $ip:$port"
}

if [ $# -lt 2 ]; then
    echo "Usage: ./arg_scanner.sh <target> <port>"
    exit 1
fi

TARGET=$1
PORT=$2

check_port "$TARGET" "$PORT"
