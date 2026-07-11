# Lean Planar Logarithmic Kernel

## Status

complete

## Date

2026-07-11

## Primary Question

Can the local `L1` continuity of

`b -> (z -> Real.log ||z - b||)`

on a fixed closed disk in `C` be built from the existing mathlib
local-integrability, `rpow`, cutoff, and translation-invariance APIs?

## Read First

- [`open-questions/planar-log-kernel-l1.md`](../open-questions/planar-log-kernel-l1.md)
- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`formalization/README.md`](../formalization/README.md)
- [`formalization/Formalization/EHP/RootPolynomial.lean`](../formalization/Formalization/EHP/RootPolynomial.lean)

## Assumptions and Conventions

- This concerns the real-valued `Real.log ||z-a||` representative used in
  local `L1`; it does not define an extended-real logarithmic potential.
- Area is mathlib's `MeasureTheory.volume` on `C`.
- All final convergence statements are restricted to a fixed finite-volume
  closed disk before converting them into area bounds.

## Attempt

1. Prove local integrability at the origin using the global majorant
   `||z||⁻¹ + ||z||` in real dimension two.
2. Transport that result to arbitrary centers using translation invariance of
   volume.
3. Use the existing `Lp.compMeasurePreserving` continuity theorem for the
   translation family. This is stronger than the initially planned
   compact-support/density argument.
4. Multiply the locally integrable log kernel by a cutoff that is one on the
   required larger disk and apply the compact-support theorem.

## Checks and Counterexamples

- The pointwise log-product identity already exists only off a finite root
  set; see `RootPolynomial.lean`. It is intentionally not extended through
  `Real.log 0`.
- A circle-integrability theorem is insufficient: the root-approximation
  argument requires two-dimensional local `L1` control.
- No installed mathlib theorem packages either the planar local integrability
  or the required `L1` translation-continuity conclusion, so both must be
  formalized rather than assumed.

## Result

observation.

`Formalization/EHP/LogKernel.lean` now compiles all three required stages:
local integrability at every center, global translation continuity for every
integrable real-valued function, and the cutoff reduction on a fixed closed
disk. Its final theorem,
`tendsto_eLpNorm_logKernel_restrict R hR a`, states continuity at every center
`a` of `b ↦ Real.log ||z-b||` in `L1` of the radius-`R` closed disk.

The arbitrary-center proof uses `f(z) = χ(z) log ||z-a||` and translates by
`a-b`. For nearby `b`, the cutoff is one at both `z` and `z + (a-b)` on the
disk, so the disk norm is bounded by the globally translating integrable
cutoff function. This is a compiled proof, with no potential-theory axioms.

## Promotion Decision

- The open question in `open-questions/planar-log-kernel-l1.md` is resolved.
- The durable result is the compiled `LogKernel.lean` theorem above; no new
  informal atom is needed because the source is directly checkable Lean code.
