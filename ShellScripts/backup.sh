#!/usr/bin/env bash
# Author: Kartik Singh | Roll No: 2601730395
# Purpose: Create a timestamped compressed archive of a source folder.

set -u

if [[ $# -lt 1 ]]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="${1%/}"
if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "Error: Folder does not exist: $1"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR" || {
    echo "Error: Could not create backup directory."
    exit 1
}

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"
LOG_PATH="$BACKUP_DIR/backup.log"

SOURCE_PARENT="$(dirname "$SOURCE_DIR")"
SOURCE_NAME="$(basename "$SOURCE_DIR")"

if tar -czf "$ARCHIVE_PATH" -C "$SOURCE_PARENT" "$SOURCE_NAME"; then
    SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"
    echo "Backup created successfully!"
    echo "File: $ARCHIVE_NAME"
    echo "Location: $ARCHIVE_PATH"
    echo "Size: $SIZE"
    printf '%s - SUCCESS - %s - %s\n' "$TIMESTAMP" "$ARCHIVE_NAME" "$SIZE" >> "$LOG_PATH"
else
    echo "Backup failed."
    printf '%s - FAILED - %s\n' "$TIMESTAMP" "$ARCHIVE_NAME" >> "$LOG_PATH"
    rm -f "$ARCHIVE_PATH"
    exit 1
fi
