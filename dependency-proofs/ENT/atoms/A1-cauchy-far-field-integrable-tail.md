---
id: "A1-cauchy-far-field-integrable-tail"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-double-exponential-tail-integrability", "A1-cauchy-far-field-total-mass-reduction"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-double-exponential-tail-integrability.md|A1-double-exponential-tail-integrability]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-far-field-total-mass-reduction.md|A1-cauchy-far-field-total-mass-reduction]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: far-field tail after removing the singularity

## Status

`source-needed-for-decomposition`

## Statement

For the NPS layer majorant (M),

```text
∫_{|w-z|≥1} M(w)/|z-w| dA(w)
```

is bounded uniformly in (z).

## Human proof decomposition

On the far region, `1/|z-w| ≤ 1`, so it suffices to bound the total mass of
`M`. Split the layer into the bounded horizontal transition and the two
vertical tails. The first has finite rectangle area. On each tail use
`cos(Im w) ≤ -1/2` and the one-dimensional integrability from
`A1-layer-integrability-split`; multiply by the finite vertical width.

## Dependencies and smaller children

- `A1-layer-integrability-split`;
- `A1-far-field-kernel-domination`;
- the inequality `1/|z-w| ≤ 1` on the far region;
- Tonelli/Fubini and finite-width estimates.

## Source correspondence and verification

This is the far-field half of the statement that the transform `u` in NPS
(6.5) is bounded, §6.1, p. 26. No Lean check is appropriate before the
two-dimensional measure interface is fixed.
