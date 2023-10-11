#!/bin/bash
trap "killall zenohd; exit" SIGINT SIGTERM

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
zenohd -c $SCRIPT_DIR/../config/router/rosject_config.json5 &
RUST_LOG=trace zenoh-bridge-dds -c $SCRIPT_DIR/../config/zenoh-plugin-dds/rosject_config.json5 2>&1 | grep "/points"
