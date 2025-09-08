# Zenoh-Pointcloud

Zenoh implementation to connect a depth camera (pointcloud messages) to a remote rosject.

- To connect, zenoh must be installed. Use `install_zenoh.sh`.

Two scripts in `init/` are used to connect camera to rosject. To run:

- In host: `./robot.sh`.
- In rosject: `./rosject.sh`.

Specific ROS 2 topics can be allowed/denied in `.json5` config files inside `config/`.
