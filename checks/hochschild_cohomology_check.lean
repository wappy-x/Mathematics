-- Hochschild cohomology: every derivation of a matrix ring into any bimodule is inner, the derivations of the dual numbers form a 1-dimensional space when 2 is not 0, and the dual numbers have no separability idempotent.
import Mathlib.Algebra.DualNumber
import Mathlib.Data.Matrix.Basis
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.TensorProduct.Maps
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

open DualNumber TensorProduct

/-- The derivation `x ↦ snd x • ε` of the dual numbers. -/
def dualNumberDer (k : Type*) [Field k] : Derivation k k[ε] k[ε] where
  toFun x := TrivSqZeroExt.inr x.snd
  map_add' x y := by ext <;> simp
  map_smul' c x := by ext <;> simp
  map_one_eq_zero' := by ext <;> simp
  leibniz' x y := by
    ext
    · simp
    · simp [mul_comm]

#print axioms dualNumberDer

/-- `HH^1(M_n(k), M) = 0` for every bimodule `M`: over a field `k`, every `k`-linear
derivation `D` of the matrix ring `M_n(k)` into a two-sided module `M` (left action by
matrices, right action through the opposite ring, the two actions commuting and both
compatible with `k`) is inner, that is `D X = X m - m X` for one fixed `m` in `M`. -/
theorem matrix_derivation_is_inner (k : Type*) [Field k] (n : Type*) [Fintype n]
    [DecidableEq n] (M : Type*) [AddCommGroup M] [Module k M]
    [Module (Matrix n n k) M] [Module (Matrix n n k)ᵐᵒᵖ M]
    [SMulCommClass (Matrix n n k) (Matrix n n k)ᵐᵒᵖ M]
    [IsScalarTower k (Matrix n n k) M] [IsScalarTower k (Matrix n n k)ᵐᵒᵖ M]
    (D : Matrix n n k →ₗ[k] M)
    (hD : ∀ X Y : Matrix n n k, D (X * Y) = X • D Y + MulOpposite.op Y • D X) :
    ∃ m : M, ∀ X : Matrix n n k, D X = X • m - MulOpposite.op X • m := by
  rcases isEmpty_or_nonempty n with hn | ⟨⟨i0⟩⟩
  · have : Subsingleton M := ⟨fun x y => by
      rw [← one_smul (Matrix n n k) x, ← one_smul (Matrix n n k) y,
        Subsingleton.elim (1 : Matrix n n k) 0, zero_smul, zero_smul]⟩
    exact ⟨0, fun X => Subsingleton.elim _ _⟩
  set E : n → n → Matrix n n k := fun i j => Matrix.single i j (1 : k) with hE
  have hEE : ∀ i j p q, E i j * E p q = if j = p then E i q else 0 := by
    intro i j p q
    split_ifs with h
    · subst h; simp [hE]
    · simp [hE, h]
  have hsum : ∑ j, E j i0 * E i0 j = 1 := by
    simp only [hEE, ite_true]
    simp [hE, Matrix.sum_single_one]
  refine ⟨∑ j, E j i0 • D (E i0 j), ?_⟩
  have hbasis : ∀ p q, D (E p q) = E p q • (∑ j, E j i0 • D (E i0 j)) -
      MulOpposite.op (E p q) • (∑ j, E j i0 • D (E i0 j)) := by
    intro p q
    have hL : E p q • (∑ j, E j i0 • D (E i0 j)) = E p i0 • D (E i0 q) := by
      simp only [Finset.smul_sum, smul_smul, hEE, ite_smul, zero_smul, Finset.sum_ite_eq,
        Finset.mem_univ, ite_true]
    have hR : MulOpposite.op (E p q) • (∑ j, E j i0 • D (E i0 j)) =
        E p i0 • D (E i0 q) - D (E p q) := by
      have h1 : ∀ j, MulOpposite.op (E p q) • D (E i0 j) =
          D (E i0 j * E p q) - E i0 j • D (E p q) := fun j => by
        rw [hD]; abel
      simp only [Finset.smul_sum]
      have h2 : ∀ j, MulOpposite.op (E p q) • E j i0 • D (E i0 j) =
          E j i0 • D (E i0 j * E p q) - (E j i0 * E i0 j) • D (E p q) := fun j => by
        rw [← smul_comm (E j i0) (MulOpposite.op (E p q)) (D (E i0 j)), h1, smul_sub, mul_smul]
      rw [Finset.sum_congr rfl (fun j _ => h2 j), Finset.sum_sub_distrib, ← Finset.sum_smul, hsum,
        one_smul]
      simp only [hEE]
      simp only [apply_ite D, map_zero, smul_ite, smul_zero, Finset.sum_ite_eq',
        Finset.mem_univ, ite_true]
    rw [hL, hR]; abel
  intro X
  induction X using Matrix.induction_on' with
  | h_zero => simp
  | h_add X Y hX hY =>
    rw [map_add, hX, hY, add_smul, MulOpposite.op_add, add_smul]; abel
  | h_std_basis p q c =>
    have hc : Matrix.single p q c = c • E p q := by simp [hE, Matrix.smul_single]
    rw [hc, map_smul, hbasis, MulOpposite.op_smul, smul_assoc, smul_assoc, smul_sub]

/-- `HH^1` of the dual numbers `k[x]/(x^2)` is 1-dimensional: when `2 ≠ 0` in the field
`k`, the `k`-derivations of `k[ε]` into itself form a space of dimension 1 (each is
`x ↦ b x`, and the inner derivations are 0 because `k[ε]` is commutative). -/
theorem finrank_derivation_dualNumber (k : Type*) [Field k] (h2 : (2 : k) ≠ 0) :
    Module.finrank k (Derivation k k[ε] k[ε]) = 1 := by
  have hne : dualNumberDer k ≠ 0 := by
    intro h
    have := congrArg (fun D : Derivation k k[ε] k[ε] => (D ε).snd) h
    simp [dualNumberDer] at this
  refine (finrank_eq_one_iff_of_ne_zero' (dualNumberDer k) hne).mpr ?_
  intro D
  have hsq : D (ε * ε) = 0 := by rw [eps_mul_eps, map_zero]
  rw [Derivation.leibniz] at hsq
  have hfst : (D ε).fst = 0 := by
    have := congrArg TrivSqZeroExt.snd hsq
    simp only [TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_zero, smul_eq_mul, snd_mul, fst_eps,
      snd_eps, zero_mul, one_mul, zero_add] at this
    have h2' : (2 : k) * (D ε).fst = 0 := by rw [two_mul]; exact this
    exact (mul_eq_zero.mp h2').resolve_left h2
  refine ⟨(D ε).snd, ?_⟩
  refine Derivation.ext fun x => ?_
  have hx : x = TrivSqZeroExt.inl x.fst + x.snd • ε := by
    ext <;> simp
  have hD : D x = x.snd • D ε := by
    conv_lhs => rw [hx]
    rw [map_add, Derivation.map_smul]
    have : (TrivSqZeroExt.inl x.fst : k[ε]) = algebraMap k k[ε] x.fst := rfl
    rw [this, Derivation.map_algebraMap, zero_add]
  rw [hD]
  ext
  · simp [dualNumberDer, hfst]
  · simp [dualNumberDer, mul_comm]

/-- The dual numbers are not separable: there is no element `e` of `k[ε] ⊗ k[ε]` with
`μ(e) = 1` and `a e = e a` for every `a`, so `k[ε]` is not projective over its
enveloping algebra. -/
theorem dualNumber_no_separability_idempotent (k : Type*) [Field k] :
    ¬ ∃ e : k[ε] ⊗[k] k[ε], Algebra.TensorProduct.lmul' k e = 1 ∧
      ∀ a : k[ε], (a ⊗ₜ[k] (1 : k[ε])) * e = e * ((1 : k[ε]) ⊗ₜ[k] a) := by
  rintro ⟨e, h1, hc⟩
  let ψ : k[ε] ⊗[k] k[ε] →ₗ[k] k := TensorProduct.lift
    (LinearMap.mk₂ k (fun x y : k[ε] => x.snd * y.fst)
      (fun _ _ _ => by simp [add_mul]) (fun _ _ _ => by simp [mul_assoc])
      (fun _ _ _ => by simp [mul_add]) (fun _ _ _ => by simp [mul_left_comm]))
  have key : ∀ e : k[ε] ⊗[k] k[ε], ψ ((ε ⊗ₜ[k] (1 : k[ε])) * e) =
      (Algebra.TensorProduct.lmul' k e).fst ∧ ψ (e * ((1 : k[ε]) ⊗ₜ[k] ε)) = 0 := by
    intro e
    induction e using TensorProduct.inductionOn with
    | tmul x y => simp [ψ]
    | add x y hx hy => simp [mul_add, add_mul, hx.1, hy.1, hx.2, hy.2]
  have := (key e).1
  rw [hc, (key e).2, h1] at this
  simp at this

-- The bar complex of Q[x]/(x^2): cochain dimensions 2^(n+1) for n = 0 to 4.
example : (List.range 5).map (fun n => 2 ^ (n + 1)) = [2, 4, 8, 16, 32] := by decide

-- dim HH^n = dim C^n - r_n - r_(n-1) with ranks 0, 3, 4, 11, 20 gives 2, 1, 1, 1, 1.
example : ((2 : ℤ) - 0, (4 : ℤ) - 3 - 0, (8 : ℤ) - 4 - 3, (16 : ℤ) - 11 - 4, (32 : ℤ) - 20 - 11)
    = (2, 1, 1, 1, 1) := by norm_num

-- M_2(Q): dimensions 4, 16, 64 and ranks 3, 13, 51 give HH^0..HH^2 = 1, 0, 0.
example : ((4 : ℤ) - 3, (16 : ℤ) - 13 - 3, (64 : ℤ) - 51 - 13) = (1, 0, 0) := by norm_num

-- M_2(Q): 16 - 13 = 3 derivations, and 4 - 1 = 3 inner ones (4 choices of P less the scalars).
example : (16 : ℤ) - 13 = 3 ∧ (4 : ℤ) - 1 = 3 := by norm_num

#print axioms matrix_derivation_is_inner
#print axioms finrank_derivation_dualNumber
#print axioms dualNumber_no_separability_idempotent
