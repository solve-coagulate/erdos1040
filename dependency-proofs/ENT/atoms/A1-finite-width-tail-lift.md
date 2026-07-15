---
id: "A1-finite-width-tail-lift"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-vertical-tail-product-integral"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "refined into an explicit Tonelli/product-integral child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-vertical-tail-product-integral.md|A1-vertical-tail-product-integral]]

<!-- atom-query:graph-dependencies:end -->




























































# A1 source atom: finite-width lift of the vertical tail

## Status

`source-needed-for-decomposition`

## Statement

Let `I` be a bounded real interval of finite length. If

```text
g(x) = exp(-exp(x)/2)
```

is integrated over `x ≥ 0`, then the product majorant on the strip
`[0,∞) × I` has finite area integral:

```text
∫_{0}^{∞} ∫_{I} g(x) dy dx
  = length(I) * ∫_{0}^{∞} g(x) dx < ∞.
```

## Human proof

The integrand is nonnegative and depends only on `x`. Apply Tonelli to
separate the product measure. The inner integral is `length(I) g(x)`;
`length(I)` is finite because `I` is bounded. The remaining integral is finite
by `A1-double-exponential-tail-integrability`.

## Dependencies and smaller children

- `A1-double-exponential-tail-integrability`;
- Tonelli's theorem for a nonnegative measurable product integrand;
- the product-measure formula for a constant function on a finite interval;
- finite length of the vertical transition interval.

The statement deliberately does not include the Cauchy denominator. That
singular factor belongs to the separate near-diagonal and far-field atoms.

## Source correspondence

This is the finite-vertical-width part of the “decays rapidly” estimate after
NPS (6.5), §6.1, p. 26.

## Verification

No Lean check is appropriate yet: the ENT package has no selected planar
product-measure representation for the transition layer.
