---
id: "A3-positive-measure-infinite-level-lintegral"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-positive-measure-infinite-constant-lintegral", "A3-positive-measure-infinite-level-restrict", "A3-positive-measure-infinite-level-mono-ae"]
source: "Mathlib MeasureTheory lower-integral level-set bound"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the exact positive-measure/infinite-value lower-integral obligation from the endpoint contradiction"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split out the infinite-constant restricted lower-integral lemma"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split out the measurable-level-set restriction rewrite"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split out the restricted almost-everywhere monotonicity bridge"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-positive-measure-infinite-constant-lintegral.md|A3-positive-measure-infinite-constant-lintegral]]
- [[dependency-proofs/PT3/atoms/A3-positive-measure-infinite-level-restrict.md|A3-positive-measure-infinite-level-restrict]]
- [[dependency-proofs/PT3/atoms/A3-positive-measure-infinite-level-mono-ae.md|A3-positive-measure-infinite-level-mono-ae]]

<!-- atom-query:graph-dependencies:end -->




# A3 source child: infinite value on a positive-measure set forces an infinite lower integral

## Statement

For a measurable `h : α → ℝ≥0∞`, if `h x = ∞` on a measurable set `S` with
`μ S ≠ 0`, then `∫⁻ x, h x ∂μ = ∞` (equivalently, it is not finite).

## Recovered proof

Restrict `h` to `S`. The constant lower bound `∞ ≤ h x` holds on `S`, and
the lower integral of the constant `∞` over a non-null set is `∞`. Apply
monotonicity of `lintegral` under the restriction, then use the measurable
set hypothesis to identify the restricted integral with the level-set
integral. This is the precise contradiction needed when `eRealNorm` is
infinite on an endpoint level.

## Smaller children

- the restriction formula for `lintegral` on a measurable set;
- the lower integral of an infinite constant on a non-null set;
- the almost-everywhere monotonicity theorem for `lintegral`.

## Status and Lean boundary

`source-needed-for-decomposition`: the exact Mathlib theorem and the project’s
measurability representation for the endpoint level are not yet fixed.

## Source correspondence

This is the measure-theoretic core of
`A3-addition-endpoint-integral-contradiction`.
@@
- the lower integral of an infinite constant on a non-null set;
- the almost-everywhere monotonicity theorem for `lintegral`.
+ the lower integral of an infinite constant on a non-null set;
+ [A3-positive-measure-infinite-constant-lintegral](A3-positive-measure-infinite-constant-lintegral.md);
+ the almost-everywhere monotonicity theorem for `lintegral`.
