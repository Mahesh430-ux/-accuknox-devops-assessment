#!/bin/bash

LOG_FILE="$(dirname "$0")/../logs/system-health.log"

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

mkdir -p "$(dirname "$LOG_FILE")"

echo "===================================="
echo "       SYSTEM HEALTH REPORT"
echo "===================================="

# CPU usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}')
CPU=${CPU%.*}

echo "CPU Usage: ${CPU}%"

if [ "$CPU" -gt "$CPU_THRESHOLD" ]; then
    echo "ALERT: High CPU usage!"
fi

# Memory usage
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

echo "Memory Usage: ${MEMORY}%"

if [ "$MEMORY" -gt "$MEMORY_THRESHOLD" ]; then
    echo "ALERT: High memory usage!"
fi

# Disk usage
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: ${DISK}%"

if [ "$DISK" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: High disk usage!"
fi

# Running processes
PROCESSES=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESSES"

echo "Report generated: $(date)" | tee -a "$LOG_FILE"

echo "===================================="
echo "System monitoring completed."
