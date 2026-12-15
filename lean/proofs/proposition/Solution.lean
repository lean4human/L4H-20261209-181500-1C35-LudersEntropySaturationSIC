-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurements.LudersEntropySaturationSIC

open MeasureTheory
open scoped BigOperators CStarAlgebra ComplexOrder Matrix MatrixOrder
open D5.S3.Quantum.Measurements.LudersEntropySaturationSIC (IsMIC typicalEntropy result)
open private ludersState luders_state_density from D5.S3.Quantum.Measurements.LudersEntropySaturationSIC

private theorem luders_typicalEntropy_eq_target (d : ℕ) [NeZero d]
    (e : Fin (d ^ 2) → L4HLudersMatrix d) (hMIC : IsMIC d e) :
    typicalEntropy d e = l4hLudersAverageOutputEntropy d e := by
  unfold typicalEntropy l4hLudersAverageOutputEntropy
  apply MeasureTheory.integral_congr_ae
  refine Filter.Eventually.of_forall ?_
  intro u
  letI : ContinuousFunctionalCalculus ℝ (CStarMatrix (Fin d) (Fin d) ℂ) IsSelfAdjoint :=
    IsSelfAdjoint.instIsometricContinuousFunctionalCalculus.toContinuousFunctionalCalculus
  have hDensity : (ludersState e u).1 =
      CStarMatrix.ofMatrix (l4hLudersOutput e (u.1 * Matrix.single 0 0 1 * u.1ᴴ)) :=
    luders_state_density e u hMIC
  let entropyOfMatrix (x : CStarMatrix (Fin d) (Fin d) ℂ) : ℝ :=
    (Matrix.trace (CStarMatrix.ofMatrix.symm (cfc Real.negMulLog x))).re
  refine Eq.trans ?_ (congrArg entropyOfMatrix hDensity)
  dsimp only [entropyOfMatrix]
  apply D5.S3.Quantum.Information.OrthogonalRecordEntropy.entropy_eq_trace_cfc

theorem wishpool_solution : wishpool_target_prop := by
  intro d _ e hMIC hSat
  have hUpMIC : IsMIC d e := hMIC
  exact result d e hUpMIC ((luders_typicalEntropy_eq_target d e hUpMIC).trans hSat)
