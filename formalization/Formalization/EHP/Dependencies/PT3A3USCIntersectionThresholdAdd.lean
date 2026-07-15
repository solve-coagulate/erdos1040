import Mathlib.Data.EReal.Operations

namespace Formalization.EHP.Dependencies.PT3A3USCIntersectionThresholdAdd

theorem add_lt_add_of_mem_inter {α : Type*} {u v : α → EReal}
    {U V : Set α} {r s : ℝ}
    (hu : ∀ w ∈ U, u w < (r : EReal))
    (hv : ∀ w ∈ V, v w < (s : EReal)) :
    ∀ w ∈ U ∩ V, u w + v w < ((r + s : ℝ) : EReal) := by
  intro w hw
  rw [EReal.coe_add]
  exact EReal.add_lt_add (hu w hw.1) (hv w hw.2)

end Formalization.EHP.Dependencies.PT3A3USCIntersectionThresholdAdd
