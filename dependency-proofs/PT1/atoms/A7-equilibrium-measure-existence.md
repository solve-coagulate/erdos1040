---
id: "A7-equilibrium-measure-existence"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A6-filled-hull-geometry", "A6-capacity-invariance"]
source: "Saff 2010, Definitions 1.8–1.9 and the equilibrium-measure existence discussion, applied to H(K)"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "isolated existence and probability normalization of the equilibrium minimizer on the filled hull"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md|A6-filled-hull-geometry]]
- [[dependency-proofs/PT1/atoms/A6-capacity-invariance.md|A6-capacity-invariance]]

<!-- atom-query:graph-dependencies:end -->



# A7 child: equilibrium-measure existence and probability

## Statement

For compact `K` with positive capacity, `H = filledHull K` has an equilibrium
measure `ω_H`; it is a finite positive Borel measure with total mass one.

## Source correspondence and proof obligation

Apply the source equilibrium-measure existence theorem to the compact nonpolar
set `H`. The source capacity convention must be matched to the project
capacity, using A6 capacity invariance. Record whether existence is obtained
by energy minimization or by the source's equivalent compactness theorem, and
include the exact hypotheses that ensure normalization to a probability.

## Status note

This is a source obligation, not a consequence of the checked Lean contract
`PT1Equilibrium.Source.equilibriumMeasureOf`.
