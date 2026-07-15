/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1LayerExponentialDecay

/-- Scalar exponential decay after the transition-strip cosine estimate. -/
theorem exp_exp_cos_decay {x y : ℝ} (hcos : Real.cos y ≤ -(1 / 2 : ℝ)) :
    Real.exp (Real.exp x * Real.cos y) ≤ Real.exp (-Real.exp x / 2) := by
  apply Real.exp_le_exp.mpr
  calc
    Real.exp x * Real.cos y ≤ Real.exp x * (-(1 / 2 : ℝ)) :=
      mul_le_mul_of_nonneg_left hcos (Real.exp_nonneg x)
    _ = -Real.exp x / 2 := by ring

end Formalization.EHP.Dependencies.A1LayerExponentialDecay
