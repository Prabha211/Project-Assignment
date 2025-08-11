#!/bin/bash

USAGE=$(df -h | tail -1 | awk '{print $6}' | sed 's/%//')

if [ "$USAGE" -ge 10 ]; then
    echo "⚠️ Disk usage is more than 10% — current: ${USAGE}%"
else
    echo "✅ Disk usage is less than 10% — current: ${USAGE}%"
fi
