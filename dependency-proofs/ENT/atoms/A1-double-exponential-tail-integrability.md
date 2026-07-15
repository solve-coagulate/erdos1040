---
id: "A1-double-exponential-tail-integrability"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-cosine-decay", "A1-double-exponential-tail-comparison", "A1-layer-tail-change-variable", "A1-tail-substitution-image", "A1-double-exponential-tail-measurable"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "split the transformed-tail comparison into a smaller source child"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the explicit change-of-variable child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-cosine-decay.md|A1-layer-cosine-decay]]
- [[dependency-proofs/ENT/atoms/A1-double-exponential-tail-comparison.md|A1-double-exponential-tail-comparison]]
- [[dependency-proofs/ENT/atoms/A1-layer-tail-change-variable.md|A1-layer-tail-change-variable]]
- [[dependency-proofs/ENT/atoms/A1-tail-substitution-image.md|A1-tail-substitution-image]]
- [[dependency-proofs/ENT/atoms/A1-double-exponential-tail-measurable.md|A1-double-exponential-tail-measurable]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: integrability of the double-exponential tail

## Status

`source-needed-for-decomposition`

## Statement

The function

```text
x ↦ exp(-exp(x)/2)
```

is integrable on `[0,∞)` with respect to one-dimensional Lebesgue measure.

## Human proof

Use the substitution `t = exp(x)/2`, so `dx = dt/t` and the image of
`[0,∞)` is `[1/2,∞)`. The integral becomes

```text
∫_{1/2}^∞ exp(-t) / t dt.
```

Since `t ≥ 1/2`, `exp(-t)/t ≤ 2 exp(-t)`, and the latter has finite integral
`2 exp(-1/2)`. The integrand is measurable and nonnegative, so comparison
gives the claim.

## Dependencies and smaller children

- the one-dimensional change-of-variables theorem for `t = exp(x)/2`;
- measurability and nonnegativity of the exponential;
- integrability of `exp(-t)` on a half-line;
- [`A1-double-exponential-tail-comparison`](A1-double-exponential-tail-comparison.md)
  for the pointwise post-substitution bound;
- the comparison theorem for nonnegative integrals.

This is independent of the Cauchy singularity and of the two-dimensional
transition-layer geometry.

## Source correspondence

This is the one-dimensional tail estimate needed after the cosine bound in
the decay argument following NPS (6.5), §6.1, p. 26.

## Verification

No Lean check is appropriate yet: the current ENT staging package has not
selected a one-dimensional measure/integral interface for the NPS layer.
