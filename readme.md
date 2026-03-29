# Fancy Kali Dotfiles

`fancykali_dotfiles` packages a lightweight modern Bash environment for Kali-style systems and a reproducible Docker test harness for it.

## What this repository contains

- reusable dotfiles for Bash, tmux, and Starship
- a Docker image that provisions:
  - `bash`
  - `tmux`
  - `starship`
  - `zoxide`
  - `fzf`
  - `ble.sh`
  - OpenSSH server
- helper scripts to build, run, and attach to the test container
- GitHub Actions for CI and GitHub Pages

## Quick start

```bash
make build
make run
make ssh-tmux
```

That command path drops you into:

```bash
tmux new -A -s main
```

inside the container over SSH.

## Local files and defaults

- image name: `fancykali-dotfiles:test`
- container name: `fancykali-dotfiles`
- SSH port: `2222`
- test user: `demo`
- generated key path: `.tmp/id_ed25519`

## Dotfiles

- [dotfiles/.bashrc](/home/standart/fancykali_dotfiles/dotfiles/.bashrc)
- [dotfiles/.tmux.conf](/home/standart/fancykali_dotfiles/dotfiles/.tmux.conf)
- [dotfiles/starship.toml](/home/standart/fancykali_dotfiles/dotfiles/starship.toml)

## Main commands

```bash
make build                     # build the Docker image
make run                       # start the SSH/tmux test container
make ssh                       # open an SSH shell
make ssh-tmux                  # open or attach to tmux session 'main'
make test                      # validate the helper flow and file layout
make build_test_all            # run repository checks
make predictive-build-test-all # append prediction vs actual log and run checks
make act-run                   # run CI workflow locally with act
make act-run-yellow            # act run with warnings acceptable
make clean                     # remove the container and temp keys
```

## GitHub Pages

The repository publishes a Pages site from the workflow in `.github/workflows/pages.yml`. The site summarizes the setup, install flow, and SSH-to-tmux commands so the repo is self-describing from the browser.

- expected repository URL: `https://github.com/realagiorganization/fancykali_dotfiles`
- expected Pages URL: `https://realagiorganization.github.io/fancykali_dotfiles/`

## Validation

The intended verification order is:

```bash
make predictive-build-test-all
make act-run-yellow
```

## Repository goal

Keep this repository focused on the fancy Bash/tmux setup itself, not the unrelated contents of the larger `/home/standart` workspace.
