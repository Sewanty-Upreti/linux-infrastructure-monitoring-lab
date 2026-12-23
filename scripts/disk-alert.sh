#!/bin/bash

#!/bin/bash

usage=$(df -h / | awk 'NR==2 {print $5}' | cut -d '%' -f 1)

threshold=80

echo "Current disk usage: $usage%"

if [ "$usage" -ge "$threshold" ]; then
    echo "[WARNING] Disk usage is too high!"
else
    echo "[OK] Disk usage is normal"
fi
