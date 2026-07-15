---
id: "A3-positive-measure-infinite-constant-lintegral"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
source: "Mathlib MeasureTheory lower integral of a constant"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the infinite-constant lower-integral child from the positive-measure endpoint contradiction"}]
---

# A3 source child: infinite constant has infinite lower integral

## Statement

For a measure space `(α, μ)` and a measurable set `S` with `μ S ≠ 0`,

```text
∫⁻ x in S, ∞ ∂μ = ∞.
```

Equivalently, the lower integral of the constant `∞` is infinite whenever the
restricted measure is nonzero.

## Recovered proof step

Evaluate the restricted integral of the constant function using the constant
`lintegral` theorem. The result is `∞ * μ S`, which is `∞` when `μ S ≠ 0`.
This is independent of the endpoint function and is the numerical measure
lemma needed by the parent positive-measure contradiction.

## Remaining API obligation

Match the exact pinned Mathlib theorem for `lintegral_const` (and its
`∞`-valued simplification), including whether the nonzero hypothesis is stated
as `μ S ≠ 0` or through `μ.restrict S ≠ 0`. No Lean file is attached until
that restricted-measure convention is fixed.

## Status

`source-needed-for-decomposition`.
