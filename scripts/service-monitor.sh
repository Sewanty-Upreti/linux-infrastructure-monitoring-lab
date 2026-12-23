#!/bin/bash

log_file="$HOME/monitoring.log"

log_message() {
    local message="$1"

    echo "$(date '+%Y-%m-%d %H:%M:%S') $message" | tee -a "$log_file"
}

check_service() {
    local service="$1"

    if systemctl is-active --quiet "$service"; then
        log_message "[OK] $service is running"
    else
        log_message "[WARNING] $service is not running"
    fi
}

for service in nginx apache2; do
    check_service "$service"
done
