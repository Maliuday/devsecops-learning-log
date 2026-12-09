#!/bin/bash

TARGET_DIR="${1:-.}"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory does not exist"
    exit 1
fi

echo "Searching for log files larger than 10 MB..."

find "$TARGET_DIR" -type f -name "*.log" -size +10M -exec du -h {} \;

echo "Search completed."
