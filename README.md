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

The shared module leaves LazyVim's file, code, search and quit menus alone. F7 or Space ac toggles the project Codex terminal. On WSL, clipboard integration uses clip.exe and powershell.exe when available.

## GNU Stow setup

Run these commands from the checkout as your regular Linux user. Keep the clone in place. The links point into the checkout, so changing branches changes the active setup.

```sh
# Ubuntu
sudo apt install stow
./bootstrap.sh --check
./bootstrap.sh
./refresh-completions.sh
```

Back up and move any conflicting files before applying. The script never adopts files. The optional completion helper rebuilds local fnm and GitHub CLI completions from installed binaries. Open a new Zsh shell and restart Neovim. To remove the links, run `./bootstrap.sh --unlink` before moving the clone. Restore any previous files from your own backup.

| Package | Managed settings |
| --- | --- |
| bin | Project picker in ~/.local/bin |
| tmux | Lovelace theme, key bindings and popup |
| nvim | LazyVim, lockfile, Lovelace, Go, TS/JS, JSON and Codex terminal |
| zsh | Shell environment, project navigation, fnm, completions and suggestions |
| p10k | Powerlevel10k prompt |
| ssh | User systemd SSH agent and Zsh startup hook |
| git | Shared SSH signing policy and work directory rule |

The bootstrap links configuration only. The current machine uses tmux 3.4, Python 3.12, Neovim 0.13, Git 2.43, OpenSSH and Zsh. Install the programs you need separately. Powerlevel10k lives at `~/.local/opt/powerlevel10k`, Go at `~/.local/opt/go`, and user tools in `~/.local/bin`. The shell loads the Ubuntu Zsh autosuggestions and syntax highlighting packages when present. Keep host-specific exports in `~/.zshrc.local`.

### Local Git and SSH settings

Keep real identities and credentials outside the clone. Merge `examples/gitconfig` into `~/.gitconfig` and customize both example files under `~/.config/git/` using the filenames in their comments. The shared include must precede the organization rules. Repositories under `~/projects/work/` and repos with a matching remote use the work identity. Git matches URL case, so include the variants your organization uses.

Supply your own SSH key at `~/.ssh/id_ed25519` and register its public key for signing. The personal and work allowed-signers files stay in `~/.ssh/`. Each line uses the matching email, a space, and the public key. After adding the service on a new systemd machine, run `systemctl --user daemon-reload`. Verify the active identity with `git var GIT_AUTHOR_IDENT` inside each repo. If removing the links, remove the managed include from your local Git configuration too.

### Windows Terminal

The optional PowerShell script merges the Lovelace preset, sets MesloLGS NF at 12pt, and selects the existing WSL profile and projects directory. It backs up the Windows file before writing. Install the font separately. From PowerShell in the checkout, preview with the command below and omit `-WhatIf` to apply.

```powershell
.\windows-terminal\Apply.ps1 -Distribution Ubuntu-24.04 -LinuxHome /home/yourname -WhatIf
```

The Windows settings are independent of Stow. Older Alacritty, i3, Polybar and Homebrew files remain available but inactive. Authentication state, private keys, SSH trust files, shell history, installed plugins and binaries stay local.
