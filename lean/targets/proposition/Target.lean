import Mathlib

open scoped BigOperators ComplexOrder Kronecker MatrixOrder

abbrev LiPoonSzeRealignment.State (m n : ℕ) :=
  Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ

def LiPoonSzeRealignment.IsDensity {ι : Type*} [Fintype ι] (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

def LiPoonSzeRealignment.IsSeparable {m n : ℕ} (ρ : LiPoonSzeRealignment.State m n) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → Matrix (Fin m) (Fin m) ℂ)
      (τ : Fin k → Matrix (Fin n) (Fin n) ℂ),
    (∀ i, 0 ≤ p i) ∧
    (∑ i, p i = 1) ∧
    (∀ i, LiPoonSzeRealignment.IsDensity (σ i) ∧ LiPoonSzeRealignment.IsDensity (τ i)) ∧
    ρ = ∑ i, (p i : ℂ) • (σ i ⊗ₖ τ i)

def LiPoonSzeRealignment.realign {m n : ℕ} (ρ : LiPoonSzeRealignment.State m n) :
    Matrix (Fin m × Fin m) (Fin n × Fin n) ℂ :=
  fun (i, j) (a, b) => ρ (i, a) (j, b)

noncomputable def LiPoonSzeRealignment.traceNorm {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq ι] [DecidableEq κ] (A : Matrix ι κ ℂ) : ℝ :=
  ∑ i : Fin (Fintype.card ι), A.conjTranspose.toEuclideanLin.singularValues i

/-- The elementary symmetric function of the row-side singular values, counting zeros. -/
noncomputable def LiPoonSzeRealignment.esymmSV {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq ι] [DecidableEq κ] (ℓ : ℕ) (A : Matrix ι κ ℂ) : ℝ :=
  let values : Fin (Fintype.card ι) → ℝ := fun i =>
    A.conjTranspose.toEuclideanLin.singularValues i
  (Finset.univ.val.map values).esymm ℓ

/-- A strict gap between the two attained maxima is equivalent to this separation by a real bound. -/
def wishpool_target_prop : Prop :=
  ∀ (m n ℓ : ℕ), 2 ≤ m → m < n → 2 ≤ ℓ → ℓ ≤ m ^ 2 →
    ∃ ρ : LiPoonSzeRealignment.State m n,
      LiPoonSzeRealignment.IsDensity ρ ∧
      LiPoonSzeRealignment.traceNorm (LiPoonSzeRealignment.realign ρ) ≤ 1 ∧
      ∃ c : ℝ,
        (∀ σ : LiPoonSzeRealignment.State m n, LiPoonSzeRealignment.IsSeparable σ →
          LiPoonSzeRealignment.esymmSV ℓ (LiPoonSzeRealignment.realign σ) ≤ c) ∧
        c < LiPoonSzeRealignment.esymmSV ℓ (LiPoonSzeRealignment.realign ρ)
