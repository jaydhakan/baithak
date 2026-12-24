#!/usr/bin/env bash
# Prints web=true|false and api=true|false: which side to deploy.
# changed.sh <both|api|web, or empty for a push> <commit of the last successful deploy, or empty>
set -euo pipefail
target="${1:-}" base="${2:-}"

if [ -n "$target" ]; then
  web=false api=false
  [ "$target" = api ] || web=true
  [ "$target" = web ] || api=true
elif [ -z "$base" ] || ! git cat-file -e "$base^{commit}" 2>/dev/null; then
  web=true api=true # nothing to compare with
else
  files=$(git diff --name-only --no-renames "$base" HEAD)
  touched() { grep -qE "^($1|\.github)/" <<<"$files" && echo true || echo false; }
  web=$(touched web) api=$(touched api)
fi
printf 'web=%s\napi=%s\n' "$web" "$api"
