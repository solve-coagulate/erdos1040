import Formalization.EHP.Dependencies.ERealFiniteAE

open scoped ENNReal

namespace Formalization.EHP.Dependencies.PT3A3ENormEndpoints

open ERealFiniteAE

theorem eRealNorm_eq_top_iff {x : EReal} :
    eRealNorm x = (⊤ : ℝ≥0∞) ↔ x = (⊥ : EReal) ∨ x = (⊤ : EReal) := by
  by_cases h : x = (⊥ : EReal) ∨ x = (⊤ : EReal)
  · simp [eRealNorm, h]
  · simp only [eRealNorm, h, if_false]
    simp

end Formalization.EHP.Dependencies.PT3A3ENormEndpoints
