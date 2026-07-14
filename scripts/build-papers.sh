#!/usr/bin/env bash

# Rebuild both release-facing manuscripts with Tectonic.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Tectonic uses ~/Library/Caches on macOS even when XDG_CACHE_HOME is set.
# Keep its downloadable bundle and format cache inside the ignored repository
# cache so sandboxed and clean-machine builds do not write to the user home.
export HOME="$ROOT/.cache/tectonic-home"
export XDG_CACHE_HOME="$ROOT/.cache"
mkdir -p "$HOME"

if ! command -v tectonic >/dev/null 2>&1; then
  echo 'Tectonic is required to build the papers.' >&2
  exit 1
fi

cd "$ROOT/paper"
printf '%s\n' 'Building paper/main.tex...'
tectonic --keep-logs main.tex
printf '%s\n' 'Building paper/formalization.tex...'
tectonic --keep-logs formalization.tex
printf '%s\n' 'Paper builds completed successfully.'
