---
id: "special-case-zero-area-hull"
package: "core"
kind: "research"
status: "proven"
depends_on: []
history: [{"status": "proven", "date": "2026-07-15", "observation": "imported from existing Markdown status"}]
---
# Zero-Area Hull Special Case

## Status

proven

## Evidence type

`conditional-human-assembly`: this short corollary depends on A4/A7 and the
positive-potential endgame. Its depth-first proof tree is
[`zero-area-hull-proof-tree.md`](../dependency-proofs/local-analytic/zero-area-hull-proof-tree.md).

## Statement

If `K` is compact, `cap(K)=1`, and the filled hull `H` has area zero, then
`mu(K)=0`.

## Source

- Source: review note PDF (see `index/source-bibliography.md`)

## Dependencies

- positive-potential conditional theorem

## Notes

Take `nu=omega`, the equilibrium measure. Since `U^omega=0`
quasi-everywhere on `H`, the set `{z in H:U^omega(z)<=0}` is contained in `H`
up to a polar set and has area zero. Thus the hypothesis of
[`atoms/potential-positivity-implies-mu-zero.md`](potential-positivity-implies-mu-zero.md)
holds for every `epsilon>0`, and the conclusion follows.
