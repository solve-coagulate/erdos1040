#!/usr/bin/env bash

# Reproduce the conditional research artifact without publishing it.
# Pass --final to additionally require release metadata and a clean worktree.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FINAL=false

export ELAN_HOME="$ROOT/.elan"
export XDG_CACHE_HOME="$ROOT/.cache"
export PATH="$ELAN_HOME/bin:$PATH"

case "${1:-}" in
  '') ;;
  --final) FINAL=true ;;
  *)
    echo 'Usage: ./scripts/check-release.sh [--final]' >&2
    exit 2
    ;;
esac

cd "$ROOT"

if [[ "$FINAL" == true ]]; then
  [[ -f LICENSE ]] || {
    echo 'Final release check failed: LICENSE is missing.' >&2
    exit 1
  }
  [[ -f CITATION.cff ]] || {
    echo 'Final release check failed: CITATION.cff is missing.' >&2
    exit 1
  }
  [[ -f RELEASE_NOTES.md ]] || {
    echo 'Final release check failed: RELEASE_NOTES.md is missing.' >&2
    exit 1
  }
  [[ -f RELEASE_VERIFICATION.md ]] || {
    echo 'Final release check failed: RELEASE_VERIFICATION.md is missing.' >&2
    exit 1
  }
  if grep -Eq 'release candidate|date pending|not yet eligible' \
      RELEASE_NOTES.md RELEASE_VERIFICATION.md; then
    echo 'Final release check failed: release-note or verification placeholders remain.' >&2
    exit 1
  fi
  manifest_version="$(sed -n 's/^version = "\([^"]*\)"/\1/p' formalization/lakefile.toml)"
  notes_version="$(sed -n 's/^# v\([^ ]*\).*/\1/p' RELEASE_NOTES.md)"
  [[ -n "$manifest_version" && "$manifest_version" == "$notes_version" ]] || {
    echo 'Final release check failed: release notes and Lean manifest versions differ.' >&2
    exit 1
  }
  if grep -q '\\today' paper/main.tex paper/formalization.tex; then
    echo 'Final release check failed: replace \\today with the fixed release date.' >&2
    exit 1
  fi
  [[ -f raw/references/REDISTRIBUTION.md ]] || {
    echo 'Final release check failed: the source redistribution audit is missing.' >&2
    exit 1
  }
  if grep -Eq '^Status: `needs-review`$|\| `needs-review` \|' \
      raw/references/REDISTRIBUTION.md; then
    echo 'Final release check failed: source redistribution decisions remain open.' >&2
    exit 1
  fi
else
  [[ -f LICENSE ]] ||
    printf '%s\n' 'Release metadata warning: LICENSE is still required.'
  [[ -f CITATION.cff ]] ||
    printf '%s\n' 'Release metadata warning: CITATION.cff is still required.'
fi

./scripts/build-lean-formalization.sh
./scripts/smoke-test-lean-formalization.sh

printf '%s\n' 'Checking the public theorem boundary...'
(
  cd formalization
  lake env lean Formalization/EHP/CapacityOneAudit.lean
)

./scripts/audit-lean-dependencies.sh
./scripts/build-papers.sh

printf '%s\n' 'Checking Git whitespace...'
git diff --check

if [[ "$FINAL" == true ]]; then
  [[ -z "$(git status --porcelain=v1)" ]] || {
    echo 'Final release check failed: the Git worktree is not clean.' >&2
    exit 1
  }
  printf 'Verified release commit: %s\n' "$(git rev-parse HEAD)"
fi

printf '%s\n' 'Conditional release-candidate checks completed successfully.'
