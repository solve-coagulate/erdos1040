---
id: "A3-addition-mean-positive-lintegral-monotonicity"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-singular-locus", "A3-addition-mean-positive-branch-order", "A3-addition-positive-part-lintegral-mono-ae"]
source: "Ransford §§2.5–2.6; Mathlib MeasureTheory integral monotonicity"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the positive-part lower-integral inequality as a separate child of circle-mean addition"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered A3-addition-positive-part-lintegral-mono-ae as the exact lower-integral API obligation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-mean-positive-branch-order.md|A3-addition-mean-positive-branch-order]]
- [[dependency-proofs/PT3/atoms/A3-addition-positive-part-lintegral-mono-ae.md|A3-addition-positive-part-lintegral-mono-ae]]

<!-- atom-query:graph-dependencies:end -->















# A3 source child: positive-part monotonicity for the circle mean

## Statement

Suppose `f` and `g` are measurable EReal-valued functions on the circle,
their endpoint loci are null, and `f ≤ g` almost everywhere. Then the
positive-part lower integrals satisfy the corresponding inequality after the
repository’s finite-branch representation is substituted.

## Recovered proof

Remove the finite union of endpoint loci using `ae_compl`. On its complement,
the EReal values are finite, so the selected positive-part representation is
order-preserving. Lift the pointwise comparison to an almost-everywhere
comparison and apply the exact `lintegral_mono_ae` variant. This is the
measure inequality used before signed-integral reassembly; no equality of the
circle means is asserted here.

## Smaller children

- finite EReal values identify the selected positive-part branch;
- [[dependency-proofs/PT3/atoms/A3-addition-mean-positive-branch-order.md|finite positive-branch order]];
- the pointwise positive-part order lemma;
- conversion of endpoint-union nullity to an ae comparison;
- the exact lower-integral monotonicity API for the circle measure.

- [[dependency-proofs/PT3/atoms/A3-addition-positive-part-lintegral-mono-ae.md|A3-addition-positive-part-lintegral-mono-ae]]

## Status and Lean boundary

`source-needed-for-decomposition`: the source-facing positive/negative branch
interface for the circle integral is not fixed yet.

## Source correspondence

This is the monotonicity substep in the circle-mean addition proof for
extended-real subharmonic functions.
