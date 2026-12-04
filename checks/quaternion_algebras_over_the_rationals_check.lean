-- Quaternion algebras over Q: in (a, b) with i^2 = a, j^2 = b, ij = -ji, the conjugate gives the reduced trace 2x_0 and reduced norm x_0^2 - a x_1^2 - b x_2^2 + ab x_3^2 (multiplicative, and a root of the quadratic), the algebra is a division algebra exactly when this norm form has no zero but 0, and for a, b < 0 the norm is positive on every nonzero element.
import Mathlib.Algebra.Quaternion
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped Quaternion

/-- The reduced norm of `x = x₀ + x₁ i + x₂ j + x₃ k` in `(a, b)_F` (Mathlib's `ℍ[F,a,b]`, with
`i² = a`, `j² = b`, `k = ij = -ji`): the norm form `x₀² - a x₁² - b x₂² + ab x₃²`. -/
def nrd {F : Type*} [CommRing F] {a b : F} (x : ℍ[F,a,b]) : F :=
  x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2

theorem nrd_mul_star {F : Type*} [CommRing F] {a b : F} (x : ℍ[F,a,b]) :
    x * star x = ((nrd x : F) : ℍ[F,a,b]) := by
  apply QuaternionAlgebra.ext
  · rw [QuaternionAlgebra.re_coe]; simp [nrd]; ring
  · rw [QuaternionAlgebra.imI_coe]; simp; ring
  · rw [QuaternionAlgebra.imJ_coe]; simp; ring
  · rw [QuaternionAlgebra.imK_coe]; simp; ring

theorem nrd_star_mul {F : Type*} [CommRing F] {a b : F} (x : ℍ[F,a,b]) :
    star x * x = ((nrd x : F) : ℍ[F,a,b]) := by
  apply QuaternionAlgebra.ext
  · rw [QuaternionAlgebra.re_coe]; simp [nrd]; ring
  · rw [QuaternionAlgebra.imI_coe]; simp; ring
  · rw [QuaternionAlgebra.imJ_coe]; simp; ring
  · rw [QuaternionAlgebra.imK_coe]; simp; ring

theorem nrd_mul {F : Type*} [CommRing F] {a b : F} (x y : ℍ[F,a,b]) :
    nrd (x * y) = nrd x * nrd y := by
  simp [nrd]
  ring

theorem isUnit_of_nrd_ne_zero {F : Type*} [Field F] {a b : F} (x : ℍ[F,a,b]) (h : nrd x ≠ 0) :
    IsUnit x := by
  refine ⟨⟨x, ((nrd x)⁻¹ : F) • star x, ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, nrd_mul_star, ← QuaternionAlgebra.coe_mul_eq_smul, ← QuaternionAlgebra.coe_mul,
      inv_mul_cancel₀ h, QuaternionAlgebra.coe_one]
  · rw [smul_mul_assoc, nrd_star_mul, ← QuaternionAlgebra.coe_mul_eq_smul, ← QuaternionAlgebra.coe_mul,
      inv_mul_cancel₀ h, QuaternionAlgebra.coe_one]

/-- Reduced trace and reduced norm in `(a, b)_ℚ`. For every element `x`, with conjugate `x*`
(the signs of `i`, `j`, `k` flipped): `x + x* = 2x₀` (the reduced trace),
`x x* = x₀² - a x₁² - b x₂² + ab x₃²` (the reduced norm), `x` is a root of
`t² - trd(x) t + nrd(x)`, the norm multiplies, `nrd(xy) = nrd(x) nrd(y)`, and every commutator
`xy - yx` has reduced trace 0, so no two elements satisfy `xy - yx = 1`. -/
theorem reduced_trace_and_norm_of_quaternion_algebra (a b : ℚ) (x y : ℍ[ℚ,a,b]) :
    x + star x = ((2 * x.re : ℚ) : ℍ[ℚ,a,b]) ∧
    x * star x = ((nrd x : ℚ) : ℍ[ℚ,a,b]) ∧
    x ^ 2 - ((2 * x.re : ℚ) : ℍ[ℚ,a,b]) * x + ((nrd x : ℚ) : ℍ[ℚ,a,b]) = 0 ∧
    nrd (x * y) = nrd x * nrd y ∧
    2 * (x * y - y * x).re = 0 ∧ x * y - y * x ≠ 1 := by
  have hre : (x * y - y * x).re = 0 := by
    simp; ring
  have htr : x + star x = ((2 * x.re : ℚ) : ℍ[ℚ,a,b]) := by
    apply QuaternionAlgebra.ext
    · rw [QuaternionAlgebra.re_coe]; simp; ring
    · rw [QuaternionAlgebra.imI_coe]; simp
    · rw [QuaternionAlgebra.imJ_coe]; simp
    · rw [QuaternionAlgebra.imK_coe]; simp
  refine ⟨htr, nrd_mul_star x, ?_, nrd_mul x y, by rw [hre]; ring, ?_⟩
  · rw [← htr, add_mul, nrd_star_mul, sq]
    abel
  · intro h
    have := congrArg QuaternionAlgebra.re h
    rw [hre] at this
    simp at this

/-- The norm form decides division. Over a field `F`, the quaternion algebra `(a, b)_F` is a
division algebra (every nonzero element has an inverse) exactly when its norm form
`x₀² - a x₁² - b x₂² + ab x₃²` has no zero except `x₀ = x₁ = x₂ = x₃ = 0`. -/
theorem division_iff_norm_form_anisotropic {F : Type*} [Field F] (a b : F) :
    (∀ x : ℍ[F,a,b], x ≠ 0 → IsUnit x) ↔
      ∀ x₀ x₁ x₂ x₃ : F, x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0 →
        x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 := by
  constructor
  · intro H x₀ x₁ x₂ x₃ h
    by_contra hne
    set x : ℍ[F,a,b] := ⟨x₀, x₁, x₂, x₃⟩
    have hx : x ≠ 0 := by
      intro h0
      apply hne
      refine ⟨?_, ?_, ?_, ?_⟩
      · exact congrArg QuaternionAlgebra.re h0
      · exact congrArg QuaternionAlgebra.imI h0
      · exact congrArg QuaternionAlgebra.imJ h0
      · exact congrArg QuaternionAlgebra.imK h0
    have hn : nrd x = 0 := h
    obtain ⟨u, hu⟩ := H x hx
    have h1 : x * star x = 0 := by rw [nrd_mul_star, hn, QuaternionAlgebra.coe_zero]
    have h2 : star x = 0 := by
      rw [← hu] at h1
      have := congrArg (fun z => (↑u⁻¹ : ℍ[F,a,b]) * z) h1
      simp [← mul_assoc] at this
    exact hx (star_eq_zero.mp h2)
  · intro H x hx
    apply isUnit_of_nrd_ne_zero
    intro hn
    apply hx
    obtain ⟨h0, h1, h2, h3⟩ := H x.re x.imI x.imJ x.imK hn
    ext <;> simp [h0, h1, h2, h3]

/-- Definite algebras. When `a` and `b` are both negative, the reduced norm of `(a, b)_ℚ` is
positive on every nonzero element, so every nonzero element is invertible. -/
theorem definite_norm_pos {a b : ℚ} (ha : a < 0) (hb : b < 0) (x : ℍ[ℚ,a,b]) (hx : x ≠ 0) :
    0 < nrd x ∧ IsUnit x := by
  have hpos : 0 < nrd x := by
    have e : nrd x = x.re ^ 2 + (-a) * x.imI ^ 2 + (-b) * x.imJ ^ 2 + (a * b) * x.imK ^ 2 := by
      unfold nrd; ring
    have hab : 0 < a * b := mul_pos_of_neg_of_neg ha hb
    have h0 := sq_nonneg x.re
    have h1 := sq_nonneg x.imI
    have h2 := sq_nonneg x.imJ
    have h3 := sq_nonneg x.imK
    rw [e]
    by_contra hle
    push Not at hle
    have t0 : x.re ^ 2 = 0 := by nlinarith
    have t1 : (-a) * x.imI ^ 2 = 0 := by nlinarith
    have t2 : (-b) * x.imJ ^ 2 = 0 := by nlinarith
    have t3 : (a * b) * x.imK ^ 2 = 0 := by nlinarith
    apply hx
    ext
    · simpa using t0
    · simpa [ha.ne] using t1
    · simpa [hb.ne] using t2
    · simpa [ha.ne, hb.ne] using t3
  exact ⟨hpos, isUnit_of_nrd_ne_zero x hpos.ne'⟩

-- x = 1 + 2i + 3j + 4k: x x* = 30 in (-1, -1) and 80 in (-1, -3); reduced trace 2 in both.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * star ⟨1, 2, 3, 4⟩ = 30 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-3]) * star ⟨1, 2, 3, 4⟩ = 80 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) + star ⟨1, 2, 3, 4⟩ = 2 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]

-- In (-1, -1): x^2 - 2x + 30 = 0, and for y = 2 - i + j, nrd(y) = 6, nrd(xy) = 180 = 30 * 6,
-- xy ≠ yx, while xy - yx has real part 0.
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) ^ 2 - 2 * ⟨1, 2, 3, 4⟩ + 30 = 0 := by
  ext <;> norm_num [sq, QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]
example : nrd (⟨2, -1, 1, 0⟩ : ℍ[ℚ,-1,-1]) = 6 ∧
    nrd ((⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * ⟨2, -1, 1, 0⟩) = 180 := by
  constructor <;> norm_num [nrd]
example : (⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * ⟨2, -1, 1, 0⟩ ≠ ⟨2, -1, 1, 0⟩ * ⟨1, 2, 3, 4⟩ ∧
    ((⟨1, 2, 3, 4⟩ : ℍ[ℚ,-1,-1]) * ⟨2, -1, 1, 0⟩ - ⟨2, -1, 1, 0⟩ * ⟨1, 2, 3, 4⟩).re = 0 := by
  constructor
  · intro h
    have := congrArg QuaternionAlgebra.imI h
    norm_num at this
  · norm_num

-- (-1, -2) inside (-1, -1): (j + k)^2 = -2 and j + k anticommutes with i.
example : (⟨0, 0, 1, 1⟩ : ℍ[ℚ,-1,-1]) ^ 2 = -2 ∧
    (⟨0, 1, 0, 0⟩ : ℍ[ℚ,-1,-1]) * ⟨0, 0, 1, 1⟩ + ⟨0, 0, 1, 1⟩ * ⟨0, 1, 0, 0⟩ = 0 := by
  constructor <;> ext <;> norm_num [sq, QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]

-- (1, 3) is split: (1 + i)(1 - i) = 0, a zero divisor.
example : (⟨1, 1, 0, 0⟩ : ℍ[ℚ,1,3]) * ⟨1, -1, 0, 0⟩ = 0 := by
  ext <;> norm_num [QuaternionAlgebra.re_ofNat, QuaternionAlgebra.imI_ofNat, QuaternionAlgebra.imJ_ofNat, QuaternionAlgebra.imK_ofNat]

-- nrd(1 + i + j + k) is 4 in the definite (-1, -1) and -4 in the indefinite (-1, 3).
example : nrd (⟨1, 1, 1, 1⟩ : ℍ[ℚ,-1,-1]) = 4 ∧ nrd (⟨1, 1, 1, 1⟩ : ℍ[ℚ,-1,3]) = -4 := by
  constructor <;> norm_num [nrd]

-- (-1/3) = -1 and (-1/7) = -1: -1 is not a square mod 3 or mod 7 (ramification at 3 and 7).
example : ¬ ∃ y : ZMod 3, y ^ 2 = -1 := by
  decide
example : ¬ ∃ y : ZMod 7, y ^ 2 = -1 := by
  decide

#print axioms nrd_mul_star
#print axioms nrd_star_mul
#print axioms nrd_mul
#print axioms isUnit_of_nrd_ne_zero
#print axioms reduced_trace_and_norm_of_quaternion_algebra
#print axioms division_iff_norm_form_anisotropic
#print axioms definite_norm_pos
