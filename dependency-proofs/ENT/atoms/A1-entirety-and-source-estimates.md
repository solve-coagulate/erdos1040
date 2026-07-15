---
id: "A1-entirety-and-source-estimates"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-symmetric-cutoff-source", "A1-cauchy-transform-dbar-source", "A1-cauchy-transform-bounded-source"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-symmetric-cutoff-source.md|A1-symmetric-cutoff-source]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-dbar-source.md|A1-cauchy-transform-dbar-source]]
- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-bounded-source.md|A1-cauchy-transform-bounded-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: assembly of entirety and NPS estimates

## Status

`source-needed-for-decomposition`

## Statement

Once the symmetric cutoff, Cauchy-transform identity, and boundedness atoms
are available, define

```text
E(z) = χ(z) exp(exp z) − u(z).
```

Then `E` is entire, is bounded outside `Π₊ = {x>0, |y|≤π/2}`, and satisfies
`|E(z) − exp(exp z)| ≤ C` on `Π₊` for a finite constant `C`.

## Human proof decomposition

The product rule gives `∂̄(χ exp(exp z)) = exp(exp z)∂̄χ`, which cancels
`∂̄u`. Weyl/Morera regularity upgrades the resulting distributional
holomorphicity to entirety. Outside `Π''`, `χ=0`, so the bounded-transform
atom gives the exterior estimate. On `Π'`, `χ=1`, so `E−exp(exp z) = −u`;
the compact transition region is absorbed into the same finite bound.

## Dependencies and smaller children

- `A1-symmetric-cutoff-source`;
- `A1-cauchy-transform-dbar-source`;
- `A1-cauchy-transform-bounded-source`;
- a distributional Weyl/Morera regularity theorem;
- the inclusion and boundary convention recorded in `A1-strip-region-inclusion`.

This node does not yet establish KLR’s real-axis symmetry or the ratio
asymptotic; those remain separate A1 leaves after the source estimates.

## Source correspondence

NPS (6.3)–(6.5), pp. 25–26; recursive audit nodes 2–4.

## Verification

No Lean check: the required distributional holomorphic-regularity and source
construction interfaces are not yet present.
