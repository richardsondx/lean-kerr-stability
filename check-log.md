# U3 independent check log: Kerr full stability
# Run: stage2-kerr-full-stability-2026-11-25-01
# Checker: fresh checker (U3), not the generator
# Date: 25 Nov 2026
# Predicate: pred-kerr-full-stability-v01
# Scope: re-ran Lean and the axiom check myself; read statement.md,
# KerrFullStability.lean, astra-log.md, astra-design.md, stage1-package-v01.md,
# stage2-manifest-v01.md. No earlier verdict was taken at face value.
# I did not edit the Lean file and did not write outside this file.

## Verdict summary
- P1: PASS
- P2: PASS
- P3: PASS
- P4: PASS (this check)
- P5: NOT YET CHECKABLE (final-report.md does not exist; not passed, not failed)

## P1: statement names range, data size, vacuum case, final state, with sources and dates — PASS
Evidence, from lean/statement.md only:
- Range: section 1, full range |a| < M; extremal |a| = M excluded; |a| > M excluded. Slow rotation |a| << M named as a separate, narrower case (section 2).
- Data size: section 1, initial data "sufficiently small in a suitable norm", "close to Kerr data", "asymptotically flat".
- Vacuum case: section 1, "must satisfy the vacuum Einstein equations. Vacuum means Ric(g) = 0. There is no matter. There is no charge. There is no cosmological constant."
- Final state: section 1, "settles down to a nearby Kerr exterior", final mass M_final and spin a_final, "need not equal M / a", "close to the initial parameters".
- Sources and dates: section 3, verified 25 Nov 2026, four entries each with arXiv number, title, authors, submission/revision dates, and status:
  - Klainerman and Szeftel, arXiv:2104.11857, submitted 24 Apr 2021, peer reviewed (PAMQ 19, 2023, pp. 791-1678).
  - Giorgi, Klainerman and Szeftel, arXiv:2205.14808, submitted 30 May 2022, peer reviewed (PAMQ 20(7), 2024, pp. 2865-3849).
  - Hintz, arXiv:2606.28253, submitted 26 Jun 2026 v1, revised 3 Aug 2026 v2, preprint only as of 25 Nov 2026.
  - Szeftel, arXiv:2609.40068, submitted 30 Sep 2026 v1, revised 5 Nov 2026 v2, preprint only as of 25 Nov 2026.
- I did not re-verify the arXiv pages myself; P1 as written asks that the statement names these with sources and dates, which it does. The two 2026 full-range claims are labelled preprint only, not peer reviewed.
- Note: statement.md section 4 describes 8 theorems in a different file (~/workspace/kerr-stability-lean/KerrStability.lean). That file is outside this check's scope and I did not verify it.

## P2: GPT-6.2 Astra drafted the Lean design, with sources and dates for each claim — PASS
Evidence:
- lean/astra-design.md exists (9,340 bytes), header: Run stage2-kerr-full-stability-2026-11-25-01, Date 25 Nov 2026, Model openai/gpt-6.2-astra via OpenRouter (or_chat.py, --max-tokens 8000).
- lean/astra-log.md exists, same run, date 25 Nov 2026, same model, records the exact or_chat.py command, exit 0, reply 8,190 bytes saved verbatim in astra-design.md.
- astra-design.md contains the verbatim Astra reply: (1) no exact Lean proposition is determined by the prose statement, with a schematic (non-compilable) signature and the correction that data satisfy vacuum constraint equations, not Ric(h) = 0; (2) smallest checkable step, KerrParam input type with Schwarzschild constructor; (3) dependency order, first blocker a Lorentzian metric with verified Ricci operator and vacuum equation.
- The Lean file header matches: "Run: stage2-kerr-full-stability-2026-11-25-01 (U2, GPT-6.2 Astra design). Date: 25 Nov 2026."
- Sources and dates for each claim: the design rests on statement.md (P1 sources above); Astra's own reply states it "cannot independently verify the supplied 2026 preprint attributions or search results", which is recorded honestly in the file rather than presented as verified.

## P3: Lean runs on lean/KerrFullStability.lean, exit 0, no sorry, for each theorem claimed as proved — PASS
Commands I ran myself:
1. Lean re-run:
   ```
   export PATH="$HOME/.elan/bin:$PATH"
   cd ~/workspace/kerr-stability-lean/kerr-mathlib
   lake env lean ~/workspace/handover-kerr-full-stability-2026-11-25/lean/KerrFullStability.lean
   ```
   Exit code 0, no output, ~8s. (astra-log.md reported ~1m49s for the same command; the difference is cache warmth, not a discrepancy in the result.)
2. Forbidden-token grep:
   ```
   grep -rnE 'sorry|admit|sorryAx|axiom' ~/workspace/handover-kerr-full-stability-2026-11-25/lean/KerrFullStability.lean
   ```
   Exit code 1, no matches.
3. Axiom check, on a /tmp copy with 7 `#print axioms` lines appended (/tmp/kerr-axiom-check-u3.lean), same `lake env lean` command, exit 0. Output, verbatim, for every theorem:
   - 'KerrFull.subextremal_of_param' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'KerrFull.schwarzschild_spin' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'KerrFull.discriminant_pos_of_param' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'KerrFull.delta_at_rPlus' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'KerrFull.rPlus_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'KerrFull.toyDecay_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
   - 'KerrFull.toyDecay_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
   No sorryAx, no extra axioms. This matches the axiom list astra-log.md reported.
4. Theorem names claimed vs present in the file (grep for `theorem`): all 7 present —
   subextremal_of_param, schwarzschild_spin, discriminant_pos_of_param, delta_at_rPlus, rPlus_pos, toyDecay_le_one, toyDecay_antitone.
   Definitions present: KerrParam (structure), schwarzschild, Delta, rPlus, toyDecay.
5. Toy labelling: the two decay theorems are labelled TOY in the file header (lines 13-15), in the toyDecay doc comment ("labelled as a toy", "It is NOT a wave-decay estimate on Kerr"), and in the toyDecay_le_one doc comment ("This is only elementary power arithmetic; it proves nothing about waves on Kerr").
6. No overclaim: file header states "it does NOT prove Kerr stability, linear or nonlinear, slow rotation or full range. It constructs no spacetime, no Lorentzian metric, no Einstein vacuum equations, no asymptotically flat initial data, no maximal development, and no convergence to a nearby Kerr." A case-insensitive grep for 'full Kerr stability|linear stability|Teukolsky|decay on Kerr|Einstein' returns only line 20, the negation quoted above; there is no Teukolsky claim, no decay-on-Kerr claim, and no Einstein-equation claim anywhere in the file. The gap is named in a trailing comment block ("First missing step (open gap, NOT a theorem)"), not stated as a theorem.

## P4: a fresh checker re-runs Lean and the axiom check, and confirms the result — PASS
This file is that check. I ran the Lean command, the forbidden-token grep, and the #print axioms check myself from the spec, not from the generator's log. All three confirm the astra-log.md claims: Lean exit 0 with no output, grep exit 1 with no matches, all 7 theorems depending only on [propext, Classical.choice, Quot.sound].

## P5: final-report.md names proved, assumed, open, with a date for each proved item — NOT YET CHECKABLE
Evidence: `ls ~/workspace/handover-kerr-full-stability-2026-11-25/final-report.md` returns "No such file or directory", exit 2. The file does not exist yet (U4 has not run). Marked not yet checkable, not passed.

## Discrepancies
- None found in P1-P4. Every claim in astra-log.md that I re-ran reproduced exactly (Lean exit 0, grep exit 1, identical axiom lists for all 7 theorems).
- Minor, not a fail: astra-log.md says the passing Lean run took ~1m49s; my re-run took ~8s. Same command, same exit code, same (empty) output; the time difference is consistent with a warm build cache.
- Out of scope, not checked: statement.md section 4's claims about the earlier file ~/workspace/kerr-stability-lean/KerrStability.lean (8 theorems, exit 0, same axiom list). I did not re-run that file.
