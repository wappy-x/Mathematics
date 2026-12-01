-- Fibrations: the category of elements and the Grothendieck construction are fibrations, whose cartesian arrows are those with invertible fibre part, and restriction of scalars gives the cartesian lifts of modules over rings.
import Mathlib.CategoryTheory.FiberedCategory.Fibered
import Mathlib.CategoryTheory.FiberedCategory.Grothendieck
import Mathlib.CategoryTheory.Elements
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.Algebra.Category.ModuleCat.Pseudofunctor
import Mathlib.Data.ZMod.Basic

open CategoryTheory Opposite Functor

universe v u w v₂ u₂

namespace GrothendieckFibrations

variable {𝒮 : Type u} [Category.{v} 𝒮]

instance fiberInclusion_reflectsIsomorphisms {𝒳 : Type*} [Category 𝒳] (p : 𝒳 ⥤ 𝒮) (S : 𝒮) :
    (Fiber.fiberInclusion : Fiber p S ⥤ 𝒳).ReflectsIsomorphisms where
  reflects {a b} k hk := by
    obtain ⟨i, h1, h2⟩ := hk
    have : IsHomLift p (𝟙 S) i := by
      have : IsIso (Fiber.fiberInclusion.map k) := ⟨i, h1, h2⟩
      have := IsHomLift.lift_id_inv_isIso p S (Fiber.fiberInclusion.map k)
      convert this
      exact (IsIso.inv_eq_of_hom_inv_id h1).symm
    refine ⟨⟨⟨i, this⟩, ?_, ?_⟩⟩
    · apply Fiber.hom_ext
      exact h1
    · apply Fiber.hom_ext
      exact h2

set_option backward.isDefEq.respectTransparency false in
lemma coGrothendieck_isIso_mk_iff {F : Pseudofunctor (LocallyDiscrete 𝒮ᵒᵖ) Cat.{v₂, u₂}} {S : 𝒮}
    {u v : F.obj ⟨op S⟩} (g : u ⟶ (F.map (𝟙 S).op.toLoc).toFunctor.obj v) :
    IsIso (show (⟨S, u⟩ : Pseudofunctor.CoGrothendieck F) ⟶ ⟨S, v⟩ from ⟨𝟙 S, g⟩) ↔ IsIso g := by
  have h : (show (⟨S, u⟩ : Pseudofunctor.CoGrothendieck F) ⟶ ⟨S, v⟩ from ⟨𝟙 S, g⟩) =
      (Pseudofunctor.CoGrothendieck.ι F S).map (g ≫ (F.mapId ⟨op S⟩).hom.toNatTrans.app v) := by
    ext
    · rfl
    · simp
  have hI : IsIso ((F.mapId ⟨op S⟩).hom.toNatTrans.app v) :=
    ((Cat.Hom.toNatIso (F.mapId ⟨op S⟩)).app v).isIso_hom
  rw [h]
  constructor
  · intro hi
    have : (Pseudofunctor.CoGrothendieck.ι F S).ReflectsIsomorphisms := by
      change (Fiber.inducedFunctor (Pseudofunctor.CoGrothendieck.comp_const F S) ⋙
        Fiber.fiberInclusion).ReflectsIsomorphisms
      infer_instance
    have := isIso_of_reflects_iso (g ≫ (F.mapId ⟨op S⟩).hom.toNatTrans.app v)
      (Pseudofunctor.CoGrothendieck.ι F S)
    exact IsIso.of_isIso_comp_right g ((F.mapId ⟨op S⟩).hom.toNatTrans.app v)
  · intro hi
    infer_instance

set_option backward.isDefEq.respectTransparency false in
lemma coGrothendieck_isStronglyCartesian_iff {F : Pseudofunctor (LocallyDiscrete 𝒮ᵒᵖ) Cat.{v₂, u₂}}
    {a b : Pseudofunctor.CoGrothendieck F} (φ : a ⟶ b) :
    (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian φ.base φ ↔ IsIso φ.fiber := by
  have hφ : (Pseudofunctor.CoGrothendieck.forget F).IsHomLift φ.base φ :=
    Functor.IsHomLift.map (p := Pseudofunctor.CoGrothendieck.forget F) φ
  have hφ' : (Pseudofunctor.CoGrothendieck.forget F).IsHomLift (𝟙 a.base ≫ φ.base) φ := by
    simpa using hφ
  have hψ := Pseudofunctor.CoGrothendieck.isStronglyCartesian_homCartesianLift b.fiber φ.base
  let χ := Pseudofunctor.CoGrothendieck.homCartesianLift φ.base (𝟙 a.base) φ
  have hcomp : χ ≫ Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base = φ := by
    exact Pseudofunctor.CoGrothendieck.Hom.ext _ _ (by simp [χ])
      (by simp [χ, ← Cat.Hom₂.comp_app])
  have hχ : IsIso χ ↔ IsIso φ.fiber := by
    rw [coGrothendieck_isIso_mk_iff]
    simp
  constructor
  · intro h
    have h2 : (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian (𝟙 a.base ≫ φ.base)
        (χ ≫ Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base) := by
      rw [hcomp, Category.id_comp]; exact h
    have : (Pseudofunctor.CoGrothendieck.forget F).IsHomLift (𝟙 a.base) χ := inferInstance
    have h3 := IsStronglyCartesian.of_comp (Pseudofunctor.CoGrothendieck.forget F)
      (f := 𝟙 a.base) (φ := χ) (g := φ.base)
      (ψ := Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base)
    have := IsStronglyCartesian.isIso_of_base_isIso (Pseudofunctor.CoGrothendieck.forget F)
      (𝟙 a.base) χ
    exact hχ.1 this
  · intro h
    have : IsIso χ := hχ.2 h
    have : (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian (𝟙 a.base) χ :=
      IsStronglyCartesian.of_isIso _ _ _
    have h2 : (Pseudofunctor.CoGrothendieck.forget F).IsStronglyCartesian (𝟙 a.base ≫ φ.base)
        (χ ≫ Pseudofunctor.CoGrothendieck.cartesianLift b.fiber φ.base) := inferInstance
    rw [hcomp, Category.id_comp] at h2
    exact h2

lemma elements_isStronglyCartesian (D : 𝒮ᵒᵖ ⥤ Type w) {e e' : (D.Elements)ᵒᵖ} (φ : e' ⟶ e) :
    (Functor.Elements.π D).leftOp.IsStronglyCartesian ((Functor.Elements.π D).leftOp.map φ) φ where
  universal_property' {a'} g φ' hφ' := by
    have hg : g ≫ (Functor.Elements.π D).leftOp.map φ = (Functor.Elements.π D).leftOp.map φ' :=
      IsHomLift.eq_of_isHomLift _ _ _
    let χ : a' ⟶ e' := Quiver.Hom.op
      { hom := g.op
        map_val := by
          have h1 := φ.unop.map_val
          have h2 := φ'.unop.map_val
          have h3 : φ'.unop.hom = φ.unop.hom ≫ g.op := by
            have := congrArg Quiver.Hom.op hg
            simpa using this.symm
          rw [← h1, ← h2, h3]
          simp }
    have hχ : (Functor.Elements.π D).leftOp.map χ = g := rfl
    refine ⟨χ, ⟨hχ ▸ inferInstance, ?_⟩, ?_⟩
    · apply Quiver.Hom.unop_inj
      ext
      simpa [χ] using hg
    · rintro ψ ⟨hψ, -⟩
      have := IsHomLift.eq_of_isHomLift (p := (Functor.Elements.π D).leftOp) g ψ
      apply Quiver.Hom.unop_inj
      ext
      simpa [χ] using this.symm

#print axioms fiberInclusion_reflectsIsomorphisms
#print axioms coGrothendieck_isIso_mk_iff
#print axioms coGrothendieck_isStronglyCartesian_iff
#print axioms elements_isStronglyCartesian

/-- The Grothendieck construction of a functor `F : 𝒮ᵒᵖ ⥤ Cat` (a category `F(i)` for each base
object, with reindexing `F(f)` running backwards along each base arrow) is a fibration over `𝒮`,
and an arrow `(f, g)` of it, with `g : Y ⟶ F(f)(X)` in the fibre, is cartesian exactly when its
fibre part `g` is an isomorphism. -/
theorem grothendieck_construction_is_fibration_and_cartesian_iff_iso
    (F : 𝒮ᵒᵖ ⥤ Cat.{v₂, u₂}) :
    (Pseudofunctor.CoGrothendieck.forget F.toPseudofunctor').IsFibered ∧
      ∀ {a b : Pseudofunctor.CoGrothendieck F.toPseudofunctor'} (φ : a ⟶ b),
        (Pseudofunctor.CoGrothendieck.forget F.toPseudofunctor').IsStronglyCartesian
            φ.base φ ↔ IsIso φ.fiber := by
  exact ⟨inferInstance, fun φ => coGrothendieck_isStronglyCartesian_iff φ⟩

/-- The category of elements of a presheaf `D : 𝒮ᵒᵖ ⥤ Type` (objects: a base object `i` with an
element `p ∈ D(i)`; an arrow `(j, q) ⟶ (i, p)` over `f : j ⟶ i` exactly when `D(f)(p) = q`) is a
fibration over `𝒮`, and it is discrete: over each base arrow `f` and at each object `e` above its
target there is exactly one arrow over `f` ending at `e`, and every arrow over `f` is cartesian. -/
theorem category_of_elements_is_discrete_fibration (D : 𝒮ᵒᵖ ⥤ Type w) :
    (Functor.Elements.π D).leftOp.IsFibered ∧
      ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e),
        (∃! x : Σ e' : (D.Elements)ᵒᵖ, e' ⟶ e,
            (Functor.Elements.π D).leftOp.IsHomLift f x.2) ∧
        ∀ (e' : (D.Elements)ᵒᵖ) (φ : e' ⟶ e), (Functor.Elements.π D).leftOp.IsHomLift f φ →
          (Functor.Elements.π D).leftOp.IsStronglyCartesian f φ := by
  have hall : ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e)
      (e' : (D.Elements)ᵒᵖ) (φ : e' ⟶ e), (Functor.Elements.π D).leftOp.IsHomLift f φ →
        (Functor.Elements.π D).leftOp.IsStronglyCartesian f φ := by
    intro e j f e' φ h
    obtain rfl := IsHomLift.domain_eq (Functor.Elements.π D).leftOp f φ
    obtain rfl := IsHomLift.eq_of_isHomLift (Functor.Elements.π D).leftOp f φ
    exact elements_isStronglyCartesian D φ
  let lift : ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e),
      Σ e' : (D.Elements)ᵒᵖ, e' ⟶ e := fun e j f =>
    ⟨op (D.elementsMk (op j) (D.map f.op e.unop.val)), Quiver.Hom.op { hom := f.op }⟩
  have hlift : ∀ (e : (D.Elements)ᵒᵖ) {j : 𝒮} (f : j ⟶ (Functor.Elements.π D).leftOp.obj e),
      (Functor.Elements.π D).leftOp.IsHomLift f (lift e f).2 := fun e j f =>
    Functor.IsHomLift.map (p := (Functor.Elements.π D).leftOp) (lift e f).2
  refine ⟨IsFibered.of_exists_isStronglyCartesian (fun e j f =>
    ⟨(lift e f).1, (lift e f).2, hall e f _ _ (hlift e f)⟩), fun e j f => ⟨?_, hall e f⟩⟩
  refine ⟨lift e f, hlift e f, ?_⟩
  rintro ⟨e', φ⟩ h
  dsimp only at h
  obtain rfl := IsHomLift.domain_eq (Functor.Elements.π D).leftOp f φ
  obtain rfl := IsHomLift.eq_of_isHomLift (Functor.Elements.π D).leftOp f φ
  obtain ⟨⟨x⟩⟩ := e'
  rename_i X
  obtain ⟨⟨g, hgx⟩⟩ := φ
  clear h
  change (unop e).obj ⟶ X at g
  dsimp at hgx
  have hgx' : x = (D.map g (unop e).val : D.obj X) := hgx.symm
  subst hgx'
  rfl

/-- Modules over varying rings form a fibration over rings, and the cartesian lift of a ring map
`σ : R ⟶ S` at an `S`-module `N` is restriction of scalars: the identity of `N`, seen as an arrow
from `(R, σ^* N)` to `(S, N)` over `σ`. -/
theorem restriction_of_scalars_is_cartesian_lift {R S : RingCat.{u}} (σ : R ⟶ S)
    (N : ModuleCat.{u} S) :
    (Pseudofunctor.CoGrothendieck.forget
        RingCat.moduleCatRestrictScalarsPseudofunctor.{u}).IsFibered ∧
      (Pseudofunctor.CoGrothendieck.forget
        RingCat.moduleCatRestrictScalarsPseudofunctor.{u}).IsStronglyCartesian σ
        (show (⟨R, (ModuleCat.restrictScalars σ.hom).obj N⟩ : Pseudofunctor.CoGrothendieck
            RingCat.moduleCatRestrictScalarsPseudofunctor.{u}) ⟶ ⟨S, N⟩ from ⟨σ, 𝟙 _⟩) := by
  exact ⟨inferInstance,
    Pseudofunctor.CoGrothendieck.isStronglyCartesian_homCartesianLift
      (F := RingCat.moduleCatRestrictScalarsPseudofunctor.{u}) N σ⟩

/-- The card's count: maps `ℤ/k → ℤ/6` over `ℤ → ℤ/6`, for `k = 1, …, 6`, number `gcd(k, 6)`. -/
example : (List.range 6).map (fun k => Nat.gcd (k + 1) 6) = [1, 2, 3, 2, 1, 6] := by decide

/-- A map from `ℤ/4` into `ℤ/6` read over `ℤ` is fixed by where `1` goes, a `v` with `4 v = 0`:
there are 2 such `v` (namely 0 and 3). -/
example : ((Finset.univ : Finset (ZMod 6)).filter (fun v => 4 * v = 0)).card = 2 := by decide

/-- The same count for every `k = 1, …, 6`: the `v ∈ ℤ/6` with `k v = 0` number `1, 2, 3, 2, 1, 6`. -/
example : (List.range 6).map (fun k =>
    ((Finset.univ : Finset (ZMod 6)).filter (fun v => ((k + 1 : ℕ) : ZMod 6) * v = 0)).card) =
    [1, 2, 3, 2, 1, 6] := by decide

#print axioms grothendieck_construction_is_fibration_and_cartesian_iff_iso
#print axioms category_of_elements_is_discrete_fibration
#print axioms restriction_of_scalars_is_cartesian_lift

end GrothendieckFibrations
