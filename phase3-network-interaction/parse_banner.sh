#!/bin/bash
# parse_banner.sh - Extract protocol, version and software from an SSH banner

BANNER="SSH-2.0-OpenSSH_8.9p1 Ubuntu-3ubuntu0.6"

# Handle the case where BANNER is empty
if [ -z "$BANNER" ]; then
    echo "Error: BANNER is empty" >&2
    exit 1
fi

# Protocol: cut with '-' as delimiter, first field
PROTOCOL=$(echo "$BANNER" | cut -d'-' -f1)

# Version: awk with '-' as field separator, second field
VERSION=$(echo "$BANNER" | awk -F'-' '{print $2}')

# Software: parameter expansion removes everything from the first space,
# then cut takes the third '-' separated field
FIRST_PART="${BANNER%% *}"
SOFTWARE=$(echo "$FIRST_PART" | cut -d'-' -f3)

echo "Protocol: $PROTOCOL"
echo "Version: $VERSION"
echo "Software: $SOFTWARE"