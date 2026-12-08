#!/bin/bash
# z "$1" checks whether the first argument is empty. exit 1 stops the script with an error code.
if [ -z "$1" ]; then
    echo "Usage: ./log_summary.sh <logfile>"
    exit 1
fi

# -f checks that the file exists, and ! flips it, so the message prints when it doesn't.
if [ ! -f "$1" ]; then
    echo "Error: file '$1' not found"
    exit 1
fi

# It's the same pipe as Day 3, but the file name is now $1 instead of server.log.
echo "=== Lines per level ==="
awk '{print $3}' "$1" | sort | uniq -c

echo "=== Lines per server ==="
awk '{print $4}' "$1" | sort | uniq -c

# $( ) runs a command and puts its output inside the text.
echo "=== Total errors: $(grep -c "ERROR" "$1") ==="