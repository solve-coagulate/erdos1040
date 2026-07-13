import Formalization.EHP.EntireSeparator

/-!
# ENT implementation staging module

This module is an isolated target for a future proof or attributed verified
import. It contains no theorem assumption and is not imported by the
conditional capacity-one proof.
-/

namespace Formalization.EHP.Dependencies.ENT

abbrev Interface := EntireSeparator.ENT

def implementationTarget : Prop :=
  Nonempty Interface

end Formalization.EHP.Dependencies.ENT
