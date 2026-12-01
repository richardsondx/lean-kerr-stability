# lean-kerr-stability

[![Lean](https://github.com/richardsondx/lean-kerr-stability/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-kerr-stability/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.23.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.23.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


This repo states the full nonlinear stability of Kerr black holes in Lean. It proves one small step beyond horizon algebra. The proof of stability stays open.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A statement. It builds on the floor, lean-geometry-pde, and states the full Kerr stability problem. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Statement done. The Lean file proves 7 new theorems. Lean exits 0 with no sorry and no admit. Axioms used are propext, Classical.choice, and Quot.sound only. Judge verdict v01 says DONE. See [verdict-v01.md](verdict-v01.md).

## What Lean has checked

- subextremal_of_param in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): every KerrParam is subextremal, by construction.
- schwarzschild_spin in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): the Schwarzschild parameter has spin zero.
- discriminant_pos_of_param in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): subextremality makes the discriminant positive.
- delta_at_rPlus in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): the outer horizon radius is a zero of Delta.
- rPlus_pos in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): the outer horizon radius is positive.
- toyDecay_le_one in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): the toy power 1/t^2 is at most 1 for t >= 1.
- toyDecay_antitone in [lean/KerrFullStability.lean](lean/KerrFullStability.lean): the toy power decreases as t grows.

Axioms: propext, Classical.choice, Quot.sound only.

The file defines KerrParam with 0 < M and |a| < M as fields. It defines schwarzschild for every positive mass.

## What this project covers

- Subextremality is an input type, with mass M, spin a, 0 < M, and |a| < M.
- Schwarzschild parameters exist for every positive mass.
- Two horizon facts follow from subextremality alone.
- One toy decay bound records the power law shape behind the Hintz rate.

## What this project does not claim

- It does not prove Kerr stability, linear or nonlinear, slow rotation or full range.
- It constructs no spacetime.
- It constructs no Lorentzian metric.
- It states no Einstein vacuum equations.
- It states no asymptotically flat initial data.
- It states no maximal development.
- It states no convergence to a nearby Kerr.
- The toy decay bound says nothing about waves on Kerr. It only records the power law shape behind the Hintz O(t^(-2-epsilon)) rate.
- It claims no open problem as proved.

The first missing step is a Lorentzian metric with a verified Ricci operator, plus a Kerr metric built from it. See [lean/statement.md](lean/statement.md).

## How to build and check it

This project uses Lean 4.23.0 with Mathlib v4.23.0.

Build the whole project:

```bash
lake build
```

Check one file:

```bash
lake env lean lean/KerrFullStability.lean
```

Every file must pass with exit 0. Every file must have no sorry.

## Files

- [lean/KerrFullStability.lean](lean/KerrFullStability.lean): the Lean file, 7 new theorems.
- [lean/statement.md](lean/statement.md): the full nonlinear Kerr stability statement, with sources and dates.
- [lean/astra-design.md](lean/astra-design.md): the design behind the small step.
- [lean/astra-log.md](lean/astra-log.md): the design log.
- [final-report.md](final-report.md): the run report, 25 Nov 2026.
- [check-log.md](check-log.md): the independent checker re-ran Lean and the axiom check, both exit 0.
- [verdict-v01.md](verdict-v01.md): judge verdict, DONE, on pred-kerr-full-stability-v01.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## How it relates to the other projects

This project builds on the floor, [lean-geometry-pde](https://github.com/richardsondx/lean-geometry-pde). It states the full Kerr stability problem. The statement was written before the floor is complete. [lean/statement.md](lean/statement.md) names what is missing.

## Prior work

Mathlib has smooth manifolds and Riemannian geometry. It has no Lorentzian metric definition. This project adds the full stability statement and 7 small theorems.

## References

- Klainerman and Szeftel, 2021. Kerr stability for small angular momentum. arXiv:2104.11857.
- Giorgi, Klainerman, and Szeftel, 2022. Wave equations estimates and the nonlinear stability of slowly rotating Kerr black holes. arXiv:2205.14808.
- Hintz, 2026. Nonlinear stability of subextremal Kerr black holes. arXiv:2606.28253. Preprint.
- Szeftel, 2026. Kerr stability in the full subextremal range. arXiv:2609.40068. Preprint.
- Full detail sits in [lean/statement.md](lean/statement.md).

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-kerr-stability,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-kerr-stability: The Nonlinear Stability of Kerr Black Holes in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-kerr-stability}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
