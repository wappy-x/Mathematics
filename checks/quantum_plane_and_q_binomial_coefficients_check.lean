-- The quantum plane: if yx = qxy then (x + y)^n expands with the q-binomial coefficients, which count the k-dimensional subspaces of F_q^n and whose middle terms vanish when q is a primitive n-th root of unity.
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

open Finset

/-- The q-integer [n]_q = 1 + q + q^2 + ... + q^(n-1). -/
def qInt {R : Type*} [CommSemiring R] (q : R) (n : ℕ) : R :=
  ∑ i ∈ range n, q ^ i

/-- The q-factorial [n]_q! = [1]_q [2]_q ... [n]_q, with [0]_q! = 1. -/
def qFact {R : Type*} [CommSemiring R] (q : R) : ℕ → R
  | 0 => 1
  | n + 1 => qFact q n * qInt q (n + 1)

/-- The q-binomial (Gaussian) coefficient [n choose k]_q, built by the card's q-Pascal rule
[n choose k]_q = [n-1 choose k]_q + q^(n-k) [n-1 choose k-1]_q from [0 choose 0]_q = 1,
and 0 when k > n. -/
def qBinom {R : Type*} [CommSemiring R] (q : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => qBinom q n (k + 1) + q ^ (n - k) * qBinom q n k

theorem qBinom_succ_succ {R : Type*} [CommSemiring R] (q : R) (n k : ℕ) :
    qBinom q (n + 1) (k + 1) = qBinom q n (k + 1) + q ^ (n - k) * qBinom q n k := rfl

#print axioms qBinom_succ_succ

theorem qBinom_zero_right {R : Type*} [CommSemiring R] (q : R) (n : ℕ) : qBinom q n 0 = 1 := by
  cases n <;> rfl

#print axioms qBinom_zero_right

theorem qBinom_eq_zero_of_lt {R : Type*} [CommSemiring R] (q : R) (n : ℕ) :
    ∀ k, n < k → qBinom q n k = 0 := by
  induction n with
  | zero => intro k hk; obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩; rfl
  | succ n ih =>
    intro k hk
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [qBinom_succ_succ, ih (k + 1) (by omega), ih k (by omega), mul_zero, add_zero]

#print axioms qBinom_eq_zero_of_lt

theorem qBinom_self {R : Type*} [CommSemiring R] (q : R) (n : ℕ) : qBinom q n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [qBinom_succ_succ, qBinom_eq_zero_of_lt q n (n + 1) (by omega), ih]; simp

#print axioms qBinom_self

theorem qInt_add {R : Type*} [CommSemiring R] (q : R) (a b : ℕ) :
    qInt q a + q ^ a * qInt q b = qInt q (a + b) := by
  unfold qInt
  rw [Finset.sum_range_add, Finset.mul_sum]
  simp [pow_add]

#print axioms qInt_add

theorem qBinom_mul_qFact {R : Type*} [CommSemiring R] (q : R) (b : ℕ) :
    ∀ a, qBinom q (a + b) b * qFact q b * qFact q a = qFact q (a + b) := by
  induction b with
  | zero => intro a; simp [qBinom_zero_right, qFact]
  | succ b ih =>
    intro a
    induction a with
    | zero => simp [qBinom_self, qFact]
    | succ a iha =>
      have h1 : qBinom q (a + b + 1) (b + 1) * (qFact q b * qInt q (b + 1)) * qFact q a
          = qFact q (a + b + 1) := by
        have := iha; rw [show a + (b + 1) = a + b + 1 by omega] at this; exact this
      have h2 : qBinom q (a + b + 1) b * qFact q b * (qFact q a * qInt q (a + 1))
          = qFact q (a + b + 1) := by
        have := ih (a + 1); rw [show a + 1 + b = a + b + 1 by omega] at this; exact this
      rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by omega, qBinom_succ_succ,
        show a + b + 1 - b = a + 1 by omega]
      show (qBinom q (a + b + 1) (b + 1) + q ^ (a + 1) * qBinom q (a + b + 1) b) *
          (qFact q b * qInt q (b + 1)) * (qFact q a * qInt q (a + 1)) =
          qFact q (a + b + 1) * qInt q (a + b + 1 + 1)
      calc (qBinom q (a + b + 1) (b + 1) + q ^ (a + 1) * qBinom q (a + b + 1) b) *
            (qFact q b * qInt q (b + 1)) * (qFact q a * qInt q (a + 1))
          = (qBinom q (a + b + 1) (b + 1) * (qFact q b * qInt q (b + 1)) * qFact q a)
              * qInt q (a + 1) + q ^ (a + 1) * (qBinom q (a + b + 1) b * qFact q b *
              (qFact q a * qInt q (a + 1))) * qInt q (b + 1) := by ring
        _ = qFact q (a + b + 1) * (qInt q (a + 1) + q ^ (a + 1) * qInt q (b + 1)) := by
              rw [h1, h2]; ring
        _ = qFact q (a + b + 1) * qInt q (a + b + 1 + 1) := by
              rw [qInt_add]; congr 2; omega

#print axioms qBinom_mul_qFact

theorem pow_mul_eq_smul {K A : Type*} [Field K] [Ring A] [Algebra K A]
    (q : K) (x y : A) (hyx : y * x = q • (x * y)) (m : ℕ) :
    y ^ m * x = q ^ m • (x * y ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    calc y ^ (m + 1) * x = y ^ m * (y * x) := by rw [pow_succ, mul_assoc]
      _ = q • (y ^ m * x * y) := by rw [hyx, mul_smul_comm, mul_assoc]
      _ = q • ((q ^ m • (x * y ^ m)) * y) := by rw [ih]
      _ = q ^ (m + 1) • (x * y ^ (m + 1)) := by
        rw [smul_mul_assoc, smul_smul, ← pow_succ', mul_assoc, ← pow_succ]

#print axioms pow_mul_eq_smul

theorem nat_pow_eq_one_add (p j : ℕ) : (p + 1) ^ j = 1 + p * qInt (p + 1) j := by
  induction j with
  | zero => simp [qInt]
  | succ j ih =>
    rw [show qInt (p + 1) (j + 1) = qInt (p + 1) j + (p + 1) ^ j from Finset.sum_range_succ _ _,
      pow_succ]
    nth_rw 1 [ih]
    rw [ih]; ring

#print axioms nat_pow_eq_one_add

theorem nat_pow_sub_pow (p i m : ℕ) (h : i ≤ m) :
    (p + 1) ^ m - (p + 1) ^ i = (p + 1) ^ i * p * qInt (p + 1) (m - i) := by
  have e : (p + 1) ^ m = (p + 1) ^ i + (p + 1) ^ i * p * qInt (p + 1) (m - i) := by
    rw [← Nat.add_sub_cancel' h, pow_add, nat_pow_eq_one_add p (m - i), Nat.add_sub_cancel' h]
    ring
  omega

#print axioms nat_pow_sub_pow

theorem prod_qInt_mul_qFact {R : Type*} [CommSemiring R] (q : R) (k : ℕ) :
    ∀ m, k ≤ m → (∏ i ∈ range k, qInt q (m - i)) * qFact q (m - k) = qFact q m := by
  induction k with
  | zero => intro m _; simp
  | succ k ih =>
    intro m hm
    rw [Finset.prod_range_succ, ← ih m (by omega),
      show m - k = (m - (k + 1)) + 1 by omega]
    rw [show qFact q (m - (k + 1) + 1) = qFact q (m - (k + 1)) * qInt q (m - (k + 1) + 1) from rfl]
    ring

#print axioms prod_qInt_mul_qFact

theorem qFact_nat_pos (p j : ℕ) : 0 < qFact (p + 1) j := by
  induction j with
  | zero => simp [qFact]
  | succ j ih =>
    show 0 < qFact (p + 1) j * qInt (p + 1) (j + 1)
    apply Nat.mul_pos ih
    rw [show qInt (p + 1) (j + 1) = qInt (p + 1) j + (p + 1) ^ j from Finset.sum_range_succ _ _]
    positivity

#print axioms qFact_nat_pos

theorem qBinom_mul_prod_nat (p n k : ℕ) (h : k ≤ n) :
    qBinom (p + 1) n k * ∏ i : Fin k, ((p + 1) ^ k - (p + 1) ^ i.val) =
      ∏ i : Fin k, ((p + 1) ^ n - (p + 1) ^ i.val) := by
  rw [Fin.prod_univ_eq_prod_range (fun i => (p + 1) ^ k - (p + 1) ^ i) k,
    Fin.prod_univ_eq_prod_range (fun i => (p + 1) ^ n - (p + 1) ^ i) k]
  have hm : ∀ m, k ≤ m → ∏ i ∈ range k, ((p + 1) ^ m - (p + 1) ^ i) =
      (∏ i ∈ range k, ((p + 1) ^ i * p)) * ∏ i ∈ range k, qInt (p + 1) (m - i) := by
    intro m hm
    rw [← Finset.prod_mul_distrib]
    apply Finset.prod_congr rfl
    intro i hi
    rw [Finset.mem_range] at hi
    exact nat_pow_sub_pow p i m (by omega)
  rw [hm k le_rfl, hm n h]
  have e1 : ∏ i ∈ range k, qInt (p + 1) (k - i) = qFact (p + 1) k := by
    have := prod_qInt_mul_qFact (p + 1) k k le_rfl
    rwa [Nat.sub_self, show qFact (p + 1) 0 = 1 from rfl, mul_one] at this
  have e2 := prod_qInt_mul_qFact (p + 1) k n h
  have e3 := qBinom_mul_qFact (p + 1) k (n - k)
  rw [Nat.sub_add_cancel h] at e3
  apply Nat.eq_of_mul_eq_mul_right (qFact_nat_pos p (n - k))
  rw [e1, mul_assoc _ (∏ i ∈ range k, qInt (p + 1) (n - i)), e2]
  calc qBinom (p + 1) n k * ((∏ i ∈ range k, ((p + 1) ^ i * p)) * qFact (p + 1) k) *
        qFact (p + 1) (n - k)
      = (∏ i ∈ range k, ((p + 1) ^ i * p)) *
          (qBinom (p + 1) n k * qFact (p + 1) k * qFact (p + 1) (n - k)) := by ring
    _ = _ := by rw [e3]

#print axioms qBinom_mul_prod_nat

theorem qInt_ne_zero_of_isPrimitiveRoot {K : Type*} [Field K] (q : K) (n : ℕ)
    (hq : IsPrimitiveRoot q n) (j : ℕ) (h0 : 0 < j) (hj : j < n) : qInt q j ≠ 0 := by
  intro h
  have e := geom_sum_mul q j
  unfold qInt at h
  rw [h, zero_mul] at e
  exact hq.pow_ne_one_of_pos_of_lt (by omega) hj (sub_eq_zero.mp e.symm)

#print axioms qInt_ne_zero_of_isPrimitiveRoot

theorem qFact_ne_zero_of_isPrimitiveRoot {K : Type*} [Field K] (q : K) (n : ℕ)
    (hq : IsPrimitiveRoot q n) (j : ℕ) (hj : j < n) : qFact q j ≠ 0 := by
  induction j with
  | zero => exact one_ne_zero
  | succ j ih =>
    exact mul_ne_zero (ih (by omega))
      (qInt_ne_zero_of_isPrimitiveRoot q n hq (j + 1) (by omega) hj)

#print axioms qFact_ne_zero_of_isPrimitiveRoot

theorem qBinom_eq_zero_of_isPrimitiveRoot {K : Type*} [Field K] (q : K) (n : ℕ)
    (hq : IsPrimitiveRoot q n) (k : ℕ) (h0 : 0 < k) (hk : k < n) : qBinom q n k = 0 := by
  have e3 := qBinom_mul_qFact q k (n - k)
  rw [Nat.sub_add_cancel hk.le] at e3
  have hqn : qInt q n = 0 := by
    have e := geom_sum_mul q n
    rw [hq.pow_eq_one, sub_self] at e
    have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (hq.ne_one (by omega))
    exact (mul_eq_zero.mp e).resolve_right hq1
  have hfn : qFact q n = 0 := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [show qFact q (m + 1) = qFact q m * qInt q (m + 1) from rfl, hqn, mul_zero]
  rw [hfn] at e3
  rcases mul_eq_zero.mp e3 with h | h
  · rcases mul_eq_zero.mp h with h | h
    · exact h
    · exact absurd h (qFact_ne_zero_of_isPrimitiveRoot q n hq k hk)
  · exact absurd h (qFact_ne_zero_of_isPrimitiveRoot q n hq (n - k) (by omega))

#print axioms qBinom_eq_zero_of_isPrimitiveRoot

/-- The q-binomial theorem: let k be a field, q an element of k (a scalar, so it commutes with
both letters), and x, y elements of a k-algebra A (the quantum plane k_q[x, y], or any algebra)
with yx = qxy. Then (x + y)^n is the sum over k from 0 to n of [n choose k]_q x^k y^(n-k).
The card notes the expansion still holds at q = 0, so q ≠ 0 is not needed here. -/
theorem q_binomial_theorem {K A : Type*} [Field K] [Ring A] [Algebra K A]
    (q : K) (x y : A) (hyx : y * x = q • (x * y)) (n : ℕ) :
    (x + y) ^ n = ∑ k ∈ range (n + 1), qBinom q n k • (x ^ k * y ^ (n - k)) := by
  induction n with
  | zero => simp [qBinom]
  | succ n ih =>
    have term : ∀ k ∈ range (n + 1), qBinom q n k • (x ^ k * y ^ (n - k)) * (x + y) =
        (q ^ (n - k) * qBinom q n k) • (x ^ (k + 1) * y ^ (n - k)) +
          qBinom q n k • (x ^ k * y ^ (n + 1 - k)) := by
      intro k hk
      rw [Finset.mem_range] at hk
      rw [mul_add, smul_mul_assoc, smul_mul_assoc, mul_assoc, pow_mul_eq_smul q x y hyx,
        mul_smul_comm, smul_smul, ← mul_assoc, ← pow_succ, mul_assoc, ← pow_succ,
        show n - k + 1 = n + 1 - k by omega, mul_comm (qBinom q n k)]
    rw [pow_succ, ih, Finset.sum_mul, Finset.sum_congr rfl term, Finset.sum_add_distrib,
      Finset.sum_range_succ' (fun k => qBinom q n k • (x ^ k * y ^ (n + 1 - k))),
      Finset.sum_range_succ' (fun k => qBinom q (n + 1) k • (x ^ k * y ^ (n + 1 - k)))]
    simp only [qBinom_succ_succ, add_smul, Finset.sum_add_distrib,
      Nat.add_sub_add_right]
    rw [Finset.sum_range_succ (fun k => qBinom q n (k + 1) • (x ^ (k + 1) * y ^ (n - k))),
      qBinom_eq_zero_of_lt q n (n + 1) (by omega), zero_smul, add_zero, qBinom_zero_right,
      qBinom_zero_right]
    abel

/-- The subspace count: if F is a finite field with q elements, the number of k-dimensional
subspaces of F^n is the q-binomial coefficient [n choose k]_q evaluated at q. -/
theorem card_subspaces_eq_qBinom {F : Type*} [Field F] [Fintype F] (n k : ℕ) :
    Nat.card {W : Submodule F (Fin n → F) // Module.finrank F W = k} =
      qBinom (Fintype.card F) n k := by
  classical
  rcases lt_or_ge n k with hnk | hkn
  · rw [qBinom_eq_zero_of_lt _ _ _ hnk]
    have : IsEmpty {W : Submodule F (Fin n → F) // Module.finrank F W = k} := by
      refine ⟨fun ⟨W, hW⟩ => ?_⟩
      have := Submodule.finrank_le W
      rw [Module.finrank_fin_fun] at this
      omega
    exact Nat.card_of_isEmpty
  · obtain ⟨p, hp⟩ : ∃ p, Fintype.card F = p + 1 := ⟨Fintype.card F - 1, by
      have := Fintype.one_lt_card (α := F); omega⟩
    have hL := card_linearIndependent (K := F) (V := Fin n → F) (k := k)
      (by rw [Module.finrank_fin_fun]; exact hkn)
    rw [Module.finrank_fin_fun] at hL
    let f : {s : Fin k → (Fin n → F) // LinearIndependent F s} →
        {W : Submodule F (Fin n → F) // Module.finrank F W = k} := fun s =>
      ⟨Submodule.span F (Set.range s.1), by rw [finrank_span_eq_card s.2, Fintype.card_fin]⟩
    have hfib : ∀ W : {W : Submodule F (Fin n → F) // Module.finrank F W = k},
        Nat.card {x // f x = W} = ∏ i : Fin k, (Fintype.card F ^ k - Fintype.card F ^ i.val) := by
      intro W
      have e : {x // f x = W} ≃ {t : Fin k → W.1 // LinearIndependent F t} :=
        { toFun := fun x => ⟨fun i => ⟨x.1.1 i, by
              rw [← congrArg Subtype.val x.2]; exact Submodule.subset_span ⟨i, rfl⟩⟩,
            LinearIndependent.of_comp W.1.subtype x.1.2⟩
          invFun := fun t => ⟨⟨fun i => (t.1 i : Fin n → F), t.2.map' W.1.subtype W.1.ker_subtype⟩,
            Subtype.ext (by
              show Submodule.span F (Set.range fun i => (t.1 i : Fin n → F)) = W.1
              apply Submodule.eq_of_le_of_finrank_eq
              · rw [Submodule.span_le]
                rintro _ ⟨i, rfl⟩
                exact (t.1 i).2
              · have hli : LinearIndependent F (fun i => (t.1 i : Fin n → F)) :=
                  t.2.map' W.1.subtype W.1.ker_subtype
                rw [finrank_span_eq_card hli, Fintype.card_fin, W.2])⟩
          left_inv := fun x => rfl
          right_inv := fun t => rfl }
      rw [Nat.card_congr e]
      have := card_linearIndependent (K := F) (V := W.1) (k := k) W.2.ge
      rw [W.2] at this
      exact this
    have hsplit : Nat.card {s : Fin k → (Fin n → F) // LinearIndependent F s} =
        Nat.card {W : Submodule F (Fin n → F) // Module.finrank F W = k} *
          ∏ i : Fin k, (Fintype.card F ^ k - Fintype.card F ^ i.val) := by
      rw [← Nat.card_congr (Equiv.sigmaFiberEquiv f), Nat.card_sigma]
      simp only [hfib, Finset.sum_const, Finset.card_univ, smul_eq_mul]
      rw [Nat.card_eq_fintype_card]
    have hpos : 0 < ∏ i : Fin k, (Fintype.card F ^ k - Fintype.card F ^ i.val) := by
      apply Finset.prod_pos
      intro i _
      have : Fintype.card F ^ i.val < Fintype.card F ^ k :=
        Nat.pow_lt_pow_right Fintype.one_lt_card i.2
      omega
    apply Nat.eq_of_mul_eq_mul_right hpos
    rw [← hsplit, hL, hp, qBinom_mul_prod_nat p n k hkn]

/-- The root-of-unity collapse: if q is a primitive n-th root of unity in the field k
(q^n = 1 but q^j ≠ 1 for 0 < j < n, so n ≥ 1) and yx = qxy in a k-algebra, then
(x + y)^n = x^n + y^n: every middle term vanishes. -/
theorem add_pow_eq_of_isPrimitiveRoot {K A : Type*} [Field K] [Ring A] [Algebra K A]
    (q : K) (x y : A) (hyx : y * x = q • (x * y)) (n : ℕ) (hn : 0 < n)
    (hq : IsPrimitiveRoot q n) :
    (x + y) ^ n = x ^ n + y ^ n := by
  rw [q_binomial_theorem q x y hyx n]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have hmid : ∑ i ∈ range m, qBinom q (m + 1) (i + 1) • (x ^ (i + 1) * y ^ (m + 1 - (i + 1))) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    rw [Finset.mem_range] at hi
    rw [qBinom_eq_zero_of_isPrimitiveRoot q (m + 1) hq (i + 1) (by omega) (by omega), zero_smul]
  rw [hmid, qBinom_self, qBinom_zero_right]
  simp [add_comm]

-- [4 choose 2]_q = 1 + q + 2q^2 + q^3 + q^4, the polynomial in q.
example : qBinom (Polynomial.X : Polynomial ℕ) 4 2 =
    1 + Polynomial.X + 2 * Polynomial.X ^ 2 + Polynomial.X ^ 3 + Polynomial.X ^ 4 := by
  simp [qBinom]; ring
-- The rows [4 k]_2 = 1, 15, 35, 15, 1: the subspace counts of F_2^4.
example : (List.range 5).map (qBinom (2 : ℕ) 4) = [1, 15, 35, 15, 1] := by decide
-- [4 k]_3 = 1, 40, 130, 40, 1: the subspace counts of F_3^4.
example : (List.range 5).map (qBinom (3 : ℕ) 4) = [1, 40, 130, 40, 1] := by decide
-- At q = 1 the coefficient is the ordinary binomial 6; at q = 2 it is 1 + 2 + 8 + 8 + 16 = 35.
example : qBinom (1 : ℕ) 4 2 = Nat.choose 4 2 ∧ Nat.choose 4 2 = 6 := by decide
example : (1 + 2 + 2 * 2 ^ 2 + 2 ^ 3 + 2 ^ 4 : ℕ) = 35 := by norm_num
-- q-integers 1, 3, 7, 15 at q = 2; [4]_2! = 315, [2]_2! = 3, and 315 / (3 x 3) = 35.
example : (List.range 4).map (fun j => qInt (2 : ℕ) (j + 1)) = [1, 3, 7, 15] := by decide
example : qFact (2 : ℕ) 4 = 315 ∧ qFact (2 : ℕ) 2 = 3 ∧
    qBinom (2 : ℕ) 4 2 * (qFact 2 2 * qFact 2 2) = qFact 2 4 := by decide
-- Ordered bases: 15 x 14 = 210 pairs in F_2^4, 3 x 2 = 6 per plane, 210 / 6 = 35 planes.
example : ((2 ^ 4 - 1) * (2 ^ 4 - 2) : ℕ) = 210 ∧ ((2 ^ 2 - 1) * (2 ^ 2 - 2) : ℕ) = 6 ∧
    (210 / 6 : ℕ) = 35 := by norm_num
-- At q = -1 (order 2): [2 1]_(-1) = 0, so (x + y)^2 = x^2 + y^2, but [4 1], [4 2], [4 3] = 0, 2, 0.
example : qBinom (-1 : ℤ) 2 1 = 0 ∧
    (List.range 3).map (fun j => qBinom (-1 : ℤ) 4 (j + 1)) = [0, 2, 0] := by decide
-- The polynomial evaluates at q = 6, though no field has 6 elements: [4 2]_6 = 1591.
example : qBinom (6 : ℕ) 4 2 = 1591 := by decide

#print axioms q_binomial_theorem
#print axioms card_subspaces_eq_qBinom
#print axioms add_pow_eq_of_isPrimitiveRoot
