#!/bin/bash

# To add this to a crontab:
# >> sudo crontab -e
# (execute every hour)
# >> 0 * * * * /path/to/kill_zenoh.sh

# Check if the script is run as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root or with sudo"
    exit 1
fi

# Find and kill processes with the word "camera"
pkill -f "camera"

# Check if any processes were killed
if [ $? -eq 0 ]; then
    echo "Processes containing 'camera' have been killed."
else
    echo "No processes containing 'zenoh' were found."
fi
