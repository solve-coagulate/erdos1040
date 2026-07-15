---
id: "A10-kernel-conversion"
package: "shared"
kind: "lean"
status: "local-proof"
depends_on: []
history: [{"status": "local-proof", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# A10 atom: extended-real kernel to Bochner potential conversion

## Status

`local-proof`

The conversion is local under explicit hypotheses. Supplying those
hypotheses for PT1/PT2 source measures remains A10/A14 source work.

## Statement

For fixed `z` and a measure `μ`, let the classical kernel equal `-∞` at
`w = z` and `Real.log ‖z-w‖` elsewhere. If

```text
μ {z} = 0
Integrable (fun w => Real.log ‖z-w‖) μ
```

then the genuine signed extended-real potential equals the coercion of the
real Bochner potential.

## Human proof atom

The two kernels agree off `{z}`, so atomlessness gives almost-everywhere
equality. Split the real logarithmic function into positive and negative
parts. Integrability makes both nonnegative integrals finite; identify them
with the corresponding `ENNReal` integrals and subtract to recover the
coercion of the Bochner integral. The proof never uses `Real.log 0 = 0` as a
classical value and never cancels `∞ - ∞`.

The related implication from finite positive and negative canonical kernel
integrals to real `Integrable` is the same local positive/negative-part
argument.

## Dependencies

- measurable piecewise logarithmic kernel;
- positive/negative-part integrability and `ENNReal`/Bochner conversion;
- a.e. congruence for signed extended-real integrals.

## Acceptance test

Prove the conversion for the repository's fixed `logKernelE` and
`signedERealIntegral` definitions. The theorem must take atomlessness and
integrability as hypotheses and must not hide either as an interface field.
