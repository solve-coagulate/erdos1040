/-
PT2 harmonic-measure staging package.

This source contract isolates probability and support of the exterior
harmonic measure from the separate one-pole balayage identity.
-/

import Mathlib
import Formalization.EHP.Dependencies.PT1Refactored

open MeasureTheory

namespace Formalization.EHP.Dependencies.PT2HarmonicMeasure

open RefactoredBoundary

/- The kernel is only an implicit index inherited through `pt1`; none of the
   harmonic-measure fields inspect the potential kernel. -/
structure Source
    (pt3 : PT3)
    (pt1 : PT1 pt3.isPolar kernel) where
  harmonicMeasure : Set ℂ → ℂ → Measure ℂ
  harmonicMeasure_isProbability :
    ∀ (K : Set ℂ), IsCompact K → pt1.capacity K = 1 →
      ∀ a : ℂ, a ∉ pt1.filledHull K →
        IsProbabilityMeasure (harmonicMeasure K a)
  harmonicMeasure_supportedOnOuterBoundary :
    ∀ (K : Set ℂ), IsCompact K → pt1.capacity K = 1 →
      ∀ a : ℂ, a ∉ pt1.filledHull K →
        harmonicMeasure K a (frontier (pt1.greenDomain K))ᶜ = 0

end Formalization.EHP.Dependencies.PT2HarmonicMeasure
