#!/usr/bin/env bash
# Manage Linux configuration only. Never adopt or overwrite an existing file.
set -euo pipefail
cd "$(dirname "$0")"
root=$(pwd -P)
case "${1:-}" in
  --check) mode=(-n -v) ;;
  --unlink) mode=(-D) ;;
  "") mode=() ;;
  *) echo 'Usage: ./bootstrap.sh [--check|--unlink]' >&2; exit 2 ;;
esac
command -v stow >/dev/null || { echo 'GNU Stow is required.' >&2; exit 1; }
packages=(bin git p10k ssh tmux zsh)
link() {
  stow -d "$root" -t "$HOME" --no-folding "$@" "${packages[@]}"
  # Keep nvim as a directory link so atomic lockfile updates stay in Git.
  stow -d "$root" -t "$HOME" "$@" nvim
}
if [[ -z ${1:-} ]]; then
  mkdir -p "$HOME/.config"
  link -n
fi
link "${mode[@]}"
