---
id: "A3-addition-endpoint-union-null"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-single-endpoint-null"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3AdditionEndpointUnionNull.lean"
source: "Mathlib finite-union measure API; A3-addition-single-endpoint-null"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated finite union of the four endpoint level sets from endpoint nullity"}, {"status": "proven", "date": "2026-07-15", "observation": "proved four-set nullity by repeated measure-union subadditivity with the canonical narrow check"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-single-endpoint-null.md|A3-addition-single-endpoint-null]]

<!-- atom-query:graph-dependencies:end -->




































# A3 source child: the four endpoint loci have null union

## Statement

For measurable `u v : ℂ → EReal` on a circle measure `σ`, if each of the four
sets

```text
{z | u z = -∞}, {z | u z = +∞},
{z | v z = -∞}, {z | v z = +∞}
```

is `σ`-null, then their finite union is `σ`-null.

## Recovered proof

Apply the binary null-union theorem three times (or the finite indexed-union
theorem) to the four endpoint level sets. The result is independent of the
subharmonic mean inequality and is only the measure bookkeeping needed before
replacing the summands by their finite branches almost everywhere.

## Smaller children

- the exact binary null-union theorem for `Measure ℂ`;
- associativity of set union in the chosen nesting;
- the four instances supplied by
  `A3-addition-single-endpoint-null`.

## Status and source obligation

`proven`: the four-set measure bookkeeping is independent of the circle
measure and is checked as a generic theorem for any measure.

## Source correspondence

This is the finite-subadditivity sentence in the endpoint-removal portion of
the Ransford §§2.5–2.6 addition argument.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3AdditionEndpointUnionNull.lean`
