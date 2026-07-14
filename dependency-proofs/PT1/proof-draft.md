# PT1: complete equilibrium and Green theory proof draft

## Status and scope

Status: `needs-check`.

This is a complete derivation of the current PT1 fields from a named
source-theorem package. It makes every use of compactness, capacity one,
filled hulls, equilibrium measures, and Green functions explicit. The source
theorems are standard logarithmic potential theory, but they are not Lean
theorems in this repository yet.

## Conventions and objects

For a finite positive Borel measure `μ` on `ℂ`, use

```text
U^μ(z) = ∫ log |z-w| dμ(w).
```

Let `K` be compact and write `H = filledHull(K)`, the union of `K` with all
bounded components of `ℂ \ K`. Let `Ω = ℂ \ H`.

Capacity is normalized so that the Frostman constant is `log cap(K)`. The
source convention using `log(1/|z-w|)` has the opposite sign; every source
identity below is converted before it is used.

## Source theorem package

The adapter is allowed the following named classical results, and no others.

**G1 (hull geometry).** For compact `K`, `H` is compact, `K ⊆ H`, and
`frontier(H) ⊆ K`.

**G2 (capacity invariance).** For compact `K`, `cap(H) = cap(K)`.

**G3 (equilibrium measure).** If `cap(H) > 0`, the compact set `H` has a
probability equilibrium measure `ω_H` supported on its outer boundary
`frontier(exterior(H))`. The geometry source supplies
`frontier(exterior(H)) ⊆ frontier(H)`. For the PT1 value attached to `K`, define

```text
ω_K := ω_{H(K)}.
```

Since `frontier(exterior(H)) ⊆ frontier(H) ⊆ K`, this measure is also
supported on `K`. This choice
is important: it lets Frostman's theorem be applied directly to the filled
hull, rather than requiring a separate continuation argument through its
bounded complementary components.

**G4 (Frostman identity on the filled hull).** Apply Saff, Theorem 1.12,
directly to the compact set `H`, not merely to `K`. After the sign conversion,

```text
U^{ω_K} = log cap(H)       q.e. on H.
```

G2 rewrites `cap(H)=cap(K)`, so this is the required identity on the whole
filled hull. The exceptional-set convention is carried through the sign
conversion without changing the named polar set.

**G5 (exterior identity).** On the exterior domain, the Green definition and
the potential normalization give

```text
U^{ω_K} = log cap(K)+g_K   on Ω.
```

The exact domain and regularity hypotheses are part of the source audit.

**G6 (Green regularity).** Saff, Definition 3.4 and (3.1), together with the
following Green-function discussion, identify the Green function on the
unbounded component, give its positivity, and fix its normalization at
infinity. A separate hull/domain lemma identifies this component with
`Ω = ℂ \ H` and supplies continuity on the exterior domain.

**G7 (kernel integrability).** The equilibrium logarithmic kernel is
integrable at every point of `H` outside the same exceptional set selected in
G4. When the source Frostman theorem is stated for the genuine finite
extended-real potential, the local componentwise-finiteness lemma in
[`../potential-kernel-integrability.md`](../potential-kernel-integrability.md),
provided the equilibrium measure is singleton-null. It is still stated as an
existence of a *single* set `N_K` carrying both the q.e. identity and the
integrability conclusion.

G7 is deliberately stated as a single-set theorem. The refactored Lean
boundary now exposes the exceptional set by name in
`ExtendedQEPotentialWitness`, and binds the q.e. identity, componentwise
kernel finiteness, and atomlessness to that same complement. The remaining
task is therefore source validation or formal proof of this bundled theorem,
not repair of a `Classical.choose` mismatch.

## Derivation of PT1

Define the PT1 `capacity` and `filledHull` fields by the classical objects
above. Define `greenDomain K := (filledHull K)ᶜ` and define `greenFunction K`
to be `g_K` on compact positive-capacity inputs. Outside the domain on which
the source theorem is needed, choose any total extension; none of the
capacity-one fields below may use such an extension.

For compact `K`, G1 gives:

```text
IsCompact (filledHull K),
K ⊆ filledHull K,
frontier (filledHull K) ⊆ K.
```

G2 gives `capacity (filledHull K) = capacity K`, which is the capacity
invariance field.

Now assume `IsCompact K` and `capacity K = 1`. G2 gives `cap(H)=1`, so G3
applied to `H` gives a probability equilibrium measure `ω_H`; by definition
this is `ω_K`, and the outer-boundary inclusion from G1 transfers its support
to `K`, proving the two measure fields in PT1.

Since `log 1 = 0`, G4 and G5 specialize to

```text
U^{ω_K}(z) = 0 q.e. on H,
U^{ω_K}(z) = g_K(z) on Ω.
```

Restricting the first identity from `H` to `K` gives
the corresponding restriction consequence, while the refactored
`equilibriumPotentialWitness` keeps the identity on `H` together with the
matching integrability and extended-real/Bochner conversion in one named
record. G5 proves exterior positivity, exterior continuity, and the
identification of the Green domain.

This establishes every PT1 field from G1--G7. In particular, there is no
independent filled-hull continuation assumption in the PT1 adapter: the
Frostman theorem is applied to `H` from the outset.

## Normalization check

The constant cannot be dropped before the capacity-one hypothesis is used.
For arbitrary positive-capacity `K`, the correct identities are

```text
U^{ω_K} = log cap(K)       q.e. on H,
U^{ω_K} = log cap(K)+g_K   on Ω.
```

Thus a source theorem stated with `U=0` or `U=g_K` for all compact sets does
not instantiate PT1; it has either already normalized to capacity one or uses
a shifted potential. This check is part of the adapter proof, not editorial
decoration.

## Exact formalization blockers

1. The project has no independent definitions and theorems for planar
   logarithmic capacity, filled hulls, equilibrium measures, or Green
   functions.
2. The current `logPotential` is real-valued and uses `Real.log ‖z-w‖`, whose
   Lean value at zero is not the extended-real value `-∞`. A formal adapter
   must either use an extended-real potential or prove hypotheses (for
   example, suitable non-atomicity and a.e. avoidance of atoms) that make the
   real-valued representation semantically faithful on every field where it
   is used. It must not identify `Real.log 0 = 0` with logarithmic potential
   theory.
3. The q.e. identity and integrability fields must share a named exceptional
   set. The local componentwise-finiteness bridge derives the second field
   only after the source extended-real semantics, canonical kernel finiteness,
   and singleton-null theorem have been supplied.
4. The adapter must verify that the equilibrium measure is defined for `H`
   and that filling preserves its capacity and exterior domain. This is why
   the PT1 value is defined using `ω_{H(K)}`, not a measure attached to `K`
   followed by an informal continuation step.

Until these obligations are met, PT1 remains an attributed conditional input,
not a proved Lean dependency.
