#!/bin/bash

# Automatic File Backup System

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$BASE_DIR/source"
DEST="$BASE_DIR/backup"

# Current date and time
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup filename
BACKUP_FILE="backup_$DATE.tar.gz"

echo "================================"
echo "   AUTOMATIC FILE BACKUP SYSTEM"
echo "================================"

# Check source folder
if [ ! -d "$SOURCE" ]; then
    echo "Source folder does not exist!"
    exit 1
fi

# Create destination folder if missing
mkdir -p "$DEST"

# Create compressed backup
tar -czf "$DEST/$BACKUP_FILE" -C "$SOURCE" .

# Check backup status
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup file: $BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi

echo "================================"
