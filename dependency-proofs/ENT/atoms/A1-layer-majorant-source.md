---
id: "A1-layer-majorant-source"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-layer-cosine-decay", "A1-double-exponential-tail-integrability"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-layer-cosine-decay.md|A1-layer-cosine-decay]]
- [[dependency-proofs/ENT/atoms/A1-double-exponential-tail-integrability.md|A1-double-exponential-tail-integrability]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: decay majorant on the transition layer

## Status

`source-needed-for-decomposition`

## Statement

For `ζ = x + iy` in `Π'' \ Π'`, the NPS integrand factor obeys

```text
|exp(exp ζ)| = exp(e^x cos y),
```

and, after multiplying by a bounded `|∂̄χ|`, it has an integrable majorant in
the unbounded `x` direction and compactly bounded support in the `y` direction.

## Human proof decomposition

The vertical transition layer has `2π/3 < |y| ≤ 4π/3` (up to the boundary
pieces where the horizontal transition occurs), so `cos y ≤ −1/2` on its
unbounded portion. Hence `exp(e^x cos y) ≤ exp(−e^x/2)` there. The remaining
portion has `x` in a bounded interval and is handled by local boundedness.
The majorant must be split once more near `ζ = z`, because the Cauchy kernel
`1/|z−ζ|` is singular.

## Dependencies and smaller children

- the symmetric-cutoff atom `A1-symmetric-cutoff-source`;
- [`A1-layer-modulus-identity`](A1-layer-modulus-identity.md) for the exact
  complex-exponential modulus formula;
- [`A1-layer-cosine-decay`](A1-layer-cosine-decay.md) for the uniform
  negative-cosine bound on the vertical transition strip;
- integrability of `exp(−e^x/2)` on `[0,∞)`;
- local two-dimensional integrability of `1/|w|`.

The final two estimates are separate analytic children; the source phrase
“decays rapidly” does not by itself prove the full Cauchy integral estimate.

## Source correspondence

NPS §6.1, p. 26, immediately after (6.5); recursive audit node 2b.

## Verification

No Lean check: the complex-area integral and the required real-coordinate
measure interfaces are not yet part of the ENT formalization.
