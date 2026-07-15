---
id: "A1-cauchy-transform-bounded-source"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-majorant-source", "A1-cauchy-near-diagonal-estimate", "A1-cauchy-far-field-estimate"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-majorant-source.md|A1-layer-majorant-source]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-near-diagonal-estimate.md|A1-cauchy-near-diagonal-estimate]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-far-field-estimate.md|A1-cauchy-far-field-estimate]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: uniform boundedness of the Cauchy transform

## Status

`source-needed-for-decomposition`

## Statement

For the NPS layer integral

```text
u(z) = (1/π) ∬ exp(exp ζ) ∂̄χ(ζ)/(z−ζ) dA(ζ),
```

there is a finite constant `C` with `|u(z)| ≤ C` for every `z ∈ ℂ`.

## Human proof decomposition

Use the layer majorant and split the integral into `|ζ−z| < 1` and
`|ζ−z| ≥ 1`. The far part is bounded by the integral of the majorant. For
the near part, the transition layer has uniformly bounded vertical width and
the radial integral of `1/r` over a unit disk is finite; where the layer is
unbounded in `x`, the exponential decay majorant controls the translated
nearby pieces. Taking the maximum of the finitely many compact-boundary
cases gives a uniform constant.

## Dependencies and smaller children

- `A1-layer-majorant-source`;
- uniform local integrability of the planar kernel `1/|w|`;
- a bounded-overlap cover of the transition layer near its finite corners;
- an integrable tail majorant independent of `z`.

The last two items are the substantive missing estimates; they prevent this
atom from being treated as an immediate consequence of pointwise decay.

## Source correspondence

NPS §6.1, p. 26, the assertion that boundedness of `u` “readily follows”;
recursive audit node 2d.

## Verification

No Lean check: the required planar measure and uniform-translation estimates
are not yet formalized in ENT.
