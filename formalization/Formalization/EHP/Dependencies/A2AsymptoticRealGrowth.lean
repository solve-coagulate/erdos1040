/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A2AsymptoticRealGrowth

/-- A real asymptotic ratio tending to one forces real-part growth to infinity. -/
theorem realPart_tendsto_atTop {E : ℂ → ℂ}
    (h : Filter.Tendsto
      (fun x : ℝ ↦ (E x).re / Real.exp (Real.exp x))
      Filter.atTop (nhds 1)) :
    Filter.Tendsto (fun x : ℝ ↦ (E x).re) Filter.atTop Filter.atTop := by
  refine Filter.tendsto_atTop.2 ?_
  intro C
  have hRatio : ∀ᶠ x : ℝ in Filter.atTop,
      (1 / 2 : ℝ) < (E x).re / Real.exp (Real.exp x) :=
    h.eventually (Ioi_mem_nhds (by norm_num))
  have hDen : ∀ᶠ x : ℝ in Filter.atTop,
      2 * max C 0 < Real.exp (Real.exp x) := by
    exact ((Real.tendsto_exp_atTop.comp Real.tendsto_exp_atTop).eventually
      (Filter.eventually_gt_atTop (2 * max C 0)))
  filter_upwards [hRatio, hDen] with x hxRatio hxDen
  have hPos : 0 < Real.exp (Real.exp x) := Real.exp_pos _
  have hHalf : C < (1 / 2 : ℝ) * Real.exp (Real.exp x) := by
    nlinarith [le_max_left C 0, le_max_right C 0]
  have hGrowth : (1 / 2 : ℝ) * Real.exp (Real.exp x) < (E x).re :=
    (lt_div_iff₀ hPos).mp hxRatio
  exact le_of_lt (hHalf.trans hGrowth)

end Formalization.EHP.Dependencies.A2AsymptoticRealGrowth
