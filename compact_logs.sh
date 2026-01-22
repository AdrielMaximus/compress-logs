#!/bin/bash

LOG_DIR="/var/log/system_metrics"
ARCHIVE_DIR="$LOG_DIR/archive"

YESTERDAY=$(date -d "yesterday" +%Y-%m-%d)
SOURCE_LOG="$LOG_DIR/metrics_${YESTERDAY}.log"
DEST_DIR="$ARCHIVE_DIR/$YESTERDAY"

if [ -f "$SOURCE_LOG" ]; then
    mkdir -p "$DEST_DIR"
    tar -czf "$DEST_DIR/metrics_${YESTERDAY}.tar.gz" -C "$LOG_DIR" "metrics_${YESTERDAY}.log"
    rm -f "$SOURCE_LOG"
fi
