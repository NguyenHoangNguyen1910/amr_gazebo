cmake_minimum_required(VERSION 3.0.2)
project(sandbox_sim LANGUAGES NONE)

find_package(catkin REQUIRED)
catkin_python_setup()
catkin_package()

catkin_install_python(PROGRAMS
  scripts/bag_loop_replayer.py
  scripts/sensor_replay_node.py
  tests/verify_sandbox.py
  tests/ab_test_comparator.py
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)
install(PROGRAMS scripts/run_gzserver.sh scripts/run_gzclient.sh
  DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
)
install(DIRECTORY launch config urdf worlds
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}
)
