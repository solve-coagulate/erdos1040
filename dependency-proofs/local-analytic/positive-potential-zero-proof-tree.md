# Positive potential to zero lemniscate area: depth-first proof tree

## Target composite claim

If every `ε>0` admits a positive measure `ν` on `K` whose potential is
nonpositive on all but `ε` area of the filled hull, then the infimum of strict
unit lemniscate areas for roots in `K` is zero.

This is an assembly theorem, not a single analytic atom.

## Recursive decomposition

```text
positive-potential ⇒ μ(K)=0
├─ choose ν with a small zero-sublevel set in H
│  ├─ use the hypothesis for ε
│  ├─ choose m with area({U^ν ≤ 1/m}) close to area({U^ν ≤ 0})
│  │  ├─ measurability of sublevel sets
│  │  ├─ decreasing-set continuity from above
│  │  └─ identify the intersection up to the relevant null set
│  └─ scale ν to mν
├─ add equilibrium mass inside H
│  ├─ ω is positive and supported on K (A7)
│  ├─ U^ω = 0 q.e. on H (A7)
│  ├─ polar sets have zero planar area (A4)
│  └─ U^(mν+Bω) ≤ 1 has small area in H
├─ control the exterior of H
│  ├─ apply the exterior-buffer proof tree to ν and ω
│  ├─ choose B with exterior potential > 1 off a small set
│  └─ combine interior and exterior exceptional sets
├─ obtain small area on a finite disk
│  ├─ choose R containing H and the relevant root region
│  ├─ verify the combined potential is measurable
│  └─ bound area({z∈D_R | U^τ(z)≤1})
├─ approximate τ by root-counting measures
│  ├─ use the root-counting proof tree
│  ├─ normalize M_n>0
│  └─ obtain normalized log-polynomial convergence in L¹(D_R)
├─ transfer the small sublevel set
│  ├─ apply the area-transfer atom at threshold t=1
│  ├─ choose n with the L¹ error small
│  └─ obtain area({z∈D_R | |P_n(z)|≤1}) small
├─ remove the disk restriction
│  ├─ root bound gives |P_n(z)|>1 outside a sufficiently large disk
│  └─ choose R after the finite root set is known
└─ convert closed to strict lemniscates
   ├─ polynomial level boundary has area zero
   └─ area({|P_n|<1}) = area({|P_n|≤1})
```

## Depth-first leaf order

1. Close the decreasing-sublevel-set measure atom.
2. Close A7/A4 source leaves for equilibrium potential zero q.e. and polar
   area-nullness.
3. Close the exterior-buffer tree.
4. Close the root-counting tree.
5. Use the already direct area-transfer proof.
6. Close polynomial root-bound and level-boundary leaves.

The phrase “the four listed analytic lemmas are now proved” is therefore not
accurate until the composite trees and their source leaves are closed.

## Status and evidence

The composite argument is in
[`atoms/potential-positivity-implies-mu-zero.md`](../../atoms/potential-positivity-implies-mu-zero.md).
Its dependencies are the linked depth-first trees, not opaque theorem names.
