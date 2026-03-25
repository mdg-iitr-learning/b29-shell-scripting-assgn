#!/bin/bash
echo "---------NETWORK INFORMATION------"
#Finding the local ip address the ip command
#First we check whether your system supports ip command or not 
if command -v ip > /dev/null 2>&1; then #command -v ip returns the address of the ip executable but since we don't want to interefere in our output we pass the output in a trash file
	Local_IP_Adrs=$(ip route get 1.2.3.4 | awk '{print $7}')
else
	Local_IP_Adrs=$(hostname -I)
fi
#Counting active tcp/udp connections using ss command

TCP_Conctns=$(ss -tn | grep -c "ESTAB")
UDP_Conctns=$(($(ss -un | wc -l) - 1))
Total_Conctns=$((TCP_Conctns+UDP_Conctns))
echo "Local IP address                 : $Local_IP_Adrs"
echo "Active TCP connections           : $TCP_Conctns "
echo "Active UDP connections           : $UDP_Conctns"
echo "Total connections                : $Total_Conctns"
#Finding Default gateway
if command -v ip > /dev/null 2>&1; then
	gateway=$(ip route get 1.2.3.4 | awk '{print $3}')
        echo "Default Gateway                  : $gateway"
else
	echo "Default Gateway                  : Not found"
fi
echo ""
echo "Open Ports (Protocol:Port):"
ports=$(ss -tunl |tail -n +2 | awk '{print $1 , $5}')
echo "$ports"
