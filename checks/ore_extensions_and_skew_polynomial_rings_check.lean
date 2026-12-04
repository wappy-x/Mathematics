-- Ore extensions: the rule x r = σ(r) x + δ(r) gives a ring with unique left normal forms exactly when σ is a ring map and δ a σ-derivation, degrees then add and the ring is a domain when R is a domain and σ is one-to-one, and it is left Noetherian when R is and σ is an automorphism.
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.Ring.Equiv
import Mathlib.Algebra.Quaternion
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Algebra.Polynomial.Derivative

universe u v

/-- `S` is the Ore extension `R[x; σ, δ]`: the ring map `ι` puts the coefficients `R` inside `S`,
the variable `x` moves past every coefficient by the one rule `x r = σ(r) x + δ(r)`, and every
element of `S` is `∑ a_k x^k`, coefficients on the left, for exactly one finite list `a`
(the normal form). Mathlib has only the case `δ = 0` (`SkewPolynomial`, with `σ` given as an
action), so the card's ring is described by these properties. -/
def IsOreExtension {R : Type u} {S : Type v} [Ring R] [Ring S]
    (σ δ : R → R) (ι : R →+* S) (x : S) : Prop :=
  (∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) ∧
    Function.Bijective (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k)

namespace OreHelp

variable {R : Type u} {S : Type v} [Ring R] [Ring S]

/-- Elements `∑_{k<d} ι(c_k) x^k`: normal forms of degree below `d`. -/
def low (ι : R →+* S) (x : S) (d : ℕ) : AddSubgroup S where
  carrier := {s | ∃ c : ℕ → R, s = ∑ k ∈ Finset.range d, ι (c k) * x ^ k}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨c, rfl⟩ ⟨c', rfl⟩
    exact ⟨c + c', by simp [add_mul, Finset.sum_add_distrib]⟩
  neg_mem' := by
    rintro _ ⟨c, rfl⟩
    exact ⟨-c, by simp [neg_mul, Finset.sum_neg_distrib]⟩

theorem mem_low {ι : R →+* S} {x : S} {d : ℕ} {s : S} :
    s ∈ low ι x d ↔ ∃ c : ℕ → R, s = ∑ k ∈ Finset.range d, ι (c k) * x ^ k := Iff.rfl

theorem eq_zero_of_mem_low_zero {ι : R →+* S} {x : S} {s : S} (h : s ∈ low ι x 0) : s = 0 := by
  obtain ⟨c, rfl⟩ := h
  simp

theorem monomial_mem_low (ι : R →+* S) (x : S) {k d : ℕ} (hk : k < d) (r : R) :
    ι r * x ^ k ∈ low ι x d := by
  refine ⟨fun i => if i = k then r else 0, ?_⟩
  rw [Finset.sum_eq_single k]
  · simp
  · intro b _ hb; simp [hb]
  · intro h; exact absurd (Finset.mem_range.2 hk) h

theorem low_mono (ι : R →+* S) (x : S) {d d' : ℕ} (h : d ≤ d') : low ι x d ≤ low ι x d' := by
  rintro _ ⟨c, rfl⟩
  exact AddSubgroup.sum_mem _ fun k hk =>
    monomial_mem_low ι x (lt_of_lt_of_le (Finset.mem_range.1 hk) h) _

theorem sub_top_mem_low {ι : R →+* S} {x : S} {d : ℕ} {s : S} (h : s ∈ low ι x (d + 1)) :
    ∃ a : R, s - ι a * x ^ d ∈ low ι x d := by
  obtain ⟨c, rfl⟩ := h
  exact ⟨c d, ⟨c, by rw [Finset.sum_range_succ]; abel⟩⟩

theorem ι_mul_mem_low (ι : R →+* S) (x : S) {d : ℕ} (r : R) {s : S} (h : s ∈ low ι x d) :
    ι r * s ∈ low ι x d := by
  obtain ⟨c, rfl⟩ := h
  rw [Finset.mul_sum]
  exact AddSubgroup.sum_mem _ fun k hk => by
    rw [← mul_assoc, ← map_mul]; exact monomial_mem_low ι x (Finset.mem_range.1 hk) _

theorem mul_pow_mem_low (ι : R →+* S) (x : S) {d : ℕ} (l : ℕ) {s : S} (h : s ∈ low ι x d) :
    s * x ^ l ∈ low ι x (d + l) := by
  obtain ⟨c, rfl⟩ := h
  rw [Finset.sum_mul]
  exact AddSubgroup.sum_mem _ fun k hk => by
    rw [mul_assoc, ← pow_add]
    exact monomial_mem_low ι x (by have := Finset.mem_range.1 hk; omega) _

theorem x_mul_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {d : ℕ} {s : S} (h : s ∈ low ι x d) :
    x * s ∈ low ι x (d + 1) := by
  obtain ⟨c, rfl⟩ := h
  rw [Finset.mul_sum]
  refine AddSubgroup.sum_mem _ fun k hk => ?_
  have hk := Finset.mem_range.1 hk
  rw [← mul_assoc, hx, add_mul, mul_assoc, ← pow_succ']
  exact add_mem (monomial_mem_low ι x (by omega) _) (monomial_mem_low ι x (by omega) _)

theorem x_pow_mul_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {d : ℕ} (j : ℕ) {s : S}
    (h : s ∈ low ι x d) : x ^ j * s ∈ low ι x (d + j) := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    rw [pow_succ', mul_assoc, ← add_assoc]
    exact x_mul_mem_low hx ih

theorem x_pow_mul_ι_sub_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) (j : ℕ) (b : R) :
    x ^ j * ι b - ι (σ^[j] b) * x ^ j ∈ low ι x j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have e : x ^ (j + 1) * ι b - ι (σ^[j + 1] b) * x ^ (j + 1) =
        x * (x ^ j * ι b - ι (σ^[j] b) * x ^ j) + ι (δ (σ^[j] b)) * x ^ j := by
      rw [Function.iterate_succ_apply', mul_sub, ← mul_assoc x (ι _), hx, pow_succ']
      noncomm_ring
    rw [e]
    exact add_mem (x_mul_mem_low hx ih) (monomial_mem_low ι x (by omega) _)


theorem term_sub_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) (i l : ℕ) (a b : R) :
    ι a * x ^ i * (ι b * x ^ l) - ι (a * σ^[i] b) * x ^ (i + l) ∈ low ι x (i + l) := by
  have e : ι a * x ^ i * (ι b * x ^ l) - ι (a * σ^[i] b) * x ^ (i + l) =
      (ι a * (x ^ i * ι b - ι (σ^[i] b) * x ^ i)) * x ^ l := by
    rw [map_mul, pow_add]; noncomm_ring
  rw [e]
  exact mul_pow_mem_low ι x l (ι_mul_mem_low ι x a (x_pow_mul_ι_sub_mem_low hx i b))

theorem term_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {i l d : ℕ} (h : i + l < d) (a b : R) :
    ι a * x ^ i * (ι b * x ^ l) ∈ low ι x d := by
  have := add_mem (low_mono ι x h.le (term_sub_mem_low hx i l a b))
    (monomial_mem_low ι x h (a * σ^[i] b))
  simpa using this

theorem mul_sub_top_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) (m n : ℕ) (a b : ℕ → R) :
    (∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k) *
        (∑ k ∈ Finset.range (n + 1), ι (b k) * x ^ k) -
      ι (a m * σ^[m] (b n)) * x ^ (m + n) ∈ low ι x (m + n) := by
  rw [Finset.sum_mul_sum, Finset.sum_range_succ, Finset.sum_range_succ (fun j => _ * _)]
  have h1 : ∑ i ∈ Finset.range m, ∑ j ∈ Finset.range (n + 1),
      ι (a i) * x ^ i * (ι (b j) * x ^ j) ∈ low ι x (m + n) :=
    AddSubgroup.sum_mem _ fun i hi => AddSubgroup.sum_mem _ fun j hj =>
      term_mem_low hx (by have := Finset.mem_range.1 hi; have := Finset.mem_range.1 hj; omega) _ _
  have h2 : ∑ j ∈ Finset.range n, ι (a m) * x ^ m * (ι (b j) * x ^ j) ∈ low ι x (m + n) :=
    AddSubgroup.sum_mem _ fun j hj =>
      term_mem_low hx (by have := Finset.mem_range.1 hj; omega) _ _
  have h3 := term_sub_mem_low hx m n (a m) (b n)
  have := add_mem (add_mem h1 h2) h3
  convert this using 1
  abel

/-- The normal-form map as an additive map. -/
noncomputable def nf (ι : R →+* S) (x : S) : (ℕ →₀ R) →+ S :=
  Finsupp.liftAddHom fun k => (AddMonoidHom.mulRight (x ^ k)).comp (ι : R →+ S)

theorem nf_apply (ι : R →+* S) (x : S) (a : ℕ →₀ R) :
    nf ι x a = a.sum fun k c => ι c * x ^ k := by
  simp [nf, Finsupp.liftAddHom_apply]; rfl

theorem nf_range_sum (ι : R →+* S) (x : S) (d : ℕ) (c : ℕ → R) :
    ∑ k ∈ Finset.range d, ι (c k) * x ^ k =
      nf ι x (∑ k ∈ Finset.range d, Finsupp.single k (c k)) := by
  simp [map_sum, nf]

theorem nf_eq_range_sum (ι : R →+* S) (x : S) (a : ℕ →₀ R) (ha : a ≠ 0) :
    ∃ m, a m ≠ 0 ∧ (a.sum fun k c => ι c * x ^ k) =
      ∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k := by
  have hne : a.support.Nonempty := Finsupp.support_nonempty_iff.2 ha
  refine ⟨a.support.max' hne, Finsupp.mem_support_iff.1 (a.support.max'_mem hne), ?_⟩
  apply Finsupp.sum_of_support_subset
  · intro k hk
    exact Finset.mem_range.2 (Nat.lt_succ_of_le (a.support.le_max' k hk))
  · intro i _; simp

theorem mem_low_of_nf (ι : R →+* S) (x : S) (a : ℕ →₀ R) :
    ∃ d, (a.sum fun k c => ι c * x ^ k) ∈ low ι x d := by
  by_cases ha : a = 0
  · exact ⟨0, by simp [ha]⟩
  obtain ⟨m, -, h⟩ := nf_eq_range_sum ι x a ha
  exact ⟨m + 1, ⟨a, h⟩⟩


theorem coeff_unique {ι : R →+* S} {x : S}
    (hinj : Function.Injective (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k))
    {a b a' b' : R} (h : ι a * x + ι b = ι a' * x + ι b') : a = a' ∧ b = b' := by
  have e : ∀ p q : R, ι p * x + ι q =
      (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k) (Finsupp.single 1 p + Finsupp.single 0 q) := by
    intro p q
    simp only
    rw [← nf_apply, map_add]
    simp [nf]
  rw [e, e] at h
  have h' := hinj h
  have h1 := congrArg (fun f => f 1) h'
  have h0 := congrArg (fun f => f 0) h'
  simp at h1 h0
  exact ⟨h1, h0⟩

theorem end_mul_apply {M : Type*} [AddCommGroup M] (f g : AddMonoid.End M) (v : M) :
    (f * g) v = f (g v) := rfl

/-- Evaluation at a vector, as an additive map on endomorphisms. -/
def evalAt {M : Type*} [AddCommGroup M] (v : M) : AddMonoid.End M →+ M where
  toFun f := f v
  map_zero' := rfl
  map_add' _ _ := rfl

theorem end_sum_apply {M : Type*} [AddCommGroup M] {α : Type*} (s : Finset α)
    (f : α → AddMonoid.End M) (v : M) : (∑ i ∈ s, f i) v = ∑ i ∈ s, f i v :=
  map_sum (evalAt v) f s

/-- Left multiplication by `r`, coefficientwise, on `ℕ →₀ R`. -/
noncomputable def lmul0 (r : R) : AddMonoid.End (ℕ →₀ R) :=
  Finsupp.mapRange.addMonoidHom (AddMonoidHom.mulLeft r)

theorem lmul0_apply (r : R) (f : ℕ →₀ R) (k : ℕ) : lmul0 r f k = r * f k := rfl

/-- Left multiplication as a ring map into the endomorphisms of `ℕ →₀ R`. -/
noncomputable def lmul : R →+* AddMonoid.End (ℕ →₀ R) where
  toFun := lmul0
  map_one' := by ext; simp [lmul0_apply]
  map_mul' r s := by ext; simp [lmul0_apply, mul_assoc]
  map_zero' := by ext; simp [lmul0_apply]
  map_add' r s := by ext; simp [lmul0_apply, add_mul]; rfl

theorem lmul_single (r : R) (k : ℕ) (c : R) :
    lmul r (Finsupp.single k c) = Finsupp.single k (r * c) := by
  ext i
  show r * Finsupp.single k c i = _
  simp [Finsupp.single_apply]

/-- The action of the variable: `c t^k ↦ σ(c) t^(k+1) + δ(c) t^k`. -/
noncomputable def xop (σa δa : R →+ R) : AddMonoid.End (ℕ →₀ R) :=
  Finsupp.liftAddHom fun k => (Finsupp.singleAddHom (k + 1)).comp σa + (Finsupp.singleAddHom k).comp δa

theorem xop_single (σa δa : R →+ R) (k : ℕ) (c : R) :
    xop σa δa (Finsupp.single k c) = Finsupp.single (k + 1) (σa c) + Finsupp.single k (δa c) := by
  show (Finsupp.liftAddHom fun k => (Finsupp.singleAddHom (k + 1)).comp σa +
    (Finsupp.singleAddHom k).comp δa : (ℕ →₀ R) →+ (ℕ →₀ R)) (Finsupp.single k c) = _
  rw [Finsupp.liftAddHom_apply_single]
  rfl

theorem xop_mul_lmul (σa δa : R →+ R) (hσmul : ∀ r s, σa (r * s) = σa r * σa s)
    (hδmul : ∀ r s, δa (r * s) = σa r * δa s + δa r * s) (r : R) :
    xop σa δa * lmul r = lmul (σa r) * xop σa δa + lmul (δa r) := by
  refine Finsupp.addHom_ext fun k c => ?_
  show xop σa δa (lmul r (Finsupp.single k c)) =
    lmul (σa r) (xop σa δa (Finsupp.single k c)) + lmul (δa r) (Finsupp.single k c)
  simp only [lmul_single, xop_single, map_add, hσmul, hδmul, Finsupp.single_add]
  abel

/-- The subring generated by the coefficients and the variable. -/
noncomputable def oreSub (σa δa : R →+ R) : Subring (AddMonoid.End (ℕ →₀ R)) :=
  Subring.closure (Set.range lmul ∪ {xop σa δa})

theorem closure_mem_low {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) :
    ∀ p ∈ Subring.closure (Set.range ι ∪ {x}), ∃ d, p ∈ low ι x d := by
  have hmul : ∀ p ∈ Subring.closure (Set.range ι ∪ {x}), ∀ s : S,
      (∃ d, s ∈ low ι x d) → ∃ d, p * s ∈ low ι x d := by
    intro p hp
    induction hp using Subring.closure_induction with
    | mem p hp =>
      rintro s ⟨d, hd⟩
      rcases hp with ⟨r, rfl⟩ | hp
      · exact ⟨d, ι_mul_mem_low ι x r hd⟩
      · rw [Set.mem_singleton_iff.1 hp]; exact ⟨d + 1, x_mul_mem_low hx hd⟩
    | zero => intro s _; exact ⟨0, by rw [zero_mul]; exact zero_mem _⟩
    | one => intro s hs; simpa only [one_mul] using hs
    | add p q _ _ hp hq =>
      intro s hs
      obtain ⟨d1, h1⟩ := hp s hs
      obtain ⟨d2, h2⟩ := hq s hs
      exact ⟨max d1 d2, by
        rw [add_mul]
        exact add_mem (low_mono ι x (le_max_left _ _) h1) (low_mono ι x (le_max_right _ _) h2)⟩
    | neg p _ hp =>
      intro s hs
      obtain ⟨d, h⟩ := hp s hs
      exact ⟨d, by rw [neg_mul]; exact neg_mem h⟩
    | mul p q _ _ hp hq =>
      intro s hs
      obtain ⟨d, h⟩ := hp (q * s) (hq s hs)
      exact ⟨d, by rw [mul_assoc]; exact h⟩
  intro p hp
  have h1 : (1 : S) ∈ low ι x 1 := by
    have := monomial_mem_low ι x Nat.zero_lt_one 1
    rwa [map_one, pow_zero, one_mul] at this
  obtain ⟨d, h⟩ := hmul p hp 1 ⟨1, h1⟩
  exact ⟨d, by rwa [mul_one] at h⟩

theorem nf_of_mem_low {ι : R →+* S} {x : S} {d : ℕ} {s : S} (h : s ∈ low ι x d) :
    ∃ a : ℕ →₀ R, nf ι x a = s := by
  obtain ⟨c, rfl⟩ := h
  exact ⟨_, (nf_range_sum ι x d c).symm⟩

theorem exists_ore (σa δa : R →+ R) (hσmul : ∀ r s, σa (r * s) = σa r * σa s) (hσone : σa 1 = 1)
    (hδmul : ∀ r s, δa (r * s) = σa r * δa s + δa r * s) :
    ∃ (S : Type u) (_ : Ring S) (ι : R →+* S) (x : S), IsOreExtension σa δa ι x := by
  have hrel := xop_mul_lmul σa δa hσmul hδmul
  have hδ1 : δa 1 = 0 := by
    have := hδmul 1 1
    rw [hσone, one_mul, mul_one] at this
    simpa using this
  have hXpow : ∀ k : ℕ, (xop σa δa ^ k) (Finsupp.single 0 1) = Finsupp.single k 1 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pow_succ', end_mul_apply, ih, xop_single, hσone, hδ1, Finsupp.single_zero, add_zero]
  have hF : ∀ a : ℕ →₀ R, (nf lmul (xop σa δa) a) (Finsupp.single 0 1) = a := by
    intro a
    conv_rhs => rw [← Finsupp.sum_single a]
    rw [nf_apply]
    simp only [Finsupp.sum]
    rw [end_sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [end_mul_apply, hXpow, lmul_single, mul_one]
  have hL : ∀ r, lmul r ∈ oreSub σa δa := fun r => Subring.subset_closure (Or.inl ⟨r, rfl⟩)
  have hX : xop σa δa ∈ oreSub σa δa := Subring.subset_closure (Or.inr rfl)
  let ι : R →+* oreSub σa δa := lmul.codRestrict (oreSub σa δa) hL
  let x : oreSub σa δa := ⟨xop σa δa, hX⟩
  have hcoe : ∀ a : ℕ →₀ R, ((a.sum fun k c => ι c * x ^ k : oreSub σa δa) :
      AddMonoid.End (ℕ →₀ R)) = nf lmul (xop σa δa) a := by
    intro a
    rw [nf_apply, ← (oreSub σa δa).subtype_apply, map_finsuppSum]
    rfl
  refine ⟨oreSub σa δa, inferInstance, ι, x, fun r => Subtype.ext (hrel r), fun a b h => ?_,
    fun s => ?_⟩
  · have := congrArg (fun s : oreSub σa δa => (s : AddMonoid.End (ℕ →₀ R)) (Finsupp.single 0 1)) h
    simpa only [hcoe, hF] using this
  · obtain ⟨d, hd⟩ := closure_mem_low hrel s.1 s.2
    obtain ⟨a, ha⟩ := nf_of_mem_low hd
    exact ⟨a, Subtype.ext ((hcoe a).trans ha)⟩

/-- Leading coefficients in degree `n` of the elements of a left ideal `I` (with `0`). -/
def lc (ι : R →+* S) (x : S) (I : Ideal S) (n : ℕ) : Ideal R where
  carrier := {a | ∃ s ∈ I, s - ι a * x ^ n ∈ low ι x n}
  add_mem' := by
    rintro a b ⟨s, hs, hs'⟩ ⟨t, ht, ht'⟩
    refine ⟨s + t, add_mem hs ht, ?_⟩
    convert add_mem hs' ht' using 1
    rw [map_add, add_mul]; abel
  zero_mem' := ⟨0, zero_mem _, by simp⟩
  smul_mem' c a := by
    rintro ⟨s, hs, hs'⟩
    refine ⟨ι c * s, I.mul_mem_left _ hs, ?_⟩
    convert ι_mul_mem_low ι x c hs' using 1
    rw [smul_eq_mul, map_mul, mul_sub, mul_assoc]

theorem mem_lc {ι : R →+* S} {x : S} {I : Ideal S} {n : ℕ} {a : R} :
    a ∈ lc ι x I n ↔ ∃ s ∈ I, s - ι a * x ^ n ∈ low ι x n := Iff.rfl

theorem lc_mono {ι : R →+* S} {x : S} {I J : Ideal S} (h : I ≤ J) (n : ℕ) :
    lc ι x I n ≤ lc ι x J n := by
  rintro a ⟨s, hs, hs'⟩
  exact ⟨s, h hs, hs'⟩

theorem lc_succ {σ δ : R → R} {ι : R →+* S} {x : S}
    (hx : ∀ r : R, x * ι r = ι (σ r) * x + ι (δ r)) {I : Ideal S} {n : ℕ} {a : R}
    (h : a ∈ lc ι x I n) : σ a ∈ lc ι x I (n + 1) := by
  obtain ⟨s, hs, hs'⟩ := h
  refine ⟨x * s, I.mul_mem_left _ hs, ?_⟩
  have e : x * s - ι (σ a) * x ^ (n + 1) =
      x * (s - ι a * x ^ n) + ι (δ a) * x ^ n := by
    rw [pow_succ', mul_sub, ← mul_assoc x (ι a), hx]
    noncomm_ring
  rw [e]
  exact add_mem (x_mul_mem_low hx hs') (monomial_mem_low ι x (Nat.lt_succ_self n) _)

theorem le_of_lc_le {ι : R →+* S} {x : S} (hall : ∀ s : S, ∃ d, s ∈ low ι x d)
    {I J : Ideal S} (hIJ : I ≤ J) (h : ∀ n, lc ι x J n ≤ lc ι x I n) : J ≤ I := by
  have key : ∀ d, ∀ s ∈ J, s ∈ low ι x d → s ∈ I := by
    intro d
    induction d with
    | zero =>
      intro s _ hs
      rw [eq_zero_of_mem_low_zero hs]
      exact zero_mem _
    | succ d ih =>
      intro s hsJ hs
      obtain ⟨a, ha⟩ := sub_top_mem_low hs
      obtain ⟨t, htI, ht⟩ := h d ⟨s, hsJ, ha⟩
      have hst : s - t ∈ I := by
        refine ih _ (sub_mem hsJ (hIJ htI)) ?_
        have := sub_mem ha ht
        rwa [sub_sub_sub_cancel_right] at this
      have := add_mem hst htI
      rwa [sub_add_cancel] at this
  intro s hs
  obtain ⟨d, hd⟩ := hall s
  exact key d s hs hd

#print axioms mem_low
#print axioms eq_zero_of_mem_low_zero
#print axioms monomial_mem_low
#print axioms low_mono
#print axioms sub_top_mem_low
#print axioms ι_mul_mem_low
#print axioms mul_pow_mem_low
#print axioms x_mul_mem_low
#print axioms x_pow_mul_mem_low
#print axioms x_pow_mul_ι_sub_mem_low
#print axioms term_sub_mem_low
#print axioms term_mem_low
#print axioms mul_sub_top_mem_low
#print axioms nf_apply
#print axioms nf_range_sum
#print axioms nf_eq_range_sum
#print axioms mem_low_of_nf
#print axioms coeff_unique
#print axioms end_mul_apply
#print axioms end_sum_apply
#print axioms lmul0_apply
#print axioms lmul_single
#print axioms xop_single
#print axioms xop_mul_lmul
#print axioms closure_mem_low
#print axioms nf_of_mem_low
#print axioms exists_ore
#print axioms mem_lc
#print axioms lc_mono
#print axioms lc_succ
#print axioms le_of_lc_le

end OreHelp

/-- **Skew Hilbert basis theorem.** If every left ideal of `R` is finitely generated (`R` is left
Noetherian) and `σ` is an automorphism of `R` (a ring map with an inverse), then every left ideal
of the Ore extension `R[x; σ, δ]` is finitely generated: it is left Noetherian too.
(Mathlib's `IsNoetherianRing` is the left version: `R` as a left module over itself.) -/
theorem ore_extension_isNoetherianRing_of_automorphism
    {R : Type u} {S : Type v} [Ring R] [Ring S] [IsNoetherianRing R]
    (σ : R ≃+* R) (δ : R →+ R) (hδ : ∀ r s : R, δ (r * s) = σ r * δ s + δ r * s)
    (ι : R →+* S) (x : S) (hS : IsOreExtension σ δ ι x) :
    IsNoetherianRing S := by
  have hx := hS.1
  have hall : ∀ s : S, ∃ d, s ∈ OreHelp.low ι x d := by
    intro s
    obtain ⟨a, rfl⟩ := hS.2.2 s
    exact OreHelp.mem_low_of_nf ι x a
  -- the twisted leading-coefficient ideals
  let Φ : Ideal S → ℕ → Ideal R := fun I n => Ideal.comap ((σ : R →+* R) ^ n) (OreHelp.lc ι x I n)
  have memΦ : ∀ I n b, b ∈ Φ I n ↔ (⇑σ)^[n] b ∈ OreHelp.lc ι x I n := by
    intro I n b
    simp [Φ, RingHom.coe_pow]
  have Φ_succ : ∀ I n, Φ I n ≤ Φ I (n + 1) := by
    intro I n b hb
    rw [memΦ] at hb ⊢
    rw [Function.iterate_succ_apply']
    exact OreHelp.lc_succ hx hb
  have Φ_mono : ∀ I, Monotone (Φ I) := fun I => monotone_nat_of_le_succ (Φ_succ I)
  have Φ_monoI : ∀ {I J : Ideal S}, I ≤ J → ∀ n, Φ I n ≤ Φ J n := by
    intro I J h n b hb
    rw [memΦ] at hb ⊢
    exact OreHelp.lc_mono h n hb
  have lc_of_Φ : ∀ {I J : Ideal S} n, Φ I n ≤ Φ J n → OreHelp.lc ι x I n ≤ OreHelp.lc ι x J n := by
    intro I J n h a ha
    obtain ⟨b, rfl⟩ := σ.surjective.iterate n a
    exact (memΦ J n b).1 (h ((memΦ I n b).2 ha))
  have hR := (monotone_stabilizes_iff_noetherian (R := R) (M := R)).2 inferInstance
  refine (monotone_stabilizes_iff_noetherian (R := S) (M := S)).1 fun f => ?_
  let G : ℕ →o Ideal R := ⟨fun n => ⨆ k, Φ (f k) n, fun n n' h => iSup_mono fun k => Φ_mono _ h⟩
  obtain ⟨N, hN⟩ := hR G
  choose K hK using fun n => hR ⟨fun k => Φ (f k) n, fun k k' h => Φ_monoI (f.mono h) n⟩
  let K0 := (Finset.range (N + 1)).sup K
  have hKle : ∀ n, n ≤ N → K n ≤ K0 := fun n hn =>
    Finset.le_sup (f := K) (Finset.mem_range.2 (Nat.lt_succ_of_le hn))
  refine ⟨K0, fun m hm => le_antisymm (f.mono hm) ?_⟩
  refine OreHelp.le_of_lc_le hall (f.mono hm) fun n => lc_of_Φ n ?_
  rcases le_or_gt n N with hn | hn
  · have e1 : Φ (f (K n)) n = Φ (f K0) n := hK n K0 (hKle n hn)
    have e2 : Φ (f (K n)) n = Φ (f m) n := hK n m ((hKle n hn).trans hm)
    rw [← e2, e1]
  · have hGN : G N ≤ Φ (f K0) N := by
      refine iSup_le fun k => ?_
      rcases le_total k K0 with hk | hk
      · exact Φ_monoI (f.mono hk) N
      · have e1 : Φ (f (K N)) N = Φ (f K0) N := hK N K0 (hKle N le_rfl)
        have e2 : Φ (f (K N)) N = Φ (f k) N := hK N k ((hKle N le_rfl).trans hk)
        rw [← e2, e1]
    calc Φ (f m) n ≤ G n := le_iSup (fun k => Φ (f k) n) m
      _ = G N := (hN n hn.le).symm
      _ ≤ Φ (f K0) N := hGN
      _ ≤ Φ (f K0) n := Φ_mono _ hn.le

/-- **The rule is consistent exactly when the twist is.** For maps `σ, δ : R → R`, some ring
`R[x; σ, δ]` with the rule `x r = σ(r) x + δ(r)` and unique left normal forms exists exactly when
`σ` is a ring endomorphism (it respects sums and products and sends 1 to 1) and `δ` is a
`σ`-derivation (it respects sums and obeys `δ(r s) = σ(r) δ(s) + δ(r) s`). -/
theorem ore_extension_exists_iff_sigma_ring_map_and_delta_sigma_derivation
    {R : Type u} [Ring R] (σ δ : R → R) :
    (∃ (S : Type u) (_ : Ring S) (ι : R →+* S) (x : S), IsOreExtension σ δ ι x) ↔
      ((∀ r s : R, σ (r + s) = σ r + σ s) ∧ (∀ r s : R, σ (r * s) = σ r * σ s) ∧ σ 1 = 1 ∧
        (∀ r s : R, δ (r + s) = δ r + δ s) ∧ (∀ r s : R, δ (r * s) = σ r * δ s + δ r * s)) := by
  constructor
  · rintro ⟨S, _, ι, x, hx, hinj, -⟩
    have hadd : ∀ r s : R, σ (r + s) = σ r + σ s ∧ δ (r + s) = δ r + δ s := by
      intro r s
      apply OreHelp.coeff_unique hinj
      rw [← hx, map_add, mul_add, hx, hx, map_add, map_add]
      noncomm_ring
    have hmul : ∀ r s : R, σ (r * s) = σ r * σ s ∧ δ (r * s) = σ r * δ s + δ r * s := by
      intro r s
      apply OreHelp.coeff_unique hinj
      rw [← hx, map_mul, ← mul_assoc, hx, add_mul, mul_assoc, hx, map_mul, map_add, map_mul,
        map_mul]
      noncomm_ring
    have hone : σ 1 = 1 ∧ δ 1 = 0 := by
      apply OreHelp.coeff_unique hinj
      rw [← hx]
      simp
    exact ⟨fun r s => (hadd r s).1, fun r s => (hmul r s).1, hone.1, fun r s => (hadd r s).2,
      fun r s => (hmul r s).2⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    exact OreHelp.exists_ore (AddMonoidHom.mk' σ h1) (AddMonoidHom.mk' δ h4) h2 h3 h5

/-- **Degrees add, so the Ore extension is a domain.** If `R` is a domain and `σ` is one-to-one,
then for `f = a_m x^m + ⋯ + a_0` and `g = b_n x^n + ⋯ + b_0` with `a_m ≠ 0` and `b_n ≠ 0`, the
product `f g` is `a_m σ^m(b_n) x^(m+n)` plus lower powers of `x`, and that top coefficient is not
0; so `deg (f g) = deg f + deg g`, and `R[x; σ, δ]` has no zero divisors. -/
theorem ore_extension_degrees_add_and_isDomain
    {R : Type u} {S : Type v} [Ring R] [IsDomain R] [Ring S]
    (σ : R →+* R) (hσ : Function.Injective σ)
    (δ : R →+ R) (hδ : ∀ r s : R, δ (r * s) = σ r * δ s + δ r * s)
    (ι : R →+* S) (x : S) (hS : IsOreExtension σ δ ι x) :
    (∀ (m n : ℕ) (a b : ℕ → R), a m ≠ 0 → b n ≠ 0 →
      a m * σ^[m] (b n) ≠ 0 ∧
      ∃ c : ℕ → R,
        (∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k) *
            (∑ k ∈ Finset.range (n + 1), ι (b k) * x ^ k) =
          ι (a m * σ^[m] (b n)) * x ^ (m + n) + ∑ k ∈ Finset.range (m + n), ι (c k) * x ^ k) ∧
    IsDomain S := by
  have hx := hS.1
  have hdeg : ∀ (m n : ℕ) (a b : ℕ → R), a m ≠ 0 → b n ≠ 0 →
      a m * σ^[m] (b n) ≠ 0 ∧
      ∃ c : ℕ → R,
        (∑ k ∈ Finset.range (m + 1), ι (a k) * x ^ k) *
            (∑ k ∈ Finset.range (n + 1), ι (b k) * x ^ k) =
          ι (a m * σ^[m] (b n)) * x ^ (m + n) + ∑ k ∈ Finset.range (m + n), ι (c k) * x ^ k := by
    intro m n a b ha hb
    refine ⟨mul_ne_zero ha ?_, ?_⟩
    · intro h0
      apply hb
      apply hσ.iterate m
      rw [h0, Function.iterate_fixed (map_zero σ)]
    · obtain ⟨c, hc⟩ := OreHelp.mul_sub_top_mem_low hx m n a b
      exact ⟨c, by rw [← hc]; abel⟩
  refine ⟨hdeg, ?_⟩
  have hinj := hS.2.1
  have hsurj := hS.2.2
  have hnf : ∀ a : ℕ →₀ R, (a.sum fun k c => ι c * x ^ k) = OreHelp.nf ι x a :=
    fun a => (OreHelp.nf_apply ι x a).symm
  have : Nontrivial S := by
    refine ⟨⟨1, 0, fun h => ?_⟩⟩
    have h1 : (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k) (Finsupp.single 0 1) =
        (fun a : ℕ →₀ R => a.sum fun k c => ι c * x ^ k) 0 := by
      simp [Finsupp.sum_single_index, h]
    have := hinj h1
    simpa using congrArg (fun f => f 0) this
  have : NoZeroDivisors S := by
    refine ⟨fun {f g} hfg => ?_⟩
    by_contra hne
    push Not at hne
    obtain ⟨a, rfl⟩ := hsurj f
    obtain ⟨b, rfl⟩ := hsurj g
    have ha : a ≠ 0 := by rintro rfl; exact hne.1 (by simp)
    have hb : b ≠ 0 := by rintro rfl; exact hne.2 (by simp)
    obtain ⟨m, ham, hma⟩ := OreHelp.nf_eq_range_sum ι x a ha
    obtain ⟨n, hbn, hnb⟩ := OreHelp.nf_eq_range_sum ι x b hb
    obtain ⟨htop, c, hc⟩ := hdeg m n a b ham hbn
    simp only at hfg
    rw [hma, hnb, hc] at hfg
    set t := a m * σ^[m] (b n)
    have key : OreHelp.nf ι x (Finsupp.single (m + n) t +
        ∑ k ∈ Finset.range (m + n), Finsupp.single k (c k)) = OreHelp.nf ι x 0 := by
      rw [map_add, ← OreHelp.nf_range_sum, map_zero, ← hfg]
      simp [OreHelp.nf]
    rw [← hnf, ← hnf] at key
    have := congrArg (fun f => f (m + n)) (hinj key)
    simp only [Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.finsetSum_apply,
      Finsupp.coe_zero, Pi.zero_apply] at this
    rw [Finset.sum_eq_zero (fun k hk => by
      rw [Finsupp.single_apply, if_neg (by have := Finset.mem_range.1 hk; omega)]),
      add_zero] at this
    exact htop this
  exact NoZeroDivisors.to_isDomain S

-- Worked numbers. In ℂ[x; conj] the four pieces of p q, with x z = conj(z) x:
-- (1+2i)(2-i) = 4+3i, (1+2i)(1-3i) = 7-i, (3+4i)(2+i) = 2+11i, (3+4i)(1+3i) = -9+13i.
example : (⟨1, 2⟩ * ⟨2, -1⟩ : GaussianInt) = ⟨4, 3⟩ ∧ (⟨1, 2⟩ * ⟨1, -3⟩ : GaussianInt) = ⟨7, -1⟩ ∧
    (⟨3, 4⟩ * star ⟨2, -1⟩ : GaussianInt) = ⟨2, 11⟩ ∧
    (⟨3, 4⟩ * star ⟨1, -3⟩ : GaussianInt) = ⟨-9, 13⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [Zsqrtd.star_mk]

-- Setting x^2 = -1: (4+3i) - (-9+13i) = 13-10i, so p q = 13 - 10i + 9j + 10k, as Hamilton's table says.
example : (⟨1, 2, 3, 4⟩ * ⟨2, -1, 1, -3⟩ : Quaternion ℤ) = ⟨13, -10, 9, 10⟩ := by
  ext <;> simp

-- Sizes multiply: 30 × 15 = 450.
example : Quaternion.normSq (⟨1, 2, 3, 4⟩ : Quaternion ℤ) = 30 ∧
    Quaternion.normSq (⟨2, -1, 1, -3⟩ : Quaternion ℤ) = 15 ∧
    Quaternion.normSq (⟨13, -10, 9, 10⟩ : Quaternion ℤ) = 450 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [Quaternion.normSq_def'] <;> norm_num

-- The quarter turn: u = 1 + k, v = 2i + j + 5k, u v conj(u) = -2i + 4j + 10k = 2 (-i + 2j + 5k).
example : (⟨1, 0, 0, 1⟩ * ⟨0, 2, 1, 5⟩ * ⟨1, 0, 0, -1⟩ : Quaternion ℤ) = ⟨0, -2, 4, 10⟩ := by
  ext <;> simp

-- The Weyl algebra on f = x^5 + 2: (d x^3) f = (x^3 f)' = 8x^7 + 6x^2.
open Polynomial in
example : derivative ((X ^ 3 : ℚ[X]) * (X ^ 5 + 2)) = 8 * X ^ 7 + 6 * X ^ 2 := by
  have : (X ^ 3 : ℚ[X]) * (X ^ 5 + 2) = X ^ 8 + C 2 * X ^ 3 := by
    rw [C_ofNat]; ring
  rw [this, derivative_add, derivative_X_pow, derivative_C_mul_X_pow]
  simp only [Nat.cast_ofNat, C_ofNat, map_mul]
  norm_num

-- The quantum plane acting on ℚ[y], x by f(y) ↦ f(2y): (y x)(y x) sends 1 + y + y^3 to
-- 128y^5 + 8y^3 + 2y^2.
open Polynomial in
example :
    let T : ℚ[X] → ℚ[X] := fun f => X * f.comp (C 2 * X)
    T (T (1 + X + X ^ 3)) = 128 * X ^ 5 + 8 * X ^ 3 + 2 * X ^ 2 := by
  intro T
  simp only [T, mul_comp, add_comp, one_comp, X_comp, pow_comp, C_comp]
  simp only [C_ofNat]
  ring

#print axioms ore_extension_isNoetherianRing_of_automorphism
#print axioms ore_extension_exists_iff_sigma_ring_map_and_delta_sigma_derivation
#print axioms ore_extension_degrees_add_and_isDomain
