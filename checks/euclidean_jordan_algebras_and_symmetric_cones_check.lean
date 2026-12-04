-- Symmetric cones: in the spin factor ℝ ⊕ ℝⁿ the squares are exactly the elements with no negative eigenvalue, they form the Lorentz cone, which is its own dual and homogeneous, and for n = 2 the same cone is the positive semidefinite cone of 2-by-2 symmetric matrices.
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.PosDef

/-- The spin factor ℝ ⊕ ℝⁿ: an element x = (x₀, x̄) is a number x₀ and a vector x̄. -/
abbrev SpinFactor (n : ℕ) := ℝ × EuclideanSpace ℝ (Fin n)

namespace SpinFactor

variable {n : ℕ}

/-- The Jordan product x ∘ y = (x₀ y₀ + x̄ · ȳ, x₀ ȳ + y₀ x̄). -/
noncomputable def jmul (x y : SpinFactor n) : SpinFactor n :=
  (x.1 * y.1 + inner ℝ x.2 y.2, x.1 • y.2 + y.1 • x.2)

/-- The identity element e = (1, 0). -/
def e : SpinFactor n := (1, 0)

/-- The trace inner product ⟨x, y⟩ = tr (x ∘ y) = 2 (x₀ y₀ + x̄ · ȳ). -/
noncomputable def traceInner (x y : SpinFactor n) : ℝ :=
  2 * (x.1 * y.1 + inner ℝ x.2 y.2)

/-- The larger eigenvalue λ₁ = x₀ + |x̄|, read off the Jordan frame. -/
noncomputable def lam1 (x : SpinFactor n) : ℝ := x.1 + ‖x.2‖

/-- The smaller eigenvalue λ₂ = x₀ − |x̄|, read off the Jordan frame. -/
noncomputable def lam2 (x : SpinFactor n) : ℝ := x.1 - ‖x.2‖

/-- The elements with no negative eigenvalue. -/
def cone (n : ℕ) : Set (SpinFactor n) := {x | 0 ≤ lam1 x ∧ 0 ≤ lam2 x}

/-- The dual cone K*: every y with ⟨k, y⟩ ≥ 0 for all k in K. -/
noncomputable def dual (K : Set (SpinFactor n)) : Set (SpinFactor n) :=
  {y | ∀ k ∈ K, 0 ≤ traceInner k y}

/-- For n = 2, the element (x₀, (a, b)) as the symmetric matrix [[x₀ + a, b], [b, x₀ − a]]. -/
def toMatrix (x : SpinFactor 2) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![x.1 + x.2 0, x.2 1; x.2 1, x.1 - x.2 0]

end SpinFactor

lemma SpinFactor.mem_cone_iff {n : ℕ} (x : SpinFactor n) : x ∈ cone n ↔ ‖x.2‖ ≤ x.1 := by
  simp only [cone, lam1, lam2, Set.mem_ofPred_eq]
  have := norm_nonneg x.2
  constructor
  · rintro ⟨h1, h2⟩; linarith
  · intro h; constructor <;> linarith

lemma SpinFactor.jmul_self_mem_cone {n : ℕ} (x : SpinFactor n) : jmul x x ∈ cone n := by
  rw [mem_cone_iff]
  simp only [jmul, real_inner_self_eq_norm_sq]
  rw [← two_smul ℝ (x.1 • x.2), smul_smul, norm_smul, Real.norm_eq_abs, abs_mul, abs_two]
  nlinarith [sq_nonneg (|x.1| - ‖x.2‖), sq_abs x.1]

lemma SpinFactor.exists_sqrt {n : ℕ} (y : SpinFactor n) (hy : y ∈ cone n) :
    ∃ x, jmul x x = y := by
  rw [mem_cone_iff] at hy
  set r := ‖y.2‖ with hr
  have hr0 : 0 ≤ r := norm_nonneg _
  set s := Real.sqrt (y.1 + r) with hs
  set t := Real.sqrt (y.1 - r) with ht
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have ht0 : 0 ≤ t := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = y.1 + r := Real.sq_sqrt (by linarith)
  have ht2 : t ^ 2 = y.1 - r := Real.sq_sqrt (by linarith)
  rcases (add_nonneg hs0 ht0).lt_or_eq with hp | hz
  · refine ⟨((s + t) / 2, (s + t)⁻¹ • y.2), ?_⟩
    have hne : s + t ≠ 0 := hp.ne'
    simp only [jmul]
    ext
    · simp only [inner_smul_left, inner_smul_right, real_inner_self_eq_norm_sq, ← hr,
        RCLike.conj_to_real]
      have hrst : r = (s ^ 2 - t ^ 2) / 2 := by rw [hs2, ht2]; ring
      field_simp
      rw [hrst]
      nlinarith [hs2, ht2]
    · simp only [smul_smul, ← add_smul]
      rw [show (s + t) / 2 * (s + t)⁻¹ + (s + t) / 2 * (s + t)⁻¹ = 1 by field_simp; ring, one_smul]
  · have hs' : s = 0 := by linarith
    have ht' : t = 0 := by linarith
    have hr' : r = 0 := by nlinarith
    have hy1 : y.1 = 0 := by nlinarith
    have hy2 : y.2 = 0 := norm_eq_zero.mp hr'
    refine ⟨0, ?_⟩
    ext
    · simp [jmul, hy1]
    · simp [jmul, hy2]

lemma SpinFactor.mem_dual_iff {n : ℕ} (y : SpinFactor n) : y ∈ dual (cone n) ↔ ‖y.2‖ ≤ y.1 := by
  simp only [dual, Set.mem_ofPred_eq, traceInner]
  constructor
  · intro h
    have h1 := h (1, 0) (by rw [mem_cone_iff]; simp)
    have h2 := h (‖y.2‖, -y.2) (by rw [mem_cone_iff]; simp)
    simp only [inner_zero_left, inner_neg_left, real_inner_self_eq_norm_sq] at h1 h2
    rcases (norm_nonneg y.2).lt_or_eq with hp | hz
    · nlinarith
    · rw [← hz]; linarith
  · intro hy k hk
    rw [mem_cone_iff] at hk
    have := neg_le_of_abs_le (abs_real_inner_le_norm k.2 y.2)
    nlinarith [norm_nonneg k.2, norm_nonneg y.2,
      mul_le_mul hk hy (norm_nonneg _) ((norm_nonneg _).trans hk)]

namespace SpinFactor
variable {n : ℕ}

noncomputable def qdet (w : SpinFactor n) : ℝ := w.1 ^ 2 - ‖w.2‖ ^ 2

noncomputable def quadRep (w y : SpinFactor n) : SpinFactor n :=
  (2 * (w.1 * y.1 + inner ℝ w.2 y.2) * w.1 - qdet w * y.1,
    (2 * (w.1 * y.1 + inner ℝ w.2 y.2)) • w.2 + qdet w • y.2)

noncomputable def winv (w : SpinFactor n) : SpinFactor n := (w.1 / qdet w, -(qdet w)⁻¹ • w.2)

lemma qdet_winv (w : SpinFactor n) : qdet (winv w) = (qdet w)⁻¹ := by
  by_cases hd : qdet w = 0
  · have hd2 := hd
    simp only [qdet] at hd2
    simp [qdet, winv, hd2]
  · have hd' := hd
    simp only [qdet, winv, norm_neg, norm_smul, Real.norm_eq_abs, abs_inv, mul_pow, inv_pow, sq_abs,
      div_pow] at hd' ⊢
    field_simp

lemma winv_winv (w : SpinFactor n) (hd : qdet w ≠ 0) : winv (winv w) = w := by
  rw [winv, qdet_winv]
  refine Prod.ext ?_ ?_
  · simp only [winv]; field_simp
  · simp only [winv, inv_inv, smul_smul]
    rw [neg_mul_neg, mul_inv_cancel₀ hd, one_smul]

lemma quadRep_winv (w y : SpinFactor n) (hd : qdet w ≠ 0) :
    quadRep (winv w) (quadRep w y) = y := by
  have hs : (winv w).1 * (quadRep w y).1 + inner ℝ (winv w).2 (quadRep w y).2 =
      w.1 * y.1 + inner ℝ w.2 y.2 := by
    simp only [winv, quadRep, inner_add_right, inner_smul_left, inner_smul_right, inner_neg_left,
      real_inner_self_eq_norm_sq, RCLike.conj_to_real]
    have hq : ‖w.2‖ ^ 2 = w.1 ^ 2 - qdet w := by simp [qdet]
    rw [hq]
    field_simp
    ring
  rw [quadRep, hs, qdet_winv]
  refine Prod.ext ?_ ?_
  · simp only [winv, quadRep]; field_simp; ring
  · simp only [winv, quadRep]
    rw [show (2 * (w.1 * y.1 + inner ℝ w.2 y.2)) • -(qdet w)⁻¹ • w.2 +
        (qdet w)⁻¹ • ((2 * (w.1 * y.1 + inner ℝ w.2 y.2)) • w.2 + qdet w • y.2) =
        ((qdet w)⁻¹ * qdet w) • y.2 by module, inv_mul_cancel₀ hd, one_smul]

noncomputable def quadRepL (w : SpinFactor n) : SpinFactor n →ₗ[ℝ] SpinFactor n where
  toFun := quadRep w
  map_add' x y := by
    refine Prod.ext ?_ ?_
    · simp only [quadRep, Prod.fst_add, Prod.snd_add, inner_add_right]; ring
    · simp only [quadRep, Prod.fst_add, Prod.snd_add, inner_add_right]; module
  map_smul' c x := by
    refine Prod.ext ?_ ?_
    · simp only [quadRep, Prod.smul_fst, Prod.smul_snd, inner_smul_right, smul_eq_mul,
        RingHom.id_apply]; ring
    · simp only [quadRep, Prod.smul_fst, Prod.smul_snd, inner_smul_right, smul_eq_mul,
        RingHom.id_apply]; module

noncomputable def quadRepE (w : SpinFactor n) (hd : qdet w ≠ 0) : SpinFactor n ≃ₗ[ℝ] SpinFactor n :=
  { quadRepL w with
    invFun := quadRep (winv w)
    left_inv := fun y => quadRep_winv w y hd
    right_inv := fun y => by
      have hd' : qdet (winv w) ≠ 0 := by rw [qdet_winv]; exact inv_ne_zero hd
      have := quadRep_winv (winv w) y hd'
      rwa [winv_winv w hd] at this }

lemma quadRep_mem_cone (w y : SpinFactor n) (hy : y ∈ cone n) : quadRep w y ∈ cone n := by
  rw [mem_cone_iff] at hy ⊢
  have hy0 : 0 ≤ y.1 := (norm_nonneg _).trans hy
  set a := inner ℝ w.2 y.2 with ha
  have hab : |a| ≤ ‖w.2‖ * y.1 :=
    (abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left hy (norm_nonneg _))
  have h1 : -(|w.1| * |a|) ≤ w.1 * a := by rw [← abs_mul]; exact neg_abs_le _
  have hz0 : 0 ≤ (quadRep w y).1 := by
    simp only [quadRep, qdet]
    nlinarith [mul_le_mul_of_nonneg_left hab (abs_nonneg w.1), sq_nonneg (|w.1| - ‖w.2‖), sq_abs w.1,
      mul_nonneg hy0 (sq_nonneg (|w.1| - ‖w.2‖))]
  have hQ : (quadRep w y).1 ^ 2 - ‖(quadRep w y).2‖ ^ 2 = qdet w ^ 2 * (y.1 ^ 2 - ‖y.2‖ ^ 2) := by
    simp only [quadRep]
    rw [norm_add_sq_real, norm_smul, norm_smul, inner_smul_left, inner_smul_right,
      Real.norm_eq_abs, Real.norm_eq_abs, mul_pow, mul_pow, sq_abs, sq_abs, ← ha]
    simp only [qdet, RCLike.conj_to_real]
    ring
  have hyq : 0 ≤ y.1 ^ 2 - ‖y.2‖ ^ 2 := by nlinarith [norm_nonneg y.2]
  have : ‖(quadRep w y).2‖ ^ 2 ≤ (quadRep w y).1 ^ 2 := by
    nlinarith [mul_nonneg (sq_nonneg (qdet w)) hyq]
  by_contra hc
  push Not at hc
  nlinarith [norm_nonneg (quadRep w y).2]

lemma quadRep_e (w : SpinFactor n) : quadRep w e = jmul w w := by
  refine Prod.ext ?_ ?_
  · simp only [quadRep, e, jmul, qdet, inner_zero_right, real_inner_self_eq_norm_sq]; ring
  · simp only [quadRep, e, jmul, inner_zero_right, smul_zero]; module

lemma qdet_ne_zero_of_sq (w x : SpinFactor n) (hw : jmul w w = x) (hx : 0 < lam2 x) :
    qdet w ≠ 0 := by
  have h1 : 0 < lam1 x := by
    have := norm_nonneg x.2; simp only [lam1, lam2] at hx ⊢; linarith
  have hpos : 0 < x.1 ^ 2 - ‖x.2‖ ^ 2 := by
    have := mul_pos h1 hx; simp only [lam1, lam2] at this; nlinarith
  have hq : x.1 ^ 2 - ‖x.2‖ ^ 2 = qdet w ^ 2 := by
    subst hw
    simp only [jmul, qdet, real_inner_self_eq_norm_sq]
    rw [← two_smul ℝ (w.1 • w.2), smul_smul, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
    ring
  intro h
  rw [hq, h] at hpos
  norm_num at hpos

lemma image_quadRepE (w : SpinFactor n) (hd : qdet w ≠ 0) : quadRepE w hd '' cone n = cone n := by
  ext z
  constructor
  · rintro ⟨u, hu, rfl⟩; exact quadRep_mem_cone w u hu
  · intro hz
    exact ⟨quadRep (winv w) z, quadRep_mem_cone _ z hz, (quadRepE w hd).apply_symm_apply z⟩

end SpinFactor

lemma norm_sq_two (v : EuclideanSpace ℝ (Fin 2)) : ‖v‖ ^ 2 = v 0 ^ 2 + v 1 ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]; simp [sq_abs]

open SpinFactor

/-- The cone of squares is self-dual. In the spin factor ℝ ⊕ ℝⁿ, the squares x ∘ x are exactly
the elements with no negative eigenvalue (λ₁, λ₂ = x₀ ± |x̄| both at least 0); this set is the
Lorentz cone |x̄| ≤ x₀; and it equals its own dual under the trace inner product:
K = {x ∘ x} = {x : every λⱼ ≥ 0} = K*. -/
theorem squares_eq_cone_eq_dual (n : ℕ) :
    Set.range (fun x : SpinFactor n => jmul x x) = cone n ∧
      cone n = {x : SpinFactor n | ‖x.2‖ ≤ x.1} ∧
      dual (cone n) = cone n := by
  refine ⟨?_, ?_, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, rfl⟩; exact jmul_self_mem_cone x
    · intro hy; obtain ⟨x, hx⟩ := exists_sqrt y hy; exact ⟨x, hx⟩
  · ext x; exact mem_cone_iff x
  · ext y; rw [mem_dual_iff, mem_cone_iff]

/-- The cone looks the same from every inside point: for any two elements x and y with both
eigenvalues positive, some invertible linear map of the spin factor carries the cone onto itself
and sends x to y. -/
theorem cone_homogeneous {n : ℕ} (x y : SpinFactor n) (hx : 0 < lam2 x) (hy : 0 < lam2 y) :
    ∃ T : SpinFactor n ≃ₗ[ℝ] SpinFactor n, T '' cone n = cone n ∧ T x = y := by
  have hxc : x ∈ cone n := ⟨by have := norm_nonneg x.2; simp only [lam1, lam2] at hx ⊢; linarith, hx.le⟩
  have hyc : y ∈ cone n := ⟨by have := norm_nonneg y.2; simp only [lam1, lam2] at hy ⊢; linarith, hy.le⟩
  obtain ⟨a, ha⟩ := exists_sqrt x hxc
  obtain ⟨b, hb⟩ := exists_sqrt y hyc
  have hda := qdet_ne_zero_of_sq a x ha hx
  have hdb := qdet_ne_zero_of_sq b y hb hy
  refine ⟨(quadRepE a hda).symm.trans (quadRepE b hdb), ?_, ?_⟩
  · ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      show quadRep b (quadRep (winv a) u) ∈ cone n
      exact quadRep_mem_cone _ _ (quadRep_mem_cone _ _ hu)
    · intro hz
      refine ⟨quadRepE a hda ((quadRepE b hdb).symm z), ?_, ?_⟩
      · show quadRep a (quadRep (winv b) z) ∈ cone n
        exact quadRep_mem_cone _ _ (quadRep_mem_cone _ _ hz)
      · show quadRepE b hdb ((quadRepE a hda).symm (quadRepE a hda ((quadRepE b hdb).symm z))) = z
        rw [LinearEquiv.symm_apply_apply, LinearEquiv.apply_symm_apply]
  · have hxe : (quadRepE a hda).symm x = e := by
      rw [LinearEquiv.symm_apply_eq]
      show x = quadRep a e
      rw [quadRep_e, ha]
    rw [LinearEquiv.trans_apply, hxe]
    show quadRep b e = y
    rw [quadRep_e, hb]

/-- The second-order cone and the positive semidefinite cone are two cases of one theory: the map
(x₀, (a, b)) ↦ [[x₀ + a, b], [b, x₀ − a]] turns the spin factor's Jordan product into the
symmetrised matrix product (XY + YX)/2, and an element lies in the Lorentz cone exactly when its
matrix is positive semidefinite. -/
theorem toMatrix_jmul_and_cone_iff_posSemidef (x y : SpinFactor 2) :
    toMatrix (jmul x y) = (1 / 2 : ℝ) • (toMatrix x * toMatrix y + toMatrix y * toMatrix x) ∧
      (x ∈ cone 2 ↔ (toMatrix x).PosSemidef) := by
  refine ⟨?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [toMatrix, jmul, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct,
        Matrix.mul_apply] <;> ring
  · have hn := norm_sq_two x.2
    have hn0 := norm_nonneg x.2
    rw [mem_cone_iff, Matrix.posSemidef_iff_dotProduct_mulVec]
    have hH : (toMatrix x).IsHermitian := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [toMatrix]
    have key : ∀ v : Fin 2 → ℝ, dotProduct (star v) ((toMatrix x).mulVec v) =
        (x.1 + x.2 0) * v 0 ^ 2 + 2 * x.2 1 * v 0 * v 1 + (x.1 - x.2 0) * v 1 ^ 2 := by
      intro v
      simp [toMatrix, dotProduct, Matrix.mulVec, Fin.sum_univ_two]; ring
    constructor
    · intro h
      refine ⟨hH, fun v => ?_⟩
      rw [key]
      have hx0 : 0 ≤ x.1 := hn0.trans h
      have hsq : x.2 0 ^ 2 + x.2 1 ^ 2 ≤ x.1 ^ 2 := by nlinarith
      set a := x.2 0
      set b := x.2 1
      set p := v 0
      set q := v 1
      have hid : (a * (p ^ 2 - q ^ 2) + 2 * b * p * q) ^ 2 + (b * (p ^ 2 - q ^ 2) - 2 * a * p * q) ^ 2
          = (a ^ 2 + b ^ 2) * (p ^ 2 + q ^ 2) ^ 2 := by ring
      have hu : (a * (p ^ 2 - q ^ 2) + 2 * b * p * q) ^ 2 ≤ (x.1 * (p ^ 2 + q ^ 2)) ^ 2 := by
        nlinarith [sq_nonneg (b * (p ^ 2 - q ^ 2) - 2 * a * p * q), sq_nonneg (p ^ 2 + q ^ 2)]
      have hpq : 0 ≤ x.1 * (p ^ 2 + q ^ 2) := by positivity
      have := (abs_le_of_sq_le_sq' hu hpq).1
      nlinarith
    · rintro ⟨-, h⟩
      have h1 := h ![1, 0]
      have h2 := h ![0, 1]
      have h3 := h ![-x.2 1, x.1 + x.2 0]
      have h4 := h ![x.1 - x.2 0, -x.2 1]
      have h5 := h ![1, 1]
      have h6 := h ![1, -1]
      rw [key] at h1 h2 h3 h4 h5 h6
      simp at h1 h2 h3 h4 h5 h6
      have hx0 : 0 ≤ x.1 := by linarith
      have hsq : ‖x.2‖ ^ 2 ≤ x.1 ^ 2 := by
        rw [hn]
        rcases hx0.lt_or_eq with hp | hz
        · nlinarith
        · have ha : x.2 0 = 0 := by linarith
          have hb : x.2 1 = 0 := by rw [← hz, ha] at h5 h6; linarith
          rw [← hz, ha, hb]; norm_num
      exact (abs_le_of_sq_le_sq' hsq hx0).2

-- The element x = (3, (1, 2)) is the covariance table [[4, 2], [2, 2]], trace 6, determinant 4.
example : toMatrix ((3 : ℝ), !₂[(1 : ℝ), 2]) = !![4, 2; 2, 2] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [toMatrix] <;> norm_num
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).det = 4 := by
  simp [Matrix.det_fin_two]; norm_num
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ).trace = 6 := by
  simp [Matrix.trace_fin_two]; norm_num
-- It is in the cone: 1² + 2² = 5 ≤ 3² = 9, and det x = 9 − 5 = 4.
example : (1 : ℤ) ^ 2 + 2 ^ 2 ≤ 3 ^ 2 ∧ (3 : ℤ) ^ 2 - (1 ^ 2 + 2 ^ 2) = 4 := by norm_num

-- Cayley–Hamilton in the algebra: x ∘ x − 6x + 4e = 0.
example : jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (3, !₂[1, 2]) - 6 • ((3 : ℝ), !₂[(1 : ℝ), 2]) + 4 • e = 0 := by
  ext i
  · simp [jmul, e, EuclideanSpace.norm_eq, Fin.sum_univ_two]; norm_num
  · fin_cases i <;> simp [jmul, e] <;> norm_num

-- The inverse x⁻¹ = (3, (−1, −2))/4 = (3/4, (−1/4, −1/2)): x ∘ x⁻¹ = e.
example : jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (3 / 4, !₂[-1 / 4, -1 / 2]) = e := by
  ext i
  · simp [jmul, e, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]; norm_num
  · fin_cases i <;> simp [jmul, e] <;> norm_num

-- Its matrix is X⁻¹ = [[1/2, −1/2], [−1/2, 1]], the precision matrix.
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ) * !![1 / 2, -1 / 2; -1 / 2, 1] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num

-- With y = (2, (1, 0)): x ∘ y is the matrix [[12, 4], [4, 2]], while the ordinary product XY is
-- [[12, 2], [6, 2]], not symmetric.
example : toMatrix (jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (2, !₂[1, 0])) = !![12, 4; 4, 2] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [toMatrix, jmul, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct] <;>
    norm_num
example : (!![4, 2; 2, 2] : Matrix (Fin 2) (Fin 2) ℝ) * !![3, 0; 0, 1] = !![12, 2; 6, 2] := by
  simp; norm_num

-- P(x^1/2) sends y (det 3) to (7, (21/5, 22/5)), whose det is 12 = 4 × 3.
example : (7 : ℚ) ^ 2 - ((21 / 5) ^ 2 + (22 / 5) ^ 2) = 12 ∧ (2 : ℚ) ^ 2 - 1 ^ 2 = 3 := by norm_num

-- Mistake 1: (1, (1, 2)) has positive coordinates but det 1 − 5 = −4, so it is outside the cone;
-- its matrix [[2, 2], [2, 0]] has determinant −4.
example : (!![2, 2; 2, 0] : Matrix (Fin 2) (Fin 2) ℝ).det = -4 := by
  simp [Matrix.det_fin_two]; norm_num

-- Mistake 2: the entry-by-entry inverse (1/3, (1, 1/2)) gives x ∘ it = (3, (10/3, 13/6)), not e.
example : jmul ((3 : ℝ), !₂[(1 : ℝ), 2]) (1 / 3, !₂[1, 1 / 2]) = (3, !₂[10 / 3, 13 / 6]) := by
  ext i
  · simp [jmul, EuclideanSpace.inner_eq_star_dotProduct, Fin.sum_univ_two, dotProduct]; norm_num
  · fin_cases i <;> simp [jmul] <;> norm_num

-- Not Euclidean: J = [[0, 1], [−1, 0]] has J J = −I.
example : (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℝ) * !![0, 1; -1, 0] = -1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- The census: of the 343 integer points (x₀, a, b) in [−3, 3]³, exactly 48 lie in the cone.
example : ((Finset.Icc (-3 : ℤ) 3 ×ˢ Finset.Icc (-3 : ℤ) 3 ×ˢ Finset.Icc (-3 : ℤ) 3).filter
    (fun t => 0 ≤ t.1 ∧ t.2.1 ^ 2 + t.2.2 ^ 2 ≤ t.1 ^ 2)).card = 48 := by decide

#print axioms squares_eq_cone_eq_dual
#print axioms cone_homogeneous
#print axioms toMatrix_jmul_and_cone_iff_posSemidef
#print axioms SpinFactor.mem_cone_iff
#print axioms SpinFactor.jmul_self_mem_cone
#print axioms SpinFactor.exists_sqrt
#print axioms SpinFactor.mem_dual_iff
#print axioms qdet_winv
#print axioms winv_winv
#print axioms quadRep_winv
#print axioms quadRep_mem_cone
#print axioms quadRep_e
#print axioms qdet_ne_zero_of_sq
#print axioms image_quadRepE
#print axioms norm_sq_two
