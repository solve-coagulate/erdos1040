---
id: "A1-nps-entirety-assembly"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-transform-dbar-source", "A1-cutoff-dbar-product-calculation"]
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the source-to-entirety assembly after the distributional identity"}]
source: "NPS §6.1, p. 26, sentence after (6.5)"
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-dbar-source.md|A1-cauchy-transform-dbar-source]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-dbar-product-calculation.md|A1-cutoff-dbar-product-calculation]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: assembly of the entire function

## Statement

With `F = exp(exp ·) ∂̄χ`, `u` as in
`A1-nps-cauchy-formula-domain`, and

```text
E = χ exp(exp ·) − u,
```

the product rule gives

```text
∂̄(χ exp(exp ·)) = F,
```

because `exp(exp ·)` is entire. Combining this with `∂̄u = F` yields
`∂̄E = 0` distributionally. The required Weyl/Morera regularity theorem then
promotes `E` to an entire function.

## Dependencies and smaller children

- the cutoff product calculation and its regularity hypotheses;
- the normalized Cauchy-transform identity;
- a precise distributional Weyl lemma (or an equivalent Morera theorem) for
  a locally integrable complex function with vanishing `∂̄`;
- local integrability of `u` and the product.

The cancellation `F-F=0` is elementary once the two source identities have
the same normalization; the analytic regularity implication is the remaining
external child.

## Source correspondence and status

This expands the NPS assertion that the displayed construction is entire. It
is not a Lean theorem in the current project because distributional `∂̄` and
Weyl regularity have not been selected as formal interfaces.
