-- The Lie algebra of an algebraic group: over the dual numbers, where ε² = 0, the matrix I + εX has determinant 1 + ε tr X, so the Lie algebra of SL_n is the trace-zero matrices, the Lie algebra of O_n is the skew matrices, and the group commutator of two first-order steps is I + εη(XY − YX).
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Lie.Classical
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Tactic.Abel

open Matrix DualNumber TrivSqZeroExt

/-- Helper: if `e * e = 0` then `(1 + eM)ᵀ (1 + eM) = 1 + e (Mᵀ + M)`. -/
theorem transpose_mul_self_of_sq_zero {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (e : R) (he : e * e = 0) (M : Matrix n n R) :
    (1 + e • M)ᵀ * (1 + e • M) = 1 + e • (Mᵀ + M) := by
  rw [transpose_add, transpose_one, transpose_smul, add_mul, mul_add, mul_add, one_mul, mul_one,
    one_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, he, zero_smul, add_zero, smul_add]
  abel

/-- Helper: the group commutator of `1 + eX` and `1 + ηY` when `e² = η² = 0`. -/
theorem commutator_of_sq_zero {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (e η : R) (he : e * e = 0) (hη : η * η = 0) (X Y : Matrix n n R) :
    (1 + e • X) * (1 - e • X) = 1 ∧
      (1 + e • X) * (1 + η • Y) * (1 - e • X) * (1 - η • Y) =
        1 + (e * η) • (X * Y - Y * X) := by
  have he' : ∀ x, e * (e * x) = 0 := fun x => by rw [← mul_assoc, he, zero_mul]
  constructor
  · simp only [add_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
      he, zero_smul]
    abel
  · simp only [add_mul, mul_add, sub_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul,
      Matrix.mul_smul, smul_smul, smul_sub, mul_assoc, mul_comm, mul_left_comm, he, hη, he',
      zero_smul, mul_zero, zero_mul]
    abel

/-- Helper: `ε • M = 0` over `k[ε]` exactly when `M = 0`. -/
theorem dual_smul_map_eq_zero_iff {k : Type*} [Field k] {n : Type*}
    (M : Matrix n n k) : (ε : k[ε]) • M.map (algebraMap k k[ε]) = 0 ↔ M = 0 := by
  constructor
  · intro h
    ext i j
    have := congrArg (fun A => (A i j).snd) h
    simpa [algebraMap_eq_inl] using this
  · rintro rfl
    simp

#print axioms transpose_mul_self_of_sq_zero
#print axioms commutator_of_sq_zero
#print axioms dual_smul_map_eq_zero_iff

/-- **The Lie algebra of `SL_n` is the trace-zero matrices.** Let `k` be a field and `X` an
`n × n` matrix over `k`. Over the dual numbers `k[ε]` (with `ε² = 0`), the determinant of
`I + εX` is `1 + ε · tr X`. So `I + εX` lies in `SL_n(k[ε])` (that is, `X` lies in
`Lie(SL_n) = ker(SL_n(k[ε]) → SL_n(k))`) exactly when `tr X = 0`, i.e. when `X` is in
Mathlib's `𝔰𝔩_n(k)`, the Lie subalgebra of trace-zero matrices with bracket `XY − YX`. -/
theorem lie_algebra_of_special_linear_group_is_trace_zero
    {k : Type*} [Field k] {n : Type*} [Fintype n] [DecidableEq n] (X : Matrix n n k) :
    (1 + (ε : k[ε]) • X.map (algebraMap k k[ε])).det = 1 + ε * algebraMap k k[ε] X.trace ∧
      ((1 + (ε : k[ε]) • X.map (algebraMap k k[ε])).det = 1 ↔
        X ∈ LieAlgebra.SpecialLinear.sl n k) := by
  have h : (1 + (ε : k[ε]) • X.map (algebraMap k k[ε])).det =
      1 + ε * algebraMap k k[ε] X.trace := by
    rw [det_one_add_smul, pow_two, eps_mul_eps, mul_zero, add_zero, mul_comm,
      ← AddMonoidHom.map_trace]
  refine ⟨h, ?_⟩
  rw [h, add_eq_left]
  change _ ↔ X.trace = 0
  constructor
  · intro h0
    have := congrArg TrivSqZeroExt.snd h0
    simpa [algebraMap_eq_inl] using this
  · intro h0
    simp [h0]

/-- **The Lie algebra of `O_n` is the skew matrices.** Let `k` be a field and `X` an `n × n`
matrix over `k`. The matrix `I + εX` over the dual numbers `k[ε]` satisfies the orthogonal
group's equations `gᵀ g = I` exactly when `Xᵀ = -X`, i.e. when `X` is in Mathlib's `𝔰𝔬_n(k)`.
(In characteristic 2 the condition `Xᵀ = -X` says that `X` is symmetric, as the card warns.) -/
theorem lie_algebra_of_orthogonal_group_is_skew
    {k : Type*} [Field k] {n : Type*} [Fintype n] [DecidableEq n] (X : Matrix n n k) :
    (1 + (ε : k[ε]) • X.map (algebraMap k k[ε]))ᵀ * (1 + (ε : k[ε]) • X.map (algebraMap k k[ε])) = 1 ↔
      X ∈ LieAlgebra.Orthogonal.so n k := by
  rw [LieAlgebra.Orthogonal.mem_so, transpose_mul_self_of_sq_zero _ eps_mul_eps, add_eq_left,
    ← transpose_map, ← Matrix.map_add _ (map_add _), dual_smul_map_eq_zero_iff,
    add_eq_zero_iff_eq_neg]

/-- **The bracket is the group commutator of two first-order steps.** Let `k` be a field and
work over `k[ε, η] = (k[ε])[η]`, with `ε² = η² = 0` but `εη ≠ 0`. For `n × n` matrices `X`, `Y`
over `k`, the step `I + εX` has inverse `I − εX`, and the commutator
`(I + εX)(I + ηY)(I − εX)(I − ηY)` equals `I + εη (XY − YX)`. -/
theorem group_commutator_of_steps_is_bracket
    {k : Type*} [Field k] {n : Type*} [Fintype n] [DecidableEq n] (X Y : Matrix n n k) :
    let e : k[ε][ε] := inl ε
    let η : k[ε][ε] := ε
    let X' := X.map (algebraMap k k[ε][ε])
    let Y' := Y.map (algebraMap k k[ε][ε])
    (1 + e • X') * (1 - e • X') = 1 ∧
      (1 + e • X') * (1 + η • Y') * (1 - e • X') * (1 - η • Y') =
        1 + (e * η) • (X' * Y' - Y' * X') := by
  intro e η X' Y'
  have he : e * e = 0 := by
    change (inl ε : k[ε][ε]) * inl ε = 0
    ext <;> simp
  exact commutator_of_sq_zero e η he eps_mul_eps X' Y'

-- A 1/100 step along X = [[1, 2], [3, -1]] (trace 0) changes the determinant to 9993/10000.
example : !![(1 : ℚ) + 1 / 100, 2 / 100; 3 / 100, 1 - 1 / 100].det = 9993 / 10000 := by
  norm_num [Matrix.det_fin_two_of]

-- The same step along W = [[1, 2], [3, 0]] (trace 1) gives 5047/5000.
example : !![(1 : ℚ) + 1 / 100, 2 / 100; 3 / 100, 1].det = 5047 / 5000 := by
  norm_num [Matrix.det_fin_two_of]

-- X has trace 0 and W has trace 1.
example : (!![1, 2; 3, -1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 0 ∧
    (!![1, 2; 3, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace = 1 := by
  norm_num [Matrix.trace_fin_two]

-- [h, e] = 2e, [h, f] = -2f and [e, f] = h for h = diag(1, -1), e = [[0, 1], [0, 0]], f = [[0, 0], [1, 0]].
example : (!![1, 0; 0, -1] * !![0, 1; 0, 0] - !![0, 1; 0, 0] * !![1, 0; 0, -1] :
      Matrix (Fin 2) (Fin 2) ℤ) = 2 • !![0, 1; 0, 0] ∧
    (!![1, 0; 0, -1] * !![0, 0; 1, 0] - !![0, 0; 1, 0] * !![1, 0; 0, -1] :
      Matrix (Fin 2) (Fin 2) ℤ) = -2 • !![0, 0; 1, 0] ∧
    (!![0, 1; 0, 0] * !![0, 0; 1, 0] - !![0, 0; 1, 0] * !![0, 1; 0, 0] :
      Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 0, -1] := by
  decide

-- Over F_3 there are 27 = 3^3 trace-zero 2 × 2 matrices: sl_2 has dimension 3.
example : (Finset.univ.filter
    (fun X : Matrix (Fin 2) (Fin 2) (ZMod 3) => X 0 0 + X 1 1 = 0)).card = 27 := by
  decide

-- SL_2(F_3) has 24 points.
example : (Finset.univ.filter
    (fun X : Matrix (Fin 2) (Fin 2) (ZMod 3) => X 0 0 * X 1 1 - X 0 1 * X 1 0 = 1)).card = 24 := by
  decide

-- Over F_2 the equation Xᵀ = -X has 8 solutions among 2 × 2 matrices, not the 2 multiples of J.
example : (Finset.univ.filter
    (fun X : Matrix (Fin 2) (Fin 2) (ZMod 2) => Xᵀ = -X)).card = 8 := by
  decide

-- mu_2 over F_2: x^2 = 1 has one point, yet 1 + bε solves it for both b, a tangent line.
example : (Finset.univ.filter (fun x : ZMod 2 => x ^ 2 = 1)).card = 1 ∧
    ∀ b : ZMod 2, ((1 : (ZMod 2)[ε]) + inl b * ε) ^ 2 = 1 := by
  refine ⟨by decide, fun b => ?_⟩
  ext
  · simp [sq]
  · simp [sq]
    fin_cases b <;> decide

#print axioms lie_algebra_of_special_linear_group_is_trace_zero
#print axioms lie_algebra_of_orthogonal_group_is_skew
#print axioms group_commutator_of_steps_is_bracket
