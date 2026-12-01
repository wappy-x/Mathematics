-- Stable infinity-categories in outline: in the triangulated shadow the fibre of an arrow is its cofibre shifted down one place, and over a field the cofibre and fibre of a linear map have Euler characteristics 1 and -1 times (dim Y - dim X) while the fill-ins of the card's map of triangles form a space of dimension (dim ker f)^2.
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.Data.ZMod.Basic

open CategoryTheory CategoryTheory.Limits CategoryTheory.Pretriangulated

/-- Over a field, a linear map whose kernel contains `ker f` factors through `f`. -/
theorem exists_comp_eq_of_ker_le_ker {K X Y Z : Type*} [Field K] [AddCommGroup X] [Module K X]
    [AddCommGroup Y] [Module K Y] [AddCommGroup Z] [Module K Z]
    (f : X →ₗ[K] Y) (g : X →ₗ[K] Z) (h : LinearMap.ker f ≤ LinearMap.ker g) :
    ∃ h' : Y →ₗ[K] Z, h' ∘ₗ f = g := by
  obtain ⟨G, hG⟩ := LinearMap.exists_extend
    (((LinearMap.ker f).liftQ g h) ∘ₗ f.quotKerEquivRange.symm.toLinearMap)
  refine ⟨G, ?_⟩
  ext x
  have := LinearMap.congr_fun hG ⟨f x, LinearMap.mem_range_self f x⟩
  simp only [LinearMap.comp_apply, Submodule.subtype_apply, LinearEquiv.coe_coe] at this
  rw [LinearMap.comp_apply, this, LinearMap.quotKerEquivRange_symm_apply_image]
  rfl

#print axioms exists_comp_eq_of_ker_le_ker

section Shadow

variable {C : Type*} [Category C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-- The fibre is the cofibre shifted down, read in the triangulated shadow. Let
`X --f--> Y --g--> Z --δ--> X[1]` be a distinguished triangle, so `Z` is the cofibre (cone) of
`f`. Then `f` also has a fibre: a distinguished triangle `W --u--> X --f--> Y --v--> W[1]` with `f`
in the middle. And every such fibre `W` is isomorphic to `Z[-1]`, the cofibre moved down one
degree: `fib f ≃ Ω cofib f`. -/
theorem fibre_iso_shift_cofibre {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (δ : Z ⟶ X⟦(1 : ℤ)⟧)
    (hcof : Triangle.mk f g δ ∈ distTriang C) :
    (∃ (W : C) (u : W ⟶ X) (v : Y ⟶ W⟦(1 : ℤ)⟧), Triangle.mk u f v ∈ distTriang C) ∧
    ∀ (W : C) (u : W ⟶ X) (v : Y ⟶ W⟦(1 : ℤ)⟧), Triangle.mk u f v ∈ distTriang C →
      Nonempty (W ≅ Z⟦(-1 : ℤ)⟧) := by
  refine ⟨⟨_, _, _, inv_rot_of_distTriang _ hcof⟩, ?_⟩
  intro W u v hW
  obtain ⟨e, -, -⟩ := exists_iso_of_arrow_iso _ _ (rot_of_distTriang _ hW) hcof (Iso.refl _)
  exact ⟨(shiftShiftNeg W (1 : ℤ)).symm ≪≫
    (shiftFunctor C (-1 : ℤ)).mapIso (Triangle.π₃.mapIso e)⟩

end Shadow

section Field

variable {K X Y : Type*} [Field K] [AddCommGroup X] [Module K X] [AddCommGroup Y] [Module K Y]
  [FiniteDimensional K X] [FiniteDimensional K Y]

/-- Euler characteristics over a field. Let `f : X → Y` be a linear map of finite-dimensional
vector spaces over a field `K`. The cofibre (X in degree 1, Y in degree 0, differential `f`) has
homology `ker f` in degree 1 and `coker f = Y / im f` in degree 0, and its Euler characteristic is
the same before and after homology: `dim Y - dim X = dim coker f - dim ker f`. The fibre
(X in degree 0, Y in degree -1, differential `-f`) has homology `ker (-f)` and `coker (-f)`, and its
Euler characteristic is the negative: `dim X - dim Y = dim ker (-f) - dim coker (-f)`. -/
theorem cofibre_fibre_euler_characteristic (f : X →ₗ[K] Y) :
    ((Module.finrank K Y : ℤ) - Module.finrank K X =
        Module.finrank K (Y ⧸ LinearMap.range f) - Module.finrank K (LinearMap.ker f)) ∧
    ((Module.finrank K X : ℤ) - Module.finrank K Y =
        Module.finrank K (LinearMap.ker (-f)) - Module.finrank K (Y ⧸ LinearMap.range (-f))) := by
  have h1 := Submodule.finrank_quotient_add_finrank (LinearMap.range f)
  have h2 := LinearMap.finrank_range_add_finrank_ker f
  rw [LinearMap.ker_neg, LinearMap.range_neg]
  constructor <;> omega

/-- Fill-ins in the homotopy category. A fill-in `c : cofib f → ΣX` for the card's map of
triangles is a linear map `φ : X → X` in degree 1. It is allowed when `Σf ∘ c` is homotopic to
zero, which means `f ∘ φ = h ∘ f` for some `h : Y → Y`; it is homotopic to zero itself when
`φ = h' ∘ f` for some `h' : Y → X`. Both sets are subspaces of `End X`, the second inside the
first, and the classes of fill-ins (allowed maps modulo null-homotopic ones) form a space of
dimension `(dim ker f)^2`: a fill-in can add any map from `ker f` to itself. -/
theorem fill_in_classes_finrank (f : X →ₗ[K] Y) :
    let allowed : Submodule K (Module.End K X) :=
      Submodule.span K {φ | ∃ h : Module.End K Y, f ∘ₗ φ = h ∘ₗ f}
    let null : Submodule K (Module.End K X) :=
      Submodule.span K {φ | ∃ h' : Y →ₗ[K] X, φ = h' ∘ₗ f}
    null ≤ allowed ∧
      Module.finrank K (allowed ⧸ null.comap allowed.subtype) =
        Module.finrank K (LinearMap.ker f) ^ 2 := by
  intro allowed null
  -- the submodule of endomorphisms preserving `ker f`
  let P : Submodule K (Module.End K X) :=
    { carrier := {φ | ∀ x ∈ LinearMap.ker f, φ x ∈ LinearMap.ker f}
      add_mem' := fun ha hb x hx => Submodule.add_mem _ (ha x hx) (hb x hx)
      zero_mem' := fun x _ => Submodule.zero_mem _
      smul_mem' := fun c φ hφ x hx => Submodule.smul_mem _ c (hφ x hx) }
  have hallowed : allowed = P := by
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro φ ⟨h, hh⟩ x hx
      rw [LinearMap.mem_ker] at hx ⊢
      have := LinearMap.congr_fun hh x
      simp only [LinearMap.comp_apply] at this
      rw [this, hx, map_zero]
    · intro φ hφ
      apply Submodule.subset_span
      obtain ⟨h, hh⟩ := exists_comp_eq_of_ker_le_ker f (f ∘ₗ φ) (fun x hx => by
        simpa using hφ x hx)
      exact ⟨h, hh.symm⟩
  have hnull : ∀ φ : Module.End K X, φ ∈ null ↔ ∀ x ∈ LinearMap.ker f, φ x = 0 := by
    intro φ
    constructor
    · intro hφ
      induction hφ using Submodule.span_induction with
      | mem φ hφ =>
        obtain ⟨h', rfl⟩ := hφ
        intro x hx
        rw [LinearMap.mem_ker] at hx
        simp [hx]
      | zero => intro x _; rfl
      | add a b _ _ ha hb => intro x hx; simp [ha x hx, hb x hx]
      | smul c a _ ha => intro x hx; simp [ha x hx]
    · intro hφ
      apply Submodule.subset_span
      obtain ⟨h, hh⟩ := exists_comp_eq_of_ker_le_ker f φ (fun x hx => hφ x hx)
      exact ⟨h, hh.symm⟩
  have hle : null ≤ allowed := by
    rw [hallowed]
    intro φ hφ x hx
    rw [(hnull φ).1 hφ x hx]
    exact Submodule.zero_mem _
  refine ⟨hle, ?_⟩
  -- restriction to `ker f`
  let ψ : allowed →ₗ[K] Module.End K (LinearMap.ker f) :=
    { toFun := fun φ => (φ : Module.End K X).restrict
        (show ∀ x ∈ LinearMap.ker f, (φ : Module.End K X) x ∈ LinearMap.ker f from by
          exact hallowed.le φ.2)
      map_add' := fun a b => by ext; rfl
      map_smul' := fun c a => by ext; rfl }
  have hker : LinearMap.ker ψ = null.comap allowed.subtype := by
    ext φ
    rw [LinearMap.mem_ker, Submodule.mem_comap, Submodule.subtype_apply, hnull]
    constructor
    · intro h x hx
      have := LinearMap.congr_fun h ⟨x, hx⟩
      exact congrArg Subtype.val this
    · intro h
      ext ⟨x, hx⟩
      exact h x hx
  have hsurj : Function.Surjective ψ := by
    intro e
    obtain ⟨p, hp⟩ := (LinearMap.ker f).subtype.exists_leftInverse_of_injective
      (LinearMap.ker f).ker_subtype
    have hmem : (LinearMap.ker f).subtype ∘ₗ e ∘ₗ p ∈ allowed := by
      apply Submodule.subset_span
      refine ⟨0, ?_⟩
      ext x
      simp
    refine ⟨⟨_, hmem⟩, ?_⟩
    ext x
    simp [ψ, LinearMap.restrict_apply]
    have := LinearMap.congr_fun hp x
    simp at this
    rw [this]
  rw [← hker, (ψ.quotKerEquivOfSurjective hsurj).finrank_eq, Module.finrank_linearMap, sq]

end Field

-- f : F_7^2 → F_7^3, (x, y) ↦ (x+y, 2(x+y), 3(x+y)): X has 49 vectors, Y has 343.
example : Fintype.card (ZMod 7 × ZMod 7) = 49 := by simp [ZMod.card]
example : Fintype.card (ZMod 7 × ZMod 7 × ZMod 7) = 343 := by simp [ZMod.card]

-- The kernel: the 7 pairs with x + y = 0.
example : (Finset.univ.filter (fun p : ZMod 7 × ZMod 7 => p.1 + p.2 = 0)).card = 7 := by decide

-- The image: the 7 multiples of (1, 2, 3); so the cokernel has 343 / 7 = 49 classes.
example : (Finset.univ.image (fun p : ZMod 7 × ZMod 7 =>
    (p.1 + p.2, 2 * (p.1 + p.2), 3 * (p.1 + p.2)))).card = 7 := by decide +kernel
example : 343 / 7 = 49 := by norm_num

-- Euler characteristics: cofibre 3 - 2 = 1 = 2 - 1; fibre 2 - 3 = -1 = 1 - 2.
example : (3 : ℤ) - 2 = 1 ∧ (2 : ℤ) - 1 = 1 := by norm_num
example : (2 : ℤ) - 3 = -1 ∧ (1 : ℤ) - 2 = -1 := by norm_num

-- Fill-ins: 2,401 = 7^4 matrices φ, 343 allowed, 49 null-homotopic, 343 / 49 = 7 = 7^(1^2) classes.
example : 7 ^ 4 = 2401 ∧ 343 / 49 = 7 ∧ 7 ^ (1 ^ 2) = 7 := by norm_num

-- Try changing: rank 0 gives 7^(2^2) = 2,401 classes; rank 2 gives 7^0 = 1; p = 2 gives 2^1 = 2.
example : 7 ^ (2 ^ 2) = 2401 ∧ 7 ^ (0 ^ 2) = 1 ∧ 2 ^ (1 ^ 2) = 2 := by norm_num

#print axioms fibre_iso_shift_cofibre
#print axioms cofibre_fibre_euler_characteristic
#print axioms fill_in_classes_finrank
