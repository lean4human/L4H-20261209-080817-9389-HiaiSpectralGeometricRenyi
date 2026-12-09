import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix


/-- The real spectral power of a positive definite complex matrix. -/
noncomputable def HiaiProblem35.matrixPower {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) (r : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  cfc (fun t : ℝ => t ^ r) A

/-- Hiai's weighted geometric mean, equation (2.1). -/
noncomputable def HiaiProblem35.geometric {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℂ) (α : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  HiaiProblem35.matrixPower A (1 / 2) *
    HiaiProblem35.matrixPower
      (HiaiProblem35.matrixPower A (-1 / 2) * B * HiaiProblem35.matrixPower A (-1 / 2)) α *
    HiaiProblem35.matrixPower A (1 / 2)

/-- Hiai's weighted spectral geometric mean, equation (2.3). -/
noncomputable def HiaiProblem35.spectralGeometric {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℂ) (α : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  let T := HiaiProblem35.matrixPower (HiaiProblem35.geometric A⁻¹ B (1 / 2)) α
  T * A * T

/-- The quasi-extension of the spectral geometric mean, equation (2.4). -/
noncomputable def HiaiProblem35.SG {n : ℕ} (α p : ℝ) (A B : Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ :=
  HiaiProblem35.matrixPower
    (HiaiProblem35.spectralGeometric (HiaiProblem35.matrixPower A p) (HiaiProblem35.matrixPower B p) α)
    (1 / p)

/-- Hiai's Rényi mean, equation (2.7). -/
noncomputable def HiaiProblem35.R {n : ℕ} (α q : ℝ) (A B : Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ :=
  CFC.rpow (CFC.rpow A ((1 - α) * q / 2) * CFC.rpow B (α * q) *
    CFC.rpow A ((1 - α) * q / 2)) (1 / q)

/-- Log-majorization compares products of the largest eigenvalues and fixes the determinant. -/
noncomputable def HiaiProblem35.LogMajorized {n : ℕ} (X Y : Matrix (Fin n) (Fin n) ℂ)
    (hX : X.IsHermitian) (hY : Y.IsHermitian) : Prop :=
  (∀ (k : ℕ) (hk : k ≤ Fintype.card (Fin n)),
    (∏ i : Fin k, hX.eigenvalues₀ (Fin.castLE hk i)) ≤
      ∏ i : Fin k, hY.eigenvalues₀ (Fin.castLE hk i)) ∧ X.det = Y.det

/-- Hiai's Problem 3.5, in its positive definite formulation. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ (α p q : ℝ), 1 < α → 0 < p → 0 < q →
    ∀ (n : ℕ), 0 < n →
    ∀ (A B : Matrix (Fin n) (Fin n) ℂ), A.PosDef → B.PosDef →
    ∀ (hS : (HiaiProblem35.SG α p A B).IsHermitian)
      (hR : (HiaiProblem35.R α q A B).IsHermitian),
      HiaiProblem35.LogMajorized (HiaiProblem35.SG α p A B) (HiaiProblem35.R α q A B) hS hR
