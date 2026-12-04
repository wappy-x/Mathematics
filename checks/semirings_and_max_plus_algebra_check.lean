-- Semirings: an irreducible max-plus matrix with a cycle has exactly one max-plus eigenvalue, the largest mean weight of a cycle in its graph.
import Mathlib.Algebra.Order.Monoid.Unbundled.WithTop
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Matrix.Mul
import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Relation
import Mathlib.Order.Bounds.Defs
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Data.ZMod.Defs
import Mathlib.Order.ConditionallyCompleteLattice.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! Max-plus numbers are `WithBot ℝ`: the real numbers with `⊥` playing minus infinity.
Max-plus adding is `⊔` (max) and max-plus multiplying is `+`. Entry `A i j` is the weight of
the arrow from node `j` to node `i`; `A i j = ⊥` means there is no such arrow. -/

universe u

namespace MaxPlus

variable {n : ℕ}

/-- The max-plus product `A ⊗ v`: row `i` is `max_j (a_ij + v_j)`. -/
def mulVec (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) (v : Fin n → WithBot ℝ) :
    Fin n → WithBot ℝ :=
  fun i => Finset.univ.sup fun j => A i j + v j

/-- `μ` is a max-plus eigenvalue of `A`: some `v`, not all minus infinity, has
`A ⊗ v = μ ⊗ v`, that is `max_j (a_ij + v_j) = μ + v_i` for every `i`. -/
def IsEigenvalue (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) (μ : ℝ) : Prop :=
  ∃ v : Fin n → WithBot ℝ, (∃ i, v i ≠ ⊥) ∧ ∀ i, mulVec A v i = (μ : WithBot ℝ) + v i

/-- `A` is irreducible: its graph is strongly connected, every node reaching every other
along arrows (an arrow from `j` to `i` exists when `a_ij ≠ ⊥`). -/
def IsIrreducible (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) : Prop :=
  ∀ i j : Fin n, Relation.ReflTransGen (fun a b => A b a ≠ ⊥) j i

/-- A cycle of `A`'s graph: distinct nodes `node 0, …, node len`, with an arrow from each to the
next and from `node len` back to `node 0`. It has `len + 1` arrows. -/
structure SimpleCycle (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) where
  len : ℕ
  node : Fin (len + 1) → Fin n
  distinct : Function.Injective node
  arrow : ∀ t, A (node (t + 1)) (node t) ≠ ⊥

/-- The weight of a cycle, the sum of its arrows (each is a real number). -/
def SimpleCycle.weight {A : Matrix (Fin n) (Fin n) (WithBot ℝ)} (σ : SimpleCycle A) : ℝ :=
  ∑ t, (A (σ.node (t + 1)) (σ.node t)).unbot (σ.arrow t)

/-- The mean weight of a cycle: its weight over its number of arrows. -/
noncomputable def SimpleCycle.mean {A : Matrix (Fin n) (Fin n) (WithBot ℝ)}
    (σ : SimpleCycle A) : ℝ :=
  σ.weight / (σ.len + 1)

end MaxPlus

open MaxPlus

namespace MaxPlusProof

open Finset Fin.NatCast

variable {n : ℕ} (A : Matrix (Fin n) (Fin n) (WithBot ℝ))

/-- The real weight of an arrow, `0` when there is no arrow. -/
noncomputable def wt (i j : Fin n) : ℝ := (A i j).unbotD 0

lemma coe_wt {i j : Fin n} (h : A i j ≠ ⊥) : ((wt A i j : ℝ) : WithBot ℝ) = A i j := by
  obtain ⟨x, hx⟩ := WithBot.ne_bot_iff_exists.mp h
  rw [wt, ← hx, WithBot.unbotD_coe]

lemma unbot_eq_wt {i j : Fin n} (h : A i j ≠ ⊥) : (A i j).unbot h = wt A i j := by
  apply WithBot.coe_injective
  rw [WithBot.coe_unbot, coe_wt A h]

/-- `p 0 → p 1 → ⋯ → p L` is a walk along arrows. -/
def Valid (p : ℕ → Fin n) (L : ℕ) : Prop := ∀ t < L, A (p (t + 1)) (p t) ≠ ⊥

/-- The weight of the walk `p 0 → ⋯ → p L` minus `μ` per arrow. -/
noncomputable def S (μ : ℝ) (p : ℕ → Fin n) (L : ℕ) : ℝ :=
  ∑ t ∈ range L, (wt A (p (t + 1)) (p t) - μ)

/-- Cut the closed piece `p i → ⋯ → p (i + d)` out of a walk. -/
def splice (p : ℕ → Fin n) (i d : ℕ) : ℕ → Fin n := fun t => if t < i then p t else p (t + d)

lemma splice_le {p : ℕ → Fin n} {i d : ℕ} (h : p i = p (i + d)) {t : ℕ} (ht : t ≤ i) :
    splice p i d t = p t := by
  unfold splice
  split_ifs with h1
  · rfl
  · have : t = i := by omega
    subst this
    exact h.symm

lemma splice_ge {p : ℕ → Fin n} {i d t : ℕ} (ht : i ≤ t) : splice p i d t = p (t + d) := by
  unfold splice
  rw [if_neg (by omega)]

variable {A}

lemma splice_valid {p : ℕ → Fin n} {i d e : ℕ} (hv : Valid A p (i + d + e))
    (h : p i = p (i + d)) : Valid A (splice p i d) (i + e) := by
  intro t ht
  by_cases h1 : t < i
  · rw [splice_le h (by omega), splice_le h (by omega)]
    exact hv t (by omega)
  · rw [splice_ge (by omega), splice_ge (by omega), show t + 1 + d = t + d + 1 by omega]
    exact hv (t + d) (by omega)

lemma shift_valid {p : ℕ → Fin n} {i d e : ℕ} (hv : Valid A p (i + d + e)) :
    Valid A (fun s => p (i + s)) d := by
  intro s hs
  show A (p (i + (s + 1))) (p (i + s)) ≠ ⊥
  rw [← add_assoc]
  exact hv (i + s) (by omega)

lemma splice_S (μ : ℝ) {p : ℕ → Fin n} {i d e : ℕ} (h : p i = p (i + d)) :
    S A μ p (i + d + e) = S A μ (splice p i d) (i + e) + S A μ (fun s => p (i + s)) d := by
  unfold S
  rw [sum_range_add, sum_range_add, sum_range_add]
  have h1 : ∑ t ∈ range i, (wt A (splice p i d (t + 1)) (splice p i d t) - μ) =
      ∑ t ∈ range i, (wt A (p (t + 1)) (p t) - μ) := by
    refine sum_congr rfl fun t ht => ?_
    rw [mem_range] at ht
    rw [splice_le h (by omega), splice_le h (by omega)]
  have h2 : ∑ s ∈ range e, (wt A (splice p i d (i + s + 1)) (splice p i d (i + s)) - μ) =
      ∑ s ∈ range e, (wt A (p (i + d + s + 1)) (p (i + d + s)) - μ) := by
    refine sum_congr rfl fun s _ => ?_
    rw [splice_ge (by omega), splice_ge (by omega), show i + s + 1 + d = i + d + s + 1 by omega,
      show i + s + d = i + d + s by omega]
  rw [h1, h2]
  simp only [add_assoc]
  ring

/-- Add one arrow `p L → k` at the end of a walk. -/
def extend (p : ℕ → Fin n) (L : ℕ) (k : Fin n) : ℕ → Fin n := fun t => if t ≤ L then p t else k

lemma extend_valid {p : ℕ → Fin n} {L : ℕ} {k : Fin n} (hv : Valid A p L) (hk : A k (p L) ≠ ⊥) :
    Valid A (extend p L k) (L + 1) := by
  intro t ht
  unfold extend
  by_cases h : t + 1 ≤ L
  · rw [if_pos h, if_pos (by omega)]
    exact hv t (by omega)
  · have : t = L := by omega
    subst this
    rw [if_neg h, if_pos le_rfl]
    exact hk

lemma extend_S (μ : ℝ) (p : ℕ → Fin n) (L : ℕ) (k : Fin n) :
    S A μ (extend p L k) (L + 1) = S A μ p L + (wt A k (p L) - μ) := by
  unfold S
  rw [sum_range_succ]
  congr 1
  · refine sum_congr rfl fun t ht => ?_
    rw [mem_range] at ht
    unfold extend
    rw [if_pos (by omega), if_pos (by omega)]
  · unfold extend
    rw [if_neg (by omega), if_pos le_rfl]

lemma S_succ (μ : ℝ) (p : ℕ → Fin n) (L : ℕ) :
    S A μ p (L + 1) = S A μ p L + (wt A (p (L + 1)) (p L) - μ) := by
  unfold S
  rw [sum_range_succ]

lemma exists_walk {i j : Fin n} (h : Relation.ReflTransGen (fun a b => A b a ≠ ⊥) j i) :
    ∃ (p : ℕ → Fin n) (L : ℕ), Valid A p L ∧ p 0 = j ∧ p L = i := by
  induction h with
  | refl => exact ⟨fun _ => j, 0, fun t ht => absurd ht (Nat.not_lt_zero _), rfl, rfl⟩
  | @tail b c _ hbc ih =>
    obtain ⟨p, L, hv, h0, hL⟩ := ih
    refine ⟨extend p L c, L + 1, extend_valid hv (by rw [hL]; exact hbc), ?_, ?_⟩
    · unfold extend
      rw [if_pos (Nat.zero_le _), h0]
    · unfold extend
      rw [if_neg (by omega)]

/-- A cycle read as a walk that goes round and round. -/
lemma cyc_valid (σ : SimpleCycle A) (L : ℕ) :
    Valid A (fun t => σ.node (t : Fin (σ.len + 1))) L := by
  intro t _
  simp only [Nat.cast_succ]
  exact σ.arrow _

lemma cyc_S (σ : SimpleCycle A) (μ : ℝ) :
    S A μ (fun t => σ.node (t : Fin (σ.len + 1))) (σ.len + 1) = σ.weight - (σ.len + 1) * μ := by
  unfold S SimpleCycle.weight
  rw [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul,
    ← Fin.sum_univ_eq_sum_range (fun t => wt A (σ.node ((t + 1 : ℕ) : Fin (σ.len + 1)))
      (σ.node (t : Fin (σ.len + 1))))]
  congr 1
  · refine Fintype.sum_congr _ _ fun t => ?_
    rw [unbot_eq_wt]
    simp [Nat.cast_succ, Fin.cast_val_eq_self]
  · push_cast
    ring

lemma cycle_bound {μ : ℝ} (hμ : ∀ σ : SimpleCycle A, σ.mean ≤ μ) :
    ∀ m (p : ℕ → Fin n), Valid A p (m + 1) → p (m + 1) = p 0 → S A μ p (m + 1) ≤ 0 := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro p hv hcl
  by_cases hinj : ∀ x ≤ m, ∀ y ≤ m, p x = p y → x = y
  · have hnode : ∀ t : Fin (m + 1), p ((t + 1 : Fin (m + 1)) : ℕ) = p ((t : ℕ) + 1) := by
      intro t
      rw [Fin.val_add_one]
      split_ifs with ht
      · rw [ht, Fin.val_last, hcl]
      · rfl
    let σ : SimpleCycle A :=
      { len := m
        node := fun t => p t
        distinct := fun x y hxy => Fin.ext (hinj x (by omega) y (by omega) hxy)
        arrow := fun t => by
          rw [hnode]
          exact hv t (by omega) }
    have hw : σ.weight = ∑ t ∈ range (m + 1), wt A (p (t + 1)) (p t) := by
      unfold SimpleCycle.weight
      rw [← Fin.sum_univ_eq_sum_range (fun t => wt A (p (t + 1)) (p t))]
      refine Fintype.sum_congr _ _ fun t => ?_
      rw [unbot_eq_wt]
      simp only [σ]
      rw [hnode]
    have hmean := hμ σ
    simp only [SimpleCycle.mean, hw] at hmean
    have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    rw [div_le_iff₀ (by simpa [σ] using hpos)] at hmean
    unfold S
    rw [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul]
    simp only [σ] at hmean
    push_cast
    linarith
  · push_neg at hinj
    obtain ⟨x, hx, y, hy, hxy, hne⟩ := hinj
    have key : ∀ x y, x < y → y ≤ m → p x = p y → S A μ p (m + 1) ≤ 0 := by
      intro x y hlt hy hxy
      obtain ⟨d', rfl⟩ : ∃ d', y = x + (d' + 1) := ⟨y - x - 1, by omega⟩
      obtain ⟨e', he⟩ : ∃ e', m + 1 = x + (d' + 1) + (e' + 1) := ⟨m - x - d' - 1, by omega⟩
      rw [he] at hv hcl ⊢
      rw [splice_S μ hxy]
      have h1 : S A μ (fun s => p (x + s)) (d' + 1) ≤ 0 :=
        ih d' (by omega) _ (shift_valid hv) (by simp only [Nat.add_zero]; exact hxy.symm)
      have h2 : S A μ (splice p x (d' + 1)) (x + (e' + 1)) ≤ 0 := by
        have hv' := splice_valid hv hxy
        have := ih (x + e') (by omega) (splice p x (d' + 1))
          (by rw [show x + e' + 1 = x + (e' + 1) by omega]; exact hv')
          (by rw [show x + e' + 1 = x + (e' + 1) by omega, splice_ge (by omega),
                splice_le hxy (Nat.zero_le _), ← hcl]; congr 1; omega)
        rwa [show x + e' + 1 = x + (e' + 1) by omega] at this
      linarith
    rcases lt_or_gt_of_ne hne with h | h
    · exact key x y h hy hxy
    · exact key y x h hx hxy.symm

lemma walk_bound {μ : ℝ} (hμ : ∀ σ : SimpleCycle A, σ.mean ≤ μ) :
    ∃ K : ℝ, ∀ L (p : ℕ → Fin n), Valid A p L → S A μ p L ≤ K := by
  set M := ∑ i, ∑ j, |wt A i j - μ| with hM
  have hM0 : 0 ≤ M := sum_nonneg fun i _ => sum_nonneg fun j _ => abs_nonneg _
  have hterm : ∀ i j, wt A i j - μ ≤ M := fun i j =>
    (le_abs_self _).trans <| (single_le_sum (f := fun j => |wt A i j - μ|)
      (fun j _ => abs_nonneg _) (mem_univ j)).trans
      (single_le_sum (f := fun i => ∑ j, |wt A i j - μ|)
        (fun i _ => sum_nonneg fun j _ => abs_nonneg _) (mem_univ i))
  refine ⟨n * M, fun L => ?_⟩
  induction L using Nat.strong_induction_on with
  | _ L ih =>
  intro p hv
  by_cases hL : L ≤ n
  · unfold S
    calc ∑ t ∈ range L, (wt A (p (t + 1)) (p t) - μ) ≤ ∑ _t ∈ range L, M :=
          sum_le_sum fun t _ => hterm _ _
      _ = L * M := by simp
      _ ≤ n * M := mul_le_mul_of_nonneg_right (by exact_mod_cast hL) hM0
  · push_neg at hL
    obtain ⟨x, y, hne, hxy⟩ :=
      Fintype.exists_ne_map_eq_of_card_lt (fun t : Fin (n + 1) => p t) (by simp)
    have key : ∀ x y : ℕ, x < y → y ≤ L → p x = p y → S A μ p L ≤ n * M := by
      intro x y hlt hy hxy
      obtain ⟨d', rfl⟩ : ∃ d', y = x + (d' + 1) := ⟨y - x - 1, by omega⟩
      obtain ⟨e, rfl⟩ : ∃ e, L = x + (d' + 1) + e := ⟨L - x - (d' + 1), by omega⟩
      rw [splice_S μ hxy]
      have h1 := cycle_bound hμ d' (fun s => p (x + s)) (shift_valid hv)
        (by simp only [Nat.add_zero]; exact hxy.symm)
      have h2 := ih (x + e) (by omega) _ (splice_valid hv hxy)
      linarith
    have hx := x.isLt
    have hy := y.isLt
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with h | h
    · exact key _ _ h (by omega) hxy
    · exact key _ _ h (by omega) hxy.symm

lemma exists_max_mean (hc : Nonempty (SimpleCycle A)) :
    ∃ σ : SimpleCycle A, ∀ τ : SimpleCycle A, τ.mean ≤ σ.mean := by
  have hfin : (Set.range (SimpleCycle.mean (A := A))).Finite := by
    let F : (Σ l : Fin n, Fin (l.val + 1) → Fin n) → ℝ :=
      fun x => (∑ t, wt A (x.2 (t + 1)) (x.2 t)) / (x.1.val + 1)
    apply (Set.finite_range F).subset
    rintro _ ⟨τ, rfl⟩
    have hlen : τ.len < n := by
      have := Fintype.card_le_of_injective _ τ.distinct
      simp at this
      omega
    refine ⟨⟨⟨τ.len, hlen⟩, τ.node⟩, ?_⟩
    simp only [F, SimpleCycle.mean, SimpleCycle.weight]
    congr 1
    refine Fintype.sum_congr _ _ fun t => ?_
    rw [unbot_eq_wt]
  obtain ⟨σ0⟩ := hc
  obtain ⟨_, ⟨σ, rfl⟩, hmax⟩ := Set.exists_max_image _ id hfin ⟨_, σ0, rfl⟩
  exact ⟨σ, fun τ => hmax _ ⟨τ, rfl⟩⟩

lemma eigen_exists (hA : IsIrreducible A) (σ : SimpleCycle A)
    (hσ : ∀ τ : SimpleCycle A, τ.mean ≤ σ.mean) : IsEigenvalue A σ.mean := by
  set μ := σ.mean with hμdef
  obtain ⟨K, hK⟩ := walk_bound hσ
  set c := σ.node 0 with hc
  let W : Fin n → Set ℝ := fun i =>
    {x | ∃ (p : ℕ → Fin n) (L : ℕ), Valid A p L ∧ p 0 = c ∧ p L = i ∧ x = S A μ p L}
  have hne : ∀ i, (W i).Nonempty := fun i => by
    obtain ⟨p, L, hv, h0, hL⟩ := exists_walk (hA i c)
    exact ⟨_, p, L, hv, h0, hL, rfl⟩
  have hbdd : ∀ i, BddAbove (W i) := fun i =>
    ⟨K, by rintro _ ⟨p, L, hv, -, -, rfl⟩; exact hK L p hv⟩
  let u : Fin n → ℝ := fun i => sSup (W i)
  have hext : ∀ i j, A i j ≠ ⊥ → ∀ x ∈ W j, x + (wt A i j - μ) ∈ W i := by
    rintro i j hij _ ⟨p, L, hv, h0, hL, rfl⟩
    refine ⟨extend p L i, L + 1, extend_valid hv (by rw [hL]; exact hij), ?_, ?_, ?_⟩
    · unfold extend
      rw [if_pos (Nat.zero_le _), h0]
    · unfold extend
      rw [if_neg (by omega)]
    · rw [extend_S, hL]
  have hle : ∀ i j, A i j ≠ ⊥ → wt A i j + u j ≤ μ + u i := by
    intro i j hij
    have : u j ≤ u i - (wt A i j - μ) := csSup_le (hne j) fun x hx => by
      have := le_csSup (hbdd i) (hext i j hij x hx)
      linarith
    linarith
  set m := σ.len with hm
  let q : ℕ → Fin n := fun t => σ.node (t : Fin (m + 1))
  have hq0 : q 0 = c := by simp [q, c]
  have hqlast : q (m + 1) = c := by
    simp only [q, c]
    congr 1
    simp
  have hqv : ∀ L, Valid A q L := cyc_valid σ
  have hqS : S A μ q (m + 1) = σ.weight - (m + 1) * μ := cyc_S σ μ
  have hw0 : σ.weight - (m + 1) * μ = 0 := by
    have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have : σ.weight / (m + 1) = μ := rfl
    field_simp at this
    linarith
  have hcA : A c (q m) ≠ ⊥ := by
    have := hqv (m + 1) m (by omega)
    rwa [hqlast] at this
  have hcrit : μ ≤ wt A c (q m) + u (q m) := by
    have hmem : S A μ q m ∈ W (q m) := ⟨q, m, hqv m, hq0, rfl, rfl⟩
    have h1 := le_csSup (hbdd _) hmem
    have h2 := S_succ (A := A) μ q m
    rw [hqlast] at h2
    linarith
  refine ⟨fun i => (u i : WithBot ℝ), ⟨c, WithBot.coe_ne_bot⟩, fun i => ?_⟩
  show Finset.univ.sup (fun j => A i j + (u j : WithBot ℝ)) = (μ : WithBot ℝ) + (u i : WithBot ℝ)
  apply le_antisymm
  · apply Finset.sup_le
    intro j _
    by_cases hij : A i j = ⊥
    · rw [hij, WithBot.bot_add]
      exact bot_le
    · rw [← coe_wt A hij, ← WithBot.coe_add, ← WithBot.coe_add, WithBot.coe_le_coe]
      exact hle i j hij
  · have hT : ∀ x ∈ W i, ((μ + x : ℝ) : WithBot ℝ) ≤
        Finset.univ.sup (fun j => A i j + (u j : WithBot ℝ)) := by
      rintro _ ⟨p, L, hv, h0, hL, rfl⟩
      cases L with
      | zero =>
        have hi : i = c := hL.symm.trans h0
        subst hi
        calc ((μ + S A μ p 0 : ℝ) : WithBot ℝ) = ((μ : ℝ) : WithBot ℝ) := by simp [S]
          _ ≤ ((wt A (σ.node 0) (q m) + u (q m) : ℝ) : WithBot ℝ) := WithBot.coe_le_coe.mpr hcrit
          _ = A (σ.node 0) (q m) + (u (q m) : WithBot ℝ) := by rw [WithBot.coe_add, coe_wt A hcA]
          _ ≤ _ := Finset.le_sup (f := fun j => A (σ.node 0) j + (u j : WithBot ℝ)) (mem_univ _)
      | succ L =>
        have hij := hv L (by omega)
        rw [hL] at hij
        have hmem : S A μ p L ∈ W (p L) := ⟨p, L, fun t ht => hv t (by omega), h0, rfl, rfl⟩
        have h1 := le_csSup (hbdd _) hmem
        have h2 := S_succ (A := A) μ p L
        rw [hL] at h2
        calc ((μ + S A μ p (L + 1) : ℝ) : WithBot ℝ) ≤ ((wt A i (p L) + u (p L) : ℝ) : WithBot ℝ) :=
              WithBot.coe_le_coe.mpr (by rw [h2]; linarith)
          _ = A i (p L) + (u (p L) : WithBot ℝ) := by rw [WithBot.coe_add, coe_wt A hij]
          _ ≤ _ := Finset.le_sup (f := fun j => A i j + (u j : WithBot ℝ)) (mem_univ _)
    obtain ⟨x0, hx0⟩ := hne i
    have hTne : Finset.univ.sup (fun j => A i j + (u j : WithBot ℝ)) ≠ ⊥ :=
      ne_bot_of_le_ne_bot WithBot.coe_ne_bot (hT x0 hx0)
    obtain ⟨t, ht⟩ := WithBot.ne_bot_iff_exists.mp hTne
    rw [← ht] at hT ⊢
    have : u i ≤ t - μ := csSup_le (hne i) fun x hx => by
      have := WithBot.coe_le_coe.mp (hT x hx)
      linarith
    rw [← WithBot.coe_add, WithBot.coe_le_coe]
    linarith

lemma eigen_unique (hA : IsIrreducible A) {μ : ℝ} (hμ : ∀ τ : SimpleCycle A, τ.mean ≤ μ)
    (σ : SimpleCycle A) (hσ : σ.mean = μ) {μ' : ℝ} (h : IsEigenvalue A μ') : μ' = μ := by
  obtain ⟨v, ⟨i0, hi0⟩, hev⟩ := h
  have hfin : ∀ i, v i ≠ ⊥ := by
    intro i
    induction hA i i0 with
    | refl => exact hi0
    | @tail b c _ hbc ih =>
      intro hc
      have h1 : A c b + v b ≤ mulVec A v c :=
        Finset.le_sup (f := fun j => A c j + v j) (mem_univ b)
      rw [hev c, hc, WithBot.add_bot] at h1
      exact (WithBot.add_ne_bot.mpr ⟨hbc, ih⟩) (le_bot_iff.mp h1)
  let w : Fin n → ℝ := fun i => (v i).unbot (hfin i)
  have hvw : ∀ i, v i = (w i : WithBot ℝ) := fun i => (WithBot.coe_unbot _ _).symm
  have hle : ∀ i j, A i j ≠ ⊥ → wt A i j + w j ≤ μ' + w i := by
    intro i j hij
    have h1 : A i j + v j ≤ mulVec A v i :=
      Finset.le_sup (f := fun j => A i j + v j) (mem_univ j)
    rw [hev i, hvw, hvw, ← coe_wt A hij, ← WithBot.coe_add, ← WithBot.coe_add,
      WithBot.coe_le_coe] at h1
    exact h1
  have hex : ∀ i, ∃ j, A i j ≠ ⊥ ∧ wt A i j + w j = μ' + w i := by
    intro i
    have : Nonempty (Fin n) := ⟨i⟩
    obtain ⟨j, -, hj⟩ :=
      Finset.exists_mem_eq_sup Finset.univ Finset.univ_nonempty (fun j => A i j + v j)
    have hj' : A i j + v j = (μ' : WithBot ℝ) + v i := by
      rw [← hev i]
      exact hj.symm
    have hij : A i j ≠ ⊥ := by
      intro hb
      rw [hb, WithBot.bot_add, hvw, ← WithBot.coe_add] at hj'
      exact WithBot.bot_ne_coe hj'
    refine ⟨j, hij, ?_⟩
    rw [hvw, hvw, ← coe_wt A hij, ← WithBot.coe_add, ← WithBot.coe_add] at hj'
    exact WithBot.coe_injective hj'
  apply le_antisymm
  · choose π hπ hπeq using hex
    let q : ℕ → Fin n := fun t => π^[t] i0
    have hqs : ∀ t, q (t + 1) = π (q t) := fun t => Function.iterate_succ_apply' π t i0
    obtain ⟨x, y, hne, hxy⟩ :=
      Fintype.exists_ne_map_eq_of_card_lt (fun t : Fin (n + 1) => q t) (by simp)
    have key : ∀ x y : ℕ, x < y → q x = q y → μ' ≤ μ := by
      intro x y hlt hxy
      obtain ⟨d', rfl⟩ : ∃ d', y = x + (d' + 1) := ⟨y - x - 1, by omega⟩
      let p : ℕ → Fin n := fun s => q (x + (d' + 1) - s)
      have hv : Valid A p (d' + 1) := by
        intro s hs
        simp only [p]
        rw [show x + (d' + 1) - s = (x + (d' + 1) - (s + 1)) + 1 by omega, hqs]
        exact hπ _
      have hcl : p (d' + 1) = p 0 := by
        simp only [p]
        rw [show x + (d' + 1) - (d' + 1) = x by omega, Nat.sub_zero]
        exact hxy
      have hS := cycle_bound hμ d' p hv hcl
      have hcomp : S A μ p (d' + 1) = (d' + 1) * (μ' - μ) := by
        unfold S
        rw [← sum_range_reflect]
        have hterm : ∀ k ∈ range (d' + 1),
            wt A (p (d' + 1 - 1 - k + 1)) (p (d' + 1 - 1 - k)) - μ =
              (μ' - μ) + (w (q (x + k)) - w (q (x + (k + 1)))) := by
          intro k hk
          rw [mem_range] at hk
          simp only [p]
          rw [show x + (d' + 1) - (d' + 1 - 1 - k + 1) = x + k by omega,
            show x + (d' + 1) - (d' + 1 - 1 - k) = x + (k + 1) by omega, ← add_assoc, hqs]
          linarith [hπeq (q (x + k))]
        refine (sum_congr rfl hterm).trans ?_
        rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul,
          sum_range_sub' (fun k => w (q (x + k)))]
        simp only [Nat.add_zero]
        rw [hxy]
        push_cast
        ring
      have hpos : (0 : ℝ) < d' + 1 := by positivity
      by_contra hc
      push_neg at hc
      have := mul_pos hpos (sub_pos.mpr hc)
      linarith
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with h | h
    · exact key _ _ h hxy
    · exact key _ _ h hxy.symm
  · rw [← hσ]
    unfold SimpleCycle.mean
    rw [div_le_iff₀ (by positivity)]
    unfold SimpleCycle.weight
    have hterm : ∀ t, (A (σ.node (t + 1)) (σ.node t)).unbot (σ.arrow t) ≤
        μ' + w (σ.node (t + 1)) - w (σ.node t) := by
      intro t
      rw [unbot_eq_wt]
      linarith [hle _ _ (σ.arrow t)]
    have hshift : ∑ t, w (σ.node (t + 1)) = ∑ t, w (σ.node t) :=
      Fintype.sum_equiv (Equiv.addRight (1 : Fin (σ.len + 1))) _ _ (fun t => rfl)
    calc ∑ t, (A (σ.node (t + 1)) (σ.node t)).unbot (σ.arrow t)
        ≤ ∑ t : Fin (σ.len + 1), (μ' + w (σ.node (t + 1)) - w (σ.node t)) :=
          sum_le_sum fun t _ => hterm t
      _ = μ' * (σ.len + 1) := by
          rw [sum_sub_distrib, sum_add_distrib, hshift]
          simp
          ring

#print axioms coe_wt
#print axioms unbot_eq_wt
#print axioms splice_le
#print axioms splice_ge
#print axioms splice_valid
#print axioms shift_valid
#print axioms splice_S
#print axioms extend_valid
#print axioms extend_S
#print axioms S_succ
#print axioms exists_walk
#print axioms cyc_valid
#print axioms cyc_S
#print axioms cycle_bound
#print axioms walk_bound
#print axioms exists_max_mean
#print axioms eigen_exists
#print axioms eigen_unique

end MaxPlusProof

namespace RingOfDiff

variable (R : Type u) [CommSemiring R] [IsCancelAdd R]

def setoid : Setoid (R × R) where
  r p q := p.1 + q.2 = p.2 + q.1
  iseqv := by
    refine ⟨fun p => add_comm _ _, fun h => by rw [add_comm, ← h, add_comm], ?_⟩
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩ h1 h2
    simp only at h1 h2 ⊢
    apply add_right_cancel (b := c + d)
    calc a + f + (c + d) = (a + d) + (c + f) := by ac_rfl
      _ = (b + c) + (d + e) := by rw [h1, h2]
      _ = b + e + (c + d) := by ac_rfl

def T : Type u := Quotient (setoid R)

variable {R}

def mk (a b : R) : T R := Quotient.mk (setoid R) (a, b)

theorem mk_eq_mk {a b c d : R} : mk a b = mk c d ↔ a + d = b + c :=
  Quotient.eq (r := setoid R)

theorem ind {P : T R → Prop} (h : ∀ a b, P (mk a b)) (x : T R) : P x :=
  Quotient.ind (fun p => h p.1 p.2) x

instance : Zero (T R) := ⟨mk 0 0⟩
instance : One (T R) := ⟨mk 1 0⟩

instance : Add (T R) :=
  ⟨Quotient.map₂ (fun p q => (p.1 + q.1, p.2 + q.2)) (by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h ⟨c, d⟩ ⟨c', d'⟩ h'
    change a + b' = b + a' at h
    change c + d' = d + c' at h'
    change a + c + (b' + d') = b + d + (a' + c')
    calc a + c + (b' + d') = (a + b') + (c + d') := by ac_rfl
      _ = (b + a') + (d + c') := by rw [h, h']
      _ = b + d + (a' + c') := by ac_rfl)⟩

instance : Neg (T R) :=
  ⟨Quotient.map (fun p => (p.2, p.1)) (by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h
    change a + b' = b + a' at h
    change b + a' = a + b'
    rw [h])⟩

theorem mul_wd {a b a' b' c d : R} (h : a + b' = b + a') :
    a * c + b * d + (a' * d + b' * c) = a * d + b * c + (a' * c + b' * d) := by
  apply add_right_cancel (b := b' * c + b' * d)
  calc a * c + b * d + (a' * d + b' * c) + (b' * c + b' * d)
        = (a + b') * c + (b + a') * d + (b' * c + b' * d) := by ring
      _ = (b + a') * c + (a + b') * d + (b' * c + b' * d) := by rw [h]
      _ = a * d + b * c + (a' * c + b' * d) + (b' * c + b' * d) := by ring

instance : Mul (T R) :=
  ⟨Quotient.map₂ (fun p q => (p.1 * q.1 + p.2 * q.2, p.1 * q.2 + p.2 * q.1)) (by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h ⟨c, d⟩ ⟨c', d'⟩ h'
    change a + b' = b + a' at h
    change c + d' = d + c' at h'
    have h1 : (setoid R).r (a * c + b * d, a * d + b * c) (a' * c + b' * d, a' * d + b' * c) :=
      mul_wd h
    have h2 : (setoid R).r (a' * c + b' * d, a' * d + b' * c) (a' * c' + b' * d', a' * d' + b' * c') := by
      have := mul_wd (a := c) (b := d) (a' := c') (b' := d') (c := a') (d := b') h'
      change _ = _
      calc a' * c + b' * d + (a' * d' + b' * c') = c * a' + d * b' + (c' * b' + d' * a') := by ring
        _ = c * b' + d * a' + (c' * a' + d' * b') := this
        _ = _ := by ring
    exact (setoid R).trans h1 h2)⟩

theorem mk_add (a b c d : R) : mk a b + mk c d = mk (a + c) (b + d) := rfl
theorem mk_mul (a b c d : R) : mk a b * mk c d = mk (a * c + b * d) (a * d + b * c) := rfl
theorem mk_neg (a b : R) : -mk a b = mk b a := rfl
theorem zero_def : (0 : T R) = mk 0 0 := rfl
theorem one_def : (1 : T R) = mk 1 0 := rfl

instance : CommRing (T R) where
  add_assoc := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_add, add_assoc]
  zero_add := by intro x; induction x using ind; simp only [zero_def, mk_add, zero_add]
  add_zero := by intro x; induction x using ind; simp only [zero_def, mk_add, add_zero]
  add_comm := by
    intro x y; induction x using ind; induction y using ind; simp only [mk_add, add_comm]
  neg_add_cancel := by
    intro x; induction x using ind; rw [mk_neg, mk_add, zero_def, mk_eq_mk]; simp [add_comm]
  mul_assoc := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_mul]; congr 1 <;> ring
  one_mul := by intro x; induction x using ind; simp only [one_def, mk_mul]; congr 1 <;> ring
  mul_one := by intro x; induction x using ind; simp only [one_def, mk_mul]; congr 1 <;> ring
  zero_mul := by intro x; induction x using ind; simp only [zero_def, mk_mul]; congr 1 <;> ring
  mul_zero := by intro x; induction x using ind; simp only [zero_def, mk_mul]; congr 1 <;> ring
  left_distrib := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_mul, mk_add]; congr 1 <;> ring
  right_distrib := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_mul, mk_add]; congr 1 <;> ring
  mul_comm := by
    intro x y; induction x using ind; induction y using ind
    simp only [mk_mul]; congr 1 <;> ring
  nsmul := nsmulRec
  zsmul := zsmulRec

def emb : R →+* T R where
  toFun a := mk a 0
  map_one' := rfl
  map_mul' a b := by
    change mk (a * b) 0 = mk (a * b + 0 * 0) (a * 0 + 0 * b); simp
  map_zero' := rfl
  map_add' a b := by change mk (a + b) 0 = mk (a + b) (0 + 0); simp

theorem emb_injective : Function.Injective (emb : R →+* T R) := by
  intro a b h
  change mk a 0 = mk b 0 at h
  rw [mk_eq_mk] at h
  simpa using h

theorem eq_sub (t : T R) : ∃ a b : R, t = emb a - emb b := by
  induction t using ind with
  | h a b =>
    refine ⟨a, b, ?_⟩
    rw [sub_eq_add_neg]
    change mk a b = mk a 0 + mk 0 b
    rw [mk_add]; simp

#print axioms mk_eq_mk
#print axioms ind
#print axioms mul_wd
#print axioms mk_add
#print axioms mk_mul
#print axioms mk_neg
#print axioms zero_def
#print axioms one_def
#print axioms emb_injective
#print axioms eq_sub

end RingOfDiff

/-- The max-plus eigenvalue theorem (Cuninghame-Green): if the graph of a square max-plus
matrix `A` is strongly connected and has at least one cycle, then the cycle means have a
largest value `μ`, and `μ` is the one and only max-plus eigenvalue of `A`. -/
theorem maxPlus_eigenvalue_unique_eq_max_cycle_mean {n : ℕ}
    (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) (hA : IsIrreducible A) (hcyc : Nonempty (SimpleCycle A)) :
    ∃ μ : ℝ, IsGreatest (Set.range (SimpleCycle.mean (A := A))) μ ∧
      ∀ μ' : ℝ, IsEigenvalue A μ' ↔ μ' = μ := by
  obtain ⟨σ, hσ⟩ := MaxPlusProof.exists_max_mean hcyc
  refine ⟨σ.mean, ⟨⟨σ, rfl⟩, by rintro _ ⟨τ, rfl⟩; exact hσ τ⟩, fun μ' => ⟨fun h => ?_, fun h => ?_⟩⟩
  · exact MaxPlusProof.eigen_unique hA hσ σ rfl h
  · subst h
    exact MaxPlusProof.eigen_exists hA σ hσ

/-- Matrix powers add up walks, over any semiring: `(A^k)_ij` is the sum, over all walks
`i = p 0 ← p 1 ← ⋯ ← p k = j` of `k` arrows from `j` to `i`, of the product of the entries
along the walk, taken in order. -/
theorem matrix_pow_apply_eq_sum_walks {S : Type*} [Semiring S] {n : ℕ}
    (A : Matrix (Fin n) (Fin n) S) (k : ℕ) (i j : Fin n) :
    (A ^ k) i j = ∑ p ∈ Finset.univ.filter
        (fun p : Fin (k + 1) → Fin n => p 0 = i ∧ p (Fin.last k) = j),
      (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod := by
  induction k generalizing i with
  | zero =>
    rw [Finset.sum_filter, ← (Equiv.funUnique (Fin 1) (Fin n)).symm.sum_comp]
    simp only [Equiv.funUnique_symm_apply, Fin.isValue,
      Fin.last_zero, List.ofFn_zero, List.prod_nil, Finset.sum_boole]
    rcases eq_or_ne i j with rfl | h
    · simp [Finset.filter_eq']
    · simp only [pow_zero, Matrix.one_apply, h, ite_false]
      convert (Nat.cast_zero (R := S)).symm
      rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      rintro x - ⟨h1, h2⟩
      exact h (h1.symm.trans h2)
  | succ k ih =>
    rw [pow_succ', Matrix.mul_apply]
    simp only [ih]
    have key : ∀ p : Fin (k + 1) → Fin n,
        (List.ofFn fun t : Fin (k + 1) =>
          A ((Fin.cons i p : Fin (k + 2) → Fin n) t.castSucc) ((Fin.cons i p : Fin (k + 2) → Fin n) t.succ)).prod
          = A i (p 0) * (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod := by
      intro p
      rw [List.ofFn_succ, List.prod_cons]
      congr 2
    calc ∑ x, A i x * ∑ p ∈ Finset.univ.filter (fun p : Fin (k + 1) → Fin n => p 0 = x ∧ p (Fin.last k) = j),
          (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod
        = ∑ p : Fin (k + 1) → Fin n, if p (Fin.last k) = j then
            A i (p 0) * (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod else 0 := by
          simp only [Finset.mul_sum, Finset.sum_filter, mul_ite, mul_zero]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun p _ => ?_
          simp only [ite_and]
          rw [Finset.sum_ite_eq]
          simp
      _ = _ := by
          symm
          rw [Finset.sum_filter, ← (Fin.consEquiv (n := k + 1) fun _ => Fin n).sum_comp,
            Fintype.sum_prod_type]
          simp only [Fin.consEquiv_apply, Fin.cons_zero]
          rw [Fintype.sum_eq_single i (fun l hl => Finset.sum_eq_zero fun p _ => by simp [hl])]
          refine Finset.sum_congr rfl fun p _ => ?_
          simp only [true_and]
          rw [← Fin.succ_last, Fin.cons_succ, key]

/-- The ring of differences: a commutative semiring in which adding is cancellative
(`a + c = b + c` forces `a = b`) sits one-to-one inside a commutative ring, every element of
which is a difference of two elements from the semiring, as `ℕ` sits inside `ℤ`. -/
theorem cancellative_semiring_embeds_in_ring_of_differences (R : Type u) [CommSemiring R]
    [IsCancelAdd R] :
    ∃ (T : Type u) (_ : CommRing T) (f : R →+* T),
      Function.Injective f ∧ ∀ t : T, ∃ a b : R, t = f a - f b := by
  exact ⟨RingOfDiff.T R, inferInstance, RingOfDiff.emb, RingOfDiff.emb_injective, RingOfDiff.eq_sub⟩

/-! The card's whole-number examples. -/

-- The shuttle `A = [[1, 3], [2, 0]]`: the cycles 1 → 1, 2 → 2, 1 → 2 → 1 weigh 1, 0 and 5;
-- the eigenvalue 5/2 satisfies 1 ≤ λ, 0 ≤ λ and 5 = 2λ.
example : (1 : ℚ) ≤ 5 / 2 ∧ (0 : ℚ) ≤ 5 / 2 ∧ (2 + 3 : ℚ) = 2 * (5 / 2) := by norm_num

-- The shuttle's eigenvector: A ⊗ (0, -1/2) = (5/2, 2) = 5/2 + (0, -1/2).
example :
    MaxPlus.mulVec !![(1 : WithBot ℝ), 3; 2, 0] ![(0 : WithBot ℝ), ((-1 / 2 : ℝ) : WithBot ℝ)] =
      ![((5 / 2 : ℝ) : WithBot ℝ), (2 : WithBot ℝ)] := by
  funext i
  fin_cases i <;>
    simp [MaxPlus.mulVec, Fin.univ_succ, ← WithBot.coe_add, ← WithBot.coe_one, ← WithBot.coe_ofNat,
      ← WithBot.coe_zero] <;> norm_num

-- `A ⊗ A = [[5, 4], [3, 5]]`, entry by entry as max of sums.
example : max (1 + 1) (3 + 2) = (5 : ℤ) ∧ max (1 + 3) (3 + 0) = (4 : ℤ) ∧
    max (2 + 1) (0 + 2) = (3 : ℤ) ∧ max (2 + 3) (0 + 0) = (5 : ℤ) := by decide

-- Departures from `x(0) = (0, 0)`: x(1) = (3, 2), x(2) = (5, 5).
example : max (1 + 0) (3 + 0) = (3 : ℤ) ∧ max (2 + 0) (0 + 0) = (2 : ℤ) ∧
    max (1 + 3) (3 + 2) = (5 : ℤ) ∧ max (2 + 3) (0 + 2) = (5 : ℤ) := by decide

-- The project: routes from Design over ℕ, the column of `I + M + M^2 + M^3`, are 1, 1, 2, 3.
example :
    let M : Matrix (Fin 4) (Fin 4) ℕ := !![0, 0, 0, 0; 1, 0, 0, 0; 1, 1, 0, 0; 0, 1, 1, 0]
    (fun i => (1 + M + M ^ 2 + M ^ 3 : Matrix (Fin 4) (Fin 4) ℕ) i 0) = ![1, 1, 2, 3] := by
  decide

-- Heaviest route Design → Order → Build → Test weighs 3 + 2 + 5 = 10, so Test ends on day 11.
example : (3 + 2 + 5 : ℕ) = 10 ∧ 10 + 1 = 11 := by decide

-- Ring of differences: (2, 5) and (0, 3) both stand for −3, and (0, 3)(0, 2) = (6, 0).
example : (2 + 3 : ℕ) = 5 + 0 ∧ (0 * 0 + 3 * 2, 0 * 2 + 3 * 0) = ((6 : ℕ), (0 : ℕ)) := by decide

-- In the Boolean semiring (adding is or) the relation a + d = b + c is not transitive:
-- (0, 0) ~ (1, 1) ~ (0, 1), but not (0, 0) ~ (0, 1).
example :
    let rel : Bool × Bool → Bool × Bool → Prop := fun p q => (p.1 || q.2) = (p.2 || q.1)
    rel (false, false) (true, true) ∧ rel (true, true) (false, true) ∧
      ¬ rel (false, false) (false, true) := by decide

#print axioms maxPlus_eigenvalue_unique_eq_max_cycle_mean
#print axioms matrix_pow_apply_eq_sum_walks
#print axioms cancellative_semiring_embeds_in_ring_of_differences
