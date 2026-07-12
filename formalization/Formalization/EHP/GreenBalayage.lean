/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib
import Formalization.EHP.CapacityGreen
import Formalization.EHP.ExternalInputs
import Formalization.EHP.LogPotential

set_option linter.style.header false

open MeasureTheory

/-!
# Green balayage boundary

This file names the balayage inputs required by the capacity-one proof. It is
an explicit boundary module, not a proof of the balayage theorem itself.
-/

namespace Formalization.EHP.GreenBalayage

/-- PT2: one-pole exterior balayage boundary input. -/
structure PT2 where
  /-- Harmonic measure for the exterior domain of a filled compact. -/
  harmonicMeasure : Set ℂ → ℂ → Measure ℂ
  /-- The harmonic measure is a probability measure at each exterior pole. -/
  harmonicMeasure_isProbability :
    ∀ (_pt1 : CapacityGreen.PT1) (K : Set ℂ) (a : ℂ),
      IsProbabilityMeasure (harmonicMeasure K a)
  /-- The balayage potential identity holds q.e. on the compact. -/
  balayagePotential_qe :
    ∀ (pt1 : CapacityGreen.PT1) (K : Set ℂ) (a : ℂ),
      ∃ N : Set ℂ, IsPolar N ∧
        ∀ z : ℂ, z ∈ K \ N →
          logPotential (harmonicMeasure K a) z =
            Real.log ‖z - a‖ - pt1.greenFunction K a
  /-- Finite polar unions remain polar in the proof boundary vocabulary. -/
  finitePolarUnion :
    ∀ (exceptionalSets : Finset (Set ℂ)),
      (∀ S : Set ℂ, S ∈ exceptionalSets → IsPolar S) →
      IsPolar (⋃ S ∈ exceptionalSets, S)

end Formalization.EHP.GreenBalayage
