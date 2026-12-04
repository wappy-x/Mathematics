-- Jordan algebras: the product (xy + yx)/2 on any associative algebra in which 2 can be halved is commutative, keeps powers and obeys the Jordan identity, and so does the spin factor ℝ ⊕ ℝ^k with its quadratic equation; the 2-by-2 worked numbers are checked exactly.
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.CharP.Invertible
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel

/-- The Jordan product x ∘ y = (xy + yx)/2 in an associative algebra A over a commutative ring K
in which 2 is invertible (so that halving is allowed). Mathlib's `SymAlg` carries the same product. -/
def jordanMul (K : Type*) {A : Type*} [CommRing K] [Invertible (2 : K)] [Ring A] [Algebra K A]
    (x y : A) : A :=
  (⅟2 : K) • (x * y + y * x)

/-- Every associative algebra in which division by 2 is allowed becomes a Jordan algebra under
x ∘ y = (xy + yx)/2: the product forgets order (x ∘ y = y ∘ x), x ∘ x is the ordinary square,
and the Jordan identity (x ∘ y) ∘ (x ∘ x) = x ∘ (y ∘ (x ∘ x)) holds for all x and y. -/
theorem symmetrized_product_is_jordan (K A : Type*) [CommRing K] [Invertible (2 : K)] [Ring A]
    [Algebra K A] (x y : A) :
    jordanMul K x y = jordanMul K y x ∧
      jordanMul K x x = x * x ∧
      jordanMul K (jordanMul K x y) (jordanMul K x x) =
        jordanMul K x (jordanMul K y (jordanMul K x x)) := by
  have hsq : jordanMul K x x = x * x := by
    unfold jordanMul
    rw [← two_smul K (x * x), smul_smul, invOf_mul_self, one_smul]
  refine ⟨by unfold jordanMul; rw [add_comm], hsq, ?_⟩
  rw [hsq]
  simp only [jordanMul, mul_add, add_mul, smul_add, mul_smul_comm, smul_mul_assoc, mul_assoc]
  abel

/-- Powers keep their meaning in a special Jordan algebra: the Jordan product of two powers of x
is the ordinary power with the exponents added, x^m ∘ x^n = x^(m + n), however the factors were
grouped. -/
theorem symmetrized_product_powers_add (K A : Type*) [CommRing K] [Invertible (2 : K)] [Ring A]
    [Algebra K A] (x : A) (m n : ℕ) :
    jordanMul K (x ^ m) (x ^ n) = x ^ (m + n) := by
  unfold jordanMul
  rw [← pow_add, ← pow_add, add_comm n m, ← two_smul K (x ^ (m + n)), smul_smul,
    invOf_mul_self, one_smul]

/-- The spin factor ℝ ⊕ ℝ^k: pairs (a, v) of a real number and a vector with k entries, with
product (a, v) ∘ (b, w) = (ab + v · w, a w + b v). -/
def spinMul (k : ℕ) (x y : ℝ × (Fin k → ℝ)) : ℝ × (Fin k → ℝ) :=
  (x.1 * y.1 + x.2 ⬝ᵥ y.2, x.1 • y.2 + y.1 • x.2)

/-- Every spin factor ℝ ⊕ ℝ^k is a Jordan algebra: its product is commutative, every element
(a, v) obeys the quadratic equation (a, v) ∘ (a, v) = 2a (a, v) − (a² − |v|²) 1, where 1 = (1, 0),
and the Jordan identity (x ∘ y) ∘ (x ∘ x) = x ∘ (y ∘ (x ∘ x)) holds for all x and y. -/
theorem spin_factor_is_jordan (k : ℕ) (x y : ℝ × (Fin k → ℝ)) :
    spinMul k x y = spinMul k y x ∧
      spinMul k x x = (2 * x.1) • x - (x.1 ^ 2 - x.2 ⬝ᵥ x.2) • ((1 : ℝ), (0 : Fin k → ℝ)) ∧
      spinMul k (spinMul k x y) (spinMul k x x) = spinMul k x (spinMul k y (spinMul k x x)) := by
  obtain ⟨a, v⟩ := x
  obtain ⟨b, w⟩ := y
  have hc : w ⬝ᵥ v = v ⬝ᵥ w := dotProduct_comm w v
  refine ⟨?_, ?_, ?_⟩
  · simp only [spinMul, Prod.mk.injEq]
    exact ⟨by rw [hc]; ring, add_comm _ _⟩
  · simp only [spinMul, Prod.smul_mk, Prod.mk_sub_mk, smul_zero, sub_zero, smul_eq_mul,
      Prod.mk.injEq]
    refine ⟨by ring, ?_⟩
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  · simp only [spinMul, Prod.mk.injEq, dotProduct_add, add_dotProduct, dotProduct_smul,
      smul_dotProduct, smul_eq_mul]
    refine ⟨?_, ?_⟩
    · rw [hc]; ring
    · ext i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      rw [hc]
      ring

/-! Worked numbers from the card: x = [[1, 2], [2, 3]], y = [[0, 1], [1, 0]], z = [[1, 0], [0, 0]],
s = [[0, 1], [-1, 0]], as rational matrices. -/

-- xy = [[2, 1], [3, 2]] and yx = [[2, 3], [1, 2]]: the order matters, and xy is not symmetric.
example : !![(1 : ℚ), 2; 2, 3] * !![0, 1; 1, 0] = !![2, 1; 3, 2] ∧
    !![(0 : ℚ), 1; 1, 0] * !![1, 2; 2, 3] = !![2, 3; 1, 2] := by
  simp

-- x ∘ y = [[2, 2], [2, 2]] and x ∘ x = x² = [[5, 8], [8, 13]].
example : jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0] = !![2, 2; 2, 2] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![1, 2; 2, 3] = !![5, 8; 8, 13] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- Both sides of the Jordan identity are [[26, 34], [34, 42]].
example : jordanMul ℚ (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0])
      (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![1, 2; 2, 3]) = !![26, 34; 34, 42] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3]
      (jordanMul ℚ !![0, 1; 1, 0] (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![1, 2; 2, 3])) =
      !![26, 34; 34, 42] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- Grouping fails: (x ∘ y) ∘ z = [[2, 1], [1, 0]] but x ∘ (y ∘ z) = [[1, 1], [1, 1]].
example : jordanMul ℚ (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0]) !![1, 0; 0, 0] =
      !![2, 1; 1, 0] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3] (jordanMul ℚ !![0, 1; 1, 0] !![1, 0; 0, 0]) =
      !![1, 1; 1, 1] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- The flexible law: (x ∘ y) ∘ x = x ∘ (y ∘ x) = [[6, 8], [8, 10]].
example : jordanMul ℚ (jordanMul ℚ !![(1 : ℚ), 2; 2, 3] !![0, 1; 1, 0]) !![1, 2; 2, 3] =
      !![6, 8; 8, 10] ∧
    jordanMul ℚ !![(1 : ℚ), 2; 2, 3] (jordanMul ℚ !![0, 1; 1, 0] !![1, 2; 2, 3]) =
      !![6, 8; 8, 10] := by
  simp [jordanMul, Matrix.smul_of]
  norm_num

-- The commutator xy − yx = [[0, −2], [2, 0]].
example : !![(1 : ℚ), 2; 2, 3] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![1, 2; 2, 3] =
    !![0, -2; 2, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> norm_num

-- Not formally real: s ∘ s + 1 ∘ 1 = 0 with s ≠ 0, for all 2-by-2 matrices.
example : jordanMul ℚ !![(0 : ℚ), 1; -1, 0] !![0, 1; -1, 0] +
      jordanMul ℚ (1 : Matrix (Fin 2) (Fin 2) ℚ) 1 = 0 ∧
    !![(0 : ℚ), 1; -1, 0] ≠ 0 := by
  refine ⟨?_, fun h => by simpa using congrFun (congrFun h 0) 1⟩
  ext i j; fin_cases i <;> fin_cases j <;> simp [jordanMul, Matrix.one_fin_two] <;> norm_num

-- Spin factor road: (2, (−1, 2)) ∘ (0, (0, 1)) = (2, (0, 2)).
example : spinMul 2 (2, ![-1, 2]) (0, ![0, 1]) = (2, ![0, 2]) := by
  simp [spinMul, dotProduct, Fin.sum_univ_two]

-- In ℝ ⊕ ℝ^5, u = (−2, (0, 3, −3, 0, 2)) gives u ∘ u − 2a u = 18 · 1.
example : spinMul 5 (-2, ![0, 3, -3, 0, 2]) (-2, ![0, 3, -3, 0, 2]) -
      (2 * (-2 : ℝ)) • ((-2 : ℝ), ![0, 3, -3, 0, 2]) = ((18 : ℝ), (0 : Fin 5 → ℝ)) := by
  simp [spinMul, dotProduct, Fin.sum_univ_succ]
  norm_num

-- Hermitian 3-by-3 counts 3 + 3d for d = 1, 2, 4, 8, and the wrong counts 72 and 51.
example : [1, 2, 4, 8].map (fun d => 3 + 3 * d) = [6, 9, 15, 27] ∧
    9 * 8 = 72 ∧ 3 + 6 * 8 = 51 := by
  decide

#print axioms symmetrized_product_is_jordan
#print axioms symmetrized_product_powers_add
#print axioms spin_factor_is_jordan
