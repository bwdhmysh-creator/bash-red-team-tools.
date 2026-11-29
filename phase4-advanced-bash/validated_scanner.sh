#!/bin/bash
# Task 19: Input Validation - Hardening Your Tool

usage() {
    echo "Usage: $0 -t <target> -p <port|start-end>"
    exit 1
}

validate_ip() {
    local ip=$1
    if ! [[ $ip =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        return 1
    fi
    local IFS='.'
    local octets octet
    read -ra octets <<< "$ip"
    for octet in "${octets[@]}"; do
        if (( 10#$octet > 255 )); then
            return 1
        fi
    done
    return 0
}

validate_port() {
    local port=$1
    if ! [[ $port =~ ^[0-9]+$ ]]; then
        return 1
    fi
    if (( 10#$port < 1 || 10#$port > 65535 )); then
        return 1
    fi
    return 0
}

check_port() {
    local ip=$1
    local port=$2
    (timeout 1 bash -c "echo >/dev/tcp/$ip/$port") 2>/dev/null \
        && echo "[OPEN] $ip:$port" \
        || echo "[CLOSED] $ip:$port"
}

TARGET=""
PORTS=""

while getopts "t:p:" opt; do
    case $opt in
        t) TARGET=$OPTARG ;;
        p) PORTS=$OPTARG ;;
        *) usage ;;
    esac
done

if [ -z "$TARGET" ] || [ -z "$PORTS" ]; then
    usage
fi

if ! validate_ip "$TARGET"; then
    echo "[ERROR] Invalid IP address: $TARGET"
    exit 1
fi

if [[ $PORTS =~ ^([0-9]+)-([0-9]+)$ ]]; then
    START=${BASH_REMATCH[1]}
    END=${BASH_REMATCH[2]}
else
    START=$PORTS
    END=$PORTS
fi

for p in "$START" "$END"; do
    if ! validate_port "$p"; then
        echo "[ERROR] Invalid port: $PORTS"
        exit 1
    fi
done

if (( 10#$START > 10#$END )); then
    echo "[ERROR] Invalid port range: $PORTS"
    exit 1
fi

echo "[*] Scanning $TARGET ports $START-$END"
for (( port = 10#$START; port <= 10#$END; port++ )); do
    check_port "$TARGET" "$port"
done
