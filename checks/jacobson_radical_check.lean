-- The Jacobson radical: an element lies in the radical exactly when 1 - r x is a unit for every r, Nakayama's lemma holds over any ring, and a left Artinian ring has a nilpotent radical with a semisimple quotient.
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.Jacobson.Semiprimary
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation

/-- The units test: in any ring with 1 (not necessarily commutative), an element `x` lies in the
Jacobson radical `J(R)`, the intersection of all maximal left ideals, exactly when `1 - r x` is
invertible for every `r` in `R`. -/
theorem mem_jacobson_iff_isUnit_one_sub_mul {R : Type*} [Ring R] (x : R) :
    x ∈ Ring.jacobson R ↔ ∀ r : R, IsUnit (1 - r * x) := by
  have left : x ∈ Ring.jacobson R → ∀ r : R, ∃ u : R, u * (1 - r * x) = 1 := by
    intro hx r
    rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_iff] at hx
    obtain ⟨z, hz⟩ := hx (-r)
    refine ⟨z, ?_⟩
    rw [Ideal.mem_bot] at hz
    have : z * (1 - r * x) = z * -r * x + z := by noncomm_ring
    rw [this, ← sub_eq_zero, hz]
  constructor
  · intro hx r
    obtain ⟨u, hu⟩ := left hx r
    obtain ⟨v, hv⟩ := left hx (-(u * r))
    have hu' : 1 - -(u * r) * x = u := by
      calc 1 - -(u * r) * x = u * (1 - r * x) + u * r * x := by rw [hu]; noncomm_ring
        _ = u := by noncomm_ring
    rw [hu'] at hv
    have hvx : v = 1 - r * x := by
      calc v = v * (u * (1 - r * x)) := by rw [hu, mul_one]
        _ = (v * u) * (1 - r * x) := by rw [mul_assoc]
        _ = 1 - r * x := by rw [hv, one_mul]
    refine isUnit_iff_exists.mpr ⟨u, ?_, hu⟩
    rw [← hvx, hv]
  · intro h
    rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_iff]
    intro y
    obtain ⟨z, -, hz⟩ := isUnit_iff_exists.mp (h (-y))
    refine ⟨z, ?_⟩
    rw [Ideal.mem_bot]
    have : z * y * x + z - 1 = z * (1 - -y * x) - 1 := by noncomm_ring
    rw [this, hz, sub_self]

/-- Nakayama's lemma without commutativity: over any ring with 1, a finitely generated left
module `M` with `J(R) M = M` is zero. -/
theorem nakayama_jacobson_smul_eq_top {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    [Module.Finite R M] (h : Ring.jacobson R • (⊤ : Submodule R M) = ⊤) :
    Subsingleton M := by
  have h1 : (⊤ : Submodule R M) = ⊥ :=
    Submodule.FG.eq_bot_of_le_jacobson_smul (Module.Finite.fg_top) h.ge
  refine ⟨fun a b => ?_⟩
  have ha : a ∈ (⊤ : Submodule R M) := Submodule.mem_top
  have hb : b ∈ (⊤ : Submodule R M) := Submodule.mem_top
  rw [h1, Submodule.mem_bot] at ha hb
  rw [ha, hb]

/-- For a left Artinian ring, some power of the Jacobson radical is zero, and the quotient
`R / J(R)` is a semisimple ring. -/
theorem artinian_jacobson_nilpotent_and_quotient_semisimple {R : Type*} [Ring R]
    [IsArtinianRing R] :
    IsNilpotent (Ring.jacobson R) ∧ IsSemisimpleRing (R ⧸ Ring.jacobson R) := by
  exact ⟨IsSemiprimaryRing.isNilpotent, IsSemiprimaryRing.isSemisimpleRing⟩

/-! Whole-number checks of the card's worked examples. -/

-- Z/12: every 1 - 6r is a unit, so 6 passes the units test, and 6 * 6 = 0 mod 12.
example : ∀ r : ZMod 12, ∃ u : ZMod 12, (1 - r * 6) * u = 1 ∧ u * (1 - r * 6) = 1 := by decide
example : (6 : ZMod 12) * 6 = 0 := by decide
-- Z/12: 2 fails the units test (r = 2 gives 1 - 4 = -3, not a unit).
example : ∃ r : ZMod 12, ∀ u : ZMod 12, (1 - r * 2) * u ≠ 1 := by decide

-- Z: the overlap of pZ for p ≤ 13 starts at 30030.
example : 2 * 3 * 5 * 7 * 11 * 13 = 30030 := by norm_num

-- T_2(Q): [[0, 5], [0, 0]] times [[0, 7], [0, 0]] is zero, so J^2 = 0 on this pair.
example : (!![0, 5; 0, 0] * !![0, 7; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

-- T_2(Q): x = [[1, 5], [0, 3]] with r = [[1, 0], [0, 0]] gives 1 - rx = [[0, -5], [0, 1]], determinant 0.
example : (1 - !![1, 0; 0, 0] * !![1, 5; 0, 3] : Matrix (Fin 2) (Fin 2) ℚ) = !![0, -5; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp
example : Matrix.det (!![0, -5; 0, 1] : Matrix (Fin 2) (Fin 2) ℚ) = 0 := by
  simp [Matrix.det_fin_two]

-- M_2(F_2): x = [[0, 1], [0, 0]] has x^2 = 0, yet with r = [[0, 0], [1, 0]], 1 - rx is singular.
example : (!![0, 1; 0, 0] * !![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2)) = 0 := by decide
example : Matrix.det (1 - !![0, 0; 1, 0] * !![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2)) = 0 := by
  decide

-- F_2[C_2]: (1 + g)^2 = 1 + 2g + g^2 = 0 when g^2 = 1 and 2 = 0.
example : (1 + 1 : ZMod 2) = 0 := by decide

#print axioms mem_jacobson_iff_isUnit_one_sub_mul
#print axioms nakayama_jacobson_smul_eq_top
#print axioms artinian_jacobson_nilpotent_and_quotient_semisimple
