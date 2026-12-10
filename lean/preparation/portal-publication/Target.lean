import Mathlib

open MeasureTheory
open scoped BigOperators ENNReal NNReal

abbrev HanceTwentyFourCellSigns := Bool × Bool × Bool × Bool
abbrev HanceTwentyFourCellVertex := (Fin 4 × Bool) ⊕ HanceTwentyFourCellSigns
abbrev HanceTwentyFourCellQuestion := Fin 4 ⊕ (Bool × Bool × Bool)

noncomputable def hanceTwentyFourCellSign (b : Bool) : ℝ := if b then 1 else -1

def hanceTwentyFourCellBits (s : HanceTwentyFourCellSigns) : Fin 4 → Bool :=
  ![s.1, s.2.1, s.2.2.1, s.2.2.2]

noncomputable def hanceTwentyFourCellVertex : HanceTwentyFourCellVertex → Fin 4 → ℝ
  | .inl (i, b), j => if i = j then hanceTwentyFourCellSign b else 0
  | .inr s, j => hanceTwentyFourCellSign (hanceTwentyFourCellBits s j) / 2

noncomputable def hanceTwentyFourCellQuestion : HanceTwentyFourCellQuestion → Fin 4 → ℝ
  | .inl i, j => if i = j then 1 else 0
  | .inr s, j =>
    ![(1 : ℝ) / 2, hanceTwentyFourCellSign s.1 / 2,
      hanceTwentyFourCellSign s.2.1 / 2, hanceTwentyFourCellSign s.2.2 / 2] j

noncomputable def hanceTwentyFourCellDot (x y : Fin 4 → ℝ) : ℝ := ∑ i, x i * y i

noncomputable def hanceTwentyFourCellStatistics (lambda : ℝ)
    (α : HanceTwentyFourCellVertex → ℝ≥0) (n : HanceTwentyFourCellQuestion) (b : Bool) : ℝ :=
  ∑ x, (α x : ℝ) *
    ((1 + hanceTwentyFourCellSign b * lambda *
      hanceTwentyFourCellDot (hanceTwentyFourCellQuestion n) (hanceTwentyFourCellVertex x)) / 2)

noncomputable def hanceTwentyFourCellMixture {Ω : Type*} [MeasurableSpace Ω]
    (α : HanceTwentyFourCellVertex → ℝ≥0) (μ : HanceTwentyFourCellVertex → Measure Ω) : Measure Ω :=
  ∑ x, (α x : ℝ≥0∞) • μ x

structure HanceTwentyFourCellModel (lambda : ℝ) (Ω : Type*) [MeasurableSpace Ω] where
  preparation : HanceTwentyFourCellVertex → Measure Ω
  probability : ∀ x, IsProbabilityMeasure (preparation x)
  response : HanceTwentyFourCellQuestion → Bool → Ω → ℝ
  measurable : ∀ n b, Measurable (response n b)
  nonnegative : ∀ n b ω, 0 ≤ response n b ω
  normalized : ∀ n ω, response n true ω + response n false ω = 1
  reproduce : ∀ x n b, ∫ ω, response n b ω ∂preparation x =
    (1 + hanceTwentyFourCellSign b * lambda *
      hanceTwentyFourCellDot (hanceTwentyFourCellQuestion n) (hanceTwentyFourCellVertex x)) / 2
  noncontextual : ∀ α β : HanceTwentyFourCellVertex → ℝ≥0,
    (∑ x, α x) = 1 → (∑ x, β x) = 1 →
    (∀ n b, hanceTwentyFourCellStatistics lambda α n b =
      hanceTwentyFourCellStatistics lambda β n b) →
    hanceTwentyFourCellMixture α preparation = hanceTwentyFourCellMixture β preparation

def hanceTwentyFourCellAdmissible.{u} (lambda : ℝ) : Prop :=
  ∃ (Ω : Type u) (m : MeasurableSpace Ω), Nonempty (@HanceTwentyFourCellModel lambda Ω m)

universe u

/-- The exact visibility threshold for preparation noncontextuality in the noisy 24-cell. -/
def wishpool_target_prop : Prop :=
  ∀ lambda : ℝ, lambda ∈ Set.Icc (0 : ℝ) 1 →
    (hanceTwentyFourCellAdmissible.{u} lambda ↔ lambda ≤ 1 / 2)
