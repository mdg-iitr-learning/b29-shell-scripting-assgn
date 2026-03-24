#!/bin/bash

percent=$(df -h / | awk ' FNR == 2 { sub("%", "", $5); print $5 }')
usage(){
	echo "Usage: $0 [-h] [-c <threshold>] [-d]"
	printf 'Options: \n -h for help \n -d for default threshold \n -c <threshold> for custom threshold \n'
}
compare(){
	if [ "$percent" -gt "$1" ]; then
		echo "WARNING: Disk usage exceeded threshold"
	fi
}
comp=""
while getopts 'hdc:' OPTION; do
	case "$OPTION" in
		h)
			usage
			;;
		d)
			comp="80"
			compare "$comp"
			;;
		c)
			comp="$OPTARG"
			compare "$comp"
			;;
		?)
			usage
			;;
	esac
done


