/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

/-!
# Entire-separator boundary

This file names the entire-function separator input used by the external-
circle proof candidate. It records the final analytic separator interface in
Lean without pretending to prove it here.
-/

namespace Formalization.EHP.EntireSeparator

/-- ENT: the entire separator input. -/
structure ENT where
  /-- The separator entire function extracted from the ENT input. -/
  E : ℂ → ℂ
  /-- The separator function is entire. -/
  E_isEntire : Differentiable ℂ E
  /-- The separator is real-valued on the real axis. -/
  E_realOnReal : ∀ x : ℝ, Complex.im (E x) = 0
  /-- The separator is bounded on the strip used in the argument. -/
  stripBound : ℝ
  /-- The separator is bounded on the chosen strip. -/
  E_boundedOnStrip :
    ∀ z : ℂ, 0 < z.re → Real.pi / 2 ≤ |z.im| → ‖E z‖ ≤ stripBound
  /-- The separator diverges along the positive real axis. -/
  E_tendsToInfinity : Filter.Tendsto (fun x : ℝ ↦ ‖E x‖) Filter.atTop Filter.atTop

end Formalization.EHP.EntireSeparator
