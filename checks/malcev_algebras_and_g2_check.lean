-- Malcev algebras and G2: the commutator of the imaginary octonions fails the Jacobi identity but obeys Malcev's identity, and the derivations of the octonions form a 14-dimensional Lie algebra of rotation generators.
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Data.Fin.VecNotation
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Fin.Tuple
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

open Finset

namespace MalcevG2

/-- Index of the product of two basis units: `e_i e_j = sgn i j • e_(idx i j)`, with `e_0 = 1`.
This is the card's table, built from `e_i e_(i+1) = e_(i+3)` (indices mod 7) read round each
of the seven lines, with `e_i² = -1` and swapping two imaginary units flipping the sign. -/
def idx : Fin 8 → Fin 8 → Fin 8 :=
  ![![0, 1, 2, 3, 4, 5, 6, 7],
    ![1, 0, 4, 7, 2, 6, 5, 3],
    ![2, 4, 0, 5, 1, 3, 7, 6],
    ![3, 7, 5, 0, 6, 2, 4, 1],
    ![4, 2, 1, 6, 0, 7, 3, 5],
    ![5, 6, 3, 2, 7, 0, 1, 4],
    ![6, 5, 7, 4, 3, 1, 0, 2],
    ![7, 3, 6, 1, 5, 4, 2, 0]]

/-- Sign of the product of two basis units: `e_i e_j = sgn i j • e_(idx i j)`. -/
def sgn : Fin 8 → Fin 8 → ℤ :=
  ![![1, 1, 1, 1, 1, 1, 1, 1],
    ![1, -1, 1, 1, -1, 1, -1, -1],
    ![1, -1, -1, 1, 1, -1, 1, -1],
    ![1, -1, -1, -1, 1, 1, -1, 1],
    ![1, 1, -1, -1, -1, 1, 1, -1],
    ![1, -1, 1, -1, -1, -1, 1, 1],
    ![1, 1, -1, 1, -1, -1, -1, 1],
    ![1, 1, 1, -1, 1, -1, -1, -1]]

variable {R : Type*} [CommRing R]

/-- The octonion product of two elements written in coordinates on `e_0 = 1, e_1, …, e_7`,
extended bilinearly from the table. Mathlib has no octonions, so the table is written out. -/
def omul (x y : Fin 8 → R) : Fin 8 → R :=
  fun k => ∑ i, ∑ j, if idx i j = k then (sgn i j : R) * x i * y j else 0

/-- The basis unit `e_i`. -/
def e (i : Fin 8) : Fin 8 → R := Pi.single i 1

/-- The commutator `[x, y] = xy - yx`. -/
def obr (x y : Fin 8 → R) : Fin 8 → R := omul x y - omul y x

/-- The Jacobi sum `J(x, y, z) = [x, [y, z]] + [y, [z, x]] + [z, [x, y]]`. -/
def jac (x y z : Fin 8 → R) : Fin 8 → R :=
  obr x (obr y z) + obr y (obr z x) + obr z (obr x y)

/-- The associator `(x, y, z) = (xy)z - x(yz)`. -/
def assoc (x y z : Fin 8 → R) : Fin 8 → R := omul (omul x y) z - omul x (omul y z)

/-- The 7-dimensional cross product: the imaginary part of the product. -/
def cross (x y : Fin 8 → R) : Fin 8 → R := Function.update (omul x y) 0 0

/-- The derivations of the real octonions: the linear maps `D` with the product rule
`D(xy) = D(x) y + x D(y)` for all octonions `x`, `y`. -/
def octDer : Submodule ℝ (Module.End ℝ (Fin 8 → ℝ)) where
  carrier := {D | ∀ x y, D (omul x y) = omul (D x) y + omul x (D y)}
  zero_mem' := by
    intro x y
    ext k
    simp [omul]
  add_mem' := by
    intro D₁ D₂ h₁ h₂ x y
    simp only [Set.mem_ofPred_eq] at h₁ h₂
    ext k
    simp only [LinearMap.add_apply, Pi.add_apply, h₁, h₂, omul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    split_ifs <;> ring
  smul_mem' := by
    intro c D h x y
    simp only [Set.mem_ofPred_eq] at h
    ext k
    simp only [LinearMap.smul_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul, h, omul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    split_ifs <;> ring

theorem omul_apply (x y : Fin 8 → R) : omul x y =
    ![x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3 - x 4 * y 4 - x 5 * y 5 - x 6 * y 6 - x 7 * y 7,
      x 0 * y 1 + x 1 * y 0 + x 2 * y 4 + x 3 * y 7 - x 4 * y 2 + x 5 * y 6 - x 6 * y 5 - x 7 * y 3,
      x 0 * y 2 - x 1 * y 4 + x 2 * y 0 + x 3 * y 5 + x 4 * y 1 - x 5 * y 3 + x 6 * y 7 - x 7 * y 6,
      x 0 * y 3 - x 1 * y 7 - x 2 * y 5 + x 3 * y 0 + x 4 * y 6 + x 5 * y 2 - x 6 * y 4 + x 7 * y 1,
      x 0 * y 4 + x 1 * y 2 - x 2 * y 1 - x 3 * y 6 + x 4 * y 0 + x 5 * y 7 + x 6 * y 3 - x 7 * y 5,
      x 0 * y 5 - x 1 * y 6 + x 2 * y 3 - x 3 * y 2 - x 4 * y 7 + x 5 * y 0 + x 6 * y 1 + x 7 * y 4,
      x 0 * y 6 + x 1 * y 5 - x 2 * y 7 + x 3 * y 4 - x 4 * y 3 - x 5 * y 1 + x 6 * y 0 + x 7 * y 2,
      x 0 * y 7 + x 1 * y 3 + x 2 * y 6 - x 3 * y 1 + x 4 * y 5 - x 5 * y 4 - x 6 * y 2 + x 7 * y 0] := by
  ext k
  fin_cases k <;> simp [omul, Fin.sum_univ_eight, idx, sgn] <;> ring

theorem obr_vec (a1 a2 a3 a4 a5 a6 a7 b1 b2 b3 b4 b5 b6 b7 : R) :
    obr ![0, a1, a2, a3, a4, a5, a6, a7] ![0, b1, b2, b3, b4, b5, b6, b7] =
      ![0,
        2 * (a2 * b4 - a4 * b2) + 2 * (a3 * b7 - a7 * b3) + 2 * (a5 * b6 - a6 * b5),
        -2 * (a1 * b4 - a4 * b1) + 2 * (a3 * b5 - a5 * b3) + 2 * (a6 * b7 - a7 * b6),
        -2 * (a1 * b7 - a7 * b1) - 2 * (a2 * b5 - a5 * b2) + 2 * (a4 * b6 - a6 * b4),
        2 * (a1 * b2 - a2 * b1) - 2 * (a3 * b6 - a6 * b3) + 2 * (a5 * b7 - a7 * b5),
        -2 * (a1 * b6 - a6 * b1) + 2 * (a2 * b3 - a3 * b2) - 2 * (a4 * b7 - a7 * b4),
        2 * (a1 * b5 - a5 * b1) - 2 * (a2 * b7 - a7 * b2) + 2 * (a3 * b4 - a4 * b3),
        2 * (a1 * b3 - a3 * b1) + 2 * (a2 * b6 - a6 * b2) + 2 * (a4 * b5 - a5 * b4)] := by
  rw [obr, omul_apply, omul_apply]
  ext k
  fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Pi.sub_apply,
    Matrix.cons_val, Fin.isValue] <;> ring

theorem malcev_vec (a1 a2 a3 a4 a5 a6 a7 b1 b2 b3 b4 b5 b6 b7 c1 c2 c3 c4 c5 c6 c7 : R) :
    jac ![0, a1, a2, a3, a4, a5, a6, a7] ![0, b1, b2, b3, b4, b5, b6, b7]
        (obr ![0, a1, a2, a3, a4, a5, a6, a7] ![0, c1, c2, c3, c4, c5, c6, c7]) =
      obr (jac ![0, a1, a2, a3, a4, a5, a6, a7] ![0, b1, b2, b3, b4, b5, b6, b7]
        ![0, c1, c2, c3, c4, c5, c6, c7]) ![0, a1, a2, a3, a4, a5, a6, a7] := by
  simp only [jac, obr_vec, Matrix.cons_add_cons, add_zero, Matrix.empty_add_empty]
  ext k
  fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val,
    Fin.isValue] <;> ring

theorem omul_sub_left (a b y : Fin 8 → R) : omul (a - b) y = omul a y - omul b y := by
  simp only [omul_apply]
  ext k
  fin_cases k <;> simp <;> ring

theorem omul_sub_right (x a b : Fin 8 → R) : omul x (a - b) = omul x a - omul x b := by
  simp only [omul_apply]
  ext k
  fin_cases k <;> simp <;> ring

theorem omul_e_right (x : Fin 8 → R) (j k : Fin 8) :
    omul x (e j) k = ∑ a, if idx a j = k then (sgn a j : R) * x a else 0 := by
  unfold omul
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_eq_single j]
  · simp [e]
  · intro b _ hb
    simp [e, hb]
  · simp

theorem omul_e_left (i : Fin 8) (y : Fin 8 → R) (k : Fin 8) :
    omul (e i) y k = ∑ b, if idx i b = k then (sgn i b : R) * y b else 0 := by
  unfold omul
  rw [Finset.sum_eq_single i]
  · simp [e]
  · intro a _ ha
    simp [e, ha]
  · simp

theorem omul_e_e (i j : Fin 8) : omul (e i) (e j) = (sgn i j : R) • (e (idx i j) : Fin 8 → R) := by
  ext k
  rw [omul_e_left, Finset.sum_eq_single j]
  · by_cases h : idx i j = k
    · subst h
      simp [e]
    · simp [e, h, Ne.symm h]
  · intro b _ hb
    simp [e, hb]
  · simp

theorem key (D : Module.End ℝ (Fin 8 → ℝ)) (hD : D ∈ octDer) (i j k : Fin 8) :
    (sgn i j : ℝ) * D (e (idx i j)) k =
      (∑ a, if idx a j = k then (sgn a j : ℝ) * D (e i) a else 0) +
        ∑ b, if idx i b = k then (sgn i b : ℝ) * D (e j) b else 0 := by
  have hD' : ∀ x y, D (omul x y) = omul (D x) y + omul x (D y) := hD
  have h := congrFun (hD' (e i) (e j)) k
  rw [omul_e_e, map_smul, Pi.add_apply, omul_e_right, omul_e_left] at h
  simpa using h

def gMat (c : Fin 14 → ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  Matrix.of ![![0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, -c 5 + c 12, c 2 + c 4, -c 1 - c 13, -c 0, -c 3, -c 8],
    ![0, c 5 - c 12, 0, -c 3 - c 11, c 7 + c 10, -c 6 + c 8, -c 4, -c 9],
    ![0, -c 2 - c 4, c 3 + c 11, 0, c 0 - c 9, -c 1, -c 5, -c 10],
    ![0, c 1 + c 13, -c 7 - c 10, -c 0 + c 9, 0, -c 2, -c 6, -c 11],
    ![0, c 0, c 6 - c 8, c 1, c 2, 0, -c 7, -c 12],
    ![0, c 3, c 4, c 5, c 6, c 7, 0, -c 13],
    ![0, c 8, c 9, c 10, c 11, c 12, c 13, 0]]

set_option maxHeartbeats 4000000 in
theorem der_eq (D : Module.End ℝ (Fin 8 → ℝ)) (hD : D ∈ octDer) (k i : Fin 8) :
    D (e i) k = gMat ![D (e 1) 5, D (e 3) 5, D (e 4) 5, D (e 1) 6, D (e 2) 6, D (e 3) 6, D (e 4) 6, D (e 5) 6, D (e 1) 7, D (e 2) 7, D (e 3) 7, D (e 4) 7, D (e 5) 7, D (e 6) 7] k i := by
  have q0 : -D (e 0) 0 = 0 := by
    have := key D hD 0 0 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q1 : -D (e 0) 1 = 0 := by
    have := key D hD 0 0 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q2 : -D (e 0) 2 = 0 := by
    have := key D hD 0 0 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q3 : -D (e 0) 3 = 0 := by
    have := key D hD 0 0 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q4 : -D (e 0) 4 = 0 := by
    have := key D hD 0 0 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q5 : -D (e 0) 5 = 0 := by
    have := key D hD 0 0 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q6 : -D (e 0) 6 = 0 := by
    have := key D hD 0 0 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q7 : -D (e 0) 7 = 0 := by
    have := key D hD 0 0 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q8 : -D (e 0) 0 + 2 * D (e 1) 1 = 0 := by
    have := key D hD 1 1 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q9 : -2 * D (e 1) 0 - D (e 0) 1 = 0 := by
    have := key D hD 1 1 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q10 : D (e 4) 0 + D (e 2) 1 + D (e 1) 2 = 0 := by
    have := key D hD 1 2 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q11 : -D (e 2) 0 + D (e 4) 1 + D (e 1) 4 = 0 := by
    have := key D hD 1 2 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q12 : -D (e 1) 0 + D (e 4) 2 + D (e 2) 4 = 0 := by
    have := key D hD 1 2 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q13 : D (e 4) 3 - D (e 1) 5 + D (e 2) 7 = 0 := by
    have := key D hD 1 2 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q14 : -D (e 1) 1 - D (e 2) 2 + D (e 4) 4 = 0 := by
    have := key D hD 1 2 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q15 : D (e 1) 3 + D (e 4) 5 + D (e 2) 6 = 0 := by
    have := key D hD 1 2 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q16 : -D (e 2) 5 + D (e 4) 6 - D (e 1) 7 = 0 := by
    have := key D hD 1 2 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q17 : -D (e 2) 3 + D (e 1) 6 + D (e 4) 7 = 0 := by
    have := key D hD 1 2 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q18 : D (e 7) 0 + D (e 3) 1 + D (e 1) 3 = 0 := by
    have := key D hD 1 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q19 : -D (e 3) 0 + D (e 7) 1 + D (e 1) 7 = 0 := by
    have := key D hD 1 3 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q20 : D (e 7) 2 + D (e 3) 4 + D (e 1) 5 = 0 := by
    have := key D hD 1 3 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q21 : -D (e 1) 0 + D (e 7) 3 + D (e 3) 7 = 0 := by
    have := key D hD 1 3 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q22 : -D (e 3) 2 + D (e 7) 4 - D (e 1) 6 = 0 := by
    have := key D hD 1 3 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q23 : -D (e 1) 2 + D (e 7) 5 + D (e 3) 6 = 0 := by
    have := key D hD 1 3 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q24 : D (e 1) 4 - D (e 3) 5 + D (e 7) 6 = 0 := by
    have := key D hD 1 3 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q25 : -D (e 1) 1 - D (e 3) 3 + D (e 7) 7 = 0 := by
    have := key D hD 1 3 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q26 : D (e 6) 0 + D (e 5) 1 + D (e 1) 5 = 0 := by
    have := key D hD 1 5 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q27 : -D (e 5) 0 + D (e 6) 1 + D (e 1) 6 = 0 := by
    have := key D hD 1 5 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q28 : D (e 6) 2 - D (e 1) 3 + D (e 5) 4 = 0 := by
    have := key D hD 1 5 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q29 : D (e 1) 2 + D (e 6) 3 + D (e 5) 7 = 0 := by
    have := key D hD 1 5 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q30 : -D (e 5) 2 + D (e 6) 4 + D (e 1) 7 = 0 := by
    have := key D hD 1 5 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q31 : -D (e 1) 0 + D (e 6) 5 + D (e 5) 6 = 0 := by
    have := key D hD 1 5 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q32 : -D (e 1) 1 - D (e 5) 5 + D (e 6) 6 = 0 := by
    have := key D hD 1 5 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q33 : -D (e 5) 3 - D (e 1) 4 + D (e 6) 7 = 0 := by
    have := key D hD 1 5 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q34 : -D (e 4) 0 + D (e 2) 1 + D (e 1) 2 = 0 := by
    have := key D hD 2 1 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q35 : -D (e 2) 0 - D (e 4) 1 - D (e 1) 4 = 0 := by
    have := key D hD 2 1 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q36 : -D (e 0) 0 + 2 * D (e 2) 2 = 0 := by
    have := key D hD 2 2 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q37 : D (e 5) 0 + D (e 3) 2 + D (e 2) 3 = 0 := by
    have := key D hD 2 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q38 : D (e 5) 1 - D (e 3) 4 + D (e 2) 7 = 0 := by
    have := key D hD 2 3 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q39 : -D (e 3) 0 + D (e 5) 2 + D (e 2) 5 = 0 := by
    have := key D hD 2 3 2
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q40 : -D (e 2) 0 + D (e 5) 3 + D (e 3) 5 = 0 := by
    have := key D hD 2 3 3
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q41 : D (e 3) 1 + D (e 5) 4 - D (e 2) 6 = 0 := by
    have := key D hD 2 3 4
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q42 : -D (e 2) 2 - D (e 3) 3 + D (e 5) 5 = 0 := by
    have := key D hD 2 3 5
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q43 : D (e 2) 4 + D (e 5) 6 + D (e 3) 7 = 0 := by
    have := key D hD 2 3 6
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q44 : -D (e 2) 1 - D (e 3) 6 + D (e 5) 7 = 0 := by
    have := key D hD 2 3 7
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q45 : -D (e 7) 0 + D (e 3) 1 + D (e 1) 3 = 0 := by
    have := key D hD 3 1 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q46 : -D (e 3) 0 - D (e 7) 1 - D (e 1) 7 = 0 := by
    have := key D hD 3 1 1
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q47 : -D (e 5) 0 + D (e 3) 2 + D (e 2) 3 = 0 := by
    have := key D hD 3 2 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q48 : -D (e 0) 0 + 2 * D (e 3) 3 = 0 := by
    have := key D hD 3 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have q49 : -D (e 6) 0 + D (e 4) 3 + D (e 3) 4 = 0 := by
    have := key D hD 4 3 0
    norm_num [Fin.sum_univ_eight, idx, sgn] at this
    linarith
  have p0_0 : D (e 0) 0 = 0 := by
    linear_combination -1 * q0
  have p0_1 : D (e 1) 0 = 0 := by
    linear_combination (1/2) * q1 + (-1/2) * q9
  have p0_2 : D (e 2) 0 = 0 := by
    linear_combination (-1/2) * q11 + (-1/2) * q35
  have p0_3 : D (e 3) 0 = 0 := by
    linear_combination (-1/2) * q19 + (-1/2) * q46
  have p0_4 : D (e 4) 0 = 0 := by
    linear_combination (1/2) * q10 + (-1/2) * q34
  have p0_5 : D (e 5) 0 = 0 := by
    linear_combination (1/2) * q37 + (-1/2) * q47
  have p0_6 : D (e 6) 0 = 0 := by
    linear_combination (1/2) * q13 + (1/2) * q26 + (-1/2) * q38 + (-1/2) * q49
  have p0_7 : D (e 7) 0 = 0 := by
    linear_combination (1/2) * q18 + (-1/2) * q45
  have p1_0 : D (e 0) 1 = 0 := by
    linear_combination -1 * q1
  have p1_1 : D (e 1) 1 = 0 := by
    linear_combination (-1/2) * q0 + (1/2) * q8
  have p1_2 : D (e 2) 1 = -D (e 3) 6 + D (e 5) 7 := by
    linear_combination -1 * q44
  have p1_3 : D (e 3) 1 = D (e 4) 5 + D (e 2) 6 := by
    linear_combination -1 * q15 + (1/2) * q18 + (1/2) * q45
  have p1_4 : D (e 4) 1 = -D (e 3) 5 - D (e 6) 7 := by
    linear_combination 1 * q33 + -1 * q35 + 1 * q40
  have p1_5 : D (e 5) 1 = -D (e 1) 5 := by
    linear_combination (-1/2) * q13 + (1/2) * q26 + (1/2) * q38 + (1/2) * q49
  have p1_6 : D (e 6) 1 = -D (e 1) 6 := by
    linear_combination 1 * q27 + (1/2) * q37 + (-1/2) * q47
  have p1_7 : D (e 7) 1 = -D (e 1) 7 := by
    linear_combination (1/2) * q19 + (-1/2) * q46
  have p2_0 : D (e 0) 2 = 0 := by
    linear_combination -1 * q2
  have p2_1 : D (e 1) 2 = D (e 3) 6 - D (e 5) 7 := by
    linear_combination (1/2) * q10 + (1/2) * q34 + 1 * q44
  have p2_2 : D (e 2) 2 = 0 := by
    linear_combination (-1/2) * q0 + (1/2) * q36
  have p2_3 : D (e 3) 2 = -D (e 1) 6 - D (e 4) 7 := by
    linear_combination 1 * q17 + (1/2) * q37 + (1/2) * q47
  have p2_4 : D (e 4) 2 = D (e 5) 6 + D (e 3) 7 := by
    linear_combination (1/2) * q1 + (-1/2) * q9 + 1 * q12 + -1 * q43
  have p2_5 : D (e 5) 2 = -D (e 4) 6 + D (e 1) 7 := by
    linear_combination 1 * q16 + (-1/2) * q19 + 1 * q39 + (-1/2) * q46
  have p2_6 : D (e 6) 2 = -D (e 2) 6 := by
    linear_combination (1/2) * q18 + 1 * q28 + -1 * q41 + (1/2) * q45
  have p2_7 : D (e 7) 2 = -D (e 2) 7 := by
    linear_combination (1/2) * q13 + 1 * q20 + (-1/2) * q26 + (1/2) * q38 + (-1/2) * q49
  have p3_0 : D (e 0) 3 = 0 := by
    linear_combination -1 * q3
  have p3_1 : D (e 1) 3 = -D (e 4) 5 - D (e 2) 6 := by
    linear_combination 1 * q15
  have p3_2 : D (e 2) 3 = D (e 1) 6 + D (e 4) 7 := by
    linear_combination -1 * q17
  have p3_3 : D (e 3) 3 = 0 := by
    linear_combination (-1/2) * q0 + (1/2) * q48
  have p3_4 : D (e 4) 3 = D (e 1) 5 - D (e 2) 7 := by
    linear_combination 1 * q13
  have p3_5 : D (e 5) 3 = -D (e 3) 5 := by
    linear_combination (-1/2) * q11 + (-1/2) * q35 + 1 * q40
  have p3_6 : D (e 6) 3 = -D (e 3) 6 := by
    linear_combination (-1/2) * q10 + 1 * q29 + (-1/2) * q34 + -1 * q44
  have p3_7 : D (e 7) 3 = -D (e 3) 7 := by
    linear_combination (1/2) * q1 + (-1/2) * q9 + 1 * q21
  have p4_0 : D (e 0) 4 = 0 := by
    linear_combination -1 * q4
  have p4_1 : D (e 1) 4 = D (e 3) 5 + D (e 6) 7 := by
    linear_combination (1/2) * q11 + -1 * q33 + (1/2) * q35 + -1 * q40
  have p4_2 : D (e 2) 4 = -D (e 5) 6 - D (e 3) 7 := by
    linear_combination 1 * q43
  have p4_3 : D (e 3) 4 = -D (e 1) 5 + D (e 2) 7 := by
    linear_combination (-1/2) * q13 + (1/2) * q26 + (-1/2) * q38 + (1/2) * q49
  have p4_4 : D (e 4) 4 = 0 := by
    linear_combination -1 * q0 + (1/2) * q8 + 1 * q14 + (1/2) * q36
  have p4_5 : D (e 5) 4 = -D (e 4) 5 := by
    linear_combination 1 * q15 + (-1/2) * q18 + 1 * q41 + (-1/2) * q45
  have p4_6 : D (e 6) 4 = -D (e 4) 6 := by
    linear_combination 1 * q16 + (-1/2) * q19 + 1 * q30 + 1 * q39 + (-1/2) * q46
  have p4_7 : D (e 7) 4 = -D (e 4) 7 := by
    linear_combination 1 * q17 + 1 * q22 + (1/2) * q37 + (1/2) * q47
  have p5_0 : D (e 0) 5 = 0 := by
    linear_combination -1 * q5
  have p5_2 : D (e 2) 5 = D (e 4) 6 - D (e 1) 7 := by
    linear_combination -1 * q16
  have p5_5 : D (e 5) 5 = 0 := by
    linear_combination -1 * q0 + (1/2) * q36 + 1 * q42 + (1/2) * q48
  have p5_6 : D (e 6) 5 = -D (e 5) 6 := by
    linear_combination (1/2) * q1 + (-1/2) * q9 + 1 * q31
  have p5_7 : D (e 7) 5 = -D (e 5) 7 := by
    linear_combination (1/2) * q10 + 1 * q23 + (1/2) * q34 + 1 * q44
  have p6_0 : D (e 0) 6 = 0 := by
    linear_combination -1 * q6
  have p6_6 : D (e 6) 6 = 0 := by
    linear_combination (-3/2) * q0 + (1/2) * q8 + 1 * q32 + (1/2) * q36 + 1 * q42 + (1/2) * q48
  have p6_7 : D (e 7) 6 = -D (e 6) 7 := by
    linear_combination (-1/2) * q11 + 1 * q24 + 1 * q33 + (-1/2) * q35 + 1 * q40
  have p7_0 : D (e 0) 7 = 0 := by
    linear_combination -1 * q7
  have p7_7 : D (e 7) 7 = 0 := by
    linear_combination -1 * q0 + (1/2) * q8 + 1 * q25 + (1/2) * q48
  fin_cases k <;> fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, gMat, Matrix.of_apply, Matrix.cons_val,
      Fin.isValue] <;>
    simp only [p0_0, p0_1, p0_2, p0_3, p0_4, p0_5, p0_6, p0_7, p1_0, p1_1, p1_2, p1_3, p1_4, p1_5, p1_6, p1_7, p2_0, p2_1, p2_2, p2_3, p2_4, p2_5, p2_6, p2_7, p3_0, p3_1, p3_2, p3_3, p3_4, p3_5, p3_6, p3_7, p4_0, p4_1, p4_2, p4_3, p4_4, p4_5, p4_6, p4_7, p5_0, p5_2, p5_5, p5_6, p5_7, p6_0, p6_6, p6_7, p7_0, p7_7]

theorem hlin (D : Module.End ℝ (Fin 8 → ℝ)) (x : Fin 8 → ℝ) (k : Fin 8) :
    D x k = ∑ i, x i * D (e i) k := by
  have hx : x = ∑ i, x i • (e i : Fin 8 → ℝ) := by
    ext j
    simp [e, Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hx]
  simp [map_sum, Finset.sum_apply]

theorem gMat_mem (c : Fin 14 → ℝ) : Matrix.toLin' (gMat c) ∈ octDer := by
  intro x y
  simp only [Matrix.toLin'_apply]
  rw [omul_apply, omul_apply, omul_apply]
  ext k
  fin_cases k <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_eight, gMat] <;> ring

/-- **Malcev but not Lie.** For all imaginary octonions `x`, `y`, `z` (those with no real
part), the commutator obeys Malcev's identity `J(x, y, [x, z]) = [J(x, y, z), x]`, yet it is
not a Lie bracket: the Jacobi sum of `e_1, e_2, e_3` is `12 e_6`, not `0`. -/
theorem octonion_commutator_malcev_not_jacobi :
    (∀ x y z : Fin 8 → ℝ, x 0 = 0 → y 0 = 0 → z 0 = 0 →
      jac x y (obr x z) = obr (jac x y z) x) ∧
    jac (e 1) (e 2) (e 3) = (12 : ℝ) • (e 6 : Fin 8 → ℝ) := by
  refine ⟨fun x y z hx hy hz => ?_, ?_⟩
  · have hv : ∀ w : Fin 8 → ℝ, w 0 = 0 → w = ![0, w 1, w 2, w 3, w 4, w 5, w 6, w 7] := by
      intro w hw
      ext k
      fin_cases k <;> simp [hw]
    rw [hv x hx, hv y hy, hv z hz]
    exact malcev_vec _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  · ext k
    fin_cases k <;> norm_num [jac, obr, omul_apply, e]

/-- **g2 has dimension 14.** The derivations of the octonions form a 14-dimensional real
vector space, and it is a Lie algebra: the commutator `D₁D₂ - D₂D₁` of two derivations is
again a derivation. -/
theorem octonion_derivations_finrank_fourteen_lie :
    Module.finrank ℝ octDer = 14 ∧
    ∀ D₁ ∈ octDer, ∀ D₂ ∈ octDer, D₁ * D₂ - D₂ * D₁ ∈ octDer := by
  refine ⟨?_, ?_⟩
  · let Ψ : octDer →ₗ[ℝ] (Fin 14 → ℝ) :=
      { toFun := fun D => (fun (D : Module.End ℝ (Fin 8 → ℝ)) => ![D (e 1) 5, D (e 3) 5, D (e 4) 5, D (e 1) 6, D (e 2) 6, D (e 3) 6, D (e 4) 6, D (e 5) 6, D (e 1) 7, D (e 2) 7, D (e 3) 7, D (e 4) 7, D (e 5) 7, D (e 6) 7]) D.1
        map_add' := by
          intro D₁ D₂
          ext t
          fin_cases t <;> rfl
        map_smul' := by
          intro c D
          ext t
          fin_cases t <;> rfl }
    have hinj : Function.Injective Ψ := by
      intro D₁ D₂ h
      have h' : ![D₁.1 (e 1) 5, D₁.1 (e 3) 5, D₁.1 (e 4) 5, D₁.1 (e 1) 6, D₁.1 (e 2) 6, D₁.1 (e 3) 6, D₁.1 (e 4) 6, D₁.1 (e 5) 6, D₁.1 (e 1) 7, D₁.1 (e 2) 7, D₁.1 (e 3) 7, D₁.1 (e 4) 7, D₁.1 (e 5) 7, D₁.1 (e 6) 7] = ![D₂.1 (e 1) 5, D₂.1 (e 3) 5, D₂.1 (e 4) 5, D₂.1 (e 1) 6, D₂.1 (e 2) 6, D₂.1 (e 3) 6, D₂.1 (e 4) 6, D₂.1 (e 5) 6, D₂.1 (e 1) 7, D₂.1 (e 2) 7, D₂.1 (e 3) 7, D₂.1 (e 4) 7, D₂.1 (e 5) 7, D₂.1 (e 6) 7] := h
      apply Subtype.ext
      apply LinearMap.ext
      intro x
      ext k
      rw [hlin, hlin]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [der_eq D₁.1 D₁.2 k i, der_eq D₂.1 D₂.2 k i, h']
    have hsurj : Function.Surjective Ψ := by
      intro c
      refine ⟨⟨Matrix.toLin' (gMat c), gMat_mem c⟩, ?_⟩
      ext t
      fin_cases t <;> simp [Ψ, Matrix.toLin'_apply, e, gMat]
    rw [(LinearEquiv.ofBijective Ψ ⟨hinj, hsurj⟩).finrank_eq, Module.finrank_fin_fun]
  · intro D₁ h₁ D₂ h₂
    have h₁' : ∀ x y, D₁ (omul x y) = omul (D₁ x) y + omul x (D₁ y) := h₁
    have h₂' : ∀ x y, D₂ (omul x y) = omul (D₂ x) y + omul x (D₂ y) := h₂
    show ∀ x y, (D₁ * D₂ - D₂ * D₁) (omul x y) =
      omul ((D₁ * D₂ - D₂ * D₁) x) y + omul x ((D₁ * D₂ - D₂ * D₁) y)
    intro x y
    simp only [LinearMap.sub_apply, Module.End.mul_apply, h₁', h₂', map_add, omul_sub_left,
      omul_sub_right]
    abel

/-- **The derivations sit inside so(7).** Every derivation kills the real unit, `D(1) = 0`, and
its matrix is antisymmetric: the coefficient of `e_k` in `D(e_i)` is minus the coefficient of
`e_i` in `D(e_k)`. So it is a rotation generator of the imaginary octonions. -/
theorem octonion_derivation_mem_so7 (D : Module.End ℝ (Fin 8 → ℝ)) (hD : D ∈ octDer) :
    D (e 0) = 0 ∧ ∀ i k : Fin 8, D (e i) k = -(D (e k) i) := by
  refine ⟨?_, ?_⟩
  · ext k
    rw [der_eq D hD k 0]
    fin_cases k <;> simp [gMat]
  · intro i k
    rw [der_eq D hD k i, der_eq D hD i k]
    fin_cases i <;> fin_cases k <;> simp [gMat] <;> ring

-- The rule e_i e_(i+1) = e_(i+3) on all seven lines: e₁e₂ = e₄, e₂e₃ = e₅, e₃e₄ = e₆, ….
example : omul (e 1) (e 2) = (e 4 : Fin 8 → ℤ) ∧ omul (e 2) (e 3) = (e 5 : Fin 8 → ℤ) ∧
    omul (e 3) (e 4) = (e 6 : Fin 8 → ℤ) ∧ omul (e 4) (e 5) = (e 7 : Fin 8 → ℤ) ∧
    omul (e 5) (e 6) = (e 1 : Fin 8 → ℤ) ∧ omul (e 6) (e 7) = (e 2 : Fin 8 → ℤ) ∧
    omul (e 7) (e 1) = (e 3 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [omul_apply, e]

-- [e₁, e₂] = 2e₄, twice the cross product e₁ × e₂ = e₄.
example : obr (e 1) (e 2) = (2 : ℤ) • (e 4 : Fin 8 → ℤ) ∧
    cross (e 1) (e 2) = (e 4 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [obr, cross, omul_apply, e]

-- The associator (e₁, e₂, e₃) = e₄e₃ - e₁e₅ = -e₆ - e₆ = -2e₆, and J = -6 × (-2e₆) = 12e₆;
-- the cross product's Jacobi sum is 3e₆, a quarter of it.
example : assoc (e 1) (e 2) (e 3) = (-2 : ℤ) • (e 6 : Fin 8 → ℤ) ∧
    jac (e 1) (e 2) (e 3) = (12 : ℤ) • (e 6 : Fin 8 → ℤ) ∧
    cross (e 1) (cross (e 2) (e 3)) + cross (e 2) (cross (e 3) (e 1)) +
      cross (e 3) (cross (e 1) (e 2)) = (3 : ℤ) • (e 6 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [assoc, jac, obr, cross, omul_apply, e]

-- Malcev at (e₁, e₂, e₃): [e₁, e₃] = 2e₇, and both sides come out at 24e₅.
example : obr (e 1) (e 3) = (2 : ℤ) • (e 7 : Fin 8 → ℤ) ∧
    jac (e 1) (e 2) (obr (e 1) (e 3)) = (24 : ℤ) • (e 5 : Fin 8 → ℤ) ∧
    obr (jac (e 1) (e 2) (e 3)) (e 1) = (24 : ℤ) • (e 5 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [jac, obr, omul_apply, e]

-- A triple on one line, e₁, e₂, e₄, spans a copy of the quaternions: its associator and
-- Jacobi sum are both 0.
example : assoc (e 1) (e 2) (e 4) = (0 : Fin 8 → ℤ) ∧
    jac (e 1) (e 2) (e 4) = (0 : Fin 8 → ℤ) := by
  refine ⟨?_, ?_⟩ <;>
  · ext k
    fin_cases k <;> simp [assoc, jac, obr, omul_apply, e]

#print axioms omul_apply
#print axioms obr_vec
#print axioms malcev_vec
#print axioms omul_sub_left
#print axioms omul_sub_right
#print axioms omul_e_right
#print axioms omul_e_left
#print axioms omul_e_e
#print axioms key
#print axioms der_eq
#print axioms hlin
#print axioms gMat_mem
#print axioms octonion_commutator_malcev_not_jacobi
#print axioms octonion_derivations_finrank_fourteen_lie
#print axioms octonion_derivation_mem_so7

end MalcevG2
