-- Enriched categories: the shortest-route table, a min-plus power of the road table, is the free enriched category over distances on the roads, enriched categories over truth values are exactly preorders, and Yoneda recovers a distance from distance functions.
import Mathlib.Algebra.Tropical.Basic
import Mathlib.Algebra.Tropical.BigOperators
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.ENNReal.Operations
import Mathlib.CategoryTheory.Enriched.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.InfSemilattice

open MinTropical ENNReal CategoryTheory CategoryTheory.SemilatticeInf

/-- One entry of a min-plus product is at most the route through any chosen middle town. -/
lemma mp_untrop_mul_le {n : ℕ} (A B : Matrix (Fin n) (Fin n) (MinTropical ℝ≥0∞)) (a b c : Fin n) :
    untrop ((A * B) a c) ≤ untrop (A a b) + untrop (B b c) := by
  rw [Matrix.mul_apply, Finset.untrop_sum']
  exact (Finset.inf_le (Finset.mem_univ b)).trans (le_of_eq (untrop_mul _ _))

/-- Some middle town attains each entry of a min-plus product. -/
lemma mp_exists_untrop_mul_eq {n : ℕ} (A B : Matrix (Fin n) (Fin n) (MinTropical ℝ≥0∞))
    (a c : Fin n) : ∃ b, untrop ((A * B) a c) = untrop (A a b) + untrop (B b c) := by
  rw [Matrix.mul_apply, Finset.untrop_sum']
  obtain ⟨b, -, hb⟩ := Finset.exists_mem_eq_inf (Finset.univ : Finset (Fin n))
    ⟨a, Finset.mem_univ a⟩ (untrop ∘ fun j => A a j * B j c)
  exact ⟨b, by rw [hb]; exact untrop_mul _ _⟩

/-- The zeroth min-plus power: 0 on the diagonal, ∞ elsewhere. -/
lemma mp_pow_zero {n : ℕ} (A : Matrix (Fin n) (Fin n) (MinTropical ℝ≥0∞)) (a c : Fin n) :
    untrop ((A ^ 0) a c) = if a = c then 0 else ⊤ := by
  rw [pow_zero, Matrix.one_apply]
  split_ifs <;> simp

/-- With zeros on the diagonal, min-plus powers can only go down. -/
lemma mp_pow_antitone {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (hW : ∀ a, W a a = 0)
    {j k : ℕ} (h : j ≤ k) (a c : Fin n) :
    untrop ((W.map trop ^ k) a c) ≤ untrop ((W.map trop ^ j) a c) := by
  induction k, h using Nat.le_induction with
  | base => exact le_rfl
  | succ k _ ih =>
    refine le_trans ?_ ih
    rw [pow_succ']
    have := mp_untrop_mul_le (W.map trop) (W.map trop ^ k) a a c
    rwa [Matrix.map_apply, untrop_trop, hW, zero_add] at this

/-- Cost of a walk that starts at `a` and then visits the towns of `l` in order. -/
def mpCost {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) : Fin n → List (Fin n) → ℝ≥0∞
  | _, [] => 0
  | a, b :: l => W a b + mpCost W b l

/-- Last town of the walk that starts at `a` and then visits the towns of `l`. -/
def mpEnd {n : ℕ} : Fin n → List (Fin n) → Fin n
  | a, [] => a
  | _, b :: l => mpEnd b l

/-- A min-plus power entry is at most the cost of every walk with that many steps. -/
lemma mp_pow_le_cost {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (l : List (Fin n)) (a : Fin n) :
    untrop ((W.map trop ^ l.length) a (mpEnd a l)) ≤ mpCost W a l := by
  induction l generalizing a with
  | nil => simp [mpEnd, mpCost]
  | cons b l ih =>
    rw [List.length_cons, pow_succ']
    refine (mp_untrop_mul_le _ _ a b _).trans ?_
    simp only [mpEnd, mpCost, Matrix.map_apply, untrop_trop]
    gcongr
    exact ih b

/-- A finite min-plus power entry is attained by a walk with that many steps. -/
lemma mp_exists_walk {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (m : ℕ) (a c : Fin n)
    (h : untrop ((W.map trop ^ m) a c) < ⊤) :
    ∃ l : List (Fin n), l.length = m ∧ mpEnd a l = c ∧
      mpCost W a l ≤ untrop ((W.map trop ^ m) a c) := by
  induction m generalizing a with
  | zero =>
    rw [mp_pow_zero] at h ⊢
    split_ifs at h ⊢ with hac
    · exact ⟨[], rfl, hac, by simp [mpCost]⟩
    · exact absurd h (lt_irrefl _)
  | succ m ih =>
    rw [pow_succ'] at h ⊢
    obtain ⟨b, hb⟩ := mp_exists_untrop_mul_eq (W.map trop) (W.map trop ^ m) a c
    rw [hb] at h ⊢
    obtain ⟨l, hl, he, hc⟩ := ih b (ENNReal.add_lt_top.1 h).2
    refine ⟨b :: l, by simp [hl], he, ?_⟩
    simp only [mpCost, Matrix.map_apply, untrop_trop]
    gcongr

/-- A walk through a town `a` can restart from `a`: a shorter walk with the same end, no dearer. -/
lemma mp_suffix {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (l : List (Fin n)) (x a : Fin n)
    (h : a ∈ l) : ∃ l₂ : List (Fin n), l₂.length < l.length ∧ mpEnd a l₂ = mpEnd x l ∧
      mpCost W a l₂ ≤ mpCost W x l := by
  induction l generalizing x with
  | nil => simp at h
  | cons b t ih =>
    rcases List.mem_cons.1 h with rfl | ht
    · exact ⟨t, by simp, rfl, by simp only [mpCost]; exact le_add_self⟩
    · obtain ⟨l₂, h1, h2, h3⟩ := ih b ht
      exact ⟨l₂, by simp; omega, h2, h3.trans (by simp only [mpCost]; exact le_add_self)⟩

/-- A walk that repeats a town can be shortened without raising its cost. -/
lemma mp_shortcut {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (l : List (Fin n)) (a : Fin n)
    (h : ¬ (a :: l).Nodup) : ∃ l' : List (Fin n), l'.length < l.length ∧
      mpEnd a l' = mpEnd a l ∧ mpCost W a l' ≤ mpCost W a l := by
  induction l generalizing a with
  | nil => simp at h
  | cons b t ih =>
    rw [List.nodup_cons] at h
    by_cases ha : a ∈ b :: t
    · exact mp_suffix W (b :: t) a a ha
    · have hbt : ¬ (b :: t).Nodup := fun hn => h ⟨ha, hn⟩
      obtain ⟨t', h1, h2, h3⟩ := ih b hbt
      refine ⟨b :: t', by simp [h1], h2, ?_⟩
      simp only [mpCost]
      gcongr

/-- With `n` towns, the `n`-th min-plus power equals the `(n - 1)`-th. -/
lemma mp_pow_stable {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (hW : ∀ a, W a a = 0) :
    W.map trop ^ n = W.map trop ^ (n - 1) := by
  ext a c
  apply untrop_injective
  refine le_antisymm (mp_pow_antitone W hW (Nat.sub_le n 1) a c) ?_
  by_cases htop : untrop ((W.map trop ^ n) a c) < ⊤
  · obtain ⟨l, hl, he, hc⟩ := mp_exists_walk W n a c htop
    have hnd : ¬ (a :: l).Nodup := by
      intro hn
      have := hn.length_le_card
      simp [hl] at this
    obtain ⟨l', h1, h2, h3⟩ := mp_shortcut W l a hnd
    have key := mp_pow_le_cost W l' a
    rw [h2, he] at key
    calc untrop ((W.map trop ^ (n - 1)) a c)
        ≤ untrop ((W.map trop ^ l'.length) a c) := mp_pow_antitone W hW (by omega) a c
      _ ≤ mpCost W a l' := key
      _ ≤ mpCost W a l := h3
      _ ≤ _ := hc
  · rw [not_lt, top_le_iff] at htop
    rw [htop]
    exact le_top

/-- The free enriched category on a road map is its shortest-route table, found by min-plus
matrix powers. Take `n` towns and a road table `W` with distances in `[0, ∞]` (`∞` where there is
no road) and zeros on the diagonal ("stay put, cost 0"); symmetry is not assumed. Let `D` be the
`(n - 1)`-th min-plus power of `W` (Mathlib's matrix power over the min-tropical numbers, where
adding is `min` and multiplying is `+`). Then `D` is a category enriched over `[0, ∞]` with `+`
(zero diagonal and the triangle inequality `D a c ≤ D a b + D b c`), it is compatible with the
roads (`D ≤ W`), every compatible table `E` lies below it, and every later power equals it. -/
theorem shortest_route_table_is_free_enriched_category {n : ℕ}
    (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (hW : ∀ a, W a a = 0) :
    let D : Fin n → Fin n → ℝ≥0∞ := fun a c => untrop ((W.map trop ^ (n - 1)) a c)
    (∀ a, D a a = 0) ∧
    (∀ a b c, D a c ≤ D a b + D b c) ∧
    (∀ a b, D a b ≤ W a b) ∧
    (∀ E : Fin n → Fin n → ℝ≥0∞, (∀ a, E a a = 0) → (∀ a b c, E a c ≤ E a b + E b c) →
      (∀ a b, E a b ≤ W a b) → ∀ a b, E a b ≤ D a b) ∧
    (∀ k, n - 1 ≤ k → W.map trop ^ k = W.map trop ^ (n - 1)) := by
  intro D
  have stab : ∀ k, n - 1 ≤ k → W.map trop ^ k = W.map trop ^ (n - 1) := by
    intro k hk
    rcases Nat.eq_zero_or_pos n with hn | hn
    · subst hn
      ext a
      exact a.elim0
    · induction k, hk using Nat.le_induction with
      | base => rfl
      | succ k hk ih =>
        rw [pow_succ, ih, ← pow_succ, Nat.sub_add_cancel hn, mp_pow_stable W hW]
  have hdiag : ∀ a, D a a = 0 := by
    intro a
    refine le_antisymm ?_ bot_le
    have := mp_pow_antitone W hW (Nat.zero_le (n - 1)) a a
    rw [mp_pow_zero] at this
    simpa using this
  refine ⟨hdiag, ?_, ?_, ?_, stab⟩
  · intro a b c
    have h := mp_untrop_mul_le (W.map trop ^ (n - 1)) (W.map trop ^ (n - 1)) a b c
    rwa [← pow_add, stab _ (Nat.le_add_right _ _)] at h
  · intro a b
    by_cases hab : a = b
    · subst hab
      rw [hdiag, hW]
    · have h1 : 1 ≤ n - 1 := by
        have := a.2
        have := b.2
        have := Fin.val_ne_of_ne hab
        omega
      have := mp_pow_antitone W hW h1 a b
      rwa [pow_one, Matrix.map_apply, untrop_trop] at this
  · intro E hE0 hEt hEW
    suffices h : ∀ k a b, E a b ≤ untrop ((W.map trop ^ k) a b) from fun a b => h _ a b
    intro k
    induction k with
    | zero =>
      intro a b
      rw [mp_pow_zero]
      split_ifs with h
      · subst h
        rw [hE0]
      · exact le_top
    | succ k ih =>
      intro a c
      rw [pow_succ]
      obtain ⟨b, hb⟩ := mp_exists_untrop_mul_eq (W.map trop ^ k) (W.map trop) a c
      rw [hb, Matrix.map_apply, untrop_trop]
      exact (hEt a b c).trans (add_le_add (ih a b) (hEW b c))

/-- Over the truth values (`Prop`, with one arrow false → true, "and" as the tensor and true
as the unit), an enriched category whose hom-objects are the relation `r` exists exactly when
`r` is reflexive and transitive, that is, when `r` is a preorder. -/
theorem enriched_over_truth_values_iff_preorder {C : Type*} (r : C → C → Prop) :
    (∃ inst : EnrichedCategory Prop C, ∀ a b, @EnrichedCategory.Hom Prop _ _ C inst a b = r a b) ↔
      (∀ a, r a a) ∧ (∀ a b c, r a b → r b c → r a c) := by
  constructor
  · rintro ⟨inst, hinst⟩
    refine ⟨fun a => ?_, fun a b c hab hbc => ?_⟩
    · have h := leOfHom (eId Prop a)
      rw [hinst] at h
      exact h trivial
    · have h := leOfHom (eComp Prop a b c)
      rw [hinst, hinst, hinst] at h
      exact h ⟨hab, hbc⟩
  · rintro ⟨hrefl, htrans⟩
    exact ⟨{ Hom := r
             id := fun X => homOfLE (fun _ => hrefl X)
             comp := fun X Y Z => homOfLE (fun h => htrans X Y Z h.1 h.2)
             id_comp := fun _ _ => Subsingleton.elim _ _
             comp_id := fun _ _ => Subsingleton.elim _ _
             assoc := fun _ _ _ _ => Subsingleton.elim _ _ }, fun _ _ => rfl⟩

/-- Yoneda for Lawvere metric spaces: if `d` has zeros on the diagonal and obeys the triangle
inequality (no symmetry assumed, `∞` allowed), then the distance from `b` to `a` is the most by
which `b` is farther than `a` from some point `x`, with subtraction cut at 0. -/
theorem lawvere_metric_yoneda {X : Type*} (d : X → X → ℝ≥0∞) (h0 : ∀ a, d a a = 0)
    (htri : ∀ a b c, d a c ≤ d a b + d b c) (a b : X) :
    d b a = ⨆ x, (d b x - d a x) := by
  apply le_antisymm
  · refine le_trans ?_ (le_iSup (fun x => d b x - d a x) a)
    rw [h0, tsub_zero]
  · refine iSup_le fun x => ?_
    rw [tsub_le_iff_right]
    exact htri b a x

/-- The three towns A, B, C: roads A-B 5 km, B-C 3 km, A-C 10 km. -/
example : ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2 =
    (!![0, 5, 8; 5, 0, 3; 8, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop := by
  ext i j
  apply untrop_injective
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_succ, untrop_add] <;> norm_num

-- A further power changes nothing: the min-plus cube equals the square.
example : ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 3 =
    ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2 := by
  ext i j
  apply untrop_injective
  fin_cases i <;> fin_cases j <;> simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_succ, untrop_add] <;> norm_num

-- The road table breaks the triangle inequality: 10 > 5 + 3.
example : (5 : ℝ≥0∞) + 3 < 10 := by
  norm_num

-- Mistake: the ordinary matrix product gives 15 for (A, C).
example : ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] * !![0, 5, 10; 5, 0, 3; 10, 3, 0] :
    Matrix (Fin 3) (Fin 3) ℕ)) 0 2 = 15 := by
  decide

-- Mistake: with ∞ on the diagonal, the min-plus square gives (A, B) = 13 and (A, A) = 10.
example : (((!![⊤, 5, 10; 5, ⊤, 3; 10, 3, ⊤] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2) 0 1 =
      trop 13 ∧
    (((!![⊤, 5, 10; 5, ⊤, 3; 10, 3, ⊤] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2) 0 0 =
      trop 10 := by
  constructor <;> apply untrop_injective <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_succ, untrop_add] <;> norm_num

-- Mistake: a B-C road of -3 km; (A, C) at powers 2, 3, 4, 5 is 2, 2, -4, -4, never settling.
example : (List.range 4).map (fun k =>
      ((((!![0, 5, 10; 5, 0, -3; 10, -3, 0] : Matrix (Fin 3) (Fin 3) (WithTop ℤ)).map trop) ^
        (k + 2)) 0 2)) = [trop 2, trop 2, trop (-4), trop (-4)] := by
  decide

#print axioms mp_untrop_mul_le
#print axioms mp_exists_untrop_mul_eq
#print axioms mp_pow_zero
#print axioms mp_pow_antitone
#print axioms mp_pow_le_cost
#print axioms mp_exists_walk
#print axioms mp_suffix
#print axioms mp_shortcut
#print axioms mp_pow_stable
#print axioms shortest_route_table_is_free_enriched_category
#print axioms enriched_over_truth_values_iff_preorder
#print axioms lawvere_metric_yoneda
