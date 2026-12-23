[user]
    useConfigOnly = true
    signingkey = ~/.ssh/id_ed25519
[gpg]
    format = ssh
[gpg "ssh"]
    allowedSignersFile = ~/.ssh/allowed_signers
[commit]
    gpgsign = true
[includeIf "gitdir:~/projects/work/"]
    path = ~/.config/git/work.gitconfig
