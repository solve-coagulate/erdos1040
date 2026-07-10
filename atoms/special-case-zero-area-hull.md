# Zero-Area Hull Special Case

## Status

proven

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
