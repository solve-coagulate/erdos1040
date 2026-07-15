---
id: "A3-logarithmic-circle-pole-pushforward-null"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-logarithmic-pole-parameter-injectivity", "A3-finite-angle-set-lebesgue-null", "A3-circle-pushforward-null-preimage"]
source: "Ransford §§2.5–2.6; normalizedCircleMeasure pushforward definition"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated transfer of angular exceptional-set nullity to circle measure"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered A3-circle-pushforward-null-preimage as the adapter-safe preimage formulation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-logarithmic-pole-parameter-injectivity.md|A3-logarithmic-pole-parameter-injectivity]]
- [[dependency-proofs/PT3/atoms/A3-finite-angle-set-lebesgue-null.md|A3-finite-angle-set-lebesgue-null]]
- [[dependency-proofs/PT3/atoms/A3-circle-pushforward-null-preimage.md|A3-circle-pushforward-null-preimage]]

<!-- atom-query:graph-dependencies:end -->



































# A3 source child: transfer angular nullity to normalized circle measure

## Statement

Let `p t = c + R • exp(i t)` be the selected circle parametrization on its
fundamental angular interval `I`. If `S ⊆ I` has Lebesgue measure zero, then
the corresponding circle set `p '' S` (or the measurable preimage form chosen
by the adapter) has normalized circle measure zero.

## Recovered proof

By definition, `normalizedCircleMeasure c R` is the normalized pushforward of
Lebesgue measure on `I` through `p`. The pushforward evaluation formula sends
the measurable angular exceptional set to its image measure, and normalization
preserves zero. Apply this to the at-most-one-angle pole set, whose angular
nullity is supplied by the finite-set measure child.

## Smaller children

- measurability of the selected angular pole set;
- the pushforward evaluation formula for measurable images/preimages;
- normalization of a zero measure.

- [[dependency-proofs/PT3/atoms/A3-circle-pushforward-null-preimage.md|A3-circle-pushforward-null-preimage]]

## Status and source obligation

`source-needed-for-decomposition`: the repository has not fixed whether its
circle measure is represented by a pushforward image or a parametrized
integral, so the exact transfer lemma remains an adapter obligation.
