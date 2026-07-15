---
id: "A1-cauchy-polar-jacobian-cancellation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: []
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the radial cancellation in the unit-disk Cauchy-kernel integral"}]
---
# A1 source atom: polar cancellation for the Cauchy kernel

## Statement

Under `w=r exp(iθ)` on the unit disk, `(1/|w|) dA(w) = dr dθ` away from
the origin, so the integral is `2π`.

## Human proof

The polar Jacobian is `r` and `|r exp(iθ)|=r` for `r>0`; cancellation leaves
constant density one. Integrating over `0≤r<1, 0≤θ<2π` gives `2π`. The
origin is handled separately as a null singleton.

## Dependencies and smaller children

- the polar-coordinate formula for planar Lebesgue measure;
- nullity of the origin;
- measurability of the punctured radial kernel.

## Source correspondence and verification

This is the calculation behind the local Cauchy-kernel estimate after NPS
(6.5). It remains a source atom because ENT has no planar measure API.
