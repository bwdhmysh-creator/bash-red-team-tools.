#!/bin/bash
# Task 3: Conditions - Is the Host Alive?

TARGET="192.168.1.10"

ping -c 1 -W 1 "$TARGET" > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "[UP] $TARGET is reachable"
else
    echo "[DOWN] $TARGET is not responding"
fi
