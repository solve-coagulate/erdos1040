/-
Copyright (c) 2026 Erdős capacity-one workbench contributors. All rights reserved.
Authors: Erdős capacity-one workbench contributors
-/

import Formalization.EHP.CapacityOneFourInterfaceDraft

/-!
# Capacity-one audit overview

This is a read-only audit entry point. It is intentionally not imported by the
normal `Formalization` target, so ordinary builds do not emit this overview.
Run it directly with:

```text
lake env lean Formalization/EHP/CapacityOneAudit.lean
```

The output separates two questions:

* the theorem's explicit mathematical input boundary;
* the foundational Lean axioms used by its proof term.

The module contains no axioms and no proof shortcuts.
-/

open Formalization.EHP
open Formalization.EHP.FourInterfaceDraft

/-! A deliberately degenerate PT1 model used only as a non-vacuity sanity
check. Its capacity is constantly zero, so the capacity-one hypotheses make
the analytic fields vacuous; the geometric fields are still populated. This
shows that the corrected PT1 structure is not empty for the old empty-set
probability/support reason. It is not an implementation of real capacity. -/
noncomputable def degeneratePT1 (isPolar : Set ℂ → Prop) : CapacityGreen.PT1 isPolar where
  capacity := fun _ => 0
  filledHull := closure
  filledHull_isCompact := by
    intro K hK
    simpa [hK.isClosed.closure_eq] using hK
  subset_filledHull := by
    intro K
    exact subset_closure
  frontier_filledHull_subset := by
    intro K hK
    simpa [hK.isClosed.closure_eq] using
      (frontier_subset_closure : frontier K ⊆ closure K)
  capacity_filledHull := by
    intro K hK
    rfl
  equilibriumMeasure := fun _ => 0
  equilibriumMeasure_isProbability := by
    intro K hK hcap
    norm_num at hcap
  equilibriumMeasure_supportedOnK := by
    intro K hK hcap
    norm_num at hcap
  greenFunction := fun _ _ => 1
  greenDomain := fun K => (closure K)ᶜ
  greenDomain_eq_filledHull_compl := by
    intro K
    rfl
  greenDomain_subset_compl := by
    intro K z hz hzK
    exact hz (subset_closure hzK)
  greenFunction_pos_on_compl := by
    intro K hK hcap z hz
    norm_num
  greenFunction_continuousOn_compl := by
    intro K hK hcap
    fun_prop
  equilibriumPotential_qe := by
    intro K hK hcap
    norm_num at hcap
  equilibriumPotential_filledHull_qe := by
    intro K hK hcap
    norm_num at hcap
  equilibriumPotential_filledHull_qe_integrable := by
    intro K hK hcap
    norm_num at hcap
  equilibriumPotential_eq_green := by
    intro K hK hcap
    norm_num at hcap

theorem pt1_sanity_nonempty :
    Nonempty (CapacityGreen.PT1 (fun _ : Set ℂ => False)) :=
  ⟨degeneratePT1 (fun _ : Set ℂ => False)⟩

#check pt1_sanity_nonempty
#print axioms degeneratePT1
#print axioms frontier_subset_closure
#print axioms IsCompact.isClosed
#print axioms pt1_sanity_nonempty

/-! The target and its explicit external-input bundle. -/
#print Formalization.EHP.FourInterfaceDraft.capacityOne_conditional_four_interfaces_draft
#print Formalization.EHP.strictLemniscateArea
#print Formalization.EHP.strictLemniscateInfimum
#print Formalization.EHP.capacityOneFourInterfaceStatement
#print Formalization.EHP.CapacityOneExternalInputs

/-! An unfolded audit theorem makes the quantified target visible without
requiring the reader to unfold a proposition-valued definition by hand. -/
theorem capacityOne_conditional_four_interfaces_expanded
    (external : CapacityOneExternalInputs) :
    ∀ K : Set ℂ, IsCompact K → external.pt1.capacity K = 1 →
      strictLemniscateInfimum K = 0 := by
  intro K hK hcap
  exact FourInterfaceDraft.capacityOne_conditional_four_interfaces_draft
    external K hK hcap

#print capacityOne_conditional_four_interfaces_expanded

/-! The four externally supplied theorem interfaces. -/
#print Formalization.EHP.CapacityGreen.PT1
#print Formalization.EHP.GreenBalayage.PT2
#print Formalization.EHP.ExternalInputs.PT3
#print Formalization.EHP.EntireSeparator.ENT

/-! Foundational axioms used by the closed proof term. -/
#print axioms
  Formalization.EHP.FourInterfaceDraft.capacityOne_conditional_four_interfaces_draft
#print axioms capacityOne_conditional_four_interfaces_expanded
