-- Semiperfect rings and projective covers: idempotents lift modulo a nilpotent Jacobson radical, the step 3e^2 - 2e^3 squares the error, and a submodule inside J times a finitely generated module is superfluous.
import Mathlib.RingTheory.Idempotents
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NoncommRing

open Matrix

/-- Idempotents lift modulo a nilpotent Jacobson radical: if the Jacobson radical `J` of a ring
`R` (with a 1, multiplication not assumed commutative) is nilpotent, then every complete set of
orthogonal idempotents `ē₁, …, ēₙ` of `R/J` (idempotents with `ēᵢ ēⱼ = 0` for `i ≠ j` adding up
to 1) is the image of a complete set of orthogonal idempotents `e₁, …, eₙ` of `R`, so
`1 = e₁ + ⋯ + eₙ` in `R`. -/
theorem complete_orthogonal_idempotents_lift_mod_nilpotent_jacobson
    {R : Type*} [Ring R] (hJ : IsNilpotent (Ring.jacobson R))
    {ι : Type*} [Fintype ι] {ebar : ι → R ⧸ Ring.jacobson R}
    (he : CompleteOrthogonalIdempotents ebar) :
    ∃ e : ι → R, CompleteOrthogonalIdempotents e ∧
      ∀ i, Ideal.Quotient.mk (Ring.jacobson R) (e i) = ebar i := by
  have hnil : ∀ x ∈ RingHom.ker (Ideal.Quotient.mk (Ring.jacobson R)), IsNilpotent x := by
    intro x hx
    rw [Ideal.mk_ker] at hx
    obtain ⟨n, hn⟩ := hJ
    refine ⟨n, ?_⟩
    have : x ^ n ∈ Ring.jacobson R ^ n := Ideal.pow_mem_pow hx n
    rw [hn] at this
    simpa using this
  obtain ⟨e, h₁, h₂⟩ := CompleteOrthogonalIdempotents.lift_of_isNilpotent_ker
    (Ideal.Quotient.mk (Ring.jacobson R)) hnil he
    (fun i => Ideal.Quotient.mk_surjective (ebar i))
  exact ⟨e, h₁, fun i => congr_fun h₂ i⟩

/-- The lifting step squares the error: for any element `e` of any ring, the new element
`e' = 3e² - 2e³` satisfies `e' - e = -(e² - e)(2e - 1)` and
`e'² - e' = (e² - e)² (4e² - 4e - 3)`. -/
theorem lifting_step_squares_error {R : Type*} [Ring R] (e : R) :
    (3 * e ^ 2 - 2 * e ^ 3) - e = -((e ^ 2 - e) * (2 * e - 1)) ∧
    (3 * e ^ 2 - 2 * e ^ 3) ^ 2 - (3 * e ^ 2 - 2 * e ^ 3) =
      (e ^ 2 - e) ^ 2 * (4 * e ^ 2 - 4 * e - 3) := by
  constructor <;> noncomm_ring

/-- Nakayama's lemma for covers: if `P` is a finitely generated module over a ring `R` with
Jacobson radical `J`, then every submodule `K` of `J P` is superfluous: `K + L = P` forces
`L = P`. -/
theorem superfluous_of_le_jacobson_smul {R P : Type*} [Ring R] [AddCommGroup P] [Module R P]
    [Module.Finite R P] {K : Submodule R P}
    (hK : K ≤ Ring.jacobson R • (⊤ : Submodule R P)) :
    ∀ L : Submodule R P, K ⊔ L = ⊤ → L = ⊤ := by
  intro L hKL
  by_contra hL
  obtain ⟨L', hL', hLL'⟩ := (eq_top_or_exists_le_coatom L).resolve_left hL
  have hKJ : K ≤ Module.jacobson R P := hK.trans (Ring.jacobson_smul_top_le R P)
  have hK' : K ≤ L' := hKJ.trans (sInf_le hL')
  exact hL'.1 (top_le_iff.mp (hKL ▸ sup_le hK' hLL'))

/-! The card's whole-number worked examples. -/

-- In Z/36 (where J = 6Z/36 and J^2 = 0), one step from 3 gives 3*9 - 2*27 = -27 = 9, an idempotent.
example : (3 * 3 ^ 2 - 2 * 3 ^ 3 : ℤ) = -27 := by norm_num
example : (3 * 3 ^ 2 - 2 * 3 ^ 3 : ZMod 36) = 9 ∧ (9 * 9 : ZMod 36) = 9 := by decide

-- Brute search: the idempotents of Z/36 are 0, 1, 9, 28, and only 9 is 3 mod 6; 9 = 1 mod 4, 9 = 0 mod 9.
example : (Finset.univ.filter fun x : ZMod 36 => x * x = x) = {0, 1, 9, 28} := by decide
example : (Finset.univ.filter fun x : ZMod 36 => x * x = x ∧ x.val % 6 = 3) = {9} := by decide
example : 9 % 4 = 1 ∧ 9 % 9 = 0 := by decide

-- The error identity at t = -5, ..., 5, as the code checks it.
example : ∀ t ∈ Finset.Icc (-5 : ℤ) 5,
    (3 * t ^ 2 - 2 * t ^ 3) ^ 2 - (3 * t ^ 2 - 2 * t ^ 3) = (t ^ 2 - t) ^ 2 * (4 * t ^ 2 - 4 * t - 3) := by
  decide

-- In Z_(6), the step from 3 in the integers gives 3, -27, 41553, with errors divisible by 6, 6^2, 6^4, never 0.
example : (3 * (-27) ^ 2 - 2 * (-27) ^ 3 : ℤ) = 41553 := by norm_num
example : (3 ^ 2 - 3 : ℤ) = 6 ∧ (6 : ℤ) ^ 2 ∣ (-27) ^ 2 - (-27) ∧ (6 : ℤ) ^ 4 ∣ 41553 ^ 2 - 41553 ∧
    (41553 ^ 2 - 41553 : ℤ) ≠ 0 := by norm_num

-- In T_2(Q), [[1, 5], [0, 0]] is another idempotent lift of (1, 0), conjugate to e11 by u = [[1, -5], [0, 1]].
example : !![(1 : ℚ), 5; 0, 0] * !![1, 5; 0, 0] = !![1, 5; 0, 0] := by
  rw [Matrix.mul_fin_two]; norm_num
example : !![(1 : ℚ), -5; 0, 1] * !![1, 0; 0, 0] * !![1, 5; 0, 1] = !![1, 5; 0, 0] ∧
    !![(1 : ℚ), -5; 0, 1] * !![1, 5; 0, 1] = 1 := by
  rw [Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.one_fin_two]; norm_num

-- In M_2(Z_5): x = [[1, 1], [5, 0]] has x^2 - x = 5 I, so x is idempotent modulo 5.
example : !![(1 : ℤ), 1; 5, 0] * !![1, 1; 5, 0] - !![1, 1; 5, 0] = !![5, 0; 0, 5] := by
  decide

-- The 5-adic limit modulo 625 is [[71, 141], [80, 555]]: idempotent mod 625, and [[1, 1], [0, 0]] mod 5.
example : !![(71 : ZMod 625), 141; 80, 555] * !![71, 141; 80, 555] = !![71, 141; 80, 555] := by
  decide
example : (71 % 5, 141 % 5, 80 % 5, 555 % 5) = (1, 1, 0, 0) := by decide

-- The same idempotent modulo 5^16, and the Hensel root r1 = 18191728356 of t^2 - t - 5 modulo 5^16.
example : !![(102591533196 : ZMod (5 ^ 16)), 52595175766; 110387988205, 49996357430] *
    !![102591533196, 52595175766; 110387988205, 49996357430] =
    !![102591533196, 52595175766; 110387988205, 49996357430] := by
  decide
example : (18191728356 ^ 2 - 18191728356 - 5 : ℤ) % 5 ^ 16 = 0 := by norm_num

-- 21, the discriminant of t^2 - t - 5, is not a square, so the 5-adic idempotent is not rational.
example : ∀ k < 21, k * k ≠ 21 := by decide

-- Z -> Z/2 is no cover: 3 * 1 - 2 * 1 = 1, so 2Z + 3Z = Z although 3Z is not Z.
example : (3 * 1 - 2 * 1 : ℤ) = 1 := by norm_num

#print axioms complete_orthogonal_idempotents_lift_mod_nilpotent_jacobson
#print axioms lifting_step_squares_error
#print axioms superfluous_of_le_jacobson_smul
