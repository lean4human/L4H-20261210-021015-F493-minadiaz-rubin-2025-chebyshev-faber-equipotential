import Mathlib

open Set Filter Metric Polynomial
open scoped Topology

/-- A monic degree-n polynomial of least sup norm on E. -/
def FaberEquipotentialTarget.IsChebyshev (E : Set ℂ) (n : ℕ) (p : Polynomial ℂ) : Prop :=
  p.Monic ∧ p.natDegree = n ∧
    ∀ q : Polynomial ℂ, q.Monic → q.natDegree = n →
      ∀ M : ℝ, (∀ z ∈ E, ‖q.eval z‖ ≤ M) → ∀ z ∈ E, ‖p.eval z‖ ≤ M

/-- Monic Faber normalization for the inverse exterior map ψ of capacity κ. -/
def FaberEquipotentialTarget.IsMonicFaber
    (ψ : ℂ → ℂ) (κ : ℝ) (n : ℕ) (F : Polynomial ℂ) : Prop :=
  F.Monic ∧ F.natDegree = n ∧
    Filter.Tendsto (fun w => F.eval (ψ w) - ((κ : ℂ) * w) ^ n)
      (Bornology.cobounded ℂ) (nhds 0)

/-- Miña-Díaz and Rubin, arXiv:2505.03967v1, Problem 2.2, PDF p. 5.
    The domain here is the simply connected exterior described by the inverse map. -/
def wishpool_target_prop : Prop :=
  ∀ (ψ : ℂ → ℂ) (κ : ℝ), 0 < κ →
    DifferentiableOn ℂ ψ {w | 1 < ‖w‖} →
    Set.InjOn ψ {w | 1 < ‖w‖} →
    IsCompact (ψ '' {w | 1 < ‖w‖})ᶜ →
    (∃ C : ℝ, ∀ w : ℂ, 2 < ‖w‖ → ‖ψ w - (κ : ℂ) * w‖ ≤ C) →
    ∀ (n : ℕ) (F : Polynomial ℂ), 1 ≤ n →
      FaberEquipotentialTarget.IsMonicFaber ψ κ n F →
      FaberEquipotentialTarget.IsChebyshev (ψ '' {w | 1 < ‖w‖})ᶜ n F →
      ∀ r : ℝ, 1 < r →
        FaberEquipotentialTarget.IsChebyshev (ψ '' Metric.sphere 0 r) n F
