# Shell Scripts

Collection of shell scripts I use on my machines. I wanted to write them for a particular chore and I felt like honing my POSIX-sh skills rather than coding it in Python.

# Idea

These scripts were created with the Clean Code principles in mind, with special focus on readability. Most scripts, before they do anything, source some constants or function definitions from a file in this repository's `lib` directory and define the variables which the functions rely on.

# Use

- clone this repository
- execute scripts from the local clone of this repository
- put softlinks to your PATH for convenience

# Adopting repositories

`adopt-new-project.sh` and `adopt-my-fork.sh` set up the remote repository and the deploy key for a local project or for one of my forks. Run them with `--help` for all options.

By default everything happens in my own GitHub account, with the deploy keys in `~/.ssh/github_deploy_keys` and the KeePass group `/Home/SSH/GitHub Deploy Keys`.

With `-o, --organization <org>` the repository (or fork) belongs to a GitHub organization instead. Unless overridden by `-s` and `-g`, the deploy keys then go to `~/.ssh/<org>_deploy_keys` and the KeePass group is `/Home/SSH/<org> Deploy Keys`, which is created if it does not exist. The chezmoi dotfiles follow the deploy keys directory.

```sh
adopt-new-project.sh --name=new-project --description="What it does" --organization=bdellium-de --private --push-keepass-db --push-chezmoi --push-repository
adopt-my-fork.sh some-fork --organization=bdellium-de --push-keepass-db --push-chezmoi
```

`adopt-my-fork.sh` expects the fork to exist already. To fork into an organization use the owner dropdown on github.com or `gh repo fork <upstream> --org <org> --clone=false`.

The GitHub CLI must be logged in as a user who may create repositories in the organization and administer them (to add deploy keys).
