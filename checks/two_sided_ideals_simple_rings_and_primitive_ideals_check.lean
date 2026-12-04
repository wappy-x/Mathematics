-- Two-sided ideals and simple rings: every two-sided ideal of a matrix ring is the matrices over one ideal, matrices over a division ring form a simple ring, and Jacobson's density theorem holds on every simple module.
import Mathlib.LinearAlgebra.Matrix.Ideal
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.NormNum
import Mathlib.LinearAlgebra.Basis.VectorSpace

open Matrix

/-- Every two-sided ideal `K` of the n by n matrix ring over a ring `R` with 1 is `M_n(I)`
for a two-sided ideal `I` of `R`: a matrix lies in `K` exactly when all its entries lie in `I`. -/
theorem two_sided_ideal_of_matrix_ring_is_matrices_over_an_ideal {R : Type*} [Ring R] (n : ℕ)
    (K : TwoSidedIdeal (Matrix (Fin n) (Fin n) R)) :
    ∃ I : TwoSidedIdeal R, ∀ A : Matrix (Fin n) (Fin n) R, A ∈ K ↔ ∀ i j, A i j ∈ I := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨⊥, fun A => ?_⟩
    have hA : A = 0 := Subsingleton.elim _ _
    subst hA
    simp only [K.zero_mem, true_iff]
    intro i; exact i.elim0
  · have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    refine ⟨TwoSidedIdeal.equivMatrix.symm K, fun A => ?_⟩
    conv_lhs => rw [← TwoSidedIdeal.equivMatrix.apply_symm_apply K]
    rfl

/-- Over a division ring `D`, the n by n matrix ring with n ≥ 1 is simple: its only two-sided
ideals are 0 and the whole ring, and these differ. -/
theorem matrix_ring_over_division_ring_is_simple (D : Type*) [DivisionRing D] (n : ℕ)
    (hn : 0 < n) : IsSimpleRing (Matrix (Fin n) (Fin n) D) := by
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  infer_instance

/-- Jacobson's density theorem: let `M` be a simple left `R`-module and `D = End_R(M)`.
For every list `x₁, …, xₙ` in `M` that is independent over `D` and every list of targets
`y₁, …, yₙ` in `M`, some `r` in `R` has `r xᵢ = yᵢ` for every i. -/
theorem jacobson_density_on_simple_module {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    [IsSimpleModule R M] {n : ℕ} (x : Fin n → M) (hx : LinearIndependent (Module.End R M) x)
    (y : Fin n → M) : ∃ r : R, ∀ i, r • x i = y i := by
  classical
  let f₀ : Submodule.span (Module.End R M) (Set.range x) →ₗ[Module.End R M] M :=
    (Finsupp.linearCombination (Module.End R M) y) ∘ₗ hx.repr
  obtain ⟨g, hg⟩ := LinearMap.exists_extend f₀
  have hgx : ∀ i, g (x i) = y i := by
    intro i
    have h1 := congrArg (fun h => h ⟨x i, Submodule.subset_span ⟨i, rfl⟩⟩) hg
    simp only [LinearMap.comp_apply, Submodule.subtype_apply, f₀] at h1
    rw [h1, hx.repr_eq_single i _ rfl, Finsupp.linearCombination_single, one_smul]
  obtain ⟨r, hr⟩ := jacobson_density g (Finset.univ.image x)
  exact ⟨r, fun i => by rw [← hgx i, hr _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))]⟩

-- The left ideal of matrices with second column 0 leaks on the right.
example : !![(1 : ℚ), 0; 0, 0] * !![0, 1; 0, 0] = !![0, 1; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

-- N = E12 squares to zero, yet E21 N + N E21 is the identity.
example : !![(0 : ℚ), 1; 0, 0] * !![0, 1; 0, 0] = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(0 : ℚ), 0; 1, 0] * !![0, 1; 0, 0] + !![0, 1; 0, 0] * !![0, 0; 1, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

-- A = [[6, 10], [0, 15]] in M_2(Z): E11 A E11 = 6 E11, E11 A E21 = 10 E11, E12 A E21 = 15 E11.
example : !![(1 : ℤ), 0; 0, 0] * !![6, 10; 0, 15] * !![1, 0; 0, 0] = !![6, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(1 : ℤ), 0; 0, 0] * !![6, 10; 0, 15] * !![0, 0; 1, 0] = !![10, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(0 : ℤ), 1; 0, 0] * !![6, 10; 0, 15] * !![0, 0; 1, 0] = !![15, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

-- 6 + 10 - 15 = 1 gives E11, and E11 + E21 E11 E12 is the identity; det A = 90.
example : !![(6 : ℤ), 0; 0, 0] + !![10, 0; 0, 0] - !![15, 0; 0, 0] = !![1, 0; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num

example : !![(1 : ℤ), 0; 0, 0] + !![0, 0; 1, 0] * !![1, 0; 0, 0] * !![0, 1; 0, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : Matrix.det !![(6 : ℤ), 10; 0, 15] = 90 := by
  norm_num [Matrix.det_fin_two]

-- In T_2(Q), N r N = 0 for every upper triangular r, so T_2(Q) is not semiprime.
example (a b c : ℚ) : !![(0 : ℚ), 1; 0, 0] * !![a, b; 0, c] * !![0, 1; 0, 0] = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- Density by hand: r1 = [[4, -3], [0, 0]] kills (3, 4) and sends (1, 2) to (-2, 0);
-- r2 = [[2, -1], [0, 0]] kills (1, 2) and sends (3, 4) to (2, 0).
example : !![(4 : ℚ), -3; 0, 0] *ᵥ ![3, 4] = ![0, 0] ∧ !![(4 : ℚ), -3; 0, 0] *ᵥ ![1, 2] = ![-2, 0] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

example : !![(2 : ℚ), -1; 0, 0] *ᵥ ![1, 2] = ![0, 0] ∧ !![(2 : ℚ), -1; 0, 0] *ᵥ ![3, 4] = ![2, 0] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

-- s1 r1 + s2 r2 = [[-3, 4], [-4, 5]], which sends (1, 2) to (5, 6) and (3, 4) to (7, 8).
example : !![(-5 / 2 : ℚ), 0; -3, 0] * !![4, -3; 0, 0] + !![7 / 2, 0; 4, 0] * !![2, -1; 0, 0]
    = !![-3, 4; -4, 5] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_fin_two]

example : !![(-3 : ℚ), 4; -4, 5] *ᵥ ![1, 2] = ![5, 6] ∧ !![(-3 : ℚ), 4; -4, 5] *ᵥ ![3, 4] = ![7, 8] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_two]

#print axioms two_sided_ideal_of_matrix_ring_is_matrices_over_an_ideal
#print axioms matrix_ring_over_division_ring_is_simple
#print axioms jacobson_density_on_simple_module
