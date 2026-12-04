-- Primitive permutation groups: a primitive group of permutations of a finite set that holds a 3-cycle contains the alternating group, a transitive action is primitive exactly when a point stabiliser is maximal, and a normal subgroup of a primitive group other than the trivial one is transitive.
import Mathlib.GroupTheory.GroupAction.Jordan
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.Perm.Cycle.Concrete

open Equiv Equiv.Perm MulAction

/-- Jordan's theorem: a group of permutations of finitely many points that acts primitively
(transitively, with no block other than single points and the whole set) and holds one
3-cycle contains every even permutation, the alternating group `A_n`. -/
theorem primitive_group_with_three_cycle_contains_alternating
    {α : Type*} [Fintype α] [DecidableEq α] (G : Subgroup (Perm α))
    (hG : IsPreprimitive G α) {g : Perm α} (h3 : g.IsThreeCycle) (hg : g ∈ G) :
    alternatingGroup α ≤ G := by
  exact alternatingGroup_le_of_isPreprimitive_of_isThreeCycle_mem hG h3 hg

/-- A transitive action on a set with at least two points is primitive exactly when the
stabiliser of a point is a maximal subgroup: no subgroup sits strictly between it and the
whole group. -/
theorem primitive_iff_stabilizer_maximal
    {G X : Type*} [Group G] [MulAction G X] [IsPretransitive G X] [Nontrivial X] (a : X) :
    IsPreprimitive G X ↔ IsCoatom (stabilizer G a) := by
  exact (isCoatom_stabilizer_iff_preprimitive (G := G) a).symm

/-- In a primitive group of permutations, every normal subgroup other than the trivial one
is transitive. -/
theorem normal_subgroup_of_primitive_is_transitive
    {α : Type*} (G : Subgroup (Perm α)) (hG : IsPreprimitive G α)
    (N : Subgroup G) (hN : N.Normal) (hN1 : N ≠ ⊥) :
    IsPretransitive N α := by
  have hQ : IsQuasiPreprimitive G α := inferInstance
  apply hQ.isPretransitive_of_normal
  intro hfix
  apply hN1
  rw [eq_bot_iff]
  intro n hn
  rw [Subgroup.mem_bot]
  apply Subtype.ext
  ext x
  have hx : x ∈ fixedPoints N α := by rw [hfix]; trivial
  exact hx ⟨n, hn⟩

/-- The square's 8 symmetries acting on its corners, labelled 0, 1, 2, 3 going round
(the card's corners 1, 2, 3, 4): 4 turns and 4 flips. -/
def squareMoves : List (Perm (Fin 4)) :=
  [1, c[0, 1, 2, 3], c[0, 2] * c[1, 3], c[0, 3, 2, 1],
   c[1, 3], c[0, 2], c[0, 1] * c[2, 3], c[0, 3] * c[1, 2]]

/-- The image of a set of corners under a move. -/
def imageOf (g : Perm (Fin 4)) (B : Finset (Fin 4)) : Finset (Fin 4) := B.map g.toEmbedding

-- 8 distinct moves, and any corner can be carried to any other: the action is transitive.
example : squareMoves.length = 8 ∧ squareMoves.Nodup := by decide
example : ∀ j : Fin 4, ∃ g ∈ squareMoves, g 0 = j := by decide

-- The diagonal {1, 3} (here {0, 2}) is a block: every move keeps it or moves it off itself.
example : ∀ g ∈ squareMoves,
    imageOf g {0, 2} = {0, 2} ∨ Disjoint (imageOf g {0, 2}) {0, 2} := by decide

-- Its images are the two diagonals {1, 3} and {2, 4}.
example : (squareMoves.map (fun g => imageOf g {0, 2})).toFinset = {{0, 2}, {1, 3}} := by decide

-- {1, 2} is no block: the quarter turn sends it to {2, 3}, a partial overlap.
example : imageOf c[0, 1, 2, 3] {0, 1} = {1, 2} := by decide

-- The stabiliser of corner 1 has 2 members, the stabiliser of the block {1, 3} has 4,
-- and 4 / 2 = 2 is the block's size.
example : (squareMoves.filter (fun g => g 0 = 0)).length = 2 := by decide
example : (squareMoves.filter (fun g => imageOf g {0, 2} = {0, 2})).length = 4 := by decide

-- The half turn's orbits are the two diagonals.
example : ({0, 2} : Finset (Fin 4)).image (fun x => (c[0, 2] * c[1, 3] : Perm (Fin 4)) x) = {0, 2} ∧
    ({1, 3} : Finset (Fin 4)).image (fun x => (c[0, 2] * c[1, 3] : Perm (Fin 4)) x) = {1, 3} := by
  decide

-- Jordan's example on five points: (1 2 3) is a 3-cycle and both generators are even.
example : (c[0, 1, 2] : Perm (Fin 5)).IsThreeCycle := by
  rw [← card_support_eq_three_iff]; decide
example : sign (c[0, 1, 2, 3, 4] : Perm (Fin 5)) = 1 ∧ sign (c[0, 1, 2] : Perm (Fin 5)) = 1 := by
  decide

-- 5 is prime, so a block's size, which divides 5, is 1 or 5.
example : Nat.Prime 5 := by decide
example : Nat.divisors 5 = {1, 5} := by decide

-- The even shuffles of five points number 60.
example : Fintype.card (alternatingGroup (Fin 5)) = 60 := by decide

#print axioms primitive_group_with_three_cycle_contains_alternating
#print axioms primitive_iff_stabilizer_maximal
#print axioms normal_subgroup_of_primitive_is_transitive
