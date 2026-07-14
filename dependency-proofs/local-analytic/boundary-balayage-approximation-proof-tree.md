# Boundary balayage approximation: depth-first proof tree

## Target composite claim

Under boundary single-layer uniqueness, every continuous function on the filled
hull that is harmonic on complementary components and has zero equilibrium
mean can be uniformly approximated in the exterior by potentials of finite
signed boundary measures.

## Recursive decomposition

```text
boundary balayage approximation
├─ identify the annihilator of interior logarithmic traces
│  ├─ define f_a(x)=log‖x-a‖ on B for a∈Ω
│  ├─ f_a is continuous on B because a is exterior
│  ├─ a signed σ annihilating all f_a has U^σ=0 on Ω
│  ├─ invoke boundary single-layer uniqueness to get σ=cω
│  └─ Riesz/Hahn–Banach annihilator theorem gives
│     closure(span{f_a})={f∈C(B)|∫f dω=0}
├─ approximate u on B
│  ├─ u|B is continuous
│  ├─ ∫u dω=0
│  └─ choose finite Σ c_j f_{a_j} uniformly within δ
├─ sweep each interior point mass
│  ├─ apply one-pole balayage in the relevant component
│  ├─ obtain signed/positive boundary measure β_{a_j}
│  ├─ match q.e. boundary values f_{a_j}
│  └─ identify behavior in other complementary components
├─ form the finite signed boundary measure
│  ├─ θ=Σ c_jβ_{a_j}
│  ├─ support and finiteness are finite-sum facts
│  └─ potential linearity gives the q.e. boundary identity
└─ propagate the approximation into Ω
   ├─ difference is harmonic on each component
   ├─ q.e. boundary bound is inherited from the uniform approximation
   ├─ apply the q.e. maximum principle componentwise
   └─ take the supremum over components
```

## Depth-first leaf order

1. Close the exact `C(B)` annihilator theorem and its real/complex duality
   conventions.
2. Close the boundary single-layer uniqueness hypothesis; the finite-energy
   tree is insufficient for arbitrary finite signed annihilators unless an
   additional energy or regularity argument is supplied.
3. Close continuity and uniform approximation on compact `B`.
4. Close the A11/A12 one-pole sweep theorem for each complementary component.
5. Match the q.e. boundary maximum principle and its componentwise hypotheses.
6. Close finite signed-measure linearity and the final uniform estimate.

The arbitrary rough-boundary claim is not established merely because the
published smooth Lemma 12 has an analogous conclusion. The uniqueness
hypothesis remains explicit and is a genuine blocker for that generalization.

## Status and evidence

The composite human claim is in
[`atoms/boundary-balayage-approximation.md`](../../atoms/boundary-balayage-approximation.md),
with the investigation in
[`2026-07-10-zero-area-boundary-extension.md`](../../investigations/2026-07-10-zero-area-boundary-extension.md).
It remains conditional-human-assembly/source-dependent.
