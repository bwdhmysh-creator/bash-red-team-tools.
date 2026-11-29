#!/bin/bash

check_port() {
    local ip=$1
    local port=$2
    if (echo >/dev/tcp/$ip/$port) 2>/dev/null; then
        return 0
    else
        return 1
    fi
}

while IFS= read -r host; do
    if check_port "$host" 80; then
        result="[OPEN] $host:80"
    else
        result="[CLOSED] $host:80"
    fi
    echo "[$(date)] $result" >> report.txt
done < targets.txt

echo "Report saved to report.txt."