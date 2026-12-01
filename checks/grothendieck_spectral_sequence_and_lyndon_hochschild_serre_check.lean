-- The Grothendieck spectral sequence: for a normal subgroup the start of the five-term inflation-restriction sequence is exact, every cohomology group of Z/3 with F3 coefficients is one copy of F3, and the first cohomology of S3 with F3 coefficients is zero.
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.ZMod.Basic

open CategoryTheory groupCohomology

universe u

namespace GrothendieckLHS

/-- `ofAdd 1` generates the cyclic group `Multiplicative (ZMod 3)`. -/
theorem z3_gen : ∀ x : Multiplicative (ZMod 3),
    x ∈ Subgroup.zpowers (Multiplicative.ofAdd (1 : ZMod 3)) := by
  intro x
  rw [Subgroup.mem_zpowers_iff]
  refine ⟨(x.toAdd.val : ℤ), ?_⟩
  rw [zpow_natCast, ← ofAdd_nsmul, nsmul_one, ZMod.natCast_zmod_val]
  rfl

/-- On the trivial module, the generator minus the identity is the zero map. -/
theorem z3_sub_zero :
    ModuleCat.ofHom (Rep.applyAsHom (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3))
      (Multiplicative.ofAdd (1 : ZMod 3)) -
        𝟙 (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3))).hom.toLinearMap = 0 := by
  ext
  simp [Rep.sub_hom]
  exact sub_self (1 : ZMod 3)

/-- On the trivial module, the norm map is multiplication by 3, which is zero in `𝔽₃`. -/
theorem z3_norm_zero :
    ModuleCat.ofHom
      (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)).norm.asHom.hom.toLinearMap = 0 := by
  ext
  simp [Rep.norm, Representation.norm]
  decide

/-- Every additive map `S₃ → 𝔽₃` is zero: each swap squares to the identity and 2 is a unit
mod 3, so each swap goes to zero, and swaps generate `S₃`. -/
theorem hom_S3_zero (f : Additive (Equiv.Perm (Fin 3)) →+ ZMod 3) : f = 0 := by
  have hswap : ∀ x y : Fin 3, f (Additive.ofMul (Equiv.swap x y)) = 0 := by
    intro x y
    have h : f (Additive.ofMul (Equiv.swap x y)) + f (Additive.ofMul (Equiv.swap x y)) = 0 := by
      rw [← map_add, ← ofMul_mul, Equiv.swap_mul_self, ofMul_one, map_zero]
    have h2 : (2 : ZMod 3) * f (Additive.ofMul (Equiv.swap x y)) = 0 := by rw [two_mul]; exact h
    have := congrArg (fun z => (2 : ZMod 3) * z) h2
    simpa [← mul_assoc, show (2 : ZMod 3) * 2 = 1 by decide] using this
  refine AddMonoidHom.ext fun σ => ?_
  rw [AddMonoidHom.zero_apply, ← ofMul_toMul σ]
  induction σ.toMul using Equiv.Perm.swap_induction_on with
  | one => rw [ofMul_one, map_zero]
  | swap_mul τ x y _ ih => rw [ofMul_mul, map_add, hswap, ih, add_zero]

/-- The bottom-left corner of the Lyndon-Hochschild-Serre spectral sequence: for a group `G`,
a normal subgroup `N` and a `G`-module `M` over a commutative ring `k`, the sequence
`0 → H¹(G/N, M^N) → H¹(G, M) → H¹(N, M)` of inflation followed by restriction is exact.
Inflation is one-to-one, and a class on `G` restricts to zero on `N` exactly when it is
inflated from the quotient. These are the first two places of the five-term sequence
`0 → H¹(Q, M^N) → H¹(G, M) → H¹(N, M)^Q → H²(Q, M^N) → H²(G, M)`. -/
theorem inflation_restriction_exact {k G : Type u} [CommRing k] [Group G]
    (M : Rep k G) (N : Subgroup G) [N.Normal] :
    Function.Injective (H1InfRes M N).f.hom ∧
      LinearMap.range (H1InfRes M N).f.hom = LinearMap.ker (H1InfRes M N).g.hom := by
  refine ⟨(ModuleCat.mono_iff_injective _).1 inferInstance, ?_⟩
  exact (ShortComplex.moduleCat_exact_iff_range_eq_ker _).1 (H1InfRes_exact M N)

/-- The rows of the `S₃` page: for the rotations `N = ℤ/3` acting trivially on `𝔽₃`,
every cohomology group `H^q(ℤ/3, 𝔽₃)` is one copy of `𝔽₃`, that is, has dimension 1
over `𝔽₃`, in every degree `q`. -/
theorem cohomology_Z3_F3_finrank_eq_one (q : ℕ) :
    Module.finrank (ZMod 3)
      (groupCohomology (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)) q) = 1 := by
  rcases Nat.even_or_odd q with hq | hq
  · rcases Nat.eq_zero_or_pos q with rfl | hpos
    · rw [((H0IsoOfIsTrivial
        (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3))).toLinearEquiv).finrank_eq]
      exact Module.finrank_self _
    · have : NeZero q := ⟨hpos.ne'⟩
      let S := Rep.FiniteCyclicGroup.normHomCompSub
        (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)) (Multiplicative.ofAdd (1 : ZMod 3))
      have e := Rep.FiniteCyclicGroup.groupCohomologyIsoEven _ _ z3_gen q hq ≪≫
        (ShortComplex.HomologyData.ofZeros S z3_norm_zero z3_sub_zero).left.homologyIso
      rw [e.toLinearEquiv.finrank_eq]
      exact Module.finrank_self _
  · let S := Rep.FiniteCyclicGroup.subCompNormHom
      (Rep.trivial (ZMod 3) (Multiplicative (ZMod 3)) (ZMod 3)) (Multiplicative.ofAdd (1 : ZMod 3))
    have e := Rep.FiniteCyclicGroup.groupCohomologyIsoOdd _ _ z3_gen q hq ≪≫
      (ShortComplex.HomologyData.ofZeros S z3_sub_zero z3_norm_zero).left.homologyIso
    rw [e.toLinearEquiv.finrank_eq]
    exact Module.finrank_self _

/-- Degree 1 of the `S₃` answer: the first cohomology of the symmetric group `S₃`
with coefficients in `𝔽₃` (every symmetry acting as the identity) is zero, because the only
homomorphism `S₃ → 𝔽₃` is the zero map. -/
theorem cohomology_one_S3_F3_eq_zero :
    Subsingleton
      (groupCohomology (Rep.trivial (ZMod 3) (Equiv.Perm (Fin 3)) (ZMod 3)) 1) := by
  let e := (H1IsoOfIsTrivial (Rep.trivial (ZMod 3) (Equiv.Perm (Fin 3)) (ZMod 3))).toLinearEquiv
  refine ⟨fun a b => e.injective ?_⟩
  exact (hom_S3_zero _).trans (hom_S3_zero _).symm

/-! ### The card's whole-number worked examples -/

-- `S₃` has 6 members, the rotations 3, and the quotient 2.
example : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide
example : Fintype.card (Multiplicative (ZMod 3)) = 3 := by decide

-- Degree 4 of the bar resolution: functions on 6^4 = 1296 quadruples; 3^6 = 729 maps S₃ → 𝔽₃.
example : (6 : ℕ) ^ 4 = 1296 := by norm_num
example : (3 : ℕ) ^ 6 = 729 := by norm_num

-- The subgroup {e, (0 1)} is not normal: a rotation conjugates the flip of 0 and 1
-- to the flip of 1 and 2.
example : finRotate 3 * Equiv.swap (0 : Fin 3) 1 * (finRotate 3)⁻¹ = Equiv.swap 1 2 := by
  decide

-- The flip turns a rotation backwards: s t s⁻¹ = t².
example : Equiv.swap (0 : Fin 3) 1 * finRotate 3 * (Equiv.swap (0 : Fin 3) 1)⁻¹ =
    finRotate 3 ^ 2 := by
  decide

-- The flip's numbers λ_q mod 3, from the lifts c_q = 1, 1 + t, 2, 2 + 2t, 1:
-- coefficient sums 1, 2, 2, 4, 1, that is 1, -1, -1, 1, 1.
example : ((1 : ZMod 3), (1 + 1 : ZMod 3), (2 : ZMod 3), (2 + 2 : ZMod 3), (1 : ZMod 3)) =
    (1, -1, -1, 1, 1) := by decide

-- 2 is invertible mod 3, so the columns p ≥ 1 vanish.
example : (2 : ZMod 3) * 2 = 1 := by decide

#print axioms z3_gen
#print axioms z3_sub_zero
#print axioms z3_norm_zero
#print axioms hom_S3_zero
#print axioms inflation_restriction_exact
#print axioms cohomology_Z3_F3_finrank_eq_one
#print axioms cohomology_one_S3_F3_eq_zero

end GrothendieckLHS
