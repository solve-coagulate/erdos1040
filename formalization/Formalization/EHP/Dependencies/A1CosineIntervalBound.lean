/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1CosineIntervalBound

private theorem cos_left_endpoint : Real.cos (2 * Real.pi / 3) = -(1 / 2 : ℝ) := by
  rw [show 2 * Real.pi / 3 = Real.pi - Real.pi / 3 by ring]
  rw [Real.cos_pi_sub, Real.cos_pi_div_three]
  norm_num

private theorem cos_right_endpoint : Real.cos (4 * Real.pi / 3) = -(1 / 2 : ℝ) := by
  rw [show 4 * Real.pi / 3 = Real.pi + Real.pi / 3 by ring]
  rw [Real.cos_add_pi, Real.cos_pi_div_three]
  norm_num

private theorem cos_bound_positive {y : ℝ}
    (hy₁ : 2 * Real.pi / 3 ≤ y) (hy₂ : y ≤ 4 * Real.pi / 3) :
    Real.cos y ≤ -(1 / 2 : ℝ) := by
  rcases le_total y Real.pi with hyl | hyr
  · have h := Real.antitoneOn_cos
      (show 2 * Real.pi / 3 ∈ Set.Icc (0 : ℝ) Real.pi by
        constructor <;> linarith [Real.pi_pos])
      (show y ∈ Set.Icc (0 : ℝ) Real.pi by
        constructor
        · linarith [Real.pi_pos]
        · exact hyl)
      hy₁
    rw [cos_left_endpoint] at h
    exact h
  · have h := Real.antitoneOn_cos
      (show 2 * Real.pi - y ∈ Set.Icc (0 : ℝ) Real.pi by
        constructor <;> linarith [hy₂, Real.pi_pos])
      (show 2 * Real.pi - Real.pi ∈ Set.Icc (0 : ℝ) Real.pi by
        constructor <;> linarith [Real.pi_pos])
      (by linarith)
    rw [Real.cos_two_pi_sub, Real.cos_pi, cos_right_endpoint] at h
    linarith

theorem cos_bound_transition {y : ℝ}
    (hy : (2 * Real.pi / 3 ≤ y ∧ y ≤ 4 * Real.pi / 3) ∨
      (-4 * Real.pi / 3 ≤ y ∧ y ≤ -2 * Real.pi / 3)) :
    Real.cos y ≤ -(1 / 2 : ℝ) := by
  rcases hy with h | h
  · exact cos_bound_positive h.1 h.2
  · rw [Real.cos_neg]
    apply cos_bound_positive
    · linarith [h.2]
    · linarith [h.1]

end Formalization.EHP.Dependencies.A1CosineIntervalBound
