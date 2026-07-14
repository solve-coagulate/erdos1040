#!/usr/bin/env bash

# Foreground audit build for the refactored dependency packages.
#
# The dependency sources are intentionally outside the normal Lake graph so
# that the conditional theorem cannot accidentally import them. This script
# materializes only their ignored .olean artifacts, then checks the package
# audit entry point and each draft adapter. It never constructs an external
# dependency value and never clears any cache.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ELAN_HOME="$ROOT/.elan"
export XDG_CACHE_HOME="$ROOT/.cache"
export PATH="$ELAN_HOME/bin:$PATH"

if [[ ! -x "$ELAN_HOME/bin/lake" ]]; then
  echo "Repository-local Lean is not installed yet." >&2
  echo "Run ./scripts/setup-lean-formalization.sh first." >&2
  exit 1
fi

cd "$ROOT/formalization"
OUT="$PWD/.lake/build/lib/lean"
mkdir -p "$OUT/Formalization/EHP/Dependencies"

compile_module() {
  local source="$1"
  local module="$2"
  printf 'Checking %s\n' "$source"
  lake env lean "$source" -o "$OUT/$module.olean"
}

# Shared staging modules and source contracts, in import order.
compile_module Formalization/EHP/Dependencies/RefactoredKernel.lean \
  Formalization/EHP/Dependencies/RefactoredKernel
compile_module Formalization/EHP/Dependencies/ERealFiniteAE.lean.draft \
  Formalization/EHP/Dependencies/ERealFiniteAE
compile_module Formalization/EHP/Dependencies/PotentialKernelConversion.lean.draft \
  Formalization/EHP/Dependencies/PotentialKernelConversion
compile_module Formalization/EHP/Dependencies/PotentialKernelIntegrability.lean.draft \
  Formalization/EHP/Dependencies/PotentialKernelIntegrability
compile_module Formalization/EHP/Dependencies/Atomlessness.lean.draft \
  Formalization/EHP/Dependencies/Atomlessness

compile_module Formalization/EHP/Dependencies/PT3Refactored.lean \
  Formalization/EHP/Dependencies/PT3Refactored
compile_module Formalization/EHP/Dependencies/PT3SubharmonicCore.lean \
  Formalization/EHP/Dependencies/PT3SubharmonicCore
compile_module Formalization/EHP/Dependencies/PT3SubharmonicSource.lean \
  Formalization/EHP/Dependencies/PT3SubharmonicSource
compile_module Formalization/EHP/Dependencies/PT3Subharmonic.lean.draft \
  Formalization/EHP/Dependencies/PT3Subharmonic
compile_module Formalization/EHP/Dependencies/PolarConvention.lean.draft \
  Formalization/EHP/Dependencies/PolarConvention

compile_module Formalization/EHP/Dependencies/PT1Geometry.lean.draft \
  Formalization/EHP/Dependencies/PT1Geometry
compile_module Formalization/EHP/Dependencies/PT1Refactored.lean \
  Formalization/EHP/Dependencies/PT1Refactored
compile_module Formalization/EHP/Dependencies/PT1Capacity.lean \
  Formalization/EHP/Dependencies/PT1Capacity
compile_module Formalization/EHP/Dependencies/PT1Equilibrium.lean.draft \
  Formalization/EHP/Dependencies/PT1Equilibrium
compile_module Formalization/EHP/Dependencies/PT1Adapter.lean.draft \
  Formalization/EHP/Dependencies/PT1Adapter

compile_module Formalization/EHP/Dependencies/PT2Refactored.lean \
  Formalization/EHP/Dependencies/PT2Refactored
compile_module Formalization/EHP/Dependencies/PT2HarmonicMeasure.lean \
  Formalization/EHP/Dependencies/PT2HarmonicMeasure
compile_module Formalization/EHP/Dependencies/PT2Balayage.lean \
  Formalization/EHP/Dependencies/PT2Balayage
compile_module Formalization/EHP/Dependencies/PT2Adapter.lean.draft \
  Formalization/EHP/Dependencies/PT2Adapter

compile_module Formalization/EHP/Dependencies/ENTRefactored.lean \
  Formalization/EHP/Dependencies/ENTRefactored
compile_module Formalization/EHP/Dependencies/ENTSource.lean \
  Formalization/EHP/Dependencies/ENTSource
compile_module Formalization/EHP/Dependencies/ENTAdapter.lean.draft \
  Formalization/EHP/Dependencies/ENTAdapter

compile_module Formalization/EHP/Dependencies/ExternalBundle.lean \
  Formalization/EHP/Dependencies/ExternalBundle
compile_module Formalization/EHP/Dependencies/Audit.lean \
  Formalization/EHP/Dependencies/Audit
compile_module Formalization/EHP/CapacityOneFourInterfaceDraft.lean \
  Formalization/EHP/CapacityOneFourInterfaceDraft
compile_module Formalization/EHP/Dependencies/AuditSummary.lean \
  Formalization/EHP/Dependencies/AuditSummary

printf '%s\n' 'Refactored dependency audit completed successfully.'
