#!/bin/bash

memory=$(free -m | awk 'NR==2 {print $7}')

threshold=500

echo "current available memory :$memory MB"

if [ "$memory" -lt "$threshold" ]; then
    echo "[WARNING]not enough memory!"
else
    echo "[OK] memory is healthy"
fi
