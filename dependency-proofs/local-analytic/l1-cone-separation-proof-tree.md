# `L¹` cone separation: depth-first proof tree

## Target composite claim

If the constant function `1` is outside the closure of the potential cone plus
the nonpositive cone in `L¹(L)`, derive an absolutely continuous probability
obstruction. The contradiction then gives the closure statement and the
sublevel-area estimate.

This is not a single formal atom. The tree below is the work order.

## Recursive decomposition

```text
L¹ cone bridge
├─ choose the real Banach space X = L¹(L, area)
│  ├─ area(L) < ∞ gives a finite measure space
│  ├─ define the constant 1 as an element of X
│  └─ prove C + N is convex
│     ├─ positive measures are closed under nonnegative finite sums
│     ├─ potentials are linear for finite sums
│     └─ N = {f | f ≤ 0 a.e.} is a convex cone
├─ separate 1 from closure(C+N)
│  ├─ closure(C+N) is closed and convex
│  ├─ strict geometric Hahn–Banach separation
│  ├─ identify a continuous functional on L¹ with an L∞ function g
│  └─ normalize the strict inequality so ∫ g > 0
├─ prove g ≥ 0 a.e.
│  ├─ for every measurable A, -1_A ∈ N
│  ├─ separation gives ∫_A g ≥ 0
│  └─ if {g < 0} had positive measure, some {g < -1/n} would contradict it
├─ test against point-source potentials
│  ├─ k_a(z)=log‖z-a‖ belongs to L¹(L)
│  ├─ k_a is an admissible potential-cone direction
│  ├─ separation gives ∫_L g(z)k_a(z) dA(z) ≤ 0
│  └─ Tonelli/Fubini identifies this with U^(g dA)(a)
├─ normalize g dA
│  ├─ g ≥ 0 a.e. and ∫g > 0
│  ├─ finite measure gives g dA a finite positive measure
│  ├─ divide by ∫g to obtain a probability
│  └─ the potential remains ≤ 0 on K
└─ derive the quantitative conclusion
   ├─ choose U^ν + n within η of 1 in L¹, with n ≤ 0
   ├─ {U^ν ≤ 1/2} ⊆ {|U^ν+n-1| ≥ 1/2}
   ├─ apply the Chebyshev sublevel atom
   └─ obtain area({U^ν ≤ 1/2}) < 2η
```

## Depth-first leaf order

1. Prove the finite-measure `L¹` setup and constant-function integrability.
2. Prove convexity of the potential image and the nonpositive cone.
3. Match the exact real Hahn–Banach separation theorem and the
   `L¹`/`L∞` dual representation required by the chosen Mathlib model.
4. Prove positivity of the separator by indicator functions.
5. Close the planar logarithmic-kernel `L¹` leaf using the root-counting
   proof tree's radial estimate.
6. Prove the finite-measure normalization and Tonelli interchange.
7. Apply the already isolated Chebyshev sublevel atom.

The first genuinely nontrivial leaf is the `L¹`/`L∞` duality statement. It
must not be hidden behind the phrase “Hahn–Banach separation.” If Mathlib does
not expose the exact finite-measure duality in the needed form, record that
precise API gap; do not create a new project interface for it.

## Status and evidence

The composite human argument is in
[`atoms/l1-cone-separation.md`](../../atoms/l1-cone-separation.md), with the
investigation trail in
[`2026-07-10-discretization-and-collar-tests.md`](../../investigations/2026-07-10-discretization-and-collar-tests.md).
The composite atom remains conditional-human-assembly until the leaves above
are individually proved or matched to verified Mathlib theorems.
