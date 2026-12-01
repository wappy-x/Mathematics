-- Presheaf categories: in every presheaf category on a small category the sieves form an object of truth values whose maps match the subobjects one for one, and for directed graphs it has 2 vertices and 5 edges.
import Mathlib.CategoryTheory.Topos.Sheaf
import Mathlib.CategoryTheory.Subfunctor.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Powerset

open CategoryTheory Opposite

universe u

/-- Naturality of a map into the sieve presheaf: restricting `x` along `f` pulls its sieve back. -/
theorem sieves_app_map {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (φ : X ⟶ Functor.sieves C) (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop) :
    φ.app (op d) (X.map f.op x) = (φ.app c x).pullback f := by
  rw [NatTrans.naturality_apply φ f.op x]
  rfl

/-- An arrow `f` lies in the sieve `φ(x)` exactly when `φ` sends `X(f)(x)` to the top sieve. -/
theorem sieves_app_arrows_iff {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (φ : X ⟶ Functor.sieves C) (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop) :
    (φ.app c x).arrows f ↔ φ.app (op d) (X.map f.op x) = (⊤ : Sieve d) := by
  rw [sieves_app_map]
  exact Sieve.mem_iff_pullback_eq_top f

/-- The sieve `φ(x)` is the top sieve exactly when it contains the identity. -/
theorem sieves_app_eq_top_iff {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (φ : X ⟶ Functor.sieves C) (c : Cᵒᵖ) (x : X.obj c) :
    φ.app c x = (⊤ : Sieve c.unop) ↔ (φ.app c x).arrows (𝟙 c.unop) :=
  (Sieve.id_mem_iff_eq_top (S := φ.app c x)).symm

/-- Restricting along an identity does nothing. -/
theorem presheaf_map_id_op_apply {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u) (c : Cᵒᵖ)
    (x : X.obj c) : X.map (𝟙 c.unop).op x = x := by
  simp

/-- If `φ(x)` is the set of arrows carrying `x` into `A`, then `A` is the "true" part of `φ`. -/
theorem mem_iff_eq_top_of_arrows {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (A : Subfunctor X) (φ : X ⟶ Functor.sieves C)
    (h : ∀ (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop),
      (φ.app c x).arrows f ↔ X.map f.op x ∈ A.obj (op d)) (c : Cᵒᵖ) (x : X.obj c) :
    x ∈ A.obj c ↔ φ.app c x = (⊤ : Sieve c.unop) := by
  rw [sieves_app_eq_top_iff, h, presheaf_map_id_op_apply]

/-- Mathlib's characteristic map of the inclusion `A ⟶ X` has `χ_A(x) = {f : X(f)(x) ∈ A}`. -/
theorem presheaf_χ_ι_arrows_iff {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u)
    (A : Subfunctor X) (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop) :
    ((Presheaf.χ A.ι).app c x).arrows f ↔ X.map f.op x ∈ A.obj (op d) := by
  simp only [Presheaf.χ_app]
  constructor
  · rintro ⟨a, ha⟩
    rw [ha]
    exact a.2
  · intro h
    exact ⟨⟨_, h⟩, rfl⟩

open Limits in
/-- There are 2 sieves on the vertex object `V` of the walking parallel pair. -/
theorem card_sieves_walkingParallelPair_zero :
    Nat.card (Sieve WalkingParallelPair.zero) = 2 := by
  classical
  have e : Sieve WalkingParallelPair.zero ≃ Bool :=
    Equiv.ofBijective (fun S => decide (S.arrows (𝟙 WalkingParallelPair.zero))) (by
      constructor
      · intro S T h
        simp only [decide_eq_decide] at h
        apply Sieve.ext
        intro Y f
        cases f
        exact h
      · intro b
        cases b
        · exact ⟨⊥, by simp⟩
        · exact ⟨⊤, by simp⟩)
  rw [Nat.card_congr e]
  simp

open Limits in
/-- There are 5 sieves on the edge object `E` of the walking parallel pair: a sieve is fixed by
which of `s`, `t`, `id` it contains, and containing `id` forces containing `s` and `t`. -/
theorem card_sieves_walkingParallelPair_one :
    Nat.card (Sieve WalkingParallelPair.one) = 5 := by
  classical
  have e : Sieve WalkingParallelPair.one ≃
      {p : Bool × Bool × Bool // p.2.2 = true → p.1 = true ∧ p.2.1 = true} :=
    Equiv.ofBijective (fun S => ⟨(decide (S.arrows WalkingParallelPairHom.left),
        decide (S.arrows WalkingParallelPairHom.right),
        decide (S.arrows (𝟙 WalkingParallelPair.one))), by
          intro h
          simp only [decide_eq_true_eq] at h ⊢
          exact ⟨S.downward_closed h WalkingParallelPairHom.left,
            S.downward_closed h WalkingParallelPairHom.right⟩⟩) (by
      constructor
      · intro S T h
        simp only [Subtype.mk.injEq, Prod.mk.injEq, decide_eq_decide] at h
        apply Sieve.ext
        intro Y f
        cases f
        · exact h.1
        · exact h.2.1
        · exact h.2.2
      · rintro ⟨⟨a, b, c⟩, hp⟩
        refine ⟨⟨fun Y f => match Y, f with
          | _, .left => a = true
          | _, .right => b = true
          | _, .id _ => c = true, ?_⟩, ?_⟩
        · intro Y Z f hf g
          cases f <;> cases g <;> simp_all
          exact trivial
        · simp
          cases c
          · exact decide_eq_false Bool.false_ne_true
          · exact decide_eq_true rfl)
  rw [Nat.card_congr e, Nat.card_eq_fintype_card]
  decide

/-- Sieves classify subobjects: for a presheaf `X` on a small category `C`, with truth values
`Ω(c)` = the sieves on `c`, the subobjects of `X` and the maps `X ⟶ Ω` match one for one,
`Sub(X) ≅ Hom(X, Ω)`, and each subobject `A` is exactly the part of `X` that its map sends to
"true", the top sieve. -/
theorem sieves_classify_subobjects {C : Type u} [SmallCategory C] (X : Cᵒᵖ ⥤ Type u) :
    ∃ e : Subfunctor X ≃ (X ⟶ Functor.sieves C),
      ∀ (A : Subfunctor X) (c : Cᵒᵖ) (x : X.obj c),
        x ∈ A.obj c ↔ (e A).app c x = (⊤ : Sieve c.unop) := by
  have key : ∀ (A : Subfunctor X) (c : Cᵒᵖ) (x : X.obj c),
      x ∈ A.obj c ↔ (Presheaf.χ A.ι).app c x = (⊤ : Sieve c.unop) :=
    fun A => mem_iff_eq_top_of_arrows X A _ (presheaf_χ_ι_arrows_iff X A)
  refine ⟨{ toFun := fun A => Presheaf.χ A.ι
            invFun := fun φ => ⟨fun c => {x | φ.app c x = (⊤ : Sieve c.unop)}, ?_⟩
            left_inv := ?_
            right_inv := ?_ }, key⟩
  · intro c c' i x hx
    obtain ⟨d⟩ := c'
    have := sieves_app_map X φ c x d i.unop
    simp only [Quiver.Hom.op_unop] at this
    simp only [Set.mem_preimage, Set.mem_ofPred_eq] at hx ⊢
    rw [this, hx, Sieve.pullback_top]
  · intro A
    ext c x
    exact (key A c x).symm
  · intro φ
    ext c x
    apply Sieve.ext
    intro d f
    exact (presheaf_χ_ι_arrows_iff X _ c x d f).trans (sieves_app_arrows_iff X φ c x d f).symm

/-- The classifying map is forced: a map `φ : X ⟶ Ω` has the subobject `A` as its "true" part
exactly when, for every element `x` of `X(c)`, the sieve `φ(x)` is the set of arrows
`f : d ⟶ c` that carry `x` into `A`, that is `χ_A(x) = {f : X(f)(x) ∈ A(d)}`. -/
theorem classifying_map_eq_arrows_into_subobject {C : Type u} [SmallCategory C]
    (X : Cᵒᵖ ⥤ Type u) (A : Subfunctor X) (φ : X ⟶ Functor.sieves C) :
    (∀ (c : Cᵒᵖ) (x : X.obj c), x ∈ A.obj c ↔ φ.app c x = (⊤ : Sieve c.unop)) ↔
      ∀ (c : Cᵒᵖ) (x : X.obj c) (d : C) (f : d ⟶ c.unop),
        (φ.app c x).arrows f ↔ X.map f.op x ∈ A.obj (op d) := by
  constructor
  · intro h c x d f
    rw [sieves_app_arrows_iff, h]
  · exact mem_iff_eq_top_of_arrows X A φ

/-- Directed graphs are presheaves on the category with objects `V`, `E` and two arrows
`s, t : V ⟶ E` (Mathlib's `WalkingParallelPair`, with `V = zero`, `E = one`). Its truth-value
graph `Ω` has 2 vertices (the sieves on `V`) and 5 edges (the sieves on `E`). -/
theorem graph_truth_values_two_vertices_five_edges :
    Nat.card ((Functor.sieves Limits.WalkingParallelPair).obj (op .zero)) = 2 ∧
      Nat.card ((Functor.sieves Limits.WalkingParallelPair).obj (op .one)) = 5 := by
  exact ⟨card_sieves_walkingParallelPair_zero, card_sieves_walkingParallelPair_one⟩

/-- The one-service graph `I` (edge `e` from station 1 to station 2) has 5 subgraphs. -/
example :
    ((Finset.univ : Finset (Finset (Fin 2) × Finset (Fin 1))).filter
      (fun p => ∀ e ∈ p.2, (0 : Fin 2) ∈ p.1 ∧ (1 : Fin 2) ∈ p.1)).card = 5 := by
  decide

/-- The rail network (Leeds 0, York 1, Hull 2; services Leeds→York, York→Leeds, York→Hull,
Hull→Leeds) has 28 subgraphs. -/
example :
    let src : Fin 4 → Fin 3 := ![0, 1, 1, 2]
    let tgt : Fin 4 → Fin 3 := ![1, 0, 2, 0]
    ((Finset.univ : Finset (Finset (Fin 3) × Finset (Fin 4))).filter
      (fun p => ∀ e ∈ p.2, src e ∈ p.1 ∧ tgt e ∈ p.1)).card = 28 := by
  decide

/-- The rail subgraphs grouped by open stations, and the function-object counts. -/
example : 1 + 1 + 1 + 1 + 4 + 2 + 2 + 16 = 28 ∧ 2 * 2 * 2 = 8 ∧ 2 * 2 = 4 ∧ 5 * 2 * 2 = 20 ∧
    5 * 34 = 170 := by
  decide

#print axioms sieves_app_map
#print axioms sieves_app_arrows_iff
#print axioms sieves_app_eq_top_iff
#print axioms presheaf_map_id_op_apply
#print axioms mem_iff_eq_top_of_arrows
#print axioms presheaf_χ_ι_arrows_iff
#print axioms card_sieves_walkingParallelPair_zero
#print axioms card_sieves_walkingParallelPair_one
#print axioms sieves_classify_subobjects
#print axioms classifying_map_eq_arrows_into_subobject
#print axioms graph_truth_values_two_vertices_five_edges
