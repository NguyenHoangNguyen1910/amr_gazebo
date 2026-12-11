# Reuse only a clean Git snapshot of the bundled runtime.
SANDBOX_RUNTIME_PREFIXES=(ros/noetic catkin_ws/install_isolated reeman_ws/install)

sandbox_cached_runtime() (
    local root=$1 prefix commit snapshot changes row key cache tmp
    local -a trees=()
    [[ -n ${HOME:-} && "$HOME" != /home/reeman && "$HOME" != /home/reeman/* ]] || return 1
    case "$(stat -f -c %T "$HOME")" in
        v9fs|9p) return 1 ;;
    esac

    commit=$(git -C "$root" rev-parse --verify HEAD 2>/dev/null) || return 1
    changes=$(git -C "$root" -c core.trustctime=false -c core.checkStat=minimal --no-optional-locks \
        status --porcelain=v1 --untracked-files=normal --ignored=matching -- "${SANDBOX_RUNTIME_PREFIXES[@]}") || return 1
    while IFS= read -r row; do
        [[ -z "$row" || "$row" =~ ^(\?\?|!!)\ .+/__pycache__/$ ]] || return 1
    done <<< "$changes"

    for prefix in "${SANDBOX_RUNTIME_PREFIXES[@]}"; do
        trees+=("$commit:$prefix")
    done
    snapshot=$(git -C "$root" rev-parse "${trees[@]}") || return 1
    key=$(printf '%s\n' "$snapshot" | sha256sum) || return 1

    umask 077
    cache="${XDG_CACHE_HOME:-$HOME/.cache}/amr-sandbox/runtime-v1"
    mkdir -p -- "$cache" || return 1
    case "$(stat -f -c %T "$cache")" in
        v9fs|9p) return 1 ;;
    esac
    cache="$cache/${key%% *}"
    if [[ ! -d "$cache" ]]; then
        tmp=$(mktemp -d "${cache}.tmp.XXXXXX") || return 1
        trap 'rm -rf -- "$tmp"' EXIT
        set -o pipefail
        git -C "$root" archive "$commit" -- "${SANDBOX_RUNTIME_PREFIXES[@]}" |
            tar -x -C "$tmp" || return 1
        for prefix in "${SANDBOX_RUNTIME_PREFIXES[@]}"; do
            [[ -d "$tmp/$prefix" ]] || return 1
        done
        mv -T -- "$tmp" "$cache" 2>/dev/null || [[ -d "$cache" ]] || return 1
    fi
    for prefix in "${SANDBOX_RUNTIME_PREFIXES[@]}"; do
        [[ -d "$cache/$prefix" ]] || return 1
    done
    printf '%s\n' "$cache"
)
