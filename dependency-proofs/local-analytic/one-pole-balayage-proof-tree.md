# One-pole balayage potential identity: depth-first proof tree

## Target composite claim

For `a` in the exterior of a capacity-one filled compact `H`, harmonic measure
`β_a` on `∂H` satisfies
`U^{β_a}(z)=log‖z-a‖-g(a)` q.e. on `H` and is supported on the original root
set `K` when `H=bK`.

## Recursive decomposition

```text
one-pole balayage identity
├─ establish the exterior Greenian domain
│  ├─ H compact/nonpolar and Ω=ℂ\H open connected
│  ├─ g exists, is positive, and has the chosen infinity normalization
│  └─ ∂Ω=∂H and ∂H⊆K (A6/A9)
├─ construct harmonic measure β_a
│  ├─ apply unbounded-domain balayage to δ_a
│  ├─ β_a is positive and mass-preserving
│  └─ β_a is supported on ∂Ω
├─ prove the Green decomposition
│  ├─ Green kernel G_Ω(z,a) is the harmonic-measure potential correction
│  ├─ G_Ω(·,a)=0 q.e. on H
│  ├─ U_source^{β_a}=log(1/‖z-a‖)+g(a) q.e.
│  └─ negate source potentials to obtain the project sign
├─ identify the q.e. set
│  ├─ source exceptional set is polar in the source convention
│  └─ A15 translates it to the PT3 predicate
└─ transfer support to K
   ├─ support β_a⊆∂H
   └─ A6 gives ∂H⊆K
```

## Depth-first leaf order

1. Reuse A6/A9 for the domain and Green normalization.
2. Match the exact Saff–Totik/Pritsker one-pole theorem, including mass,
   support, and q.e. domain.
3. Check the Green decomposition and source/project sign conversion.
4. Reuse A15 for polarity and A6 for support transfer.

This is not an independent proof of balayage. The source theorem is the only
genuine external leaf; the rest is convention/domain bookkeeping that must be
verified explicitly.

## Status and evidence

The composite claim is in
[`atoms/balayage-potential-identity.md`](../../atoms/balayage-potential-identity.md),
with source audit in
[`2026-07-10-green-level-threshold-audit.md`](../../investigations/2026-07-10-green-level-threshold-audit.md).
It remains source-required until the exact one-pole theorem and conventions
are matched.
