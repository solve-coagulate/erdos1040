# ENT: entire separator

## Target

Construct an `EntireSeparator.ENT` value with the exact entire, real-axis,
strip-bound, and positive-real-part-growth fields used by the separator
argument.

The current compiled record retains real-axis reality for source attribution;
the refactored theorem-facing ENT draft drops that adapter-only field after it
has been used to derive positive real-part divergence.

## Proof work packages

1. Extract the exact separator function and constants from the source.
2. Prove entire-ness and reality on the real axis.
3. Prove the rotated-strip bound with the exact region and bound.
4. Prove positive real-part divergence on the positive real axis from the
   source asymptotic. Norm divergence is not an interface obligation.
5. Prove the local circle-average and Taylor lemmas used by the main proof.

The complete source-dependent derivation is in [`proof-draft.md`](proof-draft.md).
The Lean-shaped staging adapter (outside the Lake graph, but directly checked)
is
`formalization/Formalization/EHP/Dependencies/ENTAdapter.lean.draft`; it keeps
the KLR/NPS existence theorem as an explicit source parameter.
The source parameter itself is now isolated in
`ENTSource.lean.draft`; the adapter contains only the elementary asymptotic
conversion and theorem-facing constructors.
The exact source boundary and proof order are recorded in
[`implementation-proof-draft.md`](implementation-proof-draft.md).

The initial source comparison is the construction preceding equation (7) in
Krishnapur--Lundberg--Ramachandran, which attributes the ingredient to
Nazarov--Polterovich--Sodin, *Sign and area in nodal geometry of Laplace
eigenfunctions*, Section 6 (arXiv:math/0402412; DOI
10.1353/ajm.2005.0030). Norm divergence must not be substituted for positive
real-part divergence.

The NPS source cited there is archived in
`raw/references/nazarov-polterovich-sodin-2005.pdf`, with its hash and DOI in
`raw/references/README.md`.

No ENT mathematical implementation is currently claimed; the source package
and adapter wiring have been directly checked.
