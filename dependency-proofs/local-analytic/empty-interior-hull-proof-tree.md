# Empty-interior filled-hull theorem: depth-first proof tree

## Target composite claim

If `H=bK` has empty Euclidean interior and `cap(K)=1`, then the root-constrained
lemniscate infimum `μ(K)` is zero.

## Recursive decomposition

```text
empty-interior hull
├─ identify the approximation algebra
│  ├─ H filled implies ℂ\H is connected
│  ├─ H compact and int(H)=∅
│  └─ Mergelyan gives uniform polynomial density in C(H)
├─ prove uniqueness of the representing probability
│  ├─ equilibrium moments define a bounded positive functional on C(H)
│  ├─ Riesz representation supplies a measure
│  ├─ any other representing measure agrees on all C(H)
│  └─ Riesz uniqueness gives equality with ω
├─ delete a small-area neighborhood of support
│  ├─ choose x∈supp(ω)
│  ├─ every disk B(x,r) has positive ω-mass
│  ├─ choose r with area(B(x,r))<ε
│  └─ L=H\B(x,r) has area(H\L)<ε
├─ establish the obstruction on L
│  ├─ ω is not supported on L
│  └─ uniqueness excludes every representing probability supported on L
└─ apply the conditional deletion theorem
   ├─ invoke obstruction-deletion assembly
   └─ conclude μ(K)=0
```

## Depth-first leaf order

1. Match Mergelyan’s theorem with the exact compact/connected-complement
   hypotheses.
2. Match the moment-functional domain and Riesz representation/uniqueness.
3. Prove support-measure facts and the small-disk area choice.
4. Reuse the obstruction-deletion proof tree; do not treat that composite as a
   primitive theorem.

The result is a genuine special case, not evidence for the case where
`int(H)` is nonempty. The latter has a separate unresolved analytic structure.

## Status and evidence

The composite argument is in
[`atoms/empty-interior-hull-theorem.md`](../../atoms/empty-interior-hull-theorem.md),
with the investigation in
[`2026-07-10-empty-interior-hull.md`](../../investigations/2026-07-10-empty-interior-hull.md).
It remains conditional-human-assembly until the Mergelyan/Riesz and
obstruction-deletion leaves are closed.
