# Lean Capacity-One Proof Overlay

## Status

in-progress

## Date

2026-07-12

## Primary Question

Can the complete capacity-one proof be exposed as an explicit Lean theorem
composition while the deep potential-theory stages remain plug-in inputs?

## Read First

- [`../index/human-proof-audit.md`](../index/human-proof-audit.md)
- [`../atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md)
- [`../atoms/potential-positivity-implies-mu-zero.md`](../atoms/potential-positivity-implies-mu-zero.md)
- [`../formalization/Formalization/EHP/CapacityOne.lean`](../formalization/Formalization/EHP/CapacityOne.lean)

## Assumptions and Conventions

- `CapacityOneInputs` carries capacity geometry, the polynomial level-boundary
  theorem bundle, and PT1--PT3/ENT inputs explicitly.
- A polar exceptional set is removed using the PT3 area-zero field; no pointwise
  replacement of the logarithmic potential at a root is used.
- The current pass is an uncompiled structural draft, as requested. No
  compiler output is being treated as evidence of completion.

## Attempt

1. Replace the four bare stage axioms with concrete contracts for a centered
   polynomial separator, finite exterior-circle realization, positive-potential
   witnesses, equal-weight root families, and the strict lemniscate infimum.
2. Package the external-circle output as a finite nonzero measure supported on
   `K`, together with a polar exceptional set and a pointwise `t/2` potential
   approximation.
3. Prove the separator-plus-exterior area bridge by a pointwise sign argument,
   `measureReal_union_le`, and PT3 polar-nullness.
4. Prove the final infimum stage from the existing arbitrary-smallness lemma,
   then compose the explicit stage implementation into
   `capacityOne_conditional`.
5. Move capacity geometry and strict/closed level-boundary facts into explicit
   input records instead of global oracles.
6. Remove an accidentally over-strong pointwise PT2 identity; retain only the
   quasi-everywhere balayage statement used by the human proof.
7. Add a deterministic finite-prefix lemma after the almost-sure strong law,
   so the remaining root-conversion contract starts from an actual finite
   empirical sample rather than an uninstantiated limit statement.
8. Make stage 3 return a `RootAreaTransferCertificate` whose quantitative
   fields are consumed by the existing area-transfer theorem.
9. Make the exterior-circle witness expose its finite pole list, positive
   weights, common circle, and PT2 harmonic-measure superposition.
10. Wrap the separator output in a `SeparatorCertificate` so its normalization
   and area estimate are explicit inputs to the exterior-circle stage.
11. Add `CapacityOneProofData` and the `capacityOne_full` entry point so the
    complete theorem has one explicit constructor boundary.
12. Derive the combined exceptional set from PT2's finite-polar-union field
    instead of storing its polarity redundantly in the witness.

## Checks and Counterexamples

- The sign calculation is explicit: if the centered separator is greater than
  `t` and the potential error is less than `t/2`, the potential is positive.
- The finite exceptional union is represented by one polar set and is removed
  through the PT3 area-zero interface.
- PT2 is intentionally q.e.-only; no pointwise equality is available at
  exceptional or singular points.
- The new finite-prefix lemma extracts one empirical average within any
  positive `L¹` tolerance from a convergent sample path.
- The final area estimate is now a theorem from the certificate fields; only
  construction of those fields from the positive-potential witness remains.
- The root family uses `Fin (n + 1)`, so positive degree and repeated roots are
  retained in the infimum definition.
- The deep separator, exterior-circle realization, and root-conversion fields
  remain unproved; this overlay does not claim to discharge them.

## Result

observation

The main theorem is now a genuine composition theorem conditional on one
explicit `CapacityOneProofData` record. Stage 4 and the
separator/exterior area-transfer bridge have theorem bodies; the three deep
analytic stage implementations still need local proofs or attributed imports.

## Promotion Decision

- Atom, failure record, strategy, or open question created/updated: none yet
- Next useful test: populate the exterior-circle realization field from the
  finite-pole balayage theorem, then connect the existing `Lp` strong-law
  approximation to the root-conversion field.
