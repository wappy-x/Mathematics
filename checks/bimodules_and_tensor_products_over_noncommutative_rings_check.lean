-- Modules over a noncommutative ring: rows tensored with columns over the 2 by 2 rational matrices is one copy of Q, read off by the dot product, while over Q alone the same two modules give dimension 4.
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

open Matrix TensorProduct

/-- Rows tensored with columns over `M_2(Q)` is `Q`, with the dot product as the
isomorphism. Rows are a right `M_2(Q)`-module (`w ↦ w A`) and columns a left one
(`v ↦ A v`). The dot product is balanced, `(w A) · v = w · (A v)`, and it is the
universal balanced map: every map `β` from rows and columns to an abelian group that is
additive in each slot and lets every matrix slide, `β (w A) v = β w (A v)`, is
`β w v = f (w · v)` for exactly one additive map `f` out of `Q`. -/
theorem rows_tensor_columns_over_matrix_ring_is_dot_product :
    (∀ (A : Matrix (Fin 2) (Fin 2) ℚ) (w v : Fin 2 → ℚ), (w ᵥ* A) ⬝ᵥ v = w ⬝ᵥ (A *ᵥ v)) ∧
    ∀ {G : Type*} [AddCommGroup G] (β : (Fin 2 → ℚ) →+ (Fin 2 → ℚ) →+ G),
      (∀ (A : Matrix (Fin 2) (Fin 2) ℚ) (w v : Fin 2 → ℚ), β (w ᵥ* A) v = β w (A *ᵥ v)) →
      ∃! f : ℚ →+ G, ∀ w v : Fin 2 → ℚ, β w v = f (w ⬝ᵥ v) := by
  refine ⟨fun A w v => (dotProduct_mulVec w A v).symm, ?_⟩
  intro G _ β hβ
  let e : ℚ →+ (Fin 2 → ℚ) :=
    { toFun := fun q => ![q, 0]
      map_zero' := by ext i; fin_cases i <;> simp
      map_add' := by intro a b; ext i; fin_cases i <;> simp }
  have he : ∀ q, e q = ![q, 0] := fun q => rfl
  refine ⟨(β ![1, 0]).comp e, ?_, ?_⟩
  · intro w v
    have h := hβ (Matrix.of ![w, 0]) ![1, 0] v
    have h1 : (![1, 0] : Fin 2 → ℚ) ᵥ* Matrix.of ![w, 0] = w := by
      ext i; fin_cases i <;> simp [vecMul, dotProduct, Fin.sum_univ_two]
    have h2 : Matrix.of ![w, 0] *ᵥ v = ![w ⬝ᵥ v, 0] := by
      ext i; fin_cases i <;> simp [mulVec]
    rw [h1, h2] at h
    simpa [he] using h
  · intro g hg
    ext q
    have h := hg ![1, 0] ![q, 0]
    simp [dotProduct, Fin.sum_univ_two] at h
    simp [he, ← h]

/-- A matrix that commutes with every 2 by 2 rational matrix is a multiple of the
identity: the commutant of `M_2(Q)` is one-dimensional, matching the dimension 1 of rows
tensored with columns over `M_2(Q)`. -/
theorem commutes_with_all_matrices_is_scalar (X : Matrix (Fin 2) (Fin 2) ℚ)
    (hX : ∀ A : Matrix (Fin 2) (Fin 2) ℚ, A * X = X * A) :
    ∃ c : ℚ, X = scalar (Fin 2) c := by
  have h1 := hX !![1, 0; 0, 0]
  have h2 := hX !![0, 1; 0, 0]
  have h3 := hX !![0, 0; 1, 0]
  refine ⟨X 0 0, ?_⟩
  have a1 := congrFun (congrFun h1 0) 1
  have a2 := congrFun (congrFun h1 1) 0
  have a3 := congrFun (congrFun h2 0) 0
  have a4 := congrFun (congrFun h2 0) 1
  simp [Matrix.mul_apply, Fin.sum_univ_two] at a1 a2 a3 a4
  ext i j
  fin_cases i <;> fin_cases j <;> simp [a1, a2]
  linarith

/-- Over `Q` in place of `M_2(Q)` the same two modules give dimension 4, and the tensor
`(1, 0) ⊗ (0, 1)`, zero over the matrices, is no longer zero. -/
theorem tensor_over_rationals_has_dimension_four :
    Module.finrank ℚ ((Fin 2 → ℚ) ⊗[ℚ] (Fin 2 → ℚ)) = 4 ∧
    ((![1, 0] : Fin 2 → ℚ) ⊗ₜ[ℚ] (![0, 1] : Fin 2 → ℚ)) ≠ 0 := by
  refine ⟨?_, ?_⟩
  · rw [Module.finrank_tensorProduct]; simp
  · intro h
    have := congrArg (TensorProduct.lift ((LinearMap.mul ℚ ℚ).compl₁₂
      (LinearMap.proj (R := ℚ) (φ := fun _ : Fin 2 => ℚ) 0)
      (LinearMap.proj (R := ℚ) (φ := fun _ : Fin 2 => ℚ) 1))) h
    simp at this

/-! The card's worked numbers, with `w = (1, 2)`, `v = (3, 4)`, `A = [[1, 1], [0, 1]]`,
`B = [[1, 0], [1, 1]]` and `A' = [[1, 2], [0, 0]]`. -/

-- The bill: 1 × 3 + 2 × 4 = 11.
example : (![1, 2] : Fin 2 → ℚ) ⬝ᵥ ![3, 4] = 11 := by
  simp [dotProduct, Fin.sum_univ_two]; norm_num

-- Kit prices w A = (1, 3) and unpacked parts A v = (7, 4); both bills are 15.
example : (![1, 2] : Fin 2 → ℚ) ᵥ* !![1, 1; 0, 1] = ![1, 3] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℚ) *ᵥ ![3, 4] = ![7, 4] := by
  ext i; fin_cases i <;> norm_num [mulVec, dotProduct, Fin.sum_univ_two]
example : (![1, 3] : Fin 2 → ℚ) ⬝ᵥ ![3, 4] = 15 ∧ (![1, 2] : Fin 2 → ℚ) ⬝ᵥ ![7, 4] = 15 := by
  simp [dotProduct, Fin.sum_univ_two]; norm_num

-- A then B on the right gives (4, 3); B then A gives (3, 5).
example : (![1, 2] : Fin 2 → ℚ) ᵥ* !![1, 1; 0, 1] ᵥ* !![1, 0; 1, 1] = ![4, 3] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]
example : (![1, 2] : Fin 2 → ℚ) ᵥ* !![1, 0; 1, 1] ᵥ* !![1, 1; 0, 1] = ![3, 5] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]

-- w = (1, 0) A' and A' v = (11, 0): the slide across the tensor sign.
example : (![1, 0] : Fin 2 → ℚ) ᵥ* !![1, 2; 0, 0] = ![1, 2] := by
  ext i; fin_cases i <;> norm_num [vecMul, dotProduct, Fin.sum_univ_two]
example : (!![1, 2; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) *ᵥ ![3, 4] = ![11, 0] := by
  ext i; fin_cases i <;> norm_num [mulVec, dotProduct, Fin.sum_univ_two]

-- Column times row: (3, 4) times (1, 2) is [[3, 6], [4, 8]], with trace 11.
example : vecMulVec (![3, 4] : Fin 2 → ℚ) ![1, 2] = !![3, 6; 4, 8] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [vecMulVec]
example : (!![3, 6; 4, 8] : Matrix (Fin 2) (Fin 2) ℚ).trace = 11 := by
  simp [trace, Fin.sum_univ_two]; norm_num

#print axioms rows_tensor_columns_over_matrix_ring_is_dot_product
#print axioms commutes_with_all_matrices_is_scalar
#print axioms tensor_over_rationals_has_dimension_four
