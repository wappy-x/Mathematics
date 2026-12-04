-- Arithmetic groups: the principal congruence subgroup Γ(N) of SL(2, ℤ) has index |SL(2, ℤ/N)| = N³ ∏_{p ∣ N} (1 - 1/p²), reduction mod N is onto, and Γ₀(N) has index N ∏_{p ∣ N} (1 + 1/p).
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.Data.Nat.PrimeFin
import Mathlib.Tactic.NormNum
import Mathlib.Data.ZMod.QuotientRing
import Mathlib.RingTheory.ZMod.LocalRing
import Mathlib.Data.Nat.Totient

open Matrix CongruenceSubgroup
open scoped MatrixGroups

lemma exists_coprime_shift (c d N : ℤ) (hc : c ≠ 0)
    (h : ∀ p : ℕ, p.Prime → (p : ℤ) ∣ c → (p : ℤ) ∣ d → (p : ℤ) ∣ N → False) :
    ∃ t : ℤ, IsCoprime c (d + t * N) := by
  classical
  let ps : Finset ℕ := {p ∈ c.natAbs.primeFactors | ¬ (p : ℤ) ∣ d}
  refine ⟨((ps.prod id : ℕ) : ℤ), ?_⟩
  rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_eq_natAbs]
  apply Nat.coprime_of_dvd
  intro p pp hpc hpd'
  rw [← Int.natCast_dvd] at hpc hpd'
  have hpZ : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp pp
  by_cases hpd : (p : ℤ) ∣ d
  · have h2 : (p : ℤ) ∣ ((ps.prod id : ℕ) : ℤ) * N := by
      have := dvd_sub hpd' hpd
      simpa using this
    rcases hpZ.dvd_or_dvd h2 with h3 | h3
    · rw [Int.natCast_dvd_natCast] at h3
      obtain ⟨q, hq, hq'⟩ := (pp.prime.dvd_finsetProd_iff id).mp h3
      rw [Finset.mem_filter, Nat.mem_primeFactors] at hq
      have hpq : p = q := (Nat.prime_dvd_prime_iff_eq pp hq.1.1).mp hq'
      subst hpq
      exact hq.2 hpd
    · exact h p pp hpc hpd h3
  · have pps : p ∈ ps := Finset.mem_filter.mpr
      ⟨Nat.mem_primeFactors.mpr ⟨pp, Int.natCast_dvd.mp hpc, Int.natAbs_ne_zero.mpr hc⟩, hpd⟩
    have h4 : (p : ℤ) ∣ ((ps.prod id : ℕ) : ℤ) * N :=
      dvd_mul_of_dvd_left (Int.natCast_dvd_natCast.mpr (Finset.dvd_prod_of_mem id pps)) _
    exact hpd (by simpa using dvd_sub hpd' h4)

theorem SL_reduction_mod_N_surjective_aux (N : ℕ) :
    Function.Surjective
      (SpecialLinearGroup.map (Int.castRingHom (ZMod N)) : SL(2, ℤ) →* SL(2, ZMod N)) := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · intro A
    refine ⟨A, ?_⟩
    ext i j
    rfl
  intro A
  obtain ⟨a, ha⟩ := ZMod.intCast_surjective (A 0 0)
  obtain ⟨b, hb⟩ := ZMod.intCast_surjective (A 0 1)
  obtain ⟨c0, hc0⟩ := ZMod.intCast_surjective (A 1 0)
  obtain ⟨d, hd⟩ := ZMod.intCast_surjective (A 1 1)
  obtain ⟨c, hc, hcc⟩ : ∃ c : ℤ, c ≠ 0 ∧ (c : ZMod N) = A 1 0 := by
    by_cases h0 : c0 = 0
    · refine ⟨N, by exact_mod_cast hN.ne', ?_⟩
      rw [← hc0, h0]; simp
    · exact ⟨c0, h0, hc0⟩
  have hdet : (A 0 0) * (A 1 1) - (A 0 1) * (A 1 0) = 1 := by
    have := A.2; rw [Matrix.det_fin_two] at this; exact this
  have hdetZ : (a : ZMod N) * d - b * c = 1 := by rw [ha, hb, hcc, hd]; exact hdet
  obtain ⟨t, ht⟩ := exists_coprime_shift c d N hc (by
    intro p pp hpc hpd hpN
    have h1 : (N : ℤ) ∣ a * d - b * c - 1 := by
      rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; rw [hdetZ]; ring
    have h2 : (p : ℤ) ∣ a * d - b * c :=
      dvd_sub (dvd_mul_of_dvd_right hpd a) (dvd_mul_of_dvd_right hpc b)
    have h3 : (p : ℤ) ∣ 1 := by simpa using dvd_sub h2 (dvd_trans hpN h1)
    have := Int.eq_one_of_dvd_one (by positivity) h3
    exact pp.one_lt.ne' (by exact_mod_cast this))
  obtain ⟨x, y, hxy⟩ := ht
  have hE : (y : ZMod N) * d + x * c = 1 := by
    have := congrArg (fun z : ℤ => (z : ZMod N)) hxy
    simp only [Int.cast_add, Int.cast_mul, Int.cast_one, Int.cast_natCast, ZMod.natCast_self,
      mul_zero, add_zero] at this
    linear_combination this
  let s : ℤ := y * (b + x) + x * (a - y)
  set M : Matrix (Fin 2) (Fin 2) ℤ := !![y + s * c, -x + s * (d + t * N); c, d + t * N] with hM
  have hMdet : M.det = 1 := by rw [hM, Matrix.det_fin_two_of]; linear_combination hxy
  refine ⟨⟨M, hMdet⟩, ?_⟩
  ext i j
  change ((M i j : ℤ) : ZMod N) = A i j
  fin_cases i <;> fin_cases j
  · simp [hM, s, ← ha]
    linear_combination (a : ZMod N) * hE - (y : ZMod N) * hdetZ
  · simp [hM, s, ← hb]
    linear_combination (b : ZMod N) * hE + (x : ZMod N) * hdetZ
  · simp [hM, hcc]
  · simp [hM, hd]

/-- The coprime pairs (primitive vectors) of a commutative ring. -/
def CoprimePairs (R : Type*) [CommRing R] : Type _ := {v : R × R // IsCoprime v.1 v.2}

lemma SL2_bottom_isCoprime {R : Type*} [CommRing R] (A : SL(2, R)) :
    IsCoprime (A 1 0) (A 1 1) :=
  ⟨-A 0 1, A 0 0, by
    have := A.2; rw [Matrix.det_fin_two] at this; linear_combination this⟩

noncomputable def cpX {R : Type*} [CommRing R] (v : CoprimePairs R) : R := Classical.choose v.2

noncomputable def cpY {R : Type*} [CommRing R] (v : CoprimePairs R) : R :=
  Classical.choose (Classical.choose_spec v.2)

lemma cpXY_spec {R : Type*} [CommRing R] (v : CoprimePairs R) :
    cpX v * v.1.1 + cpY v * v.1.2 = 1 :=
  Classical.choose_spec (Classical.choose_spec v.2)

lemma SL2_mk_det {R : Type*} [CommRing R] (v : CoprimePairs R) (t : R) :
    (!![cpY v + t * v.1.1, -cpX v + t * v.1.2; v.1.1, v.1.2] : Matrix (Fin 2) (Fin 2) R).det = 1 := by
  rw [Matrix.det_fin_two_of]; linear_combination cpXY_spec v

/-- The bottom row of a matrix in `SL(2, R)`. -/
def SL2bottom {R : Type*} [CommRing R] (A : SL(2, R)) : CoprimePairs R :=
  ⟨(A 1 0, A 1 1), SL2_bottom_isCoprime A⟩

noncomputable def SL2EquivCoprimePairs (R : Type*) [CommRing R] :
    SL(2, R) ≃ CoprimePairs R × R where
  toFun A := (SL2bottom A,
    cpX (SL2bottom A) * (A 0 0 - cpY (SL2bottom A)) + cpY (SL2bottom A) * (A 0 1 + cpX (SL2bottom A)))
  invFun w := ⟨_, SL2_mk_det w.1 w.2⟩
  left_inv A := by
    have hdet : A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
      have := A.2; rw [Matrix.det_fin_two] at this; exact this
    have hs : cpX (SL2bottom A) * A 1 0 + cpY (SL2bottom A) * A 1 1 = 1 := cpXY_spec _
    have hb1 : (SL2bottom A).1.1 = A 1 0 := rfl
    have hb2 : (SL2bottom A).1.2 = A 1 1 := rfl
    ext i j
    fin_cases i <;> fin_cases j
    · simp only [Fin.zero_eta, Fin.isValue, of_apply, cons_val', cons_val_zero, cons_val_fin_one, hb1]
      linear_combination A 0 0 * hs - cpY (SL2bottom A) * hdet
    · simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one, of_apply, cons_val', cons_val_one,
        cons_val_fin_one, cons_val_zero, hb2]
      linear_combination A 0 1 * hs + cpX (SL2bottom A) * hdet
    · simp [hb1]
    · simp [hb2]
  right_inv w := by
    obtain ⟨v, t⟩ := w
    have hs := cpXY_spec v
    have hb : SL2bottom (⟨_, SL2_mk_det v t⟩ : SL(2, R)) = v := Subtype.ext rfl
    refine Prod.ext hb ?_
    dsimp only
    rw [hb]
    simp only [of_apply, cons_val', cons_val_zero, cons_val_fin_one, cons_val_one]
    linear_combination t * hs

lemma card_SL2_eq (R : Type*) [CommRing R] :
    Nat.card SL(2, R) = Nat.card (CoprimePairs R) * Nat.card R := by
  rw [Nat.card_congr (SL2EquivCoprimePairs R), Nat.card_prod]

/-- Coprime pairs are carried along a ring isomorphism. -/
def CoprimePairs.congr {R S : Type*} [CommRing R] [CommRing S] (e : R ≃+* S) :
    CoprimePairs R ≃ CoprimePairs S :=
  Equiv.subtypeEquiv (e.toEquiv.prodCongr e.toEquiv) fun v =>
    ⟨fun h => h.map e.toRingHom, fun h => by
      have := h.map e.symm.toRingHom
      simpa using this⟩

/-- Coprime pairs in a product ring are coprime pairs in each factor. -/
noncomputable def CoprimePairs.piEquiv {ι : Type*} (R : ι → Type*) [∀ i, CommRing (R i)] :
    CoprimePairs (∀ i, R i) ≃ ∀ i, CoprimePairs (R i) where
  toFun v i := ⟨(v.1.1 i, v.1.2 i), v.2.map (Pi.evalRingHom R i)⟩
  invFun w := ⟨(fun i => (w i).1.1, fun i => (w i).1.2),
    ⟨fun i => cpX (w i), fun i => cpY (w i), funext fun i => cpXY_spec (w i)⟩⟩
  left_inv v := rfl
  right_inv w := rfl

lemma isCoprime_iff_isUnit_or_isUnit {R : Type*} [CommRing R] [IsLocalRing R] (a b : R) :
    IsCoprime a b ↔ IsUnit a ∨ IsUnit b := by
  constructor
  · rintro ⟨x, y, h⟩
    rcases IsLocalRing.isUnit_or_isUnit_of_add_one h with h1 | h1
    · exact Or.inl (isUnit_of_mul_isUnit_right h1)
    · exact Or.inr (isUnit_of_mul_isUnit_right h1)
  · rintro (h | h)
    · obtain ⟨u, rfl⟩ := h
      exact ⟨↑u⁻¹, 0, by simp⟩
    · obtain ⟨u, rfl⟩ := h
      exact ⟨0, ↑u⁻¹, by simp⟩

lemma card_nonunits_add (n : ℕ) [NeZero n] :
    Nat.card {x : ZMod n // ¬ IsUnit x} + n.totient = n := by
  classical
  have e : (ZMod n)ˣ ≃ {x : ZMod n // IsUnit x} :=
    { toFun := fun u => ⟨u, u.isUnit⟩
      invFun := fun x => x.2.unit
      left_inv := fun u => by ext; simp
      right_inv := fun x => by ext; simp }
  rw [Nat.card_eq_fintype_card, ← ZMod.card_units_eq_totient, Fintype.card_congr e,
    Fintype.card_subtype_compl, ZMod.card]
  have := Fintype.card_subtype_le (fun x : ZMod n => IsUnit x)
  rw [ZMod.card] at this
  omega

lemma card_coprimePairs_primePow (p k : ℕ) (hp : p.Prime) (hk : k ≠ 0) :
    (Nat.card (CoprimePairs (ZMod (p ^ k))) : ℚ) = (p : ℚ) ^ (2 * k) * (1 - 1 / (p : ℚ) ^ 2) := by
  classical
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_one_of_ne_zero hk
  have := Fact.mk hp
  have : NeZero (p ^ (j + 1)) := ⟨pow_ne_zero _ hp.ne_zero⟩
  have e : {v : ZMod (p ^ (j + 1)) × ZMod (p ^ (j + 1)) // ¬ IsCoprime v.1 v.2} ≃
      {x : ZMod (p ^ (j + 1)) // ¬ IsUnit x} × {x : ZMod (p ^ (j + 1)) // ¬ IsUnit x} :=
    { toFun := fun v => (⟨v.1.1, fun h => v.2 ((isCoprime_iff_isUnit_or_isUnit _ _).2 (Or.inl h))⟩,
        ⟨v.1.2, fun h => v.2 ((isCoprime_iff_isUnit_or_isUnit _ _).2 (Or.inr h))⟩)
      invFun := fun w => ⟨(w.1.1, w.2.1), by
        rw [isCoprime_iff_isUnit_or_isUnit]; exact not_or.2 ⟨w.1.2, w.2.2⟩⟩
      left_inv := fun v => rfl
      right_inv := fun w => rfl }
  have h1 : Nat.card (CoprimePairs (ZMod (p ^ (j + 1)))) +
      Nat.card {v : ZMod (p ^ (j + 1)) × ZMod (p ^ (j + 1)) // ¬ IsCoprime v.1 v.2} = (p ^ (j + 1)) ^ 2 := by
    unfold CoprimePairs
    rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_subtype_compl,
      Fintype.card_prod, ZMod.card]
    have := Fintype.card_subtype_le (fun v : ZMod (p ^ (j + 1)) × ZMod (p ^ (j + 1)) => IsCoprime v.1 v.2)
    rw [Fintype.card_prod, ZMod.card] at this
    rw [sq]; omega
  have h2 := card_nonunits_add (p ^ (j + 1))
  rw [Nat.totient_prime_pow hp (Nat.succ_pos j)] at h2
  rw [Nat.card_congr e, Nat.card_prod] at h1
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have h1' : (Nat.card (CoprimePairs (ZMod (p ^ (j + 1)))) : ℚ) +
      (Nat.card {x : ZMod (p ^ (j + 1)) // ¬ IsUnit x} : ℚ) ^ 2 = ((p : ℚ) ^ (j + 1)) ^ 2 := by
    exact_mod_cast (by rw [← h1]; ring : _)
  have h2' : (Nat.card {x : ZMod (p ^ (j + 1)) // ¬ IsUnit x} : ℚ) = (p : ℚ) ^ j := by
    have : (Nat.card {x : ZMod (p ^ (j + 1)) // ¬ IsUnit x} : ℚ) + (p : ℚ) ^ j * ((p : ℚ) - 1)
        = (p : ℚ) ^ (j + 1) := by
      have := congrArg (fun z : ℕ => (z : ℚ)) h2
      push_cast [Nat.cast_sub hp.one_le] at this
      exact this
    simp only [pow_succ] at this ⊢
    linear_combination this
  rw [h2'] at h1'
  have hC : (Nat.card (CoprimePairs (ZMod (p ^ (j + 1)))) : ℚ) =
      ((p : ℚ) ^ (j + 1)) ^ 2 - ((p : ℚ) ^ j) ^ 2 := by linear_combination h1'
  rw [hC]
  field_simp
  ring

lemma card_coprimePairs_ZMod (N : ℕ) (hN : N ≠ 0) :
    (Nat.card (CoprimePairs (ZMod N)) : ℚ) =
      (N : ℚ) ^ 2 * ∏ p ∈ N.primeFactors, (1 - 1 / (p : ℚ) ^ 2) := by
  rw [Nat.card_congr ((CoprimePairs.congr (ZMod.equivPi (n := N) hN)).trans (CoprimePairs.piEquiv _)),
    Nat.card_pi]
  push_cast
  have hfac : ∀ p ∈ N.primeFactors, N.factorization p ≠ 0 := fun p hp =>
    (Nat.Prime.factorization_pos_of_dvd (Nat.prime_of_mem_primeFactors hp) hN
      (Nat.dvd_of_mem_primeFactors hp)).ne'
  rw [Finset.prod_coe_sort N.primeFactors
    (fun p => (Nat.card (CoprimePairs (ZMod (p ^ N.factorization p))) : ℚ))]
  rw [Finset.prod_congr rfl (fun p hp => card_coprimePairs_primePow p _
    (Nat.prime_of_mem_primeFactors hp) (hfac p hp)), Finset.prod_mul_distrib]
  congr 1
  have hNq : (N : ℚ) = ∏ p ∈ N.primeFactors, (p : ℚ) ^ (N.factorization p) := by
    exact_mod_cast Nat.prod_primeFactors_pow_factorization hN
  rw [hNq, ← Finset.prod_pow]
  refine Finset.prod_congr rfl fun p _ => ?_
  ring

/-- The upper triangular matrices of `SL(2, ZMod N)` (bottom-left entry zero). -/
def borelSL (N : ℕ) : Subgroup SL(2, ZMod N) where
  carrier := {A | A 1 0 = 0}
  mul_mem' {A B} hA hB := by
    simp only [Set.mem_ofPred_eq] at *
    rw [SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two, hA, hB]
    ring
  one_mem' := by simp
  inv_mem' {A} hA := by
    simp only [Set.mem_ofPred_eq] at *
    rw [SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]
    simp [hA]

lemma mem_borelSL {N : ℕ} {A : SL(2, ZMod N)} : A ∈ borelSL N ↔ A 1 0 = 0 := Iff.rfl

lemma borelSL_det {N : ℕ} (A : borelSL N) : A.1 0 0 * A.1 1 1 = 1 := by
  have h := A.1.2
  rw [Matrix.det_fin_two, mem_borelSL.mp A.2] at h
  simpa using h

lemma borelSL_det' {N : ℕ} (A : borelSL N) : A.1 1 1 * A.1 0 0 = 1 := by
  rw [mul_comm]; exact borelSL_det A

lemma borelSL_mk_det {N : ℕ} (w : (ZMod N)ˣ × ZMod N) :
    (!![(w.1 : ZMod N), w.2; 0, ((w.1⁻¹ : (ZMod N)ˣ) : ZMod N)] :
      Matrix (Fin 2) (Fin 2) (ZMod N)).det = 1 := by
  rw [Matrix.det_fin_two_of]; simp

/-- The upper triangular matrix with diagonal `u, u⁻¹` and corner `b`. -/
def borelMk {N : ℕ} (w : (ZMod N)ˣ × ZMod N) : SL(2, ZMod N) := ⟨_, borelSL_mk_det w⟩

/-- An upper triangular matrix of determinant one is a unit on the diagonal and any corner. -/
def borelEquiv (N : ℕ) : borelSL N ≃ (ZMod N)ˣ × ZMod N where
  toFun A := (⟨A.1 0 0, A.1 1 1, borelSL_det A, borelSL_det' A⟩, A.1 0 1)
  invFun w := ⟨borelMk w, mem_borelSL.mpr rfl⟩
  left_inv A := by
    have h10 := mem_borelSL.mp A.2
    ext i j
    fin_cases i <;> fin_cases j
    · rfl
    · rfl
    · exact h10.symm
    · rfl
  right_inv w := by
    ext <;> rfl

lemma Gamma0_eq_comap_borelSL (N : ℕ) :
    Gamma0 N = (borelSL N).comap (SpecialLinearGroup.map (Int.castRingHom (ZMod N))) := by
  ext A
  rw [Subgroup.mem_comap, mem_borelSL, Gamma0_mem]
  rfl

lemma card_borelSL (N : ℕ) [NeZero N] : Nat.card (borelSL N) = N.totient * N := by
  rw [Nat.card_congr (borelEquiv N), Nat.card_prod, Nat.card_zmod, Nat.card_eq_fintype_card,
    ZMod.card_units_eq_totient]

lemma card_SL2_ZMod (N : ℕ) (hN : N ≠ 0) :
    (Nat.card SL(2, ZMod N) : ℚ) = (N : ℚ) ^ 3 * ∏ p ∈ N.primeFactors, (1 - 1 / (p : ℚ) ^ 2) := by
  rw [card_SL2_eq, Nat.cast_mul, card_coprimePairs_ZMod N hN, Nat.card_zmod]
  ring

#print axioms exists_coprime_shift
#print axioms SL_reduction_mod_N_surjective_aux
#print axioms CoprimePairs
#print axioms SL2_bottom_isCoprime
#print axioms cpX
#print axioms cpY
#print axioms cpXY_spec
#print axioms SL2_mk_det
#print axioms SL2bottom
#print axioms SL2EquivCoprimePairs
#print axioms card_SL2_eq
#print axioms CoprimePairs.congr
#print axioms CoprimePairs.piEquiv
#print axioms isCoprime_iff_isUnit_or_isUnit
#print axioms card_nonunits_add
#print axioms card_coprimePairs_primePow
#print axioms card_coprimePairs_ZMod
#print axioms borelSL
#print axioms mem_borelSL
#print axioms borelSL_det
#print axioms borelSL_det'
#print axioms borelSL_mk_det
#print axioms borelMk
#print axioms borelEquiv
#print axioms Gamma0_eq_comap_borelSL
#print axioms card_borelSL
#print axioms card_SL2_ZMod

/-- For every level `N ≥ 1`, the index of the principal congruence subgroup `Γ(N)` (the matrices
of `SL(2, ℤ)` that reduce to the identity mod `N`) equals the number of determinant-one matrices
on the clock of `N`, and that number is `N³` times the product over the primes `p` dividing `N`
of `1 - 1/p²`. -/
theorem index_Gamma_eq_card_SL_mod_N (N : ℕ) (hN : N ≠ 0) :
    (Gamma N).index = Nat.card (SL(2, ZMod N)) ∧
      ((Gamma N).index : ℚ) = (N : ℚ) ^ 3 * ∏ p ∈ N.primeFactors, (1 - 1 / (p : ℚ) ^ 2) := by
  have h1 : (Gamma N).index = Nat.card (SL(2, ZMod N)) := by
    show (SpecialLinearGroup.map (Int.castRingHom (ZMod N))).ker.index = _
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr (SL_reduction_mod_N_surjective_aux N),
      Subgroup.card_top]
  refine ⟨h1, ?_⟩
  rw [h1, card_SL2_ZMod N hN]

/-- Every determinant-one matrix on the clock of `N` is the reduction mod `N` of a whole-number
matrix of determinant one: reduction `SL(2, ℤ) → SL(2, ℤ/N)` is onto. -/
theorem SL_reduction_mod_N_surjective (N : ℕ) :
    Function.Surjective
      (SpecialLinearGroup.map (Int.castRingHom (ZMod N)) : SL(2, ℤ) →* SL(2, ZMod N)) := by
  exact SL_reduction_mod_N_surjective_aux N

/-- For every level `N ≥ 1`, the subgroup `Γ₀(N)` (bottom-left entry divisible by `N`) has index
`N` times the product over the primes `p` dividing `N` of `1 + 1/p` in `SL(2, ℤ)`. -/
theorem index_Gamma0_eq (N : ℕ) (hN : N ≠ 0) :
    ((Gamma0 N).index : ℚ) = (N : ℚ) * ∏ p ∈ N.primeFactors, (1 + 1 / (p : ℚ)) := by
  have : NeZero N := ⟨hN⟩
  have hidx : (Gamma0 N).index = (borelSL N).index := by
    rw [Gamma0_eq_comap_borelSL]
    exact Subgroup.index_comap_of_surjective _ (SL_reduction_mod_N_surjective_aux N)
  have hcard := (borelSL N).card_mul_index
  rw [card_borelSL] at hcard
  have hcardQ : ((N.totient : ℚ) * N) * ((borelSL N).index : ℚ) =
      (N : ℚ) ^ 3 * ∏ p ∈ N.primeFactors, (1 - 1 / (p : ℚ) ^ 2) := by
    rw [← card_SL2_ZMod N hN]; exact_mod_cast hcard
  rw [Nat.totient_eq_mul_prod_factors] at hcardQ
  set P := ∏ p ∈ N.primeFactors, (1 - (p : ℚ)⁻¹) with hP
  have hP0 : P ≠ 0 := by
    rw [hP, Finset.prod_ne_zero_iff]
    intro p hp
    have h2 : (2 : ℚ) ≤ p := by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le
    have : (p : ℚ)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by linarith)
    linarith
  have hN0 : (N : ℚ) ≠ 0 := by exact_mod_cast hN
  have hprod : ∏ p ∈ N.primeFactors, (1 - 1 / (p : ℚ) ^ 2) =
      P * ∏ p ∈ N.primeFactors, (1 + 1 / (p : ℚ)) := by
    rw [hP, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun p hp => ?_
    have : (p : ℚ) ≠ 0 := by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).ne_zero
    field_simp
    ring
  rw [hidx]
  rw [hprod] at hcardQ
  have key : ((borelSL N).index : ℚ) * ((N : ℚ) ^ 2 * P) =
      ((N : ℚ) * ∏ p ∈ N.primeFactors, (1 + 1 / (p : ℚ))) * ((N : ℚ) ^ 2 * P) := by
    linear_combination hcardQ
  exact mul_right_cancel₀ (mul_ne_zero (pow_ne_zero 2 hN0) hP0) key

-- The card's numbers: the formula gives 6 for N = 2 and 24 for N = 3.
example : (2 : ℚ) ^ 3 * (1 - 1 / 2 ^ 2) = 6 := by norm_num
example : (3 : ℚ) ^ 3 * (1 - 1 / 3 ^ 2) = 24 := by norm_num
-- The wrong factors from "What breaks": (1 - 1/p) gives 18, N³ alone gives 27.
example : (3 : ℚ) ^ 3 * (1 - 1 / 3) = 18 := by norm_num
-- |SL(2, ℤ/p)| = p (p² - 1): 6 for p = 2, 24 for p = 3.
example : 2 * (2 ^ 2 - 1) = 6 ∧ 3 * (3 ^ 2 - 1) = 24 := by decide
-- Counting every determinant-one matrix on the clocks of 2 and 3 directly.
example : Fintype.card (SL(2, ZMod 2)) = 6 := by decide
example : Fintype.card (SL(2, ZMod 3)) = 24 := by decide
-- Γ₀(p) has index p + 1: 12 for p = 11.
example : (11 : ℚ) * (1 + 1 / 11) = 12 := by norm_num
-- Γ₀(N) for N = 2, ..., 8 by the formula: 3, 4, 6, 6, 12, 8, 12.
example : (2 : ℚ) * (1 + 1/2) = 3 ∧ (3 : ℚ) * (1 + 1/3) = 4 ∧ (4 : ℚ) * (1 + 1/2) = 6 ∧
    (5 : ℚ) * (1 + 1/5) = 6 ∧ (6 : ℚ) * ((1 + 1/2) * (1 + 1/3)) = 12 ∧
    (7 : ℚ) * (1 + 1/7) = 8 ∧ (8 : ℚ) * (1 + 1/2) = 12 := by norm_num
-- -I lies in Γ(2) but not in Γ(3), so Γ(3) has 24 / 2 = 12 tiles in PSL(2, ℤ).
example : (-1 : SL(2, ℤ)) ∈ Gamma 2 := by
  rw [Gamma_mem]; decide
example : (-1 : SL(2, ℤ)) ∉ Gamma 3 := by
  rw [Gamma_mem]; decide
example : 24 / 2 = 12 := by decide

#print axioms index_Gamma_eq_card_SL_mod_N
#print axioms SL_reduction_mod_N_surjective
#print axioms index_Gamma0_eq
