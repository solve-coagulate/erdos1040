/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1BoundedErrorRatio

/-- A uniformly bounded additive error is negligible relative to a positive
denominator tending to infinity. -/
theorem tendsto_ratio_of_bounded_error {f d : ℝ → ℝ}
    (hd : Filter.Tendsto d Filter.atTop Filter.atTop)
    (hbound : ∃ C : ℝ, ∀ᶠ x : ℝ in Filter.atTop, |f x - d x| ≤ C) :
    Filter.Tendsto (fun x ↦ f x / d x) Filter.atTop (nhds 1) := by
  rcases hbound with ⟨C, hC⟩
  have hCnonneg : 0 ≤ C := by
    filter_upwards [hC] with x hx
    exact le_trans (abs_nonneg _) hx
  have herror : Filter.Tendsto (fun x ↦ f x - d x) Filter.atTop
      (𝓝 0) := by
    exact tendsto_of_bound (fun x ↦ f x - d x) hC
  have hquot : Filter.Tendsto (fun x ↦ (f x - d x) / d x)
      Filter.atTop (𝓝 0) := by
    exact tendsto_bdd_div_atTop_nhds_zero hCnonneg hC hd
  have hone : Filter.Tendsto (fun _ : ℝ ↦ (1 : ℝ)) Filter.atTop (𝓝 1) :=
    tendsto_const_nhds
  convert hone.add hquot using 1 <;> field_simp

end Formalization.EHP.Dependencies.A1BoundedErrorRatio
