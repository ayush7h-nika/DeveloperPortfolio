#!/usr/bin/env bash
# Author: Ayush Singh (2601060140) - DeveloperPortfolio Capstone

if [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Folder '$SOURCE_DIR' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
  ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup created successfully: $ARCHIVE_PATH (Size: $ARCHIVE_SIZE)"
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] SUCCESS: Created $ARCHIVE_NAME ($ARCHIVE_SIZE) from $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: Backup failed for '$SOURCE_DIR'."
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] FAILED: Could not create backup from $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
