-- Affine Kac-Moody algebras: the sl(2) loop cocycle satisfies the cocycle identity, the generators of affine sl(2) obey the Kac-Moody relations of the matrix [[2, -2], [-2, 2]], and its Weyl group fixes delta and is infinite.
import Mathlib.Algebra.Lie.Loop
import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.LinearCombination

open scoped TensorProduct

noncomputable section

/-- sl(2): the 2-by-2 complex matrices of trace 0. -/
abbrev Sl2 := LieAlgebra.SpecialLinear.sl (Fin 2) ℂ

/-- The loop algebra: Laurent polynomials `∑ x_m t^m` with coefficients `x_m` in sl(2). -/
abbrev Loop := LieAlgebra.loopAlgebra ℂ ℤ Sl2

/-- The coefficients `m ↦ x_m` of a loop. -/
def loopCoeff (X : Loop) : ℤ →₀ Sl2 := LieAlgebra.LoopAlgebra.toFinsupp ℂ ℤ Sl2 X

/-- The loop term `x t^m`. -/
def mono (m : ℤ) (x : Sl2) : Loop := AddMonoidAlgebra.single m (1 : ℂ) ⊗ₜ[ℂ] x

/-- The card's cocycle `ω(X, Y) = ∑_m m tr(x_m y_{-m})`. -/
def omega (X Y : Loop) : ℂ :=
  (loopCoeff X).sum fun m x => (m : ℂ) * Matrix.trace ((x : Matrix (Fin 2) (Fin 2) ℂ) *
    (loopCoeff Y (-m) : Matrix (Fin 2) (Fin 2) ℂ))

/-- The degree operator `D = t d/dt` on loops: `x t^m ↦ m x t^m`. -/
def deg (X : Loop) : Loop :=
  (LieAlgebra.LoopAlgebra.toFinsupp ℂ ℤ Sl2).symm
    ((loopCoeff X).sum fun m x => Finsupp.single m ((m : ℂ) • x))

/-- Affine sl(2) as a vector space: a loop, a multiple of `c` and a multiple of `d`. -/
abbrev Aff := Loop × ℂ × ℂ

/-- The bracket of affine sl(2): `[x t^m, y t^n] = [x, y] t^(m+n) + ω(x t^m, y t^n) c`,
`c` central, `[d, x t^m] = m x t^m`. -/
def affBr (X Y : Aff) : Aff :=
  (⁅X.1, Y.1⁆ + X.2.2 • deg Y.1 - Y.2.2 • deg X.1, omega X.1 Y.1, 0)

/-- The matrices `E`, `F`, `H` of sl(2). -/
def sE : Sl2 := LieAlgebra.SpecialLinear.single (0 : Fin 2) 1 (by decide) (1 : ℂ)
def sF : Sl2 := LieAlgebra.SpecialLinear.single (1 : Fin 2) 0 (by decide) (1 : ℂ)
def sH : Sl2 := LieAlgebra.SpecialLinear.singleSubSingle (0 : Fin 2) 1 (1 : ℂ)

/-- The central element `c`. -/
def cElt : Aff := (0, 1, 0)

/-- The generators `e_0 = F t`, `e_1 = E`. -/
def genE : Fin 2 → Aff := ![(mono 1 sF, 0, 0), (mono 0 sE, 0, 0)]
/-- The generators `f_0 = E t⁻¹`, `f_1 = F`. -/
def genF : Fin 2 → Aff := ![(mono (-1) sE, 0, 0), (mono 0 sF, 0, 0)]
/-- The generators `h_0 = -H + c`, `h_1 = H`. -/
def genH : Fin 2 → Aff := ![(-mono 0 sH, 1, 0), (mono 0 sH, 0, 0)]

/-- The generalised Cartan matrix `[[2, -2], [-2, 2]]`. -/
def affCartan : Matrix (Fin 2) (Fin 2) ℤ := !![2, -2; -2, 2]

/-- The reflection `s_i β = β - β(h_i) α_i` for a 2-by-2 matrix `A`, a root `β = a α₀ + b α₁`
written as its coordinates `(a, b)`, where `β(h_i) = a A_i0 + b A_i1`. -/
def weylRefl (A : Matrix (Fin 2) (Fin 2) ℤ) (i : Fin 2) (β : Fin 2 → ℤ) : Fin 2 → ℤ :=
  fun j => if j = i then β j - (A i 0 * β 0 + A i 1 * β 1) else β j

/-- The Weyl group element `s_{i₁} s_{i₂} ⋯` named by a word, acting on a root. -/
def weylAct (A : Matrix (Fin 2) (Fin 2) ℤ) (w : List (Fin 2)) (β : Fin 2 → ℤ) : Fin 2 → ℤ :=
  w.foldr (weylRefl A) β

/-- The roots `α₀`, `α₁` and `δ = α₀ + α₁` in coordinates. -/
def α₀ : Fin 2 → ℤ := ![1, 0]
def α₁ : Fin 2 → ℤ := ![0, 1]
def δ : Fin 2 → ℤ := ![1, 1]

/-! ## Helper lemmas -/

/-- The trace form on sl(2). -/
def trForm : LinearMap.BilinForm ℂ Sl2 :=
  LinearMap.mk₂ ℂ (fun x y => Matrix.trace ((x : Matrix (Fin 2) (Fin 2) ℂ) * (y : Matrix (Fin 2) (Fin 2) ℂ)))
    (fun a b c => by simp [add_mul, Matrix.trace_add])
    (fun r a b => by simp [Matrix.trace_smul])
    (fun a b c => by simp [mul_add, Matrix.trace_add])
    (fun r a b => by simp [Matrix.trace_smul])

lemma trForm_apply (x y : Sl2) :
    trForm x y = Matrix.trace ((x : Matrix (Fin 2) (Fin 2) ℂ) * (y : Matrix (Fin 2) (Fin 2) ℂ)) := rfl

lemma trForm_symm : trForm.IsSymm := by
  refine ⟨fun x y => ?_⟩
  simp only [trForm_apply]
  exact Matrix.trace_mul_comm _ _

lemma trForm_inv : trForm.lieInvariant Sl2 := by
  intro x y z
  simp only [trForm_apply, LieSubalgebra.coe_bracket, Ring.lie_def]
  simp only [sub_mul, mul_sub, Matrix.trace_sub, Matrix.mul_assoc]
  rw [Matrix.trace_mul_comm (x : Matrix (Fin 2) (Fin 2) ℂ)]
  simp only [Matrix.mul_assoc]
  ring

lemma omega_eq (X Y : Loop) :
    omega X Y = LieAlgebra.LoopAlgebra.residuePairing ℂ ℤ Sl2 trForm Y X := by
  simp only [omega, loopCoeff, LieAlgebra.LoopAlgebra.residuePairing_apply_apply]
  refine Finsupp.sum_congr fun m _ => ?_
  rw [trForm_apply, zsmul_eq_mul, Matrix.trace_mul_comm]



lemma loopCoeff_mono (m : ℤ) (x : Sl2) : loopCoeff (mono m x) = Finsupp.single m x :=
  LieAlgebra.LoopAlgebra.toFinsupp_single_tmul ℂ ℤ Sl2 m x

lemma mono_neg (m : ℤ) (x : Sl2) : -mono m x = mono m (-x) := by
  simp [mono, TensorProduct.tmul_neg]

lemma smul_mono (c : ℂ) (m : ℤ) (x : Sl2) : c • mono m x = mono m (c • x) := by
  simp [mono, TensorProduct.tmul_smul]

lemma mono_zero (m : ℤ) : mono m 0 = 0 := by simp [mono]

lemma mono_inj (m : ℤ) (x y : Sl2) : mono m x = mono m y ↔ x = y := by
  constructor
  · intro h
    have := congrArg (fun p => loopCoeff p m) h
    simpa [loopCoeff_mono] using this
  · rintro rfl; rfl

lemma mono_eq_zero (m : ℤ) (x : Sl2) : mono m x = 0 ↔ x = 0 := by
  rw [← mono_zero m, mono_inj]

lemma lie_mono (m n : ℤ) (x y : Sl2) : ⁅mono m x, mono n y⁆ = mono (m + n) ⁅x, y⁆ := by
  simp only [mono, LieAlgebra.ExtendScalars.bracket_tmul, AddMonoidAlgebra.single_mul_single,
    mul_one]

lemma omega_mono (m n : ℤ) (x y : Sl2) :
    omega (mono m x) (mono n y) = if m + n = 0 then
      (m : ℂ) * Matrix.trace ((x : Matrix (Fin 2) (Fin 2) ℂ) * (y : Matrix (Fin 2) (Fin 2) ℂ))
      else 0 := by
  simp only [omega, loopCoeff_mono]
  rw [Finsupp.sum_single_index (by simp)]
  by_cases h : m + n = 0
  · simp only [h, ↓reduceIte]
    rw [show -m = n by omega, Finsupp.single_eq_same]
  · simp only [h, ↓reduceIte]
    rw [Finsupp.single_eq_of_ne (by omega)]
    simp

lemma affBr_mono (m n : ℤ) (x y : Sl2) (a b : ℂ) :
    affBr (mono m x, a, 0) (mono n y, b, 0) =
      (mono (m + n) ⁅x, y⁆, omega (mono m x) (mono n y), 0) := by
  simp [affBr, lie_mono]

lemma sl2_ext {x y : Sl2} (h : ∀ i j, (x : Matrix (Fin 2) (Fin 2) ℂ) i j =
    (y : Matrix (Fin 2) (Fin 2) ℂ) i j) : x = y := by
  apply Subtype.ext
  ext i j
  exact h i j

lemma lie_EF : ⁅sE, sF⁆ = sH := by
  apply sl2_ext; intro i j
  fin_cases i <;> fin_cases j <;>
    simp [sE, sF, sH, LieSubalgebra.coe_bracket, Ring.lie_def, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.single_apply]

lemma lie_HE : ⁅sH, sE⁆ = (2 : ℂ) • sE := by
  apply sl2_ext; intro i j
  fin_cases i <;> fin_cases j <;>
    simp [sE, sF, sH, LieSubalgebra.coe_bracket, Ring.lie_def, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.single_apply] <;> norm_num

lemma lie_HF : ⁅sH, sF⁆ = (-2 : ℂ) • sF := by
  apply sl2_ext; intro i j
  fin_cases i <;> fin_cases j <;>
    simp [sE, sF, sH, LieSubalgebra.coe_bracket, Ring.lie_def, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.single_apply] <;> norm_num

lemma lie_FE : ⁅sF, sE⁆ = -sH := by rw [← lie_skew, lie_EF]

lemma lie_EH : ⁅sE, sH⁆ = (-2 : ℂ) • sE := by
  rw [← lie_skew, lie_HE, neg_smul]

lemma lie_FH : ⁅sF, sH⁆ = (2 : ℂ) • sF := by
  rw [← lie_skew, lie_HF, neg_smul, neg_neg]

lemma tr_FE : Matrix.trace ((sF : Matrix (Fin 2) (Fin 2) ℂ) * (sE : Matrix (Fin 2) (Fin 2) ℂ))
    = 1 := by
  simp [sE, sF, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.single_apply]

lemma sF_ne_zero : sF ≠ 0 := by
  intro h
  have := congrArg (fun x : Sl2 => (x : Matrix (Fin 2) (Fin 2) ℂ) 1 0) h
  simp [sF] at this



lemma weylRefl_affCartan_δ (i : Fin 2) : weylRefl affCartan i δ = δ := by
  fin_cases i <;> decide

lemma weylRefl_affCartan_sub (i : Fin 2) (β : Fin 2 → ℤ) (c : ℤ) :
    weylRefl affCartan i (β - c • δ) = weylRefl affCartan i β - c • δ := by
  funext j
  fin_cases i <;> fin_cases j <;>
    simp [weylRefl, affCartan, δ] <;> ring

#print axioms trForm
#print axioms trForm_apply
#print axioms trForm_symm
#print axioms trForm_inv
#print axioms omega_eq
#print axioms loopCoeff_mono
#print axioms mono_neg
#print axioms smul_mono
#print axioms mono_zero
#print axioms mono_inj
#print axioms mono_eq_zero
#print axioms lie_mono
#print axioms omega_mono
#print axioms affBr_mono
#print axioms sl2_ext
#print axioms lie_EF
#print axioms lie_HE
#print axioms lie_HF
#print axioms lie_FE
#print axioms lie_EH
#print axioms lie_FH
#print axioms tr_FE
#print axioms sF_ne_zero
#print axioms weylRefl_affCartan_δ
#print axioms weylRefl_affCartan_sub

/-- The cocycle `ω(x t^m, y t^n) = m [m+n=0] tr(xy)` on sl(2)-valued Laurent polynomials is
antisymmetric and satisfies the cocycle identity
`ω([X, Y], Z) + ω([Y, Z], X) + ω([Z, X], Y) = 0`, which is what the Jacobi identity of the
bracket with `c` needs from its `c`-part. -/
theorem omega_cocycle_identity (X Y Z : Loop) :
    omega X Y = -omega Y X ∧
      omega ⁅X, Y⁆ Z + omega ⁅Y, Z⁆ X + omega ⁅Z, X⁆ Y = 0 := by
  set c := LieAlgebra.LoopAlgebra.twoCocycleOfBilinear ℂ ℤ Sl2 trForm trForm_inv trForm_symm
  set ρ := LieAlgebra.LoopAlgebra.residuePairing ℂ ℤ Sl2 trForm
  have hc : ∀ x y : Loop, (c.val x y) =
      (TrivialLieModule.equiv ℂ Loop ℂ).symm (ρ x y) := fun x y => rfl
  have skew : ∀ x y : Loop, ρ x y = -ρ y x := by
    intro x y
    have := LieModule.Cohomology.twoCochain_skew c.val x y
    rw [hc, hc, ← map_neg] at this
    have h := (TrivialLieModule.equiv ℂ Loop ℂ).symm.injective this
    rw [← h, neg_neg]
  have hcoc := (LieModule.Cohomology.mem_twoCocycle_iff_of_trivial _ _ _ c.val).mp c.property
    X Y Z
  rw [hc, hc, hc, ← LinearEquiv.map_add] at hcoc
  have h3 := (TrivialLieModule.equiv ℂ Loop ℂ).symm.injective hcoc
  have e1 : ρ Y ⁅Z, X⁆ = -ρ Y ⁅X, Z⁆ := by rw [← lie_skew Z X, map_neg]
  have e2 := skew ⁅X, Y⁆ Z
  simp only [omega_eq]
  exact ⟨skew Y X, by linear_combination h3 + e1 + e2⟩

/-- In affine sl(2), `e_0 = F t`, `f_0 = E t⁻¹`, `h_0 = -H + c`, `e_1 = E`, `f_1 = F`, `h_1 = H`
satisfy the Kac-Moody relations of `A = [[2, -2], [-2, 2]]`: the h's commute,
`[e_i, f_j] = [i = j] h_i`, `[h_i, e_j] = a_ij e_j`, `[h_i, f_j] = -a_ij f_j`, and Serre's relations
`ad(e_i)^(1 - a_ij) e_j = 0 = ad(f_i)^(1 - a_ij) f_j` for `i ≠ j`; the exponent is sharp, since
`ad(e_0)² e_1 ≠ 0`; and `h_0 + h_1 = c` is central. -/
theorem affine_sl2_kac_moody_relations :
    (∀ i j, affBr (genH i) (genH j) = 0) ∧
    (∀ i j, affBr (genE i) (genF j) = if i = j then genH i else 0) ∧
    (∀ i j, affBr (genH i) (genE j) = (affCartan i j : ℂ) • genE j) ∧
    (∀ i j, affBr (genH i) (genF j) = -(affCartan i j : ℂ) • genF j) ∧
    (∀ i j, i ≠ j →
      (affBr (genE i))^[(1 - affCartan i j).toNat] (genE j) = 0 ∧
      (affBr (genF i))^[(1 - affCartan i j).toNat] (genF j) = 0) ∧
    (affBr (genE 0))^[2] (genE 1) ≠ 0 ∧
    genH 0 + genH 1 = cElt ∧ (∀ X, affBr cElt X = 0) := by
  have hH0 : genH 0 = (mono 0 (-sH), 1, 0) := by simp [genH, mono_neg]
  have hH1 : genH 1 = (mono 0 sH, 0, 0) := rfl
  have hE0 : genE 0 = (mono 1 sF, 0, 0) := rfl
  have hE1 : genE 1 = (mono 0 sE, 0, 0) := rfl
  have hF0 : genF 0 = (mono (-1) sE, 0, 0) := rfl
  have hF1 : genF 1 = (mono 0 sF, 0, 0) := rfl
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hH0, hH1, affBr_mono, omega_mono, mono_zero]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hH0, hH1, hE0, hE1, hF0, hF1, affBr_mono, omega_mono, mono_zero, lie_EF, lie_FE, tr_FE]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hH0, hH1, hE0, hE1, affBr_mono, omega_mono, smul_mono, affCartan, lie_HE, lie_HF]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hH0, hH1, hF0, hF1, affBr_mono, omega_mono, smul_mono, affCartan, lie_HE, lie_HF]
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp at hij <;>
      simp [hE0, hE1, hF0, hF1, affBr_mono, omega_mono, affCartan, lie_EF, lie_FE, lie_EH, lie_FH,
        mono_zero]
  · simp [hE0, hE1, affBr_mono, omega_mono, lie_FE, lie_FH, mono_eq_zero, sF_ne_zero]
  · simp [genH, cElt]
  · intro X
    simp [affBr, cElt, deg, omega, loopCoeff]
    exact zero_lie X.1

/-- The Weyl group of `[[2, -2], [-2, 2]]` fixes `δ = α₀ + α₁`, and it is infinite:
`(s₀ s₁)^k α₁ = α₁ - 2k δ` for every `k`. -/
theorem weyl_group_fixes_delta (w : List (Fin 2)) (k : ℕ) :
    weylAct affCartan w δ = δ ∧
      weylAct affCartan (List.replicate k [0, 1]).flatten α₁ = α₁ - (2 * k : ℤ) • δ := by
  refine ⟨?_, ?_⟩
  · induction w with
    | nil => rfl
    | cons i w ih =>
      simp only [weylAct, List.foldr_cons] at ih ⊢
      rw [ih, weylRefl_affCartan_δ]
  · induction k with
    | zero => simp [weylAct]
    | succ k ih =>
      simp only [weylAct, List.replicate_succ, List.flatten_cons, List.foldr_append] at ih ⊢
      rw [ih]
      simp only [List.foldr_cons, List.foldr_nil, weylRefl_affCartan_sub]
      funext j
      fin_cases j <;> simp [weylRefl, affCartan, δ, α₁] <;> ring

/-- The determinant of `[[2, -2], [-2, 2]]` is 0. -/
example : affCartan.det = 0 := by
  norm_num [affCartan, Matrix.det_fin_two]

/-- `s₀(δ) = δ`. -/
example : weylRefl affCartan 0 δ = δ := by decide

/-- `(s₀ s₁)^k α₁` for `k = 0, …, 3` is `(0, 1), (-2, -1), (-4, -3), (-6, -5)`. -/
example : (List.range 4).map (fun k => weylAct affCartan (List.replicate k [0, 1]).flatten α₁) =
    [![0, 1], ![-2, -1], ![-4, -3], ![-6, -5]] := by decide

/-- The worked cocycle: `1 · tr(F E) + 2 · tr(3H · H) = 13`. -/
example : 1 * Matrix.trace (!![0, 0; 1, 0] * !![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) ℤ) +
    2 * Matrix.trace ((3 : ℤ) • !![1, 0; 0, -1] * !![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℤ) = 13 := by
  decide

/-- G₂ = `[[2, -1], [-3, 2]]`: determinant 1, and `s₀ s₁` has order 6 on the roots. -/
example : (!![2, -1; -3, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
    weylAct !![2, -1; -3, 2] (List.replicate 6 [0, 1]).flatten α₀ = α₀ ∧
    weylAct !![2, -1; -3, 2] (List.replicate 6 [0, 1]).flatten α₁ = α₁ ∧
    weylAct !![2, -1; -3, 2] (List.replicate 3 [0, 1]).flatten α₁ ≠ α₁ := by
  refine ⟨by norm_num [Matrix.det_fin_two], by decide, by decide, by decide⟩

/-- The Weyl-side q-powers `k(k-1)/2` for `k = -5, …, 6`. -/
example : ((List.range 12).map fun i : ℕ => let k : ℤ := i - 5; k * (k - 1) / 2) =
    [15, 10, 6, 3, 1, 0, 0, 1, 3, 6, 10, 15] := by decide

#print axioms omega_cocycle_identity
#print axioms affine_sl2_kac_moody_relations
#print axioms weyl_group_fixes_delta
