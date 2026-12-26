#!/usr/bin/env bash
# health_check.sh - simple Linux health report

HOST=$(hostname)
NOW=$(date '+%F %T')

echo "=== Health check: $HOST at $NOW ==="
echo "Uptime: $(uptime -p)"

THRESHOLD=80

disk_used=$(df --output=pcent / | tail -1 | tr -dc '0-9')
if [ "$disk_used" -ge "$THRESHOLD" ]; then
  echo "WARN disk / at ${disk_used}%"
else
  echo "OK   disk / at ${disk_used}%"
fi