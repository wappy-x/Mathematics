-- Derived categories: arrows in the derived category of modules from M to N shifted n places are the Ext groups computed from a projective resolution, none exist for negative n, and every arrow of the derived category is a single roof.
import Mathlib.CategoryTheory.Abelian.Ext
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Homology.DerivedCategory.Fractions
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Homology.DerivedCategory.TStructure
import Mathlib.CategoryTheory.Abelian.Projective.Ext
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

universe w u v

open CategoryTheory Limits DerivedCategory

lemma extMk_zero_eq_zero_imp {C : Type u} [Category.{v} C] [Abelian C] [HasExt.{w} C]
    {X Y : C} (P : ProjectiveResolution X) (f : P.complex.X 0 ⟶ Y)
    (hf : P.complex.d 1 0 ≫ f = 0) (h : P.extMk f 1 rfl hf = 0) : f = 0 := by
  rw [← P.extEquivCohomologyClass.apply_eq_iff_eq, P.extEquivCohomologyClass_extMk,
    P.extEquivCohomologyClass_zero, CochainComplex.HomComplex.CohomologyClass.mk_eq_zero_iff,
    CochainComplex.HomComplex.Cocycle.toSingleMk_mem_coboundaries_iff _ _ _ _ _ 1 (by simp)] at h
  obtain ⟨g, hg⟩ := h
  have : g = 0 := (P.cochainComplex.isZero_of_isStrictlyLE 0 1 (by simp)).eq_of_src _ _
  rw [this, comp_zero] at hg
  rw [← cancel_epi (P.cochainComplexXIso (-(0 : ℕ)) 0 rfl).hom, comp_zero]
  exact hg.symm

#print axioms extMk_zero_eq_zero_imp

lemma ext_addEquiv_homology_sc' {R : Type u} [Ring R] [HasExt.{w} (ModuleCat.{u} R)]
    {M : ModuleCat.{u} R} (N : ModuleCat.{u} R) (P : ProjectiveResolution M) (n i : ℕ)
    (hi : (ComplexShape.up ℕ).prev n = i) :
    Nonempty (Abelian.Ext.{w} M N n ≃+
      ((P.complex.linearYonedaObj ℤ N).sc' i n (n + 1)).moduleCatLeftHomologyData.H) := by
  let S := (P.complex.linearYonedaObj ℤ N).sc' i n (n + 1)
  have hg (x : S.X₂) : S.g x = P.complex.d (n + 1) n ≫ x := by
    simp [S]; rfl
  have hf (x : S.X₁) : S.f x = P.complex.d n i ≫ x := by
    simp [S]; rfl
  let φ : LinearMap.ker S.g.hom →+ Abelian.Ext.{w} M N n :=
    { toFun x := P.extMk x.1 (n + 1) rfl (by rw [← hg]; exact x.2)
      map_zero' := P.extMk_zero _ _
      map_add' x y := (P.add_extMk _ _ _ _ _ _).symm }
  have hsurj : Function.Surjective φ := by
    intro α
    obtain ⟨f, hf, rfl⟩ := P.extMk_surjective α (n + 1) rfl
    exact ⟨⟨f, (hg f).trans hf⟩, rfl⟩
  have hker : φ.ker = (LinearMap.range S.moduleCatToCycles).toAddSubgroup := by
    ext x
    rw [AddMonoidHom.mem_ker, Submodule.mem_toAddSubgroup, LinearMap.mem_range]
    change P.extMk x.1 (n + 1) rfl (by rw [← hg]; exact x.2) = 0 ↔ _
    rcases n with _ | p
    · obtain rfl : 0 = i := CochainComplex.prev_nat_zero.symm.trans hi
      constructor
      · intro h
        have h0 := extMk_zero_eq_zero_imp P _ _ h
        exact ⟨0, Subtype.ext ((map_zero _).trans h0.symm)⟩
      · rintro ⟨y, hy⟩
        obtain ⟨x, hx⟩ := x
        have h0 : x = 0 := (congrArg Subtype.val hy).symm.trans
          ((hf y).trans (by rw [P.complex.shape 0 0 (by simp)]; exact zero_comp))
        subst h0
        exact P.extMk_zero _ _
    · obtain rfl : p = i := (CochainComplex.prev_nat_succ p).symm.trans hi
      refine (P.extMk_eq_zero_iff (Y := N) (n := p + 1) x.1 _ rfl _ p rfl).trans ⟨?_, ?_⟩
      · rintro ⟨g, hg'⟩
        exact ⟨g, Subtype.ext ((hf g).trans hg')⟩
      · rintro ⟨y, hy⟩
        exact ⟨y, (hf y).symm.trans (congrArg Subtype.val hy)⟩
  let e₃ := (QuotientAddGroup.quotientAddEquivOfEq hker.symm).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective φ hsurj)
  exact ⟨e₃.symm⟩

#print axioms ext_addEquiv_homology_sc'

/-- Hom equals Ext: for modules `M` and `N` over a ring `R` and `n ≥ 0`, the arrows in the
derived category `D(R)` from `M` to `N[n]` (each module placed as a complex in degree 0, and
`N[n]` moved `n` places left, into degree `-n`) form a group isomorphic to `Ext^n_R(M, N)`,
the `n`-th homology of `Hom(P, N)` for a projective resolution `P` of `M`. -/
theorem derived_hom_shift_equiv_ext (R : Type u) [Ring R]
    [HasDerivedCategory.{w} (ModuleCat.{u} R)] (M N : ModuleCat.{u} R) (n : ℕ) :
    Nonempty (((singleFunctor (ModuleCat.{u} R) 0).obj M ⟶
        ((singleFunctor (ModuleCat.{u} R) 0).obj N)⟦(n : ℤ)⟧) ≃+
      ((_root_.Ext ℤ (ModuleCat.{u} R) n).obj (Opposite.op M)).obj N) := by
  have : HasExt.{w} (ModuleCat.{u} R) := hasExt_of_hasDerivedCategory _
  let P : ProjectiveResolution M := projectiveResolution M
  let K := P.complex.linearYonedaObj ℤ N
  let S := K.sc' ((ComplexShape.up ℕ).prev n) n (n + 1)
  let e₂ : ((_root_.Ext ℤ (ModuleCat.{u} R) n).obj (Opposite.op M)).obj N ≅
      S.moduleCatLeftHomologyData.H :=
    P.isoExt n N ≪≫ K.homologyIsoSc' _ n (n + 1) rfl (by simp) ≪≫ S.moduleCatHomologyIso
  obtain ⟨e₃⟩ := ext_addEquiv_homology_sc'.{w} N P n _ rfl
  exact ⟨(Abelian.Ext.homAddEquiv (X := M) (Y := N) (n := n)).symm.trans
    (e₃.trans e₂.toLinearEquiv.toAddEquiv.symm)⟩

/-- The shift goes left: for modules `M` and `N` over a ring `R` and `n < 0`, the only arrow
in the derived category from `M` to `N[n]` is `0`. -/
theorem derived_hom_shift_eq_zero_of_neg (R : Type u) [Ring R]
    [HasDerivedCategory.{w} (ModuleCat.{u} R)] (M N : ModuleCat.{u} R) (n : ℤ) (hn : n < 0)
    (f : (singleFunctor (ModuleCat.{u} R) 0).obj M ⟶
      ((singleFunctor (ModuleCat.{u} R) 0).obj N)⟦n⟧) :
    f = 0 := by
  have : TStructure.t.IsGE (((singleFunctor (ModuleCat.{u} R) 0).obj N)⟦n⟧) (-n) :=
    TStructure.t.isGE_shift _ 0 n (-n) (by lia)
  exact TStructure.t.zero f 0 (-n) (by lia)

/-- Every arrow is a single roof: in the derived category of an abelian category, every arrow
`f : X ⟶ Y` between complexes is `f s⁻¹`, a quasi-isomorphism `s : X' ⟶ X` followed backwards
and then a chain map `g : X' ⟶ Y` forwards. -/
theorem derived_arrow_eq_roof {C : Type u} [Category.{v} C] [Abelian C]
    [HasDerivedCategory.{w} C] {X Y : CochainComplex C ℤ} (f : Q.obj X ⟶ Q.obj Y) :
    ∃ (X' : CochainComplex C ℤ) (s : X' ⟶ X) (_ : QuasiIso s) (g : X' ⟶ Y),
      f = inv (Q.map s) ≫ Q.map g := by
  obtain ⟨X', s, hs, g, rfl⟩ := right_fac f
  exact ⟨X', s, (isIso_Q_map_iff_quasiIso (φ := s)).1 hs, g, rfl⟩

-- Times 2 on Z kills nothing: the only g with 2g = 0 is 0, so no nonzero map Z/2 → Z.
example : ∀ g : ℤ, 2 * g = 0 → g = 0 := by omega

-- Z/2 → Z/4, 1 ↦ 2, is a map of groups because 2 · 2 = 0 in Z/4.
example : (2 : ZMod 4) * 2 = 0 := by decide

-- Hom_D(Z/m, Z/n[1]) has gcd(m, n) elements, for (m, n) = (2, 2), (4, 6), (3, 4), (3, 9).
example : Nat.gcd 2 2 = 2 ∧ Nat.gcd 4 6 = 2 ∧ Nat.gcd 3 4 = 1 ∧ Nat.gcd 3 9 = 3 := by decide

-- The complex X = [Z → Z² → Z²]: d⁻¹ ∘ d⁻² = 0, and the basis change U (det −1) makes each
-- map have one nonzero entry.
example : !![(3 : ℤ), -3; 0, 0] * !![(2 : ℤ); 2] = !![0; 0] := by decide
example : !![(1 : ℤ), 1; 1, 0] * !![(0 : ℤ), 1; 1, -1] = 1 := by decide
example : !![(0 : ℤ), 1; 1, -1] * !![(2 : ℤ); 2] = !![2; 0] := by decide
example : !![(3 : ℤ), -3; 0, 0] * !![(1 : ℤ), 1; 1, 0] = !![0, 3; 0, 0] := by decide
example : Matrix.det !![(1 : ℤ), 1; 1, 0] = -1 := by
  rw [Matrix.det_fin_two_of]; norm_num

#print axioms derived_hom_shift_equiv_ext
#print axioms derived_hom_shift_eq_zero_of_neg
#print axioms derived_arrow_eq_roof
