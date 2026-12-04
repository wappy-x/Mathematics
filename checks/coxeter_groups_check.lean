-- Coxeter groups: in every Coxeter group the length of an element equals the number of walls (reflections) separating the chamber from its image, a Coxeter group on finitely many mirrors is finite exactly when its cosine matrix is positive definite, and counting shuffles of n cards by inversions gives the product (1)(1 + t)...(1 + t + ... + t^(n-1)).
import Mathlib.GroupTheory.Coxeter.Inversion
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.Normed.Module.RCLike.Real

open Polynomial

/-- The cosine matrix `B` of a Coxeter matrix: `B i j = -cos(π / m i j)`, which is `1` on the
diagonal (where `m i i = 1`), and `-1` where `m i j = ∞` (stored by Mathlib as `0`). -/
noncomputable def cosineMatrix {B : Type*} (M : CoxeterMatrix B) : Matrix B B ℝ :=
  Matrix.of fun i j => if M i j = 0 then -1 else -Real.cos (Real.pi / (M i j : ℝ))

/-- The number of inversions of a shuffle of `n` cards in one-line form: pairs of places
`i < j` whose cards stand in the wrong order. -/
def invCount {n : ℕ} (f : Fin n → Fin n) : ℕ :=
  ((Finset.univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2 ∧ f p.2 < f p.1).card

theorem alternatingWord_map_prod {B : Type*} {G : Type*} [Monoid G] (f : B → G) (i i' : B) (m : ℕ) :
    ((CoxeterSystem.alternatingWord i i' (2 * m)).map f).prod = (f i * f i') ^ m := by
  induction m with
  | zero => simp [CoxeterSystem.alternatingWord]
  | succ m ih =>
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, CoxeterSystem.alternatingWord_succ',
      CoxeterSystem.alternatingWord_succ']
    have h1 : ¬ Even (2 * m + 1) := by simp [parity_simps]
    have h2 : Even (2 * m) := by simp
    simp only [h1, h2, ite_true, ite_false, List.map_cons, List.prod_cons, ih, pow_succ', mul_assoc]

section Geometric

open Matrix

variable {B : Type*} [Fintype B] [DecidableEq B] (M : CoxeterMatrix B)

omit [Fintype B] [DecidableEq B] in
theorem cosineMatrix_diag (i : B) : cosineMatrix M i i = 1 := by
  simp [cosineMatrix]

omit [Fintype B] [DecidableEq B] in
theorem cosineMatrix_symm (i j : B) : cosineMatrix M i j = cosineMatrix M j i := by
  simp [cosineMatrix, M.symmetric i j]

theorem cosineMatrix_mulVec_single (i j : B) :
    (cosineMatrix M *ᵥ Pi.single j 1) i = cosineMatrix M i j := by
  simp

/-- The reflection `σ_i v = v - 2 B(e_i, v) e_i` of the geometric representation. -/
noncomputable def geomRefl (i : B) : Module.End ℝ (B → ℝ) where
  toFun v := v - (2 * (cosineMatrix M *ᵥ v) i) • Pi.single i 1
  map_add' x y := by simp only [Matrix.mulVec_add, Pi.add_apply]; module
  map_smul' c x := by
    simp only [Matrix.mulVec_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; module

theorem geomRefl_apply (i : B) (v : B → ℝ) :
    geomRefl M i v = v - (2 * (cosineMatrix M *ᵥ v) i) • Pi.single i 1 := rfl

theorem geomRefl_mulVec (i j : B) (v : B → ℝ) :
    (cosineMatrix M *ᵥ geomRefl M i v) j =
      (cosineMatrix M *ᵥ v) j - 2 * (cosineMatrix M *ᵥ v) i * cosineMatrix M j i := by
  rw [geomRefl_apply, Matrix.mulVec_sub, Matrix.mulVec_smul, Pi.sub_apply, Pi.smul_apply,
    cosineMatrix_mulVec_single, smul_eq_mul]

theorem geomRefl_mulVec_self (i : B) (v : B → ℝ) :
    (cosineMatrix M *ᵥ geomRefl M i v) i = -(cosineMatrix M *ᵥ v) i := by
  rw [geomRefl_mulVec, cosineMatrix_diag]; ring

theorem geomRefl_geomRefl (i : B) (v : B → ℝ) : geomRefl M i (geomRefl M i v) = v := by
  rw [geomRefl_apply M i (geomRefl M i v), geomRefl_mulVec_self, geomRefl_apply]
  module

theorem geomRefl_single_self (i : B) : geomRefl M i (Pi.single i 1) = -Pi.single i 1 := by
  rw [geomRefl_apply, cosineMatrix_mulVec_single, cosineMatrix_diag]; module

theorem geomRefl_single_other (i j : B) :
    geomRefl M i (Pi.single j 1) = Pi.single j 1 - (2 * cosineMatrix M i j) • Pi.single i 1 := by
  rw [geomRefl_apply, cosineMatrix_mulVec_single]

theorem geomRefl_of_perp (i : B) (v : B → ℝ) (h : (cosineMatrix M *ᵥ v) i = 0) :
    geomRefl M i v = v := by
  rw [geomRefl_apply, h]; simp

/-- Chebyshev-type sequence: `u 0 = 0`, `u 1 = 1`, `u (n + 2) = 2 c u (n + 1) - u n`. -/
noncomputable def chebU (c : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | n + 2 => 2 * c * chebU c (n + 1) - chebU c n

theorem chebU_succ_succ (c : ℝ) (n : ℕ) : chebU c (n + 2) = 2 * c * chebU c (n + 1) - chebU c n := rfl

/-- The product of the reflections along a word. -/
noncomputable def geomWord (ω : List B) : Module.End ℝ (B → ℝ) := (ω.map (geomRefl M)).prod

theorem geomWord_alternating (i j : B) (p : ℕ) :
    geomWord M (CoxeterSystem.alternatingWord i j (2 * p)) (Pi.single i 1) =
        chebU (-cosineMatrix M i j) (2 * p + 1) • Pi.single i 1 +
          chebU (-cosineMatrix M i j) (2 * p) • Pi.single j 1 ∧
    geomWord M (CoxeterSystem.alternatingWord i j (2 * p + 1)) (Pi.single i 1) =
        chebU (-cosineMatrix M i j) (2 * p + 1) • Pi.single i 1 +
          chebU (-cosineMatrix M i j) (2 * p + 2) • Pi.single j 1 := by
  obtain ⟨c, hc⟩ : ∃ c, c = -cosineMatrix M i j := ⟨_, rfl⟩
  rw [← hc]
  have hij : cosineMatrix M i j = -c := by rw [hc]; ring
  have hji : cosineMatrix M j i = -c := by rw [hc, cosineMatrix_symm]; ring
  induction p with
  | zero =>
    refine ⟨?_, ?_⟩
    · simp [geomWord, CoxeterSystem.alternatingWord, chebU]
    · simp only [geomWord, CoxeterSystem.alternatingWord, List.concat_eq_append, List.nil_append,
        List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
      rw [geomRefl_single_other, hji]
      simp only [chebU]
      module
  | succ p ih =>
    obtain ⟨_, ih2⟩ := ih
    have e1 : CoxeterSystem.alternatingWord i j (2 * (p + 1)) =
        i :: CoxeterSystem.alternatingWord i j (2 * p + 1) := by
      rw [show 2 * (p + 1) = 2 * p + 1 + 1 by ring, CoxeterSystem.alternatingWord_succ']
      simp [parity_simps]
    have e2 : CoxeterSystem.alternatingWord i j (2 * (p + 1) + 1) =
        j :: CoxeterSystem.alternatingWord i j (2 * (p + 1)) := by
      rw [CoxeterSystem.alternatingWord_succ']
      simp
    have k1 : geomWord M (CoxeterSystem.alternatingWord i j (2 * (p + 1))) (Pi.single i 1) =
        chebU c (2 * (p + 1) + 1) • Pi.single i 1 + chebU c (2 * (p + 1)) • Pi.single j 1 := by
      rw [e1, geomWord, List.map_cons, List.prod_cons, Module.End.mul_apply, ← geomWord, ih2,
        map_add, map_smul, map_smul, geomRefl_single_self, geomRefl_single_other, hij]
      have r1 : chebU c (2 * p + 3) = 2 * c * chebU c (2 * p + 2) - chebU c (2 * p + 1) :=
        chebU_succ_succ c (2 * p + 1)
      rw [show 2 * (p + 1) + 1 = 2 * p + 3 by ring, show 2 * (p + 1) = 2 * p + 2 by ring, r1]
      module
    refine ⟨k1, ?_⟩
    rw [e2, geomWord, List.map_cons, List.prod_cons, Module.End.mul_apply, ← geomWord, k1,
      map_add, map_smul, map_smul, geomRefl_single_self, geomRefl_single_other, hji]
    have r2 : chebU c (2 * p + 4) = 2 * c * chebU c (2 * p + 3) - chebU c (2 * p + 2) :=
      chebU_succ_succ c (2 * p + 2)
    rw [show 2 * (p + 1) + 2 = 2 * p + 4 by ring, show 2 * (p + 1) + 1 = 2 * p + 3 by ring,
      show 2 * (p + 1) = 2 * p + 2 by ring, r2]
    module

theorem chebU_one (n : ℕ) : chebU 1 n = n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 => simp [chebU]
    | 1 => simp [chebU]
    | n + 2 =>
      rw [chebU_succ_succ, ih (n + 1) (by omega), ih n (by omega)]
      push_cast; ring

theorem chebU_cos (θ : ℝ) (n : ℕ) : chebU (Real.cos θ) n * Real.sin θ = Real.sin (n * θ) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 => simp [chebU]
    | 1 => simp [chebU]
    | n + 2 =>
      rw [chebU_succ_succ, sub_mul, mul_assoc, ih (n + 1) (by omega), ih n (by omega)]
      have h1 := Real.sin_add ((n + 1 : ℝ) * θ) θ
      have h2 := Real.sin_sub ((n + 1 : ℝ) * θ) θ
      have e1 : ((n + 1 : ℝ) * θ) + θ = ((n + 2 : ℕ) : ℝ) * θ := by push_cast; ring
      have e2 : ((n + 1 : ℝ) * θ) - θ = (n : ℝ) * θ := by ring
      rw [e1] at h1; rw [e2] at h2
      rw [h1, h2]; push_cast; ring

theorem chebU_cos_pi_div (m : ℕ) (hm : 2 ≤ m) (n : ℕ) :
    chebU (Real.cos (Real.pi / m)) n = Real.sin (n * (Real.pi / m)) / Real.sin (Real.pi / m) := by
  have hpos : 0 < Real.sin (Real.pi / m) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · have : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
      positivity
    · rw [div_lt_iff₀ (by exact_mod_cast (show 0 < m by omega))]
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      nlinarith [Real.pi_pos]
  rw [← chebU_cos, mul_div_cancel_right₀ _ hpos.ne']

theorem chebU_cos_nonneg (m : ℕ) (hm : 2 ≤ m) (n : ℕ) (hn : n ≤ m) :
    0 ≤ chebU (Real.cos (Real.pi / m)) n := by
  rw [chebU_cos_pi_div m hm]
  have hmpos : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  apply div_nonneg
  · apply Real.sin_nonneg_of_nonneg_of_le_pi
    · positivity
    · rw [mul_div_assoc', div_le_iff₀ hmpos]
      have : (n : ℝ) ≤ m := by exact_mod_cast hn
      nlinarith [Real.pi_pos]
  · apply Real.sin_nonneg_of_nonneg_of_le_pi
    · positivity
    · rw [div_le_iff₀ hmpos]
      have : (1 : ℝ) ≤ m := by exact_mod_cast (show 1 ≤ m by omega)
      nlinarith [Real.pi_pos]

theorem chebU_cos_two_mul (m : ℕ) (hm : 2 ≤ m) :
    chebU (Real.cos (Real.pi / m)) (2 * m) = 0 ∧ chebU (Real.cos (Real.pi / m)) (2 * m + 1) = 1 := by
  have hpos : 0 < Real.sin (Real.pi / m) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · have : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
      positivity
    · rw [div_lt_iff₀ (by exact_mod_cast (show 0 < m by omega))]
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      nlinarith [Real.pi_pos]
  have hmne : (m : ℝ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  rw [chebU_cos_pi_div m hm, chebU_cos_pi_div m hm]
  constructor
  · have : ((2 * m : ℕ) : ℝ) * (Real.pi / m) = (2 : ℕ) * (2 * Real.pi) / 2 := by
      push_cast; field_simp
    rw [this]
    have := Real.sin_nat_mul_pi 2
    rw [show ((2 : ℕ) : ℝ) * (2 * Real.pi) / 2 = ((2 : ℕ) : ℝ) * Real.pi by ring, this, zero_div]
  · have : ((2 * m + 1 : ℕ) : ℝ) * (Real.pi / m) = Real.pi / m + (2 : ℕ) * (2 * Real.pi) / 2 := by
      push_cast; field_simp; ring
    rw [this, show ((2 : ℕ) : ℝ) * (2 * Real.pi) / 2 = ((1 : ℕ) : ℝ) * (2 * Real.pi) by push_cast; ring,
      Real.sin_add_nat_mul_two_pi, div_self hpos.ne']

omit [Fintype B] [DecidableEq B] in
/-- For `i ≠ j`, the number `c = -B i j`: `cos (π / m)` for finite `m`, and `1` for `m = ∞`. -/
theorem neg_cosineMatrix_of_ne (i j : B) (hij : i ≠ j) :
    (M i j = 0 ∧ -cosineMatrix M i j = 1) ∨
      (2 ≤ M i j ∧ -cosineMatrix M i j = Real.cos (Real.pi / (M i j : ℝ))) := by
  by_cases h : M i j = 0
  · left; simp [cosineMatrix, h]
  · right
    have h1 := M.off_diagonal i j hij
    refine ⟨by omega, ?_⟩
    simp [cosineMatrix, h]

theorem geomWord_braid_single (i j : B) (hij : i ≠ j) (hm : M i j ≠ 0) :
    geomWord M (CoxeterSystem.alternatingWord i j (2 * M i j)) (Pi.single i 1) = Pi.single i 1 := by
  rcases neg_cosineMatrix_of_ne M i j hij with ⟨h0, _⟩ | ⟨h2, hc⟩
  · exact absurd h0 hm
  rw [(geomWord_alternating M i j (M i j)).1, hc, (chebU_cos_two_mul (M i j) h2).1,
    (chebU_cos_two_mul (M i j) h2).2]
  simp

theorem geomRefl_braid (i j : B) (hij : i ≠ j) (hm : M i j ≠ 0) :
    (geomRefl M i * geomRefl M j) ^ (M i j) = 1 := by
  rcases neg_cosineMatrix_of_ne M i j hij with ⟨h0, _⟩ | ⟨h2, hc⟩
  · exact absurd h0 hm
  set m := M i j with hmdef
  set c := Real.cos (Real.pi / m) with hcdef
  set X := geomRefl M i * geomRefl M j with hX
  set Y := geomRefl M j * geomRefl M i with hY
  have hXw : X ^ m = geomWord M (CoxeterSystem.alternatingWord i j (2 * m)) := by
    rw [geomWord, alternatingWord_map_prod]
  have hYw : Y ^ m = geomWord M (CoxeterSystem.alternatingWord j i (2 * m)) := by
    rw [geomWord, alternatingWord_map_prod]
  have hi : (X ^ m) (Pi.single i 1) = Pi.single i 1 := by
    rw [hXw]; exact geomWord_braid_single M i j hij hm
  have hj' : (Y ^ m) (Pi.single j 1) = Pi.single j 1 := by
    rw [hYw, hmdef, M.symmetric i j]
    exact geomWord_braid_single M j i (Ne.symm hij) (by rw [M.symmetric]; exact hm)
  have hXY : X * Y = 1 := by
    refine LinearMap.ext fun v => ?_
    simp [hX, hY, geomRefl_geomRefl]
  have hYX : Y * X = 1 := by
    refine LinearMap.ext fun v => ?_
    simp [hX, hY, geomRefl_geomRefl]
  have hj : (X ^ m) (Pi.single j 1) = Pi.single j 1 := by
    have hcomm : Commute X Y := by rw [Commute, SemiconjBy, hXY, hYX]
    calc (X ^ m) (Pi.single j 1) = (X ^ m) ((Y ^ m) (Pi.single j 1)) := by rw [hj']
      _ = ((X * Y) ^ m) (Pi.single j 1) := by rw [hcomm.mul_pow]; rfl
      _ = Pi.single j 1 := by rw [hXY, one_pow]; rfl
  have hperp : ∀ q : B → ℝ, (cosineMatrix M *ᵥ q) i = 0 → (cosineMatrix M *ᵥ q) j = 0 →
      (X ^ m) q = q := by
    intro q hqi hqj
    have hXq : X q = q := by
      rw [hX, Module.End.mul_apply, geomRefl_of_perp M j q hqj, geomRefl_of_perp M i q hqi]
    have : ∀ n : ℕ, (X ^ n) q = q := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih => rw [pow_succ, Module.End.mul_apply, hXq, ih]
    exact this m
  have hc0 : 0 ≤ c := by
    apply Real.cos_nonneg_of_neg_pi_div_two_le_of_le
    · have : 0 ≤ Real.pi / m := by positivity
      linarith [Real.pi_pos]
    · have hmpos : (2 : ℝ) ≤ m := by exact_mod_cast h2
      rw [div_le_div_iff₀ (by linarith) (by norm_num)]
      nlinarith [Real.pi_pos]
  have hc1 : c < 1 := by
    have hmpos : (2 : ℝ) ≤ m := by exact_mod_cast h2
    have := Real.cos_lt_cos_of_nonneg_of_le_pi (x := 0) (y := Real.pi / m) le_rfl
      (by rw [div_le_iff₀ (by linarith)]; nlinarith [Real.pi_pos])
      (by positivity)
    rwa [Real.cos_zero] at this
  have hd : 1 - c ^ 2 ≠ 0 := by nlinarith
  have hij' : cosineMatrix M i j = -c := by rw [← hc]; ring
  have hji' : cosineMatrix M j i = -c := by rw [cosineMatrix_symm, hij']
  refine LinearMap.ext fun v => ?_
  set x := (cosineMatrix M *ᵥ v) i
  set y := (cosineMatrix M *ᵥ v) j
  set a := (x + c * y) / (1 - c ^ 2)
  set b := (y + c * x) / (1 - c ^ 2)
  set q := v - a • Pi.single i 1 - b • Pi.single j 1 with hq
  have hqi : (cosineMatrix M *ᵥ q) i = 0 := by
    rw [hq, Matrix.mulVec_sub, Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul]
    simp only [Pi.sub_apply, Pi.smul_apply, cosineMatrix_mulVec_single, cosineMatrix_diag, hij',
      smul_eq_mul]
    simp only [a, b]
    field_simp
    ring
  have hqj : (cosineMatrix M *ᵥ q) j = 0 := by
    rw [hq, Matrix.mulVec_sub, Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul]
    simp only [Pi.sub_apply, Pi.smul_apply, cosineMatrix_mulVec_single, cosineMatrix_diag, hji',
      smul_eq_mul]
    simp only [a, b]
    field_simp
    ring
  have hv : v = a • Pi.single i 1 + b • Pi.single j 1 + q := by rw [hq]; abel
  rw [hv, map_add, map_add, map_smul, map_smul, hi, hj, hperp q hqi hqj]
  rfl

theorem geomRefl_isLiftable : M.IsLiftable (geomRefl M) := by
  intro i j
  by_cases hij : i = j
  · subst hij
    rw [M.diagonal, pow_one]
    refine LinearMap.ext fun v => ?_
    exact geomRefl_geomRefl M i v
  · by_cases hm : M i j = 0
    · rw [hm, pow_zero]
    · exact geomRefl_braid M i j hij hm

/-- The geometric (Tits) representation of a Coxeter group. -/
noncomputable def geomRep {W : Type*} [Group W] (cs : CoxeterSystem M W) :
    W →* Module.End ℝ (B → ℝ) :=
  cs.lift ⟨geomRefl M, geomRefl_isLiftable M⟩

theorem geomRep_simple {W : Type*} [Group W] (cs : CoxeterSystem M W) (i : B) :
    geomRep M cs (cs.simple i) = geomRefl M i := by
  simp [geomRep]

theorem geomRep_wordProd {W : Type*} [Group W] (cs : CoxeterSystem M W) (ω : List B) :
    geomRep M cs (cs.wordProd ω) = geomWord M ω := by
  rw [CoxeterSystem.wordProd, map_list_prod, List.map_map, geomWord]
  congr 1
  apply List.map_congr_left
  intro i _
  simp [geomRep_simple]

omit [Fintype B] [DecidableEq B] in
theorem cosineMatrix_transpose : (cosineMatrix M)ᵀ = cosineMatrix M := by
  ext i j; simp [cosineMatrix_symm M j i]

omit [DecidableEq B] in
theorem dotProduct_cosine_comm (x y : B → ℝ) :
    x ⬝ᵥ (cosineMatrix M *ᵥ y) = y ⬝ᵥ (cosineMatrix M *ᵥ x) := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cosineMatrix_transpose, dotProduct_comm]

theorem dotProduct_cosine_single (x : B → ℝ) (i : B) :
    x ⬝ᵥ (cosineMatrix M *ᵥ Pi.single i 1) = (cosineMatrix M *ᵥ x) i := by
  rw [dotProduct_cosine_comm, single_dotProduct, one_mul]

theorem geomRefl_invariant (i : B) (x y : B → ℝ) :
    geomRefl M i x ⬝ᵥ (cosineMatrix M *ᵥ geomRefl M i y) = x ⬝ᵥ (cosineMatrix M *ᵥ y) := by
  rw [geomRefl_apply, geomRefl_apply, Matrix.mulVec_sub, Matrix.mulVec_smul, sub_dotProduct,
    dotProduct_sub, dotProduct_sub, smul_dotProduct, smul_dotProduct, dotProduct_smul,
    dotProduct_smul, dotProduct_cosine_single, single_dotProduct, single_dotProduct,
    cosineMatrix_mulVec_single, cosineMatrix_diag]
  simp only [smul_eq_mul]
  ring

variable {W : Type*} [Group W] (cs : CoxeterSystem M W)

theorem geomRep_invariant (w : W) (x y : B → ℝ) :
    geomRep M cs w x ⬝ᵥ (cosineMatrix M *ᵥ geomRep M cs w y) = x ⬝ᵥ (cosineMatrix M *ᵥ y) := by
  induction w using cs.simple_induction_left generalizing x y with
  | one => simp
  | mul_simple_left w i ih =>
    rw [map_mul, Module.End.mul_apply, Module.End.mul_apply, geomRep_simple, geomRefl_invariant, ih]

omit [Fintype B] [DecidableEq B] in
theorem eq_alternatingWord_of_reduced {i j : B} (hij : i ≠ j) (ω : List B)
    (hω : ∀ x ∈ ω, x = i ∨ x = j) (hr : cs.IsReduced ω) (hl : ω.getLast? ≠ some i) :
    ω = CoxeterSystem.alternatingWord i j ω.length := by
  induction ω using List.reverseRecOn generalizing i j with
  | nil => rfl
  | append_singleton l a ih =>
    have ha : a = j := by
      rcases hω a (by simp) with h | h
      · subst h; simp at hl
      · exact h
    subst ha
    have hl' : l.getLast? ≠ some a := by
      intro h
      obtain ⟨l', hl'⟩ : ∃ l', l = l' ++ [a] := by
        refine ⟨l.dropLast, ?_⟩
        rw [List.getLast?_eq_some_iff] at h
        obtain ⟨ys, hys⟩ := h
        rw [hys, List.dropLast_concat]
      have e : cs.wordProd (l ++ [a]) = cs.wordProd l' := by
        rw [hl', CoxeterSystem.wordProd_append, CoxeterSystem.wordProd_append]; simp
      have hr2 : cs.length (cs.wordProd (l ++ [a])) = (l ++ [a]).length := hr
      rw [e, hl'] at hr2
      simp only [List.length_append, List.length_singleton] at hr2
      have := cs.length_wordProd_le l'
      omega
    have hr' : cs.IsReduced l := by
      have := hr.take l.length
      simpa using this
    have := ih (Ne.symm hij) (fun x hx => (hω x (by simp [hx])).symm) hr' hl'
    rw [List.length_append, List.length_singleton, CoxeterSystem.alternatingWord_succ, ← this,
      List.concat_eq_append]

theorem geomRep_nonneg (n : ℕ) : ∀ (w : W), cs.length w = n → ∀ i : B,
    cs.length w < cs.length (w * cs.simple i) → ∀ k, 0 ≤ geomRep M cs w (Pi.single i 1) k := by
  classical
  induction n using Nat.strong_induction_on with
  | _ n IH =>
  intro w hwn i hi coord
  by_cases hw1 : w = 1
  · subst hw1
    simp only [map_one, Module.End.one_apply, Pi.single_apply]
    split_ifs <;> norm_num
  obtain ⟨j, hj⟩ := cs.exists_rightDescent_of_ne_one hw1
  rw [CoxeterSystem.IsRightDescent] at hj
  have hij : i ≠ j := by rintro rfl; omega
  have hwj : cs.length w = cs.length (w * cs.simple j) + 1 := by
    rcases cs.length_mul_simple w j with h | h <;> omega
  let P : ℕ → Prop := fun n' => ∃ v : W, ∃ ω : List B, (∀ x ∈ ω, x = i ∨ x = j) ∧
    w = v * cs.wordProd ω ∧ cs.length w = cs.length v + ω.length ∧ cs.length v = n'
  have hP : ∃ n', P n' := ⟨_, w * cs.simple j, [j], by simp, by simp [mul_assoc], by simp [hwj], rfl⟩
  obtain ⟨v, ω, hω, hwv, hlen, hvn⟩ := Nat.find_spec hP
  have hmin : ∀ n', P n' → Nat.find hP ≤ n' := fun n' h => Nat.find_min' hP h
  have hvw : cs.length v < cs.length w := by
    have := hmin _ ⟨_, _, by simp, (by simp [mul_assoc] : w = w * cs.simple j * cs.wordProd [j]),
      by simp [hwj], rfl⟩
    omega
  have hvx : ∀ x, (x = i ∨ x = j) → cs.length v < cs.length (v * cs.simple x) := by
    intro x hx
    rcases cs.length_mul_simple v x with h | h
    · omega
    · exfalso
      have := hmin (cs.length (v * cs.simple x)) ⟨v * cs.simple x, x :: ω,
        by intro y hy; rcases List.mem_cons.mp hy with rfl | hy; exacts [hx, hω y hy],
        by rw [CoxeterSystem.wordProd_cons, mul_assoc, CoxeterSystem.simple_mul_simple_cancel_left,
          hwv],
        by simp only [List.length_cons]; omega, rfl⟩
      omega
  have hred : cs.IsReduced ω := by
    have h1 := cs.length_mul_le v (cs.wordProd ω)
    have h2 := cs.length_wordProd_le ω
    rw [← hwv] at h1
    unfold CoxeterSystem.IsReduced
    omega
  have hlast : ω.getLast? ≠ some i := by
    intro h
    rw [List.getLast?_eq_some_iff] at h
    obtain ⟨ys, hys⟩ := h
    have hws : w * cs.simple i = v * cs.wordProd ys := by
      rw [hwv, hys, CoxeterSystem.wordProd_append, CoxeterSystem.wordProd_singleton, mul_assoc,
        mul_assoc, CoxeterSystem.simple_mul_simple_self, mul_one]
    have h1 := cs.length_mul_le v (cs.wordProd ys)
    have h2 := cs.length_wordProd_le ys
    rw [← hws] at h1
    rw [hys, List.length_append, List.length_singleton] at hlen
    omega
  have halt := eq_alternatingWord_of_reduced M cs hij ω hω hred hlast
  set k := ω.length with hk
  -- the length bound
  have hkm : M i j = 0 ∨ k + 1 ≤ M i j := by
    by_cases hM : M i j = 0
    · exact Or.inl hM
    right
    have hle : k ≤ M i j := by
      by_contra hgt
      exact cs.not_isReduced_alternatingWord i j hM (by omega) (halt ▸ hred)
    rcases Nat.lt_or_ge k (M i j) with h | h
    · omega
    exfalso
    have hkeq : k = M i j := by omega
    have hpos : 1 ≤ M i j := by omega
    have hbraid := cs.wordProd_braidWord_eq i j
    simp only [CoxeterSystem.braidWord] at hbraid
    rw [M.symmetric j i] at hbraid
    have e : CoxeterSystem.alternatingWord j i (M i j) =
        (CoxeterSystem.alternatingWord i j (M i j - 1)).concat i := by
      rw [← CoxeterSystem.alternatingWord_succ]; congr 1; omega
    have hws : w * cs.simple i = v * cs.wordProd (CoxeterSystem.alternatingWord i j (M i j - 1)) := by
      rw [hwv, halt, hkeq, hbraid, e, CoxeterSystem.wordProd_concat, mul_assoc, mul_assoc,
        CoxeterSystem.simple_mul_simple_self, mul_one]
    have h1 := cs.length_mul_le v (cs.wordProd (CoxeterSystem.alternatingWord i j (M i j - 1)))
    have h2 := cs.length_wordProd_le (CoxeterSystem.alternatingWord i j (M i j - 1))
    rw [← hws] at h1
    rw [CoxeterSystem.length_alternatingWord] at h2
    omega
  have hu : ∀ n ≤ k + 1, 0 ≤ chebU (-cosineMatrix M i j) n := by
    intro n hn
    rcases neg_cosineMatrix_of_ne M i j hij with ⟨h0, hc⟩ | ⟨h2, hc⟩
    · rw [hc, chebU_one]; positivity
    · rw [hc]
      apply chebU_cos_nonneg _ h2
      rcases hkm with h | h
      · omega
      · omega
  -- the coefficients
  obtain ⟨a, b, hab, ha, hb⟩ : ∃ a b : ℝ,
      geomWord M (CoxeterSystem.alternatingWord i j k) (Pi.single i 1) =
        a • Pi.single i 1 + b • Pi.single j 1 ∧ 0 ≤ a ∧ 0 ≤ b := by
    rcases Nat.even_or_odd k with ⟨p, hp⟩ | ⟨p, hp⟩
    · rw [show k = 2 * p by omega, (geomWord_alternating M i j p).1]
      exact ⟨_, _, rfl, hu _ (by omega), hu _ (by omega)⟩
    · rw [hp, (geomWord_alternating M i j p).2]
      exact ⟨_, _, rfl, hu _ (by omega), hu _ (by omega)⟩
  have hvi := IH (cs.length v) (by omega) v rfl i (hvx i (Or.inl rfl))
  have hvj := IH (cs.length v) (by omega) v rfl j (hvx j (Or.inr rfl))
  rw [hwv, map_mul, Module.End.mul_apply, halt, geomRep_wordProd, hab, map_add, map_smul,
    map_smul, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
  exact add_nonneg (mul_nonneg ha (hvi coord)) (mul_nonneg hb (hvj coord))

theorem geomRep_nonpos (w : W) (i : B) (h : cs.length (w * cs.simple i) < cs.length w) (k : B) :
    geomRep M cs w (Pi.single i 1) k ≤ 0 := by
  have h1 : cs.length (w * cs.simple i) < cs.length (w * cs.simple i * cs.simple i) := by
    rw [CoxeterSystem.simple_mul_simple_cancel_right]; exact h
  have := geomRep_nonneg M cs _ (w * cs.simple i) rfl i h1 k
  rw [map_mul, Module.End.mul_apply, geomRep_simple, geomRefl_single_self, map_neg,
    Pi.neg_apply] at this
  linarith

omit [DecidableEq B] in
theorem dotProduct_self_pos_real {x : B → ℝ} (hx : x ≠ 0) : 0 < x ⬝ᵥ x := by
  have h0 : 0 ≤ x ⬝ᵥ x := Finset.sum_nonneg fun i _ => mul_self_nonneg (x i)
  rcases h0.lt_or_eq with h | h
  · exact h
  · exact absurd (dotProduct_self_eq_zero.mp h.symm) hx

include cs in
theorem posDef_of_finite [Finite W] : (cosineMatrix M).PosDef := by
  classical
  have := Fintype.ofFinite W
  set σ := geomRep M cs with hσ
  let ip : (B → ℝ) → (B → ℝ) → ℝ := fun x y => ∑ g : W, σ g x ⬝ᵥ σ g y
  have ip_inv : ∀ h x y, ip (σ h x) (σ h y) = ip x y := by
    intro h x y
    simp only [ip, ← Module.End.mul_apply, ← map_mul]
    exact Equiv.sum_comp (Equiv.mulRight h) (fun g => σ g x ⬝ᵥ σ g y)
  have ip_symm : ∀ x y, ip x y = ip y x := by
    intro x y; simp only [ip, dotProduct_comm]
  have ip_add_smul : ∀ x y z (c : ℝ), ip x (y + c • z) = ip x y + c * ip x z := by
    intro x y z c
    simp only [ip, map_add, map_smul, dotProduct_add, dotProduct_smul, smul_eq_mul,
      Finset.sum_add_distrib, Finset.mul_sum]
  have ip_neg : ∀ x y, ip (-x) y = -ip x y := by
    intro x y
    simp only [ip, map_neg, neg_dotProduct, Finset.sum_neg_distrib]
  have ip_expand : ∀ y z, ip y z = ∑ i, y i * ip (Pi.single i 1) z := by
    intro y z
    simp only [ip, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro g _
    conv_lhs => rw [← Finset.univ_sum_single y]
    rw [map_sum, sum_dotProduct]
    apply Finset.sum_congr rfl
    intro i _
    rw [show Pi.single i (y i) = y i • (Pi.single i (1 : ℝ) : B → ℝ) by
        ext k; by_cases h : k = i <;> simp [h], map_smul,
      smul_dotProduct, smul_eq_mul]
  have ip_pos : ∀ x, x ≠ 0 → 0 < ip x x := by
    intro x hx
    have h1 : σ 1 x ⬝ᵥ σ 1 x ≤ ip x x := by
      apply Finset.single_le_sum (f := fun g => σ g x ⬝ᵥ σ g x)
        (fun g _ => Finset.sum_nonneg fun i _ => mul_self_nonneg _) (Finset.mem_univ 1)
    rw [map_one, Module.End.one_apply] at h1
    exact lt_of_lt_of_le (dotProduct_self_pos_real hx) h1
  set g : B → ℝ := fun i => ip (Pi.single i 1) (Pi.single i 1) with hg
  have hgpos : ∀ i, 0 < g i := fun i => ip_pos _ (by simp)
  have key : ∀ i v, ip (Pi.single i 1) v = (cosineMatrix M *ᵥ v) i * g i := by
    intro i v
    set h := v + (-(cosineMatrix M *ᵥ v) i) • (Pi.single i 1 : B → ℝ) with hh
    have hperp : (cosineMatrix M *ᵥ h) i = 0 := by
      rw [hh, Matrix.mulVec_add, Matrix.mulVec_smul, Pi.add_apply, Pi.smul_apply,
        cosineMatrix_mulVec_single, cosineMatrix_diag]
      simp
    have h0 : ip (Pi.single i 1) h = 0 := by
      have := ip_inv (cs.simple i) (Pi.single i 1) h
      rw [geomRep_simple, geomRefl_single_self, geomRefl_of_perp M i h hperp, ip_neg] at this
      linarith
    have : v = h + (cosineMatrix M *ᵥ v) i • (Pi.single i 1 : B → ℝ) := by rw [hh]; module
    rw [this, ip_add_smul, h0, zero_add, ← this]
  have hsym : ∀ i j, cosineMatrix M i j ≠ 0 → g i = g j := by
    intro i j hij
    have := ip_symm (Pi.single i 1) (Pi.single j 1)
    rw [key, key, cosineMatrix_mulVec_single, cosineMatrix_mulVec_single,
      cosineMatrix_symm M j i] at this
    exact mul_left_cancel₀ hij this
  apply Matrix.PosDef.of_dotProduct_mulVec_pos
  · ext i j
    simp [cosineMatrix_symm M i j]
  intro x hx
  rw [star_trivial]
  set y : B → ℝ := fun i => x i / Real.sqrt (g i) with hy
  have hy0 : y ≠ 0 := by
    intro h
    apply hx
    funext i
    have := congrFun h i
    simp only [hy, Pi.zero_apply, div_eq_zero_iff] at this
    rcases this with h1 | h1
    · exact h1
    · exact absurd h1 (Real.sqrt_pos.mpr (hgpos i)).ne'
  have hyy := ip_pos y hy0
  rw [ip_expand] at hyy
  have : ∑ i, y i * ip (Pi.single i 1) y = x ⬝ᵥ (cosineMatrix M *ᵥ x) := by
    simp only [key, dotProduct, Matrix.mulVec, Finset.mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    by_cases hij : cosineMatrix M i j = 0
    · simp [hij]
    · have := hsym i j hij
      simp only [hy, ← this]
      have hs := Real.sqrt_pos.mpr (hgpos i)
      have hsq := Real.mul_self_sqrt (hgpos i).le
      field_simp
      rw [Real.sq_sqrt (hgpos i).le]
      ring
  linarith

omit [DecidableEq B] in
theorem quadratic_lower_bound {A : Matrix B B ℝ} (hA : A.PosDef) :
    ∃ l : ℝ, 0 < l ∧ ∀ x : B → ℝ, l * ‖x‖ ^ 2 ≤ x ⬝ᵥ (A *ᵥ x) := by
  rcases isEmpty_or_nonempty B with hB | hB
  · refine ⟨1, one_pos, fun x => ?_⟩
    have : x = 0 := Subsingleton.elim _ _
    subst this; simp
  have hQ : ∀ x : B → ℝ, x ≠ 0 → 0 < x ⬝ᵥ (A *ᵥ x) := by
    intro x hx
    have := hA.dotProduct_mulVec_pos hx
    rwa [star_trivial] at this
  have hcont : Continuous fun x : B → ℝ => x ⬝ᵥ (A *ᵥ x) :=
    continuous_id.dotProduct (continuous_const.matrix_mulVec continuous_id)
  obtain ⟨x0, hx0, hmin⟩ := (isCompact_sphere (0 : B → ℝ) 1).exists_isMinOn
    (NormedSpace.sphere_nonempty.mpr zero_le_one) hcont.continuousOn
  have hx0ne : x0 ≠ 0 := by
    intro h; rw [h, mem_sphere_zero_iff_norm, norm_zero] at hx0; norm_num at hx0
  refine ⟨x0 ⬝ᵥ (A *ᵥ x0), hQ x0 hx0ne, fun x => ?_⟩
  by_cases hx : x = 0
  · subst hx; simp
  have hn : 0 < ‖x‖ := norm_pos_iff.mpr hx
  set u := ‖x‖⁻¹ • x with hu
  have huS : u ∈ Metric.sphere (0 : B → ℝ) 1 := by
    rw [mem_sphere_zero_iff_norm, hu, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']
  have h1 := hmin huS
  simp only [Set.mem_ofPred_eq] at h1
  have hxu : x = ‖x‖ • u := by rw [hu, smul_smul, mul_inv_cancel₀ hn.ne', one_smul]
  have : x ⬝ᵥ (A *ᵥ x) = ‖x‖ ^ 2 * (u ⬝ᵥ (A *ᵥ u)) := by
    conv_lhs => rw [hxu]
    rw [Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]; ring
  rw [this]
  have := mul_le_mul_of_nonneg_left h1 (sq_nonneg ‖x‖)
  linarith

omit [DecidableEq B] in
theorem bilinear_upper_bound (A : Matrix B B ℝ) (x y : B → ℝ) :
    |x ⬝ᵥ (A *ᵥ y)| ≤ (∑ i, ∑ j, |A i j|) * ‖x‖ * ‖y‖ := by
  have hx : ∀ i, |x i| ≤ ‖x‖ := fun i => by
    have := norm_le_pi_norm x i; rwa [Real.norm_eq_abs] at this
  have hy : ∀ i, |y i| ≤ ‖y‖ := fun i => by
    have := norm_le_pi_norm y i; rwa [Real.norm_eq_abs] at this
  simp only [dotProduct, Matrix.mulVec, Finset.mul_sum, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_mul]
  have h1 := hx i
  have h2 := hy j
  have h3 := abs_nonneg (A i j)
  have h4 := abs_nonneg (x i)
  have h5 := abs_nonneg (y j)
  calc |x i| * (|A i j| * |y j|) ≤ ‖x‖ * (|A i j| * ‖y‖) := by gcongr
    _ = |A i j| * ‖x‖ * ‖y‖ := by ring

include cs in
theorem finite_of_posDef (hA : (cosineMatrix M).PosDef) : Finite W := by
  classical
  set A := cosineMatrix M with hAdef
  set σ := geomRep M cs with hσ
  obtain ⟨l, hl, hlow⟩ := quadratic_lower_bound hA
  set C := ∑ i, ∑ j, |A i j| with hCdef
  have hC0 : 0 ≤ C := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => abs_nonneg _
  have hupp : ∀ x y : B → ℝ, |x ⬝ᵥ (A *ᵥ y)| ≤ C * ‖x‖ * ‖y‖ := bilinear_upper_bound A
  set v0 : B → ℝ := A⁻¹ *ᵥ (fun _ => 1) with hv0def
  have hv0 : A *ᵥ v0 = fun _ => 1 := by
    rw [hv0def, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _
      ((Matrix.isUnit_iff_isUnit_det A).mp hA.isUnit), Matrix.one_mulVec]
  set p : W → (B → ℝ) := fun w => σ w v0 with hp
  -- separation
  have hsep : ∀ w w' : W, w ≠ w' → l / (C ^ 2 + 1) ≤ ‖p w - p w'‖ ^ 2 := by
    intro w w' hne
    set u := w'⁻¹ * w with hu
    have hu1 : u ≠ 1 := by
      intro h; apply hne; rw [hu, inv_mul_eq_one] at h; exact h.symm
    obtain ⟨j, hj⟩ := cs.exists_rightDescent_of_ne_one hu1
    have hneg := geomRep_nonpos M cs u j hj
    have h1 : σ u (Pi.single j 1) ⬝ᵥ (A *ᵥ v0) ≤ 0 := by
      rw [hv0]
      simp only [dotProduct, mul_one]
      exact Finset.sum_nonpos fun k _ => hneg k
    have h2 : σ u (Pi.single j 1) ⬝ᵥ (A *ᵥ σ u v0) = 1 := by
      rw [hσ, geomRep_invariant, single_dotProduct, hv0, one_mul]
    have hd : p w - p w' = σ w' (σ u v0 - v0) := by
      simp only [hp, map_sub, ← Module.End.mul_apply, ← map_mul, hu, mul_inv_cancel_left]
    have hβ : σ w (Pi.single j 1) = σ w' (σ u (Pi.single j 1)) := by
      rw [← Module.End.mul_apply, ← map_mul, hu, mul_inv_cancel_left]
    have h3 : 1 ≤ σ w (Pi.single j 1) ⬝ᵥ (A *ᵥ (p w - p w')) := by
      rw [hd, hβ, hσ, geomRep_invariant, ← hσ, Matrix.mulVec_sub, dotProduct_sub, h2]
      linarith
    have hQβ : σ w (Pi.single j 1) ⬝ᵥ (A *ᵥ σ w (Pi.single j 1)) = 1 := by
      rw [hσ, geomRep_invariant, single_dotProduct, cosineMatrix_mulVec_single,
        cosineMatrix_diag, one_mul]
    set b := ‖σ w (Pi.single j 1)‖
    set d := ‖p w - p w'‖
    have hb : l * b ^ 2 ≤ 1 := by rw [← hQβ]; exact hlow _
    have hbd : 1 ≤ C * b * d := by
      have := hupp (σ w (Pi.single j 1)) (p w - p w')
      have := le_abs_self (σ w (Pi.single j 1) ⬝ᵥ (A *ᵥ (p w - p w')))
      linarith
    have hb0 : 0 ≤ b := norm_nonneg _
    have hd0 : 0 ≤ d := norm_nonneg _
    have e1 : 1 ≤ (C * b * d) ^ 2 := by nlinarith
    have e2 : l * (C * b * d) ^ 2 ≤ C ^ 2 * d ^ 2 := by
      have : l * (C * b * d) ^ 2 = (l * b ^ 2) * (C ^ 2 * d ^ 2) := by ring
      rw [this]
      have : 0 ≤ C ^ 2 * d ^ 2 := by positivity
      nlinarith
    have e3 : l ≤ (C ^ 2 + 1) * d ^ 2 := by nlinarith
    rw [div_le_iff₀ (by positivity)]
    linarith
  -- boundedness
  set R := 1 + (v0 ⬝ᵥ (A *ᵥ v0)) / l with hR
  have hbound : ∀ w, p w ∈ Metric.closedBall (0 : B → ℝ) R := by
    intro w
    rw [mem_closedBall_zero_iff]
    have h1 := hlow (p w)
    have h2 : p w ⬝ᵥ (A *ᵥ p w) = v0 ⬝ᵥ (A *ᵥ v0) := by rw [hp, hσ, geomRep_invariant]
    rw [h2] at h1
    have h3 : ‖p w‖ ^ 2 ≤ (v0 ⬝ᵥ (A *ᵥ v0)) / l := by rw [le_div_iff₀ hl]; linarith
    nlinarith [sq_nonneg (‖p w‖ - 1)]
  -- finiteness by a finite cover
  set δ := Real.sqrt (l / (C ^ 2 + 1)) with hδ
  have hδpos : 0 < δ := Real.sqrt_pos.mpr (by positivity)
  have hfar : ∀ w w' : W, w ≠ w' → δ ≤ dist (p w) (p w') := by
    intro w w' hne
    rw [dist_eq_norm, hδ]
    calc Real.sqrt (l / (C ^ 2 + 1)) ≤ Real.sqrt (‖p w - p w'‖ ^ 2) :=
          Real.sqrt_le_sqrt (hsep w w' hne)
      _ = ‖p w - p w'‖ := Real.sqrt_sq (norm_nonneg _)
  obtain ⟨t, htfin, hcover⟩ := Metric.totallyBounded_iff.mp
    (isCompact_closedBall (0 : B → ℝ) R).totallyBounded (δ / 2) (by positivity)
  have hmem : ∀ w, ∃ y ∈ t, p w ∈ Metric.ball y (δ / 2) := by
    intro w
    have := hcover (hbound w)
    simpa only [Set.mem_iUnion, exists_prop] using this
  choose f hft hfb using hmem
  have : Finite t := htfin.to_subtype
  refine Finite.of_injective (fun w => (⟨f w, hft w⟩ : t)) ?_
  intro w w' heq
  simp only [Subtype.mk.injEq] at heq
  by_contra hne
  have h1 := hfar w w' hne
  have h2 := hfb w
  have h3 := hfb w'
  rw [Metric.mem_ball] at h2 h3
  rw [heq] at h2
  have := dist_triangle_right (p w) (p w') (f w')
  linarith

end Geometric

section StrongExchange

variable {B W : Type*} [Group W] [DecidableEq W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)

theorem zmod_two_add_add (b x : ZMod 2) : b + x + x = b := by
  revert b x; decide

omit [DecidableEq W] in
theorem simple_conj_eq_simple_iff (i : B) (t : W) :
    cs.simple i * t * cs.simple i = cs.simple i ↔ t = cs.simple i := by
  constructor
  · intro h
    calc t = cs.simple i * (cs.simple i * t * cs.simple i) * cs.simple i := by simp [mul_assoc]
      _ = cs.simple i := by rw [h]; simp
  · rintro rfl
    simp

/-- The action of a simple reflection on (reflection, sign) pairs, as in Björner–Brenti. -/
noncomputable def reflGen (i : B) : Equiv.Perm (W × ZMod 2) where
  toFun p := (cs.simple i * p.1 * cs.simple i, p.2 + if p.1 = cs.simple i then 1 else 0)
  invFun p := (cs.simple i * p.1 * cs.simple i, p.2 + if p.1 = cs.simple i then 1 else 0)
  left_inv p := by
    ext
    · simp [mul_assoc]
    · simp only [simple_conj_eq_simple_iff]
      exact zmod_two_add_add _ _
  right_inv p := by
    ext
    · simp [mul_assoc]
    · simp only [simple_conj_eq_simple_iff]
      exact zmod_two_add_add _ _

theorem reflGen_apply (i : B) (t : W) (b : ZMod 2) :
    reflGen cs i (t, b) = (cs.simple i * t * cs.simple i, b + if t = cs.simple i then 1 else 0) :=
  rfl

theorem reflGen_word (ω : List B) (t : W) (b : ZMod 2) :
    (ω.map (reflGen cs)).prod (t, b) =
      (cs.wordProd ω * t * (cs.wordProd ω)⁻¹, b + ((cs.rightInvSeq ω).count t : ZMod 2)) := by
  induction ω generalizing t b with
  | nil => simp
  | cons i ω ih =>
    rw [List.map_cons, List.prod_cons, Equiv.Perm.mul_apply, ih, reflGen_apply]
    simp only [CoxeterSystem.rightInvSeq, CoxeterSystem.wordProd_cons, List.count_cons, beq_iff_eq]
    have hiff : cs.wordProd ω * t * (cs.wordProd ω)⁻¹ = cs.simple i ↔
        (cs.wordProd ω)⁻¹ * cs.simple i * cs.wordProd ω = t := by
      constructor
      · intro h; rw [← h]; group
      · intro h; rw [← h]; group
    ext
    · simp only [mul_inv_rev, CoxeterSystem.inv_simple]; group
    · simp only [hiff]
      split_ifs <;> push_cast <;> ring

theorem reverse_alternatingWord_even (i i' : B) (m : ℕ) :
    (CoxeterSystem.alternatingWord i i' (2 * m)).reverse =
      CoxeterSystem.alternatingWord i' i (2 * m) := by
  apply List.ext_getElem (by simp)
  intro k h1 h2
  simp only [List.length_reverse, CoxeterSystem.length_alternatingWord] at h1 h2
  rw [List.getElem_reverse, CoxeterSystem.getElem_alternatingWord _ _ _ _ (by simp; omega),
    CoxeterSystem.getElem_alternatingWord _ _ _ _ h2]
  simp only [CoxeterSystem.length_alternatingWord]
  have : Even (2 * m + (2 * m - 1 - k)) ↔ ¬ Even (2 * m + k) := by
    simp only [Nat.even_iff]; omega
  by_cases h : Even (2 * m + k) <;> simp [h, this]

theorem count_rightInvSeq_braid_even (i i' : B) (t : W) :
    ((cs.rightInvSeq (CoxeterSystem.alternatingWord i i' (2 * M i i'))).count t : ZMod 2) = 0 := by
  set m := M i i' with hm
  have hrev : cs.rightInvSeq (CoxeterSystem.alternatingWord i i' (2 * m)) =
      (cs.leftInvSeq (CoxeterSystem.alternatingWord i' i (2 * m))).reverse := by
    rw [← CoxeterSystem.rightInvSeq_reverse, reverse_alternatingWord_even]
  rw [hrev, List.count_reverse]
  set L := cs.leftInvSeq (CoxeterSystem.alternatingWord i' i (2 * m)) with hL
  have hlen : L.length = 2 * m := by simp [hL]
  have hget : ∀ k (hk : k < m), L[m + k]'(by omega) = L[k]'(by omega) := by
    intro k hk
    simp only [hL]
    rw [CoxeterSystem.getElem_leftInvSeq_alternatingWord _ _ _ _ _ (by omega),
      CoxeterSystem.getElem_leftInvSeq_alternatingWord _ _ _ _ _ (by omega),
      CoxeterSystem.prod_alternatingWord_eq_mul_pow, CoxeterSystem.prod_alternatingWord_eq_mul_pow]
    have e1 : (2 * (m + k) + 1) / 2 = k + m := by omega
    have e2 : (2 * k + 1) / 2 = k := by omega
    rw [e1, e2, pow_add, hm, CoxeterSystem.simple_mul_simple_pow, mul_one]
    simp [parity_simps]
  have hsplit : L = L.take m ++ L.take m := by
    conv_lhs => rw [← List.take_append_drop m L]
    congr 1
    apply List.ext_getElem (by simp [hlen]; omega)
    intro k h1 h2
    simp only [List.getElem_drop, List.getElem_take]
    exact hget k (by simp [hlen] at h2; omega)
  rw [hsplit, List.count_append]
  push_cast
  rw [← two_mul]
  have : (2 : ZMod 2) = 0 := rfl
  rw [this, zero_mul]

theorem reflGen_isLiftable : M.IsLiftable (reflGen cs) := by
  intro i i'
  rw [← alternatingWord_map_prod]
  ext ⟨t, b⟩
  · rw [reflGen_word]
    have : cs.wordProd (CoxeterSystem.alternatingWord i i' (2 * M i i')) = 1 := by
      rw [CoxeterSystem.wordProd, alternatingWord_map_prod, CoxeterSystem.simple_mul_simple_pow]
    simp [this]
  · rw [reflGen_word, count_rightInvSeq_braid_even]
    simp

/-- The sign representation of `W` on (element, sign) pairs. -/
noncomputable def reflRep : W →* Equiv.Perm (W × ZMod 2) :=
  cs.lift ⟨reflGen cs, reflGen_isLiftable cs⟩

theorem reflRep_wordProd (ω : List B) : reflRep cs (cs.wordProd ω) = (ω.map (reflGen cs)).prod := by
  rw [CoxeterSystem.wordProd, map_list_prod, List.map_map]
  congr 1
  apply List.map_congr_left
  intro i _
  simp [reflRep]

/-- The parity of the number of times `t` occurs in the right inversion sequence of any word
for `w`. -/
noncomputable def invParity (w t : W) : ZMod 2 := (reflRep cs w (t, 0)).2

theorem invParity_wordProd (ω : List B) (t : W) :
    invParity cs (cs.wordProd ω) t = ((cs.rightInvSeq ω).count t : ZMod 2) := by
  simp [invParity, reflRep_wordProd, reflGen_word]

theorem reflRep_apply (w t : W) (b : ZMod 2) :
    reflRep cs w (t, b) = (w * t * w⁻¹, b + invParity cs w t) := by
  obtain ⟨ω, rfl⟩ := cs.wordProd_surjective w
  simp [invParity, reflRep_wordProd, reflGen_word]

theorem invParity_self {t : W} (ht : cs.IsReflection t) : invParity cs t t = 1 := by
  obtain ⟨u, i, rfl⟩ := ht
  set t := u * cs.simple i * u⁻¹ with ht
  have hx : u⁻¹ * t * u⁻¹⁻¹ = cs.simple i := by rw [ht]; group
  have hs : reflRep cs (cs.simple i) = reflGen cs i := by simp [reflRep]
  have hu : reflRep cs u⁻¹ (t, 0) = (cs.simple i, invParity cs u⁻¹ t) := by
    rw [reflRep_apply, hx, zero_add]
  have h2 : reflRep cs u (reflRep cs u⁻¹ (t, 0)) = (t, 0) := by
    rw [← Equiv.Perm.mul_apply, ← map_mul, mul_inv_cancel, map_one]; rfl
  rw [hu, reflRep_apply] at h2
  have e2 := congrArg Prod.snd h2
  simp only at e2
  have h1 : reflRep cs t (t, 0) =
      reflRep cs u (reflRep cs (cs.simple i) (reflRep cs u⁻¹ (t, 0))) := by
    rw [ht, map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply]
  have hsss : cs.simple i * cs.simple i * cs.simple i = cs.simple i := by simp
  rw [hu, hs, reflGen_apply, ite_eq_left rfl, hsss, reflRep_apply, reflRep_apply] at h1
  have e1 := congrArg Prod.snd h1
  simp only [zero_add] at e1
  rw [e1, add_comm (invParity cs u⁻¹ t) 1, add_assoc, e2, add_zero]

theorem mem_rightInvSeq_of_invParity {ω : List B} {t : W}
    (h : invParity cs (cs.wordProd ω) t = 1) : t ∈ cs.rightInvSeq ω := by
  rw [invParity_wordProd] at h
  apply List.count_pos_iff.mp
  rcases Nat.eq_zero_or_pos ((cs.rightInvSeq ω).count t) with h0 | h0
  · rw [h0] at h; simp at h
  · exact h0

theorem invParity_mul_self {w t : W} (ht : cs.IsReflection t) :
    invParity cs (w * t) t = 1 + invParity cs w t := by
  have h1 : reflRep cs t (t, 0) = (t, 1) := by
    rw [reflRep_apply, invParity_self cs ht]; simp
  have : reflRep cs (w * t) (t, 0) = reflRep cs w (t, 1) := by
    rw [map_mul, Equiv.Perm.mul_apply, h1]
  rw [reflRep_apply cs w] at this
  exact congrArg Prod.snd this

theorem invParity_of_isRightInversion {w t : W} (h : cs.IsRightInversion w t) :
    invParity cs w t = 1 := by
  by_contra hne
  have h0 : invParity cs w t = 0 := by
    revert hne; generalize invParity cs w t = x; revert x; decide
  have h1 : invParity cs (w * t) t = 1 := by rw [invParity_mul_self cs h.1, h0, add_zero]
  obtain ⟨ω, hω, hw⟩ := cs.exists_isReduced (w * t)
  rw [hw] at h1
  have hm := mem_rightInvSeq_of_invParity cs h1
  have := cs.isRightInversion_of_mem_rightInvSeq hω hm
  rw [← hw] at this
  exact (h.1.isRightInversion_mul_left_iff.mp this) h

theorem rightInversions_eq {ω : List B} (hω : cs.IsReduced ω) :
    {t : W | cs.IsRightInversion (cs.wordProd ω) t} = ↑(cs.rightInvSeq ω).toFinset := by
  ext t
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, List.mem_toFinset]
  constructor
  · intro h
    exact mem_rightInvSeq_of_invParity cs (invParity_of_isRightInversion cs h)
  · intro h
    exact cs.isRightInversion_of_mem_rightInvSeq hω h

end StrongExchange

theorem invCount_eq_sum {n : ℕ} (f : Fin n → Fin n) :
    invCount f = ∑ p : Fin n, ∑ q : Fin n, if p < q ∧ f q < f p then 1 else 0 := by
  rw [invCount, Finset.card_filter, ← Finset.univ_product_univ, Finset.sum_product]

/-- Insert card `a` at the top of the deck and shift the others. -/
def shufflePrepend {n : ℕ} (a : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) : Equiv.Perm (Fin (n + 1)) :=
  a.cycleRange.symm * Equiv.Perm.decomposeFin.symm (0, τ)

theorem shufflePrepend_zero {n : ℕ} (a : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) :
    shufflePrepend a τ 0 = a := by
  simp [shufflePrepend]

theorem shufflePrepend_succ {n : ℕ} (a : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) (i : Fin n) :
    shufflePrepend a τ i.succ = a.succAbove (τ i) := by
  simp [shufflePrepend]

theorem shufflePrepend_bijective (n : ℕ) :
    Function.Bijective (fun p : Fin (n + 1) × Equiv.Perm (Fin n) => shufflePrepend p.1 p.2) := by
  rw [Fintype.bijective_iff_injective_and_card]
  refine ⟨?_, ?_⟩
  · rintro ⟨a, τ⟩ ⟨b, ρ⟩ h
    simp only at h
    have h0 : a = b := by
      have := congrArg (fun σ : Equiv.Perm (Fin (n + 1)) => σ 0) h
      simpa [shufflePrepend_zero] using this
    subst h0
    have : τ = ρ := by
      ext i
      have := congrArg (fun σ : Equiv.Perm (Fin (n + 1)) => σ i.succ) h
      simp only [shufflePrepend_succ] at this
      exact congrArg Fin.val (a.succAbove_right_injective this)
    rw [this]
  · simp [Fintype.card_perm, Nat.factorial_succ]

theorem sum_lt_card {n : ℕ} (a : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) :
    (∑ j : Fin n, if a.succAbove (τ j) < a then 1 else 0) = (a : ℕ) := by
  have h1 : ∀ j : Fin n, (a.succAbove (τ j) < a) ↔ ((τ j : ℕ) < a) := by
    intro j
    rw [Fin.succAbove_lt_iff_castSucc_lt]
    simp [Fin.lt_def]
  simp_rw [h1]
  rw [Equiv.sum_comp τ (fun x : Fin n => if (x : ℕ) < a then 1 else 0)]
  rw [Fin.sum_univ_eq_sum_range (fun x => if x < (a : ℕ) then 1 else 0) n]
  rw [Finset.sum_boole, Nat.cast_id]
  have : (Finset.range n).filter (fun x => x < (a : ℕ)) = Finset.range a := by
    ext x; simp; have := a.isLt; omega
  rw [this, Finset.card_range]

theorem invCount_shufflePrepend {n : ℕ} (a : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) :
    invCount ⇑(shufflePrepend a τ) = (a : ℕ) + invCount ⇑τ := by
  rw [invCount_eq_sum, invCount_eq_sum, Fin.sum_univ_succ]
  simp only [Fin.sum_univ_succ (n := n), shufflePrepend_zero, shufflePrepend_succ, lt_self_iff_false,
    false_and, ite_false, zero_add, Fin.succ_pos, true_and, Fin.succ_lt_succ_iff,
    Fin.not_lt_zero, Fin.succAbove_lt_succAbove_iff]
  rw [sum_lt_card a τ]

/-- Length equals walls crossed: in any Coxeter system, the length of `w` (the fewest generators
whose product is `w`) equals the number of walls between the chamber `C` and its image `wC`.
A wall is the mirror of a reflection `t = u s_i u⁻¹`, and it separates `C` from `wC` exactly when
`t` is a left inversion of `w`, i.e. `ℓ(t w) < ℓ(w)`; so the set of such walls is finite and has
exactly `ℓ(w)` elements. -/
theorem length_eq_walls_crossed {B W : Type*} [Group W] {M : CoxeterMatrix B}
    (cs : CoxeterSystem M W) (w : W) :
    {t : W | cs.IsLeftInversion w t}.encard = cs.length w := by
  classical
  obtain ⟨ω, hω, hw⟩ := cs.exists_isReduced w⁻¹
  have hset : {t : W | cs.IsLeftInversion w t} = {t : W | cs.IsRightInversion (cs.wordProd ω) t} := by
    ext t
    simp only [Set.mem_ofPred_eq, ← hw, cs.isRightInversion_inv_iff]
  rw [hset, rightInversions_eq cs hω, Set.encard_coe_eq_coe_finsetCard,
    List.toFinset_card_of_nodup (CoxeterSystem.IsReduced.nodup_rightInvSeq cs hω), cs.length_rightInvSeq,
    ← hω, ← hw, cs.length_inv]

/-- Finite exactly when positive definite: a Coxeter group on finitely many generators is finite
exactly when its cosine matrix, with entries `-cos(π / m i j)`, is positive definite. -/
theorem finite_iff_cosine_matrix_pos_def {B W : Type*} [Fintype B] [Group W]
    {M : CoxeterMatrix B} (cs : CoxeterSystem M W) :
    Finite W ↔ (cosineMatrix M).PosDef := by
  classical
  constructor
  · intro h
    exact posDef_of_finite M cs
  · intro h
    exact finite_of_posDef M cs h

/-- The Poincaré polynomial of the shuffles of `n` cards: counting the permutations of `n` cards
by their number of inversions gives `1 · (1 + t) · (1 + t + t²) ⋯ (1 + t + ⋯ + t^(n-1))`. -/
theorem poincare_polynomial_shuffles (n : ℕ) :
    ∑ σ : Equiv.Perm (Fin n), (X : ℕ[X]) ^ invCount ⇑σ =
      ∏ k ∈ Finset.range n, ∑ j ∈ Finset.range (k + 1), (X : ℕ[X]) ^ j := by
  induction n with
  | zero =>
    simp [invCount]
  | succ n ih =>
    rw [Finset.prod_range_succ, ← ih,
      ← Function.Bijective.sum_comp (shufflePrepend_bijective n) (fun σ => (X : ℕ[X]) ^ invCount ⇑σ)]
    simp only [invCount_shufflePrepend, pow_add]
    rw [Fintype.sum_prod_type]
    simp only []
    rw [← Finset.sum_mul_sum, mul_comm]
    congr 1
    exact (Fin.sum_univ_eq_sum_range (fun j => (X : ℕ[X]) ^ j) (n + 1))

-- The shuffle 3142 (cards 1, 2, 3, 4 written 0, 1, 2, 3) has 3 inversions.
example : invCount ![2, 0, 3, 1] = 3 := by decide

-- The longest shuffle 4321 has all 6 pairs out of order.
example : invCount ![3, 2, 1, 0] = 6 := by decide

-- The 24 shuffles of four cards spread over 0 to 6 inversions as 1, 3, 5, 6, 5, 3, 1.
example : (List.range 7).map
    (fun k => (Finset.univ.filter fun σ : Equiv.Perm (Fin 4) => invCount ⇑σ = k).card) =
    [1, 3, 5, 6, 5, 3, 1] := by decide

example : Fintype.card (Equiv.Perm (Fin 4)) = 24 := by simp [Fintype.card_perm, Nat.factorial]

-- Expanding the product for S_4.
example : ((1 + X) * (1 + X + X ^ 2) * (1 + X + X ^ 2 + X ^ 3) : ℕ[X]) =
    1 + 3 * X + 5 * X ^ 2 + 6 * X ^ 3 + 5 * X ^ 4 + 3 * X ^ 5 + X ^ 6 := by ring

-- For A_3, twice the cosine matrix is the integer matrix [[2, -1, 0], [-1, 2, -1], [0, -1, 2]].
example : (2 : ℝ) • cosineMatrix (CoxeterMatrix.A 3) = !![2, -1, 0; -1, 2, -1; 0, -1, 2] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [cosineMatrix, CoxeterMatrix.A, Real.cos_pi_div_two, Real.cos_pi_div_three]

-- det 2B = 4 for A_3; -8 if the missing line is misread as m = ∞; 0 for the flat triangle (3, 3, 3).
example : (!![2, -1, 0; -1, 2, -1; 0, -1, 2] : Matrix (Fin 3) (Fin 3) ℤ).det = 4 := by
  simp [Matrix.det_fin_three]
example : (!![2, -1, -2; -1, 2, -1; -2, -1, 2] : Matrix (Fin 3) (Fin 3) ℤ).det = -8 := by
  simp [Matrix.det_fin_three]
example : (!![2, -1, -1; -1, 2, -1; -1, -1, 2] : Matrix (Fin 3) (Fin 3) ℤ).det = 0 := by
  simp [Matrix.det_fin_three]

-- Two mirrors with m = ∞: (s1 s2)^5 in the Tits representation is a shear, never the identity.
example : ((!![-1, 2; 0, 1] * !![1, 0; 2, -1] : Matrix (Fin 2) (Fin 2) ℤ)) ^ 5 =
    !![11, -10; 10, -9] := by decide

-- Three mirrors: |W| = 4 / (1/p + 1/q + 1/r - 1) gives 24, 48 and 120 for (2, 3, 3), (2, 3, 4), (2, 3, 5).
example : (4 : ℚ) / (1 / 2 + 1 / 3 + 1 / 3 - 1) = 24 := by norm_num
example : (4 : ℚ) / (1 / 2 + 1 / 3 + 1 / 4 - 1) = 48 := by norm_num
example : (4 : ℚ) / (1 / 2 + 1 / 3 + 1 / 5 - 1) = 120 := by norm_num

#print axioms alternatingWord_map_prod
#print axioms cosineMatrix_diag
#print axioms cosineMatrix_symm
#print axioms cosineMatrix_mulVec_single
#print axioms geomRefl_apply
#print axioms geomRefl_mulVec
#print axioms geomRefl_mulVec_self
#print axioms geomRefl_geomRefl
#print axioms geomRefl_single_self
#print axioms geomRefl_single_other
#print axioms geomRefl_of_perp
#print axioms chebU_succ_succ
#print axioms geomWord_alternating
#print axioms chebU_one
#print axioms chebU_cos
#print axioms chebU_cos_pi_div
#print axioms chebU_cos_nonneg
#print axioms chebU_cos_two_mul
#print axioms neg_cosineMatrix_of_ne
#print axioms geomWord_braid_single
#print axioms geomRefl_braid
#print axioms geomRefl_isLiftable
#print axioms geomRep_simple
#print axioms geomRep_wordProd
#print axioms cosineMatrix_transpose
#print axioms dotProduct_cosine_comm
#print axioms dotProduct_cosine_single
#print axioms geomRefl_invariant
#print axioms geomRep_invariant
#print axioms eq_alternatingWord_of_reduced
#print axioms geomRep_nonneg
#print axioms geomRep_nonpos
#print axioms dotProduct_self_pos_real
#print axioms posDef_of_finite
#print axioms quadratic_lower_bound
#print axioms bilinear_upper_bound
#print axioms finite_of_posDef
#print axioms zmod_two_add_add
#print axioms simple_conj_eq_simple_iff
#print axioms reflGen_apply
#print axioms reflGen_word
#print axioms reverse_alternatingWord_even
#print axioms count_rightInvSeq_braid_even
#print axioms reflGen_isLiftable
#print axioms reflRep_wordProd
#print axioms invParity_wordProd
#print axioms reflRep_apply
#print axioms invParity_self
#print axioms mem_rightInvSeq_of_invParity
#print axioms invParity_mul_self
#print axioms invParity_of_isRightInversion
#print axioms rightInversions_eq
#print axioms invCount_eq_sum
#print axioms shufflePrepend_zero
#print axioms shufflePrepend_succ
#print axioms shufflePrepend_bijective
#print axioms sum_lt_card
#print axioms invCount_shufflePrepend
#print axioms length_eq_walls_crossed
#print axioms finite_iff_cosine_matrix_pos_def
#print axioms poincare_polynomial_shuffles
