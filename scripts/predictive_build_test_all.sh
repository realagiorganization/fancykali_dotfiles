#!/usr/bin/env bash
set -euo pipefail

log_file="REQUESTED.predict_vs_actual.inline.md"

{
  printf '## %s\n\n' "$(date -Iseconds)"
  printf 'predicted: make build_test_all -> exit 0\n'
} >> "$log_file"

if make build_test_all; then
  printf 'actual: make build_test_all -> exit 0\n\n' >> "$log_file"
else
  rc=$?
  printf 'comment: predicted exit 0, actual exit %s\n' "$rc" >> "$log_file"
  printf 'actual: make build_test_all -> exit %s\n\n' "$rc" >> "$log_file"
  exit "$rc"
fi

