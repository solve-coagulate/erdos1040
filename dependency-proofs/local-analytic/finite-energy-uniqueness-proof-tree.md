# Finite-energy boundary uniqueness: depth-first proof tree

## Target composite claim

If a finite-energy signed boundary measure has zero logarithmic potential in
the exterior and the exterior is non-thin q.e. on the boundary, then the
measure is a scalar multiple of equilibrium measure.

## Recursive decomposition

```text
finite-energy single-layer uniqueness
├─ define finite logarithmic energy for signed measures
│  ├─ Jordan decomposition σ=σ⁺-σ⁻
│  ├─ canonical positive logarithmic energy kernel
│  ├─ finite self-energies of σ⁺ and σ⁻
│  └─ mutual-energy/Cauchy–Schwarz control
├─ remove the total-mass component
│  ├─ m=σ(B)
│  ├─ τ=σ-mω has total mass zero
│  ├─ τ has finite energy
│  └─ U^τ=0 on Ω using U^σ=0 and U^ω=0
├─ transfer the zero value to the boundary
│  ├─ finite-energy potentials have quasi-continuous representatives
│  ├─ Ω non-thin q.e. on B gives fine approach from Ω
│  └─ U^τ=0 q.e. on B
├─ propagate zero through the exterior domain
│  ├─ U^τ is harmonic off the support
│  ├─ q.e. boundary limsup is ≤0
│  ├─ apply the q.e. maximum principle to U^τ
│  ├─ repeat for -U^τ or use the zero boundary data symmetrically
│  └─ use total mass zero for U^τ(∞)=0
├─ conclude zero energy
│  ├─ U^τ=0 q.e. on the plane
│  ├─ identify energy with ∫U^τ dτ
│  └─ energy(τ)=0
└─ use strict positivity
   ├─ zero-mass finite-energy signed measures have nonnegative energy
   ├─ equality forces τ=0
   └─ σ=mω
```

## Depth-first leaf order

1. Fix the exact extended-real energy kernel and rule out hidden `∞-∞`.
2. Prove Jordan-part and mutual-energy identities.
3. Match the fine-topology theorem: non-thinness plus quasi-continuity implies
   the boundary q.e. zero value.
4. Match the q.e. exterior maximum principle and the sphere point at infinity.
5. Prove the energy/potential pairing for finite-energy signed measures.
6. Match strict positive definiteness for zero-mass finite-energy charges.

The non-thinness hypothesis is a real mathematical assumption, not a
technical Lean convenience. Without it, this tree does not establish the
unrestricted boundary uniqueness statement.

## Status and evidence

The composite human argument is in
[`atoms/finite-energy-boundary-single-layer-uniqueness.md`](../../atoms/finite-energy-boundary-single-layer-uniqueness.md),
with the investigation audit in
[`2026-07-10-finite-energy-single-layer.md`](../../investigations/2026-07-10-finite-energy-single-layer.md).
It remains source-dependent/conditional until the energy, fine-topology, and
maximum-principle leaves are closed.
