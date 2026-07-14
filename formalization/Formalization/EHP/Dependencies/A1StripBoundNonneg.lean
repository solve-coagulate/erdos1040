/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1StripBoundNonneg

/-- A uniform norm bound on the nonempty A1 strip has a nonnegative constant. -/
theorem stripBound_nonneg (E : ℂ → ℂ) (c : ℝ)
    (hBound : ∀ z : ℂ, 0 < z.re → Real.pi / 2 ≤ |z.im| → ‖E z‖ ≤ c) :
    0 ≤ c := by
  have h := hBound (1 + (Real.pi / 2) * Complex.I) (by norm_num) (by
    have him : (1 + (Real.pi / 2) * Complex.I).im = Real.pi / 2 := by
      norm_num
    have hpi2 : 0 < Real.pi / 2 := by positivity
    rw [him, abs_of_pos hpi2])
  exact le_trans (norm_nonneg (E (1 + (Real.pi / 2) * Complex.I))) h

end Formalization.EHP.Dependencies.A1StripBoundNonneg
