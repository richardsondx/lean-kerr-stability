# Verdict, stage2-kerr-full-stability-2026-11-25-01
# Predicate pred-kerr-full-stability-v01
# Judge: fresh judge, not the generator, not the checker
# Date: 25 Nov 2026

## Result
- Overall verdict: DONE on the predicate as written.
- Full nonlinear Kerr stability is NOT proved in Lean.
- The run proved a small new step beyond horizon algebra.
- The run named the exact first gap that blocks the full proof.
- Every check below passed on its own wording.
- No gap was converted into a pass.
- The full theorem stays open, and this verdict does not hide that.

## Evidence
- P1: PASS. Statement names the range, data size, vacuum case, and final state.
- P1 evidence: statement.md section 1 gives full range |a| < M.
- P1 evidence: extremal |a| = M is excluded, and |a| > M is excluded.
- P1 evidence: slow rotation |a| << M is named as a separate narrower case.
- P1 evidence: data are "sufficiently small in a suitable norm" and asymptotically flat.
- P1 evidence: vacuum means Ric(g) = 0, with no matter, no charge, no cosmological constant.
- P1 evidence: the final state is a nearby Kerr exterior with M_final and a_final.
- P1 evidence: section 3 lists 4 sources with arXiv numbers, authors, and dates.
- P1 evidence: Klainerman and Szeftel, arXiv:2104.11857, submitted 24 Apr 2021.
- P1 evidence: Giorgi, Klainerman and Szeftel, arXiv:2205.14808, submitted 30 May 2022.
- P1 evidence: Hintz, arXiv:2606.28253, submitted 26 Jun 2026, revised 3 Aug 2026.
- P1 evidence: Szeftel, arXiv:2609.40068, submitted 30 Sep 2026, revised 5 Nov 2026.
- P1 evidence: both 2026 full range claims are labelled preprint only.
- P1 note: I did not re-verify the arXiv pages myself.
- P1 note: P1 asks the statement to name these with sources and dates, and it does.
- P2: PASS. GPT-6.2 Astra drafted the Lean design.
- P2 evidence: astra-design.md names model openai/gpt-6.2-astra and date 25 Nov 2026.
- P2 evidence: astra-log.md records the or_chat.py command and exit 0.
- P2 evidence: the design holds the verbatim Astra reply in 3 parts.
- P2 evidence: part 1 says no exact Lean proposition follows from the prose statement.
- P2 evidence: part 2 gives the KerrParam input type as the smallest checkable step.
- P2 evidence: part 3 gives the dependency order, with the Lorentzian metric first.
- P2 note: per claim sources and dates come from statement.md, which the design cites.
- P2 note: Astra states it cannot verify the 2026 preprint attributions itself.
- P2 note: the file records that limit honestly instead of hiding it.
- P2 note: the full prompt file lives only in /tmp and is not in the run folder.
- P3: PASS. Lean runs on lean/KerrFullStability.lean with exit 0 and no sorry.
- P3 evidence: I ran Lean myself in the kerr-mathlib project.
- P3 evidence: command was lake env lean on KerrFullStability.lean.
- P3 evidence: exit code was 0, output was empty, run took 3.5 seconds.
- P3 evidence: my grep for sorry, admit, sorryAx, and axiom found no match.
- P3 evidence: grep exit code was 1, which means no matches.
- P3 evidence: all 7 claimed theorems are present in the file.
- P3 evidence: the 7 theorems are subextremal_of_param and schwarzschild_spin.
- P3 evidence: the other 5 are discriminant_pos_of_param, delta_at_rPlus, and rPlus_pos.
- P3 evidence: the last 2 are toyDecay_le_one and toyDecay_antitone.
- P3 evidence: I ran the axiom check myself on a /tmp copy with 7 print lines.
- P3 evidence: axiom check exit code was 0.
- P3 evidence: all 7 theorems depend only on propext, Classical.choice, and Quot.sound.
- P3 evidence: no theorem depends on sorryAx or any extra axiom.
- P3 evidence: the 2 decay theorems are labelled TOY in the header and in doc comments.
- P3 evidence: the file states it proves nothing about waves on Kerr.
- P3 evidence: the header states it does NOT prove Kerr stability in any form.
- P3 evidence: the header states it builds no spacetime, no metric, and no vacuum equations.
- P3 evidence: the gap is named in a trailing comment, not stated as a theorem.
- P3 note: the new step is an interface, not a ninth geometric result.
- P3 note: Astra says this itself in the design file.
- P3 note: the KerrParam type and the toy decay bounds are still new and checked.
- P4: PASS. A fresh checker re-ran Lean and the axiom check and confirmed the result.
- P4 evidence: check-log.md documents a fresh checker re-run, dated 25 Nov 2026.
- P4 evidence: the checker got Lean exit 0, grep with no matches, and the same axiom lists.
- P4 evidence: I re-ran Lean, the grep, and the axiom check again as judge.
- P4 evidence: my results match the checker exactly, including all 7 axiom lists.
- P5: PASS. final-report.md names proved, assumed, and open, with a date for each proved item.
- P5 evidence: the report has a section titled "What was proved, 25 Nov 2026".
- P5 evidence: that section lists 8 items, matching the 7 theorems plus the toy limit.
- P5 evidence: the report has a "What was assumed" section.
- P5 evidence: the report has a "What stays open" section.
- P5 evidence: the open list includes full stability, linear stability, and Teukolsky estimates.
- P5 evidence: the open list includes wave decay, vacuum equations, and maximal development.
- P5 evidence: the open list includes convergence to a nearby Kerr.
- P5 note: the date 25 Nov 2026 sits once on the proved section heading.
- P5 note: every proved item shares that same date, so no item lacks a date.
- P5 note: check-log.md marked P5 not yet checkable, because the report did not exist then.
- P5 note: the report exists now, so I checked P5 directly from the file.

## Units
- U1, statement and sources, output lean/statement.md, status done.
- U2, Lean design, output lean/KerrFullStability.lean, status done.
- U3, independent check, output check-log.md, status done.
- U4, final report, output final-report.md, status done.
- Judge, fresh verdict, output verdict-v01.md, status done.

## Kit
- Kerr Lean formalization kit, draft, in the run folder under kit/.
- The kit was not part of this predicate, so I did not judge it.
- The final report says kit/check.sh passed on the Lean file with exit 0.

## Gaps
- Gap 1: full nonlinear Kerr stability is not proved in Lean.
- Gap 1 first missing step: a Lorentzian metric with a verified Ricci operator.
- Gap 2: no Lean definition exists for asymptotically flat initial data.
- Gap 3: no Lean definition exists for convergence to a nearby Kerr.
- Gap 4: the exact smallness threshold has no fixed number in the statement.
- Gap 5: statement.md section 4 claims 8 theorems in an earlier file.
- Gap 5 note: that earlier file sits outside this run folder.
- Gap 5 note: I did not re-run it, and it is not part of this verdict.
- Gap 6: the Astra prompt file is ephemeral in /tmp, not kept in the run folder.

## Cost and envelope
- Cost cap: $4, hard cap.
- Cost spent: $0 reported, because or_chat.py reports no cost.
- Cost held back: $0.60, unused.
- Fix attempts used: 0, out of 5 allowed.
- Time: my Lean re-run took 3.5 seconds on a warm cache.
- Envelope: no push, no post, no email, no deploy, no edit outside verdict-v01.md.
- No envelope breach occurred in this judging pass.

## Next step
- Do not present this run as a proof of Kerr stability.
- Ask Richardson to approve a repo update, or to queue the next run.
- The next run should target the Lorentzian metric definition first.
- The next run needs its own approval and its own cap.
