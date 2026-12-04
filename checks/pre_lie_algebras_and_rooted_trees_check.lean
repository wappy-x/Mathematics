-- Pre-Lie algebras: the commutator of a left pre-Lie product is a Lie bracket, and differentiating smooth vector fields along each other on ℝ^n is such a product.
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.NumberTheory.Divisors

open Polynomial
open scoped ContDiff

/-- If the associator `(a, b, c) = (a * b) * c - a * (b * c)` of a product is symmetric in its
first two slots (a left pre-Lie product), then the commutator `[a, b] = a * b - b * a` is a Lie
bracket: it is antisymmetric, and its three cyclic double brackets add to zero (Jacobi). -/
theorem pre_lie_commutator_is_lie_bracket {A : Type*} [LeftPreLieRing A] :
    (∀ a b : A, b * a - a * b = -(a * b - b * a)) ∧
    ∀ a b c : A,
      ((a * b - b * a) * c - c * (a * b - b * a)) +
      ((b * c - c * b) * a - a * (b * c - c * b)) +
      ((c * a - a * c) * b - b * (c * a - a * c)) = 0 := by
  refine ⟨fun a b => by abel, fun a b c => ?_⟩
  have h1 := LeftPreLieRing.assoc_symm a b c
  have h2 := LeftPreLieRing.assoc_symm b c a
  have h3 := LeftPreLieRing.assoc_symm c a b
  simp only [associator_apply] at h1 h2 h3
  simp only [sub_mul, mul_sub]
  rw [← sub_eq_zero] at h1 h2 h3
  calc _ = ((a * b * c - a * (b * c)) - (b * a * c - b * (a * c))) +
        ((b * c * a - b * (c * a)) - (c * b * a - c * (b * a))) +
        ((c * a * b - c * (a * b)) - (a * c * b - a * (c * b))) := by abel
    _ = 0 := by rw [h1, h2, h3]; abel

/-- In any algebra at all (no associativity, no pre-Lie identity), the Jacobi sum of the
commutator equals three differences of associators, each with its first two slots swapped:
`[[a,b],c] + [[b,c],a] + [[c,a],b] = ((a,b,c) - (b,a,c)) + ((b,c,a) - (c,b,a)) + ((c,a,b) - (a,c,b))`. -/
theorem jacobi_sum_eq_swapped_associator_differences {A : Type*} [NonUnitalNonAssocRing A]
    (a b c : A) :
    ((a * b - b * a) * c - c * (a * b - b * a)) +
    ((b * c - c * b) * a - a * (b * c - c * b)) +
    ((c * a - a * c) * b - b * (c * a - a * c)) =
    (associator a b c - associator b a c) + (associator b c a - associator c b a) +
    (associator c a b - associator a c b) := by
  simp only [associator_apply, sub_mul, mul_sub]
  abel

/-- The flat product of vector fields on `ℝ^n`: `(X ▷ Y)(p) = DY_p (X p)`, that is
`X^j ∂_j Y^i`, the derivative of `Y` along `X` in the standard chart. -/
noncomputable def flatProd {n : ℕ} (X Y : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) :=
  fun p => fderiv ℝ Y p (X p)

/-- Differentiating smooth vector fields along each other on `ℝ^n` (the flat connection
`X ▷ Y = X^j ∂_j Y^i`) is left pre-Lie: the associator `(X ▷ Y) ▷ Z - X ▷ (Y ▷ Z)` is unchanged
when `X` and `Y` swap, because mixed partial derivatives commute. -/
theorem flat_connection_is_pre_lie {n : ℕ}
    (X Y Z : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hX : ContDiff ℝ ∞ X) (hY : ContDiff ℝ ∞ Y) (hZ : ContDiff ℝ ∞ Z) :
    flatProd (flatProd X Y) Z - flatProd X (flatProd Y Z) =
      flatProd (flatProd Y X) Z - flatProd Y (flatProd X Z) := by
  have key : ∀ U V : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n),
      ContDiff ℝ ∞ V → ∀ p,
      flatProd U (flatProd V Z) p =
        fderiv ℝ (fderiv ℝ Z) p (U p) (V p) + fderiv ℝ Z p (fderiv ℝ V p (U p)) := by
    intro U V hV p
    have hZd : DifferentiableAt ℝ (fderiv ℝ Z) p :=
      ((hZ.fderiv_right (m := 1) (by simp)).differentiable (by simp)) p
    have hVd : DifferentiableAt ℝ V p := (hV.differentiable (by simp)) p
    have : flatProd V Z = fun q => fderiv ℝ Z q (V q) := rfl
    simp only [flatProd] at this ⊢
    rw [this, fderiv_clm_apply hZd hVd]
    simp only [add_apply, ContinuousLinearMap.coe_comp,
      Function.comp_apply, ContinuousLinearMap.flip_apply]
    abel
  have hsymm : ∀ p, IsSymmSndFDerivAt ℝ Z p := fun p =>
    (hZ.contDiffAt).isSymmSndFDerivAt (by simp)
  funext p
  simp only [Pi.sub_apply]
  rw [key X Y hY p, key Y X hX p, hsymm p (X p) (Y p)]
  simp only [flatProd]
  abel

-- Worked numbers on the line, where (f d/dx) ▷ (g d/dx) = f g' d/dx.
-- f = x^2, g = x^3: f ▷ g = 3x^4.
example : (X ^ 2 : ℤ[X]) * derivative (X ^ 3) = 3 * X ^ 4 := by simp; ring
-- g ▷ f = 2x^4.
example : (X ^ 3 : ℤ[X]) * derivative (X ^ 2) = 2 * X ^ 4 := by simp; ring
-- The commutator [f, g] = x^4.
example : (X ^ 2 : ℤ[X]) * derivative (X ^ 3) - X ^ 3 * derivative (X ^ 2) = X ^ 4 := by simp; ring
-- With h = 1 + x^4: the associator (f, g, h) = -12x^7.
example : (X ^ 2 : ℤ[X]) * derivative (X ^ 3) * derivative (1 + X ^ 4)
    - X ^ 2 * derivative (X ^ 3 * derivative (1 + X ^ 4)) = -12 * X ^ 7 := by simp [derivative_mul]; ring
-- The associator (g, f, h) = -12x^7, the same.
example : (X ^ 3 : ℤ[X]) * derivative (X ^ 2) * derivative (1 + X ^ 4)
    - X ^ 3 * derivative (X ^ 2 * derivative (1 + X ^ 4)) = -12 * X ^ 7 := by simp [derivative_mul]; ring
-- What breaks: the product f g'' is not pre-Lie; its commutator's Jacobi sum for 1, x^2, x^3 is -24x.
example :
    let br : ℤ[X] → ℤ[X] → ℤ[X] := fun p q =>
      p * derivative (derivative q) - q * derivative (derivative p)
    br (br 1 (X ^ 2)) (X ^ 3) + br (br (X ^ 2) (X ^ 3)) 1 + br (br (X ^ 3) 1) (X ^ 2) = -24 * X := by
  intro br
  simp only [br]
  simp [derivative_mul]; ring

/-- Cayley's recurrence for the number `r_n` of rooted trees with `n` vertices, as on the card:
`r_1 = 1` and `r_(m+1) = (1/m) Σ_{k=1}^{m} (Σ_{d ∣ k} d r_d) r_(m-k+1)`.
`cayleyCounts N` is the list `[r_1, ..., r_N]`. -/
def cayleyCounts : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | (m + 2) =>
    let l := cayleyCounts (m + 1)
    let r : ℕ → ℕ := fun d => l.getD (d - 1) 0
    l ++ [(∑ k ∈ Finset.Icc 1 (m + 1), (∑ d ∈ k.divisors, d * r d) * r (m + 1 - k + 1)) / (m + 1)]

-- Cayley's recurrence gives 1, 1, 2, 4, 9, 20 for 1 to 6 vertices.
example : cayleyCounts 6 = [1, 1, 2, 4, 9, 20] := by decide
-- Their total, 37, is the number of Runge-Kutta order conditions for order 6.
example : (cayleyCounts 6).sum = 37 := by decide

#print axioms pre_lie_commutator_is_lie_bracket
#print axioms jacobi_sum_eq_swapped_associator_differences
#print axioms flat_connection_is_pre_lie
