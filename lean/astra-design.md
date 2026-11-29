# Astra design: full nonlinear Kerr stability

- Run: stage2-kerr-full-stability-2026-11-25-01
- Date: 25 Nov 2026
- Model: openai/gpt-6.2-astra (via OpenRouter, `~/workspace/custom-connectors/custom.openrouter-chat/bin/or_chat.py`, --max-tokens 8000)
- Cost: not reported by or_chat.py (prints assistant text only); no cost figure known.

## Prompt summary

Full statement from `lean/statement.md` pasted in the prompt (subextremal range |a| < M, asymptotically flat vacuum data Ric(g) = 0, maximal future development exists for all future time, settles to a nearby Kerr exterior, Hintz decay O(t^(-2-epsilon))), plus the already-proved context (8 horizon-algebra theorems only, Lean 4.23.0, Mathlib v4.23.0, no sorry, axioms propext, Classical.choice, Quot.sound) and the literature status (slow rotation proved 2021-2022, full range 2026 preprints only, not peer reviewed). Asked for: (1) the exact Lean statement of full stability, (2) the smallest checkable next step beyond horizon algebra, (3) what Lean/Mathlib is missing. Full prompt saved at /tmp/kerr-astra-prompt.txt (ephemeral; not part of the run directory).

## Astra reply, verbatim

**(1) There is no exact Lean proposition determined by the pasted statement.** For example, “sufficiently small” needs a topology on *initial data*, whereas “settles down” needs a topology on *metrics on an exterior spacetime*, and a way to compare metrics on different manifolds. Neither topology nor the comparison map is specified. Replacing them by arbitrary Lean predicates would give a theorem *signature*, not a formalization of their meanings.

There are also two important geometric distinctions to make before writing the signature:

- The initial data are a three-manifold \(\Sigma\), a Riemannian metric \(h\), and a symmetric second fundamental form \(K\), with regularity and end conditions. They satisfy the **vacuum constraint equations**, not `Ric(h) = 0`. In a standard sign convention these are \(R(h)+(\operatorname{tr}_h K)^2-|K|_h^2=0\) and \(\operatorname{div}_h(K-(\operatorname{tr}_h K)h)=0\). It is the **four-dimensional development metric** \(g\) that satisfies `Ric(g) = 0`.
- Existence of a maximal globally hyperbolic development is not the stability conclusion. Maximality is an extension property, not a duration estimate. Nor should “for all future time” be translated as future geodesic completeness of the *whole* development, including the black-hole interior. One needs the particular theorem's **exterior** global-existence or completeness conclusion.

Here is the intended type design. The capitalized names in the subsequent signature are **proposed project interfaces**, not Mathlib constants.

| Interface | What its definition would have to contain |
|---|---|
| `Spacetime` | A carrier with Mathlib manifold instances: schematically `[TopologicalSpace X] [ChartedSpace E X] [IsManifold I ∞ X]`, with `E := EuclideanSpace ℝ (Fin 4)` and Euclidean model with corners `I`. Include the separation/countability hypotheses needed by the development theory, and a time orientation. |
| Metric and `Vacuum` | On each `TangentSpace I x`, a real symmetric bilinear form, smoothly varying in `x`, nondegenerate of signature \((-+++)\). Define its Levi-Civita connection, curvature, and Ricci contraction. `Vacuum S` means the resulting Ricci bilinear form is zero at every point of `S`. Do **not** use a positive-definite inner product as the spacetime metric. |
| `InitialData`, `AF`, `Constraints`, `dataDist` | Three-dimensional \((\Sigma,h,K)\) as above. `AF` needs ends, charts, and specified falloff with derivatives; `Constraints` is the pair of equations above. `dataDist` must implement the theorem's actual smallness quantity relative to a specified Kerr slice, including identification/gauge choices. |
| `IsMGHD S d` | A development with a Cauchy embedding of the data inducing \(h,K\), globally hyperbolic, maximal among globally hyperbolic vacuum developments of those data up to data-preserving isometric embedding. The embedding can be bundled with the development. |
| `GlobalExterior`, `SettlesTo` | Specify the exterior, its future domain, and the global control asserted there. Compare its metric with a Kerr exterior of final parameters using the theorem's allowed identifications and time function. Define convergence in the stated norms, on the stated regions, with the stated derivative orders. |

For example, **if** parameter closeness is to mean “arbitrarily small final parameter error given sufficiently small initial perturbation,” one possible *schematic* signature is the following. `KerrParam` is the concrete type in (2); the rest of this block is **not standalone compilable code**.

```lean
-- Signature only. The geometric interfaces must be defined first.
theorem fullSubextremalKerrStability
    (p : KerrParam) (η : ℝ) (hη : 0 < η) :
    ∃ δ : ℝ, 0 < δ ∧
      ∀ d : InitialData,
        AF d → Constraints d → dataDist d (kerrSlice p) < δ →
        ∃ (S : Spacetime) (q : KerrParam),
          Vacuum S ∧ IsMGHD S d ∧ GlobalExterior S ∧
          paramDist q p < η ∧ SettlesTo S q
```

Here `δ` may depend on `p`; there is no uniform estimate as `|a| / M` tends to one. Using `q : KerrParam` requires final subextremality. Other conclusions, such as a *linear bound* on parameter drift in terms of perturbation size, need different signatures. If a compact-region decay estimate is intended, Mathlib's asymptotics language can express, for example, `f =O[Filter.atTop] (fun t : ℝ => Real.rpow t (-2 - ε))`. The substantive work is defining `f` as the correct comparison error and specifying the quantifiers on compact sets, derivatives, and `ε`. Big-O notation alone does none of that.

**(2) A checkable next step is to make subextremality an input type.** This is standalone Lean 4 / Mathlib code. It uses no Kerr-specific library lemma. The example checks that the interface admits Schwarzschild parameters for every positive mass.

```lean
import Mathlib

namespace KerrStep

structure KerrParam where
  M : ℝ
  a : ℝ
  mass_pos : 0 < M
  subextremal : |a| < M

def schwarzschild (m : ℝ) (hm : 0 < m) : KerrParam where
  M := m
  a := 0
  mass_pos := hm
  subextremal := by
    simpa only [abs_zero] using hm

example (p : KerrParam) : |p.a| < p.M := p.subextremal

end KerrStep
```

This is an interface improvement, not a ninth geometric result. In particular, one can pass `p.mass_pos` and `p.subextremal` to existing horizon lemmas without changing their proofs. It makes no small-spin assumption and constructs no spacetime.

**(3) Dependency order for a real proof.** The first semantic blocker *after parameters*, on the spacetime side, is a concrete Lorentzian metric and its vacuum equation. It is **not** the absence of smooth manifolds or the inability to write an existential quantifier. The following distinguishes available foundations from the project-level deliverables still needed:

1. **Lorentzian metric and vacuum curvature.** Mathlib provides manifolds, tangent spaces, smooth maps, and linear algebra of bilinear forms. These are substrates; a bilinear form at a point is not a smooth signature-constrained field with a verified Ricci operator. Supply or assemble that construction, with the regularity actually needed.
2. **Reference Kerr solution and slices.** Construct the exterior, metric in appropriate charts (including regularity at the horizon where needed), and induced initial data; verify signature, vacuum, and the slice properties. The eight algebra theorems concern scalar expressions. They do not identify those expressions with components or invariants of any formal spacetime.
3. **Admissible perturbations.** Define the constraint operators, asymptotically flat ends, gauge/identifications, and the precise weighted differentiability and smallness norms of the selected theorem. Mathlib normed spaces and filters do not select any of these for Einstein data.
4. **Cauchy development theory.** Define causal curves, Cauchy surfaces, global hyperbolicity and development embeddings to the extent required; prove or import vacuum local well-posedness, constraint propagation, and existence/uniqueness of the maximal globally hyperbolic development in the relevant setting. Generic calculus or ODE existence is not an Einstein hyperbolic PDE well-posedness theorem.
5. **Exterior stability estimates and final-state identification.** Formalize the selected proof's gauge, linear estimates on Kerr, nonlinear error estimates and global continuation argument. Prove the exterior conclusions, extract final parameters, fix the comparison with the final Kerr metric, and deduce decay. Neither maximal development nor subextremality by itself gives any of these estimates.

These are missing **integrated definitions and theorems**, not a claim that every ingredient of differential geometry or PDE is absent from v4.23.0. The stated contents of the proved file establish its gap; they are not an exhaustive negative search of Mathlib. I cannot independently verify the supplied 2026 preprint attributions or search results. An exact target would require choosing a source theorem and transcribing its hypotheses and conclusions, not inferring them from the prose or declaring the missing analysis as Lean axioms.
