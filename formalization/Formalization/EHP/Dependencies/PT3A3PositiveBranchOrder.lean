import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3PositiveBranchOrder

def posBranch (x : EReal) : ℝ := max x.toReal 0

theorem monotone_of_finite {a b : EReal}
    (ha_bot : a ≠ (⊥ : EReal)) (ha_top : a ≠ (⊤ : EReal))
    (hb_bot : b ≠ (⊥ : EReal)) (hb_top : b ≠ (⊤ : EReal))
    (hab : a ≤ b) : posBranch a ≤ posBranch b := by
  have htoReal : a.toReal ≤ b.toReal := by
    exact EReal.toReal_le_toReal hab ha_bot hb_top
  exact max_le_max_right 0 htoReal

end Formalization.EHP.Dependencies.PT3A3PositiveBranchOrder
