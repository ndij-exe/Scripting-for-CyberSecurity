#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <config_file>" >&2
    exit 1
fi

CONF=$1
DEBUG=$(grep '^debug=' "$CONF" | cut -d'=' -f2)
DEBUG_LOWER="${DEBUG,,}"

if [ -z "$DEBUG" ]; then
    echo "$CONF: no debug setting"
elif [ "$DEBUG_LOWER" = "true" ] || [ "$DEBUG" = "yes" ]; then
    echo "$CONF: WARNING - debug mode is ON"
elif [ "$DEBUG_LOWER" = "false" ]; then
    echo "$CONF: debug mode is off"
else
    echo "$CONF: unexpected debug value '$DEBUG'"
fi

