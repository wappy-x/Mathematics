-- Group cohomology: H^n(G, M) is Ext over Z[G] from the trivial module Z to M, its degree 0 and 1 parts are the invariants and the crossed homomorphisms modulo the principal ones, and for a finite cyclic group it is 2-periodic, read off from t - 1 and the norm N.
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import Mathlib.CategoryTheory.Abelian.Ext
import Mathlib.Data.ZMod.Basic

open CategoryTheory groupCohomology

lemma gc_quotEquiv {A H : Type} [AddCommGroup A] [AddCommGroup H] (K B : AddSubgroup A)
    (φ : K →+ H) (hs : Function.Surjective φ) (hk : ∀ x : K, φ x = 0 ↔ (x : A) ∈ B) :
    Nonempty ((K ⧸ B.addSubgroupOf K) ≃+ H) := by
  have h : B.addSubgroupOf K = φ.ker := by
    ext x; simp [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf, hk]
  exact ⟨(QuotientAddGroup.quotientAddEquivOfEq h).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective φ hs)⟩

#print axioms gc_quotEquiv

lemma gc_quotEquiv' {A : Type} [AddCommGroup A] (K B : AddSubgroup A)
    {X Y : ModuleCat.{0} ℤ} (π : X ⟶ Y) [Epi π] (f : K ≃+ X)
    (hk : ∀ x : K, π (f x) = 0 ↔ (x : A) ∈ B) :
    Nonempty (Y ≃+ (K ⧸ B.addSubgroupOf K)) := by
  have hs : Function.Surjective π := (ModuleCat.epi_iff_surjective π).1 inferInstance
  obtain ⟨e⟩ := gc_quotEquiv K B (π.hom.toAddMonoidHom.comp f.toAddMonoidHom)
    (hs.comp f.surjective) hk
  exact ⟨e.symm⟩

#print axioms gc_quotEquiv'

/-- An isomorphism of `ℤ`-modules, read as an isomorphism of abelian groups. -/
def gc_addEquiv {X Y : ModuleCat ℤ} (e : X ≅ Y) : X ≃+ Y := e.toLinearEquiv.toAddEquiv

#print axioms gc_addEquiv

lemma gc_ker_sub {G : Type} [CommGroup G] (M : Rep ℤ G) (t : G) :
    LinearMap.ker (Rep.applyAsHom M t - 𝟙 M).hom.toLinearMap =
      LinearMap.ker (M.ρ t - LinearMap.id) := by
  ext x; simp [Rep.sub_hom, Rep.applyAsHom]

#print axioms gc_ker_sub

lemma gc_range_sub {G : Type} [CommGroup G] (M : Rep ℤ G) (t : G) :
    LinearMap.range (Rep.applyAsHom M t - 𝟙 M).hom.toLinearMap =
      LinearMap.range (M.ρ t - LinearMap.id) := by
  ext x; simp [Rep.sub_hom, Rep.applyAsHom]

#print axioms gc_range_sub

lemma gc_ker_norm {G : Type} [Group G] [Fintype G] (M : Rep ℤ G) :
    LinearMap.ker M.norm.asHom.hom.toLinearMap = LinearMap.ker M.ρ.norm := by
  ext x; simp [Rep.norm]

#print axioms gc_ker_norm

lemma gc_range_norm {G : Type} [Group G] [Fintype G] (M : Rep ℤ G) :
    LinearMap.range M.norm.asHom.hom.toLinearMap = LinearMap.range M.ρ.norm := by
  ext x; simp [Rep.norm]

#print axioms gc_range_norm

/-- The two `ℤ`-linear structures on `Rep ℤ G` (its own, and the one every preadditive
category has) agree, since a `ℤ`-module structure is unique. -/
lemma gc_linear_eq {G : Type} [Group G] :
    (Rep.instLinear : Linear ℤ (Rep ℤ G)) =
      (Linear.preadditiveIntLinear : Linear ℤ (Rep ℤ G)) := by
  cases h1 : (Rep.instLinear : Linear ℤ (Rep ℤ G))
  cases h2 : (Linear.preadditiveIntLinear : Linear ℤ (Rep ℤ G))
  congr
  funext X Y
  exact Subsingleton.elim _ _

#print axioms gc_linear_eq

lemma gc_subsingleton_quot {A H : Type} [AddCommGroup A] [AddCommGroup H] (K B : AddSubgroup A)
    (e : H ≃+ (K ⧸ B.addSubgroupOf K)) (h : ∀ x ∈ K, x = 0) : Subsingleton H := by
  have : Subsingleton K := ⟨fun a b => Subtype.ext ((h a a.2).trans (h b b.2).symm)⟩
  have : Subsingleton (K ⧸ B.addSubgroupOf K) := (QuotientAddGroup.mk_surjective).subsingleton
  exact e.toEquiv.subsingleton

#print axioms gc_subsingleton_quot

lemma gc_zmod_gen (m : ℕ) [NeZero m] :
    ∀ x : Multiplicative (ZMod m), x ∈ Subgroup.zpowers (Multiplicative.ofAdd (1 : ZMod m)) := by
  intro x
  refine Subgroup.mem_zpowers_iff.mpr ⟨((Multiplicative.toAdd x).val : ℤ), ?_⟩
  rw [zpow_natCast, ← ofAdd_nsmul, nsmul_one, ZMod.natCast_zmod_val]; rfl

#print axioms gc_zmod_gen

lemma gc_trivial_norm (m : ℕ) [NeZero m] (x : ℤ) :
    (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ).ρ.norm x = m * x := by
  simp [Representation.norm]

#print axioms gc_trivial_norm

lemma gc_units_gen : ∀ x : ℤˣ, x ∈ Subgroup.zpowers (-1 : ℤˣ) := by
  intro x
  rcases Int.units_eq_one_or x with rfl | rfl
  · exact Subgroup.one_mem _
  · exact Subgroup.mem_zpowers _

#print axioms gc_units_gen

lemma gc_sign_sub (x : ℤ) :
    ((Representation.ofDistribMulAction ℤ ℤˣ ℤ (-1) - LinearMap.id : ℤ →ₗ[ℤ] ℤ)) x = -x - x := by
  simp

#print axioms gc_sign_sub

lemma gc_sign_ker (x : ℤ)
    (hx : x ∈ LinearMap.ker ((Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ (-1) -
      LinearMap.id)) : x = 0 := by
  rw [LinearMap.mem_ker] at hx
  have := gc_sign_sub x
  simp only at hx
  omega

#print axioms gc_sign_ker

/-- For a finite cyclic group `G` with generator `t`, acting on an abelian group `M`
(a `G`-module, here a `ℤ`-linear representation of `G`), write `N = 1 + t + ⋯ + t^(m-1)`
(the sum of the action over all of `G`). Then `H⁰(G, M)` is the fixed part `ker (t - 1)`,
every odd `Hⁿ(G, M)` is `ker N / (t - 1)M`, and every even `Hⁿ(G, M)` with `n ≥ 2` is
`ker (t - 1) / N M`. (A cyclic group is commutative, so `G` is taken as a `CommGroup`.) -/
theorem cyclic_group_cohomology_two_periodic {G : Type} [CommGroup G] [Fintype G]
    (t : G) (ht : ∀ x, x ∈ Subgroup.zpowers t) (M : Rep ℤ G) :
    Nonempty (groupCohomology M 0 ≃+ LinearMap.ker (M.ρ t - LinearMap.id)) ∧
    (∀ n : ℕ, Odd n →
      Nonempty (groupCohomology M n ≃+
        ((LinearMap.ker M.ρ.norm).toAddSubgroup ⧸
          (LinearMap.range (M.ρ t - LinearMap.id)).toAddSubgroup.addSubgroupOf
            (LinearMap.ker M.ρ.norm).toAddSubgroup))) ∧
    (∀ n : ℕ, Even n → n ≠ 0 →
      Nonempty (groupCohomology M n ≃+
        ((LinearMap.ker (M.ρ t - LinearMap.id)).toAddSubgroup ⧸
          (LinearMap.range M.ρ.norm).toAddSubgroup.addSubgroupOf
            (LinearMap.ker (M.ρ t - LinearMap.id)).toAddSubgroup))) := by
  refine ⟨?_, ?_, ?_⟩
  · have e1 := gc_addEquiv (Rep.FiniteCyclicGroup.groupCohomologyIso₀ M t ht)
    exact ⟨e1.trans
      (AddEquiv.addSubgroupCongr (congrArg Submodule.toAddSubgroup (gc_ker_sub M t)))⟩
  · intro n hn
    have : Epi (Rep.FiniteCyclicGroup.groupCohomologyπOdd M t ht n hn) := by
      unfold Rep.FiniteCyclicGroup.groupCohomologyπOdd
      have h1 : Epi (Rep.FiniteCyclicGroup.subCompNormHom M t).moduleCatCyclesIso.inv :=
        @IsIso.epi_of_iso _ _ _ _ _ (Iso.isIso_inv _)
      have h2 : Epi (Rep.FiniteCyclicGroup.subCompNormHom M t).homologyπ := inferInstance
      have h3 : Epi (Rep.FiniteCyclicGroup.groupCohomologyIsoOdd M t ht n hn).inv := inferInstance
      exact epi_comp' h1 (epi_comp' h2 h3)
    exact gc_quotEquiv' _ _ (Rep.FiniteCyclicGroup.groupCohomologyπOdd M t ht n hn)
      (AddEquiv.addSubgroupCongr (congrArg Submodule.toAddSubgroup (gc_ker_norm M).symm))
      (fun x => by
        rw [Rep.FiniteCyclicGroup.groupCohomologyπOdd_eq_zero_iff, gc_range_sub]; rfl)
  · intro n hn hn0
    have : NeZero n := ⟨hn0⟩
    have : Epi (Rep.FiniteCyclicGroup.groupCohomologyπEven M t ht n hn) := by
      unfold Rep.FiniteCyclicGroup.groupCohomologyπEven
      have h1 : Epi (Rep.FiniteCyclicGroup.normHomCompSub M t).moduleCatCyclesIso.inv :=
        @IsIso.epi_of_iso _ _ _ _ _ (Iso.isIso_inv _)
      have h2 : Epi (Rep.FiniteCyclicGroup.normHomCompSub M t).homologyπ := inferInstance
      have h3 : Epi (Rep.FiniteCyclicGroup.groupCohomologyIsoEven M t ht n hn).inv := inferInstance
      exact epi_comp' h1 (epi_comp' h2 h3)
    exact gc_quotEquiv' _ _ (Rep.FiniteCyclicGroup.groupCohomologyπEven M t ht n hn)
      (AddEquiv.addSubgroupCongr (congrArg Submodule.toAddSubgroup (gc_ker_sub M t).symm))
      (fun x => by
        rw [Rep.FiniteCyclicGroup.groupCohomologyπEven_eq_zero_iff, gc_range_norm]; rfl)

/-- For any group `G` acting on an abelian group `M`, the bar-resolution cohomology
`Hⁿ(G, M)` is `Extⁿ` from the trivial module `ℤ` to `M` over the group ring (taken in the
category of `G`-modules, which are the `ℤ[G]`-modules); degree 0 is the invariants `M^G`;
and degree 1 is the crossed homomorphisms `f(gh) = f(g) + g • f(h)` modulo the principal
ones `f(g) = g • c - c`. -/
theorem group_cohomology_is_ext_with_low_degrees {G : Type} [Group G] (M : Rep ℤ G) :
    (∀ n : ℕ, Nonempty (groupCohomology M n ≅
      ((Ext ℤ (Rep ℤ G) n).obj (Opposite.op (Rep.trivial ℤ G ℤ))).obj M)) ∧
    Nonempty (groupCohomology M 0 ≃+ M.ρ.invariants) ∧
    (∀ f : G → M, f ∈ cocycles₁ M ↔ ∀ g h : G, f (g * h) = f g + M.ρ g (f h)) ∧
    (∀ f : G → M, f ∈ coboundaries₁ M ↔ ∃ c : M, ∀ g : G, f g = M.ρ g c - c) ∧
    Nonempty (groupCohomology M 1 ≃+
      ((cocycles₁ M).toAddSubgroup ⧸
        (coboundaries₁ M).toAddSubgroup.addSubgroupOf (cocycles₁ M).toAddSubgroup)) := by
  refine ⟨fun n => ?_, ⟨gc_addEquiv (H0Iso M)⟩, ?_, ?_, ?_⟩
  · have e := groupCohomologyIsoExt M n
    convert Nonempty.intro e using 6
    exact (gc_linear_eq (G := G)).symm
  · intro f
    rw [mem_cocycles₁_iff]
    exact forall_congr' fun g => forall_congr' fun h => by rw [add_comm (M.ρ g (f h))]
  · intro f
    simp only [coboundaries₁, LinearMap.mem_range, funext_iff]
    exact exists_congr fun c => forall_congr' fun g => eq_comm
  · exact gc_quotEquiv' _ _ (H1π M) (AddEquiv.refl _) (fun x => H1π_eq_zero_iff x)

/-- With `ℤ/m` acting trivially on `ℤ`, `Hⁿ(ℤ/m, ℤ) = ℤ/m` for every even `n ≥ 2`,
and `Hⁿ(ℤ/m, ℤ) = 0` for every odd `n`. -/
theorem cohomology_of_cyclic_group_with_integer_coefficients (m : ℕ) [NeZero m] (n : ℕ) :
    (Even n → n ≠ 0 →
      Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ) n ≃+ ZMod m)) ∧
    (Odd n → Subsingleton (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ) n)) := by
  obtain ⟨-, hodd, heven⟩ := cyclic_group_cohomology_two_periodic _ (gc_zmod_gen m)
    (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ)
  refine ⟨fun he hn0 => ?_, fun ho => ?_⟩
  · obtain ⟨e⟩ := heven n he hn0
    obtain ⟨f⟩ := gc_quotEquiv (A := ℤ)
      (LinearMap.ker ((Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ).ρ (Multiplicative.ofAdd 1) -
        LinearMap.id)).toAddSubgroup
      (LinearMap.range (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ).ρ.norm).toAddSubgroup
      ((Int.castAddHom (ZMod m)).comp (AddSubgroup.subtype _))
      (fun y => ⟨⟨(y.val : ℤ), by simp⟩, by simp⟩)
      (fun x => by
        simp only [AddMonoidHom.coe_comp, Function.comp_apply, AddSubgroup.coe_subtype,
          Int.coe_castAddHom, ZMod.intCast_zmod_eq_zero_iff_dvd, Submodule.mem_toAddSubgroup,
          LinearMap.mem_range]
        constructor
        · rintro ⟨y, hy⟩; exact ⟨y, by rw [gc_trivial_norm]; exact hy.symm⟩
        · rintro ⟨y, hy⟩; rw [gc_trivial_norm] at hy; exact ⟨y, hy.symm⟩)
    exact ⟨e.trans f⟩
  · obtain ⟨e⟩ := hodd n ho
    refine gc_subsingleton_quot _ _ e (fun x hx => ?_)
    simp only [Submodule.mem_toAddSubgroup, LinearMap.mem_ker] at hx
    rw [gc_trivial_norm] at hx
    have : (m : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne m
    exact (mul_eq_zero.mp hx).resolve_left this

/-- The footprint trail: `ℤ/2` acting trivially on `ℤ` gives `H⁰ = ℤ`, `H¹ = 0`, `H² = ℤ/2`. -/
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 0 ≃+ ℤ) := by
  exact ⟨gc_addEquiv (H0IsoOfIsTrivial _)⟩
example : Subsingleton (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 1) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 2 1).2 odd_one
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 2 ≃+ ZMod 2) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 2 2).1 even_two two_ne_zero
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 4 ≃+ ZMod 2) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 2 4).1 ⟨2, rfl⟩ (by norm_num)

/-- The fence: the two-member group `ℤˣ = {1, -1}` acting on `ℤ` by `±1` gives
`H⁰ = 0`, `H¹ = ℤ/2`, `H² = 0`. -/
example : Subsingleton (groupCohomology (Rep.ofDistribMulAction ℤ ℤˣ ℤ) 0) := by
  unfold Rep.ofDistribMulAction
  obtain ⟨⟨e⟩, -, -⟩ := cyclic_group_cohomology_two_periodic _ gc_units_gen
    (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ))
  have : Subsingleton (LinearMap.ker
      ((Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ (-1) - LinearMap.id)) :=
    ⟨fun a b => Subtype.ext ((gc_sign_ker a a.2).trans (gc_sign_ker b b.2).symm)⟩
  exact e.toEquiv.subsingleton
example : Nonempty (groupCohomology (Rep.ofDistribMulAction ℤ ℤˣ ℤ) 1 ≃+ ZMod 2) := by
  unfold Rep.ofDistribMulAction
  obtain ⟨-, hodd, -⟩ := cyclic_group_cohomology_two_periodic _ gc_units_gen
    (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ))
  obtain ⟨e⟩ := hodd 1 odd_one
  obtain ⟨f⟩ := gc_quotEquiv (A := ℤ)
    (LinearMap.ker (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ.norm).toAddSubgroup
    (LinearMap.range ((Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ (-1) -
      LinearMap.id)).toAddSubgroup
    ((Int.castAddHom (ZMod 2)).comp (AddSubgroup.subtype _))
    (fun y => ⟨⟨(y.val : ℤ), by simp⟩, by simp⟩)
    (fun x => by
      simp only [AddMonoidHom.coe_comp, Function.comp_apply, AddSubgroup.coe_subtype,
        Int.coe_castAddHom, ZMod.intCast_zmod_eq_zero_iff_dvd, Submodule.mem_toAddSubgroup,
        LinearMap.mem_range, gc_sign_sub]
      constructor
      · rintro ⟨y, hy⟩; exact ⟨-y, by push_cast at hy; omega⟩
      · rintro ⟨y, hy⟩; exact ⟨-y, by push_cast; omega⟩)
  exact ⟨e.trans f⟩
example : Subsingleton (groupCohomology (Rep.ofDistribMulAction ℤ ℤˣ ℤ) 2) := by
  unfold Rep.ofDistribMulAction
  obtain ⟨-, -, heven⟩ := cyclic_group_cohomology_two_periodic _ gc_units_gen
    (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ))
  obtain ⟨e⟩ := heven 2 even_two two_ne_zero
  exact gc_subsingleton_quot _ _ e (fun x hx => gc_sign_ker x hx)

/-- The card's "try it": `H²(ℤ/12, ℤ) = ℤ/12`. -/
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 12)) ℤ) 2 ≃+ ZMod 12) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 12 2).1 even_two two_ne_zero

#print axioms cyclic_group_cohomology_two_periodic
#print axioms group_cohomology_is_ext_with_low_degrees
#print axioms cohomology_of_cyclic_group_with_integer_coefficients
