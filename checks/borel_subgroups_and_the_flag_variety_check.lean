-- Borel subgroups: over a finite field of characteristic p every group of matrices whose size is a power of p becomes upper triangular after one change of basis, the invertible matrices that keep the standard flag in place are exactly the upper triangular ones, and GL_3(F_q) has (1 + q)(1 + q + q^2) times as many members as its upper triangular subgroup, the number of full flags.
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.GroupTheory.PGroup
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.FieldTheory.Finite.Basic

open Matrix

/-- The invertible upper triangular matrices form a subgroup. -/
def borelSubgroup (K : Type*) [Field K] (n : ℕ) : Subgroup (GL (Fin n) K) where
  carrier := {g | (g : Matrix (Fin n) (Fin n) K).IsUpperTriangular}
  one_mem' := by
    show ((1 : GL (Fin n) K) : Matrix (Fin n) (Fin n) K).IsUpperTriangular
    rw [Units.val_one]; exact blockTriangular_one
  mul_mem' := fun {a b} ha hb => by
    show ((a * b : GL (Fin n) K) : Matrix (Fin n) (Fin n) K).IsUpperTriangular
    rw [Units.val_mul]; exact BlockTriangular.mul ha hb
  inv_mem' := fun {g} hg => by
    show ((g⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K).IsUpperTriangular
    rw [Matrix.coe_units_inv]
    have := Units.invertible g
    exact blockTriangular_inv_of_blockTriangular hg

#print axioms borelSubgroup

/-- The matrix with given diagonal and strictly upper part. -/
def borelMatrix {K : Type*} [Field K] {n : ℕ} (x : (Fin n → Kˣ) × ((j : Fin n) → Fin j → K)) :
    Matrix (Fin n) (Fin n) K :=
  Matrix.of fun i j => if h : i < j then x.2 j ⟨i, h⟩ else if i = j then (x.1 i : K) else 0

#print axioms borelMatrix

theorem borelMatrix_isUpperTriangular {K : Type*} [Field K] {n : ℕ}
    (x : (Fin n → Kˣ) × ((j : Fin n) → Fin j → K)) : (borelMatrix x).IsUpperTriangular := by
  intro i j hij
  have h1 : ¬ i < j := not_lt.mpr (le_of_lt hij)
  have h2 : i ≠ j := ne_of_gt hij
  simp [borelMatrix, h1, h2]

#print axioms borelMatrix_isUpperTriangular

theorem borelMatrix_isUnit {K : Type*} [Field K] {n : ℕ}
    (x : (Fin n → Kˣ) × ((j : Fin n) → Fin j → K)) : IsUnit (borelMatrix x) := by
  rw [Matrix.isUnit_iff_isUnit_det, det_of_isUpperTriangular (borelMatrix_isUpperTriangular x)]
  refine isUnit_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr fun i _ => ?_)
  simp [borelMatrix]

#print axioms borelMatrix_isUnit

theorem diag_ne_zero_of_upper {K : Type*} [Field K] {n : ℕ} (g : GL (Fin n) K)
    (hg : (g : Matrix (Fin n) (Fin n) K).IsUpperTriangular) (i : Fin n) :
    (g : Matrix (Fin n) (Fin n) K) i i ≠ 0 := by
  have h := (Matrix.isUnit_iff_isUnit_det _).mp g.isUnit
  rw [isUnit_iff_ne_zero] at h
  exact (hg.det_ne_zero_iff).mp h i

#print axioms diag_ne_zero_of_upper

/-- Upper triangular invertible matrices are a diagonal of units and free strictly upper part. -/
noncomputable def borelEquiv (K : Type*) [Field K] (n : ℕ) :
    {g : GL (Fin n) K // (g : Matrix (Fin n) (Fin n) K).IsUpperTriangular} ≃
      (Fin n → Kˣ) × ((j : Fin n) → Fin j → K) where
  toFun g := (fun i => Units.mk0 _ (diag_ne_zero_of_upper g.1 g.2 i),
    fun j k => (g.1 : Matrix (Fin n) (Fin n) K) ⟨k, k.2.trans j.2⟩ j)
  invFun x := ⟨(borelMatrix_isUnit x).unit, by
    show ((borelMatrix_isUnit x).unit : Matrix (Fin n) (Fin n) K).IsUpperTriangular
    rw [IsUnit.unit_spec]; exact borelMatrix_isUpperTriangular x⟩
  left_inv g := by
    apply Subtype.ext; apply Units.ext
    rw [IsUnit.unit_spec]
    ext i j
    simp only [borelMatrix, Matrix.of_apply, Units.val_mk0]
    split_ifs with h1 h2
    · rfl
    · subst h2; rfl
    · exact (g.2 (lt_of_le_of_ne (not_lt.mp h1) (Ne.symm h2))).symm
  right_inv x := by
    obtain ⟨d, u⟩ := x
    refine Prod.ext ?_ ?_
    · funext i; apply Units.ext; simp [borelMatrix]
    · funext j k
      have hk : (⟨k, k.2.trans j.2⟩ : Fin n) < j := k.2
      simp [borelMatrix, hk]

#print axioms borelEquiv

theorem card_borel (K : Type*) [Field K] [Fintype K] (n : ℕ) :
    Nat.card {g : GL (Fin n) K // (g : Matrix (Fin n) (Fin n) K).IsUpperTriangular} =
      (Fintype.card K - 1) ^ n * ∏ j : Fin n, Fintype.card K ^ (j : ℕ) := by
  classical
  rw [Nat.card_congr (borelEquiv K n), Nat.card_eq_fintype_card]
  simp [Fintype.card_prod, Fintype.card_pi, Fintype.card_units]

#print axioms card_borel

theorem not_dvd_index_borel {p n : ℕ} [Fact p.Prime] {K : Type*} [Field K]
    [Fintype K] [CharP K p] : ¬ p ∣ (borelSubgroup K n).index := by
  classical
  have hp : p.Prime := Fact.out
  set q := Fintype.card K with hqdef
  have hpq : p ∣ q := (CharP.cast_eq_zero_iff K p q).mp (by rw [hqdef]; exact FiniteField.cast_card_eq_zero (K := K))
  have hq0 : 0 < q := Fintype.card_pos
  have hcard := (borelSubgroup K n).card_mul_index
  have hB : Nat.card (borelSubgroup K n) = (q - 1) ^ n * ∏ j : Fin n, q ^ (j : ℕ) :=
    card_borel K n
  rw [hB, Matrix.card_GL_field] at hcard
  have hsplit : ∏ i : Fin n, (q ^ n - q ^ (i : ℕ)) =
      (∏ i : Fin n, q ^ (i : ℕ)) * ∏ i : Fin n, (q ^ (n - i) - 1) := by
    rw [← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [Nat.mul_sub_one, ← pow_add, Nat.add_sub_cancel' i.2.le]
  rw [hsplit] at hcard
  have hQ : 0 < ∏ i : Fin n, q ^ (i : ℕ) := Finset.prod_pos fun i _ => pow_pos hq0 _
  have hR : (q - 1) ^ n * (borelSubgroup K n).index = ∏ i : Fin n, (q ^ (n - i) - 1) := by
    apply Nat.eq_of_mul_eq_mul_left hQ
    rw [← hcard]; ring
  intro hdvd
  have h1 : p ∣ ∏ i : Fin n, (q ^ (n - i) - 1) := hR ▸ Dvd.dvd.mul_left hdvd _
  obtain ⟨i, -, hi⟩ := hp.prime.exists_mem_finset_dvd h1
  have hpos : 0 < n - (i : ℕ) := Nat.sub_pos_of_lt i.2
  have h2 : p ∣ q ^ (n - i) := dvd_pow hpq hpos.ne'
  have hle : 1 ≤ q ^ (n - i) := Nat.one_le_pow _ _ hq0
  have h3 : p ∣ q ^ (n - i) - (q ^ (n - i) - 1) := Nat.dvd_sub h2 hi
  rw [Nat.sub_sub_self hle] at h3
  exact hp.one_lt.ne' (Nat.dvd_one.mp h3)

#print axioms not_dvd_index_borel

/-- **Triangular form over a finite field (Step 4, the counting stand-in for Lie-Kolchin).**
Let `K` be a finite field of characteristic `p` and `H` a group of invertible `n × n` matrices
over `K` whose size is a power of `p`. Then one invertible matrix `P` makes every member of `H`
upper triangular at once: `P⁻¹ h P` has zeros below the diagonal for every `h` in `H`. -/
theorem pGroup_conj_into_upper_triangular {p n : ℕ} [Fact p.Prime] {K : Type*} [Field K]
    [Fintype K] [CharP K p] (H : Subgroup (GL (Fin n) K)) (hH : IsPGroup p H) :
    ∃ P : GL (Fin n) K, ∀ h ∈ H,
      ((P⁻¹ * h * P : GL (Fin n) K) : Matrix (Fin n) (Fin n) K).IsUpperTriangular := by
  classical
  have hidx : ¬ p ∣ Nat.card (GL (Fin n) K ⧸ borelSubgroup K n) :=
    not_dvd_index_borel (p := p)
  obtain ⟨x, hx⟩ := hH.nonempty_fixed_point_of_prime_not_dvd_card _ hidx
  induction x using QuotientGroup.induction_on with
  | H g =>
  refine ⟨g, fun h hh => ?_⟩
  have h1 := hx ⟨h, hh⟩
  rw [Subgroup.mk_smul, MulAction.Quotient.smul_mk, smul_eq_mul, QuotientGroup.eq] at h1
  have h2 := (borelSubgroup K n).inv_mem h1
  have h3 : ((h * g)⁻¹ * g)⁻¹ = g⁻¹ * h * g := by group
  rw [h3] at h2
  exact h2

/-- **The upper triangular group is the stabiliser of the standard flag (Step 5).** Over any
field `K`, an invertible `n × n` matrix `g` is upper triangular exactly when it keeps in place
every subspace of the standard flag, the span of the first standard basis vectors
`e₁, …, eᵢ₊₁`, for each `i`. -/
theorem upper_triangular_iff_fixes_standard_flag {K : Type*} [Field K] {n : ℕ}
    (g : GL (Fin n) K) :
    (g : Matrix (Fin n) (Fin n) K).IsUpperTriangular ↔
      ∀ i : Fin n,
        (Submodule.span K ((fun j : Fin n => Pi.single j (1 : K)) '' Set.Iic i)).map
            (Matrix.toLin' (g : Matrix (Fin n) (Fin n) K)) =
          Submodule.span K ((fun j : Fin n => Pi.single j (1 : K)) '' Set.Iic i) := by
  classical
  have hspan : ∀ i : Fin n, ∀ v : Fin n → K,
      v ∈ Submodule.span K ((fun j : Fin n => Pi.single j (1 : K)) '' Set.Iic i) ↔
        ∀ k, i < k → v k = 0 := by
    intro i v
    have he : (fun j : Fin n => Pi.single j (1 : K)) = ⇑(Pi.basisFun K (Fin n)) := by
      funext j; rw [Pi.basisFun_apply]
    rw [he, Module.Basis.mem_span_image]
    constructor
    · intro h k hk
      by_contra hne
      have hk' : k ∈ ((Pi.basisFun K (Fin n)).repr v).support := by
        rw [Finsupp.mem_support_iff, Pi.basisFun_repr]; exact hne
      exact absurd (h hk') (not_le.mpr hk)
    · intro h k hk
      rw [Finset.mem_coe, Finsupp.mem_support_iff, Pi.basisFun_repr] at hk
      by_contra hki
      exact hk (h k (not_le.mp hki))
  have hcol : ∀ j : Fin n, Matrix.toLin' (g : Matrix (Fin n) (Fin n) K) (Pi.single j 1) =
      fun k => (g : Matrix (Fin n) (Fin n) K) k j := by
    intro j; funext k; simp [Matrix.toLin'_apply, Matrix.mulVec_single]
  have hinj : Function.Injective (Matrix.toLin' (g : Matrix (Fin n) (Fin n) K)) := by
    intro v w hvw
    have := congrArg (fun u => ((g⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) *ᵥ u) hvw
    simpa [Matrix.toLin'_apply, Matrix.mulVec_mulVec] using this
  constructor
  · intro hM i
    apply Submodule.eq_of_le_of_finrank_eq
    · rw [Submodule.map_span, Submodule.span_le]
      rintro _ ⟨_, ⟨j, hj, rfl⟩, rfl⟩
      rw [SetLike.mem_coe, hspan, hcol]
      intro k hk
      exact hM (lt_of_le_of_lt hj hk)
    · exact (Submodule.equivMapOfInjective _ hinj _).finrank_eq.symm
  · intro h k j hjk
    have hmem : Matrix.toLin' (g : Matrix (Fin n) (Fin n) K) (Pi.single j 1) ∈
        (Submodule.span K ((fun j : Fin n => Pi.single j (1 : K)) '' Set.Iic j)).map
          (Matrix.toLin' (g : Matrix (Fin n) (Fin n) K)) :=
      Submodule.mem_map_of_mem (Submodule.subset_span ⟨j, le_refl j, rfl⟩)
    rw [h j, hspan, hcol] at hmem
    exact hmem k hjk

/-- **The flag count for GL_3 over a finite field.** Over a field with `q` elements the
invertible `3 × 3` matrices number `(1 + q)(1 + q + q²)` times the invertible upper triangular
ones: the quotient `GL₃/B₃` has `(1 + q)(1 + q + q²)` points, the number of full flags in
3-space (21 when `q = 2`, 52 when `q = 3`). -/
theorem card_GL3_eq_card_upper_triangular_mul_flags {K : Type*} [Field K] [Fintype K] :
    Nat.card (GL (Fin 3) K) =
      Nat.card {g : GL (Fin 3) K // (g : Matrix (Fin 3) (Fin 3) K).IsUpperTriangular} *
        ((1 + Fintype.card K) * (1 + Fintype.card K + Fintype.card K ^ 2)) := by
  classical
  rw [Matrix.card_GL_field, card_borel K 3]
  simp only [Fin.prod_univ_three, Fin.val_zero, Fin.val_one, Fin.val_two]
  have hq : 1 ≤ Fintype.card K := Fintype.card_pos
  have h0 : Fintype.card K ^ 0 ≤ Fintype.card K ^ 3 := Nat.pow_le_pow_right hq (by norm_num)
  have h1 : Fintype.card K ^ 1 ≤ Fintype.card K ^ 3 := Nat.pow_le_pow_right hq (by norm_num)
  have h2 : Fintype.card K ^ 2 ≤ Fintype.card K ^ 3 := Nat.pow_le_pow_right hq (by norm_num)
  zify [hq, h0, h1, h2]
  ring

-- |GL_3(F_2)| = (8 - 1)(8 - 2)(8 - 4) = 168, and 168 / 8 = 21 = (1 + 2)(1 + 2 + 4) flags.
example : (8 - 1) * (8 - 2) * (8 - 4) = 168 := by norm_num
example : 168 / 8 = 21 ∧ (1 + 2) * (1 + 2 + 4) = 21 ∧ 7 * 3 = 21 := by norm_num
example : Nat.card (GL (Fin 3) (ZMod 2)) = 168 := by
  rw [Matrix.card_GL_field]
  simp [Fin.prod_univ_succ, ZMod.card]

-- Over F_3: (27 - 1)(27 - 3)(27 - 9) / (2^3 · 3^3) = 11232 / 216 = 52 = 4 × 13.
example : (27 - 1) * (27 - 3) * (27 - 9) = 11232 ∧ 2 ^ 3 * 3 ^ 3 = 216 ∧ 11232 / 216 = 52 ∧
    (1 + 3) * (1 + 3 + 9) = 52 := by norm_num

-- Dimension 9 - 6 = 3; the parabolic subgroup: 168 / 24 = 7 points of the projective plane.
example : 3 * 3 - 3 * 4 / 2 = 3 ∧ 168 / 24 = 7 := by norm_num

-- House example GL_2(F_3): 48 / 12 = 4 lines, and |B| + |BsB| = 12 + 36 = 48.
example : 48 / 12 = 4 ∧ 12 + 36 = 48 := by norm_num

-- The incidence equation x0y0 + x1y1 + x2y2 = 0 has 21 solutions with x, y nonzero over F_2.
example :
    ((Finset.univ.filter (fun v : Fin 3 → ZMod 2 => v ≠ 0) ×ˢ
        Finset.univ.filter (fun v : Fin 3 → ZMod 2 => v ≠ 0)).filter
      (fun xy => xy.1 0 * xy.2 0 + xy.1 1 * xy.2 1 + xy.1 2 * xy.2 2 = 0)).card = 21 := by
  decide

-- The Lie-Kolchin example: P = [[1,0,0],[0,1,0],[1,0,1]] undoes itself over F_2, and P g is
-- upper triangular for the disguise g = [[1,1,0],[0,1,1],[1,1,1]], so P⁻¹ (g B g⁻¹) P = B.
example : (!![1, 0, 0; 0, 1, 0; 1, 0, 1] * !![1, 0, 0; 0, 1, 0; 1, 0, 1] :
    Matrix (Fin 3) (Fin 3) (ZMod 2)) = 1 := by decide
example : (!![1, 0, 0; 0, 1, 0; 1, 0, 1] * !![1, 1, 0; 0, 1, 1; 1, 1, 1] :
    Matrix (Fin 3) (Fin 3) (ZMod 2)) = !![1, 1, 0; 0, 1, 1; 0, 0, 1] := by decide

-- What breaks: x ↦ x + 1 fixes no point of F_3, and x^2 + 1 has no root mod 3.
example : ∀ x : ZMod 3, x + 1 ≠ x := by decide
example : ∀ x : ZMod 3, x ^ 2 + 1 ≠ 0 := by decide

-- The real rotation (3/5, 4/5): x^2 - (6/5)x + 1 has discriminant -64/25; lines times planes 49.
example : (6 / 5 : ℚ) ^ 2 - 4 = -64 / 25 ∧ 7 * 7 = 49 := by norm_num

#print axioms pGroup_conj_into_upper_triangular
#print axioms upper_triangular_iff_fixes_standard_flag
#print axioms card_GL3_eq_card_upper_triangular_mul_flags
