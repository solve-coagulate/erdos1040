# PT1 capacity-invariance package

## Statement

Fix the filled hull `H(K)` of a planar set `K` and the project convention
`U^μ(z) = ∫ log |z-w| dμ(w)`. The capacity source package must provide a
total map

```text
capacity : Set ℂ → ℝ
```

and the guarded theorem

```text
∀ K, IsCompact K → capacity (H(K)) = capacity K.
```

No capacity-one hypothesis belongs on this invariance theorem: it is the
general compact-set identity used to transfer `capacity K = 1` to the filled
hull before applying Frostman theory.

## Intended proof

For compact `K`, the unbounded component of `ℂ \\ K` is the same as the
unbounded component of `ℂ \\ H(K)`. Consequently the Green function at
infinity is the same for both sets. Taking the constant term in its asymptotic
expansion gives the same Robin constant, and therefore the same logarithmic
capacity.

Equivalently, one may invoke polynomial-hull invariance of logarithmic
capacity. Either route must be stated with the exact definition of `H(K)` and
the project sign convention; compactness alone does not imply the equality.

The archived Saff source gives a directly relevant normalization route: after
Theorem 1.9 it states that the equilibrium measure is supported on the outer
boundary and that `cap(E) = cap(∂∞E)`. The remaining geometric input is that
`K` and its filled hull have the same outer boundary (equivalently, the same
unbounded complementary component). The Lean source package must state that
outer-boundary equality explicitly before using the capacity equality; it must
not treat Saff's outer-boundary statement as a proof of the topological
identity by itself.

## Source normalization

In the common source convention
`U_source^μ = ∫ log(1/|z-w|) dμ(w)`, capacity is `exp(-V_K)`. In the project
convention the equilibrium constant is `log(capacity K)`. The invariance
statement itself is unchanged by this sign reversal, but the source theorem
used to establish it must be translated before it is used in PT1.

## Lean staging boundary

`PT1Capacity.lean` now defines the outer boundary used by the reduction as
`frontier (geometry.exterior E)`. Its source contract contains capacity
reduction to that boundary, while `PT1Geometry.Source` exposes the selected
exterior-component identity for a filled hull. It proves
`Source.capacity_filledHull` by a three-line equality chain and derives the
checked local corollary `Source.capacity_filledHull_eq_one`. The adapter
consumes only those local consequences under `IsCompact K`; it does not hide
the two source reductions inside a single opaque field.

## Status

`needs-check`: the source normalization route and its required outer-boundary
topology are now explicit, and the local hull-invariance deduction is checked.
The two classical outer-boundary facts and the planar capacity implementation
or formally verified import are still outstanding. The current Mathlib
checkout does not expose a logarithmic-capacity or planar Green-function API
that can discharge them directly. The honest next options are therefore to
formalize the needed capacity theory in this repository or import an
attributed Lean development after verifying its definitions and axiom audit.
