-- Gabriel's theorem: for every orientation of the path A_n the Tits form is positive definite, its positive roots are the n(n+1)/2 interval vectors, and reflections keep the form.
import Mathlib.LinearAlgebra.Matrix.Cartan.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Card

open Matrix

/-- A quiver on the dots `0, …, n-1`, given by its arrows `(tail, head)`: `ofEdges n l i j` is the
number of arrows from `i` to `j`, so a double arrow is listed twice. -/
def ofEdges (n : ℕ) (l : List (ℕ × ℕ)) : Fin n → Fin n → ℕ :=
  fun i j => l.count (i.val, j.val)

/-- The path quiver `1 → 2 → ⋯ → n` (type `A_n`), as arrow counts: one arrow from `i` to `i + 1`. -/
def pathQuiver (n : ℕ) : Fin n → Fin n → ℕ :=
  fun i j => if i.val + 1 = j.val then 1 else 0

/-- The Tits form of a quiver `Q` (with `Q i j` arrows from `i` to `j`):
`q(d) = ∑ dᵢ² - ∑_{arrows i → j} dᵢ dⱼ`. -/
def titsForm {n : ℕ} (Q : Fin n → Fin n → ℕ) (d : Fin n → ℤ) : ℤ :=
  ∑ i, d i ^ 2 - ∑ i, ∑ j, (Q i j : ℤ) * d i * d j

/-- The reflection `sᵢ` at dot `i`: the `i`th entry becomes the sum of its neighbours' entries
(counted with the number of arrows, either way) minus itself; the other entries stay. -/
def reflect {n : ℕ} (Q : Fin n → Fin n → ℕ) (i : Fin n) (d : Fin n → ℤ) : Fin n → ℤ :=
  Function.update d i ((∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d j) - d i)


/-- Extension by zero of `d` to all natural numbers. -/
def extN {n : ℕ} (d : Fin n → ℤ) (k : ℕ) : ℤ := if h : k < n then d ⟨k, h⟩ else 0

/-- Shift a sequence one step right, putting `0` in front. -/
def shiftN (e : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | k + 1 => e k

lemma extN_val {n : ℕ} (d : Fin n → ℤ) (i : Fin n) : extN d i.val = d i := by
  simp [extN, i.isLt]

lemma extN_ge {n : ℕ} (d : Fin n → ℤ) (k : ℕ) (h : n ≤ k) : extN d k = 0 := by
  simp [extN]; omega

lemma sym_sum {n : ℕ} (Q : Fin n → Fin n → ℕ) (d : Fin n → ℤ) :
    2 * ∑ i, ∑ j, (Q i j : ℤ) * d i * d j = ∑ i, ∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d i * d j := by
  rw [two_mul]
  nth_rewrite 2 [Finset.sum_comm]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  push_cast; ring

lemma path_sum {n : ℕ} (d : Fin n → ℤ) :
    ∑ i : Fin n, ∑ j : Fin n, (if i.val + 1 = j.val then d i * d j else 0) =
      ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
  rw [← Fin.sum_univ_eq_sum_range (fun k => extN d k * extN d (k + 1)) n]
  refine Finset.sum_congr rfl fun i _ => ?_
  have : ∀ j : Fin n, (if i.val + 1 = j.val then d i * d j else 0) =
      (fun k : ℕ => if i.val + 1 = k then extN d i.val * extN d k else 0) j.val := by
    intro j; simp [extN_val]
  simp_rw [this]
  rw [Fin.sum_univ_eq_sum_range (fun k : ℕ => if i.val + 1 = k then extN d i.val * extN d k else 0) n,
    Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [extN_ge d (i.val + 1) (by simp at h; omega)]; simp

lemma adj_sum {n : ℕ} (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0)
    (d : Fin n → ℤ) :
    ∑ i, ∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d i * d j =
      2 * ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
  have h : ∀ i j : Fin n, ((Q i j + Q j i : ℕ) : ℤ) * d i * d j =
      (if i.val + 1 = j.val then d i * d j else 0) + (if j.val + 1 = i.val then d j * d i else 0) := by
    intro i j
    rw [hQ i j]
    split_ifs <;> first | omega | push_cast; ring
  simp_rw [h, Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun i j => if j.val + 1 = i.val then d j * d i else 0), path_sum]
  ring

lemma two_tits {n : ℕ} (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0)
    (d : Fin n → ℤ) :
    2 * titsForm Q d = ∑ k ∈ Finset.range (n + 1),
      (shiftN (extN d) k - shiftN (extN d) (k + 1)) ^ 2 := by
  have h1 : 2 * titsForm Q d = 2 * ∑ k ∈ Finset.range n, extN d k ^ 2
      - 2 * ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
    rw [titsForm, mul_sub, sym_sum, adj_sum Q hQ,
      ← Fin.sum_univ_eq_sum_range (fun k => extN d k ^ 2) n]
    simp [extN_val]
  have h2 : ∑ k ∈ Finset.range n, extN d (k + 1) ^ 2 + extN d 0 ^ 2 =
      ∑ k ∈ Finset.range n, extN d k ^ 2 + extN d n ^ 2 := by
    rw [← Finset.sum_range_succ' (fun k => extN d k ^ 2), Finset.sum_range_succ]
  rw [extN_ge d n le_rfl] at h2
  rw [h1, Finset.sum_range_succ']
  simp only [shiftN]
  simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  have h3 : ∑ k ∈ Finset.range n, 2 * extN d k * extN d (k + 1) =
      2 * ∑ k ∈ Finset.range n, extN d k * extN d (k + 1) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
  rw [h3]
  linarith


lemma const_of_sum_sq_zero (N : ℕ) (z : ℕ → ℤ)
    (h : ∑ k ∈ Finset.range N, (z k - z (k + 1)) ^ 2 = 0) : ∀ k ≤ N, z k = z 0 := by
  have h' := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => sq_nonneg (z k - z (k + 1)))).1 h
  intro k hk
  induction k with
  | zero => rfl
  | succ k ih =>
    have := h' k (Finset.mem_range.2 (by omega))
    have : z k = z (k + 1) := by nlinarith [sq_eq_zero_iff.1 this]
    rw [← this, ih (by omega)]

lemma step_lemma (N : ℕ) : ∀ y : ℕ → ℤ, y 0 = 1 → y N = 0 →
    ∑ k ∈ Finset.range N, (y k - y (k + 1)) ^ 2 = 1 →
    ∃ b < N, ∀ k ≤ N, y k = if k ≤ b then 1 else 0 := by
  induction N with
  | zero => intro y h0 hN _; simp_all
  | succ N ih =>
    intro y h0 hN hs
    rw [Finset.sum_range_succ'] at hs
    have hrest : 0 ≤ ∑ k ∈ Finset.range N, (y (k + 1) - y (k + 1 + 1)) ^ 2 :=
      Finset.sum_nonneg fun k _ => sq_nonneg _
    by_cases h1 : y 1 = 1
    · obtain ⟨b, hb, hk⟩ := ih (fun k => y (k + 1)) h1 hN (by rw [h0, h1] at hs; simpa using hs)
      refine ⟨b + 1, by omega, fun k hk' => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · rw [hk k (by omega)]; split_ifs <;> omega
    · have hsq : 1 ≤ (y 0 - y 1) ^ 2 := by
        rw [h0]
        have : 1 - y 1 ≠ 0 := by omega
        nlinarith [Int.one_le_abs this, sq_abs (1 - y 1)]
      have hz : ∑ k ∈ Finset.range N, (y (k + 1) - y (k + 1 + 1)) ^ 2 = 0 := by linarith
      have hc := const_of_sum_sq_zero N (fun k => y (k + 1)) hz
      have hy1 : y 1 = 0 := by have := hc N le_rfl; simp only [zero_add] at this; omega
      refine ⟨0, by omega, fun k hk => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · have := hc k (by omega); simp only [zero_add] at this; rw [this, hy1]; simp

lemma root_lemma (N : ℕ) : ∀ x : ℕ → ℤ, x 0 = 0 → x N = 0 → (∀ k, 0 ≤ x k) →
    ∑ k ∈ Finset.range N, (x k - x (k + 1)) ^ 2 = 2 →
    ∃ a b, 0 < a ∧ a ≤ b ∧ b < N ∧ ∀ k ≤ N, x k = if a ≤ k ∧ k ≤ b then 1 else 0 := by
  induction N with
  | zero => intro x _ _ _ hs; simp at hs
  | succ N ih =>
    intro x h0 hN hpos hs
    rw [Finset.sum_range_succ'] at hs
    have hrest : 0 ≤ ∑ k ∈ Finset.range N, (x (k + 1) - x (k + 1 + 1)) ^ 2 :=
      Finset.sum_nonneg fun k _ => sq_nonneg _
    by_cases h1 : x 1 = 0
    · obtain ⟨a, b, ha, hab, hb, hk⟩ :=
        ih (fun k => x (k + 1)) h1 hN (fun k => hpos _) (by rw [h0, h1] at hs; simpa using hs)
      refine ⟨a + 1, b + 1, by omega, by omega, by omega, fun k hk' => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · rw [hk k (by omega)]; split_ifs <;> omega
    · have hx1 : 1 ≤ x 1 := by have := hpos 1; omega
      have hx1' : x 1 = 1 := by rw [h0] at hs; nlinarith
      obtain ⟨b, hb, hk⟩ := step_lemma N (fun k => x (k + 1)) hx1' hN
        (by rw [h0, hx1'] at hs; linarith)
      refine ⟨1, b + 1, by omega, by omega, by omega, fun k hk' => ?_⟩
      rcases k with _ | k
      · rw [h0]; simp
      · rw [hk k (by omega)]; split_ifs <;> omega

lemma interval_sum (n : ℕ) (a b : Fin n) (hab : a ≤ b) :
    ∑ k ∈ Finset.range (n + 1),
      (shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) k -
        shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) (k + 1)) ^ 2 = 2 := by
  have hab' : a.val ≤ b.val := hab
  have hterm : ∀ k ∈ Finset.range (n + 1),
      (shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) k -
        shiftN (extN (fun i : Fin n => if a ≤ i ∧ i ≤ b then (1 : ℤ) else 0)) (k + 1)) ^ 2 =
      (if a.val = k then 1 else 0) + (if b.val + 1 = k then 1 else 0) := by
    intro k hk
    rw [Finset.mem_range] at hk
    have ha := a.isLt; have hb := b.isLt
    rcases k with _ | k
    · simp only [shiftN, extN]
      simp only [Fin.le_iff_val_le_val]
      split_ifs <;> (try norm_num) <;> (try simp_all)
    · simp only [shiftN, extN]
      simp only [Fin.le_iff_val_le_val]
      split_ifs <;> (try norm_num) <;> (try simp_all) <;> omega
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq]
  have ha := a.isLt; have hb := b.isLt
  simp [Finset.mem_range]

lemma card_pairs (n : ℕ) :
    (Finset.univ.filter (fun p : Fin n × Fin n => p.1 ≤ p.2)).card = n * (n + 1) / 2 := by
  rw [Finset.card_filter, Fintype.sum_prod_type, Finset.sum_comm]
  have h : ∀ b : Fin n, (∑ a : Fin n, if a ≤ b then 1 else 0) = b.val + 1 := by
    intro b
    rw [← Finset.card_filter]
    have : Finset.univ.filter (fun a : Fin n => a ≤ b) = Finset.Iic b := by ext; simp
    rw [this, Fin.card_Iic]
  simp_rw [h]
  rw [Fin.sum_univ_eq_sum_range (fun k => k + 1) n]
  have hs : ∑ i ∈ Finset.range n, (i + 1) = ∑ i ∈ Finset.range (n + 1), i := by
    rw [Finset.sum_range_succ']; simp
  rw [hs]
  have := Finset.sum_range_id_mul_two (n + 1)
  simp only [Nat.add_sub_cancel] at this
  rw [show n * (n + 1) = (∑ i ∈ Finset.range (n + 1), i) * 2 by rw [this]; ring]
  simp


lemma tits_add_single {n : ℕ} (Q : Fin n → Fin n → ℕ) (d : Fin n → ℤ) (i : Fin n) (μ : ℤ)
    (hi : Q i i = 0) :
    titsForm Q (fun j => d j + if j = i then μ else 0) =
      titsForm Q d + μ * (2 * d i - ∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d j) + μ ^ 2 := by
  unfold titsForm
  have e1 : ∑ j, (d j + if j = i then μ else 0) ^ 2 = ∑ j, d j ^ 2 + 2 * d i * μ + μ ^ 2 := by
    simp only [add_sq, Finset.sum_add_distrib, mul_ite, mul_zero, ite_pow,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    simp
  have e2 : ∑ a, ∑ b, (Q a b : ℤ) * (d a + if a = i then μ else 0) * (d b + if b = i then μ else 0) =
      ∑ a, ∑ b, (Q a b : ℤ) * d a * d b + μ * ∑ b, (Q i b : ℤ) * d b +
        μ * ∑ a, (Q a i : ℤ) * d a + μ ^ 2 * (Q i i : ℤ) := by
    simp only [mul_add, add_mul, Finset.sum_add_distrib, mul_ite, ite_mul, mul_zero, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_ite_irrel, Finset.sum_const_zero]
    rw [Finset.mul_sum, Finset.mul_sum]
    ring_nf
    simp only [mul_comm, mul_left_comm, add_comm, add_left_comm]
  rw [e1, e2, hi]
  push_cast
  simp only [add_mul, Finset.sum_add_distrib]
  rw [mul_sub, mul_add, Finset.mul_sum, Finset.mul_sum]
  ring

#print axioms extN_val
#print axioms extN_ge
#print axioms sym_sum
#print axioms path_sum
#print axioms adj_sum
#print axioms two_tits
#print axioms const_of_sum_sq_zero
#print axioms step_lemma
#print axioms root_lemma
#print axioms interval_sum
#print axioms card_pairs
#print axioms tits_add_single

/-- Gabriel's theorem for type `A_n`, whatever the directions of the arrows: if the underlying graph
of the quiver `Q` is the path `1 - 2 - ⋯ - n` with single edges, then the dimension vectors `d ≥ 0`
with Tits form `q(d) = 1` (the positive roots, which match the indecomposable representations) are
exactly the vectors equal to 1 on an interval of dots `[a, b]` and 0 elsewhere, and there are
`n(n+1)/2` of them. -/
theorem positive_roots_of_A_n_are_intervals (n : ℕ) (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0) :
    (∀ d : Fin n → ℤ, (0 ≤ d ∧ titsForm Q d = 1 ↔
      ∃ a b : Fin n, a ≤ b ∧ d = fun i => if a ≤ i ∧ i ≤ b then 1 else 0)) ∧
    {d : Fin n → ℤ | 0 ≤ d ∧ titsForm Q d = 1}.ncard = n * (n + 1) / 2 := by
  have hroot : ∀ d : Fin n → ℤ, (0 ≤ d ∧ titsForm Q d = 1 ↔
      ∃ a b : Fin n, a ≤ b ∧ d = fun i => if a ≤ i ∧ i ≤ b then 1 else 0) := by
    intro d
    constructor
    · rintro ⟨hd, hq⟩
      have h2 := two_tits Q hQ d
      rw [hq] at h2
      have hpos : ∀ k, 0 ≤ shiftN (extN d) k := by
        intro k
        rcases k with _ | k
        · simp [shiftN]
        · simp only [shiftN, extN]
          split_ifs
          · exact hd _
          · exact le_rfl
      obtain ⟨a, b, ha, hab, hb, hk⟩ := root_lemma (n + 1) (shiftN (extN d)) rfl
        (by simp [shiftN, extN]) hpos (by rw [← h2]; ring)
      refine ⟨⟨a - 1, by omega⟩, ⟨b - 1, by omega⟩, Fin.le_iff_val_le_val.2 (by simp; omega), ?_⟩
      funext i
      have := hk (i.val + 1) (by omega)
      simp only [shiftN, extN_val] at this
      rw [this]
      simp only [Fin.le_iff_val_le_val]
      split_ifs <;> omega
    · rintro ⟨a, b, hab, rfl⟩
      refine ⟨fun i => by dsimp; split_ifs <;> norm_num, ?_⟩
      have h2 := two_tits Q hQ (fun i => if a ≤ i ∧ i ≤ b then 1 else 0)
      rw [interval_sum n a b hab] at h2
      linarith
  refine ⟨hroot, ?_⟩
  have hset : {d : Fin n → ℤ | 0 ≤ d ∧ titsForm Q d = 1} = Set.range
      (fun p : {p : Fin n × Fin n // p.1 ≤ p.2} => fun i : Fin n =>
        if p.1.1 ≤ i ∧ i ≤ p.1.2 then (1 : ℤ) else 0) := by
    ext d
    rw [Set.mem_ofPred_eq, hroot d, Set.mem_range]
    constructor
    · rintro ⟨a, b, hab, rfl⟩
      exact ⟨⟨(a, b), hab⟩, rfl⟩
    · rintro ⟨⟨⟨a, b⟩, hab⟩, rfl⟩
      exact ⟨a, b, hab, rfl⟩
  have hinj : Function.Injective (fun p : {p : Fin n × Fin n // p.1 ≤ p.2} => fun i : Fin n =>
      if p.1.1 ≤ i ∧ i ≤ p.1.2 then (1 : ℤ) else 0) := by
    rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨a', b'⟩, hab'⟩ h
    have h1 := congrFun h a
    have h2 := congrFun h a'
    have h3 := congrFun h b
    have h4 := congrFun h b'
    simp only [Fin.le_iff_val_le_val] at h1 h2 h3 h4 hab hab'
    have ha : a = a' := by
      apply Fin.ext
      split_ifs at h1 h2 h3 h4 <;> omega
    have hb : b = b' := by
      apply Fin.ext
      split_ifs at h1 h2 h3 h4 <;> omega
    subst ha hb
    rfl
  rw [hset, Set.ncard_range_of_injective hinj, Nat.card_eq_fintype_card, Fintype.card_subtype,
    card_pairs]

/-- For any orientation of the path `A_n`, the Tits form is half the Cartan form,
`q(d) = ½ dᵀ C d` with `C` Mathlib's Cartan matrix of the path, and it is positive definite:
`q(d) > 0` at every nonzero integer vector `d`. -/
theorem tits_form_of_A_n_positive_definite (n : ℕ) (Q : Fin n → Fin n → ℕ)
    (hQ : ∀ i j : Fin n, Q i j + Q j i = if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0) :
    (∀ d : Fin n → ℤ, 2 * titsForm Q d = d ⬝ᵥ (CartanMatrix.A n *ᵥ d)) ∧
    (∀ d : Fin n → ℤ, d ≠ 0 → 0 < titsForm Q d) := by
  refine ⟨fun d => ?_, fun d hd => ?_⟩
  · have hA : ∀ i j : Fin n, d i * (CartanMatrix.A n i j * d j) =
        (if i = j then 2 * d i ^ 2 else 0) -
          ((if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0 : ℕ) : ℤ) * d i * d j := by
      intro i j
      by_cases h : i = j
      · subst h
        simp [CartanMatrix.A]
        ring
      · simp only [CartanMatrix.A, Matrix.of_apply, h, ite_false]
        split_ifs <;> push_cast <;> ring
    rw [titsForm, mul_sub, sym_sum]
    simp only [hQ]
    simp only [dotProduct, mulVec, Finset.mul_sum, hA, Finset.sum_sub_distrib, Finset.sum_ite_eq,
      Finset.mem_univ, ite_true]
  · have h2 := two_tits Q hQ d
    have hnn : 0 ≤ ∑ k ∈ Finset.range (n + 1),
        (shiftN (extN d) k - shiftN (extN d) (k + 1)) ^ 2 :=
      Finset.sum_nonneg fun k _ => sq_nonneg _
    by_contra hneg
    have hneg := not_lt.mp hneg
    have hz : ∑ k ∈ Finset.range (n + 1),
        (shiftN (extN d) k - shiftN (extN d) (k + 1)) ^ 2 = 0 := by linarith
    have hc := const_of_sum_sq_zero (n + 1) _ hz
    apply hd
    funext i
    have := hc (i.val + 1) (by omega)
    simp only [shiftN, extN_val] at this
    simpa using this

/-- For any quiver with no loop at dot `i`, the reflection `sᵢ` keeps the Tits form,
`q(sᵢ d) = q(d)`, and it sends the simple vector `eᵢ` to `-eᵢ`. -/
theorem reflection_keeps_tits_form {n : ℕ} (Q : Fin n → Fin n → ℕ) (i : Fin n) (hi : Q i i = 0) :
    (∀ d : Fin n → ℤ, titsForm Q (reflect Q i d) = titsForm Q d) ∧
    reflect Q i (Pi.single i 1) = -Pi.single i 1 := by
  refine ⟨fun d => ?_, ?_⟩
  · have hr : reflect Q i d = fun j => d j +
        if j = i then ((∑ j, ((Q i j + Q j i : ℕ) : ℤ) * d j) - 2 * d i) else 0 := by
      funext j
      by_cases h : j = i
      · subst h
        simp [reflect]
        ring
      · simp [reflect, h]
    rw [hr, tits_add_single Q d i _ hi]
    ring
  · funext j
    by_cases h : j = i
    · subst h
      simp [reflect, hi, Pi.single_apply]
    · simp [reflect, h, Pi.single_apply]

-- The house quiver 1 → 2 → 3: q(111) = 1, q(101) = 2, q(121) = 2.
example : titsForm (pathQuiver 3) ![1, 1, 1] = 1 := by decide
example : titsForm (pathQuiver 3) ![1, 0, 1] = 2 := by decide
example : titsForm (pathQuiver 3) ![1, 2, 1] = 2 := by decide

-- Its six positive roots 100, 010, 001, 110, 011, 111 all have q = 1 ...
example : ∀ d ∈ [![1, 0, 0], ![0, 1, 0], ![0, 0, 1], ![1, 1, 0], ![0, 1, 1], ![1, 1, 1]],
    titsForm (pathQuiver 3) d = 1 := by decide
-- ... and they are the only vectors with entries 0, 1, 2 and q = 1.
example : (Finset.univ.filter
    (fun d : Fin 3 → Fin 3 => titsForm (pathQuiver 3) (fun i => (d i : ℤ)) = 1)).card = 6 := by
  decide +kernel
-- The other orientation 1 → 2 ← 3 has the same six.
example : (Finset.univ.filter
    (fun d : Fin 3 → Fin 3 => titsForm (ofEdges 3 [(0, 1), (2, 1)]) (fun i => (d i : ℤ)) = 1)).card
    = 6 := by
  decide +kernel
-- Allowing negative entries (here each entry in -1, 0, 1) gives 12 solutions of q = 1, not 6.
example : (Finset.univ.filter
    (fun d : Fin 3 → Fin 3 => titsForm (pathQuiver 3) (fun i => (d i : ℤ) - 1) = 1)).card = 12 := by
  decide +kernel

-- The reflection s_3 at the sink 3: 010 ↦ 011, 111 ↦ 110, 001 ↦ -001.
example : reflect (pathQuiver 3) 2 ![0, 1, 0] = ![0, 1, 1] := by decide
example : reflect (pathQuiver 3) 2 ![1, 1, 1] = ![1, 1, 0] := by decide
example : reflect (pathQuiver 3) 2 ![0, 0, 1] = ![0, 0, -1] := by decide

-- D_4, three arrows into the centre (dot 2): q(1211) = 1, and 12 positive roots with entries ≤ 2.
example : titsForm (ofEdges 4 [(0, 1), (2, 1), (3, 1)]) ![1, 2, 1, 1] = 1 := by decide
example : (Finset.univ.filter (fun d : Fin 4 → Fin 3 =>
    titsForm (ofEdges 4 [(0, 1), (2, 1), (3, 1)]) (fun i => (d i : ℤ)) = 1)).card = 12 := by
  decide +kernel

-- Extended diagrams carry a null vector: Kronecker q(11) = 0, four lines q(12111) = 0,
-- and the extended E_6, E_7, E_8 vectors 1232121, 12343212, 246543213.
example : titsForm (ofEdges 2 [(0, 1), (0, 1)]) ![1, 1] = 0 := by decide
example : titsForm (ofEdges 5 [(0, 1), (2, 1), (3, 1), (4, 1)]) ![1, 2, 1, 1, 1] = 0 := by decide
example : titsForm (ofEdges 7 [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5), (5, 6)])
    ![1, 2, 3, 2, 1, 2, 1] = 0 := by decide
example : titsForm (ofEdges 8 [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (3, 7)])
    ![1, 2, 3, 4, 3, 2, 1, 2] = 0 := by decide
example : titsForm (ofEdges 9 [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (2, 8)])
    ![2, 4, 6, 5, 4, 3, 2, 1, 3] = 0 := by decide

-- Cartan determinants: 4 for A_3 and D_4, 3, 2, 1 for E_6, E_7, E_8.
example : (CartanMatrix.A 3).det = 4 := by decide
example : (CartanMatrix.D 4).det = 4 := by decide
example : (CartanMatrix.E 6).det = 3 := by exact CartanMatrix.E₆_det
example : (CartanMatrix.E 7).det = 2 := by exact CartanMatrix.E₇_det
example : (CartanMatrix.E 8).det = 1 := by exact CartanMatrix.E₈_det

#print axioms positive_roots_of_A_n_are_intervals
#print axioms tits_form_of_A_n_positive_definite
#print axioms reflection_keeps_tits_form
