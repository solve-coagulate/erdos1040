import Formalization.EHP.CapacityGreen

/-!
# PT1 implementation staging module

This module is an isolated legacy-compatible target for a future proof or
attributed verified import. It contains no theorem assumption and is not
imported by the conditional capacity-one proof. The source contract and
constructor obligations are documented in
`dependency-proofs/PT1/adapter-contract.md` and `proof-draft.md`; this alias
must not be mistaken for an implementation.
-/

namespace Formalization.EHP.Dependencies.PT1

abbrev Interface (isPolar : Set ℂ → Prop) := CapacityGreen.PT1 isPolar

def implementationTarget (isPolar : Set ℂ → Prop) : Prop :=
  Nonempty (Interface isPolar)

end Formalization.EHP.Dependencies.PT1
