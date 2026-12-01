-- Duals in a monoidal category: closing a wire into a loop with a cup, a swap and a cap gives the matrix trace and the dimension in finite-dimensional vector spaces, the loop is cyclic in any symmetric monoidal category with duals, and in sets with pairs only a one-point set has a dual.
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.ZMod.Basic

open CategoryTheory MonoidalCategory

universe u

/-- Helper: the closed loop around `f` evaluated at `1` is the trace of `f`. -/
theorem closed_loop_eq_trace_aux (K : Type u) [Field K] (V : FGModuleCat.{u} K) (f : V ⟶ V) :
    (η_ V Vᘁ ≫ f ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ).hom.hom (1 : K) =
        LinearMap.trace K V f.hom.hom := by
  change contractLeft K V (TensorProduct.comm K V (Module.Dual K V)
    ((f.hom.hom.rTensor (Module.Dual K V)) (coevaluation K V 1))) = _
  rw [coevaluation_apply_one]
  simp [map_sum]
  classical
  rw [LinearMap.trace_eq_matrix_trace K (Module.Basis.ofVectorSpace K V), Matrix.trace]
  simp [LinearMap.toMatrix_apply]

/-- In finite-dimensional vector spaces over a field, with the dual space as the dual object
(the cap applies a reading to a vector, the cup is the sum of each basis vector beside its own
reading), closing the wire of `f : V → V` by the cup, the box `f`, the swap and the cap gives the
number `tr f`, the trace of `f`; closing the bare wire gives the dimension of `V`. -/
theorem closed_loop_eq_trace_and_dim (K : Type u) [Field K] (V : FGModuleCat.{u} K) (f : V ⟶ V) :
    (η_ V Vᘁ ≫ f ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ).hom.hom (1 : K) =
        LinearMap.trace K V f.hom.hom ∧
      (η_ V Vᘁ ≫ 𝟙 V ▷ Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ).hom.hom (1 : K) =
        (Module.finrank K V : K) := by
  refine ⟨closed_loop_eq_trace_aux K V f, ?_⟩
  rw [closed_loop_eq_trace_aux K V (𝟙 V)]
  exact LinearMap.trace_id K V

/-- The trace is cyclic: in a symmetric monoidal category in which `A` and `B` have duals, for
`f : A → B` and `g : B → A` the closed loop around `g ∘ f` on `A` equals the closed loop around
`f ∘ g` on `B`, as arrows from the unit object to itself. -/
theorem closed_loop_cyclic {C : Type*} [Category C] [MonoidalCategory C] [SymmetricCategory C]
    {A B : C} [HasRightDual A] [HasRightDual B] (f : A ⟶ B) (g : B ⟶ A) :
    η_ A Aᘁ ≫ (f ≫ g) ▷ Aᘁ ≫ (β_ A Aᘁ).hom ≫ ε_ A Aᘁ =
      η_ B Bᘁ ≫ (g ≫ f) ▷ Bᘁ ≫ (β_ B Bᘁ).hom ≫ ε_ B Bᘁ := by
  rw [comp_whiskerRight, comp_whiskerRight, Category.assoc, ← Category.assoc (η_ A Aᘁ),
    ← coevaluation_comp_rightAdjointMate, Category.assoc, whisker_exchange_assoc,
    BraidedCategory.braiding_naturality_right_assoc, rightAdjointMate_comp_evaluation,
    ← BraidedCategory.braiding_naturality_left_assoc, Category.assoc]

/-- In sets with pairs as the side-by-side product and a one-point set as the unit, a set `A`
has a dual (some set `A*` with a cup and a cap obeying the zigzag identities) exactly when `A`
has one point. -/
theorem sets_have_dual_iff_one_point (A : Type u) :
    (∃ B : Type u, Nonempty (ExactPairing A B)) ↔ Nonempty (Unique A) := by
  constructor
  · rintro ⟨B, ⟨P⟩⟩
    have h : ∀ a : A, (ConcreteCategory.hom (η_ A B) PUnit.unit).1 = a := by
      intro a
      have e := ConcreteCategory.congr_hom (ExactPairing.evaluation_coevaluation A B)
        ((PUnit.unit, a) : PUnit.{u + 1} × A)
      exact congrArg (fun p : A × PUnit.{u + 1} => p.1) e
    exact ⟨⟨⟨_⟩, fun a => (h a).symm⟩⟩
  · rintro ⟨hA⟩
    refine ⟨A, ⟨{ coevaluation' := TypeCat.ofHom (fun _ => (default, default)),
                  evaluation' := TypeCat.ofHom (fun _ => PUnit.unit)
                  coevaluation_evaluation' := ?_, evaluation_coevaluation' := ?_ }⟩⟩
    all_goals (ext ⟨x, y⟩; exact Subsingleton.elim (α := A) _ _)

-- The loop around f with rows (2, 1), (0, 3) on R^2: the diagonal sum is 2 + 3 = 5.
example : Matrix.trace !![(2 : ℤ), 1; 0, 3] = 5 := by decide

-- In the basis (1, 2), (0, 1), with readings (1, 0), (-2, 1), the diagonal is 4 and 1.
example : !![(1 : ℤ), 0; -2, 1] * !![1, 0; 2, 1] = 1 ∧
    !![(1 : ℤ), 0; -2, 1] * !![2, 1; 0, 3] * !![1, 0; 2, 1] = !![4, 1; -2, 1] := by decide

-- By determinants: 1 + det f - det(I - f) = 1 + 6 - 2 = 5.
example : (1 : ℤ) + (!![(2 : ℤ), 1; 0, 3]).det - (1 - !![(2 : ℤ), 1; 0, 3]).det = 5 := by decide

-- The bare wire on R^2 closes to 2.
example : Matrix.trace (1 : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by decide

-- Cyclic: with g rows (1, 1), (1, 0), tr(f g) = tr(g f) = 3, though tr f * tr g = 5.
example : Matrix.trace (!![(2 : ℤ), 1; 0, 3] * !![1, 1; 1, 0]) = 3 ∧
    Matrix.trace (!![(1 : ℤ), 1; 1, 0] * !![2, 1; 0, 3]) = 3 := by decide

-- Cyclic across sizes: tr(Q P) on R^2 = tr(P Q) on R^3 = 6.
example : Matrix.trace (!![(1 : ℤ), 1, 0; 0, 1, 2] * !![(1 : ℤ), 0; 2, 1; 0, 1]) = 6 ∧
    Matrix.trace (!![(1 : ℤ), 0; 2, 1; 0, 1] * !![(1 : ℤ), 1, 0; 0, 1, 2]) = 6 := by decide

-- Side by side: tr(f ⊗ g) = 5 = 5 * 1.
example : Matrix.trace (Matrix.kroneckerMap (· * ·) !![(2 : ℤ), 1; 0, 3] !![1, 1; 1, 0]) = 5 := by
  decide

-- Super (2 | 3): each even basis vector gives +1, each odd one -1, so the loop is 2 - 3 = -1.
example : ([0, 0, 1, 1, 1].map (fun p : ℕ => (-1 : ℤ) ^ p)).sum = -1 := by decide

-- Super (2 | 3) ⊗ (2 | 3): 25 basis pairs, 13 even and 12 odd, loop 1 = (-1) * (-1).
example : ((List.product [0, 0, 1, 1, 1] [0, 0, 1, 1, 1]).map
    (fun pq : ℕ × ℕ => (-1 : ℤ) ^ (pq.1 + pq.2))).sum = 1 := by decide

-- Over F2 the bare wire on F2^2 closes to 1 + 1 = 0.
example : Matrix.trace (1 : Matrix (Fin 2) (Fin 2) (ZMod 2)) = 0 := by decide

-- Over F2, 6 of the 16 tables 2 x 2 are invertible: one dual pairing for each.
example : (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 2) => M.det ≠ 0)).card = 6 := by
  decide

#print axioms closed_loop_eq_trace_aux
#print axioms closed_loop_eq_trace_and_dim
#print axioms closed_loop_cyclic
#print axioms sets_have_dual_iff_one_point
