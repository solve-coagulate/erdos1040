---
id: "A1-vertical-profile-even-extension"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-boundary-flatness"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the smooth even extension and plateau support step"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-boundary-flatness.md|A1-horizontal-bump-boundary-flatness]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: smooth even vertical profile

## Statement

There is a smooth even function `b : ℝ → [0,1]` with

```text
b(y) = 1  when |y| ≤ 2π/3,
b(y) = 0  when |y| ≥ 4π/3,
```

and with derivative supported in the two open transition intervals.

## Human proof

Start with a smooth one-sided step in the variable `s = y²`, whose plateaus
are `1` for `s ≤ (2π/3)²` and `0` for `s ≥ (4π/3)²`. Compose it with `y²`.
The composition is smooth at `y=0` because the step is constant on a
neighborhood of the origin in the `s` variable. It is even by construction,
has the stated plateaus, and the chain rule puts its derivative support in
the two transition intervals. Compact support of the derivative gives a
finite derivative bound.

## Dependencies and smaller children

- `A1-horizontal-bump-boundary-flatness` for the flat one-dimensional step;
- smooth composition with `y ↦ y²`;
- the chain rule and compact-support boundedness.

## Source correspondence

This is the vertical factor implicit in the conjugation-symmetric cutoff of
NPS Section 6.1, pp. 25–26.

## Verification

No Lean check: smooth coordinate cutoffs and derivative-support predicates
are outside the selected ENT formalization.
