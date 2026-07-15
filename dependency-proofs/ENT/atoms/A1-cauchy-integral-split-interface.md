---
id: "A1-cauchy-integral-split-interface"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-local-polar-reduction", "A1-cauchy-far-field-estimate", "A1-layer-source-measurability"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered the local/far-field split needed for uniform boundedness"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-local-polar-reduction.md|A1-cauchy-local-polar-reduction]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-far-field-estimate.md|A1-cauchy-far-field-estimate]]
- [[dependency-proofs/ENT/atoms/A1-layer-source-measurability.md|A1-layer-source-measurability]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: split definition of the Cauchy transform

## Statement

For each `z`, split the transition-layer integral defining `u(z)` into
`|w-z|<1` and `|w-z|≥1`. Both pieces are measurable; the first is controlled
by the local polar estimate and the second by the integrable far-field
majorant. Their sum is finite and defines the bounded Cauchy transform.

## Human proof

Intersect the measurable transition layer with the open unit disk centered at
`z` and its measurable complement. Additivity of the nonnegative integral
gives the split. Apply the local estimate to the first piece. On the second,
use `1/|z-w|≤1` and the integrable source majorant. The two bounds are uniform
in `z`, so their sum is uniform as well.

## Dependencies and smaller children

- `A1-cauchy-local-polar-reduction`;
- `A1-cauchy-far-field-estimate`;
- `A1-layer-source-measurability`;
- additivity and finiteness rules for the area integral.

## Source correspondence and verification

This expands the compressed boundedness assertion after NPS (6.5), §6.1,
p. 26. No Lean check is appropriate until the area-integral interface is
available.
