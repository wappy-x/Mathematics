-- Howe-Moore for SL(2, R): in a strongly continuous unitary representation of SL(2, ℝ) with no nonzero invariant vectors every matrix coefficient tends to 0 as the matrix size goes to infinity, a vector fixed by the stretches a_t is fixed by the whole group (Mautner), stretching conjugates the shears by e^(2t) and e^(-2t), and the card's whole-number matrix examples are exact.
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Algebra.Star.Unitary
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

open Filter Matrix
open scoped Topology InnerProductSpace MatrixGroups

/-- The stretch `a_t = diag(e^t, e^(-t))` in SL(2, ℝ). -/
noncomputable def stretch (t : ℝ) : SL(2, ℝ) :=
  ⟨!![Real.exp t, 0; 0, Real.exp (-t)], by
    simp [Matrix.det_fin_two_of, ← Real.exp_add]⟩

/-- The upper shear `n_s = [[1, s], [0, 1]]` in SL(2, ℝ). -/
def upperShear (s : ℝ) : SL(2, ℝ) :=
  ⟨!![1, s; 0, 1], by simp [Matrix.det_fin_two_of]⟩

/-- The lower shear `n̄_s = [[1, 0], [s, 1]]` in SL(2, ℝ). -/
def lowerShear (s : ℝ) : SL(2, ℝ) :=
  ⟨!![1, 0; s, 1], by simp [Matrix.det_fin_two_of]⟩

/-- The size `‖g‖ = √(a² + b² + c² + d²)` of `g = [[a, b], [c, d]]`. -/
noncomputable def matSize (g : SL(2, ℝ)) : ℝ :=
  Real.sqrt (∑ i, ∑ j, (g i j) ^ 2)

/-! Helper lemmas for the proofs below. -/
lemma stretch_conj_shear_aux (t s : ℝ) :
    stretch t * upperShear s * stretch (-t) = upperShear (Real.exp (2 * t) * s) ∧
    stretch t * lowerShear s * stretch (-t) = lowerShear (Real.exp (-(2 * t)) * s) := by
  constructor <;>
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul]
    fin_cases i <;> fin_cases j <;>
      simp [stretch, upperShear, lowerShear, Matrix.mul_apply, Fin.sum_univ_two, two_mul,
        Real.exp_add, Real.exp_neg] <;> field_simp
section rep
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))

lemma rep_mul (g h : SL(2, ℝ)) (x : H) :
    (ρ (g * h) : H →L[ℂ] H) x = (ρ g : H →L[ℂ] H) ((ρ h : H →L[ℂ] H) x) := by
  rw [map_mul]; rfl

lemma rep_one (x : H) : (ρ 1 : H →L[ℂ] H) x = x := by
  rw [map_one]; rfl

lemma rep_norm (g : SL(2, ℝ)) (x : H) : ‖(ρ g : H →L[ℂ] H) x‖ = ‖x‖ :=
  Unitary.norm_map _ _

lemma rep_inner_inv (g : SL(2, ℝ)) (x y : H) :
    ⟪(ρ g : H →L[ℂ] H) x, y⟫_ℂ = ⟪x, (ρ g⁻¹ : H →L[ℂ] H) y⟫_ℂ := by
  rw [← Unitary.inner_map_map (ρ g⁻¹), ← rep_mul, inv_mul_cancel, rep_one]

end rep

lemma upperShear_zero : upperShear 0 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [upperShear]

lemma lowerShear_zero : lowerShear 0 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [lowerShear]

lemma continuous_upperShear : Continuous upperShear := by
  refine continuous_induced_rng.2 ?_
  change Continuous fun s : ℝ => (!![1, s; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ)
  refine continuous_matrix fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp <;> fun_prop

lemma continuous_lowerShear : Continuous lowerShear := by
  refine continuous_induced_rng.2 ?_
  change Continuous fun s : ℝ => (!![1, 0; s, 1] : Matrix (Fin 2) (Fin 2) ℝ)
  refine continuous_matrix fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp <;> fun_prop

lemma tendsto_SL_iff {ι : Type*} {F : Filter ι} {f : ι → SL(2, ℝ)} {g₀ : SL(2, ℝ)} :
    Tendsto f F (𝓝 g₀) ↔ ∀ i j, Tendsto (fun x => (f x : Matrix (Fin 2) (Fin 2) ℝ) i j) F
      (𝓝 ((g₀ : Matrix (Fin 2) (Fin 2) ℝ) i j)) := by
  have e : Topology.IsInducing (fun g : SL(2, ℝ) => (g : Matrix (Fin 2) (Fin 2) ℝ)) := ⟨rfl⟩
  constructor
  · intro h i j
    have hc : Continuous fun g : SL(2, ℝ) => (g : Matrix (Fin 2) (Fin 2) ℝ) i j :=
      (continuous_apply j).comp (Matrix.SpecialLinearGroup.continuous_apply id continuous_id i)
    exact (hc.tendsto g₀).comp h
  · intro h
    refine e.tendsto_nhds_iff.2 (tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun j => h i j)

section rep2
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))

lemma rep_fixed_inv (g : SL(2, ℝ)) (v : H) (h : (ρ g : H →L[ℂ] H) v = v) :
    (ρ g⁻¹ : H →L[ℂ] H) v = v := by
  conv_lhs => rw [← h]
  rw [← rep_mul, inv_mul_cancel, rep_one]

lemma fixed_of_shears (v : H) (hu : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) v = v)
    (hl : ∀ s, (ρ (lowerShear s) : H →L[ℂ] H) v = v) (g : SL(2, ℝ)) :
    (ρ g : H →L[ℂ] H) v = v := by
  have hc : ∀ g : SL(2, ℝ), (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ≠ 0 →
      (ρ g : H →L[ℂ] H) v = v := by
    intro g hc
    have hdet := g.prop
    rw [Matrix.det_fin_two] at hdet
    have hg : g = upperShear (((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 - 1) / (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) *
        lowerShear ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) *
        upperShear (((g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 - 1) / (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0) := by
      ext i j
      rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul]
      fin_cases i <;> fin_cases j <;>
        simp [upperShear, lowerShear, Matrix.mul_apply, Fin.sum_univ_two] <;>
        field_simp <;>
        first
          | linear_combination hdet
          | linear_combination -hdet
          | linear_combination 2 * hdet
          | linear_combination -2 * hdet
          | linear_combination (-2 : ℝ) * hdet
          | ring1
    rw [hg, rep_mul, rep_mul, hu, hl, hu]
  by_cases h : (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 = 0
  · have hdet := g.prop
    rw [Matrix.det_fin_two, h, mul_zero, sub_zero] at hdet
    have ha : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ≠ 0 := by
      intro h0; rw [h0, zero_mul] at hdet; exact zero_ne_one hdet
    have h2 : ((lowerShear 1 * g : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ≠ 0 := by
      rw [Matrix.SpecialLinearGroup.coe_mul]
      simpa [lowerShear, Matrix.mul_apply, Fin.sum_univ_two, h] using ha
    have hg : g = lowerShear (-1) * (lowerShear 1 * g) := by
      rw [← mul_assoc]
      have : lowerShear (-1) * lowerShear 1 = 1 := by
        ext i j
        rw [Matrix.SpecialLinearGroup.coe_mul]
        fin_cases i <;> fin_cases j <;> simp [lowerShear, Matrix.mul_apply, Fin.sum_univ_two]
      rw [this, one_mul]
    rw [hg, rep_mul, hc _ h2, hl]
  · exact hc g h

lemma tendsto_exp_neg_two_mul :
    Tendsto (fun t : ℝ => Real.exp (-(2 * t))) atTop (𝓝 0) :=
  Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop two_pos)

lemma fixed_upper_of_fixed_stretch (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) (s : ℝ) :
    (ρ (upperShear s) : H →L[ℂ] H) v = v := by
  have key : ∀ t : ℝ, ‖(ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖ =
      ‖(ρ (upperShear s) : H →L[ℂ] H) v - v‖ := by
    intro t
    have h := (stretch_conj_shear_aux t (Real.exp (-(2 * t)) * s)).1
    rw [← mul_assoc, ← Real.exp_add, show 2 * t + -(2 * t) = 0 by ring, Real.exp_zero,
      one_mul] at h
    rw [← h, rep_mul, rep_mul, hv (-t)]
    calc ‖(ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖
        = ‖(ρ (stretch t) : H →L[ℂ] H)
            ((ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v)‖ := (rep_norm _ _ _).symm
      _ = _ := by rw [map_sub, hv t]
  have hlim : Tendsto (fun t : ℝ => ‖(ρ (upperShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖)
      atTop (𝓝 ‖(ρ (upperShear (0 * s)) : H →L[ℂ] H) v - v‖) := by
    refine ((((hcont v).comp continuous_upperShear).sub continuous_const).norm.tendsto _).comp ?_
    exact tendsto_exp_neg_two_mul.mul_const s
  rw [zero_mul, upperShear_zero, rep_one, sub_self, norm_zero] at hlim
  simp only [key] at hlim
  exact sub_eq_zero.1 (norm_eq_zero.1 (tendsto_nhds_unique tendsto_const_nhds hlim))

lemma fixed_lower_of_fixed_stretch (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) (s : ℝ) :
    (ρ (lowerShear s) : H →L[ℂ] H) v = v := by
  have key : ∀ t : ℝ, ‖(ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖ =
      ‖(ρ (lowerShear s) : H →L[ℂ] H) v - v‖ := by
    intro t
    have h := (stretch_conj_shear_aux (-t) (Real.exp (-(2 * t)) * s)).2
    rw [← mul_assoc, ← Real.exp_add, show -(2 * -t) + -(2 * t) = 0 by ring, Real.exp_zero,
      one_mul] at h
    rw [← h, rep_mul, rep_mul, hv (-(-t))]
    calc ‖(ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖
        = ‖(ρ (stretch (-t)) : H →L[ℂ] H)
            ((ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v)‖ := (rep_norm _ _ _).symm
      _ = _ := by rw [map_sub, hv (-t)]
  have hlim : Tendsto (fun t : ℝ => ‖(ρ (lowerShear (Real.exp (-(2 * t)) * s)) : H →L[ℂ] H) v - v‖)
      atTop (𝓝 ‖(ρ (lowerShear (0 * s)) : H →L[ℂ] H) v - v‖) := by
    refine ((((hcont v).comp continuous_lowerShear).sub continuous_const).norm.tendsto _).comp ?_
    exact tendsto_exp_neg_two_mul.mul_const s
  rw [zero_mul, lowerShear_zero, rep_one, sub_self, norm_zero] at hlim
  simp only [key] at hlim
  exact sub_eq_zero.1 (norm_eq_zero.1 (tendsto_nhds_unique tendsto_const_nhds hlim))

end rep2

lemma mautner_aux
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))
    (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) :
    ∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v :=
  fixed_of_shears ρ v (fixed_upper_of_fixed_stretch ρ hcont v hv)
    (fixed_lower_of_fixed_stretch ρ hcont v hv)

section rep3
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))

lemma fixed_stretch_of_fixed_upper (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hu : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) v = v) (t : ℝ) :
    (ρ (stretch t) : H →L[ℂ] H) v = v := by
  have hid : ∀ x : ℝ, x ≠ 0 → upperShear ((Real.exp t - 1) / x) * lowerShear x *
      upperShear ((Real.exp (-t) - 1) / x) = lowerShear (x * Real.exp (-t)) * stretch t := by
    intro x hx
    ext i j
    simp only [Matrix.SpecialLinearGroup.coe_mul]
    fin_cases i <;> fin_cases j <;>
      simp [upperShear, lowerShear, stretch, Matrix.mul_apply, Fin.sum_univ_two, Real.exp_neg] <;>
      field_simp <;> ring
  have heq : ∀ x : ℝ, x ≠ 0 →
      ⟪(ρ (lowerShear (x * Real.exp (-t)) * stretch t) : H →L[ℂ] H) v, v⟫_ℂ =
        ⟪(ρ (lowerShear x) : H →L[ℂ] H) v, v⟫_ℂ := by
    intro x hx
    rw [← hid x hx, rep_mul, rep_mul, hu, rep_inner_inv, rep_fixed_inv _ _ _ (hu _)]
  have h1 : Tendsto (fun x : ℝ =>
      ⟪(ρ (lowerShear (x * Real.exp (-t)) * stretch t) : H →L[ℂ] H) v, v⟫_ℂ) (𝓝[≠] 0)
      (𝓝 ⟪(ρ (stretch t) : H →L[ℂ] H) v, v⟫_ℂ) := by
    have hc : Continuous (fun x : ℝ =>
        ⟪(ρ (lowerShear (x * Real.exp (-t)) * stretch t) : H →L[ℂ] H) v, v⟫_ℂ) :=
      ((hcont v).comp ((continuous_lowerShear.comp (continuous_id.mul continuous_const)).mul
        continuous_const)).inner continuous_const
    have := hc.tendsto 0
    simp only [zero_mul, lowerShear_zero, one_mul] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun x : ℝ => ⟪(ρ (lowerShear x) : H →L[ℂ] H) v, v⟫_ℂ) (𝓝[≠] 0)
      (𝓝 ⟪v, v⟫_ℂ) := by
    have hc : Continuous (fun x : ℝ => ⟪(ρ (lowerShear x) : H →L[ℂ] H) v, v⟫_ℂ) :=
      ((hcont v).comp continuous_lowerShear).inner continuous_const
    have := hc.tendsto 0
    simp only [lowerShear_zero, rep_one] at this
    exact this.mono_left nhdsWithin_le_nhds
  have h3 : ⟪(ρ (stretch t) : H →L[ℂ] H) v, v⟫_ℂ = ⟪v, v⟫_ℂ :=
    tendsto_nhds_unique (h1.congr' (eventually_nhdsWithin_of_forall fun x hx => heq x hx)) h2
  have h4 : ‖(ρ (stretch t) : H →L[ℂ] H) v - v‖ ^ 2 = 0 := by
    rw [@norm_sub_sq ℂ, h3, rep_norm, inner_self_eq_norm_sq (𝕜 := ℂ)]
    ring
  exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h4))

lemma fixed_of_fixed_upper (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hu : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) v = v) (g : SL(2, ℝ)) :
    (ρ g : H →L[ℂ] H) v = v :=
  mautner_aux ρ hcont v (fixed_stretch_of_fixed_upper ρ hcont v hu) g

lemma key_weak_zero (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (hnoinv : ∀ v : H, (∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v) → v = 0)
    {ι : Type*} (U : Ultrafilter ι) (γ : ι → SL(2, ℝ))
    (hγ : ∀ s, Tendsto (fun i => (γ i)⁻¹ * upperShear s * γ i) (U : Filter ι) (𝓝 1))
    (x y : H) : Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι) (𝓝 0) := by
  have hbd : ∀ y : H, ∀ i, ‖⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ‖ ≤ ‖x‖ * ‖y‖ := by
    intro y i
    calc _ ≤ ‖(ρ (γ i) : H →L[ℂ] H) x‖ * ‖y‖ := norm_inner_le_norm _ _
      _ = ‖x‖ * ‖y‖ := by rw [rep_norm]
  have hex : ∀ y : H, ∃ c, Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι)
      (𝓝 c) := by
    intro y
    obtain ⟨c, -, hc⟩ := (isCompact_closedBall (0 : ℂ) (‖x‖ * ‖y‖)).ultrafilter_le_nhds
      (Ultrafilter.map (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) U) (by
        rw [Ultrafilter.coe_map, le_principal_iff, Filter.mem_map]
        exact Filter.univ_mem' fun i => by
          simpa [mem_closedBall_zero_iff] using hbd y i)
    exact ⟨c, by rwa [Ultrafilter.coe_map] at hc⟩
  set L : H → ℂ := fun y => limUnder (U : Filter ι) (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ)
    with hLdef
  have hL : ∀ y, Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι) (𝓝 (L y)) :=
    fun y => tendsto_nhds_limUnder (hex y)
  have hadd : ∀ y₁ y₂, L (y₁ + y₂) = L y₁ + L y₂ := fun y₁ y₂ =>
    tendsto_nhds_unique (hL (y₁ + y₂))
      (((hL y₁).add (hL y₂)).congr fun i => (inner_add_right _ _ _).symm)
  have hsmul : ∀ (c : ℂ) y, L (c • y) = c • L y := fun c y =>
    tendsto_nhds_unique (hL (c • y))
      (((hL y).const_mul c).congr fun i => (inner_smul_right _ _ _).symm)
  have hLb : ∀ y, ‖L y‖ ≤ ‖x‖ * ‖y‖ := fun y => le_of_tendsto' (hL y).norm (hbd y)
  let ℓ : H →L[ℂ] ℂ := LinearMap.mkContinuous ⟨⟨L, hadd⟩, hsmul⟩ ‖x‖ hLb
  set z : H := (InnerProductSpace.toDual ℂ H).symm ℓ with hzdef
  have hz : ∀ y, ⟪z, y⟫_ℂ = L y := fun y => by
    rw [hzdef, InnerProductSpace.toDual_symm_apply]
    rfl
  have hfix : ∀ s, (ρ (upperShear s) : H →L[ℂ] H) z = z := by
    intro s
    apply ext_inner_right ℂ
    intro y
    rw [rep_inner_inv, hz, hz]
    refine tendsto_nhds_unique (hL _) ?_
    have e1 : ∀ i, ⟪(ρ (γ i) : H →L[ℂ] H) x, (ρ (upperShear s)⁻¹ : H →L[ℂ] H) y⟫_ℂ =
        ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ + ⟪(ρ (γ i) : H →L[ℂ] H)
          ((ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x - x), y⟫_ℂ := by
      intro i
      rw [← rep_inner_inv, ← rep_mul, map_sub, ← rep_mul, inner_sub_left]
      have : γ i * ((γ i)⁻¹ * upperShear s * γ i) = upperShear s * γ i := by group
      rw [this]
      ring
    have e2 : Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H)
        ((ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x - x), y⟫_ℂ) (U : Filter ι) (𝓝 0) := by
      have hconv : Tendsto (fun i => (ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x)
          (U : Filter ι) (𝓝 x) := by
        have := ((hcont x).tendsto 1).comp (hγ s)
        rwa [rep_one] at this
      have hn := (tendsto_iff_norm_sub_tendsto_zero.1 hconv).mul_const ‖y‖
      rw [zero_mul] at hn
      refine squeeze_zero_norm (fun i => ?_) hn
      calc _ ≤ ‖(ρ (γ i) : H →L[ℂ] H)
            ((ρ ((γ i)⁻¹ * upperShear s * γ i) : H →L[ℂ] H) x - x)‖ * ‖y‖ :=
          norm_inner_le_norm _ _
        _ = _ := by rw [rep_norm]
    have := (hL y).add e2
    rw [add_zero] at this
    exact this.congr fun i => (e1 i).symm
  have hz0 : z = 0 := hnoinv z (fixed_of_fixed_upper ρ hcont z hfix)
  have hLy : L y = 0 := by rw [← hz, hz0, inner_zero_left]
  rw [← hLy]
  exact hL y

lemma key_weak_zero' (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (hnoinv : ∀ v : H, (∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v) → v = 0)
    {ι : Type*} (U : Ultrafilter ι) (γ : ι → SL(2, ℝ))
    (hγ : ∀ s, Tendsto (fun i => γ i * upperShear s * (γ i)⁻¹) (U : Filter ι) (𝓝 1))
    (x y : H) : Tendsto (fun i => ⟪(ρ (γ i) : H →L[ℂ] H) x, y⟫_ℂ) (U : Filter ι) (𝓝 0) := by
  have h := key_weak_zero ρ hcont hnoinv U (fun i => (γ i)⁻¹) (by simpa only [inv_inv] using hγ) y x
  have h' := (Complex.continuous_conj.tendsto 0).comp h
  rw [map_zero] at h'
  refine h'.congr fun i => ?_
  simp only [Function.comp_apply]
  rw [rep_inner_inv, inv_inv, inner_conj_symm]

lemma peel (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    {ι : Type*} {F : Filter ι} (P D Q : ι → SL(2, ℝ)) (P₀ Q₀ : SL(2, ℝ))
    (hP : Tendsto P F (𝓝 P₀)) (hQ : Tendsto Q F (𝓝 Q₀))
    (hD : ∀ x y : H, Tendsto (fun i => ⟪(ρ (D i) : H →L[ℂ] H) x, y⟫_ℂ) F (𝓝 0)) (x y : H) :
    Tendsto (fun i => ⟪(ρ (P i * D i * Q i) : H →L[ℂ] H) x, y⟫_ℂ) F (𝓝 0) := by
  set a₀ := (ρ Q₀ : H →L[ℂ] H) x
  set b₀ := (ρ P₀⁻¹ : H →L[ℂ] H) y
  have e : ∀ i, ⟪(ρ (P i * D i * Q i) : H →L[ℂ] H) x, y⟫_ℂ =
      ⟪(ρ (D i) : H →L[ℂ] H) a₀, b₀⟫_ℂ +
      ⟪(ρ (D i) : H →L[ℂ] H) a₀, (ρ (P i)⁻¹ : H →L[ℂ] H) y - b₀⟫_ℂ +
      ⟪(ρ (D i) : H →L[ℂ] H) ((ρ (Q i) : H →L[ℂ] H) x - a₀), (ρ (P i)⁻¹ : H →L[ℂ] H) y⟫_ℂ := by
    intro i
    rw [rep_mul, rep_mul, rep_inner_inv, map_sub, inner_sub_left, inner_sub_right]
    ring
  have hA : Tendsto (fun i => (ρ (Q i) : H →L[ℂ] H) x) F (𝓝 a₀) := ((hcont x).tendsto Q₀).comp hQ
  have hB : Tendsto (fun i => (ρ (P i)⁻¹ : H →L[ℂ] H) y) F (𝓝 b₀) :=
    ((hcont y).tendsto P₀⁻¹).comp hP.inv
  have t2 : Tendsto (fun i => ⟪(ρ (D i) : H →L[ℂ] H) a₀, (ρ (P i)⁻¹ : H →L[ℂ] H) y - b₀⟫_ℂ) F
      (𝓝 0) := by
    have hn := (tendsto_iff_norm_sub_tendsto_zero.1 hB).const_mul ‖a₀‖
    rw [mul_zero] at hn
    refine squeeze_zero_norm (fun i => ?_) hn
    calc _ ≤ ‖(ρ (D i) : H →L[ℂ] H) a₀‖ * ‖(ρ (P i)⁻¹ : H →L[ℂ] H) y - b₀‖ :=
        norm_inner_le_norm _ _
      _ = _ := by rw [rep_norm]
  have t3 : Tendsto (fun i => ⟪(ρ (D i) : H →L[ℂ] H) ((ρ (Q i) : H →L[ℂ] H) x - a₀),
      (ρ (P i)⁻¹ : H →L[ℂ] H) y⟫_ℂ) F (𝓝 0) := by
    have hn := (tendsto_iff_norm_sub_tendsto_zero.1 hA).mul_const ‖y‖
    rw [zero_mul] at hn
    refine squeeze_zero_norm (fun i => ?_) hn
    calc _ ≤ ‖(ρ (D i) : H →L[ℂ] H) ((ρ (Q i) : H →L[ℂ] H) x - a₀)‖ *
          ‖(ρ (P i)⁻¹ : H →L[ℂ] H) y‖ := norm_inner_le_norm _ _
      _ = _ := by rw [rep_norm, rep_norm]
  have := ((hD a₀ b₀).add t2).add t3
  rw [add_zero, add_zero] at this
  exact this.congr fun i => (e i).symm

end rep3

/-! Iwasawa-type decomposition `g = k b` used in the proof of Howe-Moore. -/

/-- `√(a² + c²)`, the length of the first column of `g`. -/
noncomputable def colLen (g : SL(2, ℝ)) : ℝ :=
  Real.sqrt ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ^ 2 + (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ^ 2)

lemma colLen_sq (g : SL(2, ℝ)) :
    colLen g ^ 2 = (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ^ 2 + (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ^ 2 :=
  Real.sq_sqrt (by positivity)

lemma colLen_pos (g : SL(2, ℝ)) : 0 < colLen g := by
  have hdet := g.prop
  rw [Matrix.det_fin_two] at hdet
  apply Real.sqrt_pos.2
  by_contra h
  push Not at h
  have ha : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 = 0 := by
    nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0),
      sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0)]
  have hc : (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 = 0 := by
    nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0),
      sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0)]
  rw [ha, hc] at hdet
  simp at hdet

/-- The rotation part `k` of `g = k b`. -/
noncomputable def rotPart (g : SL(2, ℝ)) : SL(2, ℝ) :=
  ⟨!![(g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 / colLen g, -((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 / colLen g);
      (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 / colLen g, (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 / colLen g],
    by
      have h1 := colLen_sq g
      have h2 := (colLen_pos g).ne'
      simp only [Matrix.det_fin_two_of]
      field_simp
      linarith⟩

/-- The off-diagonal entry `(ab + cd)/√(a² + c²)` of the triangular part. -/
noncomputable def triOff (g : SL(2, ℝ)) : ℝ :=
  ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 * (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1 +
    (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 * (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1) / colLen g

/-- The upper triangular part `b` of `g = k b`. -/
noncomputable def triPart (g : SL(2, ℝ)) : SL(2, ℝ) :=
  ⟨!![colLen g, triOff g; 0, (colLen g)⁻¹], by
    simp [Matrix.det_fin_two_of, (colLen_pos g).ne']⟩

lemma rotPart_mul_triPart (g : SL(2, ℝ)) : rotPart g * triPart g = g := by
  have hdet := g.prop
  rw [Matrix.det_fin_two] at hdet
  have h1 := colLen_sq g
  have h2 := (colLen_pos g).ne'
  ext i j
  rw [Matrix.SpecialLinearGroup.coe_mul]
  fin_cases i <;> fin_cases j <;>
    simp [rotPart, triPart, triOff, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp
  · linear_combination (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 * hdet -
      (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1 * h1
  · linear_combination (-(g : Matrix (Fin 2) (Fin 2) ℝ) 0 0) * hdet -
      (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 * h1

lemma conj_eq_of_mul_eq {a n h : SL(2, ℝ)} (H : n * a = a * h) : a⁻¹ * n * a = h := by
  rw [mul_assoc, H, ← mul_assoc, inv_mul_cancel, one_mul]

lemma conj_eq_of_mul_eq' {a n h : SL(2, ℝ)} (H : a * n = h * a) : a * n * a⁻¹ = h := by
  rw [H, mul_assoc, mul_inv_cancel, mul_one]

lemma triPart_conj (g : SL(2, ℝ)) (s : ℝ) :
    (triPart g)⁻¹ * upperShear s * triPart g = upperShear (s / colLen g ^ 2) := by
  apply conj_eq_of_mul_eq
  have h2 := (colLen_pos g).ne'
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul]
  fin_cases i <;> fin_cases j <;>
    simp [triPart, upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

lemma triPart_conj' (g : SL(2, ℝ)) (s : ℝ) :
    triPart g * upperShear s * (triPart g)⁻¹ = upperShear (colLen g ^ 2 * s) := by
  apply conj_eq_of_mul_eq'
  have h2 := (colLen_pos g).ne'
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul]
  fin_cases i <;> fin_cases j <;>
    simp [triPart, upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `diag(u, 1/u)` for `u ≠ 0` (and `1` for `u = 0`). -/
noncomputable def diagSL (u : ℝ) : SL(2, ℝ) :=
  if h : u = 0 then 1 else ⟨!![u, 0; 0, u⁻¹], by simp [Matrix.det_fin_two_of, h]⟩

lemma diagSL_coe (u : ℝ) (h : u ≠ 0) :
    (diagSL u : Matrix (Fin 2) (Fin 2) ℝ) = !![u, 0; 0, u⁻¹] := by
  simp [diagSL, h]

/-- The quarter turn `[[0, 1], [-1, 0]]`. -/
def quarterTurn : SL(2, ℝ) := ⟨!![0, 1; -1, 0], by simp [Matrix.det_fin_two_of]⟩

lemma diagSL_conj (u : ℝ) (h : u ≠ 0) (s : ℝ) :
    (diagSL u)⁻¹ * upperShear s * diagSL u = upperShear (s / u ^ 2) := by
  apply conj_eq_of_mul_eq
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, diagSL_coe u h]
  fin_cases i <;> fin_cases j <;>
    simp [upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp

lemma triPart_eq (g : SL(2, ℝ)) :
    triPart g = diagSL (colLen g) * upperShear (triOff g / colLen g) := by
  have h2 := (colLen_pos g).ne'
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, diagSL_coe _ h2]
  fin_cases i <;> fin_cases j <;>
    simp [triPart, upperShear, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp

lemma upperShear_decomp (u : ℝ) (h : u ≠ 0) :
    upperShear u = lowerShear u⁻¹ * diagSL u * quarterTurn * lowerShear u⁻¹ := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, diagSL_coe u h]
  fin_cases i <;> fin_cases j <;>
    simp [upperShear, lowerShear, quarterTurn, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> ring

lemma matSize_sq (g : SL(2, ℝ)) :
    matSize g ^ 2 = colLen g ^ 2 + triOff g ^ 2 + (colLen g)⁻¹ ^ 2 := by
  have hdet := g.prop
  rw [Matrix.det_fin_two] at hdet
  have h1 := colLen_sq g
  have h2 := (colLen_pos g).ne'
  rw [matSize, Real.sq_sqrt (by positivity)]
  simp only [Fin.sum_univ_two, triOff]
  rw [div_pow, inv_pow, h1]
  have h3 : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 ^ 2 + (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 ^ 2 ≠ 0 := by
    rw [← h1]; positivity
  field_simp
  linear_combination ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 * (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 -
      (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1 * (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 + 1) * hdet

lemma diagSL_colLen (g : SL(2, ℝ)) :
    (diagSL (colLen g) : Matrix (Fin 2) (Fin 2) ℝ) = !![colLen g, 0; 0, (colLen g)⁻¹] :=
  diagSL_coe _ (colLen_pos g).ne'

lemma ultra_lim_of_bdd {ι : Type*} (U : Ultrafilter ι) (f : ι → ℝ) (a b : ℝ)
    (h : ∀ᶠ i in (U : Filter ι), f i ∈ Set.Icc a b) :
    ∃ c ∈ Set.Icc a b, Tendsto f (U : Filter ι) (𝓝 c) := by
  obtain ⟨c, hc, hl⟩ := (isCompact_Icc (a := a) (b := b)).ultrafilter_le_nhds
    (Ultrafilter.map f U) (by rw [Ultrafilter.coe_map, le_principal_iff]; exact h)
  exact ⟨c, hc, by rwa [Ultrafilter.coe_map] at hl⟩

lemma entry_div_colLen_mem (g : SL(2, ℝ)) (i : Fin 2) (hi : i = 0 ∨ i = 1) :
    (g : Matrix (Fin 2) (Fin 2) ℝ) i 0 / colLen g ∈ Set.Icc (-1 : ℝ) 1 := by
  have hr := colLen_pos g
  rw [Set.mem_Icc, ← abs_le, abs_div, abs_of_pos hr, div_le_one hr]
  apply Real.abs_le_sqrt
  rcases hi with rfl | rfl
  · nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 1 0)]
  · nlinarith [sq_nonneg ((g : Matrix (Fin 2) (Fin 2) ℝ) 0 0)]

lemma abs_triOff_div_lower (g : SL(2, ℝ)) (r₀ : ℝ) (hr₀ : 0 < r₀)
    (hg : colLen g ∈ Set.Ioo (r₀ / 2) (2 * r₀)) :
    (matSize g + -(2 * r₀ + 2 / r₀)) / (2 * r₀) ≤ |triOff g / colLen g| := by
  have hS2 := matSize_sq g
  have hSnn : 0 ≤ matSize g := Real.sqrt_nonneg _
  have hr := colLen_pos g
  have hri : 0 < (colLen g)⁻¹ := inv_pos.2 hr
  have hx := abs_nonneg (triOff g)
  have hsq : matSize g ^ 2 ≤ (colLen g + |triOff g| + (colLen g)⁻¹) ^ 2 := by
    rw [hS2]
    nlinarith [sq_abs (triOff g), mul_nonneg hr.le hx, mul_nonneg hx hri.le, mul_pos hr hri]
  have hT : matSize g ≤ colLen g + |triOff g| + (colLen g)⁻¹ := by
    nlinarith [sq_nonneg (matSize g - (colLen g + |triOff g| + (colLen g)⁻¹))]
  have hinv : (colLen g)⁻¹ < 2 / r₀ := by
    have := one_div_lt_one_div_of_lt (by positivity : 0 < r₀ / 2) hg.1
    rwa [one_div_div, one_div] at this
  have h1 : matSize g + -(2 * r₀ + 2 / r₀) ≤ |triOff g| := by linarith [hg.2]
  rw [abs_div, abs_of_pos hr, div_le_div_iff₀ (by positivity) hr]
  nlinarith [mul_nonneg (sub_nonneg.2 h1) hr.le, mul_nonneg hx (sub_nonneg.2 hg.2.le)]

#print axioms stretch_conj_shear_aux
#print axioms rep_mul
#print axioms rep_one
#print axioms rep_norm
#print axioms rep_inner_inv
#print axioms upperShear_zero
#print axioms lowerShear_zero
#print axioms continuous_upperShear
#print axioms continuous_lowerShear
#print axioms tendsto_SL_iff
#print axioms rep_fixed_inv
#print axioms fixed_of_shears
#print axioms tendsto_exp_neg_two_mul
#print axioms fixed_upper_of_fixed_stretch
#print axioms fixed_lower_of_fixed_stretch
#print axioms mautner_aux
#print axioms fixed_stretch_of_fixed_upper
#print axioms fixed_of_fixed_upper
#print axioms key_weak_zero
#print axioms key_weak_zero'
#print axioms peel
#print axioms colLen_sq
#print axioms colLen_pos
#print axioms rotPart_mul_triPart
#print axioms conj_eq_of_mul_eq
#print axioms conj_eq_of_mul_eq'
#print axioms triPart_conj
#print axioms triPart_conj'
#print axioms diagSL_coe
#print axioms diagSL_conj
#print axioms triPart_eq
#print axioms upperShear_decomp
#print axioms matSize_sq
#print axioms diagSL_colLen
#print axioms ultra_lim_of_bdd
#print axioms entry_div_colLen_mem
#print axioms abs_triOff_div_lower

/-- **Conjugation identity.** Stretching, shearing by `s` and un-stretching is a shear by
`e^(2t) s`: `a_t n_s a_(-t) = n_(e^(2t) s)`; for the lower shear the factor is `e^(-2t)`:
`a_t n̄_s a_(-t) = n̄_(e^(-2t) s)`. -/
theorem stretch_conj_shear (t s : ℝ) :
    stretch t * upperShear s * stretch (-t) = upperShear (Real.exp (2 * t) * s) ∧
    stretch t * lowerShear s * stretch (-t) = lowerShear (Real.exp (-(2 * t)) * s) := by
  exact stretch_conj_shear_aux t s

/-- **Mautner phenomenon for SL(2, ℝ).** Let `ρ` be a unitary representation of SL(2, ℝ) on a
complex Hilbert space that is continuous in `g` (each `g ↦ ρ(g) v` is continuous). A vector
left fixed by every stretch `a_t = diag(e^t, e^(-t))` is left fixed by every element of the
group. -/
theorem mautner_fixed_by_stretch_fixed_by_group
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))
    (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (v : H) (hv : ∀ t : ℝ, (ρ (stretch t) : H →L[ℂ] H) v = v) :
    ∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v := by
  exact mautner_aux ρ hcont v hv

/-- **Howe-Moore for SL(2, ℝ).** Let `ρ` be a unitary representation of SL(2, ℝ) on a complex
Hilbert space that is continuous in `g` and has no nonzero vector fixed by the whole group.
Then for every two vectors `v, w` the matrix coefficient `⟨ρ(g) v, w⟩` tends to 0 as the size
`‖g‖ = √(a² + b² + c² + d²)` of `g` goes to infinity. -/
theorem howe_moore_matrix_coefficients_tend_to_zero
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : SL(2, ℝ) →* unitary (H →L[ℂ] H))
    (hcont : ∀ v : H, Continuous fun g => (ρ g : H →L[ℂ] H) v)
    (hnoinv : ∀ v : H, (∀ g : SL(2, ℝ), (ρ g : H →L[ℂ] H) v = v) → v = 0)
    (v w : H) :
    Tendsto (fun g : SL(2, ℝ) => ⟪(ρ g : H →L[ℂ] H) v, w⟫_ℂ)
      (comap matSize atTop) (𝓝 0) := by
  rw [tendsto_iff_ultrafilter]
  intro U hU
  have hS : Tendsto matSize (U : Filter (SL(2, ℝ))) atTop := tendsto_comap.mono_left hU
  obtain ⟨α₀, -, hα⟩ := ultra_lim_of_bdd U _ _ _
    (Eventually.of_forall fun g => entry_div_colLen_mem g 0 (Or.inl rfl))
  obtain ⟨γ₀, -, hγ⟩ := ultra_lim_of_bdd U _ _ _
    (Eventually.of_forall fun g => entry_div_colLen_mem g 1 (Or.inr rfl))
  have hαγ : α₀ * α₀ + γ₀ * γ₀ = 1 := by
    refine tendsto_nhds_unique ((hα.mul hα).add (hγ.mul hγ)) (tendsto_const_nhds.congr fun g => ?_)
    have h1 := colLen_sq g
    have h2 := (colLen_pos g).ne'
    field_simp
    linarith
  let k₀ : SL(2, ℝ) := ⟨!![α₀, -γ₀; γ₀, α₀], by simp [Matrix.det_fin_two_of]; linarith⟩
  have hk : Tendsto rotPart (U : Filter (SL(2, ℝ))) (𝓝 k₀) := by
    rw [tendsto_SL_iff]
    intro i j
    fin_cases i <;> fin_cases j <;> simp [rotPart, k₀]
    all_goals first | exact hα | exact hγ
  have hdecomp : ∀ g, rotPart g * triPart g * 1 = g := fun g => by
    rw [mul_one, rotPart_mul_triPart]
  by_cases hbdd : ∃ M, ∀ᶠ g in (U : Filter (SL(2, ℝ))), colLen g ≤ M
  · obtain ⟨M, hM⟩ := hbdd
    obtain ⟨r₀, hr₀, hr⟩ := ultra_lim_of_bdd U colLen 0 M
      (hM.mono fun g hg => ⟨(colLen_pos g).le, hg⟩)
    rcases hr₀.1.eq_or_lt with h0 | hpos
    · -- the first column shrinks: conjugating by the triangular part contracts the shears
      have hD := key_weak_zero' ρ hcont hnoinv U triPart (fun s => by
        simp only [triPart_conj']
        rw [← upperShear_zero]
        refine (continuous_upperShear.tendsto 0).comp ?_
        have := (hr.pow 2).mul_const s
        rwa [← h0, zero_pow two_ne_zero, zero_mul] at this)
      exact (peel ρ hcont rotPart triPart (fun _ => 1) k₀ 1 hk tendsto_const_nhds hD v w).congr
        fun g => by rw [hdecomp]
    · -- the first column stays bounded and away from 0: the shear part goes to infinity
      set u : SL(2, ℝ) → ℝ := fun g => triOff g / colLen g with hudef
      have hev : ∀ᶠ g in (U : Filter (SL(2, ℝ))), colLen g ∈ Set.Ioo (r₀ / 2) (2 * r₀) :=
        hr.eventually (Ioo_mem_nhds (by linarith) (by linarith))
      have hu : Tendsto (fun g => |u g|) (U : Filter (SL(2, ℝ))) atTop := by
        have hlow : Tendsto (fun g => (matSize g + -(2 * r₀ + 2 / r₀)) / (2 * r₀))
            (U : Filter (SL(2, ℝ))) atTop :=
          (tendsto_atTop_add_const_right _ _ hS).atTop_div_const (by positivity)
        refine tendsto_atTop_mono' _ ?_ hlow
        filter_upwards [hev] with g hg
        exact abs_triOff_div_lower g r₀ hpos hg
      have hune : ∀ᶠ g in (U : Filter (SL(2, ℝ))), u g ≠ 0 :=
        (hu.eventually_gt_atTop 0).mono fun g hg => abs_pos.1 hg
      have hinv : Tendsto (fun g => (u g)⁻¹) (U : Filter (SL(2, ℝ))) (𝓝 0) := by
        have := tendsto_inv_atTop_zero.comp hu
        refine (tendsto_zero_iff_norm_tendsto_zero).2 (this.congr fun g => ?_)
        simp [Real.norm_eq_abs]
      have hD := key_weak_zero ρ hcont hnoinv U (fun g => diagSL (u g)) (fun s => by
        have h1 : Tendsto (fun g => upperShear (s / u g ^ 2)) (U : Filter (SL(2, ℝ))) (𝓝 1) := by
          rw [← upperShear_zero]
          refine (continuous_upperShear.tendsto 0).comp ?_
          refine tendsto_const_nhds.div_atTop ?_
          exact ((tendsto_pow_atTop two_ne_zero).comp hu).congr fun g => by simp [sq_abs]
        exact h1.congr' (hune.mono fun g hg => (diagSL_conj _ hg s).symm))
      have hdg : Tendsto (fun g => diagSL (colLen g)) (U : Filter (SL(2, ℝ))) (𝓝 (diagSL r₀)) := by
        rw [tendsto_SL_iff]
        intro i j
        simp only [diagSL_colLen, diagSL_coe _ hpos.ne']
        fin_cases i <;> fin_cases j <;> simp
        · exact hr
        · exact hr.inv₀ hpos.ne'
      have hlow : Tendsto (fun g => lowerShear (u g)⁻¹) (U : Filter (SL(2, ℝ)))
          (𝓝 (lowerShear 0)) := (continuous_lowerShear.tendsto 0).comp hinv
      have hP := (hk.mul hdg).mul hlow
      have hQ := (tendsto_const_nhds (x := quarterTurn)).mul hlow
      have := peel ρ hcont (fun g => rotPart g * diagSL (colLen g) * lowerShear (u g)⁻¹)
        (fun g => diagSL (u g)) (fun g => quarterTurn * lowerShear (u g)⁻¹) _ _ hP hQ hD v w
      refine this.congr' (hune.mono fun g hg => ?_)
      have e : rotPart g * diagSL (colLen g) * lowerShear (u g)⁻¹ * diagSL (u g) *
          (quarterTurn * lowerShear (u g)⁻¹) = g := by
        conv_rhs => rw [← rotPart_mul_triPart g, triPart_eq, upperShear_decomp _ hg]
        simp only [mul_assoc]
      simp only [e]
  · have hA : Tendsto colLen (U : Filter (SL(2, ℝ))) atTop := tendsto_atTop.2 fun M =>
      (Ultrafilter.eventually_not.2 fun h => hbdd ⟨M, h⟩).mono fun g hg => (not_le.1 hg).le
    have hD := key_weak_zero ρ hcont hnoinv U triPart (fun s => by
      simp only [triPart_conj]
      rw [← upperShear_zero]
      refine (continuous_upperShear.tendsto 0).comp ?_
      exact tendsto_const_nhds.div_atTop ((tendsto_pow_atTop two_ne_zero).comp hA))
    exact (peel ρ hcont rotPart triPart (fun _ => 1) k₀ 1 hk tendsto_const_nhds hD v w).congr
      fun g => by rw [hdecomp]

/-! The card's whole-number examples. -/

-- The house matrix g = [[2, 1], [1, 1]] has determinant 1, trace 3 and size squared 4+1+1+1 = 7.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  simp [Matrix.det_fin_two_of]
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 3 := by
  simp [Matrix.trace_fin_two_of]
example : (2 : ℤ) ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2 = 7 := by norm_num

-- Its powers: g² = [[5, 3], [3, 2]] (trace 7), and g³, g⁴ have traces 18 and 47.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 = !![5, 3; 3, 2] := by
  simp [sq]
example : ((!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3).trace = 18 := by
  simp [pow_succ, Matrix.trace_fin_two_of]
example : ((!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) ^ 4).trace = 47 := by
  simp [pow_succ, Matrix.trace_fin_two_of]

-- The factorisation g = n_((a-1)/c) n̄_c n_((d-1)/c) for the house matrix (a = 2, c = 1, d = 1):
-- n_1 n̄_1 n_0 = [[2, 1], [1, 1]].
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 1, 1] * !![1, 0; 0, 1]
    = !![2, 1; 1, 1] := by
  simp

-- A quarter turn swaps the shears: k_(π/2) n_1 k_(π/2)⁻¹ = n̄_(-1).
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 1; 0, 1] * !![0, 1; -1, 0]
    = !![1, 0; -1, 1] := by
  simp

#print axioms stretch_conj_shear
#print axioms mautner_fixed_by_stretch_fixed_by_group
#print axioms howe_moore_matrix_coefficients_tend_to_zero
