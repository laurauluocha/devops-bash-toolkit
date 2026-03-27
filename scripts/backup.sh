#!/bin/bash

dir=$1

# Check if directory exists
if [ ! -d "$dir" ]; then
  echo "Invalid directory"
  exit 1
fi

mkdir -p backups
mkdir -p logs

timestamp=$(date +%F-%H%M%S)
backup_file="backups/backup_$timestamp.tar.gz"

# Create backup
tar -czf "$backup_file" "$dir"

echo "Backup created: $backup_file"

# Keep only last 5 backups
ls -t backups | tail -n +6 | xargs -I {} rm backups/{}

# Log it
echo "$(date): Backup created $backup_file" >> logs/backup.log
