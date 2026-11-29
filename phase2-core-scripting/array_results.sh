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

if [ $# -lt 3 ]; then
    echo "Usage: ./array_results.sh <target> <start_port> <end_port>"
    exit 1
fi

TARGET=$1
START_PORT=$2
END_PORT=$3
OPEN_PORTS=()

for port in $(seq $START_PORT $END_PORT); do
    if check_port "$TARGET" "$port"; then
        OPEN_PORTS+=($port)
    fi
done

echo "=== Open Ports ==="
for p in "${OPEN_PORTS[@]}"; do
    echo "  -> $p"
done
echo "Total: ${#OPEN_PORTS[@]} port(s) found."