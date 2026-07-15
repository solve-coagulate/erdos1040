---
id: "A1-cauchy-kernel-polar-integral"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-near-diagonal-polar-integrability"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered the translated polar-coordinate calculation behind the near-diagonal bound"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-polar-integrability.md|A1-cauchy-near-diagonal-polar-integrability]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: translated polar integral for the Cauchy kernel

## Statement

For every `z ∈ ℂ`, with planar area measure,

```text
∫_{|w-z|<1} 1/|w-z| dA(w) = 2π.
```

Consequently, for any measurable majorant bounded by `M₀` on the unit disk,
the normalized kernel integral is at most `2 M₀` after multiplication by
the factor `1/π`.

## Human proof

Translate `v = w-z`; translation invariance reduces the integral to the unit
disk about the origin. In polar coordinates `v = r exp(iθ)`, the integrand
is `1/r` and the Jacobian is `r`, so

```text
∫₀^{2π} ∫₀¹ (1/r) r dr dθ = 2π.
```

Intersecting the disk with the transition layer only decreases the integral.
The singleton at `r=0` has zero area and does not affect the value.

## Dependencies and smaller children

- translation invariance of planar Lebesgue measure;
- polar-coordinate integration on the unit disk;
- measurability away from the singleton singularity;
- null area of a singleton.

## Source correspondence

This is the local-integrability substep suppressed in the boundedness sentence
following NPS (6.5), Section 6.1, p. 26.

## Verification

No Lean check: the ENT formalization does not yet package planar area measure
in polar coordinates or the translated singular-kernel integral.
