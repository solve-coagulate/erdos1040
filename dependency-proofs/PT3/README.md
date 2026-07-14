# PT3: polar sets and planar area

## Target

Construct the shared PT3 value with the same polar predicate used by PT1 and
PT2, prove that every polar subset of `ℂ` has zero planar Lebesgue measure,
and prove finite-union closure. The legacy Lean record currently exposes only
the area field; the refactored boundary draft moves finite-union closure into
PT3 so PT2 does not carry a duplicate theorem input.

## Proof work packages

1. Choose and document the exact polar-set definition.
2. Prove equivalence with the convention used by the PT1/PT2 sources.
3. Prove the two-dimensional area-nullness theorem in the Lean measure API.

The complete classical derivation is in [`proof-draft.md`](proof-draft.md).
Its remaining formal dependency is a genuine extended-real subharmonic API;
the current mathlib checkout does not provide that planar theory directly. The
required theorem-shaped API is recorded in [`lean-api-draft.md`](lean-api-draft.md),
the exact constructor boundary is in [`adapter-contract.md`](adapter-contract.md),
and the source q.e./polar convention-equivalence obligation is in
[`polar-convention-equivalence.md`](polar-convention-equivalence.md).
The generic finite-a.e. measure lemma is independently checked in
`formalization/Formalization/EHP/Dependencies/ERealFiniteAE.lean.draft`.
The corresponding proof-order Lean draft is
`formalization/Formalization/EHP/Dependencies/PT3Subharmonic.lean.draft`.
The classical source fields are now isolated in
`PT3SubharmonicSource.lean.draft`; the constructor draft consumes that source
contract and derives the polar, area-nullness, and finite-union outputs.
That draft now also includes the explicit singleton-polar witness from the
extended-real function `log ‖z-a‖`, which is consumed by the A14
harmonic-measure atomlessness route.

The source comparison uses Ransford §§2.5--2.6 for the definition, logarithmic
examples, addition, and local integrability, and §3.5 for the minus-infinity
set/polar convention. The predicate must not be silently changed between
dependencies. An accessible QMUL lecture-note exposition is retained only as
corroborating context; it is not treated as a formally verified source.

The proof-body translation is recorded in
[`implementation-proof-draft.md`](implementation-proof-draft.md). It separates
the four classical subharmonic source facts from the locally constructed
area-nullness, singleton-polar, and finite-union theorems.

The derived `isPolar` predicate is source-independent. The source package is
passed only to the theorems that establish the area, singleton, and finite-
union results, so the Lean definition has no unused source parameter.

The elementary measure layer and the PT3 constructor now compile from an
explicit local extended-real-integrability source contract. No implementation
of the subharmonic source theorem itself is currently claimed.
