import Formalization.EHP.ExternalInputs

/-!
# PT3 implementation staging module

This module is an isolated legacy-compatible target for a future proof or
attributed verified import. It contains no theorem assumption and is not
imported by the conditional capacity-one proof. The required subharmonic API
and area proof are documented in
`dependency-proofs/PT3/lean-api-draft.md`, `adapter-contract.md`, and
`proof-draft.md`. The refactored target also exports finite-polar-union
closure so PT2 does not carry a duplicate theorem input.
-/

namespace Formalization.EHP.Dependencies.PT3

abbrev Interface := ExternalInputs.PT3

def implementationTarget : Prop :=
  Nonempty Interface

end Formalization.EHP.Dependencies.PT3
