#!/usr/bin/env bash
# Update helper for the NixOS configuration and user-level tooling.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname -- "$SCRIPT_DIR")"
HOST="$(hostname -s)"

log() { printf '==> %s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

require() {
  command -v "$1" >/dev/null 2>&1 || die "required command not found: $1"
}

usage() {
  cat <<'EOF'
Usage: scripts/update.sh <target> [<target> ...]

Targets:
  all              system + skills + vim + tmux + firmware check
  system           nix flake update, then nixos-rebuild switch for this host
  skills           npx skills update -g
  vim              git pull for git-managed Vim plugins
  tmux             git pull for git-managed tmux plugins
  firmware         refresh fwupd metadata and list available updates
  firmware-update  refresh fwupd metadata and install firmware updates
  cleanup          nix-collect-garbage (older than 14d) and nix-store --optimise
  help             show this help

Examples:
  scripts/update.sh all
  scripts/update.sh system
  scripts/update.sh skills vim tmux
  scripts/update.sh firmware
EOF
}

update_system() {
  require nix
  require nixos-rebuild

  [ -f "$REPO_DIR/hosts/$HOST/default.nix" ] ||
    die "no host configuration for '$HOST' in $REPO_DIR/hosts"

  cd "$REPO_DIR"
  log "updating flake inputs"
  nix flake update

  log "switching $HOST to the updated configuration"
  sudo nixos-rebuild switch --flake ".#$HOST"

  if git -C "$REPO_DIR" status --short -- flake.lock | grep -q .; then
    log "flake.lock changed; review and commit it:"
    git -C "$REPO_DIR" status --short -- flake.lock
  fi
}

update_skills() {
  require npx
  log "updating global skills"
  (cd "$HOME" && npx -y skills update -g -y)
}

update_git_plugins() {
  local label="$1"
  shift
  local roots=("$@")
  local found=0
  local gitdir repo root

  for root in "${roots[@]}"; do
    [ -d "$root" ] || continue
    while IFS= read -r -d '' gitdir; do
      found=1
      repo="$(dirname -- "$gitdir")"
      log "$label: git pull --ff-only in $repo"
      if ! git -C "$repo" pull --ff-only; then
        warn "$label: git pull failed in $repo"
      fi
    done < <(find "$root" -type d -name .git -print0 2>/dev/null)
  done

  if [ "$found" -eq 0 ]; then
    log "$label: no git-managed plugins found (plugins are Nix/Home-Manager managed)"
  fi
}

update_vim() {
  update_git_plugins "vim" \
    "$HOME/.vim" \
    "$HOME/.config/vim" \
    "$HOME/.local/share/vim" \
    "$HOME/.config/nvim" \
    "$HOME/.local/share/nvim"
}

update_tmux() {
  update_git_plugins "tmux" \
    "$HOME/.tmux/plugins" \
    "$HOME/.config/tmux/plugins" \
    "$HOME/.local/share/tmux/plugins"
}

update_firmware() {
  require fwupdmgr
  log "refreshing firmware metadata"
  sudo fwupdmgr refresh --force
  log "checking for firmware updates"
  sudo fwupdmgr get-updates || true
}

update_firmware_apply() {
  update_firmware
  log "installing firmware updates (may require a reboot)"
  sudo fwupdmgr update
}

cleanup() {
  require nix
  log "deleting Nix generations older than 14 days"
  sudo nix-collect-garbage --delete-older-than 14d
  log "optimising the Nix store"
  sudo nix-store --optimise
}

run_target() {
  case "$1" in
    all)
      update_system
      update_skills
      update_vim
      update_tmux
      update_firmware
      ;;
    system) update_system ;;
    skills) update_skills ;;
    vim) update_vim ;;
    tmux) update_tmux ;;
    firmware) update_firmware ;;
    firmware-update) update_firmware_apply ;;
    cleanup) cleanup ;;
    *) die "unknown target: $1" ;;
  esac
}

TARGETS=()
for arg in "$@"; do
  case "$arg" in
    help | -h | --help)
      usage
      exit 0
      ;;
    all | system | skills | vim | tmux | firmware | firmware-update | cleanup)
      TARGETS+=("$arg")
      ;;
    *)
      die "unknown argument: $arg (try --help)"
      ;;
  esac
done

if [ "${#TARGETS[@]}" -eq 0 ]; then
  usage
  exit 1
fi

for target in "${TARGETS[@]}"; do
  log "target: $target"
  run_target "$target"
done

log "done"
