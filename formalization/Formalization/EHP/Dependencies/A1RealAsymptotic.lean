/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1RealAsymptotic

/-- The real denominator in the A1 asymptotic is strictly positive. -/
theorem exp_exp_pos (x : ℝ) : 0 < Real.exp (Real.exp x) := by
  exact Real.exp_pos _

end Formalization.EHP.Dependencies.A1RealAsymptotic
