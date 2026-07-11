#!/usr/bin/env bash

# Verify both sides of the repository-local Lean setup:
#   1. the deliberately small Basic module compiles; and
#   2. the deliberately invalid fixture is rejected.
# The failing fixture is outside the normal Lake build graph.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ELAN_HOME="$ROOT/.elan"
export XDG_CACHE_HOME="$ROOT/.cache"
export PATH="$ELAN_HOME/bin:$PATH"
LOG_FILE="$XDG_CACHE_HOME/lean-smoketest-broken.log"

if [[ ! -x "$ELAN_HOME/bin/lake" ]]; then
  echo "Repository-local Lean is not installed yet." >&2
  echo "Run ./scripts/setup-lean-formalization.sh once from the repository root." >&2
  exit 1
fi

mkdir -p "$XDG_CACHE_HOME"
cd "$ROOT/formalization"

printf '%s\n' 'Smoke test: compiling Formalization/Basic.lean...'
lake env lean Formalization/Basic.lean

printf '%s\n' 'Smoke test: confirming smoke/Broken.lean is rejected...'
if lake env lean smoke/Broken.lean >"$LOG_FILE" 2>&1; then
  echo 'Smoke test failed: the intentionally broken fixture compiled.' >&2
  exit 1
fi

printf '%s\n' 'Lean smoke tests passed: Basic compiled and Broken was rejected.'
