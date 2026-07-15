/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1LayerModulus

/-- Modulus of the double exponential on a rectangular complex coordinate. -/
theorem norm_exp_exp_add_mul_I (x y : ℝ) :
    ‖Complex.exp (Complex.exp (x + y * Complex.I))‖
      = Real.exp (Real.exp x * Real.cos y) := by
  rw [Complex.norm_exp]
  rw [Complex.exp_re]
  simp [Complex.add_re, Complex.mul_re, Complex.I_re, Complex.I_im]

end Formalization.EHP.Dependencies.A1LayerModulus
