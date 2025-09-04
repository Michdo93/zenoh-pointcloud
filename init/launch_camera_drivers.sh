#!/bin/bash

source /opt/ros/humble/setup.bash
source /home/theconstruct/camera_ws/install/setup.bash
ROS_DOMAIN_ID=2 ros2 launch astra_camera astra_tc.launch.xml 
