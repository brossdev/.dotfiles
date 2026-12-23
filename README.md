# Terminal and editor dotfiles

Run `tmux-sessionizer work/backend` to start a shell in that project or reattach to its session. Run `tmux-sessionizer` to choose a project, or `tmux-sessionizer --list` to see what it found. A new session starts a shell, so run `nvim .` there when you want the editor.

The picker looks in `~/projects/{work,personal,scratch}` and includes Git repos one level deeper. Override the parent with `PROJECTS_ROOT`. Absolute paths and paths starting with `./` or `../` work too. The short suffix in each session name distinguishes paths that look alike. Sessions survive terminal disconnects while the tmux server keeps running. They end when WSL shuts down.

## Tmux controls

Press Ctrl+A, release, then use one of these keys.

| Key | Action |
| --- | --- |
| f | Pick a project and switch sessions |
| h j k l | Move left, down, up or right |
| v / b | Split side by side / top and bottom |
| c | Open a window in the current directory |
| d | Detach and leave the session running |
| r | Reload the configuration |
| Ctrl+A | Send Ctrl+A to the shell |

The status bar uses Lovelace colors. The picker uses fzf if available and otherwise accepts a number or project name. Press Enter on an empty numbered prompt to cancel.

## Neovim

- In visual mode, J and K move the selection. Space p replaces it and preserves the register.
- Ctrl+D, Ctrl+U, n and N recenter the view. J joins lines without moving the cursor.
- Space y yanks a selection or accepts a motion. Space Y copies a line.
- Space r prepares a whole-word substitution for review. Space pv browses the current file's directory. Space o starts a sibling file path. Space k jumps to the next location list entry.

The shared module leaves LazyVim's file, code, search and quit menus alone. Existing local Codex bindings stay in LazyVim's keymaps file. On WSL, clipboard integration uses clip.exe and powershell.exe when available.

## Link on another machine

Tested with tmux 3.4, Python 3.12 and LazyVim. Run these commands from the checkout. Keep the checkout in place while its links are active. Check existing files first and back them up before replacing anything.

```sh
mkdir -p ~/.local/bin ~/.config/nvim/lua/brossdev
ln -s "$PWD/tmux/.tmux.conf" ~/.tmux.conf
ln -s "$PWD/bin/.local/scripts/tmux-sessionizer" ~/.local/bin/tmux-sessionizer
ln -s "$PWD/nvim/.config/nvim/lua/brossdev/remap.lua" ~/.config/nvim/lua/brossdev/remap.lua
```

Put `~/.local/bin` on PATH. Add the following line once to LazyVim's `~/.config/nvim/lua/config/keymaps.lua` and restart Neovim.

```lua
require("brossdev.remap")
```

The rest of the original editor, shell and desktop configuration is still in the repository. Only the three linked files above are used in this setup.
