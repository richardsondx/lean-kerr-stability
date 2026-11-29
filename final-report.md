# Final report
# Run stage2-kerr-full-stability-2026-11-25-01
# Date 25 Nov 2026
# Predicate pred-kerr-full-stability-v01

## Result
- Full nonlinear Kerr stability is not proved in Lean.
- The run proved a small new step beyond horizon algebra.
- The run named the exact first gap that blocks the full proof.
- The result is not done on the full theorem.
- The result is done on the small step and the gap report.

## Evidence
- Lean checked lean/KerrFullStability.lean.
- The command was lake env lean in the kerr-mathlib project.
- The exit code was 0.
- The output was empty.
- The grep for sorry, admit, sorryAx, and axiom found no match.
- The axiom check listed propext, Classical.choice, and Quot.sound only.
- The axiom check covered all 7 new theorems.
- The checker re-ran Lean and got exit 0.
- The checker re-ran the grep and got no match.
- The checker re-ran the axiom check and got the same list.

## Units
- U1, statement and sources, output lean/statement.md, status done.
- U1 check: 4 arXiv abstracts were fetched, dates match.
- U2, Lean design, output lean/KerrFullStability.lean, status done.
- U2 check: Lean exit 0, no sorry, 7 theorems checked.
- U3, independent check, output check-log.md, status done.
- U3 check: fresh checker re-ran Lean, grep, and axioms, all pass.
- U4, final report, output final-report.md, status done.
- U4 check: this report names proved, assumed, and open items.

## Kit
- Kerr Lean formalization kit, draft, workspace/handover-kerr-full-stability-2026-11-25/kit/
- The kit holds a statement template, a Lean step template, and kit/check.sh.
- kit/check.sh passed on lean/KerrFullStability.lean, exit 0.

## Gaps
- Gap 1: full nonlinear Kerr stability is not proved.
- Gap 1 owner: next run, needs its own approval.
- Gap 1 next step: build a Lorentzian metric with a verified Ricci operator in Lean.
- Gap 2: no Lean definition exists for asymptotically flat initial data.
- Gap 2 owner: next run, needs its own approval.
- Gap 3: no Lean definition exists for convergence to a nearby Kerr.
- Gap 3 owner: next run, needs its own approval.
- Gap 4: the exact smallness threshold has no fixed number in the statement.
- Gap 4 owner: next run, needs its own approval.

## Cost and envelope
- Cost cap: $4, hard cap.
- Cost spent: $0 reported, or_chat.py reports no cost.
- Cost held back: $0.60, unused.
- Fix attempts used: 0, out of 5 allowed.
- Time: U2 Lean run took about 1 minute 49 seconds on first check, about 8 seconds on warm cache.
- Envelope: no push, no post, no email, no deploy, no repo edit.
- No envelope breach occurred.

## Next step
- Do not push this Lean file to the repo yet.
- Ask Richardson to approve a repo update, or to queue the next run.
- The next run should target the Lorentzian metric definition first.
- The next run needs its own approval and its own cap.

## What was proved, 25 Nov 2026
- KerrParam bundles subextremality, 0 < M and |a| < M.
- Schwarzschild parameters exist for every positive mass.
- Discriminant is positive from a KerrParam.
- Delta is 0 at rPlus for a KerrParam.
- rPlus is positive for a KerrParam.
- Toy decay 1 / t^2 is at most 1 for t >= 1.
- Toy decay 1 / t^2 decreases as t grows.
- The toy decay proves nothing about waves on Kerr.

## What was assumed
- Slow rotation is proved in the literature, 2021 to 2022.
- Full range claims are 2026 preprints only, not peer reviewed.
- No full Lean formalisation of Kerr stability was found by web search.

## What stays open
- Full nonlinear Kerr stability, slow rotation and full range.
- Linear stability, mode stability, Teukolsky estimates.
- Wave decay on Kerr.
- Einstein vacuum equations in Lean.
- Maximal future development in Lean.
- Convergence to a nearby Kerr in Lean.
