#!/bin/bash
# Automated remarks converter - runs daily at 10 AM IST
# This script converts ReMarkable documents to markdown and PDF

set -e

# Navigate to the project directory
cd "$(dirname "$0")"

# Log file for tracking runs
LOG_FILE="$HOME/claude/remarkable-output/remarks-cron.log"
mkdir -p "$(dirname "$LOG_FILE")"

# Log start time
echo "========================================" >> "$LOG_FILE"
echo "Starting remarks conversion at $(date)" >> "$LOG_FILE"

# Run docker-compose
if docker-compose up >> "$LOG_FILE" 2>&1; then
    echo "Conversion completed successfully at $(date)" >> "$LOG_FILE"
else
    echo "Conversion failed at $(date)" >> "$LOG_FILE"
    exit 1
fi

echo "========================================" >> "$LOG_FILE"
