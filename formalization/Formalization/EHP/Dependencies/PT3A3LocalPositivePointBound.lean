import Mathlib.Data.EReal.Basic

namespace PT3A3LocalPositivePointBound

open scoped ENNReal

theorem exists_real_upper_bound {x : EReal} (hx : x ≠ (⊤ : EReal)) :
    ∃ m : ℝ, x ≤ (m : EReal) := by
  exact ⟨x.toReal, EReal.le_coe_toReal hx⟩

end PT3A3LocalPositivePointBound
