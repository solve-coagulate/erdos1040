/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1CauchyTranslationNormIdentity

/-- Translation by `z` identifies the Cauchy-kernel distance with `‖u‖`. -/
theorem translated_norm_identity (z w u : ℂ) (hu : u = w - z) :
    ‖w - z‖ = ‖u‖ := by
  rw [hu]

end Formalization.EHP.Dependencies.A1CauchyTranslationNormIdentity
