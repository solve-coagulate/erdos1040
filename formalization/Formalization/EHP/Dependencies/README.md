# Lean dependency package index

## Purpose

This directory is the Lean-side staging area for the four external
dependencies. The current conditional theorem does not import an implementation
from this directory. That separation keeps the theorem’s explicit dependency
boundary visible while the external mathematics is formalized independently.

## Package map

| Package | Current staging module | Human proof package | Implementation status |
| --- | --- | --- | --- |
| PT1 | `PT1.lean` | [`dependency-proofs/PT1/`](../../../../dependency-proofs/PT1/) | Interface alias; geometry, capacity, and nested source adapter directly checked |
| PT2 | `PT2.lean` | [`dependency-proofs/PT2/`](../../../../dependency-proofs/PT2/) | Interface alias; harmonic-measure, balayage, and PT1-indexed adapter drafts directly checked |
| PT3 | `PT3.lean` | [`dependency-proofs/PT3/`](../../../../dependency-proofs/PT3/) | Interface alias; local subharmonic consequences compile from explicit source API |
| ENT | `ENT.lean` | [`dependency-proofs/ENT/`](../../../../dependency-proofs/ENT/) | Interface alias; source contract and staging adapter directly checked |

The aliases expose `implementationTarget := Nonempty Interface` only as a
staging query. They are not axioms and are not imported by the theorem.

## Refactored boundary audit

The read-only audit entry point is
`Formalization/EHP/Dependencies/Audit.lean`. It prints the refactored
`CapacityOneExternalInputs` bundle, PT1/PT2/PT3/ENT boundaries, and the
source-only contracts consumed by their adapters. It is intentionally outside
the Lake graph, like the other staging modules. After materializing the
staging dependencies, run the repository helper:

```sh
./scripts/audit-lean-dependencies.sh
```

The helper runs in the foreground, preserves all existing caches, and
materializes the required staging `.olean` files in ignored build directories.
For a single manual audit, the underlying command is:

```sh
export ELAN_HOME="$PWD/.elan"
export XDG_CACHE_HOME="$PWD/.cache"
export PATH="$ELAN_HOME/bin:$PATH"
cd formalization
lake env lean Formalization/EHP/Dependencies/Audit.lean
```

This audit prints the canonical shared kernel, its componentwise finiteness
predicate, the package/source definitions, the A14/A15 source-facing
contracts, and axiom audits for selected local consequences and all four
adapter constructors. It does not construct a dependency value, introduce an
axiom, or alter the compiled conditional theorem. The legacy theorem-boundary
audit remains
`Formalization/EHP/CapacityOneAudit.lean` because it also prints the current
compiled theorem and its `#print axioms` result.

For a compact overview, use
`Formalization/EHP/Dependencies/AuditSummary.lean`. It prints only the
historical conditional theorem signature, the refactored four-package bundle,
the four boundary signatures, and axiom summaries for the local constructors.

## Staging-only Lean files

- `ENTAdapter.lean.draft`: source-normalized KLR adapter and asymptotic proof;
- `ENTSource.lean.draft`: KLR/NPS entire-function source contract;
- `PT1Adapter.lean.draft`: outer-boundary support transfer into the named-witness PT1 boundary;
- `PT2Adapter.lean.draft`: PT3/PT1-indexed harmonic-measure adapter and support transfer;
- `PT2HarmonicMeasure.lean.draft`: probability and outer-boundary support source contract;
- `PT2Balayage.lean.draft`: one-pole q.e. potential source contract indexed by harmonic measure;
- `PT3Adapter.lean.draft`: final constructor shape for the proven subharmonic theory;
- `PT3Subharmonic.lean.draft`: compiled proof-order draft from the subharmonic source API to PT3;
- `PT3SubharmonicCore.lean`: concrete extended-real subharmonic vocabulary and
  normalized circle mean, including the checked unit-mass theorem
  `normalizedCircleMeasure_univ` and its
  `normalizedCircleMeasure_isProbabilityMeasure` corollary, plus the canonical
  `logNormE` witness and its checked value lemmas;
- `PT3SubharmonicSource.lean.draft`: standard subharmonic source theorem
  contract over that concrete vocabulary;
- `ERealFiniteAE.lean.draft`: compiled generic measure lemma deriving
  finite-a.e. extended-real values from finite `ENNReal` norm integral;
- `PT1Geometry.lean.draft`: compiled compactness consequence for a filled hull
  from closedness and closed-disk containment;
- `PT1Capacity.lean`: separate outer-boundary capacity source facts and the
  checked local filled-hull invariance equality chain;
- `PT1Equilibrium.lean.draft`: separate equilibrium/Green source contract
  indexed by the PT1 geometry and capacity maps;
- `PotentialKernelConversion.lean.draft`: shared singular-kernel and signed-EReal/Bochner conversion API;
- `PotentialKernelIntegrability.lean.draft`: local componentwise-finite
  canonical-kernel to real-kernel-integrability proof;
- `Atomlessness.lean.draft`: finite-energy and polar-invisibility routes to null singleton mass;
- `PolarConvention.lean.draft`: source capacity-zero to project-polar and named-q.e.-witness adapter;
- `FilledHullContinuation.lean.draft`: fallback q.e. maximum-principle contract
  for source formulations that do not directly expose the filled-hull domain;
- `RefactoredKernel.lean.draft`: shared named q.e. witness and extended-real
  potential handle;
- `PT3Refactored.lean.draft`: shared polarity, area-nullness, and finite-union
  boundary;
- `PT1Refactored.lean.draft`: capacity, filled-hull, equilibrium, and Green
  boundary;
- `PT2Refactored.lean.draft`: PT3/PT1-indexed exterior balayage boundary;
- `ENTRefactored.lean.draft`: separator boundary;
- `ExternalBundle.lean.draft`: final four-package bundle;
- `BoundaryRefactor.lean.draft`: index describing the split module graph.

These files intentionally use the `.lean.draft` suffix and are outside the
normal Lake import graph. The repository helper compiles them directly and
the audit therefore provides evidence for their local types and wiring. That
evidence does not prove the classical source mathematics or justify importing
the staging boundary into the main theorem before the source obligations are
discharged.

## Final migration target

The eventual implementation path is:

1. build or import the PT3 subharmonic/polar API;
2. build or import the shared extended-real logarithmic-potential API;
3. implement PT1 by applying the equilibrium theorem directly to the filled
   hull and using a named q.e. witness;
4. implement PT2 indexed by the selected PT1, applying the unbounded-domain
   balayage theorem directly to the exterior component, and using named q.e.
   witnesses;
5. implement the ENT adapter from the attributed separator construction;
6. add attributed adapters to a new final boundary module;
7. only then migrate the conditional theorem and run the full audit/build.

The human proof drafts and assumption register are authoritative for the
mathematical obligations; this directory is only the Lean module map.
The compiled-versus-refactored distinction is summarized in
[`dependency-proofs/legacy-boundary-migration.md`](../../../../dependency-proofs/legacy-boundary-migration.md).
