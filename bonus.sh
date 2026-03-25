#!/bin/bash
readarray -t cmplist < <(df -h | grep '^/dev/' | grep -v '/boot/efi$' | awk '{print $5}' | sed 's/%//')

usage(){
	echo "Usage: $0 [-h] [-c <threshold>] [-d]"
	printf 'Options: \n -h for help \n -d for default threshold \n -c <threshold> for custom threshold \n'
}

compare(){
	for i in "${cmplist[@]}"; do
		if [ "$i" -gt "$1" ]; then
			echo "WARNING: Disk usage exceeded threshold"
		fi
	done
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

