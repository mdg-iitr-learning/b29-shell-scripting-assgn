#!/bin/bash
readarray -t cmplist < <(df -h | grep '^/dev/' | grep -v '/boot/efi$' | awk '{print $5}' | sed 's/%//')
readarray -t cmpname < <(df -h | grep '^/dev/' | grep -v '/boot/efi$' | awk '{print $6}' | sed 's/%//')

usage(){
	echo "Usage: $0 [-h] [-c <threshold>] [-d]"
	printf 'Options: \n -h for help \n -d for default threshold \n -c <threshold> for custom threshold \n'
}

compare(){
	for i in "${!cmplist[@]}"; do
		if [ "${cmplist[$i]}" -gt "$1" ]; then
			echo "WARNING: ${cmpname[$i]} (${cmplist[$i]}%) has exceeded disk usage threshold ($1%)!"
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

