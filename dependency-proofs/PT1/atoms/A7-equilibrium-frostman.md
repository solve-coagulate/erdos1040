---
id: "A7-equilibrium-frostman"
package: "PT1"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A7-equilibrium-measure-existence", "A7-outer-boundary-support", "A7-frostman-sign-normalization", "A7-shared-exceptional-witness"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the source theorem into existence, outer-boundary support, sign/q.e. normalization, and shared exceptional-witness children after confirming no compatible Mathlib theorem"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT1/atoms/A7-equilibrium-measure-existence.md|A7-equilibrium-measure-existence]]
- [[dependency-proofs/PT1/atoms/A7-outer-boundary-support.md|A7-outer-boundary-support]]
- [[dependency-proofs/PT1/atoms/A7-frostman-sign-normalization.md|A7-frostman-sign-normalization]]
- [[dependency-proofs/PT1/atoms/A7-shared-exceptional-witness.md|A7-shared-exceptional-witness]]

<!-- atom-query:graph-dependencies:end -->



# A7 atom: equilibrium measure and Frostman identity

## Status

`source-needed-for-decomposition`

The source theorem and sign translation are identified, but equilibrium
measure existence and the named extended-real witness are not locally proved
or formally imported.

The four source children are recorded in the
[depth-first proof tree](A7-equilibrium-frostman-proof-tree.md).

## Statement

For compact `E` with positive logarithmic capacity, there is a probability
measure `ω_E` supported on the outer boundary of `E` such that, with the
project convention `U = ∫ log|z-w| dμ(w)`,

```text
U^(ω_E) = log(capacity(E))       quasi-everywhere on E,
U^(ω_E) = log(capacity(E)) + g_E  on the unbounded exterior.
```

The active application is `E = H(K)`, so the identity is needed on the whole
filled hull, not merely on `K`.

## Human proof/translation

Apply the equilibrium-measure existence and Frostman theorem to `E = H(K)`.
The source convention uses `log(1/|z-w|)` and Robin constant `V_E`; negate
the potential and use `capacity(E)=exp(-V_E)` to obtain the displayed project
constant `log(capacity(E))`. The source support is on the outer boundary;
A6 transfers that boundary into `K`. Only after A6 and capacity invariance
are established may `capacity(K)=1` specialize the constant to zero.

The q.e. conclusion must expose one named exceptional set shared by the
identity, extended-real kernel finiteness, and any atomlessness condition.

## Dependencies

- A6 filled-hull geometry and capacity invariance;
- existence and probability of equilibrium measure;
- source outer-boundary support theorem;
- Frostman equality and q.e. convention;
- A10/A14/A15 shared extended-real, atomlessness, and polarity atoms.

## Source obligation

The current source audit identifies Saff Definition 1.8, Theorem 1.9,
Theorem 1.12, and the surrounding outer-boundary discussion. Verify exact
quantifiers, whether the theorem supplies a named exceptional set, and how
the source defines q.e. before recording an import.

## Acceptance test

The completed atom must construct the project equilibrium witness for `H(K)`
with probability, support, sign, capacity constant, and one shared
exceptional set. A compiled adapter alone is not acceptance evidence.
