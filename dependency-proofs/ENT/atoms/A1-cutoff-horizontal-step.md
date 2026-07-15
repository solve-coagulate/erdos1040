---
id: "A1-cutoff-horizontal-step"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-bump-source"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered normalized bump construction as a smaller source atom"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-bump-source.md|A1-horizontal-bump-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: horizontal smooth step

## Status

`source-needed-for-decomposition`

## Statement

There is a smooth function `a : ℝ → [0,1]` such that

\[
a(x)=0\quad(x\le -1),\qquad a(x)=1\quad(x\ge 0),
\]

and `a'` is bounded and supported in `(-1,0)`.

## Human proof

Choose a nonnegative `C∞` bump supported in `(-1,0)` with positive integral,
normalize it to have integral one, and define `a` by its integral from `-1`
to `x`, with constant extensions outside the interval. The plateau values,
smooth matching at both endpoints, and the derivative support follow from the
bump's flatness at the boundary. The range is `[0,1]` because the bump is
nonnegative and has total integral one.

## Dependencies and smaller children

- `A1-horizontal-bump-source`;
- one-dimensional integration and the fundamental theorem of calculus.

## Source correspondence

This is the horizontal component of the cutoff used in NPS §6.1, pp. 25–26,
where the source requires plateaus at `x=-1` and `x=0`.

## Verification

No Lean check: the ENT package has no selected smooth-function-on-`ℝ`
cutoff interface, derivative-support predicate, or integration contract for
this source construction.

## Batch observation (2026-07-15)

The bump existence and normalization were recovered as the smaller atom
[`A1-horizontal-bump-source`](A1-horizontal-bump-source.md).
