---
id: "A3-local-positive-point-bound"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
source: "Ransford §§2.5–2.6; PT3SubharmonicCore.SubharmonicOn"
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3LocalPositivePointBound.lean"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the pointwise finite upper-bound extraction used before compact USC control"}, {"status": "proven", "date": "2026-07-15", "observation": "proved the EReal upper bound using EReal.le_coe_toReal and checked it with the canonical narrow wrapper"}]
---
# A3 child: pointwise finite upper bound from no `+∞`

## Statement

For `x : EReal`, if `x ≠ ⊤`, then there is `m : ℝ` with
`x ≤ (m : EReal)`.

## Recovered proof step

The extended-real order has `⊤` as its only value above every real. Thus a
value different from `⊤` admits a finite real upper bound (including when the
value is `⊥`). In Lean, the canonical choice is `x.toReal`, and
`EReal.le_coe_toReal hx` supplies the bound. Apply this pointwise to the
`SubharmonicOn.noTop` hypothesis before invoking upper semicontinuity and
compactness.

## Smaller children

- translation of `u z ≠ ⊤` into the bound required by the USC neighborhood
  formulation.

## Source correspondence

This is the pointwise order step used in the compact upper-semicontinuity
argument from Ransford §§2.5–2.6.

## Dependencies

- `SubharmonicOn.noTop`;
- the `EReal` order/coe API.

## Lean verification

The standalone theorem is in
`formalization/Formalization/EHP/Dependencies/PT3A3LocalPositivePointBound.lean`.
Verified with:

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3LocalPositivePointBound.lean`

## Status

`proven`.
