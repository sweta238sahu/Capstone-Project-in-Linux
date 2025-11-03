#!/bin/bash

# --- Configuration ---
SOURCE_DIR="/home/swetasahu/Regdno" # **CHANGE THIS** to the directory you want to back up
BACKUP_DIR="/home/swetasahu/capstone_maintenance_suite" # **CHANGE THIS** to your preferred backup location
DATE=$(date +%Y-%m-%d_%H%M%S)
BACKUP_FILE="system_backup_$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

# Create the backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "[$DATE] Starting backup of $SOURCE_DIR..." | tee -a "$LOG_FILE"

# The backup command: -c (create), -z (gzip compress), -f (filename)
if tar -czf "$BACKUP_DIR/$BACKUP_FILE" "$SOURCE_DIR"; then
    echo "[$DATE] Backup successful: $BACKUP_FILE created." | tee -a "$LOG_FILE"
    echo "Backup size: $(du -sh "$BACKUP_DIR/$BACKUP_FILE" | awk '{print $1}')" | tee -a "$LOG_FILE"
else
    echo "[$DATE] ERROR: Backup failed!" | tee -a "$LOG_FILE"
    exit 1
fi
