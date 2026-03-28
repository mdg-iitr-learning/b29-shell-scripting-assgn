#!/bin/bash
echo "Local IP address: "
ipconfig getifaddr en0

# ip a and hostname -I both were not working

echo "All active connections: includes listening"
netstat -an | wc -l

echo "default gateway:"
netstat -nr | grep default

echo "Open ports:"
netstat -an | grep LISTEN
