#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <ip_address>" >&2
    exit 1
fi

IP=$1
FW_LOG="case/logs/firewall.log"

./check_ip.sh "$FW_LOG" "$IP" > /dev/null
RESULT=$?

if [ "$RESULT" -eq 0 ]; then
    echo "Decision: $IP is known to the firewall — check what action was taken."
    grep -wF "$IP" "$FW_LOG"
elif [ "$RESULT" -eq 3 ]; then
    echo "Decision: the firewall never saw $IP."
else
    echo "Decision: could not complete the check (exit code $RESULT)."
fi
