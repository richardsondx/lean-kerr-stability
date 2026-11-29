# lean-kerr-stability

Part of **Physics in Lean**, a series of Mathlib libraries for physics. The program hub is [physics-in-lean](https://github.com/richardsondx/physics-in-lean) (private).

## Scope, stated plainly

This repo states the full nonlinear stability of Kerr black holes in Lean, and proves one small step beyond horizon algebra.

`lean/KerrFullStability.lean` makes subextremality an input type (mass M, spin a, with `0 < M` and `|a| < M`), shows the type holds Schwarzschild parameters for every positive mass, re-derives the two horizon facts that follow from subextremality alone, and proves one labelled toy decay bound: the pure power `1 / t^2` is at most 1 and decreasing for `t >= 1`.

It proves 7 new theorems. Lean exits 0, no sorry, no admit. Axioms used are propext, Classical.choice, and Quot.sound only.

## What it does not do

- It does **not** prove Kerr stability, linear or nonlinear, slow rotation or full range.
- It constructs no spacetime, no Lorentzian metric, no Einstein vacuum equations, no asymptotically flat initial data, no maximal development, and no convergence to a nearby Kerr.
- The toy decay bound says nothing about waves on Kerr. It only records the power-law shape behind the Hintz O(t^(-2-epsilon)) rate.
- It claims no open problem as proved.

The first missing step is a Lorentzian metric with a verified Ricci operator, plus a Kerr metric built from it. See `lean/statement.md`.

## Files

- `lean/KerrFullStability.lean`: the Lean file, 7 new theorems.
- `lean/statement.md`: the full nonlinear Kerr stability statement, with sources and dates.
- `lean/astra-design.md`: the design behind the small step.
- `lean/astra-log.md`: the design log.
- `final-report.md`: the run report, 25 Nov 2026.
- `check-log.md`: the independent checker re-ran Lean and the axiom check, both exit 0.
- `verdict-v01.md`: judge verdict, DONE, on pred-kerr-full-stability-v01.

## How to check it

Baseline: Lean 4.23.0, Mathlib v4.23.0.

```bash
lake build
```

Or check the single file with the project environment:

```bash
lake env lean lean/KerrFullStability.lean
```
