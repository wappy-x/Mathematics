-- Groupoids: a connected groupoid is equivalent to its vertex group, a connected piece with k objects has k^2 |G| arrows, and the free groupoid on two arrows u, v : a → b has the integers as its vertex group at a.
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.Equivalence
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.SetTheory.Cardinal.Finite

open CategoryTheory

universe u v

/-- A connected piece of a groupoid is equivalent to a single group: if every arrow has an
inverse and any two objects are joined by some arrow, then for any base object `p` the
groupoid is equivalent to the one-object groupoid of its vertex group `G(p) = Hom(p, p)`. -/
theorem connected_groupoid_equivalent_to_vertex_group {C : Type u} [Groupoid.{v} C]
    (h : ∀ x y : C, Nonempty (x ⟶ y)) (p : C) :
    Nonempty (C ≌ SingleObj (p ⟶ p)) := by
  let F : SingleObj (p ⟶ p) ⥤ C :=
    { obj := fun _ => p
      map := fun f => Groupoid.inv (f : p ⟶ p)
      map_id := fun _ => by
        change Groupoid.inv (𝟙 p) = 𝟙 p
        simp
      map_comp := fun f g => by
        change Groupoid.inv (obj := C) (@CategoryStruct.comp C _ p p p g f) =
          Groupoid.inv (obj := C) f ≫ Groupoid.inv (obj := C) g
        simp [Groupoid.inv_eq_inv] }
  have : F.Full := ⟨fun {X Y} g => ⟨(Groupoid.inv g : p ⟶ p), by
    change Groupoid.inv (Groupoid.inv g) = g
    simp [Groupoid.inv_eq_inv]⟩⟩
  have : F.Faithful := ⟨fun {X Y} f g hfg => by
    change Groupoid.inv (f : p ⟶ p) = Groupoid.inv (g : p ⟶ p) at hfg
    have := congrArg Groupoid.inv hfg
    simpa [Groupoid.inv_eq_inv] using this⟩
  have : F.EssSurj := ⟨fun x => ⟨SingleObj.star _,
    ⟨Groupoid.isoEquivHom _ _ |>.symm (Classical.choice (h p x))⟩⟩⟩
  have : F.IsEquivalence := {}
  exact ⟨F.asEquivalence.symm⟩

/-- Taking a groupoid for a list of groups undercounts it: a finite connected groupoid with
`k` objects has `k^2 |G(p)|` arrows, a full copy of the vertex group for each ordered pair
of objects. -/
theorem connected_groupoid_arrow_count {C : Type u} [Groupoid.{v} C] [Finite C]
    [∀ x y : C, Finite (x ⟶ y)] (h : ∀ x y : C, Nonempty (x ⟶ y)) (p : C) :
    Nat.card (Σ x y : C, x ⟶ y) = Nat.card C ^ 2 * Nat.card (p ⟶ p) := by
  let γ : ∀ x : C, p ⟶ x := fun x => Classical.choice (h p x)
  let e : (Σ x y : C, x ⟶ y) ≃ C × C × (p ⟶ p) :=
    { toFun := fun f => (f.1, f.2.1, γ f.1 ≫ f.2.2 ≫ Groupoid.inv (γ f.2.1))
      invFun := fun g => ⟨g.1, g.2.1, Groupoid.inv (γ g.1) ≫ g.2.2 ≫ γ g.2.1⟩
      left_inv := by
        rintro ⟨x, y, f⟩
        simp [Groupoid.inv_eq_inv]
      right_inv := by
        rintro ⟨x, y, g⟩
        simp [Groupoid.inv_eq_inv] }
  rw [Nat.card_congr e, Nat.card_prod, Nat.card_prod]
  rw [pow_two, Nat.mul_assoc]

/-- The two base points of the track: the depot `a` and the gate `b`. -/
inductive TrackBase
  | a
  | b

/-- The two routes from `a` to `b`: north, through camera 1's arc U, and south, through
camera 2's arc V. -/
inductive TrackRoute
  | north
  | south

/-- The quiver glued from the two cameras: two arrows `u, v : a → b` and nothing else (the
overlap contributes only identities). -/
instance : Quiver TrackBase where
  Hom x y := match x, y with
    | .a, .b => TrackRoute
    | _, _ => Empty

/-- The pushout on the track: the free groupoid on the two routes `u, v : a → b`. -/
abbrev TrackGroupoid := Quiver.FreeGroupoid TrackBase

/-- The base point `a` in the free groupoid. -/
abbrev trackA : TrackGroupoid := (Quiver.FreeGroupoid.of TrackBase).obj TrackBase.a

/-- The base point `b` in the free groupoid. -/
abbrev trackB : TrackGroupoid := (Quiver.FreeGroupoid.of TrackBase).obj TrackBase.b

/-- The north route `u : a → b`. -/
abbrev routeU : trackA ⟶ trackB :=
  (Quiver.FreeGroupoid.of TrackBase).map (X := TrackBase.a) (Y := TrackBase.b) TrackRoute.north

/-- The south route `v : a → b`. -/
abbrev routeV : trackA ⟶ trackB :=
  (Quiver.FreeGroupoid.of TrackBase).map (X := TrackBase.a) (Y := TrackBase.b) TrackRoute.south

/-- Winding weight of a route: `u` counts `0`, `v` counts `-1`. -/
def trackWeight : TrackRoute → Multiplicative ℤ
  | .north => 1
  | .south => Multiplicative.ofAdd (-1)

/-- The weight prefunctor into the one-object groupoid of `ℤ`. -/
def trackWeightPre : TrackBase ⥤q SingleObj (Multiplicative ℤ) where
  obj _ := SingleObj.star _
  map {x y} f := by
    cases x <;> cases y
    · exact (f : Empty).elim
    · exact trackWeight f
    · exact (f : Empty).elim
    · exact (f : Empty).elim

/-- The weight functor on the free groupoid. -/
def trackWeightFun : TrackGroupoid ⥤ SingleObj (Multiplicative ℤ) :=
  Quiver.FreeGroupoid.lift trackWeightPre

/-- The loop `u ≫ inv v` at `a`. -/
abbrev trackLoop : trackA ⟶ trackA := routeU ≫ Groupoid.inv routeV

/-- A chosen arrow from each object to `a`. -/
def trackToA : ∀ x : TrackGroupoid, x ⟶ trackA
  | ⟨.a⟩ => 𝟙 _
  | ⟨.b⟩ => Groupoid.inv routeU

/-- The weight of an arrow, as an integer. -/
def trackW {x y : TrackGroupoid} (f : x ⟶ y) : ℤ :=
  Multiplicative.toAdd (trackWeightFun.map f : Multiplicative ℤ)

theorem trackW_comp {x y z : TrackGroupoid} (f : x ⟶ y) (g : y ⟶ z) :
    trackW (f ≫ g) = trackW g + trackW f := by
  unfold trackW
  rw [CategoryTheory.Functor.map_comp]
  rfl

theorem trackW_id (x : TrackGroupoid) : trackW (𝟙 x) = 0 := by
  unfold trackW
  rw [CategoryTheory.Functor.map_id]
  rfl

/-- Rebuild an arrow from its weight. -/
def trackRebuild : TrackGroupoid ⥤ TrackGroupoid where
  obj x := x
  map {x y} f := trackToA x ≫ (trackLoop ^ trackW f) ≫ Groupoid.inv (trackToA y)
  map_id x := by
    simp [trackW_id, Groupoid.inv_eq_inv]
  map_comp {x y z} f g := by
    rw [trackW_comp, add_comm, zpow_add]
    simp only [Groupoid.inv_eq_inv, IsIso.inv_hom_id_assoc, Groupoid.vertexGroup_mul,
      Category.assoc]

theorem trackW_routeU : trackW routeU = 0 := rfl

theorem trackW_routeV : trackW routeV = -1 := rfl

theorem trackRebuild_eq_id : trackRebuild = 𝟭 TrackGroupoid := by
  have h1 : trackRebuild = Quiver.FreeGroupoid.lift (Quiver.FreeGroupoid.of TrackBase) := by
    apply Quiver.FreeGroupoid.lift_unique
    fapply Prefunctor.ext
    · intro x; rfl
    · intro x y f
      cases x <;> cases y
      · exact (f : Empty).elim
      · change TrackRoute at f
        cases f
        · change 𝟙 _ ≫ (trackLoop ^ trackW routeU) ≫ Groupoid.inv (Groupoid.inv routeU) =
            routeU
          rw [trackW_routeU]
          simp [Groupoid.inv_eq_inv]
        · change 𝟙 _ ≫ (trackLoop ^ trackW routeV) ≫ Groupoid.inv (Groupoid.inv routeU) =
            routeV
          rw [trackW_routeV]
          simp [Groupoid.inv_eq_inv, trackLoop]
      · exact (f : Empty).elim
      · exact (f : Empty).elim
  have h2 : 𝟭 TrackGroupoid = Quiver.FreeGroupoid.lift (Quiver.FreeGroupoid.of TrackBase) := by
    apply Quiver.FreeGroupoid.lift_unique
    rfl
  rw [h1, h2]

theorem trackLoop_zpow_trackW (f : trackA ⟶ trackA) : trackLoop ^ trackW f = f := by
  have : trackRebuild.map f = f := eq_of_heq (Functor.hcongr_hom trackRebuild_eq_id f)
  change 𝟙 _ ≫ (trackLoop ^ trackW f) ≫ Groupoid.inv (𝟙 _) = f at this
  simpa [Groupoid.inv_eq_inv] using this

theorem trackW_trackLoop : trackW trackLoop = 1 := rfl

/-- The weight as a group homomorphism on the vertex group at `a`. -/
def trackWHom : (trackA ⟶ trackA) →* Multiplicative ℤ where
  toFun f := Multiplicative.ofAdd (trackW f)
  map_one' := trackW_id trackA
  map_mul' f g := by
    change Multiplicative.ofAdd (trackW (f ≫ g)) = _
    rw [trackW_comp, add_comm]
    rfl

theorem trackW_zpow (n : ℤ) : trackW (trackLoop ^ n) = n := by
  have h := map_zpow trackWHom trackLoop n
  change Multiplicative.ofAdd (trackW (trackLoop ^ n)) =
    (Multiplicative.ofAdd (trackW trackLoop)) ^ n at h
  rw [trackW_trackLoop] at h
  have h2 := congrArg Multiplicative.toAdd h
  simpa using h2

#print axioms trackWeight
#print axioms trackWeightPre
#print axioms trackWeightFun
#print axioms trackLoop
#print axioms trackToA
#print axioms trackW
#print axioms trackW_comp
#print axioms trackW_id
#print axioms trackRebuild
#print axioms trackW_routeU
#print axioms trackW_routeV
#print axioms trackRebuild_eq_id
#print axioms trackLoop_zpow_trackW
#print axioms trackW_trackLoop
#print axioms trackWHom
#print axioms trackW_zpow

/-- The circle's loop group by gluing: in the free groupoid on two arrows `u, v : a → b`,
the vertex group at `a` is the integers, with the loop "out through U, back through V",
`v⁻¹ ∘ u` (written `u ≫ inv v` in diagram order), sent to `1`. -/
theorem free_groupoid_two_routes_vertex_group_int :
    ∃ e : (trackA ⟶ trackA) ≃* Multiplicative ℤ,
      e (routeU ≫ Groupoid.inv routeV) = Multiplicative.ofAdd 1 := by
  refine ⟨{ toFun := fun f => Multiplicative.ofAdd (trackW f)
            invFun := fun n => trackLoop ^ Multiplicative.toAdd n
            left_inv := trackLoop_zpow_trackW
            right_inv := fun n => by
              change Multiplicative.ofAdd (trackW (trackLoop ^ Multiplicative.toAdd n)) = n
              rw [trackW_zpow]
              rfl
            map_mul' := trackWHom.map_mul }, ?_⟩
  change Multiplicative.ofAdd (trackW trackLoop) = _
  rw [trackW_trackLoop]

-- The house example: subspaces of F2^3 by dimension, k^2 |GL| arrows per piece, 512 in all.
example : 1 + 7 + 7 + 1 = 16 := by decide
example : (2 ^ 3 - 1) * (2 ^ 3 - 2) * (2 ^ 3 - 4) = 168 := by decide
example : (2 ^ 2 - 1) * (2 ^ 2 - 2) = 6 := by decide
example : 1 ^ 2 * 1 + 7 ^ 2 * 1 + 7 ^ 2 * 6 + 1 ^ 2 * 168 = 512 := by decide
example : 1 + 49 + 294 + 168 = 512 := by decide
-- Mistake 3: objects times group gives 42, the true count of the plane piece is 294.
example : 7 * 6 = 42 ∧ 7 ^ 2 * 6 = 294 := by decide

-- The robot's raw word uVuVuVvUvU cancels to uV (letters in running order; capital = inverse).
example : FreeGroup.reduce
    [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false),
     (1, true), (0, false), (1, true), (0, false)] = [((0 : Fin 2), true), (1, false)] := by
  decide
-- Half-laps: +1 for u and V, -1 for v and U, over the raw word: total 2, so 1 lap.
example : ([1, 1, 1, 1, 1, 1, -1, -1, -1, -1] : List ℤ).sum = 2 ∧ (2 : ℤ) / 2 = 1 := by decide
-- Mistake 2: letters never cancelled reads 10 / 2 = 5 laps.
example : 10 / 2 = 5 := by decide
-- Distance check: 400 m driven on a 400 m track is 1 lap.
example : 400 / 400 = 1 := by decide

#print axioms connected_groupoid_equivalent_to_vertex_group
#print axioms connected_groupoid_arrow_count
#print axioms free_groupoid_two_routes_vertex_group_int
