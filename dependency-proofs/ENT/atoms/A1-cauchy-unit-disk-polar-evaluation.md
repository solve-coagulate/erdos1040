---
id: "A1-cauchy-unit-disk-polar-evaluation"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-disk-translation-invariance", "A1-cauchy-polar-jacobian-cancellation", "A1-cauchy-singleton-null", "A1-cauchy-polar-radial-cancellation"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the polar-coordinate evaluation of the translated unit-disk Cauchy kernel"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "made the affine translation step an explicit dependency"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the Jacobian cancellation and diagonal-null conventions into children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-disk-translation-invariance.md|A1-cauchy-disk-translation-invariance]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-polar-jacobian-cancellation.md|A1-cauchy-polar-jacobian-cancellation]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-singleton-null.md|A1-cauchy-singleton-null]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-polar-radial-cancellation.md|A1-cauchy-polar-radial-cancellation]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: unit-disk Cauchy kernel polar evaluation

## Statement

For every `z ∈ ℂ`, translation of planar area measure gives

```text
∫_{|w-z|<1} 1 / |w-z| dA(w) = 2π.
```

## Human proof

Set `w=z+r exp(iθ)` with `0≤r<1` and `0≤θ<2π`. The Jacobian is `r`, while
`|w-z|=r`; hence the integrand times the Jacobian is one. Integrating first
in `r` and then in `θ` gives `1·2π=2π`. The value at `r=0` is irrelevant to
the area integral and may be assigned arbitrarily.

## Dependencies and smaller children

- the polar-coordinate theorem for the unit disk;
- measurability of the radial kernel away from its singleton singularity;
- nullity of the singleton `{z}` for planar area measure.

## Source correspondence and verification

This recovers the polar step compressed in the boundedness assertion after
NPS (6.5), §6.1, p. 26. No Lean check is appropriate: the selected ENT
formalization has no planar area-measure or polar-coordinate interface.
