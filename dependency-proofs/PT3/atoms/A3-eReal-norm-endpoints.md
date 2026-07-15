---
id: "A3-eReal-norm-endpoints"
package: "PT3"
kind: "lean"
status: "proven"
depends_on: []
lean_file: "formalization/Formalization/EHP/Dependencies/PT3A3ENormEndpoints.lean"
source: "formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean"
history: [{"status": "needs-check", "date": "2026-07-15", "observation": "isolated the exact endpoint characterization of eRealNorm"}, {"status": "proven", "date": "2026-07-15", "observation": "narrow check succeeded for the exact endpoint characterization"}]
---
# A3 child: `eRealNorm` is infinite exactly at the EReal endpoints

## Statement

`eRealNorm x = ∞` iff `x = ⊥ ∨ x = ⊤`.

## Proof

The endpoint branch is definitionally `∞`. In the finite branch,
`ENNReal.ofReal` of a finite real is strictly below `∞`.

## Status

`proven` as a local characterization used to convert norm finiteness into
endpoint avoidance.

## Lean verification

`./scripts/check-lean-file.sh Formalization/EHP/Dependencies/PT3A3ENormEndpoints.lean`
