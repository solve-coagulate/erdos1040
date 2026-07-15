/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1CosineEndpointEvaluations

/-- The two endpoint values used for the vertical transition strip. -/
theorem cos_two_pi_div_three : Real.cos (2 * Real.pi / 3) = -(1 / 2 : ℝ) := by
  rw [show 2 * Real.pi / 3 = Real.pi - Real.pi / 3 by ring]
  rw [Real.cos_pi_sub]
  rw [Real.cos_pi_div_three]
  norm_num

theorem cos_four_pi_div_three : Real.cos (4 * Real.pi / 3) = -(1 / 2 : ℝ) := by
  rw [show 4 * Real.pi / 3 = Real.pi + Real.pi / 3 by ring]
  rw [Real.cos_add_pi]
  rw [Real.cos_pi_div_three]
  norm_num

end Formalization.EHP.Dependencies.A1CosineEndpointEvaluations
