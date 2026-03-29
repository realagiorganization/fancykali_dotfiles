# Fancy Kali Dotfiles Install

## Host requirements

Install the base tools on the host:

```bash
sudo apt update
sudo apt install -y docker.io gh git make openssh-client
```

If you want local GitHub Actions runs:

```bash
gh extension install nektos/gh-act || true
```

or install `act` separately:

```bash
sudo apt install -y act
```

## Build and start the test environment

```bash
make build
make run
```

## Connect through SSH into tmux

```bash
make ssh-tmux
```

Equivalent raw command:

```bash
ssh -tt -i .tmp/id_ed25519 \
  -o IdentitiesOnly=yes \
  -o StrictHostKeyChecking=no \
  -o UserKnownHostsFile=.tmp/known_hosts \
  -p 2222 demo@127.0.0.1 \
  'tmux new -A -s main'
```

## Apply the dotfiles on a real host

Copy the files from `dotfiles/` into your home directory or source them selectively from your existing shell configuration.

