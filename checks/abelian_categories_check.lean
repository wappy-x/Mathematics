-- Abelian categories: modules over any ring and sheaves of abelian groups on any space have a zero object, biproducts, kernels and cokernels, and an isomorphism from coimage to image for every arrow, while the finitely generated free abelian groups admit no abelian structure because times 2 on ℤ is mono and epi with no inverse.
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.Grp.Abelian
import Mathlib.CategoryTheory.Sites.Abelian
import Mathlib.Topology.Sheaves.Abelian
import Mathlib.Data.Int.Interval
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.Data.ZMod.Basic

open CategoryTheory CategoryTheory.Limits

universe u v

/-- Modules over a ring form an abelian category: there is a zero object and every two modules
have a biproduct, every R-linear arrow has a kernel and a cokernel, and for every arrow
f : M → N the comparison arrow from the coimage (M with the kernel blurred out) to the image
(the part of N the cokernel kills) is an isomorphism. -/
theorem moduleCat_coimage_image_comparison_isIso (R : Type u) [Ring R] :
    HasZeroObject (ModuleCat.{v} R) ∧ HasBinaryBiproducts (ModuleCat.{v} R) ∧
      HasKernels (ModuleCat.{v} R) ∧ HasCokernels (ModuleCat.{v} R) ∧
      ∀ {M N : ModuleCat.{v} R} (f : M ⟶ N), IsIso (Abelian.coimageImageComparison f) := by
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun f => inferInstance⟩

/-- Sheaves of abelian groups on a topological space X form an abelian category: zero object,
biproducts, kernels, cokernels (the sheafified quotient), and for every arrow of sheaves the
comparison arrow from the coimage to the image is an isomorphism. -/
theorem sheaf_addCommGrp_coimage_image_comparison_isIso (X : TopCat.{u}) :
    HasZeroObject (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      HasBinaryBiproducts (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      HasKernels (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      HasCokernels (TopCat.Sheaf AddCommGrpCat.{u} X) ∧
      ∀ {F G : TopCat.Sheaf AddCommGrpCat.{u} X} (f : F ⟶ G),
        IsIso (Abelian.coimageImageComparison f) := by
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun f => inferInstance⟩

/-- The finitely generated free abelian groups (the grids ℤⁿ), with all group homomorphisms
between them as arrows: a full subcategory of abelian groups. -/
abbrev FreeFGAb : Type 1 :=
  ObjectProperty.FullSubcategory
    (fun A : AddCommGrpCat.{0} => Module.Free ℤ A ∧ Module.Finite ℤ A)

/-- ℤ as an object of the category of finitely generated free abelian groups. -/
def zFree : FreeFGAb :=
  ⟨AddCommGrpCat.of ℤ, inferInstanceAs (Module.Free ℤ ℤ), inferInstanceAs (Module.Finite ℤ ℤ)⟩

/-- The arrow "times 2" from ℤ to ℤ in the category of finitely generated free abelian groups. -/
def timesTwo : zFree ⟶ zFree :=
  ObjectProperty.homMk (AddCommGrpCat.ofHom (AddMonoidHom.mulLeft (2 : ℤ)))

/-- Among finitely generated free abelian groups, times 2 on ℤ is mono (it kills nothing) and
epi (no arrow out of ℤ into a grid is killed by it), yet it is not an isomorphism; so this
category carries no abelian structure at all. -/
theorem free_fg_abelian_groups_not_abelian :
    Mono timesTwo ∧ Epi timesTwo ∧ ¬ IsIso timesTwo ∧ IsEmpty (Abelian FreeFGAb) := by
  have hmono : Mono timesTwo := by
    constructor
    intro W g h hgh
    ext x
    let φ : W.obj →+ ℤ := g.hom.hom
    let ψ : W.obj →+ ℤ := h.hom.hom
    have := congrArg (fun k => k.hom.hom x) hgh
    have h' : (2 : ℤ) * φ x = 2 * ψ x := this
    have h'' : φ x = ψ x := mul_left_cancel₀ two_ne_zero h'
    exact h''
  have hepi : Epi timesTwo := by
    constructor
    intro W g h hgh
    let φ : ℤ →+ W.obj := g.hom.hom
    let ψ : ℤ →+ W.obj := h.hom.hom
    have h1 := congrArg (fun k => k.hom.hom (1 : ℤ)) hgh
    have h1' : φ ((2 : ℤ) * 1) = ψ ((2 : ℤ) * 1) := h1
    have : Module.Free ℤ W.obj := W.property.1
    have h2 : (2 : ℤ) • φ 1 = (2 : ℤ) • ψ 1 := by
      rw [← map_zsmul, ← map_zsmul]
      simpa using h1'
    have h3 : φ 1 = ψ 1 := smul_right_injective _ two_ne_zero h2
    have h4 : φ = ψ := AddMonoidHom.ext_int h3
    ext x
    exact DFunLike.congr_fun h4 x
  have hniso : ¬ IsIso timesTwo := by
    intro hI
    let φ : ℤ →+ ℤ := (inv timesTwo).hom.hom
    have := congrArg (fun k => k.hom.hom (1 : ℤ)) (IsIso.inv_hom_id timesTwo)
    have h' : (2 : ℤ) * φ 1 = 1 := this
    omega
  refine ⟨hmono, hepi, hniso, ⟨fun hA => ?_⟩⟩
  -- The full-subcategory zero morphisms differ syntactically from those of `hA`, so the
  -- balanced structure coming from `hA` is assembled by hand.
  have hB : Balanced FreeFGAb :=
    @balanced_of_strongMonoCategory _ _
      (@strongMonoCategory_of_regularMonoCategory _ _
        (@regularMonoCategoryOfNormalMonoCategory _ _
          (@Preadditive.preadditiveHasZeroMorphisms _ _ hA.toPreadditive)
          hA.toIsNormalMonoCategory))
  exact hniso (@isIso_of_mono_of_epi _ _ hB _ _ _ hmono hepi)

/-! Worked numbers from the card. The house ring R = F₂[x]/(x²) is written in coordinates:
a + b·x is the pair (a, b) over ZMod 2, and times x sends (a, b) to (0, a). -/

-- times x on R kills 2 members, {0, x}
example : (Finset.univ.filter
    (fun v : ZMod 2 × ZMod 2 => ((0 : ZMod 2), v.1) = 0)).card = 2 := by decide

-- times x on R reaches 2 members, {0, x}
example : (Finset.univ.image
    (fun v : ZMod 2 × ZMod 2 => ((0 : ZMod 2), v.1))).card = 2 := by decide

-- R has 4 members, so the coimage R/ker has 4 / 2 = 2 classes, matching the image
example : Fintype.card (ZMod 2 × ZMod 2) / 2 = 2 := by decide

-- the 66 R-linear arrows among F₂, R and R ⊕ F₂, pair by pair
example : 2 + 2 + 4 + 2 + 4 + 8 + 4 + 8 + 32 = 66 := by norm_num

-- the 32 arrows R ⊕ F₂ → R ⊕ F₂ against the four corners
example : 4 * 2 * 2 * 2 = 32 := by norm_num

-- Z/2 has 2 members killed by 2
example : (Finset.univ.filter (fun v : ZMod 2 => 2 * v = 0)).card = 2 := by decide

-- in the window -12 … 12 only 0 is killed by 2, and no whole number h has 2h = 1
example : ((Finset.Icc (-12 : ℤ) 12).filter (fun v => 2 * v = 0)).card = 1 := by decide
example : ∀ h ∈ Finset.Icc (-12 : ℤ) 12, 2 * h ≠ 1 := by decide

-- the only linear map k → k (k = F₂, a map is times c) sending all of k into the mark 0 is zero
example : (Finset.univ.filter (fun c : ZMod 2 => ∀ v : ZMod 2, c * v = 0)).card = 1 := by decide

#print axioms moduleCat_coimage_image_comparison_isIso
#print axioms sheaf_addCommGrp_coimage_image_comparison_isIso
#print axioms free_fg_abelian_groups_not_abelian
