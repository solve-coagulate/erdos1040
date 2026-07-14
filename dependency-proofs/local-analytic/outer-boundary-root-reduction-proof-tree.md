# Outer-boundary root reduction: depth-first proof tree

## Target composite claim

For compact `K`, with filled hull `H` and outer boundary `B=∂H`, prove
`B⊆K`, `bB=H`, `cap(B)=cap(K)`, and `μ(K)≤μ(B)`.

## Recursive decomposition

```text
outer-boundary root reduction
├─ prove B⊆K
│  ├─ K is closed
│  ├─ a boundary point outside K has a neighborhood in ℂ\K
│  ├─ its component is either bounded or the unbounded component
│  └─ either case contradicts membership in ∂H
├─ prove bB=H
│  ├─ H is polynomially convex/filled
│  ├─ each component of int(H) has boundary in B
│  ├─ maximum-modulus principle gives ‖p‖_H=‖p‖_B
│  ├─ polynomial hull definition gives H⊆bB
│  └─ B⊆H and polynomial convexity gives bB⊆H
├─ transfer capacity
│  ├─ capacity depends only on polynomial hull/outer boundary
│  └─ bB=H gives cap(B)=cap(H)=cap(K)
├─ compare root-constrained infima
│  ├─ every polynomial with roots in B has roots in K by B⊆K
│  ├─ the admissible family for B is a subfamily of that for K
│  └─ infimum over K ≤ infimum over B
└─ specialize the target
   ├─ capacity equality transfers capacity one
   └─ proving μ(B)=0 implies μ(K)=0
```

## Depth-first leaf order

1. Close the filled-hull component/topology atom.
2. Close the maximum-modulus-on-components theorem, including unbounded or
   infinitely many components.
3. Match the exact polynomial-hull definition and capacity invariance theorem.
4. Prove monotonicity of the root-constrained infimum with respect to the root
   set.

The statement is independent of the empty-interior special case; that case
must not be silently used to prove `bB=H`.

## Status and evidence

The composite human argument is in
[`atoms/outer-boundary-root-reduction.md`](../../atoms/outer-boundary-root-reduction.md),
with its investigation in
[`2026-07-10-outer-boundary-reduction.md`](../../investigations/2026-07-10-outer-boundary-reduction.md).
It remains conditional-human-assembly until the hull and extremal leaves are
closed.
