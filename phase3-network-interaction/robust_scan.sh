#!/bin/bash
# robust_scan.sh - Port scan with timeout and error handling
set -euo pipefail

# On Ctrl+C: print a message and exit with code 130
trap 'echo -e "\n[!] Scan interrupted. Exiting."; exit 130' INT

ip="127.0.0.1"

for port in 22 80 9999; do
    if timeout 2 bash -c "(echo >/dev/tcp/$ip/$port) 2>/dev/null"; then
        echo "[OPEN] $ip:$port"
    else
        code=$?
        if [ "$code" -eq 124 ]; then
            echo "[TIMEOUT] $ip:$port — moving on"
        else
            echo "[CLOSED] $ip:$port"
        fi
    fi
done