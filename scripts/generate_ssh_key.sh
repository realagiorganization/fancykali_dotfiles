#!/usr/bin/env bash
set -euo pipefail

mkdir -p .tmp
if [[ ! -f .tmp/id_ed25519 ]]; then
  ssh-keygen -t ed25519 -N '' -f .tmp/id_ed25519 >/dev/null
fi

