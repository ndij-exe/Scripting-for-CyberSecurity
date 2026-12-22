#!/bin/bash

iocs="exam-data/intel/iocs.txt"
total=0

while read -r ioc; do
	[ -z "$ioc" ] && continue
	seen=0

	for log in exam-data/case/logs/*.log; do
		count=$(grep -cwF "$ioc" "$log")
		if [ "$count" -gt 0 ]; then
			echo "$ioc $(basename "$log") $count"
			seen=$((seen + 1))
			total=$((total + count))
		fi
	done

echo "$ioc seen in $seen logs"
done < "$iocs"

echo  "Total matching lines: $total"
