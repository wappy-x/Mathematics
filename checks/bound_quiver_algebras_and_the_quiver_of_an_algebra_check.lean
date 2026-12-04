-- Bound quiver algebras: in characteristic 2 the group algebra of Z/2 is the dual numbers k[y]/(y^2) with y = 1 + g, so it is not semisimple, while when 2 is invertible it splits into two copies of the field.
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Data.Matrix.Basis
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Jacobson.Semiprimary
import Mathlib.Tactic.LinearCombination

/-- The group algebra of the two-element group {1, g}, g^2 = 1, over a field k of
characteristic 2 is the algebra of dual numbers k[y]/(y^2): there is a k-algebra isomorphism
sending y = 1 + g to the dual number ε, whose square is 0. So k[Z/2] has the bound quiver of
one vertex with one loop α, bound by α^2 = 0. -/
theorem group_algebra_char_two_equiv_dual_numbers (k : Type*) [Field k] [CharP k 2] :
    ∃ φ : MonoidAlgebra k (Multiplicative (ZMod 2)) ≃ₐ[k] DualNumber k,
      φ (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) (Multiplicative.ofAdd 1)) =
        DualNumber.eps := by
  have h2 : (2 : k) = 0 := CharTwo.two_eq_zero
  have hsq : (DualNumber.eps - 1 : DualNumber k) * (DualNumber.eps - 1) = 1 := by
    have : (DualNumber.eps - 1 : DualNumber k) * (DualNumber.eps - 1)
        = DualNumber.eps * DualNumber.eps - (2 : k) • DualNumber.eps + 1 := by
      rw [two_smul]; ring
    rw [this, DualNumber.eps_mul_eps, h2]; simp
  let M : Multiplicative (ZMod 2) →* DualNumber k :=
    { toFun := fun x => (DualNumber.eps - 1) ^ (Multiplicative.toAdd x).val
      map_one' := by simp
      map_mul' := by
        intro x y
        induction x using Multiplicative.rec with | ofAdd a => ?_
        induction y using Multiplicative.rec with | ofAdd b => ?_
        simp only [toAdd_mul, toAdd_ofAdd]
        have h01 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
        have v1 : (1 : ZMod 2).val = 1 := rfl
        have e11 : (1 : ZMod 2) + 1 = 0 := rfl
        rcases h01 a with rfl | rfl <;> rcases h01 b with rfl | rfl
        · simp
        · simp [v1]
        · simp [v1]
        · rw [e11, v1]; simp [hsq] }
  set g : Multiplicative (ZMod 2) := Multiplicative.ofAdd 1 with hg
  have hMg : M g = DualNumber.eps - 1 := by
    show (DualNumber.eps - 1 : DualNumber k) ^ (1 : ZMod 2).val = _
    rw [show (1 : ZMod 2).val = 1 from rfl, pow_one]
  let F : MonoidAlgebra k (Multiplicative (ZMod 2)) →ₐ[k] DualNumber k :=
    MonoidAlgebra.lift k (DualNumber k) (Multiplicative (ZMod 2)) M
  have hy : (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) *
      (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) = 0 := by
    have hgg : MonoidAlgebra.of k (Multiplicative (ZMod 2)) g *
        MonoidAlgebra.of k (Multiplicative (ZMod 2)) g = 1 := by
      rw [← map_mul, show g * g = 1 by rw [hg, ← ofAdd_add]; rfl, map_one]
    have h2' : (2 : MonoidAlgebra k (Multiplicative (ZMod 2))) = 0 := by
      rw [← map_ofNat (algebraMap k (MonoidAlgebra k (Multiplicative (ZMod 2)))) 2, h2, map_zero]
    linear_combination hgg + (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) * h2'
  let G : DualNumber k →ₐ[k] MonoidAlgebra k (Multiplicative (ZMod 2)) :=
    DualNumber.lift ⟨(Algebra.ofId k _, 1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g),
      hy, fun _ => Algebra.commute_algebraMap_right _ _⟩
  have hF : F (1 + MonoidAlgebra.of k (Multiplicative (ZMod 2)) g) = DualNumber.eps := by
    simp only [F, map_add, map_one, MonoidAlgebra.lift_of, hMg]; abel
  refine ⟨AlgEquiv.ofAlgHom F G ?_ ?_, hF⟩
  · apply DualNumber.algHom_ext
    simp only [AlgHom.comp_apply, G, DualNumber.lift_apply_eps, AlgHom.id_apply]
    exact hF
  · apply (MonoidAlgebra.lift k _ (Multiplicative (ZMod 2))).symm.injective
    refine MonoidHom.ext fun m => ?_
    simp only [MonoidAlgebra.lift_symm_apply, AlgHom.comp_apply, AlgHom.id_apply]
    have h01 : ∀ m : Multiplicative (ZMod 2), m = 1 ∨ m = g := by
      intro m
      induction m using Multiplicative.rec with | ofAdd a => ?_
      rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) a with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
    rcases h01 m with rfl | rfl
    · rw [← MonoidAlgebra.one_def, map_one, map_one]
    · rw [← MonoidAlgebra.of_apply]
      simp only [F, MonoidAlgebra.lift_of, hMg, map_sub, map_one, G, DualNumber.lift_apply_eps]
      abel

/-- Maschke's theorem fails when the characteristic 2 divides the group's size 2: the group
algebra of Z/2 over a field of characteristic 2 is not semisimple. -/
theorem group_algebra_char_two_not_semisimple (k : Type*) [Field k] [CharP k 2] :
    ¬ IsSemisimpleRing (MonoidAlgebra k (Multiplicative (ZMod 2))) := by
  intro hss
  obtain ⟨φ, -⟩ := group_algebra_char_two_equiv_dual_numbers k
  have hy : (φ.symm DualNumber.eps) ^ 2 = 0 := by
    rw [← map_pow, pow_two, DualNumber.eps_mul_eps, map_zero]
  have h0 : φ.symm DualNumber.eps = 0 := IsReduced.eq_zero _ ⟨2, hy⟩
  rw [map_eq_zero_iff _ φ.symm.injective] at h0
  exact absurd (congrArg TrivSqZeroExt.snd h0) (by simp)

/-- When 2 is invertible in the field (for example over F_3), the group algebra of Z/2 splits
into two copies of the field: two vertices and no arrows. -/
theorem group_algebra_Z2_equiv_prod_of_two_ne_zero (k : Type*) [Field k] (h2 : (2 : k) ≠ 0) :
    Nonempty (MonoidAlgebra k (Multiplicative (ZMod 2)) ≃ₐ[k] k × k) := by
  have hsq : ((1, -1) : k × k) * (1, -1) = 1 := by ext <;> simp
  let M : Multiplicative (ZMod 2) →* k × k :=
    { toFun := fun x => ((1, -1) : k × k) ^ (Multiplicative.toAdd x).val
      map_one' := by simp
      map_mul' := by
        intro x y
        induction x using Multiplicative.rec with | ofAdd a => ?_
        induction y using Multiplicative.rec with | ofAdd b => ?_
        simp only [toAdd_mul, toAdd_ofAdd]
        have h01 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
        have v1 : (1 : ZMod 2).val = 1 := rfl
        have e11 : (1 : ZMod 2) + 1 = 0 := rfl
        rcases h01 a with rfl | rfl <;> rcases h01 b with rfl | rfl
        · simp
        · simp [v1]
        · simp [v1]
        · rw [e11, v1]; simp only [pow_one, hsq]; simp }
  let g : Multiplicative (ZMod 2) := Multiplicative.ofAdd 1
  have hMg : M g = (1, -1) := by
    show ((1, -1) : k × k) ^ (1 : ZMod 2).val = _
    rw [show (1 : ZMod 2).val = 1 from rfl, pow_one]
  let F : MonoidAlgebra k (Multiplicative (ZMod 2)) →ₐ[k] k × k :=
    MonoidAlgebra.lift k (k × k) (Multiplicative (ZMod 2)) M
  have hF : ∀ c d : k, F (algebraMap k _ c + d • MonoidAlgebra.of k _ g) = (c + d, c - d) := by
    intro c d
    simp only [F, map_add, AlgHom.commutes, map_smul, MonoidAlgebra.lift_of, hMg]
    ext <;> simp [sub_eq_add_neg]
  have hdec : ∀ x : MonoidAlgebra k (Multiplicative (ZMod 2)),
      ∃ c d : k, x = algebraMap k _ c + d • MonoidAlgebra.of k _ g := by
    intro x
    induction x using MonoidAlgebra.induction_linear with
    | zero => exact ⟨0, 0, by simp⟩
    | add x y hx hy =>
      obtain ⟨c, d, rfl⟩ := hx
      obtain ⟨c', d', rfl⟩ := hy
      refine ⟨c + c', d + d', ?_⟩
      rw [map_add, add_smul]; abel
    | single m a =>
      have h01 : m = 1 ∨ m = g := by
        induction m using Multiplicative.rec with | ofAdd a => ?_
        rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) a with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
      rcases h01 with rfl | rfl
      · refine ⟨a, 0, ?_⟩
        rw [zero_smul, add_zero, MonoidAlgebra.coe_algebraMap]
        rfl
      · refine ⟨0, a, ?_⟩
        rw [map_zero, zero_add, MonoidAlgebra.of_apply, MonoidAlgebra.smul_single, smul_eq_mul,
          mul_one]
  refine ⟨AlgEquiv.ofBijective F ⟨?_, ?_⟩⟩
  · rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨c, d, rfl⟩ := hdec x
    rw [hF, Prod.mk_eq_zero] at hx
    obtain ⟨h1, h2'⟩ := hx
    have hc : (2 : k) * c = 0 := by linear_combination h1 + h2'
    have hd : (2 : k) * d = 0 := by linear_combination h1 - h2'
    rw [(mul_eq_zero.mp hc).resolve_left h2, (mul_eq_zero.mp hd).resolve_left h2]
    simp
  · rintro ⟨a, b⟩
    refine ⟨algebraMap k _ ((a + b) / 2) + ((a - b) / 2) • MonoidAlgebra.of k _ g, ?_⟩
    rw [hF]
    have hinv : (2 : k) * 2⁻¹ = 1 := mul_inv_cancel₀ h2
    ext
    · show (a + b) / 2 + (a - b) / 2 = a
      linear_combination a * hinv
    · show (a + b) / 2 - (a - b) / 2 = b
      linear_combination b * hinv

-- y = 1 + g squares to 1 + 2g + g^2 = 1 + 0 + 1 = 0 in F_2.
example : ∀ g : ZMod 2, g ^ 2 = 1 → (1 + g) ^ 2 = 0 := by decide
-- Over F_3, 2 is invertible, so F_3[Z/2] is semisimple: 2 · 2 = 1 in F_3.
example : (2 : ZMod 3) * 2 = 1 := by decide
-- Bound A_3 over F_2: E_32 E_21 = E_31, the product that the relation ba = 0 sets to zero,
-- so E_31 is a path of length 2, not an arrow.
example : Matrix.single (2 : Fin 3) (1 : Fin 3) (1 : ZMod 2) * Matrix.single 1 0 1 =
    Matrix.single 2 0 1 := by decide
-- The projectives of bound A_3 have dimensions 2, 2 and 1, adding up to dim A = 5;
-- without the relation they are 3, 2 and 1, adding up to 6.
example : 2 + 2 + 1 = 5 ∧ 3 + 2 + 1 = 6 := by norm_num
-- Not split: t^2 + t + 1 has no root in F_2, so F_4 = F_2[t]/(t^2 + t + 1) is a field of
-- dimension 2 over F_2.
example : ∀ t : ZMod 2, t ^ 2 + t + 1 ≠ 0 := by decide

#print axioms group_algebra_char_two_equiv_dual_numbers
#print axioms group_algebra_char_two_not_semisimple
#print axioms group_algebra_Z2_equiv_prod_of_two_ne_zero
