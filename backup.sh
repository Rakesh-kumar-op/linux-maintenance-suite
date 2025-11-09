#!/bin.bash

# --- backup.sh ---
# Objective: Script for automated system backups.

# Define source and destination (using Documents folder as example)
SOURCE_DIR="$HOME/Documents"
DEST_DIR="$HOME/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$DEST_DIR/backup_$TIMESTAMP.tar.gz"

# Create backup directory if it doesn't exist
mkdir -p "$DEST_DIR"

echo "Starting backup of $SOURCE_DIR..."

# Create the compressed archive. -z = gzip, -c = create, -f = file
tar -czf "$BACKUP_FILE" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
  echo "Backup successful!"
  echo "File created: $BACKUP_FILE"
else
  echo "ERROR: Backup failed." >&2
fi