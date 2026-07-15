import Mathlib

namespace Formalization.EHP.Dependencies.PT3A3AdditionUSCThresholdSplitNegativeMargin

theorem exists_negative_margin {s b : ℝ} :
    ∃ r : ℝ, r + s < b ∧ (⊥ : EReal) < (r : EReal) := by
  refine ⟨b - s - 1, ?_, EReal.bot_lt_coe _⟩
  linarith

end Formalization.EHP.Dependencies.PT3A3AdditionUSCThresholdSplitNegativeMargin
