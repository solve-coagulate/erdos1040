# Green-Level Root-Sweeping Estimate

## Status

needs-check

## Statement

Suppose `a_1, ..., a_n` lie in the Green level set `H_t`, and let `beta = sum_j beta_{a_j}` be the sum of their swept measures. If the balayage potential identity holds, then on `H` quasi-everywhere,

`U^beta(z) = log|P(z)| - sum_j g(a_j) >= log|P(z)| - n t`,

where `P(z)=prod_j (z-a_j)`.

## Source

- Source: review note PDF, Green-level route (see `index/source-bibliography.md`)

## Dependencies

- green-level set capacity scaling
- balayage potential identity

## Notes

This is the quantitative bridge from polynomials with roots in `H_t` to a positive measure supported on the chosen sweep target. It does not by itself provide the required area estimate.
