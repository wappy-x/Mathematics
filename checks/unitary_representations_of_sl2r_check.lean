-- Unitary representations of SL(2, R): in a unitary ladder for sl(2, R) the step up from weight n has squared length λ + n(n + 2)/4 times the old one, so it is never negative, and this test keeps two-sided even ladders exactly when λ > 0, two-sided odd ladders exactly when λ > 1/4, and every one-sided ladder from a weight k ≥ 1 with λ = (k/2)(1 - k/2).
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

open Complex

/-! The algebra members of sl(2, R) used on the card, acting on a complex inner product
space `V` (the dense space of vectors with finite weight expansion):
`H0 = [[1, 0], [0, -1]]`, `V = [[0, 1], [1, 0]]` and the rotation generator
`W = [[0, 1], [-1, 0]]`. From them the card builds the weight reader `H' = -iW`,
the step up `E₊ = (H0 + iV)/2`, the step down `E₋ = (H0 - iV)/2` and the Casimir
`Ω = -(H'² + 2E₊E₋ + 2E₋E₊)/4`. -/

section Ladder

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- The weight reader `H' = -iW`. -/
noncomputable def weightOp (W : Module.End ℂ E) : Module.End ℂ E := (-I) • W

/-- The step-up operator `E₊ = (H0 + iV)/2`. -/
noncomputable def raiseOp (H0 V : Module.End ℂ E) : Module.End ℂ E := (1 / 2 : ℂ) • (H0 + I • V)

/-- The step-down operator `E₋ = (H0 - iV)/2`. -/
noncomputable def lowerOp (H0 V : Module.End ℂ E) : Module.End ℂ E := (1 / 2 : ℂ) • (H0 - I • V)

/-- The card's Casimir `Ω = -(H'² + 2E₊E₋ + 2E₋E₊)/4`, minus a quarter of the sl(2) card's `C`. -/
noncomputable def casimirOp (H0 V W : Module.End ℂ E) : Module.End ℂ E :=
  (-(1 / 4) : ℂ) • (weightOp W * weightOp W + (2 : ℂ) • (raiseOp H0 V * lowerOp H0 V)
    + (2 : ℂ) • (lowerOp H0 V * raiseOp H0 V))

end Ladder

/-- The squared length `r_n = λ + n(n + 2)/4` of the step from weight `n` to weight `n + 2`
on a ladder whose Casimir number is `λ`. -/
noncomputable def ladderStep (lam : ℝ) (n : ℤ) : ℝ := lam + (n : ℝ) * ((n : ℝ) + 2) / 4

/-- **The ladder rule.** Let `H0`, `V`, `W` act on a complex inner product space and obey the
brackets of sl(2, R): `[H0, V] = 2W`, `[W, H0] = -2V`, `[W, V] = 2H0`. Suppose the action is
unitary, so each of the three real algebra members acts skew-adjointly; irreducible, so the
Casimir `Ω` is one real number `λ`; and let `v` be a weight vector of whole-number weight `n`
(`H' v = n v`). Then stepping up multiplies squared length by `r_n = λ + n(n + 2)/4`:
`‖E₊ v‖² = r_n ‖v‖²`. In particular a nonzero weight vector forces `r_n ≥ 0`: every rung a
unitary ladder takes has nonnegative squared length. -/
theorem unitary_ladder_step_sq_norm {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (H0 V W : Module.End ℂ E)
    (hH0V : H0 * V - V * H0 = (2 : ℂ) • W)
    (hWH0 : W * H0 - H0 * W = (-2 : ℂ) • V)
    (hWV : W * V - V * W = (2 : ℂ) • H0)
    (hH0 : ∀ u w : E, inner ℂ (H0 u) w = -inner ℂ u (H0 w))
    (hV : ∀ u w : E, inner ℂ (V u) w = -inner ℂ u (V w))
    (hW : ∀ u w : E, inner ℂ (W u) w = -inner ℂ u (W w))
    (lam : ℝ) (hΩ : ∀ u : E, casimirOp H0 V W u = (lam : ℂ) • u)
    (n : ℤ) (v : E) (hv : weightOp W v = (n : ℂ) • v) :
    ‖raiseOp H0 V v‖ ^ 2 = ladderStep lam n * ‖v‖ ^ 2 ∧
      (v ≠ 0 → 0 ≤ ladderStep lam n) := by
  have hw : W v = (I * (n : ℂ)) • v := by
    have h := congrArg (fun x => I • x) hv
    simp only [weightOp, LinearMap.smul_apply, smul_smul] at h
    rw [show I * -I = 1 by rw [mul_neg, I_mul_I, neg_neg], one_smul] at h
    exact h
  have hww : W (W v) = (-(n : ℂ) ^ 2) • v := by
    rw [hw, map_smul, hw, smul_smul]
    congr 1
    linear_combination ((n : ℂ) ^ 2) * I_sq
  have h1 : inner ℂ v (H0 (V v)) - inner ℂ v (V (H0 v)) = 2 * inner ℂ v (W v) := by
    have h := congrArg (fun x => inner ℂ v x) (LinearMap.congr_fun hH0V v)
    simpa [inner_sub_right, inner_smul_right] using h
  have h2 : inner ℂ v (W v) = I * (n : ℂ) * inner ℂ v v := by
    rw [hw, inner_smul_right]
  have h3 : inner ℂ v (W (W v)) = (-(n : ℂ) ^ 2) * inner ℂ v v := by
    rw [hww, inner_smul_right]
  have hc := congrArg (fun x => inner ℂ v x) (hΩ v)
  simp only [casimirOp, weightOp, raiseOp, lowerOp, LinearMap.smul_apply, LinearMap.add_apply,
    LinearMap.sub_apply, Module.End.mul_apply, map_add, map_sub, map_smul, inner_add_right,
    inner_sub_right, inner_smul_right] at hc
  have key : ‖raiseOp H0 V v‖ ^ 2 = ladderStep lam n * ‖v‖ ^ 2 := by
    apply Complex.ofReal_injective
    simp only [ladderStep]
    push_cast
    have e1 : inner ℂ (raiseOp H0 V v) (raiseOp H0 V v) = ((‖raiseOp H0 V v‖ : ℂ)) ^ 2 :=
      inner_self_eq_norm_sq_to_K _
    have e2 : inner ℂ v v = ((‖v‖ : ℂ)) ^ 2 := inner_self_eq_norm_sq_to_K _
    rw [← e1, ← e2]
    simp only [raiseOp, LinearMap.smul_apply, LinearMap.add_apply,
      inner_add_left, inner_add_right, inner_smul_left, inner_smul_right, hH0, hV, conj_I,
      map_div₀, map_one, map_ofNat]
    linear_combination hc - (I / 4) * h1 - (I / 2) * h2 + (I ^ 2 / 4) * h3
      - ((n : ℂ) ^ 2 * inner ℂ v v / 4 + (n : ℂ) * inner ℂ v v / 2) * I_sq
  refine ⟨key, fun hv0 => ?_⟩
  by_contra hneg
  push Not at hneg
  have hpos : 0 < ‖v‖ ^ 2 := pow_pos (norm_pos_iff.2 hv0) 2
  nlinarith [sq_nonneg ‖raiseOp H0 V v‖, mul_neg_of_neg_of_pos hneg hpos]

/-- **Two-sided ladders.** A ladder running forever both ways through the even weights has
every step positive exactly when `λ > 0` (the principal series `λ ≥ 1/4` and the complementary
series `0 < λ < 1/4`); through the odd weights, exactly when `λ > 1/4` (the odd principal
series, with nothing complementary). -/
theorem two_sided_ladder_positive_iff (lam : ℝ) :
    ((∀ n : ℤ, Even n → 0 < ladderStep lam n) ↔ 0 < lam) ∧
      ((∀ n : ℤ, Odd n → 0 < ladderStep lam n) ↔ 1 / 4 < lam) := by
  constructor
  · constructor
    · intro h
      have := h 0 (by decide)
      simpa [ladderStep] using this
    · intro hl n hn
      obtain ⟨m, rfl⟩ := hn
      have hm : 0 ≤ m * (m + 1) := by
        rcases le_or_gt 0 m with h | h
        · positivity
        · nlinarith
      have hm' : (0 : ℝ) ≤ (m : ℝ) * ((m : ℝ) + 1) := by exact_mod_cast hm
      simp only [ladderStep]
      push_cast
      nlinarith
  · constructor
    · intro h
      have := h (-1) (by decide)
      simp only [ladderStep] at this
      push_cast at this
      linarith
    · intro hl n hn
      obtain ⟨m, rfl⟩ := hn
      simp only [ladderStep]
      push_cast
      nlinarith [sq_nonneg ((m : ℝ) + 1)]

/-- **One-sided ladders: the discrete series.** For a lowest weight `k ≥ 1` and Casimir number
`λ = (k/2)(1 - k/2)`, the step down from weight `k` has length zero (`r_{k-2} = 0`, so the
ladder stops there), and every step up from a weight `n ≥ k` is positive: the ladder
`D_k^+` with weights `k, k + 2, k + 4, …` passes the positivity test. -/
theorem discrete_series_ladder_positive (k : ℤ) (hk : 1 ≤ k) :
    ladderStep ((k : ℝ) / 2 * (1 - (k : ℝ) / 2)) (k - 2) = 0 ∧
      ∀ n : ℤ, k ≤ n → 0 < ladderStep ((k : ℝ) / 2 * (1 - (k : ℝ) / 2)) n := by
  constructor
  · simp only [ladderStep]
    push_cast
    ring
  · intro n hn
    have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have hn' : (k : ℝ) ≤ n := by exact_mod_cast hn
    simp only [ladderStep]
    nlinarith [mul_pos (show (0 : ℝ) < n + k by linarith) (show (0 : ℝ) < n - k + 2 by linarith)]

/-! Worked numbers from the card. -/

-- The house matrix g = [[2, 1], [1, 1]] has determinant 1 and trace 3.
example : Matrix.det !![(2 : ℤ), 1; 1, 1] = 1 := by
  norm_num [Matrix.det_fin_two_of]
example : Matrix.trace !![(2 : ℤ), 1; 1, 1] = 3 := by
  norm_num [Matrix.trace_fin_two_of]

-- The brackets of H0, V and W as 2 by 2 matrices.
example : !![(1 : ℤ), 0; 0, -1] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![1, 0; 0, -1]
    = 2 • !![(0 : ℤ), 1; -1, 0] := by
  decide
example : !![(0 : ℤ), 1; -1, 0] * !![1, 0; 0, -1] - !![1, 0; 0, -1] * !![0, 1; -1, 0]
    = (-2 : ℤ) • !![(0 : ℤ), 1; 1, 0] := by
  decide
example : !![(0 : ℤ), 1; -1, 0] * !![0, 1; 1, 0] - !![0, 1; 1, 0] * !![0, 1; -1, 0]
    = 2 • !![(1 : ℤ), 0; 0, -1] := by
  decide

-- E₄ ladder: λ = 2 × (1 - 2) = -2, and its steps from weights 4, 6, 8 are 4, 10, 18.
example : ((4 : ℝ) / 2) * (1 - (4 : ℝ) / 2) = -2 := by norm_num
example : ladderStep (-2) 4 = 4 := by norm_num [ladderStep]
example : ladderStep (-2) 6 = 10 := by norm_num [ladderStep]
example : ladderStep (-2) 8 = 18 := by norm_num [ladderStep]

-- The picture: the even two-sided ladder with λ = -2 has steps 4, 0, -2, -2, 0 from
-- weights -6, -4, -2, 0, 2, so it breaks at -4 → -2 and at 2 → 4.
example : ladderStep (-2) (-6) = 4 := by norm_num [ladderStep]
example : ladderStep (-2) (-4) = 0 := by norm_num [ladderStep]
example : ladderStep (-2) (-2) = -2 := by norm_num [ladderStep]
example : ladderStep (-2) 0 = -2 := by norm_num [ladderStep]
example : ladderStep (-2) 2 = 0 := by norm_num [ladderStep]

-- The failure: λ = -1 gives step -1 from weight 0, and squared lengths -5 at weight 6
-- and -1/5 at weight -6 when ‖v_0‖² = 1.
example : ladderStep (-1) 0 = -1 := by norm_num [ladderStep]
example : ladderStep (-1) 0 * ladderStep (-1) 2 * ladderStep (-1) 4 = -5 := by
  norm_num [ladderStep]
example : 1 / (ladderStep (-1) (-2) * ladderStep (-1) (-4) * ladderStep (-1) (-6)) = -1 / 5 := by
  norm_num [ladderStep]

-- The 2-dimensional representation: λ = -3/4, with r_{-1} = -1 and r_1 = 0.
example : ladderStep (-3 / 4) (-1) = -1 := by norm_num [ladderStep]
example : ladderStep (-3 / 4) 1 = 0 := by norm_num [ladderStep]

-- Complementary series on odd weights fails: λ = 975/4096 gives r_{-1} = -49/4096.
example : ladderStep (975 / 4096) (-1) = -49 / 4096 := by norm_num [ladderStep]

#print axioms unitary_ladder_step_sq_norm
#print axioms two_sided_ladder_positive_iff
#print axioms discrete_series_ladder_positive
