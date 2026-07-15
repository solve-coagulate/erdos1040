import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3StrictRealMargin

theorem exists_strict_sum_margin {a b c : ℝ} (h : a + b < c) :
    ∃ r s : ℝ, a < r ∧ b < s ∧ r + s < c := by
  refine ⟨a + (c - a - b) / 3, b + (c - a - b) / 3, ?_, ?_, ?_⟩
  · have hgap : 0 < c - a - b := by linarith
    linarith
  · have hgap : 0 < c - a - b := by linarith
    linarith
  · have hgap : 0 < c - a - b := by linarith
    linarith

end Formalization.EHP.Dependencies.PT3A3StrictRealMargin
