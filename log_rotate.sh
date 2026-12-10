#!/bin/bash

# Configuration
LOG_DIR="logs"
MAX_SIZE=1000000  # 10MB
RETENTION_DAYS=0

# Vérification taille fichier
for file in $LOG_DIR/*; do
CURRENT_SIZE=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null)
if [ "$CURRENT_SIZE" -gt "$MAX_SIZE" ]; then
	echo "Size difference met for $file: ($CURRENT_SIZE/$MAX_SIZE octets), deleting file..."
	echo "Backing up logs..."
	python3 backup.py
	rm $file
	echo "File $file has been removed successfully."
fi
done

# Nettoyage des anciennes archives
find "$LOG_DIR" -name "*.log" -mtime +$RETENTION_DAYS -delete

echo "Rotation effectuée avec succès."
