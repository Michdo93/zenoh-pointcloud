#!/bin/bash
trap "killall zenohd; exit" SIGINT SIGTERM

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
zenohd -c $SCRIPT_DIR/../config/router/realsense_rosject_config.json5 &
zenoh-bridge-dds -c $SCRIPT_DIR/../config/zenoh-plugin-dds/realsense_rosject_config.json5