-- Hopf algebras: the antipode of a Hopf algebra over a field is unique, reverses products, fixes 1 and keeps the counit, and on a group algebra k[G] the coproduct, counit and antipode are g ↦ g ⊗ g, g ↦ 1, g ↦ g⁻¹ with group-like elements exactly G.
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.Algebra.Field.ZMod

open Coalgebra HopfAlgebra TensorProduct

/-- In a Hopf algebra H over a field k, the antipode S is unique: any linear map S' satisfying
both antipode axioms, Σ S'(h₍₁₎) h₍₂₎ = ε(h) 1 = Σ h₍₁₎ S'(h₍₂₎), equals S. Moreover S reverses
products, S(ab) = S(b) S(a), fixes the unit, S(1) = 1, and keeps the counit, ε(S(h)) = ε(h). -/
theorem antipode_unique_and_reverses_products
    {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] (S' : H →ₗ[k] H)
    (hleft : LinearMap.mul' k H ∘ₗ S'.rTensor H ∘ₗ comul =
      Algebra.linearMap k H ∘ₗ counit)
    (hright : LinearMap.mul' k H ∘ₗ S'.lTensor H ∘ₗ comul =
      Algebra.linearMap k H ∘ₗ counit) :
    S' = antipode k ∧
    (∀ a b : H, antipode k (a * b) = antipode k b * antipode k a) ∧
    antipode k (1 : H) = 1 ∧
    (∀ h : H, counit (R := k) (antipode k h) = counit h) := by
  refine ⟨?_, fun a b => antipode_mul_antidistrib a b, antipode_one, fun h => counit_antipode h⟩
  apply eq_antipode_of_convMul_id_eq_one
  rw [LinearMap.convMul_def, LinearMap.convOne_def]
  exact congrArg WithConv.toConv hleft

/-- For a group G and a field k, the group algebra k[G] is a Hopf algebra with
Δ(g) = g ⊗ g, ε(g) = 1 and S(g) = g⁻¹ on each group element g, and its group-like elements
(those c with Δ(c) = c ⊗ c and ε(c) = 1) are exactly the group elements. -/
theorem group_algebra_coproduct_counit_antipode_and_grouplikes
    {k G : Type*} [Field k] [Group G] :
    (∀ g : G,
      comul (R := k) (MonoidAlgebra.single g (1 : k)) =
        MonoidAlgebra.single g (1 : k) ⊗ₜ[k] MonoidAlgebra.single g (1 : k) ∧
      counit (R := k) (MonoidAlgebra.single g (1 : k)) = 1 ∧
      antipode k (MonoidAlgebra.single g (1 : k)) = MonoidAlgebra.single g⁻¹ (1 : k)) ∧
    (∀ c : MonoidAlgebra k G, IsGroupLikeElem k c ↔ ∃ g : G, c = MonoidAlgebra.single g 1) := by
  refine ⟨fun g => ⟨(MonoidAlgebra.isGroupLikeElem_single_one g).comul_eq_tmul_self,
    (MonoidAlgebra.isGroupLikeElem_single_one g).counit_eq_one, ?_⟩, fun c => ?_⟩
  · rw [MonoidAlgebra.antipode_single]; simp
  · rw [MonoidAlgebra.isGroupLikeElem_iff_mem_range_single_one]
    simp [eq_comm]

/-- In a Hopf algebra over a field that is commutative or cocommutative, the antipode
squares to the identity: S(S(h)) = h for every h. -/
theorem antipode_antipode_of_comm_or_cocomm
    {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (hcomm : (∀ a b : H, a * b = b * a) ∨ IsCocomm k H) :
    ∀ h : H, antipode k (antipode k h) = h := by
  have key : WithConv.toConv (antipode k ∘ₗ antipode k) * WithConv.toConv (antipode k (A := H))
      = 1 := by
    ext h
    rw [(ℛ k h).convMul_apply, LinearMap.convOne_apply]
    simp only [LinearMap.comp_apply]
    rcases hcomm with hc | hc
    · calc ∑ i ∈ (ℛ k h).index, antipode k (antipode k ((ℛ k h).left i)) * antipode k ((ℛ k h).right i)
          = ∑ i ∈ (ℛ k h).index, antipode k (antipode k ((ℛ k h).left i) * (ℛ k h).right i) := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [antipode_mul_antidistrib, hc]
        _ = algebraMap k H (counit h) := by
            rw [← map_sum, sum_antipode_mul_eq_algebraMap_counit, Algebra.algebraMap_eq_smul_one,
              map_smul, antipode_one]
    · calc ∑ i ∈ (ℛ k h).index, antipode k (antipode k ((ℛ k h).left i)) * antipode k ((ℛ k h).right i)
          = antipode k (∑ i ∈ (ℛ k h).index, (ℛ k h).right i * antipode k ((ℛ k h).left i)) := by
            rw [map_sum]
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [antipode_mul_antidistrib]
        _ = antipode k (LinearMap.mul' k H ((antipode k).lTensor H
              (TensorProduct.comm k H H (comul h)))) := by
            rw [← (ℛ k h).eq]
            simp
        _ = algebraMap k H (counit h) := by
            rw [comm_comul, mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one,
              map_smul, antipode_one]
  have := left_inv_eq_right_inv key LinearMap.antipode_mul_id
  intro h
  exact congrArg (fun f => (WithConv.ofConv f) h) this

-- sign ⊗ sign over k[Z/2]: g acts by (-1)(-1) = 1, so odd times odd is even.
example : (-1 : ℤ) * (-1) = 1 := by norm_num

-- The wrong coproduct g ⊗ 1 + 1 ⊗ g: on sign ⊗ sign, g acts by -2, so g² by 4, not 1.
example : (-1 : ℤ) + (-1) = -2 ∧ (-2 : ℤ) ^ 2 = 4 := by norm_num

-- Characters of S3 into F_7^×: the u with u² = 1 in F_7, of which there are 2.
example : (Finset.univ.filter (fun u : ZMod 7 => u ≠ 0 ∧ u ^ 2 = 1)).card = 2 := by decide

-- Group-likes of k^(Z/3): cube roots of 1, 3 of them in F_7 and 1 in F_5.
example : (Finset.univ.filter (fun u : ZMod 7 => u ≠ 0 ∧ u ^ 3 = 1)).card = 3 := by decide
example : (Finset.univ.filter (fun u : ZMod 5 => u ≠ 0 ∧ u ^ 3 = 1)).card = 1 := by decide

-- The duality check for Q[S3]* = Q^(S3): 216 + 216 + 6 + 36 = 474 pairings.
example : 6 ^ 3 + 6 ^ 3 + 6 + 6 ^ 2 = 474 := by norm_num

#print axioms antipode_unique_and_reverses_products
#print axioms group_algebra_coproduct_counit_antipode_and_grouplikes
#print axioms antipode_antipode_of_comm_or_cocomm
