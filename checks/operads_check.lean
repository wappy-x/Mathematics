-- Operads: the associative operad has n! operations of arity n, the commutative operad has 1, and the free (magma) operad has n! times Catalan(n - 1).
import Mathlib.Algebra.Free
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Data.List.Permutation
import Mathlib.Data.Multiset.AddSub
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Set.Card

/-- The inputs of a bracketed product, read left to right (the leaves of its tree). -/
def Operad.leaves {n : ℕ} (t : FreeMagma (Fin n)) : List (Fin n) :=
  (FreeMagma.toFreeSemigroup t).head :: (FreeMagma.toFreeSemigroup t).tail

/-- `Mag n`: the operations of arity `n` built from one binary product with no law,
using each input `x₁, …, xₙ` exactly once (an operad cannot copy or delete inputs).
These are the elements of the free magma on `n` letters whose leaves are a reordering
of the `n` inputs. -/
def Operad.Mag (n : ℕ) : Set (FreeMagma (Fin n)) :=
  {t | (Operad.leaves t).Perm (List.finRange n)}

/-- `Assoc n`: the same operations once the associative law glues bracketings together,
i.e. their images in the free semigroup. -/
def Operad.Assoc (n : ℕ) : Set (FreeSemigroup (Fin n)) :=
  FreeMagma.toFreeSemigroup '' Operad.Mag n

/-- `Comm n`: the same operations once the associative and commutative laws glue them,
i.e. their images in the free commutative monoid (multisets of inputs). -/
def Operad.Comm (n : ℕ) : Set (Multiplicative (Multiset (Fin n))) :=
  FreeMagma.lift (fun i => Multiplicative.ofAdd ({i} : Multiset (Fin n))) '' Operad.Mag n

namespace Operad

/-- The shape of a bracketed product: its binary tree with the labels forgotten. -/
def shape {α : Type*} : FreeMagma α → BinaryTree Unit
  | FreeMagma.of _ => BinaryTree.nil
  | FreeMagma.mul a b => BinaryTree.node () (shape a) (shape b)

/-- The leaves of a bracketed product, defined by recursion. -/
def lv {α : Type*} : FreeMagma α → List α
  | FreeMagma.of x => [x]
  | FreeMagma.mul a b => lv a ++ lv b

theorem lv_eq_semigroup {α : Type*} (t : FreeMagma α) :
    lv t = (FreeMagma.toFreeSemigroup t).head :: (FreeMagma.toFreeSemigroup t).tail := by
  induction t with
  | ih1 x => rfl
  | ih2 a b iha ihb =>
    change lv a ++ lv b = (FreeMagma.toFreeSemigroup a * FreeMagma.toFreeSemigroup b).head ::
      (FreeMagma.toFreeSemigroup a * FreeMagma.toFreeSemigroup b).tail
    rw [iha, ihb, FreeSemigroup.head_mul, FreeSemigroup.tail_mul]
    rfl

theorem leaves_eq_lv {n : ℕ} (t : FreeMagma (Fin n)) : leaves t = lv t :=
  (lv_eq_semigroup t).symm

theorem length_lv {α : Type*} (t : FreeMagma α) : (lv t).length = (shape t).numLeaves := by
  induction t with
  | ih1 x => rfl
  | ih2 a b iha ihb =>
    change (lv a ++ lv b).length = (shape a).numLeaves + (shape b).numLeaves
    rw [List.length_append, iha, ihb]

theorem lv_shape_injective {α : Type*} :
    Function.Injective (fun t : FreeMagma α => (lv t, shape t)) := by
  intro t
  induction t with
  | ih1 x =>
    intro u h
    cases u with
    | of y =>
      simp only [Prod.mk.injEq] at h
      change [x] = [y] ∧ _ at h
      rw [List.singleton_inj.mp h.1]
    | mul c d =>
      simp only [Prod.mk.injEq] at h
      change _ ∧ BinaryTree.nil = BinaryTree.node () (shape c) (shape d) at h
      exact absurd h.2 (by simp)
  | ih2 a b iha ihb =>
    intro u h
    cases u with
    | of y =>
      simp only [Prod.mk.injEq] at h
      change _ ∧ BinaryTree.node () (shape a) (shape b) = BinaryTree.nil at h
      exact absurd h.2 (by simp)
    | mul c d =>
      simp only [Prod.mk.injEq] at h
      change lv a ++ lv b = lv c ++ lv d ∧
        BinaryTree.node () (shape a) (shape b) = BinaryTree.node () (shape c) (shape d) at h
      obtain ⟨h1, h2⟩ := h
      simp only [BinaryTree.node.injEq, true_and] at h2
      have hlen : (lv a).length = (lv c).length := by rw [length_lv, length_lv, h2.1]
      obtain ⟨e1, e2⟩ := List.append_inj h1 hlen
      have ea : a = c := iha (by simp [e1, h2.1])
      have eb : b = d := ihb (by simp [e2, h2.2])
      rw [ea, eb]
      rfl

theorem exists_of_shape {α : Type*} (s : BinaryTree Unit) :
    ∀ l : List α, l.length = s.numLeaves → ∃ t : FreeMagma α, lv t = l ∧ shape t = s := by
  induction s with
  | nil =>
    intro l hl
    match l, hl with
    | [x], _ => exact ⟨FreeMagma.of x, rfl, rfl⟩
  | node v a b iha ihb =>
    intro l hl
    simp only [BinaryTree.numLeaves] at hl
    obtain ⟨ta, ha1, ha2⟩ := iha (l.take a.numLeaves) (by simp [hl])
    obtain ⟨tb, hb1, hb2⟩ := ihb (l.drop a.numLeaves) (by simp [hl])
    refine ⟨FreeMagma.mul ta tb, ?_, ?_⟩
    · change lv ta ++ lv tb = l
      rw [ha1, hb1, List.take_append_drop]
    · change BinaryTree.node () (shape ta) (shape tb) = _
      rw [ha2, hb2]

theorem exists_lv {α : Type*} (l : List α) (hl : l ≠ []) : ∃ t : FreeMagma α, lv t = l := by
  induction l with
  | nil => exact absurd rfl hl
  | cons x xs ih =>
    rcases xs with _ | ⟨y, ys⟩
    · exact ⟨FreeMagma.of x, rfl⟩
    · obtain ⟨t, ht⟩ := ih (by simp)
      exact ⟨FreeMagma.mul (FreeMagma.of x) t, by rw [← ht]; rfl⟩

theorem lv_lift_multiset {n : ℕ} (t : FreeMagma (Fin n)) :
    FreeMagma.lift (fun i => Multiplicative.ofAdd ({i} : Multiset (Fin n))) t =
      Multiplicative.ofAdd ((lv t : List (Fin n)) : Multiset (Fin n)) := by
  induction t with
  | ih1 x => rfl
  | ih2 a b iha ihb =>
    rw [map_mul, iha, ihb]
    change Multiplicative.ofAdd _ = Multiplicative.ofAdd (((lv a ++ lv b : List (Fin n))) : Multiset (Fin n))
    rw [← Multiset.coe_add]
    rfl

#print axioms lv_eq_semigroup
#print axioms leaves_eq_lv
#print axioms length_lv
#print axioms lv_shape_injective
#print axioms exists_of_shape
#print axioms exists_lv
#print axioms lv_lift_multiset

end Operad

/-- The associative operad has exactly `n!` operations of arity `n`: associativity
leaves one operation per order of the inputs. -/
theorem card_assoc_operations (n : ℕ) (hn : 1 ≤ n) :
    (Operad.Assoc n).ncard = n.factorial := by
  have hinj : Function.Injective
      (fun x : FreeSemigroup (Fin n) => (x.head :: x.tail : List (Fin n))) := by
    intro x y h
    simp only [List.cons.injEq] at h
    exact FreeSemigroup.ext h.1 h.2
  rw [← Set.ncard_image_of_injective _ hinj]
  have himg : (fun x : FreeSemigroup (Fin n) => (x.head :: x.tail : List (Fin n))) ''
      Operad.Assoc n = ↑((List.finRange n).permutations.toFinset) := by
    ext l
    simp only [Set.mem_image, Finset.mem_coe, List.mem_toFinset, List.mem_permutations]
    constructor
    · rintro ⟨x, ⟨t, ht, rfl⟩, rfl⟩
      exact ht
    · intro hl
      have hne : l ≠ [] := by
        intro h
        rw [h] at hl
        have := hl.length_eq
        simp at this
        omega
      obtain ⟨t, ht⟩ := Operad.exists_lv l hne
      refine ⟨FreeMagma.toFreeSemigroup t, ⟨t, ?_, rfl⟩, ?_⟩
      · change (Operad.leaves t).Perm _
        rw [Operad.leaves_eq_lv, ht]
        exact hl
      · rw [← Operad.lv_eq_semigroup, ht]
  rw [himg, Set.ncard_coe_finset,
    List.toFinset_card_of_nodup (List.nodup_permutations _ (List.nodup_finRange n)),
    List.length_permutations, List.length_finRange]

/-- The commutative operad has exactly one operation of each arity `n`. -/
theorem card_comm_operations (n : ℕ) (hn : 1 ≤ n) :
    (Operad.Comm n).ncard = 1 := by
  rw [Set.ncard_eq_one]
  refine ⟨Multiplicative.ofAdd ((List.finRange n : List (Fin n)) : Multiset (Fin n)), ?_⟩
  ext m
  simp only [Operad.Comm, Set.mem_image, Set.mem_singleton_iff]
  constructor
  · rintro ⟨t, ht, rfl⟩
    rw [Operad.lv_lift_multiset]
    change (Operad.leaves t).Perm _ at ht
    rw [Operad.leaves_eq_lv] at ht
    congr 1
    exact Multiset.coe_eq_coe.mpr ht
  · rintro rfl
    have hne : List.finRange n ≠ [] := by
      intro h
      have := congrArg List.length h
      simp at this
      omega
    obtain ⟨t, ht⟩ := Operad.exists_lv _ hne
    refine ⟨t, ?_, ?_⟩
    · change (Operad.leaves t).Perm _
      rw [Operad.leaves_eq_lv, ht]
    · rw [Operad.lv_lift_multiset, ht]

/-- With no law at all, the operations of arity `n` are the `n!` orders of the inputs,
each with `Cat(n - 1)` bracketings: `|Mag(n)| = n! × Cat(n - 1)`. -/
theorem card_magma_operations (n : ℕ) (hn : 1 ≤ n) :
    (Operad.Mag n).ncard = n.factorial * catalan (n - 1) := by
  rw [← Set.ncard_image_of_injective _ Operad.lv_shape_injective]
  have himg : (fun t : FreeMagma (Fin n) => (Operad.lv t, Operad.shape t)) '' Operad.Mag n =
      ↑((List.finRange n).permutations.toFinset ×ˢ BinaryTree.treesOfNumNodesEq (n - 1)) := by
    ext ⟨l, s⟩
    simp only [Set.mem_image, Finset.coe_product, Set.mem_prod, Finset.mem_coe,
      List.mem_toFinset, List.mem_permutations, BinaryTree.mem_treesOfNumNodesEq, Prod.mk.injEq]
    constructor
    · rintro ⟨t, ht, rfl, rfl⟩
      change (Operad.leaves t).Perm _ at ht
      rw [Operad.leaves_eq_lv] at ht
      refine ⟨ht, ?_⟩
      have h1 := ht.length_eq
      rw [Operad.length_lv, BinaryTree.numLeaves_eq_numNodes_succ, List.length_finRange] at h1
      omega
    · rintro ⟨hl, hs⟩
      have hlen : l.length = s.numLeaves := by
        rw [hl.length_eq, BinaryTree.numLeaves_eq_numNodes_succ, List.length_finRange]
        omega
      obtain ⟨t, ht1, ht2⟩ := Operad.exists_of_shape s l hlen
      refine ⟨t, ?_, ht1, ht2⟩
      change (Operad.leaves t).Perm _
      rw [Operad.leaves_eq_lv, ht1]
      exact hl
  rw [himg, Set.ncard_coe_finset, Finset.card_product,
    List.toFinset_card_of_nodup (List.nodup_permutations _ (List.nodup_finRange n)),
    List.length_permutations, List.length_finRange, BinaryTree.treesOfNumNodesEq_card_eq_catalan]

-- The associative operad has 3! = 6 operations of arity 3 and 4! = 24 of arity 4.
example : Nat.factorial 3 = 6 := by decide
example : Nat.factorial 4 = 24 := by decide
-- Four inputs have Cat(3) = 5 bracketings, five inputs have Cat(4) = 14.
example : catalan 3 = 5 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
example : catalan 4 = 14 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
-- The free operad has 3! × Cat(2) = 12 operations of arity 3, 4! × Cat(3) = 120 of arity 4,
-- and 5! × Cat(4) = 1680 of arity 5.
example : Nat.factorial 3 * catalan 2 = 12 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
example : Nat.factorial 4 * catalan 3 = 120 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
example : Nat.factorial 5 * catalan 4 = 1680 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]

#print axioms card_assoc_operations
#print axioms card_comm_operations
#print axioms card_magma_operations
