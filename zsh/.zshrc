HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_all_dups hist_ignore_space
bindkey -e
fpath=(~/.config/zsh/completions $fpath)
autoload -Uz compinit && compinit
source ~/.config/zsh/projects.zsh
if (( $+commands[aws_completer] )); then
  autoload -Uz bashcompinit && bashcompinit
  complete -C "$commands[aws_completer]" aws
fi
if (( $+commands[fnm] )); then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi
if [[ -r ~/.config/zsh/ssh-agent.zsh && -d /run/systemd/system ]]; then
  source ~/.config/zsh/ssh-agent.zsh
fi
if [[ -r ~/.local/opt/powerlevel10k/powerlevel10k.zsh-theme ]]; then
  source ~/.local/opt/powerlevel10k/powerlevel10k.zsh-theme
  source ~/.p10k.zsh
fi
[[ ! -r /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] || source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ ! -r ~/.zshrc.local ]] || source ~/.zshrc.local
[[ ! -r /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] || source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
