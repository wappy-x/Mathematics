-- Triangulated categories: in a pretriangulated category every object W turns each distinguished triangle into a long exact sequence of Hom groups, cones exist and are unique up to isomorphism, and the derived category of an abelian category is triangulated.
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval

open CategoryTheory CategoryTheory.Limits CategoryTheory.Pretriangulated

section Pretriangulated

variable {C : Type*} [Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

omit [HasZeroObject C] [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive]
  [Pretriangulated C] in
lemma comp_iso_eq_zero_iff {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) [IsIso g] :
    f ≫ g = 0 ↔ f = 0 := by
  constructor
  · intro h
    simpa using congrArg (· ≫ inv g) h
  · rintro rfl; simp

#print axioms comp_iso_eq_zero_iff

lemma exact_shift_mid (W : C) {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (h : Z ⟶ X⟦(1 : ℤ)⟧)
    (hT : Triangle.mk f g h ∈ distTriang C) (i : ℤ) (x : W ⟶ Y⟦i⟧) :
    x ≫ g⟦i⟧' = 0 ↔ ∃ y : W ⟶ X⟦i⟧, y ≫ f⟦i⟧' = x := by
  have hS : Triangle.mk (i.negOnePow • f⟦i⟧') (i.negOnePow • g⟦i⟧')
      (i.negOnePow • h⟦i⟧' ≫ (shiftFunctorComm C 1 i).hom.app X) ∈ distTriang C :=
    Triangle.shift_distinguished _ hT i
  constructor
  · intro hx
    obtain ⟨y, hy⟩ := Triangle.coyoneda_exact₂ _ hS x (by
      dsimp only [Triangle.mk_mor₂]
      rw [Linear.comp_units_smul, hx, smul_zero])
    refine ⟨i.negOnePow • y, ?_⟩
    dsimp only [Triangle.mk_mor₁] at hy
    rw [hy, Linear.comp_units_smul, Linear.units_smul_comp]
  · rintro ⟨y, rfl⟩
    have hfg : f ≫ g = 0 := comp_distTriang_mor_zero₁₂ _ hT
    rw [Category.assoc, ← Functor.map_comp, hfg, Functor.map_zero, comp_zero]

#print axioms exact_shift_mid

/-- The long exact Hom sequence. Let `A --f--> B --g--> C --δ--> A[1]` be a distinguished
triangle in a category satisfying TR1 to TR3, and let `W` be any test object. For every shift
`i`, in the sequence
`Hom(W, A[i]) --f_*--> Hom(W, B[i]) --g_*--> Hom(W, C[i]) --δ_*--> Hom(W, A[i+1]) --f_*--> Hom(W, B[i+1])`
(each map is "compose with the shifted arrow", and `δ_*` composes with `δ[i]` followed by the
identification `A[1][i] = A[i+1]`), the arrows killed by each map are exactly the arrows hit by
the map before it. Taken over all `i`, this is exactness at every place of the long sequence. -/
theorem hom_long_exact_sequence (W : C) (T : Triangle C) (hT : T ∈ distTriang C) (i : ℤ) :
    (∀ x : W ⟶ T.obj₂⟦i⟧, x ≫ T.mor₂⟦i⟧' = 0 ↔
      ∃ y : W ⟶ T.obj₁⟦i⟧, y ≫ T.mor₁⟦i⟧' = x) ∧
    (∀ x : W ⟶ T.obj₃⟦i⟧,
      x ≫ T.mor₃⟦i⟧' ≫ (shiftFunctorAdd' C 1 i (i + 1) (add_comm 1 i)).inv.app T.obj₁ = 0 ↔
      ∃ y : W ⟶ T.obj₂⟦i⟧, y ≫ T.mor₂⟦i⟧' = x) ∧
    (∀ x : W ⟶ T.obj₁⟦i + 1⟧, x ≫ T.mor₁⟦i + 1⟧' = 0 ↔
      ∃ y : W ⟶ T.obj₃⟦i⟧,
        y ≫ T.mor₃⟦i⟧' ≫ (shiftFunctorAdd' C 1 i (i + 1) (add_comm 1 i)).inv.app T.obj₁ = x) := by
  have hR : Triangle.mk T.mor₂ T.mor₃ (-T.mor₁⟦(1 : ℤ)⟧') ∈ distTriang C :=
    rot_of_distTriang _ hT
  have hRR : Triangle.mk T.mor₃ (-T.mor₁⟦(1 : ℤ)⟧') (-T.mor₂⟦(1 : ℤ)⟧') ∈ distTriang C :=
    rot_of_distTriang _ hR
  refine ⟨exact_shift_mid W T.mor₁ T.mor₂ T.mor₃ hT i, ?_, ?_⟩
  · intro x
    rw [← Category.assoc, comp_iso_eq_zero_iff]
    exact exact_shift_mid W _ _ _ hR i x
  · intro x
    set e := (shiftFunctorAdd' C 1 i (i + 1) (add_comm 1 i))
    have nat : e.hom.app T.obj₁ ≫ (T.mor₁⟦(1:ℤ)⟧')⟦i⟧' = T.mor₁⟦i + 1⟧' ≫ e.hom.app T.obj₂ :=
      (e.hom.naturality T.mor₁).symm
    have key := exact_shift_mid W _ _ _ hRR i (x ≫ e.hom.app T.obj₁)
    simp only [Functor.map_neg, Preadditive.comp_neg, neg_eq_zero, Category.assoc] at key
    rw [nat, ← Category.assoc, comp_iso_eq_zero_iff] at key
    rw [key]
    constructor
    · rintro ⟨y, hy⟩
      refine ⟨y, ?_⟩
      rw [← Category.assoc, hy, Category.assoc, Iso.hom_inv_id_app, Category.comp_id]
    · rintro ⟨y, rfl⟩
      refine ⟨y, ?_⟩
      simp

/-- Cones exist and are unique up to isomorphism. Every arrow `f : A ⟶ B` sits in a
distinguished triangle `A --f--> B --> Z --> A[1]`, and any two such triangles have isomorphic
third corners `Z ≅ Z'` (the isomorphism itself is not unique). -/
theorem cone_exists_and_unique_up_to_iso {A B : C} (f : A ⟶ B) :
    (∃ (Z : C) (g : B ⟶ Z) (h : Z ⟶ A⟦(1 : ℤ)⟧), Triangle.mk f g h ∈ distTriang C) ∧
    ∀ (Z Z' : C) (g : B ⟶ Z) (h : Z ⟶ A⟦(1 : ℤ)⟧) (g' : B ⟶ Z') (h' : Z' ⟶ A⟦(1 : ℤ)⟧),
      Triangle.mk f g h ∈ distTriang C → Triangle.mk f g' h' ∈ distTriang C →
        Nonempty (Z ≅ Z') := by
  refine ⟨distinguished_cocone_triangle f, ?_⟩
  intro Z Z' g h g' h' hT hT'
  obtain ⟨e, -⟩ := exists_iso_of_arrow_iso _ _ hT hT' (Iso.refl _)
  exact ⟨Triangle.π₃.mapIso e⟩

end Pretriangulated

/-- The derived category of an abelian category is triangulated: it satisfies TR1 to TR3 and
the octahedral axiom TR4 (Weibel, sections 10.2 to 10.4). -/
theorem derivedCategory_isTriangulated (A : Type*) [Category A] [Abelian A]
    [HasDerivedCategory A] : IsTriangulated (DerivedCategory A) := by
  infer_instance

-- Hom(Z/2, Z) is the kernel of "times 2" on Z: only 0 (checked on -20..20).
example : (Finset.Icc (-20 : ℤ) 20).filter (fun x => 2 * x = 0) = {0} := by decide

-- Hom(Z/2, Z/2) is the kernel of "times 2" on Z/2: both elements, so 2 arrows.
example : (Finset.univ.filter (fun x : ZMod 2 => 2 * x = 0)).card = 2 := by decide

-- Ext^1(Z/2, Z/2) is the cokernel of "times 2" on Z/2: the image is {0}, leaving 2 classes.
example : Finset.univ.image (fun x : ZMod 2 => 2 * x) = {0} := by decide

-- The long sequence has sizes 1, 1, 2, 2, 2, 2, 1: alternating product 1/1.
example : (1 * 2 * 2 * 1 : ℕ) = 1 * 2 * 2 := by norm_num

-- Plain Hom stops at 1, 1, 2: alternating product 2/1, not 1.
example : (1 * 2 : ℕ) ≠ 1 := by norm_num

-- The octahedron for "times 2, then times 3": u sends x in Z/2 to 3x in Z/6, v is "mod 3";
-- u is one-to-one, its image is the kernel of v, and v is onto Z/3.
example : Finset.univ.image (fun x : ZMod 2 => 3 * (x.val : ZMod 6)) =
    Finset.univ.filter (fun y : ZMod 6 => y.val % 3 = 0) := by decide
example : (Finset.univ.image (fun x : ZMod 2 => 3 * (x.val : ZMod 6))).card = 2 := by decide
example : Finset.univ.image (fun y : ZMod 6 => (y.val : ZMod 3)) = Finset.univ := by decide

-- Chinese remainder: x mod 6 is fixed by (x mod 2, x mod 3), so Z/6 = Z/2 + Z/3.
example : (Finset.univ.image (fun y : ZMod 6 => ((y.val : ZMod 2), (y.val : ZMod 3)))).card = 6 := by
  decide

-- "Times 2, then times 2": the cone Z/4 has an element of order 4, unlike Z/2 + Z/2.
example : (1 : ZMod 4) + 1 ≠ 0 ∧ (1 : ZMod 4) + 1 + 1 ≠ 0 ∧ (1 : ZMod 4) + 1 + 1 + 1 = 0 := by
  decide
example : ∀ p : ZMod 2 × ZMod 2, p + p = 0 := by decide

#print axioms hom_long_exact_sequence
#print axioms cone_exists_and_unique_up_to_iso
#print axioms derivedCategory_isTriangulated
