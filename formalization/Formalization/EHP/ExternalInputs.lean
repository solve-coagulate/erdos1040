/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/
import Mathlib

set_option linter.style.header false

open MeasureTheory

/-!
# Explicit external inputs for the capacity-one theorem

This module is a dependency boundary, not a proof. It makes the remaining
classical inputs explicit in Lean so the final capacity-one theorem cannot
silently absorb them as hidden assumptions.

PT1, PT2, and ENT now have dedicated boundary modules of their own; this file
keeps only the remaining generic placeholder needed by the final theorem.
Any imported theorem from outside this repository must be attributed in the
module header and in the bibliography or source notes that govern the import.
-/

namespace Formalization.EHP

/-- The predicate that will eventually mark a set as polar. This is an
interface placeholder, not a proof. The intended mathematical notion is the
standard logarithmic-potential notion; the PT3 nullness result is attributed
to Ransford, *Potential Theory in the Complex Plane*, §3.5 in
`index/lean-formalization-map.md`. -/
axiom IsPolar : Set ℂ → Prop

namespace ExternalInputs

/-- PT3 boundary input: polar sets have planar area zero. -/
structure PT3 where
  /-- Polar sets have planar area zero. -/
  polarSets_have_area_zero : ∀ S : Set ℂ, IsPolar S → volume S = 0

end ExternalInputs

end Formalization.EHP
