# Truncated-Kernel Minimax

## Status

failed

## What was tried

Use truncated kernels such as max(log|z-a|, -M) and a minimax argument to force positivity with a quantitative margin.

## Why it fails

The source note says the truncation error is not controlled sharply enough by the positive margin, so the argument does not robustly yield the desired area estimate.

## Use going forward

Treat this as superseded by the L1 cone-separation approach unless a sharp quantitative version is proved.

## Source Record

- Long LaTeX note, Sections 7 and 12.3
