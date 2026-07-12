# Lean formalization

This is the repository-local mathlib project for the capacity-one
Erdős--Herzog--Piranian proof candidate. It is intentionally at a bootstrap
stage: `Formalization/Basic.lean` is a smoke test, not part of the theorem.

## Build

For a normal build from the repository root, run:

```sh
./scripts/build-lean-formalization.sh
```

It sets the repository-local Elan and cache paths, enters this project, and
runs `lake build` in the foreground. It prints the project targets and any
compiler diagnostics, followed by an explicit success marker only after Lake
exits. Extra arguments are passed to `lake build`.

To test both the local toolchain and the error-reporting path without running
the full formalization, run:

```sh
./scripts/smoke-test-lean-formalization.sh
```

It compiles `Formalization/Basic.lean`, then confirms that the intentionally
ill-typed fixture `formalization/smoke/Broken.lean` is rejected. The fixture is
outside the normal Lake build graph and is never imported by the project.

For the first setup only, run:

```sh
./scripts/setup-lean-formalization.sh
```

The setup script installs Elan under `../.elan`, uses `../.cache`, fetches the
mathlib cache, and runs a build. Both directories are ignored. Within this
directory, `lake build` uses the pinned toolchain in `lean-toolchain`; it does
not need a global Lean installation or default Elan toolchain.

The first run downloads Elan, the pinned Lean toolchain, and the mathlib
cache, so it needs ordinary outbound network access (or the environment's
approval for those downloads). Later builds use the local installation and
cache. The ignored `../.codex/` directory is only local Codex session
configuration; it is not required by the project.

## Current boundary

The human proof is documented in
[`../atoms/external-circle-capacity-one-theorem.md`](../atoms/external-circle-capacity-one-theorem.md)
and audited in [`../index/human-proof-audit.md`](../index/human-proof-audit.md).
It relies on four inputs not presently supplied by mathlib: equilibrium/Green
theory (PT1), one-pole exterior balayage (PT2), polar-nullness (PT3), and the
entire separator (ENT). Their exact Lean interfaces and the full module plan
are in [`../index/lean-formalization-map.md`](../index/lean-formalization-map.md).

Do not replace those interfaces with informal assumptions hidden in the final
theorem. If an early module needs a temporary axiom, put it in a clearly named
interface file with the corresponding PT number and document the dependency.
The working standard is:

- anything proved in Lean here must compile and be imported normally;
- anything cited from the literature but not yet formalized must remain an
  explicit named interface, not an implicit assumption buried in the final
  theorem;
- when an imported theorem is later replaced by a local proof, the dependency
  should be rewritten rather than silently preserved.
- any theorem imported from another Lean project or repository must carry a
  source attribution in the relevant module header and bibliography notes.

## Implemented endgame foundation

The following modules contain the previously verified elementary foundation
and contain no potential-theory axioms:

- `Formalization/EHP/AreaTransfer.lean` proves the finite-measure conditional
  area-transfer estimate: a sublevel set of an approximation is bounded by a
  slightly relaxed target sublevel set plus its `L1` deviation term.
- `Formalization/EHP/EmpiricalRoots.lean` defines the finite root-counting
  measure and proves its test-function integration formula, retaining root
  multiplicities.
- `Formalization/EHP/RootPolynomial.lean` defines the monic polynomial of a
  finite root family, proves its factor evaluation formula, and proves the
  corresponding log-product identity almost everywhere for planar volume.
- `Formalization/EHP/LogKernel.lean` proves local integrability of
  `z ↦ Real.log ‖z-a‖` for every `a : ℂ`, using the integrable majorants
  `‖z‖⁻¹` and `‖z‖` in real dimension two, and proves its fixed-disk `L1`
  continuity under movement of the center by a compact-support cutoff and
  translation invariance.
- `Formalization/EHP/RootApproximation.lean` defines finite root-log sums,
  proves their disk integrability, proves `L1` continuity when a finite root
  family moves, and now packages the fixed-disk logarithmic kernel as a
  continuous/measurable `Lp`-valued map. It also includes a concrete
  log-kernel specialization of the Banach-valued strong-law bridge and the
  application-facing `exists_empiricalRootApproximation` wrapper, together
  with deterministic finite-prefix extraction from a convergent sample path.
- `Formalization/EHP/LogPotential.lean` gives the actual logarithmic potential
  formula used by the PT1/PT2 boundary statements.
- `Formalization/EHP/PotentialTheory.lean` exposes the PT1/PT2/PT3/ENT
  placeholders as theorem-shaped wrappers and also defines an implementation-
  facing theorem bundle for them, grounded in the explicit logarithmic-
  potential API. It exposes bundle-level accessors for the four wrapper
  theorems. `CapacityOne.lean` re-exports those wrappers through bundle-aware
  accessors.
- `Formalization/EHP/PolynomialLevelBoundary.lean` records the strict/closed
  lemniscate boundary interface and the zero-area level-set theorem needed to
  identify the final sublevel set area.
- `Formalization/EHP/ExternalInputs.lean` records the remaining classical
  capacity-one input PT3 as an explicit Lean boundary structure, with an
  explicit `IsPolar` predicate and a theorem-shaped
  `polarSets_have_area_zero` field.
- `Formalization/EHP/CapacityGreen.lean` names the capacity/log-capacity and
  equilibrium-measure boundary vocabulary needed by the final theorem as a
  structured input, including explicit probability, q.e., and
  potential-identity fields for PT1.
- `Formalization/EHP/GreenBalayage.lean` names the exterior balayage boundary
  vocabulary needed by the final theorem as a structured input, including the
  probability, q.e. potential-identity, and finite-polar-union interfaces for
  PT2. No pointwise balayage identity is exposed.
- `Formalization/EHP/EntireSeparator.lean` names the entire-separator boundary
  vocabulary needed by the final theorem as a structured input, now as an
  explicit differentiability witness plus concrete strip and divergence
  fields for ENT.
- `Formalization/EHP/CapacityOne.lean` marks the final capacity-one theorem
  boundary and defines the positive-degree strict unit-lemniscate infimum
  functional. It proves its nonnegativity and the generic infimum-zero
  argument, then gives a `SeparatorCertificate` and concrete contracts for the positive-
  potential, and equal-weight root stages. The root stage now returns an
  explicit `RootAreaTransferCertificate`, whose finite-measure, sublevel,
  integrability, target-potential, polynomial-log, and error-budget fields feed
  the existing area-transfer theorem. The exterior-circle certificate separately exposes finitely many
  exterior poles, positive weights, a common circle, and the finite PT2
  balayage superposition; its exceptional union is derived from PT2's finite
  polar-union interface. A
  `CapacityOneStageImplementation` record is the plug-in surface for those
  three analytic stages; stage 4 is proved directly from the infimum lemma.
  `CapacityOneProofData` packages that implementation with all external input
  records, and `capacityOne_full` is the single full-theorem entry point.
  The canonical theorem `capacityOne_conditional` therefore takes that
  explicit implementation record, while
  `capacityOne_conditional_closed` additionally takes the named
  `PolynomialLevelBoundary.Theorems` bundle.
- `Formalization/EHP/CapacityGreen.lean` puts capacity and filled-hull
  objects in `CapacityGreen.CapacityGeometry`; they are fields of
  `CapacityOneInputs`, not global or hidden oracles.
- `Formalization/EHP/PolynomialLevelBoundary.lean` puts the strict/closed
  lemniscate and zero-level-set facts in an explicit theorem bundle.

The design trail is in
[`../investigations/2026-07-11-lean-endgame-bootstrap.md`](../investigations/2026-07-11-lean-endgame-bootstrap.md).

## Remaining implementation task

Continue the Lean formalization by filling the explicit records with actual
proofs or attributed verified imports:

1. Supply `CapacityOneStageImplementation`, expanding its three fields into
   the separator, finite exterior-circle realization, positive-potential, and
   equal-weight root arguments.
2. Replace the PT1/PT2/PT3/ENT fields, the `CapacityGeometry` fields, the
   `PolynomialLevelBoundary.Theorems` fields, and the `IsPolar` predicate with
   local Lean proofs or attributed verified imports.

The fixed-disk `Lp` strong-law bridge is already laid out in
`EHP/RootApproximation`; its remaining use in the capacity-one stage is part
of item 1. The current overlay has passed a fresh run of
`./scripts/build-lean-formalization.sh`; the conditional capacity-one theorem
and its full-theorem entry point compile, while the analytic dependency
records remain unpopulated.

The completed kernel design trail and next dependency are recorded in
[`../investigations/2026-07-11-lean-planar-log-kernel.md`](../investigations/2026-07-11-lean-planar-log-kernel.md).

Record substantive proof design or a blocker in `../investigations/` before
promoting a reusable Lean-facing mathematical claim. The exact dependencies
are in the `EHP/RootApproximation` section of the Lean map.
