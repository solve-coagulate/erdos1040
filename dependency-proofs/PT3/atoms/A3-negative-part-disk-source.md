---
id: "A3-negative-part-disk-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-negative-circle-tonelli", "A3-negative-finite-cover-propagation"]
source: "Ransford §§2.5–2.6 local-integrability theorem; exact book theorem/page pending"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the classical negative-part estimate from local EReal packaging"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "split the estimate into circle-to-area Tonelli and finite-cover propagation"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-negative-circle-tonelli.md|A3-negative-circle-tonelli]]
- [[dependency-proofs/PT3/atoms/A3-negative-finite-cover-propagation.md|A3-negative-finite-cover-propagation]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: negative-part integrability on a disk

## Statement

Let `u` be subharmonic on a connected open `Ω`, never `+∞`, and finite at
some point of `Ω`. If a closed disk `D` is compactly contained in `Ω`, then

```text
∫⁻ z in D, eRealNorm (u z) < ∞
```

after the positive part is handled separately. Equivalently, the negative
extended-real part of `u` is integrable on `D`.

## Recovered proof step

Choose a smaller disk on which `u` is finite at one point. Apply the
subharmonic mean inequality on concentric circles, integrate the circular
bounds in the radius variable, and use Tonelli to control the negative part
on the smaller disk. A finite cover by overlapping disks propagates the
estimate to the target compact disk. Upper semicontinuity and the no-`+∞`
condition provide the separate positive-part bound.

## Smaller children

- existence of a finite-point disk from the non-`⊥` hypothesis;
- the circle-to-area Tonelli identity for the normalized circle measure;
- a finite negative-part bound from the mean inequality;
- finite-cover propagation and restriction to the target compact set.

## Source correspondence

Ransford §§2.5–2.6 local-integrability theorem, with the exact book
theorem/page still pending.

## Status and source obligation

`source-needed-for-decomposition`: this is the named classical blocker in the
A3 local-integrability tree. The exact theorem and hypotheses must be matched
to the concrete `SubharmonicOn` and `ERealLIntegrable` definitions before any
status stronger than source-required is appropriate.
