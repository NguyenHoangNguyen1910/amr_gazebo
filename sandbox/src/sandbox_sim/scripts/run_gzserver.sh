#!/usr/bin/env bash
set -e

# Self-contained gzserver launcher (does NOT require pkg-config or libgazebo11-dev)
AMR_ROOT="${AMR_ROOT:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../../.." && pwd -P)}"

for setup_sh in /usr/share/gazebo/setup.sh /usr/share/gazebo-11/setup.sh; do
    if [[ -r "$setup_sh" ]]; then
        # shellcheck disable=SC1090
        source "$setup_sh"
        break
    fi
done

export GAZEBO_PLUGIN_PATH="$AMR_ROOT/ros/noetic/lib:${GAZEBO_PLUGIN_PATH:-}"
export LD_LIBRARY_PATH="${GAZEBO_PLUGIN_PATH}:${LD_LIBRARY_PATH:-}"
export GAZEBO_MODEL_DATABASE_URI=""

if [[ -n ${SANDBOX_ROOT:-} ]]; then
    export HOME="$SANDBOX_ROOT/.state"
fi
if ! mkdir -p "${HOME:-/tmp}/.gazebo" 2>/dev/null; then
    export HOME="/tmp/amr_gazebo_home"
    mkdir -p "$HOME/.gazebo"
fi

# Separate ROS remapping args (__name:=..., __log:=...) from gzserver args
GZ_ARGS=()
ROS_ARGS=()
for arg in "$@"; do
    case "$arg" in
        *:=*) ROS_ARGS+=("$arg") ;;
        *)    GZ_ARGS+=("$arg") ;;
    esac
done

exec gzserver "${GZ_ARGS[@]}" \
    -s "$AMR_ROOT/ros/noetic/lib/libgazebo_ros_paths_plugin.so" \
    -s "$AMR_ROOT/ros/noetic/lib/libgazebo_ros_api_plugin.so" \
    "${ROS_ARGS[@]}"
