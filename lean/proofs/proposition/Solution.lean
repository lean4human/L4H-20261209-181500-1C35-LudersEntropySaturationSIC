-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurements.LudersEntropySaturationSIC

open MeasureTheory
open D5.S3.Quantum.Measurements.LudersEntropySaturationSIC (IsMIC typicalEntropy result)
open private luders_state_density from D5.S3.Quantum.Measurements.LudersEntropySaturationSIC

private theorem luders_typicalEntropy_eq_target (d : ℕ) [NeZero d]
    (e : Fin (d ^ 2) → L4HLudersMatrix d) (hMIC : IsMIC d e) :
    typicalEntropy d e = l4hLudersAverageOutputEntropy d e := by
  unfold typicalEntropy l4hLudersAverageOutputEntropy
  apply MeasureTheory.integral_congr_ae
  exact Filter.Eventually.of_forall fun u => by
    rw [D5.S3.Quantum.Information.OrthogonalRecordEntropy.entropy_eq_trace_cfc,
      luders_state_density e u hMIC] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro d _ e hMIC hSat
  have hUpMIC : IsMIC d e := hMIC
  exact result d e hUpMIC ((luders_typicalEntropy_eq_target d e hUpMIC).trans hSat)
