-- Descent and stacks: on a circle covered by two arcs meeting in two splices, sign gluings pass the cocycle test in 4 ways and fall into 2 classes (cylinder and Mobius band) with 2 automorphisms each, and for any finite group the classes are conjugacy classes with centralisers as automorphisms.
import Mathlib.Algebra.GroupWithZero.Units.Fintype
import Mathlib.Algebra.Group.ConjFinite
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.ZMod.Defs
import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Group

/-- Real line bundles with a length on each fibre, glued from plain strips on two arcs of a
circle whose overlap has two pieces (splices A and B), are recipes `(a, b)`: one sign `±1`
(a unit of `ℤ`) per splice. Re-trivialising the two strips by signs `(g, h)` turns `(a, b)`
into `(g a h⁻¹, g b h⁻¹)`. Two recipes give the same belt exactly when the products of their
splice signs agree; so there are exactly 2 belts (the cylinder and the Mobius band), and each
recipe is fixed by exactly 2 re-trivialisations, its 2 automorphisms. -/
theorem sign_gluings_on_two_arcs_give_two_belts_with_two_automorphisms :
    (∀ a b a' b' : ℤˣ,
        (∃ g h : ℤˣ, a' = g * a * h⁻¹ ∧ b' = g * b * h⁻¹) ↔ a * b = a' * b') ∧
    Nat.card (Quot fun p q : ℤˣ × ℤˣ =>
        ∃ g h : ℤˣ, q.1 = g * p.1 * h⁻¹ ∧ q.2 = g * p.2 * h⁻¹) = 2 ∧
    (∀ a b : ℤˣ,
        Nat.card {gh : ℤˣ × ℤˣ // gh.1 * a * gh.2⁻¹ = a ∧ gh.1 * b * gh.2⁻¹ = b} = 2) := by
  have key : ∀ a b a' b' : ℤˣ,
      (∃ g h : ℤˣ, a' = g * a * h⁻¹ ∧ b' = g * b * h⁻¹) ↔ a * b = a' * b' := by decide
  refine ⟨key, ?_, ?_⟩
  · let r : ℤˣ × ℤˣ → ℤˣ × ℤˣ → Prop := fun p q =>
        ∃ g h : ℤˣ, q.1 = g * p.1 * h⁻¹ ∧ q.2 = g * p.2 * h⁻¹
    let f : Quot r → ℤˣ := Quot.lift (fun p => p.1 * p.2) (fun p q hpq => (key _ _ _ _).1 hpq)
    have hf : Function.Bijective f := by
      constructor
      · intro x y hxy
        induction x using Quot.ind
        induction y using Quot.ind
        exact Quot.sound ((key _ _ _ _).2 hxy)
      · intro u
        exact ⟨Quot.mk r (u, 1), by simp [f]⟩
    rw [Nat.card_congr (Equiv.ofBijective f hf), Nat.card_eq_fintype_card]
    decide
  · intro a b
    rw [Nat.card_eq_fintype_card]
    revert a b
    decide

/-- For any finite group `G`, a gluing on the two-arc cover is a pair `(a, b)` of members of
`G`, one per splice, and re-trivialising by `(g, h)` gives `(g a h⁻¹, g b h⁻¹)`. Two gluings
are isomorphic exactly when `a b⁻¹` and `a' b'⁻¹` are conjugate: the classes are the
conjugacy classes of `G`. -/
theorem gluing_classes_are_conjugacy_classes {G : Type*} [Group G] [Finite G] (a b a' b' : G) :
    (∃ g h : G, a' = g * a * h⁻¹ ∧ b' = g * b * h⁻¹) ↔ IsConj (a * b⁻¹) (a' * b'⁻¹) := by
  constructor
  · rintro ⟨g, h, rfl, rfl⟩
    refine isConj_iff.2 ⟨g, ?_⟩
    group
  · intro hc
    obtain ⟨g, hg⟩ := isConj_iff.1 hc
    refine ⟨g, b'⁻¹ * g * b, ?_, by group⟩
    have : a' = g * (a * b⁻¹) * g⁻¹ * b' := by rw [hg]; group
    rw [this]
    group

/-- For any finite group `G`, the automorphisms of the gluing `(a, b)` (the re-trivialisations
`(g, h)` that fix it) correspond one to one, by `(g, h) ↦ g`, with the centraliser of `a b⁻¹`:
the members of `G` commuting with `a b⁻¹`. -/
theorem gluing_automorphisms_are_centraliser {G : Type*} [Group G] [Finite G] (a b : G) :
    Set.BijOn Prod.fst {gh : G × G | gh.1 * a * gh.2⁻¹ = a ∧ gh.1 * b * gh.2⁻¹ = b}
      (Subgroup.centralizer {a * b⁻¹} : Set G) := by
  have hh : ∀ g h : G, g * b * h⁻¹ = b → h = b⁻¹ * g * b := by
    intro g h e
    calc h = (g * b * h⁻¹)⁻¹ * g * b := by group
      _ = b⁻¹ * g * b := by rw [e]
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨g, h⟩ ⟨e1, e2⟩
    have := hh g h e2
    subst this
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff]
    intro x hx
    rw [Set.mem_singleton_iff] at hx
    subst hx
    calc a * b⁻¹ * g = (g * a * (b⁻¹ * g * b)⁻¹) * b⁻¹ * g := by rw [e1]
      _ = g * (a * b⁻¹) := by group
  · rintro ⟨g, h⟩ ⟨_, e2⟩ ⟨g', h'⟩ ⟨_, e2'⟩ e
    simp only at e
    subst e
    rw [hh g h e2, hh g h' e2']
  · intro g hg
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff] at hg
    have hc := hg (a * b⁻¹) rfl
    refine ⟨(g, b⁻¹ * g * b), ⟨?_, by group⟩, rfl⟩
    calc g * a * (b⁻¹ * g * b)⁻¹ = (g * (a * b⁻¹)) * g⁻¹ * b := by group
      _ = a := by rw [← hc]; group

/-- Six sign slots on two strips (U with U, V with V, and U with V and V with U on each of the
two splices): 64 sets of signs, of which exactly 4 pass the cocycle test on every triple. -/
example : Fintype.card ((Fin 2 → ℤˣ) × (Fin 2 → ℤˣ) × (Fin 2 → ℤˣ)) = 64 := by decide

example : Fintype.card {d : (Fin 2 → ℤˣ) × (Fin 2 → ℤˣ) × (Fin 2 → ℤˣ) //
    ∀ i j k p : Fin 2,
      (if i = j then d.1 i else if i = 0 then d.2.1 p else d.2.2 p) *
        (if j = k then d.1 j else if j = 0 then d.2.1 p else d.2.2 p) =
      (if i = k then d.1 i else if i = 0 then d.2.1 p else d.2.2 p)} = 4 := by decide

/-- Groupoid cardinality on the belt: 1/2 + 1/2 = 4/4 = 1. -/
example : (1 : ℚ) / 2 + 1 / 2 = 4 / 4 ∧ (4 : ℚ) / 4 = 1 := by norm_num

/-- The table for other groups: rotations of 3 points give 3 classes, and the 6 shuffles of
3 points give 3 classes with 2, 3 and 6 automorphisms, 36/2 + 36/3 + 36/6 = 36. -/
example :
    (letI : DecidableRel (IsConj : Multiplicative (ZMod 3) → Multiplicative (ZMod 3) → Prop) :=
        fun a b => decidable_of_iff (a = b) isConj_iff_eq.symm;
      Fintype.card (ConjClasses (Multiplicative (ZMod 3)))) = 3 := by decide

example : Fintype.card (ConjClasses (Equiv.Perm (Fin 3))) = 3 := by decide

example :
    Fintype.card {g : Equiv.Perm (Fin 3) // g * Equiv.swap 0 1 = Equiv.swap 0 1 * g} = 2 ∧
    Fintype.card {g : Equiv.Perm (Fin 3) //
      g * (Equiv.swap 0 1 * Equiv.swap 1 2) = (Equiv.swap 0 1 * Equiv.swap 1 2) * g} = 3 ∧
    Fintype.card {g : Equiv.Perm (Fin 3) // g * 1 = 1 * g} = 6 := by decide

example : 36 / 2 + 36 / 3 + 36 / 6 = 36 := by norm_num

#print axioms sign_gluings_on_two_arcs_give_two_belts_with_two_automorphisms
#print axioms gluing_classes_are_conjugacy_classes
#print axioms gluing_automorphisms_are_centraliser
