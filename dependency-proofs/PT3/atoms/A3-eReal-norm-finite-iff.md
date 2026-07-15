---
id: "A3-eReal-norm-finite-iff"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: ["A3-eReal-norm-endpoints"]
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ENormFinite.lean"
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean"
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "packaged endpoint avoidance as norm finiteness"}, {"status": "proven", "date": "2026-07-15", "observation": "narrow check succeeded for the endpoint-avoidance equivalence"}]
---
<!-- atom-query:graph-dependencies:start -->

## Graph dependencies

- [[dependency-proofs/PT3/atoms/A3-eReal-norm-endpoints.md|A3-eReal-norm-endpoints]]

<!-- atom-query:graph-dependencies:end -->






























































# A3 child: finite `eRealNorm` is equivalent to endpoint avoidance

## Statement

For `x : EReal`, `eRealNorm x ≠ ∞` iff `x ≠ ⊥ ∧ x ≠ ⊤`.

## Proof

Case-split on the two EReal endpoints and simplify the definition of
`eRealNorm`. The finite branch is always strictly below `∞`.

## Status

`proven` as a local endpoint/finiteness equivalence. It does not supply the
integral finiteness required by the parent A3 theorem.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ENormFinite.lean`
