import Mathlib.Data.EReal.Basic

namespace Formalization.EHP.Dependencies.PT3A3ERealStrictCoercion

theorem coe_add_lt_coe {r s b : ℝ} (h : r + s < b) :
    (r : EReal) + (s : EReal) < (b : EReal) := by
  rw [← EReal.coe_add]
  exact_mod_cast h

end Formalization.EHP.Dependencies.PT3A3ERealStrictCoercion
