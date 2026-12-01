-- Homotopy pushouts: for an adjunction between model categories the left adjoint keeps cofibrations and trivial cofibrations exactly when its right adjoint keeps fibrations and trivial fibrations, lifts match lifts across any adjunction, and the ordinary pushout of point <- circle -> point in spaces is a point.
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.CategoryTheory.LiftingProperties.Adjunction
import Mathlib.Topology.Category.TopCat.Sphere
import Mathlib.Topology.Category.TopCat.Limits.Basic
import Mathlib.Data.Fintype.Pi

open CategoryTheory Limits HomotopicalAlgebra

universe v₁ v₂ u₁ u₂

/-- Quillen adjunction, the two equivalent conditions: for an adjunction `F ⊣ G` between model
categories, the left functor `F` keeps cofibrations and trivial cofibrations exactly when the
right functor `G` keeps fibrations and trivial fibrations. -/
theorem quillen_adjunction_left_iff_right
    {C : Type u₁} [Category.{v₁} C] [ModelCategory C]
    {D : Type u₂} [Category.{v₂} D] [ModelCategory D]
    {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G) :
    ((∀ ⦃A B : C⦄ (i : A ⟶ B), cofibrations C i → cofibrations D (F.map i)) ∧
      (∀ ⦃A B : C⦄ (i : A ⟶ B), trivialCofibrations C i → trivialCofibrations D (F.map i))) ↔
    ((∀ ⦃X Y : D⦄ (p : X ⟶ Y), fibrations D p → fibrations C (G.map p)) ∧
      (∀ ⦃X Y : D⦄ (p : X ⟶ Y), trivialFibrations D p → trivialFibrations C (G.map p))) := by
  constructor
  · rintro ⟨hc, htc⟩
    refine ⟨fun X Y p hp => ?_, fun X Y p hp => ?_⟩
    · rw [← trivialCofibrations_rlp] at hp ⊢
      intro A B i hi
      exact (adj.hasLiftingProperty_iff i p).1 (hp _ (htc i hi))
    · rw [← cofibrations_rlp] at hp ⊢
      intro A B i hi
      exact (adj.hasLiftingProperty_iff i p).1 (hp _ (hc i hi))
  · rintro ⟨hf, htf⟩
    refine ⟨fun A B i hi => ?_, fun A B i hi => ?_⟩
    · rw [← trivialFibrations_llp] at hi ⊢
      intro X Y p hp
      exact (adj.hasLiftingProperty_iff i p).2 (hi _ (htf p hp))
    · rw [← fibrations_llp] at hi ⊢
      intro X Y p hp
      exact (adj.hasLiftingProperty_iff i p).2 (hi _ (hf p hp))

/-- Across an adjunction `F ⊣ G`, a lifting square of `F i` against `p` matches a lifting
square of `i` against `G p`, and lifts match lifts: `F i` has the lifting property against `p`
exactly when `i` has it against `G p`. -/
theorem lifting_property_iff_across_adjunction
    {C : Type u₁} [Category.{v₁} C] {D : Type u₂} [Category.{v₂} D]
    {F : C ⥤ D} {G : D ⥤ C} (adj : F ⊣ G)
    {A B : C} {X Y : D} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty (F.map i) p ↔ HasLiftingProperty i (G.map p) := by
  exact adj.hasLiftingProperty_iff i p

/-- The ordinary pushout of point <- circle -> point, in topological spaces, is a point:
gluing two points along a circle sent to each of them gives a terminal space. -/
theorem pushout_point_circle_point_is_point :
    Nonempty (IsTerminal (pushout (terminal.from (TopCat.sphere.{0} 1))
      (terminal.from (TopCat.sphere.{0} 1)))) := by
  have hx : (EuclideanSpace.single (0 : Fin 2) (1 : ℝ)) ∈
      Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1 := by
    simp
  let x0 : TopCat.sphere.{0} 1 := ULift.up ⟨_, hx⟩
  let s : ⊤_ TopCat.{0} ⟶ TopCat.sphere.{0} 1 := TopCat.ofHom (ContinuousMap.const _ x0)
  have : IsSplitEpi (terminal.from (TopCat.sphere.{0} 1)) :=
    IsSplitEpi.mk' ⟨s, terminal.hom_ext _ _⟩
  let hc := PushoutCocone.isColimitMkIdId (terminal.from (TopCat.sphere.{0} 1))
  exact ⟨IsTerminal.ofIso terminalIsTerminal
    (hc.coconePointUniqueUpToIso (colimit.isColimit _))⟩

-- The nerve of 0 < 1 < 2: its k-simplices are the order-preserving maps [k] → [2];
-- 3, 6 and 10 of them in dimensions 0, 1 and 2.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => ∀ a b, a ≤ b → f a ≤ f b)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ a b, a ≤ b → f a ≤ f b)).card = 6 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ a b, a ≤ b → f a ≤ f b)).card = 10 := by
  decide

-- Its rim, the circle: the simplices that miss a vertex, 3, 6 and 9 of them.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 =>
    (∀ a b, a ≤ b → f a ≤ f b) ∧ ∃ c, ∀ a, f a ≠ c)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 =>
    (∀ a b, a ≤ b → f a ≤ f b) ∧ ∃ c, ∀ a, f a ≠ c)).card = 6 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 =>
    (∀ a b, a ≤ b → f a ≤ f b) ∧ ∃ c, ∀ a, f a ≠ c)).card = 9 := by
  decide

-- Nondegenerate simplices of the disc (strictly increasing maps): 3, 3 and 1.
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ a b, a < b → f a < f b)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ a b, a < b → f a < f b)).card = 1 := by
  decide

-- The homotopy pushout D +_{S¹} D, level by level: all simplices 3 + 3 − 3, 6 + 6 − 6,
-- 10 + 10 − 9; nondegenerate cells 3, 3, 1 + 1 = 2.
example : (3 + 3 - 3, 6 + 6 - 6, 10 + 10 - 9) = (3, 6, 11) := by norm_num
example : (3 + 3 - 3, 3 + 3 - 3, 1 + 1 - 0) = (3, 3, 2) := by norm_num

-- Euler characteristic: 3 − 3 + 2 = 2 from the cells; 3 − 6 + 11 = 8 if degenerate
-- simplices were wrongly counted; the ordinary pushout, one point, has 1.
example : (3 : ℤ) - 3 + 2 = 2 := by norm_num
example : (3 : ℤ) - 6 + 11 = 8 := by norm_num
-- Rank of H₂ by the Euler road: χ − (pieces) + rank H₁ = 2 − 1 + 0 = 1.
example : (2 : ℤ) - 1 + 0 = 1 := by norm_num

#print axioms quillen_adjunction_left_iff_right
#print axioms lifting_property_iff_across_adjunction
#print axioms pushout_point_circle_point_is_point
