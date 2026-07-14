# Zero-area hull special case: depth-first proof tree

## Target composite claim

If `area(H)=0` for the filled hull of a capacity-one compact `K`, then
`μ(K)=0`.

## Recursive decomposition

```text
zero-area hull
├─ choose equilibrium measure ω
│  ├─ A7 gives probability/support
│  └─ A7 gives U^ω=0 q.e. on H
├─ remove the polar exceptional set
│  ├─ A4 says every polar set has area zero
│  └─ therefore area({z∈H | U^ω(z)≤0})=0
├─ verify the positive-potential theorem hypothesis
│  └─ use ν=ω for every ε>0
└─ apply the positive-potential-to-zero tree
```

## Depth-first leaf order

1. Close A7 equilibrium/Frostman and A4 polar area-nullness.
2. Close the positive-potential-to-zero proof tree.
3. Check that q.e. equality is converted to an area statement only through
   the A4 nullness theorem.

## Status and evidence

The composite claim is in
[`atoms/special-case-zero-area-hull.md`](../../atoms/special-case-zero-area-hull.md).
It is a conditional consequence, not an independent proof of the general
capacity-one theorem.
