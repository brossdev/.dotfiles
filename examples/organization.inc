# ~/.config/git/organization.inc. Replace ExampleOrg with the GitHub organization.
[includeIf "hasconfig:remote.*.url:git@github.com:ExampleOrg/**"]
    path = ~/.config/git/work.gitconfig
[includeIf "hasconfig:remote.*.url:https://github.com/ExampleOrg/**"]
    path = ~/.config/git/work.gitconfig
[includeIf "hasconfig:remote.*.url:ssh://git@github.com/ExampleOrg/**"]
    path = ~/.config/git/work.gitconfig
