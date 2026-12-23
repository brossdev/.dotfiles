# Share Ubuntu's OpenSSH agent across interactive shells. Leave forwarded agents alone.
() {
  local i sock="${XDG_RUNTIME_DIR:-/run/user/$UID}/zsh-ssh-agent/socket"
  [[ -z $SSH_AUTH_SOCK || $SSH_AUTH_SOCK == $sock ]] || return 0
  if [[ ! -S $sock ]]; then
    systemctl --user start zsh-ssh-agent.service || return 1
    for i in {1..50}; do
      [[ -S $sock ]] && break
      sleep 0.02
    done
  fi
  [[ -S $sock ]] || { print -u2 'OpenSSH agent socket unavailable'; return 1; }
  export SSH_AUTH_SOCK=$sock
  local key=$HOME/.ssh/id_ed25519
  if [[ -r $key && -r $key.pub ]] && ! ssh-add -T "$key.pub" 2>/dev/null; then
    ssh-add -q "$key"
  fi
}
