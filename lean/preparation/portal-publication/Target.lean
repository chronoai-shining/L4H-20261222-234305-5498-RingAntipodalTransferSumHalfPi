import Mathlib

/-- Quantum probability transfer `T_QM(φ, α)` through the angle `φ` during the symmetric time
window of rescaled length `α = ħT/(4MR²)` (arXiv 2612.00327v1, Eq. (17)), for a particle on a
ring whose state has the angular-momentum amplitudes `c m` for `m ∈ [-N, N]`. The quadratic form
is real, so each term contributes its real part. `Real.sinc x = sin x / x` with `Real.sinc 0 = 1`. -/
noncomputable def ringTransfer (N : ℕ) (c : ℤ → ℂ) (φ α : ℝ) : ℝ :=
  α / Real.pi * ∑ m ∈ Finset.Icc (-(N : ℤ)) N, ∑ n ∈ Finset.Icc (-(N : ℤ)) N,
    ((m + n : ℤ) : ℝ) * Real.sinc (α * ((m ^ 2 - n ^ 2 : ℤ) : ℝ)) *
      (starRingEnd ℂ (c m) * c n *
        Complex.exp (((-(((m - n : ℤ) : ℝ) * φ) : ℝ) : ℂ) * Complex.I)).re

/-- At `α = π/2` the transfers through two antipodal points add up to twice the mean angular
momentum (arXiv 2612.00327v1, Eq. (44)). -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (c : ℤ → ℂ) (φ : ℝ),
    ringTransfer N c φ (Real.pi / 2) + ringTransfer N c (φ + Real.pi) (Real.pi / 2) =
      2 * ∑ m ∈ Finset.Icc (-(N : ℤ)) N, (m : ℝ) * Complex.normSq (c m)
