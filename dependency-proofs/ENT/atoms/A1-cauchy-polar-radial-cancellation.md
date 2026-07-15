---
id: "A1-cauchy-polar-radial-cancellation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-polar-jacobian-cancellation"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the radial cancellation integrand in the unit-disk polar computation"}]
source: "NPS Section 6.1, p. 26, local Cauchy-kernel polar estimate"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-polar-jacobian-cancellation.md|A1-cauchy-polar-jacobian-cancellation]]

<!-- atom-query:graph-dependencies:end -->


















































# A1 source atom: radial cancellation

## Statement

Under the polar map `w = z + r exp(iθ)` with `0 < r < 1`, the Cauchy
singularity contributes `1/r` and the planar Jacobian contributes `r`.
Their product is `1`, so the radial-angular integral reduces to
`∫₀^{2π}∫₀¹ 1 dr dθ = 2π`.

## Human proof

Translation does not change the difference `w-z`; polar coordinates give
`|w-z|=r` and Jacobian `r`. Cancellation is pointwise for `r>0`; the center
`r=0` is a singleton and does not affect area integration. Integrating the
constant one over the unit radial interval and the angular interval yields
`2π`.

## Verification

This is a source decomposition of the unit-disk kernel estimate. No Lean
file is recorded because the selected package lacks the planar polar
coordinate and area-measure interface.
