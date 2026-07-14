# Equilibrium-density approximation: depth-first proof tree

## Target composite claim

If a finite positive measure `ω` has full support on compact `S`, then every
finite signed measure `θ` on `S` can be approximated in potential `L¹(D_R)` by
measures `s_nω` with bounded real densities.

## Recursive decomposition

```text
equilibrium-density approximation
├─ approximate θ by finite signed atomic measures
│  ├─ weak/total variation approximation of finite signed measures
│  ├─ convert weak atomic approximation to potential L¹ approximation
│  └─ use local logarithmic-kernel L¹ continuity
├─ replace one point mass δ_a by shrinking ω restrictions
│  ├─ full support gives ω(B(a,r))>0 for every r>0
│  ├─ define ρ_{a,r}=ω|B(a,r)/ω(B(a,r))
│  ├─ ρ_{a,r} is a probability with bounded density w.r.t. ω
│  ├─ potentials differ by an average of F(b)-F(a)
│  └─ uniform continuity/L¹ continuity makes the difference small
├─ combine the finitely many replacements
│  ├─ finite signed sum of bounded densities is bounded
│  ├─ potential is linear for finite sums
│  └─ triangle inequality controls total L¹ error
└─ diagonalize over the atomic approximation and shrinking radii
   ├─ choose error 2⁻n at stage n
   └─ obtain a sequence s_n with potential convergence
```

## Depth-first leaf order

1. Close the finite signed-measure atomic approximation theorem in the exact
   topology used for potentials.
2. Close local logarithmic-kernel `L¹` integrability and translation
   continuity (the root-counting tree's leaves).
3. Prove full-support ball positivity and restriction-density measurability.
4. Prove the averaged-kernel error bound and finite signed-sum linearity.
5. Perform the diagonal sequence construction.

The claim does not assert a uniform bound on `‖s_n‖∞`; only each stage's
finite bound is required. It also depends essentially on full support, which
must remain an explicit hypothesis.

## Status and evidence

The composite claim is in
[`atoms/equilibrium-density-approximation.md`](../../atoms/equilibrium-density-approximation.md),
with the boundary-extension investigation in
[`2026-07-10-zero-area-boundary-extension.md`](../../investigations/2026-07-10-zero-area-boundary-extension.md).
It remains conditional-human-assembly.
