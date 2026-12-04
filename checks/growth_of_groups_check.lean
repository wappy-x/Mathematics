-- Growth of groups: changing a finite symmetric generating set only stretches the ball radius by a fixed factor, so the growth type belongs to the group; the grid ℤ² with its four unit steps has 2n² + 2n + 1 elements within n steps and the free group on two letters has 2 · 3ⁿ - 1.
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Tactic.NormNum
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped Pointwise

/-- The ball `B_S(n)`: every element that is a product of at most `n` members of `S`
(the empty product being the identity), i.e. `({1} ∪ S)ⁿ`. Its size is `β_S(n)`. -/
def wordBall {G : Type*} [Group G] [DecidableEq G] (S : Finset G) (n : ℕ) : Finset G :=
  (insert 1 S) ^ n

theorem wordBall_inv_mem {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hSinv : S⁻¹ = S) (k : ℕ) {x : G} (hx : x ∈ (insert 1 S) ^ k) :
    x⁻¹ ∈ (insert 1 S) ^ k := by
  have hA : (insert (1 : G) S)⁻¹ = insert 1 S := by
    rw [Finset.inv_insert, inv_one, hSinv]
  have : x⁻¹ ∈ ((insert (1 : G) S) ^ k)⁻¹ := Finset.inv_mem_inv hx
  rwa [← inv_pow, hA] at this

theorem exists_pow_of_mem_closure {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hSinv : S⁻¹ = S) {x : G} (hx : x ∈ Subgroup.closure (S : Set G)) :
    ∃ k : ℕ, x ∈ (insert 1 S) ^ k := by
  induction hx using Subgroup.closure_induction with
  | mem y hy => exact ⟨1, by simpa using Finset.mem_insert_of_mem hy⟩
  | one => exact ⟨0, by simp⟩
  | mul y z _ _ hy hz =>
    obtain ⟨a, ha⟩ := hy
    obtain ⟨b, hb⟩ := hz
    exact ⟨a + b, by rw [pow_add]; exact Finset.mul_mem_mul ha hb⟩
  | inv y _ hy =>
    obtain ⟨a, ha⟩ := hy
    exact ⟨a, wordBall_inv_mem S hSinv a ha⟩

theorem exists_subset_pow {G : Type*} [Group G] [DecidableEq G] (S T : Finset G)
    (hSinv : S⁻¹ = S) (hS : Subgroup.closure (S : Set G) = ⊤) :
    ∃ C : ℕ, insert 1 T ⊆ (insert 1 S) ^ C := by
  classical
  choose f hf using fun x : G => exists_pow_of_mem_closure S hSinv (x := x) (by rw [hS]; trivial)
  refine ⟨T.sup f, ?_⟩
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact Finset.one_mem_pow (Finset.mem_insert_self 1 S)
  · exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 S) (Finset.le_sup hx) (hf x)

/-- **The growth type does not depend on the generators.** Let `S` and `T` be two finite
generating sets of a group `G`, each containing the inverses of its members. Then some fixed
whole number `C` gives `β_T(n) ≤ β_S(Cn)` and `β_S(n) ≤ β_T(Cn)` for every `n`: changing the
generators only stretches the radius, so the two growth functions have the same type. -/
theorem growth_type_independent_of_generators {G : Type*} [Group G] [DecidableEq G]
    (S T : Finset G) (hSinv : S⁻¹ = S) (hTinv : T⁻¹ = T)
    (hS : Subgroup.closure (S : Set G) = ⊤) (hT : Subgroup.closure (T : Set G) = ⊤) :
    ∃ C : ℕ, ∀ n : ℕ,
      (wordBall T n).card ≤ (wordBall S (C * n)).card ∧
      (wordBall S n).card ≤ (wordBall T (C * n)).card := by
  obtain ⟨C₁, h₁⟩ := exists_subset_pow S T hSinv hS
  obtain ⟨C₂, h₂⟩ := exists_subset_pow T S hTinv hT
  refine ⟨max C₁ C₂, fun n => ⟨Finset.card_le_card ?_, Finset.card_le_card ?_⟩⟩
  · unfold wordBall
    rw [pow_mul]
    refine (Finset.pow_subset_pow_left h₁).trans (Finset.pow_subset_pow_left ?_)
    exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 S) (le_max_left _ _)
  · unfold wordBall
    rw [pow_mul]
    refine (Finset.pow_subset_pow_left h₂).trans (Finset.pow_subset_pow_left ?_)
    exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 T) (le_max_right _ _)

/-- The four unit steps `(±1, 0)`, `(0, ±1)` of the grid `ℤ²`. -/
def gridSteps : Finset (ℤ × ℤ) := {(1, 0), (-1, 0), (0, 1), (0, -1)}

theorem grid_mem_nsmul_iff (n : ℕ) (z : ℤ × ℤ) :
    z ∈ n • insert (0 : ℤ × ℤ) gridSteps ↔
      -(n : ℤ) ≤ z.1 + z.2 ∧ z.1 + z.2 ≤ n ∧ -(n : ℤ) ≤ z.1 - z.2 ∧ z.1 - z.2 ≤ n := by
  induction n generalizing z with
  | zero =>
    obtain ⟨a, b⟩ := z
    simp only [zero_nsmul, Finset.mem_zero, Prod.ext_iff, Prod.fst_zero, Prod.snd_zero,
      Nat.cast_zero]
    omega
  | succ n ih =>
    obtain ⟨a, b⟩ := z
    rw [succ_nsmul, Finset.mem_add]
    constructor
    · rintro ⟨⟨x1, x2⟩, hx, ⟨y1, y2⟩, hy, hxy⟩
      rw [ih] at hx
      simp only [Prod.mk_add_mk, Prod.ext_iff] at hxy
      simp only [gridSteps, Finset.mem_insert, Finset.mem_singleton, Prod.ext_iff,
        Prod.fst_zero, Prod.snd_zero] at hy
      simp only [Nat.cast_succ]
      omega
    · intro h
      simp only [Nat.cast_succ] at h
      by_cases h0 : -(n : ℤ) ≤ a + b ∧ a + b ≤ n ∧ -(n : ℤ) ≤ a - b ∧ a - b ≤ n
      · exact ⟨(a, b), (ih _).2 h0, 0, by simp, by simp⟩
      by_cases h1 : a + b = n + 1
      · by_cases h2 : 0 < a
        · refine ⟨(a - 1, b), (ih _).2 (by simp only; omega), (1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b - 1), (ih _).2 (by simp only; omega), (0, 1), by simp [gridSteps], by simp⟩
      by_cases h3 : a + b = -(n + 1)
      · by_cases h2 : a < 0
        · refine ⟨(a + 1, b), (ih _).2 (by simp only; omega), (-1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b + 1), (ih _).2 (by simp only; omega), (0, -1), by simp [gridSteps], by simp⟩
      by_cases h4 : a - b = n + 1
      · by_cases h2 : 0 < a
        · refine ⟨(a - 1, b), (ih _).2 (by simp only; omega), (1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b + 1), (ih _).2 (by simp only; omega), (0, -1), by simp [gridSteps], by simp⟩
      · by_cases h2 : a < 0
        · refine ⟨(a + 1, b), (ih _).2 (by simp only; omega), (-1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b - 1), (ih _).2 (by simp only; omega), (0, 1), by simp [gridSteps], by simp⟩

/-- Rotated coordinates for the grid count. -/
def gridRot (m : ℤ) (p : ℤ × ℤ) : ℤ × ℤ := (p.1 + p.2 - m, p.1 - p.2)

theorem gridRot_injective (m : ℤ) : Function.Injective (gridRot m) := by
  rintro ⟨u, v⟩ ⟨u', v'⟩ h
  simp only [gridRot, Prod.ext_iff] at h ⊢
  omega

theorem grid_nsmul_eq (n : ℕ) :
    n • insert (0 : ℤ × ℤ) gridSteps =
      (Finset.Icc (0 : ℤ) n ×ˢ Finset.Icc (0 : ℤ) n).image (gridRot n) ∪
      (Finset.Icc (0 : ℤ) (n - 1) ×ˢ Finset.Icc (0 : ℤ) (n - 1)).image (gridRot (n - 1)) := by
  ext ⟨a, b⟩
  rw [grid_mem_nsmul_iff, Finset.mem_union, Finset.mem_image, Finset.mem_image]
  simp only [Finset.mem_product, Finset.mem_Icc, gridRot, Prod.exists, Prod.ext_iff]
  constructor
  · intro h
    by_cases hp : (a + b + n) % 2 = 0
    · left
      exact ⟨(a + b + n) / 2, (a - b + n) / 2, by omega, by omega⟩
    · right
      exact ⟨(a + b + n - 1) / 2, (a - b + n - 1) / 2, by omega, by omega⟩
  · rintro (⟨u, v, h1, h2, h3⟩ | ⟨u, v, h1, h2, h3⟩) <;> omega

/-- **The grid grows like `n²`.** In `ℤ²` with the four unit steps, the ball of radius `n`
(every sum of at most `n` unit steps) has exactly `2n² + 2n + 1` elements. -/
theorem grid_ball_card (n : ℕ) :
    (n • insert (0 : ℤ × ℤ) gridSteps).card = 2 * n ^ 2 + 2 * n + 1 := by
  rw [grid_nsmul_eq, Finset.card_union_of_disjoint, Finset.card_image_of_injective _
    (gridRot_injective _), Finset.card_image_of_injective _ (gridRot_injective _),
    Finset.card_product, Finset.card_product, Int.card_Icc, Int.card_Icc]
  · have h1 : ((n : ℤ) + 1 - 0).toNat = n + 1 := by omega
    have h2 : ((n : ℤ) - 1 + 1 - 0).toNat = n := by omega
    rw [h1, h2]
    ring
  · rw [Finset.disjoint_left]
    rintro ⟨a, b⟩ h h'
    simp only [Finset.mem_image, Finset.mem_product, Finset.mem_Icc, gridRot, Prod.exists,
      Prod.ext_iff] at h h'
    omega

/-- The generators `a`, `a⁻¹`, `b`, `b⁻¹` of the free group `F₂` on two letters `a`, `b`. -/
def freeSteps : Finset (FreeGroup (Fin 2)) :=
  {FreeGroup.of 0, (FreeGroup.of 0)⁻¹, FreeGroup.of 1, (FreeGroup.of 1)⁻¹}

/-- A letter `x` may be put in front of the word `w` without cancelling its first letter. -/
def freeAllowed (x : Fin 2 × Bool) : List (Fin 2 × Bool) → Bool
  | [] => true
  | y :: _ => decide (x.1 = y.1 → x.2 = y.2)

theorem isReduced_cons_iff (x : Fin 2 × Bool) (w : List (Fin 2 × Bool)) :
    FreeGroup.IsReduced (x :: w) ↔ freeAllowed x w = true ∧ FreeGroup.IsReduced w := by
  cases w with
  | nil => simp [freeAllowed]
  | cons y t =>
    simp only [freeAllowed, FreeGroup.isReduced_cons_cons, decide_eq_true_eq]

/-- The reduced words of length exactly `k`, built by adding one allowed letter at a time. -/
def freeWords : ℕ → Finset (List (Fin 2 × Bool))
  | 0 => {[]}
  | k + 1 => (freeWords k).biUnion
      (fun w => (Finset.univ.filter (fun x => freeAllowed x w = true)).image (· :: w))

theorem mem_freeWords (k : ℕ) (w : List (Fin 2 × Bool)) :
    w ∈ freeWords k ↔ FreeGroup.IsReduced w ∧ w.length = k := by
  induction k generalizing w with
  | zero =>
    simp only [freeWords, Finset.mem_singleton, List.length_eq_zero_iff]
    constructor
    · rintro rfl; exact ⟨FreeGroup.IsReduced.nil, rfl⟩
    · exact fun h => h.2
  | succ k ih =>
    simp only [freeWords, Finset.mem_biUnion, Finset.mem_image, Finset.mem_filter,
      Finset.mem_univ, true_and]
    cases w with
    | nil => simp
    | cons x v =>
      rw [isReduced_cons_iff]
      simp only [List.cons.injEq, List.length_cons, Nat.add_right_cancel_iff]
      constructor
      · rintro ⟨u, hu, y, hy, rfl, rfl⟩
        exact ⟨⟨hy, ((ih _).1 hu).1⟩, ((ih _).1 hu).2⟩
      · rintro ⟨⟨hx, hv⟩, hl⟩
        exact ⟨v, (ih _).2 ⟨hv, hl⟩, x, hx, rfl, rfl⟩

theorem card_allowed_cons (y : Fin 2 × Bool) (t : List (Fin 2 × Bool)) :
    (Finset.univ.filter (fun x => freeAllowed x (y :: t) = true)).card = 3 := by
  have key : ∀ y : Fin 2 × Bool,
      (Finset.univ.filter (fun x : Fin 2 × Bool => freeAllowed x [y] = true)).card = 3 := by
    decide
  exact key y

theorem card_freeWords_succ (k : ℕ) : (freeWords (k + 1)).card = 4 * 3 ^ k := by
  have hcard : ∀ k, (freeWords (k + 1)).card = ∑ w ∈ freeWords k,
      (Finset.univ.filter (fun x => freeAllowed x w = true)).card := by
    intro k
    rw [freeWords, Finset.card_biUnion]
    · refine Finset.sum_congr rfl fun w _ => ?_
      exact Finset.card_image_of_injective _ (fun a b h => (List.cons.inj h).1)
    · intro u _ v _ huv
      refine Finset.disjoint_left.2 ?_
      intro z hz hz'
      simp only [Finset.mem_image] at hz hz'
      obtain ⟨a, _, rfl⟩ := hz
      obtain ⟨b, _, h⟩ := hz'
      exact huv (List.cons.inj h).2.symm
  induction k with
  | zero => rw [hcard]; simp [freeWords, freeAllowed]
  | succ k ih =>
    rw [hcard, pow_succ]
    have : ∀ w ∈ freeWords (k + 1),
        (Finset.univ.filter (fun x => freeAllowed x w = true)).card = 3 := by
      intro w hw
      rw [mem_freeWords] at hw
      cases w with
      | nil => simp at hw
      | cons y t => exact card_allowed_cons y t
    rw [Finset.sum_congr rfl this, Finset.sum_const, ih, smul_eq_mul]
    ring

theorem mk_mem_freeSteps (a : Fin 2 × Bool) : FreeGroup.mk [a] ∈ insert 1 freeSteps := by
  revert a
  decide

theorem mk_mem_pow (L : List (Fin 2 × Bool)) :
    FreeGroup.mk L ∈ (insert 1 freeSteps) ^ L.length := by
  induction L with
  | nil => show (1 : FreeGroup (Fin 2)) ∈ _; simp
  | cons a L ih =>
    rw [List.length_cons, pow_succ']
    have : FreeGroup.mk (a :: L) = FreeGroup.mk [a] * FreeGroup.mk L := by
      rw [FreeGroup.mul_mk]; rfl
    rw [this]
    exact Finset.mul_mem_mul (mk_mem_freeSteps a) ih

theorem mem_freeBall_iff (n : ℕ) (x : FreeGroup (Fin 2)) :
    x ∈ (insert 1 freeSteps) ^ n ↔ x.norm ≤ n := by
  constructor
  · intro hx
    induction n generalizing x with
    | zero => simp at hx; simp [hx, FreeGroup.norm_one]
    | succ n ih =>
      rw [pow_succ, Finset.mem_mul] at hx
      obtain ⟨y, hy, a, ha, rfl⟩ := hx
      have ha' : a.norm ≤ 1 := by
        simp only [freeSteps, Finset.mem_insert, Finset.mem_singleton] at ha
        rcases ha with rfl | rfl | rfl | rfl | rfl <;>
          simp [FreeGroup.norm_one, FreeGroup.norm_of, FreeGroup.norm_inv_eq]
      exact (FreeGroup.norm_mul_le y a).trans (by have := ih y hy; omega)
  · intro hx
    have h := mk_mem_pow x.toWord
    rw [FreeGroup.mk_toWord] at h
    exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 freeSteps) hx h

/-- **The free group grows like `3ⁿ`.** In the free group on two letters `a`, `b`, with
generators `a`, `b` and their inverses, the ball of radius `n` has exactly `2 · 3ⁿ - 1`
elements. -/
theorem free_group_ball_card (n : ℕ) :
    (wordBall freeSteps n).card = 2 * 3 ^ n - 1 := by
  have himage : (wordBall freeSteps n).image FreeGroup.toWord =
      (Finset.range (n + 1)).biUnion freeWords := by
    ext w
    simp only [wordBall, Finset.mem_image, mem_freeBall_iff, Finset.mem_biUnion,
      Finset.mem_range, mem_freeWords]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.toWord.length, by unfold FreeGroup.norm at hx; omega,
        FreeGroup.isReduced_toWord, rfl⟩
    · rintro ⟨k, hk, hw, rfl⟩
      refine ⟨FreeGroup.mk w, ?_, ?_⟩
      · exact (FreeGroup.norm_mk_le).trans (by omega)
      · rw [FreeGroup.toWord_mk, hw.reduce_eq]
  rw [← Finset.card_image_of_injective _ FreeGroup.toWord_injective, himage,
    Finset.card_biUnion]
  · clear himage
    induction n with
    | zero => simp [freeWords]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih, card_freeWords_succ, pow_succ]
      have : 1 ≤ 3 ^ n := Nat.one_le_pow _ _ (by norm_num)
      omega
  · intro i _ j _ hij
    refine Finset.disjoint_left.2 ?_
    intro w hi hj
    exact hij (((mem_freeWords i w).1 hi).2.symm.trans ((mem_freeWords j w).1 hj).2)

-- The grid: 61 crossroads within 5 blocks and 221 within 10, counted from the ball itself.
example : (5 • insert (0 : ℤ × ℤ) gridSteps).card = 61 := by decide +kernel
example : (10 • insert (0 : ℤ × ℤ) gridSteps).card = 221 := by decide +kernel
example : 2 * 10 ^ 2 + 2 * 10 + 1 = 221 := by norm_num
-- The free group: 485 elements within 5 steps, counted from the ball itself; 118,097 within 10.
example : (wordBall freeSteps 5).card = 485 := by decide +kernel
example : 2 * 3 ^ 10 - 1 = 118097 := by norm_num
-- Second generators for the grid at radius 6: 85 ≤ 3 · 36 + 18 + 1 = 127 ≤ 313.
example : 85 ≤ 3 * 6 ^ 2 + 3 * 6 + 1 ∧ 3 * 6 ^ 2 + 3 * 6 + 1 = 127 ∧ 127 ≤ 313 := by norm_num
-- The free group with ab added, radius 8: 2¹⁷ - 1.
example : 2 ^ 17 - 1 = 131071 := by norm_num
-- Heisenberg boxes: upper box at radius 12, its largest corner, lower box at m = 3, sandwich.
example : (2 * 12 + 1) ^ 2 * (2 * 12 ^ 2 + 1) = 180625 ∧ 12 ^ 2 / 4 = 36 := by norm_num
example : (2 * 3 + 1) ^ 2 * (2 * 3 ^ 2 + 1) = 931 ∧ 931 ≤ 8871 ∧ 8871 ≤ 180625 := by norm_num
-- Bass–Guivarc'h for the Heisenberg group: 1 × 2 + 2 × 1 = 4.
example : 1 * 2 + 2 * 1 = 4 := by norm_num
-- Words, not elements: (4¹¹ - 1) / 3 words of length at most 10 in the grid.
example : (4 ^ 11 - 1) / 3 = 1398101 := by norm_num
-- SL(2, ℤ) spheres follow the Fibonacci rule: 52 + 84 = 136, ..., 1508 + 2440 = 3948.
example : 52 + 84 = 136 ∧ 84 + 136 = 220 ∧ 932 + 1508 = 2440 ∧ 1508 + 2440 = 3948 := by norm_num

#print axioms wordBall_inv_mem
#print axioms exists_pow_of_mem_closure
#print axioms exists_subset_pow
#print axioms grid_mem_nsmul_iff
#print axioms gridRot_injective
#print axioms grid_nsmul_eq
#print axioms isReduced_cons_iff
#print axioms mem_freeWords
#print axioms card_allowed_cons
#print axioms card_freeWords_succ
#print axioms mk_mem_freeSteps
#print axioms mk_mem_pow
#print axioms mem_freeBall_iff
#print axioms growth_type_independent_of_generators
#print axioms grid_ball_card
#print axioms free_group_ball_card
