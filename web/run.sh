#!/usr/bin/env bash
set -e

AMR_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
source "$AMR_ROOT/web/ros_env.sh"
amr_source_ros "$AMR_ROOT"
export ROS_MASTER_URI="${ROS_MASTER_URI:-http://127.0.0.1:11311}"
exec python3 "$AMR_ROOT/web/api_server.py" "$@"
