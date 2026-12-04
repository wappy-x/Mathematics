-- Division rings: every finite division ring is commutative, every finite-dimensional real division algebra is R, C or the quaternions, and Phi_n(q) never divides q - 1 when n > 1.
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.SmallDegreeVieta
import Mathlib.Algebra.QuaternionBasis

open Quaternion Polynomial

section Frob
variable {D : Type*} [DivisionRing D] [Algebra ℝ D] [FiniteDimensional ℝ D]

theorem frob_quad (y : D) : ∃ a b : ℝ, y * y = a • y + b • (1 : D) := by
  have hint : IsIntegral ℝ y := Algebra.IsIntegral.isIntegral y
  have hirr := minpoly.irreducible hint
  have hq := Polynomial.eq_quadratic_of_degree_le_two hirr.degree_le_two
  have hpos := minpoly.natDegree_pos hint
  have h0 := minpoly.aeval ℝ y
  set p := minpoly ℝ y
  rw [hq] at h0
  simp only [map_add, map_mul, aeval_C, aeval_X, aeval_X_pow, Algebra.algebraMap_eq_smul_one,
    smul_mul_assoc, one_mul] at h0
  by_cases h2 : p.coeff 2 = 0
  · have h1 : p.coeff 1 ≠ 0 := by
      intro h1
      rw [hq, h1, h2] at hpos
      simp at hpos
    rw [h2, zero_smul, zero_add] at h0
    have hy : y = (-(p.coeff 0 / p.coeff 1)) • (1 : D) := by
      have : y = (p.coeff 1)⁻¹ • ((p.coeff 1) • y) := by rw [smul_smul, inv_mul_cancel₀ h1, one_smul]
      rw [this, eq_neg_of_add_eq_zero_left h0, smul_neg, smul_smul, neg_smul, div_eq_inv_mul]
    refine ⟨-(p.coeff 0 / p.coeff 1), 0, ?_⟩
    conv_lhs => rw [hy]
    rw [smul_mul_assoc, one_mul, zero_smul, add_zero, ← hy]
  · refine ⟨-(p.coeff 1 / p.coeff 2), -(p.coeff 0 / p.coeff 2), ?_⟩
    have : y * y = (p.coeff 2)⁻¹ • ((p.coeff 2) • y ^ 2) := by
      rw [smul_smul, inv_mul_cancel₀ h2, one_smul, pow_two]
    rw [this]
    linear_combination (norm := module) (p.coeff 2)⁻¹ • h0

omit [FiniteDimensional ℝ D] in
theorem frob_sqrt (w : D) (c : ℝ) (h : w * w = c • (1 : D)) (hc : 0 ≤ c) :
    ∃ t : ℝ, w = t • (1 : D) := by
  have hs : Real.sqrt c * Real.sqrt c = c := Real.mul_self_sqrt hc
  have : (w - Real.sqrt c • (1 : D)) * (w + Real.sqrt c • (1 : D)) = 0 := by
    simp only [mul_add, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    linear_combination (norm := module) h - hs • (1 : D)
  rcases mul_eq_zero.1 this with h1 | h1
  · exact ⟨Real.sqrt c, sub_eq_zero.1 h1⟩
  · exact ⟨-Real.sqrt c, by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left h1⟩

omit [FiniteDimensional ℝ D] in
theorem frob_neg (w : D) (c : ℝ) (h : w * w = c • (1 : D)) (hc : c < 0) :
    ((Real.sqrt (-c))⁻¹ • w) * ((Real.sqrt (-c))⁻¹ • w) = -1 := by
  have hs : Real.sqrt (-c) * Real.sqrt (-c) = -c := Real.mul_self_sqrt (by linarith)
  have hs0 : Real.sqrt (-c) ≠ 0 := by
    intro h0; rw [h0] at hs; linarith
  rw [smul_mul_assoc, mul_smul_comm, smul_smul, h, smul_smul]
  have : (Real.sqrt (-c))⁻¹ * (Real.sqrt (-c))⁻¹ * c = -1 := by
    rw [← mul_inv, hs]; field_simp [hc.ne]
  rw [this, neg_one_smul]


theorem frob_quad' (y : D) : (∃ t : ℝ, y = t • (1 : D)) ∨
    ∃ r s : ℝ, s ≠ 0 ∧ (s • (y - r • (1 : D))) * (s • (y - r • (1 : D))) = -1 := by
  obtain ⟨a, b, h⟩ := frob_quad y
  have hw : (y - (a / 2) • (1 : D)) * (y - (a / 2) • (1 : D)) = (b + a ^ 2 / 4) • (1 : D) := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    linear_combination (norm := module) h
  rcases le_or_gt 0 (b + a ^ 2 / 4) with hc | hc
  · obtain ⟨t, ht⟩ := frob_sqrt _ _ hw hc
    left
    exact ⟨t + a / 2, by rw [add_smul, ← ht]; abel⟩
  · right
    refine ⟨a / 2, (Real.sqrt (-(b + a ^ 2 / 4)))⁻¹, ?_, frob_neg _ _ hw hc⟩
    have : 0 < Real.sqrt (-(b + a ^ 2 / 4)) := Real.sqrt_pos.2 (by linarith)
    exact inv_ne_zero this.ne'

theorem frob_comm (i : D) (hi : i * i = -1) (y : D) (hy : y * i = i * y) :
    ∃ p q : ℝ, y = p • (1 : D) + q • i := by
  rcases frob_quad' y with ⟨t, ht⟩ | ⟨r, s, hs, hj⟩
  · exact ⟨t, 0, by rw [ht, zero_smul, add_zero]⟩
  · set j := s • (y - r • (1 : D)) with hjdef
    have hji : j * i = i * j := by
      simp only [hjdef, smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, one_mul, mul_one, hy]
    have h0 : (j - i) * (j + i) = 0 := by
      simp only [mul_add, sub_mul, hj, hi, hji]
      abel
    have hyj : y = r • (1 : D) + s⁻¹ • j := by
      rw [hjdef, smul_smul, inv_mul_cancel₀ hs, one_smul]; abel
    rcases mul_eq_zero.1 h0 with h1 | h1
    · exact ⟨r, s⁻¹, by rw [hyj, sub_eq_zero.1 h1]⟩
    · exact ⟨r, -s⁻¹, by rw [hyj, eq_neg_of_add_eq_zero_left h1, smul_neg, neg_smul]⟩

theorem frob_anti (i : D) (hi : i * i = -1) (z : D) (hz : z ≠ 0) (hiz : i * z = -(z * i)) :
    ∃ α : ℝ, α < 0 ∧ z * z = α • (1 : D) := by
  have hi0 : i ≠ 0 := by
    rintro rfl; simp at hi
  have hzi : z * i ≠ 0 := mul_ne_zero hz hi0
  have hc : (z * z) * i = i * (z * z) := by
    calc (z * z) * i = z * (z * i) := mul_assoc _ _ _
      _ = z * (-(i * z)) := by rw [hiz, neg_neg]
      _ = -(z * i) * z := by rw [mul_neg, neg_mul, mul_assoc]
      _ = (i * z) * z := by rw [hiz]
      _ = i * (z * z) := mul_assoc _ _ _
  obtain ⟨p, q, hpq⟩ := frob_comm i hi _ hc
  have hq : q = 0 := by
    have e : z * (z * z) = (z * z) * z := by rw [mul_assoc]
    rw [hpq] at e
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hiz] at e
    have e2 : (2 * q) • (z * i) = 0 := by
      linear_combination (norm := module) e
    rcases smul_eq_zero.1 e2 with h | h
    · linarith
    · exact absurd h hzi
  rw [hq, zero_smul, add_zero] at hpq
  refine ⟨p, ?_, hpq⟩
  by_contra hp
  push Not at hp
  obtain ⟨t, ht⟩ := frob_sqrt z p hpq hp
  apply hzi
  have e : z * i = i * z := by
    rw [ht, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  have e2 : (2 : ℝ) • (z * i) = 0 := by
    linear_combination (norm := module) e + hiz
  rcases smul_eq_zero.1 e2 with h | h
  · norm_num at h
  · exact h

end Frob

#print axioms frob_quad
#print axioms frob_sqrt
#print axioms frob_neg
#print axioms frob_quad'
#print axioms frob_comm
#print axioms frob_anti

/-- Wedderburn's little theorem: in a finite division ring multiplication does not depend on
order, so every finite division ring is a field. -/
theorem finite_division_ring_is_commutative (D : Type*) [DivisionRing D] [Finite D] (a b : D) :
    a * b = b * a := by
  letI := littleWedderburn D
  exact mul_comm a b

/-- Frobenius's theorem: an associative division ring that holds the reals in its centre and has
finite dimension over them is, as a real algebra, the reals, the complex numbers or the
quaternions. -/
theorem real_division_algebra_is_real_complex_or_quaternion (D : Type*) [DivisionRing D]
    [Algebra ℝ D] [FiniteDimensional ℝ D] :
    Nonempty (D ≃ₐ[ℝ] ℝ) ∨ Nonempty (D ≃ₐ[ℝ] ℂ) ∨ Nonempty (D ≃ₐ[ℝ] ℍ[ℝ]) := by
  by_cases hA : ∀ x : D, ∃ t : ℝ, x = t • (1 : D)
  · left
    refine ⟨(AlgEquiv.ofBijective (Algebra.ofId ℝ D) ⟨(algebraMap ℝ D).injective, ?_⟩).symm⟩
    intro x
    obtain ⟨t, ht⟩ := hA x
    exact ⟨t, by rw [ht, Algebra.ofId_apply, Algebra.algebraMap_eq_smul_one]⟩
  push Not at hA
  obtain ⟨x, hx⟩ := hA
  rcases frob_quad' x with ⟨t, ht⟩ | ⟨r, s, -, hi⟩
  · exact absurd ht (hx t)
  obtain ⟨i, hi⟩ : ∃ i : D, i * i = -1 := ⟨_, hi⟩
  clear hx
  right
  by_cases hB : ∀ y : D, y * i = i * y
  · left
    let f := Complex.liftAux i hi
    refine ⟨(AlgEquiv.ofBijective f ⟨f.toRingHom.injective, ?_⟩).symm⟩
    intro y
    obtain ⟨p, q, hpq⟩ := frob_comm i hi y (hB y)
    refine ⟨⟨p, q⟩, ?_⟩
    rw [hpq]
    show Complex.liftAux i hi ⟨p, q⟩ = _
    rw [Complex.liftAux_apply, Algebra.algebraMap_eq_smul_one]
  · right
    push Not at hB
    obtain ⟨y, hy⟩ := hB
    obtain ⟨z, hzdef⟩ : ∃ z : D, z = y + i * y * i := ⟨_, rfl⟩
    have hiz : i * z = -(z * i) := by
      have e1 : i * z = i * y + (i * i) * y * i := by rw [hzdef]; noncomm_ring
      have e2 : z * i = y * i + i * y * (i * i) := by rw [hzdef]; noncomm_ring
      rw [e1, e2, hi]; noncomm_ring
    have hz : z ≠ 0 := by
      intro h0
      apply hy
      have e1 : i * z = i * y + (i * i) * y * i := by rw [hzdef]; noncomm_ring
      rw [h0, hi] at e1
      have : i * y + -1 * y * i = 0 := by rw [← e1, mul_zero]
      rw [neg_one_mul, neg_mul, ← sub_eq_add_neg, sub_eq_zero] at this
      exact this.symm
    obtain ⟨α, hα, hzz⟩ := frob_anti i hi z hz hiz
    obtain ⟨j, hjdef⟩ : ∃ j : D, j = (Real.sqrt (-α))⁻¹ • z := ⟨_, rfl⟩
    have hj : j * j = -1 := by rw [hjdef]; exact frob_neg z α hzz hα
    have hij : i * j = -(j * i) := by
      rw [hjdef, mul_smul_comm, smul_mul_assoc, hiz, smul_neg]
    let B : QuaternionAlgebra.Basis D (-1 : ℝ) 0 (-1) :=
      { i := i, j := j, k := i * j
        i_mul_i := by rw [hi, zero_smul, add_zero, neg_one_smul]
        j_mul_j := by rw [hj, neg_one_smul]
        i_mul_j := rfl
        j_mul_i := by rw [zero_smul, zero_sub, hij, neg_neg] }
    let f : ℍ[ℝ] →ₐ[ℝ] D := B.liftHom
    refine ⟨(AlgEquiv.ofBijective f ⟨f.toRingHom.injective, ?_⟩).symm⟩
    intro w
    have hu : (w - i * w * i) * i = i * (w - i * w * i) := by
      have e1 : (w - i * w * i) * i = w * i - i * w * (i * i) := by noncomm_ring
      have e2 : i * (w - i * w * i) = i * w - (i * i) * w * i := by noncomm_ring
      rw [e1, e2, hi]; noncomm_ring
    obtain ⟨p, q, hpq⟩ := frob_comm i hi _ hu
    have hv : ((w + i * w * i) * j) * i = i * ((w + i * w * i) * j) := by
      have hiv : i * (w + i * w * i) = -((w + i * w * i) * i) := by
        have e1 : (w + i * w * i) * i = w * i + i * w * (i * i) := by noncomm_ring
        have e2 : i * (w + i * w * i) = i * w + (i * i) * w * i := by noncomm_ring
        rw [e1, e2, hi]; noncomm_ring
      have hji : j * i = -(i * j) := by rw [hij, neg_neg]
      rw [mul_assoc, hji, mul_neg, ← mul_assoc, ← neg_mul, ← hiv, mul_assoc]
    obtain ⟨m, n, hmn⟩ := frob_comm i hi _ hv
    have hv' : w + i * w * i = -(m • j + n • (i * j)) := by
      have : (w + i * w * i) * j * j = (m • (1 : D) + n • i) * j := by rw [hmn]
      rw [mul_assoc, hj, mul_neg_one, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul] at this
      rw [← this, neg_neg]
    refine ⟨⟨p / 2, q / 2, -m / 2, -n / 2⟩, ?_⟩
    show B.lift _ = w
    simp only [QuaternionAlgebra.Basis.lift, Algebra.algebraMap_eq_smul_one]
    show (p / 2) • (1 : D) + (q / 2) • i + (-m / 2) • j + (-n / 2) • (i * j) = w
    linear_combination (norm := module) (-(1 / 2) : ℝ) • hpq + (-(1 / 2) : ℝ) • hv'

/-- The cyclotomic estimate behind Wedderburn: for n > 1 and a centre of q ≥ 2 elements, the
whole number Phi_n(q) does not divide q - 1. -/
theorem cyclotomic_eval_not_dvd_sub_one (n q : ℕ) (hn : 1 < n) (hq : 2 ≤ q) :
    ¬ ((cyclotomic n ℤ).eval (q : ℤ) ∣ (q : ℤ) - 1) := by
  intro h
  have hlt := sub_one_lt_natAbs_cyclotomic_eval hn (by omega : q ≠ 1)
  have h2 := Int.natAbs_dvd_natAbs.2 h
  have h3 : ((q : ℤ) - 1).natAbs = q - 1 := by omega
  rw [h3] at h2
  have := Nat.le_of_dvd (by omega) h2
  omega

-- q = 2, n = 2: Phi_2(2) = 3, which does not divide q - 1 = 1.
example : (cyclotomic 2 ℤ).eval 2 = 3 := by norm_num [cyclotomic_two]
example : ¬ ((3 : ℤ) ∣ 1) := by decide
-- The class equation 3 = 1 + 3m has no whole-number solution m: 3 - 1 = 2 is not a multiple of 3.
example : ¬ ((3 : ℕ) ∣ (2 ^ 2 - 1) - (2 - 1)) := by decide
-- In H: ij = k and ji = -k.
example : (⟨0, 1, 0, 0⟩ : ℍ[ℤ]) * ⟨0, 0, 1, 0⟩ = ⟨0, 0, 0, 1⟩ := by ext <;> norm_num
example : (⟨0, 0, 1, 0⟩ : ℍ[ℤ]) * ⟨0, 1, 0, 0⟩ = ⟨0, 0, 0, -1⟩ := by ext <;> norm_num
-- p = 1 + 2i + 3j + 4k and r = 1 - i + j + k: pr = -4 - 2j + 10k, rp = -4 + 2i + 10j.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) * ⟨1, -1, 1, 1⟩ = ⟨-4, 0, -2, 10⟩ := by ext <;> norm_num
example : (⟨1, -1, 1, 1⟩ : ℍ[ℤ]) * ⟨1, 2, 3, 4⟩ = ⟨-4, 2, 10, 0⟩ := by ext <;> norm_num
-- N(p) = 30, N(r) = 4, N(pr) = 120.
example : normSq (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) = 30 := by norm_num [normSq_def']
example : normSq (⟨-4, 0, -2, 10⟩ : ℍ[ℤ]) = 120 := by norm_num [normSq_def']
-- p times its conjugate is 30, so p⁻¹ = (1 - 2i - 3j - 4k)/30.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) * star ⟨1, 2, 3, 4⟩ = 30 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat,
    QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
-- p solves x^2 - 2x + 30 = 0.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℤ]) ^ 2 - 2 * ⟨1, 2, 3, 4⟩ + 30 = 0 := by
  ext <;> norm_num [pow_two, QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat,
    QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
-- u = (1 + i + j + k)/2: u^3 = -1 and u^6 = 1, while u^2 ≠ 1, so u has order 6.
example : (⟨1/2, 1/2, 1/2, 1/2⟩ : ℍ[ℚ]) ^ 3 = -1 := by ext <;> norm_num [pow_succ]
example : (⟨1/2, 1/2, 1/2, 1/2⟩ : ℍ[ℚ]) ^ 6 = 1 := by ext <;> norm_num [pow_succ]
example : (⟨1/2, 1/2, 1/2, 1/2⟩ : ℍ[ℚ]) ^ 2 ≠ 1 := by
  intro h; have := congrArg QuaternionAlgebra.re h; norm_num [pow_succ] at this
-- What breaks: mod 3, (1 + i + j)(1 - i - j) = 0.
example : (⟨1, 1, 1, 0⟩ : ℍ[ZMod 3]) * ⟨1, -1, -1, 0⟩ = 0 := by ext <;> decide

#print axioms finite_division_ring_is_commutative
#print axioms real_division_algebra_is_real_complex_or_quaternion
#print axioms cyclotomic_eval_not_dvd_sub_one
