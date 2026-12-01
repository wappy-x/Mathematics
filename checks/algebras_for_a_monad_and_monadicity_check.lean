-- Algebras for a monad: the list-monad algebras on a set are exactly its monoids, groups are monadic over sets and spaces are not.
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monad.Adjunction
import Mathlib.Data.List.Monad
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Category.Grp.Adjunctions
import Mathlib.Topology.Category.TopCat.Adjunctions
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.Group.Ext

open CategoryTheory

universe u

theorem list_algebra_laws_iff (A : Type u) (a : List A → A) :
    ((ofTypeMonad List.{u}).η.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) = 𝟙 A ∧
      (ofTypeMonad List.{u}).μ.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) =
        (ofTypeMonad List.{u}).map (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) ≫ ↾a) ↔
      ((∀ x, a [x] = x) ∧ ∀ L : List (List A), a L.flatten = a (L.map a)) := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun x => ?_, fun L => ?_⟩
    · have := congrArg (fun k => k x) h1
      exact this
    · have := congrArg (fun k => k L) h2
      change a (joinM L) = a (Functor.map a L) at this
      simpa [joinM] using this
  · rintro ⟨h1, h2⟩
    constructor
    · ext x; exact h1 x
    · ext (L : List (List A))
      change a (joinM L) = a (Functor.map a L)
      have e1 : (L >>= id) = L.flatten := by simp
      have e2 : (a <$> L) = L.map a := rfl
      simp only [joinM, e1, e2]
      exact h2 L

#print axioms list_algebra_laws_iff

theorem list_laws_iff_unique_monoid (A : Type u) (a : List A → A) :
    ((∀ x, a [x] = x) ∧ ∀ L : List (List A), a L.flatten = a (L.map a)) ↔
      ∃! M : Monoid A, ∀ l : List A, a l = @List.prod A M.toMul M.toOne l := by
  constructor
  · rintro ⟨h1, h2⟩
    have hcons : ∀ x l, a (x :: l) = a [x, a l] := by
      intro x l
      have := h2 [[x], l]
      simpa [h1] using this
    let M : Monoid A :=
      { mul := fun x y => a [x, y]
        one := a []
        mul_assoc := by
          intro x y z
          show a [a [x, y], z] = a [x, a [y, z]]
          have e1 := h2 [[x, y], [z]]
          have e2 := h2 [[x], [y, z]]
          simp only [List.flatten_cons, List.flatten_nil, List.map_cons, List.map_nil, h1,
            List.cons_append, List.nil_append, List.append_nil] at e1 e2
          exact e1.symm.trans e2
        one_mul := by
          intro x
          show a [a [], x] = x
          have e := h2 [[], [x]]
          simp only [List.flatten_cons, List.flatten_nil, List.map_cons, List.map_nil, h1,
            List.nil_append, List.append_nil] at e
          exact e.symm
        mul_one := by
          intro x
          show a [x, a []] = x
          have e := h2 [[x], []]
          simp only [List.flatten_cons, List.flatten_nil, List.map_cons, List.map_nil, h1,
            List.append_nil] at e
          exact e.symm }
    have hM : ∀ l : List A, a l = @List.prod A M.toMul M.toOne l := by
      intro l
      induction l with
      | nil => rfl
      | cons x l ih =>
        rw [hcons, ih]
        rfl
    refine ⟨M, hM, fun M' hM' => ?_⟩
    apply Monoid.ext
    funext x y
    let _ := M'
    have e := hM' [x, y]
    rw [List.prod_cons, List.prod_singleton] at e
    exact e.symm
  · rintro ⟨M, hM, -⟩
    let _ := M
    refine ⟨fun x => by rw [hM, List.prod_singleton], fun L => ?_⟩
    rw [hM, hM, List.prod_flatten]
    congr 1
    exact List.map_congr_left (fun l _ => (hM l).symm)

#print axioms list_laws_iff_unique_monoid

theorem grp_comparison_full : (Monad.comparison GrpCat.adj.{u}).Full := by
  constructor
  intro G H φ
  have hφ := φ.h
  let f : G → H := fun x => φ.f x
  have key : ∀ x y : G, f (x * y) = f x * f y := by
    intro x y
    have := congrArg (fun k => k (FreeGroup.of x * FreeGroup.of y : FreeGroup G)) hφ
    change FreeGroup.lift id (FreeGroup.map f (FreeGroup.of x * FreeGroup.of y)) =
      f (FreeGroup.lift id (FreeGroup.of x * FreeGroup.of y)) at this
    simpa using this.symm
  refine ⟨GrpCat.ofHom (MonoidHom.mk' f key), ?_⟩
  ext x
  rfl

#print axioms grp_comparison_full

theorem grp_comparison_essSurj : (Monad.comparison GrpCat.adj.{u}).EssSurj := by
  constructor
  intro X
  let α : FreeGroup X.A → X.A := fun w => X.a w
  have h1 : ∀ x, α (FreeGroup.of x) = x := fun x => congrArg (fun k => k x) X.unit
  have h2 : ∀ W : FreeGroup (FreeGroup X.A),
      α (FreeGroup.lift id W) = α (FreeGroup.map α W) := fun W => congrArg (fun k => k W) X.assoc
  have hmul : ∀ w₁ w₂ : FreeGroup X.A,
      α (w₁ * w₂) = α (FreeGroup.of (α w₁) * FreeGroup.of (α w₂)) := by
    intro w₁ w₂
    have := h2 (FreeGroup.of w₁ * FreeGroup.of w₂)
    simpa using this
  let grp : Group X.A :=
    { mul := fun x y => α (FreeGroup.of x * FreeGroup.of y)
      one := α 1
      inv := fun x => α (FreeGroup.of x)⁻¹
      mul_assoc := by
        intro x y z
        show α (FreeGroup.of (α (FreeGroup.of x * FreeGroup.of y)) * FreeGroup.of z) =
          α (FreeGroup.of x * FreeGroup.of (α (FreeGroup.of y * FreeGroup.of z)))
        have e1 := hmul (FreeGroup.of x * FreeGroup.of y) (FreeGroup.of z)
        rw [h1] at e1
        have e2 := hmul (FreeGroup.of x) (FreeGroup.of y * FreeGroup.of z)
        rw [h1] at e2
        rw [← e1, ← e2, mul_assoc]
      one_mul := by
        intro x
        show α (FreeGroup.of (α 1) * FreeGroup.of x) = x
        have e := hmul 1 (FreeGroup.of x)
        rw [h1] at e
        rw [← e, one_mul, h1]
      mul_one := by
        intro x
        show α (FreeGroup.of x * FreeGroup.of (α 1)) = x
        have e := hmul (FreeGroup.of x) 1
        rw [h1] at e
        rw [← e, mul_one, h1]
      inv_mul_cancel := by
        intro x
        show α (FreeGroup.of (α (FreeGroup.of x)⁻¹) * FreeGroup.of x) = α 1
        have e := hmul (FreeGroup.of x)⁻¹ (FreeGroup.of x)
        rw [h1] at e
        rw [← e, inv_mul_cancel] }
  let αhom : FreeGroup X.A →* X.A := MonoidHom.mk' α hmul
  have hlift : ∀ w, α w = FreeGroup.lift id w := by
    intro w
    have := FreeGroup.ext_hom αhom (FreeGroup.lift id)
      (fun x => by
        show α (FreeGroup.of x) = _
        rw [h1, FreeGroup.lift_apply_of]; rfl)
    exact congrArg (fun f => f w) this
  refine ⟨GrpCat.of X.A, ⟨Monad.Algebra.isoMk (Iso.refl _) ?_⟩⟩
  ext (w : FreeGroup X.A)
  change α (FreeGroup.map (id : X.A → X.A) w) = (FreeGroup.lift (id : X.A → X.A) w : X.A)
  rw [FreeGroup.map.id]
  exact hlift w

#print axioms grp_comparison_essSurj

/-- A collapse rule `a : List A → A` is an algebra for the list monad (Mathlib's
`Monad.Algebra` laws for the list monad on sets: `a ∘ η = id` and `a ∘ μ = a ∘ T a`,
a one-item list collapses to its own item and flattening then collapsing equals
collapsing each chunk then collapsing the answers) exactly when it is the
multiply-out of a monoid on `A`, and that monoid is unique. So list-monad algebras
on `A` correspond one for one to monoids on `A`. -/
theorem list_monad_algebras_are_monoids (A : Type u) (a : List A → A) :
    ((ofTypeMonad List.{u}).η.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) = 𝟙 A ∧
      (ofTypeMonad List.{u}).μ.app A ≫ (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) =
        (ofTypeMonad List.{u}).map (↾a : (ofTypeMonad List.{u}).obj A ⟶ A) ≫ ↾a) ↔
      ∃! M : Monoid A, ∀ l : List A, a l = @List.prod A M.toMul M.toOne l := by
  rw [list_algebra_laws_iff]
  exact list_laws_iff_unique_monoid A a

/-- Groups are monadic over sets: the forgetful functor from groups to sets has a left
adjoint and its comparison functor into the algebras of the resulting monad is an
equivalence. -/
theorem groups_are_monadic : Nonempty (MonadicRightAdjoint (forget GrpCat.{u})) := by
  have := grp_comparison_full.{u}
  have := grp_comparison_essSurj.{u}
  exact ⟨{ L := GrpCat.free, adj := GrpCat.adj, eqv := { } }⟩

/-- Spaces are not monadic over sets: although the forgetful functor from topological
spaces to sets has a left adjoint (the discrete topology), no choice of left adjoint
makes the comparison functor into the algebras of its monad an equivalence. -/
theorem spaces_are_not_monadic : ¬ Nonempty (MonadicRightAdjoint (forget TopCat.{u})) := by
  rintro ⟨h⟩
  have : (forget TopCat.{u}).ReflectsIsomorphisms :=
    reflectsIsomorphisms_of_iso (Monad.comparisonForget (monadicAdjunction (forget TopCat.{u})))
  let f := @TopCat.ofHom (ULift.{u} Bool) (ULift.{u} Bool) ⊥ ⊤
    (@ContinuousMap.mk _ _ ⊥ ⊤ id (by
      rw [@continuous_def _ _ ⊥ ⊤]; intro s _; trivial))
  have hf : IsIso ((forget TopCat.{u}).map f) := by
    refine ⟨⟨↾(id : ULift.{u} Bool → ULift.{u} Bool), ?_, ?_⟩⟩ <;> ext x <;> rfl
  have : IsIso f := isIso_of_reflects_iso f (forget TopCat.{u})
  obtain ⟨g, hfg, -⟩ := this.out
  have key : ∀ y, g y = y := fun y => congrArg (fun k => k y) hfg
  have hc : ∀ s : Set (ULift.{u} Bool), @IsOpen _ ⊥ s → @IsOpen _ ⊤ (g ⁻¹' s) :=
    fun s hs => (@continuous_def _ _ ⊤ ⊥ _).mp
      (@ContinuousMap.continuous_toFun _ _ ⊤ ⊥ g.hom') s hs
  have ho := hc {ULift.up true} trivial
  rw [TopologicalSpace.isOpen_top_iff] at ho
  rcases ho with ho | ho
  · have : ULift.up true ∈ g ⁻¹' {ULift.up true} := by
      change g _ = _; exact key _
    rw [ho] at this; exact this
  · have : ULift.up false ∈ g ⁻¹' {ULift.up true} := by rw [ho]; trivial
    change g _ = _ at this
    rw [key] at this
    exact Bool.false_ne_true (congrArg ULift.down this)

-- Parity of the letter Y, 1011001, cut as 10 | 11001: chunks give 1 and 1, then 0; the whole gives 0.
example :
    let par := fun l : List ℕ => l.sum % 2
    let L : List (List ℕ) := [[1, 0], [1, 1, 0, 0, 1]]
    L.map par = [1, 1] ∧ par (L.map par) = 0 ∧ par L.flatten = 0 := by decide

-- Majority vote breaks the flatten law: chunks 110, 110, 00000 vote 1, 1, 0, then 1; the whole 11 readings give 0.
example :
    let maj := fun l : List ℕ => if 2 * l.sum > l.length then 1 else 0
    let L : List (List ℕ) := [[1, 1, 0], [1, 1, 0], [0, 0, 0, 0, 0]]
    L.map maj = [1, 1, 0] ∧ maj (L.map maj) = 1 ∧ maj L.flatten = 0 := by decide

-- 15 bit lists of length 0 to 3, so 2^15 = 32,768 tables.
example : 1 + 2 + 4 + 8 = 15 ∧ 2 ^ 15 = 32768 := by decide

-- On {0, 1}: 16 binary operations, 8 associative, 4 monoids (operation with an identity).
example : Fintype.card (Bool → Bool → Bool) = 16 := by decide
example : (Finset.univ.filter (fun f : Bool → Bool → Bool =>
    ∀ x y z, f (f x y) z = f x (f y z))).card = 8 := by decide
example : (Finset.univ.filter (fun p : (Bool → Bool → Bool) × Bool =>
    (∀ x y z, p.1 (p.1 x y) z = p.1 x (p.1 y z)) ∧
      ∀ x, p.1 p.2 x = x ∧ p.1 x p.2 = x)).card = 4 := by decide

-- Maybe monad on bits: of the 8 maps from {0, 1, nothing} to {0, 1}, exactly 2 are algebras.
example : Fintype.card (Option Bool → Bool) = 8 := by decide
example : (Finset.univ.filter (fun a : Option Bool → Bool =>
    (∀ x, a (some x) = x) ∧
      ∀ m : Option (Option Bool), a (m.bind id) = a (m.map a))).card = 2 := by decide

-- Of the 27 maps from Maybe bits to itself, exactly 9 are free-algebra maps, as many as the
-- 3 × 3 Kleisli arrows from bits to Maybe bits.
example : Fintype.card (Option Bool → Option Bool) = 27 ∧
    Fintype.card (Bool → Option Bool) = 9 := by decide
example : (Finset.univ.filter (fun h : Option Bool → Option Bool =>
    ∀ m : Option (Option Bool), h (m.bind id) = (m.map h).bind id)).card = 9 := by decide

-- Topologies (families of subsets with the empty set and the whole set, closed under
-- union and intersection) on 2 points: 4; on 3 points: 29.
example : (Finset.univ.filter (fun F : Finset (Finset (Fin 2)) => ∅ ∈ F ∧ Finset.univ ∈ F ∧
    ∀ s ∈ F, ∀ t ∈ F, s ∪ t ∈ F ∧ s ∩ t ∈ F)).card = 4 := by decide
example : (Finset.univ.filter (fun F : Finset (Finset (Fin 3)) => ∅ ∈ F ∧ Finset.univ ∈ F ∧
    ∀ s ∈ F, ∀ t ∈ F, s ∪ t ∈ F ∧ s ∩ t ∈ F)).card = 29 := by decide

#print axioms list_monad_algebras_are_monoids
#print axioms groups_are_monadic
#print axioms spaces_are_not_monadic
