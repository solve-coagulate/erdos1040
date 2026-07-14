/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1RealPartEventuallyPositive

/-- A positive eventual asymptotic ratio forces eventual positivity of the real part. -/
theorem eventually_realPart_pos {E : ℂ → ℂ}
    (hRatio : ∀ᶠ x : ℝ in Filter.atTop,
      (1 / 2 : ℝ) < (E x).re / Real.exp (Real.exp x)) :
    ∀ᶠ x : ℝ in Filter.atTop, 0 < (E x).re := by
  filter_upwards [hRatio] with x hx
  have hDen : 0 < Real.exp (Real.exp x) := Real.exp_pos _
  have hMul : (1 / 2 : ℝ) * Real.exp (Real.exp x) < (E x).re :=
    (lt_div_iff₀ hDen).mp hx
  exact lt_trans (mul_pos (by norm_num) hDen) hMul

end Formalization.EHP.Dependencies.A1RealPartEventuallyPositive
