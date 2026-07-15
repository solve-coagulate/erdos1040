---
id: "A1-vertical-profile-derivative-support"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-source"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated derivative support and boundedness of the even vertical factor"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-source.md|A1-horizontal-bump-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: vertical profile derivative support

## Statement

The even vertical cutoff `b` is constant on `|y|≤2π/3` and on
`|y|≥4π/3`; therefore `b'` is supported in
`[-4π/3,-2π/3] ∪ [2π/3,4π/3]` and is bounded.

## Human proof

Use the translated flat step on the positive variable `y²` and compose it
with the smooth map `y↦y²`. The step is constant on a neighborhood of zero,
so the composition is smooth at `y=0`. The chain rule makes the derivative
zero on both plateaus. Compact support of the derivative gives boundedness.
Evenness follows because the composition depends only on `y²`.

## Dependencies and smaller children

- `A1-vertical-even-profile-source`;
- smooth composition with `y²`;
- the chain rule and compact-support boundedness.

## Source correspondence and verification

This makes explicit the vertical transition support used in the NPS cutoff
before (6.5). No Lean check is appropriate: the selected ENT package has no
smooth coordinate-cutoff API.
