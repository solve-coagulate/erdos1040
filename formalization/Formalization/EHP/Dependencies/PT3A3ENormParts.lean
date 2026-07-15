import Formalization.EHP.Dependencies.ERealFiniteAE

open scoped ENNReal

namespace Formalization.EHP.Dependencies.PT3A3ENormParts

open ERealFiniteAE

theorem eRealNorm_le_parts
    {x : EReal} (hx_bot : x ≠ (⊥ : EReal)) (hx_top : x ≠ (⊤ : EReal)) :
    eRealNorm x ≤
      ENNReal.ofReal (max x.toReal 0) +
        ENNReal.ofReal (max (-x.toReal) 0) := by
  simp only [eRealNorm, hx_bot, hx_top, or_false, if_false]
  have hp : 0 ≤ max x.toReal 0 := le_max_right _ _
  have hq : 0 ≤ max (-x.toReal) 0 := le_max_right _ _
  rw [← ENNReal.ofReal_add hp hq]
  have habs : |x.toReal| = max x.toReal 0 + max (-x.toReal) 0 := by
    rcases le_total 0 x.toReal with h | h
    · simp [abs_of_nonneg h, max_eq_left h, max_eq_right (neg_nonpos.mpr h)]
    · simp [abs_of_nonpos h, max_eq_right h, max_eq_left (neg_nonneg.mpr h)]
  exact le_of_eq (congrArg ENNReal.ofReal habs)

end Formalization.EHP.Dependencies.PT3A3ENormParts
