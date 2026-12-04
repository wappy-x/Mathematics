-- Rings with involution: every involution of the first kind on n by n matrices is the transpose seen through a symmetric or skew form, its symmetric elements have dimension n(n+1)/2 or n(n-1)/2, a first-kind involution on a central simple algebra puts its Brauer class equal to that of the opposite algebra, and the card's whole-number examples are exact.
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Central.Basic
import Mathlib.RingTheory.SimpleRing.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Sym.Card

open Matrix Module

theorem riv_scalar_of_commute {k : Type*} [Field k] {n : ℕ} (D : Matrix (Fin n) (Fin n) k)
    (h : ∀ Y, D * Y = Y * D) : ∃ c : k, D = c • (1 : Matrix (Fin n) (Fin n) k) := by
  obtain ⟨c, hc⟩ := (mem_range_scalar_iff_commute_single' (M := D)).mpr (fun i j => (h _).symm)
  refine ⟨c, ?_⟩
  rw [← hc]
  ext i j
  simp [Matrix.one_apply, Matrix.diagonal_apply]

#print axioms riv_scalar_of_commute

theorem riv_finrank_ker_add {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] (h2 : (2 : k) ≠ 0) (φ : V →ₗ[k] V) (hφ : ∀ v, φ (φ v) = v) :
    finrank k (LinearMap.ker (φ - LinearMap.id)) + finrank k (LinearMap.ker (φ + LinearMap.id)) =
      finrank k V := by
  have hinf : LinearMap.ker (φ - LinearMap.id) ⊓ LinearMap.ker (φ + LinearMap.id) = ⊥ := by
    rw [eq_bot_iff]
    intro v hv
    simp only [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.id_apply] at hv
    have h : (2 : k) • v = 0 := by
      rw [two_smul]
      have := congrArg₂ (· - ·) hv.2 hv.1
      simpa using this
    rw [Submodule.mem_bot]
    exact (smul_eq_zero.mp h).resolve_left h2
  have hsup : LinearMap.ker (φ - LinearMap.id) ⊔ LinearMap.ker (φ + LinearMap.id) = ⊤ := by
    rw [eq_top_iff]
    intro v _
    have hv : v = (2 : k)⁻¹ • (v + φ v) + (2 : k)⁻¹ • (v - φ v) := by
      rw [← smul_add, add_add_sub_cancel, ← two_smul k v, smul_smul, inv_mul_cancel₀ h2, one_smul]
    rw [hv]
    refine Submodule.add_mem_sup ?_ ?_
    · simp only [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_apply, map_smul, map_add, hφ]
      rw [sub_add_sub_cancel, sub_self, smul_zero]
    · simp only [LinearMap.mem_ker, LinearMap.add_apply, LinearMap.id_apply, map_smul, map_sub, hφ]
      rw [show φ v + v - (v + φ v) = 0 by abel, smul_zero]
  have := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.ker (φ - LinearMap.id))
    (LinearMap.ker (φ + LinearMap.id))
  rw [hinf, hsup, finrank_bot, finrank_top, add_zero] at this
  exact this.symm

#print axioms riv_finrank_ker_add

theorem riv_finrank_sym {k : Type*} [Field k] (n : ℕ) :
    finrank k (LinearMap.ker
      ((transposeLinearEquiv (Fin n) (Fin n) k k).toLinearMap - LinearMap.id)) = n * (n + 1) / 2 := by
  let e : LinearMap.ker
      ((transposeLinearEquiv (Fin n) (Fin n) k k).toLinearMap - LinearMap.id) ≃ₗ[k]
      (Sym2 (Fin n) → k) :=
    { toFun := fun Y => Sym2.lift ⟨fun i j => (Y : Matrix (Fin n) (Fin n) k) i j, fun i j => by
          have h := Y.2
          simp only [LinearMap.mem_ker, LinearMap.sub_apply, LinearEquiv.coe_coe,
            transposeLinearEquiv_apply, LinearMap.id_apply, sub_eq_zero] at h
          show (Y : Matrix (Fin n) (Fin n) k) i j = (Y : Matrix (Fin n) (Fin n) k) j i
          exact congrFun (congrFun h j) i⟩
      invFun := fun f => ⟨Matrix.of fun i j => f s(i, j), by
          simp only [LinearMap.mem_ker, LinearMap.sub_apply, LinearEquiv.coe_coe,
            transposeLinearEquiv_apply, LinearMap.id_apply, sub_eq_zero]
          ext i j
          simp [Sym2.eq_swap]⟩
      map_add' := fun Y Z => by
        funext s; induction s using Sym2.ind; simp
      map_smul' := fun c Y => by
        funext s; induction s using Sym2.ind; simp
      left_inv := fun Y => by
        ext i j; simp
      right_inv := fun f => by
        funext s; induction s using Sym2.ind; simp }
  rw [e.finrank_eq, Module.finrank_fintype_fun_eq_card, Sym2.card, Fintype.card_fin,
    Nat.choose_two_right, Nat.add_sub_cancel, mul_comm]

#print axioms riv_finrank_sym

theorem riv_half_arith (n a : ℕ) (h : n * (n + 1) / 2 + a = n * n) : a = n * (n - 1) / 2 := by
  obtain ⟨r, hr⟩ := Nat.even_mul_succ_self n
  rcases n with _ | m
  · simp at h ⊢; omega
  · have h1 : (m + 1) * (m + 1 - 1) = (m + 1) * (m + 1) - (m + 1) := by
      rw [Nat.mul_sub, mul_one]
    have h2 : (m + 1) * (m + 1 + 1) = (m + 1) * (m + 1) + (m + 1) := by ring
    rw [h1]
    rw [h2] at hr h
    generalize (m + 1) * (m + 1) = N at *
    omega

#print axioms riv_half_arith

/-- The form theorem on M_n(k). Let k be a field and let σ be an involution of the first kind
on the n by n matrices over k: σ respects sums, reverses products, σ(XY) = σ(Y) σ(X), undoes
itself, σ(σ(X)) = X, and fixes every element of the centre, the scalar matrices c I. Then
σ(X) = B⁻¹ Xᵀ B for an invertible matrix B with Bᵀ = ε B, where ε = 1 (B symmetric) or
ε = -1 (B skew), and B is unique up to a nonzero scalar factor. -/
theorem first_kind_involution_eq_transpose_through_form {k : Type*} [Field k] {n : ℕ}
    (σ : Matrix (Fin n) (Fin n) k →+ Matrix (Fin n) (Fin n) k)
    (h_rev : ∀ X Y, σ (X * Y) = σ Y * σ X)
    (h_inv : ∀ X, σ (σ X) = X)
    (h_first : ∀ c : k, σ (scalar (Fin n) c) = scalar (Fin n) c) :
    ∃ (B : Matrix (Fin n) (Fin n) k) (ε : k), IsUnit B ∧ (ε = 1 ∨ ε = -1) ∧ Bᵀ = ε • B ∧
      (∀ X, σ X = B⁻¹ * Xᵀ * B) ∧
      ∀ B' : Matrix (Fin n) (Fin n) k, IsUnit B' → (∀ X, σ X = B'⁻¹ * Xᵀ * B') →
        ∃ c : k, c ≠ 0 ∧ B' = c • B := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact ⟨1, 1, isUnit_one, Or.inl rfl, Subsingleton.elim _ _, fun X => Subsingleton.elim _ _,
      fun B' _ _ => ⟨1, one_ne_zero, Subsingleton.elim _ _⟩⟩
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have hsc : ∀ c : k, scalar (Fin n) c = c • (1 : Matrix (Fin n) (Fin n) k) := by
    intro c; ext i j; simp [Matrix.one_apply, Matrix.diagonal_apply]
  have hsmul : ∀ (c : k) X, σ (c • X) = c • σ X := by
    intro c X
    have : c • X = scalar (Fin n) c * X := by rw [hsc, smul_mul_assoc, one_mul]
    rw [this, h_rev, h_first, hsc, mul_smul_comm, mul_one]
  let τ : Matrix (Fin n) (Fin n) k ≃ₐ[k] Matrix (Fin n) (Fin n) k :=
    { toFun := fun X => (σ X)ᵀ
      invFun := fun X => σ Xᵀ
      left_inv := fun X => by simp [h_inv]
      right_inv := fun X => by simp [h_inv]
      map_mul' := fun X Y => by simp [h_rev, Matrix.transpose_mul]
      map_add' := fun X Y => by simp [Matrix.transpose_add]
      commutes' := fun c => by
        change (σ (scalar (Fin n) c))ᵀ = scalar (Fin n) c
        rw [h_first, hsc]; simp }
  have hτ_apply : ∀ X, τ X = (σ X)ᵀ := fun X => rfl
  set f := (LinearMap.toMatrixAlgEquiv'.trans τ).trans LinearMap.toMatrixAlgEquiv'.symm with hf
  obtain ⟨T, hT⟩ := f.eq_linearEquivConjAlgEquiv
  set P := LinearMap.toMatrix' (T : (Fin n → k) →ₗ[k] (Fin n → k)) with hP
  set Q := LinearMap.toMatrix' (T.symm : (Fin n → k) →ₗ[k] (Fin n → k)) with hQ
  have hPQ : P * Q = 1 := by
    rw [hP, hQ, ← LinearMap.toMatrix'_comp]; simp
  have hQP : Q * P = 1 := by
    rw [hP, hQ, ← LinearMap.toMatrix'_comp]; simp
  have hτ : ∀ X, (σ X)ᵀ = P * X * Q := by
    intro X
    have h1 := congrArg (fun g => LinearMap.toMatrix' (g (Matrix.toLin' X))) hT
    simp only [hf, AlgEquiv.trans_apply, LinearEquiv.conjAlgEquiv_apply] at h1
    rw [LinearMap.toMatrix'_comp, LinearMap.toMatrix'_comp, LinearMap.toMatrix'_toLin'] at h1
    have e1 : LinearMap.toMatrixAlgEquiv' (Matrix.toLin' X) = X := LinearMap.toMatrix'_toLin' X
    have e2 : ∀ M : Matrix (Fin n) (Fin n) k, LinearMap.toMatrix'
        ((LinearMap.toMatrixAlgEquiv' : ((Fin n → k) →ₗ[k] Fin n → k) ≃ₐ[k] _).symm M) = M :=
      fun M => (LinearMap.toMatrixAlgEquiv' : ((Fin n → k) →ₗ[k] Fin n → k) ≃ₐ[k] _).apply_symm_apply M
    rw [e1, e2, ← mul_assoc] at h1
    rw [← hτ_apply, h1]
  set B : Matrix (Fin n) (Fin n) k := Pᵀ with hBdef
  have hB1 : Qᵀ * B = 1 := by rw [hBdef, ← transpose_mul, hPQ, transpose_one]
  have hB2 : B * Qᵀ = 1 := by rw [hBdef, ← transpose_mul, hQP, transpose_one]
  have hBu : IsUnit B := ⟨⟨B, Qᵀ, hB2, hB1⟩, rfl⟩
  have hBinv : B⁻¹ = Qᵀ := inv_eq_left_inv hB1
  have hform : ∀ X, σ X = B⁻¹ * Xᵀ * B := by
    intro X
    rw [hBinv, ← transpose_transpose (σ X), hτ, hBdef]
    simp [transpose_mul, mul_assoc]
  -- C = B⁻¹ Bᵀ = Qᵀ * P commutes with everything
  have hC : ∀ Y, (Qᵀ * P) * Y = Y * (Qᵀ * P) := by
    intro Y
    have h := h_inv Y
    rw [hform (σ Y), hform Y, hBinv, hBdef] at h
    simp only [transpose_mul, transpose_transpose] at h
    have hB2' : Pᵀ * Qᵀ = 1 := by rw [← transpose_mul, hQP, transpose_one]
    calc Qᵀ * P * Y = Qᵀ * P * Y * (Q * (Pᵀ * Qᵀ) * P) := by rw [hB2', mul_one, hQP, mul_one]
      _ = (Qᵀ * (P * (Y * Q)) * Pᵀ) * (Qᵀ * P) := by simp only [mul_assoc]
      _ = Y * (Qᵀ * P) := by rw [h]
  obtain ⟨l, hl⟩ := riv_scalar_of_commute _ hC
  have hBT : Bᵀ = l • B := by
    have : Bᵀ = B * (Qᵀ * P) := by
      rw [← mul_assoc, hB2, one_mul, hBdef, transpose_transpose]
    rw [this, hl, mul_smul_comm, mul_one]
  have hB0 : B ≠ 0 := hBu.ne_zero
  have hl2 : l * l = 1 := by
    have h := congrArg transpose hBT
    rw [transpose_transpose, transpose_smul, hBT, smul_smul] at h
    have h' : (l * l - 1) • B = 0 := by rw [sub_smul, ← h, one_smul, sub_self]
    rcases smul_eq_zero.mp h' with h'' | h''
    · exact sub_eq_zero.mp h''
    · exact absurd h'' hB0
  refine ⟨B, l, hBu, mul_self_eq_one_iff.mp hl2, hBT, hform, ?_⟩
  intro B' hB'u hB'
  have hBB : B * B⁻¹ = 1 := Matrix.mul_nonsing_inv B ((isUnit_iff_isUnit_det B).mp hBu)
  have hBB' : B' * B'⁻¹ = 1 := Matrix.mul_nonsing_inv B' ((isUnit_iff_isUnit_det B').mp hB'u)
  have hD : ∀ Y, (B' * B⁻¹) * Y = Y * (B' * B⁻¹) := by
    intro Y
    have h := (hform Yᵀ).symm.trans (hB' Yᵀ)
    rw [transpose_transpose] at h
    calc B' * B⁻¹ * Y = B' * (B⁻¹ * Y * B) * B⁻¹ := by
          rw [show B' * (B⁻¹ * Y * B) * B⁻¹ = B' * B⁻¹ * Y * (B * B⁻¹) by simp only [mul_assoc],
            hBB, mul_one]
      _ = B' * (B'⁻¹ * Y * B') * B⁻¹ := by rw [h]
      _ = Y * (B' * B⁻¹) := by
          rw [show B' * (B'⁻¹ * Y * B') * B⁻¹ = (B' * B'⁻¹) * Y * (B' * B⁻¹) by simp only [mul_assoc],
            hBB', one_mul]
  obtain ⟨c, hc⟩ := riv_scalar_of_commute _ hD
  have hB'eq : B' = c • B := by
    have : B' = (B' * B⁻¹) * B := by
      rw [mul_assoc, Matrix.nonsing_inv_mul B ((isUnit_iff_isUnit_det B).mp hBu), mul_one]
    rw [this, hc, smul_mul_assoc, one_mul]
  refine ⟨c, ?_, hB'eq⟩
  rintro rfl
  rw [zero_smul] at hB'eq
  exact hB'u.ne_zero hB'eq

/-- The type count. Let k be a field in which 2 is invertible, let B be an invertible n by n
matrix with Bᵀ = ε B for ε = 1 or ε = -1, and let σ be the involution σ(X) = B⁻¹ Xᵀ B.
If B is symmetric (ε = 1, orthogonal type), the symmetric elements {X : σ(X) = X} form a
k-space of dimension n(n+1)/2 and the skew elements {X : σ(X) = -X} one of dimension
n(n-1)/2. If B is skew (ε = -1, symplectic type), the two dimensions are swapped. -/
theorem finrank_symmetric_skew_of_form {k : Type*} [Field k] {n : ℕ} (h2 : (2 : k) ≠ 0)
    (B : Matrix (Fin n) (Fin n) k) (hB : IsUnit B) (ε : k) (hε : ε = 1 ∨ ε = -1)
    (hBT : Bᵀ = ε • B)
    (σ : Matrix (Fin n) (Fin n) k →ₗ[k] Matrix (Fin n) (Fin n) k)
    (hσ : ∀ X, σ X = B⁻¹ * Xᵀ * B) :
    (ε = 1 → finrank k (LinearMap.ker (σ - LinearMap.id)) = n * (n + 1) / 2 ∧
              finrank k (LinearMap.ker (σ + LinearMap.id)) = n * (n - 1) / 2) ∧
    (ε = -1 → finrank k (LinearMap.ker (σ - LinearMap.id)) = n * (n - 1) / 2 ∧
              finrank k (LinearMap.ker (σ + LinearMap.id)) = n * (n + 1) / 2) := by
  have hdet : IsUnit B.det := (isUnit_iff_isUnit_det B).mp hB
  have hBB : B * B⁻¹ = 1 := Matrix.mul_nonsing_inv B hdet
  have hε2 : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε2
  have hK : (B⁻¹)ᵀ * B = ε • (1 : Matrix (Fin n) (Fin n) k) := by
    have h1 : (B⁻¹)ᵀ * Bᵀ = 1 := by rw [← transpose_mul, hBB, transpose_one]
    rw [hBT, mul_smul_comm] at h1
    calc (B⁻¹)ᵀ * B = (ε * ε) • ((B⁻¹)ᵀ * B) := by rw [hε2, one_smul]
      _ = ε • (ε • ((B⁻¹)ᵀ * B)) := by rw [smul_smul]
      _ = ε • 1 := by rw [h1]
  have key : ∀ Y, σ (B⁻¹ * Y) = ε • (B⁻¹ * Yᵀ) := by
    intro Y
    rw [hσ, transpose_mul,
      show B⁻¹ * (Yᵀ * B⁻¹ᵀ) * B = B⁻¹ * Yᵀ * (B⁻¹ᵀ * B) by simp only [mul_assoc], hK,
      mul_smul_comm, mul_one]
  have hcancel : ∀ Z : Matrix (Fin n) (Fin n) k, B⁻¹ * Z = 0 ↔ Z = 0 := by
    intro Z
    constructor
    · intro h
      rw [← Matrix.mul_nonsing_inv_cancel_left B Z hdet, h, mul_zero]
    · rintro rfl; rw [mul_zero]
  let e : Matrix (Fin n) (Fin n) k ≃ₗ[k] Matrix (Fin n) (Fin n) k :=
    { toFun := fun X => B * X
      invFun := fun X => B⁻¹ * X
      map_add' := fun X Y => mul_add B X Y
      map_smul' := fun c X => mul_smul_comm c B X
      left_inv := fun X => Matrix.nonsing_inv_mul_cancel_left B X hdet
      right_inv := fun X => Matrix.mul_nonsing_inv_cancel_left B X hdet }
  set T := (transposeLinearEquiv (Fin n) (Fin n) k k).toLinearMap with hT
  have hTT : ∀ Y, T (T Y) = Y := fun Y => by simp [hT]
  have hT_apply : ∀ Y, T Y = Yᵀ := fun Y => rfl
  have hm1 : (LinearMap.ker (σ - LinearMap.id)).map (e : _ →ₗ[k] _) =
      LinearMap.ker (T - ε • LinearMap.id) := by
    ext Y
    rw [Submodule.mem_map_equiv]
    change σ (B⁻¹ * Y) - B⁻¹ * Y = 0 ↔ T Y - ε • Y = 0
    rw [key, hT_apply,
      show ε • (B⁻¹ * Yᵀ) - B⁻¹ * Y = B⁻¹ * (ε • (Yᵀ - ε • Y)) by
        rw [smul_sub, smul_smul, hε2, one_smul, Matrix.mul_sub, mul_smul_comm],
      hcancel, smul_eq_zero, or_iff_right hε0]
  have hm2 : (LinearMap.ker (σ + LinearMap.id)).map (e : _ →ₗ[k] _) =
      LinearMap.ker (T + ε • LinearMap.id) := by
    ext Y
    rw [Submodule.mem_map_equiv]
    change σ (B⁻¹ * Y) + B⁻¹ * Y = 0 ↔ T Y + ε • Y = 0
    rw [key, hT_apply,
      show ε • (B⁻¹ * Yᵀ) + B⁻¹ * Y = B⁻¹ * (ε • (Yᵀ + ε • Y)) by
        rw [smul_add, smul_smul, hε2, one_smul, Matrix.mul_add, mul_smul_comm],
      hcancel, smul_eq_zero, or_iff_right hε0]
  have hf1 : finrank k (LinearMap.ker (σ - LinearMap.id)) =
      finrank k (LinearMap.ker (T - ε • LinearMap.id)) := by
    rw [← hm1, LinearEquiv.finrank_map_eq]
  have hf2 : finrank k (LinearMap.ker (σ + LinearMap.id)) =
      finrank k (LinearMap.ker (T + ε • LinearMap.id)) := by
    rw [← hm2, LinearEquiv.finrank_map_eq]
  have hsum := riv_finrank_ker_add h2 T hTT
  rw [finrank_matrix, Fintype.card_fin, finrank_self, mul_one] at hsum
  have hsym := riv_finrank_sym (k := k) n
  rw [← hT] at hsym
  have hskew := riv_half_arith n _ (hsym ▸ hsum)
  refine ⟨fun h1 => ?_, fun h1 => ?_⟩
  · subst h1
    rw [hf1, hf2, one_smul]
    exact ⟨hsym, hskew⟩
  · subst h1
    have e1 : T - (-1 : k) • LinearMap.id = T + LinearMap.id := by ext; simp
    have e2 : T + (-1 : k) • LinearMap.id = T - LinearMap.id := by ext; simp [sub_eq_add_neg]
    rw [hf1, hf2, e1, e2]
    exact ⟨hskew, hsym⟩

/-- Albert's theorem, the direction the card proves. Let A be a central simple algebra over
a field k carrying an involution σ of the first kind: σ respects sums, reverses products,
undoes itself and fixes every element of the centre k. Then σ is an isomorphism of A with
its opposite algebra Aᵒᵖ, so A and Aᵒᵖ have the same class in the Brauer group Br(k):
[A] = [Aᵒᵖ] = -[A], that is, 2[A] = 0. (Mathlib's Brauer group is the set of classes,
not yet with its group law, so the conclusion is stated as [A] = [Aᵒᵖ].) -/
theorem brauer_class_eq_op_of_first_kind_involution {k : Type*} [Field k] (A : CSA k)
    (σ : A →+ A) (h_rev : ∀ a b, σ (a * b) = σ b * σ a) (h_inv : ∀ a, σ (σ a) = a)
    (h_first : ∀ c : k, σ (algebraMap k A c) = algebraMap k A c) :
    Quotient.mk (Brauer.CSA_Setoid k) A =
      Quotient.mk (Brauer.CSA_Setoid k) (CSA.mk (AlgCat.of k Aᵐᵒᵖ)) := by
  let f : A ≃ₐ[k] Aᵐᵒᵖ :=
    { toFun := fun a => MulOpposite.op (σ a)
      invFun := fun b => σ b.unop
      left_inv := fun a => by simp [h_inv]
      right_inv := fun b => by simp [h_inv]
      map_mul' := fun a b => by simp [h_rev]
      map_add' := fun a b => by simp
      commutes' := fun c => by simp [h_first, MulOpposite.algebraMap_apply] }
  exact Quotient.sound ⟨1, 1, one_ne_zero, one_ne_zero, ⟨f.mapMatrix⟩⟩

-- Transpose reverses products: for X = [[1, 2], [3, 4]] and Y = [[0, 1], [1, 0]],
-- (XY)ᵀ = Yᵀ Xᵀ = [[2, 4], [1, 3]], while Xᵀ Yᵀ = [[3, 1], [4, 2]].
example : (!![1, 2; 3, 4] * !![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ = !![2, 4; 1, 3] := by
  decide
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ * (!![1, 2; 3, 4])ᵀ = !![2, 4; 1, 3] := by
  decide
example : (!![1, 2; 3, 4] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ * (!![0, 1; 1, 0])ᵀ = !![3, 1; 4, 2] := by
  decide

-- The adjugate of [[1, 2], [3, 4]] is [[4, -2], [-3, 1]], and it equals J Xᵀ J⁻¹ with
-- J = [[0, 1], [-1, 0]], whose inverse is Jᵀ = -J.
example : adjugate (!![1, 2; 3, 4] : Matrix (Fin 2) (Fin 2) ℤ) = !![4, -2; -3, 1] := by
  simp [adjugate_fin_two_of]
example : (!![0, 1; -1, 0] * (!![1, 2; 3, 4])ᵀ * (!![0, 1; -1, 0])ᵀ : Matrix (Fin 2) (Fin 2) ℤ)
    = !![4, -2; -3, 1] := by
  decide

-- The adjugate is not positive: N = [[0, 1], [0, 0]] has N adj(N) = 0.
example : (!![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) ℤ) * adjugate !![0, 1; 0, 0] = 0 := by
  simp [adjugate_fin_two_of]
  decide

-- In Hamilton's quaternions, (1 + 2i + 3j + 4k)(1 - 2i - 3j - 4k) = 1 + 4 + 9 + 16 = 30.
example : (⟨1, 2, 3, 4⟩ : Quaternion ℚ) * star ⟨1, 2, 3, 4⟩ = 30 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat,
    QuaternionAlgebra.imK_ofNat]

-- In (1, 3)_Q, with i² = 1 and j² = 3, the norm of 1 + 2i + 3j + 4k is 1 - 4 - 27 + 48 = 18,
-- the determinant of its matrix [[3, 21], [-1, -1]] in the model i ↦ [[1, 0], [0, -1]],
-- j ↦ [[0, 3], [1, 0]].
example : (⟨1, 2, 3, 4⟩ : QuaternionAlgebra ℚ 1 0 3) * star ⟨1, 2, 3, 4⟩ = 18 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat,
    QuaternionAlgebra.imK_ofNat]
example : (1 : Matrix (Fin 2) (Fin 2) ℤ) + 2 • !![1, 0; 0, -1] + 3 • !![0, 3; 1, 0]
    + 4 • (!![1, 0; 0, -1] * !![0, 3; 1, 0]) = !![3, 21; -1, -1] := by
  decide
example : det (!![3, 21; -1, -1] : Matrix (Fin 2) (Fin 2) ℤ) = 18 := by
  simp [det_fin_two_of]

-- Over F_2 the split fails: a 2 by 2 matrix over ZMod 2 is symmetric exactly when it is skew.
example : ∀ X : Matrix (Fin 2) (Fin 2) (ZMod 2), Xᵀ = X ↔ Xᵀ = -X := by
  decide

-- Moore-Penrose for A = [[1, 2], [2, 4]] with A⁺ = Aᵀ/25: A Aᵀ A = 25 A, Aᵀ A Aᵀ = 25 Aᵀ,
-- and A Aᵀ = 5 v vᵀ for v = (1, 2), so A A⁺ is the projection v vᵀ/5.
example : (!![1, 2; 2, 4] * (!![1, 2; 2, 4])ᵀ * !![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℤ)
    = 25 • !![1, 2; 2, 4] := by
  decide
example : (!![1, 2; 2, 4] * (!![1, 2; 2, 4])ᵀ : Matrix (Fin 2) (Fin 2) ℤ)
    = 5 • ((!![1; 2] : Matrix (Fin 2) (Fin 1) ℤ) * (!![1, 2] : Matrix (Fin 1) (Fin 2) ℤ)) := by
  decide

#print axioms first_kind_involution_eq_transpose_through_form
#print axioms finrank_symmetric_skew_of_form
#print axioms brauer_class_eq_op_of_first_kind_involution
