#!/usr/bin/env bash

amr_strip_prefix_paths() {
    local variable="$1"
    local entry result=""
    local -a entries=()

    IFS=: read -r -a entries <<< "${!variable:-}"
    for entry in "${entries[@]}"; do
        [[ -n "$entry" ]] || continue
        case "$entry" in
            */ros/noetic|*/ros/noetic/*|*/catkin_ws/install_isolated|*/catkin_ws/install_isolated/*|*/reeman_ws/install|*/reeman_ws/install/*)
                continue
                ;;
        esac
        result="${result:+$result:}$entry"
    done

    if [[ -n "$result" ]]; then
        printf -v "$variable" '%s' "$result"
        export "$variable"
    else
        unset "$variable"
    fi
}

amr_source_ros() {
    local root="$1"
    local ros_base="$root/ros/noetic"
    local setup_file
    local -a setup_files=(
        "$ros_base/local_setup.bash"
        "$root/catkin_ws/install_isolated/local_setup.bash"
        "$root/reeman_ws/install/local_setup.bash"
    )

    for setup_file in "${setup_files[@]}"; do
        if [[ ! -r "$setup_file" ]]; then
            echo "Missing AMR-local ROS setup: $setup_file" >&2
            return 1
        fi
    done

    # Discard inherited ROS metadata and remove old ROS/workspace prefixes.
    unset ROS_ROOT ROS_DISTRO ROS_VERSION ROS_PYTHON_VERSION ROS_ETC_DIR
    unset ROS_PACKAGE_PATH ROSLISP_PACKAGE_DIRECTORIES ROS_LOG_DIR CMAKE_PREFIX_PATH
    amr_strip_prefix_paths PATH
    amr_strip_prefix_paths LD_LIBRARY_PATH
    amr_strip_prefix_paths PYTHONPATH
    amr_strip_prefix_paths PKG_CONFIG_PATH

    source "${setup_files[0]}" || return 1
    source "${setup_files[1]}" || return 1
    source "${setup_files[2]}" || return 1

    export ROS_PACKAGE_PATH="$root/reeman_ws/install/share:$root/catkin_ws/install_isolated/share:$ros_base/share"
    export ROS_HOME="$root/.ros"
}
