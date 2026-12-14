-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Entanglement.Witness.LiPoonSzeP2

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder
open D5.S3.Quantum.Entanglement.Witness.RealignmentSchurBound
open D5.S3.Quantum.Foundation.FiniteTraceDistance (traceNorm)

/-- The CFC trace norm equals the frozen row-side singular-value sum. -/
private theorem liPoonSzeCfcTraceNorm_eq_traceNorm {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq ι] [DecidableEq κ] (A : Matrix ι κ ℂ) :
    traceNorm A = LiPoonSzeRealignment.traceNorm A := by
  change traceNorm A = ∑ i : Fin (Fintype.card ι), singularVector A i
  let hG := A.posSemidef_self_mul_conjTranspose.isHermitian
  have ht : traceNorm A = ∑ i, Real.sqrt (hG.eigenvalues i) := by
    rw [← D5.S3.Quantum.Entanglement.PermutationCriteria.NormInvariance.traceNorm_conjTranspose_rect A]
    unfold D5.S3.Quantum.Foundation.FiniteTraceDistance.traceNorm
    rw [Matrix.conjTranspose_conjTranspose,
      CFC.sqrt_eq_real_sqrt (A * Aᴴ)
        (Matrix.nonneg_iff_posSemidef.mpr A.posSemidef_self_mul_conjTranspose),
      cfcₙ_eq_cfc, Matrix.IsHermitian.cfc_eq hG, Matrix.IsHermitian.cfc]
    simp [Matrix.trace_mul_comm, Matrix.mul_assoc]
  rw [ht]
  simp_rw [singularVector_eq_sqrt_rowGram]
  exact Equiv.sum_comp (Fintype.equivOfCardEq (Fintype.card_fin _)).symm
    (fun i => Real.sqrt (hG.eigenvalues₀ i))

theorem wishpool_solution : wishpool_target_prop := by
  intro m n ℓ hm hmn hℓ hℓm
  simpa only [LiPoonSzeRealignment.IsDensity, LiPoonSzeRealignment.IsSeparable,
    LiPoonSzeRealignment.realign, LiPoonSzeRealignment.esymmSV,
    D5.S3.Quantum.Information.SLDSpectralEnergy.IsDensity,
    D5.S3.Quantum.QuantumChannels.IptPptSquaredEquivalence.IsSeparable,
    D5.S3.Quantum.Entanglement.Witness.RealignmentSchurBound.realign,
    D5.S3.Quantum.Entanglement.Witness.RealignmentSchurBound.esymmSV,
    D5.S3.Quantum.Entanglement.Witness.RealignmentSchurBound.singularVector,
    liPoonSzeCfcTraceNorm_eq_traceNorm] using!
    D5.S3.Quantum.Entanglement.Witness.LiPoonSzeP2.result m n ℓ hm hmn hℓ hℓm
