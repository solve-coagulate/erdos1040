# Root-counting approximation: depth-first proof tree

## Target composite claim

For a finite positive measure `τ` of positive mass on compact `K`, construct
empirical root measures whose normalized logarithmic potentials converge in
`L¹(D(0,R))` to `U^τ`.

This page is a proof tree, not an atom. A node may be called an atom only when
all of its children are either elementary facts or named, convention-matched
Mathlib theorems.

## Recursive decomposition

```text
root-counting approximation
├─ normalize τ to a probability μ
│  ├─ τ(K) > 0 implies division is defined
│  └─ integral/scalar normalization identities
├─ define F(a) = log‖· - a‖ as an L¹(D)-valued map
│  ├─ measurability of z ↦ log‖z-a‖
│  ├─ local integrability of log‖z-a‖ on D
│  │  ├─ split ‖z-a‖ ≤ 1 and > 1
│  │  ├─ outer part bounded on a bounded disk
│  │  └─ inner part: ∫₀¹ (-log r) r dr < ∞
│  ├─ translation invariance of planar measure
│  └─ translation continuity in L¹ for the fixed integrable kernel
├─ uniform continuity of F on compact K
│  └─ continuity + compactness ⇒ uniform continuity
├─ finite partition of K with small F-oscillation
│  ├─ compact uniform continuity gives a finite open cover
│  └─ finite measurable partition refines the cover
├─ rational empirical weights for the partition masses
│  ├─ approximate p₁,…,p_m by q_i/n
│  ├─ q_i ∈ ℕ and Σq_i=n
│  └─ ℓ¹ weight error → 0
├─ empirical integral error tends to zero
│  ├─ cell oscillation bounds F(a)-F(a_i)
│  ├─ weight error bounds the representative sum
│  └─ finite-sum triangle inequality
└─ convert empirical measure to a root polynomial
   ├─ repeat representative a_i exactly q_i times
   ├─ polynomial root factorization gives P_n(z)=∏(z-a_{n,j})
   ├─ ∫ log‖z-w‖ dμ_n(w) = n⁻¹Σ_j log‖z-a_{n,j}‖
   └─ scalar identity gives M_n⁻¹ log‖P_n‖ = τ(K)U^{μ_n}
```

## Current atom boundary

The first unresolved leaf should be the local logarithmic-kernel `L¹`
integrability statement. It must itself be decomposed into
measurable-piece and radial-integral atoms before any translation-continuity
theorem is attempted. The phrase “translation continuity in `L¹`” is not yet
an atom in this project.

The next depth-first branch is therefore:

```text
log-kernel local integrability
├─ measurability of norm and logarithm off the singleton
├─ measurable split into inner/outer regions
├─ polar-coordinate or disk-integral estimate for -log r
└─ translation/containment inequalities
```

Only after this branch is closed should the project inspect the exact Mathlib
translation-continuity theorem. If a leaf is not available in Mathlib, record
that exact leaf as `source-required` or `needs-check`; do not replace it with a
new root-approximation interface.

## Evidence and status

The composite human argument remains in
[`atoms/root-counting-approximation.md`](../../atoms/root-counting-approximation.md)
and the reasoning trail is
[`2026-07-10-discretization-and-collar-tests.md`](../../investigations/2026-07-10-discretization-and-collar-tests.md).
This tree is the required intermediate artifact before calling the composite
claim formalization-ready.
