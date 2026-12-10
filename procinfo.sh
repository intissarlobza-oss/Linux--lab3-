#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: $0 process_name"
    exit 1
fi

name=$1
pid=$(pgrep -x "$name" | head -n 1)

if [ -n "$pid" ]; then
    echo "$name is running (PID: $pid)"
else
    echo "$name is not running"
fi
