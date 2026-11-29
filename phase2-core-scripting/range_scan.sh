#!/bin/bash

check_port() {
    local ip=$1
    local port=$2
    if (echo >/dev/tcp/$ip/$port) 2>/dev/null; then
        echo "[OPEN] $ip:$port"
        return 0
    else
        return 1
    fi
}

if [ $# -lt 3 ]; then
    echo "Usage: ./range_scan.sh <target> <start_port> <end_port>"
    exit 1
fi

TARGET=$1
START_PORT=$2
END_PORT=$3
count=0

for port in $(seq $START_PORT $END_PORT); do
    if check_port "$TARGET" "$port"; then
        count=$(( count + 1 ))
    fi
done

echo "Scan complete. $count port(s) open."