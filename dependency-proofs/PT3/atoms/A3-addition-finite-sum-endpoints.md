---
id: "A3-addition-finite-sum-endpoints"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3FiniteSum.lean"
history: [{"status": "proven", "date": "2026-07-15", "observation": "proved that a sum of two finite EReal values is neither endpoint"}, {"status": "needs-check", "date": "2026-07-15", "observation": "full proven-atom audit found an unsolved EReal endpoint case"}, {"status": "proven", "date": "2026-07-15", "observation": "repaired both endpoint proofs using EReal.add_ne_bot_iff and EReal.add_ne_top; narrow check succeeded"}]
---
# A3 child: finite extended-real sums avoid both endpoints

## Statement

If `x` and `y` are finite extended-real values, then `x + y` is neither
`⊥` nor `⊤`.

## Proof

The project `EReal` operation lemmas give
`EReal.add_ne_bot_iff.mpr ⟨hx_bot, hy_bot⟩` for the bottom endpoint and
`EReal.add_ne_top hx_top hy_top` for the top endpoint. This is the endpoint
fact needed to show that a common finite point witnesses nontriviality of a
sum.

## Dependencies

- the endpoint definitions and addition rules for `EReal`;
- the unresolved A3 common-finite-point construction supplies the hypotheses
  at an actual point.

## Status

`proven`. This does not establish the existence of a common finite point or
subharmonicity of a sum.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3FiniteSum.lean`
