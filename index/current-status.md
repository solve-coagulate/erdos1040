# Current Status

## Handoff summary

The next phase has a workflow decision: do not continue interface and adapter
refactoring as a substitute for proving the external mathematics. Freeze the
current conditional theorem as an integration test and decompose A1--A15 into
human-readable proof trees and reusable atoms, working bottom-up to
Mathlib-supported facts. The full handoff is
[`strategies/bottom-up-dependency-formalization.md`](../strategies/bottom-up-dependency-formalization.md).

The explicit rule is: no new external Lean interfaces, enlarged interface
records, or citation adapters. First prove a dependency as a human atom using
available mathematics; only then write its local Lean proof. If that cannot be
done, record the exact blocker instead of encoding it as another interface.

The repository has an internally audited **human proof candidate** and a
compiled conditional Lean theorem for the arbitrary compact capacity-one
theorem. It is not an independently refereed result or a claim of publication
priority. The proof
is complete relative to four named classical inputs: equilibrium/Green theory,
one-pole exterior balayage, polar sets having zero planar area, and the entire
separator. The exact boundary is recorded in
[`index/human-proof-audit.md`](human-proof-audit.md).

The current dependency-proof pass has now written complete source-dependent
proof drafts for ENT, PT3, PT1, and PT2 under
[`dependency-proofs/`](../dependency-proofs/), plus Lean-shaped
ENT, PT1, PT2, and PT3 adapter drafts. The shared
boundary has now made several semantic distinctions documented in
[`dependency-proofs/boundary-refactor.md`](../dependency-proofs/boundary-refactor.md):
bind extended-real q.e. identities and finiteness to one named exceptional
set, separate extended-real logarithmic potentials from the totalized real
Bochner formula, and make PT2 depend on the selected PT1 geometry. The
shared conversion task is now drafted and directly checked: the local adapter
constructs the real-valued witness from an extended-real witness once
componentwise kernel finiteness and atomlessness are supplied on the same
exceptional-set complement. Those source facts remain external obligations;
they are not inferred from finite total mass.
The shared potential handle is now canonical rather than an arbitrary input:
`PotentialKernel` is a data-free marker, and the single local
`logKernelE`/generic `signedERealIntegral` definition is used by both PT1 and
PT2 and is now reusable for the PT3 circle mean.
The named extended-real witness also requires both positive and negative
kernel integrals to be finite, avoiding an unsound inference from a possibly
totalized `∞ - ∞` result.
The PT3 subharmonic API target is separately specified in
[`dependency-proofs/PT3/lean-api-draft.md`](../dependency-proofs/PT3/lean-api-draft.md);
it explicitly excludes `+∞` and uses signed extended-real local integrability
rather than applying the ordinary Bochner `L¹` API to `EReal`.
The human proof atoms for this PT3 work are now separated under
[`dependency-proofs/PT3/atoms/`](../dependency-proofs/PT3/atoms/): A3 local
extended-real integrability, A3 addition, the A3/A14 logarithmic singleton
witness, A4 area-nullness, and A5 finite-union closure. These are the current
mathematical work queue; Lean staging does not upgrade their status.
PT1 has now been decomposed in the same way under
[`dependency-proofs/PT1/atoms/`](../dependency-proofs/PT1/atoms/) for A6
filled-hull geometry, A6 capacity invariance, A7 equilibrium/Frostman, and
A9 Green theory. A6 is further split into the planar-component theorem,
exterior-domain filling, outer-boundary capacity, normalization, and
capacity-invariance leaves.
PT2 is now decomposed under
[`dependency-proofs/PT2/atoms/`](../dependency-proofs/PT2/atoms/) for A11
harmonic measure, A12 one-pole balayage, and A13 shared exceptional-set
finiteness. A12 is further split into the exact Saff source theorem, and A13
explicitly packages the shared exceptional witness rather than acting as a
frontier leaf.
ENT is now decomposed under
[`dependency-proofs/ENT/atoms/`](../dependency-proofs/ENT/atoms/) for A1’s
source-required separator construction and A2’s local asymptotic consequence.
The shared A10/A14/A15 work is decomposed under
[`dependency-proofs/shared/atoms/`](../dependency-proofs/shared/atoms/) for
kernel conversion, source finiteness, source-measure atomlessness, and
polarity convention matching.
PT1 and PT2 now also have field-by-field adapter contracts in their package
directories, including totalization rules and the exact source-domain checks.
PT1 now also has a dedicated source-import packet in
`dependency-proofs/PT1/source-import-packet.md`, mapping A6, A7, A9, A10,
A14, and A15 to the exact staged declarations and acceptance criteria.
The former whole-filled-hull continuation concern has been reduced: PT1 now
applies Frostman directly to `filledHull K`, and PT2 uses Saff’s unbounded-
domain balayage formulas on the exterior component. The continuation package
in [`dependency-proofs/PT1/filled-hull-continuation.md`](../dependency-proofs/PT1/filled-hull-continuation.md)
is retained only as a fallback for weaker source formulations.
The ENT provenance is also now explicit: KLR’s paragraph before (7) attributes
the entire-function ingredient to Nazarov--Polterovich--Sodin, *Sign and area
in nodal geometry of Laplace eigenfunctions*, Section 6; the arXiv and DOI
records are in the source bibliography.
The Lean-side package map is
[`formalization/Formalization/EHP/Dependencies/README.md`](../formalization/Formalization/EHP/Dependencies/README.md).
The refactored boundary is now split into separate kernel, PT3,
PT1, PT2, ENT, and final-bundle drafts; `BoundaryRefactor.lean.draft` is only
their index.
The field-level cross-reference is
[`dependency-proofs/field-audit.md`](../dependency-proofs/field-audit.md).
The remaining source/import handoff is summarized in
[`dependency-proofs/source-import-packets.md`](../dependency-proofs/source-import-packets.md),
which separates published-source provenance from the locally checked Lean
adapters and lists the exact evidence still required for A1, A3, and A6--A13.
The monitored compiler pass has checked the split boundary, all four local
adapters, and the shared local consequence drafts listed below. A fresh
foreground run of `./scripts/build-lean-formalization.sh` on 2026-07-14 also
completed successfully; it was monitored to exit rather than left running in
the background. These staging modules are still kept outside the Lake import
graph until their source obligations are resolved.

The latest dependency pass has now isolated and directly checked the staging
contracts for three shared semantic boundaries:
the signed extended-real/Bochner kernel conversion in
`PotentialKernelConversion.lean.draft`, null mass at logarithmic singularities
in `Atomlessness.lean.draft`, and source-capacity/project-polar convention
conversion in `PolarConvention.lean.draft`. `ERealFiniteAE.lean.draft` now
compiles the generic finite-a.e. consequence for extended-real norm
integrals. `PT3Subharmonic.lean.draft` also compiles the local construction
of area-null polar sets and finite-polar union closure from an explicit
subharmonic source API whose remaining field is local extended-real
integrability. `PT1Geometry.lean.draft` also compiles the local compactness
consequence for filled hulls from closedness and disk containment. The
separate `PT1Equilibrium.lean.draft` contract is indexed by that geometry
package and capacity map. `PT1Capacity.lean` now splits the capacity boundary
into outer-boundary reduction and filling invariance, and proves the local
filled-hull equality chain; `PT1Adapter.lean.draft` consumes geometry,
capacity, and equilibrium as separate nested layers. These are compiled local
deductions and adapters; they are not
completed implementations of the source
mathematics or hidden axioms. The paper remains explicitly conditional until
the dependency source interfaces are proved or imported and audited.

After the latest PT1 geometry refinement and canonical-energy changes, a fresh
foreground run of `./scripts/audit-lean-dependencies.sh` completed successfully
through every refactored staging module and `Dependencies/Audit.lean`. The
only diagnostics were existing non-fatal linter/deprecation warnings. This is
a clean local wiring result, not a proof of the cited external mathematics;
the A1/A3/A6--A15 source obligations remain tracked in the dependency ledger.
The read-only dependency audit now also materializes the four local adapters
and prints `#print axioms` for their constructors and the local PT1/PT3/ENT
consequences; each reports only the expected foundational `propext`,
`Classical.choice`, and `Quot.sound` dependencies, with no project-defined
axiom or `sorryAx`.
PT2 is now similarly split into separate harmonic-measure and one-pole
balayage source contracts, with `PT2Adapter.lean.draft` consuming both; all
three staging modules passed monitored foreground checks.
PT3 is now split similarly: `PT3SubharmonicCore.lean` contains the concrete
extended-real subharmonic vocabulary, normalized circle mean, and explicit
positive/negative circle-integral finiteness,
`PT3SubharmonicSource.lean.draft` contains only the remaining classical source
theorems, while `PT3Subharmonic.lean.draft` derives the
shared polar predicate, area-nullness, and finite-union closure. Both source
and constructor drafts passed monitored foreground checks.
The core also has a checked `normalizedCircleMeasure_univ` theorem, so the
circle mean's normalization is explicit in the local API rather than an
unstated convention.
It also derives `normalizedCircleMeasure_isProbabilityMeasure`, exposing the
normalization through Mathlib's probability-measure interface.
The logarithmic witness is now canonical in the PT3 core as `logNormE`, with
its `⊥`-locus, no-`⊤` property, and nontrivial value checked locally; only its
subharmonicity remains source-facing.
The derived `isPolar` predicate is source-independent; the source value is
used only by the theorems deriving area-nullness and finite-union closure.
An interface audit also restricted the PT3 source integrability and addition
fields to connected open domains; the constructor uses `Set.univ`, and the
corresponding `isConnected_univ` obligations now compile.
PT1 capacity transport is also packaged as the checked local theorems
`PT1Capacity.Source.capacity_filledHull` and
`PT1Capacity.Source.capacity_filledHull_eq_one`; the remaining PT1 capacity
obligations are the outer-boundary reduction, filling-invariance, and source
capacity-normalization facts exposed by the contract.
ENT is now split similarly: `ENTSource.lean.draft` contains the attributed
KLR/NPS entire-function source contract, while `ENTAdapter.lean.draft` proves
the real-part growth conversion and constructs the theorem-facing record.
The shared dependency notes now also contain a logarithmic-kernel
integrability bridge. Its directly checked Lean draft proves the
positive/negative-part route, handles measurability away from the singular
singleton, and converts the canonical signed EReal potential under an
atomlessness hypothesis. PT2’s common-set integrability obligation is
therefore no longer an unexplained independent balayage field; the source
still must provide componentwise finite canonical kernel integrals,
atomlessness, and the exact genuine-potential semantics.

As of the latest frontier query on 2026-07-16, the root frontier has narrowed
to `A9-green-theory`; the PT1 geometry and PT2 witness nodes now sit behind
explicit child leaves rather than on the frontier itself.

The local Lean/mathlib project is present in `formalization`. Its bootstrap,
finite root-counting measure identity, root-polynomial a.e. log identity,
conditional `L1` area-transfer theorem, and fixed-disk planar logarithmic
kernel `L1` continuity theorem compile. Finite root-log sums are also
disk-integrable and continuous in `L1` under movement of their finitely many
roots, and the fixed-disk logarithmic kernel is now also packaged as a
continuous/measurable `Lp`-valued map. The theorem
`integrable_logKernelLp_of_compact_support` supplies its compact-support
Bochner integrability. The new Lean boundary modules make the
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
`exists_empiricalRootApproximation` and compact-support wrapper
`exists_empiricalRootApproximation_of_compact_support`, plus a deterministic
finite-prefix extraction lemma for individual convergent sample paths.

At the last compiled checkpoint, the repository-local Lean build passed. The
complete `CapacityOneFourInterfaceDraft.lean` was in the normal
`Formalization` import graph and compiled through
`capacityOne_conditional_four_interfaces_draft`. Lean's declaration audit for
that theorem reported only `propext`, `Classical.choice`, and `Quot.sound`; no
`sorryAx` or project-defined axiom occurred. The earlier checkpoint commit
`c2b463e` also passed a fresh build. The four-interface refactor removed the
standalone `IsPolar` axiom and threaded the PT3 predicate through PT1 and PT2.
The new output types, derived
finite-polar-union theorem, local positivity/sign argument, strict-sublevel
area bridge, entire-function mean-value lemmas, positive empirical-prefix
extraction, support-path selection lemma, and scalar `Lp`/integral distance
identity compiled at that checkpoint; remaining diagnostics were linter
warnings and pre-existing header-style notices.
PT2 now also explicitly supplies support of each harmonic measure, and the
finite-superposition support, finite-mass, and nonzero-mass lemmas also
compiled locally from that interface.
The PT2 probability/support/q.e. fields now explicitly require compact `K`
and an exterior pole. `CapacityOne` also contained a compiling finite-circle
output assembler that derives the polar/q.e. data from PT2 once the local
Fourier approximation estimate is supplied. The current monitored pass also
reran the full project build successfully after the local empirical-root
addition.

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

The requested complete proof-chain draft was written and compiled at that
checkpoint in
[`formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean`](../formalization/Formalization/EHP/CapacityOneFourInterfaceDraft.lean).
It is included in the Lake import graph. The draft pass also corrected the
shared strong-law/support path selection and the positive-prefix-to-`Fin
(n + 1)` root-family conversion; both compiled at that checkpoint.

The subsequent pass enlarged the root integration disk beyond the
support disk, exposed the filled-hull equilibrium correction in the buffer,
and made the strict unit-sublevel containment explicit. The finite-circle
stage compiled at that checkpoint. The remaining work is mathematical review of the four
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

The Green positivity and continuity fields have been narrowed to the compact
capacity-one domain used by the proof. Capacity preservation under filled hull
remains correctly restricted to compact inputs alone, since it is a geometric
invariance statement and does not require capacity one. This avoids presenting
totalized defaults as if they were direct statements of the cited
Green-function theory.

The latest dependency pass tightened the PT1/PT2 support semantics to the
source notion actually used in potential theory: PT1 equilibrium support is
on `frontier (exterior E)`, and PT2 harmonic-measure support is on
`frontier (greenDomain K)`. Their adapters locally transfer these supports
through the corresponding frontier identities to the theorem-facing support
on `K`. Geometry, equilibrium, harmonic-measure, and both adapters pass the
foreground staging audit; the source support theorems remain external.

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

The next mathematical target is the genuine PT3 source theory: write and
close the human proof atoms for local extended-real integrability,
subharmonic-addition, and the logarithmic-singleton theorem. Only after those
leaves are locally proved or backed by a verified import should any Lean proof
be written. The separator, finite exterior-circle realization,
positive-potential construction, root approximation, and infimum conclusion
that already compile are historical conditional/regression infrastructure.
The bottom-up order and scope are in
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

The current dependency-proof pass has also isolated the shared
extended-real/Bochner logarithmic-potential conversion. Its adapter must prove
null mass at the kernel singularity, or use a direct extended-real source
identity; finite total mass alone is insufficient. This is tracked as A14 in
the external-dependency assumption register.

## Review scope

The Green-level route remains a useful historical comparison but is not needed
for the theorem. The remaining substantive work is independent verification
and attribution of the four external interfaces; Lean has verified the local
conditional implication given those interfaces.

## Release preparation

The repository may be released as a conditional research artifact using the
qualification "Lean-verified conditional reduction relative to PT1--PT3 and
ENT." The reproducibility commands, required metadata decisions, and tagging
checklist are maintained in [`RELEASE.md`](../RELEASE.md). The proposed
`v0.1.0` notes and latest dated candidate evidence are in
[`RELEASE_NOTES.md`](../RELEASE_NOTES.md) and
[`RELEASE_VERIFICATION.md`](../RELEASE_VERIFICATION.md). A public tag must
not be created until the maintainer has selected a license and citation,
chosen a version and fixed release date, run the final release check from a
clean worktree, and confirmed that every public surface preserves the
conditional status.
