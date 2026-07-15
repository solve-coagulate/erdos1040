---
id: "A1-cauchy-boundary-circle-sign"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-inner-boundary-orientation", "A1-cauchy-inner-circle-cancellation"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "recovered inner-boundary sign calculation"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "split induced clockwise orientation into a smaller source child"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "split reciprocal-kernel cancellation into a smaller source child"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-inner-boundary-orientation.md|A1-cauchy-inner-boundary-orientation]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-inner-circle-cancellation.md|A1-cauchy-inner-circle-cancellation]]

<!-- atom-query:graph-dependencies:end -->





























































# A1 source atom: Cauchy boundary sign



## Status

`source-needed-for-decomposition`

## Statement

With the convention `K(w)=1/(π(z-w))` and positively oriented circles, the
punctured-disk boundary term in the normalized Cauchy fundamental-solution
calculation converges to `-φ(z)` as the inner radius tends to zero:
\[
\lim_{\varepsilon\downarrow0}
\int_{|w-z|=\varepsilon}K(w)\,\partialbar\text{-boundary form of }φ
=-φ(z).
\]
Thus the distributional identity has the sign used by the NPS transform.

## Human proof

Parameterize the positively oriented inner boundary of the punctured domain
with the induced clockwise orientation. Substitute `w=z+εe^{it}` and expand
`φ(w)=φ(z)+o(1)` uniformly in `t`. The kernel contributes the reciprocal
factor `1/(πεe^{it})`; the differential contributes `iεe^{it}dt` with the
inner-boundary orientation, producing the constant term `-φ(z)` after the
normalization. The remainder tends to zero uniformly.

## Dependencies and smaller children

- [`A1-cauchy-inner-boundary-orientation`](A1-cauchy-inner-boundary-orientation.md)
  for the induced clockwise orientation;
- [`A1-cauchy-inner-circle-cancellation`](A1-cauchy-inner-circle-cancellation.md)
  for the reciprocal-kernel cancellation;
- continuity of `φ` at `z`;
- the normalization `1/π`.

## Source correspondence

This recovers the sign hidden in the compressed `∂bar` assertion following
NPS (6.5), Section 6.1, p. 26.

## Verification

No Lean check: planar distributions, area forms, and punctured-domain
integration are not part of the current ENT package.
