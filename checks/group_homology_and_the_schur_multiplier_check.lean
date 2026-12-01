-- Group homology and the Schur multiplier: H_1(G, Z) of any group is its abelianisation, H_2(G, Z) of a finite cyclic group is 0, the commutator identity behind Hopf's upper bound holds in every group, and the card's whole-number counts are exact.
import Mathlib.RepresentationTheory.Homological.GroupHomology.LowDegree
import Mathlib.RepresentationTheory.Homological.GroupHomology.FiniteCyclic
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Algebra.Group.Commutator
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.GroupTheory.Perm.Sign

open scoped commutatorElement

/-- H_1 is the abelianisation: for every group G, the first homology of G with coefficients
in the integers, acted on trivially, is G made commutative, G / [G, G].
(Mathlib's `groupHomology` is computed from the bar complex; `groupHomologyIsoTor` identifies it
with Tor over the group ring, the card's definition.) -/
theorem groupHomology_one_trivial_int_equiv_abelianization (G : Type) [Group G] :
    Nonempty (groupHomology.H1 (Rep.trivial ℤ G ℤ) ≃+ Additive (Abelianization G)) := by
  exact ⟨(groupHomology.H1AddEquivOfIsTrivial (Rep.trivial ℤ G ℤ)).trans
    (TensorProduct.rid ℤ (Additive (Abelianization G))).toAddEquiv⟩

/-- A cyclic group has no Schur multiplier: for a finite cyclic group G, the second homology
H_2(G, Z) with trivial integer coefficients is 0. -/
theorem groupHomology_two_trivial_int_isZero_of_isCyclic (G : Type) [Group G] [Finite G]
    [IsCyclic G] :
    CategoryTheory.Limits.IsZero (groupHomology (Rep.trivial ℤ G ℤ) 2) := by
  classical
  let : CommGroup G := IsCyclic.commGroup
  let : Fintype G := Fintype.ofFinite G
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := G)
  have e := Rep.FiniteCyclicGroup.groupHomologyIsoEven (Rep.trivial ℤ G ℤ) g hg 2 (by decide)
  refine e.isZero_iff.mpr ?_
  rw [← CategoryTheory.ShortComplex.exact_iff_isZero_homology,
    CategoryTheory.ShortComplex.moduleCat_exact_iff]
  intro x hx
  refine ⟨0, ?_⟩
  simp at hx ⊢
  rw [Rep.norm_apply] at hx
  simp [Representation.norm] at hx
  simp [hx]

/-- The identity behind Hopf's upper bound for Z/2 x Z/2: [x^2, y] = x [x, y] x⁻¹ [x, y],
which holds in the free group and hence in every group. -/
theorem commutator_sq_left_eq (G : Type) [Group G] (x y : G) :
    ⁅x ^ 2, y⁆ = x * ⁅x, y⁆ * x⁻¹ * ⁅x, y⁆ := by
  simp only [commutatorElement_def, pow_two, mul_inv_rev]
  group

-- The same identity checked as words in the free group on x, y (the card's road 2).
example : let x : FreeGroup (Fin 2) := FreeGroup.of 0; let y : FreeGroup (Fin 2) := FreeGroup.of 1
    ⁅x ^ 2, y⁆ = x * ⁅x, y⁆ * x⁻¹ * ⁅x, y⁆ := by decide

-- A5, the even permutations of 5 points, has 60 elements, 15 of them of order 2.
example : (Finset.univ.filter fun σ : Equiv.Perm (Fin 5) => Equiv.Perm.sign σ = 1).card = 60 := by
  decide

example : (Finset.univ.filter fun σ : Equiv.Perm (Fin 5) =>
    Equiv.Perm.sign σ = 1 ∧ σ ≠ 1 ∧ σ * σ = 1).card = 15 := by
  decide

-- SL(2, 5), the 2 x 2 matrices mod 5 of determinant 1, has 120 elements and one of order 2.
set_option maxRecDepth 100000 in
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 5) => M.det = 1).card = 120 := by
  decide

set_option maxRecDepth 100000 in
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 5) =>
    M.det = 1 ∧ M ≠ 1 ∧ M * M = 1).card = 1 := by
  decide

-- A5 x Z/2 has 2 * 15 + 1 = 31 involutions; central extensions of Z/2 x Z/2 by Z/2:
-- 32 cocycles / 4 coboundaries = 8 = 2 * 4 classes; |D4| / |[D4, D4]| = 8 / 2 = 4.
example : 2 * 15 + 1 = 31 := by norm_num
example : 32 / 4 = 8 ∧ 2 * 4 = 8 := by norm_num
example : 8 / 2 = 4 := by norm_num

#print axioms groupHomology_one_trivial_int_equiv_abelianization
#print axioms groupHomology_two_trivial_int_isZero_of_isCyclic
#print axioms commutator_sq_left_eq
