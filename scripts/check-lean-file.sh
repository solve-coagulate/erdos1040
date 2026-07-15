#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  printf 'usage: %s formalization-module.lean\n' "$0" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="$1"

case "$target" in
  Formalization/*.lean) ;;
  *)
    printf 'error: target must be relative to formalization/ and begin with Formalization/\n' >&2
    exit 2
    ;;
esac

export ELAN_HOME="$repo_root/.elan"
export XDG_CACHE_HOME="$repo_root/.cache"
export PATH="$ELAN_HOME/bin:$PATH"

cd "$repo_root/formalization"
exec "$repo_root/.elan/bin/lake" env lean "$target"
