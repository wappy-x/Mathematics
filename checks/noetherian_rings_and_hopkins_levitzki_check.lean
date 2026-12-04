-- Noetherian rings without commutativity: a left Artinian ring has a nilpotent Jacobson radical, finite length and is left Noetherian, polynomials over a left Noetherian ring are left Noetherian, and in a left Noetherian ring every nil one-sided ideal is nilpotent.
import Mathlib.RingTheory.HopkinsLevitzki
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum.GCD

open Polynomial in
theorem ncMemLC {R : Type*} [Ring R] (I : Ideal R[X]) (n : ℕ) (x : R) :
    x ∈ I.leadingCoeffNth n ↔ ∃ p ∈ I, degree p ≤ n ∧ p.leadingCoeff = x := by
  simp only [Ideal.leadingCoeffNth, Ideal.degreeLE, Submodule.mem_map, lcoeff_apply, Submodule.mem_inf,
    mem_degreeLE]
  constructor
  · rintro ⟨p, ⟨hpdeg, hpI⟩, rfl⟩
    rcases lt_or_eq_of_le hpdeg with hpdeg | hpdeg
    · refine ⟨0, I.zero_mem, bot_le, ?_⟩
      rw [leadingCoeff_zero, eq_comm]
      exact coeff_eq_zero_of_degree_lt hpdeg
    · refine ⟨p, hpI, le_of_eq hpdeg, ?_⟩
      rw [Polynomial.leadingCoeff, natDegree, hpdeg, Nat.cast_withBot, WithBot.unbotD_coe]
  · rintro ⟨p, hpI, hpdeg, rfl⟩
    have : natDegree p + (n - natDegree p) = n :=
      add_tsub_cancel_of_le (natDegree_le_of_degree_le hpdeg)
    refine ⟨p * X ^ (n - natDegree p), ⟨?_, ?_⟩, ?_⟩
    · apply le_trans (degree_mul_le _ _) _
      apply le_trans (add_le_add degree_le_natDegree (degree_X_pow_le _)) _
      rw [← Nat.cast_add, this]
    · show p * X ^ (n - natDegree p) ∈ I
      rw [← X_pow_mul]; exact I.mul_mem_left _ hpI
    · rw [Polynomial.leadingCoeff, ← coeff_mul_X_pow p (n - natDegree p), this]

#print axioms ncMemLC

open Polynomial in
theorem ncLCMono {R : Type*} [Ring R] (I : Ideal R[X]) {m n : ℕ} (H : m ≤ n) :
    I.leadingCoeffNth m ≤ I.leadingCoeffNth n := by
  intro r hr
  simp only [ncMemLC] at hr ⊢
  rcases hr with ⟨p, hpI, hpdeg, rfl⟩
  refine ⟨p * X ^ (n - m), ?_, ?_, leadingCoeff_mul_X_pow⟩
  · rw [← X_pow_mul]; exact I.mul_mem_left _ hpI
  refine le_trans (degree_mul_le _ _) ?_
  grw [hpdeg, degree_X_pow_le]
  rw [← Nat.cast_add, add_tsub_cancel_of_le H]

#print axioms ncLCMono

open Polynomial in
theorem ncFGDegreeLE {R : Type*} [Ring R] [IsNoetherianRing R] (I : Ideal R[X]) (n : ℕ) :
    Submodule.FG (I.degreeLE n) :=
  letI := Classical.decEq R
  isNoetherian_submodule_left.1
    (isNoetherian_of_fg_of_noetherian _ ⟨_, degreeLE_eq_span_X_pow.symm⟩) _

#print axioms ncFGDegreeLE

theorem lvPairs {R : Type*} [Ring R] (T N : Set R) (hTN : ∀ x ∈ T, ∀ y ∈ T, x * y ∈ N) :
    ∀ (k : ℕ) (l : List R), (∀ x ∈ l, x ∈ T) → l.length = 2 * k →
      ∃ l' : List R, (∀ x ∈ l', x ∈ N) ∧ l'.length = k ∧ l'.prod = l.prod := by
  intro k
  induction k with
  | zero =>
    intro l _ hlen
    refine ⟨[], by simp, rfl, ?_⟩
    rw [List.length_eq_zero_iff.mp hlen]
  | succ k ih =>
    intro l hl hlen
    match l, hlen with
    | x :: y :: rest, hlen =>
      have hlen' : rest.length = 2 * k := by simp at hlen; omega
      obtain ⟨l', hl', hlen'', hprod⟩ :=
        ih rest (fun z hz => hl z (by simp [hz])) hlen'
      refine ⟨(x * y) :: l', ?_, by simp [hlen''], ?_⟩
      · intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · exact hTN _ (hl _ (by simp)) _ (hl _ (by simp))
        · exact hl' z hz
      · simp [hprod, mul_assoc]

#print axioms lvPairs

theorem lvPowSucc {R : Type*} [Ring R] (a b : R) (n : ℕ) :
    (a * b) ^ (n + 1) = a * (b * a) ^ n * b := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, ih, pow_succ]; simp only [mul_assoc]

#print axioms lvPowSucc

theorem lvKey {R : Type*} [Ring R] [IsNoetherianRing R] :
    ∃ N : Ideal R, (∀ x ∈ N, ∀ r : R, x * r ∈ N) ∧
      (∃ m, ∀ l : List R, (∀ x ∈ l, x ∈ N) → l.length = m → l.prod = 0) ∧
      (∀ a : R, (∀ r, a * r * a ∈ N) → a ∈ N) := by
  obtain ⟨N, ⟨hNr, m, hm⟩, hmax⟩ := set_has_maximal_iff_noetherian.mpr (inferInstance : IsNoetherian R R)
    {N : Ideal R | (∀ x ∈ N, ∀ r : R, x * r ∈ N) ∧
      ∃ m, ∀ l : List R, (∀ x ∈ l, x ∈ N) → l.length = m → l.prod = 0}
    ⟨⊥, fun x hx r => by simp [(Submodule.mem_bot R).1 hx], 1, fun l hl hlen => by
      obtain ⟨x, rfl⟩ := List.length_eq_one_iff.mp hlen
      simpa using (Submodule.mem_bot R).1 (hl x (by simp))⟩
  refine ⟨N, hNr, ⟨m, hm⟩, fun a ha => ?_⟩
  let T : Ideal R := Submodule.span R ((N : Set R) ∪ Set.range (a * ·))
  have hNT : N ≤ T := fun x hx => Submodule.subset_span (Or.inl hx)
  have hTr : ∀ x ∈ T, ∀ r : R, x * r ∈ T := by
    intro x hx r
    induction hx using Submodule.span_induction with
    | mem y hy =>
      rcases hy with hy | ⟨s, rfl⟩
      · exact Submodule.subset_span (Or.inl (hNr y hy r))
      · exact Submodule.subset_span (Or.inr ⟨s * r, by simp [mul_assoc]⟩)
    | zero => simp
    | add y z _ _ hy hz => rw [add_mul]; exact T.add_mem hy hz
    | smul c y _ hy => rw [smul_eq_mul, mul_assoc]; exact T.mul_mem_left c hy
  have hxa : ∀ x ∈ T, x * a ∈ N := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem y hy =>
      rcases hy with hy | ⟨s, rfl⟩
      · exact hNr y hy a
      · exact ha s
    | zero => simp
    | add y z _ _ hy hz => rw [add_mul]; exact N.add_mem hy hz
    | smul c y _ hy => rw [smul_eq_mul, mul_assoc]; exact Ideal.mul_mem_left N c hy
  have hTT' : ∀ y ∈ T, ∀ x ∈ T, x * y ∈ N := by
    intro y hy
    induction hy using Submodule.span_induction with
    | mem y hy =>
      intro x hx
      rcases hy with hy | ⟨s, rfl⟩
      · exact Ideal.mul_mem_left N x hy
      · show x * (a * s) ∈ N
        rw [← mul_assoc]; exact hNr _ (hxa x hx) s
    | zero => simp
    | add y z _ _ hy hz => intro x hx; rw [mul_add]; exact N.add_mem (hy x hx) (hz x hx)
    | smul c y _ hy =>
      intro x hx; rw [smul_eq_mul, ← mul_assoc]; exact hy (x * c) (hTr x hx c)
  have hTnil : ∀ l : List R, (∀ x ∈ l, x ∈ T) → l.length = 2 * m → l.prod = 0 := by
    intro l hl hlen
    obtain ⟨l', hl', hlen', hprod⟩ :=
      lvPairs (T : Set R) (N : Set R) (fun x hx y hy => hTT' y hy x hx) m l hl hlen
    rw [← hprod]; exact hm l' hl' hlen'
  have hTeq : N = T := by
    by_contra hne
    exact hmax T ⟨hTr, 2 * m, hTnil⟩ (lt_of_le_of_ne hNT hne)
  rw [hTeq]
  exact Submodule.subset_span (Or.inr ⟨1, mul_one a⟩)

#print axioms lvKey

theorem lvRight {R : Type*} [Ring R] [IsNoetherianRing R] (N : Ideal R)
    (hNr : ∀ x ∈ N, ∀ r : R, x * r ∈ N) (hsp : ∀ a : R, (∀ r, a * r * a ∈ N) → a ∈ N)
    (J : Set R) (hJr : ∀ x ∈ J, ∀ r : R, x * r ∈ J) (hJn : ∀ x ∈ J, IsNilpotent x) :
    J ⊆ N := by
  intro x0 hx0
  by_contra hx0N
  obtain ⟨L, ⟨a, ⟨haJ, haN⟩, rfl⟩, hLmax⟩ :=
    set_has_maximal_iff_noetherian.mpr (inferInstance : IsNoetherian R R)
      {L : Ideal R | ∃ a, (a ∈ J ∧ a ∉ N) ∧ Submodule.comap (LinearMap.toSpanSingleton R R a) N = L}
      ⟨_, x0, ⟨hx0, hx0N⟩, rfl⟩
  apply haN
  apply hsp
  intro r
  have hbJ : a * r ∈ J := hJr a haJ r
  obtain ⟨n, hn⟩ := hJn _ hbJ
  have hex : ∃ k, (a * r) ^ (k + 1) ∈ N := ⟨n, by rw [pow_succ, hn, zero_mul]; exact N.zero_mem⟩
  classical
  have hkN : (a * r) ^ (Nat.find hex + 1) ∈ N := Nat.find_spec hex
  rcases hkk : Nat.find hex with _ | i
  · rw [hkk] at hkN
    exact hNr _ (by simpa using hkN) a
  · rw [hkk] at hkN
    have hy : (a * r) ^ (i + 1) ∉ N := Nat.find_min hex (by omega)
    have hyeq : (a * r) ^ (i + 1) = a * (r * (a * r) ^ i) := by
      rw [pow_succ', mul_assoc]
    have hyJ : (a * r) ^ (i + 1) ∈ J := by rw [hyeq]; exact hJr a haJ _
    have hle : Submodule.comap (LinearMap.toSpanSingleton R R a) N ≤
        Submodule.comap (LinearMap.toSpanSingleton R R ((a * r) ^ (i + 1))) N := by
      intro z hz
      simp only [Submodule.mem_comap, LinearMap.toSpanSingleton_apply, smul_eq_mul] at hz ⊢
      rw [hyeq, ← mul_assoc]; exact hNr _ hz _
    have heq : Submodule.comap (LinearMap.toSpanSingleton R R a) N =
        Submodule.comap (LinearMap.toSpanSingleton R R ((a * r) ^ (i + 1))) N := by
      by_contra hne
      exact hLmax _ ⟨_, ⟨hyJ, hy⟩, rfl⟩ (lt_of_le_of_ne hle hne)
    have hb : a * r ∈ Submodule.comap (LinearMap.toSpanSingleton R R ((a * r) ^ (i + 1))) N := by
      simp only [Submodule.mem_comap, LinearMap.toSpanSingleton_apply, smul_eq_mul]
      rw [← pow_succ']; exact hkN
    rw [← heq] at hb
    simpa only [Submodule.mem_comap, LinearMap.toSpanSingleton_apply, smul_eq_mul] using hb

#print axioms lvRight

/-- **Hopkins-Levitzki.** In a ring with 1 where every falling chain of left ideals stops
(left Artinian), the Jacobson radical J is nilpotent, the ring has finite length as a left
module over itself (a finite stack of simple layers R ⊇ J ⊇ J² ⊇ ⋯ ⊇ Jᵐ = 0), and so every
growing chain of left ideals stops too (left Noetherian). Mathlib's `IsArtinianRing` and
`IsNoetherianRing` are the left-ideal conditions. -/
theorem left_artinian_ring_is_left_noetherian (R : Type*) [Ring R] [IsArtinianRing R] :
    IsNilpotent (Ring.jacobson R) ∧ IsFiniteLength R R ∧ IsNoetherianRing R := by
  exact ⟨IsSemiprimaryRing.isNilpotent, (isArtinianRing_iff_isFiniteLength R).mp ‹_›, inferInstance⟩

/-- **The basis theorem for R[x].** If R is a ring (not necessarily commutative) in which every
growing chain of left ideals stops, then the same holds for the polynomial ring R[x] in a
variable x that commutes with every coefficient. -/
theorem polynomial_over_left_noetherian_is_left_noetherian (R : Type*) [Ring R]
    [IsNoetherianRing R] : IsNoetherianRing (Polynomial R) := by
  have inst : IsNoetherianRing R := ‹_›
  exact isNoetherianRing_iff.2
    ⟨fun I : Ideal (Polynomial R) =>
      let M := inst.wf.min (Set.range I.leadingCoeffNth) ⟨_, ⟨0, rfl⟩⟩
      have hm : M ∈ Set.range I.leadingCoeffNth := WellFounded.min_mem _ _ _
      let ⟨N, HN⟩ := hm
      let ⟨s, hs⟩ := ncFGDegreeLE I N
      have hm2 : ∀ k, I.leadingCoeffNth k ≤ M := fun k =>
        Or.casesOn (le_or_gt k N) (fun h => HN ▸ ncLCMono I h) fun h _ hx =>
          Classical.by_contradiction fun hxm =>
            have : ¬M < I.leadingCoeffNth k := by
              refine WellFounded.not_lt_min inst.wf _ ?_; exact ⟨k, rfl⟩
            this ⟨HN ▸ ncLCMono I (le_of_lt h), fun H => hxm (H hx)⟩
      have hs2 : ∀ {x}, x ∈ I.degreeLE N → x ∈ Ideal.span (↑s : Set (Polynomial R)) :=
        hs ▸ fun hx =>
          Submodule.span_induction (hx := hx) (fun _ hx => Ideal.subset_span hx) (Ideal.zero_mem _)
            (fun _ _ _ _ => Ideal.add_mem _) fun c f _ hf => f.C_mul' c ▸ Ideal.mul_mem_left _ _ hf
      ⟨s, le_antisymm (Ideal.span_le.2 fun x hx =>
          have : x ∈ I.degreeLE N := hs ▸ Submodule.subset_span hx
          this.2) <| by
        have : Submodule.span (Polynomial R) ↑s = Ideal.span ↑s := rfl
        rw [this]
        intro p hp
        generalize hn : p.natDegree = k
        induction k using Nat.strong_induction_on generalizing p with | _ k ih
        rcases le_or_gt k N with h | h
        · subst k
          refine hs2 ⟨Polynomial.mem_degreeLE.2
            (le_trans Polynomial.degree_le_natDegree <| WithBot.coe_le_coe.2 h), hp⟩
        · have hp0 : p ≠ 0 := by
            rintro rfl
            cases hn
            exact Nat.not_lt_zero _ h
          have : (0 : R) ≠ 1 := by
            intro h
            apply hp0
            ext i
            refine (mul_one _).symm.trans ?_
            rw [← h, mul_zero]
            rfl
          have : Nontrivial R := ⟨⟨0, 1, this⟩⟩
          have : p.leadingCoeff ∈ I.leadingCoeffNth N := by
            rw [HN]
            exact hm2 k ((ncMemLC I _ _).2
              ⟨_, hp, hn ▸ Polynomial.degree_le_natDegree, rfl⟩)
          rw [ncMemLC] at this
          rcases this with ⟨q, hq, hdq, hlqp⟩
          have hq0 : q ≠ 0 := by
            intro H
            rw [← Polynomial.leadingCoeff_eq_zero] at H
            rw [hlqp, Polynomial.leadingCoeff_eq_zero] at H
            exact hp0 H
          have h1 : p.degree = (q * Polynomial.X ^ (k - q.natDegree)).degree := by
            rw [Polynomial.degree_mul', Polynomial.degree_X_pow]
            · rw [Polynomial.degree_eq_natDegree hp0, Polynomial.degree_eq_natDegree hq0]
              rw [← Nat.cast_add, add_tsub_cancel_of_le, hn]
              exact le_trans (Polynomial.natDegree_le_of_degree_le hdq) (le_of_lt h)
            rw [Polynomial.leadingCoeff_X_pow, mul_one]
            exact mt Polynomial.leadingCoeff_eq_zero.1 hq0
          have h2 : p.leadingCoeff = (q * Polynomial.X ^ (k - q.natDegree)).leadingCoeff := by
            rw [← hlqp, Polynomial.leadingCoeff_mul_X_pow]
          have := Polynomial.degree_sub_lt_left h1 hp0 h2
          rw [Polynomial.degree_eq_natDegree hp0] at this
          rw [← sub_add_cancel p (q * Polynomial.X ^ (k - q.natDegree)), ← Polynomial.X_pow_mul]
          rw [← Polynomial.X_pow_mul] at this
          have hqI : Polynomial.X ^ (k - q.natDegree) * q ∈ I := I.mul_mem_left _ hq
          refine Ideal.add_mem _ ?_ (Ideal.mul_mem_left _ _ ?_)
          · by_cases hpq : p - Polynomial.X ^ (k - q.natDegree) * q = 0
            · rw [hpq]
              exact Ideal.zero_mem _
            refine ih _ ?_ (I.sub_mem hp hqI) rfl
            rwa [Polynomial.degree_eq_natDegree hpq, Nat.cast_lt, hn] at this
          exact hs2 ⟨Polynomial.mem_degreeLE.2 hdq, hq⟩⟩⟩

/-- **Levitzki.** In a left Noetherian ring, a one-sided ideal I (an additive subgroup closed
under multiplying on the left by the ring, or closed under multiplying on the right) all of whose
elements are nilpotent is itself nilpotent: there is one m such that every product of m elements
of I is 0. -/
theorem nil_one_sided_ideal_of_left_noetherian_is_nilpotent (R : Type*) [Ring R]
    [IsNoetherianRing R] (I : AddSubgroup R)
    (hI : (∀ r x : R, x ∈ I → r * x ∈ I) ∨ (∀ r x : R, x ∈ I → x * r ∈ I))
    (hnil : ∀ x ∈ I, IsNilpotent x) :
    ∃ m : ℕ, ∀ x : Fin m → R, (∀ i, x i ∈ I) → (List.ofFn x).prod = 0 := by
  obtain ⟨N, hNr, ⟨m, hm⟩, hsp⟩ := lvKey (R := R)
  have hIN : ∀ x ∈ I, x ∈ N := by
    rcases hI with hl | hr
    · intro a ha
      refine lvRight N hNr hsp {x | ∃ s, x = a * s} ?_ ?_ ⟨1, (mul_one a).symm⟩
      · rintro x ⟨s, rfl⟩ r
        exact ⟨s * r, mul_assoc _ _ _⟩
      · rintro x ⟨s, rfl⟩
        obtain ⟨n, hn⟩ := hnil _ (hl s a ha)
        exact ⟨n + 1, by rw [lvPowSucc, hn, mul_zero, zero_mul]⟩
    · intro a ha
      exact lvRight N hNr hsp (I : Set R) (fun x hx r => hr r x hx) hnil ha
  refine ⟨m, fun x hx => hm _ ?_ List.length_ofFn⟩
  intro y hy
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hy
  exact hIN _ (hx i)

/-! The card's worked numbers. -/

-- A left multiple stays in I_3: (3, 5/7, -2/9)(0, 1/8, 0) = (0, 3/8, 0).
example : !![(3 : ℚ), 5/7; 0, -2/9] * !![0, 1/8; 0, 0] = !![0, 3/8; 0, 0] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

-- A right multiple leaves I_1: (0, 1/2, 0)(0, 0, 1/3) = (0, 1/6, 0), and (1/6) / (1/2) = 1/3.
example : !![(0 : ℚ), 1/2; 0, 0] * !![0, 0; 0, 1/3] = !![0, 1/6; 0, 0] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

example : ((1 : ℚ) / 6) / (1 / 2) = 1 / 3 := by norm_num

-- The right ideal from 3/7 reaches 5/11: c = (5/11) / (3/7) = 35/33.
example : !![(0 : ℚ), 3/7; 0, 0] * !![0, 0; 0, 35/33] = !![0, 5/11; 0, 0] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

-- 1/2, 3/4, 5/6 over 12 are 6, 9, 10 with gcd 1, so they span (1/12)Z; 5/6 - 3/4 = 1/12.
example : Nat.lcm (Nat.lcm 2 4) 6 = 12 := by norm_num
example : Nat.gcd (Nat.gcd 6 9) 10 = 1 := by norm_num
example : ((1 : ℚ) / 2) * 12 = 6 ∧ ((3 : ℚ) / 4) * 12 = 9 ∧ ((5 : ℚ) / 6) * 12 = 10 := by
  norm_num
example : (5 : ℚ) / 6 - 3 / 4 = 1 / 12 := by norm_num

-- Each step of the left chain (1/2)Z ⊂ (1/4)Z ⊂ ⋯ is strict: 1/2^(k+1) over 1/2^k is 1/2.
example : ∀ k ∈ Finset.range 7, ((1 : ℚ) / 2 ^ (k + 1)) / (1 / 2 ^ k) = 1 / 2 := by
  decide +kernel

-- Hopkins-Levitzki layer counts: T_2 has layers 2 + 1 = 3, T_3 has 3 + 2 + 1 = 6 = 3 · 4 / 2.
example : 2 + 1 = 2 * 3 / 2 ∧ 3 + 2 + 1 = 3 * 4 / 2 := by decide

-- Leading coefficients in T_2(F_2)[x]: degree ≤ n parts of dimension 0, 2, 5, 8 give 0, 2, 3, 3.
example : (2 - 0, 5 - 2, 8 - 5) = (2, 3, 3) := by decide

-- Z is not Artinian: 2Z > 4Z > ⋯ > 64Z, since 2^k is not a multiple of 2^(k+1).
example : ∀ k ∈ Finset.Icc 1 5, 2 ^ k % 2 ^ (k + 1) ≠ 0 := by decide

-- M_2(Q): E12² = 0, yet (E12 + E21)² is the identity, and E21 E12 = E22.
example : !![(0 : ℚ), 1; 0, 0] * !![0, 1; 0, 0] = 0 := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]
example : !![(0 : ℚ), 1; 1, 0] * !![0, 1; 1, 0] = 1 := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]
example : !![(0 : ℚ), 0; 1, 0] * !![0, 1; 0, 0] = !![0, 0; 0, 1] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

#print axioms left_artinian_ring_is_left_noetherian
#print axioms polynomial_over_left_noetherian_is_left_noetherian
#print axioms nil_one_sided_ideal_of_left_noetherian_is_nilpotent
