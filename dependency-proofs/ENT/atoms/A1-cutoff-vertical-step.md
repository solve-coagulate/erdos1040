---
id: "A1-cutoff-vertical-step"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-source", "A1-vertical-even-profile-source"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered even vertical profile as a smaller source atom"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-source.md|A1-horizontal-bump-source]]
- [[dependency-proofs/ENT/atoms/A1-vertical-even-profile-source.md|A1-vertical-even-profile-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: even vertical smooth step

## Status

`source-needed-for-decomposition`

## Statement

There is an even smooth function `b : ℝ → [0,1]` such that

\[
b(y)=1\quad\text{when }|y|\le 2\pi/3,
\qquad b(y)=0\quad\text{when }|y|\ge 4\pi/3,
\]

and `b'` is bounded and supported in the two transition intervals
`(-4π/3,-2π/3) ∪ (2π/3,4π/3)`.

## Human proof

Apply the horizontal-step construction to the nonnegative variable `|y|`
with thresholds `2π/3` and `4π/3`, then choose the resulting profile even in
`y` (equivalently, use a smooth function of `y²`). The profile is constant in
a neighbourhood of `0`, so the even extension is smooth there. Chain-rule
support gives exactly the two displayed transition intervals, and compact
support of the derivative gives boundedness.

## Dependencies and smaller children

- `A1-horizontal-bump-source`;
- `A1-vertical-even-profile-source`;
- the chain rule and support transport under `y ↦ |y|` away from the plateau.

## Source correspondence

This is the vertical component of the conjugation-symmetric cutoff in NPS
§6.1, pp. 25–26, with the source boundaries `2π/3` and `4π/3`.

## Verification

No Lean check: the ENT formalization has no smooth `ℝ → ℝ` cutoff API or
derivative-support notion, and the absolute-value construction cannot yet be
checked in the intended source setting.

## Batch observation (2026-07-15)

The even-profile construction was recovered as the smaller atom
[`A1-vertical-even-profile-source`](A1-vertical-even-profile-source.md),
depending on the normalized horizontal bump.
