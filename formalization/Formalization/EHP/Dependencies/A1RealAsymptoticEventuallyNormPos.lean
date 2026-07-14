/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1RealAsymptoticEventuallyNormPos

/-- Eventual nonvanishing implies eventual positivity of the complex norm. -/
theorem eventually_norm_pos {E : ℂ → ℂ}
    (hNe : ∀ᶠ x : ℝ in Filter.atTop, E x ≠ 0) :
    ∀ᶠ x : ℝ in Filter.atTop, 0 < ‖E x‖ := by
  filter_upwards [hNe] with x hx
  exact norm_pos_iff.mpr hx

end Formalization.EHP.Dependencies.A1RealAsymptoticEventuallyNormPos
