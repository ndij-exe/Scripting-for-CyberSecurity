#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <config_file>" >&2
    exit 1
fi

CONF=$1
TLS=$(grep '^tls=' "$CONF" | cut -d'=' -f2)

if [ -z "$TLS" ]; then
    echo "$CONF: no TLS setting"
elif [ "$TLS" = "true" ]; then
    echo "$CONF: TLS is enabled (tls=true)"
else
    echo "$CONF: TLS setting is '$TLS' (not true)"
fi
