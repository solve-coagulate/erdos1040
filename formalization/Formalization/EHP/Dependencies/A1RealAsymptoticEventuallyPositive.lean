/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1RealAsymptoticEventuallyPositive

/-- A real asymptotic ratio tending to one is eventually bounded below by one half. -/
theorem eventually_ratio_gt_half {E : ℂ → ℂ}
    (h : Filter.Tendsto
      (fun x : ℝ ↦ (E x).re / Real.exp (Real.exp x))
      Filter.atTop (nhds 1)) :
    ∀ᶠ x : ℝ in Filter.atTop,
      (1 / 2 : ℝ) < (E x).re / Real.exp (Real.exp x) := by
  exact h.eventually (Ioi_mem_nhds (by norm_num))

end Formalization.EHP.Dependencies.A1RealAsymptoticEventuallyPositive
