#!/usr/bin/env bash

AMR_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P) || exit 1

if [[ ${1:-} != --amr-runtime ]]; then
    if [[ ! -x /usr/bin/bwrap ]]; then
        echo "AMR requires bubblewrap (/usr/bin/bwrap)." >&2
        exit 1
    fi
    # The installed nodes still open files under /home/reeman. Map that
    # directory to this package for the lifetime of bringup and its children.
    exec /usr/bin/bwrap --bind / / --dev-bind /dev /dev --bind "$AMR_ROOT" /home/reeman \
        --setenv HOME /home/reeman --unsetenv BASH_ENV --chdir /home/reeman \
        -- /bin/bash --noprofile --norc data/bringup.sh --amr-runtime "$@"
fi
shift

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
source "$AMR_ROOT/web/ros_env.sh" || exit 1
amr_source_ros "$AMR_ROOT" || exit 1

config_values=$(/usr/bin/python3 - "$AMR_ROOT/data/config_bring.yaml" <<'PY'
import sys
import yaml

with open(sys.argv[1], encoding="utf-8") as config_file:
    config = yaml.safe_load(config_file)
keys = ("yoyo_model", "laser_model", "imu_model", "d3_model", "socket_model", "agv_model")
for key in keys:
    value = config[key]
    if type(value) not in (str, int) or not str(value).strip() or "\n" in str(value):
        raise ValueError(f"Invalid value for {key}")
    print(value)
PY
) || exit 1
mapfile -t models <<< "$config_values"
yoyo_model=${models[0]}
laser_model=${models[1]}
imu_model=${models[2]}
d3_model=${models[3]}
socket_model=${models[4]}
agv_model=${models[5]}
echo -e "yoyo_model =" $yoyo_model
echo -e "laser_model =" $laser_model
echo -e "imu_model =" $imu_model
echo -e "d3_model =" $d3_model
echo -e "socket_model =" $socket_model
echo -e "agv_model =" $agv_model

export YOYO_MODEL=$yoyo_model
export LASER_MODEL=$laser_model
export IMU_MODEL=$imu_model
export D3_MODEL=$d3_model
export SOCKET_MODEL=$socket_model
export AGV_MODEL=$agv_model

LOG_PATH="$AMR_ROOT/downfile/roslog"
mkdir -p -- "$LOG_PATH" "$ROS_HOME" || exit 1

sleep 1

if [ "$1" = "debug" ] ; then
    IFACE=$(cat /proc/net/wireless | perl -ne '/(\w+):/ && print $1')
    IP=$(ifconfig $IFACE | grep -Eo 'inet (addr:)?([0-9]*\.){3}[0-9]*' | grep -Eo '([0-9]*\.){3}[0-9]*' | grep -v '127.0.0.1')
    if [[ $IP =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
        echo -e "\033[33mDebug master use ip success\e[0m"
        export ROS_IP=$IP
        export ROS_HOSTNAME=$IP
        export ROS_MASTER_URI=http://$IP:11311
    else
        echo -e "\033[33mDebug master use ip failed\e[0m"
        export ROS_HOSTNAME=localhost
        export ROS_IP=127.0.0.1
        export ROS_MASTER_URI=http://127.0.0.1:11311
    fi
else
    export ROS_HOSTNAME=localhost
    export ROS_IP=127.0.0.1
    export ROS_MASTER_URI=http://127.0.0.1:11311
fi

export ROSCONSOLE_FORMAT='[${severity}] [${time}] [${node} line ${line}]: ${message}'

echo -e "\033[96mip = $ROS_IP\e[0m"
echo -e "\033[96mhostname = $ROS_HOSTNAME\e[0m"
echo -e "\033[96mmaster uri = $ROS_MASTER_URI\e[0m"

# 硬盘超过75%删除大文件，超过85%删除全部log
disk_used=$(df -P "$AMR_ROOT" | awk 'NR == 2 {print int($5)}')
if [[ $disk_used -ge 85 ]] ; then
    echo -e "\033[92mHard disk usage exceeds 85%"
    find "$LOG_PATH" -type f -delete
elif [[ $disk_used -ge 75 ]] ; then
    echo -e "\033[92mHard disk usage exceeds 75%"
    find "$LOG_PATH" -type f -size +2G -delete
fi

sleep 3

find "$LOG_PATH" -mtime +4 -type f -delete
author=yoyo

# Serve the HTML console and its ROS-backed API from this package. The API
# starts before roslaunch and waits for the ROS master, so no shell profile is
# needed and the browser uses a single origin at port 8080.
WEB_API_PID=
if [[ ${AMR_DISABLE_WEB_API:-0} != 1 ]]; then
    python3 "$AMR_ROOT/web/api_server.py" \
        --host "${AMR_WEB_HOST:-0.0.0.0}" \
        --port "${AMR_WEB_PORT:-8080}" \
        >> "$LOG_PATH/web-api.log" 2>&1 &
    WEB_API_PID=$!
    cleanup_web_api() {
        if [[ -n ${WEB_API_PID:-} ]] && kill -0 "$WEB_API_PID" 2>/dev/null; then
            kill "$WEB_API_PID" 2>/dev/null || true
            wait "$WEB_API_PID" 2>/dev/null || true
        fi
    }
    trap cleanup_web_api EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM

    web_api_ready=0
    for _ in {1..40}; do
        if ! kill -0 "$WEB_API_PID" 2>/dev/null; then
            echo "AMR HTML/API failed to start; see $LOG_PATH/web-api.log" >&2
            tail -n 40 "$LOG_PATH/web-api.log" >&2
            exit 1
        fi
        if curl --silent --show-error --fail "http://127.0.0.1:${AMR_WEB_PORT:-8080}/healthz" >/dev/null 2>&1; then
            web_api_ready=1
            break
        fi
        sleep 0.1
    done
    if [[ $web_api_ready != 1 ]]; then
        echo "AMR HTML/API did not become ready on port ${AMR_WEB_PORT:-8080}" >&2
        exit 1
    fi
fi
stdbuf -oL roslaunch yoyo_bringup yoyo_robot.launch "author:=$author" 2>&1 | tee "$LOG_PATH/`echo $(date +\"%y-%m-%d-%H-%M-%S\")`.log"
