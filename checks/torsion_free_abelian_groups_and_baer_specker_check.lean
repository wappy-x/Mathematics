-- Torsion-free abelian groups: a torsion-free group's rank is the dimension of its tensor product with Q, a torsion-free group of rank one is fixed up to isomorphism by its type, and the group of all integer sequences is not free abelian.
import Mathlib.Algebra.Group.Monoid
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.Data.ENat.Lattice
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Tactic

open scoped TensorProduct

namespace TorsionFreeBaerSpecker

/-- The `p`-height of a member `x` of an abelian group `A`: the largest `k` with `x = p^k • y`
for some `y` in `A`, or `⊤` when every power of `p` divides `x`. -/
noncomputable def pHeight {A : Type*} [AddCommGroup A] (p : ℕ) (x : A) : ℕ∞ :=
  ⨆ (k : ℕ) (_ : ∃ y : A, x = (p ^ k) • y), (k : ℕ∞)

/-- The characteristic of `x`: its list of heights, one for each prime `p`. -/
noncomputable def characteristic {A : Type*} [AddCommGroup A] (x : A) : ℕ → ℕ∞ :=
  fun p => pHeight p x

/-- Two characteristics are equivalent when they differ at only finitely many primes, and only
between finite values there (an infinite height must match an infinite height). -/
def CharEquiv (χ ψ : ℕ → ℕ∞) : Prop :=
  {p : ℕ | p.Prime ∧ χ p ≠ ψ p}.Finite ∧ ∀ p : ℕ, p.Prime → (χ p = ⊤ ↔ ψ p = ⊤)

/-- Two groups have the same type: some nonzero member of `A` and some nonzero member of `B`
have equivalent characteristics. -/
def SameType (A B : Type*) [AddCommGroup A] [AddCommGroup B] : Prop :=
  ∃ x : A, x ≠ 0 ∧ ∃ y : B, y ≠ 0 ∧ CharEquiv (characteristic x) (characteristic y)

/-! Helper lemmas for the proofs below. -/

lemma tf_smul_eq_zero {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {n : ℤ} {a : A}
    (hn : n ≠ 0) (h : n • a = 0) : a = 0 :=
  (IsAddTorsionFree.zsmul_eq_zero_iff_right hn).1 h

lemma tf_cancel {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {n : ℤ} {a b : A}
    (hn : n ≠ 0) (h : n • a = n • b) : a = b := by
  have : n • (a - b) = 0 := by rw [smul_sub, h, sub_self]
  exact sub_eq_zero.1 (tf_smul_eq_zero hn this)

lemma dz_coprime_cancel {A : Type*} [AddCommGroup A] {c d : ℤ} (hcd : IsCoprime c d) {z : A}
    (h : ∃ w, c • z = d • w) : ∃ w, z = d • w := by
  obtain ⟨u, v, huv⟩ := hcd
  obtain ⟨w, hw⟩ := h
  refine ⟨u • w + v • z, ?_⟩
  calc z = (u * c + v * d) • z := by rw [huv, one_smul]
    _ = u • (c • z) + d • (v • z) := by rw [add_smul, mul_smul, mul_comm v d, mul_smul]
    _ = d • (u • w + v • z) := by rw [hw, smul_add, smul_comm u d w]

lemma dz_mul {A : Type*} [AddCommGroup A] {a b : ℤ} (hab : IsCoprime a b) {z : A}
    (ha : ∃ w, z = a • w) (hb : ∃ w, z = b • w) : ∃ w, z = (a * b) • w := by
  obtain ⟨u, v, huv⟩ := hab
  obtain ⟨w1, hw1⟩ := ha
  obtain ⟨w2, hw2⟩ := hb
  refine ⟨u • w2 + v • w1, ?_⟩
  calc z = (u * a + v * b) • z := by rw [huv, one_smul]
    _ = u • (a • z) + v • (b • z) := by rw [add_smul, mul_smul, mul_smul]
    _ = u • (a • (b • w2)) + v • (b • (a • w1)) := by
        conv_lhs => rw [show a • z = a • (b • w2) by rw [← hw2],
          show b • z = b • (a • w1) by rw [← hw1]]
    _ = (a * b) • (u • w2 + v • w1) := by
        simp only [smul_add, smul_smul]
        congr 1 <;> congr 1 <;> ring

lemma dz_neg_iff {A : Type*} [AddCommGroup A] (d : ℤ) (z : A) :
    (∃ w, z = (-d) • w) ↔ ∃ w, z = d • w := by
  constructor
  · rintro ⟨w, hw⟩; exact ⟨-w, by rw [hw, neg_smul, smul_neg]⟩
  · rintro ⟨w, hw⟩; exact ⟨-w, by rw [hw, neg_smul, smul_neg, neg_neg]⟩

lemma le_pHeight_iff {A : Type*} [AddCommGroup A] (p : ℕ) (x : A) (k : ℕ) :
    (k : ℕ∞) ≤ pHeight p x ↔ ∃ y : A, x = (p ^ k) • y := by
  constructor
  · intro h
    by_contra hk
    have hlt : ∀ j, (∃ y : A, x = (p ^ j) • y) → j < k := by
      rintro j ⟨y, hy⟩
      by_contra hjk
      push Not at hjk
      exact hk ⟨p ^ (j - k) • y, by rw [hy, smul_smul, ← pow_add, Nat.add_sub_cancel' hjk]⟩
    have hk0 : k ≠ 0 := by
      rintro rfl
      exact hk ⟨x, by simp⟩
    have hle : pHeight p x ≤ ((k - 1 : ℕ) : ℕ∞) := by
      unfold pHeight
      refine iSup₂_le fun j hj => ?_
      have := hlt j hj
      exact_mod_cast (by omega : j ≤ k - 1)
    have := h.trans hle
    norm_cast at this
    omega
  · intro h
    unfold pHeight
    exact le_iSup₂_of_le (f := fun (j : ℕ) (_ : ∃ y : A, x = (p ^ j) • y) => (j : ℕ∞)) k h le_rfl

lemma dz_iff_le_pHeight {A : Type*} [AddCommGroup A] (p : ℕ) (x : A) (k : ℕ) :
    (∃ w : A, x = ((p : ℤ) ^ k) • w) ↔ (k : ℕ∞) ≤ pHeight p x := by
  rw [le_pHeight_iff]
  simp only [← Nat.cast_pow, natCast_zsmul]

lemma pHeight_addEquiv {A B : Type*} [AddCommGroup A] [AddCommGroup B] (e : A ≃+ B) (p : ℕ)
    (x : A) : pHeight p (e x) = pHeight p x := by
  have h : ∀ k : ℕ, (∃ y : B, e x = (p ^ k) • y) ↔ (∃ y : A, x = (p ^ k) • y) := by
    intro k
    constructor
    · rintro ⟨y, hy⟩
      exact ⟨e.symm y, e.injective (by rw [map_nsmul, AddEquiv.apply_symm_apply, hy])⟩
    · rintro ⟨y, hy⟩
      exact ⟨e y, by rw [hy, map_nsmul]⟩
  unfold pHeight
  simp_rw [h]

/-- In a torsion-free group, dividing `p ^ e • x` by `p ^ k`. -/
lemma dz_pow_smul_iff {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {p : ℤ} (hp : p ≠ 0)
    (k e : ℕ) (x : A) :
    (∃ w, p ^ e • x = (p ^ k) • w) ↔ k ≤ e ∨ ∃ w, x = (p ^ (k - e)) • w := by
  constructor
  · rintro ⟨w, hw⟩
    by_cases hke : k ≤ e
    · exact Or.inl hke
    · right
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_ge hke)
      refine ⟨w, ?_⟩
      rw [Nat.add_sub_cancel_left]
      apply tf_cancel (pow_ne_zero e hp)
      rw [hw, pow_add, mul_smul]
  · rintro (h | ⟨w, hw⟩)
    · exact ⟨p ^ (e - k) • x, by rw [smul_smul, ← pow_add, Nat.add_sub_cancel' h]⟩
    · by_cases hke : k ≤ e
      · exact ⟨p ^ (e - k) • x, by rw [smul_smul, ← pow_add, Nat.add_sub_cancel' hke]⟩
      · exact ⟨w, by rw [hw, smul_smul, ← pow_add, show e + (k - e) = k by omega]⟩

/-- Multiplying by a number prime to `p` does not change divisibility by powers of `p`. -/
lemma dz_coprime_smul_iff {A : Type*} [AddCommGroup A] {p c : ℕ} (hpc : Nat.Coprime p c)
    (k : ℕ) (x : A) :
    (∃ w, (c : ℤ) • x = ((p : ℤ) ^ k) • w) ↔ ∃ w, x = ((p : ℤ) ^ k) • w := by
  have hcop : IsCoprime (c : ℤ) ((p : ℤ) ^ k) := by
    rw [← Nat.cast_pow, Nat.isCoprime_iff_coprime]
    exact (Nat.Coprime.pow_left k hpc).symm
  constructor
  · exact dz_coprime_cancel hcop
  · rintro ⟨w, hw⟩
    exact ⟨(c : ℤ) • w, by rw [hw, smul_comm]⟩

lemma dz_prime_finite {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {p : ℕ} (hp : p.Prime)
    {x : A} {a : ℕ} (ha : pHeight p x = a) {e c : ℕ} (hpc : Nat.Coprime p c) (k : ℕ) :
    (∃ w, (((p ^ e * c : ℕ)) : ℤ) • x = ((p : ℤ) ^ k) • w) ↔ k ≤ e + a := by
  have hcast : (((p ^ e * c : ℕ)) : ℤ) • x = (c : ℤ) • (((p : ℤ) ^ e) • x) := by
    push_cast
    rw [smul_smul, mul_comm]
  rw [hcast, dz_coprime_smul_iff hpc, dz_pow_smul_iff (by exact_mod_cast hp.ne_zero),
    dz_iff_le_pHeight, ha, Nat.cast_le]
  omega

lemma coprime_prod_of_notMem {S : Finset ℕ} (hS : ∀ q ∈ S, q.Prime) {p : ℕ} (hp : p.Prime)
    (hpS : p ∉ S) (f : ℕ → ℕ) : Nat.Coprime p (∏ q ∈ S, q ^ f q) := by
  refine Nat.Coprime.prod_right fun q hq => Nat.Coprime.pow_right _ ?_
  exact (Nat.coprime_primes hp (hS q hq)).2 (fun h => hpS (h ▸ hq))

/-- From equivalent characteristics, scale both members so that their divisibility by every
prime power agrees. -/
lemma exists_scale {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    [IsAddTorsionFree B] {x : A} {y : B} (h : CharEquiv (characteristic x) (characteristic y)) :
    ∃ u v : ℕ, u ≠ 0 ∧ v ≠ 0 ∧ ∀ p k : ℕ, p.Prime →
      ((∃ w, (u : ℤ) • x = ((p : ℤ) ^ k) • w) ↔ (∃ w, (v : ℤ) • y = ((p : ℤ) ^ k) • w)) := by
  obtain ⟨hfin, htop⟩ := h
  set S := hfin.toFinset with hSdef
  have hmem : ∀ q, q ∈ S ↔ q.Prime ∧ pHeight q x ≠ pHeight q y := by
    intro q
    rw [hSdef, Set.Finite.mem_toFinset]
    rfl
  have hSp : ∀ q ∈ S, q.Prime := fun q hq => ((hmem q).1 hq).1
  refine ⟨∏ q ∈ S, q ^ (pHeight q y).toNat, ∏ q ∈ S, q ^ (pHeight q x).toNat, ?_, ?_, ?_⟩
  · exact Finset.prod_ne_zero_iff.2 fun q hq => pow_ne_zero _ (hSp q hq).ne_zero
  · exact Finset.prod_ne_zero_iff.2 fun q hq => pow_ne_zero _ (hSp q hq).ne_zero
  intro p k hp
  by_cases hpS : p ∈ S
  · have hne : pHeight p x ≠ pHeight p y := ((hmem p).1 hpS).2
    have hxt : pHeight p x ≠ ⊤ := by
      intro hx
      exact hne (hx.trans ((htop p hp).1 hx).symm)
    have hyt : pHeight p y ≠ ⊤ := by
      intro hy
      exact hne (((htop p hp).2 hy).trans hy.symm)
    have hcop : ∀ f : ℕ → ℕ, Nat.Coprime p (∏ q ∈ S.erase p, q ^ f q) := fun f =>
      coprime_prod_of_notMem (fun q hq => hSp q (Finset.mem_of_mem_erase hq)) hp
        (Finset.notMem_erase p S) f
    rw [← Finset.mul_prod_erase S (fun q => q ^ (pHeight q y).toNat) hpS,
      ← Finset.mul_prod_erase S (fun q => q ^ (pHeight q x).toNat) hpS,
      dz_prime_finite hp (ENat.natCast_toNat hxt).symm (hcop _),
      dz_prime_finite hp (ENat.natCast_toNat hyt).symm (hcop _)]
    omega
  · have heq : pHeight p x = pHeight p y := by
      by_contra hne
      exact hpS ((hmem p).2 ⟨hp, hne⟩)
    rw [dz_coprime_smul_iff (coprime_prod_of_notMem hSp hp hpS _),
      dz_coprime_smul_iff (coprime_prod_of_notMem hSp hp hpS _),
      dz_iff_le_pHeight, dz_iff_le_pHeight, heq]

/-- Agreement on prime powers gives agreement on all divisors. -/
lemma dz_all_of_primePow {A B : Type*} [AddCommGroup A] [AddCommGroup B] {x : A} {y : B}
    (hx : x ≠ 0) (hy : y ≠ 0)
    (h : ∀ p k : ℕ, p.Prime → ((∃ w, x = ((p : ℤ) ^ k) • w) ↔ (∃ w, y = ((p : ℤ) ^ k) • w))) :
    ∀ d : ℤ, (∃ w, x = d • w) ↔ (∃ w, y = d • w) := by
  have hnat : ∀ n : ℕ, (∃ w, x = (n : ℤ) • w) ↔ (∃ w, y = (n : ℤ) • w) := by
    intro n
    induction n using Nat.recOnPrimeCoprime with
    | zero =>
      constructor
      · rintro ⟨w, hw⟩; simp at hw; exact absurd hw hx
      · rintro ⟨w, hw⟩; simp at hw; exact absurd hw hy
    | prime_pow p k hp =>
      push_cast
      exact h p k hp
    | coprime a b _ _ hab iha ihb =>
      have hc : IsCoprime (a : ℤ) (b : ℤ) := Nat.isCoprime_iff_coprime.2 hab
      push_cast
      constructor
      · rintro ⟨w, hw⟩
        exact dz_mul hc (iha.1 ⟨(b : ℤ) • w, by rw [hw, mul_smul]⟩)
          (ihb.1 ⟨(a : ℤ) • w, by rw [hw, mul_comm, mul_smul]⟩)
      · rintro ⟨w, hw⟩
        exact dz_mul hc (iha.2 ⟨(b : ℤ) • w, by rw [hw, mul_smul]⟩)
          (ihb.2 ⟨(a : ℤ) • w, by rw [hw, mul_comm, mul_smul]⟩)
  intro d
  rcases Int.natAbs_eq d with hd | hd
  · rw [hd]; exact hnat _
  · rw [hd, dz_neg_iff, dz_neg_iff]; exact hnat _

/-- In a rank-one torsion-free group, every member is a rational multiple of a nonzero one. -/
lemma rank_one_dep {A : Type*} [AddCommGroup A] [IsAddTorsionFree A]
    (hA : Module.rank ℤ A = 1) {x : A} (hx : x ≠ 0) (a : A) :
    ∃ n m : ℤ, n ≠ 0 ∧ n • a = m • x := by
  by_contra hcon
  push Not at hcon
  have li : LinearIndependent ℤ ![x, a] := by
    refine LinearIndependent.pair_iff.2 fun s t hst => ?_
    have ht : t = 0 := by
      by_contra ht
      apply hcon t (-s) ht
      rw [neg_smul, eq_neg_iff_add_eq_zero, add_comm, hst]
    subst ht
    simp only [zero_smul, add_zero] at hst
    refine ⟨?_, rfl⟩
    by_contra hs
    exact hx (tf_smul_eq_zero hs hst)
  have := li.cardinal_lift_le_rank
  rw [hA] at this
  simp at this

/-- The relation "`a` and `b` are the same rational multiple of `x` and `y`". -/
def RelMul {A B : Type*} [AddCommGroup A] [AddCommGroup B] (x : A) (y : B) (a : A) (b : B) :
    Prop :=
  ∃ n : ℤ, n ≠ 0 ∧ ∃ m : ℤ, n • a = m • x ∧ n • b = m • y

lemma relMul_symm {A B : Type*} [AddCommGroup A] [AddCommGroup B] {x : A} {y : B} {a : A}
    {b : B} (h : RelMul x y a b) : RelMul y x b a := by
  obtain ⟨n, hn, m, h1, h2⟩ := h
  exact ⟨n, hn, m, h2, h1⟩

lemma relMul_unique {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    [IsAddTorsionFree B] {x : A} {y : B} (hx : x ≠ 0) {a : A} {b b' : B}
    (h : RelMul x y a b) (h' : RelMul x y a b') : b = b' := by
  obtain ⟨n, hn, m, h1, h2⟩ := h
  obtain ⟨n', hn', m', h1', h2'⟩ := h'
  have key : n' * m = n * m' := by
    have : (n' * m - n * m') • x = 0 := by
      rw [sub_smul, mul_smul, mul_smul, ← h1, ← h1', smul_comm]
      exact sub_self _
    by_contra hne
    exact hx (tf_smul_eq_zero (sub_ne_zero.2 hne) this)
  apply tf_cancel (mul_ne_zero hn hn')
  calc (n * n') • b = n' • (n • b) := by rw [smul_smul, mul_comm]
    _ = (n' * m) • y := by rw [h2, smul_smul]
    _ = (n * m') • y := by rw [key]
    _ = n • (n' • b') := by rw [h2', smul_smul]
    _ = (n * n') • b' := by rw [smul_smul]

lemma relMul_add {A B : Type*} [AddCommGroup A] [AddCommGroup B] {x : A} {y : B} {a a' : A}
    {b b' : B} (h : RelMul x y a b) (h' : RelMul x y a' b') : RelMul x y (a + a') (b + b') := by
  obtain ⟨n, hn, m, h1, h2⟩ := h
  obtain ⟨n', hn', m', h1', h2'⟩ := h'
  refine ⟨n * n', mul_ne_zero hn hn', n' * m + n * m', ?_, ?_⟩
  · calc (n * n') • (a + a') = n' • (n • a) + n • (n' • a') := by
          rw [smul_add, smul_smul, smul_smul, mul_comm n' n]
      _ = (n' * m + n * m') • x := by rw [h1, h1', add_smul, smul_smul, smul_smul]
  · calc (n * n') • (b + b') = n' • (n • b) + n • (n' • b') := by
          rw [smul_add, smul_smul, smul_smul, mul_comm n' n]
      _ = (n' * m + n * m') • y := by rw [h2, h2', add_smul, smul_smul, smul_smul]

lemma relMul_total {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    (hA : Module.rank ℤ A = 1) {x : A} {y : B} (hx : x ≠ 0)
    (hdiv : ∀ d : ℤ, (∃ w, x = d • w) → (∃ w, y = d • w)) (a : A) : ∃ b, RelMul x y a b := by
  obtain ⟨n, m, hn, h⟩ := rank_one_dep hA hx a
  have hg : 0 < Int.gcd n m := Int.gcd_pos_of_ne_zero_left m hn
  set g := Int.gcd n m with hgdef
  have hn' : n = (g : ℤ) * (n / g) := (Int.mul_ediv_cancel' (Int.gcd_dvd_left n m)).symm
  have hm' : m = (g : ℤ) * (m / g) := (Int.mul_ediv_cancel' (Int.gcd_dvd_right n m)).symm
  set n₀ := n / (g : ℤ)
  set m₀ := m / (g : ℤ)
  have hcop : IsCoprime n₀ m₀ := Int.isCoprime_iff_gcd_eq_one.2 (Int.gcd_div_gcd_div_gcd hg)
  have hg0 : (g : ℤ) ≠ 0 := by exact_mod_cast hg.ne'
  have h₀ : n₀ • a = m₀ • x := by
    apply tf_cancel hg0
    rw [smul_smul, smul_smul, ← hn', ← hm', h]
  have hn₀ : n₀ ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at hn'
    exact hn hn'
  obtain ⟨w, hw⟩ := hdiv n₀ (dz_coprime_cancel hcop.symm ⟨a, h₀.symm⟩)
  exact ⟨m₀ • w, n₀, hn₀, m₀, h₀, by rw [hw, smul_comm]⟩

lemma iso_of_dz {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    [IsAddTorsionFree B] (hA : Module.rank ℤ A = 1) (hB : Module.rank ℤ B = 1) {x : A} {y : B}
    (hx : x ≠ 0) (hy : y ≠ 0) (hdiv : ∀ d : ℤ, (∃ w, x = d • w) ↔ (∃ w, y = d • w)) :
    Nonempty (A ≃+ B) := by
  choose f hf using relMul_total hA (y := y) hx (fun d => (hdiv d).1)
  choose g hg using relMul_total hB (y := x) hy (fun d => (hdiv d).2)
  exact ⟨{
    toFun := f
    invFun := g
    left_inv := fun a => relMul_unique hy (hg (f a)) (relMul_symm (hf a))
    right_inv := fun b => relMul_unique hx (hf (g b)) (relMul_symm (hg b))
    map_add' := fun a a' => relMul_unique hx (hf (a + a')) (relMul_add (hf a) (hf a')) }⟩

lemma int_eq_zero_of_forall_pow_dvd {q : ℕ} (hq : 2 ≤ q) {a : ℤ}
    (h : ∀ N : ℕ, (q : ℤ) ^ N ∣ a) : a = 0 := by
  by_contra ha
  have h1 := Int.natAbs_dvd_natAbs.2 (h a.natAbs)
  rw [Int.natAbs_pow, Int.natAbs_natCast] at h1
  have h2 := Nat.le_of_dvd (Int.natAbs_pos.2 ha) h1
  have h3 := Nat.lt_pow_self (n := a.natAbs) (by omega : 1 < q)
  omega

/-- A homomorphism from the integer sequences to `ℤ` that kills every unit sequence also kills
every sequence whose `n`-th entry is divisible by `q ^ n`. -/
lemma specker_aux (φ : (ℕ → ℤ) →ₗ[ℤ] ℤ) (hφ : ∀ n, φ (Pi.single n 1) = 0) {q : ℕ} (hq : 2 ≤ q)
    (y : ℕ → ℤ) (hy : ∀ n, (q : ℤ) ^ n ∣ y n) : φ y = 0 := by
  have htr : ∀ N : ℕ, φ y = φ (fun m => if m < N then 0 else y m) := by
    intro N
    induction N with
    | zero => simp
    | succ N ih =>
      rw [ih]
      have hsplit : (fun m => if m < N then 0 else y m) =
          (fun m => if m < N + 1 then 0 else y m) + y N • Pi.single N 1 := by
        funext m
        simp only [Pi.add_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul]
        by_cases h1 : m < N
        · simp [h1, show m < N + 1 by omega, show m ≠ N by omega]
        · by_cases h2 : m = N
          · subst h2; simp
          · simp [h1, h2, show ¬ m < N + 1 by omega]
      rw [hsplit, map_add, map_smul, hφ, smul_zero, add_zero]
  apply int_eq_zero_of_forall_pow_dvd hq
  intro N
  rw [htr N]
  have hfac : (fun m => if m < N then 0 else y m) =
      ((q : ℤ) ^ N) • (fun m => if m < N then 0 else y m / (q : ℤ) ^ N) := by
    funext m
    simp only [Pi.smul_apply, smul_eq_mul]
    by_cases hm : m < N
    · simp [hm]
    · simp only [hm, ↓reduceIte]
      exact (Int.mul_ediv_cancel' (dvd_trans (pow_dvd_pow _ (by omega)) (hy m))).symm
  rw [hfac, map_smul, smul_eq_mul]
  exact dvd_mul_right _ _

/-- Specker's lemma: a homomorphism from the integer sequences to `ℤ` that kills every unit
sequence is zero. -/
lemma specker (φ : (ℕ → ℤ) →ₗ[ℤ] ℤ) (hφ : ∀ n, φ (Pi.single n 1) = 0) (x : ℕ → ℤ) :
    φ x = 0 := by
  have h23 : IsCoprime (2 : ℤ) 3 := Int.isCoprime_iff_gcd_eq_one.2 (by norm_num)
  choose a b hab using fun n : ℕ => (IsCoprime.pow (m := n) (n := n) h23)
  have hx : x = (fun n => x n * a n * 2 ^ n) + (fun n => x n * b n * 3 ^ n) := by
    funext n
    simp only [Pi.add_apply]
    linear_combination (-(x n)) * hab n
  rw [hx, map_add,
    specker_aux φ hφ (q := 2) le_rfl _ (fun n => by push_cast; exact dvd_mul_left _ _),
    specker_aux φ hφ (q := 3) (by norm_num) _ (fun n => by push_cast; exact dvd_mul_left _ _),
    add_zero]


#print axioms tf_smul_eq_zero
#print axioms tf_cancel
#print axioms dz_coprime_cancel
#print axioms dz_mul
#print axioms dz_neg_iff
#print axioms le_pHeight_iff
#print axioms dz_iff_le_pHeight
#print axioms pHeight_addEquiv
#print axioms dz_pow_smul_iff
#print axioms dz_coprime_smul_iff
#print axioms dz_prime_finite
#print axioms coprime_prod_of_notMem
#print axioms exists_scale
#print axioms dz_all_of_primePow
#print axioms rank_one_dep
#print axioms relMul_symm
#print axioms relMul_unique
#print axioms relMul_add
#print axioms relMul_total
#print axioms iso_of_dz
#print axioms int_eq_zero_of_forall_pow_dvd
#print axioms specker_aux
#print axioms specker

/-- Baer's theorem: two torsion-free abelian groups of rank one are isomorphic exactly when
they have the same type, that is, when the heights of their members at each prime agree up to
finitely many finite changes. -/
theorem rank_one_iso_iff_same_type (A B : Type*) [AddCommGroup A] [AddCommGroup B]
    [IsAddTorsionFree A] [IsAddTorsionFree B]
    (hA : Module.rank ℤ A = 1) (hB : Module.rank ℤ B = 1) :
    Nonempty (A ≃+ B) ↔ SameType A B := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨x, hx⟩ : ∃ x : A, x ≠ 0 := by
      by_contra hcon
      push Not at hcon
      have : Subsingleton A := ⟨fun a b => (hcon a).trans (hcon b).symm⟩
      rw [rank_subsingleton'] at hA
      exact zero_ne_one hA
    refine ⟨x, hx, e x, by simpa using hx, ?_⟩
    have hc : characteristic x = characteristic (e x) := by
      funext p
      exact (pHeight_addEquiv e p x).symm
    rw [hc]
    refine ⟨by simp, fun _ _ => Iff.rfl⟩
  · rintro ⟨x, hx, y, hy, hce⟩
    obtain ⟨u, v, hu, hv, huv⟩ := exists_scale hce
    have hux : (u : ℤ) • x ≠ 0 := fun h => hx (tf_smul_eq_zero (by exact_mod_cast hu) h)
    have hvy : (v : ℤ) • y ≠ 0 := fun h => hy (tf_smul_eq_zero (by exact_mod_cast hv) h)
    exact iso_of_dz hA hB hux hvy (dz_all_of_primePow hux hvy huv)

/-- The rank of a torsion-free abelian group (the largest number of members with no
whole-number relation among them) equals the dimension over `ℚ` of `A ⊗ ℚ`. -/
theorem rank_eq_rank_tensor_rat (A : Type*) [AddCommGroup A] [IsAddTorsionFree A] :
    Module.rank ℚ (ℚ ⊗[ℤ] A) = Module.rank ℤ A := by
  exact (TensorProduct.isBaseChange ℤ A ℚ).rank_eq

/-- The Baer-Specker theorem: the group of all integer sequences is not free abelian. -/
theorem integer_sequences_not_free : ¬ Module.Free ℤ (ℕ → ℤ) := by
  intro hfree
  let b := Module.Free.chooseBasis ℤ (ℕ → ℤ)
  have hex : ∃ i, ∀ n : ℕ, i ∉ (b.repr (Pi.single n 1)).support := by
    by_contra hcon
    push Not at hcon
    have hcount : Countable (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ)) := by
      have hsub : (Set.univ : Set (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ))) ⊆
          ⋃ n : ℕ, ((b.repr (Pi.single n 1)).support : Set (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ))) :=
        fun i _ => Set.mem_iUnion.2 (hcon i)
      have hc : (⋃ n : ℕ, ((b.repr (Pi.single n 1)).support : Set (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ)))).Countable :=
        Set.countable_iUnion fun n => (b.repr (Pi.single n 1)).support.finite_toSet.countable
      exact Set.countable_univ_iff.1 (hc.mono hsub)
    have : Countable (ℕ → ℤ) := b.repr.injective.countable
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → ℤ)
    obtain ⟨n, hn⟩ := hf (fun n => f n n + 1)
    have := congrFun hn n
    simp at this
  obtain ⟨i, hi⟩ := hex
  have h0 := specker (b.coord i) (fun n => by
    rw [Module.Basis.coord_apply]
    exact Finsupp.notMem_support_iff.1 (hi n)) (b i)
  rw [Module.Basis.coord_apply, b.repr_self, Finsupp.single_eq_same] at h0
  exact one_ne_zero h0

/-! Worked numbers from the card. -/

-- 12 = 2² × 3, so in `ℤ` the member 12 has height 2 at 2 and height 1 at 3.
example : (12 : ℤ) = 2 ^ 2 * 3 := by norm_num
example : (2 : ℤ) ^ 2 ∣ 12 ∧ ¬ (2 : ℤ) ^ 3 ∣ 12 := by decide
example : (3 : ℤ) ∣ 12 ∧ ¬ (3 : ℤ) ^ 2 ∣ 12 := by decide

-- Rank 2: (1, 2, 3) − 2 × (4, 5, 6) + (7, 8, 9) = 0.
example : ![(1 : ℤ), 2, 3] - 2 • ![4, 5, 6] + ![7, 8, 9] = 0 := by decide

-- 6y = 1 at the primes 5 and 7: 6 × 1 ≡ 1 mod 5 and 6 × 6 ≡ 1 mod 7.
example : (6 * 1 : ZMod 5) = 1 ∧ (6 * 6 : ZMod 7) = 1 := by decide

-- The solutions y = 1, 6, 2, 11, 3, 16, 4, 5 of 6y = 1 at the primes 5 to 29.
example : (6 * 1 : ZMod 5) = 1 ∧ (6 * 6 : ZMod 7) = 1 ∧ (6 * 2 : ZMod 11) = 1 ∧
    (6 * 11 : ZMod 13) = 1 ∧ (6 * 3 : ZMod 17) = 1 ∧ (6 * 16 : ZMod 19) = 1 ∧
    (6 * 4 : ZMod 23) = 1 ∧ (6 * 5 : ZMod 29) = 1 := by decide

-- The order of (1, 1, 1, 1, 0, …) is 210; cut to the first ten primes, 6,469,693,230.
example : 2 * 3 * 5 * 7 = 210 := by norm_num
example : 2 * 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 = 6469693230 := by norm_num

-- The factorials minus s = (1, 0, 0, …), halved: (0, 1, 3, 12, 60, 360).
example : ((1 - 1) / 2, (2 - 0) / 2, (6 - 0) / 2, (24 - 0) / 2, (120 - 0) / 2, (720 - 0) / 2)
    = (0, 1, 3, 12, 60, 360) := by decide

-- The multiplier found on primes up to 13 is 1/30,030; on primes up to 47 it is
-- 1/614,889,782,588,491,410.
example : 2 * 3 * 5 * 7 * 11 * 13 = 30030 := by norm_num
example : 2 * 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 31 * 37 * 41 * 43 * 47
    = 614889782588491410 := by norm_num

#print axioms rank_one_iso_iff_same_type
#print axioms rank_eq_rank_tensor_rat
#print axioms integer_sequences_not_free

end TorsionFreeBaerSpecker
