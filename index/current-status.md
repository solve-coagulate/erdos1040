# Current Status

## Handoff summary

The repository has an internally audited **human proof candidate** and a
compiled conditional Lean theorem for the arbitrary compact capacity-one
theorem. It is not an independently refereed result or a claim of publication
priority. The proof
is complete relative to four named classical inputs: equilibrium/Green theory,
one-pole exterior balayage, polar sets having zero planar area, and the entire
separator. The exact boundary is recorded in
[`index/human-proof-audit.md`](human-proof-audit.md).

The local Lean/mathlib project is present in `formalization`. Its bootstrap,
finite root-counting measure identity, root-polynomial a.e. log identity,
conditional `L1` area-transfer theorem, and fixed-disk planar logarithmic
kernel `L1` continuity theorem compile. Finite root-log sums are also
disk-integrable and continuous in `L1` under movement of their finitely many
roots, and the fixed-disk logarithmic kernel is now also packaged as a
continuous/measurable `Lp`-valued map. The new Lean boundary modules make the
remaining capacity-theory
inputs explicit as structured, theorem-shaped interfaces: `CapacityGreen`,
`GreenBalayage`, `EntireSeparator`, `ExternalInputs`, and `CapacityOne`; the
positive-degree strict lemniscate infimum functional is now defined there,
together with its nonnegativity and a generic infimum-zero lemma. The
canonical theorem boundary is now named `capacityOne_conditional`, and it
now takes an explicit stage-implementation record in addition to the named
external inputs. Run
`./scripts/build-lean-formalization.sh` from the root to build it with the
repository-local toolchain; run the setup script first only on a fresh clone.
`LogPotential.lean` now gives the actual logarithmic potential formula that
PT1 and PT2 can state against.
PT1 and PT2 now also carry explicit q.e. theorem fields, PT3 carries an
explicit `IsPolar` predicate and a theorem-shaped area-zero field, and ENT now
carries concrete differentiability, strip-boundedness, and divergence fields.
`PotentialTheory.lean` now exposes all four remaining classical inputs as
theorem-shaped wrappers and packages them into a single dependency bundle that
the main proof can depend on directly. The bundle is grounded in the explicit
logarithmic-potential API, and now also provides an implementation-facing
theorem bundle plus bundle-level accessors for the wrapper theorems. ENT now
also carries an explicit differentiability claim, exposed through the same
bundle path as the other placeholders.
`CapacityOne.lean` re-exports those wrappers through bundle-aware accessors.
The new `PolynomialLevelBoundary` module now makes the strict/closed
lemniscate conversion interface explicit as well. Capacity and filled-hull
objects are fields of `CapacityOneInputs`, and the level-boundary facts are
also an explicit input bundle. `CapacityOne.lean` now gives a concrete
`SeparatorCertificate` and stage contracts for the separator, positive-potential, and equal-weight
root-conversion stages. The root stage now uses an explicit
`RootAreaTransferCertificate` carrying the finite-measure, target-potential,
polynomial-log, sublevel, integrability, and error-budget data consumed by the
area-transfer theorem.
The exterior-circle witness now likewise exposes a finite list of exterior
poles, positive weights, a common circle, and the finite PT2 balayage
superposition. Its exceptional union is now derived from PT2's finite
polar-union interface rather than supplied as a second polar assumption.
`CapacityOneStageImplementation` is the plug-in record for those fields,
while the infimum stage is a proved generic theorem. `CapacityOneProofData`
now packages all records and `capacityOne_full` is the single full-theorem
entry point once that package is populated.
`GreenBalayage.lean` now also states the finite-polar-union property as an
actual predicate implication.
It now also includes a composition theorem showing that a populated stage
implementation implies the infimum conclusion.
The file also now exposes the closed-lemniscate companion theorem
`capacityOne_conditional_closed`; neither theorem claims that the analytic
stage implementation has already been populated.
`RootApproximation.lean` now also has a concrete `L¹` strong-law specialization
for the fixed-disk logarithmic kernel, together with the application-facing
`exists_empiricalRootApproximation` wrapper and a deterministic finite-prefix
extraction lemma for individual convergent sample paths.

The full current repository-local Lean build passes. The complete
`CapacityOneFourInterfaceDraft.lean` is now in the normal `Formalization`
import graph and compiles through
`capacityOne_conditional_four_interfaces_draft`. Lean's declaration audit for
that theorem reports only `propext`, `Classical.choice`, and `Quot.sound`; no
`sorryAx` or project-defined axiom occurs. The earlier checkpoint commit
`c2b463e` also passes a fresh build. The four-interface refactor removed the
standalone `IsPolar` axiom and threaded the PT3 predicate through PT1 and PT2.
The new output types, derived
finite-polar-union theorem, local positivity/sign argument, strict-sublevel
area bridge, entire-function mean-value lemmas, positive empirical-prefix
extraction, support-path selection lemma, and scalar `Lp`/integral distance
identity compile in the current tree; remaining diagnostics are linter
warnings and pre-existing header-style notices.
PT2 now also explicitly supplies support of each harmonic measure, and the
finite-superposition support, finite-mass, and nonzero-mass lemmas compile
locally from that interface.
The PT2 probability/support/q.e. fields now explicitly require compact `K`
and an exterior pole. `CapacityOne` also contains a compiling finite-circle
output assembler that derives the polar/q.e. data from PT2 once the local
Fourier approximation estimate is supplied.

The ENT boundary now additionally records positive real-axis divergence of
`(E x).re`; norm divergence alone would not justify the positive threshold in
the separator construction.

A field-usage audit found that the separate norm-divergence field was not used
by the final theorem; it and its unused helper/wrapper have been removed from
ENT. The exact external boundary now contains only the growth contract used
by the active separator proof.

The PT1 draft boundary now also records that the Green domain is the filled
hull complement and that the Green function is positive and continuous there,
which are used by the locally drafted exterior-buffer construction. It now
also exposes the equilibrium-potential q.e. statement on the filled hull,
which is needed to control the interior part of the finite-disk buffer, and
explicit support of the equilibrium measure on `K`, which is needed for the
augmented root measure.

The root draft now explicitly distinguishes normalized sampling potentials from
the original finite-measure potential and scales the `Lp` empirical average by
`(τ Set.univ).toReal` before area transfer.

The requested complete proof-chain draft is now written and compiled in
[`formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean`](../formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean).
It is included in the Lake import graph. The draft pass also corrected the
shared strong-law/support path selection and the positive-prefix-to-`Fin
(n + 1)` root-family conversion; both now compile.

The subsequent pass enlarged the root integration disk beyond the
support disk, exposed the filled-hull equilibrium correction in the buffer,
and made the strict unit-sublevel containment explicit. The finite-circle
stage is now compiled. The remaining work is mathematical review of the four
external interfaces and any cleanup of non-fatal linter warnings.

The 2026-07-13 interface audit found and repaired a real normalization gap:
the PT1 zero-potential and Green identities, and the PT2 balayage identity,
now require compact `K` with `capacity K = 1`. The ambiguous placeholder name
`logCapacity` was renamed to `capacity`; the ordinary logarithmic-potential
identities are therefore not being asserted at the wrong numerical level.
The remaining review must still check the domain of the preliminary
equilibrium fields against the cited literature. The PT1/PT2 probability and
support fields now also require capacity one, and the filled-hull frontier
field requires compactness. The field-by-field checklist is maintained in
[`index/lean-interface-correspondence.md`](lean-interface-correspondence.md);
it records the corrected compact-input boundary and the remaining source-
correspondence obligations.

The Green positivity and continuity fields, and capacity preservation under
filled hull, have now also been narrowed to the compact capacity-one domain
used by the proof. This avoids presenting totalized defaults as if they were
direct statements of the cited Green-function theory.

The audit module now includes `pt1_sanity_nonempty`, a deliberately
capacity-zero PT1 model. Its declaration audit has no `sorryAx`; this is only
a non-vacuity sanity check for the repaired interface, not a construction of
the mathematical PT1 input or of the full external bundle.

The separator draft now also chooses its real parameter beyond explicit
strip-area and height cutoffs. Positive real-axis divergence is used with both
cutoffs; mere positivity of the selected parameter is no longer being used to
justify the area estimate.
The centered-sublevel transfer now explicitly uses the equilibrium support
event when integrating the Taylor error, and the strip-area lemma has an
explicit geometric area contract.
The root `Lp` contracts now explicitly carry the normalization equation
`μ = (τ Set.univ)⁻¹ • τ`; they no longer treat the sampling measure as an
arbitrary probability measure.
The extracted prefix tolerance is also now proportional to
`(τ Set.univ).toReal`, so the subsequent unscaled `L¹` error budget is valid
for arbitrary positive finite mass.

The final four-interface theorem is now proved conditionally in Lean as
`capacityOne_conditional_four_interfaces_draft`. The older
`capacityOne_conditional` and `capacityOne_full` entry points remain the
legacy scaffold and still accept the old stage implementation bundle; they are
not the dependency boundary of the new theorem.

The new theorem has no extra compiler-scaffold inputs beyond the explicit
`CapacityOneExternalInputs` bundle containing PT1--PT3 and ENT. The older
scaffold records remain for migration only. The verified dependency boundary
is recorded in
[`investigations/2026-07-12-lean-four-interface-draft.md`](../investigations/2026-07-12-lean-four-interface-draft.md).

Two publication-style manuscripts now live in `paper/`: the theorem-first
[`main.tex`](../paper/main.tex) and the formalization companion
[`formalization.tex`](../paper/formalization.tex), with shared bibliography in
[`references.bib`](../paper/references.bib).  The theorem-first manuscript now
contains a complete human-readable proof conditional on PT1--PT3 and ENT,
rather than only a proof outline.  The refreshed `main.pdf` builds locally
with Tectonic; both manuscripts remain explicitly conditional research reports,
not claims of an unconditional theorem.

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

Review the mathematical correctness and exact literature attribution of PT1,
PT2, PT3, and ENT, then clean up non-fatal linter warnings if desired. The
separator, finite exterior-circle realization, positive-potential construction,
root approximation, and infimum conclusion now compile. The intended module
order and scope are in
[`formalization/README.md`](../formalization/README.md) and
[`index/lean-formalization-map.md`](lean-formalization-map.md).

The broader refactor, external-interface, paper, and public-release plan is
now recorded in [`index/research-agenda.md`](research-agenda.md). In
particular, the current repository may be released as a clearly labeled
conditional research artifact, but it is not yet ready to claim an
unconditional fully formalized theorem or publication priority.

Any mathematical review must check the four imported inputs
against their cited sources, with special attention to normalizations and
quasi-everywhere exceptional sets. The finite-pole construction intentionally
avoids measure-level q.e. interchange; see
[`atoms/finite-exterior-circle-realization.md`](../atoms/finite-exterior-circle-realization.md).

## Review scope

The Green-level route remains a useful historical comparison but is not needed
for the theorem. The remaining substantive work is independent verification
and attribution of the four external interfaces; Lean has verified the local
conditional implication given those interfaces.
