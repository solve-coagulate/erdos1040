---
id: "A3-local-positive-part-finite-subcover-maximum"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-local-positive-point-bound", "A3-local-positive-part-finite-subcover-bound"]
source: "Compactness and upper-semicontinuity local boundedness argument"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated finite-subcover maximum arithmetic from compact upper boundedness"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the resulting uniform positive-part bound into A3-local-positive-part-finite-subcover-bound"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]
- [[dependency-proofs/PT3/atoms/A3-local-positive-part-finite-subcover-bound.md|A3-local-positive-part-finite-subcover-bound]]

<!-- atom-query:graph-dependencies:end -->















# A3 source child: finite-subcover maximum arithmetic

The uniform bound extracted from this finite maximum is recorded separately in
[[dependency-proofs/PT3/atoms/A3-local-positive-part-finite-subcover-bound.md|A3-local-positive-part-finite-subcover-bound]].

## Statement

Let `K` be compact. If every `z ∈ K` has a neighborhood `U_z` and a finite
real bound `M_z` such that `u ≤ M_z` on `U_z`, then one finite real `M`
bounds `u` on all of `K`.

## Recovered proof

The neighborhoods `U_z` form an open cover of `K`. Choose a finite subcover
`U_{z₁}, …, U_{zₙ}` and set `M = max(M_{z₁}, …, M_{zₙ})`; the empty-cover case
is handled by `K = ∅`. For a point of `K`, select a covering neighborhood and
use `M_{zᵢ} ≤ M` to transfer its local EReal bound to the global one.

## Smaller children

- the exact compact finite-subcover API for the selected topology;
- finite maxima preserve real bounds;
- coercion of the maximum inequality into the project’s EReal order.

## Status and Lean boundary

`source-needed-for-decomposition`: the PT3 upper-semicontinuity field has not
yet fixed the neighborhood witness shape needed for a standalone Lean atom.

## Source correspondence

This is the compactness step in the classical local upper-bound argument for
subharmonic functions.
