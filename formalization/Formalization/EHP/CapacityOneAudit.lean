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

/-! The target and its explicit external-input bundle. -/
#print Formalization.EHP.FourInterfaceDraft.capacityOne_conditional_four_interfaces_draft
#print Formalization.EHP.CapacityOneExternalInputs

/-! The four externally supplied theorem interfaces. -/
#print Formalization.EHP.CapacityGreen.PT1
#print Formalization.EHP.GreenBalayage.PT2
#print Formalization.EHP.ExternalInputs.PT3
#print Formalization.EHP.EntireSeparator.ENT

/-! Foundational axioms used by the closed proof term. -/
#print axioms
  Formalization.EHP.FourInterfaceDraft.capacityOne_conditional_four_interfaces_draft
