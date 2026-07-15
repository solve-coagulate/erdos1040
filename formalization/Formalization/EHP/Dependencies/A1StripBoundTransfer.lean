/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1StripBoundTransfer

/-- A bound on the complement of the NPS central strip gives the project
strip bound, with the endpoint `|Im z| = π/2` included. -/
theorem target_bound_of_complement_bound {E : ℂ → ℂ} {c : ℝ}
    (hbound : ∀ z : ℂ, z.re ≤ 0 ∨ Real.pi / 2 ≤ |z.im| → ‖E z‖ ≤ c)
    {z : ℂ} (hzre : 0 < z.re) (hzim : Real.pi / 2 ≤ |z.im|) :
    ‖E z‖ ≤ c := by
  exact hbound z (Or.inr hzim)

end Formalization.EHP.Dependencies.A1StripBoundTransfer
