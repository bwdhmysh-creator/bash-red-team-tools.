#!/bin/bash
# Network library (definitions only)

check_port() {
    local ip=$1
    local port=$2
    timeout 1 bash -c "echo > /dev/tcp/$ip/$port" 2>/dev/null
}

host_alive() {
    local ip=$1
    ping -c 1 -W 1 "$ip" &>/dev/null
}