---
id: "A3-local-positive-part-finite-subcover-bound"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-local-positive-point-bound", "A3-finite-subcover-bound-selector"]
source: "Compactness and upper-semicontinuity local boundedness argument"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-family uniform upper bound after selecting local USC bounds"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered A3-finite-subcover-bound-selector as the topological child before maximum arithmetic"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]
- [[dependency-proofs/PT3/atoms/A3-finite-subcover-bound-selector.md|A3-finite-subcover-bound-selector]]

<!-- atom-query:graph-dependencies:end -->














# A3 source child: uniform bound from a finite local cover

## Statement

Let a compact set `K` be covered by finitely many neighborhoods on each of
which an EReal-valued function is bounded above by a finite real constant.
Then the positive part of the function is bounded on `K` by the maximum of
those finitely many constants and zero.

## Recovered step

Choose the finite subcover supplied by compactness. At each point of `K`, use
the bound belonging to one covering neighborhood. The finite maximum child
produces a single finite real `M`; monotonicity of positive part gives
`max (u z) 0 ≤ max M 0` for every `z ∈ K`.

## Smaller children

- membership in one member of a finite subcover;
- finite maximum dominates every selected bound;
- monotonicity of the positive-part operation.

- [[dependency-proofs/PT3/atoms/A3-finite-subcover-bound-selector.md|A3-finite-subcover-bound-selector]]

## Status and source obligation

`source-needed-for-decomposition`: the exact compactness cover and positive
part definitions remain to be connected to the PT3 integrability packaging.
