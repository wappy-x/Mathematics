-- Amalgamated free products: every element of an amalgam has exactly one normal form, a reduced word is never the identity, and SL(2, Z) is Z/4 and Z/6 glued along {I, -I}.
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Parity
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices

open Monoid Monoid.PushoutI Matrix

/-- The orders of the two factors: 4 for the powers of S, 6 for the powers of U. -/
abbrev factorOrder : Fin 2 → ℕ := ![4, 6]

/-- The two factors, the cyclic groups Z/4 and Z/6, written multiplicatively. -/
abbrev Factor (i : Fin 2) : Type := Multiplicative (ZMod (factorOrder i))

/-- The glue Z/2 = {1, k} sits in each factor on its element of order 2:
k goes to 2 in Z/4 (the image of S^2) and to 3 in Z/6 (the image of U^3). -/
def glue (i : Fin 2) : Multiplicative (ZMod 2) →* Factor i :=
  AddMonoidHom.toMultiplicative
    (ZMod.lift 2 ⟨zmultiplesHom (ZMod (factorOrder i)) ((factorOrder i / 2 : ℕ) : ZMod (factorOrder i)),
      by fin_cases i <;> decide⟩)

/-- The quarter turn S = [[0, -1], [1, 0]]. -/
def S : SpecialLinearGroup (Fin 2) ℤ := ⟨!![0, -1; 1, 0], by norm_num [det_fin_two]⟩

/-- The sixth turn U = [[0, -1], [1, 1]]. -/
def U : SpecialLinearGroup (Fin 2) ℤ := ⟨!![0, -1; 1, 1], by norm_num [det_fin_two]⟩

/-- The shift T = [[1, 1], [0, 1]]. -/
def T : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 1; 0, 1], by norm_num [det_fin_two]⟩

/-- Arnold's cat map [[2, 1], [1, 1]]. -/
def catMap : SpecialLinearGroup (Fin 2) ℤ := ⟨!![2, 1; 1, 1], by norm_num [det_fin_two]⟩


lemma S_pow_four : S ^ 4 = 1 := by decide

lemma U_pow_six : U ^ 6 = 1 := by decide

/-- The map from Z/n to SL(2, Z) sending the generator to an element g with g^n = 1. -/
def cycHom (n : ℕ) (g : SpecialLinearGroup (Fin 2) ℤ) (hg : g ^ n = 1) :
    Multiplicative (ZMod n) →* SpecialLinearGroup (Fin 2) ℤ :=
  AddMonoidHom.toMultiplicativeLeft
    (ZMod.lift n ⟨zmultiplesHom (Additive (SpecialLinearGroup (Fin 2) ℤ)) (Additive.ofMul g), by
      simp only [zmultiplesHom_apply, natCast_zsmul]; rw [← ofMul_pow, hg]; rfl⟩)

lemma cycHom_ofAdd_one (n : ℕ) (g : SpecialLinearGroup (Fin 2) ℤ) (hg : g ^ n = 1) :
    cycHom n g hg (Multiplicative.ofAdd 1) = g := by
  have : (1 : ZMod n) = ((1 : ℤ) : ZMod n) := by simp
  simp only [cycHom, AddMonoidHom.coe_toMultiplicativeLeft, Function.comp_apply, toAdd_ofAdd]
  rw [this, ZMod.lift_coe]
  simp

/-- The two factor maps, Z/4 → SL(2, Z) through S and Z/6 → SL(2, Z) through U. -/
def factorHom : ∀ i : Fin 2, Factor i →* SpecialLinearGroup (Fin 2) ℤ :=
  fun i => Fin.cases (motive := fun i => Factor i →* SpecialLinearGroup (Fin 2) ℤ)
    (cycHom 4 S S_pow_four)
    (fun j => Fin.cases (motive := fun j => Factor j.succ →* SpecialLinearGroup (Fin 2) ℤ)
      (cycHom 6 U U_pow_six) (fun k => k.elim0) j) i

lemma factorHom_comp_glue (i : Fin 2) : (factorHom i).comp (glue i) = (factorHom 0).comp (glue 0) := by
  refine MonoidHom.ext fun x => ?_
  fin_cases i
  · rfl
  · show cycHom 6 U U_pow_six (glue 1 x) = cycHom 4 S S_pow_four (glue 0 x)
    revert x
    decide

/-- The map from the amalgam to SL(2, Z). -/
def toSL : PushoutI glue →* SpecialLinearGroup (Fin 2) ℤ :=
  PushoutI.lift factorHom ((factorHom 0).comp (glue 0)) factorHom_comp_glue

/-- The generator of Z/4 in the amalgam. -/
def sP : PushoutI glue := of (φ := glue) 0 (Multiplicative.ofAdd 1)
/-- The generator of Z/6 in the amalgam. -/
def uP : PushoutI glue := of (φ := glue) 1 (Multiplicative.ofAdd 1)
/-- The glued element of order 2 in the amalgam. -/
def zP : PushoutI glue := base glue (Multiplicative.ofAdd 1)

lemma toSL_sP : toSL sP = S := by
  simp only [toSL, sP, lift_of]
  exact cycHom_ofAdd_one 4 S S_pow_four

lemma toSL_uP : toSL uP = U := by
  simp only [toSL, uP, lift_of]
  exact cycHom_ofAdd_one 6 U U_pow_six

lemma toSL_zP : toSL zP = -1 := by
  simp only [toSL, zP, lift_base]
  decide

lemma sP_sq : sP ^ 2 = zP := by
  rw [sP, zP, ← map_pow, ← of_apply_eq_base glue 0]
  congr 1

lemma uP_cube : uP ^ 3 = zP := by
  rw [uP, zP, ← map_pow, ← of_apply_eq_base glue 1]
  congr 1

lemma zP_sq : zP ^ 2 = 1 := by
  rw [zP, ← map_pow]
  have : (Multiplicative.ofAdd (1 : ZMod 2)) ^ 2 = 1 := by decide
  rw [this, map_one]

lemma zP_comm (p : PushoutI glue) : zP * p = p * zP := by
  induction p using PushoutI.induction_on with
  | of i g =>
    fin_cases i
    · show zP * PushoutI.of (φ := glue) 0 g = PushoutI.of (φ := glue) 0 g * zP
      rw [zP, ← of_apply_eq_base glue 0, ← map_mul, ← map_mul, mul_comm]
    · show zP * PushoutI.of (φ := glue) 1 g = PushoutI.of (φ := glue) 1 g * zP
      rw [zP, ← of_apply_eq_base glue 1, ← map_mul, ← map_mul, mul_comm]
  | base h => rw [zP, ← map_mul, ← map_mul, mul_comm]
  | mul x y hx hy => rw [← mul_assoc, hx, mul_assoc, hy, mul_assoc]

lemma zP_left (x y : PushoutI glue) : x * (zP * y) = zP * (x * y) := by
  rw [← mul_assoc, ← zP_comm, mul_assoc]

/-- A word in a = s u (true) and b = s u^2 (false). -/
def wordP (l : List Bool) : PushoutI glue :=
  (l.map fun x => if x then sP * uP else sP * uP ^ 2).prod

lemma wordP_nil : wordP [] = 1 := rfl

lemma wordP_append (l : List Bool) (x : Bool) :
    wordP (l ++ [x]) = wordP l * (if x then sP * uP else sP * uP ^ 2) := by
  simp [wordP, List.map_append, List.prod_append]

/-- The elements written z^e u^c w s^δ with e < 2, c < 3, δ < 2 and w a word in a and b. -/
def IsForm (p : PushoutI glue) : Prop :=
  ∃ e c δ : ℕ, e < 2 ∧ c < 3 ∧ δ < 2 ∧ ∃ l : List Bool, p = zP ^ e * uP ^ c * wordP l * sP ^ δ

lemma isForm_zP_mul {e c δ : ℕ} (he : e < 2) (hc : c < 3) (hδ : δ < 2) (l : List Bool) :
    IsForm (zP * (zP ^ e * uP ^ c * wordP l * sP ^ δ)) := by
  interval_cases e
  · exact ⟨1, c, δ, by norm_num, hc, hδ, l, by simp [mul_assoc]⟩
  · refine ⟨0, c, δ, by norm_num, hc, hδ, l, ?_⟩
    rw [← mul_assoc, ← mul_assoc, ← mul_assoc, pow_one, ← sq, zP_sq]
    simp

lemma isForm_mul_sP {p : PushoutI glue} (hp : IsForm p) : IsForm (p * sP) := by
  obtain ⟨e, c, δ, he, hc, hδ, l, rfl⟩ := hp
  interval_cases δ
  · exact ⟨e, c, 1, he, hc, by norm_num, l, by simp⟩
  · have : zP ^ e * uP ^ c * wordP l * sP ^ 1 * sP = zP * (zP ^ e * uP ^ c * wordP l * sP ^ 0) := by
      rw [pow_one, mul_assoc _ sP sP, ← sq, sP_sq, pow_zero, mul_one, zP_comm]
    rw [this]
    exact isForm_zP_mul he hc (by norm_num) l

lemma isForm_mul_uP {p : PushoutI glue} (hp : IsForm p) : IsForm (p * uP) := by
  obtain ⟨e, c, δ, he, hc, hδ, l, rfl⟩ := hp
  interval_cases δ
  · induction l using List.reverseRecOn with
    | nil =>
      interval_cases c
      · exact ⟨e, 1, 0, he, by norm_num, by norm_num, [], by simp [wordP_nil]⟩
      · exact ⟨e, 2, 0, he, by norm_num, by norm_num, [], by simp [wordP_nil, mul_assoc, sq]⟩
      · have : zP ^ e * uP ^ 2 * wordP [] * sP ^ 0 * uP = zP * (zP ^ e * uP ^ 0 * wordP [] * sP ^ 0) := by
          simp only [wordP_nil, pow_zero, mul_one]
          rw [mul_assoc, ← pow_succ, uP_cube, zP_comm]
        rw [this]
        exact isForm_zP_mul he (by norm_num) (by norm_num) []
    | append_singleton L x _ =>
      cases x
      · have : zP ^ e * uP ^ c * wordP (L ++ [false]) * sP ^ 0 * uP =
            zP * (zP ^ e * uP ^ c * wordP L * sP ^ 1) := by
          rw [wordP_append]
          simp only [Bool.false_eq_true, ↓reduceIte, pow_zero, mul_one, pow_one]
          simp only [mul_assoc]
          rw [← pow_succ, uP_cube, ← zP_comm sP, zP_left, zP_left, zP_left]
        rw [this]
        exact isForm_zP_mul he hc (by norm_num) L
      · refine ⟨e, c, 0, he, hc, by norm_num, L ++ [false], ?_⟩
        rw [wordP_append, wordP_append]
        simp only [↓reduceIte, Bool.false_eq_true, pow_zero, mul_one, mul_assoc, sq]
  · refine ⟨e, c, 0, he, hc, by norm_num, l ++ [true], ?_⟩
    rw [wordP_append]
    simp only [↓reduceIte, pow_zero, mul_one, pow_one, mul_assoc]

lemma ofAdd_eq_pow {n : ℕ} [NeZero n] (g : Multiplicative (ZMod n)) :
    g = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd g).val := by
  rw [← ofAdd_nsmul, nsmul_eq_mul, mul_one, ZMod.natCast_zmod_val]
  rfl

lemma isForm_all (p : PushoutI glue) : IsForm p := by
  suffices h : ∀ q, IsForm q → IsForm (q * p) by
    simpa using h 1 ⟨0, 0, 0, by norm_num, by norm_num, by norm_num, [], by simp [wordP_nil]⟩
  induction p using PushoutI.induction_on with
  | of i g =>
    fin_cases i
    · show ∀ q, IsForm q → IsForm (q * PushoutI.of (φ := glue) 0 g)
      intro q hq
      have hg : (g : Factor 0) = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd g).val :=
        ofAdd_eq_pow (n := 4) g
      rw [hg, map_pow, ← sP]
      generalize (Multiplicative.toAdd g).val = n
      induction n with
      | zero => simpa using hq
      | succ n ih => rw [pow_succ, ← mul_assoc]; exact isForm_mul_sP ih
    · show ∀ q, IsForm q → IsForm (q * PushoutI.of (φ := glue) 1 g)
      intro q hq
      have hg : (g : Factor 1) = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd g).val :=
        ofAdd_eq_pow (n := 6) g
      rw [hg, map_pow, ← uP]
      generalize (Multiplicative.toAdd g).val = n
      induction n with
      | zero => simpa using hq
      | succ n ih => rw [pow_succ, ← mul_assoc]; exact isForm_mul_uP ih
  | base h =>
    intro q hq
    rw [← of_apply_eq_base glue 0]
    have hg : (glue 0 h : Factor 0) = Multiplicative.ofAdd 1 ^ (Multiplicative.toAdd (glue 0 h)).val :=
      ofAdd_eq_pow (n := 4) _
    rw [hg, map_pow, ← sP]
    generalize (Multiplicative.toAdd (glue 0 h)).val = n
    induction n with
    | zero => simpa using hq
    | succ n ih => rw [pow_succ, ← mul_assoc]; exact isForm_mul_sP ih
  | mul x y hx hy =>
    intro q hq
    rw [← mul_assoc]
    exact hy _ (hx q hq)

/-- Up to a sign σ, the matrix has diagonal entries at least 1, off-diagonal entries at least 0,
and entries summing to at least 2 + n. -/
def Positive (M : SpecialLinearGroup (Fin 2) ℤ) (n : ℕ) : Prop :=
  ∃ σ : ℤ, (σ = 1 ∨ σ = -1) ∧ 1 ≤ σ * M 0 0 ∧ 0 ≤ σ * M 0 1 ∧ 0 ≤ σ * M 1 0 ∧ 1 ≤ σ * M 1 1 ∧
    (2 + n : ℤ) ≤ σ * (M 0 0 + M 0 1 + M 1 0 + M 1 1)

lemma SU_coe : ((S * U : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) = !![-1, -1; 0, -1] := by
  decide

lemma SU2_coe : ((S * U ^ 2 : SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) =
    !![-1, 0; -1, -1] := by
  decide

lemma positive_wordP (l : List Bool) : Positive (toSL (wordP l)) l.length := by
  induction l using List.reverseRecOn with
  | nil => exact ⟨1, Or.inl rfl, by simp [wordP_nil]⟩
  | append_singleton L x ih =>
    obtain ⟨σ, hσ, h00, h01, h10, h11, hsum⟩ := ih
    refine ⟨-σ, by rcases hσ with h | h <;> simp [h], ?_⟩
    rw [wordP_append]
    cases x
    · simp only [Bool.false_eq_true, ↓reduceIte, map_mul, map_pow, toSL_sP, toSL_uP,
        SpecialLinearGroup.coe_mul]
      rw [← SpecialLinearGroup.coe_mul S, SU2_coe]
      simp only [Matrix.mul_apply, Fin.sum_univ_two, List.length_append, List.length_singleton]
      simp
      refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
    · simp only [↓reduceIte, map_mul, toSL_sP, toSL_uP, SpecialLinearGroup.coe_mul]
      rw [← SpecialLinearGroup.coe_mul S, SU_coe]
      simp only [Matrix.mul_apply, Fin.sum_univ_two, List.length_append, List.length_singleton]
      simp
      refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

lemma positive_zP_pow_mul (e : ℕ) (he : e < 2) (l : List Bool) :
    Positive (toSL (zP ^ e * wordP l)) l.length := by
  interval_cases e
  · simpa using positive_wordP l
  · obtain ⟨σ, hσ, h00, h01, h10, h11, hsum⟩ := positive_wordP l
    refine ⟨-σ, by rcases hσ with h | h <;> simp [h], ?_⟩
    simp only [pow_one, map_mul, toSL_zP, neg_one_mul, SpecialLinearGroup.coe_neg, Matrix.neg_apply]
    refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

lemma solve_middle {M : SpecialLinearGroup (Fin 2) ℤ} {c δ : ℕ} (hc : c ≤ 6) (hδ : δ ≤ 4)
    (h : U ^ c * M * S ^ δ = 1) : M = U ^ (6 - c) * S ^ (4 - δ) := by
  have h1 : U ^ (6 - c) * U ^ c = 1 := by rw [← pow_add, Nat.sub_add_cancel hc, U_pow_six]
  have h2 : S ^ δ * S ^ (4 - δ) = 1 := by rw [← pow_add, Nat.add_sub_cancel' hδ, S_pow_four]
  calc M = U ^ (6 - c) * U ^ c * M * (S ^ δ * S ^ (4 - δ)) := by rw [h1, h2, one_mul, mul_one]
    _ = U ^ (6 - c) * (U ^ c * M * S ^ δ) * S ^ (4 - δ) := by simp only [mul_assoc]
    _ = U ^ (6 - c) * S ^ (4 - δ) := by rw [h, mul_one]

lemma middle_table : ∀ c : Fin 3, ∀ δ : Fin 2, (c = 0 ∧ δ = 0) ∨
    (((U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 0 < 1 ∨
      (U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 1 < 0 ∨
      (U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 0 < 0 ∨
      (U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 1 < 1) ∧
    (-(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 0 < 1 ∨
      -(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 0 1 < 0 ∨
      -(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 0 < 0 ∨
      -(U ^ (6 - c.val) * S ^ (4 - δ.val) : SpecialLinearGroup (Fin 2) ℤ) 1 1 < 1)) := by
  decide

lemma toSL_eq_one {p : PushoutI glue} (hp : toSL p = 1) : p = 1 := by
  obtain ⟨e, c, δ, he, hc, hδ, l, rfl⟩ := isForm_all p
  have hcomm : zP ^ e * uP ^ c = uP ^ c * zP ^ e := ((show Commute zP (uP ^ c) from zP_comm _).pow_left e).eq
  have hM : toSL (zP ^ e * wordP l) = U ^ (6 - c) * S ^ (4 - δ) := by
    apply solve_middle (by omega) (by omega)
    rw [hcomm, mul_assoc (uP ^ c), map_mul, map_mul, map_mul] at hp
    simpa [toSL_uP, toSL_sP] using hp
  have hpos := positive_zP_pow_mul e he l
  rw [hM] at hpos
  obtain ⟨σ, hσ, h00, h01, h10, h11, hsum⟩ := hpos
  rcases middle_table ⟨c, hc⟩ ⟨δ, hδ⟩ with ⟨hc0, hδ0⟩ | ⟨hA, hB⟩
  · simp only [Fin.ext_iff, Fin.val_zero] at hc0 hδ0
    subst hc0 hδ0
    simp only [Nat.sub_zero, U_pow_six, S_pow_four, mul_one] at hM hsum
    simp only [SpecialLinearGroup.coe_one, Matrix.one_apply_eq, Matrix.one_apply_ne, ne_eq,
      zero_ne_one, not_false_eq_true, one_ne_zero, add_zero] at hsum
    have hl : l.length = 0 := by rcases hσ with rfl | rfl <;> omega
    rw [List.length_eq_zero_iff] at hl
    subst hl
    interval_cases e
    · simp [wordP_nil]
    · exfalso
      simp only [pow_one, wordP_nil, mul_one, toSL_zP] at hM
      exact absurd hM (by decide)
  · exfalso
    simp only at hA hB
    rcases hσ with rfl | rfl
    · simp only [one_mul] at h00 h01 h10 h11
      omega
    · simp only [neg_one_mul] at h00 h01 h10 h11
      omega

lemma toSL_injective : Function.Injective toSL := by
  intro p q h
  have : toSL (p * q⁻¹) = 1 := by rw [map_mul, map_inv, h, mul_inv_cancel]
  exact mul_inv_eq_one.mp (toSL_eq_one this)

lemma toSL_surjective : Function.Surjective toSL := by
  rw [← MonoidHom.range_eq_top, eq_top_iff, ← SpecialLinearGroup.SL2Z_generators,
    Subgroup.closure_le]
  have hS : ModularGroup.S = S := by decide
  have hT : ModularGroup.T = S ^ 3 * U := by decide
  rintro x (rfl | rfl)
  · exact ⟨sP, by rw [toSL_sP, hS]⟩
  · exact ⟨sP ^ 3 * uP, by rw [map_mul, map_pow, toSL_sP, toSL_uP, hT]⟩

/-- SL(2, Z) is the amalgamated free product Z/4 *_{Z/2} Z/6: the cyclic groups of orders 4 and 6
glued along their common subgroup of order 2, by an isomorphism sending the generator of Z/4 to the
quarter turn S and the generator of Z/6 to the sixth turn U. -/
theorem sl2z_equiv_amalgam_z4_z6 :
    ∃ e : PushoutI glue ≃* SpecialLinearGroup (Fin 2) ℤ,
      e (of (0 : Fin 2) (Multiplicative.ofAdd 1)) = S ∧
      e (of (1 : Fin 2) (Multiplicative.ofAdd 1)) = U := by
  exact ⟨MulEquiv.ofBijective toSL ⟨toSL_injective, toSL_surjective⟩, toSL_sP, toSL_uP⟩

/-- The normal form theorem: if every map from the glue H into the factors is one-to-one, and a
representative is chosen in each coset of the glue (with 1 for the glue itself), then every element
of the amalgam is, in exactly one way, a member k of the glue times an alternating word
t_1 ⋯ t_n of representatives other than 1. -/
theorem normal_form_unique {ι H : Type*} {G : ι → Type*} [∀ i, Group (G i)] [Group H]
    {φ : ∀ i, H →* G i} (d : NormalWord.Transversal φ) :
    Function.Bijective (NormalWord.prod : NormalWord d → PushoutI φ) := by
  classical
  refine ⟨NormalWord.prod_injective, fun g => ⟨NormalWord.equiv g, ?_⟩⟩
  exact NormalWord.equiv.symm_apply_apply g

/-- Corollary: if every map from the glue into the factors is one-to-one, a reduced word (letters
alternating between factors, each outside the glue) with at least one letter is never the identity
of the amalgam. -/
theorem reduced_word_ne_one {ι H : Type*} {G : ι → Type*} [∀ i, Group (G i)] [Group H]
    {φ : ∀ i, H →* G i} (hφ : ∀ i, Function.Injective (φ i))
    (w : CoprodI.Word G) (hw : Reduced φ w) (hne : w ≠ CoprodI.Word.empty) :
    ofCoprodI (φ := φ) w.prod ≠ 1 := by
  intro h
  exact hne (hw.eq_empty_of_mem_range hφ (h ▸ one_mem _))

-- The card's whole-number examples, checked exactly.
-- S has order 4 and U has order 6.
example : S ^ 4 = 1 ∧ S ^ 2 ≠ 1 := by decide
example : U ^ 6 = 1 ∧ U ^ 2 ≠ 1 ∧ U ^ 3 ≠ 1 := by decide
-- S^2 = U^3 = -I.
example : S ^ 2 = -1 ∧ U ^ 3 = -1 := by decide
-- T = S^3 U = -S U.
example : T = S ^ 3 * U ∧ T = -(S * U) := by decide
-- The cat map [[2, 1], [1, 1]] is S U S U^2.
example : catMap = S * U * S * U ^ 2 := by decide
-- What breaks: in the free product S^2 U^3 has length 2, but as matrices it is I; and S U^3 S = I.
example : S ^ 2 * U ^ 3 = 1 ∧ S * U ^ 3 * S = 1 := by decide

#print axioms S_pow_four
#print axioms U_pow_six
#print axioms cycHom_ofAdd_one
#print axioms factorHom_comp_glue
#print axioms toSL_sP
#print axioms toSL_uP
#print axioms toSL_zP
#print axioms sP_sq
#print axioms uP_cube
#print axioms zP_sq
#print axioms zP_comm
#print axioms zP_left
#print axioms wordP_nil
#print axioms wordP_append
#print axioms isForm_zP_mul
#print axioms isForm_mul_sP
#print axioms isForm_mul_uP
#print axioms ofAdd_eq_pow
#print axioms isForm_all
#print axioms SU_coe
#print axioms SU2_coe
#print axioms positive_wordP
#print axioms positive_zP_pow_mul
#print axioms solve_middle
#print axioms middle_table
#print axioms toSL_eq_one
#print axioms toSL_injective
#print axioms toSL_surjective
#print axioms sl2z_equiv_amalgam_z4_z6
#print axioms normal_form_unique
#print axioms reduced_word_ne_one
