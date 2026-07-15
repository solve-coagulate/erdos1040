---
id: "A1-layer-integrability-split"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-horizontal-transition-mass-with-cutoff", "A1-vertical-tail-product-integral"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "refined into cutoff-weighted horizontal and vertical product-integral children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-horizontal-transition-mass-with-cutoff.md|A1-horizontal-transition-mass-with-cutoff]]
- [[dependency-proofs/ENT/atoms/A1-vertical-tail-product-integral.md|A1-vertical-tail-product-integral]]

<!-- atom-query:graph-dependencies:end -->




























































# A1 source atom: integrable layer majorant split

## Status

`source-needed-for-decomposition`

## Statement

For the cutoff derivative bound (B=\|\bar\partial\chi\|_\infty), the
majorant

```text
M(x,y) = B exp(e^x cos y) 1_{Π'' \ Π'}(x+iy)
```

is area-integrable, with its integral reduced to a bounded horizontal piece
plus an exponentially decaying vertical tail.

## Human proof decomposition

The horizontal transition has (-1<x\le0) and bounded (y)-width, so its
contribution is bounded by (B e^{e^0}) times finite rectangle area. On the
vertical transition, (|y|\in[2\pi/3,4\pi/3]), hence
`cos y ≤ -1/2`. Therefore

```text
exp(e^x cos y) ≤ exp(-e^x/2).
```

The (y)-width is finite, and

```text
∫_0^∞ exp(-e^x/2) dx
  = 2 ∫_{1/2}^∞ exp(-t) / t dt < ∞
```

after (t=e^x/2). The negative-(x) part is already bounded and finite.

## Dependencies and smaller children

- `A1-horizontal-transition-finite-mass`;
- `A1-finite-width-tail-lift`;
- `A1-layer-cosine-interval-bound`;
- `A1-double-exponential-tail-integrability`;
- Tonelli/Fubini and finite-width estimates.

## Source correspondence and verification

This expands the decay sentence following NPS (6.5), §6.1, p. 26. No Lean
check is appropriate until a planar area-measure and transition-set API is
selected.
