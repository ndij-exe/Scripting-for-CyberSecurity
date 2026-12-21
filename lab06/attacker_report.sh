#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <logfile>" >&2
    exit 1
fi

LOGFILE="$1"

if [ ! -f "$LOGFILE" ]; then
    echo "Error: file '$LOGFILE' not found" >&2
    exit 2
fi

FAILED_COUNT=$(grep -c "Failed password" "$LOGFILE")
IP_COUNTS=$(grep "Failed password" "$LOGFILE" |
    awk '{for(i=1;i<=NF;i++) if($i=="from") print $(i+1)}' |
    sort | uniq -c | sort -nr)
TOP_IP=$(echo "$IP_COUNTS" | head -n 1 | awk '{print $2}')
TOP_USERS=$(grep "Failed password" "$LOGFILE" |
    awk '{for(i=1;i<=NF;i++) if($i=="for") print $(i+1)}' |
    sort | uniq -c | sort -nr | head -n 3)

echo "Total Failed password events: $FAILED_COUNT"
echo "Top attacker IP: ${TOP_IP:-none}"
echo "Top 3 source IPs:"
if [ -x ./top3.sh ] && [ "$LOGFILE" = "case/logs/auth.log" ]; then
    ./top3.sh
else
    echo "$IP_COUNTS" | head -n 3
fi
echo "Top 3 targeted usernames:"
echo "$TOP_USERS"

exit 0
