---
id: "A3-addition-usc-finite-point"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-singular-locus", "A3-local-positive-point-bound", "A3-addition-usc-finite-thresholds", "A3-addition-usc-neighborhood-intersection"]
source: "Ransford §§2.5–2.6; PT3SubharmonicCore.SubharmonicOn"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the finite-valued branch of upper semicontinuity for addition"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "separated the neighborhood-intersection assembly from finite threshold selection"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-local-positive-point-bound.md|A3-local-positive-point-bound]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-finite-thresholds.md|A3-addition-usc-finite-thresholds]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-neighborhood-intersection.md|A3-addition-usc-neighborhood-intersection]]

<!-- atom-query:graph-dependencies:end -->






































# A3 source child: USC at a finite sum

## Statement

If `u z` and `v z` are finite and `u,v` are upper semicontinuous EReal-valued
functions avoiding `+∞`, then `u+v` is upper semicontinuous at `z`.

## Recovered proof step

Choose real numbers `r > u.toReal z` and `s > v.toReal z`. The EReal USC
neighborhood conditions provide neighborhoods where `u < r` and `v < s`.
Their intersection is a neighborhood of `z`, and finite addition yields
`u w + v w < r+s`. This is the finite branch of the USC proof; it does not
address a bottom-valued summand.

## Smaller children

- finite EReal values admit real strict upper thresholds;
- strict real inequalities are preserved by EReal coercion and addition;
- intersection of two neighborhood conditions.

The neighborhood assembly is recorded as
`A3-addition-usc-neighborhood-intersection`.

## Status

`source-needed-for-decomposition`: the exact upper-semicontinuity API is not
yet selected in the PT3 formalization.

## Source correspondence

Ransford §§2.5–2.6; the `SubharmonicOn` addition proof in the PT3 source
formalization.
