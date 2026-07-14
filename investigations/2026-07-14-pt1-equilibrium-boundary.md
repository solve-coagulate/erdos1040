# PT1 equilibrium and Green boundary audit

## Status

in-progress

## Date

2026-07-14

## Primary Question

Does the refactored PT1 package expose exactly the equilibrium and exterior
Green facts needed by the capacity-one proof, with the extended-real witness
and its singularity conditions bound to one named exceptional set?

## Read First

- `index/human-proof-audit.md`
- `dependency-proofs/PT1/proof-draft.md`
- `dependency-proofs/PT1/saff-equilibrium-audit.md`
- `dependency-proofs/boundary-refactor.md`
- `formalization/Formalization/EHP/Dependencies/PT1Equilibrium.lean.draft`

## Assumptions and Conventions

The project potential is

```text
U^μ(z) = ∫ log |z-w| dμ(w).
```

The source literature may use `log(1/|z-w|)`, so the adapter must negate the
source potential and retain the constant `log cap(K)` until the capacity-one
hypothesis has been applied. For a compact `K`, `H = filledHull K` is used as
the equilibrium-set input. The named witness uses the project PT3 polarity
predicate and the canonical extended-real kernel.

## Attempt

1. Checked that `PT1Geometry` supplies compactness of `H`, `K ⊆ H`, and
   `frontier H ⊆ K` from its explicit component/fill source contract. The
   capacity equality `cap(H)=cap(K)` remains a source theorem in
   `PT1Capacity`.
2. Checked that the PT1 equilibrium source contract restricts probability,
   outer-boundary support, Green positivity, and Green continuity to compact
   capacity-one inputs. Support is stated on `frontier (exterior E)`, with
   the geometry package supplying its inclusion into `frontier E`; the
   contract does not assert these facts for arbitrary sets.
3. Checked that the adapter applies the equilibrium source at `H`, transports
   capacity one through the local `capacity_filledHull_eq_one` lemma, and
   transfers outer-boundary support to `K` using
   `frontier (exterior H) ⊆ frontier H ⊆ K`.
4. Checked that `ExtendedQEPotentialWitness` now carries the exceptional set,
   project polarity, extended-real identity, positive/negative kernel
   finiteness, and atomlessness on the same complement. The PT1 equilibrium
   source field consumes this record directly; no `Classical.choose` identity
   or separately attached null-singleton theorem remains at this boundary.
5. Checked that the exterior identity is stated on `Hᶜ` and uses the
   equilibrium measure of `H`, while the Green positivity and continuity fields
   use the same filled-hull complement. The sign and capacity-one specialization
   remain documented source obligations rather than local Lean deductions.
6. Searched the current Mathlib checkout for logarithmic capacity, equilibrium
   measure, Green-function, and balayage APIs. No relevant planar potential-
   theory implementation was present, so there is no honest library theorem
   to import for A6--A9 at this checkpoint.
7. Refined the A6 capacity package so that the local theorem
   `PT1Capacity.Source.capacity_filledHull` is an explicit equality chain from
   capacity reduction to `frontier (exterior E)` and the geometry fact that
   filling preserves the selected exterior component. These classical source
   facts are now visible in the printed contracts instead of being hidden
   behind one opaque hull-invariance field. The capacity module and PT1
   adapter both compile in the foreground after this change.
8. Widened the PT1 equilibrium source contract to the classical positive-
   capacity statements: probability and outer-boundary support for
   `capacity E > 0`, Frostman target `log(capacity E)`, and exterior target
   `log(capacity K) + greenFunction K`. The adapter now proves the positive
   hypotheses and specializes `log 1 = 0` locally. Both the source contract
   and adapter compile, so capacity one is no longer being smuggled into the
   source theorem statement.

## Checks and Counterexamples

- The full foreground `./scripts/audit-lean-dependencies.sh` completed with
  exit code 0 after the witness-field change.
- The read-only audit now prints `#print axioms` for the local PT1 geometry
  and capacity consequences; the output contains only `propext`,
  `Classical.choice`, and `Quot.sound`.
- The audit output printed the new `atomless_off_exceptional` field in both
  the shared witness and the source polarity-convention witness.
- `PT1Geometry`, `PT1Capacity`, `PT1Equilibrium`, and `PT1Adapter` were among
  the staging modules checked by that audit.
- No theorem proving planar capacity, Frostman theory, equilibrium-measure
  existence, or Green-function regularity was introduced by this pass.
- The absence of a matching Mathlib API rules out treating ordinary analysis
  imports as a formal proof of the PT1 source package.
- The new capacity equality chain is only a local deduction; it does not
  prove capacity reduction to the exterior frontier, preservation of the
  selected exterior component under filling, or the definition and
  normalization of planar logarithmic capacity.
- The positive-capacity equilibrium/Green statements remain source facts;
  only their capacity-one specialization is local.
- The archived Saff source supports the sign/constant audit, but exact formal
  source-to-field instantiation, including the single-set finiteness and
  atomlessness supply, remains unproved.

## Result

observation

The PT1 Lean boundary is now narrow and internally coherent: all active fields
are scoped to compact capacity-one inputs, and the shared q.e. witness cannot
silently mix exceptional sets. The package is still an attributed source
contract, not a formal proof of the classical PT1 theorems.

## Promotion Decision

- Updated the PT1 proof and interface correspondence notes to remove stale
  `Classical.choose` wording.
- Keep this investigation `in-progress` until the Saff/Frostman, capacity,
  hull, and Green results are either formally proved or imported with exact
  attribution and verified hypotheses.
