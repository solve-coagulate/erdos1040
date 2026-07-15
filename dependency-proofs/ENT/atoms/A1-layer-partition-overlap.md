---
id: "A1-layer-partition-overlap"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-geometric-split"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the bounded-overlap property needed to sum the horizontal and vertical layer estimates"}]
source: "NPS Section 6.1, p. 26, decomposition of Π''\\Π'"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-geometric-split.md|A1-layer-geometric-split]]

<!-- atom-query:graph-dependencies:end -->


















































# A1 source atom: bounded overlap of the layer partition

## Statement

The horizontal rectangle and the two vertical transition strips from the
layer geometric split cover `Π'' \ Π'`, and their interiors are disjoint
apart from boundary sets. Consequently, the integral of a nonnegative layer
majorant over `Π'' \ Π'` is at most the sum of the three piece integrals.

## Human proof

The two cases `x ≤ 0` and `x > 0` are disjoint. In the second case the
conditions `y > 2π/3` and `y < -2π/3` are disjoint, while equality boundaries
are negligible for planar Lebesgue measure. Monotonicity and finite
subadditivity of the nonnegative integral then give the stated sum bound.

## Verification

No Lean file is recorded: this requires measurable planar regions and area
integral subadditivity, which are outside the current ENT interface.
