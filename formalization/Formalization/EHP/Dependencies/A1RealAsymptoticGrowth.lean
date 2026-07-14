/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

namespace Formalization.EHP.Dependencies.A1RealAsymptoticGrowth

/- The denominator in the A1 asymptotic diverges along the real axis. -/
theorem exp_exp_tendsto_atTop :
    Filter.Tendsto (fun x : ℝ ↦ Real.exp (Real.exp x)) Filter.atTop Filter.atTop := by
  exact Real.tendsto_exp_atTop.comp Real.tendsto_exp_atTop

end Formalization.EHP.Dependencies.A1RealAsymptoticGrowth
