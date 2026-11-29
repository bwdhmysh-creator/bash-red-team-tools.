#!/bin/bash

# ---------- Configuration ----------
LOG_FILE="scan.log"
TARGET="${1:-127.0.0.1}"
PORTS=(21 22 80 443 3306 8080)

# ---------- Logging function ----------
log() {
    local level=$1
    local msg=$2
    local timestamp
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    local entry="[$timestamp] [$level] $msg"
    echo "$entry" | tee -a "$LOG_FILE"
}

# ---------- Port check ----------
check_port() {
    local ip=$1
    local port=$2

    log "INFO" "Checking $ip:$port"

    timeout 1 bash -c "echo > /dev/tcp/$ip/$port" 2>/dev/null
    local status=$?

    if [ $status -eq 0 ]; then
        log "INFO" "$ip:$port is OPEN"
    elif [ $status -eq 124 ]; then
        log "WARN" "$ip:$port TIMEOUT (filtered or slow)"
    else
        log "INFO" "$ip:$port is CLOSED"
    fi
}

# ---------- Main ----------
log "INFO" "Tool started - target: $TARGET"

if [ -z "$TARGET" ]; then
    log "ERROR" "No target specified"
    exit 1
fi

for port in "${PORTS[@]}"; do
    check_port "$TARGET" "$port"
done

log "INFO" "Tool finished"