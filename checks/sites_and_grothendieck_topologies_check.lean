-- Sites: on the open sets of any space, the rule "a sieve covers U when the union of its members is U" satisfies the three axioms of a Grothendieck topology, and on the discrete space {a, b} it picks 2 of the 6 sieves on {a, b}.
import Mathlib.CategoryTheory.Sites.Spaces
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum

open CategoryTheory TopologicalSpace

universe u

theorem open_cover_rule_iff_helper (X : Type u) [TopologicalSpace X]
    (U : Opens X) (S : Sieve U) :
    S ∈ Opens.grothendieckTopology X U ↔
      (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) = (U : Set X) := by
  rw [Opens.mem_grothendieckTopology]
  constructor
  · intro h
    apply Set.Subset.antisymm
    · simp only [Set.iUnion_subset_iff]
      intro V f _
      exact f.le
    · intro x hx
      obtain ⟨V, f, hf, hxV⟩ := h x hx
      simp only [Set.mem_iUnion]
      exact ⟨V, f, hf, hxV⟩
  · intro h x hx
    have hx' : x ∈ (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) := by
      rw [h]; exact hx
    simp only [Set.mem_iUnion] at hx'
    obtain ⟨V, f, hf, hxV⟩ := hx'
    exact ⟨V, f, hf, hxV⟩

/-- The open set of `Bool` coded by a pair of booleans (membership of `false`, of `true`). -/
def boolOpensOfPair (p : Bool × Bool) : Opens Bool :=
  ⟨{x | (bif x then p.2 else p.1) = true}, isOpen_discrete _⟩

theorem mem_boolOpensOfPair (p : Bool × Bool) (x : Bool) :
    x ∈ boolOpensOfPair p ↔ (bif x then p.2 else p.1) = true := Iff.rfl

theorem boolOpensOfPair_surjective (V : Opens Bool) : ∃ p, boolOpensOfPair p = V := by
  classical
  refine ⟨(decide (false ∈ V), decide (true ∈ V)), ?_⟩
  ext x
  cases x <;> simp [mem_boolOpensOfPair]

theorem boolOpensOfPair_le {p q : Bool × Bool} (h : boolOpensOfPair p ≤ boolOpensOfPair q) :
    (p.1 = true → q.1 = true) ∧ (p.2 = true → q.2 = true) :=
  ⟨fun h1 => h (x := false) h1, fun h2 => h (x := true) h2⟩

theorem boolOpensOfPair_le_of {p q : Bool × Bool}
    (h : (p.1 = true → q.1 = true) ∧ (p.2 = true → q.2 = true)) :
    boolOpensOfPair p ≤ boolOpensOfPair q := by
  intro x hx
  cases x
  · exact h.1 hx
  · exact h.2 hx

/-- Monotone (downward closed) codes for sieves on the top open set of `Bool`. -/
abbrev BoolSieveCode : Type :=
  {g : Bool × Bool → Bool // ∀ p q : Bool × Bool,
    (p.1 = true → q.1 = true) → (p.2 = true → q.2 = true) → g q = true → g p = true}

/-- The code of a sieve on the top open set of `Bool`. -/
noncomputable def boolSieveToCode (S : Sieve (⊤ : Opens Bool)) : BoolSieveCode := by
  classical
  exact ⟨fun p => decide (S (homOfLE (le_top : boolOpensOfPair p ≤ ⊤))), by
    intro p q h1 h2 hq
    simp only [decide_eq_true_eq] at hq ⊢
    have := S.downward_closed hq (homOfLE (boolOpensOfPair_le_of ⟨h1, h2⟩))
    exact this⟩

theorem boolSieveToCode_apply (S : Sieve (⊤ : Opens Bool)) (p : Bool × Bool) :
    (boolSieveToCode S).1 p = true ↔ S (homOfLE (le_top : boolOpensOfPair p ≤ ⊤)) := by
  classical
  unfold boolSieveToCode
  simp

theorem sieve_top_bool_iff (S : Sieve (⊤ : Opens Bool)) {V : Opens Bool} (f : V ⟶ ⊤) :
    S f ↔ ∃ p, boolOpensOfPair p = V ∧ (boolSieveToCode S).1 p = true := by
  constructor
  · intro hf
    obtain ⟨p, rfl⟩ := boolOpensOfPair_surjective V
    exact ⟨p, rfl, (boolSieveToCode_apply S p).2 (by convert hf; exact Subsingleton.elim _ _)⟩
  · rintro ⟨p, rfl, hp⟩
    have := (boolSieveToCode_apply S p).1 hp
    convert this; exact Subsingleton.elim _ _

theorem boolSieveToCode_bijective : Function.Bijective boolSieveToCode := by
  constructor
  · intro S T hST
    ext V f
    rw [sieve_top_bool_iff S f, sieve_top_bool_iff T f, hST]
  · intro g
    let T : Sieve (⊤ : Opens Bool) :=
      { arrows := fun {Y} _ => ∃ p, boolOpensOfPair p = Y ∧ g.1 p = true
        downward_closed := by
          rintro Y Z f ⟨p, rfl, hp⟩ h
          obtain ⟨q, rfl⟩ := boolOpensOfPair_surjective Z
          have hle := boolOpensOfPair_le h.le
          exact ⟨q, rfl, g.2 q p hle.1 hle.2 hp⟩ }
    refine ⟨T, ?_⟩
    apply Subtype.ext
    funext p
    apply Bool.eq_iff_iff.2
    rw [boolSieveToCode_apply]
    constructor
    · rintro ⟨q, hq, hgq⟩
      have h1 := boolOpensOfPair_le (le_of_eq hq)
      have h2 := boolOpensOfPair_le (le_of_eq hq.symm)
      have : q = p := Prod.ext (Bool.eq_iff_iff.2 ⟨h1.1, h2.1⟩) (Bool.eq_iff_iff.2 ⟨h1.2, h2.2⟩)
      subst this
      exact hgq
    · intro hp
      exact ⟨p, rfl, hp⟩

theorem bool_cover_iff (S : Sieve (⊤ : Opens Bool)) :
    (⋃ (V : Opens Bool) (f : V ⟶ ⊤) (_ : S f), (V : Set Bool)) = Set.univ ↔
      ∀ x : Bool, ∃ p : Bool × Bool, (boolSieveToCode S).1 p = true ∧
        (bif x then p.2 else p.1) = true := by
  have key := open_cover_rule_iff_helper Bool ⊤ S
  rw [Opens.coe_top] at key
  rw [← key, Opens.mem_grothendieckTopology]
  constructor
  · intro h x
    obtain ⟨V, f, hf, hx⟩ := h x trivial
    obtain ⟨p, rfl, hp⟩ := (sieve_top_bool_iff S f).1 hf
    exact ⟨p, hp, hx⟩
  · intro h x _
    obtain ⟨p, hp, hx⟩ := h x
    exact ⟨boolOpensOfPair p, homOfLE le_top, (boolSieveToCode_apply S p).1 hp, hx⟩

/-- The open-cover rule is a Grothendieck topology on every space: call a sieve S on an open
set U covering when the open sets in S, joined together, give all of U. Then (1) the maximal
sieve on U covers U; (2) if S covers U and h : V ⟶ U, the pullback h*S covers V; and (3) if S
covers U and R is a sieve on U whose pullback along every arrow h : V ⟶ U in S covers V, then R
covers U. -/
theorem open_cover_rule_is_grothendieck_topology (X : Type u) [TopologicalSpace X] :
    let covers : ∀ U : Opens X, Sieve U → Prop := fun U S =>
      (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) = (U : Set X)
    (∀ U : Opens X, covers U ⊤) ∧
    (∀ (U V : Opens X) (h : V ⟶ U) (S : Sieve U), covers U S → covers V (S.pullback h)) ∧
    (∀ (U : Opens X) (S R : Sieve U), covers U S →
      (∀ (V : Opens X) (h : V ⟶ U), S h → covers V (R.pullback h)) → covers U R) := by
  intro covers
  refine ⟨fun U => ?_, fun U V h S hS => ?_, fun U S R hS hR => ?_⟩
  · exact (open_cover_rule_iff_helper X U ⊤).1
      ((Opens.grothendieckTopology X).top_mem U)
  · exact (open_cover_rule_iff_helper X V _).1
      ((Opens.grothendieckTopology X).pullback_stable h
        ((open_cover_rule_iff_helper X U S).2 hS))
  · exact (open_cover_rule_iff_helper X U R).1
      ((Opens.grothendieckTopology X).transitive ((open_cover_rule_iff_helper X U S).2 hS) R
        (fun V h hh => (open_cover_rule_iff_helper X V _).2 (hR V h hh)))

/-- The open-cover rule is exactly Mathlib's Grothendieck topology of a space: a sieve S on U is
a covering sieve of `Opens.grothendieckTopology X` precisely when the union of its members is U. -/
theorem open_cover_rule_eq_opens_grothendieckTopology (X : Type u) [TopologicalSpace X]
    (U : Opens X) (S : Sieve U) :
    S ∈ Opens.grothendieckTopology X U ↔
      (⋃ (V : Opens X) (f : V ⟶ U) (_ : S f), (V : Set X)) = (U : Set X) := by
  exact open_cover_rule_iff_helper X U S

/-- On the two-point discrete space {a, b} (here `Bool`, every subset open), there are exactly
6 sieves on U = {a, b}, and exactly 2 of them cover U under the open-cover rule. -/
theorem discrete_two_points_six_sieves_two_covering :
    Nat.card (Sieve (⊤ : Opens Bool)) = 6 ∧
    Nat.card {S : Sieve (⊤ : Opens Bool) //
      (⋃ (V : Opens Bool) (f : V ⟶ ⊤) (_ : S f), (V : Set Bool)) = Set.univ} = 2 := by
  let e : Sieve (⊤ : Opens Bool) ≃ BoolSieveCode :=
    Equiv.ofBijective _ boolSieveToCode_bijective
  constructor
  · rw [Nat.card_congr e]
    rw [Nat.card_eq_fintype_card]
    decide
  · rw [Nat.card_congr (Equiv.subtypeEquiv (q := fun g : BoolSieveCode =>
      ∀ x : Bool, ∃ p : Bool × Bool, g.1 p = true ∧ (bif x then p.2 else p.1) = true)
      e (fun S => bool_cover_iff S))]
    rw [Nat.card_eq_fintype_card]
    decide

-- Worked numbers: 4 open sets give 2^4 = 16 families; 2 + 3 + 3 + 6 = 14 sieves; 2 + 1 + 1 + 2 = 6 covering.
example : 2 ^ 4 = 16 := by norm_num
example : 2 + 3 + 3 + 6 = 14 := by norm_num
example : 2 + 1 + 1 + 2 = 6 := by norm_num
example : 2 ^ 14 = 16384 := by norm_num
-- Zariski: D(2), D(3) cover Spec Z since (-1) * 2 + 1 * 3 = 1; D(2), D(6) do not, since gcd(2, 6) = 2.
example : (-1 : ℤ) * 2 + 1 * 3 = 1 := by norm_num
example : Int.gcd 2 6 = 2 := by decide
-- Etale: x^2 + 1 has 2 roots mod p for p = 5, 13, 17, 29 (p mod 4 = 1) and none for p = 3, 7, 11, 19, 23.
example : (Finset.univ.filter (fun x : ZMod 5 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 13 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 17 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 29 => x ^ 2 + 1 = 0)).card = 2 := by decide
example : (Finset.univ.filter (fun x : ZMod 3 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 7 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 11 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 19 => x ^ 2 + 1 = 0)).card = 0 := by decide
example : (Finset.univ.filter (fun x : ZMod 23 => x ^ 2 + 1 = 0)).card = 0 := by decide
-- Over p = 2, x^2 + 1 = (x + 1)^2: the root 1 is repeated, so the map is not etale there.
example : ∀ x : ZMod 2, x ^ 2 + 1 = (x + 1) ^ 2 := by decide

#print axioms open_cover_rule_is_grothendieck_topology
#print axioms open_cover_rule_eq_opens_grothendieckTopology
#print axioms discrete_two_points_six_sieves_two_covering
#print axioms open_cover_rule_iff_helper
#print axioms boolOpensOfPair
#print axioms mem_boolOpensOfPair
#print axioms boolOpensOfPair_surjective
#print axioms boolOpensOfPair_le
#print axioms boolOpensOfPair_le_of
#print axioms BoolSieveCode
#print axioms boolSieveToCode
#print axioms boolSieveToCode_apply
#print axioms sieve_top_bool_iff
#print axioms boolSieveToCode_bijective
#print axioms bool_cover_iff
