#!/bin/bash

# This script kills camera_bringup.launch.xml, which launches:
# realsense2_camera node
# static_transform_publisher from base_link -> camera_link

# Find and kill processes containing the specified keywords
processes=$(pgrep -a -f 'realsense2_camera|static_transform_publisher')
if [ -n "$processes" ]; then
    echo "Processes found, killing..."
    echo "$processes" | while read -r line; do
        kill -9 $(echo "$line" | awk '{print $1}')
    done
    echo "Processes killed."
else
    echo "No processes found."
fi
