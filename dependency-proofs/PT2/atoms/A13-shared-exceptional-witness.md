---
id: "A13-shared-exceptional-witness"
package: "PT2"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A12-one-pole-balayage", "A4-restricted-witness-null", "A5-finite-polar-union", "A10-kernel-conversion", "A14-source-atomlessness", "A15-polar-convention"]
history: [{"status": "source-required", "date": "2026-07-15", "observation": "imported from existing Markdown status"}, {"status": "source-needed-for-decomposition", "date": "2026-07-16", "observation": "made the witness dependencies explicit in the atom graph"}]
---
# A13 atom: one exceptional set with finiteness and conversion data

## Status

`source-needed-for-decomposition`

The local kernel-conversion argument exists, but the source theorem has not
yet been shown to provide all required data on one common exceptional set.

The recursive decomposition is recorded in the
[depth-first proof tree](A13-shared-exceptional-witness-proof-tree.md).

<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT2/atoms/A12-one-pole-balayage.md|A12-one-pole-balayage]]
- [[dependency-proofs/PT3/atoms/A4-restricted-witness-null.md|A4-restricted-witness-null]]
- [[dependency-proofs/PT3/atoms/A5-finite-polar-union.md|A5-finite-polar-union]]
- [[dependency-proofs/shared/atoms/A10-kernel-conversion.md|A10-kernel-conversion]]
- [[dependency-proofs/shared/atoms/A14-source-atomlessness.md|A14-source-atomlessness]]
- [[dependency-proofs/shared/atoms/A15-polar-convention.md|A15-polar-convention]]

<!-- atom-query:graph-dependencies:end -->

## Statement

For each exterior pole `a`, choose one set `N_a ⊆ filledHull(K)` such that:

1. `N_a` is polar in the shared PT3 convention;
2. the A12 extended-real balayage identity holds on `filledHull(K) \ N_a`;
3. both positive and negative canonical logarithmic kernel integrals are
   finite there (or an equivalent genuine extended-real potential statement
   is supplied); and
4. the source measure gives zero mass to the logarithmic singularity wherever
   the real Bochner conversion needs it.

The same `N_a` must be retained for all four clauses.

## Human proof/translation

Start with the genuine extended-real Saff identity and its source q.e.
exceptional set. Establish componentwise finiteness of the canonical kernel
on that complement, then apply the local signed-integral conversion to obtain
the real potential used by the main proof. Do not infer finiteness from a
totalized difference that could hide `∞ - ∞`, and do not choose a fresh null
set independently for the identity and integrability.

For finite superpositions, take the finite union of the named sets and use
PT3 A5. Linearity is then a finite measure calculation; no infinite
interchange is involved.

## Dependencies

- A12 one-pole extended-real identity;
- A4/A5 PT3 polarity and finite-union closure;
- A10 signed extended-real/Bochner conversion;
- A14 source-measure atomlessness or a direct extended-real route;
- A15 source/project polarity equivalence.

## Source obligation

Determine whether Saff's theorem itself supplies componentwise finiteness and
atomlessness on its q.e. set. If not, state the separate source theorem or
prove the missing measure/kernel facts locally. The source contract must not
be enlarged merely to hide this mismatch.

## Acceptance test

Construct the named witness record with one exceptional set and show that the
real potential identity is derived only after the explicit finiteness and
null-singleton hypotheses are available.
