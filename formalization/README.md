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

## Implemented endgame foundation

The following modules compile and contain no potential-theory axioms:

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
  proves their disk integrability, and proves `L1` continuity when a finite
  root family moves.

The design trail is in
[`../investigations/2026-07-11-lean-endgame-bootstrap.md`](../investigations/2026-07-11-lean-endgame-bootstrap.md).

## Next implementation task

Continue the endgame module, independent of PT1--PT3 and ENT:

1. Package the fixed-disk log kernel as an integrable `Lp ℝ 1`-valued map and
   apply mathlib's Banach-valued strong law to obtain equal-weight empirical
   root approximation of a probability measure.
2. Formalize the strict-versus-
   closed lemniscate conversion via the zero-area polynomial level boundary.

The completed kernel design trail and next dependency are recorded in
[`../investigations/2026-07-11-lean-planar-log-kernel.md`](../investigations/2026-07-11-lean-planar-log-kernel.md).

Record substantive proof design or a blocker in `../investigations/` before
promoting a reusable Lean-facing mathematical claim. The exact dependencies
are in the `EHP/RootApproximation` section of the Lean map.
