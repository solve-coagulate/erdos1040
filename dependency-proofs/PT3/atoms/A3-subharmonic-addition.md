# A3 atom: addition of nontrivial extended-real subharmonic witnesses

## Status

`source-required`

The finite-union argument is local once this theorem exists; the theorem
itself remains part of the missing planar subharmonic development.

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
