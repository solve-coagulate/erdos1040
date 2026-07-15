---
id: "A7-outer-boundary-support"
package: "PT1"
kind: "source"
status: "source-required"
depends_on: ["A7-equilibrium-measure-existence", "A6-filled-hull-geometry"]
source: "Saff 2010, Definition 1.9 and surrounding outer-boundary discussion"
history: [{"status": "source-required", "date": "2026-07-15", "observation": "isolated support on the outer boundary and transfer to K"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A7-equilibrium-measure-existence.md|A7-equilibrium-measure-existence]]
- [[dependency-proofs/PT1/atoms/A6-filled-hull-geometry.md|A6-filled-hull-geometry]]

<!-- atom-query:graph-dependencies:end -->



# A7 child: support on the outer boundary

## Statement

The equilibrium measure `ω_H` of `H = filledHull K` is carried by the source
outer boundary `frontier (unboundedComponent (ℂ \ H))`; the project geometry
then gives support on `K` through
`frontier (unboundedComponent (ℂ \ H)) ⊆ frontier H ⊆ K`.

## Source correspondence and proof obligation

Verify that the source's outer boundary is the boundary of the same unbounded
complementary component used by the project filled hull. Do not replace this
with support merely on `H`; the two frontier inclusions are the transfer
needed by the PT1 adapter.
