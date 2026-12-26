#!/usr/bin/env bash
# health_check.sh - simple Linux health report

HOST=$(hostname)
NOW=$(date '+%F %T')

echo "=== Health check: $HOST at $NOW ==="
echo "Uptime: $(uptime -p)"