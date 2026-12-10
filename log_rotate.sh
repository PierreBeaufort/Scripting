#!/bin/bash

# Configuration
LOG_DIR="logs"
MAX_SIZE=1000000
DAYS_LIMIT=30

# Backup for safety
python3 backup.py

# File size check
for file in $LOG_DIR/*; do
CURRENT_SIZE=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null)
if [ "$CURRENT_SIZE" -gt "$MAX_SIZE" ]; then
	echo "Size difference met for $file: ($CURRENT_SIZE/$MAX_SIZE octets), deleting file..."
	rm $file
	echo "File $file has been removed successfully."
fi
done

# Deleting files older than the days limit
find "$LOG_DIR" -type f -name "*.log" -mtime +"$DAYS_LIMIT" -delete

#Test for files older than 1 minute
#find "$LOG_DIR" -type f -name "*.log" -mmin +1 -delete

echo "Rotation success."
