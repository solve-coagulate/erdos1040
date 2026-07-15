---
id: "A3-addition-mean-source"
package: "PT3"
kind: "source"
status: "source-needed-for-decomposition"
depends_on: ["A3-addition-finite-sum-endpoints", "A3-addition-singular-locus", "A3-addition-endpoint-nullity", "A3-addition-mean-positive-lintegral-monotonicity"]
source: "Ransford §§2.5–2.6 addition theorem; exact book theorem/page pending"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated the measurable finite-circle addition step from nontriviality"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "recovered the a.e. finite-part linearity route and separated endpoint-nullity, measurable addition, and reassembly children"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "linked the explicit endpoint-level nullity child for the circle measure"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "added the positive-part lintegral monotonicity child before signed reassembly"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-finite-sum-endpoints.md|A3-addition-finite-sum-endpoints]]
- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-endpoint-nullity.md|A3-addition-endpoint-nullity]]
- [[dependency-proofs/PT3/atoms/A3-addition-mean-positive-lintegral-monotonicity.md|A3-addition-mean-positive-lintegral-monotonicity]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: circle-mean addition for extended-real subharmonic functions

## Statement

If `u` and `v` are subharmonic witnesses on `Ω`, neither takes `+∞`, and both
signed circle integrals are finite on a disk, then the sum has finite signed
circle integrals there and

```text
circleMeanEReal (fun z ↦ u z + v z) c R
  = circleMeanEReal u c R + circleMeanEReal v c R.
```

Hence the two mean-value inequalities add pointwise wherever the endpoint
arithmetic is defined.

## Recovered proof step

Let `Nᵤ` and `Nᵥ` be the bottom/top endpoint loci on the circle. Finiteness of
the positive and negative part integrals makes both loci null, so their union
is null. Outside that union, `u` and `v` are ordinary finite extended reals;
there `EReal` addition agrees with real addition and neither endpoint can be
created. Apply a.e. equality under the circle measure, linearity separately
to positive and negative parts, and the endpoint arithmetic atoms to obtain
the signed identity. The mean-value inequality for `u+v` is then obtained by
adding the two finite inequalities in the ordered real line.

## Smaller children

- measurability of the sum’s positive and negative parts;
- nullity of each endpoint level set under finite EReal norm integral;
- `A3-addition-endpoint-nullity` for the four endpoint loci and their finite
  union;
- positive/negative-part integral inequalities;
- signed-integral reassembly and the mean-value inequality.
- a.e. equality of the EReal sum with ordinary addition off the endpoint loci;
- linearity of the circle integral for the two finite parts.

## Source correspondence

Ransford §§2.5–2.6 addition theorem, with the exact book theorem/page still
pending.

## Status and source obligation

`source-needed-for-decomposition`: this is a precise analytic child of the
addition theorem, separate from the already-proven endpoint arithmetic and
from the common finite-point nontriviality argument.
