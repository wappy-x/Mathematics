-- Octonions: doubling Mathlib's real quaternions by (a, b)(c, d) = (ac - d̄b, da + bc̄) gives an algebra that obeys both alternative laws and the length rule |xy|² = |x|²|y|², divides by every nonzero element by z = x̄y/|x|², obeys the Moufang identities, and is not associative.
import Mathlib.Algebra.Quaternion
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

open Quaternion

/-- An octonion as the card builds it: a pair `(a, b)` of real quaternions (eight real
coefficients). Mathlib has quaternions but no octonions, so the doubling is written out. -/
@[ext]
structure Octonion where
  fst : ℍ[ℝ]
  snd : ℍ[ℝ]

namespace Octonion

instance : Zero Octonion := ⟨⟨0, 0⟩⟩
instance : One Octonion := ⟨⟨1, 0⟩⟩
instance : Add Octonion := ⟨fun x y => ⟨x.fst + y.fst, x.snd + y.snd⟩⟩
instance : Sub Octonion := ⟨fun x y => ⟨x.fst - y.fst, x.snd - y.snd⟩⟩
instance : Neg Octonion := ⟨fun x => ⟨-x.fst, -x.snd⟩⟩
instance : SMul ℝ Octonion := ⟨fun r x => ⟨r • x.fst, r • x.snd⟩⟩

/-- The Cayley-Dickson doubling rule: `(a, b)(c, d) = (ac - d̄b, da + bc̄)`. -/
instance : Mul Octonion :=
  ⟨fun x y => ⟨x.fst * y.fst - star y.snd * x.snd, y.snd * x.fst + x.snd * star y.fst⟩⟩

/-- The conjugate of a pair: `conj (a, b) = (ā, -b)`. -/
def conj (x : Octonion) : Octonion := ⟨star x.fst, -x.snd⟩

/-- The squared length: the sum of the squares of the eight real coefficients. -/
def normSq (x : Octonion) : ℝ := Quaternion.normSq x.fst + Quaternion.normSq x.snd

/-- The real unit `e₀ = 1` and the seven imaginary units `e₁, …, e₇` of the card's Fano rule
`e_i e_(i+1) = e_(i+3)` (indices mod 7), placed on the doubling as in the card's Step 5:
`e₁, e₂, e₄ = i, j, k` in the first quaternion, and `e₃ = (0, 1)`, `e₅ = (0, j)`,
`e₆ = (0, -k)`, `e₇ = (0, i)`. -/
def e : Fin 8 → Octonion :=
  ![⟨1, 0⟩, ⟨⟨0, 1, 0, 0⟩, 0⟩, ⟨⟨0, 0, 1, 0⟩, 0⟩, ⟨0, 1⟩, ⟨⟨0, 0, 0, 1⟩, 0⟩,
    ⟨0, ⟨0, 0, 1, 0⟩⟩, ⟨0, ⟨0, 0, 0, -1⟩⟩, ⟨0, ⟨0, 1, 0, 0⟩⟩]

/-! Helper lemmas: how each operation acts on the two quaternion halves, and the identities
behind the card's claims, checked on the eight real coordinates. -/

@[simp] lemma fst_add (x y : Octonion) : (x + y).fst = x.fst + y.fst := rfl
@[simp] lemma snd_add (x y : Octonion) : (x + y).snd = x.snd + y.snd := rfl
@[simp] lemma fst_sub (x y : Octonion) : (x - y).fst = x.fst - y.fst := rfl
@[simp] lemma snd_sub (x y : Octonion) : (x - y).snd = x.snd - y.snd := rfl
@[simp] lemma fst_neg (x : Octonion) : (-x).fst = -x.fst := rfl
@[simp] lemma snd_neg (x : Octonion) : (-x).snd = -x.snd := rfl
@[simp] lemma fst_smul (r : ℝ) (x : Octonion) : (r • x).fst = r • x.fst := rfl
@[simp] lemma snd_smul (r : ℝ) (x : Octonion) : (r • x).snd = r • x.snd := rfl
@[simp] lemma fst_mul (x y : Octonion) :
    (x * y).fst = x.fst * y.fst - star y.snd * x.snd := rfl
@[simp] lemma snd_mul (x y : Octonion) :
    (x * y).snd = y.snd * x.fst + x.snd * star y.fst := rfl
@[simp] lemma fst_zero : (0 : Octonion).fst = 0 := rfl
@[simp] lemma snd_zero : (0 : Octonion).snd = 0 := rfl
@[simp] lemma fst_conj (x : Octonion) : (conj x).fst = star x.fst := rfl
@[simp] lemma snd_conj (x : Octonion) : (conj x).snd = -x.snd := rfl

lemma left_alternative (x y : Octonion) : x * (x * y) = (x * x) * y := by
  ext <;> simp <;> ring

lemma right_alternative (x y : Octonion) : (y * x) * x = y * (x * x) := by
  ext <;> simp <;> ring

lemma normSq_mul (x y : Octonion) : normSq (x * y) = normSq x * normSq y := by
  simp only [normSq, Quaternion.normSq_def', fst_mul, snd_mul, Quaternion.re_mul,
    Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_sub,
    Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub, Quaternion.re_add,
    Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_star,
    Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]
  ring

lemma mul_conj (x : Octonion) : x * conj x = ⟨(normSq x : ℍ[ℝ]), 0⟩ := by
  ext <;> simp only [Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe,
    Quaternion.imK_coe] <;> simp [normSq, Quaternion.normSq_def'] <;> ring

lemma mul_conj_mul (x y : Octonion) : x * (conj x * y) = normSq x • y := by
  ext <;> simp [normSq, Quaternion.normSq_def'] <;> ring

lemma conj_mul_mul (x y : Octonion) : conj x * (x * y) = normSq x • y := by
  ext <;> simp [normSq, Quaternion.normSq_def'] <;> ring

lemma mul_smul_right (x y : Octonion) (r : ℝ) : x * (r • y) = r • (x * y) := by
  ext <;> simp <;> ring

lemma inv_smul_smul_of_ne (r : ℝ) (hr : r ≠ 0) (y : Octonion) : r⁻¹ • (r • y) = y := by
  ext <;> simp [hr]

lemma normSq_ne_zero (x : Octonion) (hx : x ≠ 0) : normSq x ≠ 0 := by
  intro h
  apply hx
  have h1 := Quaternion.normSq_nonneg (a := x.fst)
  have h2 := Quaternion.normSq_nonneg (a := x.snd)
  have ha : Quaternion.normSq x.fst = 0 := by unfold normSq at h; linarith
  have hb : Quaternion.normSq x.snd = 0 := by unfold normSq at h; linarith
  ext1
  · exact Quaternion.normSq_eq_zero.mp ha
  · exact Quaternion.normSq_eq_zero.mp hb

lemma conj_mul (x y : Octonion) : conj (x * y) = conj y * conj x := by
  ext <;> simp

lemma conj_conj (x : Octonion) : conj (conj x) = x := by
  ext <;> simp

set_option maxHeartbeats 2000000 in
lemma moufang_left (x y z : Octonion) : z * (x * (z * y)) = ((z * x) * z) * y := by
  obtain ⟨⟨a0, a1, a2, a3⟩, ⟨a4, a5, a6, a7⟩⟩ := x
  obtain ⟨⟨b0, b1, b2, b3⟩, ⟨b4, b5, b6, b7⟩⟩ := y
  obtain ⟨⟨c0, c1, c2, c3⟩, ⟨c4, c5, c6, c7⟩⟩ := z
  ext <;> simp <;> ring

lemma moufang_right (x y z : Octonion) : x * (z * (y * z)) = ((x * z) * y) * z := by
  have h := congrArg conj (moufang_left (conj y) (conj x) (conj z))
  simp only [conj_mul, conj_conj] at h
  exact h.symm

set_option maxHeartbeats 2000000 in
lemma moufang_middle (x y z : Octonion) : (z * x) * (y * z) = (z * (x * y)) * z := by
  obtain ⟨⟨a0, a1, a2, a3⟩, ⟨a4, a5, a6, a7⟩⟩ := x
  obtain ⟨⟨b0, b1, b2, b3⟩, ⟨b4, b5, b6, b7⟩⟩ := y
  obtain ⟨⟨c0, c1, c2, c3⟩, ⟨c4, c5, c6, c7⟩⟩ := z
  ext <;> simp <;> ring

/-- The card's main claim: the octonions, the doubling of the (associative) quaternions, obey
both alternative laws `x(xy) = (xx)y` and `(yx)x = y(xx)`; the squared length of a product is
the product of the squared lengths; every nonzero `x` can be divided by, since `xz = y` has
exactly one solution `z`; and yet three octonions need not associate. -/
theorem octonions_alternative_normed_division_not_associative :
    (∀ x y : Octonion, x * (x * y) = (x * x) * y ∧ (y * x) * x = y * (x * x)) ∧
    (∀ x y : Octonion, normSq (x * y) = normSq x * normSq y) ∧
    (∀ x y : Octonion, x ≠ 0 → ∃! z : Octonion, x * z = y) ∧
    (∃ x y z : Octonion, (x * y) * z ≠ x * (y * z)) := by
  refine ⟨fun x y => ⟨left_alternative x y, right_alternative x y⟩, normSq_mul, ?_, ?_⟩
  · intro x y hx
    refine ⟨(normSq x)⁻¹ • (conj x * y), ?_, ?_⟩
    · show x * ((normSq x)⁻¹ • (conj x * y)) = y
      rw [mul_smul_right, mul_conj_mul, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]
    · intro w hw
      have h := congrArg (fun v => conj x * v) hw
      simp only [conj_mul_mul] at h
      rw [← h, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]
  · refine ⟨e 1, e 2, e 3, ?_⟩
    intro h
    have h1 := congrArg (fun v => v.snd.imK) h
    simp [e] at h1
    norm_num at h1

/-- Division, with its formula (Steps 2 and 7): every octonion times its conjugate is its
squared length, `x x̄ = |x|²`, and for `x ≠ 0` the equation `xz = y` holds exactly when
`z = x̄y / |x|²`. -/
theorem octonion_mul_conj_and_division (x y z : Octonion) :
    x * conj x = ⟨(normSq x : ℍ[ℝ]), 0⟩ ∧
    (x ≠ 0 → (x * z = y ↔ z = (normSq x)⁻¹ • (conj x * y))) := by
  refine ⟨mul_conj x, fun hx => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [← h, conj_mul_mul, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]
  · rw [h, mul_smul_right, mul_conj_mul, inv_smul_smul_of_ne _ (normSq_ne_zero x hx)]

/-- The three Moufang identities hold in the octonions:
`z(x(zy)) = ((zx)z)y`, `x(z(yz)) = ((xz)y)z` and `(zx)(yz) = (z(xy))z`. -/
theorem octonion_moufang_identities (x y z : Octonion) :
    z * (x * (z * y)) = ((z * x) * z) * y ∧
    x * (z * (y * z)) = ((x * z) * y) * z ∧
    (z * x) * (y * z) = (z * (x * y)) * z := by
  exact ⟨moufang_left x y z, moufang_right x y z, moufang_middle x y z⟩

-- The Fano rule e_i e_(i+1) = e_(i+3), indices mod 7, holds on all seven lines.
example : e 1 * e 2 = e 4 ∧ e 2 * e 3 = e 5 ∧ e 3 * e 4 = e 6 ∧ e 4 * e 5 = e 7 ∧
    e 5 * e 6 = e 1 ∧ e 6 * e 7 = e 2 ∧ e 7 * e 1 = e 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext <;> simp [e]

-- Associativity fails by a sign: (e₁e₂)e₃ = e₄e₃ = -e₆, while e₁(e₂e₃) = e₁e₅ = e₆.
example : (e 1 * e 2) * e 3 = -e 6 ∧ e 1 * (e 2 * e 3) = e 6 := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp [e]

-- For x = 1 + e₁ + 2e₂ and y = e₃: x(xy) = (xx)y = -4e₃ + 4e₅ + 2e₇, and
-- (yx)x = y(xx) = -4e₃ - 4e₅ - 2e₇; also xx = -4 + 2e₁ + 4e₂ and |x|² = 6.
example : (e 0 + e 1 + (2 : ℝ) • e 2) * ((e 0 + e 1 + (2 : ℝ) • e 2) * e 3)
      = (-4 : ℝ) • e 3 + (4 : ℝ) • e 5 + (2 : ℝ) • e 7 ∧
    ((e 0 + e 1 + (2 : ℝ) • e 2) * (e 0 + e 1 + (2 : ℝ) • e 2)) * e 3
      = (-4 : ℝ) • e 3 + (4 : ℝ) • e 5 + (2 : ℝ) • e 7 ∧
    (e 3 * (e 0 + e 1 + (2 : ℝ) • e 2)) * (e 0 + e 1 + (2 : ℝ) • e 2)
      = (-4 : ℝ) • e 3 - (4 : ℝ) • e 5 - (2 : ℝ) • e 7 ∧
    e 3 * ((e 0 + e 1 + (2 : ℝ) • e 2) * (e 0 + e 1 + (2 : ℝ) • e 2))
      = (-4 : ℝ) • e 3 - (4 : ℝ) • e 5 - (2 : ℝ) • e 7 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * (e 0 + e 1 + (2 : ℝ) • e 2)
      = (-4 : ℝ) • e 0 + (2 : ℝ) • e 1 + (4 : ℝ) • e 2 ∧
    normSq (e 0 + e 1 + (2 : ℝ) • e 2) = 6 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | (ext <;> simp [e] <;> norm_num)
    | (simp [e, normSq, Quaternion.normSq_def']; norm_num)

-- Division: 6z = x̄e₃ = e₃ - 2e₅ - e₇, and x(6z) = 6e₃, so z = (e₃ - 2e₅ - e₇)/6 solves xz = e₃.
example : conj (e 0 + e 1 + (2 : ℝ) • e 2) * e 3 = e 3 - (2 : ℝ) • e 5 - e 7 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * (e 3 - (2 : ℝ) • e 5 - e 7) = (6 : ℝ) • e 3 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * ((1 / 6 : ℝ) • (e 3 - (2 : ℝ) • e 5 - e 7)) = e 3 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [e] <;> norm_num

-- What breaks: dividing on the wrong side, 6z = e₃x̄ = e₃ + 2e₅ + e₇, gives
-- x(6z) = -4e₃ + 4e₅ + 2e₇, not 6e₃.
example : e 3 * conj (e 0 + e 1 + (2 : ℝ) • e 2) = e 3 + (2 : ℝ) • e 5 + e 7 ∧
    (e 0 + e 1 + (2 : ℝ) • e 2) * (e 3 + (2 : ℝ) • e 5 + e 7)
      = (-4 : ℝ) • e 3 + (4 : ℝ) • e 5 + (2 : ℝ) • e 7 := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp [e] <;> norm_num

-- What breaks: cancelling x past a third element, x̄((xe₃)e₄) = 2e₅ - 4e₆ - 4e₇,
-- not 6 e₃e₄ = 6e₆.
example : conj (e 0 + e 1 + (2 : ℝ) • e 2) * (((e 0 + e 1 + (2 : ℝ) • e 2) * e 3) * e 4)
      = (2 : ℝ) • e 5 - (4 : ℝ) • e 6 - (4 : ℝ) • e 7 ∧
    (6 : ℝ) • (e 3 * e 4) = (6 : ℝ) • e 6 := by
  refine ⟨?_, ?_⟩ <;> ext <;> simp [e] <;> norm_num

#print axioms fst_add
#print axioms snd_add
#print axioms fst_sub
#print axioms snd_sub
#print axioms fst_neg
#print axioms snd_neg
#print axioms fst_smul
#print axioms snd_smul
#print axioms fst_mul
#print axioms snd_mul
#print axioms fst_zero
#print axioms snd_zero
#print axioms fst_conj
#print axioms snd_conj
#print axioms left_alternative
#print axioms right_alternative
#print axioms normSq_mul
#print axioms mul_conj
#print axioms mul_conj_mul
#print axioms conj_mul_mul
#print axioms mul_smul_right
#print axioms inv_smul_smul_of_ne
#print axioms normSq_ne_zero
#print axioms conj_mul
#print axioms conj_conj
#print axioms moufang_left
#print axioms moufang_right
#print axioms moufang_middle
#print axioms octonions_alternative_normed_division_not_associative
#print axioms octonion_mul_conj_and_division
#print axioms octonion_moufang_identities

end Octonion
