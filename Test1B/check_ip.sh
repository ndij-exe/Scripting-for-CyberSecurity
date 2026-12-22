#!/bin/bash

if [ $# -ne 1 ]; then
	echo "usage: $0 <ipv4_address>" >&2
	exit 1
fi

IP=$1
log="exam-data/case/logs/auth.log"

if echo "$IP" | grep -Eq '^[0-9]+(\.[0-9]+){3}$'; then
	echo "error: '$IP' is not a valid ipv4 address" >&2
	exit 1
fi

FAILED=$(grep "failed password" "$LOG" | grep -cwF "$IP" || true)

if [ "$FAILED" -eq 0 ]; then
	RISK="none"
elif [ "$FAILED" -le 4 ]; then
	RISK="low"
elif [ "$FAILED" -le 9 ]; then
	RISK="medium"
else
	RISK="HIgh"
fi

echo "Failed	:$FAILED"
echo "Risk	:$RISK"
