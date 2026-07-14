import Formalization.EHP.EntireSeparator

/-!
# ENT implementation staging module

This module is an isolated legacy-compatible target for a future proof or
attributed verified import. It contains no theorem assumption and is not
imported by the conditional capacity-one proof. The source-normalized
constructor is drafted in `ENTAdapter.lean.draft` and
`dependency-proofs/ENT/proof-draft.md`.
-/

namespace Formalization.EHP.Dependencies.ENT

abbrev Interface := EntireSeparator.ENT

def implementationTarget : Prop :=
  Nonempty Interface

end Formalization.EHP.Dependencies.ENT
