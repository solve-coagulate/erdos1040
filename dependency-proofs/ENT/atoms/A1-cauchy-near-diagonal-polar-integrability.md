---
id: "A1-cauchy-near-diagonal-polar-integrability"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-layer-restriction", "A1-cauchy-kernel-measurable-off-diagonal"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the polar-coordinate calculation into a standalone source atom"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recorded the measurability and singleton-singularity prerequisite"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated restriction monotonicity as the final near-diagonal comparison child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-layer-restriction.md|A1-cauchy-layer-restriction]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-kernel-measurable-off-diagonal.md|A1-cauchy-kernel-measurable-off-diagonal]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: local integrability of the Cauchy singularity

## Status

`source-needed-for-decomposition`

## Statement

For every (z\in\mathbb C), the unit-disk kernel is locally integrable:

```text
∫_{|w-z|<1} 1/|w-z| dA(w) = 2π.
```

Consequently, if (M\le M_0) on the layer, then the near-diagonal part of
the NPS Cauchy transform is bounded by `2 M_0` after its `1/π`
normalization.

## Human proof decomposition

Translate (z) to the origin and use polar coordinates. The Jacobian gives

```text
∫_0^{2π}∫_0^1 (1/r) r dr dθ = 2π.
```

Intersecting the disk with the layer can only decrease this integral. The
bound is uniform in (z), including points on the transition boundary.

## Dependencies and smaller children

- `A1-cauchy-unit-disk-polar-evaluation`;
- `A1-cauchy-kernel-measurable-off-diagonal`;
- `A1-cauchy-layer-restriction`;
- the local boundedness part of `A1-layer-integrability-split`.

## Source correspondence and verification

This is the missing near-diagonal substep in the boundedness assertion after
NPS (6.5). No Lean check is appropriate: the current ENT package has no
planar area integral or polar-coordinate theorem for this construction.
