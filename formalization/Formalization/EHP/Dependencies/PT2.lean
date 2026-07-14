import Formalization.EHP.GreenBalayage

/-!
# PT2 implementation staging module

This module is an isolated legacy-compatible target for a future proof or
attributed verified import. It contains no theorem assumption and is not
imported by the conditional capacity-one proof. The final target must index
PT2 by the selected PT3/PT1 geometry; see
`dependency-proofs/PT2/adapter-contract.md` and
`formalization/Formalization/EHP/Dependencies/BoundaryRefactor.lean.draft`.
-/

namespace Formalization.EHP.Dependencies.PT2

abbrev Interface (isPolar : Set ℂ → Prop) := GreenBalayage.PT2 isPolar

def implementationTarget (isPolar : Set ℂ → Prop) : Prop :=
  Nonempty (Interface isPolar)

end Formalization.EHP.Dependencies.PT2
