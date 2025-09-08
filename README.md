# Zenoh-Pointcloud

Zenoh implementation to connect a depth camera (pointcloud messages) to a remote rosject within the legacy RRL service.

This means that all robot's data travels through DDS **except** the depth camera data, which will travel through Zenoh.

- To connect, zenoh must be installed. Use `install_zenoh.sh`.
- For the robot, the latest version can be installed.
- **For the rosject, the latest version that works is 1.2.0, so that's why `install_zenoh.sh` installs that version.**
---
- In order for bridge to work, the depth camera drivers launched in the robot **must not** have the `CYCLONEDDS_URI` variable set. 

Make sure you `unset CYCLONEDDS_URI` before you run drivers.

- In order for bridge to work, the depth camera drivers launched in the robot **must** be launched in `ROS_DOMAIN_ID=1`. That way, the DDS transport does not interfere with Zenoh transport. 

Make sure you set the domain before you run drivers (`ROS_DOMAIN_ID=1 ros2 launch ...`)
---

Two scripts in `init/` are used to connect camera to rosject. To run:

- In host: `./robot.sh`.
- In rosject: `./rosject.sh`.

Specific ROS 2 topics can be allowed/denied in `.json5` config files inside `config/`.
