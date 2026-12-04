-- Riemannian symmetric spaces: with the card's double-bracket curvature Rm(X, Y)Z = -[[X, Y], Z] on SL(n, ℝ)/SO(n) and its compact dual SU(n)/SO(n), the bracket of two directions an involution negates is kept by it, the noncompact sectional curvature is never positive, and it changes sign on the compact dual.
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Matrix.Trace

open Matrix

noncomputable section

variable {n : ℕ}

/-- 𝔭 for SL(n, ℝ)/SO(n): the symmetric traceless real n × n matrices, the part of the
algebra that the involution A ↦ -Aᵀ negates. -/
def InP (X : Matrix (Fin n) (Fin n) ℝ) : Prop := Xᵀ = X ∧ X.trace = 0

/-- The card's metric on 𝔭 for SL(n, ℝ)/SO(n): ⟨A, B⟩ = 2 tr(AB). -/
def ipR (A B : Matrix (Fin n) (Fin n) ℝ) : ℝ := 2 * (A * B).trace

/-- The card's curvature on the noncompact side: Rm(X, Y)Z = -[[X, Y], Z]. -/
def rmR (X Y Z : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ := -⁅⁅X, Y⁆, Z⁆

/-- The sectional curvature of SL(n, ℝ)/SO(n) in the plane of X and Y:
⟨Rm(X, Y)Y, X⟩ / (⟨X, X⟩⟨Y, Y⟩ - ⟨X, Y⟩²). -/
def secR (X Y : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ipR (rmR X Y Y) X / (ipR X X * ipR Y Y - ipR X Y ^ 2)

/-- The card's metric on the compact dual i𝔭: ⟨A, B⟩ = -2 tr(AB), real part. -/
def ipC (A B : Matrix (Fin n) (Fin n) ℂ) : ℝ := -(2 * (A * B).trace).re

/-- The card's curvature on the compact side: Rm(X, Y)Z = -[[X, Y], Z]. -/
def rmC (X Y Z : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ := -⁅⁅X, Y⁆, Z⁆

/-- The sectional curvature of the compact dual SU(n)/SO(n) in the plane of X and Y. -/
def secC (X Y : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ipC (rmC X Y Y) X / (ipC X X * ipC Y Y - ipC X Y ^ 2)

/-- The direction X of 𝔭 carried to i𝔭 in the compact dual: i times X. -/
def toDual (X : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℂ :=
  Complex.I • X.map (fun r : ℝ => (r : ℂ))


/-- Casting a real matrix to a complex one respects products. -/
lemma mapC_mul (A B : Matrix (Fin n) (Fin n) ℝ) :
    (A * B).map (fun r : ℝ => (r : ℂ)) = A.map (fun r : ℝ => (r : ℂ)) * B.map (fun r : ℝ => (r : ℂ)) :=
  Matrix.map_mul (f := Complex.ofRealHom)

/-- Casting a real matrix to a complex one respects brackets. -/
lemma mapC_lie (A B : Matrix (Fin n) (Fin n) ℝ) :
    ⁅A, B⁆.map (fun r : ℝ => (r : ℂ)) = ⁅A.map (fun r : ℝ => (r : ℂ)), B.map (fun r : ℝ => (r : ℂ))⁆ := by
  rw [Ring.lie_def, Ring.lie_def, ← mapC_mul, ← mapC_mul]
  ext i j
  simp

/-- The trace of the complex cast is the cast of the trace. -/
lemma trace_mapC (A : Matrix (Fin n) (Fin n) ℝ) :
    (A.map (fun r : ℝ => (r : ℂ))).trace = (A.trace : ℂ) :=
  (AddMonoidHom.map_trace Complex.ofRealHom A).symm

/-- The metric on i𝔭 at iA, iB is the metric on 𝔭 at A, B. -/
lemma ipC_toDual (A B : Matrix (Fin n) (Fin n) ℝ) : ipC (toDual A) (toDual B) = ipR A B := by
  unfold ipC toDual ipR
  rw [smul_mul_smul, ← mapC_mul, trace_smul, trace_mapC]
  simp

/-- The curvature on i𝔭 at iX, iY, iY is i times minus the curvature on 𝔭. -/
lemma rmC_toDual (X Y : Matrix (Fin n) (Fin n) ℝ) :
    rmC (toDual X) (toDual Y) (toDual Y) = toDual (-rmR X Y Y) := by
  unfold rmC toDual rmR
  rw [neg_neg, mapC_lie, mapC_lie]
  generalize X.map (fun r : ℝ => (r : ℂ)) = a
  generalize Y.map (fun r : ℝ => (r : ℂ)) = b
  simp only [Ring.lie_def, smul_mul_smul, Complex.I_mul_I, neg_smul, one_smul, sub_neg_eq_add,
    neg_sub]
  rw [smul_mul_assoc, mul_smul_comm, ← smul_sub]
  congr 1
  noncomm_ring

/-- The trace of a product, written out entrywise. -/
lemma trace_mul_entries (A B : Matrix (Fin n) (Fin n) ℝ) :
    (A * B).trace = ∑ i, ∑ j, A i j * B j i := by
  simp [Matrix.trace, Matrix.mul_apply]

/-- For symmetric B, tr(AB) is the entrywise (Frobenius) inner product. -/
lemma trace_mul_of_symm (A B : Matrix (Fin n) (Fin n) ℝ) (hB : Bᵀ = B) :
    (A * B).trace = ∑ i, ∑ j, A i j * B i j := by
  rw [trace_mul_entries]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [← hB, Matrix.transpose_apply, hB]

/-- The bracket of two symmetric matrices is skew. -/
lemma lie_transpose_of_symm (X Y : Matrix (Fin n) (Fin n) ℝ) (hX : Xᵀ = X) (hY : Yᵀ = Y) :
    (⁅X, Y⁆)ᵀ = -⁅X, Y⁆ := by
  rw [Ring.lie_def, Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_mul, hX, hY,
    neg_sub]

/-- The double-bracket numerator: tr(-[[X, Y], Y] X) = tr([X, Y] [X, Y]). -/
lemma trace_rmR_mul (X Y : Matrix (Fin n) (Fin n) ℝ) :
    (rmR X Y Y * X).trace = (⁅X, Y⁆ * ⁅X, Y⁆).trace := by
  have h : ∀ C : Matrix (Fin n) (Fin n) ℝ,
      ((-(C * Y - Y * C)) * X).trace = (C * (X * Y - Y * X)).trace := by
    intro C
    rw [neg_mul, sub_mul, mul_sub, Matrix.trace_neg, Matrix.trace_sub, Matrix.trace_sub,
      Matrix.mul_assoc, Matrix.mul_assoc, Matrix.trace_mul_comm Y (C * X), Matrix.mul_assoc]
    ring
  rw [rmR, Ring.lie_def ⁅X, Y⁆ Y, h, ← Ring.lie_def]

/-- Cauchy-Schwarz for the entrywise inner product. -/
lemma double_sum_cs (A B : Matrix (Fin n) (Fin n) ℝ) :
    (∑ i, ∑ j, A i j * B i j) ^ 2 ≤ (∑ i, ∑ j, A i j ^ 2) * ∑ i, ∑ j, B i j ^ 2 := by
  simp only [← Fintype.sum_prod_type']
  exact Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun p : Fin n × Fin n => A p.1 p.2)
    (fun p : Fin n × Fin n => B p.1 p.2)

#print axioms mapC_mul
#print axioms mapC_lie
#print axioms trace_mapC
#print axioms ipC_toDual
#print axioms rmC_toDual
#print axioms trace_mul_entries
#print axioms trace_mul_of_symm
#print axioms lie_transpose_of_symm
#print axioms trace_rmR_mul
#print axioms double_sum_cs

/-- The compact dual flips the curvature: for directions X and Y in 𝔭 (symmetric traceless
real matrices), the sectional curvature of SU(n)/SO(n) in the plane of iX and iY, with metric
-2 tr, is minus the sectional curvature of SL(n, ℝ)/SO(n) in the plane of X and Y, with
metric 2 tr; for the hyperbolic plane −1 becomes +1, the round sphere. -/
theorem sec_compact_dual_eq_neg_sec (X Y : Matrix (Fin n) (Fin n) ℝ)
    (hX : InP X) (hY : InP Y) :
    secC (toDual X) (toDual Y) = -secR X Y := by
  unfold secC secR
  rw [rmC_toDual, ipC_toDual, ipC_toDual, ipC_toDual, ipC_toDual, ← neg_div]
  congr 1
  unfold ipR
  rw [neg_mul, Matrix.trace_neg]
  ring

/-- SL(n, ℝ)/SO(n) is curved, never positively: for X and Y in 𝔭 the sectional curvature
is -2‖[X, Y]‖²_F / (⟨X, X⟩⟨Y, Y⟩ - ⟨X, Y⟩²), where ‖·‖_F is the square root of the sum of
squared entries, so it is at most 0. -/
theorem sec_eq_neg_frobenius_and_nonpos (X Y : Matrix (Fin n) (Fin n) ℝ)
    (hX : InP X) (hY : InP Y) :
    secR X Y = -(2 * ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2) / (ipR X X * ipR Y Y - ipR X Y ^ 2) ∧
      secR X Y ≤ 0 := by
  have hC := lie_transpose_of_symm X Y hX.1 hY.1
  have hnum : ipR (rmR X Y Y) X = -(2 * ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2) := by
    rw [ipR, trace_rmR_mul, trace_mul_entries]
    have : ∀ i j, ⁅X, Y⁆ j i = -⁅X, Y⁆ i j := fun i j => by
      rw [← Matrix.transpose_apply ⁅X, Y⁆ i j, hC, Matrix.neg_apply]
    have hs : ∑ i, ∑ j, ⁅X, Y⁆ i j * ⁅X, Y⁆ j i = -∑ i, ∑ j, ⁅X, Y⁆ i j ^ 2 := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [this i j]
      ring
    rw [hs]
    ring
  have h1 : secR X Y = -(2 * ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2) / (ipR X X * ipR Y Y - ipR X Y ^ 2) := by
    rw [secR, hnum]
  refine ⟨h1, ?_⟩
  rw [h1]
  apply div_nonpos_of_nonpos_of_nonneg
  · have : 0 ≤ ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2 := by positivity
    linarith
  · have cs := double_sum_cs X Y
    rw [ipR, ipR, ipR, trace_mul_of_symm X X hX.1, trace_mul_of_symm Y Y hY.1,
      trace_mul_of_symm X Y hY.1]
    have hXX : ∑ i, ∑ j, X i j * X i j = ∑ i, ∑ j, X i j ^ 2 := by simp [sq]
    have hYY : ∑ i, ∑ j, Y i j * Y i j = ∑ i, ∑ j, Y i j ^ 2 := by simp [sq]
    rw [hXX, hYY]
    nlinarith

/-- The involution splits the algebra by sign and the bracket multiplies signs: if σ is an
involution of a Lie algebra and σ negates x and y (both in 𝔭), then σ keeps their bracket,
so [𝔭, 𝔭] ⊆ 𝔨. -/
theorem lie_mem_fixed_of_negated {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
    (σ : L →ₗ⁅R⁆ L) (hσ : ∀ x, σ (σ x) = x) {x y : L} (hx : σ x = -x) (hy : σ y = -y) :
    σ ⁅x, y⁆ = ⁅x, y⁆ := by
  rw [LieHom.map_lie, hx, hy, neg_lie, lie_neg, neg_neg]

/-! ### The card's worked numbers, exactly -/

/-- X = [[1/2, 0], [0, -1/2]], stretch along the axes. -/
abbrev X2 : Matrix (Fin 2) (Fin 2) ℝ := !![1/2, 0; 0, -1/2]
/-- Y = [[0, 1/2], [1/2, 0]], stretch along the diagonals. -/
abbrev Y2 : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1/2; 1/2, 0]
/-- E = [[0, 1], [0, 0]], the N direction of the AN group, which has no mirror. -/
abbrev E2 : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1; 0, 0]

-- Both lie in 𝔭, with lengths 1, 1 and ⟨X, Y⟩ = 0.
example : InP X2 ∧ InP Y2 := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;>
    first
    | (ext i j; fin_cases i <;> fin_cases j <;> simp)
    | norm_num [Matrix.trace_fin_two]
example : ipR X2 X2 = 1 ∧ ipR Y2 Y2 = 1 ∧ ipR X2 Y2 = 0 := by
  simp only [ipR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
-- [X, Y] = [[0, 1/2], [-1/2, 0]], skew, and [[X, Y], Y] = X, so Rm(X, Y)Y = -X.
example : ⁅X2, Y2⁆ = !![0, 1/2; -1/2, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two]
example : ⁅⁅X2, Y2⁆, Y2⁆ = X2 := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two]
-- Hyperbolic plane SL(2, ℝ)/SO(2): sec = -1; compact dual SU(2)/SO(2): sec = +1.
example : secR X2 Y2 = -1 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
example : secC (toDual X2) (toDual Y2) = 1 := by
  have hP : InP X2 ∧ InP Y2 := by
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;>
      first
      | (ext i j; fin_cases i <;> fin_cases j <;> simp)
      | norm_num [Matrix.trace_fin_two]
  have hR : secR X2 Y2 = -1 := by
    simp only [secR, ipR, rmR]
    norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
      Ring.lie_def]
  rw [sec_compact_dual_eq_neg_sec X2 Y2 hP.1 hP.2, hR]
  norm_num
-- What breaks: the AN group, H = X and E = [[0, 1], [0, 0]], has [H, E] = E and
-- [[H, E], E] = 0, so the double bracket gives 0 instead of -1.
example : ⁅X2, E2⁆ = E2 ∧ ⁅⁅X2, E2⁆, E2⁆ = 0 := by
  constructor <;>
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two]
-- SL(3, ℝ)/SO(3) has rank 2: through X = diag(1/2, -1/2, 0) the planes with
-- (E₁₂ + E₂₁)/2, (E₁₃ + E₃₁)/2 and diag(1, 1, -2) (the card's F3 times √12, the same
-- plane) have sectional curvature -1, -1/4 and 0.
example : secR (!![1/2, 0, 0; 0, -1/2, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ)
    !![0, 1/2, 0; 1/2, 0, 0; 0, 0, 0] = -1 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
example : secR (!![1/2, 0, 0; 0, -1/2, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ)
    !![0, 0, 1/2; 0, 0, 0; 1/2, 0, 0] = -1/4 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
example : secR (!![1/2, 0, 0; 0, -1/2, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ)
    !![1, 0, 0; 0, 1, 0; 0, 0, -2] = 0 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
-- House example: g = [[2, 1], [1, 1]] has trace 3 and determinant 1, and conjugating by the
-- mirror at i, s_i = [[0, -1], [1, 0]], gives (gᵀ)⁻¹: s_i g s_i⁻¹ times gᵀ is the identity.
example : Matrix.trace (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 3 ∧
    Matrix.det (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  simp [Matrix.trace_fin_two, Matrix.det_fin_two_of]
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![2, 1; 1, 1] * !![0, 1; -1, 0] *
    (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- dim 𝔭 = dim SL(n, ℝ) - dim SO(n) = n(n + 1)/2 - 1: 2, 5, 9, 14 for n = 2, 3, 4, 5.
example : ∀ n ∈ [2, 3, 4, 5], (n * n - 1) - n * (n - 1) / 2 = n * (n + 1) / 2 - 1 := by
  decide
example : [2, 3, 4, 5].map (fun n => n * (n + 1) / 2 - 1) = [2, 5, 9, 14] := by
  decide

end

#print axioms sec_compact_dual_eq_neg_sec
#print axioms sec_eq_neg_frobenius_and_nonpos
#print axioms lie_mem_fixed_of_negated
