#!/bin/bash

LOG="case/logs/access.log"

grep -q "sqlmap" "$LOG"
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
    echo "Scanning tool activity detected"
else
    echo "No scanning tool activity"
fi
