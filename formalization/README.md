# Lean formalization

This is the repository-local mathlib project for the capacity-one
Erdős--Herzog--Piranian proof candidate. It is intentionally at a bootstrap
stage: `Formalization/Basic.lean` is a smoke test, not part of the theorem.

## Build

From the repository root, run:

```sh
./scripts/setup-lean-formalization.sh
```

The script installs Elan under `../.elan`, uses `../.cache`, fetches the
mathlib cache, and runs `lake build`. Both directories are ignored. Within
this directory, `lake build` uses the pinned toolchain in `lean-toolchain`;
it does not need a global Lean installation or default Elan toolchain.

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

## Next implementation task

Start with the endgame module, independent of PT1--PT3 and ENT:

1. Define the finite empirical root measure of a monic polynomial with roots
   in a compact set.
2. State and prove the finite-measure/rational-weight approximation lemma
   needed to approximate a positive measure by empirical root measures.
3. Prove the local `L1` convergence and Chebyshev area-transfer step for the
   logarithmic potentials, with all integrability hypotheses explicit.
4. Formalize that a nonconstant complex polynomial's real-algebraic level
   boundary has planar Lebesgue area zero.

Record substantive proof design or a blocker in `../investigations/` before
promoting a reusable Lean-facing mathematical claim. The exact dependencies
are in the `EHP/RootApproximation` section of the Lean map.
