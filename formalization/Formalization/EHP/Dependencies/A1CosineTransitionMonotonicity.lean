/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1CosineTransitionMonotonicity

theorem cos_antitone_on_left {x y : ℝ}
    (hx : 2 * Real.pi / 3 ≤ x) (hy : y ≤ Real.pi) (hxy : x ≤ y) :
    Real.cos y ≤ Real.cos x := by
  exact Real.antitoneOn_cos
    (show x ∈ Set.Icc (0 : ℝ) Real.pi by
      constructor
      · linarith [Real.pi_pos]
      · exact hxy.trans hy)
    (show y ∈ Set.Icc (0 : ℝ) Real.pi by
      constructor
      · linarith [Real.pi_pos]
      · exact hy)
    hxy

theorem cos_monotone_on_right {x y : ℝ}
    (hx : Real.pi ≤ x) (hy : y ≤ 4 * Real.pi / 3) (hxy : x ≤ y) :
    Real.cos x ≤ Real.cos y := by
  rw [← Real.cos_two_pi_sub x, ← Real.cos_two_pi_sub y]
  exact Real.antitoneOn_cos
    (show 2 * Real.pi - y ∈ Set.Icc (0 : ℝ) Real.pi by
      constructor
      · linarith [hy, Real.pi_pos]
      · linarith [hy])
    (show 2 * Real.pi - x ∈ Set.Icc (0 : ℝ) Real.pi by
      constructor
      · linarith [hx, Real.pi_pos]
      · linarith [hx])
    (by linarith)

end Formalization.EHP.Dependencies.A1CosineTransitionMonotonicity
