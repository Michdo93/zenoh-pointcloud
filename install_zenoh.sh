#!/bin/bash

sudo apt update &
echo "deb [trusted=yes] https://download.eclipse.org/zenoh/debian-repo/ /" | sudo tee -a /etc/apt/sources.list > /dev/null &
sudo apt update &
sudo apt install zenoh & 
sudo apt install zenoh-bridge-dds 