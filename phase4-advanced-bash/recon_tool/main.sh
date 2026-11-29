#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/lib/output.sh"
source "$SCRIPT_DIR/lib/logging.sh"
source "$SCRIPT_DIR/lib/network.sh"

TARGET=""
PORT_RANGE=""
OUTPUT_FILE=""
VERBOSE=false
LOGGING=false

while getopts ":t:p:o:vl" opt; do
    case $opt in
        t) TARGET="$OPTARG" ;;
        p) PORT_RANGE="$OPTARG" ;;
        o) OUTPUT_FILE="$OPTARG" ;;
        v) VERBOSE=true ;;
        l) LOGGING=true ;;
        :) echo "Option -$OPTARG requires a value"; usage; exit 1 ;;
        ?) echo "Unknown flag: -$OPTARG"; usage; exit 1 ;;
    esac
done

if [ -z "$TARGET" ] || [ -z "$PORT_RANGE" ]; then
    print_error "-t and -p are required"
    usage
    exit 1
fi

IFS='-' read -r START END <<< "$PORT_RANGE"

if ! [[ "$START" =~ ^[0-9]+$ && "$END" =~ ^[0-9]+$ ]]; then
    print_error "Invalid port range: $PORT_RANGE (use start-end)"
    exit 1
fi

if [ "$START" -gt "$END" ] || [ "$START" -lt 1 ] || [ "$END" -gt 65535 ]; then
    print_error "Port range must be 1-65535 and start <= end"
    exit 1
fi

log "INFO" "Tool started - target: $TARGET ports: $START-$END"
vlog "Target: $TARGET"
vlog "Port range: $START-$END"
vlog "Output file: ${OUTPUT_FILE:-none}"

if ! host_alive "$TARGET"; then
    print_warn "Host did not answer ping (may be down or blocking ICMP)"
    log "WARN" "$TARGET did not answer ping"
fi

if [ -n "$OUTPUT_FILE" ]; then
    : > "$OUTPUT_FILE"
    vlog "Results will be written to $OUTPUT_FILE"
fi

open_count=0
closed_count=0

for ((port=START; port<=END; port++)); do
    vlog "Checking $TARGET:$port"
    log "INFO" "Checking $TARGET:$port"
    check_port "$TARGET" "$port"
    status=$?

    if [ $status -eq 0 ]; then
        print_open "$TARGET" "$port"
        log "INFO" "$TARGET:$port is OPEN"
        [ -n "$OUTPUT_FILE" ] && echo "OPEN $TARGET:$port" >> "$OUTPUT_FILE"
        ((open_count++))
    elif [ $status -eq 124 ]; then
        print_timeout "$TARGET" "$port"
        log "WARN" "$TARGET:$port TIMEOUT"
        [ -n "$OUTPUT_FILE" ] && echo "TIMEOUT $TARGET:$port" >> "$OUTPUT_FILE"
        ((closed_count++))
    else
        print_closed "$TARGET" "$port"
        log "INFO" "$TARGET:$port is CLOSED"
        [ -n "$OUTPUT_FILE" ] && echo "CLOSED $TARGET:$port" >> "$OUTPUT_FILE"
        ((closed_count++))
    fi
done

print_summary "$open_count" "$closed_count"
vlog "Scan finished"
log "INFO" "Tool finished"