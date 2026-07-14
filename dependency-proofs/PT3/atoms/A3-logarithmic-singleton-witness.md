# A3/A14 atom: logarithmic witness for a singleton

## Status

`source-required`

The endpoint and nontriviality checks are elementary and local. The only
remaining classical input is subharmonicity of the extended-real logarithmic
kernel.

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

The standard logarithmic-kernel lemma gives subharmonicity. The value at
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
