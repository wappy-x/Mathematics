-- Rings with a polynomial identity: the 2 by 2 matrices over any commutative ring satisfy the standard polynomial s_4 and the Wagner-Hall law, and no multilinear law of degree below 2n holds for n by n matrices.
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.Basis
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic

open Matrix

/-- The standard polynomial `s_k` evaluated at `a_1, ..., a_k` in a ring `A`: the signed sum,
over all orderings `σ` of the `k` inputs, of the product `a_{σ(1)} a_{σ(2)} ... a_{σ(k)}`. -/
def standardPoly {A : Type*} [Ring A] (k : ℕ) (a : Fin k → A) : A :=
  ∑ σ : Equiv.Perm (Fin k), ((Equiv.Perm.sign σ : ℤˣ) : ℤ) • (List.ofFn fun i => a (σ i)).prod

/-- Base case of the cofactor-style recursion for the standard polynomial. -/
theorem standardPoly_zero {A : Type*} [Ring A] (a : Fin 0 → A) : standardPoly 0 a = 1 := by
  simp [standardPoly]

/-- Expansion of `s_(k+1)` along the first slot: choose which input goes first. -/
theorem standardPoly_succ {A : Type*} [Ring A] (k : ℕ) (a : Fin (k + 1) → A) :
    standardPoly (k + 1) a = ∑ p : Fin (k + 1),
      ((if p = 0 then 1 else -1 : ℤ)) •
        (a p * standardPoly k (fun j => a (Equiv.swap 0 p j.succ))) := by
  unfold standardPoly
  rw [← Equiv.sum_comp Equiv.Perm.decomposeFin.symm, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Finset.mul_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [Equiv.Perm.decomposeFin.symm_sign, List.ofFn_succ, List.prod_cons]
  simp only [Equiv.Perm.decomposeFin_symm_apply_zero, Equiv.Perm.decomposeFin_symm_apply_succ]
  rw [mul_smul_comm, smul_smul]
  congr 1
  split_ifs <;> simp

/-- A product of matrix units `e_(r_i, c_i)` taken in order is `e_(r_first, c_last)` when the
units chain (`c_i = r_(i+1)` for each `i`), and `0` otherwise. -/
theorem prod_ofFn_single {n : ℕ} {R : Type*} [CommRing R] {ι : Type*} (r c : ι → Fin n) :
    ∀ (k : ℕ) (f : Fin (k + 1) → ι),
    (List.ofFn fun i => (single (r (f i)) (c (f i)) (1 : R))).prod =
      if (∀ i : Fin k, c (f i.castSucc) = r (f i.succ)) then
        single (r (f 0)) (c (f (Fin.last k))) 1 else 0
  | 0, f => by simp
  | k + 1, f => by
    rw [List.ofFn_succ, List.prod_cons, prod_ofFn_single r c k (fun i => f i.succ)]
    simp only [Fin.forall_fin_succ, Fin.castSucc_zero, Fin.succ_zero_eq_one, Fin.succ_last,
      Fin.succ_castSucc]
    by_cases h0 : c (f 0) = r (f 1)
    · by_cases h : ∀ i : Fin k, c (f i.succ.castSucc) = r (f i.succ.succ)
      · simp only [h, h0, implies_true, and_self, ↓reduceIte, single_mul_single_same, mul_one]
      · simp only [h, and_false, ↓reduceIte, mul_zero]
    · simp only [h0, false_and, ↓reduceIte]
      split_ifs
      · exact single_mul_single_of_ne (c := (1 : R)) _ _ _ h0 _
      · rw [mul_zero]

/-- Amitsur-Levitzki for n = 2: over every commutative ring `R`, the standard polynomial `s_4`
is a polynomial identity of the 2 by 2 matrices, `s_4(a_1, a_2, a_3, a_4) = 0` for all inputs. -/
theorem standard_four_vanishes_on_two_by_two_matrices (R : Type*) [CommRing R]
    (a : Fin 4 → Matrix (Fin 2) (Fin 2) R) : standardPoly 4 a = 0 := by
  simp only [standardPoly_succ, standardPoly_zero, Fin.sum_univ_succ, Fin.sum_univ_zero]
  simp [Equiv.swap_apply_def]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- The staircase lower bound: over a nonzero commutative ring `R`, the n by n matrices satisfy no
multilinear law of degree `d < 2n`. A multilinear polynomial of degree `d` is a combination of the
`d!` words `x_{σ(1)} ... x_{σ(d)}` with coefficients `c σ`; if some coefficient is 1, then some
choice of `d` matrices makes it nonzero. -/
theorem no_multilinear_identity_below_twice_size (R : Type*) [CommRing R] [Nontrivial R]
    (n d : ℕ) (hd : d < 2 * n) (c : Equiv.Perm (Fin d) → R) (hc : ∃ τ, c τ = 1) :
    ∃ a : Fin d → Matrix (Fin n) (Fin n) R,
      ∑ σ : Equiv.Perm (Fin d), c σ • (List.ofFn fun i => a (σ i)).prod ≠ 0 := by
  obtain ⟨τ, hτ⟩ := hc
  have : NeZero n := ⟨by omega⟩
  cases d with
  | zero =>
    refine ⟨fun _ => 0, ?_⟩
    have hτ1 : τ = 1 := Subsingleton.elim _ _
    subst hτ1
    rw [Fintype.sum_subsingleton _ 1, hτ]
    simp
  | succ k =>
    -- the staircase e_(0,0), e_(0,1), e_(1,1), e_(1,2), ..., placed in the order τ picks
    let row : Fin (k + 1) → Fin n := fun j => ⟨(j : ℕ) / 2, by omega⟩
    let col : Fin (k + 1) → Fin n := fun j => ⟨((j : ℕ) + 1) / 2, by omega⟩
    refine ⟨fun j => single (row (τ⁻¹ j)) (col (τ⁻¹ j)) 1, ?_⟩
    have key : ∀ σ : Equiv.Perm (Fin (k + 1)),
        (List.ofFn fun i => single (row (τ⁻¹ (σ i))) (col (τ⁻¹ (σ i))) (1 : R)).prod =
          if σ = τ then single (row 0) (col (Fin.last k)) 1 else 0 := by
      intro σ
      rw [prod_ofFn_single row col k (fun i => τ⁻¹ (σ i))]
      by_cases hσ : σ = τ
      · subst hσ
        simp [row, col]
      · simp only [hσ, ↓reduceIte, ite_eq_right_iff]
        intro h
        exfalso
        apply hσ
        have hmono : StrictMono (fun i => τ⁻¹ (σ i)) := by
          rw [Fin.strictMono_iff_lt_succ]
          intro i
          have h1 := h i
          have hne : τ⁻¹ (σ i.castSucc) ≠ τ⁻¹ (σ i.succ) := by
            intro he
            exact (Fin.castSucc_lt_succ (i := i)).ne (σ.injective ((τ⁻¹).injective he))
          simp only [row, col, Fin.ext_iff] at h1
          rw [Fin.lt_def]
          have := Fin.val_ne_of_ne hne
          omega
        have hid := hmono.eq_id
        ext i
        have := congrFun hid i
        simp only [id] at this
        rw [Equiv.Perm.inv_eq_iff_eq] at this
        rw [this]
    simp_rw [key]
    rw [Finset.sum_eq_single τ]
    · simp only [↓reduceIte, hτ, one_smul]
      intro h
      have := congrFun (congrFun h (row 0)) (col (Fin.last k))
      simp at this
    · intro b _ hb
      simp [hb]
    · simp

/-- The Wagner-Hall law: for 2 by 2 matrices over a commutative ring, the square of a commutator
`[x, y] = xy - yx` commutes with every matrix, so `[[x, y]^2, z] = 0`, a law of degree 5. -/
theorem commutator_square_commutes_two_by_two (R : Type*) [CommRing R]
    (x y z : Matrix (Fin 2) (Fin 2) R) :
    (x * y - y * x) ^ 2 * z - z * (x * y - y * x) ^ 2 = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

-- The staircase e11, e12, e22 in M_2(Q): s_3(e11, e12, e22) = e12, so M_2(Q) has no law of degree 3.
example : standardPoly 3 ![(single 0 0 1 : Matrix (Fin 2) (Fin 2) ℚ), single 0 1 1, single 1 1 1]
    = single 0 1 1 := by
  simp only [standardPoly_succ, standardPoly_zero, Fin.sum_univ_succ, Fin.sum_univ_zero]
  simp [Equiv.swap_apply_def]

-- The opening example: x = [[1, 2], [3, 4]], y = [[0, 1], [1, 0]].
example : !![(1 : ℚ), 2; 3, 4] * !![0, 1; 1, 0] = !![2, 1; 4, 3] := by
  simp
example : !![(0 : ℚ), 1; 1, 0] * !![1, 2; 3, 4] = !![3, 4; 1, 2] := by
  simp
example : !![(1 : ℚ), 2; 3, 4] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![1, 2; 3, 4]
    = !![-1, -3; 3, 1] := by
  simp
  norm_num
example : trace !![(-1 : ℚ), -3; 3, 1] = 0 ∧ det !![(-1 : ℚ), -3; 3, 1] = 8 := by
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
  norm_num
example : !![(-1 : ℚ), -3; 3, 1] ^ 2 = !![-8, 0; 0, -8] := by
  simp [sq]
  norm_num

-- What breaks: the triangular law [x, y][z, w] = 0 fails in M_2(Q) at e12, e21, e12, e21.
example : ((single 0 1 1 : Matrix (Fin 2) (Fin 2) ℚ) * single 1 0 1 - single 1 0 1 * single 0 1 1) ^ 2
    = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_two, single]

-- What breaks: the Wagner-Hall law fails for 3 by 3 matrices at e12, e21, e13, giving e13.
example :
    let c : Matrix (Fin 3) (Fin 3) ℚ := single 0 1 1 * single 1 0 1 - single 1 0 1 * single 0 1 1
    c ^ 2 * single 0 2 1 - single 0 2 1 * c ^ 2 = single 0 2 1 := by
  intro c
  ext i j
  fin_cases i <;> fin_cases j <;> simp [c, sq, Matrix.mul_apply, Fin.sum_univ_three, single]

#print axioms standardPoly_zero
#print axioms standardPoly_succ
#print axioms prod_ofFn_single
#print axioms standard_four_vanishes_on_two_by_two_matrices
#print axioms no_multilinear_identity_below_twice_size
#print axioms commutator_square_commutes_two_by_two
