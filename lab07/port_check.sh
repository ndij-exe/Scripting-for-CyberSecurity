#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <config_file>" >&2
    exit 1
fi

CONF=$1
PORT=$(grep '^port=' "$CONF" | cut -d'=' -f2)

if [ -z "$PORT" ]; then
    echo "$CONF: no port configured"
elif ! echo "$PORT" | grep -q '^[0-9][0-9]*$'; then
    echo "$CONF: non-numeric port value '$PORT'"
elif [ "$PORT" -lt 1024 ]; then
    echo "$CONF: port $PORT is privileged (below 1024)"
else
    echo "$CONF: port $PORT is unprivileged"
fi
