---
id: "A1-cauchy-transform-conjugation-symmetry"
package: "ENT"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A1-cauchy-transform-bounded-source", "A1-cutoff-product-symmetry"]
history: [{"status": "source-needed-for-decomposition", "observed": "2026-07-15"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/ENT/atoms/A1-cauchy-transform-bounded-source.md|A1-cauchy-transform-bounded-source]]
- [[dependency-proofs/ENT/atoms/A1-cutoff-product-symmetry.md|A1-cutoff-product-symmetry]]

<!-- atom-query:graph-dependencies:end -->






























































# A1 source atom: conjugation symmetry of the Cauchy transform

## Status

`source-needed-for-decomposition`

## Statement

If the cutoff is real-valued and satisfies `χ(conj ζ)=χ(ζ)`, then the NPS
transform and assembled function satisfy

```text
u(conj z) = conj (u(z)),
E(conj z) = conj (E(z)).
```

Consequently `Im(E(x))=0` for every real `x`.

## Human proof decomposition

Conjugate the integral defining `u`, substitute `ζ ↦ conj ζ`, and use
invariance of planar area under reflection. The cutoff derivative obeys the
corresponding conjugation rule because `χ` is real and symmetric; the kernel
transforms by
`conj(1/(z-ζ)) = 1/(conj z-conj ζ)`. The double exponential has the same
conjugation symmetry. Apply these identities to
`E=χ exp(exp z)-u`, then specialize `z=conj z=x`.

## Dependencies and smaller children

- `A1-symmetric-cutoff-source`;
- conjugation rules for `∂̄χ` and the double exponential;
- reflection invariance of planar area measure;
- an a.e. change-of-variables theorem for `ζ ↦ conj ζ`;
- the already decomposed Cauchy-transform definition.

## Source correspondence

This recovers the real-axis clause stated by KLR immediately before (7) from
the symmetric version of the NPS construction in §6.1.

## Verification

No Lean check: the current ENT package has neither the planar integral/change
of variables API nor a formal `∂̄` cutoff. This is a source decomposition
artifact, not a claim that the existing `ENTSource` record proves symmetry.
