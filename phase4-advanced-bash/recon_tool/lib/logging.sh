#!/bin/bash
# Logging library (definitions only)

LOG_FILE="${LOG_FILE:-scan.log}"
LOGGING="${LOGGING:-false}"

log() {
    local level=$1
    local msg=$2
    [ "$LOGGING" = true ] || return 0
    local timestamp
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    echo "[$timestamp] [$level] $msg" | tee -a "$LOG_FILE"
}