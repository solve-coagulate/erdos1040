---
id: "A1-strip-bound-transfer"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1StripBoundTransfer.lean"
---
# A1 atom: transfer of the NPS strip bound

## Status

`proven`

## Statement

A norm bound on `Re z ≤ 0 ∨ |Im z| ≥ π/2` restricts to the project region
`Re z > 0 ∧ |Im z| ≥ π/2`.

## Role in A1

This is the local set-theoretic step from NPS (6.3) to the ENT interface. It
does not prove the NPS bound itself.

## Lean proof and verification

[`A1StripBoundTransfer.lean`](../../../formalization/Formalization/EHP/Dependencies/A1StripBoundTransfer.lean)

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1StripBoundTransfer.lean
```
