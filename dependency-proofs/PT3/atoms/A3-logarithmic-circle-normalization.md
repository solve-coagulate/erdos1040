---
id: "A3-logarithmic-circle-normalization"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-logarithmic-circle-pole-null"]
source: "Ransford §§2.5–2.6; dependency-proofs/PT3/atoms/A3-logarithmic-circle-jensen.md"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the translation-and-rotation reduction from a general logarithmic circle mean to the real nonnegative pole case"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the exceptional-pole nullity needed for the a.e. ordinary-log reduction"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-pole-null.md|A3-logarithmic-circle-pole-null]]

<!-- atom-query:graph-dependencies:end -->






























































<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-pole-null.md|A3-logarithmic-circle-pole-null]]

<!-- atom-query:graph-dependencies:end -->

# A3 child: normalize the logarithmic circle mean

## Statement

For `a c : ℂ` and `R > 0`, the normalized circle integral of
`z ↦ logNormE a z` over the circle centered at `c` with radius `R` is unchanged
after translating by `c` and rotating by a unit complex number sending
`a-c` to `‖a-c‖`. Thus the analytic calculation reduces to

```text
(2π)⁻¹ ∫₀²π log ‖R exp(i θ) - d‖ dθ,
```

with `d = ‖a-c‖ ≥ 0`.

## Recovered proof step

Write `a-c = d ξ` when `d ≠ 0`, with `‖ξ‖ = 1`; multiplication by `ξ⁻¹`
preserves the norm and carries the circle parametrization to the one with
real pole `d`. Translation carries `c + R exp(iθ)` to `R exp(iθ)`. In the
case `d = 0`, no rotation is needed. In each case the exceptional pole is at
most one angular parameter, so the `-∞` branch of `logNormE` agrees a.e. with
the ordinary logarithm integrand used in the calculation.

## Smaller children

- norm preservation under multiplication by a unit complex number;
- the translated circle parametrization and normalized-measure invariance;
- uniqueness (up to null parameters) of the circle pole; see
  [the pole-null child](A3-logarithmic-circle-pole-null.md);
- the `d = 0` case.

## Dependencies

- `A3-logarithmic-witness-endpoints`;
- the cited logarithmic circle-mean calculation.

## Status history

- 2026-07-15: `source-needed-for-decomposition` — recovered the
  translation-and-rotation reduction.

## Source correspondence

Ransford §§2.5–2.6, as decomposed by the parent Jensen circle-mean atom.

## Status

`source-needed-for-decomposition`: the exact circle-measure API and source
normalization have not yet been matched to the Lean definition.
