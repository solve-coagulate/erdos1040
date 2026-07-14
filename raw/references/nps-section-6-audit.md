# NPS Section 6 provenance audit

## Source

F. Nazarov, L. Polterovich, and M. Sodin, *Sign and area in nodal geometry
of Laplace eigenfunctions*, American Journal of Mathematics 127 (2005),
879–910; arXiv:math/0402412; DOI 10.1353/ajm.2005.0030.

The archived PDF is `nazarov-polterovich-sodin-2005.pdf`; its SHA-256 is
recorded in [`README.md`](README.md).

## Section 6.1 anchors

The relevant construction is on PDF pages 26–27, in the proof of Theorem 6.1.
The paper constructs an entire function by correcting a cut-off version of
the double exponential with a Cauchy-transform/∂-bar term. The displayed
estimates are:

```text
|E(z)| ≤ c₄ outside the right semi-strip Π₊,
|E(z) - exp(exp z)| ≤ c₄ inside Π₊.
```

The paper then translates the function, subtracts its value at the selected
real point, and obtains the separator used for harmonic-polynomial
approximation. The later Taylor-tail estimate is part of the NPS quantitative
argument, not an additional field of this project’s ENT interface.

## Boundary comparison

The exact project ENT contract is taken from KLR’s paragraph immediately
before equation (7): entire regularity, reality on the real axis, boundedness
in the region `Re z > 0` and `|Im z| ≥ π/2`, and real-axis asymptotic
`E(x) ~ exp(exp x)`. KLR attributes the underlying construction to NPS.

Therefore the source boundary is deliberately split:

1. NPS Section 6 is archived provenance for the construction mechanism and
   its strip/double-exponential estimates;
2. KLR supplies the exact normalized statement consumed by ENT;
3. the local ENT adapter proves only the elementary implication from the
   real asymptotic to positive real-part divergence.

The NPS estimates alone are not silently treated as a literal proof of every
KLR field. In particular, any formal adapter must still verify the real-axis
symmetry/reality and the exact translated strip normalization.

## Status

`needs-check`: provenance is archived and the source boundary is explicit;
the NPS/KLR normalization transfer is not formally verified.
