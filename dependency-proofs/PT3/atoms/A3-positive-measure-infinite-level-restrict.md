---
id: "A3-positive-measure-infinite-level-restrict"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
source: "Mathlib MeasureTheory lintegral restriction formula"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the measurable-set restriction rewrite needed to expose the infinite level set"}]
---

# A3 source child: restriction rewrite for a level set

## Statement

For a measurable set `S` and a measurable nonnegative function `h`,

```text
∫⁻ x in S, h x ∂μ = ∫⁻ x, (S.indicator h) x ∂μ.
```

In the endpoint application, `S` is the measurable set on which `h x = ∞`.

## Recovered proof step

Use the definition of integration against `μ.restrict S`, or the matching
`lintegral_indicator` theorem, to replace a restricted lower integral by an
ordinary lower integral of the indicator. This makes the pointwise comparison
with the constant `∞` available to `lintegral_mono_ae`.

## Remaining API obligation

Select the exact pinned theorem and orientation for `lintegral_restrict` or
`lintegral_indicator`, and record the measurability hypothesis required by
that theorem. No Lean file is attached until the project’s endpoint-level set
representation is fixed.

## Status

`source-needed-for-decomposition`.
