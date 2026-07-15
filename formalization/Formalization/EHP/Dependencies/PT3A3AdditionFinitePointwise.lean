import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionFinitePointwise

theorem toReal_add_of_ne_endpoints {x y : EReal}
    (hx_bot : x ≠ (⊥ : EReal)) (hx_top : x ≠ (⊤ : EReal))
    (hy_bot : y ≠ (⊥ : EReal)) (hy_top : y ≠ (⊤ : EReal)) :
    (x + y).toReal = x.toReal + y.toReal := by
  exact EReal.toReal_add hx_top hx_bot hy_top hy_bot

end Formalization.EHP.Dependencies.PT3A3AdditionFinitePointwise
