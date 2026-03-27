#!/bin/bash

# Get disk usage of root ("/")
usage=$(df -h / | awk 'NR==2 {gsub("%",""); print $5}')

# Threshold
threshold=80

# Compare
if [ "$usage" -gt "$threshold" ]; then
    echo "WARNING: Disk usage exceeded threshold"
fi
