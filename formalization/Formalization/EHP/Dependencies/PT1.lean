import Formalization.EHP.CapacityGreen

/-!
# PT1 implementation staging module

This module is an isolated target for a future proof or attributed verified
import. It contains no theorem assumption and is not imported by the
conditional capacity-one proof.
-/

namespace Formalization.EHP.Dependencies.PT1

abbrev Interface (isPolar : Set ℂ → Prop) := CapacityGreen.PT1 isPolar

def implementationTarget (isPolar : Set ℂ → Prop) : Prop :=
  Nonempty (Interface isPolar)

end Formalization.EHP.Dependencies.PT1
