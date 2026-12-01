-- Grothendieck toposes: sheaves on a small site form an elementary topos, each stalk is the inverse image of a geometric morphism and equals the sections over the smallest open set, and the points of the sheaf topos on a finite T0 space are exactly the points of the space.
import Mathlib.Topology.Sheaves.Points
import Mathlib.CategoryTheory.Topos.Sheaf
import Mathlib.CategoryTheory.Sites.CartesianClosed
import Mathlib.CategoryTheory.Sites.Point.Skyscraper
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.Monoidal.Closed.FunctorToTypes
import Mathlib.CategoryTheory.Monoidal.Closed.Types

universe u

open CategoryTheory Limits Opposite TopologicalSpace GrothendieckTopology

/-- On a finite space that tells its points apart (T0), the points of the topos of sheaves
are exactly the points of the space: every point of the site of open sets (a flat functor
on the open sets that respects covers) is isomorphic to the stalk point of exactly one
point `x` of the space. -/
theorem points_of_sheaf_topos_on_finite_T0_space_are_its_points
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (Φ : Point.{u} (Opens.grothendieckTopology X)) :
    ∃! x : X, Nonempty (Φ ≅ Opens.pointGrothendieckTopology x) := by
  -- `P V` : the fiber of `Φ` over `V` is inhabited
  let P : Opens X → Prop := fun V => Nonempty (Φ.fiber.obj V)
  have hmono : ∀ V W : Opens X, V ≤ W → P V → P W :=
    fun V W h ⟨a⟩ => ⟨Φ.fiber.map (homOfLE h) a⟩
  have hinf : ∀ V W : Opens X, P V → P W → P (V ⊓ W) := by
    rintro V W ⟨a⟩ ⟨b⟩
    let a' := Functor.elementsMk _ V a
    let b' := Functor.elementsMk _ W b
    exact hmono (IsCofiltered.min a' b').obj _
      (le_inf (leOfHom (IsCofiltered.minToLeft a' b').hom)
        (leOfHom (IsCofiltered.minToRight a' b').hom)) ⟨(IsCofiltered.min a' b').val⟩
  have htop : P ⊤ := by
    obtain ⟨e⟩ := IsCofiltered.nonempty (C := Φ.fiber.Elements)
    exact hmono e.obj ⊤ le_top ⟨e.val⟩
  obtain ⟨U₀, hU₀, hmin⟩ := WellFounded.has_min wellFounded_lt {V | P V} ⟨⊤, htop⟩
  have hle : ∀ V, P V → U₀ ≤ V := by
    intro V hV
    have h1 : P (U₀ ⊓ V) := hinf _ _ hU₀ hV
    have h2 : ¬ U₀ ⊓ V < U₀ := hmin _ h1
    have h3 : U₀ ⊓ V = U₀ := by
      by_contra h
      exact h2 (lt_of_le_of_ne inf_le_left h)
    rw [← h3]; exact inf_le_right
  -- a point whose smallest neighbourhood is `U₀`
  have hy : ∃ y ∈ U₀, ∀ V : Opens X, y ∈ V → U₀ ≤ V := by
    by_contra hne
    push Not at hne
    let R : Sieve U₀ :=
      { arrows := fun W _ => ¬ U₀ ≤ W
        downward_closed := fun {W W'} _ hf g h => hf (h.trans (leOfHom g)) }
    have hR : R ∈ Opens.grothendieckTopology X U₀ := by
      intro y hyU
      obtain ⟨V, hyV, hV⟩ := hne y hyU
      exact ⟨V ⊓ U₀, homOfLE inf_le_right,
        fun h => hV (h.trans inf_le_left), ⟨hyV, hyU⟩⟩
    obtain ⟨a⟩ := hU₀
    obtain ⟨W, f, hf, b, -⟩ := Φ.jointly_surjective R hR a
    exact hf (hle W ⟨b⟩)
  obtain ⟨y, hyU, hyV⟩ := hy
  have hP : ∀ V, P V ↔ y ∈ V := fun V =>
    ⟨fun h => hle V h hyU, fun h => hmono _ _ (hyV V h) hU₀⟩
  let e : Φ ≅ Opens.pointGrothendieckTopology y :=
    { hom := ⟨{ app := fun V => ↾fun h => Classical.choice ((hP V).2 h.down.down),
                naturality := fun _ _ _ => by ext; subsingleton }⟩
      inv := ⟨{ app := fun V => ↾fun a => ⟨⟨(hP V).1 ⟨a⟩⟩⟩,
                naturality := fun _ _ _ => by ext; subsingleton }⟩
      hom_inv_id := Subsingleton.elim _ _
      inv_hom_id := Subsingleton.elim _ _ }
  refine ⟨y, ⟨e⟩, fun y' ⟨e'⟩ => ?_⟩
  let g : Opens.pointGrothendieckTopology y ≅ Opens.pointGrothendieckTopology y' := e.symm ≪≫ e'
  exact ((Opens.pointGrothendieckTopologyHomEquiv g.inv).antisymm
    (Opens.pointGrothendieckTopologyHomEquiv g.hom)).eq

/-- The sheaves of sets on a small site form an elementary topos: they have finite limits,
exponentials (the category is cartesian closed) and a subobject classifier. -/
theorem sheaves_on_small_site_form_elementary_topos
    {C : Type u} [SmallCategory C] (J : GrothendieckTopology C) :
    HasFiniteLimits (Sheaf J (Type u)) ∧
      Nonempty (MonoidalClosed (Sheaf J (Type u))) ∧
      HasSubobjectClassifier (Sheaf J (Type u)) := by
  exact ⟨inferInstance, ⟨inferInstance⟩, inferInstance⟩

/-- For a point `x` of a space, the stalk functor at `x` is the inverse image of a geometric
morphism from plain sets: it has a right adjoint (the skyscraper) and keeps finite limits.
When `x` has a smallest open neighbourhood `U`, the stalk of every sheaf `F` at `x` is
just `F(U)`. -/
theorem stalk_is_geometric_morphism_and_equals_sections_on_smallest_open
    {X : Type u} [TopologicalSpace X] (x : X) (U : Opens X) (hxU : x ∈ U)
    (hU : ∀ V : Opens X, x ∈ V → U ≤ V) :
    (Opens.pointGrothendieckTopology x).sheafFiber
        (A := Type u).IsLeftAdjoint ∧
      PreservesFiniteLimits ((Opens.pointGrothendieckTopology x).sheafFiber (A := Type u)) ∧
      ∀ F : Sheaf (Opens.grothendieckTopology X) (Type u),
        Nonempty ((Opens.pointGrothendieckTopology x).sheafFiber.obj F ≅ F.obj.obj (op U)) := by
  refine ⟨inferInstance, inferInstance, fun F => ?_⟩
  let e0 : (Opens.pointGrothendieckTopology x).fiber.Elements :=
    Functor.elementsMk _ U ⟨⟨hxU⟩⟩
  have hI : IsInitial e0 := by
    refine @IsInitial.ofUnique _ _ _ (fun y => ⟨⟨Functor.Elements.homMk (homOfLE
      (hU _ y.val.down.down)) (Subsingleton.elim _ _)⟩, fun a => ?_⟩)
    ext
    exact Subsingleton.elim _ _
  exact ⟨colimit.isoColimitCocone ⟨_, colimitOfDiagramTerminal hI.op
    ((Functor.Elements.π _).op ⋙ F.obj)⟩⟩

-- The jobs sheaf: 3 jobs over {0, 1}, 2 exit codes over {1}, deploy restricts to fail.
-- Its subsheaves (a set of jobs and a set of exit codes, closed under restriction): 15.
example : ((Finset.univ : Finset (Finset (Fin 3) × Finset (Fin 2))).filter
    (fun p => ∀ j ∈ p.1, (![0, 0, 1] : Fin 3 → Fin 2) j ∈ p.2)).card = 15 := by decide

-- Stalks of F × F: 3 × 3 at point 0 and 2 × 2 at point 1.
example : 3 * 3 = 9 ∧ 2 * 2 = 4 := by norm_num

-- The adjunction with A of size 2: functions from the stalk 3 into 2, and from the stalk 2 into 2.
example : Fintype.card (Fin 3 → Fin 2) = 8 := by decide
example : Fintype.card (Fin 2 → Fin 2) = 4 := by decide

#print axioms points_of_sheaf_topos_on_finite_T0_space_are_its_points
#print axioms sheaves_on_small_site_form_elementary_topos
#print axioms stalk_is_geometric_morphism_and_equals_sections_on_smallest_open
