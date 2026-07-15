---
id: "A1-far-field-kernel-domination"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-reciprocal-far-field"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the reciprocal comparison as a standalone source child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-reciprocal-far-field.md|A1-cauchy-reciprocal-far-field]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: far-field kernel domination

## Status

`source-needed-for-decomposition`

## Statement

For every `z, ζ ∈ ℂ`,

```text
|z - ζ| ≥ 1  ⟹  1 / |z - ζ| ≤ 1.
```

Consequently, if the layer majorant `M` has finite planar mass, then

```text
∫_{|ζ-z|≥1} M(ζ) / |z-ζ| dA(ζ)
  ≤ ∫ M(ζ) dA(ζ),
```

uniformly in `z`.

## Human proof

The scalar inequality is immediate by taking reciprocals of the positive
inequality `1 ≤ |z-ζ|`. Multiply by the nonnegative measurable majorant `M`
and integrate over the far region. Restricting an integral of a nonnegative
function to a measurable subset can only decrease it. The right side is the
total layer mass, whose two pieces are handled by
`A1-horizontal-transition-finite-mass` and
`A1-finite-width-tail-lift`.

## Dependencies and smaller children

- `A1-cauchy-reciprocal-far-field`;
- measurability and nonnegativity of `M`;
- finite total layer mass from the two transition-piece atoms.

The estimate removes the evaluation center from the far-field bound; it does
not prove the near-diagonal estimate or the `∂̄` identity.

## Source correspondence

This is the far-field half of the “boundedness readily follows” assertion
following NPS (6.5), §6.1, p. 26.

## Verification

No Lean check is appropriate yet: the ENT staging package has no planar
Lebesgue integral for the NPS layer majorant.
