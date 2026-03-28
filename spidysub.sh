#!/bin/bash

name=$1

if [ -z "$name" ]; then
  echo "Usage: $0 <process-name>"
  exit 1
fi

result=$(ps aux | grep -i "$name" | grep -v grep | head -5)

if [ -z "$result" ]; then
  echo "No process found"
else
  echo "PID CPU% MEM% COMMAND"
  echo "$result" | awk '{print $2, $3, $4, $11}'
fi

