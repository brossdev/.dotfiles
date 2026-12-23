# Use the command alone or with a path relative to its base.
projects() { builtin cd -- "$HOME/projects/${1:-}"; }
work() { builtin cd -- "$HOME/projects/work/${1:-}"; }
personal() { builtin cd -- "$HOME/projects/personal/${1:-}"; }
scratch() { builtin cd -- "$HOME/projects/scratch/${1:-}"; }
incoming() { builtin cd -- "$HOME/transfers/incoming/${1:-}"; }
outgoing() { builtin cd -- "$HOME/transfers/outgoing/${1:-}"; }

_project_paths() {
  local base="$HOME/projects"
  case "$words[1]" in
    work|personal|scratch) base+="/$words[1]" ;;
    incoming|outgoing) base="$HOME/transfers/$words[1]" ;;
  esac
  _files -/ -W "$base"
}
compdef _project_paths projects work personal scratch incoming outgoing
