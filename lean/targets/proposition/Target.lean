import Mathlib

def wishpool_target_prop : Prop :=
  let mittagLeffler (α β : ℝ) (z : ℂ) : ℂ :=
    tsum (fun n : ℕ => z ^ n / (Real.Gamma (α * (n : ℝ) + β) : ℂ))
  let globalReverseBound (α β : ℝ) : Prop :=
    ∀ z : ℂ, (mittagLeffler α β (z.re : ℂ)).re ≤ ‖mittagLeffler α β z‖
  let positive := Set.Ioi (0 : ℝ)
  let isCompleteBernstein (g : ℝ → ℝ) : Prop :=
    ∃ (a b : ℝ) (μ : MeasureTheory.Measure ℝ),
      0 ≤ a ∧ 0 ≤ b ∧
        MeasureTheory.IntegrableOn (fun t : ℝ => (1 + t)⁻¹) positive μ ∧
        ∀ x : ℝ, 0 < x →
          g x = a + b * x +
            MeasureTheory.integral (μ.restrict positive) (fun t => x / (x + t))
  let domain := Set.Ici (2 : ℝ)
  ∃ f : ℝ → ℝ,
    Set.MapsTo f domain (Set.Ici (3 : ℝ)) ∧
      StrictMonoOn f domain ∧ ConvexOn ℝ domain f ∧ f 2 = 3 ∧
      ∀ α β : ℝ, 2 ≤ α → 0 ≤ β →
        (globalReverseBound α β ↔ β ≤ f α) ∧
          (0 < β →
            (globalReverseBound α β ↔
              isCompleteBernstein
                (fun x : ℝ => Real.log (Real.Gamma β * (mittagLeffler α β (x : ℂ)).re))))
