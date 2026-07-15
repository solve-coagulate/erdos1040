import Formalization.EHP.Dependencies.PT3SubharmonicCore

namespace Formalization.EHP.Dependencies.PT3A3FiniteSum

theorem add_ne_bot
    {x y : EReal}
    (hx_bot : x ≠ (⊥ : EReal)) (hx_top : x ≠ (⊤ : EReal))
    (hy_bot : y ≠ (⊥ : EReal)) (hy_top : y ≠ (⊤ : EReal)) :
    x + y ≠ (⊥ : EReal) := by
  exact EReal.add_ne_bot_iff.mpr ⟨hx_bot, hy_bot⟩

theorem add_ne_top
    {x y : EReal}
    (hx_bot : x ≠ (⊥ : EReal)) (hx_top : x ≠ (⊤ : EReal))
    (hy_bot : y ≠ (⊥ : EReal)) (hy_top : y ≠ (⊤ : EReal)) :
    x + y ≠ (⊤ : EReal) := by
  exact EReal.add_ne_top hx_top hy_top

end Formalization.EHP.Dependencies.PT3A3FiniteSum
