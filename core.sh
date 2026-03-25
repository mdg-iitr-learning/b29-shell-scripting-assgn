#!/bin/bash
percent=$(df -h / | awk ' FNR == 2 { sub("%", "", $5); print $5 }')
if [ $percent -gt 80 ]; then
	echo "WARNING: Disk usage exceeded threshold"
fi
