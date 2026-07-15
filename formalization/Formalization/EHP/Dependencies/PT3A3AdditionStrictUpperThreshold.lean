import Mathlib.Data.EReal.Basic

namespace Formalization.EHP.Dependencies.PT3A3AdditionStrictUpperThreshold

theorem exists_strict_real_upper_bound {x : EReal} (hx : x ≠ (⊤ : EReal)) :
    ∃ m : ℝ, x < (m : EReal) := by
  have hxt : x < (⊤ : EReal) := lt_top_iff_ne_top.mpr hx
  obtain ⟨m, hxm, _⟩ := EReal.lt_iff_exists_real_btwn.mp hxt
  exact ⟨m, hxm⟩

end Formalization.EHP.Dependencies.PT3A3AdditionStrictUpperThreshold
