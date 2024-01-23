#!/bin/bash

source /opt/ros/humble/setup.bash
source /home/theconstruct/ros2_ws/install/setup.bash
ROS_DOMAIN_ID=1 ros2 launch ur_robot_driver camera_bringup.launch.xml 
