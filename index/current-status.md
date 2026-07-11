# Current Status

## Handoff summary

The repository has an internally audited **human proof candidate** for the
arbitrary compact capacity-one theorem. It is not yet a compiled Lean proof,
independently refereed result, or a claim of publication priority. The proof
is complete relative to four named classical inputs: equilibrium/Green theory,
one-pole exterior balayage, polar sets having zero planar area, and the entire
separator. The exact boundary is recorded in
[`index/human-proof-audit.md`](human-proof-audit.md).

The local Lean/mathlib project is present in `formalization/`. Its bootstrap,
finite root-counting measure identity, root-polynomial a.e. log identity,
conditional `L1` area-transfer theorem, and fixed-disk planar logarithmic
kernel `L1` continuity theorem compile. Finite root-log sums are also
disk-integrable and continuous in `L1` under movement of their finitely many
roots. Run
`./scripts/build-lean-formalization.sh` from the root to build it with the
repository-local toolchain; run the setup script first only on a fresh clone.

## Historical working assumption

The common-core/hull identification in the longer proof skeleton is not reliable as written and should be treated as a failed approach unless repaired independently.

## What looks useful

- The structural idea of separating raw source material from derived claims.
- The reduction of future work into atomic mathematical files.
- The alternative Green-level / balayage direction described in the review note.
- The first round of atomic theorem, lemma, and question pages.
- The claim index, dependency graph, and source coverage audit.
- The Green-level / balayage route, now separated into checkable components.
- The literature-supported capacity-one theorem for closures of bounded `C^2`
  domains, whose proof identifies a different positive-potential construction.

## Main Result

The arbitrary compact capacity-one theorem has a documented proof candidate
via the external-circle balayage construction in
[`atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md).
It bypasses both the broken common-core route and all boundary regularity
assumptions: a positive exterior-circle measure is swept to the outer boundary
and realizes a harmonic-polynomial separator on the filled hull.

## Recently Validated

- The root-counting approximation from a finite positive measure to monic
  polynomials is now proved in local `L^1`, without any boundary regularity;
  see [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md).
- The exterior buffer is now proved without boundary regularity; see
  [`atoms/exterior-buffer.md`](../atoms/exterior-buffer.md).
- The conditional `L^1` cone bridge is now proved; see
  [`atoms/l1-cone-separation.md`](../atoms/l1-cone-separation.md).
- The obstruction-to-representation lemma is now proved by exterior potential
  uniqueness; see
  [`atoms/obstruction-implies-representation.md`](../atoms/obstruction-implies-representation.md).
- The target is now proved whenever the filled hull has empty interior, even
  if it has positive area; see
  [`atoms/empty-interior-hull-theorem.md`](../atoms/empty-interior-hull-theorem.md).
- Polynomial lemniscate hulls are another literature-supported class; see
  [`atoms/polynomial-lemniscate-hull-theorem.md`](../atoms/polynomial-lemniscate-hull-theorem.md).
- The smooth result applies whenever the *filled hull* is a `C^2` closure,
  because its roots are on the outer boundary already contained in `K`; see
  [`atoms/smooth-filled-hull-theorem.md`](../atoms/smooth-filled-hull-theorem.md).
- Sweeping the equilibrium measure of an outer Green collar is not itself a
  positive-potential construction; see
  [`failed-approaches/equilibrium-collar-sweep.md`](../failed-approaches/equilibrium-collar-sweep.md).
- A universal electrostatic-skeleton reduction is unavailable; see
  [`failed-approaches/electrostatic-skeleton-reduction.md`](../failed-approaches/electrostatic-skeleton-reduction.md).
- The Green-level collar, harmonic-measure sweep, and exact `nt` loss are now
  fixed without silently placing roots in the filled interior; see
  [`investigations/2026-07-10-green-level-threshold-audit.md`](../investigations/2026-07-10-green-level-threshold-audit.md).
- The strict-capacity theorem on an outer level controls the wrong threshold:
  an explicit unit-disk family has unit lemniscate area tending to zero but
  retains a nonpositive swept-potential set of area tending to `pi/2`; see
  [`failed-approaches/green-level-capacity-lift-alone.md`](../failed-approaches/green-level-capacity-lift-alone.md).
- Pendyala (2026) now gives the sharp `1/log n` disk/circle rate. Its
  boundary-density/Faber construction identifies a bounded signed density
  relative to equilibrium measure as the transferable target; see
  [`atoms/disk-circle-sharp-rate-theorem.md`](../atoms/disk-circle-sharp-rate-theorem.md)
  and
  [`atoms/equilibrium-density-separator-implies-mu-zero.md`](../atoms/equilibrium-density-separator-implies-mu-zero.md).

## Immediate next step

Continue the Lean formalization with the elementary endgame, rather than the
deep potential-theory interfaces. The finite root-counting, root-polynomial
a.e.-log, and conditional area-transfer modules are complete. The next
precise task is to package the fixed-disk logarithmic kernel as an integrable
`Lp ℝ 1`-valued map, then use mathlib's Banach-valued strong law to obtain
equal-weight empirical roots for a probability measure. The finite root-log
sum continuity prerequisite is already compiled. The intended module order
and scope are in [`formalization/README.md`](../formalization/README.md) and
[`index/lean-formalization-map.md`](lean-formalization-map.md).

In parallel, any new mathematical review must check the four imported inputs
against their cited sources, with special attention to normalizations and
quasi-everywhere exceptional sets. The finite-pole construction intentionally
avoids measure-level q.e. interchange; see
[`atoms/finite-exterior-circle-realization.md`](../atoms/finite-exterior-circle-realization.md).

## Review scope

The Green-level route remains a useful historical comparison but is not needed
for the theorem. The only remaining work is independent verification of the
new external-circle proof's standard separator and balayage inputs.
