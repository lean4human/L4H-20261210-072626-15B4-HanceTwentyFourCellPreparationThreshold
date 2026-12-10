-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.QuantumContext.HanceTwentyFourCellThreshold

universe u

theorem wishpool_solution :
    ∀ lambda : ℝ, lambda ∈ Set.Icc (0 : ℝ) 1 →
      (hanceTwentyFourCellAdmissible.{u} lambda ↔ lambda ≤ 1 / 2) := by
  intro lambda hLambda
  refine Iff.trans ?_
    (D5.S3.QuantumContext.HanceTwentyFourCellThreshold.result.{u} lambda hLambda)
  constructor
  · rintro ⟨Ω, m, ⟨model⟩⟩
    exact ⟨Ω, m, ⟨⟨model.preparation, model.probability, model.response,
      model.measurable, model.nonnegative, model.normalized, model.reproduce,
      model.noncontextual⟩⟩⟩
  · rintro ⟨Ω, m, ⟨model⟩⟩
    exact ⟨Ω, m, ⟨⟨model.preparation, model.probability, model.response,
      model.measurable, model.nonnegative, model.normalized, model.reproduce,
      model.noncontextual⟩⟩⟩
