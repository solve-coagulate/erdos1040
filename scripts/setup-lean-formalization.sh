#!/usr/bin/env bash

# Install a repository-local Lean toolchain and initialize the mathlib project.
# Nothing is written to the user's home directory or shell profile.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ELAN_HOME="$ROOT/.elan"
export XDG_CACHE_HOME="$ROOT/.cache"
export PATH="$ELAN_HOME/bin:$PATH"

if [[ ! -x "$ELAN_HOME/bin/elan" ]]; then
  curl https://elan.lean-lang.org/elan-init.sh -sSf | sh -s -- \
    -y --no-modify-path --default-toolchain none
fi

cd "$ROOT"

if [[ ! -f "$ROOT/formalization/lakefile.toml" && ! -f "$ROOT/formalization/lakefile.lean" ]]; then
  lake +leanprover-community/mathlib4:lean-toolchain new formalization math
fi

cd "$ROOT/formalization"
lake exe cache get
lake build
