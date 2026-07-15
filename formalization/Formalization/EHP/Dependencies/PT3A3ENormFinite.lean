import Formalization.EHP.Dependencies.ERealFiniteAE

open scoped ENNReal

namespace Formalization.EHP.Dependencies.PT3A3ENormFinite

open ERealFiniteAE

theorem eRealNorm_ne_top_iff {x : EReal} :
    eRealNorm x ≠ (⊤ : ℝ≥0∞) ↔ x ≠ (⊥ : EReal) ∧ x ≠ (⊤ : EReal) := by
  by_cases hbot : x = (⊥ : EReal) <;> by_cases htop : x = (⊤ : EReal) <;>
    simp [eRealNorm, hbot, htop]

end Formalization.EHP.Dependencies.PT3A3ENormFinite
