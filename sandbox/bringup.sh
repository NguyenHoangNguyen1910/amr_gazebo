#!/usr/bin/env bash
set -eo pipefail

SANDBOX_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
AMR_ROOT=$(dirname -- "$SANDBOX_ROOT")

if [[ ${1:-} != --amr-runtime ]]; then
    if ! command -v bwrap >/dev/null; then
        echo "AMR sandbox requires bubblewrap." >&2
        exit 1
    fi
    # The vendor runtime expects this path inside the mount namespace.
    RUNTIME_ROOT=/home/reeman
    BWRAP_HOME_ARGS=()
    if [[ ! -d "$RUNTIME_ROOT" ]]; then
        BWRAP_HOME_ARGS+=(--tmpfs /home)
        if [[ -d "${HOME:-}" && "$HOME" == /home/* && "$HOME" != "$RUNTIME_ROOT" ]]; then
            BWRAP_HOME_ARGS+=(--bind "$HOME" "$HOME")
        fi
    fi
    RUNTIME_MOUNTS=()
    if [[ ${1:-} == --bag && $(stat -f -c %T "$AMR_ROOT") =~ ^(v9fs|9p)$ ]]; then
        source "$SANDBOX_ROOT/runtime_cache.bash"
        if cached_runtime=$(sandbox_cached_runtime "$AMR_ROOT"); then
            echo "[SANDBOX] Using Linux cache for ROS runtime."
            for prefix in "${SANDBOX_RUNTIME_PREFIXES[@]}"; do
                RUNTIME_MOUNTS+=(--ro-bind "$cached_runtime/$prefix" "$RUNTIME_ROOT/$prefix")
            done
        fi
    fi
    exec bwrap --bind / / --dev-bind /dev /dev \
        "${BWRAP_HOME_ARGS[@]}" --ro-bind "$AMR_ROOT" "$RUNTIME_ROOT" \
        "${RUNTIME_MOUNTS[@]}" \
        --bind "$SANDBOX_ROOT" "$RUNTIME_ROOT/sandbox" \
        --setenv HOME "$RUNTIME_ROOT" \
        --unsetenv BASH_ENV --chdir "$RUNTIME_ROOT" \
        -- /bin/bash --noprofile --norc sandbox/bringup.sh --amr-runtime "$@"
fi
shift

MODE="gazebo"
GUI="true"
BAG_FILE=""
EXTRA_ARGS=()
while [[ $# -gt 0 ]]; do
    case "$1" in
        --mock)
            MODE="mock"
            GUI="false"
            shift
            ;;
        --headless)
            GUI="false"
            shift
            ;;
        --bag)
            MODE="bag"
            GUI="false"
            if [[ -n "${2:-}" && "${2:-}" != --* && "${2:-}" != *:=* ]]; then
                BAG_FILE="$2"
                shift 2
            else
                BAG_FILE="$SANDBOX_ROOT/datasets/reeman_ref.bag"
                shift
            fi
            ;;
        *)
            EXTRA_ARGS+=("$1")
            shift
            ;;
    esac
done

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
source "$SANDBOX_ROOT/setup.bash" || exit 1

if [[ "$MODE" == "bag" ]]; then
    [[ "$BAG_FILE" == /* ]] || BAG_FILE="$SANDBOX_ROOT/$BAG_FILE"
    if [[ ! -r "$BAG_FILE" ]]; then
        echo "Cannot read bag: $BAG_FILE" >&2
        exit 2
    fi
    EXTRA_ARGS+=("bag_file:=$BAG_FILE")
fi

config_values=$(/usr/bin/python3 - "$AMR_ROOT/data/config_bring.yaml" <<'PY'
import sys, yaml
with open(sys.argv[1], encoding="utf-8") as f:
    cfg = yaml.safe_load(f)
for k in ("yoyo_model", "laser_model"):
    print(cfg[k])
PY
) || exit 1
mapfile -t models <<< "$config_values"
export YOYO_MODEL=${models[0]}
export LASER_MODEL=${models[1]}
export ROSCONSOLE_FORMAT='[${severity}] [${time}] [${node} line ${line}]: ${message}'

LOG_PATH="$SANDBOX_ROOT/.state/logs"
mkdir -p -- "$LOG_PATH" "$ROS_HOME" || exit 1

echo -e "\033[96m[SANDBOX] mode=$MODE gui=$GUI model=$YOYO_MODEL laser=$LASER_MODEL amr_root=$AMR_ROOT\033[0m"

launch=(roslaunch)
case "$(stat -f -c %T "$SANDBOX_ROOT")" in
    v9fs|9p)
        # WSL Windows drives can take longer to load the bundled Python runtime.
        launch=(python3 -c '
import roslaunch
import roslaunch.launch

roslaunch.launch._TIMEOUT_MASTER_START = 60.0
roslaunch.main()
')
        ;;
esac

stdbuf -oL "${launch[@]}" sandbox_sim sandbox_bringup.launch \
    "amr_root:=$AMR_ROOT" "mode:=$MODE" "gui:=$GUI" "${EXTRA_ARGS[@]}" \
    2>&1 | tee "$LOG_PATH/sandbox-$(date +'%y-%m-%d-%H-%M-%S').log"
