-- Braided monoidal categories: in every braided monoidal category the hexagon laws force the Yang-Baxter equation, and the 4 x 4 braid-form R-matrix satisfies the braid relation for every nonzero q, has inverse R - (q - 1/q) id, and squares to the identity exactly when q^2 = 1.
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

open CategoryTheory MonoidalCategory BraidedCategory Matrix

universe v u

/-- **The hexagons force Yang-Baxter.** In any braided monoidal category (a monoidal category
with a natural invertible swap `β_ A B : A ⊗ B ≅ B ⊗ A` obeying the two hexagon laws), for any
three objects `A`, `B`, `C` the two ways of reversing `A ⊗ B ⊗ C` by three crossings agree, with
every bracket move `α` kept: cross `A, B`, then `A, C`, then `B, C` equals cross `B, C`, then
`A, C`, then `A, B`. With `A = B = C = V` and `R = β_ V V` this is
`R₁₂ R₂₃ R₁₂ = R₂₃ R₁₂ R₂₃`. -/
theorem hexagons_force_yang_baxter {𝒞 : Type u} [Category.{v} 𝒞] [MonoidalCategory 𝒞]
    [BraidedCategory 𝒞] (A B C : 𝒞) :
    (α_ A B C).inv ≫ (β_ A B).hom ▷ C ≫ (α_ B A C).hom ≫
      B ◁ (β_ A C).hom ≫ (α_ B C A).inv ≫ (β_ B C).hom ▷ A ≫ (α_ C B A).hom =
    A ◁ (β_ B C).hom ≫ (α_ A C B).inv ≫ (β_ A C).hom ▷ B ≫
      (α_ C A B).hom ≫ C ◁ (β_ A B).hom := by
  exact yang_baxter A B C

/-- The braid-form R-matrix of `U_q(sl₂)` on `V ⊗ V`, `V = K²`, with basis words
`11, 12, 21, 22` (the pair `(a, b)` is the word `ab`, letter `1` being index `0`):
rows `(q, 0, 0, 0)`, `(0, q - 1/q, 1, 0)`, `(0, 1, 0, 0)`, `(0, 0, 0, q)`. -/
def braidR {K : Type*} [Field K] (q : K) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![q, 0, 0, 0; 0, q - q⁻¹, 1, 0; 0, 1, 0, 0; 0, 0, 0, q]

/-- `R₁₂ = R ⊗ id`: `R` acting on letters 1 and 2 of a three-letter word `(a, b, c)`. -/
def r12 {α : Type*} [CommRing α] (R : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) α) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) α :=
  Matrix.reindex (Equiv.prodAssoc _ _ _) (Equiv.prodAssoc _ _ _)
    (Matrix.kronecker R (1 : Matrix (Fin 2) (Fin 2) α))

/-- `R₂₃ = id ⊗ R`: `R` acting on letters 2 and 3 of a three-letter word `(a, b, c)`. -/
def r23 {α : Type*} [CommRing α] (R : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) α) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) α :=
  Matrix.kronecker (1 : Matrix (Fin 2) (Fin 2) α) R

set_option maxHeartbeats 4000000 in
/-- Helper: the braid relation for `braidR q`, checked entry by entry on all 64 entries. -/
theorem braidR_braid_relation_aux {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    r12 (braidR q) * r23 (braidR q) * r12 (braidR q) =
      r23 (braidR q) * r12 (braidR q) * r23 (braidR q) := by
  ext ⟨a, b, c⟩ ⟨d, e, f⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e <;> fin_cases f <;>
    simp [r12, r23, braidR, finProdFinEquiv, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.one_apply, Matrix.kroneckerMap_apply] <;> field_simp <;> ring

/-- **The example satisfies the braid relation for every nonzero `q`.** For the 4 x 4
braid-form R-matrix with nonzero parameter `q`, the two 8 x 8 products agree:
`R₁₂ R₂₃ R₁₂ = R₂₃ R₁₂ R₂₃`. -/
theorem braidR_braid_relation {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    r12 (braidR q) * r23 (braidR q) * r12 (braidR q) =
      r23 (braidR q) * r12 (braidR q) * r23 (braidR q) := by
  exact braidR_braid_relation_aux q hq

/-- **Braided, not symmetric, unless `q² = 1`.** For nonzero `q`, the under-crossing is
`R⁻¹ = R - (q - 1/q) id`, and crossing twice is the identity, `R² = id`, exactly when
`q² = 1` (that is, `q = 1` or `q = -1`); at `q = 2` the eigenvalues of `R²` are 4 and 1/4. -/
theorem braidR_inverse_and_sq_eq_one_iff {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    braidR q * (braidR q - (q - q⁻¹) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K)) = 1 ∧
      (braidR q * braidR q = 1 ↔ q ^ 2 = 1) := by
  have h1 : braidR q *
      (braidR q - (q - q⁻¹) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K)) = 1 := by
    ext ⟨a, b⟩ ⟨c, d⟩
    fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
      simp [braidR, finProdFinEquiv, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        Matrix.one_apply, hq]
  refine ⟨h1, ?_, ?_⟩
  · intro h
    have := congrFun (congrFun h (0, 0)) (0, 0)
    simpa [braidR, finProdFinEquiv, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      sq] using this
  · intro h
    have hinv : q⁻¹ = q := by
      field_simp
      exact h.symm
    rw [hinv, sub_self, zero_smul, sub_zero] at h1
    exact h1

/-- `2 R` at `q = 2`, which has whole-number entries: rows `(4, 0, 0, 0)`, `(0, 3, 2, 0)`,
`(0, 2, 0, 0)`, `(0, 0, 0, 4)`. -/
def twoR : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![4, 0, 0, 0; 0, 3, 2, 0; 0, 2, 0, 0; 0, 0, 0, 4]

/-- The super swap `S`: the plain swap with a minus sign on the word `22`. -/
def superSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, -1]

/-- The plain swap `P`: the words `12` and `21` change places. -/
def plainSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℤ :=
  Matrix.reindex finProdFinEquiv.symm finProdFinEquiv.symm
    !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]

-- At q = 2: q - 1/q = 3/2, and 2 R is the whole-number matrix twoR.
example : (2 : ℚ) - 2⁻¹ = 3 / 2 := by norm_num
example : (2 : ℚ) • braidR (2 : ℚ) = twoR.map (Int.cast) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [braidR, twoR, finProdFinEquiv]
-- The braid relation at q = 2 on all 64 entries (both sides scaled by 2^3 = 8).
example : r12 twoR * r23 twoR * r12 twoR = r23 twoR * r12 twoR * r23 twoR := by decide
-- R^2 is not the identity: (2R)^2 = 4 R^2 is not 4 id, and R^2 sends 11 to 4 times 11.
example : twoR * twoR ≠ 4 := by decide
example : (twoR * twoR) (0, 0) (0, 0) = 4 * 4 := by decide
-- Trace and determinant of R^2: 49/4 and 16, so those of (2R)^2 = 4 R^2 are 4 * 49/4 and 4^4 * 16.
example : (twoR * twoR).trace = 49 := by decide
example : (twoR * twoR).det = 4 ^ 4 * 16 := by decide
example : (3 * 4 + 1 / 4 : ℚ) = 49 / 4 ∧ (4 * 4 * 4 * (1 / 4) : ℚ) = 16 := by norm_num
-- Under-crossing on 11 at q = 2: 2 - 3/2 = 1/2.
example : (2 : ℚ) - 3 / 2 = 1 / 2 := by norm_num
-- At q = 1, R is the plain swap, and the plain swap squares to the identity.
example : braidR (1 : ℚ) = plainSwap.map (Int.cast) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [braidR, plainSwap, finProdFinEquiv]
example : plainSwap * plainSwap = 1 := by decide
-- The super swap: braid relation on all 64 entries, S^2 = id, yet S is not the plain swap.
example : r12 superSwap * r23 superSwap * r12 superSwap =
    r23 superSwap * r12 superSwap * r23 superSwap := by decide
example : superSwap * superSwap = 1 ∧ superSwap ≠ plainSwap := by decide

#print axioms braidR_braid_relation_aux
#print axioms hexagons_force_yang_baxter
#print axioms braidR_braid_relation
#print axioms braidR_inverse_and_sq_eq_one_iff
