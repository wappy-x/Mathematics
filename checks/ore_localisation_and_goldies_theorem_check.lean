-- Ore localisation and Goldie's theorem: a semiprime left Goldie ring has a classical left ring of fractions that is semisimple, a matrix ring over a division ring when the ring is prime, and the free algebra on two letters has no such fractions.
import Mathlib.RingTheory.OreLocalization.Ring
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Int.Interval
import Mathlib.RingTheory.OreLocalization.OreSet
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.LinearAlgebra.DFinsupp
import Mathlib.Algebra.Field.ULift
import Mathlib.Data.Finset.Max
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Zorn

universe u

open OreLocalization

variable {R : Type u} [Ring R]

/-- `R` is semiprime: `a R a = 0` forces `a = 0` (no nonzero two-sided ideal squares to zero). -/
def IsSemiprimeRing (R : Type u) [Ring R] : Prop :=
  ∀ a : R, (∀ r : R, a * r * a = 0) → a = 0

/-- `R` is prime: `a R b = 0` forces `a = 0` or `b = 0`. -/
def IsPrimeRing (R : Type u) [Ring R] : Prop :=
  ∀ a b : R, (∀ r : R, a * r * b = 0) → a = 0 ∨ b = 0

/-- The left annihilator `l(X) = {r : r x = 0 for all x in X}`. -/
def leftAnnihilator (X : Set R) : Set R :=
  {r | ∀ x ∈ X, r * x = 0}

/-- Finite uniform dimension: no infinite family of nonzero left ideals has a direct sum.
Left ideals of `R` are the submodules of `R` as a left module over itself. -/
def HasFiniteUniformDim (R : Type u) [Ring R] : Prop :=
  ∀ L : ℕ → Submodule R R, iSupIndep L → ∃ n, L n = ⊥

/-- The ascending chain condition on left annihilators: every increasing chain
`l(X₀) ⊆ l(X₁) ⊆ ⋯` stops. -/
def HasACCLeftAnnihilators (R : Type u) [Ring R] : Prop :=
  ∀ X : ℕ → Set R, Monotone (fun n => leftAnnihilator (X n)) →
    ∃ N, ∀ n, N ≤ n → leftAnnihilator (X n) = leftAnnihilator (X N)

/-- `R` is left Goldie: finite uniform dimension and the ascending chain condition on left
annihilators. -/
def IsLeftGoldie (R : Type u) [Ring R] : Prop :=
  HasFiniteUniformDim R ∧ HasACCLeftAnnihilators R

theorem goldie_mul_pow_succ (x r : R) (n : ℕ) : (x * r) ^ (n + 1) = x * (r * x) ^ n * r := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, ih, pow_succ]; simp only [mul_assoc]

theorem goldie_acc_max (hacc : HasACCLeftAnnihilators R) (P : Set R → Prop) (h : ∃ X, P X) :
    ∃ X, P X ∧ ∀ Y, P Y → leftAnnihilator X ⊆ leftAnnihilator Y →
      leftAnnihilator Y = leftAnnihilator X := by
  let T := {S : Set R // ∃ X, P X ∧ S = leftAnnihilator X}
  have hwf : WellFoundedGT T := by
    rw [wellFoundedGT_iff_monotone_chain_condition]
    intro a
    choose X hX using fun n => (a n).2
    obtain ⟨N, hN⟩ := hacc X (fun m n hmn => by
      have h1 : (a m).1 ⊆ (a n).1 := a.mono hmn
      rw [(hX m).2, (hX n).2] at h1
      exact h1)
    refine ⟨N, fun m hm => Subtype.ext ?_⟩
    rw [(hX N).2, (hX m).2, hN m hm]
  obtain ⟨X, hX⟩ := h
  obtain ⟨m, -, hm⟩ := hwf.has_min Set.univ ⟨⟨_, X, hX, rfl⟩, trivial⟩
  obtain ⟨X0, hP0, h0⟩ := m.2
  refine ⟨X0, hP0, fun Y hY hsub => ?_⟩
  by_contra hne
  apply hm ⟨_, Y, hY, rfl⟩ trivial
  show m.1 ⊂ leftAnnihilator Y
  rw [h0]
  exact LE.le.ssubset_of_ne hsub (Ne.symm hne)

theorem goldie_no_nil_right (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R) (a : R)
    (ha : ∀ r, IsNilpotent (a * r)) : a = 0 := by
  classical
  by_contra ha0
  obtain ⟨X, ⟨x, rfl, hx0, t, rfl⟩, hmax⟩ := goldie_acc_max hacc
    (fun X => ∃ x, X = {x} ∧ x ≠ 0 ∧ ∃ t, x = a * t) ⟨{a}, a, rfl, ha0, 1, (mul_one a).symm⟩
  apply hx0
  apply hsp
  intro r
  have hyn : ∃ k, (a * t * r) ^ (k + 1) = 0 := by
    obtain ⟨n, hn⟩ := ha (t * r)
    exact ⟨n, by rw [pow_succ, mul_assoc a t r, hn, zero_mul]⟩
  have hk : (a * t * r) ^ (Nat.find hyn + 1) = 0 := Nat.find_spec hyn
  rcases Nat.eq_zero_or_pos (Nat.find hyn) with h0 | hpos
  · rw [h0, zero_add, pow_one] at hk
    rw [hk, zero_mul]
  · obtain ⟨j, hj⟩ : ∃ j, Nat.find hyn = j + 1 := ⟨Nat.find hyn - 1, by omega⟩
    have hz : (a * t * r) ^ (j + 1) ≠ 0 := Nat.find_min hyn (show j < Nat.find hyn by omega)
    have hzx : (a * t * r) ^ (j + 1) = a * t * (r * (a * t * r) ^ j) := by
      rw [pow_succ']; simp only [mul_assoc]
    have hl := hmax {(a * t * r) ^ (j + 1)}
      ⟨_, rfl, hz, t * (r * (a * t * r) ^ j), by rw [hzx]; simp only [mul_assoc]⟩ (by
        intro u hu
        simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq] at hu ⊢
        rw [hzx, ← mul_assoc, hu, zero_mul])
    have hy : a * t * r ∈ leftAnnihilator {(a * t * r) ^ (j + 1)} := by
      simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq]
      rw [← pow_succ', ← hj, hk]
    rw [hl] at hy
    simpa [leftAnnihilator] using hy

theorem goldie_exists_not_nilpotent (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R)
    (N : Submodule R R) (hN : N ≠ ⊥) : ∃ x ∈ N, ¬ IsNilpotent x := by
  by_contra h
  push Not at h
  apply hN
  rw [Submodule.eq_bot_iff]
  intro x hx
  apply goldie_no_nil_right hsp hacc x
  intro r
  obtain ⟨n, hn⟩ := h (r * x) (N.smul_mem r hx)
  exact ⟨n + 1, by rw [goldie_mul_pow_succ, hn, mul_zero, zero_mul]⟩

theorem goldie_stable_pow (hacc : HasACCLeftAnnihilators R) (a : R) :
    ∃ n, ∀ x : R, x * a ^ (n + 1) * a ^ (n + 1) = 0 → x * a ^ (n + 1) = 0 := by
  obtain ⟨N, hN⟩ := hacc (fun n => {a ^ n}) (by
    intro m n hmn x hx
    simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq] at hx ⊢
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
    rw [pow_add, ← mul_assoc, hx, zero_mul])
  refine ⟨N, fun x hx => ?_⟩
  have h1 := hN (N + 1 + (N + 1)) (by omega)
  have h2 := hN (N + 1) (by omega)
  have : x ∈ leftAnnihilator {a ^ (N + 1 + (N + 1))} := by
    simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq]
    rw [pow_add, ← mul_assoc, hx]
  rw [h1, ← h2] at this
  simpa [leftAnnihilator] using this

theorem goldie_exists_good (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R)
    (N : Submodule R R) (hN : N ≠ ⊥) :
    ∃ b ∈ N, b ≠ 0 ∧ ∀ x : R, x * b * b = 0 → x * b = 0 := by
  obtain ⟨a, haN, hna⟩ := goldie_exists_not_nilpotent hsp hacc N hN
  obtain ⟨n, hn⟩ := goldie_stable_pow hacc a
  refine ⟨a ^ (n + 1), ?_, fun h => hna ⟨n + 1, h⟩, hn⟩
  rw [pow_succ]
  exact N.smul_mem _ haN

theorem goldie_iSupIndep_of_disjoint_tail {M : Type*} [AddCommGroup M] [Module R M]
    (p : ℕ → Submodule R M) (h : ∀ n, Disjoint (p n) (⨆ m, ⨆ (_ : n < m), p m)) :
    iSupIndep p := by
  classical
  rw [iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero]
  intro s
  induction s using Finset.induction_on_min with
  | empty => simp
  | insert a s has ih =>
    intro v hv hsum i hi
    have ha_notin : a ∉ s := fun h' => lt_irrefl a (has a h')
    rw [Finset.sum_insert ha_notin] at hsum
    have hva : v a = 0 := by
      have h1 : v a ∈ ⨆ m, ⨆ (_ : a < m), p m := by
        have : v a = -∑ i ∈ s, v i := eq_neg_of_add_eq_zero_left hsum
        rw [this]
        refine Submodule.neg_mem _ (Submodule.sum_mem _ fun i hi => ?_)
        exact Submodule.mem_iSup_of_mem i
          (Submodule.mem_iSup_of_mem (has i hi) (hv i (Finset.mem_insert_of_mem hi)))
      exact (Submodule.disjoint_def.mp (h a)) _ (hv a (Finset.mem_insert_self a s)) h1
    rw [hva, zero_add] at hsum
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hva
    · exact ih v (fun j hj => hv j (Finset.mem_insert_of_mem hj)) hsum i hi

theorem goldie_iSupIndep_tri (b : ℕ → R) (htri : ∀ n m, n < m → b m * b n = 0)
    (hgood : ∀ n x, x * b n * b n = 0 → x * b n = 0) :
    iSupIndep (fun n => Submodule.span R {b n}) := by
  apply goldie_iSupIndep_of_disjoint_tail
  intro n
  have hle : (⨆ m, ⨆ (_ : n < m), Submodule.span R {b m}) ≤
      LinearMap.ker (LinearMap.toSpanSingleton R R (b n)) := by
    refine iSup₂_le fun m hm => ?_
    rw [Submodule.span_singleton_le_iff_mem, LinearMap.mem_ker, LinearMap.toSpanSingleton_apply,
      smul_eq_mul]
    exact htri n m hm
  refine Disjoint.mono_right hle ?_
  rw [Submodule.disjoint_def]
  intro y hy hk
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hy
  rw [LinearMap.mem_ker, LinearMap.toSpanSingleton_apply, smul_eq_mul, smul_eq_mul] at hk
  rw [smul_eq_mul]
  exact hgood n c hk

theorem goldie_span_essential (hu : HasFiniteUniformDim R) (c : R) (hc : ∀ x, x * c = 0 → x = 0)
    (N : Submodule R R) (hN : N ≠ ⊥) : Submodule.span R {c} ⊓ N ≠ ⊥ := by
  intro hdis
  obtain ⟨x, hxN, hx0⟩ := (Submodule.ne_bot_iff _).mp hN
  have hcn : ∀ n : ℕ, ∀ y : R, y * c ^ n = 0 → y = 0 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => intro y hy; rw [pow_succ, ← mul_assoc] at hy; exact ih y (hc _ hy)
  have hind : iSupIndep (fun n => Submodule.span R {x * c ^ n}) := by
    apply goldie_iSupIndep_of_disjoint_tail
    intro n
    have hle : (⨆ m, ⨆ (_ : n < m), Submodule.span R {x * c ^ m}) ≤
        Submodule.span R {c ^ (n + 1)} := by
      refine iSup₂_le fun m hm => ?_
      rw [Submodule.span_singleton_le_iff_mem, Submodule.mem_span_singleton]
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hm
      refine ⟨x * c ^ k, ?_⟩
      rw [smul_eq_mul, mul_assoc, ← pow_add, hk]
      congr 2
      omega
    refine Disjoint.mono_right hle ?_
    rw [Submodule.disjoint_def]
    intro y hy1 hy2
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hy1
    obtain ⟨b', hb'⟩ := Submodule.mem_span_singleton.mp hy2
    simp only [smul_eq_mul] at hb' ⊢
    have key : a * x = b' * c := by
      apply eq_of_sub_eq_zero
      apply hcn n
      rw [sub_mul, mul_assoc, mul_assoc, ← pow_succ', hb', sub_self]
    have hmem : a * x ∈ Submodule.span R {c} ⊓ N :=
      ⟨Submodule.mem_span_singleton.mpr ⟨b', key.symm⟩, N.smul_mem a hxN⟩
    rw [hdis, Submodule.mem_bot] at hmem
    rw [← mul_assoc, hmem, zero_mul]
  obtain ⟨n, hn⟩ := hu _ hind
  rw [Submodule.span_singleton_eq_bot] at hn
  exact hx0 (hcn n x hn)

theorem goldie_singular_zero (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R) (y : R)
    (hy : ∀ N : Submodule R R, N ≠ ⊥ → ∃ z ∈ N, z ≠ 0 ∧ z * y = 0) : y = 0 := by
  apply goldie_no_nil_right hsp hacc y
  intro r
  obtain ⟨n, hn⟩ := goldie_stable_pow hacc (y * r)
  refine ⟨n + 1, ?_⟩
  by_contra hw
  have hne : Submodule.span R {(y * r) ^ (n + 1)} ≠ ⊥ := by
    rwa [Ne, Submodule.span_singleton_eq_bot]
  obtain ⟨z, hz, hz0, hzy⟩ := hy _ hne
  obtain ⟨x, rfl⟩ := Submodule.mem_span_singleton.mp hz
  apply hz0
  rw [smul_eq_mul] at hzy ⊢
  apply hn
  have : x * (y * r) ^ (n + 1) * (y * r) = 0 := by rw [← mul_assoc, hzy, zero_mul]
  have h2 : x * (y * r) ^ (n + 1) * (y * r) ^ (n + 1) =
      x * (y * r) ^ (n + 1) * (y * r) * (y * r) ^ n := by
    rw [mul_assoc (x * _) (y * r), ← pow_succ']
  rw [h2, this, zero_mul]

theorem goldie_exists_left_regular (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R)
    (E : Submodule R R) (hE : ∀ N : Submodule R R, N ≠ ⊥ → E ⊓ N ≠ ⊥) :
    ∃ c ∈ E, ∀ x, x * c = 0 → x = 0 := by
  classical
  obtain ⟨hu, hacc⟩ := hg
  by_contra H
  push Not at H
  let Ok : Finset R → Prop := fun F =>
    ∃ b ∈ E, b ≠ 0 ∧ (∀ x, x * b * b = 0 → x * b = 0) ∧ ∀ f ∈ F, b * f = 0
  let g : Finset R → R := fun F => if h : Ok F then h.choose else 0
  have hg_spec : ∀ F, Ok F → g F ∈ E ∧ g F ≠ 0 ∧ (∀ x, x * g F * g F = 0 → x * g F = 0) ∧
      ∀ f ∈ F, g F * f = 0 := by
    intro F hF
    simp only [g, hF, ↓reduceDIte]
    exact hF.choose_spec
  let Fs : ℕ → Finset R := fun n => Nat.rec (motive := fun _ => Finset R) ∅
    (fun _ F => insert (g F) F) n
  have hFs_succ : ∀ n, Fs (n + 1) = insert (g (Fs n)) (Fs n) := fun n => rfl
  let b : ℕ → R := fun n => g (Fs n)
  have hFs_eq : ∀ n, Fs n = (Finset.range n).image b := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [hFs_succ, Finset.range_add_one, Finset.image_insert, ← ih]
  have hmemF : ∀ k n, k < n → b k ∈ Fs n := fun k n hkn => by
    rw [hFs_eq]; exact Finset.mem_image_of_mem b (Finset.mem_range.mpr hkn)
  by_cases hall : ∀ n, Ok (Fs n)
  · have hind := goldie_iSupIndep_tri b
      (fun n m hnm => (hg_spec _ (hall m)).2.2.2 _ (hmemF n m hnm))
      (fun n => (hg_spec _ (hall n)).2.2.1)
    obtain ⟨n, hn⟩ := hu _ hind
    rw [Submodule.span_singleton_eq_bot] at hn
    exact (hg_spec _ (hall n)).2.1 hn
  · push Not at hall
    have hn : ¬ Ok (Fs (Nat.find hall)) := Nat.find_spec hall
    have hlt : ∀ k < Nat.find hall, Ok (Fs k) := fun k hk => not_not.mp (Nat.find_min hall hk)
    set n := Nat.find hall with hn_def
    let K : Submodule R R :=
      ⨅ k ∈ Finset.range n, LinearMap.ker (LinearMap.toSpanSingleton R R (b k))
    have hKmem : ∀ x, x ∈ K ↔ ∀ k < n, x * b k = 0 := by
      intro x
      simp only [K, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.toSpanSingleton_apply,
        smul_eq_mul, Finset.mem_range]
    have hK : K = ⊥ := by
      by_contra hK
      apply hn
      obtain ⟨b0, hb0, hb00, hgood⟩ := goldie_exists_good hsp hacc _ (hE K hK)
      refine ⟨b0, hb0.1, hb00, hgood, ?_⟩
      rw [hFs_eq]
      intro f hf
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hf
      exact (hKmem b0).mp hb0.2 k (Finset.mem_range.mp hk)
    let b' : ℕ → R := fun k => if k < n then b k else 0
    have hind := goldie_iSupIndep_tri b' (by
        intro i j hij
        simp only [b']
        split_ifs with h1 h2
        · exact (hg_spec _ (hlt j h1)).2.2.2 _ (hmemF i j hij)
        all_goals simp) (by
        intro k x hx
        simp only [b'] at hx ⊢
        split_ifs at hx ⊢ with h1
        · exact (hg_spec _ (hlt k h1)).2.2.1 x hx
        · simp)
    obtain ⟨x, hxc, hx0⟩ := H (∑ k ∈ Finset.range n, b k)
      (Submodule.sum_mem _ fun k hk => (hg_spec _ (hlt k (Finset.mem_range.mp hk))).1)
    apply hx0
    have hxK : x ∈ K := by
      rw [iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero] at hind
      have h0 := hind (Finset.range n) (fun k => x * b' k)
        (fun k _ => Submodule.mem_span_singleton.mpr ⟨x, rfl⟩) (by
          rw [← Finset.mul_sum, ← hxc]
          congr 1
          apply Finset.sum_congr rfl
          intro k hk
          simp [b', Finset.mem_range.mp hk])
      rw [hKmem]
      intro k hk
      simpa [b', hk] using h0 k (Finset.mem_range.mpr hk)
    rw [hK] at hxK
    exact hxK

theorem goldie_exists_regular (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R)
    (E : Submodule R R) (hE : ∀ N : Submodule R R, N ≠ ⊥ → E ⊓ N ≠ ⊥) :
    ∃ c ∈ E, c ∈ nonZeroDivisors R := by
  obtain ⟨c, hcE, hc⟩ := goldie_exists_left_regular hsp hg E hE
  refine ⟨c, hcE, mem_nonZeroDivisors_iff.mpr ⟨fun y hy => ?_, hc⟩⟩
  apply goldie_singular_zero hsp hg.2 y
  intro N hN
  obtain ⟨z, ⟨hz1, hz2⟩, hz0⟩ := (Submodule.ne_bot_iff _).mp (goldie_span_essential hg.1 c hc N hN)
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hz1
  exact ⟨_, hz2, hz0, by rw [smul_eq_mul, mul_assoc, hy, mul_zero]⟩

theorem goldie_ore (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R) (a s : R)
    (hs : s ∈ nonZeroDivisors R) :
    ∃ a' s', s' ∈ nonZeroDivisors R ∧ s' * a = a' * s := by
  let E : Submodule R R :=
    Submodule.comap (LinearMap.toSpanSingleton R R a) (Submodule.span R {s})
  have hEmem : ∀ x, x ∈ E ↔ ∃ a', a' * s = x * a := by
    intro x
    simp [E, Submodule.mem_span_singleton]
  have hE : ∀ N : Submodule R R, N ≠ ⊥ → E ⊓ N ≠ ⊥ := by
    intro N hN
    by_cases h : ∀ x ∈ N, x * a = 0
    · have hle : N ≤ E := fun x hx => (hEmem x).mpr ⟨0, by rw [h x hx, zero_mul]⟩
      rwa [inf_eq_right.mpr hle]
    · push Not at h
      obtain ⟨x, hxN, hxa⟩ := h
      have hne : Submodule.span R {x * a} ≠ ⊥ := by rwa [Ne, Submodule.span_singleton_eq_bot]
      obtain ⟨z, ⟨hz1, hz2⟩, hz0⟩ :=
        (Submodule.ne_bot_iff _).mp (goldie_span_essential hg.1 s hs.2 _ hne)
      obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.mp hz2
      obtain ⟨a', ha'⟩ := Submodule.mem_span_singleton.mp hz1
      refine (Submodule.ne_bot_iff _).mpr ⟨t * x, ⟨(hEmem _).mpr ⟨a', ?_⟩, N.smul_mem t hxN⟩, ?_⟩
      · simp only [smul_eq_mul] at ha'
        rw [ha', mul_assoc]
      · intro h0
        apply hz0
        rw [smul_eq_mul, ← mul_assoc, h0, zero_mul]
  obtain ⟨s', hs'E, hs'⟩ := goldie_exists_regular hsp hg E hE
  obtain ⟨a', ha'⟩ := (hEmem s').mp hs'E
  exact ⟨a', s', hs', ha'.symm⟩

theorem goldie_semisimple_of_essential {A : Type*} [Ring A]
    (h : ∀ J : Ideal A, (∀ N : Ideal A, N ≠ ⊥ → J ⊓ N ≠ ⊥) → J = ⊤) : IsSemisimpleRing A := by
  suffices hc : ComplementedLattice (Ideal A) from ⟨⟩
  refine ⟨fun J => ?_⟩
  obtain ⟨K, -, hK⟩ := zorn_le_nonempty₀ {K : Ideal A | Disjoint J K} (fun c hcs hc y hy => by
    refine ⟨sSup c, ?_, fun z hz => le_sSup hz⟩
    show Disjoint J (sSup c)
    rw [Submodule.disjoint_def]
    intro x hxJ hxc
    obtain ⟨K', hK'c, hxK'⟩ := (Submodule.mem_sSup_of_directed ⟨y, hy⟩ hc.directedOn).mp hxc
    exact Submodule.disjoint_def.mp (hcs hK'c) x hxJ hxK') ⊥ disjoint_bot_right
  refine ⟨K, hK.prop, ?_⟩
  rw [codisjoint_iff]
  apply h
  intro N hN hJN
  apply hN
  have hdis : Disjoint J (K ⊔ N) := by
    rw [Submodule.disjoint_def]
    intro j hj hkn
    obtain ⟨k, hk, n, hn, rfl⟩ := Submodule.mem_sup.mp hkn
    have hn0 : n = 0 := by
      have hmem : n ∈ (J ⊔ K) ⊓ N := by
        refine ⟨?_, hn⟩
        have : n = (k + n) - k := by abel
        rw [this]
        exact Submodule.sub_mem _ (Submodule.mem_sup_left hj) (Submodule.mem_sup_right hk)
      rw [hJN] at hmem
      exact hmem
    subst hn0
    rw [add_zero] at hj ⊢
    exact Submodule.disjoint_def.mp hK.prop k hj hk
  have hle : K ⊔ N ≤ K := hK.2 hdis le_sup_left
  rw [eq_bot_iff, ← hJN]
  exact le_inf ((le_sup_right.trans hle).trans le_sup_right) le_rfl

theorem goldie_ideal_eq_top [OreSet (nonZeroDivisors R)] (hsp : IsSemiprimeRing R)
    (hg : IsLeftGoldie R) (J : Ideal (OreLocalization (nonZeroDivisors R) R))
    (hJ : ∀ N : Submodule R R, N ≠ ⊥ → ∃ x ∈ N, x ≠ 0 ∧ x /ₒ (1 : nonZeroDivisors R) ∈ J) :
    J = ⊤ := by
  let L : Submodule R R :=
    { carrier := {x | x /ₒ (1 : nonZeroDivisors R) ∈ J}
      add_mem' := fun {x y} hx hy => by
        simp only [Set.mem_ofPred_eq, ← add_oreDiv] at hx hy ⊢
        exact J.add_mem hx hy
      zero_mem' := by simp
      smul_mem' := fun r x hx => by
        simp only [Set.mem_ofPred_eq, smul_eq_mul] at hx ⊢
        rw [← mul_div_one]
        exact J.mul_mem_left _ hx }
  obtain ⟨c, hcL, hc⟩ := goldie_exists_regular hsp hg L (fun N hN => by
    obtain ⟨x, hxN, hx0, hxJ⟩ := hJ N hN
    exact (Submodule.ne_bot_iff _).mpr ⟨x, ⟨hxJ, hxN⟩, hx0⟩)
  exact Ideal.eq_top_of_isUnit_mem J hcL (numerator_isUnit (⟨c, hc⟩ : nonZeroDivisors R))

theorem goldie_oreDiv_one_ne_zero [OreSet (nonZeroDivisors R)] (x : R) (hx : x ≠ 0) :
    x /ₒ (1 : nonZeroDivisors R) ≠ 0 := by
  intro h
  apply hx
  apply numeratorHom_inj (S := nonZeroDivisors R) (fun _ h => h.1)
  rw [numeratorHom_apply, numeratorHom_apply, h, zero_oreDiv']

theorem goldie_semisimple [OreSet (nonZeroDivisors R)] (hsp : IsSemiprimeRing R)
    (hg : IsLeftGoldie R) : IsSemisimpleRing (OreLocalization (nonZeroDivisors R) R) := by
  apply goldie_semisimple_of_essential
  intro J hJ
  apply goldie_ideal_eq_top hsp hg J
  intro N hN
  obtain ⟨x, hxN, hx0⟩ := (Submodule.ne_bot_iff _).mp hN
  have hspan : Ideal.span {x /ₒ (1 : nonZeroDivisors R)} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    exact goldie_oreDiv_one_ne_zero x hx0
  obtain ⟨z, ⟨hzJ, hzs⟩, hz0⟩ := (Submodule.ne_bot_iff _).mp (hJ _ hspan)
  obtain ⟨q, rfl⟩ := Ideal.mem_span_singleton'.mp hzs
  induction q using OreLocalization.ind with
  | c r s =>
  rw [mul_div_one] at hzJ hz0
  refine ⟨r * x, N.smul_mem r hxN, fun h => hz0 (by rw [h, zero_oreDiv']), ?_⟩
  have := J.mul_mem_left ((s : R) /ₒ (1 : nonZeroDivisors R)) hzJ
  rwa [OreLocalization.mul_cancel] at this

theorem goldie_simple [OreSet (nonZeroDivisors R)] [Nontrivial R] (hp : IsPrimeRing R)
    (hg : IsLeftGoldie R) : IsSimpleRing (OreLocalization (nonZeroDivisors R) R) := by
  have hsp : IsSemiprimeRing R := fun a ha => (hp a a ha).elim id id
  rw [isSimpleRing_iff_isTwoSided_imp]
  refine ⟨⟨0, 1, fun h => ?_⟩, fun I hI => ?_⟩
  · apply goldie_oreDiv_one_ne_zero (1 : R) one_ne_zero
    rw [← OreLocalization.one_def, h]
  · have := hI
    by_cases hI0 : I = ⊥
    · exact Or.inl hI0
    right
    apply goldie_ideal_eq_top hsp hg I
    intro N hN
    obtain ⟨q, hqI, hq0⟩ := (Submodule.ne_bot_iff _).mp hI0
    induction q using OreLocalization.ind with
    | c r s =>
    have hrI : r /ₒ (1 : nonZeroDivisors R) ∈ I := by
      have := I.mul_mem_left ((s : R) /ₒ (1 : nonZeroDivisors R)) hqI
      rwa [OreLocalization.mul_cancel] at this
    have hr0 : r ≠ 0 := fun h => hq0 (by rw [h, zero_oreDiv'])
    obtain ⟨n, hnN, hn0⟩ := (Submodule.ne_bot_iff _).mp hN
    obtain ⟨t, ht⟩ : ∃ t, r * t * n ≠ 0 := by
      by_contra h
      push Not at h
      rcases hp r n h with h | h
      · exact hr0 h
      · exact hn0 h
    refine ⟨r * t * n, N.smul_mem (r * t) hnN, ht, ?_⟩
    have := I.mul_mem_right ((t * n) /ₒ (1 : nonZeroDivisors R)) hrI
    rwa [mul_div_one, ← mul_assoc] at this

theorem goldie_oreSet_nonempty (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R) :
    Nonempty (OreSet (nonZeroDivisors R)) := by
  rw [nonempty_oreSet_iff]
  refine ⟨fun r₁ r₂ s h => ⟨1, ?_⟩, fun r s => ?_⟩
  · have h0 : (r₁ - r₂) * s = 0 := by rw [sub_mul, h, sub_self]
    rw [sub_eq_zero.mp (s.2.2 _ h0)]
  · obtain ⟨a', s', hs', h⟩ := goldie_ore hsp hg r s s.2
    exact ⟨a', ⟨s', hs'⟩, h⟩


theorem goldie_freeMonoid_ne (d w : FreeMonoid (Fin 2)) :
    d * FreeMonoid.of 0 ≠ w * FreeMonoid.of 1 := by
  intro h
  have h2 := congrArg (fun m => (FreeMonoid.toList m).getLast?) h
  simp at h2

theorem goldie_free_algebra_mul_eq (a b : FreeAlgebra ℚ (Fin 2))
    (h : a * FreeAlgebra.ι ℚ 0 = b * FreeAlgebra.ι ℚ 1) : a = 0 ∧ b = 0 := by
  classical
  let e := FreeAlgebra.equivMonoidAlgebraFreeMonoid (R := ℚ) (X := Fin 2)
  have hι : ∀ i, e (FreeAlgebra.ι ℚ i) = MonoidAlgebra.single (FreeMonoid.of i) (1 : ℚ) := by
    intro i
    simp [e, FreeAlgebra.equivMonoidAlgebraFreeMonoid]
  have h' : e a * MonoidAlgebra.single (FreeMonoid.of 0) 1 =
      e b * MonoidAlgebra.single (FreeMonoid.of 1) 1 := by
    rw [← hι, ← hι, ← map_mul, ← map_mul, h]
  have hb : e b = 0 := by
    rw [← MonoidAlgebra.coeff_inj]
    ext w
    have h1 := congrArg (fun x => MonoidAlgebra.coeff x (w * FreeMonoid.of 1)) h'
    rw [MonoidAlgebra.coeff_mul_single_of_forall_mul_ne _ _ (fun d => goldie_freeMonoid_ne d w),
      MonoidAlgebra.coeff_mul_single_eq_coeff_mul w (fun m' _ => mul_left_inj _), mul_one] at h1
    simpa using h1.symm
  rw [hb, zero_mul] at h'
  have ha : e a = 0 := by
    rw [← MonoidAlgebra.coeff_inj]
    ext w
    have h1 := congrArg (fun x => MonoidAlgebra.coeff x (w * FreeMonoid.of 0)) h'
    rw [MonoidAlgebra.coeff_mul_single_eq_coeff_mul w (fun m' _ => mul_left_inj _), mul_one] at h1
    simpa using h1
  exact ⟨e.injective (by rw [ha, map_zero]), e.injective (by rw [hb, map_zero])⟩

#print axioms goldie_mul_pow_succ
#print axioms goldie_acc_max
#print axioms goldie_no_nil_right
#print axioms goldie_exists_not_nilpotent
#print axioms goldie_stable_pow
#print axioms goldie_exists_good
#print axioms goldie_iSupIndep_of_disjoint_tail
#print axioms goldie_iSupIndep_tri
#print axioms goldie_span_essential
#print axioms goldie_singular_zero
#print axioms goldie_exists_left_regular
#print axioms goldie_exists_regular
#print axioms goldie_ore
#print axioms goldie_semisimple_of_essential
#print axioms goldie_ideal_eq_top
#print axioms goldie_oreDiv_one_ne_zero
#print axioms goldie_semisimple
#print axioms goldie_simple
#print axioms goldie_oreSet_nonempty
#print axioms goldie_freeMonoid_ne
#print axioms goldie_free_algebra_mul_eq

/-- Goldie's theorem: in a semiprime left Goldie ring the regular elements (those that are
zero divisors on neither side) satisfy the left Ore condition `s' a = a' s`, so the classical
left ring of fractions `Q(R)` of left fractions `s⁻¹ a` exists, and `Q(R)` is semisimple
(every left ideal is a direct summand, so it is a finite product of matrix rings over
division rings). -/
theorem goldie_semiprime_left_goldie_has_semisimple_ring_of_fractions
    (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R) :
    ∃ _ : OreSet (nonZeroDivisors R),
      IsSemisimpleRing (OreLocalization (nonZeroDivisors R) R) := by
  obtain ⟨inst⟩ := goldie_oreSet_nonempty hsp hg
  exact ⟨inst, goldie_semisimple hsp hg⟩

/-- The prime case of Goldie's theorem: a prime left Goldie ring has a classical left ring of
fractions, and it is a single matrix ring `M_n(D)` over a division ring `D`. -/
theorem goldie_prime_left_goldie_ring_of_fractions_is_matrix_ring
    (hp : IsPrimeRing R) (hg : IsLeftGoldie R) :
    ∃ _ : OreSet (nonZeroDivisors R), ∃ (n : ℕ) (D : Type u) (_ : DivisionRing D),
      Nonempty (OreLocalization (nonZeroDivisors R) R ≃+* Matrix (Fin n) (Fin n) D) := by
  have hsp : IsSemiprimeRing R := fun a ha => (hp a a ha).elim id id
  obtain ⟨inst⟩ := goldie_oreSet_nonempty hsp hg
  refine ⟨inst, ?_⟩
  rcases subsingleton_or_nontrivial R with hR | hR
  · have hQ : Subsingleton (OreLocalization (nonZeroDivisors R) R) := by
      refine ⟨fun p q => ?_⟩
      induction p using OreLocalization.ind with
      | c r s =>
      induction q using OreLocalization.ind with
      | c r' s' =>
      rw [Subsingleton.elim r 0, Subsingleton.elim r' 0, zero_oreDiv', zero_oreDiv']
    refine ⟨0, ULift.{u} ℚ, inferInstance, ⟨?_⟩⟩
    exact
      { toFun := fun _ => 0
        invFun := fun _ => 0
        left_inv := fun _ => Subsingleton.elim _ _
        right_inv := fun _ => Subsingleton.elim _ _
        map_mul' := fun _ _ => Subsingleton.elim _ _
        map_add' := fun _ _ => Subsingleton.elim _ _ }
  · have := goldie_simple hp hg
    have := goldie_semisimple hsp hg
    obtain ⟨n, _, D, hD, ⟨e⟩⟩ :=
      IsSimpleRing.exists_ringEquiv_matrix_divisionRing (OreLocalization (nonZeroDivisors R) R)
    exact ⟨n, D, hD, ⟨e⟩⟩

/-- The free algebra `ℚ⟨x, y⟩` fails the Ore condition: `R x` and `R y` meet only in 0
(`a x = b y` forces `a = b = 0`), so its nonzero elements form no left Ore set and the domain
has no ring of left fractions of Ore type. -/
theorem free_algebra_fails_left_ore :
    (∀ a b : FreeAlgebra ℚ (Fin 2),
      a * FreeAlgebra.ι ℚ 0 = b * FreeAlgebra.ι ℚ 1 → a = 0 ∧ b = 0) ∧
    IsEmpty (OreSet (nonZeroDivisors (FreeAlgebra ℚ (Fin 2)))) := by
  refine ⟨goldie_free_algebra_mul_eq, ⟨fun inst => ?_⟩⟩
  have hY : FreeAlgebra.ι ℚ (1 : Fin 2) ∈ nonZeroDivisors (FreeAlgebra ℚ (Fin 2)) :=
    mem_nonZeroDivisors_iff.mpr ⟨fun x hx => (mul_eq_zero.mp hx).resolve_left (by simp),
      fun x hx => (mul_eq_zero.mp hx).resolve_right (by simp)⟩
  have hore := inst.ore_eq (FreeAlgebra.ι ℚ 0) ⟨_, hY⟩
  have h0 := (goldie_free_algebra_mul_eq _ _ hore).1
  exact nonZeroDivisors.coe_ne_zero _ h0

-- The worked numbers in M_2(Z), with s = [[2, 1], [0, 3]] and a = [[1, 0], [1, 2]].
-- det s = 6, and adj(s) s = 6 I.
example : Matrix.det !![(2 : ℤ), 1; 0, 3] = 6 := by
  simp [Matrix.det_fin_two_of]
example : !![(3 : ℤ), -1; 0, 2] * !![2, 1; 0, 3] = !![6, 0; 0, 6] := by
  simp
-- Ore witness by formula: s' = 6 I, a' = a adj(s) = [[3, -1], [3, 3]]; both sides [[6, 0], [6, 12]].
example : !![(1 : ℤ), 0; 1, 2] * !![3, -1; 0, 2] = !![3, -1; 3, 3] := by
  simp
example : !![(6 : ℤ), 0; 0, 6] * !![1, 0; 1, 2] = !![6, 0; 6, 12] ∧
    !![(3 : ℤ), -1; 3, 3] * !![2, 1; 0, 3] = !![6, 0; 6, 12] := by
  simp
-- Ore witness by search: s' = [[3, 1], [0, 2]] (det 6), a' = [[2, 0], [1, 1]]; both sides [[4, 2], [2, 4]].
example : !![(3 : ℤ), 1; 0, 2] * !![1, 0; 1, 2] = !![4, 2; 2, 4] ∧
    !![(2 : ℤ), 0; 1, 1] * !![2, 1; 0, 3] = !![4, 2; 2, 4] ∧
    Matrix.det !![(3 : ℤ), 1; 0, 2] = 6 := by
  simp [Matrix.det_fin_two_of]
-- The commutative witness fails: s a = [[3, 2], [3, 6]] but a s = [[2, 1], [2, 7]].
example : !![(2 : ℤ), 1; 0, 3] * !![1, 0; 1, 2] = !![3, 2; 3, 6] ∧
    !![(1 : ℤ), 0; 1, 2] * !![2, 1; 0, 3] = !![2, 1; 2, 7] := by
  simp
-- Moving t = [[1, 1], [-1, 1]] left: u = 2 I and c = a adj(t) = [[1, -1], [3, 1]] give u a = c t.
example : !![(1 : ℤ), 0; 1, 2] * !![1, -1; 1, 1] = !![1, -1; 3, 1] ∧
    !![(2 : ℤ), 0; 0, 2] * !![1, 0; 1, 2] = !![1, -1; 3, 1] * !![1, 1; -1, 1] := by
  simp
-- The product (u s)⁻¹ (c b) is [[-1/3, 0], [1/6, 1/2]]: (u s) times it equals c b = [[-1, 1], [1, 3]].
example : !![(4 : ℚ), 2; 0, 6] * !![-1/3, 0; 1/6, 1/2] = !![-1, 1; 1, 3] ∧
    !![(1 : ℚ), -1; 3, 1] * !![0, 1; 1, 0] = !![-1, 1; 1, 3] := by
  constructor <;> (rw [Matrix.mul_fin_two]; norm_num)
-- Every rational matrix is a left fraction: [[1/2, 1/3], [0, 1]] = (6 I)⁻¹ [[3, 2], [0, 6]].
example : (6 : ℚ) • !![(1 : ℚ)/2, 1/3; 0, 1] = !![3, 2; 0, 6] := by
  rw [Matrix.smul_of]; norm_num
-- A zero divisor cannot be a denominator: E22 E11 = 0.
example : !![(0 : ℤ), 0; 0, 1] * !![1, 0; 0, 0] = 0 := by
  rw [Matrix.mul_fin_two]; ext i j; fin_cases i <;> fin_cases j <;> simp
-- In the triangular ring T, J = [[0, 1], [0, 0]] has J^2 = 0.
example : !![(0 : ℚ), 1; 0, 0] * !![0, 1; 0, 0] = 0 := by
  rw [Matrix.mul_fin_two]; ext i j; fin_cases i <;> fin_cases j <;> simp
-- The box of M_2(Z) with entries -2..2: 625 matrices, 129 of determinant 0.
example : ((Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ
    Finset.Icc (-2 : ℤ) 2).filter (fun e => e.1 * e.2.2.2 - e.2.1 * e.2.2.1 = 0)).card = 129 := by
  decide +kernel
-- The box of T with entries -2..2: 125 matrices, 80 with nonzero diagonal (the regular ones).
example : ((Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2).filter
    (fun e => e.1 * e.2.2 ≠ 0)).card = 80 := by
  decide +kernel

#print axioms goldie_semiprime_left_goldie_has_semisimple_ring_of_fractions
#print axioms goldie_prime_left_goldie_ring_of_fractions_is_matrix_ring
#print axioms free_algebra_fails_left_ore
