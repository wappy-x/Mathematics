-- Noncommutative Groebner bases and Bergman's diamond lemma: rewriting that always stops and is locally confluent gives one normal form (Newman's lemma), the single rule dx -> xd + 1 makes the words x^i d^j a basis of the Weyl algebra, no square rational matrices satisfy DX - XD = I, and the card's rewrites hold in the presented algebras.
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.MvPolynomial.Basic

open Polynomial

/-! ### The presented algebras of the card, over ℚ, one rule per relation -/

/-- The Weyl rule on ℚ⟨x, d⟩ (x = letter 0, d = letter 1): dx → xd + 1. -/
inductive WeylRule : FreeAlgebra ℚ (Fin 2) → FreeAlgebra ℚ (Fin 2) → Prop
  | dx : WeylRule (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1 + 1)

/-- The first Weyl algebra A_1 = ℚ⟨x, d⟩ / (dx - xd - 1). -/
abbrev WeylAlg := RingQuot WeylRule

/-- The letter x in A_1. -/
noncomputable def wx : WeylAlg := RingQuot.mkAlgHom ℚ WeylRule (FreeAlgebra.ι ℚ 0)

/-- The letter d in A_1. -/
noncomputable def wd : WeylAlg := RingQuot.mkAlgHom ℚ WeylRule (FreeAlgebra.ι ℚ 1)

/-- The Heisenberg rules on ℚ⟨x, y, z⟩ (letters 0, 1, 2): yx → xy + z, zx → xz, zy → yz. -/
inductive HeisRule : FreeAlgebra ℚ (Fin 3) → FreeAlgebra ℚ (Fin 3) → Prop
  | yx : HeisRule (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0)
      (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1 + FreeAlgebra.ι ℚ 2)
  | zx : HeisRule (FreeAlgebra.ι ℚ 2 * FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 2)
  | zy : HeisRule (FreeAlgebra.ι ℚ 2 * FreeAlgebra.ι ℚ 1) (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 2)

/-- The quantum plane rule with q = 2 on ℚ⟨x, y⟩ (letters 0, 1): yx → 2xy. -/
inductive QPlaneRule : FreeAlgebra ℚ (Fin 2) → FreeAlgebra ℚ (Fin 2) → Prop
  | yx : QPlaneRule (FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0)
      ((2 : ℚ) • (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1))

/-! ### Helper lemmas -/

theorem wd_wx : wd * wx = wx * wd + 1 := by
  have := RingQuot.mkAlgHom_rel ℚ WeylRule.dx
  simp only [map_mul, map_add, map_one] at this
  exact this

theorem wd_wx_pow (k : ℕ) : wd * wx ^ (k + 1) = wx ^ (k + 1) * wd + ((k : ℚ) + 1) • wx ^ k := by
  induction k with
  | zero => simpa using wd_wx
  | succ k ih =>
    rw [pow_succ wx (k+1), ← mul_assoc, ih, add_mul, mul_assoc, wd_wx, smul_mul_assoc, ← pow_succ,
      mul_add, mul_one, ← mul_assoc, ← pow_succ]
    simp only [Nat.cast_succ, add_smul, one_smul]
    abel

noncomputable def Lx : Module.End ℚ (MvPolynomial (Fin 2) ℚ) := LinearMap.mulLeft ℚ (MvPolynomial.X 0)
noncomputable def Ld : Module.End ℚ (MvPolynomial (Fin 2) ℚ) :=
  LinearMap.mulLeft ℚ (MvPolynomial.X 1) + (MvPolynomial.pderiv 0 : Derivation ℚ (MvPolynomial (Fin 2) ℚ) _).toLinearMap

noncomputable def weylRep : WeylAlg →ₐ[ℚ] Module.End ℚ (MvPolynomial (Fin 2) ℚ) :=
  RingQuot.liftAlgHom ℚ ⟨FreeAlgebra.lift ℚ ![Lx, Ld], by
    intro a b h
    cases h
    simp only [map_mul, map_add, map_one, FreeAlgebra.lift_ι_apply]
    refine LinearMap.ext fun f => ?_
    simp [Lx, Ld, Derivation.leibniz]
    ring⟩

theorem weylRep_wx : weylRep wx = Lx := by
  simp [weylRep, wx]
theorem weylRep_wd : weylRep wd = Ld := by
  simp [weylRep, wd]

theorem Ld_pow_one (j : ℕ) : (Ld ^ j) 1 = (MvPolynomial.X 1 : MvPolynomial (Fin 2) ℚ) ^ j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    simp [Ld, Derivation.leibniz_pow, pow_succ']

theorem Lx_pow_apply (i : ℕ) (g : MvPolynomial (Fin 2) ℚ) : (Lx ^ i) g = MvPolynomial.X 0 ^ i * g := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    simp [Lx, pow_succ', mul_assoc]

theorem weyl_lin_indep : LinearIndependent ℚ (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2) := by
  let ev : WeylAlg →ₗ[ℚ] MvPolynomial (Fin 2) ℚ :=
    (LinearMap.applyₗ (1 : MvPolynomial (Fin 2) ℚ)).comp weylRep.toLinearMap
  apply LinearIndependent.of_comp ev
  let g : ℕ × ℕ → (Fin 2 →₀ ℕ) := fun p => Finsupp.single 0 p.1 + Finsupp.single 1 p.2
  have hg : Function.Injective g := by
    intro p q h
    have h0 := DFunLike.congr_fun h 0
    have h1 := DFunLike.congr_fun h 1
    simp [g] at h0 h1
    exact Prod.ext h0 h1
  have key := (MvPolynomial.basisMonomials (Fin 2) ℚ).linearIndependent.comp g hg
  convert key using 1
  funext p
  simp only [Function.comp_apply, ev, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
    LinearMap.applyₗ_apply_apply, map_mul, map_pow, weylRep_wx, weylRep_wd, Module.End.mul_apply,
    Ld_pow_one, Lx_pow_apply, MvPolynomial.coe_basisMonomials, g, MvPolynomial.X_pow_eq_monomial, MvPolynomial.monomial_mul_monomial,
    mul_one]

theorem weyl_span :
    Submodule.span ℚ (Set.range (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2)) = ⊤ := by
  set S := Submodule.span ℚ (Set.range (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2)) with hS
  have mem : ∀ i j, wx ^ i * wd ^ j ∈ S := fun i j => Submodule.subset_span ⟨(i, j), rfl⟩
  have closed : ∀ w : WeylAlg, (∀ i j, w * (wx ^ i * wd ^ j) ∈ S) → ∀ s ∈ S, w * s ∈ S := by
    intro w hw s hs
    induction hs using Submodule.span_induction with
    | mem t ht =>
      obtain ⟨⟨i, j⟩, rfl⟩ := ht
      exact hw i j
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add]; exact S.add_mem ha hb
    | smul c a _ ha => rw [mul_smul_comm]; exact S.smul_mem c ha
  have hx : ∀ s ∈ S, wx * s ∈ S := closed wx (fun i j => by
    rw [← mul_assoc, ← pow_succ']; exact mem _ _)
  have hd : ∀ s ∈ S, wd * s ∈ S := closed wd (fun i j => by
    cases i with
    | zero => rw [pow_zero, one_mul, ← pow_succ']; simpa using mem 0 (j + 1)
    | succ k =>
      rw [← mul_assoc, wd_wx_pow, add_mul, mul_assoc, ← pow_succ', smul_mul_assoc]
      exact S.add_mem (mem _ _) (S.smul_mem _ (mem _ _)))
  have hall : ∀ w : WeylAlg, ∀ s ∈ S, w * s ∈ S := by
    intro w
    obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective ℚ WeylRule w
    induction f using FreeAlgebra.induction with
    | grade0 r =>
      intro s hs
      rw [AlgHom.commutes, ← Algebra.smul_def]
      exact S.smul_mem r hs
    | grade1 i =>
      fin_cases i
      · exact hx
      · exact hd
    | mul a b ha hb =>
      intro s hs
      rw [map_mul, mul_assoc]
      exact ha _ (hb s hs)
    | add a b ha hb =>
      intro s hs
      rw [map_add, add_mul]
      exact S.add_mem (ha s hs) (hb s hs)
  rw [eq_top_iff]
  intro w _
  have := hall w 1 (by simpa using mem 0 0)
  simpa using this

#print axioms wd_wx
#print axioms wd_wx_pow
#print axioms Lx
#print axioms Ld
#print axioms weylRep
#print axioms weylRep_wx
#print axioms weylRep_wd
#print axioms Ld_pow_one
#print axioms Lx_pow_apply
#print axioms weyl_lin_indep
#print axioms weyl_span

/-! ### Theorems -/

/-- Newman's lemma, as proved on the card: if rewriting never runs forever and any two one-step
rewrites of the same element can be rewritten further to a common element, then any two
irreducible forms reached from one element are equal. -/
theorem newman_lemma {α : Type*} (r : α → α → Prop)
    (hstop : WellFounded (fun a b => r b a))
    (hlocal : ∀ e e₁ e₂, r e e₁ → r e e₂ →
      ∃ e₃, Relation.ReflTransGen r e₁ e₃ ∧ Relation.ReflTransGen r e₂ e₃)
    (e N₁ N₂ : α) (h₁ : Relation.ReflTransGen r e N₁) (h₂ : Relation.ReflTransGen r e N₂)
    (hN₁ : ∀ y, ¬ r N₁ y) (hN₂ : ∀ y, ¬ r N₂ y) : N₁ = N₂ := by
  have hex : ∀ a, ∃ N, Relation.ReflTransGen r a N ∧ ∀ y, ¬ r N y := by
    intro a
    induction a using hstop.induction with
    | _ a ih =>
      by_cases h : ∃ y, r a y
      · obtain ⟨y, hy⟩ := h
        obtain ⟨N, hN, hNn⟩ := ih y hy
        exact ⟨N, Relation.ReflTransGen.head hy hN, hNn⟩
      · push Not at h
        exact ⟨a, Relation.ReflTransGen.refl, h⟩
  induction e using hstop.induction generalizing N₁ N₂ with
  | _ e ih =>
    rcases h₁.cases_head with rfl | ⟨e₁, he₁, h₁'⟩
    · rcases h₂.cases_head with rfl | ⟨e₂, he₂, _⟩
      · rfl
      · exact absurd he₂ (hN₁ e₂)
    rcases h₂.cases_head with rfl | ⟨e₂, he₂, h₂'⟩
    · exact absurd he₁ (hN₂ e₁)
    obtain ⟨e₃, h13, h23⟩ := hlocal e e₁ e₂ he₁ he₂
    obtain ⟨N₃, h3, hN₃⟩ := hex e₃
    have a1 := ih e₁ he₁ N₁ N₃ h₁' (h13.trans h3) hN₁ hN₃
    have a2 := ih e₂ he₂ N₂ N₃ h₂' (h23.trans h3) hN₂ hN₃
    rw [a1, a2]

/-- The diamond lemma on the Weyl algebra: the single rule dx → xd + 1 has no ambiguity, so the
irreducible words x^i d^j are a basis of A_1 = ℚ⟨x, d⟩ / (dx - xd - 1): they are linearly
independent over ℚ and span A_1. -/
theorem weyl_words_x_pow_d_pow_basis :
    LinearIndependent ℚ (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2) ∧
      Submodule.span ℚ (Set.range (fun p : ℕ × ℕ => wx ^ p.1 * wd ^ p.2)) = ⊤ := by
  exact ⟨weyl_lin_indep, weyl_span⟩

/-- No pair of n by n rational matrices, n ≥ 1, satisfies DX - XD = I: the left side has
trace 0 and the identity has trace n. -/
theorem no_rational_matrices_dx_sub_xd_eq_one (n : ℕ) (hn : 0 < n)
    (X D : Matrix (Fin n) (Fin n) ℚ) : D * X - X * D ≠ 1 := by
  intro h
  have := congrArg Matrix.trace h
  rw [Matrix.trace_sub, Matrix.trace_mul_comm, sub_self, Matrix.trace_one, Fintype.card_fin] at this
  have : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  simp_all

/-! ### The card's worked examples -/

/-- Weyl algebra: d x^3 = x^3 d + 3x^2. -/
example : wd * wx ^ 3 = wx ^ 3 * wd + 3 * wx ^ 2 := by
  have := wd_wx_pow 2
  rw [this]
  norm_num [Algebra.smul_def]
  exact congrArg (· * wx ^ 2) (map_ofNat (algebraMap ℚ WeylAlg) 3)

/-- Weyl operators on p = 1 + 2t + 5t^2: d(t^3 p) = 25t^4 + 8t^3 + 3t^2. -/
example : derivative ((X : ℚ[X]) ^ 3 * (1 + 2 * X + 5 * X ^ 2)) =
    25 * X ^ 4 + 8 * X ^ 3 + 3 * X ^ 2 := by
  simp only [derivative_mul, derivative_X_pow, derivative_add, derivative_one, derivative_X,
    derivative_ofNat, zero_mul, zero_add, mul_one, Nat.cast_ofNat, map_ofNat]
  ring

/-- Weyl operators on p = 1 + 2t + 5t^2: t^3 p' + 3t^2 p = 25t^4 + 8t^3 + 3t^2. -/
example : (X : ℚ[X]) ^ 3 * derivative (1 + 2 * X + 5 * X ^ 2) + 3 * X ^ 2 * (1 + 2 * X + 5 * X ^ 2) =
    25 * X ^ 4 + 8 * X ^ 3 + 3 * X ^ 2 := by
  simp only [derivative_mul, derivative_X_pow, derivative_add, derivative_one, derivative_X,
    derivative_ofNat, zero_mul, zero_add, mul_one, Nat.cast_ofNat, map_ofNat]
  ring

/-- Heisenberg algebra: the overlap zyx resolves to xyz + z^2. -/
example :
    let x := RingQuot.mkAlgHom ℚ HeisRule (FreeAlgebra.ι ℚ 0)
    let y := RingQuot.mkAlgHom ℚ HeisRule (FreeAlgebra.ι ℚ 1)
    let z := RingQuot.mkAlgHom ℚ HeisRule (FreeAlgebra.ι ℚ 2)
    z * y * x = x * y * z + z ^ 2 := by
  intro x y z
  have hyx : y * x = x * y + z := by
    have := RingQuot.mkAlgHom_rel ℚ HeisRule.yx
    simp only [map_mul, map_add] at this
    exact this
  have hzx : z * x = x * z := by
    have := RingQuot.mkAlgHom_rel ℚ HeisRule.zx
    simp only [map_mul] at this
    exact this
  have hzy : z * y = y * z := by
    have := RingQuot.mkAlgHom_rel ℚ HeisRule.zy
    simp only [map_mul] at this
    exact this
  rw [mul_assoc, hyx, mul_add, ← mul_assoc, hzx, mul_assoc, hzy, ← mul_assoc, sq]

/-- Quantum plane with q = 2: y^2 x^3 = 2^6 x^3 y^2 = 64 x^3 y^2. -/
example :
    let x := RingQuot.mkAlgHom ℚ QPlaneRule (FreeAlgebra.ι ℚ 0)
    let y := RingQuot.mkAlgHom ℚ QPlaneRule (FreeAlgebra.ι ℚ 1)
    y ^ 2 * x ^ 3 = (64 : ℚ) • (x ^ 3 * y ^ 2) := by
  intro x y
  have hyx : y * x = (2 : ℚ) • (x * y) := by
    have := RingQuot.mkAlgHom_rel ℚ QPlaneRule.yx
    simp only [map_mul, map_smul] at this
    exact this
  have hk : ∀ k : ℕ, y * x ^ k = ((2 : ℚ) ^ k) • (x ^ k * y) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, hyx, mul_smul_comm, smul_smul,
        ← mul_assoc, ← pow_succ, pow_succ (2 : ℚ)]
  rw [sq, mul_assoc, hk, mul_smul_comm, ← mul_assoc, hk, smul_mul_assoc, smul_smul, mul_assoc, ← sq]
  norm_num

/-- q^(ij) with q = 2, i = 3, j = 2 is 64. -/
example : (2 : ℕ) ^ (3 * 2) = 64 := by norm_num

/-- Heisenberg basis words x^i y^j z^l: 1, 3, 6, 10 in degrees 0 to 3, 20 in all. -/
example : ((List.range 4).map (fun n =>
    ((Finset.range 4 ×ˢ Finset.range 4 ×ˢ Finset.range 4).filter
      (fun p : ℕ × ℕ × ℕ => p.1 + p.2.1 + p.2.2 = n)).card)) = [1, 3, 6, 10] := by
  decide

example : ((Finset.range 4 ×ˢ Finset.range 4 ×ˢ Finset.range 4).filter
    (fun p : ℕ × ℕ × ℕ => p.1 + p.2.1 + p.2.2 ≤ 3)).card = 20 := by
  decide

/-- Weyl basis words x^i d^j: 1, 2, 3, 4 in degrees 0 to 3, 10 in all. -/
example : ((Finset.range 4 ×ˢ Finset.range 4).filter (fun p : ℕ × ℕ => p.1 + p.2 ≤ 3)).card = 10 := by
  decide

/-- S_3: the transpositions a = (0 1), b = (1 2) satisfy a^2 = b^2 = 1 and aba = bab,
and the group has 6 elements, matching the 6 irreducible words 1, a, b, ab, ba, aba. -/
example :
    let a : Equiv.Perm (Fin 3) := Equiv.swap 0 1
    let b : Equiv.Perm (Fin 3) := Equiv.swap 1 2
    a * a = 1 ∧ b * b = 1 ∧ a * b * a = b * a * b := by
  decide

example : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide

#print axioms newman_lemma
#print axioms weyl_words_x_pow_d_pow_basis
#print axioms no_rational_matrices_dx_sub_xd_eq_one
