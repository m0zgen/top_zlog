#!/bin/bash
# Author: Yevgeniy Goncharov aka xck, http://sys-adm.in
# Analyze the frequency of values in JSON-formatted log files

# Check if both arguments are provided
if [ "$#" -lt 2 ]; then
    echo "Usage: $0 <field_name> <log_path> [num_lines]"
    echo "Example: $0 client_ip /path/to/logs/data.log 15"
    exit 1
fi

FIELD=$1
LOG_PATH=$2
LIMIT=${3:-10} # If third argument is not provided, default to 10

# Check if the file exists
if [ ! -f "$LOG_PATH" ]; then
    echo "Error: File $LOG_PATH not found."
    exit 1
fi

echo "--- Top $LIMIT by field '$FIELD' ---"

# The regex searches for the field, skips ": " and captures the value until the next quote, comma, or space
grep -oP "\"$FIELD\":\s*\"?\K[^\", ]+" "$LOG_PATH" | \
sort | \
uniq -c | \
sort -nr | \
head -n "$LIMIT"
