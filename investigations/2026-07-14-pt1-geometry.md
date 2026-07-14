# PT1 filled-hull geometry decomposition

## Status

in-progress

## Date

2026-07-14

## Primary Question

Which part of the PT1 filled-hull package is an elementary local Lean
consequence, and which part still requires the classical planar hull and
capacity theory?

## Read First

- `dependency-proofs/PT1/geometry-proof-draft.md`
- `dependency-proofs/assumption-register.md`
- `dependency-proofs/source-theorem-ledger.md`

## Assumptions and Conventions

- `filledHull K` is the complement of the unbounded component of `ℂ \ K`.
- The project uses logarithmic capacity with the `∫ log |z-w|` sign
  convention.
- No capacity identity is inferred from compactness alone.

## Attempt

1. Isolated a `PT1Geometry.Source` containing only the exterior component, the
   filled-hull complement identity, closedness on compact inputs, containment
   in a closed disk, and interior containment of `filledHull K \ K`.
2. Proved `filledHull_isCompact` using mathlib’s proper-metric theorem
   `Metric.isCompact_of_isClosed_isBounded` and the standard boundedness of a
   closed ball.
3. Proved `K ⊆ filledHull K` from the exterior-complement identity and
   `exterior ⊆ Kᶜ`.
4. Derived frontier inclusion from the interior containment and closedness;
   the capacity package now derives hull invariance locally from explicit
   outer-boundary reduction and filling-invariance source facts, while those
   facts remain genuine logarithmic-capacity/topology obligations.
5. Wired `PT1Adapter.lean.draft` to receive `PT1Geometry.Source` as a nested
   component. The adapter now uses the compiled local compactness/inclusion
   consequences instead of accepting duplicate geometry fields.
6. Moved the equilibrium and Green source fields into the separate
   `PT1Equilibrium.Source` contract, indexed by the geometry and capacity
   maps. The PT1 adapter now consumes this contract as a second nested layer.
7. Moved capacity reduction to the exterior frontier into the separate
   `PT1Capacity.Source` contract, and exposed preservation of the selected
   exterior component under filling in `PT1Geometry.Source`. The PT1 adapter
   now consumes geometry, capacity, and equilibrium as three visibly nested
   layers.

## Checks and Counterexamples

- `PT1Geometry.lean.draft` passed a monitored direct Lean check.
- The refactored `PT1Adapter.lean.draft` also passed a monitored direct Lean
  check.
- The new `PT1Equilibrium.lean.draft` source contract passed a monitored direct
  Lean check.
- `PT1Capacity.lean` and the refactored `PT1Adapter.lean.draft` passed a
  monitored foreground direct Lean check.
- No capacity theorem or equilibrium/Green theorem was introduced.
- The package does not claim that arbitrary closed bounded subsets of `ℂ`
  are the filled hull of the supplied compact set; that identification remains
  in the source contract.

## Result

observation

The local compactness step is now proved and separately auditable. The
remaining PT1 geometry boundary is the actual planar component/fill theorem
and capacity invariance, followed by the independent equilibrium and Green
packages.

Capacity invariance is now isolated in its own source package rather than
embedded in the adapter.

## Promotion Decision

- Updated the PT1 package README, source ledger, and assumption register.
- Keep this investigation `in-progress` until the component/fill theorem and
  capacity invariance are either formally proved or recorded as exact
  attributed external inputs.
