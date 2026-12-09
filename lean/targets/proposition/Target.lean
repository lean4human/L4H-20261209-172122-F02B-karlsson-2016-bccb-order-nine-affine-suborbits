import Mathlib

open scoped Topology

/-- The symmetric BCCB matrix of Karlsson's equation (4.1). -/
noncomputable def KarlssonOrderNine.bccb (x y u w : ℂ) : Matrix (Fin 9) (Fin 9) ℂ :=
  !![1,x,x,y,u,w,y,w,u;
     x,1,x,w,y,u,u,y,w;
     x,x,1,u,w,y,w,u,y;
     y,w,u,1,x,x,y,u,w;
     u,y,w,x,1,x,w,y,u;
     w,u,y,x,x,1,u,w,y;
     y,u,w,y,w,u,1,x,x;
     w,y,u,u,y,w,x,1,x;
     u,w,y,w,u,y,x,x,1]

/-- Normalize the first row and first column of a matrix from (4.1). -/
noncomputable def KarlssonOrderNine.dephase (H : Matrix (Fin 9) (Fin 9) ℂ) :
    Matrix (Fin 9) (Fin 9) ℂ :=
  fun a b => H a b / (H a 0 * H 0 b)

noncomputable def KarlssonOrderNine.params {p : ℕ}
    (x y u w : (Fin p → ℝ) → ℂ) (t : Fin p → ℝ) : Fin 4 → ℂ :=
  ![x t, y t, u t, w t]

def KarlssonOrderNine.IsAffineOn {p : ℕ} (U : Set (Fin p → ℝ))
    (F : (Fin p → ℝ) → Matrix (Fin 9) (Fin 9) ℂ) : Prop :=
  ∀ a b, ∃ (c : ℂ) (L : (Fin p → ℝ) →ₗ[ℝ] ℝ),
    ∀ t ∈ U, F t a b = c * Complex.exp ((L t : ℂ) * Complex.I)

noncomputable def KarlssonOrderNine.omega : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / ((3 : ℕ) : ℂ))

/-- Karlsson's Conjecture 3, with one fixed permutation on the whole domain. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) (U : Set (Fin p → ℝ)), IsOpen U → U.Nonempty →
    ∀ x y u w : (Fin p → ℝ) → ℂ,
      (∀ t ∈ U, ‖x t‖ = 1 ∧ ‖y t‖ = 1 ∧ ‖u t‖ = 1 ∧ ‖w t‖ = 1 ∧
        x t + y t + u t + w t = 1) →
      KarlssonOrderNine.IsAffineOn U
        (fun t => KarlssonOrderNine.dephase (KarlssonOrderNine.bccb (x t) (y t) (u t) (w t))) →
      (∃ t₁ ∈ U, ∃ t₂ ∈ U,
        KarlssonOrderNine.params x y u w t₁ ≠ KarlssonOrderNine.params x y u w t₂) →
      ∃ σ : Equiv.Perm (Fin 4),
        (∃ μ : (Fin p → ℝ) → ℂ, ∀ t ∈ U,
          KarlssonOrderNine.params x y u w t ∘ σ =
            ![μ t, -μ t, -KarlssonOrderNine.omega, -KarlssonOrderNine.omega ^ 2]) ∨
        (∃ ξ : (Fin p → ℝ) → ℂ, ∀ t ∈ U,
          KarlssonOrderNine.params x y u w t ∘ σ =
            ![1, ξ t, KarlssonOrderNine.omega * ξ t, KarlssonOrderNine.omega ^ 2 * ξ t])
