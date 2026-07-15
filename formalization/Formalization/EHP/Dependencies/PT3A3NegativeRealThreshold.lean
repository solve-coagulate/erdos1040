import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3NegativeRealThreshold

theorem exists_threshold_below {s b : ℝ} :
    ∃ r : ℝ, r + s < b := by
  refine ⟨b - s - 1, ?_⟩
  linarith

end Formalization.EHP.Dependencies.PT3A3NegativeRealThreshold
