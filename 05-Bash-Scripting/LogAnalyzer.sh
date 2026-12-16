#!/usr/bin/env bash
# Usage: ./LogAnalyzer.sh [logfile]
# Defaults to sample.log in the same folder as this script.

LOG_FILE="${1:-$(dirname "$0")/sample.log}"

if [ ! -f "$LOG_FILE" ]; then
  echo "Error: log file not found: $LOG_FILE"
  exit 1
fi

echo "=== Log Analysis: $LOG_FILE ==="
echo "Total lines : $(wc -l < "$LOG_FILE")"
echo "ERROR count : $(grep -c 'ERROR' "$LOG_FILE")"
echo "WARN count  : $(grep -c 'WARN' "$LOG_FILE")"
echo "INFO count  : $(grep -c 'INFO' "$LOG_FILE")"

echo
echo "--- Last 5 errors ---"
grep 'ERROR' "$LOG_FILE" | tail -5