#!/usr/bin/env bash

# Build the repository-local Lean formalization without relying on a global
# Elan installation or a shell-profile change. Pass any additional arguments
# through to `lake build` (for example: `--wfail`). The foreground terminal
# shows project-relevant targets and compiler diagnostics.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ELAN_HOME="$ROOT/.elan"
export XDG_CACHE_HOME="$ROOT/.cache"
export PATH="$ELAN_HOME/bin:$PATH"
if [[ ! -x "$ELAN_HOME/bin/lake" ]]; then
  echo "Repository-local Lean is not installed yet." >&2
  echo "Run ./scripts/setup-lean-formalization.sh once from the repository root." >&2
  exit 1
fi

cd "$ROOT/formalization"
printf '%s\n' 'Building Lean formalization...'
if lake --verbose --no-ansi build "$@" 2>&1 |
  awk '/\] (Replayed|Built|Building|Ran) Formalization/ ||
    /^error:/ || /^warning:/ || /Some required targets/ || /build failed/ { print; fflush() }'; then
  printf '%s\n' 'Lean formalization build completed successfully.'
else
  printf '%s\n' 'Lean formalization build failed.' >&2
  exit 1
fi
