# Whole-measure exterior balayage: depth-first proof tree

## Target composite claim

For a finite positive measure `λ` compactly supported in the exterior of a
compact Greenian set `H`, construct its Green balayage `β` on `∂H` and prove

```text
U^β = U^λ - ∫g dλ
```

q.e. on `H`, using one exceptional polar set.

## Recursive decomposition

```text
whole-measure balayage
├─ establish the Greenian domain
│  ├─ H compact/nonpolar with connected complement
│  ├─ Ω = ℂ \ H is the selected unbounded component
│  └─ Green function g exists with the chosen normalization
├─ one-pole Green decomposition
│  ├─ harmonic measure/balayage ω_a exists for a∈Ω
│  ├─ ω_a is positive, mass-preserving, and supported on ∂H
│  ├─ Green kernel identity holds for (z,a)
│  └─ its zero extension is q.e. on H
├─ construct the sweep of λ
│  ├─ choose regular bounded-domain exhaustion Ω_n↑Ω
│  ├─ sweep λ|_{Ω_n} onto the approximating boundaries
│  ├─ obtain tightness/weak compactness of the swept measures
│  ├─ pass to a positive finite limit β
│  └─ prove β is supported on ∂H and preserves mass
├─ pass Green potentials to the limit
│  ├─ monotone/ dominated convergence for Green kernels
│  ├─ identify the λ-potential and correction ∫g dλ
│  └─ obtain G_Ωλ = U^β-U^λ+∫g dλ
├─ obtain one exceptional set
│  ├─ whole-measure Green potential has a quasi-continuous representative
│  ├─ its zero extension fails only on one polar set N_λ
│  └─ restrict the identity to H\N_λ
└─ optional superposition identity
   ├─ define β as the barycentric integral of a↦ω_a
   ├─ prove measurability of the kernel/measure map
   └─ identify it with the exhaustion limit
```

## Depth-first leaf order

1. Match the exact Green-balayage theorem for finite positive measures on an
   unbounded Greenian planar domain (Saff–Totik II.4.4 is the cited anchor).
2. Verify whether that theorem already supplies the whole-measure identity,
   positivity, mass, support, and one q.e. exceptional set. If it does, the
   exhaustion branch is source proof, not a local reconstruction.
3. If the source gives only one-pole balayage, formally or humanly develop the
   exhaustion, tightness, and potential-limit branch before any superposition
   notation is used.
4. Match the source `log(1/|z-w|)` sign and the correction constant to the
   project `log|z-w|` convention.
5. Check source extended-real semantics and A10/A14 conversion conditions on
   the same exceptional set.

The crucial blocker is not the finite superposition arithmetic. It is whether
the cited theorem genuinely supplies the whole-measure fixed-exceptional-set
identity. A source citation that only gives one-pole q.e. statements cannot be
integrated over uncountably many poles.

## Status and evidence

The composite claim is in [`atoms/whole-measure-exterior-balayage.md`](../../atoms/whole-measure-exterior-balayage.md),
with source audit in
[`2026-07-11-external-circle-proof-audit.md`](../../investigations/2026-07-11-external-circle-proof-audit.md).
It remains `source-required` until the exact general theorem and its fixed-set
semantics are independently matched.
