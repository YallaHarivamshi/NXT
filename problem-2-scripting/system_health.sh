#!/bin/bash

LOG_FILE="$HOME/problem-2-scripting/system_health.log"

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=300

echo "========== SYSTEM HEALTH REPORT =========="

# CPU usage
read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
IDLE1=$((idle + iowait))
TOTAL1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
IDLE2=$((idle + iowait))
TOTAL2=$((user + nice + system + idle + iowait + irq + softirq + steal))

CPU_USAGE=$(awk -v t1="$TOTAL1" -v t2="$TOTAL2" \
-v i1="$IDLE1" -v i2="$IDLE2" \
'BEGIN { if(t2==t1) print 0; else printf "%.2f", (1-(i2-i1)/(t2-t1))*100 }')

# Memory usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.2f", ($2-$7)/$2*100}')

# Disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Process count
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "CPU Usage: $CPU_USAGE%"
echo "Memory Usage: $MEMORY_USAGE%"
echo "Disk Usage: $DISK_USAGE%"
echo "Running Processes: $PROCESS_COUNT"

{
    echo "Date: $(date)"
    echo "CPU Usage: $CPU_USAGE%"
    echo "Memory Usage: $MEMORY_USAGE%"
    echo "Disk Usage: $DISK_USAGE%"
    echo "Running Processes: $PROCESS_COUNT"
} >> "$LOG_FILE"

# Alerts
if awk -v x="$CPU_USAGE" -v t="$CPU_THRESHOLD" 'BEGIN {exit !(x>t)}'; then
    echo "ALERT: High CPU usage!" | tee -a "$LOG_FILE"
fi

if awk -v x="$MEMORY_USAGE" -v t="$MEMORY_THRESHOLD" 'BEGIN {exit !(x>t)}'; then
    echo "ALERT: High Memory usage!" | tee -a "$LOG_FILE"
fi

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: High Disk usage!" | tee -a "$LOG_FILE"
fi

if [ "$PROCESS_COUNT" -gt "$PROCESS_THRESHOLD" ]; then
    echo "ALERT: Too many running processes!" | tee -a "$LOG_FILE"
fi

echo "Monitoring completed."
