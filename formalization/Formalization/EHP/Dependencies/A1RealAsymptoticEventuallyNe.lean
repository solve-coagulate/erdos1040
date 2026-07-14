/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1RealAsymptoticEventuallyNe

/-- Eventual positivity of the real part implies eventual nonvanishing. -/
theorem eventually_ne_zero {E : ℂ → ℂ}
    (hPos : ∀ᶠ x : ℝ in Filter.atTop, 0 < (E x).re) :
    ∀ᶠ x : ℝ in Filter.atTop, E x ≠ 0 := by
  filter_upwards [hPos] with x hx hZero
  rw [hZero] at hx
  simpa using hx

end Formalization.EHP.Dependencies.A1RealAsymptoticEventuallyNe
