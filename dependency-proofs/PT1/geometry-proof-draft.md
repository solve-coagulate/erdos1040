# PT1 filled-hull geometry and capacity-invariance draft

## Purpose

This file isolates the geometric portion of PT1 from equilibrium measures and
Green functions. It records which fields follow from the definition of the
filled hull and which still require the classical capacity theorem.

## Definition

For a compact set `K ⊆ ℂ`, let `U_∞(K)` be the unbounded connected component
of `ℂ \ K`. Define the filled hull by

```text
H(K) = ℂ \ U_∞(K).
```

Equivalently, `H(K)` is `K` together with every bounded connected component
of `ℂ \ K`. The complement formulation is the convenient one for compactness
and frontier arguments.

## Topological source package

The local topology adapter must provide:

1. `U_∞(K)` is open and connected;
2. `U_∞(K)` is the unique unbounded component of `ℂ \ K`;
3. for compact `K`, `U_∞(K)` contains the complement of some closed disk;
4. the complement of `U_∞(K)` is compact;
5. every component of `ℂ \ K` which is not `U_∞(K)` is bounded.

Items 1–3 are the standard component facts for a compact planar set. Item 4
is the compactness theorem for the filled hull; item 5 identifies the
component definition with the usual “fill all bounded holes” definition.

The Lean source contract now records openness and connectedness explicitly,
because the PT2 balayage application uses the resulting exterior as a genuine
domain. These properties are not inferred merely from the name
`filledHull`.

## Elementary consequences

### Compactness

By item 3, choose `R` such that
`{z : |z| > R} ⊆ U_∞(K)`. Therefore

```text
H(K) ⊆ closedBall(0,R).
```

The set `U_∞(K)` is open, so `H(K)` is closed. A closed subset of the compact
closed disk is compact. This proves `IsCompact (H K)`.

The same containment, together with `H(K) = U_∞(K)ᶜ`, gives the explicit
domain fact

```text
closedBall(0,R)ᶜ ⊆ U_∞(K).
```

Thus the exterior component is unbounded, as required by Saff's unbounded
balayage formula; this is now recorded as a local Lean theorem rather than
left implicit in the phrase “exterior component.”

The complement identification itself is exposed as the checked local theorem
`PT1Geometry.exterior_eq_filledHull_compl`; the PT1 adapter uses this theorem
for both exterior openness and connectedness.

### Inclusion of the input

Since `U_∞(K) ⊆ ℂ \ K`, no point of `K` belongs to `U_∞(K)`. Hence

```text
K ⊆ ℂ \ U_∞(K) = H(K).
```

### Frontier inclusion

Take `z ∈ frontier(H(K))`. Suppose, for contradiction, that `z ∉ K`.
Because `K` is compact, it is closed, so `ℂ \ K` is open. Let `C_z` be the
connected component of `ℂ \ K` containing `z`; there is an open neighborhood
`V` of `z` with `V ⊆ C_z`.

If `C_z` is bounded, then `C_z ⊆ H(K)` by the filled-hull definition. Thus
`V ⊆ H(K)`, contradicting `z ∈ frontier(H(K))` because a frontier point is
not an interior point of `H(K)`.

If `C_z` is unbounded, uniqueness of the unbounded component gives
`C_z = U_∞(K)`, so `z ∈ U_∞(K)`. But `U_∞(K)` is open and contains `V`, while
`H(K) = ℂ \ U_∞(K)`, again contradicting that `z` is a frontier point of
`H(K)`.

Both cases are impossible. Therefore

```text
frontier(H(K)) ⊆ K.
```

This is the support-transfer fact used by PT1 and PT2.

## Capacity invariance

The remaining capacity theorem is isolated in
[`capacity-invariance.md`](capacity-invariance.md). It is not a consequence
of compactness alone and is deliberately not folded into this elementary
geometry package.

<!--

The remaining field is

```text
capacity (H(K)) = capacity K.
```

It is not a consequence of compactness alone. The adapter must use one of the
following equivalent classical results, with the project’s normalization
checked explicitly:

1. polynomial hull invariance of logarithmic capacity;
2. equality of the unbounded Green domains of `K` and `H(K)` together with
   the Green-function definition of capacity;
3. equality of the Robin constants of `K` and `H(K)`.

With the source convention
`U_source = ∫ log(1/|z-w|) dμ(w)`, capacity is `exp(-V_K)`. With the project
convention
`U_project = ∫ log|z-w| dμ(w)`, the equilibrium constant is `log cap(K)`.
The capacity-invariance proof must preserve this sign conversion; it cannot
infer the equality from a zero-potential identity that has already assumed
capacity one.
-->

## Adapter output

Once the topology package and the named capacity-invariance theorem are
available, define the geometry portion of PT1 by copying `capacity` and `H`
and supplying:

```text
filledHull_isCompact
subset_filledHull
frontier_filledHull_subset
capacity_filledHull.
```

No equilibrium measure, Green positivity, or q.e. theorem is used in this
package. Those remain separate PT1 obligations in
[`proof-draft.md`](proof-draft.md).

## Status

Status: `needs-check`.

The compactness, inclusion, and frontier arguments are drafted completely
from the component definition and standard topology. Capacity invariance is a
named classical theorem still requiring exact source attribution and a Lean
adapter.
