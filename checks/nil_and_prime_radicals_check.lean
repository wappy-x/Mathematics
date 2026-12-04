-- Nil and prime radicals: in any ring with 1 the prime radical lies in the largest nil ideal, which lies in the Jacobson radical, while a nil ideal need not be nilpotent and the Jacobson radical need not be nil.
import Mathlib.RingTheory.TwoSidedIdeal.Lattice
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.Localization.AtPrime.Basic
import Mathlib.RingTheory.Ideal.Int
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.RingTheory.Nilpotent.Lemmas
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.Order.Zorn
import Mathlib.Tactic.NoncommRing

/-- If `a` is nilpotent and `b` lies in a nil two-sided ideal, then `a + b` is nilpotent. -/
theorem nilRadHelper_add_isNilpotent {R : Type*} [Ring R] {N : TwoSidedIdeal R} {a b : R}
    (ha : IsNilpotent a) (hb : b ∈ N) (hN : ∀ x ∈ N, IsNilpotent x) :
    IsNilpotent (a + b) := by
  obtain ⟨n, hn⟩ := ha
  have key : ∀ m : ℕ, (a + b) ^ m - a ^ m ∈ N := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      have e : (a + b) ^ (m + 1) - a ^ (m + 1) = ((a + b) ^ m - a ^ m) * (a + b) + a ^ m * b := by
        rw [pow_succ, pow_succ]; noncomm_ring
      rw [e]
      exact N.add_mem (N.mul_mem_right _ _ ih) (N.mul_mem_left _ _ hb)
  have h := key n
  rw [hn, sub_zero] at h
  obtain ⟨k, hk⟩ := hN _ h
  exact ⟨n * k, by rw [pow_mul, hk]⟩

/-- The sum of all nil two-sided ideals is nil. -/
theorem nilRadHelper_sSup_nil {R : Type*} [Ring R] :
    ∀ x ∈ sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x}, IsNilpotent x := by
  set S := {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x} with hS
  have hsup : ∀ N₁ ∈ S, ∀ N₂ ∈ S, N₁ ⊔ N₂ ∈ S := by
    intro N₁ h1 N₂ h2 x hx
    obtain ⟨y, hy, z, hz, rfl⟩ := TwoSidedIdeal.mem_sup.mp hx
    exact nilRadHelper_add_isNilpotent (h1 y hy) hz h2
  have hbot : (⊥ : TwoSidedIdeal R) ∈ S := by
    intro x hx
    rw [TwoSidedIdeal.mem_bot] at hx
    exact ⟨1, by simp [hx]⟩
  let M : TwoSidedIdeal R := TwoSidedIdeal.mk' {x | ∃ N ∈ S, x ∈ N}
    ⟨⊥, hbot, TwoSidedIdeal.zero_mem _⟩
    (by
      rintro x y ⟨N₁, h1, hx⟩ ⟨N₂, h2, hy⟩
      exact ⟨N₁ ⊔ N₂, hsup _ h1 _ h2,
        TwoSidedIdeal.add_mem _ (TwoSidedIdeal.mem_sup_left hx) (TwoSidedIdeal.mem_sup_right hy)⟩)
    (by rintro x ⟨N, h, hx⟩; exact ⟨N, h, TwoSidedIdeal.neg_mem _ hx⟩)
    (by rintro x y ⟨N, h, hy⟩; exact ⟨N, h, TwoSidedIdeal.mul_mem_left _ _ _ hy⟩)
    (by rintro x y ⟨N, h, hx⟩; exact ⟨N, h, TwoSidedIdeal.mul_mem_right _ _ _ hx⟩)
  have hle : sSup S ≤ M := sSup_le fun N hN x hx =>
    (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ x).mpr ⟨N, hN, hx⟩
  intro x hx
  obtain ⟨N, hN, hxN⟩ := (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ x).mp (hle hx)
  exact hN x hxN

/-- A nil two-sided ideal lies in the Jacobson radical. -/
theorem nilRadHelper_nil_le_jacobson {R : Type*} [Ring R] (N : TwoSidedIdeal R)
    (hN : ∀ x ∈ N, IsNilpotent x) : N.asIdeal ≤ Ring.jacobson R := by
  intro x hx
  rw [TwoSidedIdeal.mem_asIdeal] at hx
  rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_iff]
  intro y
  obtain ⟨u, hu⟩ := (hN _ (N.mul_mem_left y x hx)).isUnit_add_one
  refine ⟨↑u⁻¹, ?_⟩
  rw [Ideal.mem_bot]
  calc (↑u⁻¹ : R) * y * x + ↑u⁻¹ - 1 = ↑u⁻¹ * (y * x + 1) - 1 := by noncomm_ring
    _ = 0 := by rw [← hu, Units.inv_mul, sub_self]

/-- A non-nilpotent element avoids some prime two-sided ideal. -/
theorem nilRadHelper_exists_prime {R : Type*} [Ring R] (x : R) (hx : ¬ IsNilpotent x) :
    ∃ P : TwoSidedIdeal R,
      (P ≠ ⊤ ∧ ∀ a b : R, (∀ r : R, a * r * b ∈ P) → a ∈ P ∨ b ∈ P) ∧ x ∉ P := by
  set T := {Q : TwoSidedIdeal R | ∀ n : ℕ, x ^ (n + 1) ∉ Q} with hT
  have hbot : (⊥ : TwoSidedIdeal R) ∈ T := fun n h => hx ⟨n + 1, (TwoSidedIdeal.mem_bot _).mp h⟩
  have hchain : ∀ c ⊆ T, IsChain (· ≤ ·) c → ∀ y ∈ c, ∃ ub ∈ T, ∀ z ∈ c, z ≤ ub := by
    intro c hcT hc y hy
    have dir : ∀ Q₁ ∈ c, ∀ Q₂ ∈ c, ∃ Q ∈ c, Q₁ ≤ Q ∧ Q₂ ≤ Q := by
      intro Q₁ h1 Q₂ h2
      rcases hc.total h1 h2 with h | h
      · exact ⟨Q₂, h2, h, le_rfl⟩
      · exact ⟨Q₁, h1, le_rfl, h⟩
    let U : TwoSidedIdeal R := TwoSidedIdeal.mk' {a | ∃ Q ∈ c, a ∈ Q}
      ⟨y, hy, TwoSidedIdeal.zero_mem _⟩
      (by
        rintro a b ⟨Q₁, h1, ha⟩ ⟨Q₂, h2, hb⟩
        obtain ⟨Q, hQ, l1, l2⟩ := dir Q₁ h1 Q₂ h2
        exact ⟨Q, hQ, TwoSidedIdeal.add_mem _ (l1 ha) (l2 hb)⟩)
      (by rintro a ⟨Q, h, ha⟩; exact ⟨Q, h, TwoSidedIdeal.neg_mem _ ha⟩)
      (by rintro a b ⟨Q, h, hb⟩; exact ⟨Q, h, TwoSidedIdeal.mul_mem_left _ _ _ hb⟩)
      (by rintro a b ⟨Q, h, ha⟩; exact ⟨Q, h, TwoSidedIdeal.mul_mem_right _ _ _ ha⟩)
    refine ⟨U, ?_, fun z hz a ha => (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ a).mpr ⟨z, hz, ha⟩⟩
    intro n hn
    obtain ⟨Q, hQ, h⟩ := (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _).mp hn
    exact hcT hQ n h
  obtain ⟨P, -, hPT, hPmax⟩ := zorn_le_nonempty₀ T hchain ⊥ hbot
  have meet : ∀ Q : TwoSidedIdeal R, P ≤ Q → ∀ z ∈ Q, z ∉ P → ∃ n : ℕ, x ^ (n + 1) ∈ Q := by
    intro Q hPQ z hzQ hzP
    by_contra h
    simp only [not_exists] at h
    exact hzP (hPmax h hPQ hzQ)
  refine ⟨P, ⟨?_, ?_⟩, ?_⟩
  · intro h
    apply hPT 0
    rw [h]
    exact TwoSidedIdeal.mem_top _
  · intro a b hab
    by_contra hcon
    rw [not_or] at hcon
    obtain ⟨haP, hbP⟩ := hcon
    let I₂ : TwoSidedIdeal R := TwoSidedIdeal.mk' {z | ∀ r, a * r * z ∈ P}
      (fun r => by rw [mul_zero]; exact P.zero_mem)
      (fun hz hz' r => by rw [mul_add]; exact P.add_mem (hz r) (hz' r))
      (fun hz r => by rw [mul_neg]; exact P.neg_mem (hz r))
      (fun {s z} hz r => by simpa [mul_assoc] using hz (r * s))
      (fun {z s} hz r => by rw [← mul_assoc]; exact P.mul_mem_right _ _ (hz r))
    obtain ⟨n, hn⟩ := meet I₂
      (fun z hz => (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ z).mpr fun r => P.mul_mem_left _ _ hz)
      b ((TwoSidedIdeal.mem_mk' _ _ _ _ _ _ b).mpr hab) hbP
    rw [TwoSidedIdeal.mem_mk'] at hn
    let c := x ^ (n + 1)
    let I₁ : TwoSidedIdeal R := TwoSidedIdeal.mk' {y | ∀ r, y * r * c ∈ P}
      (fun r => by rw [zero_mul, zero_mul]; exact P.zero_mem)
      (fun hy hy' r => by rw [add_mul, add_mul]; exact P.add_mem (hy r) (hy' r))
      (fun hy r => by rw [neg_mul, neg_mul]; exact P.neg_mem (hy r))
      (fun {s y} hy r => by simpa [mul_assoc] using P.mul_mem_left s _ (hy r))
      (fun {y s} hy r => by simpa [mul_assoc] using hy (s * r))
    obtain ⟨m, hm⟩ := meet I₁
      (fun y hy => (TwoSidedIdeal.mem_mk' _ _ _ _ _ _ y).mpr fun r =>
        P.mul_mem_right _ _ (P.mul_mem_right _ _ hy))
      a ((TwoSidedIdeal.mem_mk' _ _ _ _ _ _ a).mpr hn) haP
    rw [TwoSidedIdeal.mem_mk'] at hm
    have h1 := hm 1
    rw [mul_one, ← pow_add] at h1
    exact hPT (m + 1 + n) (by rw [show m + 1 + n + 1 = m + 1 + (n + 1) by omega]; exact h1)
  · intro h
    exact hPT 0 (by rw [zero_add, pow_one]; exact h)

#print axioms nilRadHelper_add_isNilpotent
#print axioms nilRadHelper_sSup_nil
#print axioms nilRadHelper_nil_le_jacobson
#print axioms nilRadHelper_exists_prime

/-- The chain of radicals. In a ring `R` with 1, where `ab` and `ba` may differ, take the prime
radical to be the overlap of all prime two-sided ideals, prime tested on ideals (`aRb ⊆ P` forces
`a ∈ P` or `b ∈ P`), and the upper nilradical to be the sum of all nil two-sided ideals. Then the
prime radical lies inside the upper nilradical, the upper nilradical is itself nil (so it is the
largest nil ideal), and it lies inside the Jacobson radical `J(R)`. -/
theorem prime_radical_le_upper_nilradical_le_jacobson {R : Type*} [Ring R] :
    sInf {P : TwoSidedIdeal R | P ≠ ⊤ ∧ ∀ a b : R, (∀ r : R, a * r * b ∈ P) → a ∈ P ∨ b ∈ P}
        ≤ sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x} ∧
    (∀ x ∈ sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x}, IsNilpotent x) ∧
    (sSup {N : TwoSidedIdeal R | ∀ x ∈ N, IsNilpotent x}).asIdeal ≤ Ring.jacobson R := by
  refine ⟨le_sSup ?_, nilRadHelper_sSup_nil, nilRadHelper_nil_le_jacobson _ nilRadHelper_sSup_nil⟩
  intro x hx
  by_contra hn
  obtain ⟨P, hP, hxP⟩ := nilRadHelper_exists_prime x hn
  rw [TwoSidedIdeal.mem_sInf] at hx
  exact hxP (hx P hP)

/-- The rational polynomials in letters `x_2, x_3, x_4, ...` subject to `x_n ^ n = 0`. -/
local notation "Aₓ" => MvPolynomial {n : ℕ // 2 ≤ n} ℚ ⧸
  Ideal.span (Set.range fun n : {n : ℕ // 2 ≤ n} => (MvPolynomial.X n : MvPolynomial _ ℚ) ^ (n : ℕ))

/-- A nil ideal need not be nilpotent. In `ℚ[x_2, x_3, x_4, ...]/(x_2^2, x_3^3, x_4^4, ...)` the
ideal `I` generated by all the letters `x_n` is nil (every element has some power equal to 0), but
no power `I ^ k` is the zero ideal. -/
theorem nil_ideal_not_nilpotent :
    let I : Ideal Aₓ := Ideal.span (Set.range fun n => Ideal.Quotient.mk _ (MvPolynomial.X n))
    (∀ f ∈ I, IsNilpotent f) ∧ ∀ k : ℕ, I ^ k ≠ ⊥ := by
  intro I
  constructor
  · intro f hf
    have hle : I ≤ nilradical Aₓ := by
      rw [Ideal.span_le]
      rintro _ ⟨n, rfl⟩
      rw [SetLike.mem_coe, mem_nilradical]
      exact ⟨(n : ℕ), by
        rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem]; exact Ideal.subset_span ⟨n, rfl⟩⟩
    exact mem_nilradical.mp (hle hf)
  · intro k hk
    let N : {n : ℕ // 2 ≤ n} := ⟨k + 2, by omega⟩
    have hX : Ideal.Quotient.mk (Ideal.span (Set.range fun n : {n : ℕ // 2 ≤ n} =>
        (MvPolynomial.X n : MvPolynomial {n : ℕ // 2 ≤ n} ℚ) ^ (n : ℕ))) (MvPolynomial.X N) ∈ I :=
      Ideal.subset_span (Set.mem_range_self N)
    have hmem := Ideal.pow_mem_pow hX k
    rw [← map_pow] at hmem
    rw [hk, Ideal.mem_bot, Ideal.Quotient.eq_zero_iff_mem] at hmem
    have hspan : Set.range (fun n : {n : ℕ // 2 ≤ n} =>
        (MvPolynomial.X n : MvPolynomial {n : ℕ // 2 ≤ n} ℚ) ^ (n : ℕ)) =
        (fun s => MvPolynomial.monomial s (1 : ℚ)) ''
          Set.range (fun n : {n : ℕ // 2 ≤ n} => Finsupp.single n (n : ℕ)) := by
      rw [← Set.range_comp]
      congr 1
      funext n
      simp [MvPolynomial.X_pow_eq_monomial]
    rw [hspan, MvPolynomial.mem_ideal_span_monomial_image, MvPolynomial.X_pow_eq_monomial] at hmem
    obtain ⟨_, ⟨n, rfl⟩, hle⟩ := hmem (Finsupp.single N k) (by
      simp [MvPolynomial.support_monomial])
    have h1 := hle n
    simp only [Finsupp.single_eq_same] at h1
    by_cases hn : n = N
    · subst hn
      rw [Finsupp.single_eq_same] at h1
      simp [N] at h1
    · simp only [Finsupp.single_apply, Ne.symm hn, ite_false] at h1
      have := n.2
      omega

/-- The Jacobson radical need not be nil. In `ℤ_(2)`, the fractions with odd denominator, the
Jacobson radical is `2ℤ_(2)`, yet `2` is not nilpotent and the only nil ideal is `0`, so the upper
nilradical is `0`. -/
theorem jacobson_not_nil_in_Z_localized_at_two :
    Ring.jacobson (Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})) = Ideal.span {2} ∧
    ¬ IsNilpotent (2 : Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})) ∧
    sSup {N : TwoSidedIdeal (Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})) |
      ∀ x ∈ N, IsNilpotent x} = ⊥ := by
  set L := Localization.AtPrime (Ideal.span {((2 : ℕ) : ℤ)})
  have hinj : Function.Injective (algebraMap ℤ L) :=
    IsLocalization.injective L (Ideal.primeCompl_le_nonZeroDivisors (Ideal.span {((2 : ℕ) : ℤ)}))
  have h2 : (2 : L) ≠ 0 := by
    intro h
    have : algebraMap ℤ L 2 = algebraMap ℤ L 0 := by simpa using h
    exact two_ne_zero (hinj this)
  refine ⟨?_, fun h => h2 h.eq_zero, ?_⟩
  · rw [← Ideal.jacobson_bot, IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top,
      ← IsLocalization.AtPrime.map_eq_maximalIdeal (Ideal.span {((2 : ℕ) : ℤ)}) L,
      Ideal.map_span, Set.image_singleton]
    congr 2
    simp
  · rw [eq_bot_iff]
    intro x hx
    exact (TwoSidedIdeal.mem_bot _).mpr (nilRadHelper_sSup_nil x hx).eq_zero

-- Z/8: the nilpotent elements are 0, 2, 4, 6 (each has cube 0; odd numbers stay odd).
example : ∀ x : ZMod 8, x ^ 8 = 0 ↔ x ∈ ({0, 2, 4, 6} : Finset (ZMod 8)) := by decide
example : (2 : ZMod 8) ^ 3 = 0 ∧ (4 : ZMod 8) ^ 2 = 0 ∧ (6 : ZMod 8) ^ 3 = 0 := by decide
-- Z/8: (2)^3 = 0, any product of three multiples of 2 is 0; (2)^2 = (4) is not 0.
example : ∀ a b c : ZMod 8, (2 * a) * (2 * b) * (2 * c) = 0 := by decide
example : (2 : ZMod 8) * 2 ≠ 0 := by decide
-- Z/8: 1 - 2r is always a unit, and 1 - 1 * 1 = 0 is not.
example : ∀ r : ZMod 8, IsUnit (1 - 2 * r) := by decide
-- Z/12 has nilradical (6); Z/30 has nilradical 0.
example : ∀ x : ZMod 12, x ^ 12 = 0 ↔ x = 0 ∨ x = 6 := by decide
example : ∀ x : ZMod 30, x ^ 30 = 0 ↔ x = 0 := by decide
-- M_2(F_3): E12 + E21 squares to the identity.
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 3)) * !![0, 1; 1, 0] = 1 := by decide
-- Step 6: f = x2 + x3 + x4 has f^7 = 0, with f^6 = 6!/(1! 2! 3!) x2 x3^2 x4^3 = 60 x2 x3^2 x4^3.
example : (1 + 2 + 3) + 1 = 7 ∧
    Nat.factorial 6 / (Nat.factorial 1 * Nat.factorial 2 * Nat.factorial 3) = 60 := by decide
-- Step 7: 2^10 = 1024 in Z_(2), not 0.
example : (2 : ℤ) ^ 10 = 1024 := by norm_num
-- Step 8: (1 - 2x)(1 + 2x + 4x^2) = 1 in (Z/8)[x], so 1 - 2x is a unit there.
example : ((1 - 2 * Polynomial.X) * (1 + 2 * Polynomial.X + 4 * Polynomial.X ^ 2) :
    Polynomial (ZMod 8)) = 1 := by
  have h : ((8 : ℕ) : Polynomial (ZMod 8)) = 0 := by
    rw [← map_natCast Polynomial.C, ZMod.natCast_self, map_zero]
  linear_combination (-Polynomial.X ^ 3) * h
-- Step 8: over Z_(2) the series never stops; cut after 128x^7 and -256x^8 is left over.
example : ((1 - 2 * Polynomial.X) * (1 + 2 * Polynomial.X + 4 * Polynomial.X ^ 2
    + 8 * Polynomial.X ^ 3 + 16 * Polynomial.X ^ 4 + 32 * Polynomial.X ^ 5 + 64 * Polynomial.X ^ 6
    + 128 * Polynomial.X ^ 7) : Polynomial ℤ) = 1 - 256 * Polynomial.X ^ 8 := by ring

#print axioms prime_radical_le_upper_nilradical_le_jacobson
#print axioms nil_ideal_not_nilpotent
#print axioms jacobson_not_nil_in_Z_localized_at_two
