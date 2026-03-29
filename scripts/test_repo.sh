#!/usr/bin/env bash
set -euo pipefail

test -f AGENTS.md
test -f install.md
test -f readme.md
test -f Makefile
test -f docker/fancykali-test/Dockerfile
test -f scripts/container-entrypoint.sh
test -f .github/workflows/ci.yml
test -f .github/workflows/pages.yml
grep -q 'tmux new -A -s main' readme.md
grep -q 'GitHub Pages' readme.md

