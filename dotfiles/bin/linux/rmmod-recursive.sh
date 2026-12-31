#!/usr/bin/env bash
set -euo pipefail

dry_run=0
reload=0
modules=()

sudo systemctl stop alsa-state.service alsa-restore.service
systemctl --user stop \
  pipewire-pulse.socket pipewire.socket \
  wireplumber.service pipewire-pulse.service pipewire.service
sudo systemctl stop alsa-restore.service
sleep 1
sudo fuser -v /dev/snd/

usage() {
  cat <<'EOF'
Usage: rmmod-recursive.sh [-n|--dry-run] [--reload] <module> [module...]

Recursively unloads the specified kernel modules by first unloading any
modules that hold a reference to them (from /proc/modules), then calling
`sudo modprobe -v -r` on each module (which also removes unused dependencies).

Options:
  -n, --dry-run  Print the commands without executing them.
      --reload   Reinsert every removed module afterwards, in reverse order
                 (dependencies load before the modules that use them). Use
                 this to restart a module stack, e.g.:
                 rmmod-recursive.sh --reload snd_usb_audio snd_hda_intel
  -h, --help     Show this help.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
  -n | --dry-run)
    dry_run=1
    shift
    ;;
  --reload)
    reload=1
    shift
    ;;
  -h | --help)
    usage
    exit 0
    ;;
  --)
    shift
    modules+=("$@")
    break
    ;;
  -*)
    echo "Unknown option: $1" >&2
    usage >&2
    exit 2
    ;;
  *)
    modules+=("$1")
    shift
    ;;
  esac
done

if [[ ${#modules[@]} -eq 0 ]]; then
  usage >&2
  exit 2
fi

declare -A loaded=()
declare -A holders=()
declare -A visited=()
order=()

load_proc_modules() {
  loaded=()
  holders=()
  local name _size _ref deps _rest
  while read -r name _size _ref deps _rest; do
    loaded["$name"]=1
    if [[ "$deps" != "-" && -n "$deps" ]]; then
      holders["$name"]="${deps%,}"
    else
      holders["$name"]=""
    fi
  done </proc/modules
}

collect_order() {
  local mod="$1"
  if [[ -n "${visited[$mod]:-}" ]]; then
    return
  fi
  visited["$mod"]=1

  if [[ -z "${loaded[$mod]:-}" ]]; then
    return
  fi

  local dep_list="${holders[$mod]:-}"
  if [[ -n "$dep_list" ]]; then
    local dep
    local IFS=','
    for dep in $dep_list; do
      [[ -n "$dep" ]] && collect_order "$dep"
    done
  fi

  order+=("$mod")
}

load_proc_modules

normalized=()
for raw in "${modules[@]}"; do
  mod="${raw//-/_}"
  normalized+=("$mod")
  if [[ -z "${loaded[$mod]:-}" ]]; then
    echo "Skipping $mod (not loaded)" >&2
    continue
  fi
  collect_order "$mod"
done

if [[ ${#order[@]} -eq 0 ]]; then
  echo "Nothing to remove."
  exit 0
fi

failed=()
for mod in "${order[@]}"; do
  if [[ $dry_run -eq 1 ]]; then
    echo "[dry-run] sudo modprobe -v -r $mod"
    continue
  fi

  if ! grep -q "^${mod} " /proc/modules; then
    echo "Already removed: $mod"
    continue
  fi

  if ! sudo modprobe -v -r "$mod"; then
    failed+=("$mod")
  fi
done

reload_failed=()
if [[ $reload -eq 1 ]]; then
  # Reverse of the removal order, so dependencies load before their users.
  for ((i = ${#order[@]} - 1; i >= 0; i--)); do
    mod="${order[$i]}"
    if [[ $dry_run -eq 1 ]]; then
      echo "[dry-run] sudo modprobe -v $mod"
      continue
    fi

    if grep -q "^${mod} " /proc/modules; then
      echo "Already loaded: $mod"
      continue
    fi

    if ! sudo modprobe -v "$mod"; then
      reload_failed+=("$mod")
    fi
  done
fi

if [[ $dry_run -eq 1 ]]; then
  exit 0
fi

if [[ $reload -eq 1 ]]; then
  missing=()
  for mod in "${order[@]}"; do
    if ! grep -q "^${mod} " /proc/modules; then
      missing+=("$mod")
    fi
  done

  if [[ ${#failed[@]} -gt 0 || ${#reload_failed[@]} -gt 0 || ${#missing[@]} -gt 0 ]]; then
    echo "Could not remove and reload all modules." >&2
    for mod in "${failed[@]}"; do
      echo "  failed to remove: $mod" >&2
    done
    for mod in "${reload_failed[@]}"; do
      echo "  failed to reload: $mod" >&2
    done
    for mod in "${missing[@]}"; do
      echo "  not loaded after reload: $mod" >&2
    done
    exit 1
  fi
  exit 0
fi

remaining=()
for mod in "${normalized[@]}"; do
  if grep -q "^${mod} " /proc/modules; then
    remaining+=("$mod")
  fi
done

if [[ ${#remaining[@]} -gt 0 || ${#failed[@]} -gt 0 ]]; then
  echo "Could not remove all modules." >&2
  for mod in "${remaining[@]}"; do
    awk -v m="$mod" '$1 == m {print "  still loaded:", $1, "refcount=" $3, "holders=" $4}' /proc/modules >&2
  done
  exit 1
fi
