# Source-text audit for the four dependency packages

## Scope

This investigation records what the archived sources actually state. It is
not a formal proof and does not turn a citation into a Lean inhabitant. The
source PDFs and TeX are archived under `raw/references/`; extraction used the
repository's `scripts/extract-pdf-text.py` workflow.

## ENT

The archived KLR TeX source, immediately before the later upper-bound proof,
states that there is an entire function `E` which is real on the real line,
satisfies

```text
|E(z)| ≤ c₁  when Re z > 0 and |Im z| ≥ π/2,
E(x) ~ exp(exp x) on the real axis.
```

These are exactly the three source clauses represented by
`ENTSource.KLRSource`: `E_realOnReal`, `E_boundedOnStrip`, and
`realAsymptotic`. The Lean adapter's derivation of positive real-part
divergence is local and directly checked. Existence of `E` remains an
external theorem attributed by KLR to NPS Section 6.

## PT1

The archived Saff text gives:

- Definition 1.8: capacity through the Robin constant in the
  `log(1/|z-w|)` convention;
- Theorem 1.9 and the following discussion: equilibrium measure supported on
  the outer boundary and capacity unchanged on the outer boundary;
- Theorem 1.12: `U^{μ_E} ≤ V_E` everywhere and equality q.e. on compact `E`;
- Definition 3.4 and equation (3.1):
  `g_Ω(z,∞) = V_E - U^{μ_E}(z)`, with positivity and the stated asymptotic
  properties in the exterior component.

After negating the source potential, these become the project identities

```text
U_project^{μ_E} = log(cap(E))       q.e. on E,
U_project^{μ_E} = log(cap(E)) + g_Ω  on the exterior.
```

Thus the current capacity-one PT1 target has the correct normalization. The
remaining source-to-Lean work is not a missing citation: it is the exact
construction of the filled hull, equality of the relevant outer domains,
capacity invariance, componentwise canonical-kernel finiteness, and the
shared exceptional-set/null-singleton facts.

## PT2

Saff Section 3, equations (3.14)--(3.16), states that for an open domain with
compact boundary and a measure supported in the domain, the balayaged measure
has the same total mass, is supported on the boundary, and satisfies the
potential identity q.e. on the complement. For an unbounded domain the source
identity has the correction

```text
c = ∫ g_D(w,∞) dμ(w).
```

For `D` equal to the unbounded exterior component and `μ = δ_a`, the source
complement is the whole filled hull and the correction is the Green value at
the pole. Negating the source potential gives the current target

```text
U_project^{ω_{K,a}}(z) = log|z-a| - g_K(a).
```

The source text therefore supports the intended mass/support/domain/sign
route. It does not by itself instantiate the project's exact filled-hull
topology, polar convention, componentwise canonical-kernel finiteness, or
null-singleton conversion fields.

## PT3

The exact Ransford book statements are not archived locally. The working
contract records the required source results: the extended-real subharmonic
API, local integrability away from the identically `-∞` case, the logarithmic
singleton witness, finite-union closure, and the capacity-zero/polar
convention. These remain source obligations and are not treated as supplied
by the accessible corroborating notes.

## Conclusion

The archived-source comparison supports the normalization and domain strategy
of PT1, PT2, and ENT. It does not close the formalization. The authoritative
remaining list is the A1--A15 assumption register; each source-text
confirmation above is deliberately marked separately from Lean compilation
and from a formally verified import.
