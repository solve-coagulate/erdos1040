---
id: "A1-strip-region-inclusion"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1StripRegionInclusion.lean"
---
# A1 atom: target strip inclusion

## Status

`proven`

## Statement

For `Re z > 0` and `π/2 ≤ |Im z|`, the point `z` belongs to the complement
of the NPS central strip `Re z > 0 ∧ |Im z| < π/2`.

## Role in A1

This records the exact strict/non-strict boundary translation from NPS (6.3)
to the project strip clause. Equality at `|Im z| = π/2` is included.

## Lean proof and verification

[`A1StripRegionInclusion.lean`](../../../formalization/Formalization/EHP/Dependencies/A1StripRegionInclusion.lean)

Checked successfully with:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1StripRegionInclusion.lean
```
