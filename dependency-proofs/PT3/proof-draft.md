# PT3: complete polar-nullness proof draft

## Status and scope

Status: `needs-check`.

This document gives a complete classical proof of the PT3 area-nullness and
finite-union facts from the standard subharmonic definition of polarity. The
Lean core definition is the open-domain, upper-semicontinuous extended-real
definition with no `+∞` values, the circular mean inequality, and explicit
finiteness of both circle-integral parts. The proof is conditional only on the
standard local-integrability, addition, and logarithmic-witness theorems for
that definition. Those are the exact mathematical library obligations for a
future Lean implementation; they are not hidden inside the current `PT3`
interface.

## Definition

Let `S ⊆ ℂ`. Call `S` polar if there is an extended-real-valued subharmonic
function

```text
u : ℂ → [-∞, +∞)
```

which is not identically `-∞` and satisfies

```text
S ⊆ {z : ℂ | u(z) = -∞}.
```

The extended-real codomain, open-domain convention, finite circle means, and
the nontriviality condition are essential. The predicate cannot be replaced
by a degenerate proposition such as `S = ∅`, nor may a totalized `∞ - ∞`
circle mean be used as if it were a genuine integral.

## Lemma 1: local finiteness almost everywhere

**Lemma.** If `u` is subharmonic on a connected open domain `Ω` and is not
identically `-∞` there, then for
every bounded disk `D`, `u` is locally Lebesgue integrable on `D` and is finite
almost everywhere on `D`.

**Proof.** This is the standard local-integrability theorem for subharmonic
functions. A subharmonic function which is not identically `-∞` is locally
integrable as an extended-real function. An `L¹` function is finite almost
everywhere: if the set on which it equals `-∞` had positive measure, its
absolute integral would be infinite. Hence

```text
volume ({z ∈ D | u(z) = -∞}) = 0.
```

This proves the lemma. ∎

The proof uses no assertion about the value assigned by a real-valued
logarithm at zero; it is a theorem about the extended-real subharmonic
function itself.

## Lemma 2: a polar set has zero planar area

**Lemma.** If `S` is polar, then `volume S = 0`.

**Proof.** Choose a witness `u` as in the definition. For each integer
`n ≥ 1`, let `D_n = closedBall(0,n)`. Lemma 1 gives

```text
volume ({z ∈ D_n | u(z) = -∞}) = 0.
```

Because `S` is contained in the `-∞` locus,

```text
S ∩ D_n ⊆ {z ∈ D_n | u(z) = -∞},
```

so monotonicity gives `volume (S ∩ D_n) = 0`. The disks exhaust the plane:
`ℂ = ⋃ n, D_n`. Therefore

```text
S = ⋃ n, (S ∩ D_n),
```

and countable subadditivity yields `volume S = 0`. ∎

This is exactly the current PT3 area field
`∀ S, isPolar S → volume S = 0` once `isPolar` is instantiated with the
definition above. The refactored PT3 boundary also exports the finite-union
closure proved below; the legacy PT2 record currently carries that theorem
locally.

## Lemma 3: finite unions are polar

This is a PT3 theorem in the refactored boundary, even though the main proof
consumes it through PT2.

**Lemma.** If `S` and `T` are polar, then `S ∪ T` is polar.

**Proof.** Let `u` and `v` be nontrivial subharmonic witnesses for `S` and
`T`. By Lemma 1, both functions are finite almost everywhere on any fixed
disk `D` of positive area. The intersection of their full-measure finite
loci in `D` is nonempty, so `u+v` is not identically `-∞`. The sum of two
subharmonic functions which is not identically `-∞` is subharmonic. Finally,

```text
S ∪ T ⊆ {z | u(z) = -∞ or v(z) = -∞}
       ⊆ {z | (u+v)(z) = -∞}.
```

Thus `u+v` is a valid witness for `S ∪ T`. Induction gives the finite-union
statement. ∎

The nontriviality check is included because merely saying “a sum of
subharmonic functions is subharmonic” is insufficient when extended-real
values are allowed.

## Finite-family form used by PT2

For a finite family `S_i` indexed by a finite set `I`, assume
`isPolar (S_i)` for every `i`. Repeated application of Lemma 3 gives

```text
isPolar (⋃ i : I, S_i).
```

This is the proposition required by the legacy
`GreenBalayage.PT2.finitePolarUnion` field and is exported directly by the
refactored PT3 package.
The union is finite; no countable-union closure is being claimed.

## Exact source dependency

The source comparison is split by mathematical role. The local-integrability
and addition statements are used only on the connected domain `ℂ`; the
connected-domain restriction is explicit in the Lean source contract because
global nontriviality is insufficient on a disconnected domain. Ransford,
*Potential Theory in the Complex Plane*, §§2.5--2.6 supplies the classical
extended-real subharmonic convention, the logarithmic example, closure under
nonnegative linear combinations, and local integrability. Ransford §3.5
supplies the minus-infinity-set/polar convention used for q.e. exceptional
sets. The adapter must still state the exact domain, codomain, and convention
for identically `-∞` functions; a citation is not itself a Lean proof.

For accessible corroboration of the local-integrability route, the QMUL LTCC
lecture notes by Boris Khoruzhenko, *Subharmonic Functions*, §§2.5--2.6,
state the same local-integrability theorem and the zero-area consequence:
<https://webspace.maths.qmul.ac.uk/b.khoruzhenko/potential_th_notes%202.pdf>.
These notes are not used as a substitute for the Ransford source or for a
formal proof.

## Lean implementation package

A faithful implementation needs, at minimum:

1. an extended-real subharmonic predicate on planar open sets;
2. local integrability for a non-`-∞` subharmonic function;
3. the consequence “locally integrable implies finite almost everywhere”;
4. countable exhaustion by closed disks;
5. closure of subharmonic functions under finite sums, with the
   non-identically-`-∞` side condition.

The current mathlib checkout does not expose this planar API. Until these
pieces are built or imported with attribution, `PT3` remains a legitimate
explicit dependency. No empty predicate, `axiom`, `sorry`, or pointwise
real-log convention is an acceptable substitute.
