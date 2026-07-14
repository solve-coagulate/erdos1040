# Lean Empirical Approximation via the Strong Law

## Status

in-progress

## Date

2026-07-12

## Primary Question

Can the equal-weight finite root approximation required by the endgame be
formalized by applying mathlib's Banach-valued strong law to the fixed-disk
logarithmic-kernel map into `Lp ℝ 1`?

## Read First

- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`investigations/2026-07-11-lean-planar-log-kernel.md`](2026-07-11-lean-planar-log-kernel.md)
- [`formalization/Formalization/EHP/RootApproximation.lean`](../formalization/Formalization/EHP/RootApproximation.lean)

## Assumptions and Conventions

- The source measure will first be normalized to a probability measure.
- For a fixed disk, the kernel is represented by its `Lp ℝ 1` class; the
  almost-everywhere logarithmic convention is used only in this local `L1`
  module, never as an extended-real potential.
- Root multiplicities are functions `Fin n → ℂ`, matching the existing
  root-counting measure and root-polynomial files.

## Attempt

1. The new compiled `RootApproximation.lean` defines a finite root-log sum and
   proves its continuity in `L1` when a finite root family moves.
2. Mathlib's `ProbabilityTheory.exists_iid` can construct an i.i.d. sequence
   with any probability law, and `ProbabilityTheory.strong_law_ae` gives
   convergence of its Banach-valued empirical averages almost surely.
3. Apply that theorem to the kernel map from the root space to the disk's
   `Lp ℝ 1` space. A nonempty almost-everywhere set supplies one deterministic
   sample path; finite initial segments of that path are the desired repeated
   roots.
4. Convert the norm convergence of the `Lp` averages to the required
   `eLpNorm` convergence, then use `RootPolynomial.lean` to identify the
   finite sum with the polynomial logarithm away from its finite root set.

## Checks and Counterexamples

- This avoids a separate manual rational-weight rounding argument. Equal
  weights and repeated roots come directly from the finite empirical average.
- The strong-law route requires an actual integrable `Lp`-valued kernel map.
  The fixed-disk map and its compact-support integrability are now compiled;
  the remaining theorem-level inputs are the compactly supported probability
  measure and its potential identity.
- The construction remains independent of PT1--PT3 and ENT.

## Result

observation.

Mathlib contains a suitable high-level empirical approximation mechanism:
`ProbabilityTheory.strong_law_ae` for Banach-valued i.i.d. variables, together
with `ProbabilityTheory.exists_iid`. No packaged theorem was found that
directly states density of equal-weight empirical measures.

## Follow-up check: 2026-07-14

The fixed-disk kernel is now packaged as a continuous and measurable
`Lp ℝ 1`-valued map. The theorem
`integrable_logKernelLp_of_compact_support` proves its Bochner integrability
for any probability measure carried by a compact set, using only
`ContinuousOn.integrableOn_compact` and
`Measure.restrict_eq_self_of_ae_mem`. The application-facing wrapper
`exists_empiricalRootApproximation_of_compact_support` compiles by feeding
that result into the Banach-valued strong-law theorem.

This closes the former local `Lp` packaging/integrability blocker. It does
not prove PT1--PT3 or ENT, and it does not construct the compactly supported
probability measure needed by the capacity argument.

## Promotion Decision

- The finite-family continuity result is promoted to the compiled
  `Formalization/EHP/RootApproximation.lean` module.
- The `Lp`-valued kernel map, compact-support integrability, and strong-law
  wrapper are now promoted to the compiled
  `Formalization/EHP/RootApproximation.lean` module.
- No new atom yet: the remaining theorem-level work is the PT1/PT2 source
  construction of the required compactly supported probability measure and
  its exact potential identity.
