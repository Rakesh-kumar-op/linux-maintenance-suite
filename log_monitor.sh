#!/bin/bash

# --- log_monitor.sh (macOS Version) ---
# Objective: Develop a log monitoring script for macOS.

# macOS uses /var/log/system.log
LOG_TO_CHECK="/var/log/system.log"
OUTPUT_LOG="monitor_alerts.log"
KEYWORDS="ERROR|WARNING|Failed|CRITICAL"

echo "Starting log scan at $(date)..." > "$OUTPUT_LOG"

# Check if log file exists and is readable
if [ ! -r "$LOG_TO_CHECK" ]; then
    echo "ERROR: Log file not found or is not readable: $LOG_TO_CHECK" >&2
    echo "Try running the main script with 'sudo ./maintenance_suite.sh' to get access." >&2
    exit 1
fi

echo "Searching (case-insensitive) for keywords: $KEYWORDS in $LOG_TO_CHECK" >> "$OUTPUT_LOG"
echo "--------------------------------------------------" >> "$OUTPUT_LOG"

# Search for keywords in the log file (using -i for case-insensitive)
grep -iE "$KEYWORDS" "$LOG_TO_CHECK" >> "$OUTPUT_LOG"

if [ $? -eq 0 ]; then
  echo "Alerts found! Check the '$OUTPUT_LOG' file for details."
else
  echo "No alert keywords found in $LOG_TO_CHECK."
  echo "No alerts found." >> "$OUTPUT_LOG"
fi

echo "Log monitoring complete."