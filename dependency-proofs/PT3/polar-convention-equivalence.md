# PT3 polar/q.e. convention-equivalence draft

## Purpose

PT1 and PT2 sources may state identities “quasi-everywhere,” meaning outside
a set of logarithmic capacity zero, while the shared Lean boundary names a
predicate built from extended-real subharmonic witnesses. The two notions must
be identified explicitly before an exceptional set is accepted by the
adapter.

## Target equivalence

For every planar set `S`, let `Polar_subharmonic(S)` mean

```text
∃ u : ℂ → [-∞,+∞),
  u subharmonic, u not identically -∞,
  S ⊆ {z | u(z) = -∞}.
```

Let `cap_outer(S)` denote the outer logarithmic capacity used by the source
q.e. convention. The required theorem is

```text
Polar_subharmonic(S) ↔ cap_outer(S) = 0.
```

If the cited source defines “polar” directly by the subharmonic witness, only
the translation of its q.e. notation to this predicate is needed. If it
defines q.e. through capacity zero, both directions below are required.

## Direction 1: polar implies capacity zero

Assume `u` is a nontrivial subharmonic witness and
`S ⊆ {u = -∞}`. For every compact `C ⊆ S`, the standard subharmonic
potential theorem gives zero logarithmic capacity to the `-∞` locus inside
`C`; otherwise a finite-capacity compact subset would force the witness to be
finite quasi-everywhere there. Hence every compact subset of `S` has capacity
zero. Taking the supremum over compact subsets gives
`cap_outer(S)=0`.

The exact source theorem may instead state directly that the `-∞` locus of a
nontrivial subharmonic function is polar/capacity-zero. The adapter must
record that theorem and its outer-capacity convention rather than silently
replacing outer capacity by compact capacity.

## Direction 2: capacity zero implies polar

Assume `cap_outer(S)=0`. For each positive integer `n`, choose a nonnegative
subharmonic potential `u_n` whose `-∞` locus contains the relevant compact
approximation to `S` and whose normalization is summable after weighting by
`2^{-n}`. The locally uniformly convergent sum

```text
u = Σ n, 2^(-n) u_n
```

is subharmonic, is not identically `-∞` after fixing a common finite point,
and is `-∞` on `S`. Thus `S` is polar. If the source provides the standard
capacity-zero-to-polar theorem directly, that theorem should be imported with
its exact definition instead of reimplementing this series construction.

This direction is the source-dependent part of A15; it is not established by
the PT3 area-nullness proof alone. Area zero is strictly weaker than
logarithmic capacity zero.

## Translation of q.e. statements

Once the equivalence is available, a source assertion

```text
P(z) = Q(z) quasi-everywhere on D
```

is converted to the Lean witness form by choosing the source exceptional set
`N ⊆ D` with `cap_outer(N)=0`, applying the equivalence to obtain
`isPolar N`, and retaining the same `N` for the identity and integrability
fields. No new exceptional set may be chosen independently for the
integrability statement.

The Lean adapter is indexed by the selected refactored PT3 package. Thus its
target predicate is literally `pt3.isPolar`; it is not a second project
predicate carried as an unrelated field. The only bridge is the explicit
theorem

```text
sourceIsPolar(S) ↔ pt3.isPolar(S).
```

The refactored Lean witness boundary is correspondingly minimal. A
`SourceExtendedQEWitness` contains one source capacity-zero exceptional set,
the extended-real identity on its complement, componentwise finiteness of the
canonical logarithmic kernel, and null singleton mass on that same complement.
The shared kernel adapter derives real Bochner integrability and the
EReal/Bochner equality; those are not duplicated as source assumptions.

This indexing prevents a PT1/PT2 adapter from constructing a named witness
against a different polarity convention than the one consumed by the main
theorem.

## Status

Status: `open`.

The target equivalence and its role in the PT1/PT2 adapters are explicit. The
local witness conversion now compiles against the shared kernel bridge. The
exact source theorem or a local formal proof remains to be supplied, and the
outer-capacity convention must be matched to the source references.

An accessible Ransford coauthored article is archived in
`raw/references/baribeau-ransford-2018-analytic-multifunctions.pdf` as
exploratory context. It is not being used as evidence for the required
capacity-zero equivalence; the final adapter must cite the exact theorem from
Ransford’s *Potential Theory in the Complex Plane* or prove the equivalence
from an explicitly imported capacity API.
