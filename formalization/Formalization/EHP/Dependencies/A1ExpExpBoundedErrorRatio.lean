/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1ExpExpBoundedErrorRatio

/-- NPS's bounded error against `exp (exp x)` gives the ENT ratio clause. -/
theorem tendsto_ratio_of_exp_exp_bounded_error {f : ℝ → ℝ}
    (hbound : ∃ C : ℝ, ∀ᶠ x : ℝ in Filter.atTop,
      |f x - Real.exp (Real.exp x)| ≤ C) :
    Filter.Tendsto (fun x ↦ f x / Real.exp (Real.exp x))
      Filter.atTop (nhds 1) := by
  rcases hbound with ⟨C, hC⟩
  have hden : Filter.Tendsto (fun x : ℝ ↦ Real.exp (Real.exp x))
      Filter.atTop Filter.atTop := by
    exact Real.tendsto_exp_atTop.comp Real.tendsto_exp_atTop
  have hquot : Filter.Tendsto (fun x ↦
      (f x - Real.exp (Real.exp x)) / Real.exp (Real.exp x))
      Filter.atTop (nhds 0) := by
    have hlow : ∀ᶠ x : ℝ in Filter.atTop,
        -C ≤ f x - Real.exp (Real.exp x) :=
      hC.mono (fun x hx ↦ (abs_le.mp hx).1)
    have hupp : ∀ᶠ x : ℝ in Filter.atTop,
        f x - Real.exp (Real.exp x) ≤ C :=
      hC.mono (fun x hx ↦ (abs_le.mp hx).2)
    exact tendsto_bdd_div_atTop_nhds_zero hlow hupp hden
  have hone : Filter.Tendsto (fun _ : ℝ ↦ (1 : ℝ)) Filter.atTop (nhds 1) :=
    tendsto_const_nhds
  have hsum : Filter.Tendsto (fun x ↦ (1 : ℝ) +
      (f x - Real.exp (Real.exp x)) / Real.exp (Real.exp x))
      Filter.atTop (nhds 1) := by
    simpa using hone.add hquot
  apply hsum.congr'
  filter_upwards [hden.eventually (Filter.eventually_gt_atTop 0)] with x hx
  field_simp
  ring

end Formalization.EHP.Dependencies.A1ExpExpBoundedErrorRatio
