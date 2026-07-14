# Exterior buffer: depth-first proof tree

## Target composite claim

Given `K`, its filled hull `H`, equilibrium measure `ω`, a finite positive
measure `ν` on `K`, and a bounded disk, choose `B` so that
`U^(Bω+ν)>L` outside an open set of arbitrarily small area in the exterior.

This claim is conditional on genuine PT1 Green theory and local logarithmic
integrability. It is not a standalone elementary atom.

## Recursive decomposition

```text
exterior buffer
├─ identify g = U^ω with the exterior Green function
│  ├─ PT1 equilibrium/exterior identity (A7/A9)
│  ├─ g is continuous on Ω = ℂ \ H
│  └─ g(z) > 0 on Ω
├─ make the small-g region small in area
│  ├─ E_α = {z ∈ D_R \ H | g(z) < 2α} is measurable/open
│  ├─ E_α decreases as α ↓ 0
│  ├─ ⋂_{α>0} E_α = ∅ using strict positivity of g
│  └─ continuity from above gives area(E_α) → 0
├─ prove U^ν is L¹ on D_R
│  ├─ (z,a) ↦ log‖z-a‖ is measurable
│  ├─ each fixed-a kernel is L¹ on D_R
│  ├─ compact support gives a uniform integrable bound in a
│  └─ Tonelli/Fubini gives ∫_{D_R}|U^ν| < ∞
├─ make the negative-potential tail small
│  ├─ {U^ν < -T} is measurable
│  ├─ Markov/Chebyshev bounds its area by ‖(U^ν)^-‖₁/T
│  └─ choose T = Bα after B is selected
├─ choose parameters
│  ├─ choose α with area(E_α) < δ/2
│  ├─ choose B with Bα > L
│  └─ choose B with area({U^ν < -Bα}) < δ/2
└─ verify the inequality
   ├─ define E_out = E_α ∪ {U^ν < -Bα}
   ├─ finite union of open/measurable exceptional regions has area < δ
   ├─ outside E_out: g ≥ 2α and U^ν ≥ -Bα
   └─ B g + U^ν ≥ 2Bα - Bα = Bα > L
```

## Depth-first leaf order

1. Close the A7/A9 source leaf identifying `U^ω` with a positive continuous
   Green function. This is not supplied by the buffer argument.
2. Close the local logarithmic-kernel `L¹` tree from
   [`root-counting-proof-tree.md`](root-counting-proof-tree.md).
3. Match the exact continuity-from-above theorem for finite planar measure.
4. Prove the negative-tail estimate from the positive/negative-part `L¹`
   decomposition.
5. Only then perform the elementary parameter choice for `α` and `B`.

The phrase “continuity from above” is not enough evidence until the sets,
finite-measure hypothesis, and empty intersection are explicitly checked.

## Status and evidence

The composite human proof is in [`atoms/exterior-buffer.md`](../../atoms/exterior-buffer.md)
and the investigation trail is
[`2026-07-10-discretization-and-collar-tests.md`](../../investigations/2026-07-10-discretization-and-collar-tests.md).
The composite remains conditional-human-assembly until the A9 and local
measure/integrability leaves are independently closed.
