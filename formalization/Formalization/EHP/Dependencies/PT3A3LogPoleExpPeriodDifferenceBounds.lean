import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3LogPoleExpPeriodDifferenceBounds

theorem strict_bounds {t₁ t₂ π : ℝ} (hπ : 0 < π)
    (ht₁₀ : 0 ≤ t₁) (ht₁₂ : t₁ < 2 * π)
    (ht₂₀ : 0 ≤ t₂) (ht₂₂ : t₂ < 2 * π) :
    -2 * π < t₁ - t₂ ∧ t₁ - t₂ < 2 * π := by
  constructor <;> linarith

end Formalization.EHP.Dependencies.PT3A3LogPoleExpPeriodDifferenceBounds
