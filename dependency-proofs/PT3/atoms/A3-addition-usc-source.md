---
id: "A3-addition-usc-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-singular-locus", "A3-addition-usc-bot-neighborhood", "A3-addition-usc-finite-point"]
source: "Ransford §§2.5–2.6 addition theorem; PT3SubharmonicCore.SubharmonicOn"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the upper-semicontinuity branch of extended-real addition under the no-top and singular-locus hypotheses"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed the USC proof into bottom-valued and finite-valued point branches"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-bot-neighborhood.md|A3-addition-usc-bot-neighborhood]]
- [[dependency-proofs/PT3/atoms/A3-addition-usc-finite-point.md|A3-addition-usc-finite-point]]

<!-- atom-query:graph-dependencies:end -->







































# A3 source child: upper semicontinuity of the sum

## Statement

Let `u` and `v` be upper semicontinuous `EReal`-valued functions on `Ω`. Assume
neither takes `+∞`, and assume the endpoint arithmetic gives
`u z = -∞ ∨ v z = -∞ → u z + v z = -∞`. Then

```text
z ↦ u z + v z
```

is upper semicontinuous on `Ω`.

## Recovered proof step

At a point where the sum is `-∞`, the singular-locus implication reduces the
upper-semicontinuity neighborhood condition to the corresponding condition for
the summand that is `-∞`; the other summand cannot be `+∞`. At a finite point,
choose finite real upper bounds for both summands and intersect their USC
neighborhoods. The real sum of those bounds is an upper bound for the EReal
sum. This is the exact USC obligation in the repository's `SubharmonicOn`
definition.

## Smaller children

- the `EReal` neighborhood characterization of upper semicontinuity at `⊥`;
- finite upper-bound extraction from `x ≠ ⊤` (closed by
  `A3-local-positive-point-bound`);
- finite real addition and coercion monotonicity.

## Status and source obligation

`source-needed-for-decomposition`: the exact `UpperSemicontinuousOn` API and
the source theorem's endpoint formulation still need to be matched. This
atom records the proof obligation without claiming that the source contract
has been supplied.
