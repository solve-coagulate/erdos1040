# Planar Logarithmic Kernel `L1` Theory

## Status

proven

## Question

logarithmic kernel:
Resolved: prove local `L1` continuity of the planar logarithmic kernel:
logarithmic kernel:

`b -> (z -> Real.log ||z - b||)`

on every fixed closed disk in `C`, with respect to planar Lebesgue measure.

## Why It Matters

The compiled root-polynomial and area-transfer modules reduce the remaining
root-approximation step to local `L1` convergence of finite root-log sums.
That convergence follows from rational approximation of measures only after
the displayed kernel is known to vary continuously in local `L1`.

## Required Theorem Chain

1. **Completed:** `locallyIntegrable_log_norm_sub (a : C)` proves that
   `z -> Real.log ||z-a||` is locally integrable for planar volume.
2. **Completed:** for every `Integrable f volume`, translations satisfy
   `eLpNorm (fun z ↦ f (z+a) - f z) 1 volume -> 0`. The proof uses mathlib's
   `Continuous.compMeasurePreservingLp` for the family `z ↦ z+a` and an a.e.
   representative conversion.
3. **Completed:** `tendsto_eLpNorm_logKernel_restrict R hR a` proves the
   desired fixed-disk `L1` continuity at every center `a`. It uses the smooth
   `diskCutoff`, the global translation theorem, and an eventual bound
   `||a-b|| <= 1`.

## Completed Local-Integrability Proof

First treat the pole at zero using the global bound

`|log r| <= r^(-1) + r` for `r >= 0`.

Both majorants are locally integrable by
`locallyIntegrable_of_norm_le_rpow` in real dimension two. Transport the
origin theorem to arbitrary centers with `Homeomorph.addRight (-a)` and
volume-preserving translation.

## Mathlib Leads

- `MeasureTheory.locallyIntegrable_of_norm_le_rpow`
- `MeasureTheory.integrableOn_ball_of_norm_le_rpow`
- `Complex.finrank_real_complex`
- `Real.abs_log_mul_self_lt`, `Real.log_le_self`, and `Real.neg_inv_le_log`
- `measurePreserving_add_right volume a`
- `MeasureTheory.Continuous.compMeasurePreservingLp`
- `MeasureTheory.eLpNorm_comp_measurePreserving`
- `Lp.coeFn_compMeasurePreserving` and `Lp.toLp_compMeasurePreserving`
- `ContDiffBump` cutoffs

## Guardrails

- `Real.log 0 = 0` is suitable only for the `L1` representative modulo a
  finite/null root set. It is not the extended-real potential used in PT1 or
  PT2.
- Keep this module independent of equilibrium measures, balayage, and the
  entire separator.
- Do not replace this with a bare axiom in the final theorem. It is a
  conventional but substantive analytic formalization task.

## Resolution and Next Dependency

The analytic kernel prerequisite for `EHP/RootApproximation` is now compiled
in `Formalization/EHP/LogKernel.lean`, independently of PT1--PT3 and ENT.
The subsequent fixed-disk `Lp ℝ 1` packaging, compact-support Bochner
integrability, and equal-weight empirical-root approximation via mathlib's
Banach-valued strong law are also compiled in
`Formalization/EHP/RootApproximation.lean`; see
[`investigations/2026-07-12-lean-empirical-strong-law.md`](../investigations/2026-07-12-lean-empirical-strong-law.md).

This page is therefore a resolved question, not the active blocker. The next
formalization target is the genuine PT3 source theory and polar-convention
bridge recorded in [`index/current-status.md`](../index/current-status.md).

## Dependencies

- [`formalization/README.md`](../formalization/README.md)
- [`index/lean-formalization-map.md`](../index/lean-formalization-map.md)
- [`atoms/root-counting-approximation.md`](../atoms/root-counting-approximation.md)
- [`formalization/Formalization/EHP/RootPolynomial.lean`](../formalization/Formalization/EHP/RootPolynomial.lean)
