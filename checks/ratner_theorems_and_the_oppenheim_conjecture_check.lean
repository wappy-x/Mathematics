-- Ratner's theorems in outline: a form that is a multiple of a whole-number form keeps its nonzero values a fixed gap from 0, x^2 + y^2 - sqrt 2 z^2 is never 0 at a nonzero whole-number point, and the unipotent u(s) inside SO(2, 1) keeps x^2 + y^2 - w^2 unchanged.
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.NumberTheory.Real.Irrational

open Matrix

/-- The nilpotent matrix X = [[0, -1, 1], [1, 0, 0], [1, 0, 0]] in the variables (x, y, w). -/
def nilX : Matrix (Fin 3) (Fin 3) ℝ := !![0, -1, 1; 1, 0, 0; 1, 0, 0]

/-- The unipotent flow u(s) = I + s X + (s^2 / 2) X^2. -/
noncomputable def unipotentU (s : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  1 + s • nilX + (s ^ 2 / 2) • (nilX * nilX)

/-- The form Q0(x, y, w) = x^2 + y^2 - w^2. -/
def formQ0 (v : Fin 3 → ℝ) : ℝ := v 0 ^ 2 + v 1 ^ 2 - v 2 ^ 2

/-- Not a multiple of a rational form, the hypothesis that cannot be dropped: if Q is a real
multiple c of a quadratic form with whole-number coefficients (the matrix A), then at every
whole-number point v the value Q(v) is either 0 or at least |c| in size, so the values of Q stay
a fixed gap from 0. For x^2 + y^2 - 2z^2 (c = 1) a nonzero value is at least 1. -/
theorem rational_form_values_gap {n : ℕ} (c : ℝ) (A : Matrix (Fin n) (Fin n) ℤ) (v : Fin n → ℤ)
    (h : c * ((v ⬝ᵥ A *ᵥ v : ℤ) : ℝ) ≠ 0) :
    |c| ≤ |c * ((v ⬝ᵥ A *ᵥ v : ℤ) : ℝ)| := by
  set m : ℤ := v ⬝ᵥ A *ᵥ v with hm
  have hm0 : m ≠ 0 := by
    intro h0
    apply h
    simp [h0]
  have h1 : (1 : ℝ) ≤ |(m : ℝ)| := by
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs hm0
  rw [abs_mul]
  calc |c| = |c| * 1 := (mul_one _).symm
    _ ≤ |c| * |(m : ℝ)| := mul_le_mul_of_nonneg_left h1 (abs_nonneg c)

/-- The irrational form x^2 + y^2 - sqrt 2 z^2 never takes the value 0 at a nonzero
whole-number point (x, y, z): that would make sqrt 2 a fraction. -/
theorem sqrt_two_form_ne_zero (x y z : ℤ) (h : (x, y, z) ≠ (0, 0, 0)) :
    (x : ℝ) ^ 2 + (y : ℝ) ^ 2 - Real.sqrt 2 * (z : ℝ) ^ 2 ≠ 0 := by
  intro h0
  by_cases hz : z = 0
  · subst hz
    simp only [Int.cast_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      mul_zero, sub_zero] at h0
    have hx : (x : ℝ) = 0 := by nlinarith [sq_nonneg (x : ℝ), sq_nonneg (y : ℝ)]
    have hy : (y : ℝ) = 0 := by nlinarith [sq_nonneg (x : ℝ), sq_nonneg (y : ℝ)]
    have hx' : x = 0 := by exact_mod_cast hx
    have hy' : y = 0 := by exact_mod_cast hy
    exact h (by simp [hx', hy'])
  · have hz' : ((z : ℝ)) ^ 2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hz)
    have hs : Real.sqrt 2 = (((x ^ 2 + y ^ 2 : ℤ) : ℚ) / ((z ^ 2 : ℤ) : ℚ) : ℚ) := by
      push_cast
      field_simp
      linarith
    exact irrational_sqrt_two ⟨_, hs.symm⟩

/-- The matrix X = [[0, -1, 1], [1, 0, 0], [1, 0, 0]] is nilpotent, X^3 = 0, and the unipotent
u(s) = I + s X + (s^2 / 2) X^2 keeps the form x^2 + y^2 - w^2 unchanged for every real s. -/
theorem unipotent_preserves_form :
    nilX * nilX * nilX = 0 ∧ ∀ (s : ℝ) (v : Fin 3 → ℝ), formQ0 (unipotentU s *ᵥ v) = formQ0 v := by
  have h3 : nilX * nilX * nilX = 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [nilX, Matrix.mul_apply, Fin.sum_univ_three]
  refine ⟨h3, fun s v => ?_⟩
  simp only [formQ0, unipotentU, nilX, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
    Matrix.add_apply, Matrix.smul_apply, Matrix.mul_apply, Matrix.one_apply]
  simp
  ring

-- By hand: 93^2 + 155^2 = 32674 and 152^2 = 23104.
example : (93 : ℤ) ^ 2 + 155 ^ 2 = 32674 := by norm_num
example : (152 : ℤ) ^ 2 = 23104 := by norm_num
-- The rational form x^2 + y^2 - 2z^2 as a whole-number matrix: Q(1, 1, 1) = 0 and Q(1, 0, 0) = 1.
example : (![1, 1, 1] ⬝ᵥ !![1, 0, 0; 0, 1, 0; 0, 0, -2] *ᵥ ![1, 1, 1] : ℤ) = 0 := by decide
example : (![1, 0, 0] ⬝ᵥ !![1, 0, 0; 0, 1, 0; 0, 0, -2] *ᵥ ![1, 0, 0] : ℤ) = 1 := by decide
-- Genus 3: area 4 pi (3 - 1) over triangle area pi / 42 is 336 triangles.
example : 4 * (3 - 1) * 42 = 336 := by norm_num

#print axioms rational_form_values_gap
#print axioms sqrt_two_form_ne_zero
#print axioms unipotent_preserves_form
