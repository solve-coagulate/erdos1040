/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

/-!
# Logarithmic potentials

This module gives the Lean-facing definition of the planar logarithmic
potential used by the capacity-one endgame. It is intentionally lightweight:
the point here is to provide the real formula against which PT1/PT2 can be
stated, not to prove the potential-theory theorems themselves.
-/

open MeasureTheory

namespace Formalization.EHP

/-- The logarithmic potential of a finite positive Borel measure on the
complex plane. -/
noncomputable def logPotential (μ : Measure ℂ) (z : ℂ) : ℝ :=
  ∫ w, Real.log ‖z - w‖ ∂μ

/-- The logarithmic potential is the integral of the logarithmic kernel. -/
theorem logPotential_eq_integral (μ : Measure ℂ) (z : ℂ) :
    logPotential μ z = ∫ w, Real.log ‖z - w‖ ∂μ := rfl

/-- Potentials can also be evaluated on a restricted measure. -/
theorem logPotential_restrict (μ : Measure ℂ) (s : Set ℂ) (z : ℂ) :
    logPotential (μ.restrict s) z = ∫ w, Real.log ‖z - w‖ ∂(μ.restrict s) := rfl

end Formalization.EHP
