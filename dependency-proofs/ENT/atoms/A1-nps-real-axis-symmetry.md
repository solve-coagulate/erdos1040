---
id: "A1-nps-real-axis-symmetry"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-transform-conjugation-symmetry", "A1-cutoff-product-symmetry", "A1-nps-entirety-assembly"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the conjugation-symmetry-to-real-axis clause"}]
source: "KLR paragraph immediately before equation (7); NPS §6.1 cutoff construction"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-conjugation-symmetry.md|A1-cauchy-transform-conjugation-symmetry]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-product-symmetry.md|A1-cutoff-product-symmetry]]
- [[dependency-proofs/ENT/atoms/A1-nps-entirety-assembly.md|A1-nps-entirety-assembly]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: real-axis symmetry of the separator

## Statement

For the conjugation-symmetric real-valued cutoff and the conjugation-invariant
transition layer, the Cauchy transform satisfies

```text
u(conj z) = conj(u(z)).
```

The iterated exponential and the cutoff term have the same symmetry, so the
assembled function satisfies `E(conj z) = conj(E(z))`. Hence for every real
`x`, `Im(E(x)) = 0`.

## Human proof decomposition

Conjugate the finite-area integral, substitute `ζ = conj η`, and use the
invariance of planar area measure and the symmetry of `F`. The diagonal is
irrelevant by the convention in `A1-nps-kernel-diagonal-interpretation`.
Restricting the resulting identity to `x = conj x` gives the claimed
real-axis statement.

## Remaining children

- conjugation symmetry of the source `F`, including the `∂̄` convention;
- change of variables for the planar integral;
- symmetry of `exp(exp z)` and of the assembled difference.

## Source correspondence and status

KLR states the real-axis reality as part of the separator contract. The
source dossier notes that NPS's displayed cutoff conditions do not by
themselves state conjugation symmetry, so this atom records the additional
construction choice needed for the project contract. Lean is not yet
appropriate without the planar integral interface.
