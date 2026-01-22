#!/bin/bash

LOG_DIR="/var/log/system_metrics"
mkdir -p "$LOG_DIR"

get_cpu_idle() {
    top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/"
}

get_mem_used_percent() {
    free | awk '/Mem/ {printf "%.2f", $3/$2 * 100.0}'
}

get_disk_used_percent() {
    df -h / | awk 'NR==2 {gsub("%","",$5); print $5}'
}

get_net_usage() {
    sar -n DEV 1 1 | awk '/Average/ && $2 != "IFACE" {print "Rx:" $5 "kB/s Tx:" $6 "kB/s"; exit}'
}

while true; do
    CURRENT_DATE=$(date +%Y-%m-%d)
    LOG_FILE="$LOG_DIR/metrics_${CURRENT_DATE}.log"

    if [ ! -s "$LOG_FILE" ]; then
        echo "Timestamp | CPU Idle (%) | Mem Used (%) | Disk Used (%) | Network" >> "$LOG_FILE"
    fi

    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    CPU_IDLE=$(get_cpu_idle)
    MEM_USED=$(get_mem_used_percent)
    DISK_USED=$(get_disk_used_percent)
    NET_USAGE=$(get_net_usage)

    echo "$TIMESTAMP | $CPU_IDLE | $MEM_USED | $DISK_USED | $NET_USAGE" >> "$LOG_FILE"

    sleep 60
done
