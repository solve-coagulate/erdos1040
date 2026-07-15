/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1LayerModulusDecayBridge

theorem norm_exp_exp_decay_of_cos_le {x y : ℝ}
    (hcos : Real.cos y ≤ -(1 / 2 : ℝ)) :
    ‖Complex.exp (Complex.exp (x + y * Complex.I))‖
      ≤ Real.exp (-Real.exp x / 2) := by
  calc
    ‖Complex.exp (Complex.exp (x + y * Complex.I))‖
        = Real.exp (Real.exp x * Real.cos y) := by
          rw [Complex.norm_exp, Complex.exp_re]
          simp [Complex.add_re, Complex.mul_re, Complex.I_re, Complex.I_im]
    _ ≤ Real.exp (-Real.exp x / 2) := by
      apply Real.exp_le_exp.mpr
      calc
        Real.exp x * Real.cos y ≤ Real.exp x * (-(1 / 2 : ℝ)) :=
          mul_le_mul_of_nonneg_left hcos (Real.exp_nonneg x)
        _ = -Real.exp x / 2 := by ring

end Formalization.EHP.Dependencies.A1LayerModulusDecayBridge
