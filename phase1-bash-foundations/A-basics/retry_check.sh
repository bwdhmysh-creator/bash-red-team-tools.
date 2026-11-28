#!/bin/bash
# Task 5: While Loop - Retry and Monitoring Logic

TARGET="${1:-192.168.1.10}"
MAX_RETRIES=3
counter=0
reached=0

while [ $counter -lt $MAX_RETRIES ]; do
    counter=$(( counter + 1 ))
    echo "[RETRY $counter/$MAX_RETRIES] Trying $TARGET..."

    if ping -c 1 -W 1 "$TARGET" > /dev/null 2>&1; then
        echo "[SUCCESS] Host is up"
        reached=1
        break
    fi
done

if [ $reached -eq 0 ]; then
    echo "[FAIL] Host did not respond after $MAX_RETRIES attempts"
fi
