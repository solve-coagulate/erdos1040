---
id: "A3-addition-finite-real-representatives"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-addition-singular-locus", "A3-addition-finite-real-toReal-representative"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteRealRepresentative.lean"
source: "Ransford §§2.5–2.6; EReal finite-value order API"
history: [{"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "isolated finite EReal real-representative extraction for the USC addition branch"}, {"status": "source-needed-for-decomposition", "date": "2026-07-15", "observation": "decomposed representative extraction into the finite toReal/coercion inverse child"}, {"status": "proven", "date": "2026-07-15", "observation": "proved finite coercion/toReal representation and strict-order transport; canonical narrow Lean check passed"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-addition-singular-locus.md|A3-addition-singular-locus]]
- [[dependency-proofs/PT3/atoms/A3-addition-finite-real-toReal-representative.md|A3-addition-finite-real-toReal-representative]]

<!-- atom-query:graph-dependencies:end -->



































# A3 source child: finite EReal values have real representatives

## Statement

If `x : EReal` satisfies `x ≠ ⊥` and `x ≠ ⊤`, then there is `r : ℝ` with
`x = (r : EReal)`. Moreover, strict inequalities between finite EReal values
are equivalent to the corresponding real inequalities between representatives.

## Recovered proof

Use the finite-branch characterization of `EReal`: every value outside the two
endpoints is the coercion of its `toReal` value. The endpoint exclusions make
the coercion/toReal inverse identities applicable. Transport `<` through those
identities to obtain the real order statement. This is the representation
step needed before choosing strict margins for the finite USC addition branch.

## Smaller children

- `x ≠ ⊥` and `x ≠ ⊤` imply `x.toReal` is finite;
- coercion followed by `toReal` is identity on finite `EReal` values;
- order reflection for finite `EReal` coercions.

## Status and verification

`proven`: the pinned EReal coercion/toReal identities and strict-order
formulation are implemented in the standalone Lean atom below. The
coercion/toReal inverse is also recorded separately in
`A3-addition-finite-real-toReal-representative`.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteRealRepresentative.lean`
