-- Universal enveloping algebras: U(g) satisfies xy - yx = [x, y] and every bracket-keeping linear map from g into an associative algebra extends to exactly one algebra map from U(g), commutators and p-th powers of primitive elements are primitive in characteristic p, and the card's sl_2 numbers hold.
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.RingTheory.Bialgebra.Primitive
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation

open Bialgebra Matrix

/-- The universal property of `U(g)`. Let `g` be a Lie algebra over a field `k`. In
`U(g) = T(g) / ⟨xy - yx - [x, y]⟩` the one-letter words satisfy `ι x ι y - ι y ι x = ι [x, y]`.
And for every associative algebra `A` with 1 and every linear map `φ : g → A` with
`φ x φ y - φ y φ x = φ [x, y]`, exactly one algebra map `φ̃ : U(g) → A` has `φ̃ (ι x) = φ x`
for every `x` in `g`. -/
theorem universal_enveloping_algebra_universal_property
    (K L A : Type*) [Field K] [LieRing L] [LieAlgebra K L] [Ring A] [Algebra K A] :
    (∀ x y : L, UniversalEnvelopingAlgebra.ι K x * UniversalEnvelopingAlgebra.ι K y
        - UniversalEnvelopingAlgebra.ι K y * UniversalEnvelopingAlgebra.ι K x
        = UniversalEnvelopingAlgebra.ι K ⁅x, y⁆) ∧
    ∀ φ : L →ₗ[K] A, (∀ x y : L, φ x * φ y - φ y * φ x = φ ⁅x, y⁆) →
      ∃! F : UniversalEnvelopingAlgebra K L →ₐ[K] A,
        ∀ x : L, F (UniversalEnvelopingAlgebra.ι K x) = φ x := by
  let : LieRing (UniversalEnvelopingAlgebra K L) := LieRing.ofAssociativeRing
  let : LieRing A := LieRing.ofAssociativeRing
  refine ⟨fun x y => ?_, ?_⟩
  · have h := (UniversalEnvelopingAlgebra.ι K (L := L)).map_lie x y
    rw [LieRing.of_associative_ring_bracket] at h
    exact h.symm
  intro φ hφ
  let f : L →ₗ⁅K⁆ A :=
    { φ with
      map_lie' := by
        intro x y
        change φ ⁅x, y⁆ = ⁅φ x, φ y⁆
        rw [LieRing.of_associative_ring_bracket]
        exact (hφ x y).symm }
  refine ⟨UniversalEnvelopingAlgebra.lift K f, fun x => ?_, fun F hF => ?_⟩
  · exact UniversalEnvelopingAlgebra.lift_ι_apply K f x
  · rw [← UniversalEnvelopingAlgebra.lift_unique]
    funext x
    exact hF x

/-- In characteristic `p`, `x^p` is primitive whenever `x` is: in a bialgebra over a field of
characteristic `p` (such as `U(g)` over `𝔽_p`), if `Δ(x) = x ⊗ 1 + 1 ⊗ x` and `ε(x) = 0`, then
`Δ(x^p) = x^p ⊗ 1 + 1 ⊗ x^p` and `ε(x^p) = 0`, because the middle binomial coefficients of
`(x ⊗ 1 + 1 ⊗ x)^p` vanish. -/
theorem pow_char_of_primitive_is_primitive
    (K A : Type*) (p : ℕ) [Field K] [Fact p.Prime] [CharP K p] [Ring A] [Bialgebra K A]
    {x : A} (hx : IsPrimitiveElem K x) : IsPrimitiveElem K (x ^ p) := by
  have hp : p.Prime := Fact.out
  have hcast : (p : TensorProduct K A A) = 0 := by
    rw [← map_natCast (algebraMap K (TensorProduct K A A)), CharP.cast_eq_zero, map_zero]
  have hcomm : Commute (TensorProduct.tmul K (1 : A) x) (TensorProduct.tmul K x (1 : A)) := by
    change TensorProduct.tmul K (1 : A) x * TensorProduct.tmul K x (1 : A)
      = TensorProduct.tmul K x (1 : A) * TensorProduct.tmul K (1 : A) x
    simp [Algebra.TensorProduct.tmul_mul_tmul]
  obtain ⟨r, hr⟩ := Commute.exists_add_pow_prime_eq hp hcomm
  refine ⟨?_, ?_⟩
  · rw [Bialgebra.counit_pow, hx.counit_eq_zero, zero_pow hp.ne_zero]
  · rw [Bialgebra.comul_pow, hx.comul_eq_tmul_add_tmul, hr, hcast]
    simp [Algebra.TensorProduct.tmul_pow]

/-- The coproduct keeps the bracket: in a bialgebra over a field `k` (such as `U(g)`), if `x` and
`y` are primitive then so is their commutator `xy - yx`, because the cross terms `x ⊗ y` and
`y ⊗ x` cancel. -/
theorem commutator_of_primitives_is_primitive
    (K A : Type*) [Field K] [Ring A] [Bialgebra K A]
    {x y : A} (hx : IsPrimitiveElem K x) (hy : IsPrimitiveElem K y) :
    IsPrimitiveElem K (x * y - y * x) := by
  exact hx.commutator hy

/-- Middle coefficients of `Δ(e^p)`: `[2]` for `p = 2`, `[3, 3]` for `p = 3`,
`[5, 10, 10, 5]` for `p = 5`, all divisible by `p`. -/
example : (List.range 1).map (fun i => Nat.choose 2 (i + 1)) = [2] ∧
    (List.range 2).map (fun i => Nat.choose 3 (i + 1)) = [3, 3] ∧
    (List.range 4).map (fun i => Nat.choose 5 (i + 1)) = [5, 10, 10, 5] ∧
    (∀ i ∈ Finset.Ioo 0 2, 2 ∣ Nat.choose 2 i) ∧
    (∀ i ∈ Finset.Ioo 0 3, 3 ∣ Nat.choose 3 i) ∧
    (∀ i ∈ Finset.Ioo 0 5, 5 ∣ Nat.choose 5 i) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Sorted monomials `e^a h^b f^c` of length `n = 0, ..., 4` number 1, 3, 6, 10, 15,
which is `(n + 1)(n + 2)/2`; those of degree at most 3 number 20. -/
example : (List.range 5).map (fun n =>
      ((Finset.range (n + 1) ×ˢ Finset.range (n + 1) ×ˢ Finset.range (n + 1)).filter
        (fun t => t.1 + t.2.1 + t.2.2 = n)).card) = [1, 3, 6, 10, 15] ∧
    (List.range 5).map (fun n => (n + 1) * (n + 2) / 2) = [1, 3, 6, 10, 15] ∧
    ((Finset.range 4 ×ˢ Finset.range 4 ×ˢ Finset.range 4).filter
        (fun t => t.1 + t.2.1 + t.2.2 ≤ 3)).card = 20 := by
  refine ⟨by decide, by decide, by decide⟩

/-- One electron: in 2 × 2 matrices `e`, `h`, `f` obey `ef - fe = h`, `he - eh = 2e`,
`hf - fh = -2f`; `e^2 ↦ 0` and `ef ↦ [[1, 0], [0, 0]]`; the Casimir `ef + fe + h^2/2` is `3/2`
times the identity. -/
example :
    let e : Matrix (Fin 2) (Fin 2) ℚ := !![0, 1; 0, 0]
    let h : Matrix (Fin 2) (Fin 2) ℚ := !![1, 0; 0, -1]
    let f : Matrix (Fin 2) (Fin 2) ℚ := !![0, 0; 1, 0]
    e * f - f * e = h ∧ h * e - e * h = 2 • e ∧ h * f - f * h = -2 • f ∧
    e * e = 0 ∧ e * f = !![1, 0; 0, 0] ∧
    e * f + f * e + (1 / 2 : ℚ) • (h * h) = (3 / 2 : ℚ) • (1 : Matrix (Fin 2) (Fin 2) ℚ) := by
  intro e h f
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (ext i j; fin_cases i <;> fin_cases j <;>
      simp [e, h, f, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num)

/-- Two electrons: with `x` acting on `V_1 ⊗ V_1` as `x ⊗ 1 + 1 ⊗ x`, twice the Casimir,
`2C = 2(ef + fe) + h^2`, has trace 24 and satisfies `2C (2C - 8) = 0`, so `C = 4` on three states
and `0` on one; and `Δ(e^2)` sends down-down to 2 times up-up. -/
example :
    let e : Matrix (Fin 2) (Fin 2) ℤ := !![0, 1; 0, 0]
    let h : Matrix (Fin 2) (Fin 2) ℤ := !![1, 0; 0, -1]
    let f : Matrix (Fin 2) (Fin 2) ℤ := !![0, 0; 1, 0]
    let two : Matrix (Fin 2) (Fin 2) ℤ → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
      fun x => kronecker x 1 + kronecker 1 x
    let C2 := 2 * (two e * two f + two f * two e) + two h * two h
    trace C2 = 24 ∧ C2 * (C2 - 8) = 0 ∧ (two e * two e) (0, 0) (1, 1) = 2 := by
  intro e h f two C2
  refine ⟨?_, ?_, ?_⟩ <;> decide

#print axioms universal_enveloping_algebra_universal_property
#print axioms pow_char_of_primitive_is_primitive
#print axioms commutator_of_primitives_is_primitive
