#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "usage: $0 <files>" >&2
	exit 1
fi

if [ ! -f "$1" ]; then
	echo "Error: File not found: $filepath" >&2
	exit 2
fi

filename=$(basename "$1")
port=$(grep '^port=' "$1" | cut -d'=' -f2 | head -n 1)

if [ -z "$port" ]; then
	port="none"
	status="no port configured"
elif [ "$port" -lt 1024 ]; then
	status="privilaged port"
else 
	status="unprivilaged port"
fi

echo "File	: $filename"
echo "Port	: $port"
echo "Status	: $status"
exit 0
