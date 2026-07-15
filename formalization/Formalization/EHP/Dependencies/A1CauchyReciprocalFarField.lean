/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1CauchyReciprocalFarField

/-- A reciprocal is at most one on the positive ray starting at one. -/
theorem reciprocal_le_one {a : ℝ} (ha : 1 ≤ a) : 1 / a ≤ 1 := by
  have ha_pos : 0 < a := lt_of_lt_of_le zero_lt_one ha
  rw [div_le_iff₀ ha_pos]
  nlinarith

end Formalization.EHP.Dependencies.A1CauchyReciprocalFarField
