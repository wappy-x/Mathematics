-- Tilting in outline: on dimension vectors the APR tilt at a sink k of a quiver is the reflection s_k, which carries the Euler form of the quiver to the Euler form of the quiver with the arrows at k turned round and keeps the Coxeter polynomial, as Happel's derived equivalence must.
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

open Matrix Polynomial

/-! A quiver on a finite vertex set `V` is recorded by its arrow-count matrix: `Q i j` is the
number of arrows `i → j`. Dimension vectors, and their differences, are maps `V → ℤ`. -/

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- The Euler form of a quiver: `⟨x, y⟩_Q = ∑ᵢ xᵢ yᵢ − ∑_{a : i → j} xᵢ yⱼ`. -/
def eulerForm (Q : Matrix V V ℕ) (x y : V → ℤ) : ℤ :=
  ∑ i, x i * y i - ∑ i, ∑ j, (Q i j : ℤ) * x i * y j

/-- Vertex `k` is a sink: no arrow leaves `k`. -/
abbrev IsSink (Q : Matrix V V ℕ) (k : V) : Prop := ∀ j, Q k j = 0

/-- The quiver with every arrow at `k` turned round: each arrow `i → k` becomes `k → i`. -/
def reverseAt (Q : Matrix V V ℕ) (k : V) : Matrix V V ℕ :=
  fun i j => if j = k then 0 else if i = k then Q j k else Q i j

/-- The reflection `s_k` on dimension vectors:
`s_k(d)_k = ∑_{i → k} dᵢ − d_k`, and `s_k(d)_j = d_j` for `j ≠ k`. -/
def reflect (Q : Matrix V V ℕ) (k : V) (d : V → ℤ) : V → ℤ :=
  Function.update d k (∑ i, (Q i k : ℤ) * d i - d k)

/-- The matrix of the Euler form, `E = I − Q`, so that `⟨x, y⟩_Q = xᵀ E y`. -/
def eulerMatrix (Q : Matrix V V ℕ) : Matrix V V ℤ := 1 - Q.map (fun n : ℕ => (n : ℤ))

/-- The Coxeter matrix `Φ = −C Eᵀ`, with `C = E⁻¹` (the path-count matrix of an acyclic quiver). -/
noncomputable def coxeterMatrix (Q : Matrix V V ℕ) : Matrix V V ℤ :=
  -((eulerMatrix Q)⁻¹ * (eulerMatrix Q)ᵀ)

/-- The Coxeter polynomial: the characteristic polynomial of `Φ`. -/
noncomputable def coxeterPoly (Q : Matrix V V ℕ) : ℤ[X] := (coxeterMatrix Q).charpoly

lemma sk_reflect_eq (Q : Matrix V V ℕ) (k : V) (d : V → ℤ) :
    reflect Q k d = fun i => d i + if i = k then (∑ j, (Q j k : ℤ) * d j - 2 * d k) else 0 := by
  funext i
  by_cases h : i = k
  · subst h; simp [_root_.reflect]; ring
  · simp [_root_.reflect, h]

omit [Fintype V] in
lemma reverseAt_cast (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) (i j : V) :
    ((reverseAt Q k i j : ℕ) : ℤ) = (Q i j : ℤ) + (if i = k then (Q j k : ℤ) else 0)
      - (if j = k then (Q i k : ℤ) else 0) := by
  by_cases hj : j = k
  · subst hj
    by_cases hi : i = j
    · subst hi; simp [reverseAt, hk i]
    · simp [reverseAt, hi]
  · by_cases hi : i = k
    · subst hi; simp [reverseAt, hj, hk j]
    · simp [reverseAt, hj, hi]


/-- The matrix of the reflection `s_k`. -/
def reflMat (Q : Matrix V V ℕ) (k : V) : Matrix V V ℤ :=
  fun i j => if i = k then (Q j k : ℤ) - (if j = k then 1 else 0) else (1 : Matrix V V ℤ) i j

lemma reflMat_mulVec (Q : Matrix V V ℕ) (k : V) (d : V → ℤ) :
    reflMat Q k *ᵥ d = _root_.reflect Q k d := by
  funext i
  by_cases h : i = k
  · subst h
    simp [reflMat, mulVec, dotProduct, _root_.reflect, sub_mul, Finset.sum_sub_distrib]
  · simp [reflMat, mulVec, dotProduct, _root_.reflect, h, Matrix.one_apply]

lemma sk_reflect_reflect (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) (d : V → ℤ) :
    _root_.reflect Q k (_root_.reflect Q k d) = d := by
  have hkk : (Q k k : ℤ) = 0 := by simp [hk k]
  rw [sk_reflect_eq Q k (_root_.reflect Q k d), sk_reflect_eq Q k d]
  funext i
  by_cases h : i = k
  · subst h
    simp only [ite_true, mul_add, mul_ite, mul_zero, Finset.sum_add_distrib, Finset.sum_ite_eq',
      Finset.mem_univ, hkk, zero_mul]
    ring
  · simp [h]

lemma reflMat_mul_self (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) :
    reflMat Q k * reflMat Q k = 1 := by
  rw [Matrix.ext_iff_mulVec]
  intro v
  rw [← Matrix.mulVec_mulVec, reflMat_mulVec, reflMat_mulVec, sk_reflect_reflect Q k hk,
    Matrix.one_mulVec]

lemma eulerForm_eq (Q : Matrix V V ℕ) (x y : V → ℤ) :
    eulerForm Q x y = x ⬝ᵥ (eulerMatrix Q *ᵥ y) := by
  simp only [eulerForm, eulerMatrix, Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub]
  congr 1
  simp only [dotProduct, mulVec, Matrix.map_apply, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

lemma matrix_entry_eq (A : Matrix V V ℤ) (i j : V) :
    A i j = Pi.single i 1 ⬝ᵥ (A *ᵥ Pi.single j 1) := by
  simp


lemma coxeterPoly_of (Q : Matrix V V ℕ) (B P : Matrix V V ℤ) (hB : B * eulerMatrix Q = 1)
    (hP : -(B * (eulerMatrix Q)ᵀ) = P) : coxeterPoly Q = P.charpoly := by
  rw [coxeterPoly, coxeterMatrix, Matrix.inv_eq_left_inv hB, hP]

lemma charpoly_three (M : Matrix (Fin 3) (Fin 3) ℤ) :
    M.charpoly = (X - C (M 0 0)) * (X - C (M 1 1)) * (X - C (M 2 2))
      - (X - C (M 0 0)) * C (M 1 2) * C (M 2 1)
      - C (M 0 1) * C (M 1 0) * (X - C (M 2 2))
      - C (M 0 1) * C (M 1 2) * C (M 2 0)
      - C (M 0 2) * C (M 1 0) * C (M 2 1)
      - C (M 0 2) * (X - C (M 1 1)) * C (M 2 0) := by
  rw [Matrix.charpoly, Matrix.det_fin_three]
  simp
  ring


/-- The card's APR tilt read on dimension vectors (Steps 5 and 6): at a sink `k` of a quiver
`Q`, the map `[M] ↦ [Hom(T, M)] − [Ext¹(T, M)]` is the reflection `s_k`, and it carries the
Euler form of `Q` exactly onto the Euler form of the quiver with the arrows at `k` turned
round: `⟨s_k x, s_k y⟩_{Q'} = ⟨x, y⟩_Q` for all integer vectors `x`, `y`. This is the number
Happel's derived equivalence between the two path algebras must keep. -/
theorem euler_form_reflect_at_sink (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k)
    (x y : V → ℤ) :
    eulerForm (reverseAt Q k) (reflect Q k x) (reflect Q k y) = eulerForm Q x y := by
  have hkk : (Q k k : ℤ) = 0 := by simp [hk k]
  have hkj : ∀ j, (Q k j : ℤ) = 0 := fun j => by simp [hk j]
  simp only [eulerForm, sk_reflect_eq, reverseAt_cast Q k hk]
  simp only [add_mul, mul_add, sub_mul, mul_sub, ite_mul, mul_ite, zero_mul, mul_zero,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, hkk]
  simp only [↓reduceIte, Finset.sum_ite_irrel, Finset.sum_const_zero, Finset.sum_ite_eq',
    Finset.mem_univ, hkk, hkj, ite_self, zero_mul, add_zero, sub_zero]
  simp only [sub_self, ite_self, zero_add, add_zero, Finset.sum_const_zero]
  have e1 : ∑ i, (Q i k : ℤ) * x k * y i = x k * ∑ j, (Q j k : ℤ) * y j := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have e2 : ∀ c : ℤ, ∑ i, ((Q i k : ℤ) * c) * y i = c * ∑ j, (Q j k : ℤ) * y j := fun c => by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  have e4 : ∑ i, y k * (Q i k : ℤ) * x i = (∑ i, (Q i k : ℤ) * x i) * y k := by
    rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by ring
  simp only [Finset.sum_sub_distrib, e1, e2]
  ring_nf
  rw [e4]
  ring

/-- Step 7 of the card: the Coxeter polynomial, a derived invariant, does not change when the
arrows at a sink are turned round; so reflecting at sinks, which reaches every orientation of a
tree, never changes it. -/
theorem coxeter_poly_reverse_at_sink (Q : Matrix V V ℕ) (k : V) (hk : IsSink Q k) :
    coxeterPoly (reverseAt Q k) = coxeterPoly Q := by
  have hconj : (reflMat Q k)ᵀ * eulerMatrix (reverseAt Q k) * reflMat Q k = eulerMatrix Q := by
    ext i j
    rw [matrix_entry_eq ((reflMat Q k)ᵀ * eulerMatrix (reverseAt Q k) * reflMat Q k) i j,
      matrix_entry_eq (eulerMatrix Q) i j, ← Matrix.mulVec_mulVec,
      ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose,
      ← eulerForm_eq, ← eulerForm_eq, reflMat_mulVec, reflMat_mulVec,
      euler_form_reflect_at_sink Q k hk]
  set S := reflMat Q k with hS
  have hSS : S * S = 1 := reflMat_mul_self Q k hk
  have hSinv : S⁻¹ = S := Matrix.inv_eq_left_inv hSS
  have hStS : Sᵀ * Sᵀ = 1 := by rw [← Matrix.transpose_mul, hSS, Matrix.transpose_one]
  have hStinv : (Sᵀ)⁻¹ = Sᵀ := Matrix.inv_eq_left_inv hStS
  unfold coxeterPoly coxeterMatrix
  rw [← hconj]
  set E := eulerMatrix (reverseAt Q k)
  rw [Matrix.mul_inv_rev, Matrix.mul_inv_rev, hSinv, hStinv, Matrix.transpose_mul,
    Matrix.transpose_mul, Matrix.transpose_transpose]
  have : S * (E⁻¹ * Sᵀ) * (Sᵀ * (Eᵀ * S)) = S * (E⁻¹ * Eᵀ * S) := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc Sᵀ Sᵀ, hStS, Matrix.one_mul]
  rw [this, ← Matrix.mul_neg S, Matrix.charpoly_mul_comm S, Matrix.neg_mul, Matrix.mul_assoc,
    hSS, Matrix.mul_one]

/-! The card's quivers. Vertex `0` is the card's vertex 1, and so on. -/

/-- `1 → 2`. -/
def quiverA2 : Matrix (Fin 2) (Fin 2) ℕ := !![0, 1; 0, 0]
/-- `1 → 2 → 3`, the house example. -/
def quiverA3 : Matrix (Fin 3) (Fin 3) ℕ := !![0, 1, 0; 0, 0, 1; 0, 0, 0]
/-- `1 ← 2 → 3`. -/
def quiverA3Source : Matrix (Fin 3) (Fin 3) ℕ := !![0, 0, 0; 1, 0, 1; 0, 0, 0]

-- Vertex 2 is a sink of 1 → 2, and turning its arrow round gives 2 → 1.
example : IsSink quiverA2 1 := by decide
example : reverseAt quiverA2 1 = !![0, 0; 1, 0] := by decide
-- The Euler forms: ⟨x, y⟩_A = x₁y₁ + x₂y₂ − x₁y₂ and ⟨x, y⟩_B = x₁y₁ + x₂y₂ − x₂y₁.
example (x y : Fin 2 → ℤ) :
    eulerForm quiverA2 x y = x 0 * y 0 + x 1 * y 1 - x 0 * y 1 := by
  simp [eulerForm, Fin.sum_univ_two, quiverA2]
example (x y : Fin 2 → ℤ) :
    eulerForm (reverseAt quiverA2 1) x y = x 0 * y 0 + x 1 * y 1 - x 1 * y 0 := by
  simp [eulerForm, Fin.sum_univ_two, quiverA2, reverseAt]
-- ⟨S₁, S₂⟩ = −1: the one gluing Ext¹(S₁, S₂) of "what breaks".
example : eulerForm quiverA2 ![1, 0] ![0, 1] = -1 := by decide
-- The reflection s₂ on A's three indecomposables: 10 ↦ 11, 01 ↦ 0(−1), 11 ↦ 10.
example : reflect quiverA2 1 ![1, 0] = ![1, 1] := by decide
example : reflect quiverA2 1 ![0, 1] = ![0, -1] := by decide
example : reflect quiverA2 1 ![1, 1] = ![1, 0] := by decide
-- The house example: vertex 3 is a sink of 1 → 2 → 3, and the tilt gives 1 → 2 ← 3.
example : IsSink quiverA3 2 := by decide
example : reverseAt quiverA3 2 = !![0, 1, 0; 0, 0, 0; 0, 1, 0] := by decide
-- The table of Step 6: s₃ on the six indecomposables of 1 → 2 → 3.
example : reflect quiverA3 2 ![1, 0, 0] = ![1, 0, 0] := by decide
example : reflect quiverA3 2 ![0, 1, 0] = ![0, 1, 1] := by decide
example : reflect quiverA3 2 ![0, 0, 1] = ![0, 0, -1] := by decide
example : reflect quiverA3 2 ![1, 1, 0] = ![1, 1, 1] := by decide
example : reflect quiverA3 2 ![0, 1, 1] = ![0, 1, 0] := by decide
example : reflect quiverA3 2 ![1, 1, 1] = ![1, 1, 0] := by decide
-- Coxeter polynomials: x² + x + 1 for both orientations of A₂, (x + 1)² for Q × Q,
-- and x³ + x² + x + 1 for all three orientations of A₃.
example : coxeterPoly quiverA2 = X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 1; 0, 1] !![0, -1; 1, -1] (by decide) (by decide),
    Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
example : coxeterPoly (reverseAt quiverA2 1) = X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 0; 1, 1] !![-1, 1; -1, 0] (by decide) (by decide),
    Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
example : coxeterPoly (0 : Matrix (Fin 2) (Fin 2) ℕ) = X ^ 2 + 2 * X + 1 := by
  rw [coxeterPoly_of _ !![1, 0; 0, 1] !![-1, 0; 0, -1] (by decide) (by decide),
    Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
example : coxeterPoly quiverA3 = X ^ 3 + X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 1, 1; 0, 1, 1; 0, 0, 1] !![0, 0, -1; 1, 0, -1; 0, 1, -1]
    (by decide) (by decide), charpoly_three]
  simp
  ring
example : coxeterPoly (reverseAt quiverA3 2) = X ^ 3 + X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 1, 0; 0, 1, 0; 0, 1, 1] !![0, -1, 1; 1, -1, 1; 1, -1, 0]
    (by decide) (by decide), charpoly_three]
  simp
  ring
example : coxeterPoly quiverA3Source = X ^ 3 + X ^ 2 + X + 1 := by
  rw [coxeterPoly_of _ !![1, 0, 0; 1, 1, 1; 0, 0, 1] !![-1, 1, 0; -1, 1, -1; 0, 1, -1]
    (by decide) (by decide), charpoly_three]
  simp
  ring

#print axioms sk_reflect_eq
#print axioms reverseAt_cast
#print axioms reflMat_mulVec
#print axioms sk_reflect_reflect
#print axioms reflMat_mul_self
#print axioms eulerForm_eq
#print axioms matrix_entry_eq
#print axioms coxeterPoly_of
#print axioms charpoly_three
#print axioms euler_form_reflect_at_sink
#print axioms coxeter_poly_reverse_at_sink
