-- The quantum group U_q(sl_2): the ladder matrices V(n, ±) with q-integer entries satisfy the defining relations of U_q(sl_2), the Hopf maps respect those relations, and the Casimir acts on V(n, ±) as one number.
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Algebra.Opposite
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic

open TensorProduct



variable {k : Type*} [Field k]

/-- The q-integer `[n] = (q ^ n - q ^ (-n)) / (q - q⁻¹)`, for an integer `n`. -/
noncomputable def qInt (q : k) (n : ℤ) : k := (q ^ n - q ^ (-n)) / (q - q⁻¹)

/-- The defining relations of `U_q(sl_2)` on elements `E, F, K, Kinv` of a `k`-algebra `A`:
`K` is invertible with inverse `Kinv`, `K E K⁻¹ = q² E`, `K F K⁻¹ = q⁻² F` and
`E F - F E = (K - K⁻¹) / (q - q⁻¹)`. -/
def UqRelations {A : Type*} [Ring A] [Algebra k A] (q : k) (E F K Kinv : A) : Prop :=
  K * Kinv = 1 ∧ Kinv * K = 1 ∧ K * E * Kinv = q ^ 2 • E ∧ K * F * Kinv = (q ^ 2)⁻¹ • F ∧
    E * F - F * E = (q - q⁻¹)⁻¹ • (K - Kinv)

/-- `K` on `V(n, s)`: `K v_i = s q ^ (n - 2i) v_i`. -/
noncomputable def Kmat (q : k) (n : ℕ) (s : k) : Matrix (Fin (n + 1)) (Fin (n + 1)) k :=
  Matrix.diagonal fun i => s * q ^ ((n : ℤ) - 2 * (i : ℤ))

/-- `K⁻¹` on `V(n, s)`, for `s = ±1`: `K⁻¹ v_i = s q ^ (2i - n) v_i`. -/
noncomputable def Kinvmat (q : k) (n : ℕ) (s : k) : Matrix (Fin (n + 1)) (Fin (n + 1)) k :=
  Matrix.diagonal fun i => s * q ^ (2 * (i : ℤ) - n)

/-- `E` on `V(n, s)`: `E v_i = s [n - i + 1] v_(i-1)` and `E v_0 = 0`
(column `i` is the image of `v_i`). -/
noncomputable def Emat (q : k) (n : ℕ) (s : k) : Matrix (Fin (n + 1)) (Fin (n + 1)) k :=
  Matrix.of fun r c => if (c : ℕ) = r + 1 then s * qInt q ((n : ℤ) - c + 1) else 0

/-- `F` on `V(n, s)`: `F v_i = [i + 1] v_(i+1)` and `F v_n = 0`. -/
noncomputable def Fmat (q : k) (n : ℕ) : Matrix (Fin (n + 1)) (Fin (n + 1)) k :=
  Matrix.of fun r c => if (r : ℕ) = c + 1 then qInt q ((c : ℤ) + 1) else 0

theorem qInt_zero (q : k) : qInt q 0 = 0 := by simp [qInt]

theorem q_sub_inv_eq (q : k) (hq0 : q ≠ 0) : q - q⁻¹ = (q ^ 2 - 1) / q := by
  field_simp

theorem qInt_ladder (q : k) (hq0 : q ≠ 0) (a b : ℤ) :
    qInt q (a + 1) * qInt q b - qInt q a * qInt q (b + 1) = qInt q (b - a) := by
  by_cases h : q - q⁻¹ = 0
  · simp [qInt, h]
  unfold qInt
  rw [q_sub_inv_eq q hq0] at h ⊢
  have h' : q ^ 2 - 1 ≠ 0 := by
    intro h2; apply h; rw [h2]; simp
  simp only [zpow_add₀ hq0, zpow_sub₀ hq0, zpow_neg, zpow_one, neg_add, neg_sub]
  have hx : q ^ a ≠ 0 := zpow_ne_zero _ hq0
  have hy : q ^ b ≠ 0 := zpow_ne_zero _ hq0
  field_simp
  ring

theorem qInt_casimir (q : k) (hq0 : q ≠ 0) (a b : ℤ) (h : q - q⁻¹ ≠ 0) :
    (q - q⁻¹) ^ 2 * (qInt q a * qInt q b) = q ^ (a + b) + (q ^ (a + b))⁻¹ - q ^ (a - b) - q ^ (b - a) := by
  unfold qInt
  rw [q_sub_inv_eq q hq0] at h ⊢
  have h' : q ^ 2 - 1 ≠ 0 := by
    intro h2; apply h; rw [h2]; simp
  simp only [zpow_add₀ hq0, zpow_sub₀ hq0, zpow_neg]
  have hx : q ^ a ≠ 0 := zpow_ne_zero _ hq0
  have hy : q ^ b ≠ 0 := zpow_ne_zero _ hq0
  field_simp
  ring

theorem Emat_mul_Fmat (q : k) (n : ℕ) (s : k) :
    Emat q n s * Fmat q n =
      Matrix.diagonal fun i : Fin (n + 1) => s * (qInt q ((n : ℤ) - i) * qInt q ((i : ℤ) + 1)) := by
  ext i j
  rw [Matrix.mul_apply, Matrix.diagonal_apply]
  simp only [Emat, Fmat, Matrix.of_apply]
  by_cases hi : (i : ℕ) + 1 < n + 1
  · rw [Finset.sum_eq_single ⟨(i : ℕ) + 1, hi⟩]
    · simp only [ite_true]
      by_cases hij : i = j
      · subst hij
        simp only [ite_true]
        push_cast
        rw [show (n : ℤ) - ((i : ℤ) + 1) + 1 = n - i by ring]
        ring
      · rw [ite_eq_right hij, ite_eq_right]
        · simp
        · intro h; apply hij; ext; simp at h; omega
    · intro b _ hb
      rw [ite_eq_right, zero_mul]
      intro h; apply hb; ext; simpa using h
    · simp
  · rw [Finset.sum_eq_zero]
    · split_ifs with hij
      · subst hij
        have : (i : ℕ) = n := by omega
        rw [this, sub_self, qInt_zero]; ring
      · rfl
    · intro l _
      rw [ite_eq_right, zero_mul]
      intro h; have := l.isLt; omega

theorem Fmat_mul_Emat (q : k) (n : ℕ) (s : k) :
    Fmat q n * Emat q n s =
      Matrix.diagonal fun i : Fin (n + 1) => s * (qInt q (i : ℤ) * qInt q ((n : ℤ) - i + 1)) := by
  ext i j
  rw [Matrix.mul_apply, Matrix.diagonal_apply]
  simp only [Emat, Fmat, Matrix.of_apply]
  by_cases hi : 0 < (i : ℕ)
  · rw [Finset.sum_eq_single ⟨(i : ℕ) - 1, by omega⟩]
    · simp only [show (i : ℕ) - 1 + 1 = i by omega, ite_true]
      by_cases hij : i = j
      · subst hij
        simp only [ite_true]
        rw [show ((((i : ℕ) - 1 : ℕ) : ℤ) + 1) = (i : ℤ) by omega]
        ring
      · rw [ite_eq_right hij, ite_eq_right]
        · simp
        · intro h; apply hij; ext; omega
    · intro b _ hb
      rw [ite_eq_right, zero_mul]
      intro h; apply hb; ext; simp; omega
    · simp
  · rw [Finset.sum_eq_zero]
    · split_ifs with hij
      · subst hij
        have : (i : ℕ) = 0 := by omega
        rw [this]; simp [qInt_zero]
      · rfl
    · intro l _
      rw [ite_eq_right, zero_mul]
      omega

#print axioms qInt_zero
#print axioms q_sub_inv_eq
#print axioms qInt_ladder
#print axioms qInt_casimir
#print axioms Emat_mul_Fmat
#print axioms Fmat_mul_Emat

/-- The simple modules are modules: for `q` nonzero and not a root of unity, in a field not of
characteristic 2, the ladder `V(n, ±)` of dimension `n + 1`, with `K v_i = ± q ^ (n - 2i) v_i`,
`F v_i = [i + 1] v_(i+1)` and `E v_i = ± [n - i + 1] v_(i-1)`, satisfies every defining relation
of `U_q(sl_2)`: `K` is invertible, `K E K⁻¹ = q² E`, `K F K⁻¹ = q⁻² F` and
`E F - F E = (K - K⁻¹) / (q - q⁻¹)`. -/
theorem ladder_module_satisfies_relations (q : k) (hq0 : q ≠ 0)
    (hroot : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) (hchar : (2 : k) ≠ 0)
    (n : ℕ) (s : k) (hs : s = 1 ∨ s = -1) :
    UqRelations q (Emat q n s) (Fmat q n) (Kmat q n s) (Kinvmat q n s) := by
  have _ := hroot; have _ := hchar
  have hss : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [Kmat, Kinvmat, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1; funext i
    rw [show s * q ^ ((n : ℤ) - 2 * i) * (s * q ^ (2 * (i : ℤ) - n)) =
        (s * s) * (q ^ ((n : ℤ) - 2 * i) * q ^ (2 * (i : ℤ) - n)) by ring, ← zpow_add₀ hq0,
      show ((n : ℤ) - 2 * i) + (2 * i - n) = 0 by ring, zpow_zero, hss, one_mul]
  · rw [Kmat, Kinvmat, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1; funext i
    rw [show s * q ^ (2 * (i : ℤ) - n) * (s * q ^ ((n : ℤ) - 2 * i)) =
        (s * s) * (q ^ (2 * (i : ℤ) - n) * q ^ ((n : ℤ) - 2 * i)) by ring, ← zpow_add₀ hq0,
      show (2 * (i : ℤ) - n) + ((n : ℤ) - 2 * i) = 0 by ring, zpow_zero, hss, one_mul]
  · ext r c
    simp only [Kmat, Kinvmat, Matrix.diagonal_mul, Matrix.mul_diagonal, Emat, Matrix.of_apply,
      Matrix.smul_apply, smul_eq_mul]
    split_ifs with h
    · have hc : (c : ℤ) = r + 1 := by exact_mod_cast h
      generalize qInt q ((n : ℤ) - c + 1) = X
      have hp : q ^ ((n : ℤ) - 2 * r) * q ^ (2 * (c : ℤ) - n) = q ^ 2 := by
        rw [← zpow_add₀ hq0, show ((n : ℤ) - 2 * r) + (2 * c - n) = ((2 : ℕ) : ℤ) by
          rw [hc]; ring, zpow_natCast]
      linear_combination (s * s * s * X) * hp + (q ^ 2 * s * X) * hss
    · simp
  · ext r c
    simp only [Kmat, Kinvmat, Matrix.diagonal_mul, Matrix.mul_diagonal, Fmat, Matrix.of_apply,
      Matrix.smul_apply, smul_eq_mul]
    split_ifs with h
    · have hc : (r : ℤ) = c + 1 := by exact_mod_cast h
      generalize qInt q ((c : ℤ) + 1) = X
      have hp : q ^ ((n : ℤ) - 2 * r) * q ^ (2 * (c : ℤ) - n) = (q ^ 2)⁻¹ := by
        rw [← zpow_add₀ hq0, show ((n : ℤ) - 2 * r) + (2 * c - n) = -((2 : ℕ) : ℤ) by
          rw [hc]; push_cast; ring, zpow_neg, zpow_natCast]
      linear_combination (s * s * X) * hp + ((q ^ 2)⁻¹ * X) * hss
    · simp
  · rw [Emat_mul_Fmat, Fmat_mul_Emat, Kmat, Kinvmat, Matrix.diagonal_sub, Matrix.diagonal_sub,
      ← Matrix.diagonal_smul]
    congr 1; funext i
    have key := qInt_ladder q hq0 (i : ℤ) ((n : ℤ) - i)
    rw [show s * (qInt q ((n : ℤ) - i) * qInt q ((i : ℤ) + 1)) -
        s * (qInt q (i : ℤ) * qInt q ((n : ℤ) - i + 1)) =
        s * (qInt q ((i : ℤ) + 1) * qInt q ((n : ℤ) - i) - qInt q (i : ℤ) * qInt q ((n : ℤ) - i + 1))
        by ring, key]
    unfold qInt
    rw [show -((n : ℤ) - i - i) = 2 * i - n by ring, show (n : ℤ) - i - i = n - 2 * i by ring,
      div_eq_inv_mul]
    simp only [Pi.smul_apply, smul_eq_mul]
    ring

/-- The Hopf maps respect the relations: if `E, F, K, K⁻¹` satisfy the relations of `U_q(sl_2)`
in an algebra `A`, then so do the coproducts `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`,
`Δ(K) = K ⊗ K` in `A ⊗ A`; so do the counit values `ε(E) = ε(F) = 0`, `ε(K) = 1` in `k`; and so do
the antipode values `S(E) = -E K⁻¹`, `S(F) = -K F`, `S(K) = K⁻¹` in the opposite algebra
(the antipode reverses products). -/
theorem hopf_maps_respect_relations (q : k) (hq0 : q ≠ 0)
    (hroot : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) (hchar : (2 : k) ≠ 0)
    {A : Type*} [Ring A] [Algebra k A] (E F K Kinv : A) (h : UqRelations q E F K Kinv) :
    UqRelations q (E ⊗ₜ[k] K + 1 ⊗ₜ[k] E) (F ⊗ₜ[k] 1 + Kinv ⊗ₜ[k] F) (K ⊗ₜ[k] K)
        (Kinv ⊗ₜ[k] Kinv) ∧
      UqRelations q (0 : k) 0 1 1 ∧
      UqRelations q (MulOpposite.op (-(E * Kinv))) (MulOpposite.op (-(K * F)))
        (MulOpposite.op Kinv) (MulOpposite.op K) := by
  have _ := hroot; have _ := hchar
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero _ hq0
  have hEKi : E * Kinv = q ^ 2 • (Kinv * E) := by
    calc E * Kinv = Kinv * (K * E * Kinv) := by
          rw [← mul_assoc, ← mul_assoc, h2, one_mul]
      _ = q ^ 2 • (Kinv * E) := by rw [h3, mul_smul_comm]
  have hKF : K * F = (q ^ 2)⁻¹ • (F * K) := by
    calc K * F = (K * F * Kinv) * K := by rw [mul_assoc (K * F), h2, mul_one]
      _ = (q ^ 2)⁻¹ • (F * K) := by rw [h4, smul_mul_assoc]
  have hFE : F * E = E * F - (q - q⁻¹)⁻¹ • (K - Kinv) := by rw [← h5]; abel
  have hKKKi : K * K * Kinv = K := by rw [mul_assoc, h1, mul_one]
  have hA : K * (E * F) * Kinv = E * F := by
    calc K * (E * F) * Kinv = (K * E * Kinv) * (K * F * Kinv) := by
          rw [show (K * E * Kinv) * (K * F * Kinv) = K * E * (Kinv * K) * F * Kinv by noncomm_ring,
            h2, mul_one]
          noncomm_ring
      _ = E * F := by
          rw [h3, h4, smul_mul_assoc, mul_smul_comm, smul_smul, mul_inv_cancel₀ hq2, one_smul]
  have hB : K * (K - Kinv) * Kinv = K - Kinv := by
    rw [mul_sub, sub_mul, mul_assoc K K Kinv, h1, mul_one, one_mul]
  have hC : K * (F * E) * Kinv = E * F - (q - q⁻¹)⁻¹ • (K - Kinv) := by
    rw [hFE, mul_sub, sub_mul, hA, mul_smul_comm, smul_mul_assoc, hB]
  have hcancel : ∀ x y : A, (q ^ 2 • x) ⊗ₜ[k] ((q ^ 2)⁻¹ • y) = x ⊗ₜ[k] y := by
    intro x y
    rw [← smul_tmul', tmul_smul, smul_smul, mul_inv_cancel₀ hq2, one_smul]
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · rw [Algebra.TensorProduct.tmul_mul_tmul, h1, Algebra.TensorProduct.one_def]
  · rw [Algebra.TensorProduct.tmul_mul_tmul, h2, Algebra.TensorProduct.one_def]
  · simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, h3, hKKKi, h1]
    rw [smul_add, smul_tmul', tmul_smul]
  · simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul, h4, h1]
    rw [smul_add, smul_tmul', tmul_smul]
  · simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [hEKi, hKF, hcancel, hFE]
    simp only [sub_tmul, tmul_sub, smul_tmul', tmul_smul, smul_sub]
    abel
  · simp
  · simp
  · simp
  · simp
  · simp
  · rw [← MulOpposite.op_mul, h1, MulOpposite.op_one]
  · rw [← MulOpposite.op_mul, h2, MulOpposite.op_one]
  · apply MulOpposite.unop_injective
    simp only [MulOpposite.unop_mul, MulOpposite.unop_op, MulOpposite.unop_smul]
    calc K * (-(E * Kinv) * Kinv) = -((K * E * Kinv) * Kinv) := by noncomm_ring
      _ = q ^ 2 • -(E * Kinv) := by rw [h3, smul_mul_assoc, smul_neg]
  · apply MulOpposite.unop_injective
    simp only [MulOpposite.unop_mul, MulOpposite.unop_op, MulOpposite.unop_smul]
    calc K * (-(K * F) * Kinv) = -(K * (K * F * Kinv)) := by noncomm_ring
      _ = (q ^ 2)⁻¹ • -(K * F) := by rw [h4, mul_smul_comm, smul_neg]
  · apply MulOpposite.unop_injective
    simp only [MulOpposite.unop_mul, MulOpposite.unop_op, MulOpposite.unop_smul,
      MulOpposite.unop_sub]
    calc -(K * F) * -(E * Kinv) - -(E * Kinv) * -(K * F)
        = K * (F * E) * Kinv - E * (Kinv * K) * F := by noncomm_ring
      _ = (q - q⁻¹)⁻¹ • (Kinv - K) := by
          rw [hC, h2, mul_one]
          simp only [smul_sub]
          abel

/-- The Casimir tells the modules apart: `C = E F + (q⁻¹ K + q K⁻¹) / (q - q⁻¹)²` acts on
`V(n, ±)` as the single number `θ = ± (q ^ (n + 1) + q ^ (-(n + 1))) / (q - q⁻¹)²`. -/
theorem casimir_acts_on_ladder_as_scalar (q : k) (hq0 : q ≠ 0)
    (hroot : ∀ m : ℕ, 0 < m → q ^ m ≠ 1) (hchar : (2 : k) ≠ 0)
    (n : ℕ) (s : k) (hs : s = 1 ∨ s = -1) :
    Emat q n s * Fmat q n + ((q - q⁻¹) ^ 2)⁻¹ • (q⁻¹ • Kmat q n s + q • Kinvmat q n s) =
      (s * (q ^ (n + 1) + (q ^ (n + 1))⁻¹) / (q - q⁻¹) ^ 2) • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) k) := by
  have _ := hchar; have _ := hs
  have hq2 : q ^ 2 ≠ 1 := hroot 2 (by norm_num)
  have hq21 : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hq2
  have hd : q - q⁻¹ ≠ 0 := by
    rw [q_sub_inv_eq q hq0]; exact div_ne_zero hq21 hq0
  rw [Emat_mul_Fmat]
  ext i j
  simp only [Matrix.add_apply, Matrix.smul_apply, Kmat, Kinvmat, Matrix.diagonal_apply,
    Matrix.one_apply, smul_eq_mul]
  split_ifs with hij
  swap
  · simp
  subst hij
  have key := qInt_casimir q hq0 ((n : ℤ) - i) ((i : ℤ) + 1) hd
  have hd2 : (q - q⁻¹) ^ 2 ≠ 0 := pow_ne_zero _ hd
  have e : qInt q ((n : ℤ) - i) * qInt q ((i : ℤ) + 1) =
      (q ^ ((n : ℤ) - i + (i + 1)) + (q ^ ((n : ℤ) - i + (i + 1)))⁻¹ - q ^ ((n : ℤ) - i - (i + 1)) -
        q ^ ((i : ℤ) + 1 - (n - i))) / (q - q⁻¹) ^ 2 := by
    rw [← key]; field_simp
  rw [e]
  rw [q_sub_inv_eq q hq0]
  simp only [zpow_add₀ hq0, zpow_sub₀ hq0, two_mul, zpow_one, zpow_natCast, pow_succ]
  have hx : q ^ (i : ℕ) ≠ 0 := pow_ne_zero _ hq0
  have hy : q ^ n ≠ 0 := pow_ne_zero _ hq0
  field_simp
  ring

/-! The card's worked numbers at `q = 2` over `ℚ`. -/

-- q-integers: [2] = 5/2, [3] = 21/4, [4] = 85/8.
example : qInt (2 : ℚ) 2 = 5 / 2 := by norm_num [qInt]
example : qInt (2 : ℚ) 3 = 21 / 4 := by norm_num [qInt]
example : qInt (2 : ℚ) 4 = 85 / 8 := by norm_num [qInt]

-- V(1): K = diag(2, 1/2), EF - FE = diag(1, -1) = (K - K⁻¹)/(q - q⁻¹).
example : Kmat (2 : ℚ) 1 1 = !![2, 0; 0, 1 / 2] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Kmat]
example : Emat (2 : ℚ) 1 1 * Fmat 2 1 - Fmat 2 1 * Emat 2 1 1 = !![1, 0; 0, -1] := by
  rw [Emat_mul_Fmat, Fmat_mul_Emat]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [qInt]
example : ((2 : ℚ) - 2⁻¹)⁻¹ • (Kmat (2 : ℚ) 1 1 - Kinvmat 2 1 1) = !![1, 0; 0, -1] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Kmat, Kinvmat]

-- V(2): EF = diag(5/2, 5/2, 0) and FE = diag(0, 5/2, 5/2).
example : Emat (2 : ℚ) 2 1 * Fmat 2 2 = !![5 / 2, 0, 0; 0, 5 / 2, 0; 0, 0, 0] := by
  rw [Emat_mul_Fmat]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [qInt]
example : Fmat (2 : ℚ) 2 * Emat 2 2 1 = !![0, 0, 0; 0, 5 / 2, 0; 0, 0, 5 / 2] := by
  rw [Fmat_mul_Emat]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [qInt]

-- Casimir values: 10/9 on V(0), 17/9 on V(1), 65/18 on V(2), -17/9 on V(1, -).
example : (1 * ((2 : ℚ) ^ 1 + (2 ^ 1)⁻¹) / (2 - 2⁻¹) ^ 2) = 10 / 9 := by norm_num
example : (1 * ((2 : ℚ) ^ 2 + (2 ^ 2)⁻¹) / (2 - 2⁻¹) ^ 2) = 17 / 9 := by norm_num
example : (1 * ((2 : ℚ) ^ 3 + (2 ^ 3)⁻¹) / (2 - 2⁻¹) ^ 2) = 65 / 18 := by norm_num
example : (-1 * ((2 : ℚ) ^ 2 + (2 ^ 2)⁻¹) / (2 - 2⁻¹) ^ 2) = -17 / 9 := by norm_num



#print axioms ladder_module_satisfies_relations
#print axioms hopf_maps_respect_relations
#print axioms casimir_acts_on_ladder_as_scalar
