import Mathlib.Data.EReal.Basic

namespace Formalization.EHP.Dependencies.PT3A3FiniteRealRepresentative

theorem coe_toReal_of_ne_bot_of_ne_top {x : EReal}
    (hbot : x ≠ (⊥ : EReal)) (htop : x ≠ (⊤ : EReal)) :
    ((x.toReal : ℝ) : EReal) = x := by
  exact EReal.coe_toReal htop hbot

theorem finite_real_order_representative {x y : EReal}
    (hxbot : x ≠ (⊥ : EReal)) (hxtop : x ≠ (⊤ : EReal))
    (hybot : y ≠ (⊥ : EReal)) (hytop : y ≠ (⊤ : EReal)) :
    x < y ↔ x.toReal < y.toReal := by
  rw [← coe_toReal_of_ne_bot_of_ne_top hxbot hxtop,
    ← coe_toReal_of_ne_bot_of_ne_top hybot hytop]
  exact_mod_cast Iff.rfl

end Formalization.EHP.Dependencies.PT3A3FiniteRealRepresentative
