---
id: "A3-logarithmic-singleton-witness"
package: "PT3"
kind: "source"
status: "source-required"
depends_on: ["A3-logarithmic-witness-endpoints", "A3-logarithmic-circle-mean-source", "A3-logarithmic-pole-mean-source"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-required", "date": "2026-07-15", "observation": "separated endpoint/locus arithmetic from the unresolved logarithmic subharmonicity theorem"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked the general and pole-specific circle-mean source children"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-witness-endpoints.md|A3-logarithmic-witness-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-circle-mean-source.md|A3-logarithmic-circle-mean-source]]
- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-mean-source.md|A3-logarithmic-pole-mean-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A3/A14 atom: logarithmic witness for a singleton

## Status

`source-required`

The endpoint and nontriviality checks are elementary and local. The only
remaining classical input is subharmonicity of the extended-real logarithmic
kernel.

The local endpoint branch is recorded in [A3 logarithmic witness endpoints](A3-logarithmic-witness-endpoints.md).

The recursive decomposition is recorded in the
[depth-first proof tree](A3-logarithmic-singleton-proof-tree.md).

## Statement

For `a ∈ ℂ`, define

```text
u_a(z) = -∞       if z = a,
         log‖z-a‖ otherwise.
```

Then `u_a` is subharmonic on `ℂ`, never `+∞`, and is not identically `-∞`.
Consequently `{a}` is polar under the shared PT3 predicate.

## Human proof atom

The standard logarithmic-kernel lemma gives subharmonicity; its mean-value
content is decomposed into the [general circle formula](A3-logarithmic-circle-mean-source.md)
and [pole case](A3-logarithmic-pole-mean-source.md). The value at
`a+1` is `log 1 = 0`, so the witness is nontrivial. The definition gives
`u_a(a) = -∞`, while it is finite away from `a`; hence its `-∞` locus is
exactly `{a}`. This proves singleton polarity without using the totalized
real convention `Real.log 0 = 0`.

## Dependencies

- the exact `SubharmonicOn` definition;
- the classical theorem that `log‖z-a‖`, extended by `-∞` at `a`, is
  subharmonic;
- elementary norm and logarithm facts.

## Source obligation

Identify the exact logarithmic example/theorem in Ransford §§2.5–2.6 and
check that its value at the singularity and its codomain agree with the
repository's `EReal` convention.

## Acceptance test

Construct `singleton_isPolar a` from the canonical `logNormE` definition and
the local subharmonicity theorem. This atom should then be consumed by the
A14 measure-null/atomlessness work, not duplicated in PT2.
