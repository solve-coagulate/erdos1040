# Positive Potential Implies Zero Lemniscate Area

## Status

needs-check

## Statement

Let `K` be compact with `cap(K)=1` and `H` its filled polynomial hull. Assume that, for every `epsilon > 0`, there is a finite positive measure `nu` supported on `K` such that

`area({z in H : U^nu(z) <= 0}) < epsilon`.

Assuming the exterior-buffer and root-counting approximation lemmas, this implies `mu(K)=0`.

## Source

- Source: review note PDF (see `index/source-bibliography.md`)

## Dependencies

- exterior buffer
- root-counting approximation
- area transfer
- normalization issue

## Notes

This is the surviving conditional reduction from the review note. It avoids the failed common-core/corridor route. The implication is useful only after the stated analytic dependencies are verified in the required generality.
