-- The Weyl algebra: over a field of characteristic 0 no nonzero finite-dimensional space carries maps X and D with DX - XD = 1, the rule dx - xd = 1 gives d x^n = x^n d + n x^(n-1), and in characteristic p it makes x^p commute with d.
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NoncommRing

open Polynomial

/-- Over a field of characteristic 0 the Weyl algebra has no nonzero finite-dimensional
modules: if linear maps X and D on a finite-dimensional vector space satisfy DX - XD = 1,
the space is zero. -/
theorem weyl_no_nonzero_finite_dimensional_module {k V : Type*} [Field k] [CharZero k]
    [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (X D : Module.End k V) (h : D * X - X * D = 1) : Subsingleton V := by
  have htr := congrArg (LinearMap.trace k V) h
  rw [map_sub, LinearMap.trace_mul_comm k D X, sub_self, LinearMap.trace_one] at htr
  have h0 : Module.finrank k V = 0 := by exact_mod_cast htr.symm
  exact Module.finrank_zero_iff.mp h0

/-- The reordering rule: in any ring where d x - x d = 1, pushing d past x^n gives
d x^n = x^n d + n x^(n-1). -/
theorem weyl_d_mul_x_pow {A : Type*} [Ring A] (x d : A) (h : d * x - x * d = 1) (n : ℕ) :
    d * x ^ n = x ^ n * d + (n : A) * x ^ (n - 1) := by
  have key : ∀ m : ℕ, d * x ^ (m + 1) = x ^ (m + 1) * d + ((m + 1 : ℕ) : A) * x ^ m := by
    intro m
    induction m with
    | zero =>
      have : d * x = x * d + 1 := by rw [← h]; abel
      simpa using this
    | succ m ih =>
      have hdx : d * x = x * d + 1 := by rw [← h]; abel
      rw [pow_succ, ← mul_assoc, ih, add_mul, mul_assoc, hdx, mul_add, ← mul_assoc, ← pow_succ,
        mul_one, mul_assoc, ← pow_succ]
      push_cast
      simp only [add_mul, one_mul]
      abel
  cases n with
  | zero => simp
  | succ m => simpa using key m

/-- In characteristic p the rule d x - x d = 1 makes x^p commute with d, so x^p is central. -/
theorem weyl_x_pow_char_commutes {A : Type*} [Ring A] (p : ℕ) [CharP A p] (x d : A)
    (h : d * x - x * d = 1) : d * x ^ p = x ^ p * d := by
  have := weyl_d_mul_x_pow x d h p
  rw [CharP.cast_eq_zero, zero_mul, add_zero] at this
  exact this

/-- As operators on ℚ[x]: d(x^3 f) = 3x^2 f + x^3 f' with f = 2 + x gives 4x^3 + 6x^2. -/
example : derivative ((X : ℚ[X]) ^ 3 * (2 + X)) = 4 * X ^ 3 + 6 * X ^ 2 := by
  simp [derivative_mul, C_ofNat]
  ring

/-- d^2 x^3 = x^3 d^2 + 6x^2 d + 6x in any ring with d x - x d = 1. -/
example {A : Type*} [Ring A] (x d : A) (h : d * x - x * d = 1) :
    d ^ 2 * x ^ 3 = x ^ 3 * d ^ 2 + 6 * x ^ 2 * d + 6 * x := by
  have h3 := weyl_d_mul_x_pow x d h 3
  have h2 := weyl_d_mul_x_pow x d h 2
  norm_num at h3 h2
  rw [sq d, mul_assoc, h3, mul_add, ← mul_assoc, h3, ← mul_assoc, (Commute.ofNat_right d 3).eq, mul_assoc, h2]
  noncomm_ring

/-- The bracket chain from x^2 d + x: [d, x^2 d + x] = 2xd + 1. -/
example {A : Type*} [Ring A] (x d : A) (h : d * x - x * d = 1) :
    d * (x ^ 2 * d + x) - (x ^ 2 * d + x) * d = 2 * x * d + 1 := by
  have h2 := weyl_d_mul_x_pow x d h 2
  norm_num at h2
  have hdx : d * x = x * d + 1 := by rw [← h]; abel
  rw [mul_add, ← mul_assoc, h2, hdx]
  noncomm_ring

/-- The F_3 example: on F_3[x]/(x^3) with basis 1, x, x^2, multiplication by x and
differentiation satisfy DX - XD = I, with X^3 = D^3 = 0 and trace I = 0. -/
example :
    let Xm : Matrix (Fin 3) (Fin 3) (ZMod 3) := !![0, 0, 0; 1, 0, 0; 0, 1, 0]
    let Dm : Matrix (Fin 3) (Fin 3) (ZMod 3) := !![0, 1, 0; 0, 0, 2; 0, 0, 0]
    Dm * Xm - Xm * Dm = 1 ∧ Xm ^ 3 = 0 ∧ Dm ^ 3 = 0 ∧ Matrix.trace (1 : Matrix (Fin 3) (Fin 3) (ZMod 3)) = 0 := by
  intro Xm Dm
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Over F_2 exactly 24 pairs of 2 by 2 matrices satisfy DX - XD = I. -/
example :
    (Finset.univ.filter (fun P : Matrix (Fin 2) (Fin 2) (ZMod 2) × Matrix (Fin 2) (Fin 2) (ZMod 2) =>
      P.2 * P.1 - P.1 * P.2 = 1)).card = 24 := by
  decide

/-- The words x^i d^j with i + j ≤ 10 number (10 + 1)(10 + 2)/2 = 66. -/
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 10)).card = 66 := by
  decide

#print axioms weyl_no_nonzero_finite_dimensional_module
#print axioms weyl_d_mul_x_pow
#print axioms weyl_x_pow_char_commutes
