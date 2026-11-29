#!/bin/bash

# ---------- Colors ----------
GREEN="\033[0;32m"
RED="\033[0;31m"
BLUE="\033[0;34m"
NC="\033[0m"

# ---------- Defaults ----------
TARGET=""
PORT_RANGE=""
OUTPUT_FILE=""
VERBOSE=false

# ---------- Usage ----------
usage() {
    printf "${BLUE}Usage:${NC} %s -t TARGET -p START-END [-o OUTPUT_FILE] [-v]\n" "$0"
    printf "  -t TARGET        Target IP or hostname (required)\n"
    printf "  -p PORT_RANGE    Port range, format start-end (required)\n"
    printf "  -o OUTPUT_FILE   Save results to file (optional)\n"
    printf "  -v               Verbose mode (optional)\n"
    printf "\nExample: %s -t 192.168.1.10 -p 1-100 -o results.txt -v\n" "$0"
}

# ---------- Verbose helper ----------
vlog() {
    if [ "$VERBOSE" = true ]; then
        printf "${BLUE}[VERBOSE]${NC} %s\n" "$1"
    fi
}

# ---------- Parse flags ----------
while getopts "t:p:o:v" opt; do
    case $opt in
        t) TARGET="$OPTARG" ;;
        p) PORT_RANGE="$OPTARG" ;;
        o) OUTPUT_FILE="$OPTARG" ;;
        v) VERBOSE=true ;;
        ?) echo "Unknown flag: -$OPTARG"; usage; exit 1 ;;
    esac
done

# ---------- Validate required flags ----------
if [ -z "$TARGET" ] || [ -z "$PORT_RANGE" ]; then
    printf "${RED}[ERROR]${NC} -t and -p are required\n"
    usage
    exit 1
fi

# ---------- Parse port range ----------
IFS='-' read -r START END <<< "$PORT_RANGE"

if ! [[ "$START" =~ ^[0-9]+$ && "$END" =~ ^[0-9]+$ ]]; then
    printf "${RED}[ERROR]${NC} Invalid port range: %s (use start-end)\n" "$PORT_RANGE"
    exit 1
fi

if [ "$START" -gt "$END" ] || [ "$START" -lt 1 ] || [ "$END" -gt 65535 ]; then
    printf "${RED}[ERROR]${NC} Port range must be 1-65535 and start <= end\n"
    exit 1
fi

vlog "Target: $TARGET"
vlog "Port range: $START-$END"
vlog "Output file: ${OUTPUT_FILE:-none}"

# ---------- Prepare output file ----------
if [ -n "$OUTPUT_FILE" ]; then
    : > "$OUTPUT_FILE"
    vlog "Results will be written to $OUTPUT_FILE"
fi

# ---------- Scan ----------
open_count=0
closed_count=0

for ((port=START; port<=END; port++)); do
    vlog "Checking $TARGET:$port"
    if timeout 1 bash -c "echo > /dev/tcp/$TARGET/$port" 2>/dev/null; then
        printf "${GREEN}[OPEN]${NC}   %s:%s\n" "$TARGET" "$port"
        [ -n "$OUTPUT_FILE" ] && echo "OPEN $TARGET:$port" >> "$OUTPUT_FILE"
        ((open_count++))
    else
        printf "${RED}[CLOSED]${NC} %s:%s\n" "$TARGET" "$port"
        [ -n "$OUTPUT_FILE" ] && echo "CLOSED $TARGET:$port" >> "$OUTPUT_FILE"
        ((closed_count++))
    fi
done

printf "${BLUE}Summary:${NC} ${GREEN}%s open${NC} | ${RED}%s closed${NC}\n" "$open_count" "$closed_count"
vlog "Scan finished"