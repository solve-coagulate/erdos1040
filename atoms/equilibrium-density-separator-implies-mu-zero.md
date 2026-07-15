---
id: "equilibrium-density-separator-implies-mu-zero"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Bounded Equilibrium-Density Separator Implies Zero Lemniscate Area

## Status

proven

## Evidence type

conditional-human-assembly; see the
[depth-first proof tree](../dependency-proofs/local-analytic/equilibrium-density-separator-proof-tree.md).
The displayed reduction is not a closed local proof and does not establish
existence of the bounded-density separators.

## Statement

Let `K subset C` be compact with `cap(K)=1`, let `H=bK`, and let `omega` be
the equilibrium measure. Suppose that for every `epsilon>0` there is a real
function `s in L^infinity(omega)` such that

`area({z in H:U^(s omega)(z)<=0})<epsilon`.

Then `mu(K)=0`.

## Source

- Independent abstraction of the disk/circle construction of Pendyala (2026)
  and the smooth-boundary construction of Krishnapur--Lundberg--Ramachandran
  (2025). See
  [`investigations/2026-07-10-faber-separator-transfer-audit.md`](../investigations/2026-07-10-faber-separator-transfer-audit.md).

## Dependencies

- equilibrium potential `U^omega=0` quasi-everywhere on `H`
- [`atoms/potential-positivity-implies-mu-zero.md`](potential-positivity-implies-mu-zero.md)

## Notes

Fix `epsilon` and choose `s` as in the hypothesis. Take a constant
`M>||s||_(L^infinity(omega))` and set

`nu=(M+s)omega`.

This is a finite positive measure supported on `K`. Since polar sets have
zero planar area and `U^omega=0` quasi-everywhere on `H`, one has

`U^nu=U^(s omega)`

almost everywhere on `H`. Thus `nu` satisfies the hypothesis of the proved
positive-potential conditional theorem, which gives `mu(K)=0`.

This packages the missing construction as a bounded-density separator relative
to equilibrium measure. It is a sufficient condition, not an assertion that
such separators exist for every compact `K`.
