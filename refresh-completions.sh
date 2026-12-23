#!/usr/bin/env bash
set -eu
dir="$HOME/.config/zsh/completions"
mkdir -p "$dir"
if command -v fnm >/dev/null; then
  fnm completions --shell zsh > "$dir/_fnm.new"
  mv "$dir/_fnm.new" "$dir/_fnm"
fi
if command -v gh >/dev/null; then
  gh completion -s zsh > "$dir/_gh.new"
  mv "$dir/_gh.new" "$dir/_gh"
fi
