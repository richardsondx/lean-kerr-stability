/-
Kerr full stability: smallest checkable next step beyond horizon algebra.

Run: stage2-kerr-full-stability-2026-11-25-01 (U2, GPT-6.2 Astra design).
Date: 25 Nov 2026. Lean 4.23.0, Mathlib v4.23.0.

What this file IS: Astra's smallest checkable next step. It makes
subextremality an input type (`KerrParam`: mass M, spin a, with
`0 < M` and `|a| < M` as fields), shows the type contains Schwarzschild
parameters for every positive mass, and re-derives the two horizon
facts that follow from subextremality alone (positive discriminant,
outer horizon root of Delta) directly from the bundled fields.
It also proves one labelled TOY decay bound: the pure power
`1 / t^2` is at most 1 and decreasing for `t ≥ 1`.
That toy says nothing about waves on Kerr; it only records the
power-law shape behind the Hintz O(t^(-2-epsilon)) rate.

What this file is NOT: it does NOT prove Kerr stability, linear or
nonlinear, slow rotation or full range. It constructs no spacetime,
no Lorentzian metric, no Einstein vacuum equations, no asymptotically
flat initial data, no maximal development, and no convergence to a
nearby Kerr. Those are the first missing steps; see the comment at
the end of this file and `astra-design.md` section (3).

Checked with no forbidden closing tactics and no extra assumptions.
-/

import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace KerrFull

/-- Kerr parameters with subextremality built in: `0 < M` and `|a| < M`.
This is Astra's step (2): subextremality as an input type, not a
hypothesis re-proved at every use. It makes no small-spin assumption:
every `|a| < M` is allowed, which is the full subextremal range. -/
structure KerrParam where
  M : ℝ
  a : ℝ
  mass_pos : 0 < M
  subextremal : |a| < M

/-- Schwarzschild parameters (`a = 0`) exist for every positive mass. -/
def schwarzschild (m : ℝ) (hm : 0 < m) : KerrParam where
  M := m
  a := 0
  mass_pos := hm
  subextremal := by
    rw [abs_zero]
    exact hm

/-- Every `KerrParam` is subextremal, by construction. -/
theorem subextremal_of_param (p : KerrParam) : |p.a| < p.M :=
  p.subextremal

/-- The Schwarzschild parameter has spin zero. -/
theorem schwarzschild_spin (m : ℝ) (hm : 0 < m) :
    (schwarzschild m hm).a = 0 := rfl

/-- The Kerr `Δ` function in Boyer-Lindquist coordinates
(same definition as in the proved horizon-algebra file). -/
noncomputable def Delta (M a r : ℝ) : ℝ := r ^ 2 - 2 * M * r + a ^ 2

/-- Subextremality makes the discriminant positive, read off a `KerrParam`. -/
theorem discriminant_pos_of_param (p : KerrParam) :
    0 < p.M ^ 2 - p.a ^ 2 := by
  have h1 : -p.M < p.a := (abs_lt.mp p.subextremal).1
  have h2 : p.a < p.M := (abs_lt.mp p.subextremal).2
  have h3 : 0 < p.M - p.a := sub_pos.mpr h2
  have h4 : 0 < p.M + p.a := by linarith
  have h5 : 0 < (p.M - p.a) * (p.M + p.a) := mul_pos h3 h4
  have h6 : (p.M - p.a) * (p.M + p.a) = p.M ^ 2 - p.a ^ 2 := by ring
  rw [← h6]
  exact h5

/-- The outer horizon radius for a `KerrParam`. -/
noncomputable def rPlus (p : KerrParam) : ℝ :=
  p.M + Real.sqrt (p.M ^ 2 - p.a ^ 2)

/-- The outer horizon radius is a zero of `Δ`. -/
theorem delta_at_rPlus (p : KerrParam) : Delta p.M p.a (rPlus p) = 0 := by
  have hd : 0 ≤ p.M ^ 2 - p.a ^ 2 := le_of_lt (discriminant_pos_of_param p)
  have hsq : (Real.sqrt (p.M ^ 2 - p.a ^ 2)) ^ 2 = p.M ^ 2 - p.a ^ 2 :=
    Real.sq_sqrt hd
  unfold Delta rPlus
  have h1 : (p.M + Real.sqrt (p.M ^ 2 - p.a ^ 2) - p.M) ^ 2
      = p.M ^ 2 - p.a ^ 2 := by
    rw [show p.M + Real.sqrt (p.M ^ 2 - p.a ^ 2) - p.M
        = Real.sqrt (p.M ^ 2 - p.a ^ 2) by ring]
    exact hsq
  -- Delta factors as (r - M)^2 - (M^2 - a^2); at r+ both terms agree.
  have hfac : (p.M + Real.sqrt (p.M ^ 2 - p.a ^ 2)) ^ 2
      - 2 * p.M * (p.M + Real.sqrt (p.M ^ 2 - p.a ^ 2)) + p.a ^ 2
      = (p.M + Real.sqrt (p.M ^ 2 - p.a ^ 2) - p.M) ^ 2
        - (p.M ^ 2 - p.a ^ 2) := by ring
  rw [hfac, h1, sub_self]

/-- The outer horizon radius is positive. -/
theorem rPlus_pos (p : KerrParam) : 0 < rPlus p := by
  unfold rPlus
  have hs : 0 < Real.sqrt (p.M ^ 2 - p.a ^ 2) :=
    Real.sqrt_pos.mpr (discriminant_pos_of_param p)
  linarith [p.mass_pos]

/-- TOY decay function, labelled as a toy: the pure power `1 / t^2`,
the shape of the Hintz O(t^(-2-epsilon)) rate with the epsilon
dropped. It is NOT a wave-decay estimate on Kerr: there is no wave
equation, no Kerr background, and no spacetime in this statement. -/
noncomputable def toyDecay (t : ℝ) : ℝ := 1 / t ^ 2

/-- TOY decay bound: the toy power is at most 1 for `t ≥ 1`, and it
decreases as `t` grows. This is only elementary power arithmetic;
it proves nothing about waves on Kerr. -/
theorem toyDecay_le_one (t : ℝ) (ht : 1 ≤ t) : toyDecay t ≤ 1 := by
  unfold toyDecay
  apply div_le_one_of_le₀
  · exact one_le_pow₀ ht
  · positivity

theorem toyDecay_antitone {s t : ℝ} (hs : 1 ≤ s) (hst : s ≤ t) :
    toyDecay t ≤ toyDecay s := by
  unfold toyDecay
  have hs0 : (0:ℝ) < s := lt_of_lt_of_le zero_lt_one hs
  have ht0 : (0:ℝ) < t := lt_of_lt_of_le hs0 hst
  have h1 : s ^ 2 ≤ t ^ 2 := by
    apply pow_le_pow_left₀ (le_of_lt hs0) hst
  exact one_div_le_one_div_of_le (by positivity) h1

/-!
## First missing step (open gap, NOT a theorem)

The full stability statement cannot be written in Lean yet. The
first blocking definition is a Lorentzian metric with its vacuum
equation: Mathlib has manifolds, tangent spaces, and bilinear forms,
but no smooth signature-(-+++) metric field with a verified Ricci
operator, and no Kerr metric built from it. After that, in order:
the reference Kerr solution and its slices; admissible perturbations
(constraint equations, asymptotically flat ends, weighted norms);
Cauchy development theory (global hyperbolicity, maximal globally
hyperbolic development, vacuum well-posedness); and the exterior
stability estimates with final-state identification and decay.
See `astra-design.md` section (3) for the full dependency order.
None of these is stated here as a theorem, and none is closed
by a forbidden tactic.
-/

end KerrFull
