---
id: "A3-positive-measure-infinite-level-mono-ae"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-positive-measure-infinite-level-restrict"]
source: "Mathlib MeasureTheory lintegral_mono_ae"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the almost-everywhere monotonicity bridge from an infinite level set to its restricted integral"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-positive-measure-infinite-level-restrict.md|A3-positive-measure-infinite-level-restrict]]

<!-- atom-query:graph-dependencies:end -->




# A3 source child: lower-integral monotonicity on an endpoint level

## Statement

Let `h : α → ℝ≥0∞` be measurable and let measurable `S` satisfy
`h x = ∞` for almost every `x ∈ S`. Then

```text
∫⁻ x in S, ∞ ∂μ ≤ ∫⁻ x in S, h x ∂μ.
```

## Recovered proof step

After rewriting both integrals on `S` using the restriction child, the
pointwise equality on `S` gives the required almost-everywhere inequality.
Apply `lintegral_mono_ae`. The left side is the infinite-constant integral,
which becomes infinite when `μ S ≠ 0`; this is the final measure-theoretic
bridge before the contradiction.

## Remaining API obligation

Fix whether the project expresses the restricted pointwise hypothesis with
`ae (μ.restrict S)` or with an indicator equality under `μ`. Then instantiate
the pinned `lintegral_mono_ae` theorem and combine it with the preceding two
children.

## Source correspondence

`Mathlib.MeasureTheory.lintegral_mono_ae` is the exact monotonicity theorem,
and this atom is the last bridge after
[`A3-positive-measure-infinite-level-restrict.md`](A3-positive-measure-infinite-level-restrict.md)
has rewritten the restriction. The source citation is the monotonicity step
used by the infinite-level contradiction.

## Status

`source-needed-for-decomposition`.
