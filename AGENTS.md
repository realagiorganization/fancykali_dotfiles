# Agent Instructions

This file is the canonical instruction source for agents operating in this repository.

## Scope

You are operating inside this repository at `/home/standart/fancykali_dotfiles`.

## Repository Policy

- Always include the top-level docs:
  - `install.md`
  - `readme.md`
  - `AGENTS.md`
- Keep binary and large media artifacts out by default.

## Verification Policy

- Run `make predictive-build-test-all` during implementation work.
- Run `make act-run-yellow` before every commit.
- If `.github/workflows/*.yml` changes, re-run `make act-run-yellow` after the edit.

## Publish Policy

- Commit completed repository changes after local verification.
- Push with `git push origin <branch>` after verification passes.
- Keep the GitHub Pages site updated when the Docker test flow or install guidance changes.

## Planning Policy

- Maintain `DEVPLAN.md` with the next useful follow-up steps.

