#!/bin/bash
# Task 2: User Input - Flexible Target Selection

read -t 30 -p "Enter target IP: " TARGET
read -t 30 -p "Enter port: " PORT

TARGET="${TARGET:-127.0.0.1}"
PORT="${PORT:-80}"

echo "[*] Scanning $TARGET on port $PORT"
