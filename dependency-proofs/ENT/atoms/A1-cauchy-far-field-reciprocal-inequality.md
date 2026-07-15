---
id: "A1-cauchy-far-field-reciprocal-inequality"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-reciprocal-far-field"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the pointwise reciprocal bound used in the far-field split"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-reciprocal-far-field.md|A1-cauchy-reciprocal-far-field]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: far-field reciprocal bound

## Statement

For `z,w∈ℂ`, if `|z-w|≥1`, then `1/|z-w|≤1`.
Consequently, for any nonnegative measurable majorant `M`,

`∫_{|z-w|≥1} M(w)/|z-w| dA(w) ≤ ∫ M(w) dA(w)`.

## Human proof

The reciprocal inequality is immediate from positivity and inversion of the
order relation `1≤|z-w|`. Multiply by `M(w)≥0` and integrate over the far
region. This is the only kernel estimate needed after the total layer mass
has been established.

## Dependencies and smaller children

- `A1-cauchy-reciprocal-far-field` for the geometric far-region predicate;
- monotonicity of multiplication and planar integration for nonnegative
  functions.

## Source correspondence and verification

This is the elementary inequality suppressed in the far-field half of the
boundedness claim following NPS (6.5), Section 6.1, p. 26. No Lean check is
appropriate before the planar measure interface is fixed.
