---
id: "A1-translation-coordinate-derivative"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the coordinate derivative of planar translation"}]
---

# A1 source atom: translation coordinate derivative

## Statement

For fixed real `a,b`, the map `(x,y) ↦ (x-a,y-b)` has coordinate derivative
matrix `[[1,0],[0,1]]`.

## Human proof

Differentiate each affine coordinate: the two same-coordinate derivatives are
one and the cross-coordinate derivatives are zero. Thus the Fréchet
derivative is the identity linear map.

## Dependencies and source correspondence

This is the differential child of `A1-translation-jacobian-identity`; the
determinant computation is the remaining child. It is the affine change of
variables step implicit after NPS (6.5).

No Lean check is appropriate without a chosen `ℂ ≃ ℝ²` measure interface.
