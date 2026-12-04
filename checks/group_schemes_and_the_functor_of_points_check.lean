-- Group schemes: over a field of characteristic p the group scheme mu_p has one point and coordinate ring of dimension p, yet a second point over the dual numbers, and mu_n has a nonzero tangent space exactly when the characteristic divides n.
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Lemmas

open DualNumber Polynomial

/-- Mathlib builds the dual numbers `k[ε] = k[e]/(e²)` as pairs `a + b ε`; these two
instances read off equality and the finite list of elements from the pairs, so that the
card's counts over `𝔽_p[ε]` can be checked by `decide`. -/
instance instDecidableEqDualNumber {R : Type*} [DecidableEq R] : DecidableEq (DualNumber R) :=
  inferInstanceAs (DecidableEq (R × R))

instance instFintypeDualNumber {R : Type*} [Fintype R] : Fintype (DualNumber R) :=
  inferInstanceAs (Fintype (R × R))

theorem one_add_smul_eps_pow {k : Type*} [CommRing k] (b : k) (n : ℕ) :
    (1 + b • ε : DualNumber k) ^ n = 1 + ((n : k) * b) • ε := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]
    ext <;> simp [add_mul, mul_add]

#print axioms one_add_smul_eps_pow

/-- **One point, order p, not trivial.** Let k be a field of characteristic p, a prime.
The group scheme `μ_p` (solutions of `x^p = 1`, coordinate ring `k[x]/(x^p - 1)`) has a
single point over k: the only p-th root of 1 in k is 1. Yet its coordinate ring has
dimension p over k, so its order is p, and over the dual numbers `k[ε]` it has a point
other than 1 (namely `1 + ε`), so it is not the trivial group. -/
theorem mu_p_has_one_point_yet_order_p_and_is_not_trivial
    (k : Type*) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p] :
    rootsOfUnity p k = ⊥ ∧
      Module.finrank k (AdjoinRoot (X ^ p - 1 : k[X])) = p ∧
      rootsOfUnity p (DualNumber k) ≠ ⊥ := by
  have hp : (p : k) = 0 := CharP.cast_eq_zero k p
  refine ⟨?_, ?_, ?_⟩
  · rw [eq_bot_iff]
    intro u hu
    rw [mem_rootsOfUnity] at hu
    rw [Subgroup.mem_bot]
    have h1 : ((u : k) - 1) ^ p = 0 := by
      rw [sub_pow_char, one_pow, ← Units.val_pow_eq_pow_val, hu, Units.val_one, sub_self]
    have := pow_eq_zero_iff (n := p) (Fact.out : p.Prime).ne_zero |>.mp h1
    ext; simpa [sub_eq_zero] using this
  · have hm : (X ^ p - 1 : k[X]).Monic := monic_X_pow_sub_C 1 (Fact.out : p.Prime).ne_zero
    rw [(AdjoinRoot.powerBasis' hm).finrank]
    simp only [AdjoinRoot.powerBasis']
    rw [← C_1, natDegree_X_pow_sub_C]
  · intro hbot
    have hu : (1 + ε : DualNumber k) * (1 - ε) = 1 := by
      rw [mul_sub, mul_one, add_mul, one_mul, eps_mul_eps]; abel
    let v : (DualNumber k)ˣ := ⟨1 + ε, 1 - ε, hu, by rw [mul_comm]; exact hu⟩
    have hv : v ∈ rootsOfUnity p (DualNumber k) := by
      rw [mem_rootsOfUnity]
      apply Units.ext
      simp only [Units.val_pow_eq_pow_val, Units.val_one, v]
      have := one_add_smul_eps_pow (1 : k) p
      rw [one_smul, hp, zero_mul, zero_smul, add_zero] at this
      exact this
    rw [hbot, Subgroup.mem_bot] at hv
    have := congrArg (fun w : (DualNumber k)ˣ => TrivSqZeroExt.snd (w : DualNumber k)) hv
    simp [v] at this

/-- **The tangent space of `μ_n`.** Over a field k, the points of `μ_n` over the dual numbers
`k[ε]` that sit above the identity are the `1 + b ε` with `(1 + b ε)^n = 1`. Such a point
with `b ≠ 0` (a nonzero tangent vector) exists exactly when the characteristic of k divides
n. In characteristic 0 (as over ℚ) this never happens for n ≥ 1, as Cartier's theorem
requires. -/
theorem mu_n_tangent_space_nonzero_iff_char_dvd (k : Type*) [Field k] (n : ℕ) :
    (∃ b : k, b ≠ 0 ∧ (1 + b • ε : DualNumber k) ^ n = 1) ↔ ringChar k ∣ n := by
  rw [← ringChar.spec]
  constructor
  · rintro ⟨b, hb, h⟩
    rw [one_add_smul_eps_pow] at h
    have := congrArg TrivSqZeroExt.snd h
    simp at this
    tauto
  · intro h
    refine ⟨1, one_ne_zero, ?_⟩
    rw [one_add_smul_eps_pow, h]; simp

/-- **A point is a ring map.** Let k be a commutative ring, f a polynomial over k with
coordinate ring `A = k[x]/(f)`, and R a commutative k-algebra. An element r of R solves
`f(r) = 0` exactly when there is a k-algebra map `A → R` sending x to r, and that map is
then unique. So `G(R) = Hom_k(A, R)`: the one ring A knows every solution set. -/
theorem point_iff_unique_ring_map_from_coordinate_ring
    {k R : Type*} [CommRing k] [CommRing R] [Algebra k R] (f : k[X]) (r : R) :
    aeval r f = 0 ↔ ∃! φ : AdjoinRoot f →ₐ[k] R, φ (AdjoinRoot.root f) = r := by
  constructor
  · intro h
    have h' : f.eval₂ (Algebra.ofId k R : k →+* R) r = 0 := by rwa [aeval_def] at h
    refine ⟨AdjoinRoot.liftAlgHom f (Algebra.ofId k R) r h', ?_, ?_⟩
    · exact AdjoinRoot.liftAlgHom_root _ _ _ _
    · intro ψ hψ
      apply AdjoinRoot.algHom_ext
      rw [hψ, AdjoinRoot.liftAlgHom_root]
  · rintro ⟨φ, hφ, -⟩
    rw [← hφ, Polynomial.aeval_algHom_apply, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self, map_zero]

-- μ_2 over 𝔽_3: the points are 1 and 2, and 2 × 2 = 4 = 1.
example : (Finset.univ.filter fun x : ZMod 3 => x ^ 2 = 1) = {1, 2} := by decide
example : (2 * 2 : ZMod 3) = 1 := by decide

-- μ_2 over 𝔽_2: one point; mod 2, x² - 1 = (x - 1)², a double root at 1.
example : (Finset.univ.filter fun x : ZMod 2 => x ^ 2 = 1) = {1} := by decide
example : (X ^ 2 - 1 : (ZMod 2)[X]) = (X - 1) ^ 2 := by
  rw [CharTwo.sub_eq_add, CharTwo.sub_eq_add, CharTwo.add_sq, one_pow]

-- μ_2 over 𝔽_2[ε]: two points, 1 and 1 + ε, since (1 + ε)² = 1 + 2ε = 1.
example : ((1 + ε : DualNumber (ZMod 2))) ^ 2 = 1 := by decide
example : (Finset.univ.filter fun x : DualNumber (ZMod 2) => x ^ 2 = 1) = {1, 1 + ε} := by
  decide

-- μ_3 and α_3 over 𝔽_3: one point each over 𝔽_3, three over 𝔽_3[ε].
example : (Finset.univ.filter fun x : ZMod 3 => x ^ 3 = 1) = {1} := by decide
example : (Finset.univ.filter fun x : DualNumber (ZMod 3) => x ^ 3 = 1).card = 3 := by decide
example : (Finset.univ.filter fun x : ZMod 3 => x ^ 3 = 0) = {0} := by decide
example : (Finset.univ.filter fun x : DualNumber (ZMod 3) => x ^ 3 = 0).card = 3 := by decide

-- G_a over 𝔽_3: 3 points; over 𝔽_3[ε]: 9.
example : Fintype.card (ZMod 3) = 3 ∧ Fintype.card (DualNumber (ZMod 3)) = 9 := by decide

-- μ_n(𝔽_5) for n = 2, …, 6 has 2, 1, 4, 1, 2 points, which is gcd(n, 4).
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun x : ZMod 5 => x ^ n = 1).card) =
    [2, 1, 4, 1, 2] := by decide
example : [2, 3, 4, 5, 6].map (fun n => Nat.gcd n 4) = [2, 1, 4, 1, 2] := by decide

-- Points 1 + bε of μ_n above the identity, n = 2, …, 6: p of them (tangent dimension 1)
-- exactly when p divides n, and 1 otherwise.
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun b : ZMod 2 =>
    (1 + b • ε : DualNumber (ZMod 2)) ^ n = 1).card) = [2, 1, 2, 1, 2] := by decide
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun b : ZMod 3 =>
    (1 + b • ε : DualNumber (ZMod 3)) ^ n = 1).card) = [1, 3, 1, 1, 3] := by decide
example : [2, 3, 4, 5, 6].map (fun n => (Finset.univ.filter fun b : ZMod 5 =>
    (1 + b • ε : DualNumber (ZMod 5)) ^ n = 1).card) = [1, 1, 1, 5, 1] := by decide

-- The additive law on μ_2 over 𝔽_3 fails: 1 and 2 are points but 1 + 2 = 0 is not.
example : (1 : ZMod 3) ^ 2 = 1 ∧ (2 : ZMod 3) ^ 2 = 1 ∧ (1 + 2 : ZMod 3) ^ 2 ≠ 1 := by decide

-- GL_2 over 𝔽_3: of the 81 matrices, 33 have no inverse and 48 do.
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) => M.det = 0).card = 33 := by
  decide
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) => M.det ≠ 0).card = 48 := by
  decide

-- The Borel subgroup B (invertible upper triangular) has 12 members, and B s B has 36,
-- with s = [[0, 1], [1, 0]]: 48 = 12 + 36.
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
    M.det ≠ 0 ∧ M 1 0 = 0).card = 12 := by decide
example : (((Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      M.det ≠ 0 ∧ M 1 0 = 0) ×ˢ
    (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) => M.det ≠ 0 ∧ M 1 0 = 0)).image
    (fun bc => bc.1 * !![0, 1; 1, 0] * bc.2)).card = 36 := by decide +kernel

-- GL_2 over 𝔽_3[ε]: a matrix g + εh is invertible when det g ≠ 0, giving 3888 = 48 × 81.
example : (Finset.univ.filter fun M : Matrix (Fin 2) (Fin 2) (DualNumber (ZMod 3)) =>
    M.det.fst ≠ 0).card = 3888 := by decide +kernel

#print axioms mu_p_has_one_point_yet_order_p_and_is_not_trivial
#print axioms mu_n_tangent_space_nonzero_iff_char_dvd
#print axioms point_iff_unique_ring_map_from_coordinate_ring
