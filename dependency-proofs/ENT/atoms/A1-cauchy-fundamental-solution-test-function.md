---
id: "A1-cauchy-fundamental-solution-test-function"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-boundary-circle-sign"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}, {"status": "source-needed-for-decomposition", "observed": "2026-07-15", "observation": "isolated the inner-boundary sign calculation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-boundary-circle-sign.md|A1-cauchy-boundary-circle-sign]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: test-function form of the Cauchy fundamental solution

## Status

`source-needed-for-decomposition`

## Statement

For every compactly supported smooth test function `φ` on `ℂ`, the normalized
kernel `K(w)=1/(π w)` satisfies

```text
∫ K(z-w) ∂̄φ(w) dA(w) = -φ(z)
```

in the distributional convention used by NPS. Equivalently,
`∂̄K = δ₀`, with the sign fixed by the chosen convolution convention.

## Human proof decomposition

First remove a disk of radius `ε` around `z`, integrate by parts on the
punctured support of `φ`, and use `∂̄(1/(π(z-w)))=0` away from `w=z`.
The boundary integral on the small circle converges to `-φ(z)`; the outer
boundary vanishes because `φ` is compactly supported. Then pass to the limit
using the local integrability of `1/|w|`.

## Dependencies and smaller children

- orientation and sign convention for `dA` and `∂̄`;
- the punctured-domain integration-by-parts formula;
- `A1-cauchy-boundary-circle-sign`;
- local integrability of `1/|w|` in the plane.

## Source correspondence

This is the compressed fundamental-solution step behind NPS §6.1, p. 26,
where the transform in (6.5) is asserted to satisfy
`∂̄u = exp(exp z) ∂̄χ`.

## Verification

No Lean check: the ENT package has no planar distribution, area-form,
punctured-domain integration, or `∂̄` interface. The sign convention must be
fixed before a formal source import or proof is attempted.

## Batch observation (2026-07-15)

The inner-boundary computation and its sign were recovered as the smaller
source atom [`A1-cauchy-boundary-circle-sign`](A1-cauchy-boundary-circle-sign.md).
