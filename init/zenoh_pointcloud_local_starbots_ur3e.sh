#!/bin/bash
trap "killall zenohd; exit" SIGINT SIGTERM

#SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
#zenohd -c $SCRIPT_DIR/../config/router/local_config.json5 &
#zenoh-bridge-dds -c $SCRIPT_DIR/../config/zenoh-plugin-dds/local_config.json5
#export ROS_DOMAIN_ID=1
zenoh-bridge-ros2dds -c /home/theconstruct/git-repo/zenoh-pointcloud/config/zenoh-plugin-dds/local_config_starbots_ur3e.json5
