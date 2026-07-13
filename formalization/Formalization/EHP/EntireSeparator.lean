/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

/-!
# Entire-separator boundary

This file names the entire-function separator input used by the external-
circle proof candidate. It records the final analytic separator interface in
Lean without pretending to prove it here.
-/

namespace Formalization.EHP.EntireSeparator

open Filter

/-- ENT: the entire separator input. -/
structure ENT where
  /-- The separator entire function extracted from the ENT input. -/
  E : ℂ → ℂ
  /-- The separator function is entire. -/
  E_isEntire : Differentiable ℂ E
  /-- The separator is real-valued on the real axis. -/
  E_realOnReal : ∀ x : ℝ, Complex.im (E x) = 0
  /-- The separator is bounded on the strip used in the argument. -/
  stripBound : ℝ
  /-- The separator is bounded on the chosen strip. -/
  E_boundedOnStrip :
    ∀ z : ℂ, 0 < z.re → Real.pi / 2 ≤ |z.im| → ‖E z‖ ≤ stripBound
  /-- The separator diverges along the positive real axis. -/
  E_tendsToInfinity : Filter.Tendsto (fun x : ℝ ↦ ‖E x‖) Filter.atTop Filter.atTop
  /-- On the real axis the separator grows to positive infinity, not merely in
  absolute value. This is the sign convention used by the strip argument. -/
  E_re_tendsToInfinity :
    Filter.Tendsto (fun x : ℝ ↦ (E x).re) Filter.atTop Filter.atTop

/-- Mean-value identity for the affine entire functions used in the separator
construction. This is local complex analysis, not another external input. -/
theorem circleAverage_affine_entire (E : ℂ → ℂ) (hE : Differentiable ℂ E)
    (A B : ℂ) :
    Real.circleAverage (fun u : ℂ ↦ E (A + B * u)) 0 1 = E A := by
  have hdiff : Differentiable ℂ (fun u : ℂ ↦ E (A + B * u)) := by
    fun_prop
  have hdc : DiffContOnCl ℂ (fun u : ℂ ↦ E (A + B * u))
      (Metric.ball (0 : ℂ) |(1 : ℝ)|) := hdiff.diffContOnCl
  simpa using hdc.circleAverage (c := (0 : ℂ)) (R := (1 : ℝ))

/-- The corresponding real-part identity used for the centered separator. -/
theorem circleAverage_re_affine_entire (E : ℂ → ℂ) (hE : Differentiable ℂ E)
    (A B : ℂ) :
    Real.circleAverage (fun u : ℂ ↦ (E (A + B * u)).re) 0 1 = (E A).re := by
  have hdiff : Differentiable ℂ (fun u : ℂ ↦ E (A + B * u)) := by
    fun_prop
  have hdc : DiffContOnCl ℂ (fun u : ℂ ↦ E (A + B * u))
      (Metric.ball (0 : ℂ) |(1 : ℝ)|) := hdiff.diffContOnCl
  have hf : CircleIntegrable (fun u : ℂ ↦ E (A + B * u)) 0 1 := by
    have hsubset : Metric.sphere (0 : ℂ) |(1 : ℝ)| ⊆
        closure (Metric.ball (0 : ℂ) |(1 : ℝ)|) := by
      rw [closure_ball (0 : ℂ) (by norm_num)]
      exact Metric.sphere_subset_closedBall
    exact (hdc.continuousOn.mono hsubset).circleIntegrable'
  rw [show (fun u : ℂ ↦ (E (A + B * u)).re) =
      Complex.reCLM ∘ (fun u : ℂ ↦ E (A + B * u)) by rfl]
  rw [ContinuousLinearMap.circleAverage_comp_comm Complex.reCLM hf]
  rw [circleAverage_affine_entire E hE A B]
  rfl

/-- Growth along the positive real axis supplies arbitrarily large positive
parameters for the separator construction. -/
theorem exists_pos_real_norm_gt (ent : ENT) (C : ℝ) :
    ∃ T : ℝ, 0 < T ∧ C < ‖ent.E T‖ := by
  have hlarge : ∀ᶠ T : ℝ in Filter.atTop, C < ‖ent.E T‖ :=
    ent.E_tendsToInfinity (eventually_gt_atTop C)
  have hpos : ∀ᶠ T : ℝ in Filter.atTop, 0 < T :=
    eventually_atTop.2 ⟨1, fun T hT => lt_of_lt_of_le zero_lt_one hT⟩
  rcases (hlarge.and hpos).exists with ⟨T, hTlarge, hTpos⟩
  exact ⟨T, hTpos, hTlarge⟩

/-- The positive real part supplies arbitrarily large positive separator
parameters. -/
theorem exists_pos_real_re_gt (ent : ENT) (C : ℝ) :
    ∃ T : ℝ, 0 < T ∧ C < (ent.E T).re := by
  have hlarge : ∀ᶠ T : ℝ in Filter.atTop, C < (ent.E T).re :=
    ent.E_re_tendsToInfinity (eventually_gt_atTop C)
  have hpos : ∀ᶠ T : ℝ in Filter.atTop, 0 < T :=
    eventually_atTop.2 ⟨1, fun T hT => lt_of_lt_of_le zero_lt_one hT⟩
  rcases (hlarge.and hpos).exists with ⟨T, hTlarge, hTpos⟩
  exact ⟨T, hTpos, hTlarge⟩

/-- Positive real-axis divergence supplies a parameter beyond any prescribed
lower cutoff while also exceeding any prescribed real threshold. The cutoff
is needed by the strip-area estimate, not merely by the separator height. -/
theorem exists_real_re_gt_after (ent : ENT) (L C : ℝ) :
    ∃ T : ℝ, L < T ∧ C < (ent.E T).re := by
  have hC : ∀ᶠ T : ℝ in Filter.atTop, C < (ent.E T).re :=
    ent.E_re_tendsToInfinity (eventually_gt_atTop C)
  have hL : ∀ᶠ T : ℝ in Filter.atTop, L < T :=
    eventually_gt_atTop L
  obtain ⟨T, hT⟩ := (hL.and hC).exists
  exact ⟨T, hT.1, hT.2⟩

/-- Interval-average form of the affine-entire mean-value identity. -/
theorem intervalAverage_re_affine_entire (E : ℂ → ℂ) (hE : Differentiable ℂ E)
    (A B : ℂ) :
    ⨍ θ : ℝ in (0 : ℝ)..2 * Real.pi,
      (E (A + B * Complex.exp (θ * Complex.I))).re = (E A).re := by
  simpa [Real.circleAverage_eq_intervalAverage, circleMap] using
    circleAverage_re_affine_entire E hE A B

end Formalization.EHP.EntireSeparator
