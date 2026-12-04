-- The Heisenberg group and Stone-von Neumann: a unitary pair X', Z' with Z'X' = ωX'Z' and X'^3 = Z'^3 = I, for a primitive cube root of unity ω, is copies of the irreducible clock and shift after a unitary change of axes, and exactly one copy when the pair is irreducible.
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Data.Matrix.Block
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases

open Matrix

namespace HeisenbergStoneVonNeumann

/-- The shift on three levels: `X e_j = e_(j+1)`, with level 2 going back to level 0. -/
def shift : Matrix (Fin 3) (Fin 3) ℂ := Matrix.of fun i j => if i = j + 1 then 1 else 0

/-- The clock on three levels: `Z e_j = ω^j e_j`. -/
def clock (ω : ℂ) : Matrix (Fin 3) (Fin 3) ℂ := Matrix.diagonal fun j => ω ^ (j : ℕ)

/-- The fixed space of `Z'` inside Euclidean space. -/
noncomputable def fixSpace {ι : Type*} [Fintype ι] (Z' : Matrix ι ι ℂ) :
    Submodule ℂ (EuclideanSpace ℂ ι) where
  carrier := {v | Z' *ᵥ (WithLp.ofLp v) = WithLp.ofLp v}
  add_mem' := by
    intro a b ha hb
    simp only [Set.mem_ofPred_eq, WithLp.ofLp_add, mulVec_add] at *
    rw [ha, hb]
  zero_mem' := by simp
  smul_mem' := by
    intro c a ha
    simp only [Set.mem_ofPred_eq, WithLp.ofLp_smul, mulVec_smul] at *
    rw [ha]

lemma exists_orthonormal_frame {ι : Type*} [Fintype ι] (E : Submodule ℂ (EuclideanSpace ℂ ι)) :
    ∃ (m : ℕ) (v : Fin m → EuclideanSpace ℂ ι), Orthonormal ℂ v ∧ (∀ k, v k ∈ E) ∧
      ∀ x ∈ E, ∑ k, inner ℂ (v k) x • v k = x := by
  let b := stdOrthonormalBasis ℂ E
  refine ⟨_, fun k => (b k : EuclideanSpace ℂ ι), ?_, fun k => (b k).2, ?_⟩
  · exact b.orthonormal.comp_linearIsometry E.subtypeₗᵢ
  · intro x hx
    have := congrArg Subtype.val (b.sum_repr ⟨x, hx⟩)
    simpa [Submodule.coe_sum, b.repr_apply_apply, Submodule.coe_inner] using this

lemma exists_fixed_frame {ι : Type*} [Fintype ι] [DecidableEq ι]
    (Z' : Matrix ι ι ℂ) (hZh : Z'ᴴ = Z' ^ 2) (hZ3 : Z' ^ 3 = 1) :
    ∃ (m : ℕ) (V : Matrix ι (Fin m) ℂ), Vᴴ * V = 1 ∧ Z' * V = V ∧
      V * Vᴴ = (3 : ℂ)⁻¹ • (1 + Z' + Z' ^ 2) := by
  set P : Matrix ι ι ℂ := (3 : ℂ)⁻¹ • (1 + Z' + Z' ^ 2) with hP
  have hZ3' : Z' * Z' ^ 2 = 1 := by rw [← pow_succ']; exact hZ3
  have hZ4 : Z' ^ (2 * 2) = Z' := by
    rw [show 2 * 2 = 3 + 1 from rfl, pow_succ, hZ3, one_mul]
  have hPh : Pᴴ = P := by
    rw [hP, conjTranspose_smul, conjTranspose_add, conjTranspose_add, conjTranspose_one,
      conjTranspose_pow, hZh, ← pow_mul, hZ4]
    simp only [star_inv₀, star_ofNat]
    abel_nf
  have hZP : Z' * P = P := by
    rw [hP, mul_smul_comm]
    congr 1
    rw [mul_add, mul_add, mul_one, hZ3', ← sq]
    abel
  have hPfix : ∀ w : ι → ℂ, Z' *ᵥ w = w → P *ᵥ w = w := by
    intro w hw
    have hw2 : Z' ^ 2 *ᵥ w = w := by rw [sq, ← mulVec_mulVec, hw, hw]
    rw [hP, smul_mulVec, add_mulVec, add_mulVec, one_mulVec, hw, hw2]
    ext i
    simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    ring
  obtain ⟨m, v, hon, hvE, hsum⟩ := exists_orthonormal_frame (fixSpace Z')
  refine ⟨m, Matrix.of fun i k => WithLp.ofLp (v k) i, ?_, ?_, ?_⟩
  · ext k k'
    have := (orthonormal_iff_ite.1 hon) k k'
    rw [EuclideanSpace.inner_eq_star_dotProduct] at this
    rw [Matrix.mul_apply, Matrix.one_apply, ← this, dotProduct]
    simp only [conjTranspose_apply, of_apply, Pi.star_apply]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  · ext i k
    have := congrFun (hvE k) i
    simpa [Matrix.mul_apply, mulVec, dotProduct] using this
  · ext i i'
    set e : ι → ℂ := Pi.single i' 1
    have hx : WithLp.toLp 2 (P *ᵥ e) ∈ fixSpace Z' := by
      show Z' *ᵥ (P *ᵥ e) = P *ᵥ e
      rw [mulVec_mulVec, hZP]
    have h := congrArg (fun y : EuclideanSpace ℂ ι => WithLp.ofLp y i) (hsum _ hx)
    simp only [WithLp.ofLp_sum, WithLp.ofLp_smul, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, EuclideanSpace.inner_eq_star_dotProduct] at h
    have hin : ∀ k, (P *ᵥ e) ⬝ᵥ star (WithLp.ofLp (v k)) = star (WithLp.ofLp (v k) i') := by
      intro k
      rw [dotProduct_comm, dotProduct_mulVec, ← hPh, ← star_mulVec, hPfix _ (hvE k)]
      simp [e]
    simp only [hin] at h
    have hc : (P *ᵥ e) i = P i i' := by simp [e]
    rw [Matrix.mul_apply, ← hc, ← h]
    simp only [conjTranspose_apply, of_apply]
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _

lemma conjTranspose_eq_sq_of_unitary {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (hA : A ∈ unitaryGroup ι ℂ) (hA3 : A ^ 3 = 1) : Aᴴ = A ^ 2 := by
  have hAu : Aᴴ * A = 1 := by
    rw [← star_eq_conjTranspose]; exact (mem_unitaryGroup_iff').1 hA
  calc Aᴴ = Aᴴ * A ^ 3 := by rw [hA3, mul_one]
    _ = (Aᴴ * A) * A ^ 2 := by rw [pow_succ', ← mul_assoc]
    _ = A ^ 2 := by rw [hAu, one_mul]

#print axioms exists_orthonormal_frame
#print axioms exists_fixed_frame
#print axioms conjTranspose_eq_sq_of_unitary

/-- **Stone-von Neumann over the integers mod 3.** Let `ω` be a primitive cube root of unity
(the centre acts by a nontrivial phase). Any pair of unitary matrices `X'`, `Z'` with
`Z'X' = ω X'Z'` and `X'^3 = Z'^3 = I` is the clock and shift seen in another basis, `m` copies
side by side: there is a unitary change of axes `U` (with `UᴴU = I` and `UUᴴ = I`) from `m`
copies of the three levels onto the space, carrying the shift to `X'` and the clock to `Z'`. -/
theorem unitary_clock_shift_pair_is_copies_of_clock_and_shift
    {ι : Type*} [Fintype ι] [DecidableEq ι] {ω : ℂ} (hω : IsPrimitiveRoot ω 3)
    (X' Z' : Matrix ι ι ℂ) (hX : X' ∈ unitaryGroup ι ℂ) (hZ : Z' ∈ unitaryGroup ι ℂ)
    (hrel : Z' * X' = ω • (X' * Z')) (hX3 : X' ^ 3 = 1) (hZ3 : Z' ^ 3 = 1) :
    ∃ (m : ℕ) (U : Matrix ι (Fin 3 × Fin m) ℂ),
      Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧
      U * blockDiagonal (fun _ : Fin m => shift) = X' * U ∧
      U * blockDiagonal (fun _ : Fin m => clock ω) = Z' * U := by
  have h3 : ω ^ 3 = 1 := hω.pow_eq_one
  have hsum : 1 + ω + ω ^ 2 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num : 1 < 3)
    simpa [Finset.sum_range_succ, add_assoc] using this
  have hXh := conjTranspose_eq_sq_of_unitary X' hX hX3
  have hZh := conjTranspose_eq_sq_of_unitary Z' hZ hZ3
  -- commuting powers
  have hcommZ : ∀ l : ℕ, Z' * X' ^ l = ω ^ l • (X' ^ l * Z') := by
    intro l
    induction l with
    | zero => simp
    | succ l ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, hrel, mul_smul_comm, smul_smul,
        ← mul_assoc, pow_succ]
  have hcomm : ∀ k l : ℕ, Z' ^ k * X' ^ l = ω ^ (k * l) • (X' ^ l * Z' ^ k) := by
    intro k l
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, hcommZ, smul_mul_assoc, smul_smul,
        mul_assoc, ← pow_succ', ← pow_add]
      congr 2
      ring
  have hconj : ∀ a k b : ℕ, a + b = 3 → X' ^ a * Z' ^ k * X' ^ b = ω ^ (k * b) • Z' ^ k := by
    intro a k b hab
    rw [mul_assoc, hcomm, mul_smul_comm, ← mul_assoc, ← pow_add, hab, hX3, one_mul]
  obtain ⟨m, V, hVV, hZV, hVVh⟩ := exists_fixed_frame Z' hZh hZ3
  -- the off-diagonal blocks vanish
  have hAl : ∀ l : ℕ, Vᴴ * X' ^ l * V = ω ^ (2 * l) • (Vᴴ * X' ^ l * V) := by
    intro l
    calc Vᴴ * X' ^ l * V = (Z' * V)ᴴ * X' ^ l * (Z' * V) := by rw [hZV]
      _ = Vᴴ * (Z'ᴴ * X' ^ l * Z') * V := by rw [conjTranspose_mul]; simp only [Matrix.mul_assoc]
      _ = Vᴴ * (ω ^ (2 * l) • X' ^ l) * V := by
        have hZXZ : Z'ᴴ * X' ^ l * Z' = ω ^ (2 * l) • X' ^ l := by
          rw [hZh, hcomm 2 l, smul_mul_assoc, mul_assoc, ← pow_succ, hZ3, mul_one]
        rw [hZXZ]
      _ = ω ^ (2 * l) • (Vᴴ * X' ^ l * V) := by rw [Matrix.mul_smul, Matrix.smul_mul]
  have hA0 : ∀ l : ℕ, ω ^ (2 * l) ≠ 1 → Vᴴ * X' ^ l * V = 0 := by
    intro l hl
    have h := hAl l
    have : (1 - ω ^ (2 * l)) • (Vᴴ * X' ^ l * V) = 0 := by
      rw [sub_smul, one_smul, ← h, sub_self]
    exact (smul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (Ne.symm hl))
  have hred : ∀ n : ℕ, Vᴴ * X' ^ n * V = if n % 3 = 0 then 1 else 0 := by
    intro n
    rw [pow_eq_pow_mod n hX3]
    have hlt : n % 3 < 3 := Nat.mod_lt _ (by norm_num)
    generalize n % 3 = r at hlt ⊢
    interval_cases r
    · simpa using hVV
    · simpa using hA0 1 (hω.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num))
    · have h4 : ω ^ (2 * 2) ≠ 1 := by
        rw [show 2 * 2 = 3 + 1 from rfl, pow_succ, h3, one_mul]
        exact hω.ne_one (by norm_num)
      simpa using hA0 2 h4
  have key : ∀ j j' : Fin 3, (X' ^ (j : ℕ) * V)ᴴ * (X' ^ (j' : ℕ) * V) = if j = j' then 1 else 0 := by
    intro j j'
    have : (X' ^ (j : ℕ) * V)ᴴ * (X' ^ (j' : ℕ) * V) = Vᴴ * X' ^ (2 * (j : ℕ) + j') * V := by
      rw [conjTranspose_mul, conjTranspose_pow, hXh, ← pow_mul, pow_add]
      simp only [Matrix.mul_assoc]
    rw [this, hred]
    fin_cases j <;> fin_cases j' <;> simp
  let U : Matrix ι (Fin 3 × Fin m) ℂ := Matrix.of fun i jk => (X' ^ (jk.1 : ℕ) * V) i jk.2
  have hUc : ∀ (A : Matrix ι ι ℂ) i j k, (A * U) i (j, k) = (A * (X' ^ (j : ℕ) * V)) i k := by
    intro A i j k
    rfl
  have hUb : ∀ (M : Matrix (Fin 3) (Fin 3) ℂ) i j k,
      (U * blockDiagonal (fun _ : Fin m => M)) i (j, k) = ∑ j' : Fin 3, (X' ^ (j' : ℕ) * V) i k * M j' j := by
    intro M i j k
    simp [U, Matrix.mul_apply, blockDiagonal_apply, Fintype.sum_prod_type]
  refine ⟨m, U, ?_, ?_, ?_, ?_⟩
  · ext ⟨j, k⟩ ⟨j', k'⟩
    have e1 : (Uᴴ * U) (j, k) (j', k') = ((X' ^ (j : ℕ) * V)ᴴ * (X' ^ (j' : ℕ) * V)) k k' := by
      rfl
    rw [e1, key]
    by_cases hj : j = j'
    · subst hj; simp [Matrix.one_apply]
    · simp [hj]
  · have e2 : U * Uᴴ = ∑ j : Fin 3, (X' ^ (j : ℕ) * V) * (X' ^ (j : ℕ) * V)ᴴ := by
      ext i i'
      rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.sum_apply]
      rfl
    have hterm : ∀ a b : ℕ, a + b = 3 → (X' ^ a)ᴴ = X' ^ b →
        (X' ^ a * V) * (X' ^ a * V)ᴴ =
          (3 : ℂ)⁻¹ • (ω ^ (0 * b) • Z' ^ 0 + ω ^ (1 * b) • Z' ^ 1 + ω ^ (2 * b) • Z' ^ 2) := by
      intro a b hab hab'
      rw [conjTranspose_mul, hab', Matrix.mul_assoc, ← Matrix.mul_assoc V, hVVh, ← Matrix.mul_assoc,
        mul_smul_comm, smul_mul_assoc,
        show (1 : Matrix ι ι ℂ) + Z' + Z' ^ 2 = Z' ^ 0 + Z' ^ 1 + Z' ^ 2 by simp,
        mul_add, mul_add, add_mul, add_mul, hconj a 0 b hab, hconj a 1 b hab, hconj a 2 b hab]
    rw [e2, Fin.sum_univ_three]
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two]
    rw [hterm 0 3 rfl (by simp [hX3]), hterm 1 2 rfl (by rw [pow_one, hXh]),
      hterm 2 1 rfl (by rw [conjTranspose_pow, hXh, ← pow_mul, show 2 * 2 = 3 + 1 from rfl,
        pow_succ, hX3, one_mul, pow_one])]
    simp only [pow_zero, pow_one, zero_mul, one_mul, mul_one, one_smul]
    linear_combination (norm := module) hsum • ((3 : ℂ)⁻¹ • Z' + (3 : ℂ)⁻¹ • Z' ^ 2) +
      h3 • ((3 : ℂ)⁻¹ • Z' + ((3 : ℂ)⁻¹ * (ω ^ 3 + 1 + ω)) • Z' ^ 2)
  · ext i ⟨j, k⟩
    rw [hUb, hUc, ← Matrix.mul_assoc, ← pow_succ']
    fin_cases j <;> simp [shift, hX3]
  · ext i ⟨j, k⟩
    rw [hUb, hUc, ← Matrix.mul_assoc, hcommZ, Matrix.smul_mul, Matrix.mul_assoc, hZV]
    fin_cases j <;> simp [clock, diagonal, mul_comm]

/-- **The clock and shift are irreducible.** For a primitive cube root of unity `ω`, the only
subspaces of `ℂ³` kept by both the shift and the clock are `0` and the whole space. -/
theorem clock_and_shift_are_irreducible {ω : ℂ} (hω : IsPrimitiveRoot ω 3)
    (W : Submodule ℂ (Fin 3 → ℂ))
    (hXW : ∀ v ∈ W, shift *ᵥ v ∈ W) (hZW : ∀ v ∈ W, clock ω *ᵥ v ∈ W) :
    W = ⊥ ∨ W = ⊤ := by
  have h3 : ω ^ 3 = 1 := hω.pow_eq_one
  have hsum : 1 + ω + ω ^ 2 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num : 1 < 3)
    simpa [Finset.sum_range_succ, add_assoc] using this
  by_cases hW : W = ⊥
  · exact Or.inl hW
  right
  obtain ⟨v, hvW, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hW
  have hc1 := hZW v hvW
  have hc2 := hZW _ hc1
  have hcomb : ∀ a b : ℂ, v + a • (clock ω *ᵥ v) + b • (clock ω *ᵥ (clock ω *ᵥ v)) ∈ W :=
    fun a b => W.add_mem (W.add_mem hvW (W.smul_mem a hc1)) (W.smul_mem b hc2)
  have hsingle : ∀ j : Fin 3, Pi.single j (v j) ∈ W := by
    intro j
    fin_cases j
    · have h := W.smul_mem (3 : ℂ)⁻¹ (hcomb 1 1)
      convert h using 1
      funext i
      fin_cases i <;> simp [clock, mulVec_diagonal]
      · ring
      · linear_combination v 1 * hsum
      · linear_combination v 2 * hsum + (ω * v 2) * h3
    · have h := W.smul_mem (3 : ℂ)⁻¹ (hcomb (ω ^ 2) ω)
      convert h using 1
      funext i
      fin_cases i <;> simp [clock, mulVec_diagonal]
      · linear_combination v 0 * hsum
      · linear_combination (-2 / 3 * v 1) * h3
      · linear_combination v 2 * hsum + (v 2 * (ω + ω ^ 2)) * h3
    · have h := W.smul_mem (3 : ℂ)⁻¹ (hcomb ω (ω ^ 2))
      convert h using 1
      funext i
      fin_cases i <;> simp [clock, mulVec_diagonal]
      · linear_combination v 0 * hsum
      · linear_combination v 1 * hsum + (ω * v 1) * h3
      · linear_combination (-(1 / 3) * v 2 * (ω ^ 3 + 2)) * h3
  have hstep : ∀ j : Fin 3, Pi.single j (1 : ℂ) ∈ W → Pi.single (j + 1) (1 : ℂ) ∈ W := by
    intro j hj
    have h := hXW _ hj
    convert h using 1
    ext i
    simp [shift, Pi.single_apply]
  obtain ⟨j, hj⟩ : ∃ j, v j ≠ 0 := by
    by_contra h
    exact hv0 (funext fun j => not_not.1 fun hj => h ⟨j, hj⟩)
  have hj1 : Pi.single j (1 : ℂ) ∈ W := by
    have h := W.smul_mem (v j)⁻¹ (hsingle j)
    convert h using 1
    rw [← Pi.single_smul, smul_eq_mul, inv_mul_cancel₀ hj]
  have hall : ∀ i : Fin 3, Pi.single i (1 : ℂ) ∈ W := by
    intro i
    fin_cases j <;> fin_cases i <;>
      first
      | exact hj1
      | simpa using hstep _ hj1
      | simpa using hstep _ (hstep _ hj1)
  rw [eq_top_iff]
  intro x _
  rw [← Finset.univ_sum_single x]
  refine W.sum_mem fun i _ => ?_
  have h := W.smul_mem (x i) (hall i)
  convert h using 1
  rw [← Pi.single_smul, smul_eq_mul, mul_one]

/-- **Exactly one irreducible for each nontrivial phase.** If a unitary pair `X'`, `Z'` with
`Z'X' = ω X'Z'` and `X'^3 = Z'^3 = I` is irreducible (no subspace other than `0` and the whole
space is kept by both), then it is the clock and shift themselves after one unitary change of
axes `U`: one copy, so the space has exactly three dimensions. -/
theorem irreducible_unitary_pair_is_clock_and_shift
    {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] {ω : ℂ} (hω : IsPrimitiveRoot ω 3)
    (X' Z' : Matrix ι ι ℂ) (hX : X' ∈ unitaryGroup ι ℂ) (hZ : Z' ∈ unitaryGroup ι ℂ)
    (hrel : Z' * X' = ω • (X' * Z')) (hX3 : X' ^ 3 = 1) (hZ3 : Z' ^ 3 = 1)
    (hirr : ∀ W : Submodule ℂ (ι → ℂ), (∀ v ∈ W, X' *ᵥ v ∈ W) → (∀ v ∈ W, Z' *ᵥ v ∈ W) →
      W = ⊥ ∨ W = ⊤) :
    ∃ U : Matrix ι (Fin 3) ℂ,
      Uᴴ * U = 1 ∧ U * Uᴴ = 1 ∧ U * shift = X' * U ∧ U * clock ω = Z' * U := by
  obtain ⟨m, U, hUU, hUU', hUX, hUZ⟩ :=
    unitary_clock_shift_pair_is_copies_of_clock_and_shift hω X' Z' hX hZ hrel hX3 hZ3
  -- `m ≠ 0`
  have hm0 : m ≠ 0 := by
    rintro rfl
    obtain ⟨i⟩ := ‹Nonempty ι›
    have := congrFun (congrFun hUU' i) i
    simp [Matrix.mul_apply] at this
  -- `m ≤ 1`, by irreducibility
  have hm1 : m ≤ 1 := by
    by_contra hm
    push Not at hm
    let k0 : Fin m := ⟨0, by omega⟩
    let k1 : Fin m := ⟨1, hm⟩
    let S : Submodule ℂ (Fin 3 × Fin m → ℂ) :=
      { carrier := {y | ∀ jk : Fin 3 × Fin m, jk.2 ≠ k0 → y jk = 0}
        add_mem' := fun ha hb jk h => by simp [ha jk h, hb jk h]
        zero_mem' := fun jk _ => rfl
        smul_mem' := fun c y hy jk h => by simp [hy jk h] }
    have hB : ∀ (M : Matrix (Fin 3) (Fin 3) ℂ), ∀ y ∈ S, blockDiagonal (fun _ : Fin m => M) *ᵥ y ∈ S := by
      intro M y hy jk h
      simp only [mulVec, dotProduct, Fintype.sum_prod_type, blockDiagonal_apply]
      refine Finset.sum_eq_zero fun j' _ => Finset.sum_eq_zero fun k' _ => ?_
      by_cases hk : jk.2 = k'
      · subst hk; simp [hy (j', jk.2) h]
      · simp [hk]
    let W : Submodule ℂ (ι → ℂ) := S.map U.mulVecLin
    have hinv : ∀ (A : Matrix ι ι ℂ) (M : Matrix (Fin 3) (Fin 3) ℂ),
        U * blockDiagonal (fun _ : Fin m => M) = A * U → ∀ v ∈ W, A *ᵥ v ∈ W := by
      intro A M hAM v hv
      obtain ⟨y, hy, rfl⟩ := hv
      refine ⟨blockDiagonal (fun _ : Fin m => M) *ᵥ y, hB M y hy, ?_⟩
      simp only [mulVecLin_apply, mulVec_mulVec, hAM]
    have hinj : ∀ y, Uᴴ *ᵥ (U *ᵥ y) = y := by
      intro y; rw [mulVec_mulVec, hUU, one_mulVec]
    rcases hirr W (hinv X' _ hUX) (hinv Z' _ hUZ) with h | h
    · have hmem : U *ᵥ Pi.single (0, k0) 1 ∈ W :=
        ⟨Pi.single (0, k0) 1, fun jk hjk => by simp [Prod.ext_iff, hjk], rfl⟩
      rw [h, Submodule.mem_bot] at hmem
      have := congrFun (hinj (Pi.single (0, k0) 1)) (0, k0)
      rw [hmem, mulVec_zero] at this
      simp at this
    · have hmem : U *ᵥ Pi.single (0, k1) 1 ∈ W := h ▸ Submodule.mem_top
      obtain ⟨y, hy, hyU⟩ := hmem
      have hyy : y = Pi.single (0, k1) 1 := by
        rw [← hinj y, ← hinj (Pi.single (0, k1) 1)]
        exact congrArg _ hyU
      have h01 := hy (0, k1) (by simp [k0, k1, Fin.ext_iff])
      rw [hyy] at h01
      simp at h01
  have hm : m = 1 := by omega
  subst hm
  refine ⟨Matrix.of fun i j => U i (j, 0), ?_, ?_, ?_, ?_⟩
  · ext j j'
    have := congrFun (congrFun hUU (j, 0)) (j', 0)
    simpa [Matrix.mul_apply, Matrix.one_apply] using this
  · ext i i'
    have := congrFun (congrFun hUU' i) i'
    simpa [Matrix.mul_apply, Fintype.sum_prod_type] using this
  · ext i j
    have := congrFun (congrFun hUX i) (j, 0)
    simpa [Matrix.mul_apply, Fintype.sum_prod_type, blockDiagonal_apply] using this
  · ext i j
    have := congrFun (congrFun hUZ i) (j, 0)
    simpa [Matrix.mul_apply, Fintype.sum_prod_type, blockDiagonal_apply] using this

/-- The Heisenberg group over the integers mod 3: triples `(a, b, c)` with
`(a, b, c)(a', b', c') = (a + a', b + b', c + c' + a b')`. -/
def heisMul (g h : ZMod 3 × ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 × ZMod 3 :=
  (g.1 + h.1, g.2.1 + h.2.1, g.2.2 + h.2.2 + g.1 * h.2.1)

/-- The inverse of `(a, b, c)` is `(-a, -b, ab - c)`. -/
def heisInv (g : ZMod 3 × ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 × ZMod 3 :=
  (-g.1, -g.2.1, g.1 * g.2.1 - g.2.2)

-- The group has 27 members.
example : Fintype.card (ZMod 3 × ZMod 3 × ZMod 3) = 27 := by decide

-- `heisInv` really is the inverse.
example : ∀ g, heisMul g (heisInv g) = (0, 0, 0) ∧ heisMul (heisInv g) g = (0, 0, 0) := by
  decide

-- The commutator of `(a, b, c)` and `(a', b', c')` is `(0, 0, ab' - a'b)`.
example : ∀ g h, heisMul (heisMul g h) (heisMul (heisInv g) (heisInv h)) =
    (0, 0, g.1 * h.2.1 - h.1 * g.2.1) := by
  decide

-- The centre is the 3 members `(0, 0, c)`.
example : (Finset.univ.filter fun g => ∀ h, heisMul g h = heisMul h g) =
    {(0, 0, 0), (0, 0, 1), (0, 0, 2)} := by
  decide

-- 11 conjugacy classes.
example : (Finset.univ.image fun g : ZMod 3 × ZMod 3 × ZMod 3 =>
    Finset.univ.image fun h => heisMul (heisMul h g) (heisInv h)).card = 11 := by
  decide

-- 27 members / 3 commutators = 9 one-dimensional representations; 11 − 9 = 2 left over.
example : 27 / 3 = 9 ∧ 11 - 9 = 2 := by norm_num

-- Sizes squared: 9 × 1² + 2 × 3² = 27.
example : 9 * 1 ^ 2 + 2 * 3 ^ 2 = 27 := by norm_num

#print axioms unitary_clock_shift_pair_is_copies_of_clock_and_shift
#print axioms clock_and_shift_are_irreducible
#print axioms irreducible_unitary_pair_is_clock_and_shift

end HeisenbergStoneVonNeumann
