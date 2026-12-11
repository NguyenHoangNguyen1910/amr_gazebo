#!/usr/bin/env bash
SANDBOX_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || return 1
AMR_ROOT=$(dirname -- "$SANDBOX_ROOT")
export SANDBOX_ROOT AMR_ROOT

source "$AMR_ROOT/web/ros_env.sh" || return 1
amr_source_ros "$AMR_ROOT" || return 1
export ROS_PACKAGE_PATH="$SANDBOX_ROOT/src:$ROS_PACKAGE_PATH"
export PYTHONPATH="$SANDBOX_ROOT/src/sandbox_sim/src${PYTHONPATH:+:$PYTHONPATH}"
export ROS_HOME="$SANDBOX_ROOT/.state/ros"
export ROS_HOSTNAME=localhost ROS_IP=127.0.0.1 ROS_MASTER_URI=http://127.0.0.1:11312
