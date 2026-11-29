# Full nonlinear Kerr stability statement

# Run: stage2-kerr-full-stability-2026-11-25-01
# Date: 25 Nov 2026
# Status: statement only. This file proves nothing in Lean.

## 1. The statement

Let M be the mass. Let a be the spin parameter. Let M be positive.
Subextremal means |a| < M. Slow rotation means |a| << M.
Slow rotation is a separate case. It is much narrower than |a| < M.
The full range is |a| < M. The extremal case |a| = M is excluded.
The case |a| > M is excluded. It has no event horizon.

Start with Kerr initial data with parameters (M, a).
Take initial data that is sufficiently small in a suitable norm.
Small means close to Kerr data. The exact smallness threshold is not a fixed number here.
The data must be asymptotically flat. That means the geometry tends to flat space at large distance.
The data must satisfy the vacuum Einstein equations. Vacuum means Ric(g) = 0.
There is no matter. There is no charge. There is no cosmological constant.

Then the maximal future development exists for all future time.
The spacetime settles down to a nearby Kerr exterior.
The final Kerr has mass M_final and spin a_final.
M_final need not equal M. a_final need not equal a.
The final parameters are close to the initial parameters.
The final state is a member of the Kerr family. It is not Schwarzschild unless a_final is zero.
In Hintz, the decay rate in compact regions is O(t to the power -2 minus epsilon).
The exact decay rate depends on the paper cited below.

## 2. What the range means

The full claim covers every subextremal Kerr black hole, |a| < M.
The slow rotation claim covers only |a| << M.
The slow rotation proof does not cover fast spin.
The two 2026 preprints claim to close that gap.
Those two claims are preprints only as of 25 Nov 2026.
They are not peer reviewed as of 25 Nov 2026.

## 3. Sources, verified 25 Nov 2026

Each abstract below was read on arXiv on 25 Nov 2026.
Each arXiv number and date below matches the arXiv abstract page.

### 3.1 Klainerman and Szeftel, arXiv:2104.11857

Title: Kerr stability for small angular momentum.
Authors: Sergiu Klainerman and Jeremie Szeftel.
Submitted: 24 Apr 2021. Only version v1 is listed on the abstract page.
What it proves: the full unconditional nonlinear stability of the Kerr family for small angular momentum, |a|/m << 1, for asymptotically flat solutions of the Einstein vacuum equations.
Status: peer reviewed. Journal: Pure and Applied Mathematics Quarterly, volume 19, 2023, pages 791 to 1678.
The journal citation was found in a cited reference list, not on the arXiv page itself.
The arXiv page lists 801 pages.

### 3.2 Giorgi, Klainerman and Szeftel, arXiv:2205.14808

Title: Wave equations estimates and the nonlinear stability of slowly rotating Kerr black holes.
Authors: Elena Giorgi, Sergiu Klainerman and Jeremie Szeftel.
Submitted: 30 May 2022. Only version v1 is listed on the abstract page.
What it proves: the nonlinear wave estimates needed to finish the slow rotation proof. It proves Theorems M1 and M2 and the curvature estimates of Theorem M8, which were stated without proof in arXiv:2104.11857. Together with arXiv:2104.11857 and the GCM papers and Shen, it completes the proof of the main theorem for |a|/m << 1.
Status: peer reviewed. Journal: Pure and Applied Mathematics Quarterly, volume 20, issue 7, 2024, pages 2865 to 3849.
The journal citation was found on the author publication list of Elena Giorgi at Columbia University.

### 3.3 Hintz, arXiv:2606.28253

Title: Nonlinear stability of subextremal Kerr black holes.
Author: Peter Hintz.
Submitted: 26 Jun 2026, version v1. Last revised: 3 Aug 2026, version v2.
What it claims: global nonlinear stability for the full subextremal range, |a| < M. Spacetimes from data close to subextremal Kerr, as solutions of Ric(g) = 0, settle to a nearby Kerr member at rate O(t to the power -2 minus epsilon) in spatially compact regions. Initial data need O(r to the power -1 minus epsilon) decay.
Status: preprint only as of 25 Nov 2026. No journal publication was found.
It relies on two companion papers by the same author for constraint damping and tame estimates.

### 3.4 Szeftel, arXiv:2609.40068

Title: Kerr stability in the full subextremal range.
Author: Jeremie Szeftel.
Submitted: 30 Sep 2026, version v1. Last revised: 5 Nov 2026, version v2.
What it claims: it extends the slow rotation results from |a| << m to the full subextremal range |a| < m, and thereby completes the proof of the Kerr stability conjecture. The slow rotation restriction entered only through wave and Bianchi estimates in arXiv:2205.14808. It relies on companion papers by Ma and Szeftel for energy-Morawetz estimates for the wave equation and for Teukolsky equations with |a| < m.
Status: preprint only as of 25 Nov 2026. No journal publication was found.

## 4. What is already proved in Lean

Proved on 25 Nov 2026, in ~/workspace/kerr-stability-lean/KerrStability.lean.
The file proves only elementary Kerr algebra. It proves 8 theorems.
It proves Delta factors as (r minus M) squared minus (M squared minus a squared).
It proves the discriminant M squared minus a squared is positive when |a| < M and M is positive.
It proves the outer root r+ = M plus sqrt(M squared minus a squared) is a zero of Delta.
It proves the inner root r- = M minus sqrt(M squared minus a squared) is a zero of Delta.
It proves r- < r+ and 0 < r+.
It proves Sigma is positive away from r = 0.
It proves Sigma is positive at r+.
It proves Delta divided by Sigma equals 0 at r+.
Lean check: exit 0, no sorry, no sorryAx.
Axioms used: propext, Classical.choice, Quot.sound only.

## 5. What is NOT proved in Lean

The full nonlinear stability statement in section 1 is NOT proved in Lean.
Linear stability is NOT proved in Lean.
Mode stability is NOT proved in Lean.
Teukolsky estimates are NOT proved in Lean.
Wave decay is NOT proved in Lean.
The Einstein vacuum equations are NOT proved in Lean.
The existence of the maximal future development is NOT proved in Lean.
Convergence to a nearby Kerr is NOT proved in Lean.
No part of sections 3.1 to 3.4 above is proved in Lean.
The 8 theorems in section 4 are only algebra about Delta and Sigma.
They say nothing about time evolution or stability.

## 6. Search for an existing Lean formalisation of Kerr stability

Search date: 25 Nov 2026.
Search method: web search for Lean 4 Kerr stability, Mathlib Kerr stability, and GitHub Lean Kerr stability.
Result: no full Lean formalisation of Kerr stability was found.

What was found instead:

- An empirical investigation dated 26 Apr 2026 states the formal status is OPEN, and no Lean 4 proof or disproof was found. It tested numerical evidence only. Source: brando90.github.io, job 13 report.
- A Lean 4 project on classical gravity proves only a local equivalence of Kerr-Newman perturbation systems, not stability. It states that mode stability is outside its scope. Source: iphysresearch.github.io, Hintz2026 formalisation page.
- A Lean 4 Kerr geometry project proves only that the outer horizon radius is a root of Delta. It does not prove stability. Source: kerrproblems.com contributor page for Rahim Iqbal.
- A task page for a Lean comparator statement for nonlinear Kerr stability is a statement target, not a proof. Source: svyable.github.io, F-M054.
- No result in these searches shows a Lean proof of nonlinear Kerr stability, slow rotation or full range.

This search was a web search, not an exhaustive check of every repository. It records what was found on 25 Nov 2026. It does not prove that no such formalisation exists anywhere.

## 7. Gap

The gap is the whole stability theorem.
The proved Lean work stops at horizon algebra.
The next step needs a Lean statement of the Einstein vacuum equations, of asymptotically flat initial data, and of convergence to nearby Kerr.
None of those definitions exist in the proved file.
That is the first missing step.
