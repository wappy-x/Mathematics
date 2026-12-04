-- SL(2, R) and the hyperbolic plane: SL(2, R) moves the upper half-plane by distance-keeping Mobius maps, the size of the trace sorts each element into a rotation, a shear or a stretch that slides by 2 arcosh(|trace|/2), and every element splits uniquely as rotation times stretch times shear (Iwasawa) and as rotation, stretch, rotation (Cartan).
import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
import Mathlib.Analysis.Complex.UpperHalfPlane.FixedPoints
import Mathlib.Analysis.SpecialFunctions.Arcosh
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum

open UpperHalfPlane Matrix
open scoped MatrixGroups

lemma sl2_det_entries (g : SL(2, ℝ)) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.det_coe
  rwa [Matrix.det_fin_two] at this

lemma sl2_coe_smul (g : SL(2, ℝ)) (z : ℍ) :
    ((g • z : ℍ) : ℂ) = (g 0 0 * z + g 0 1) / (g 1 0 * z + g 1 1) := by
  simpa using coe_specialLinearGroup_apply g z

lemma sl2_denom_ne_zero (g : SL(2, ℝ)) (z : ℍ) : ((g 1 0 : ℂ) * z + g 1 1) ≠ 0 := by
  intro h
  have him := congrArg Complex.im h
  have hre := congrArg Complex.re h
  simp at him hre
  have hy := z.im_pos
  have hdet := sl2_det_entries g
  have hc : g 1 0 = 0 := by
    rcases him with h | h
    · exact h
    · linarith
  rw [hc] at hre hdet
  simp at hre
  rw [hre] at hdet
  simp at hdet

lemma sl2_normSq_denom (g : SL(2, ℝ)) (z : ℍ) :
    Complex.normSq ((g 1 0 : ℂ) * z + g 1 1) = (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 := by
  rw [Complex.normSq_apply]
  simp
  ring

lemma sl2_N_pos (g : SL(2, ℝ)) (z : ℍ) :
    0 < (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 := by
  rw [← sl2_normSq_denom]
  exact Complex.normSq_pos.mpr (sl2_denom_ne_zero g z)

lemma sl2_im_smul (g : SL(2, ℝ)) (z : ℍ) :
    (g • z).im = z.im / ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) := by
  have hdet := sl2_det_entries g
  rw [← coe_im, sl2_coe_smul, Complex.div_im, sl2_normSq_denom, ← sub_div]
  congr 1
  simp
  linear_combination (z.im) * hdet

lemma sl2_cosh_dist_smul (g : SL(2, ℝ)) (z : ℍ) :
    Real.cosh (dist z (g • z)) = (g 0 0 + g 1 1) ^ 2 / 2 - 1 +
      (g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1) ^ 2 / (2 * z.im ^ 2) := by
  have hdet := sl2_det_entries g
  have hD := sl2_denom_ne_zero g z
  have hN := (sl2_N_pos g z).ne'
  have hy := z.im_pos
  have h1 : (z : ℂ) - ↑(g • z) =
      (g 1 0 * (z : ℂ) ^ 2 + (g 1 1 - g 0 0) * z - g 0 1) / (g 1 0 * z + g 1 1) := by
    rw [sl2_coe_smul, eq_div_iff hD, sub_mul, div_mul_cancel₀ _ hD]
    ring
  rw [cosh_dist, sl2_im_smul, Complex.dist_eq, h1, norm_div, div_pow, Complex.sq_norm,
    Complex.sq_norm, sl2_normSq_denom, Complex.normSq_apply]
  simp [pow_two]
  have key : (g 1 0 * (z.re * z.re - z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) *
        (g 1 0 * (z.re * z.re - z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) +
      (g 1 0 * (z.re * z.im + z.im * z.re) + (g 1 1 - g 0 0) * z.im) *
        (g 1 0 * (z.re * z.im + z.im * z.re) + (g 1 1 - g 0 0) * z.im) =
      (g 1 0 * (z.re * z.re + z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) *
        (g 1 0 * (z.re * z.re + z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) +
      ((g 0 0 + g 1 1) * (g 0 0 + g 1 1) - 4) * (z.im * z.im) := by
    linear_combination (-4 * z.im * z.im) * hdet
  have hN' : (g 1 0 * z.re + g 1 1) * (g 1 0 * z.re + g 1 1) + g 1 0 * z.im * (g 1 0 * z.im) ≠ 0 := by
    simpa [pow_two] using hN
  rw [key]
  generalize (g 1 0 * z.re + g 1 1) * (g 1 0 * z.re + g 1 1) + g 1 0 * z.im * (g 1 0 * z.im) = N at hN' ⊢
  have hy' := hy.ne'
  field_simp
  ring

lemma sl2_fixed_eqs (g : SL(2, ℝ)) (z : ℍ) (h : g • z = z) :
    g 1 0 * (z.re ^ 2 - z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1 = 0 ∧
      2 * g 1 0 * z.re + g 1 1 - g 0 0 = 0 := by
  have hD := sl2_denom_ne_zero g z
  have h' : ((g • z : ℍ) : ℂ) = z := by rw [h]
  rw [sl2_coe_smul, div_eq_iff hD] at h'
  have hre := congrArg Complex.re h'
  have him := congrArg Complex.im h'
  simp at hre him
  have hy := z.im_pos
  constructor
  · linear_combination -hre
  · have : (2 * g 1 0 * z.re + g 1 1 - g 0 0) * z.im = 0 := by linear_combination -him
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h hy.ne'


lemma sl2_elliptic_part (g : SL(2, ℝ)) : (|g 0 0 + g 1 1| < 2 → ∃! z : ℍ, g • z = z) := by
  intro ht
  have hdet := sl2_det_entries g
  have hpos : 0 < (Matrix.SpecialLinearGroup.mapGL ℝ g : GL (Fin 2) ℝ).val.det := by
    simp [Matrix.SpecialLinearGroup.mapGL_coe_matrix]
  have hell : (Matrix.SpecialLinearGroup.mapGL ℝ g : GL (Fin 2) ℝ).IsElliptic := by
    have h2 : (g 0 0 + g 1 1) ^ 2 < 4 := by
      have := abs_lt.mp ht
      nlinarith
    simp [Matrix.GeneralLinearGroup.IsElliptic, Matrix.IsElliptic, Matrix.discr_fin_two,
      Matrix.trace_fin_two, Matrix.SpecialLinearGroup.mapGL_coe_matrix]
    linarith
  have key := fun z => UpperHalfPlane.gl_smul_eq_self_iff_eq_fixedPt (z := z) hpos hell
  exact ⟨_, (key _).mpr rfl, fun z hz => (key z).mp hz⟩

lemma sl2_dist_lt_of_cosh (z w : ℍ) (ε : ℝ) (hε : 0 < ε) (h : Real.cosh (dist z w) < Real.cosh ε) :
    dist z w < ε := by
  rw [Real.cosh_lt_cosh, abs_of_nonneg dist_nonneg, abs_of_pos hε] at h
  exact h

lemma sl2_parabolic_part (g : SL(2, ℝ)) : (|g 0 0 + g 1 1| = 2 → g ≠ 1 → g ≠ -1 →
      (∀ z : ℍ, g • z ≠ z) ∧ ∀ ε : ℝ, 0 < ε → ∃ z : ℍ, dist z (g • z) < ε) := by
  intro ht h1 hm1
  have hdet := sl2_det_entries g
  have ht2 : (g 0 0 + g 1 1) ^ 2 = 4 := by
    rw [← sq_abs, ht]; norm_num
  constructor
  · intro z hz
    obtain ⟨hre, him⟩ := sl2_fixed_eqs g z hz
    have hy := z.im_pos
    have hc2 : 4 * (g 1 0) ^ 2 * z.im ^ 2 = 0 := by
      linear_combination (-4 * g 1 0) * hre + (2 * g 1 0 * z.re - (g 0 0 - g 1 1)) * him - ht2 + 4 * hdet
    have hc : g 1 0 = 0 := by
      have : g 1 0 ^ 2 * z.im ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h
      · exact absurd (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h) hy.ne'
    have had : g 0 0 = g 1 1 := by rw [hc] at him; linarith
    have hb : g 0 1 = 0 := by rw [hc, had] at hre; linarith
    rw [hc, hb, had] at hdet
    have : g 1 1 = 1 ∨ g 1 1 = -1 := by
      have : (g 1 1 - 1) * (g 1 1 + 1) = 0 := by linear_combination hdet
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    rcases this with h | h
    · apply h1
      ext i j
      fin_cases i <;> fin_cases j <;> simp [hc, hb, had, h]
    · apply hm1
      ext i j
      fin_cases i <;> fin_cases j <;> simp [hc, hb, had, h]
  · intro ε hε
    have hδ : 0 < Real.cosh ε - 1 := by
      have := Real.one_lt_cosh.mpr hε.ne'
      linarith
    set δ := Real.cosh ε - 1 with hδdef
    by_cases hc : g 1 0 = 0
    · have had : g 0 0 = g 1 1 := by
        rw [hc] at hdet
        nlinarith
      set y0 := Real.sqrt ((g 0 1 ^ 2 + 1) / δ) with hy0
      have hy0pos : 0 < y0 := Real.sqrt_pos.mpr (by positivity)
      have hy0sq : y0 ^ 2 = (g 0 1 ^ 2 + 1) / δ := Real.sq_sqrt (by positivity)
      refine ⟨⟨⟨0, y0⟩, hy0pos⟩, sl2_dist_lt_of_cosh _ _ ε hε ?_⟩
      rw [sl2_cosh_dist_smul]
      change (g 0 0 + g 1 1) ^ 2 / 2 - 1 +
        (g 1 0 * (0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * 0 - g 0 1) ^ 2 / (2 * y0 ^ 2) < Real.cosh ε
      rw [ht2, hc, hy0sq]
      have : (0 * (0 ^ 2 + (g 0 1 ^ 2 + 1) / δ) + (g 1 1 - g 0 0) * 0 - g 0 1) ^ 2 /
          (2 * ((g 0 1 ^ 2 + 1) / δ)) = δ * (g 0 1 ^ 2 / (2 * (g 0 1 ^ 2 + 1))) := by
        field_simp
        ring
      rw [this]
      have : g 0 1 ^ 2 / (2 * (g 0 1 ^ 2 + 1)) < 1 := by
        rw [div_lt_one (by positivity)]; nlinarith
      nlinarith
    · set x0 := (g 0 0 - g 1 1) / (2 * g 1 0) with hx0
      set y0 := Real.sqrt δ / |g 1 0| with hy0
      have hcabs : 0 < |g 1 0| := abs_pos.mpr hc
      have hy0pos : 0 < y0 := div_pos (Real.sqrt_pos.mpr hδ) hcabs
      have hy0sq : g 1 0 ^ 2 * y0 ^ 2 = δ := by
        rw [hy0, div_pow, Real.sq_sqrt hδ.le, sq_abs]
        field_simp
      refine ⟨⟨⟨x0, y0⟩, hy0pos⟩, sl2_dist_lt_of_cosh _ _ ε hε ?_⟩
      rw [sl2_cosh_dist_smul]
      change (g 0 0 + g 1 1) ^ 2 / 2 - 1 +
        (g 1 0 * (x0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * x0 - g 0 1) ^ 2 / (2 * y0 ^ 2) < Real.cosh ε
      have hf : g 1 0 * (x0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * x0 - g 0 1 = g 1 0 * y0 ^ 2 := by
        rw [hx0]
        field_simp
        linear_combination -ht2 + 4 * hdet
      rw [hf, ht2]
      have : (g 1 0 * y0 ^ 2) ^ 2 / (2 * y0 ^ 2) = δ / 2 := by
        rw [← hy0sq]
        field_simp
      rw [this]
      linarith

lemma sl2_hyperbolic_part (g : SL(2, ℝ)) : (2 < |g 0 0 + g 1 1| →
      IsLeast (Set.range fun z : ℍ => dist z (g • z)) (2 * Real.arcosh (|g 0 0 + g 1 1| / 2))) := by
  intro ht
  have hdet := sl2_det_entries g
  set T := |g 0 0 + g 1 1| / 2 with hT
  have hT1 : 1 ≤ T := by rw [hT]; linarith
  have hcoshT : Real.cosh (2 * Real.arcosh T) = (g 0 0 + g 1 1) ^ 2 / 2 - 1 := by
    rw [Real.cosh_two_mul, Real.sinh_sq, Real.cosh_arcosh hT1, hT, div_pow, sq_abs]
    ring
  have hnn : 0 ≤ 2 * Real.arcosh T := by
    have := Real.arcosh_nonneg hT1
    linarith
  have hD : 0 < (g 0 0 + g 1 1) ^ 2 - 4 := by
    have : (2 : ℝ) ^ 2 < |g 0 0 + g 1 1| ^ 2 := by
      apply pow_lt_pow_left₀ ht (by norm_num) (by norm_num)
    rw [sq_abs] at this
    linarith
  constructor
  · -- a point on the axis
    have hex : ∃ z : ℍ, g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1 = 0 := by
      by_cases hc : g 1 0 = 0
      · have had : g 1 1 - g 0 0 ≠ 0 := by
          intro h
          have h' : g 0 0 = g 1 1 := by linarith
          rw [hc, h'] at hdet
          rw [h'] at hD
          nlinarith
        refine ⟨⟨⟨g 0 1 / (g 1 1 - g 0 0), 1⟩, one_pos⟩, ?_⟩
        change g 1 0 * ((g 0 1 / (g 1 1 - g 0 0)) ^ 2 + 1 ^ 2) +
          (g 1 1 - g 0 0) * (g 0 1 / (g 1 1 - g 0 0)) - g 0 1 = 0
        rw [hc]
        field_simp
        ring
      · set x0 := (g 0 0 - g 1 1) / (2 * g 1 0) with hx0
        set y0 := Real.sqrt ((g 0 0 + g 1 1) ^ 2 - 4) / (2 * |g 1 0|) with hy0
        have hcabs : 0 < |g 1 0| := abs_pos.mpr hc
        have hy0pos : 0 < y0 := div_pos (Real.sqrt_pos.mpr hD) (by positivity)
        have hy0sq : 4 * g 1 0 ^ 2 * y0 ^ 2 = (g 0 0 + g 1 1) ^ 2 - 4 := by
          rw [hy0, div_pow, Real.sq_sqrt hD.le, mul_pow, sq_abs]
          field_simp
          norm_num
        refine ⟨⟨⟨x0, y0⟩, hy0pos⟩, ?_⟩
        change g 1 0 * (x0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * x0 - g 0 1 = 0
        have : g 1 0 * y0 ^ 2 = ((g 0 0 + g 1 1) ^ 2 - 4) / (4 * g 1 0) := by
          field_simp
          linear_combination hy0sq
        rw [mul_add, this, hx0]
        field_simp
        linear_combination 16 * hdet
    obtain ⟨z, hz⟩ := hex
    refine ⟨z, ?_⟩
    have hc : Real.cosh (dist z (g • z)) = Real.cosh (2 * Real.arcosh T) := by
      rw [sl2_cosh_dist_smul, hz, hcoshT]
      simp
    have h1 := (Real.cosh_le_cosh.mp hc.le)
    have h2 := (Real.cosh_le_cosh.mp hc.ge)
    rw [abs_of_nonneg dist_nonneg, abs_of_nonneg hnn] at h1 h2
    exact le_antisymm h1 h2
  · rintro _ ⟨z, rfl⟩
    have hc : Real.cosh (2 * Real.arcosh T) ≤ Real.cosh (dist z (g • z)) := by
      rw [sl2_cosh_dist_smul, hcoshT]
      have : 0 ≤ (g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1) ^ 2 /
          (2 * z.im ^ 2) := by positivity
      linarith
    have h1 := Real.cosh_le_cosh.mp hc
    rwa [abs_of_nonneg dist_nonneg, abs_of_nonneg hnn] at h1

lemma sl2_kan_entries (k s y x : ℝ) :
    !![k, -s; s, k] * !![√y, 0; 0, 1 / √y] * !![1, x; 0, 1] =
      !![k * √y, k * √y * x - s / √y; s * √y, s * √y * x + k / √y] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

lemma sl2_mat_eq_iff (a b c d p q r s : ℝ) :
    !![a, b; c, d] = !![p, q; r, s] ↔ a = p ∧ b = q ∧ c = r ∧ d = s := by
  constructor
  · intro h
    have h1 := congrFun (congrFun h 0) 0
    have h2 := congrFun (congrFun h 0) 1
    have h3 := congrFun (congrFun h 1) 0
    have h4 := congrFun (congrFun h 1) 1
    simp at h1 h2 h3 h4
    exact ⟨h1, h2, h3, h4⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    rfl

lemma sl2_coe_eta (g : SL(2, ℝ)) :
    (g : Matrix (Fin 2) (Fin 2) ℝ) = !![g 0 0, g 0 1; g 1 0, g 1 1] :=
  Matrix.eta_fin_two _

lemma iwasawa_aux (a b c d : ℝ) (hdet : a * d - b * c = 1) :
    ∃! p : ℝ × ℝ × ℝ × ℝ, p.1 ^ 2 + p.2.1 ^ 2 = 1 ∧ 0 < p.2.2.1 ∧
      !![a, b; c, d] =
        !![p.1, -p.2.1; p.2.1, p.1] * !![√p.2.2.1, 0; 0, 1 / √p.2.2.1] * !![1, p.2.2.2; 0, 1] := by
  have hy : 0 < a ^ 2 + c ^ 2 := by
    by_contra h
    have ha0 : a = 0 := by nlinarith
    have hc0 : c = 0 := by nlinarith
    rw [ha0, hc0] at hdet
    simp at hdet
  obtain ⟨y, hydef⟩ : ∃ y, y = a ^ 2 + c ^ 2 := ⟨_, rfl⟩
  rw [← hydef] at hy
  have hr : 0 < √y := Real.sqrt_pos.mpr hy
  have hr2 : √y ^ 2 = y := Real.sq_sqrt hy.le
  have hr' := hr.ne'
  refine ⟨(a / √y, c / √y, y, (a * b + c * d) / y), ⟨?_, hy, ?_⟩, ?_⟩
  · simp only
    rw [div_pow, div_pow, hr2, ← add_div, ← hydef, div_self hy.ne']
  · simp only
    rw [sl2_kan_entries, sl2_mat_eq_iff]
    refine ⟨?_, ?_, ?_, ?_⟩
    · field_simp
    · field_simp
      rw [hr2, hydef]
      linear_combination (-c * (a ^ 2 + c ^ 2)) * hdet
    · field_simp
    · field_simp
      rw [hr2, hydef]
      linear_combination (a * (a ^ 2 + c ^ 2)) * hdet
  · rintro ⟨k, s, y', x'⟩ ⟨hks, hy', hM⟩
    simp only at hks hy' hM
    rw [sl2_kan_entries, sl2_mat_eq_iff] at hM
    obtain ⟨h1, h2, h3, h4⟩ := hM
    have hrp : 0 < √y' := Real.sqrt_pos.mpr hy'
    have hr2' : √y' ^ 2 = y' := Real.sq_sqrt hy'.le
    have hyy : y' = y := by
      rw [hydef, h1, h3, mul_pow, mul_pow, hr2']
      linear_combination (-y') * hks
    subst hyy
    have hx : x' = (a * b + c * d) / y' := by
      rw [eq_div_iff hy'.ne', h1, h2, h3, h4]
      field_simp
      rw [hr2']
      linear_combination (-(y' * x')) * hks
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext rfl hx))
    · simp only
      rw [eq_div_iff hrp.ne', h1]
    · simp only
      rw [eq_div_iff hrp.ne', h3]

lemma sl2_kak_entries (c₁ s₁ c₂ s₂ L M : ℝ) :
    !![c₁, -s₁; s₁, c₁] * !![L, 0; 0, M] * !![c₂, -s₂; s₂, c₂] =
      !![c₁ * L * c₂ - s₁ * M * s₂, -(c₁ * L * s₂) - s₁ * M * c₂;
        s₁ * L * c₂ + c₁ * M * s₂, -(s₁ * L * s₂) + c₁ * M * c₂] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

lemma sl2_norm_sq_mk (x y : ℝ) : ‖(⟨x, y⟩ : ℂ)‖ ^ 2 = x ^ 2 + y ^ 2 := by
  rw [Complex.norm_eq_sqrt_sq_add_sq, Real.sq_sqrt (by positivity)]

lemma cartan_aux (a b c d : ℝ) (hdet : a * d - b * c = 1) :
    ∃ c₁ s₁ c₂ s₂ y : ℝ, c₁ ^ 2 + s₁ ^ 2 = 1 ∧ c₂ ^ 2 + s₂ ^ 2 = 1 ∧ 1 ≤ y ∧
      !![a, b; c, d] = !![c₁, -s₁; s₁, c₁] * !![√y, 0; 0, 1 / √y] * !![c₂, -s₂; s₂, c₂] ∧
      (y + y⁻¹) / 2 = (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) / 2 := by
  obtain ⟨u, hu⟩ : ∃ u : ℂ, u = ⟨(a + d) / 2, (c - b) / 2⟩ := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℂ, v = ⟨(a - d) / 2, (b + c) / 2⟩ := ⟨_, rfl⟩
  have hμc : ‖u‖ * Real.cos (Complex.arg u) = (a + d) / 2 := by
    rw [Complex.norm_mul_cos_arg, hu]
  have hμs : ‖u‖ * Real.sin (Complex.arg u) = (c - b) / 2 := by
    rw [Complex.norm_mul_sin_arg, hu]
  have hνc : ‖v‖ * Real.cos (Complex.arg v) = (a - d) / 2 := by
    rw [Complex.norm_mul_cos_arg, hv]
  have hνs : ‖v‖ * Real.sin (Complex.arg v) = (b + c) / 2 := by
    rw [Complex.norm_mul_sin_arg, hv]
  have hμ2 : ‖u‖ ^ 2 = ((a + d) / 2) ^ 2 + ((c - b) / 2) ^ 2 := by rw [hu, sl2_norm_sq_mk]
  have hν2 : ‖v‖ ^ 2 = ((a - d) / 2) ^ 2 + ((b + c) / 2) ^ 2 := by rw [hv, sl2_norm_sq_mk]
  obtain ⟨μ, hμ⟩ : ∃ μ, μ = ‖u‖ := ⟨_, rfl⟩
  obtain ⟨ν, hν⟩ : ∃ ν, ν = ‖v‖ := ⟨_, rfl⟩
  obtain ⟨α, hα⟩ : ∃ α, α = Complex.arg u := ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β, β = Complex.arg v := ⟨_, rfl⟩
  rw [← hμ, ← hα] at hμc hμs
  rw [← hν, ← hβ] at hνc hνs
  rw [← hμ] at hμ2
  rw [← hν] at hν2
  have hμ0 : 0 ≤ μ := hμ ▸ norm_nonneg _
  have hν0 : 0 ≤ ν := hν ▸ norm_nonneg _
  have hμν : μ ^ 2 - ν ^ 2 = 1 := by
    rw [hμ2, hν2]
    linear_combination hdet
  have hμ1 : 1 ≤ μ := by nlinarith
  have hL : 1 ≤ μ + ν := by linarith
  have hsq : √((μ + ν) ^ 2) = μ + ν := Real.sqrt_sq (by linarith)
  have hinv : 1 / (μ + ν) = μ - ν := by
    rw [div_eq_iff (by linarith)]
    linear_combination -hμν
  have hadd : Real.cos ((α + β) / 2) * Real.cos ((α - β) / 2) -
      Real.sin ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.cos α := by
    rw [← Real.cos_add]; congr 1; ring
  have hsub : Real.cos ((α + β) / 2) * Real.cos ((α - β) / 2) +
      Real.sin ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.cos β := by
    rw [← Real.cos_sub]; congr 1; ring
  have hsadd : Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) +
      Real.cos ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.sin α := by
    rw [← Real.sin_add]; congr 1; ring
  have hssub : Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) -
      Real.cos ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.sin β := by
    rw [← Real.sin_sub]; congr 1; ring
  refine ⟨Real.cos ((α + β) / 2), Real.sin ((α + β) / 2), Real.cos ((α - β) / 2),
    Real.sin ((α - β) / 2), (μ + ν) ^ 2, by rw [add_comm]; exact Real.sin_sq_add_cos_sq _,
    by rw [add_comm]; exact Real.sin_sq_add_cos_sq _, by nlinarith, ?_, ?_⟩
  · rw [hsq, hinv, sl2_kak_entries, sl2_mat_eq_iff]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-μ) * hadd + (-ν) * hsub - hμc - hνc
    · linear_combination μ * hsadd - ν * hssub + hμs - hνs
    · linear_combination (-μ) * hsadd + (-ν) * hssub - hμs - hνs
    · linear_combination (-μ) * hadd + ν * hsub - hμc + hνc
  · have h1 : ((μ + ν) ^ 2)⁻¹ = (μ - ν) ^ 2 := by
      rw [← hinv, div_pow, one_pow, one_div]
    rw [h1]
    linear_combination hμ2 + hν2

#print axioms sl2_det_entries
#print axioms sl2_coe_smul
#print axioms sl2_denom_ne_zero
#print axioms sl2_normSq_denom
#print axioms sl2_N_pos
#print axioms sl2_im_smul
#print axioms sl2_cosh_dist_smul
#print axioms sl2_fixed_eqs
#print axioms sl2_elliptic_part
#print axioms sl2_dist_lt_of_cosh
#print axioms sl2_parabolic_part
#print axioms sl2_hyperbolic_part
#print axioms sl2_kan_entries
#print axioms sl2_mat_eq_iff
#print axioms sl2_coe_eta
#print axioms iwasawa_aux
#print axioms sl2_kak_entries
#print axioms sl2_norm_sq_mk
#print axioms cartan_aux

/-- SL(2, ℝ) moves the hyperbolic plane, drawn as the upper half-plane ℍ, by Mobius maps
z ↦ (az + b)/(cz + d) that keep hyperbolic distance; and the size of the trace a + d sorts every
element. Below 2 it is a rotation: it fixes exactly one point of ℍ. Equal to 2, and other than
±I, it is a shear: it fixes no point of ℍ, yet moves some points by as little as we like. Above 2
it is a stretch: the least distance it moves any point is 2 arcosh(|trace|/2), and some point
(any point of its axis) is moved by exactly that much. -/
theorem sl2r_isometry_and_trace_trichotomy (g : SL(2, ℝ)) :
    (∀ z w : ℍ, dist (g • z) (g • w) = dist z w) ∧
    (|g 0 0 + g 1 1| < 2 → ∃! z : ℍ, g • z = z) ∧
    (|g 0 0 + g 1 1| = 2 → g ≠ 1 → g ≠ -1 →
      (∀ z : ℍ, g • z ≠ z) ∧ ∀ ε : ℝ, 0 < ε → ∃ z : ℍ, dist z (g • z) < ε) ∧
    (2 < |g 0 0 + g 1 1| →
      IsLeast (Set.range fun z : ℍ => dist z (g • z)) (2 * Real.arcosh (|g 0 0 + g 1 1| / 2))) := by
  exact ⟨fun z w => dist_smul g z w, sl2_elliptic_part g, sl2_parabolic_part g,
    sl2_hyperbolic_part g⟩

/-- Iwasawa: every g in SL(2, ℝ) splits in exactly one way as a rotation table
[[cos θ, -sin θ], [sin θ, cos θ]] (written with c = cos θ, s = sin θ, c² + s² = 1), times a
stretch diag(√y, 1/√y) with y > 0, times a shear [[1, x], [0, 1]]. -/
theorem iwasawa_rotation_stretch_shear_unique (g : SL(2, ℝ)) :
    ∃! p : ℝ × ℝ × ℝ × ℝ, p.1 ^ 2 + p.2.1 ^ 2 = 1 ∧ 0 < p.2.2.1 ∧
      (g : Matrix (Fin 2) (Fin 2) ℝ) =
        !![p.1, -p.2.1; p.2.1, p.1] * !![√p.2.2.1, 0; 0, 1 / √p.2.2.1] * !![1, p.2.2.2; 0, 1] := by
  rw [sl2_coe_eta]
  exact iwasawa_aux _ _ _ _ (sl2_det_entries g)

/-- Cartan: every g in SL(2, ℝ) is a rotation, times a stretch diag(√y, 1/√y) with y ≥ 1, times
a rotation, and ln y is the hyperbolic distance g moves the point i; that distance d satisfies
cosh d = (a² + b² + c² + d²)/2, half the sum of the squares of the four entries. -/
theorem cartan_rotation_stretch_rotation (g : SL(2, ℝ)) :
    (∃ c₁ s₁ c₂ s₂ y : ℝ, c₁ ^ 2 + s₁ ^ 2 = 1 ∧ c₂ ^ 2 + s₂ ^ 2 = 1 ∧ 1 ≤ y ∧
      (g : Matrix (Fin 2) (Fin 2) ℝ) =
        !![c₁, -s₁; s₁, c₁] * !![√y, 0; 0, 1 / √y] * !![c₂, -s₂; s₂, c₂] ∧
      dist I (g • I) = Real.log y) ∧
    Real.cosh (dist I (g • I)) = (g 0 0 ^ 2 + g 0 1 ^ 2 + g 1 0 ^ 2 + g 1 1 ^ 2) / 2 := by
  have hdet := sl2_det_entries g
  have hcosh : Real.cosh (dist I (g • I)) =
      (g 0 0 ^ 2 + g 0 1 ^ 2 + g 1 0 ^ 2 + g 1 1 ^ 2) / 2 := by
    rw [sl2_cosh_dist_smul, I_re, I_im]
    linear_combination hdet
  refine ⟨?_, hcosh⟩
  obtain ⟨c₁, s₁, c₂, s₂, y, h1, h2, hy, hM, hS⟩ := cartan_aux _ _ _ _ hdet
  refine ⟨c₁, s₁, c₂, s₂, y, h1, h2, hy, by rw [sl2_coe_eta]; exact hM, ?_⟩
  have hc : Real.cosh (dist I (g • I)) = Real.cosh (Real.log y) := by
    rw [hcosh, Real.cosh_log (by linarith), hS]
  have hlog : 0 ≤ Real.log y := Real.log_nonneg hy
  have e1 := Real.cosh_le_cosh.mp hc.le
  have e2 := Real.cosh_le_cosh.mp hc.ge
  rw [abs_of_nonneg dist_nonneg, abs_of_nonneg hlog] at e1 e2
  exact le_antisymm e1 e2

/-! Worked numbers, by hand. -/

-- g = [[2, 1], [1, 1]]: determinant 2 × 1 − 1 × 1 = 1, trace 3, trace² − 4 = 5 > 0 (hyperbolic)
example : (2 : ℤ) * 1 - 1 * 1 = 1 ∧ (2 : ℤ) + 1 = 3 ∧ (3 : ℤ) ^ 2 - 4 = 5 ∧ (0 : ℤ) < 5 := by
  decide

-- the three other examples: s = [[0, -1], [1, 0]] has trace 0, e = [[1, -1], [1, 0]] trace 1,
-- p = [[1, 1], [0, 1]] trace 2; each has determinant 1
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace = 0 ∧
    (!![1, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace = 1 ∧
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 2 := by
  norm_num [Matrix.trace_fin_two]

-- three turns of 120 degrees: e³ = −I
example : (!![1, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3 = !![-1, 0; 0, -1] := by
  decide

-- g gᵀ = [[5, 3], [3, 2]] and gᵀ g = [[5, 3], [3, 2]]
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) * (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ
    = !![5, 3; 3, 2] := by
  decide

-- g · i = (2i + 1)/(i + 1) = 3/2 + i/2
example : (2 * Complex.I + 1) = (3 / 2 + Complex.I / 2) * (Complex.I + 1) := by
  norm_num [Complex.ext_iff]

-- cosh d(i, g · i) = 1 + ((3/2)² + (1/2)²)/(2 × 1 × 1/2) = 7/2 = (2² + 1² + 1² + 1²)/2
example : (1 : ℚ) + ((3 / 2) ^ 2 + (1 / 2) ^ 2) / (2 * 1 * (1 / 2)) = 7 / 2 ∧
    ((2 : ℚ) ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2) / 2 = 7 / 2 := by
  norm_num

-- Iwasawa numbers: y = 2² + 1² = 5, x = (2 × 1 + 1 × 1)/5 = 3/5;
-- Cholesky corner 5 × (3/5)² + 1/5 = 2
example : (2 : ℚ) ^ 2 + 1 ^ 2 = 5 ∧ ((2 : ℚ) * 1 + 1 * 1) / 5 = 3 / 5 ∧
    (5 : ℚ) * (3 / 5) ^ 2 + 1 / 5 = 2 := by
  norm_num

-- Cholesky: gᵀ g = nᵀ a² n with a² = diag(5, 1/5) and n = [[1, 3/5], [0, 1]]
example : (!![1, 0; 3 / 5, 1] : Matrix (Fin 2) (Fin 2) ℚ) * !![5, 0; 0, 1 / 5] * !![1, 3 / 5; 0, 1]
    = !![5, 3; 3, 2] := by
  norm_num [Matrix.mul_fin_two]

-- the factors move i: shear to 3/5 + i, stretch by 5 to 3 + 5i, turn (2z − 1)/(z + 2) to 3/2 + i/2
example : (5 : ℂ) * (3 / 5 + Complex.I) = 3 + 5 * Complex.I ∧
    (2 * (3 + 5 * Complex.I) - 1) = (3 / 2 + Complex.I / 2) * ((3 + 5 * Complex.I) + 2) := by
  norm_num [Complex.ext_iff]

#print axioms sl2r_isometry_and_trace_trichotomy
#print axioms iwasawa_rotation_stretch_shear_unique
#print axioms cartan_rotation_stretch_rotation
