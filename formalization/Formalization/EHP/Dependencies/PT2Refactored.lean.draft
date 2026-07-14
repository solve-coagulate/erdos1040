/- Staging refactored PT2 boundary, indexed by selected PT3/PT1. -/

import Mathlib
import Formalization.EHP.Dependencies.RefactoredKernel
import Formalization.EHP.Dependencies.PT3Refactored
import Formalization.EHP.Dependencies.PT1Refactored

open MeasureTheory

namespace Formalization.EHP.Dependencies.RefactoredBoundary

structure PT2 (pt3 : PT3)
    (kernel : PotentialKernel)
    (pt1 : PT1 pt3.isPolar kernel) where
  harmonicMeasure : Set ℂ → ℂ → Measure ℂ
  harmonicMeasure_isProbability :
    ∀ (K : Set ℂ), IsCompact K → pt1.capacity K = 1 →
      ∀ a : ℂ, a ∉ pt1.filledHull K →
        IsProbabilityMeasure (harmonicMeasure K a)
  harmonicMeasure_supportedOnK :
    ∀ (K : Set ℂ), IsCompact K → pt1.capacity K = 1 →
      ∀ a : ℂ, a ∉ pt1.filledHull K →
        harmonicMeasure K a Kᶜ = 0
  balayagePotential :
    ∀ (K : Set ℂ), IsCompact K → pt1.capacity K = 1 →
      ∀ a : ℂ, a ∉ pt1.filledHull K →
        ExtendedQEPotentialWitness pt3.isPolar (harmonicMeasure K a)
          (pt1.filledHull K)
          (kernel.extendedLogPotential (harmonicMeasure K a))
          (fun z ↦
            ((Real.log ‖z - a‖ - pt1.greenFunction K a : ℝ) : EReal))

end Formalization.EHP.Dependencies.RefactoredBoundary
