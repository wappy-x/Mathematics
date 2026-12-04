-- Local rings and Krull-Schmidt: Fitting's lemma, the local endomorphism ring of an indecomposable module of finite length, and the uniqueness of its splitting into indecomposable pieces up to order and isomorphism.
import Mathlib.RingTheory.FiniteLength
import Mathlib.RingTheory.Length
import Mathlib.RingTheory.LocalRing.Defs
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Data.ZMod.Basic
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.RingTheory.LocalRing.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Set.Function
import Mathlib.Tactic.NoncommRing

/-- A module is indecomposable when it is not 0 and is not `A ⊕ B` with both `A` and `B` nonzero:
whenever two submodules `A` and `B` split it (`IsCompl A B`), one of them is 0. Mathlib has no
module version of this notion, so the card's definition is written out here. -/
def IsIndecomposableModule (R M : Type*) [Ring R] [AddCommGroup M] [Module R M] : Prop :=
  Nontrivial M ∧ ∀ A B : Submodule R M, IsCompl A B → A = ⊥ ∨ B = ⊥

theorem ks_chain_stops {α : Type*} (g : ℕ → α) (h : α → ℕ∞) (L : ℕ) (hb : ∀ k, h (g k) ≤ L)
    (hs : ∀ k, g k = g (k + 1) ∨ h (g k) + 1 ≤ h (g (k + 1))) : ∃ k ≤ L, g k = g (k + 1) := by
  by_contra H
  push Not at H
  have key : ∀ k ≤ L + 1, (k : ℕ∞) ≤ h (g k) := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      have h1 := ih (by omega)
      rcases hs k with h2 | h2
      · exact absurd h2 (H k (by omega))
      · calc ((k + 1 : ℕ) : ℕ∞) = (k : ℕ∞) + 1 := by push_cast; rfl
          _ ≤ h (g k) + 1 := by gcongr
          _ ≤ _ := h2
  have := (key (L + 1) le_rfl).trans (hb (L + 1))
  norm_cast at this
  omega

theorem ks_ker_stable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M] (f : Module.End R M)
    (k : ℕ) (h : LinearMap.ker (f ^ k) = LinearMap.ker (f ^ (k + 1))) :
    ∀ m, k ≤ m → LinearMap.ker (f ^ m) = LinearMap.ker (f ^ k) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    apply le_antisymm
    · intro x hx
      rw [LinearMap.mem_ker] at hx
      have : f x ∈ LinearMap.ker (f ^ k) := by
        rw [← ih, LinearMap.mem_ker, ← Module.End.mul_apply, ← pow_succ]; exact hx
      rw [LinearMap.mem_ker, ← Module.End.mul_apply, ← pow_succ] at this
      rw [h]; exact this
    · intro x hx
      rw [LinearMap.mem_ker] at hx ⊢
      rw [pow_succ', Module.End.mul_apply]
      have : x ∈ LinearMap.ker (f ^ m) := by rw [ih]; exact hx
      rw [LinearMap.mem_ker] at this
      rw [this, map_zero]

theorem ks_range_stable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M] (f : Module.End R M)
    (k : ℕ) (h : LinearMap.range (f ^ k) = LinearMap.range (f ^ (k + 1))) :
    ∀ m, k ≤ m → LinearMap.range (f ^ m) = LinearMap.range (f ^ k) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    apply le_antisymm
    · rintro _ ⟨y, rfl⟩
      rw [← ih, pow_succ, Module.End.mul_apply]
      exact LinearMap.mem_range_self _ _
    · intro x hx
      rw [h] at hx
      obtain ⟨y, rfl⟩ := hx
      have : (f ^ k) y ∈ LinearMap.range (f ^ m) := by rw [ih]; exact LinearMap.mem_range_self _ _
      obtain ⟨z, hz⟩ := this
      refine ⟨z, ?_⟩
      rw [pow_succ', Module.End.mul_apply, hz, ← Module.End.mul_apply, ← pow_succ']

theorem ks_stable_of_length {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (f : Module.End R M) (n : ℕ) (hn : Module.length R M ≤ n) :
    ∀ m, n ≤ m → LinearMap.ker (f ^ m) = LinearMap.ker (f ^ n) ∧
      LinearMap.range (f ^ m) = LinearMap.range (f ^ n) := by
  obtain ⟨k1, hk1, hk1'⟩ := ks_chain_stops (fun k => LinearMap.ker (f ^ k)) Order.height n
    (fun k => (Order.height_mono le_top).trans (by rw [← Module.length_eq_height]; exact hn))
    (fun k => by
      by_cases hk : LinearMap.ker (f ^ k) = LinearMap.ker (f ^ (k + 1))
      · exact Or.inl hk
      · right
        apply Order.height_add_one_le
        refine lt_of_le_of_ne ?_ hk
        intro x hx
        rw [LinearMap.mem_ker] at hx ⊢
        rw [pow_succ', Module.End.mul_apply, hx, map_zero])
  obtain ⟨k2, hk2, hk2'⟩ := ks_chain_stops (fun k => LinearMap.range (f ^ k)) Order.coheight n
    (fun k => (Order.coheight_anti bot_le).trans (by rw [← Module.length_eq_coheight]; exact hn))
    (fun k => by
      by_cases hk : LinearMap.range (f ^ k) = LinearMap.range (f ^ (k + 1))
      · exact Or.inl hk
      · right
        apply Order.coheight_add_one_le
        refine lt_of_le_of_ne ?_ (Ne.symm hk)
        rintro _ ⟨y, rfl⟩
        rw [pow_succ, Module.End.mul_apply]
        exact LinearMap.mem_range_self _ _)
  intro m hm
  exact ⟨(ks_ker_stable f k1 hk1' m (by omega)).trans (ks_ker_stable f k1 hk1' n hk1).symm,
    (ks_range_stable f k2 hk2' m (by omega)).trans (ks_range_stable f k2 hk2' n hk2).symm⟩

theorem ks_fitting {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) (f : Module.End R M) (n : ℕ) (hn : Module.length R M ≤ n) :
    IsCompl (LinearMap.ker (f ^ n)) (LinearMap.range (f ^ n)) ∧
    (∃ h : ∀ x ∈ LinearMap.ker (f ^ n), f x ∈ LinearMap.ker (f ^ n), IsNilpotent (f.restrict h)) ∧
    (∃ h : ∀ x ∈ LinearMap.range (f ^ n), f x ∈ LinearMap.range (f ^ n), IsUnit (f.restrict h)) := by
  obtain ⟨hN, hA⟩ := isFiniteLength_iff_isNoetherian_isArtinian.mp hM
  have hst := ks_stable_of_length f n hn
  have hc : IsCompl (LinearMap.ker (f ^ n)) (LinearMap.range (f ^ n)) := by
    obtain ⟨N, hN'⟩ := Filter.eventually_atTop.mp f.eventually_isCompl_ker_pow_range_pow
    have := hN' (max N n) (le_max_left _ _)
    rwa [(hst _ (le_max_right _ _)).1, (hst _ (le_max_right _ _)).2] at this
  have hk : ∀ x ∈ LinearMap.ker (f ^ n), f x ∈ LinearMap.ker (f ^ n) := by
    intro x hx
    rw [LinearMap.mem_ker] at hx ⊢
    rw [← Module.End.mul_apply, ← pow_succ, pow_succ', Module.End.mul_apply, hx, map_zero]
  have hr : ∀ x ∈ LinearMap.range (f ^ n), f x ∈ LinearMap.range (f ^ n) := by
    rintro _ ⟨y, rfl⟩
    rw [← Module.End.mul_apply, ← pow_succ', pow_succ, Module.End.mul_apply]
    exact LinearMap.mem_range_self _ _
  refine ⟨hc, ⟨hk, ⟨n, ?_⟩⟩, ⟨hr, ?_⟩⟩
  · ext ⟨x, hx⟩
    rw [Module.End.pow_restrict]
    simpa using hx
  · rw [Module.End.isUnit_iff]
    constructor
    · rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
      have hxy' : f x = f y := congrArg Subtype.val hxy
      have h1 : x - y ∈ LinearMap.ker (f ^ n) := by
        rw [← (hst (n + 1) (by omega)).1, LinearMap.mem_ker, pow_succ, Module.End.mul_apply,
          map_sub, hxy', sub_self, map_zero]
      have h2 : x - y ∈ LinearMap.range (f ^ n) := Submodule.sub_mem _ hx hy
      have := hc.disjoint.le_bot ⟨h1, h2⟩
      rw [Submodule.mem_bot, sub_eq_zero] at this
      exact Subtype.ext this
    · rintro ⟨x, hx⟩
      rw [← (hst (n + 1) (by omega)).2] at hx
      obtain ⟨y, rfl⟩ := hx
      refine ⟨⟨(f ^ n) y, LinearMap.mem_range_self _ _⟩, ?_⟩
      apply Subtype.ext
      simp only [LinearMap.restrict_apply]
      rw [pow_succ', Module.End.mul_apply]


theorem ks_unit_or_nilpotent {R M : Type*} [Ring R] [AddCommGroup M]
    [Module R M] (hM : IsFiniteLength R M) (hind : IsIndecomposableModule R M)
    (f : Module.End R M) : IsUnit f ∨ IsNilpotent f := by
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp (Module.length_ne_top_iff.mpr hM)
  have hn' : Module.length R M ≤ ((n + 1 : ℕ) : ℕ∞) := by
    rw [← hn]; exact_mod_cast Nat.le_succ n
  obtain ⟨hc, -, -⟩ := ks_fitting hM f (n + 1) hn'
  rcases hind.2 _ _ hc with h | h
  · left
    rw [← isUnit_pow_iff (n := n + 1) (by omega), Module.End.isUnit_iff]
    refine ⟨LinearMap.ker_eq_bot.mp h, LinearMap.range_eq_top.mp ?_⟩
    have := hc.codisjoint.eq_top
    rwa [h, bot_sup_eq] at this
  · right
    exact ⟨n + 1, LinearMap.range_eq_bot.mp h⟩

theorem ks_end_local {R M : Type*} [Ring R] [AddCommGroup M]
    [Module R M] (hM : IsFiniteLength R M) (hind : IsIndecomposableModule R M) :
    IsLocalRing (Module.End R M) ∧
    ∀ f g : Module.End R M, ¬ IsUnit f → ¬ IsUnit g → ¬ IsUnit (f + g) := by
  have := hind.1
  have hloc : IsLocalRing (Module.End R M) := by
    apply IsLocalRing.of_isUnit_or_isUnit_one_sub_self
    intro f
    rcases ks_unit_or_nilpotent hM hind f with h | h
    · exact Or.inl h
    · exact Or.inr h.isUnit_one_sub
  exact ⟨hloc, fun f g hf hg => IsLocalRing.nonunits_add hf hg⟩

set_option linter.unusedSimpArgs false in
theorem ks_conj_identities {E : Type*} [Ring E] (e c f u z z' : E)
    (hee : e * e = e) (hcc : c * c = c) (hec : e * c = 0) (hce : c * e = 0)
    (hff : f * f = f) (hfc : f * c = f - f * e) (hcf : c * f = f - e * f)
    (hue : u * e = u) (heu : e * u = u) (hufe : u * (f * e) = e) (hefu : e * (f * u) = e)
    (hfuf : f * (u * f) = f)
    (hz : z = u * f + (c - c * f * u) * (e + c - f)) (hz' : z' = f * e + (e + c - f) * c) :
    z' * z = e + c ∧ z * z' = e + c ∧ z * f = e * z ∧ z * (e + c) = z ∧ (e + c) * z' = z' ∧
      z' * (e + c) = z' ∧ (e + c) * z = z := by
  have huc : u * c = 0 := by rw [← hue, mul_assoc, hec, mul_zero]
  have hcu : c * u = 0 := by rw [← heu, ← mul_assoc, hce, zero_mul]
  have hufu : u * (f * u) = u := by
    calc u * (f * u) = u * (f * (e * u)) := by rw [heu]
      _ = (u * (f * e)) * u := by simp only [mul_assoc]
      _ = u := by rw [hufe, heu]
  have x1 : ∀ x, e * (e * x) = e * x := fun x => by rw [← mul_assoc, hee]
  have x2 : ∀ x, c * (c * x) = c * x := fun x => by rw [← mul_assoc, hcc]
  have x3 : ∀ x, e * (c * x) = 0 := fun x => by rw [← mul_assoc, hec, zero_mul]
  have x4 : ∀ x, c * (e * x) = 0 := fun x => by rw [← mul_assoc, hce, zero_mul]
  have x5 : ∀ x, f * (f * x) = f * x := fun x => by rw [← mul_assoc, hff]
  have x6 : ∀ x, f * (c * x) = f * x - f * (e * x) := fun x => by
    rw [← mul_assoc, hfc, sub_mul, mul_assoc]
  have x7 : ∀ x, c * (f * x) = f * x - e * (f * x) := fun x => by
    rw [← mul_assoc, hcf, sub_mul, mul_assoc]
  have x8 : ∀ x, u * (e * x) = u * x := fun x => by rw [← mul_assoc, hue]
  have x9 : ∀ x, e * (u * x) = u * x := fun x => by rw [← mul_assoc, heu]
  have x10 : ∀ x, u * (f * (e * x)) = e * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc u, hufe]
  have x11 : ∀ x, e * (f * (u * x)) = e * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc e, hefu]
  have x12 : ∀ x, f * (u * (f * x)) = f * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc f, hfuf]
  have x13 : ∀ x, u * (c * x) = 0 := fun x => by rw [← mul_assoc, huc, zero_mul]
  have x14 : ∀ x, c * (u * x) = 0 := fun x => by rw [← mul_assoc, hcu, zero_mul]
  have x15 : ∀ x, u * (f * (u * x)) = u * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc u, hufu]
  subst hz hz'
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp only [mul_add, add_mul, mul_sub, sub_mul, mul_assoc, hee, hcc, hec, hce, hff, hfc, hcf,
      hue, heu, hufe, hefu, hfuf, huc, hcu, hufu, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12,
      x13, x14, x15, mul_zero, zero_mul]
    try abel

/-- `x` is a unit of the corner ring `e E e`. -/
def KSCU {E : Type*} [Ring E] (e x : E) : Prop :=
  ∃ v, e * v = v ∧ v * e = v ∧ v * x = e ∧ x * v = e

/-- The corner ring `e E e` is nonzero and its non-units are closed under addition. -/
def KSLoc {E : Type*} [Ring E] (e : E) : Prop :=
  e ≠ 0 ∧ ∀ x y, e * x = x → x * e = x → e * y = y → y * e = y →
    ¬ KSCU e x → ¬ KSCU e y → ¬ KSCU e (x + y)

/-- `f` is nonzero and `f E f` has no idempotent besides `0` and `f`. -/
def KSPrim {E : Type*} [Ring E] (f : E) : Prop :=
  f ≠ 0 ∧ ∀ g, g * g = g → f * g = g → g * f = g → g = 0 ∨ g = f

/-- Isomorphic idempotents. -/
def KSIso {E : Type*} [Ring E] (e f : E) : Prop :=
  ∃ a b, f * a = a ∧ a * e = a ∧ e * b = b ∧ b * f = b ∧ b * a = e ∧ a * b = f

theorem ks_iso_trans {E : Type*} [Ring E] {e f g : E} (h1 : KSIso e f) (h2 : KSIso f g) :
    KSIso e g := by
  obtain ⟨a, b, h1a, h2a, h1b, h2b, hba, hab⟩ := h1
  obtain ⟨a', b', h1a', h2a', h1b', h2b', hba', hab'⟩ := h2
  refine ⟨a' * a, b * b', ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← mul_assoc, h1a']
  · rw [mul_assoc, h2a]
  · rw [← mul_assoc, h1b]
  · rw [mul_assoc, h2b']
  · rw [mul_assoc, ← mul_assoc b' a' a, hba', ← mul_assoc, h2b, hba]
  · rw [mul_assoc, ← mul_assoc a b b', hab, ← mul_assoc, h2a', hab']

theorem ks_loc_sum {E : Type*} [Ring E] {κ : Type*} [DecidableEq κ] (e : E) (he : e * e = e)
    (hL : KSLoc e) (s : Finset κ) (x : κ → E) (hx1 : ∀ k ∈ s, e * x k = x k)
    (hx2 : ∀ k ∈ s, x k * e = x k) (hs : ∑ k ∈ s, x k = e) : ∃ k ∈ s, KSCU e (x k) := by
  by_contra H
  push Not at H
  have key : ∀ t ⊆ s, e * (∑ k ∈ t, x k) = ∑ k ∈ t, x k ∧ (∑ k ∈ t, x k) * e = ∑ k ∈ t, x k ∧
      ¬ KSCU e (∑ k ∈ t, x k) := by
    intro t
    induction t using Finset.induction_on with
    | empty =>
      intro _
      simp only [Finset.sum_empty, mul_zero, zero_mul, true_and]
      rintro ⟨v, -, -, hv, -⟩
      rw [mul_zero] at hv
      exact hL.1 hv.symm
    | insert k t hk ih =>
      intro hts
      rw [Finset.insert_subset_iff] at hts
      obtain ⟨h1, h2, h3⟩ := ih hts.2
      rw [Finset.sum_insert hk]
      exact ⟨by rw [mul_add, hx1 k hts.1, h1], by rw [add_mul, hx2 k hts.1, h2],
        hL.2 _ _ (hx1 k hts.1) (hx2 k hts.1) h1 h2 (H k hts.1) h3⟩
  have := (key s le_rfl).2.2
  rw [hs] at this
  exact this ⟨e, he, he, he, he⟩

theorem ks_sum_mul_mem {E : Type*} [Ring E] {ι : Type*} (e : ι → E) (s : Finset ι)
    (hid : ∀ i ∈ s, e i * e i = e i) (horth : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0)
    (k : ι) (hk : k ∈ s) : e k * (∑ i ∈ s, e i) = e k ∧ (∑ i ∈ s, e i) * e k = e k := by
  constructor
  · rw [Finset.mul_sum, Finset.sum_eq_single k (fun i hi hik => horth k hk i hi (Ne.symm hik))
      (fun h => absurd hk h), hid k hk]
  · rw [Finset.sum_mul, Finset.sum_eq_single k (fun i hi hik => horth i hi k hk hik)
      (fun h => absurd hk h), hid k hk]

theorem ks_sum_idem {E : Type*} [Ring E] {ι : Type*} (e : ι → E) (s : Finset ι)
    (hid : ∀ i ∈ s, e i * e i = e i) (horth : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0) :
    (∑ i ∈ s, e i) * (∑ i ∈ s, e i) = ∑ i ∈ s, e i := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k hk => (ks_sum_mul_mem e s hid horth k hk).2

theorem ks_ring {E : Type*} [Ring E] {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] [Nonempty κ]
    (e : ι → E) (s : Finset ι) :
    ∀ (f : κ → E) (s' : Finset κ),
    (∀ i ∈ s, e i * e i = e i) → (∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0) →
    (∀ i ∈ s, KSLoc (e i)) →
    (∀ k ∈ s', f k * f k = f k) → (∀ k ∈ s', ∀ l ∈ s', k ≠ l → f k * f l = 0) →
    (∀ k ∈ s', KSPrim (f k)) →
    ∑ i ∈ s, e i = ∑ k ∈ s', f k →
    ∃ σ : ι → κ, Set.BijOn σ s s' ∧ ∀ i ∈ s, KSIso (e i) (f (σ i)) := by
  induction s using Finset.induction_on with
  | empty =>
    intro f s' _ _ _ hfi hfo hfp hsum
    have hs' : s' = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro k hk
      apply (hfp k hk).1
      rw [← (ks_sum_mul_mem f s' hfi hfo k hk).1, ← hsum, Finset.sum_empty, mul_zero]
    subst hs'
    exact ⟨fun _ => Classical.arbitrary κ, by simp, by simp⟩
  | insert i₀ s hi₀ ih =>
    intro f s' hei heo hel hfi hfo hfp hsum
    have hi₀m : i₀ ∈ insert i₀ s := Finset.mem_insert_self _ _
    have hei' : ∀ i ∈ s, e i * e i = e i := fun i hi => hei i (Finset.mem_insert_of_mem hi)
    have heo' : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0 := fun i hi j hj =>
      heo i (Finset.mem_insert_of_mem hi) j (Finset.mem_insert_of_mem hj)
    have hel' : ∀ i ∈ s, KSLoc (e i) := fun i hi => hel i (Finset.mem_insert_of_mem hi)
    set e₀ := e i₀ with he₀def
    set c := ∑ i ∈ s, e i with hcdef
    have hee : e₀ * e₀ = e₀ := hei i₀ hi₀m
    have hcc : c * c = c := ks_sum_idem e s hei' heo'
    have hec : e₀ * c = 0 := by
      rw [Finset.mul_sum]
      exact Finset.sum_eq_zero fun i hi =>
        heo i₀ hi₀m i (Finset.mem_insert_of_mem hi) (by rintro rfl; exact hi₀ hi)
    have hce : c * e₀ = 0 := by
      rw [Finset.sum_mul]
      exact Finset.sum_eq_zero fun i hi =>
        heo i (Finset.mem_insert_of_mem hi) i₀ hi₀m (by rintro rfl; exact hi₀ hi)
    rw [Finset.sum_insert hi₀] at hsum
    have hsplit : ∑ k ∈ s', e₀ * f k * e₀ = e₀ := by
      rw [← Finset.sum_mul, ← Finset.mul_sum, ← hsum, mul_add, hee, hec, add_zero, hee]
    obtain ⟨j, hj, v, heu, hue, hv3, hv4⟩ := ks_loc_sum e₀ hee (hel i₀ hi₀m) s'
      (fun k => e₀ * f k * e₀) (fun k _ => by rw [← mul_assoc, ← mul_assoc, hee])
      (fun k _ => by rw [mul_assoc, hee]) hsplit
    set F := f j with hFdef
    set d := ∑ k ∈ s'.erase j, f k with hddef
    have htF : F + d = e₀ + c := by rw [hsum, Finset.add_sum_erase _ _ hj]
    have hFF : F * F = F := hfi j hj
    have hFd : F * d = 0 := by
      rw [Finset.mul_sum]
      exact Finset.sum_eq_zero fun k hk =>
        hfo j hj k (Finset.mem_of_mem_erase hk) (Finset.ne_of_mem_erase hk).symm
    have hdF : d * F = 0 := by
      rw [Finset.sum_mul]
      exact Finset.sum_eq_zero fun k hk =>
        hfo k (Finset.mem_of_mem_erase hk) j hj (Finset.ne_of_mem_erase hk)
    have hfc : F * c = F - F * e₀ := by
      have : F * (F + d) = F := by rw [mul_add, hFF, hFd, add_zero]
      rw [htF, mul_add] at this
      rw [eq_sub_iff_add_eq, add_comm]; exact this
    have hcf : c * F = F - e₀ * F := by
      have : (F + d) * F = F := by rw [add_mul, hFF, hdF, add_zero]
      rw [htF, add_mul] at this
      rw [eq_sub_iff_add_eq, add_comm]; exact this
    have hufe : v * (F * e₀) = e₀ := by
      have := hv3
      rwa [mul_assoc e₀, ← mul_assoc v e₀, hue] at this
    have hefu : e₀ * (F * v) = e₀ := by
      have := hv4
      rwa [mul_assoc (e₀ * F) e₀ v, heu, mul_assoc] at this
    have hufu : v * (F * v) = v := by
      calc v * (F * v) = v * (F * (e₀ * v)) := by rw [heu]
        _ = (v * (F * e₀)) * v := by simp only [mul_assoc]
        _ = v := by rw [hufe, heu]
    have hfuf : F * (v * F) = F := by
      have hgg : F * v * F * (F * v * F) = F * v * F := by
        calc F * v * F * (F * v * F) = F * (v * (F * F) * v) * F := by simp only [mul_assoc]
          _ = F * v * F := by rw [hFF, mul_assoc v F v, hufu]
      have hg1 : F * (F * v * F) = F * v * F := by rw [← mul_assoc, ← mul_assoc, hFF]
      have hg2 : F * v * F * F = F * v * F := by rw [mul_assoc, hFF]
      rcases (hfp j hj).2 _ hgg hg1 hg2 with h | h
      · exfalso
        apply (hel i₀ hi₀m).1
        calc e₀ = v * (F * v * F) * e₀ := by
              calc e₀ = v * (F * e₀) := hufe.symm
                _ = v * (F * v) * (F * e₀) := by rw [hufu]
                _ = v * (F * v * F) * e₀ := by simp only [mul_assoc]
          _ = 0 := by rw [h, mul_zero, zero_mul]
      · rw [← mul_assoc, h]
    set t := e₀ + c with htdef
    set z := v * F + (c - c * F * v) * (e₀ + c - F) with hzdef
    set z' := F * e₀ + (e₀ + c - F) * c with hz'def
    obtain ⟨hz'z, hzz', hzF, hzt, htz', hz't, htz⟩ := ks_conj_identities e₀ c F v z z' hee hcc
      hec hce hFF hfc hcf hue heu hufe hefu hfuf rfl rfl
    have hft : ∀ k ∈ s', f k * t = f k ∧ t * f k = f k := by
      intro k hk; rw [hsum]; exact ks_sum_mul_mem f s' hfi hfo k hk
    have het : e₀ * t = e₀ := by rw [htdef, mul_add, hee, hec, add_zero]
    set f' : κ → E := fun k => z * f k * z' with hf'def
    have hf'i : ∀ k ∈ s'.erase j, f' k * f' k = f' k := by
      intro k hk
      have hk' := Finset.mem_of_mem_erase hk
      calc f' k * f' k = z * (f k * ((z' * z) * f k)) * z' := by simp only [hf'def, mul_assoc]
        _ = f' k := by rw [hz'z, (hft k hk').2, hfi k hk']
    have hf'o : ∀ k ∈ s'.erase j, ∀ l ∈ s'.erase j, k ≠ l → f' k * f' l = 0 := by
      intro k hk l hl hkl
      have hk' := Finset.mem_of_mem_erase hk
      have hl' := Finset.mem_of_mem_erase hl
      calc f' k * f' l = z * (f k * ((z' * z) * f l)) * z' := by simp only [hf'def, mul_assoc]
        _ = 0 := by rw [hz'z, (hft l hl').2, hfo k hk' l hl' hkl, mul_zero, zero_mul]
    have hf'p : ∀ k ∈ s'.erase j, KSPrim (f' k) := by
      intro k hk
      have hk' := Finset.mem_of_mem_erase hk
      obtain ⟨hft1, hft2⟩ := hft k hk'
      refine ⟨fun h0 => (hfp k hk').1 ?_, fun g hgg hg1 hg2 => ?_⟩
      · calc f k = (z' * z) * f k * (z' * z) := by rw [hz'z, hft2, hft1]
          _ = z' * (z * f k * z') * z := by simp only [mul_assoc]
          _ = 0 := by
            have h0' : z * f k * z' = 0 := h0
            rw [h0', mul_zero, zero_mul]
      · set h := z' * g * z with hhdef
        have hgt : g * t = g := by
          have hz't' : z' * t = z' := hz't
          rw [← hg2]
          simp only [hf'def, mul_assoc, hz't']
        have hh : h * h = h := by
          calc h * h = z' * (g * ((z * z') * g)) * z := by simp only [hhdef, mul_assoc]
            _ = h := by rw [hzz', ← htdef, ← mul_assoc g t g, hgt, hgg, hhdef, mul_assoc]
        have hfh : f k * h = h := by
          symm
          calc h = z' * (f' k * g) * z := by rw [hg1]
            _ = (z' * z) * f k * (z' * g * z) := by simp only [hf'def, mul_assoc]
            _ = f k * h := by rw [hz'z, hft2]
        have hhf : h * f k = h := by
          symm
          calc h = z' * (g * f' k) * z := by rw [hg2]
            _ = (z' * g * z) * f k * (z' * z) := by simp only [hf'def, mul_assoc]
            _ = h * f k := by rw [hz'z, mul_assoc, hft1]
        have hg : g = z * f k * h * f k * z' := by
          calc g = f' k * g * f' k := by rw [mul_assoc, hg2, hg1]
            _ = z * f k * h * f k * z' := by simp only [hf'def, hhdef, mul_assoc]
        rcases (hfp k hk').2 h hh hfh hhf with h0 | h0
        · left; rw [hg, h0]; simp
        · right
          rw [hg, h0, mul_assoc z (f k) (f k), hfi k hk', mul_assoc z (f k) (f k), hfi k hk']
    have hf'iso : ∀ k ∈ s'.erase j, KSIso (f' k) (f k) := by
      intro k hk
      have hk' := Finset.mem_of_mem_erase hk
      obtain ⟨hft1, hft2⟩ := hft k hk'
      have hff := hfi k hk'
      refine ⟨f k * z', z * f k, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [← mul_assoc, hff]
      · calc f k * z' * f' k = f k * ((z' * z) * f k) * z' := by simp only [hf'def, mul_assoc]
          _ = f k * z' := by rw [hz'z, hft2, hff]
      · calc f' k * (z * f k) = z * (f k * ((z' * z) * f k)) := by simp only [hf'def, mul_assoc]
          _ = z * f k := by rw [hz'z, hft2, hff]
      · rw [mul_assoc, hff]
      · calc z * f k * (f k * z') = z * (f k * f k) * z' := by simp only [mul_assoc]
          _ = f' k := by rw [hff]
      · calc f k * z' * (z * f k) = f k * ((z' * z) * f k) := by simp only [mul_assoc]
          _ = f k := by rw [hz'z, hft2, hff]
    have hsum' : ∑ i ∈ s, e i = ∑ k ∈ s'.erase j, f' k := by
      have hd : d = t - F := by rw [← htF]; abel
      calc ∑ i ∈ s, e i = t - e₀ := by rw [htdef]; abel
        _ = z * z' - e₀ * (z * z') := by rw [hzz', het]
        _ = z * d * z' := by rw [hd, mul_sub, sub_mul, hzt, ← mul_assoc, hzF]
        _ = ∑ k ∈ s'.erase j, f' k := by
          rw [hddef, Finset.mul_sum, Finset.sum_mul]
    obtain ⟨σ₀, hσ₀, hσ₀iso⟩ := ih f' (s'.erase j) hei' heo' hel' hf'i hf'o hf'p hsum'
    have hiso₀ : KSIso e₀ F := by
      refine ⟨F * e₀, v * F, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [← mul_assoc, hFF]
      · rw [mul_assoc, hee]
      · rw [← mul_assoc, heu]
      · rw [mul_assoc, hFF]
      · rw [mul_assoc, ← mul_assoc F F e₀, hFF, hufe]
      · rw [mul_assoc, ← mul_assoc e₀ v F, heu, hfuf]
    refine ⟨Function.update σ₀ i₀ j, ?_, ?_⟩
    · have h1 : Set.BijOn (Function.update σ₀ i₀ j) s (s'.erase j) := by
        refine hσ₀.congr fun i hi => ?_
        rw [Function.update_of_ne (by rintro rfl; exact hi₀ hi)]
      have h2 := h1.insert (a := i₀) (by rw [Function.update_self]; simp)
      rw [Function.update_self] at h2
      rw [Finset.coe_insert, ← Finset.insert_erase hj, Finset.coe_insert]
      exact h2
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi'
      · rw [Function.update_self]; exact hiso₀
      · rw [Function.update_of_ne (by intro h; subst h; exact hi₀ hi')]
        have hm := hσ₀.mapsTo hi'
        exact ks_iso_trans (hσ₀iso i hi') (hf'iso _ hm)

/-- The projection onto the `i`-th piece of an internal direct sum. -/
noncomputable def ksProj {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) : Module.End R M :=
  (A i).subtype ∘ₗ (DirectSum.component R ι (fun i => A i) i) ∘ₗ
    (LinearEquiv.ofBijective (DirectSum.coeLinearMap A) hA).symm.toLinearMap

theorem ksProj_apply {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) (x : M) :
    ksProj A hA i x = (((LinearEquiv.ofBijective (DirectSum.coeLinearMap A) hA).symm x) i : M) :=
  rfl

theorem ksProj_mem {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) (x : M) :
    ksProj A hA i x ∈ A i := by
  rw [ksProj_apply]; exact Subtype.property _

theorem ksProj_of_mem {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) {x : M} (hx : x ∈ A i) :
    ksProj A hA i x = x := by
  rw [ksProj_apply, hA.ofBijective_coeLinearMap_of_mem hx]

theorem ksProj_of_mem_ne {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) {i j : ι} (hij : j ≠ i) {x : M}
    (hx : x ∈ A j) : ksProj A hA i x = 0 := by
  rw [ksProj_apply, hA.ofBijective_coeLinearMap_of_mem_ne hij hx]; rfl

theorem ksProj_idem {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) :
    ksProj A hA i * ksProj A hA i = ksProj A hA i := by
  ext x
  exact ksProj_of_mem A hA i (ksProj_mem A hA i x)

theorem ksProj_orth {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i j : ι) (hij : i ≠ j) :
    ksProj A hA i * ksProj A hA j = 0 := by
  ext x
  exact ksProj_of_mem_ne A hA (Ne.symm hij) (ksProj_mem A hA j x)

theorem ksProj_sum {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    [Fintype ι] (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) :
    ∑ i, ksProj A hA i = 1 := by
  ext x
  rw [LinearMap.sum_apply, Module.End.one_apply]
  have hx : x ∈ ⨆ i, A i := by rw [hA.submodule_iSup_eq_top]; trivial
  refine Submodule.iSup_induction A (motive := fun x => ∑ i, ksProj A hA i x = x) hx ?_ ?_ ?_
  · intro j y hy
    rw [Finset.sum_eq_single j (fun i _ hij => ksProj_of_mem_ne A hA (Ne.symm hij) hy)
      (fun h => absurd (Finset.mem_univ j) h), ksProj_of_mem A hA j hy]
  · simp
  · intro y z hy hz
    simp only [map_add, Finset.sum_add_distrib, hy, hz]

theorem ks_iso_of_proj {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (N N' : Submodule R M) (e f a b : Module.End R M)
    (hfm : ∀ x, f x ∈ N') (hb : ∀ x, e x ∈ N) (heN : ∀ x ∈ N, e x = x) (hfN : ∀ x ∈ N', f x = x)
    (h1a : f * a = a) (h1b : e * b = b) (hba : b * a = e) (hab : a * b = f) :
    Nonempty (N ≃ₗ[R] N') := by
  have ha : ∀ x, a x ∈ N' := fun x => by rw [← h1a, Module.End.mul_apply]; exact hfm _
  have hb' : ∀ x, b x ∈ N := fun x => by rw [← h1b, Module.End.mul_apply]; exact hb _
  refine ⟨LinearEquiv.ofLinearMap (LinearMap.codRestrict N' (a ∘ₗ N.subtype) fun x => ha _)
    (LinearMap.codRestrict N (b ∘ₗ N'.subtype) fun x => hb' _) ?_ ?_⟩
  · ext ⟨x, hx⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.codRestrict_apply,
      Submodule.coe_subtype, LinearMap.id_coe, id_eq]
    rw [← Module.End.mul_apply, hab, hfN x hx]
  · ext ⟨x, hx⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.codRestrict_apply,
      Submodule.coe_subtype, LinearMap.id_coe, id_eq]
    rw [← Module.End.mul_apply, hba, heN x hx]

theorem ks_loc_of_proj {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (N : Submodule R M) (e : Module.End R M) (hem : ∀ x, e x ∈ N) (heN : ∀ x ∈ N, e x = x)
    (hnt : Nontrivial N)
    (hadd : ∀ φ ψ : Module.End R N, ¬ IsUnit φ → ¬ IsUnit ψ → ¬ IsUnit (φ + ψ)) : KSLoc e := by
  set π : M →ₗ[R] N := LinearMap.codRestrict N e hem with hπdef
  set ι : N →ₗ[R] M := N.subtype with hιdef
  have hιπ : ∀ z, ι (π z) = e z := fun _ => rfl
  have hπι : ∀ n, π (ι n) = n := fun n => Subtype.ext (heN n n.2)
  have hee : ∀ z, e (e z) = e z := fun z => heN _ (hem z)
  set Ψ : Module.End R M → Module.End R N := fun p => π ∘ₗ p ∘ₗ ι with hΨdef
  have hΨapp : ∀ p n, Ψ p n = π (p (ι n)) := fun _ _ => rfl
  have hΨmul : ∀ p q : Module.End R M, p * e = p → Ψ p * Ψ q = Ψ (p * q) := by
    intro p q hp
    refine LinearMap.ext fun n => ?_
    rw [Module.End.mul_apply, hΨapp, hΨapp, hΨapp, hιπ, ← Module.End.mul_apply p e, hp,
      Module.End.mul_apply]
  have hΨe : Ψ e = 1 := by
    refine LinearMap.ext fun n => ?_
    rw [hΨapp, Module.End.one_apply, ← hιπ, hπι, hπι]
  have hΨadd : ∀ p q, Ψ (p + q) = Ψ p + Ψ q := by
    intro p q
    refine LinearMap.ext fun n => ?_
    rw [LinearMap.add_apply, hΨapp, hΨapp, hΨapp, LinearMap.add_apply, map_add]
  have hcu : ∀ p : Module.End R M, e * p = p → p * e = p → IsUnit (Ψ p) → KSCU e p := by
    intro p hp1 hp2 hu
    set φ := (↑hu.unit⁻¹ : Module.End R N) with hφdef
    have hφ1 : φ * Ψ p = 1 := hu.val_inv_mul
    have hφ2 : Ψ p * φ = 1 := hu.mul_val_inv
    refine ⟨ι ∘ₗ φ ∘ₗ π, ?_, ?_, ?_, ?_⟩
    · refine LinearMap.ext fun z => ?_
      exact heN _ (φ (π z)).2
    · refine LinearMap.ext fun z => ?_
      show ι (φ (π (e z))) = ι (φ (π z))
      congr 2
      exact Subtype.ext (hee z)
    · refine LinearMap.ext fun z => ?_
      show ι (φ (π (p z))) = e z
      have : p z = p (ι (π z)) := by rw [hιπ, ← Module.End.mul_apply, hp2]
      rw [this, ← hΨapp, ← Module.End.mul_apply φ, hφ1, Module.End.one_apply, hιπ]
    · refine LinearMap.ext fun z => ?_
      show p (ι (φ (π z))) = e z
      rw [← hp1, Module.End.mul_apply, ← hιπ, ← hΨapp, ← Module.End.mul_apply (Ψ p), hφ2,
        Module.End.one_apply, hιπ]
  refine ⟨?_, ?_⟩
  · intro h0
    obtain ⟨n, hn⟩ := exists_ne (0 : N)
    apply hn
    apply Subtype.ext
    rw [← heN n n.2, h0, LinearMap.zero_apply]
    rfl
  · intro x y hx1 hx2 hy1 hy2 hx hy hxy
    obtain ⟨w, hw1, hw2, hw3, hw4⟩ := hxy
    have hxy2 : (x + y) * e = x + y := by rw [add_mul, hx2, hy2]
    have hunit : IsUnit (Ψ x + Ψ y) := by
      rw [← hΨadd]
      exact ⟨⟨Ψ (x + y), Ψ w, by rw [hΨmul _ _ hxy2, hw4, hΨe],
        by rw [hΨmul _ _ hw2, hw3, hΨe]⟩, rfl⟩
    by_cases hux : IsUnit (Ψ x)
    · exact hx (hcu x hx1 hx2 hux)
    by_cases huy : IsUnit (Ψ y)
    · exact hy (hcu y hy1 hy2 huy)
    exact hadd _ _ hux huy hunit

theorem ks_prim_of_loc {E : Type*} [Ring E] (f : E) (hf : f * f = f) (hL : KSLoc f) :
    KSPrim f := by
  refine ⟨hL.1, fun g hgg hg1 hg2 => ?_⟩
  have hfg1 : f * (f - g) = f - g := by rw [mul_sub, hf, hg1]
  have hfg2 : (f - g) * f = f - g := by rw [sub_mul, hf, hg2]
  by_cases hu : KSCU f g
  · right
    obtain ⟨v, -, -, -, hv⟩ := hu
    calc g = g * f := hg2.symm
      _ = g * (g * v) := by rw [hv]
      _ = f := by rw [← mul_assoc, hgg, hv]
  by_cases hu' : KSCU f (f - g)
  · left
    obtain ⟨v, -, -, hv, -⟩ := hu'
    calc g = f * g := hg1.symm
      _ = v * ((f - g) * g) := by rw [← mul_assoc, hv]
      _ = 0 := by rw [sub_mul, hg1, hgg, sub_self, mul_zero]
  exfalso
  have := hL.2 g (f - g) hg1 hg2 hfg1 hfg2 hu hu'
  rw [add_sub_cancel] at this
  exact this ⟨f, hf, hf, hf, hf⟩

theorem ks_main {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) {m n : ℕ}
    (A : Fin m → Submodule R M) (B : Fin n → Submodule R M)
    (hA : DirectSum.IsInternal A) (hB : DirectSum.IsInternal B)
    (hAi : ∀ i, IsIndecomposableModule R (A i)) (hBj : ∀ j, IsIndecomposableModule R (B j)) :
    m = n ∧ ∃ σ : Fin m ≃ Fin n, ∀ i, Nonempty (A i ≃ₗ[R] B (σ i)) := by
  rcases isEmpty_or_nonempty (Fin n) with hn | hn
  · have hn0 : n = 0 := Fin.isEmpty_iff.mp hn
    subst hn0
    have htop : (⊤ : Submodule R M) = ⊥ := by
      rw [← hB.submodule_iSup_eq_top, iSup_of_empty]
    have hm0 : m = 0 := by
      by_contra hm
      obtain ⟨i⟩ : Nonempty (Fin m) := ⟨⟨0, Nat.pos_of_ne_zero hm⟩⟩
      have := (hAi i).1
      obtain ⟨⟨x, hx⟩, hx0⟩ := exists_ne (0 : A i)
      apply hx0
      have : x ∈ (⊥ : Submodule R M) := by rw [← htop]; trivial
      exact Subtype.ext ((Submodule.mem_bot R).mp this)
    subst hm0
    exact ⟨rfl, Equiv.refl _, fun i => i.elim0⟩
  have hloc : ∀ (N : Submodule R M), IsIndecomposableModule R N →
      ∀ φ ψ : Module.End R N, ¬ IsUnit φ → ¬ IsUnit ψ → ¬ IsUnit (φ + ψ) := fun N hN =>
    (ks_end_local (hM.of_injective N.injective_subtype) hN).2
  obtain ⟨σ, hσ, hiso⟩ := ks_ring (ksProj A hA) Finset.univ (ksProj B hB) Finset.univ
    (fun i _ => ksProj_idem A hA i) (fun i _ j _ hij => ksProj_orth A hA i j hij)
    (fun i _ => ks_loc_of_proj (A i) _ (ksProj_mem A hA i) (fun x hx => ksProj_of_mem A hA i hx)
      (hAi i).1 (hloc _ (hAi i)))
    (fun j _ => ksProj_idem B hB j) (fun i _ j _ hij => ksProj_orth B hB i j hij)
    (fun j _ => ks_prim_of_loc _ (ksProj_idem B hB j)
      (ks_loc_of_proj (B j) _ (ksProj_mem B hB j) (fun x hx => ksProj_of_mem B hB j hx)
      (hBj j).1 (hloc _ (hBj j))))
    (by rw [ksProj_sum A hA, ksProj_sum B hB])
  rw [Finset.coe_univ, Finset.coe_univ, Set.bijOn_univ] at hσ
  set τ := Equiv.ofBijective σ hσ with hτdef
  refine ⟨by simpa using Fintype.card_congr τ, τ, fun i => ?_⟩
  obtain ⟨a, b, h1a, -, h1b, -, hba, hab⟩ := hiso i (Finset.mem_univ i)
  exact ks_iso_of_proj (A i) (B (σ i)) _ _ a b (ksProj_mem B hB _) (ksProj_mem A hA i)
    (fun x hx => ksProj_of_mem A hA i hx) (fun x hx => ksProj_of_mem B hB _ hx) h1a h1b hba hab

/-- Krull-Schmidt. If a module `M` (over any ring, possibly noncommutative) has finite length and
`M = M₁ ⊕ ⋯ ⊕ Mₘ = N₁ ⊕ ⋯ ⊕ Nₙ` with every `Mᵢ` and every `Nⱼ` indecomposable, then `m = n`
and there is a reordering `σ` with `Mᵢ ≅ N_σ(i)` for every `i`. -/
theorem krull_schmidt {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) {m n : ℕ}
    (A : Fin m → Submodule R M) (B : Fin n → Submodule R M)
    (hA : DirectSum.IsInternal A) (hB : DirectSum.IsInternal B)
    (hAi : ∀ i, IsIndecomposableModule R (A i)) (hBj : ∀ j, IsIndecomposableModule R (B j)) :
    m = n ∧ ∃ σ : Fin m ≃ Fin n, ∀ i, Nonempty (A i ≃ₗ[R] B (σ i)) := by
  exact ks_main hM A B hA hB hAi hBj

/-- Fitting's lemma. For an endomorphism `f` of a module `M` of finite length and every
`n ≥ ℓ(M)`, `M = ker fⁿ ⊕ im fⁿ`; `f` maps `ker fⁿ` into itself and is nilpotent there, and `f`
maps `im fⁿ` into itself and is invertible there. -/
theorem fitting_lemma {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) (f : Module.End R M) (n : ℕ) (hn : Module.length R M ≤ n) :
    IsCompl (LinearMap.ker (f ^ n)) (LinearMap.range (f ^ n)) ∧
    (∃ h : ∀ x ∈ LinearMap.ker (f ^ n), f x ∈ LinearMap.ker (f ^ n), IsNilpotent (f.restrict h)) ∧
    (∃ h : ∀ x ∈ LinearMap.range (f ^ n), f x ∈ LinearMap.range (f ^ n), IsUnit (f.restrict h)) := by
  exact ks_fitting hM f n hn

/-- An indecomposable module of finite length has a local endomorphism ring: `End_R(M)` is local
(in Mathlib's sense), and its non-units are closed under addition. -/
theorem end_local_of_indecomposable_finite_length {R M : Type*} [Ring R] [AddCommGroup M]
    [Module R M] (hM : IsFiniteLength R M) (hind : IsIndecomposableModule R M) :
    IsLocalRing (Module.End R M) ∧
    ∀ f g : Module.End R M, ¬ IsUnit f → ¬ IsUnit g → ¬ IsUnit (f + g) := by
  exact ks_end_local hM hind

-- Doubling on Z/12: f² = times 4 has kernel {0, 3, 6, 9} and image {0, 4, 8}, meeting only in 0.
example : (Finset.univ.filter fun x : ZMod 12 => 4 * x = 0) = {0, 3, 6, 9} := by decide
example : (Finset.univ.image fun x : ZMod 12 => 4 * x) = {0, 4, 8} := by decide
-- f³ = times 8 has the same kernel and image: the chains are stable from n = 2.
example : (Finset.univ.filter fun x : ZMod 12 => 8 * x = 0) = {0, 3, 6, 9} := by decide
example : (Finset.univ.image fun x : ZMod 12 => 8 * x) = {0, 4, 8} := by decide
-- f is nilpotent on the kernel (3 -> 6 -> 0) and invertible on the image (4 -> 8 -> 4).
example : (2 : ZMod 12) * 3 = 6 ∧ (2 : ZMod 12) * 6 = 0 ∧ (2 : ZMod 12) * 4 = 8 ∧
    (2 : ZMod 12) * 8 = 4 := by decide
-- Stopping at n = 1 fails: kernel {0, 6} and image (the even hours) share 6.
example : (Finset.univ.filter fun x : ZMod 12 => 2 * x = 0) = {0, 6} ∧
    (6 : ZMod 12) = 2 * 3 := by decide
-- End(Z/4) = Z/4: units 1 and 3, non-units 0 and 2, and non-units add to non-units.
example : (Finset.univ.filter fun a : ZMod 4 => ∃ b, a * b = 1) = {1, 3} := by decide
example : ∀ a b : ZMod 4, (∀ c, a * c ≠ 1) → (∀ c, b * c ≠ 1) → ∀ c, (a + b) * c ≠ 1 := by
  decide
-- Z/6 is not local: 2 and 3 are non-units, but 2 + 3 = 5 is a unit.
example : (∀ c : ZMod 6, 2 * c ≠ 1) ∧ (∀ c : ZMod 6, 3 * c ≠ 1) ∧ (2 + 3 : ZMod 6) * 5 = 1 := by
  decide
-- G = Z/4 + Z/2 + Z/2: |G[2]| = 8, |2G| = 2, |4G| = 1, so the pieces have sizes 4, 2, 2.
example : (Finset.univ.filter fun x : ZMod 4 × ZMod 2 × ZMod 2 => x + x = 0).card = 8 := by
  decide
example : (Finset.univ.image fun x : ZMod 4 × ZMod 2 × ZMod 2 => x + x).card = 2 := by decide
example : (Finset.univ.image fun x : ZMod 4 × ZMod 2 × ZMod 2 => (x + x) + (x + x)).card = 1 := by
  decide
-- Z[√-5]: the matrix [[1 + √-5, 2], [2, 1 - √-5]] has determinant 2.
example : (⟨1, 1⟩ * ⟨1, -1⟩ - 2 * 2 : ℤ√(-5)) = 2 := by decide
-- End(R) = R is not local: 3 and -2 have norms 9 and 4, not 1, yet 3 + (-2) = 1.
example : Zsqrtd.norm (3 : ℤ√(-5)) = 9 ∧ Zsqrtd.norm (-2 : ℤ√(-5)) = 4 ∧
    (3 + -2 : ℤ√(-5)) = 1 := by decide

#print axioms krull_schmidt
#print axioms fitting_lemma
#print axioms end_local_of_indecomposable_finite_length
#print axioms ks_chain_stops
#print axioms ks_ker_stable
#print axioms ks_range_stable
#print axioms ks_stable_of_length
#print axioms ks_fitting
#print axioms ks_unit_or_nilpotent
#print axioms ks_end_local
#print axioms ks_conj_identities
#print axioms ks_iso_trans
#print axioms ks_loc_sum
#print axioms ks_sum_mul_mem
#print axioms ks_sum_idem
#print axioms ks_ring
#print axioms ksProj_apply
#print axioms ksProj_mem
#print axioms ksProj_of_mem
#print axioms ksProj_of_mem_ne
#print axioms ksProj_idem
#print axioms ksProj_orth
#print axioms ksProj_sum
#print axioms ks_iso_of_proj
#print axioms ks_loc_of_proj
#print axioms ks_prim_of_loc
#print axioms ks_main
