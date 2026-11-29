#!/bin/bash
# Output library: colors and print functions (definitions only)

GREEN="\033[0;32m"
RED="\033[0;31m"
BLUE="\033[0;34m"
YELLOW="\033[0;33m"
NC="\033[0m"

usage() {
    printf "${BLUE}Usage:${NC} %s -t TARGET -p START-END [-o OUTPUT_FILE] [-v] [-l]\n" "$0"
    printf "  -t TARGET        Target IP or hostname (required)\n"
    printf "  -p PORT_RANGE    Port range, format start-end (required)\n"
    printf "  -o OUTPUT_FILE   Save results to file (optional)\n"
    printf "  -v               Verbose mode (optional)\n"
    printf "  -l               Enable logging to scan.log (optional)\n"
    printf "\nExample: %s -t 192.168.1.10 -p 1-100 -o report.txt -v\n" "$0"
}

vlog() {
    if [ "$VERBOSE" = true ]; then
        printf "${BLUE}[VERBOSE]${NC} %s\n" "$1"
    fi
}

print_open()    { printf "${GREEN}[OPEN]${NC}   %s:%s\n" "$1" "$2"; }
print_closed()  { printf "${RED}[CLOSED]${NC} %s:%s\n" "$1" "$2"; }
print_timeout() { printf "${YELLOW}[TIMEOUT]${NC} %s:%s\n" "$1" "$2"; }
print_error()   { printf "${RED}[ERROR]${NC} %s\n" "$1"; }
print_warn()    { printf "${YELLOW}[WARN]${NC} %s\n" "$1"; }

print_summary() {
    printf "${BLUE}Summary:${NC} ${GREEN}%s open${NC} | ${RED}%s closed${NC}\n" "$1" "$2"
}