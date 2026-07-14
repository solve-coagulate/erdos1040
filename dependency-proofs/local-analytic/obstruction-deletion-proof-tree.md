# Obstruction deletion: depth-first proof tree

## Target composite claim

If compact subsets `L⊂H` of arbitrarily small deleted area admit no
absolutely continuous equilibrium-moment representative, then the unit
lemniscate infimum for roots in `K` is zero.

## Recursive decomposition

```text
obstruction deletion ⇒ μ(K)=0
├─ convert “no representative on L” into a potential separator
│  ├─ use obstruction⇒representation tree contrapositively
│  ├─ rule out every absolutely continuous probability obstruction on L
│  └─ apply the L¹ cone-separation tree
├─ obtain a positive measure on K
│  ├─ cone bridge gives ν with U^ν>1/2 outside a small subset of L
│  ├─ add H\L to the area exceptional set
│  └─ scale ν to a fixed interior threshold
├─ obtain the exterior margin
│  ├─ apply the exterior-buffer tree to ν and equilibrium ω
│  ├─ choose B with Bω+ν above the threshold outside H
│  └─ combine interior/exterior exceptional areas
├─ approximate the resulting measure by roots
│  ├─ apply the root-counting proof tree
│  ├─ normalize by positive total mass
│  └─ obtain L¹ convergence on a disk
├─ transfer to polynomial sublevel area
│  ├─ apply the area-transfer local atom
│  ├─ use the normalization sublevel equality
│  └─ choose the approximation error below the target area
└─ convert closed to strict lemniscate
   ├─ apply the polynomial level-boundary tree
   └─ conclude μ(K)=0
```

## Depth-first leaf order

1. Close the obstruction-representation tree and its q.e. potential leaves.
2. Close the L¹ cone tree and its finite-measure/log-kernel leaves.
3. Close the exterior-buffer tree and A7 equilibrium leaves.
4. Close the root-counting tree.
5. Use the direct area-transfer and normalization leaves.
6. Close the polynomial level-boundary tree.

The statement “there is no remaining analytic gap” is not justified until
these dependent trees are closed. This theorem is a route assembly, not a
new primitive atom.

## Status and evidence

The composite proof is in
[`atoms/obstruction-deletion-implies-mu-zero.md`](../../atoms/obstruction-deletion-implies-mu-zero.md),
with the investigation in
[`2026-07-10-discretization-and-collar-tests.md`](../../investigations/2026-07-10-discretization-and-collar-tests.md).
It remains conditional-human-assembly.
