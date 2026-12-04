-- Morita equivalence: maps out of a finitely generated projective generator P match R-modules with modules over P's self-maps, a ring has the same modules as its n by n matrix ring, and every equivalence of module categories comes from a progenerator.
import Mathlib.RingTheory.Morita.Matrix
import Mathlib.CategoryTheory.Preadditive.Yoneda.Basic
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Module.Projective
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Int.Interval
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.ModuleEmbedding.GabrielPopescu
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Category.ModuleCat.Subobject
import Mathlib.CategoryTheory.Abelian.Projective.Basic
import Mathlib.CategoryTheory.Generator.Preadditive
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.Order.Bounds.OrderIso

universe u

open CategoryTheory

theorem isSeparator_of_gen {R : Type u} [Ring R] (P : Type u) [AddCommGroup P] [Module R P]
    (hgen : ∀ (M : Type u) [AddCommGroup M] [Module R M],
      ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f) :
    IsSeparator (ModuleCat.of R P) := by
  rw [Preadditive.isSeparator_iff]
  intro X Y f hf
  obtain ⟨ι, g, hg⟩ := hgen X
  ext x
  obtain ⟨c, rfl⟩ := hg x
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp_all
  | single i p =>
    have := congrArg (fun h => h.hom p) (hf (ModuleCat.ofHom (g ∘ₗ Finsupp.lsingle i)))
    simpa using this

theorem progen_free_apply {R : Type u} [Ring R] (P : Type u) [AddCommGroup P] [Module R P]
    (I : Type u) (c : I →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) (p : P) (j : I) :
    ((Finsupp.linearCombination (End (ModuleCat.of R P))ᵐᵒᵖ
      (fun i => (ModuleCat.ofHom (Finsupp.lsingle i : P →ₗ[R] I →₀ P) :
        ModuleCat.of R P ⟶ ModuleCat.of R (I →₀ P))) c).hom p) j = (c j).unop.asHom.hom p := by
  classical
  simp [Finsupp.linearCombination_apply, Finsupp.sum, End.smul_left, Finsupp.single_apply]
  intro h
  rw [h]
  rfl

theorem progen_free_iso {R : Type u} [Ring R] (P : Type u) [AddCommGroup P] [Module R P]
    (hfin : Module.Finite R P) (I : Type u) :
    Nonempty ((preadditiveCoyonedaObj (ModuleCat.of R P)).obj (ModuleCat.of R (I →₀ P)) ≅
      ModuleCat.of (End (ModuleCat.of R P))ᵐᵒᵖ (I →₀ (End (ModuleCat.of R P))ᵐᵒᵖ)) := by
  classical
  let Φ := Finsupp.linearCombination (End (ModuleCat.of R P))ᵐᵒᵖ
      (fun i => (ModuleCat.ofHom (Finsupp.lsingle i : P →ₗ[R] I →₀ P) :
        ModuleCat.of R P ⟶ ModuleCat.of R (I →₀ P)))
  have hΦ : Function.Bijective Φ := by
    constructor
    · rw [injective_iff_map_eq_zero]
      intro c hc
      ext j : 1
      apply MulOpposite.unop_injective
      ext p : 3
      have := progen_free_apply P I c p j
      rw [hc] at this
      simpa using this.symm
    · intro f
      obtain ⟨s, hs⟩ := hfin.fg_top
      let T := s.biUnion (fun x => (f.hom x).support)
      have hT : ∀ j ∉ T, ∀ p, f.hom p j = 0 := by
        intro j hj p
        have hp : p ∈ Submodule.span R (s : Set P) := hs ▸ Submodule.mem_top
        induction hp using Submodule.span_induction with
        | mem x hx =>
          by_contra h
          exact hj (Finset.mem_biUnion.2 ⟨x, hx, Finsupp.mem_support_iff.2 h⟩)
        | zero => simp
        | add x y _ _ hx hy => simp [hx, hy]
        | smul r x _ hx => simp [hx]
      refine ⟨Finsupp.onFinset T
        (fun i => MulOpposite.op (End.of (f ≫ ModuleCat.ofHom (Finsupp.lapply i)))) ?_, ?_⟩
      · intro i hi
        by_contra h
        apply hi
        rw [show f ≫ ModuleCat.ofHom (Finsupp.lapply i) = 0 by
          ext p; simp [hT i h p]]
        rfl
      · ext p j
        rw [progen_free_apply]
        simp [Finsupp.onFinset_apply]
  exact ⟨(LinearEquiv.ofBijective Φ hΦ).toModuleIso.symm⟩

theorem isSeparator_self (S : Type u) [Ring S] : IsSeparator (ModuleCat.of S S) := by
  rw [Preadditive.isSeparator_iff]
  intro X Y f hf
  ext x
  have := congrArg (fun h => h.hom 1)
    (hf (ModuleCat.ofHom (LinearMap.toSpanSingleton S X x)))
  simpa using this

theorem gen_of_isSeparator {R : Type u} [Ring R] (P : ModuleCat.{u} R) (h : IsSeparator P)
    (M : Type u) [AddCommGroup M] [Module R M] :
    ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f := by
  let f : ((P ⟶ ModuleCat.of R M) →₀ P) →ₗ[R] M := Finsupp.lsum ℕ (fun g => g.hom)
  refine ⟨_, f, ?_⟩
  rw [← LinearMap.range_eq_top, eq_top_iff]
  intro m _
  have h0 := (Preadditive.isSeparator_iff P).1 h
    (ModuleCat.ofHom (LinearMap.range f).mkQ : ModuleCat.of R M ⟶ _) (fun g => by
      ext p
      simpa [f] using (⟨Finsupp.single g p, by simp [f]⟩ : g.hom p ∈ LinearMap.range f))
  have := congrArg (fun k => k.hom m) h0
  simpa [Submodule.Quotient.mk_eq_zero] using this

theorem isCompactElement_orderIso {α β : Type*} [CompleteLattice α] [CompleteLattice β]
    (e : α ≃o β) {a : α} (h : IsCompactElement a) : IsCompactElement (e a) := by
  intro s u hne hdir hlub hle
  obtain ⟨x, ⟨y, hy, rfl⟩, hax⟩ := h (e.symm '' s) (e.symm u) (hne.image _)
    (by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, h1, h2⟩ := hdir x hx y hy
      exact ⟨e.symm z, ⟨z, hz, rfl⟩, e.symm.monotone h1, e.symm.monotone h2⟩)
    ((OrderIso.isLUB_image' e.symm).2 hlub) (by rwa [e.le_symm_apply])
  exact ⟨y, hy, by rwa [e.le_symm_apply] at hax⟩

theorem finite_of_equivalence {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S) :
    Module.Finite R (F.inverse.obj (ModuleCat.of S S)) := by
  let e : Submodule R (F.inverse.obj (ModuleCat.of S S)) ≃o Submodule S (ModuleCat.of S S) :=
    (ModuleCat.subobjectModule _).symm.trans
      (((Subobject.lowerEquivalence (MonoOver.congr _ F)).toOrderIso).trans
        ((Subobject.mapIsoToOrderIso (F.counitIso.app (ModuleCat.of S S))).trans
          (ModuleCat.subobjectModule _)))
  have h1 : IsCompactElement (⊤ : Submodule S (ModuleCat.of S S)) :=
    (Submodule.fg_iff_compact _).1 (Module.Finite.fg_top (R := S) (M := S))
  have h2 := isCompactElement_orderIso e.symm h1
  rw [OrderIso.map_top] at h2
  exact ⟨(Submodule.fg_iff_compact _).2 h2⟩

theorem ofHom_toSpanSingleton_hom_one {S : Type u} [Ring S] {N : ModuleCat.{u} S}
    (g : ModuleCat.of S S ⟶ N) :
    ModuleCat.ofHom (LinearMap.toSpanSingleton S N (g.hom 1)) = g := by
  ext
  simp only [ModuleCat.hom_ofHom, LinearMap.toSpanSingleton_apply]
  rw [← map_smul, smul_eq_mul, mul_one]

theorem exists_ringEquiv_of_equivalence {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S) :
    ∃ φ : S ≃+* (End (F.inverse.obj (ModuleCat.of S S)))ᵐᵒᵖ, ∀ s, φ s =
      MulOpposite.op (End.of (F.inverse.map (ModuleCat.ofHom (LinearMap.toSpanSingleton S S s)))) := by
  have : F.inverse.Additive := F.inverse.additive_of_preserves_binary_products
  let ψ : S →+* (End (F.inverse.obj (ModuleCat.of S S)))ᵐᵒᵖ :=
    { toFun := fun s => MulOpposite.op
        (End.of (F.inverse.map (ModuleCat.ofHom (LinearMap.toSpanSingleton S S s))))
      map_one' := by
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S S 1) = 𝟙 _ by ext; simp,
          F.inverse.map_id]
        rfl
      map_mul' := fun s t => by
        apply MulOpposite.unop_injective
        ext1
        simp only [MulOpposite.unop_op, MulOpposite.unop_mul, End.mul_asHom]
        rw [← F.inverse.map_comp]
        congr 1
        ext
        simp
      map_zero' := by
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S S 0) = 0 by ext; simp,
          F.inverse.map_zero]
        rfl
      map_add' := fun s t => by
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S S (s + t)) =
          ModuleCat.ofHom (LinearMap.toSpanSingleton S S s) +
            ModuleCat.ofHom (LinearMap.toSpanSingleton S S t) by ext; simp,
          F.inverse.map_add]
        rfl }
  refine ⟨RingEquiv.ofBijective ψ ⟨?_, ?_⟩, fun s => rfl⟩
  · intro s t hst
    have h1 := congrArg (fun e => e.unop.asHom) hst
    have h2 := F.inverse.map_injective h1
    have := congrArg (fun k => k.hom 1) h2
    simpa [ψ] using this
  · intro e
    obtain ⟨a, ha⟩ := F.inverse.map_surjective e.unop.asHom
    refine ⟨a.hom 1, ?_⟩
    apply MulOpposite.unop_injective
    ext1
    simp only [ψ, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, MulOpposite.unop_op]
    exact (congrArg F.inverse.map (ofHom_toSpanSingleton_hom_one a)).trans ha

theorem natIso_of_equivalence {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S)
    (φ : S ≃+* (End (F.inverse.obj (ModuleCat.of S S)))ᵐᵒᵖ)
    (hφ : ∀ s, φ s = MulOpposite.op
      (End.of (F.inverse.map (ModuleCat.ofHom (LinearMap.toSpanSingleton S S s))))) :
    Nonempty (F.functor ≅ preadditiveCoyonedaObj (F.inverse.obj (ModuleCat.of S S)) ⋙
      ModuleCat.restrictScalars φ.toRingHom) := by
  have : F.symm.functor.Additive := F.symm.functor.additive_of_preserves_binary_products
  let adj := F.symm.toAdjunction
  let α : ∀ M : ModuleCat.{u} R, F.functor.obj M ≃ₗ[S]
      ((ModuleCat.restrictScalars φ.toRingHom).obj
        ((preadditiveCoyonedaObj (F.inverse.obj (ModuleCat.of S S))).obj M)) := fun M =>
    { toFun := fun y => (adj.homEquiv _ _).symm (ModuleCat.ofHom (LinearMap.toSpanSingleton S _ y))
      invFun := fun f => (adj.homEquiv _ _ f).hom 1
      left_inv := fun y => by simp
      right_inv := fun f => by
        dsimp only
        rw [ofHom_toSpanSingleton_hom_one]
        exact (adj.homEquiv _ _).symm_apply_apply f
      map_add' := fun y z => by
        change (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) (y + z))) =
          (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) y)) +
          (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) z))
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S _ (y + z)) =
          ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) y) +
            ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) z) by ext; simp]
        simp only [Adjunction.homEquiv_counit, Functor.map_add, Preadditive.add_comp]
      map_smul' := fun s y => by
        change (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) (s • y))) =
          (φ s).unop.asHom ≫ (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) y))
        rw [hφ, show ModuleCat.ofHom (LinearMap.toSpanSingleton S _ (s • y)) =
          ModuleCat.ofHom (LinearMap.toSpanSingleton S S s) ≫
            ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) y) by
              ext; simp]
        rw [Adjunction.homEquiv_naturality_left_symm]
        rfl }
  refine ⟨NatIso.ofComponents (fun M => (α M).toModuleIso) (fun {M M'} h => ?_)⟩
  ext y
  change (adj.homEquiv _ _).symm (ModuleCat.ofHom
      (LinearMap.toSpanSingleton S (F.functor.obj M') ((F.functor.map h).hom y))) =
    (adj.homEquiv _ _).symm (ModuleCat.ofHom
      (LinearMap.toSpanSingleton S (F.functor.obj M) y)) ≫ h
  rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S _ ((F.functor.map h).hom y)) =
    ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) y) ≫ F.symm.inverse.map h by
      ext; simp]
  rw [Adjunction.homEquiv_naturality_right_symm]

/-- The progenerator theorem: if `P` is a finitely generated projective generator over a ring `R`
(every `R`-module is a quotient of a direct sum of copies of `P`), then sending each module `M` to
`Hom_R(P, M)` is an equivalence from `R`-modules to modules over `S = End_R(P)`, with self-maps
written on the right (`st` means first `s`, then `t`), which is the opposite ring `(End P)ᵐᵒᵖ`. -/
theorem hom_out_of_progenerator_is_equivalence {R : Type u} [Ring R]
    (P : Type u) [AddCommGroup P] [Module R P]
    (hfin : Module.Finite R P) (hproj : Module.Projective R P)
    (hgen : ∀ (M : Type u) [AddCommGroup M] [Module R M],
      ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f) :
    (preadditiveCoyonedaObj (ModuleCat.of R P)).IsEquivalence := by
  classical
  have hsep := isSeparator_of_gen P hgen
  have : Projective (ModuleCat.of R P) := (IsProjective.iff_projective P).1 hproj
  have : (preadditiveCoyonedaObj (ModuleCat.of R P)).Faithful :=
    (isSeparator_iff_faithful_preadditiveCoyonedaObj _).1 hsep
  have : (preadditiveCoyonedaObj (ModuleCat.of R P)).Full :=
    IsGrothendieckAbelian.GabrielPopescu.full _ hsep
  have : (preadditiveCoyonedaObj (ModuleCat.of R P)).EssSurj := ⟨fun N => by
    let π : (N →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) →ₗ[(End (ModuleCat.of R P))ᵐᵒᵖ] N :=
      Finsupp.linearCombination _ id
    have hπ : Function.Surjective π := fun n => ⟨Finsupp.single n 1, by simp [π]⟩
    let g : (LinearMap.ker π →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) →ₗ[(End (ModuleCat.of R P))ᵐᵒᵖ]
        (N →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) := Finsupp.linearCombination _ Subtype.val
    have hg : LinearMap.range g = LinearMap.ker π := by
      simp only [g, Finsupp.range_linearCombination, Subtype.range_coe_subtype]
      exact Submodule.span_eq (LinearMap.ker π)
    obtain ⟨e1⟩ := progen_free_iso P hfin (LinearMap.ker π)
    obtain ⟨e2⟩ := progen_free_iso P hfin N
    let f := (preadditiveCoyonedaObj (ModuleCat.of R P)).preimage
      (e1.hom ≫ ModuleCat.ofHom g ≫ e2.inv)
    have hf : (preadditiveCoyonedaObj (ModuleCat.of R P)).map f =
        e1.hom ≫ ModuleCat.ofHom g ≫ e2.inv := Functor.map_preimage _ _
    exact ⟨Limits.cokernel f, ⟨Limits.PreservesCokernel.iso _ f ≪≫ Limits.cokernelIsoOfEq hf ≪≫
      Limits.cokernelEpiComp _ _ ≪≫ Limits.cokernelCompIsIso _ _ ≪≫
      ModuleCat.cokernelIsoRangeQuotient _ ≪≫
      ((Submodule.quotEquivOfEq _ _ hg).trans (π.quotKerEquivOfSurjective hπ)).toModuleIso⟩⟩⟩
  exact {}

/-- The matrix case: for every ring `R` and every `n ≥ 1`, sending an `R`-module `M` to the column
vectors `Mⁿ`, with matrices acting by matrix multiplication, is an equivalence from `R`-modules to
`Mₙ(R)`-modules. -/
theorem column_vectors_equivalence (R : Type u) [Ring R] (n : ℕ) (hn : 0 < n) :
    (ModuleCat.toMatrixModCat R (Fin n)).IsEquivalence := by
  exact (ModuleCat.matrixEquivalence R (⟨0, hn⟩ : Fin n)).isEquivalence_functor

/-- Morita's theorem, the converse: every equivalence `F` from `R`-modules to `S`-modules is of the
progenerator form. There is a finitely generated projective generator `P` over `R` and a ring
isomorphism `S ≅ End_R(P)` (maps written on the right) under which `F` is `Hom_R(P, -)`. -/
theorem every_module_equivalence_comes_from_progenerator {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S) :
    ∃ (P : ModuleCat.{u} R) (φ : S ≃+* (End P)ᵐᵒᵖ),
      Module.Finite R P ∧ Module.Projective R P ∧
      (∀ (M : Type u) [AddCommGroup M] [Module R M],
        ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f) ∧
      Nonempty (F.functor ≅
        preadditiveCoyonedaObj P ⋙ ModuleCat.restrictScalars φ.toRingHom) := by
  obtain ⟨φ, hφ⟩ := exists_ringEquiv_of_equivalence F
  have hsep : IsSeparator (F.inverse.obj (ModuleCat.of S S)) :=
    (isSeparator_self S).of_equivalence F.symm
  have hproj : Projective (F.inverse.obj (ModuleCat.of S S)) :=
    (F.symm.map_projective_iff _).2 ((IsProjective.iff_projective S).1 inferInstance)
  exact ⟨F.inverse.obj (ModuleCat.of S S), φ, finite_of_equivalence F,
    ModuleCat.projective_of_module_projective _, fun M _ _ => gen_of_isSeparator _ hsep M,
    natIso_of_equivalence F φ hφ⟩

-- M_2(Q) is not commutative: E12 E21 - E21 E12 = [[1, 0], [0, -1]].
example : !![(0 : ℚ), 1; 0, 0] * !![0, 0; 1, 0] - !![0, 0; 1, 0] * !![0, 1; 0, 0]
    = !![1, 0; 0, -1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- e = E11 is full: E21 E11 E12 = E22, and E11 + E22 = 1, so M_2(Q) e M_2(Q) = M_2(Q).
example : !![(0 : ℚ), 0; 1, 0] * !![1, 0; 0, 0] * !![0, 1; 0, 0] = !![0, 0; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

example : !![(1 : ℚ), 0; 0, 0] + !![0, 0; 0, 1] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- p2 = (2, 1 + sqrt-5): no a + b sqrt-5 has norm a^2 + 5b^2 = 2 (|a|, |b| ≤ 2 covers every case).
example : ∀ a ∈ Finset.Icc (-2 : ℤ) 2, ∀ b ∈ Finset.Icc (-2 : ℤ) 2, a ^ 2 + 5 * b ^ 2 ≠ 2 := by
  decide

-- p2^2 = (2): (1 + sqrt-5)^2 = -4 + 2 sqrt-5, and 2 = (2 + 2 sqrt-5) - (-4 + 2 sqrt-5) - 4.
example : ((1 : ℤ√(-5)) + ⟨0, 1⟩) ^ 2 = ⟨-4, 2⟩ := by
  ext <;> simp [sq]

example : (⟨2, 2⟩ : ℤ√(-5)) - ⟨-4, 2⟩ - 4 = 2 := by
  ext <;> simp

#print axioms isSeparator_of_gen
#print axioms progen_free_apply
#print axioms progen_free_iso
#print axioms isSeparator_self
#print axioms gen_of_isSeparator
#print axioms isCompactElement_orderIso
#print axioms finite_of_equivalence
#print axioms ofHom_toSpanSingleton_hom_one
#print axioms exists_ringEquiv_of_equivalence
#print axioms natIso_of_equivalence
#print axioms hom_out_of_progenerator_is_equivalence
#print axioms column_vectors_equivalence
#print axioms every_module_equivalence_comes_from_progenerator
