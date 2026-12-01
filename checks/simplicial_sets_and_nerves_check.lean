-- Simplicial sets: the nerve loses nothing, since sending a functor to its nerve map is a one-to-one match between functors and simplicial maps, every simplex is one nondegenerate simplex squashed in exactly one way, and the nerve of an order has the weakly increasing lists as simplices and the strictly increasing ones as nondegenerate simplices.
import Mathlib.AlgebraicTopology.SimplicialSet.NerveAdjunction
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod

open CategoryTheory SSet
open scoped Simplicial

universe u

/-- **The nerve loses nothing.** For categories `C` and `D`, sending a functor `F : C ⥤ D`
to the simplicial map `N(C) ⟶ N(D)` that applies `F` arrow by arrow is a one-to-one match:
every simplicial map between the nerves comes from exactly one functor. -/
theorem nerve_map_bijective (C D : Type u) [Category.{u} C] [Category.{u} D] :
    Function.Bijective (fun F : C ⥤ D => nerveMap F) := by
  constructor
  · intro F G h
    have h' : nerveFunctor.map F.toCatHom = nerveFunctor.map G.toCatHom := h
    have := nerveFunctor.map_injective h'
    exact congrArg Cat.Hom.toFunctor this
  · intro f
    obtain ⟨F, hF⟩ := nerveFunctor.map_surjective (X := Cat.of C) (Y := Cat.of D) f
    exact ⟨F.toFunctor, hF⟩

/-- **Eilenberg–Zilber lemma.** In any simplicial set `X`, every `n`-simplex `x` is a
nondegenerate `m`-simplex `y` pulled back along a weakly increasing map `θ : [n] → [m]`
onto `[m]`, and the triple `(m, θ, y)` is unique. -/
theorem eilenberg_zilber (X : SSet.{u}) {n : ℕ} (x : X _⦋n⦌) :
    ∃! p : Σ m : ℕ, {θ : ⦋n⦌ ⟶ ⦋m⦌ // Epi θ} × X.nonDegenerate m,
      x = X.map p.2.1.1.op p.2.2.1 := by
  obtain ⟨m, f, hf, y, hy⟩ := X.exists_nonDegenerate x
  refine ⟨⟨m, ⟨f, hf⟩, y⟩, hy, ?_⟩
  rintro ⟨m', ⟨f', hf'⟩, y'⟩ hy'
  dsimp only at hy'
  obtain rfl := X.unique_nonDegenerate_dim x f' y' hy' f y hy
  obtain rfl := X.unique_nonDegenerate_map x f' y' hy' f y hy
  obtain rfl := X.unique_nonDegenerate_simplex x f' y' hy' f' y hy
  rfl

/-- **The nerve of an order.** For a partially ordered set `P`, reading off the corners of an
`n`-simplex of `N(P)` matches the `n`-simplices one to one with the weakly increasing lists
of length `n + 1` in `P`, and a simplex is nondegenerate exactly when its list is strictly
increasing. -/
theorem nerve_of_order_simplices (P : Type u) [PartialOrder P] (n : ℕ) :
    Function.Bijective
      (fun s : (nerve P) _⦋n⦌ => (⟨s.obj, s.monotone⟩ : Fin (n + 1) →o P)) ∧
    ∀ s : (nerve P) _⦋n⦌, s ∈ (nerve P).nonDegenerate n ↔ StrictMono s.obj := by
  refine ⟨⟨?_, ?_⟩, fun s => PartialOrder.mem_nerve_nonDegenerate_iff_strictMono s⟩
  · intro s t h
    have h' : s.obj = t.obj := congrArg (fun g : Fin (n + 1) →o P => (g : Fin (n + 1) → P)) h
    exact ComposableArrows.ext (fun i => congrFun h' i) (fun _ _ => Subsingleton.elim _ _)
  · intro f
    refine ⟨f.monotone.functor, ?_⟩
    rfl

/-! Worked numbers from the card. -/

-- The railway line 0 < 1 < 2: weakly increasing lists of length 1, 2, 3 number 3, 6, 10.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => ∀ i j, i ≤ j → f i ≤ f j)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ i j, i ≤ j → f i ≤ f j)).card = 6 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ i j, i ≤ j → f i ≤ f j)).card = 10 := by
  decide

-- Strictly increasing lists (the nondegenerate simplices) number 3, 3, 1.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => ∀ i j, i < j → f i < f j)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => ∀ i j, i < j → f i < f j)).card = 3 := by
  decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => ∀ i j, i < j → f i < f j)).card = 1 := by
  decide

-- Stars and bars: C(n + 3, 2) gives 3, 6, 10, 15, 21; C(3, n + 1) gives 3, 3, 1, 0, 0.
example : (List.range 5).map (fun n => Nat.choose (n + 3) 2) = [3, 6, 10, 15, 21] := by decide
example : (List.range 5).map (fun n => Nat.choose 3 (n + 1)) = [3, 3, 1, 0, 0] := by decide

-- Rebuilt from the nondegenerate counts: 1 × 3 + 2 × 3 + 1 × 1 = 10 for N([2]),
-- and 1 + 2 + 1 = 4 = 2^2 for the two-element group.
example : Nat.choose 2 0 * 3 + Nat.choose 2 1 * 3 + Nat.choose 2 2 * 1 = 10 := by decide
example : Nat.choose 2 0 * 1 + Nat.choose 2 1 * 1 + Nat.choose 2 2 * 1 = 2 ^ 2 := by decide

-- Maps [2] → C₂ on the three runs 0 → 1, 1 → 2, 0 → 2: 8 in all, and 4 send the composite
-- run 0 → 2 to the composite of the images (two flips cancel, so compose by xor): the 4 functors.
example : Fintype.card (Bool × Bool × Bool) = 8 := by decide
example : (Finset.univ.filter
    (fun h : Bool × Bool × Bool => h.2.2 = xor h.1 h.2.1)).card = 4 := by
  decide

-- The square Δ[1] × Δ[1]: pairs of weakly increasing lists from {0, 1} number 4, 9, 16.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 2 => ∀ i j, i ≤ j → f i ≤ f j)).card ^ 2
    = 4 := by decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 2 => ∀ i j, i ≤ j → f i ≤ f j)).card ^ 2
    = 9 := by decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 2 => ∀ i j, i ≤ j → f i ≤ f j)).card ^ 2
    = 16 := by decide

#print axioms nerve_map_bijective
#print axioms eilenberg_zilber
#print axioms nerve_of_order_simplices
