# Area Transfer from Potential Convergence

## Status

proven

## Statement

If `v_N -> v` in `L^1(D)` on a finite-area domain `D` and
`area({v<=t})<eta` for some `t>0`, then

`area({v_N<=0})<=eta+(1/t)||v_N-v||_(L^1(D))`

for all sufficiently large `N`.

## Source

- Source: long LaTeX note (see `index/source-bibliography.md`)

## Dependencies

- Chebyshev inequality
- basic measure estimates

## Notes

Indeed,

`{v_N<=0} subset {v<=t} union {|v_N-v|>=t}`.

Apply Chebyshev's inequality to the second set.  This is the cleanest of the
analytic lemmas and has no pointwise-convergence requirement.
