#!/bin/bash

echo "===== LINUXOPS SYSTEM HEALTH REPORT ====="
echo ""

echo "--- CPU Load ---"
uptime

echo ""
echo "--- Memory Usage ---"
free -h

echo ""
echo "--- Disk Usage ---"
df -h /

echo ""
echo "--- Service Health ---"

for service in nginx linuxops-api; do
    if systemctl is-active --quiet "$service"; then
        echo "$service: ACTIVE"
    else
        echo "$service: INACTIVE"
    fi
done

echo ""
echo "===== MONITORING COMPLETED ====="
