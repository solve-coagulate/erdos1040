/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib
import Formalization.EHP.ExternalInputs
import Formalization.EHP.LogPotential

set_option linter.style.header false

open MeasureTheory

/-!
# Capacity and Green-theory boundary

This file names the capacity-theory objects needed by the full capacity-one
formalization. It is a dependency boundary, not a proof of the analytic
claims. The eventual implementation should replace these declarations with
actual Lean definitions/theorems or verified imports.
-/

namespace Formalization.EHP.CapacityGreen

/-- The two geometric objects supplied by a capacity-theory implementation.
Keeping them in an explicit record prevents the final theorem from silently
using a global capacity or hull oracle. -/
structure CapacityGeometry where
  /-- The logarithmic capacity of a compact set. -/
  logCapacity : Set ℂ → ℝ
  /-- The filled polynomial hull of a planar set. -/
  filledHull : Set ℂ → Set ℂ

/-- PT1: equilibrium/Green theory boundary input. -/
structure PT1 where
  /-- The equilibrium measure for the compact input. -/
  equilibriumMeasure : Set ℂ → Measure ℂ
  /-- The equilibrium measure is a probability measure for each compact input. -/
  equilibriumMeasure_isProbability : ∀ K : Set ℂ, IsProbabilityMeasure (equilibriumMeasure K)
  /-- The Green function at infinity for the filled compact. -/
  greenFunction : Set ℂ → ℂ → ℝ
  /-- The domain on which the equilibrium-potential/Green identity is used. -/
  greenDomain : Set ℂ → Set ℂ
  /-- The Green domain lies outside the compact input. -/
  greenDomain_subset_compl : ∀ K : Set ℂ, greenDomain K ⊆ Kᶜ
  /-- The equilibrium potential vanishes q.e. on the compact. -/
  equilibriumPotential_qe :
    ∀ K : Set ℂ,
      ∃ N : Set ℂ, IsPolar N ∧
        ∀ z : ℂ, z ∈ K \ N → logPotential (equilibriumMeasure K) z = 0
  /-- The equilibrium potential identity against the Green function. -/
  equilibriumPotential_eq_green :
    ∀ K : Set ℂ, ∀ z : ℂ, z ∈ greenDomain K →
      logPotential (equilibriumMeasure K) z = greenFunction K z

end Formalization.EHP.CapacityGreen
