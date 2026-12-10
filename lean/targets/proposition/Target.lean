import Mathlib

open MeasureTheory TopologicalSpace
open scoped BigOperators CStarAlgebra ComplexOrder Matrix MatrixOrder

abbrev L4HLudersMatrix (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

/-- The effects of a minimal informationally complete measurement. -/
def l4hLudersIsMIC (d : ℕ) (e : Fin (d ^ 2) → L4HLudersMatrix d) : Prop :=
  (∀ i, (e i).PosSemidef) ∧
    (∑ i, e i = 1) ∧ LinearIndependent ℂ e

/-- A rank-one equiangular MIC, with rank one expressed by trace-one projections. -/
def l4hLudersIsSIC (d : ℕ) (e : Fin (d ^ 2) → L4HLudersMatrix d) : Prop :=
  l4hLudersIsMIC d e ∧
    (∀ i, ∃ c : ℝ, ∃ p : L4HLudersMatrix d,
      p.IsHermitian ∧ p * p = p ∧ p.trace = 1 ∧ e i = (c : ℂ) • p) ∧
    ∃ a b : ℂ, ∀ i j, (e i * e j).trace = if i = j then a else b

/-- The Lüders channel applies the positive square root of each effect on both sides. -/
noncomputable def l4hLudersOutput {d : ℕ} (e : Fin (d ^ 2) → L4HLudersMatrix d)
    (x : L4HLudersMatrix d) : L4HLudersMatrix d :=
  ∑ i, CFC.sqrt (e i) * x * CFC.sqrt (e i)

open scoped Matrix.Norms.Elementwise in
private theorem l4hLudersUnitaryCompact (d : ℕ) :
    CompactSpace (Matrix.unitaryGroup (Fin d) ℂ) := by
  apply isCompact_iff_compactSpace.mp
  apply Metric.isCompact_of_isClosed_isBounded
  · exact isClosed_unitary (R := L4HLudersMatrix d)
  · apply (Metric.isBounded_closedBall (x := (0 : L4HLudersMatrix d)) (r := 1)).subset
    intro U hU
    simp only [Metric.mem_closedBall, dist_zero_right]
    rw [Matrix.norm_le_iff (by norm_num : (0 : ℝ) ≤ 1)]
    exact entry_norm_bound_of_unitary hU

/-- Uniformly rotate a fixed pure projector and average the output entropy. -/
noncomputable def l4hLudersAverageOutputEntropy (d : ℕ) [NeZero d]
    (e : Fin (d ^ 2) → L4HLudersMatrix d) : ℝ :=
  letI : CompactSpace (Matrix.unitaryGroup (Fin d) ℂ) := l4hLudersUnitaryCompact d
  letI : MeasurableSpace (Matrix.unitaryGroup (Fin d) ℂ) := borel _
  letI : BorelSpace (Matrix.unitaryGroup (Fin d) ℂ) := ⟨rfl⟩
  letI : ContinuousFunctionalCalculus ℝ (CStarMatrix (Fin d) (Fin d) ℂ) IsSelfAdjoint :=
    IsSelfAdjoint.instIsometricContinuousFunctionalCalculus.toContinuousFunctionalCalculus
  ∫ u : Matrix.unitaryGroup (Fin d) ℂ,
    let p : L4HLudersMatrix d := u.1 * Matrix.single 0 0 1 * u.1ᴴ
    let output := CStarMatrix.ofMatrix (l4hLudersOutput e p)
    (Matrix.trace (CStarMatrix.ofMatrix.symm (cfc Real.negMulLog output))).re
  ∂(Measure.haarMeasure (⊤ : PositiveCompacts (Matrix.unitaryGroup (Fin d) ℂ)))

/-- DeBrota and Stacey, arXiv:1907.10999v2, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d] (e : Fin (d ^ 2) → L4HLudersMatrix d),
    l4hLudersIsMIC d e →
    l4hLudersAverageOutputEntropy d e = Real.log (d + 1) - 2 / (d + 1) * Real.log 2 →
    ∃ f : Fin (d ^ 2) → L4HLudersMatrix d, l4hLudersIsSIC d f
