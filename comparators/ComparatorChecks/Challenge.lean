module

public import SineBetaDLR.StructuralStatements
public import SineBetaDLR.DilationStatement

@[expose] public section

open Filter MeasureTheory Set SineBetaDLR
open scoped ENNReal Topology

namespace SineBetaComparator

theorem theorem11 :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∃ S : PointProcess, IsSineBeta β S ∧
        ∀ P : PointProcess, (IsStationary P ∧ processEnergy q P < ⊤ ∧ CanonicalDLR β P) ↔ P = S := by sorry

theorem theorem11Existence :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∃ S : PointProcess, IsSineBeta β S ∧ IsStationary S ∧
        processEnergy q S < ⊤ ∧ CanonicalDLR β S := by sorry

theorem theorem11Identification :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∀ S P : PointProcess, IsSineBeta β S → IsStationary P →
        processEnergy q P < ⊤ → CanonicalDLR β P → P = S := by sorry

theorem proposition27Rigidity :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∀ P : PointProcess, IsStationary P → processEnergy q P < ⊤ → CanonicalDLR β P →
        ∀ Λ : Set ℝ, MeasurableSet Λ → Bornology.IsBounded Λ →
          @Measurable Configuration ℕ (completedSigma P (exteriorSigma Λ) (exteriorSigma_le Λ))
            inferInstance (fun γ => γ.count Λ) := by sorry

theorem proposition27IntensityAndVariance :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∀ P : PointProcess, IsStationary P → processEnergy q P < ⊤ → CanonicalDLR β P →
        UnitIntensity P ∧ LinearCountDiscrepancy P ∧ SublinearCountDiscrepancy P := by sorry

theorem proposition27UniformMove :
    ∀ (β : ℝ) (P : PointProcess), CanonicalDLR β P → ∀ Λ : Window,
      ∀ᵐ γ ∂P.toMeasure, ∃ M : Configuration → ℝ,
        (∀ ε : ℝ, 0 < ε → ∀ᶠ p : ℕ in atTop,
          1 ≤ p ∧ Λ.carrier ⊆ cutoff p ∧
            ∀ η ∈ Configuration.fibre Λ.carrier (γ.count Λ.carrier),
              |truncatedMove Λ p η γ - M η| < ε) ∧
        0 < partition β Λ γ M ∧ partition β Λ γ M < ⊤ := by sorry

theorem lemma28Simplicity :
    ∀ (β : ℝ) (P : PointProcess), CanonicalDLR β P →
      ∀ᵐ γ ∂P.toMeasure, γ.Simple := by sorry

theorem lemma29CircularDLR :
    ∀ (β : ℝ), 0 < β → ∀ P : PointProcess, IsSineBeta β P → CanonicalDLR β P := by sorry

theorem lemma31Positive :
    ∀ (L : ℝ) (hL : 0 < L) (n : ℕ) (hn : 0 < n) (ζ : Configuration),
      ζ ∈ Configuration.fibre (box n) n → ζ.Simple →
      let D := (n : ℝ) - L
      let a := L / (n : ℝ)
      let η := ζ.dilate a (div_pos hL (Nat.cast_pos.mpr hn))
      intrinsicEnergy L η + ((D ^ 2 * Real.log L : ℝ) : EReal) =
        intrinsicEnergy n ζ +
          ((2 * D / (n : ℝ) * dilationStatistic n ζ +
            (3 / 2 : ℝ) * D ^ 2 + (n : ℝ) * Real.log a : ℝ) : EReal) := by sorry

theorem lemma31Empty :
    intrinsicEnergy 0 Configuration.empty = 0 ∧
      dilationStatistic 0 Configuration.empty = 0 ∧
      ∀ L : ℝ, 0 < L →
        intrinsicEnergy L Configuration.empty + ((L ^ 2 * Real.log L : ℝ) : EReal) =
          (((3 / 2 : ℝ) * L ^ 2 : ℝ) : EReal) := by sorry

theorem lemma91Density :
    ∀ (q : ℝ), 1 < q → q < 2 → ∀ γ : Configuration, pointEnergy q γ < ⊤ →
      Tendsto (fun R : ℝ => (γ.measure (Icc (-R) R)).toReal / (2 * R)) atTop (𝓝 1) := by sorry

theorem lemma92Compression :
    ∀ (β : ℝ) (P : PointProcess), CanonicalDLR β P →
      ∀ (m : ℕ) (hm : 0 < m), ∃ C : PointProcess,
        C.toMeasure = P.toMeasure.map (fun γ => γ.dilate ((m : ℝ)⁻¹)
          (inv_pos.mpr (Nat.cast_pos.mpr hm))) ∧
        CanonicalDLR β C ∧ (IsStationary P → IsStationary C) ∧
        (∀ intensity : ℝ≥0∞, P.toMeasure.bind Configuration.measure = intensity • (volume : Measure ℝ) →
          C.toMeasure.bind Configuration.measure = ((m : ℝ≥0∞) * intensity) • (volume : Measure ℝ)) := by sorry

theorem proposition93Compression :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∀ S : PointProcess, IsSineBeta β S → ∀ (m : ℕ) (hm : 2 ≤ m),
        ∃ C : PointProcess,
          C.toMeasure = S.toMeasure.map (fun γ => γ.dilate ((m : ℝ)⁻¹)
            (inv_pos.mpr (Nat.cast_pos.mpr (lt_of_lt_of_le (Nat.zero_lt_succ 1) hm)))) ∧
          IsStationary C ∧ CanonicalDLR β C ∧ (∀ᵐ γ ∂C.toMeasure, γ.Simple) ∧
          (∀ B : Set ℝ, MeasurableSet B → Bornology.IsBounded B →
            (∫⁻ γ, γ.measure B ∂C.toMeasure) = (m : ℝ≥0∞) * volume B) ∧
          C ≠ S ∧ processEnergy q C = ⊤ := by sorry

theorem vacuumExample :
    ∀ (q β : ℝ), 0 < β → ∃ V : PointProcess,
      V.toMeasure = Measure.dirac Configuration.empty ∧
      IsStationary V ∧ CanonicalDLR β V ∧ ¬ UnitIntensity V ∧ processEnergy q V = ⊤ := by sorry

theorem proposition94Mixture :
    ∀ (q β : ℝ), 1 < q → q < 2 → 0 < β →
      ∀ S : PointProcess, IsSineBeta β S → ∃ M : PointProcess,
        M.toMeasure = (2 : ℝ≥0∞)⁻¹ • Measure.dirac Configuration.empty +
          (2 : ℝ≥0∞)⁻¹ • S.toMeasure.map
            (fun γ => γ.dilate (2 : ℝ)⁻¹ (inv_pos.mpr zero_lt_two)) ∧
        IsStationary M ∧ UnitIntensity M ∧ (∀ᵐ γ ∂M.toMeasure, γ.Simple) ∧
        CanonicalDLR β M ∧ processEnergy q M = ⊤ ∧ M.toMeasure ⟂ₘ S.toMeasure := by sorry

end SineBetaComparator

end
