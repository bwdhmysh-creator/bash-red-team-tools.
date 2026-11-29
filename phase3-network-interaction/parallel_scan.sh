#!/bin/bash
# parallel_scan.sh - Scan a port range in parallel (max 20 background jobs)
# Usage: ./parallel_scan.sh <TARGET> <START_PORT> <END_PORT>

if [ $# -ne 3 ]; then
    echo "Usage: $0 <TARGET> <START_PORT> <END_PORT>" >&2
    exit 1
fi

target="$1"
start="$2"
end="$3"

# Validate that both ports are numbers between 1 and 65535, and start <= end
for p in "$start" "$end"; do
    if ! [[ "$p" =~ ^[0-9]+$ ]] || [ "$p" -lt 1 ] || [ "$p" -gt 65535 ]; then
        echo "Error: ports must be numbers between 1 and 65535" >&2
        exit 1
    fi
done
if [ "$start" -gt "$end" ]; then
    echo "Error: START_PORT must be less than or equal to END_PORT" >&2
    exit 1
fi

MAX_JOBS=20

# Check a single port: prints OPEN or CLOSED
check_port() {
    local ip="$1" port="$2"
    if timeout 2 bash -c "(echo >/dev/tcp/$ip/$port) 2>/dev/null"; then
        echo "[OPEN] $ip:$port"
    else
        echo "[CLOSED] $ip:$port"
    fi
}

jobs_count=0

for ((port = start; port <= end; port++)); do
    check_port "$target" "$port" &        # run in the background
    jobs_count=$((jobs_count + 1))

    # After every 20 jobs, wait for them to finish before launching more
    if [ $((jobs_count % MAX_JOBS)) -eq 0 ]; then
        wait
    fi
done

# Final wait: make sure every remaining job has finished
wait

echo "Scan complete: $target ports $start-$end"