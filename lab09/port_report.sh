#!/bin/bash

REPORT=""

for CONF in case/configs/*.conf case/backups/config.old; do
    [ -f "$CONF" ] || continue
    PORT=$(grep '^port=' "$CONF" | cut -d'=' -f2)
    DEBUG=$(grep '^debug=' "$CONF" | cut -d'=' -f2)
    [ -z "$PORT" ] && PORT="(none)"
    [ -z "$DEBUG" ] && DEBUG="(none)"
    REPORT="${REPORT}${CONF}: port=${PORT}, debug=${DEBUG}"$'\n'
done

echo "Configuration summary:"
echo "$REPORT"
