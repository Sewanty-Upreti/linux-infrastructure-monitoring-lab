#!/bin/bash

log_file="$HOME/infrastructure-monitoring/logs/health.log"

Disk_limit=80
Memory_limit=85

log(){
	echo"$(date '+%Y-%m-%d %H: %M: %S') $1" >> "$log_file"
}

check_service(){
	local service ="$1"

	if systemctl is-active --quiet "$service"; then
		log "[OK] $service is running"
	else
		log "[WARNING] $service is not running"
	fi

}
check_website() {
    local name="$1"
    local url="$2"
    local status

    status=$(curl -s -o /dev/null \
        --connect-timeout 3 --max-time 5 \
        -w "%{http_code}" "$url")

    if [ "$status" = "200" ]; then
        log "OK: $name returned HTTP 200"
    else
        log "ALERT: $name failed - HTTP $status"
    fi
}

log "----- Infrastructure Health Check -----"

for service in nginx apache2 ssh; do
    check_service "$service"
done

check_website "Load Balancer" "http://127.0.0.1:80"
check_website "Apache Backend" "http://127.0.0.1:8080"
check_website "Mac Backend" "http://10.0.2.2:8082"

disk=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

memory=$(free -m | awk 'NR==2 {
    printf "%.0f", ($2-$7)/$2*100
}')

if [ "$disk" -ge "$DISK_LIMIT" ]; then
    log "ALERT: Disk usage is ${disk}%"
else
    log "OK: Disk usage is ${disk}%"
fi

if [ "$memory" -ge "$MEMORY_LIMIT" ]; then
    log "ALERT: Memory usage is ${memory}%"
else
    log "OK: Memory usage is ${memory}%"
fi

log "----- Health Check Completed -----"


