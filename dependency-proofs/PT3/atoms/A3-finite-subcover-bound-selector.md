---
id: "A3-finite-subcover-bound-selector"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-local-positive-point-bound"]
source: "Compactness finite-subcover theorem; upper-semicontinuity local bounds"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-subcover point-selection step before maximum arithmetic"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]

<!-- atom-query:graph-dependencies:end -->









# A3 source child: select one local bound from a finite cover

## Statement

Given a finite open cover `U₁, …, Uₙ` of a compact set `K`, every `z ∈ K`
belongs to some `Uᵢ`. If `u ≤ Mᵢ` on `Uᵢ`, then the bound associated to the
selected index applies at `z`.

## Recovered proof

Apply the finite-subcover membership statement to `z`. Eliminate the resulting
finite disjunction by cases, retaining the corresponding neighborhood
membership and local upper bound. The empty cover is possible only when
`K = ∅`, so it contributes no pointwise obligation. This separates the
topological choice from the later real maximum calculation.

## Smaller children

- the compact finite-subcover API for the chosen cover representation;
- finite disjunction elimination for cover membership;
- transport of neighborhood membership into the local `u ≤ Mᵢ` hypothesis.

## Status and Lean boundary

`source-needed-for-decomposition`: the USC record does not yet expose a fixed
finite-family cover type, so there is no stable standalone Lean statement.

## Source correspondence

This is the selection step in `A3-local-positive-part-finite-subcover-bound`.
