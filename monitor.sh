#!/bin/bash

# Log Monitor Script
# Monitors auth.log for failed SSH attempts and high CPU usage

LOG_FILE="/var/log/auth.log"
THRESHOLD=3  # alert if failed attempts exceed this number

echo "=============================="
echo " Log Monitor Script Running"
echo " Date: $(date)"
echo "=============================="

# Check Failed SSH Attempts
echo ""
echo "--- Checking Failed SSH Attempts ---"
FAILED_COUNT=$(grep "Failed password" $LOG_FILE | wc -l)
echo "Total Failed SSH Attempts Found: $FAILED_COUNT"

if [ $FAILED_COUNT -gt $THRESHOLD ]; then
    echo "⚠️  ALERT: Suspicious activity detected! $FAILED_COUNT failed login attempts!"
else
    echo "✅ SSH looks normal."
fi

# Check CPU Usage
echo ""
echo "--- Checking CPU Usage ---"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
echo "Current CPU Usage: $CPU_USAGE%"

if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    echo "⚠️  ALERT: High CPU usage detected! $CPU_USAGE%"
else
    echo "✅ CPU usage is normal."
fi

echo ""
echo "--- Monitoring Complete ---"
