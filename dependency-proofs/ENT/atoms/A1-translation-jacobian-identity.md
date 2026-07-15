---
id: "A1-translation-jacobian-identity"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-translation-coordinate-derivative"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the identity Jacobian of a complex translation"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "decomposed the Jacobian statement into its coordinate derivative child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-translation-coordinate-derivative.md|A1-translation-coordinate-derivative]]

<!-- atom-query:graph-dependencies:end -->



















































# A1 source atom: translation Jacobian

## Statement

Under `ℂ ≃ ℝ²`, the map `(x,y) ↦ (x-a,y-b)` has derivative the identity
matrix and Jacobian determinant `1`.

## Human proof

The coordinate derivatives are `∂x(x-a)=1`, `∂y(y-b)=1`, with the two
cross-derivatives zero. By `A1-translation-coordinate-derivative`, the
derivative matrix is the identity; its determinant is `1`.

## Source correspondence and verification

This is the affine-change-of-variables child of the complex translation
measure step implicit after NPS (6.5). No Lean check is appropriate without a
chosen planar Lebesgue-measure representation.
