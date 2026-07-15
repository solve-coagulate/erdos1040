---
id: "A1-vertical-transition-finite-width"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-interval-length-formula", "A1-layer-geometric-split"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite y-width factor for each vertical transition tail"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-interval-length-formula.md|A1-interval-length-formula]]
- [[dependency-proofs/ENT/atoms/A1-layer-geometric-split.md|A1-layer-geometric-split]]

<!-- atom-query:graph-dependencies:end -->




















































# A1 source atom: vertical transition width

## Statement

Each vertical transition band
`2π/3 < y ≤ 4π/3` and `-4π/3 ≤ y < -2π/3` has finite length `2π/3`.

## Human proof

Subtract the endpoints in each band. The interval-length formula gives
`4π/3 - 2π/3 = 2π/3`; reflection gives the same value for the lower band.
This is the finite factor used when lifting a one-dimensional tail integral to
the planar strip.

## Source correspondence and verification

This is the finite-width step in the decay estimate following NPS (6.5),
Section 6.1, p. 26. No Lean check is appropriate until the planar
product-measure interface is selected.
