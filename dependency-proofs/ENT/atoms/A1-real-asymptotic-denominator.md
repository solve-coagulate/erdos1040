---
id: "A1-real-asymptotic-denominator"
package: "ENT"
kind: "lean"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
lean_file: "formalization/Formalization/EHP/Dependencies/A1RealAsymptotic.lean"
---
# A1 atom: positivity of the real asymptotic denominator

## Status

`proven`

## Statement

For every real `x`,

```text
0 < exp (exp x).
```

This is the positivity leaf in the A1 real-asymptotic proof tree. It does not
depend on the unresolved NPS construction, strip estimate, or asymptotic
remainder.

## Proof idea

Apply positivity of the real exponential function to the inner real value
`exp x`.

## Lean file

[`A1RealAsymptotic.lean`](../../../formalization/Formalization/EHP/Dependencies/A1RealAsymptotic.lean)

## Verification

Formally checked with the repository-local Lean toolchain; the command exited
successfully:

```sh
./scripts/check-lean-file.sh Formalization/EHP/Dependencies/A1RealAsymptotic.lean
```

The proof uses Mathlib's `Real.exp_pos` and introduces no project-defined
axiom, source interface, `sorry`, or `admit`.
