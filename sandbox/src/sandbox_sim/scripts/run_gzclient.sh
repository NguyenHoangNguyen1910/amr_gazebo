#!/usr/bin/env bash
set -e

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

GZ_ARGS=()
for arg in "$@"; do
    case "$arg" in
        *:=*) ;;
        *) GZ_ARGS+=("$arg") ;;
    esac
done

exec gzclient "${GZ_ARGS[@]}"
