import Formalization.EHP.ExternalInputs

/-!
# PT3 implementation staging module

This module is an isolated target for a future proof or attributed verified
import. It contains no theorem assumption and is not imported by the
conditional capacity-one proof.
-/

namespace Formalization.EHP.Dependencies.PT3

abbrev Interface := ExternalInputs.PT3

def implementationTarget : Prop :=
  Nonempty Interface

end Formalization.EHP.Dependencies.PT3
