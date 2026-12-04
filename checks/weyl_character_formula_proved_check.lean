-- Weyl's character formula, proved: Weyl's denominator identity for U(n) as an alternating sum over all reorderings, the SU(2) character formula and SU(2) orthonormality under Weyl's weight, with the card's worked numbers.
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open Finset Real

theorem prod_Ioi_rev {R : Type*} [CommMonoid R] (n : ℕ) (g : Fin n → Fin n → R) :
    ∏ i : Fin n, ∏ j ∈ Ioi i, g i j = ∏ i : Fin n, ∏ j ∈ Ioi i, g (Fin.rev j) (Fin.rev i) := by
  have key : ∀ g : Fin n → Fin n → R, ∏ i : Fin n, ∏ j ∈ Ioi i, g i j =
      ∏ p ∈ univ.filter (fun p : Fin n × Fin n => p.1 < p.2), g p.1 p.2 := by
    intro g
    rw [Finset.prod_finset_product _ univ (fun i => Ioi i)]
    simp
  rw [key, key]
  refine Finset.prod_nbij' (fun p => (Fin.rev p.2, Fin.rev p.1)) (fun p => (Fin.rev p.2, Fin.rev p.1)) ?_ ?_ ?_ ?_ ?_
  · intro p hp; simp at hp ⊢; exact hp
  · intro p hp; simp at hp ⊢; exact hp
  · intro p _; simp
  · intro p _; simp
  · intro p _; simp

theorem integral_cos_int_mul (k : ℤ) (hk : k ≠ 0) :
    ∫ θ in (0 : ℝ)..π, cos ((k : ℝ) * θ) = 0 := by
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk
  rw [intervalIntegral.integral_comp_mul_left (fun x => cos x) hk', integral_cos]
  simp [sin_int_mul_pi]

theorem sum_perm_eq_det {R : Type*} [CommRing R] (n : ℕ) (f : Fin n → Fin n → R) :
    ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • ∏ i : Fin n, f i (σ i) = (Matrix.of f).det := by
  rw [← Matrix.det_transpose, Matrix.det_apply]
  rfl

theorem integral_cos_nat_mul (k : ℕ) (hk : k ≠ 0) :
    ∫ θ in (0 : ℝ)..π, cos ((k : ℝ) * θ) = 0 := by
  simpa using integral_cos_int_mul (k : ℤ) (by omega)

theorem integral_cos_comb (a b c d : ℝ) :
    ∫ θ in (0 : ℝ)..π, (a + b * cos (2 * θ) + c * cos (4 * θ) + d * cos (6 * θ)) = a * π := by
  have h2 : ∫ θ in (0 : ℝ)..π, cos (2 * θ) = 0 := by simp
  have h4 : ∫ θ in (0 : ℝ)..π, cos (4 * θ) = 0 := by simpa using integral_cos_nat_mul 4 (by norm_num)
  have h6 : ∫ θ in (0 : ℝ)..π, cos (6 * θ) = 0 := by simpa using integral_cos_nat_mul 6 (by norm_num)
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul, h2, h4, h6]
  simp
  ring

/-- **Weyl's denominator identity for `U(n)`.** For the diagonal entries `z 0, ..., z (n-1)` of a
member of the torus of `U(n)` (taken in any commutative ring, so the identity holds as polynomials),
`ρ` shifted to `(n - 1, n - 2, ..., 0)`, the alternating sum of `ρ` over the Weyl group, which is
every reordering `σ` with its sign `ε(σ)`, equals the product over positive roots, which is the
Vandermonde product `∏_{i < j} (z i - z j)`:
`∑_σ ε(σ) ∏_i z_i ^ (n - 1 - σ(i)) = ∏_{i < j} (z_i - z_j)`. -/
theorem weyl_denominator_identity_unitary {R : Type*} [CommRing R] (n : ℕ) (z : Fin n → R) :
    ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • ∏ i : Fin n, z i ^ (n - 1 - (σ i : ℕ)) =
      ∏ i : Fin n, ∏ j ∈ Ioi i, (z i - z j) := by
  set w : Fin n → R := fun i => z (Fin.rev i) with hw
  have h1 : ∏ i : Fin n, ∏ j ∈ Ioi i, (z i - z j) = (Matrix.vandermonde w).det := by
    rw [Matrix.det_vandermonde, prod_Ioi_rev]
  have h2 : (Matrix.vandermonde w).det =
      ∑ τ : Equiv.Perm (Fin n), Equiv.Perm.sign τ • ∏ i : Fin n, w i ^ (τ i : ℕ) := by
    rw [← Matrix.det_transpose, Matrix.det_apply]
    simp [Matrix.vandermonde_apply]
  rw [h1, h2, ← (Fin.revPerm.permCongr).sum_comp]
  refine Finset.sum_congr rfl fun σ _ => ?_
  congr 1
  · simp only [Equiv.permCongr]
    simp
  · rw [← Equiv.prod_comp Fin.revPerm]
    refine Finset.prod_congr rfl fun i _ => ?_
    simp [hw, Fin.val_rev]
    have := (σ i).isLt
    congr 1
    omega

/-- **Weyl's character formula for `SU(2)`.** The spin-`n/2` character, read off its `n + 1`
weights as `χ_n(θ) = ∑_{k=0}^{n} cos((n - 2k) θ)`, times the Weyl denominator `sin θ`, is the
alternating sum `sin((n + 1) θ)`; so `χ_n = sin((n + 1) θ) / sin θ` wherever `sin θ ≠ 0`, and the
product form holds at every angle. -/
theorem su2_character_formula (n : ℕ) (θ : ℝ) :
    (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) * sin θ = sin ((n + 1) * θ) := by
  set f : ℕ → ℝ := fun k => sin (((n : ℝ) - 2 * k + 1) * θ) with hf
  have hterm : ∀ k : ℕ, cos (((n : ℝ) - 2 * k) * θ) * sin θ = (f k - f (k + 1)) / 2 := by
    intro k
    simp only [hf]
    have e1 : ((n : ℝ) - 2 * k + 1) * θ = ((n : ℝ) - 2 * k) * θ + θ := by ring
    have e2 : ((n : ℝ) - 2 * ((k + 1 : ℕ) : ℝ) + 1) * θ = ((n : ℝ) - 2 * k) * θ - θ := by
      push_cast; ring
    rw [e1, e2, sin_add, sin_sub]
    ring
  rw [Finset.sum_mul, Finset.sum_congr rfl (fun k _ => hterm k), ← Finset.sum_div,
    Finset.sum_range_sub']
  simp only [hf]
  have e3 : ((n : ℝ) - 2 * ((n + 1 : ℕ) : ℝ) + 1) * θ = -((n + 1) * θ) := by push_cast; ring
  rw [e3, sin_neg]
  push_cast
  ring_nf

/-- **The `SU(2)` characters are orthonormal under Weyl's weight.** Averaging the product of the
spin-`m/2` and spin-`n/2` characters over `SU(2)` by Weyl's integration formula, against the weight
`(2/π) sin² θ` on `[0, π]`, gives 1 when `m = n` and 0 otherwise. -/
theorem su2_characters_orthonormal_weyl_weight (m n : ℕ) :
    (2 / π) * ∫ θ in (0 : ℝ)..π, sin θ ^ 2 *
        (∑ k ∈ range (m + 1), cos (((m : ℝ) - 2 * k) * θ)) *
        (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) =
      if m = n then 1 else 0 := by
  have hpt : ∀ θ : ℝ, sin θ ^ 2 *
        (∑ k ∈ range (m + 1), cos (((m : ℝ) - 2 * k) * θ)) *
        (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) =
      (cos ((((m : ℤ) - n : ℤ) : ℝ) * θ) - cos ((((m : ℤ) + n + 2 : ℤ) : ℝ) * θ)) / 2 := by
    intro θ
    have hm := su2_character_formula m θ
    have hn := su2_character_formula n θ
    have : sin θ ^ 2 *
        (∑ k ∈ range (m + 1), cos (((m : ℝ) - 2 * k) * θ)) *
        (∑ k ∈ range (n + 1), cos (((n : ℝ) - 2 * k) * θ)) =
        sin ((m + 1) * θ) * sin ((n + 1) * θ) := by
      rw [← hm, ← hn]; ring
    rw [this]
    have a1 : (((m : ℤ) - n : ℤ) : ℝ) * θ = (m + 1) * θ - (n + 1) * θ := by push_cast; ring
    have a2 : (((m : ℤ) + n + 2 : ℤ) : ℝ) * θ = (m + 1) * θ + (n + 1) * θ := by push_cast; ring
    rw [a1, a2, cos_sub, cos_add]
    ring
  simp_rw [hpt]
  rw [intervalIntegral.integral_div, intervalIntegral.integral_sub
    (Continuous.intervalIntegrable (by fun_prop) _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  rw [integral_cos_int_mul ((m : ℤ) + n + 2) (by omega)]
  split_ifs with h
  · subst h
    simp
  · rw [integral_cos_int_mul ((m : ℤ) - n) (by omega)]
    simp

-- Denominator identity at z = (1, 2, 3): the sum over 6 reorderings is (1 - 2)(1 - 3)(2 - 3) = -2.
example : ∑ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign σ • ∏ i : Fin 3, (![1, 2, 3] i : ℤ) ^ (2 - (σ i : ℕ)) = -2 := by
  rw [weyl_denominator_identity_unitary 3 ![1, 2, 3]]
  decide
-- Denominator identity at z = (1, 2, 3, 4): both sides 12.
example : ∑ σ : Equiv.Perm (Fin 4), Equiv.Perm.sign σ • ∏ i : Fin 4, (![1, 2, 3, 4] i : ℤ) ^ (3 - (σ i : ℕ)) = 12 := by
  rw [weyl_denominator_identity_unitary 4 ![1, 2, 3, 4]]
  decide
-- Denominator identity at z = (2, 3, 5, 7): both sides 240.
example : ∑ σ : Equiv.Perm (Fin 4), Equiv.Perm.sign σ • ∏ i : Fin 4, (![2, 3, 5, 7] i : ℤ) ^ (3 - (σ i : ℕ)) = 240 := by
  rw [weyl_denominator_identity_unitary 4 ![2, 3, 5, 7]]
  decide
-- The 8 of SU(3) as U(3)'s λ = (2, 1, 0) at z = (1, 2, 3): the alternating sum of λ + ρ = (4, 2, 0)
-- is 60 times the alternating sum of ρ = (2, 1, 0), so Weyl's ratio is 60.
example : ∑ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign σ • ∏ i : Fin 3, (![1, 2, 3] i : ℤ) ^ (![4, 2, 0] (σ i)) =
    60 * ∑ σ : Equiv.Perm (Fin 3), Equiv.Perm.sign σ • ∏ i : Fin 3, (![1, 2, 3] i : ℤ) ^ (![2, 1, 0] (σ i)) := by
  rw [sum_perm_eq_det 3 (fun i j => (![1, 2, 3] i : ℤ) ^ (![4, 2, 0] j)),
    sum_perm_eq_det 3 (fun i j => (![1, 2, 3] i : ℤ) ^ (![2, 1, 0] j)),
    Matrix.det_fin_three, Matrix.det_fin_three]
  simp
-- The same 60 from the 8 weights: (2 + Σ_{i ≠ j} z_i / z_j) × det = 10 × 6.
example : (2 + (1 / 2 + 1 / 3 + 2 / 1 + 2 / 3 + 3 / 1 + 3 / 2) : ℚ) * (1 * 2 * 3) = 60 := by
  norm_num
-- Spin 1: the weights 1 + 2 cos 2θ times sin θ give sin 3θ.
example (θ : ℝ) : (1 + 2 * cos (2 * θ)) * sin θ = sin (3 * θ) := by
  rw [show 3 * θ = 2 * θ + θ by ring, sin_add, sin_two_mul, cos_two_mul]
  ring
-- Spin 1 has norm 1 under Weyl's weight (2/π) sin² θ.
example : (2 / π) * ∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (1 + 2 * cos (2 * θ)) ^ 2 = 1 := by
  have hχ : ∀ θ : ℝ, ∑ k ∈ range (2 + 1), cos ((((2 : ℕ) : ℝ) - 2 * k) * θ) = 1 + 2 * cos (2 * θ) := by
    intro θ
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    push_cast
    have : ((2 : ℝ) - 2 * 2) * θ = -(2 * θ) := by ring
    rw [this, cos_neg]
    ring_nf
    simp
    ring
  have h := su2_characters_orthonormal_weyl_weight 2 2
  simp only [hχ] at h
  have e : (∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (1 + 2 * cos (2 * θ)) ^ 2) =
      ∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (1 + 2 * cos (2 * θ)) * (1 + 2 * cos (2 * θ)) := by
    congr 1
    funext θ
    ring
  rw [e, h]
  simp
-- The usual mistake: the flat weight 1/π gives spin 1 norm 3, the squared multiplicities 1 + 1 + 1.
example : (1 / π) * ∫ θ in (0 : ℝ)..π, (1 + 2 * cos (2 * θ)) ^ 2 = 3 := by
  have hpt : ∀ θ : ℝ, (1 + 2 * cos (2 * θ)) ^ 2 =
      3 + 4 * cos (2 * θ) + 2 * cos (4 * θ) + 0 * cos (6 * θ) := by
    intro θ
    rw [show 4 * θ = 2 * (2 * θ) by ring, cos_two_mul (2 * θ)]
    ring
  simp_rw [hpt]
  rw [integral_cos_comb]
  field_simp
-- Four spin-1/2 particles: the average of (2 cos θ)^4 under Weyl's weight is 2 spin-0 states.
example : (2 / π) * ∫ θ in (0 : ℝ)..π, sin θ ^ 2 * (2 * cos θ) ^ 4 = 2 := by
  have hpt : ∀ θ : ℝ, sin θ ^ 2 * (2 * cos θ) ^ 4 =
      1 + (1 / 2) * cos (2 * θ) + (-1) * cos (4 * θ) + (-1 / 2) * cos (6 * θ) := by
    intro θ
    rw [show 6 * θ = 3 * (2 * θ) by ring, cos_three_mul, show 4 * θ = 2 * (2 * θ) by ring,
      cos_two_mul (2 * θ), cos_two_mul θ, sin_sq]
    ring
  simp_rw [hpt]
  rw [integral_cos_comb]
  field_simp
-- A fair random turn of space is under 90° with chance 2 × (2/π) ∫_0^{π/4} sin² θ dθ = 1/2 - 1/π.
example : 2 * ((2 / π) * ∫ θ in (0 : ℝ)..(π / 4), sin θ ^ 2) = 1 / 2 - 1 / π := by
  rw [integral_sin_sq]
  simp only [sin_zero, cos_zero, sin_pi_div_four, cos_pi_div_four]
  have h2 : (√2 / 2) * (√2 / 2) = (1 / 2 : ℝ) := by
    rw [div_mul_div_comm, Real.mul_self_sqrt (by norm_num)]; norm_num
  rw [h2]
  field_simp
  ring

#print axioms prod_Ioi_rev
#print axioms integral_cos_int_mul
#print axioms sum_perm_eq_det
#print axioms integral_cos_nat_mul
#print axioms integral_cos_comb
#print axioms weyl_denominator_identity_unitary
#print axioms su2_character_formula
#print axioms su2_characters_orthonormal_weyl_weight
