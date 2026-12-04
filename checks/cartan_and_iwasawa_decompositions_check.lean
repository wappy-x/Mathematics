-- Cartan and Iwasawa decompositions: every real d by d matrix of determinant 1 is, in exactly one way, a rotation times a positive diagonal of determinant 1 times a unipotent upper triangle (KAN), it is in exactly one way a rotation times the exponential of a symmetric traceless matrix (polar form), and it is a rotation times a positive diagonal of determinant 1 times a rotation (KAK) with the diagonal unique up to order; the card's whole-number examples are exact.
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Basic

open Matrix

lemma kak_memSO {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ) :
    A ∈ specialOrthogonalGroup (Fin d) ℝ ↔ Aᵀ * A = 1 ∧ A.det = 1 := by
  rw [mem_specialOrthogonalGroup_iff, mem_orthogonalGroup_iff']

#print axioms kak_memSO

lemma kak_orth_diag {d : ℕ} (S : Matrix (Fin d) (Fin d) ℝ) (hS : Sᵀ = S) :
    ∃ (U : Matrix (Fin d) (Fin d) ℝ) (μ : Fin d → ℝ), Uᵀ * U = 1 ∧ U * Uᵀ = 1 ∧
      S = U * diagonal μ * Uᵀ := by
  have hH : S.IsHermitian := by
    rw [IsHermitian, conjTranspose_eq_transpose_of_trivial, hS]
  refine ⟨(hH.eigenvectorUnitary : Matrix (Fin d) (Fin d) ℝ), hH.eigenvalues, ?_, ?_, ?_⟩
  · have := Unitary.coe_star_mul_self hH.eigenvectorUnitary
    simpa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using this
  · have := Unitary.coe_mul_star_self hH.eigenvectorUnitary
    simpa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using this
  · conv_lhs => rw [hH.spectral_theorem]
    simp [Unitary.conjStarAlgAut_apply, star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial]

#print axioms kak_orth_diag

lemma kak_exp_conj {d : ℕ} (W : Matrix (Fin d) (Fin d) ℝ) (e : Fin d → ℝ) (h1 : Wᵀ * W = 1)
    (h2 : W * Wᵀ = 1) :
    NormedSpace.exp (W * diagonal e * Wᵀ) = W * diagonal (fun i => Real.exp (e i)) * Wᵀ := by
  have hinv : W⁻¹ = Wᵀ := Matrix.inv_eq_left_inv h1
  have hU : IsUnit W := ⟨⟨W, Wᵀ, h2, h1⟩, rfl⟩
  rw [← hinv, Matrix.exp_conj W _ hU, Matrix.exp_diagonal, Pi.exp_def]
  simp only [Real.exp_eq_exp_ℝ]

#print axioms kak_exp_conj

lemma kak_conj_single {d : ℕ} (W : Matrix (Fin d) (Fin d) ℝ) (f : Fin d → ℝ) (h1 : Wᵀ * W = 1)
    (j : Fin d) :
    (W * diagonal f * Wᵀ) *ᵥ (W *ᵥ Pi.single j 1) = f j • (W *ᵥ Pi.single j 1) := by
  rw [mulVec_mulVec, Matrix.mul_assoc, Matrix.mul_assoc, h1, Matrix.mul_one, ← mulVec_mulVec,
    diagonal_mulVec_single, mul_one, ← mulVec_smul]
  congr 1
  ext i
  simp [Pi.single_apply]

#print axioms kak_conj_single

lemma kak_exp_eigen {d : ℕ} (Y : Matrix (Fin d) (Fin d) ℝ) (hY : Yᵀ = Y) (v : Fin d → ℝ) (c : ℝ)
    (h : NormedSpace.exp Y *ᵥ v = Real.exp c • v) : Y *ᵥ v = c • v := by
  obtain ⟨W, e, h1, h2, rfl⟩ := kak_orth_diag Y hY
  rw [kak_exp_conj W e h1 h2] at h
  have hv : v = W *ᵥ (Wᵀ *ᵥ v) := by rw [mulVec_mulVec, h2, one_mulVec]
  have hsplit : ∀ f : Fin d → ℝ,
      (W * diagonal f * Wᵀ) *ᵥ v = W *ᵥ (diagonal f *ᵥ (Wᵀ *ᵥ v)) := by
    intro f
    rw [mulVec_mulVec, mulVec_mulVec, Matrix.mul_assoc]
  have h' : diagonal (fun i => Real.exp (e i)) *ᵥ (Wᵀ *ᵥ v) = Real.exp c • (Wᵀ *ᵥ v) := by
    have := congrArg (fun z => Wᵀ *ᵥ z) h
    rw [hsplit, mulVec_mulVec, h1, one_mulVec, mulVec_smul] at this
    exact this
  have h'' : diagonal e *ᵥ (Wᵀ *ᵥ v) = c • (Wᵀ *ᵥ v) := by
    ext i
    have := congrFun h' i
    simp only [mulVec_diagonal, Pi.smul_apply, smul_eq_mul] at this ⊢
    by_cases hw : (Wᵀ *ᵥ v) i = 0
    · rw [hw]; ring
    · have := mul_right_cancel₀ hw this
      rw [Real.exp_eq_exp] at this
      rw [this]
  rw [hsplit, h'', mulVec_smul, ← hv]

#print axioms kak_exp_eigen

lemma kak_exp_inj {d : ℕ} (Y₁ Y₂ : Matrix (Fin d) (Fin d) ℝ) (h₁ : Y₁ᵀ = Y₁) (h₂ : Y₂ᵀ = Y₂)
    (h : NormedSpace.exp Y₁ = NormedSpace.exp Y₂) : Y₁ = Y₂ := by
  obtain ⟨W, e, hW1, hW2, hY⟩ := kak_orth_diag Y₁ h₁
  have hcol : ∀ j, Y₁ *ᵥ (W *ᵥ Pi.single j 1) = Y₂ *ᵥ (W *ᵥ Pi.single j 1) := by
    intro j
    have hexp : NormedSpace.exp Y₂ *ᵥ (W *ᵥ Pi.single j 1) =
        Real.exp (e j) • (W *ᵥ Pi.single j 1) := by
      rw [← h, hY, kak_exp_conj W e hW1 hW2, kak_conj_single W _ hW1 j]
    rw [kak_exp_eigen Y₂ h₂ _ _ hexp, hY, kak_conj_single W _ hW1 j]
  have hW : Y₁ * W = Y₂ * W := by
    ext i j
    have := congrFun (hcol j) i
    rw [mulVec_mulVec, mulVec_mulVec, mulVec_single_one, mulVec_single_one] at this
    simpa using this
  calc Y₁ = Y₁ * W * Wᵀ := by rw [Matrix.mul_assoc, hW2, Matrix.mul_one]
    _ = Y₂ * W * Wᵀ := by rw [hW]
    _ = Y₂ := by rw [Matrix.mul_assoc, hW2, Matrix.mul_one]

#print axioms kak_exp_inj

lemma kak_SO_diag {d : ℕ} (S : Matrix (Fin d) (Fin d) ℝ) (hS : Sᵀ = S) :
    ∃ (U : Matrix (Fin d) (Fin d) ℝ) (μ : Fin d → ℝ), Uᵀ * U = 1 ∧ U * Uᵀ = 1 ∧ U.det = 1 ∧
      S = U * diagonal μ * Uᵀ := by
  obtain ⟨U, μ, h1, h2, hS'⟩ := kak_orth_diag S hS
  have hdet : U.det * U.det = 1 := by
    have := congrArg det h1
    rwa [det_mul, det_transpose, det_one] at this
  rcases mul_self_eq_one_iff.mp hdet with h | h
  · exact ⟨U, μ, h1, h2, h, hS'⟩
  · rcases Nat.eq_zero_or_pos d with hd | hd
    · subst hd
      rw [det_fin_zero] at h
      norm_num at h
    · set s : Fin d → ℝ := fun i => if i = ⟨0, hd⟩ then -1 else 1 with hs_def
      have hs : ∀ i, s i * s i = 1 := by
        intro i
        simp only [hs_def]
        split_ifs <;> norm_num
      have hD : diagonal s * diagonal s = 1 := by
        rw [diagonal_mul_diagonal, ← diagonal_one]
        congr 1
        ext i
        exact hs i
      refine ⟨U * diagonal s, μ, ?_, ?_, ?_, ?_⟩
      · rw [transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc Uᵀ, h1,
          Matrix.one_mul, hD]
      · rw [transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc (diagonal s),
          hD, Matrix.one_mul, h2]
      · rw [det_mul, h, det_diagonal]
        simp [hs_def, Finset.prod_ite_eq']
      · have hsμ : diagonal s * diagonal μ * diagonal s = diagonal μ := by
          rw [diagonal_mul_diagonal, diagonal_mul_diagonal]
          congr 1
          ext i
          calc s i * μ i * s i = (s i * s i) * μ i := by ring
            _ = μ i := by rw [hs i, one_mul]
        rw [hS', transpose_mul, diagonal_transpose]
        calc U * diagonal μ * Uᵀ = U * (diagonal s * diagonal μ * diagonal s) * Uᵀ := by rw [hsμ]
          _ = U * diagonal s * diagonal μ * (diagonal s * Uᵀ) := by simp only [Matrix.mul_assoc]

#print axioms kak_SO_diag

lemma kak_exists {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃ (k k' : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ),
      k ∈ specialOrthogonalGroup (Fin d) ℝ ∧ k' ∈ specialOrthogonalGroup (Fin d) ℝ ∧
      (∀ i, 0 < a i) ∧ ∏ i, a i = 1 ∧ g = k * diagonal a * k' := by
  obtain ⟨U, μ, h1, h2, hU, hS⟩ :=
    kak_SO_diag (gᵀ * g) (by rw [transpose_mul, transpose_transpose])
  have hD : (g * U)ᵀ * (g * U) = diagonal μ := by
    rw [transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc gᵀ, hS]
    simp only [Matrix.mul_assoc, h1, Matrix.mul_one]
    rw [← Matrix.mul_assoc, h1, Matrix.one_mul]
  have hμnn : ∀ i, 0 ≤ μ i := by
    intro i
    have := congrFun (congrFun hD i) i
    rw [diagonal_apply_eq, Matrix.mul_apply] at this
    rw [← this]
    exact Finset.sum_nonneg (fun k _ => by rw [transpose_apply]; exact mul_self_nonneg _)
  have hprod : ∏ i, μ i = 1 := by
    have := congrArg det hD
    rw [det_mul, det_transpose, det_mul, hg, hU, det_diagonal] at this
    simpa using this.symm
  have hμpos : ∀ i, 0 < μ i := by
    intro i
    rcases (hμnn i).lt_or_eq with h | h
    · exact h
    · exfalso
      have : ∏ j, μ j = 0 := Finset.prod_eq_zero (Finset.mem_univ i) h.symm
      rw [hprod] at this
      exact one_ne_zero this
  set a : Fin d → ℝ := fun i => Real.sqrt (μ i) with ha_def
  have ha : ∀ i, 0 < a i := fun i => Real.sqrt_pos.mpr (hμpos i)
  have haa : ∀ i, a i * a i = μ i := fun i => Real.mul_self_sqrt (hμnn i)
  have hpa : ∏ i, a i = 1 := by
    have h0 : 0 ≤ ∏ i, a i := Finset.prod_nonneg (fun i _ => (ha i).le)
    have h1 : (∏ i, a i) * (∏ i, a i) = 1 := by
      rw [← Finset.prod_mul_distrib]
      simp only [haa]
      exact hprod
    rcases mul_self_eq_one_iff.mp h1 with h | h
    · exact h
    · linarith
  set b : Fin d → ℝ := fun i => (a i)⁻¹ with hb_def
  refine ⟨g * U * diagonal b, Uᵀ, a, ?_, ?_, ha, hpa, ?_⟩
  · rw [kak_memSO]
    constructor
    · rw [transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc (g * U)ᵀ, hD,
        diagonal_mul_diagonal, diagonal_mul_diagonal, ← diagonal_one]
      congr 1
      ext i
      simp only [hb_def]
      rw [← haa i]
      have := (ha i).ne'
      field_simp
    · rw [det_mul, det_mul, hg, hU, det_diagonal]
      simp only [hb_def]
      rw [Finset.prod_inv_distrib, hpa]
      norm_num
  · rw [kak_memSO, transpose_transpose, det_transpose]
    exact ⟨h2, hU⟩
  · have hba : diagonal b * diagonal a = 1 := by
      rw [diagonal_mul_diagonal, ← diagonal_one]
      congr 1
      ext i
      exact inv_mul_cancel₀ (ha i).ne'
    rw [Matrix.mul_assoc (g * U), hba, Matrix.mul_one, Matrix.mul_assoc, h2, Matrix.mul_one]

#print axioms kak_exists

lemma kak_polar_unique {d : ℕ} (u₁ u₂ X₁ X₂ : Matrix (Fin d) (Fin d) ℝ) (hu₁ : u₁ᵀ * u₁ = 1)
    (hu₂ : u₂ᵀ * u₂ = 1) (hX₁ : X₁ᵀ = X₁) (hX₂ : X₂ᵀ = X₂)
    (h : u₁ * NormedSpace.exp X₁ = u₂ * NormedSpace.exp X₂) : u₁ = u₂ ∧ X₁ = X₂ := by
  have key : ∀ (u X : Matrix (Fin d) (Fin d) ℝ), uᵀ * u = 1 → Xᵀ = X →
      (u * NormedSpace.exp X)ᵀ * (u * NormedSpace.exp X) = NormedSpace.exp (X + X) := by
    intro u X hu hX
    rw [transpose_mul, ← Matrix.exp_transpose, hX, Matrix.mul_assoc, ← Matrix.mul_assoc uᵀ, hu,
      Matrix.one_mul, Matrix.exp_add_of_commute X X (Commute.refl X)]
  have h2 : NormedSpace.exp (X₁ + X₁) = NormedSpace.exp (X₂ + X₂) := by
    rw [← key u₁ X₁ hu₁ hX₁, ← key u₂ X₂ hu₂ hX₂, h]
  have hX : X₁ = X₂ := by
    have h3 := kak_exp_inj _ _ (by rw [transpose_add, hX₁]) (by rw [transpose_add, hX₂]) h2
    calc X₁ = (2:ℝ)⁻¹ • (X₁ + X₁) := by rw [← two_smul ℝ X₁, smul_smul]; norm_num
      _ = (2:ℝ)⁻¹ • (X₂ + X₂) := by rw [h3]
      _ = X₂ := by rw [← two_smul ℝ X₂, smul_smul]; norm_num
  subst hX
  exact ⟨(Matrix.isUnit_exp X₁).mul_right_cancel h, rfl⟩

#print axioms kak_polar_unique

lemma kak_perm {d : ℕ} (f g : Fin d → ℝ)
    (h : Multiset.map f Finset.univ.val = Multiset.map g Finset.univ.val) :
    ∃ σ : Equiv.Perm (Fin d), g = f ∘ σ := by
  classical
  have hc : ∀ c, Fintype.card {a // g a = c} = Fintype.card {b // f b = c} := by
    intro c
    have := congrArg (Multiset.count c) h
    rw [Multiset.count_map, Multiset.count_map] at this
    rw [Fintype.card_subtype, Fintype.card_subtype]
    simpa [Finset.card, Finset.filter_val, eq_comm] using this.symm
  let e : ∀ c, {a // g a = c} ≃ {b // f b = c} := fun c => Fintype.equivOfCardEq (hc c)
  refine ⟨Equiv.ofFiberEquiv e, ?_⟩
  funext i
  exact (Equiv.ofFiberEquiv_map e i).symm

#print axioms kak_perm

lemma kak_charpoly_sq {d : ℕ} (g k k' : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ)
    (hk : kᵀ * k = 1) (hk' : k'ᵀ * k' = 1) (hg : g = k * diagonal a * k') :
    (gᵀ * g).charpoly = ∏ i, (Polynomial.X - Polynomial.C (a i * a i)) := by
  have : gᵀ * g = k'ᵀ * (diagonal (fun i => a i * a i) * k') := by
    subst hg
    rw [transpose_mul, transpose_mul, diagonal_transpose, ← diagonal_mul_diagonal]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc kᵀ k, hk, Matrix.one_mul]
  rw [this, charpoly_mul_comm, Matrix.mul_assoc, mul_eq_one_comm.mp hk', Matrix.mul_one,
    charpoly_diagonal]

#print axioms kak_charpoly_sq

lemma kak_qr {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) :
    ∃ Q T : Matrix (Fin d) (Fin d) ℝ, Qᵀ * Q = 1 ∧ T.IsUpperTriangular ∧ g = Q * T := by
  have hdim : Module.finrank ℝ (EuclideanSpace ℝ (Fin d)) = Fintype.card (Fin d) := by simp
  let f : Fin d → EuclideanSpace ℝ (Fin d) := fun j => WithLp.toLp 2 (fun i => g i j)
  let e := InnerProductSpace.gramSchmidtOrthonormalBasis hdim f
  let std := EuclideanSpace.basisFun (Fin d) ℝ
  refine ⟨std.toBasis.toMatrix e, e.toBasis.toMatrix f, ?_,
    InnerProductSpace.gramSchmidtOrthonormalBasis_inv_isUpperTriangular hdim f, ?_⟩
  · have := std.toMatrix_orthonormalBasis_mem_unitary e
    rw [mem_unitaryGroup_iff'] at this
    simpa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] using this
  · have h := Module.Basis.toMatrix_mul_toMatrix std.toBasis e.toBasis f
    rw [OrthonormalBasis.coe_toBasis] at h
    rw [h]
    ext i j
    simp [Module.Basis.toMatrix_apply, f, std]

#print axioms kak_qr

lemma kak_kan_exists {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃ (k : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ) (n : Matrix (Fin d) (Fin d) ℝ),
      k ∈ specialOrthogonalGroup (Fin d) ℝ ∧ (∀ i, 0 < a i) ∧ ∏ i, a i = 1 ∧
      (∀ i j, j < i → n i j = 0) ∧ (∀ i, n i i = 1) ∧ g = k * diagonal a * n := by
  obtain ⟨Q, T, hQ, hT, hgQT⟩ := kak_qr g
  have hdetT : T.det = ∏ i, T i i := det_of_isUpperTriangular hT
  have hTii : ∀ i, T i i ≠ 0 := by
    intro i hi
    have : g.det = 0 := by
      rw [hgQT, det_mul, hdetT, Finset.prod_eq_zero (f := fun j => T j j) (Finset.mem_univ i) hi, mul_zero]
    rw [hg] at this
    exact one_ne_zero this
  set a : Fin d → ℝ := fun i => |T i i| with ha_def
  set s : Fin d → ℝ := fun i => T i i / |T i i| with hs_def
  set n : Matrix (Fin d) (Fin d) ℝ := diagonal (fun i => (T i i)⁻¹) * T with hn_def
  have ha : ∀ i, 0 < a i := fun i => abs_pos.mpr (hTii i)
  have hss : ∀ i, s i * s i = 1 := by
    intro i
    simp only [hs_def]
    rw [div_mul_div_comm, abs_mul_abs_self, div_self (mul_ne_zero (hTii i) (hTii i))]
  have hsa : ∀ i, s i * a i * (T i i)⁻¹ = 1 := by
    intro i
    simp only [hs_def, ha_def]
    have := abs_pos.mpr (hTii i)
    rw [div_mul_cancel₀ _ (ne_of_gt this), mul_inv_cancel₀ (hTii i)]
  have hn0 : ∀ i j, j < i → n i j = 0 := by
    intro i j hij
    simp only [hn_def, diagonal_mul]
    rw [hT hij, mul_zero]
  have hn1 : ∀ i, n i i = 1 := by
    intro i
    simp only [hn_def, diagonal_mul]
    exact inv_mul_cancel₀ (hTii i)
  have hnU : n.IsUpperTriangular := fun i j hij => hn0 i j hij
  have hdetn : n.det = 1 := by
    rw [det_of_isUpperTriangular hnU]
    simp [hn1]
  set k := Q * diagonal s with hk_def
  have hk : kᵀ * k = 1 := by
    rw [hk_def, transpose_mul, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc Qᵀ, hQ,
      Matrix.one_mul, diagonal_mul_diagonal, ← diagonal_one]
    congr 1
    ext i
    exact hss i
  have hgk : g = k * diagonal a * n := by
    have hD : diagonal s * diagonal a * diagonal (fun i => (T i i)⁻¹) = 1 := by
      rw [diagonal_mul_diagonal, diagonal_mul_diagonal, ← diagonal_one]
      congr 1
      ext i
      exact hsa i
    calc g = Q * (diagonal s * diagonal a * diagonal (fun i => (T i i)⁻¹)) * T := by
          rw [hD, Matrix.mul_one, hgQT]
      _ = k * diagonal a * n := by simp only [hk_def, hn_def, Matrix.mul_assoc]
  have hdk : k.det * k.det = 1 := by
    have := congrArg det hk
    rwa [det_mul, det_transpose, det_one] at this
  have hpa : 0 < ∏ i, a i := Finset.prod_pos (fun i _ => ha i)
  have hdg : k.det * ∏ i, a i = 1 := by
    have := congrArg det hgk
    rwa [hg, det_mul, det_mul, hdetn, mul_one, det_diagonal, eq_comm] at this
  have hk1 : k.det = 1 := by
    rcases mul_self_eq_one_iff.mp hdk with h | h
    · exact h
    · rw [h] at hdg; linarith
  rw [hk1, one_mul] at hdg
  exact ⟨k, a, n, (kak_memSO k).mpr ⟨hk, hk1⟩, ha, hdg, hn0, hn1, hgk⟩

#print axioms kak_kan_exists

lemma kak_kan_unique {d : ℕ} (k₁ k₂ n₁ n₂ : Matrix (Fin d) (Fin d) ℝ) (a₁ a₂ : Fin d → ℝ)
    (hk₁ : k₁ᵀ * k₁ = 1) (hk₂ : k₂ᵀ * k₂ = 1) (ha₁ : ∀ i, 0 < a₁ i) (ha₂ : ∀ i, 0 < a₂ i)
    (hn₁ : ∀ i j, j < i → n₁ i j = 0) (hn₂ : ∀ i j, j < i → n₂ i j = 0)
    (hn₁' : ∀ i, n₁ i i = 1) (hn₂' : ∀ i, n₂ i i = 1)
    (h : k₁ * diagonal a₁ * n₁ = k₂ * diagonal a₂ * n₂) : k₁ = k₂ ∧ a₁ = a₂ ∧ n₁ = n₂ := by
  set T₁ := diagonal a₁ * n₁ with hT₁
  set T₂ := diagonal a₂ * n₂ with hT₂
  have hkT : k₁ * T₁ = k₂ * T₂ := by simpa only [hT₁, hT₂, Matrix.mul_assoc] using h
  have hTu₁ : T₁.IsUpperTriangular := fun i j hij => by
    simp [hT₁, diagonal_mul, hn₁ i j hij]
  have hTu₂ : T₂.IsUpperTriangular := fun i j hij => by
    simp [hT₂, diagonal_mul, hn₂ i j hij]
  have hTd₁ : ∀ i, T₁ i i = a₁ i := fun i => by simp [hT₁, diagonal_mul, hn₁']
  have hTd₂ : ∀ i, T₂ i i = a₂ i := fun i => by simp [hT₂, diagonal_mul, hn₂']
  have hdet₁ : IsUnit T₁.det := by
    rw [det_of_isUpperTriangular hTu₁]
    simp only [hTd₁]
    exact (Finset.prod_pos (fun i _ => ha₁ i)).ne'.isUnit
  have : Invertible T₁ := T₁.invertibleOfIsUnitDet hdet₁
  set W := k₂ᵀ * k₁ with hW
  have hWT : W * T₁ = T₂ := by
    rw [hW, Matrix.mul_assoc, hkT, ← Matrix.mul_assoc, hk₂, Matrix.one_mul]
  have hWo : Wᵀ * W = 1 := by
    rw [hW, transpose_mul, transpose_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc k₂,
      mul_eq_one_comm.mp hk₂, Matrix.one_mul, hk₁]
  have hWeq : W = T₂ * T₁⁻¹ := by
    rw [← hWT, Matrix.mul_assoc, Matrix.mul_inv_of_invertible, Matrix.mul_one]
  have hWu : W.IsUpperTriangular := by
    rw [hWeq]
    exact hTu₂.mul (blockTriangular_inv_of_blockTriangular hTu₁)
  have hWdet : IsUnit W.det := by
    have := congrArg det hWo
    rw [det_mul, det_transpose, det_one] at this
    exact (left_ne_zero_of_mul_eq_one this).isUnit
  have : Invertible W := W.invertibleOfIsUnitDet hWdet
  have hWinv : W⁻¹ = Wᵀ := inv_eq_left_inv hWo
  have hWtu : Wᵀ.IsUpperTriangular := by
    rw [← hWinv]
    exact blockTriangular_inv_of_blockTriangular hWu
  have hoff : ∀ i j, i ≠ j → W i j = 0 := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · have := hWtu (i := j) (j := i) h
      simpa using this
    · exact hWu h
  have hdiag : ∀ i, W i i * a₁ i = a₂ i := by
    intro i
    have := congrFun (congrFun hWT i) i
    rw [Matrix.mul_apply, Finset.sum_eq_single i, hTd₁, hTd₂] at this
    · exact this
    · intro b _ hb
      rw [hoff i b (Ne.symm hb), zero_mul]
    · simp
  have hWsq : ∀ i, W i i * W i i = 1 := by
    intro i
    have := congrFun (congrFun hWo i) i
    rw [Matrix.mul_apply, Finset.sum_eq_single i] at this
    · simpa using this
    · intro b _ hb
      rw [transpose_apply, hoff b i hb, zero_mul]
    · simp
  have hW1 : W = 1 := by
    ext i j
    by_cases hij : i = j
    · subst hij
      rw [one_apply_eq]
      have h1 := hdiag i
      have h2 := ha₁ i
      have h3 := ha₂ i
      have h4 := hWsq i
      have hp : 0 < W i i := by
        by_contra hc
        rw [not_lt] at hc
        nlinarith
      nlinarith
    · rw [hoff i j hij, one_apply_ne hij]
  rw [hW1, Matrix.one_mul] at hWT
  have ha : a₁ = a₂ := funext fun i => by rw [← hTd₁, ← hTd₂, hWT]
  refine ⟨?_, ha, ?_⟩
  · have h' : k₁ * T₁ = k₂ * T₁ := by rw [hkT, hWT]
    calc k₁ = k₁ * T₁ * T₁⁻¹ := by rw [Matrix.mul_assoc, Matrix.mul_inv_of_invertible, Matrix.mul_one]
      _ = k₂ * T₁ * T₁⁻¹ := by rw [h']
      _ = k₂ := by rw [Matrix.mul_assoc, Matrix.mul_inv_of_invertible, Matrix.mul_one]
  · ext i j
    have := congrFun (congrFun hWT i) j
    simp only [hT₁, hT₂, diagonal_mul, ha] at this
    exact mul_left_cancel₀ (ha₂ i).ne' this

#print axioms kak_kan_unique

/-- Iwasawa decomposition G = KAN for SL(d, ℝ): every real d by d matrix `g` of determinant 1
is, in exactly one way, `g = k * a * n` with `k` a rotation (in SO(d)), `a` a diagonal matrix
with positive entries whose product is 1, and `n` upper triangular with every diagonal entry 1. -/
theorem iwasawa_kan_decomposition {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃! kan : Matrix (Fin d) (Fin d) ℝ × (Fin d → ℝ) × Matrix (Fin d) (Fin d) ℝ,
      kan.1 ∈ specialOrthogonalGroup (Fin d) ℝ ∧
      (∀ i, 0 < kan.2.1 i) ∧ ∏ i, kan.2.1 i = 1 ∧
      (∀ i j, j < i → kan.2.2 i j = 0) ∧ (∀ i, kan.2.2 i i = 1) ∧
      g = kan.1 * diagonal kan.2.1 * kan.2.2 := by
  obtain ⟨k, a, n, hk, ha, hpa, hn0, hn1, hg'⟩ := kak_kan_exists g hg
  refine ⟨(k, a, n), ⟨hk, ha, hpa, hn0, hn1, hg'⟩, ?_⟩
  rintro ⟨k₂, a₂, n₂⟩ ⟨hk₂, ha₂, -, hn₂0, hn₂1, hg₂⟩
  obtain ⟨h1, h2, h3⟩ := kak_kan_unique k₂ k n₂ n a₂ a ((kak_memSO _).mp hk₂).1
    ((kak_memSO _).mp hk).1 ha₂ ha hn₂0 hn0 hn₂1 hn1 (hg₂.symm.trans hg')
  subst h1 h2 h3
  rfl

/-- Polar form G = K exp 𝔭 for SL(d, ℝ): every real d by d matrix `g` of determinant 1 is,
in exactly one way, `g = u * exp X` with `u` a rotation (in SO(d)) and `X` a symmetric matrix
of trace 0. -/
theorem polar_decomposition_k_exp_p {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    ∃! uX : Matrix (Fin d) (Fin d) ℝ × Matrix (Fin d) (Fin d) ℝ,
      uX.1 ∈ specialOrthogonalGroup (Fin d) ℝ ∧ uX.2ᵀ = uX.2 ∧ uX.2.trace = 0 ∧
      g = uX.1 * NormedSpace.exp uX.2 := by
  obtain ⟨k, k', a, hk, hk', ha, hpa, hg'⟩ := kak_exists g hg
  have hk'S := (kak_memSO k').mp hk'
  have hk'2 : k' * k'ᵀ = 1 := mul_eq_one_comm.mp hk'S.1
  set X := k'ᵀ * diagonal (fun i => Real.log (a i)) * k' with hX
  have hXs : Xᵀ = X := by
    rw [hX, transpose_mul, transpose_mul, transpose_transpose, diagonal_transpose,
      Matrix.mul_assoc]
  have hexp : NormedSpace.exp X = k'ᵀ * diagonal a * k' := by
    have := kak_exp_conj k'ᵀ (fun i => Real.log (a i))
      (by rw [transpose_transpose]; exact hk'2) (by rw [transpose_transpose]; exact hk'S.1)
    rw [transpose_transpose] at this
    rw [hX, this]
    congr 3
    funext i
    exact Real.exp_log (ha i)
  have hu : k * k' ∈ specialOrthogonalGroup (Fin d) ℝ := mul_mem hk hk'
  have hgX : g = (k * k') * NormedSpace.exp X := by
    rw [hexp, hg']
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc k' k'ᵀ, hk'2, Matrix.one_mul]
  refine ⟨(k * k', X), ⟨hu, hXs, ?_, hgX⟩, ?_⟩
  · rw [hX, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, hk'2, Matrix.mul_one,
      trace_diagonal, ← Real.log_prod (fun i _ => (ha i).ne'), hpa, Real.log_one]
  · rintro ⟨u, Y⟩ ⟨hu', hYs, -, hgY⟩
    obtain ⟨h1, h2⟩ := kak_polar_unique u (k * k') Y X ((kak_memSO u).mp hu').1
      ((kak_memSO _).mp hu).1 hYs hXs (hgY.symm.trans hgX)
    subst h1 h2
    rfl

/-- Cartan decomposition G = KAK for SL(d, ℝ): every real d by d matrix `g` of determinant 1
is `g = k * a * k'` with `k` and `k'` rotations (in SO(d)) and `a` a diagonal matrix with
positive entries whose product is 1; the rotations need not be unique, but the diagonal is
unique up to reordering its entries (the Weyl group). -/
theorem cartan_kak_decomposition {d : ℕ} (g : Matrix (Fin d) (Fin d) ℝ) (hg : g.det = 1) :
    (∃ (k k' : Matrix (Fin d) (Fin d) ℝ) (a : Fin d → ℝ),
      k ∈ specialOrthogonalGroup (Fin d) ℝ ∧ k' ∈ specialOrthogonalGroup (Fin d) ℝ ∧
      (∀ i, 0 < a i) ∧ ∏ i, a i = 1 ∧ g = k * diagonal a * k') ∧
    ∀ (k₁ k₁' k₂ k₂' : Matrix (Fin d) (Fin d) ℝ) (a₁ a₂ : Fin d → ℝ),
      k₁ ∈ specialOrthogonalGroup (Fin d) ℝ → k₁' ∈ specialOrthogonalGroup (Fin d) ℝ →
      k₂ ∈ specialOrthogonalGroup (Fin d) ℝ → k₂' ∈ specialOrthogonalGroup (Fin d) ℝ →
      (∀ i, 0 < a₁ i) → (∀ i, 0 < a₂ i) →
      g = k₁ * diagonal a₁ * k₁' → g = k₂ * diagonal a₂ * k₂' →
      ∃ σ : Equiv.Perm (Fin d), a₂ = a₁ ∘ σ := by
  refine ⟨kak_exists g hg, ?_⟩
  intro k₁ k₁' k₂ k₂' a₁ a₂ hk₁ hk₁' hk₂ hk₂' ha₁ ha₂ hg₁ hg₂
  have e := (kak_charpoly_sq g k₁ k₁' a₁ ((kak_memSO _).mp hk₁).1 ((kak_memSO _).mp hk₁').1
    hg₁).symm.trans (kak_charpoly_sq g k₂ k₂' a₂ ((kak_memSO _).mp hk₂).1
    ((kak_memSO _).mp hk₂').1 hg₂)
  have hm : Multiset.map (fun i => a₁ i * a₁ i) Finset.univ.val =
      Multiset.map (fun i => a₂ i * a₂ i) Finset.univ.val := by
    have r : ∀ f : Fin d → ℝ, (∏ i, (Polynomial.X - Polynomial.C (f i))).roots =
        Multiset.map f Finset.univ.val := by
      intro f
      rw [← Polynomial.roots_multiset_prod_X_sub_C (Multiset.map f Finset.univ.val),
        Multiset.map_map, Finset.prod_eq_multiset_prod]
      rfl
    have := congrArg Polynomial.roots e
    rwa [r, r] at this
  have hm' : Multiset.map a₁ Finset.univ.val = Multiset.map a₂ Finset.univ.val := by
    have := congrArg (Multiset.map Real.sqrt) hm
    rw [Multiset.map_map, Multiset.map_map] at this
    have e1 : (Real.sqrt ∘ fun i => a₁ i * a₁ i) = a₁ :=
      funext fun i => Real.sqrt_mul_self (ha₁ i).le
    have e2 : (Real.sqrt ∘ fun i => a₂ i * a₂ i) = a₂ :=
      funext fun i => Real.sqrt_mul_self (ha₂ i).le
    rwa [e1, e2] at this
  exact kak_perm a₁ a₂ hm'

/-! The card's whole-number worked examples, checked exactly. -/

-- The rubber move g has determinant 1.
example : (!![1, 2, 0; 0, 1, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 1 := by
  simp [Matrix.det_fin_three]

-- g^T g, the table of dot products of the columns, is [[2, 2, 1], [2, 5, 0], [1, 0, 1]].
example : (!![1, 2, 0; 0, 1, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ)ᵀ *
    !![1, 2, 0; 0, 1, 0; 1, 0, 1] = !![2, 2, 1; 2, 5, 0; 1, 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

-- The road with no square roots: g^T g = n^T a^2 n with a^2 = diag(2, 3, 1/6) and n having
-- 1, 1/2, -1/3 above the diagonal; the squared lengths multiply to 1.
example : (!![1, 1, 1/2; 0, 1, -1/3; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ)ᵀ *
    diagonal ![2, 3, 1/6] * !![1, 1, 1/2; 0, 1, -1/3; 0, 0, 1] =
    !![2, 2, 1; 2, 5, 0; 1, 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num

example : (2 : ℚ) * 3 * (1 / 6) = 1 := by norm_num

-- The characteristic polynomial λ^3 - 8 λ^2 + 12 λ - 1 of g^T g: trace 8, corner minors 12, det 1.
example : (!![2, 2, 1; 2, 5, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).trace = 8 := by
  simp [Matrix.trace, Fin.sum_univ_three]; norm_num

example : ((2 : ℚ) * 5 - 2 * 2) + (2 * 1 - 1 * 1) + (5 * 1 - 0 * 0) = 12 := by norm_num

example : (!![2, 2, 1; 2, 5, 0; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 1 := by
  simp [Matrix.det_fin_three]; norm_num

-- The test velocity Y = g - I is nilpotent: Y^3 = 0.
example : (!![0, 2, 0; 0, 0, 0; 1, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) ^ 3 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_three]

-- The Killing form B(X, X) = 6 tr(X X) is -15 on Y's skew part and +15 on its symmetric part.
example : 6 * ((!![0, 1, -1/2; -1, 0, 0; 1/2, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) *
    !![0, 1, -1/2; -1, 0, 0; 1/2, 0, 0]).trace = -15 := by
  simp [Matrix.trace, Fin.sum_univ_three]; norm_num

example : 6 * ((!![0, 1, 1/2; 1, 0, 0; 1/2, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ) *
    !![0, 1, 1/2; 1, 0, 0; 1/2, 0, 0]).trace = 15 := by
  simp [Matrix.trace, Fin.sum_univ_three]; norm_num

-- What breaks: first column negated gives det -1; third column = first + second gives det 0.
example : (!![-1, 2, 0; 0, 1, 0; -1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = -1 := by
  simp [Matrix.det_fin_three]

example : (!![1, 2, 3; 0, 1, 1; 1, 0, 1] : Matrix (Fin 3) (Fin 3) ℚ).det = 0 := by
  simp [Matrix.det_fin_three]; norm_num

-- The house matrix h = [[2, 1], [1, 1]] lies in SL(2, ℝ) and has trace 3.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℚ).det = 1 := by
  simp [Matrix.det_fin_two]; norm_num

example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℚ).trace = 3 := by
  simp [Matrix.trace, Fin.sum_univ_two]; norm_num

-- h moves i to 3/2 + i/2; then cosh δ = 1 + |z - i|^2 / (2 Im z Im i) = 7/2,
-- which is cosh(2 arccosh(3/2)) = 2 (3/2)^2 - 1.
example : ((2 : ℂ) * Complex.I + 1) / (1 * Complex.I + 1) = 3 / 2 + 1 / 2 * Complex.I := by
  have h : (1 * Complex.I + 1) ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  rw [div_eq_iff h]; ring_nf; rw [Complex.I_sq]; ring

example : 1 + ((3 / 2 : ℚ) ^ 2 + (1 / 2 - 1) ^ 2) / (2 * (1 / 2) * 1) = 7 / 2 := by norm_num

example : 2 * (3 / 2 : ℚ) ^ 2 - 1 = 7 / 2 := by norm_num

#print axioms iwasawa_kan_decomposition
#print axioms polar_decomposition_k_exp_p
#print axioms cartan_kak_decomposition
