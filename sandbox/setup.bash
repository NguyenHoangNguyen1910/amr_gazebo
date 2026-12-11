#!/usr/bin/env bash
SANDBOX_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || return 1
AMR_ROOT=$(dirname -- "$SANDBOX_ROOT")
export SANDBOX_ROOT AMR_ROOT

source "$AMR_ROOT/web/ros_env.sh" || return 1
amr_source_ros "$AMR_ROOT" || return 1
export ROS_PACKAGE_PATH="$SANDBOX_ROOT/src:$ROS_PACKAGE_PATH"
export PYTHONPATH="$SANDBOX_ROOT/src/sandbox_sim/src${PYTHONPATH:+:$PYTHONPATH}"
export ROS_HOME="$SANDBOX_ROOT/.state/ros"

# Use the same logging config without making every ROS process scan for rosgraph.
if [[ -z ${ROS_PYTHON_LOG_CONFIG_FILE:-} ]]; then
    for sandbox_log_config in \
        "$ROS_HOME/config/python_logging."{conf,yaml} \
        "${ROS_ETC_DIR:-/etc/ros}/python_logging."{conf,yaml} \
        "$AMR_ROOT/ros/noetic/share/rosgraph/conf/python_logging."{conf,yaml}; do
        if [[ -f "$sandbox_log_config" ]]; then
            export ROS_PYTHON_LOG_CONFIG_FILE="$sandbox_log_config"
            break
        fi
    done
    unset sandbox_log_config
fi

export ROS_HOSTNAME=localhost ROS_IP=127.0.0.1 ROS_MASTER_URI=http://127.0.0.1:11312
