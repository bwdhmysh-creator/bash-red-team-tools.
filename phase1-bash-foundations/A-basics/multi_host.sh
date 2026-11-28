#!/bin/bash
# Task 4: For Loop - Multi-Target Discovery

HOSTS="192.168.1.1 192.168.1.2 192.168.1.3 192.168.1.4 192.168.1.5"
COUNT=0

for host in $HOSTS; do
    echo "[*] Checking: $host"
    COUNT=$((COUNT + 1))
done

echo "[*] Checked $COUNT hosts."
