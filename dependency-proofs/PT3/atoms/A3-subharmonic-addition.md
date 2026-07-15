---
id: "A3-subharmonic-addition"
package: "PT3"
kind: "source"
status: "source-required"
depends_on: ["A3-addition-singular-locus", "A3-addition-common-finite-point", "A3-addition-mean-source", "A3-addition-subharmonicity-source", "A3-common-finite-intersection-source"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-required", "date": "2026-07-15", "observation": "added singular-locus and common-finite-point child obligations"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked separate circle-mean addition and conull-intersection source children"}, {"status": "source-required", "date": "2026-07-15", "observation": "linked the decomposed USC and finite-circle source obligations under the addition theorem"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-common-finite-point.md|A3-addition-common-finite-point]]
- [[dependency-proofs/PT3/atoms/A3-addition-mean-source.md|A3-addition-mean-source]]
- [[dependency-proofs/PT3/atoms/A3-addition-subharmonicity-source.md|A3-addition-subharmonicity-source]]
- [[dependency-proofs/PT3/atoms/A3-common-finite-intersection-source.md|A3-common-finite-intersection-source]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 atom: addition of nontrivial extended-real subharmonic witnesses

## Status

`source-required`

The finite-union argument is local once this theorem exists; the theorem
itself remains part of the missing planar subharmonic development.

Its local children are [addition singular-locus inclusion](A3-addition-singular-locus.md),
[circle-mean addition](A3-addition-mean-source.md), and
[common finite point](A3-addition-common-finite-point.md), whose measure step is
isolated in [the conull-intersection child](A3-common-finite-intersection-source.md).

The internal decomposition is recorded in the
[depth-first proof tree](A3-subharmonic-addition-proof-tree.md).

## Statement

If `u` and `v` are subharmonic on connected `Ω`, never take `+∞`, and there is
a point of `Ω` where both are different from `-∞`, then

```text
z ↦ u(z) + v(z)
```

is subharmonic on `Ω` and is not identically `-∞`.

## Human proof atom

The standard addition theorem supplies subharmonicity. The common finite point
supplies nontriviality. On a point where `u = -∞`, the no-`+∞` condition on
`v` makes the extended-real sum equal to `-∞`; the same holds with `u` and
`v` exchanged. Thus the sum witness contains the union of the two witness
`-∞` loci.

The common finite point cannot be replaced by unrelated nontriviality points:
extended-real addition would otherwise permit an identically singular sum.
The finite-a.e. consequence of the local-integrability atom supplies a common
finite point in any disk of positive area.

## Dependencies

- A3 local extended-real integrability / finite-a.e. atom;
- the exact source addition theorem for extended-real subharmonic functions;
- `EReal` endpoint arithmetic, including the no-`+∞` hypothesis.

## Source obligation

Check Ransford §§2.5–2.6 for the exact addition result and its nontriviality
side condition. If the source theorem uses a different convention, record the
translation explicitly rather than widening a Lean interface.

## Acceptance test

Prove the theorem for the repository's `SubharmonicOn` and endpoint
conventions, then derive finite-union closure without any source-contract
argument remaining in the proof term.
