import Formalization.EHP.CapacityOneFourInterfaceDraft
import Formalization.EHP.Dependencies.ExternalBundle
import Formalization.EHP.Dependencies.PT3Subharmonic
import Formalization.EHP.Dependencies.PT1Adapter
import Formalization.EHP.Dependencies.PT2Adapter
import Formalization.EHP.Dependencies.ENTAdapter

/-!
Concise read-only audit overview for the external-dependency boundary.

This file intentionally prints signatures and axiom summaries only. It does
not construct any PT1/PT2/PT3/ENT value and does not enter the main theorem's
Lake import path.
-/

open Formalization.EHP.Dependencies
open Formalization.EHP.Dependencies.RefactoredBoundary

/-! The historical compiled conditional theorem. -/
#check Formalization.EHP.FourInterfaceDraft.capacityOne_conditional_four_interfaces_draft

/-! The intended refactored four-package boundary. -/
#print CapacityOneExternalInputs
#print PT3
#print PT1
#print PT2
#print ENT

/-! Local adapter and consequence axiom summaries. -/
#print axioms PT3Subharmonic.polar_area_zero
#print axioms PT3Subharmonic.finite_polar_union
#print axioms PT1Adapter.toPT1
#print axioms PT2Adapter.toPT2
#print axioms ENT.toRefactoredENT
