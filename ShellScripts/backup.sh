#!/bin/bash
# Author: Bhavya (2601730019)
# Usage: ./backup.sh <source_directory>
if [ $# -ne 1 ] || [ ! -d "$1" ]; then
  echo "Usage: $0 <source_directory>"; exit 1
fi
DEST="$HOME/backups"; mkdir -p "$DEST"
FILE="$DEST/backup_$(basename "$1")_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$FILE" -C "$(dirname "$1")" "$(basename "$1")" \
  && echo "Backup successful: $FILE" || { echo "Backup failed"; exit 1; }
