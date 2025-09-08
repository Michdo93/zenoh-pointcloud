#!/bin/bash
trap "killall zenohd; exit" SIGINT SIGTERM

# Set ROS_DOMAIN_ID to not capture all ROS2 traffic in the network, only pointcloud/camera data
export ROS_DOMAIN_ID=1
# Unset CYCLONEDDS_URI because we are capturing default ROS2 traffic in domain 1
unset CYCLONEDDS_URI
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
ROS_DOMAIN_ID=1 zenoh-bridge-ros2dds -c $SCRIPT_DIR/../config/robot.json5
