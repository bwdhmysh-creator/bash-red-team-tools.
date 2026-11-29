#!/bin/bash
# banner_grab.sh - Grab the service banner from an open port
# Usage: ./banner_grab.sh <TARGET> <PORT>

# Check that both arguments were provided
if [ $# -ne 2 ]; then
    echo "Usage: $0 <TARGET> <PORT>" >&2
    exit 1
fi

TARGET="$1"
PORT="$2"

# Returns success (0) if the port is open, failure otherwise
check_port() {
    timeout 2 bash -c "echo > /dev/tcp/$1/$2" 2>/dev/null
}

# Only grab the banner if the port is open
if check_port "$TARGET" "$PORT"; then
    BANNER=$(echo "" | nc -w 2 "$TARGET" "$PORT" 2>/dev/null | head -1)

    if [ -n "$BANNER" ]; then
        echo "[BANNER] $BANNER"
    else
        echo "[NO BANNER] Port open but no data returned."
    fi
else
    echo "Port $PORT on $TARGET is CLOSED"
    exit 1
fi