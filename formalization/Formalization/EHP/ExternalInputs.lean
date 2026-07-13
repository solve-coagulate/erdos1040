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

PT1, PT2, and ENT have dedicated boundary modules of their own; this file
defines the PT3 interface and owns the polar predicate shared by all four
interfaces. Any imported theorem from outside this repository must be
attributed in the module header and in the bibliography or source notes that
govern the import.
-/

namespace Formalization.EHP

namespace ExternalInputs

/-- PT3 boundary input: polar sets have planar area zero. The predicate is a
field of PT3 so PT1, PT2, and PT3 cannot silently use different notions of
polar exceptional set. -/
structure PT3 where
  /-- The standard polar-set predicate used by all four interfaces. -/
  isPolar : Set ℂ → Prop
  /-- Polar sets have planar area zero. -/
  polarSets_have_area_zero : ∀ S : Set ℂ, isPolar S → volume S = 0

end ExternalInputs

end Formalization.EHP
