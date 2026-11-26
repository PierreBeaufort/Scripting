#!/bin/bash

# Set threshold to 80%
THRESHOLD=0

#Extract disc use percentage as numerical value :
#df -h >checks root filesystem
#awk 'NR==2 {print $5}' >take the 'Use%' result that we need
#sed 's/%//' >remove the '%' to use numerical value only
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

#Compare result to threshold
#If usage is equal or greater than threshold then warn
#Write output in disc.log with date and threshold if warning
#Else simply echo disc usage
if [ "$USAGE" -ge "$THRESHOLD" ]; then
	echo "Warning: Disk usage is at ${USAGE}% on $(hostname)"
	echo "$(date) | Warning: Disk usage is at ${USAGE}% on $(hostname), threshold was set to ${THRESHOLD}%" >> logs/disc.log
else
	echo "Disk usage is at ${USAGE}% on $(hostname)"
fi
