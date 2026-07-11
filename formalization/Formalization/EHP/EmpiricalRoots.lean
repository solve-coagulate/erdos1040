/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

/-!
# Finite root measures

This module represents a finite list of complex roots by its counting measure.
Normalization and approximation of an arbitrary measure are later steps; the
present result is the exact finite-atomic integration identity on which those
steps will rely.
-/

open MeasureTheory
open scoped ENNReal

namespace Formalization.EHP

/-- The counting measure of a finite family of complex roots. Repetitions in
`roots` are retained, as required for polynomial root multiplicity. -/
noncomputable def rootCountingMeasure {n : ℕ} (roots : Fin n → ℂ) : Measure ℂ :=
  Measure.sum fun i ↦ (1 : ℝ≥0∞) • Measure.dirac (roots i)

/-- Integrating against the root-counting measure is the finite sum of the
values at the roots, with multiplicities retained. -/
theorem integral_rootCountingMeasure {n : ℕ} {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] (roots : Fin n → ℂ) (f : ℂ → E) :
    ∫ z, f z ∂rootCountingMeasure roots = ∑ i, f (roots i) := by
  rw [rootCountingMeasure]
  rw [integral_sum_dirac (c := fun _ ↦ (1 : ℝ≥0∞)) (x := roots) (f := f) (by simp)]
  simp [tsum_fintype]

end Formalization.EHP
