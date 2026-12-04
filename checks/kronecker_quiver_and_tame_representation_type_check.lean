-- The Kronecker quiver: in dimension (1, 1) the indecomposable pairs of linear maps, up to change of basis, are exactly the points of the projective line, q + 1 of them over a field with q elements, and the Tits form is the squared gap (x₁ - x₂)^2.
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Projectivization

namespace Kronecker

variable {K : Type*} [Field K]

/-- A representation of the Kronecker quiver (two arrows `1 → 2`) is a pair of linear maps
`A B : V₁ → V₂`. It is decomposable when both spaces split as `V₁ = U₁ ⊕ W₁`, `V₂ = U₂ ⊕ W₂`,
with `A` and `B` both sending `U₁` into `U₂` and `W₁` into `W₂`, and neither piece zero. -/
def Decomposable {V₁ V₂ : Type*} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂]
    [Module K V₂] (A B : V₁ →ₗ[K] V₂) : Prop :=
  ∃ (U₁ W₁ : Submodule K V₁) (U₂ W₂ : Submodule K V₂),
    IsCompl U₁ W₁ ∧ IsCompl U₂ W₂ ∧
    U₁.map A ≤ U₂ ∧ U₁.map B ≤ U₂ ∧ W₁.map A ≤ W₂ ∧ W₁.map B ≤ W₂ ∧
    (U₁ ≠ ⊥ ∨ U₂ ≠ ⊥) ∧ (W₁ ≠ ⊥ ∨ W₂ ≠ ⊥)

/-- A representation is indecomposable when it is nonzero and not a direct sum of two
nonzero representations. -/
def Indecomposable {V₁ V₂ : Type*} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂]
    [Module K V₂] (A B : V₁ →ₗ[K] V₂) : Prop :=
  (Nontrivial V₁ ∨ Nontrivial V₂) ∧ ¬ Decomposable A B

/-- Two representations are isomorphic when one change of basis `g₁` at vertex 1 and one
change of basis `g₂` at vertex 2 carry both maps at once: `g₂ A = A' g₁` and `g₂ B = B' g₁`. -/
def Iso {V₁ V₂ V₁' V₂' : Type*} [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂]
    [Module K V₂] [AddCommGroup V₁'] [Module K V₁'] [AddCommGroup V₂'] [Module K V₂']
    (A B : V₁ →ₗ[K] V₂) (A' B' : V₁' →ₗ[K] V₂') : Prop :=
  ∃ (g₁ : V₁ ≃ₗ[K] V₁') (g₂ : V₂ ≃ₗ[K] V₂'),
    (g₂ : V₂ →ₗ[K] V₂') ∘ₗ A = A' ∘ₗ (g₁ : V₁ →ₗ[K] V₁') ∧
    (g₂ : V₂ →ₗ[K] V₂') ∘ₗ B = B' ∘ₗ (g₁ : V₁ →ₗ[K] V₁')

/-- The representation of dimension vector (1, 1) given by a pair of numbers `(a, b)`:
both spaces are `K`, and the two arrows multiply by `a` and by `b`. -/
def pairRep (a : K) : K →ₗ[K] K := a • LinearMap.id

theorem pairRep_map_top_le_bot_iff (a : K) :
    (⊤ : Submodule K K).map (pairRep a) ≤ ⊥ ↔ a = 0 := by
  constructor
  · intro h
    have := h (Submodule.mem_map_of_mem (f := pairRep a) (Submodule.mem_top (x := (1 : K))))
    simpa [pairRep] using this
  · rintro rfl
    simp [pairRep]

theorem indecomposable_pairRep_iff (a b : K) :
    Indecomposable (pairRep a) (pairRep b) ↔ (a, b) ≠ 0 := by
  unfold Indecomposable Decomposable
  constructor
  · rintro ⟨_, h⟩ hab
    apply h
    simp only [Prod.ext_iff, Prod.fst_zero, Prod.snd_zero] at hab
    obtain ⟨rfl, rfl⟩ := hab
    refine ⟨⊤, ⊥, ⊥, ⊤, isCompl_top_bot, isCompl_bot_top, ?_, ?_, by simp, by simp,
      Or.inl top_ne_bot, Or.inr top_ne_bot⟩ <;> simp [pairRep]
  · intro hab
    refine ⟨Or.inl inferInstance, ?_⟩
    rintro ⟨U₁, W₁, U₂, W₂, h1, h2, hA, hB, hA', hB', hU, hW⟩
    have hab' : ¬ (a = 0 ∧ b = 0) := by simpa [Prod.ext_iff] using hab
    rw [← pairRep_map_top_le_bot_iff a, ← pairRep_map_top_le_bot_iff b] at hab'
    rcases Ideal.eq_bot_or_top U₁ with rfl | rfl <;>
    rcases Ideal.eq_bot_or_top W₁ with rfl | rfl <;>
    rcases Ideal.eq_bot_or_top U₂ with rfl | rfl <;>
    rcases Ideal.eq_bot_or_top W₂ with rfl | rfl <;>
    try simp_all
    all_goals exact absurd h2.inf_eq_bot (by simp)

theorem linearEquiv_self_apply (g : K ≃ₗ[K] K) (x : K) : g x = x * g 1 := by
  rw [← smul_eq_mul, ← map_smul, smul_eq_mul, mul_one]

theorem iso_pairRep_iff (a b a' b' : K) (h : (a, b) ≠ 0) (h' : (a', b') ≠ 0) :
    Iso (pairRep a) (pairRep b) (pairRep a') (pairRep b') ↔
      mk K (a, b) h = mk K (a', b') h' := by
  rw [mk_eq_mk_iff']
  constructor
  · rintro ⟨g₁, g₂, hA, hB⟩
    have e1 := LinearMap.congr_fun hA 1
    have e2 := LinearMap.congr_fun hB 1
    simp only [LinearMap.comp_apply, pairRep, LinearMap.smul_apply, LinearMap.id_apply,
      LinearEquiv.coe_coe, smul_eq_mul, mul_one] at e1 e2
    rw [linearEquiv_self_apply g₂] at e1 e2
    have c1 : g₁ 1 ≠ 0 := by simp
    have c2 : g₂ 1 ≠ 0 := by simp
    refine ⟨g₁ 1 / g₂ 1, ?_⟩
    ext
    · simp
      field_simp
      linear_combination -e1
    · simp
      field_simp
      linear_combination -e2
  · rintro ⟨u, hu⟩
    simp only [Prod.ext_iff, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at hu
    obtain ⟨rfl, rfl⟩ := hu
    have hu0 : u ≠ 0 := by
      rintro rfl
      exact h (by simp)
    refine ⟨LinearEquiv.refl K K, LinearEquiv.smulOfNeZero K K u⁻¹ (inv_ne_zero hu0), ?_, ?_⟩ <;>
      ext <;> simp [pairRep] <;> field_simp

/-- Dimension (1, 1), over any field: the pair `(a, b)` is indecomposable exactly when it is
not `(0, 0)`, and two nonzero pairs are isomorphic exactly when they give the same point
`(a : b)` of the projective line. So the indecomposables of dimension (1, 1) are the points
of `ℙ¹`. -/
theorem dim_one_one_indecomposables_are_points_of_projective_line :
    (∀ a b : K, Indecomposable (pairRep a) (pairRep b) ↔ (a, b) ≠ 0) ∧
    (∀ (a b a' b' : K) (h : (a, b) ≠ 0) (h' : (a', b') ≠ 0),
      Iso (pairRep a) (pairRep b) (pairRep a') (pairRep b') ↔
        mk K (a, b) h = mk K (a', b') h') :=
  ⟨indecomposable_pairRep_iff, iso_pairRep_iff⟩

/-- Over a finite field with `q` elements, the Kronecker quiver has exactly `q + 1`
isomorphism classes of indecomposable representations of dimension (1, 1). -/
theorem card_dim_one_one_indecomposables [Finite K] :
    Nat.card (Quot (fun x y : {v : K × K // Indecomposable (pairRep v.1) (pairRep v.2)} =>
      Iso (pairRep x.1.1) (pairRep x.1.2) (pairRep y.1.1) (pairRep y.1.2))) =
      Nat.card K + 1 := by
  let f : Quot (fun x y : {v : K × K // Indecomposable (pairRep v.1) (pairRep v.2)} =>
      Iso (pairRep x.1.1) (pairRep x.1.2) (pairRep y.1.1) (pairRep y.1.2)) → Projectivization K (K × K) :=
    Quot.lift (fun x => mk K x.1 ((indecomposable_pairRep_iff _ _).1 x.2))
      (fun x y hxy => (iso_pairRep_iff _ _ _ _ _ _).1 hxy)
  have hf : Function.Bijective f := by
    constructor
    · intro x y hxy
      induction x using Quot.ind
      induction y using Quot.ind
      exact Quot.sound ((iso_pairRep_iff _ _ _ _ _ _).2 hxy)
    · intro p
      induction p using Projectivization.ind with
      | h v hv => exact ⟨Quot.mk _ ⟨v, (indecomposable_pairRep_iff _ _).2 hv⟩, rfl⟩
  rw [Nat.card_eq_of_bijective f hf]
  exact card_of_finrank_two K (K × K) (by simp)

/-- The Tits form of a quiver with `r` arrows `1 → 2`: `q(x) = x₁² + x₂² - r x₁ x₂`. -/
def tits (r x₁ x₂ : ℤ) : ℤ := x₁ ^ 2 + x₂ ^ 2 - r * x₁ * x₂

/-- For the Kronecker quiver (two arrows) the Tits form is the squared gap `(x₁ - x₂)²`:
0 on the square dimension vectors `(n, n)`, 1 on the rectangular ones `(n, n + 1)` and
`(n + 1, n)`, and at least 4 everywhere else. -/
theorem tits_kronecker_eq_sq_gap (x₁ x₂ : ℤ) :
    tits 2 x₁ x₂ = (x₁ - x₂) ^ 2 ∧
    (x₁ = x₂ → tits 2 x₁ x₂ = 0) ∧
    (|x₁ - x₂| = 1 → tits 2 x₁ x₂ = 1) ∧
    (2 ≤ |x₁ - x₂| → 4 ≤ tits 2 x₁ x₂) := by
  have key : tits 2 x₁ x₂ = (x₁ - x₂) ^ 2 := by unfold tits; ring
  refine ⟨key, fun h => by rw [key, h, sub_self]; norm_num, fun h => ?_, fun h => ?_⟩
  · rw [key, ← sq_abs, h]; norm_num
  · rw [key, ← sq_abs]; nlinarith

end Kronecker

open Kronecker

/-! Worked numbers from the card. -/

-- Points of ℙ¹: (p² - 1)/(p - 1) = p + 1, so 3 over F₂, 4 over F₃, 6 over F₅, 8 over F₇.
example : (2 ^ 2 - 1) / (2 - 1) = 3 := by norm_num
example : (3 ^ 2 - 1) / (3 - 1) = 4 := by norm_num
example : (5 ^ 2 - 1) / (5 - 1) = 6 := by norm_num
example : (7 ^ 2 - 1) / (7 - 1) = 8 := by norm_num

-- Three arrows at (1, 1): p² + p + 1 points of the projective plane: 7, 13, 31, 57.
example : (2 ^ 2 + 2 + 1, 3 ^ 2 + 3 + 1, 5 ^ 2 + 5 + 1, 7 ^ 2 + 7 + 1) = (7, 13, 31, 57) := by
  norm_num

-- Tits form values: q(1, 1) = 0, q(1, 2) = q(2, 3) = 1, q(1, 3) = 4; three arrows q(1, 1) = -1.
example : tits 2 1 1 = 0 := by decide
example : tits 2 1 2 = 1 := by decide
example : tits 2 2 3 = 1 := by decide
example : tits 2 1 3 = 4 := by decide
example : tits 3 1 1 = -1 := by decide

-- Monic quadratics x² + c₁x + c₀ with no root: 1 over F₂ (x² + x + 1), 3 over F₃.
example : (Finset.univ.filter
    (fun c : ZMod 2 × ZMod 2 => ∀ x : ZMod 2, x * x + c.1 * x + c.2 ≠ 0)).card = 1 := by
  decide
example : (Finset.univ.filter
    (fun c : ZMod 3 × ZMod 3 => ∀ x : ZMod 3, x * x + c.1 * x + c.2 ≠ 0)).card = 3 := by
  decide

-- Dimension (2, 2): (p + 1) + (p² - p)/2 indecomposables: 4 over F₂, 7 over F₃;
-- with B invertible, p² + p similarity classes: 6 over F₂, 12 over F₃.
example : (2 + 1) + (2 ^ 2 - 2) / 2 = 4 := by norm_num
example : (3 + 1) + (3 ^ 2 - 3) / 2 = 7 := by norm_num
example : (2 ^ 2 + 2, 3 ^ 2 + 3) = (6, 12) := by norm_num

-- Null roots: C δ = 0 for the Kronecker quiver, C = [[2, -2], [-2, 2]], δ = (1, 1),
-- and at the centre of E~8: 2 · 6 = 5 + 4 + 3.
example : (!![2, -2; -2, 2] : Matrix (Fin 2) (Fin 2) ℤ).mulVec ![1, 1] = 0 := by decide
example : (!![2, -2; -2, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 0 := by decide
example : 2 * 6 = 5 + 4 + 3 := by norm_num
-- Three arrows: C = [[2, -3], [-3, 2]] has det -5, indefinite.
example : (!![2, -3; -3, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = -5 := by decide

-- Vibration: K = [[2, -1], [-1, 1]], M = [[1, 0], [0, 0]]; det(tK - sM) at (1 : 1), (1 : 0), (0 : 1).
example : (!![2 - 1, -1; -1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 0 := by decide
example : (!![-1, 0; 0, 0] : Matrix (Fin 2) (Fin 2) ℤ).det = 0 := by decide
example : (!![2, -1; -1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by decide
-- The base change g₂ = [[1, 1], [0, 1]], g₁⁻¹ = [[1, 0], [1, 1]] sends (K, M) to (Id, M).
example : !![(1 : ℤ), 1; 0, 1] * !![2, -1; -1, 1] * !![1, 0; 1, 1] = 1 := by decide
example : !![(1 : ℤ), 1; 0, 1] * !![1, 0; 0, 0] * !![1, 0; 1, 1] = !![1, 0; 0, 0] := by decide

#print axioms pairRep_map_top_le_bot_iff
#print axioms indecomposable_pairRep_iff
#print axioms linearEquiv_self_apply
#print axioms iso_pairRep_iff
#print axioms dim_one_one_indecomposables_are_points_of_projective_line
#print axioms card_dim_one_one_indecomposables
#print axioms tits_kronecker_eq_sq_gap
