-- Quasi-categories: the nerve of a category fills every inner horn exactly once, its homotopy category is the category again, and the nerve of 0 < 1 < 2 is not a Kan complex.
import Mathlib.AlgebraicTopology.Quasicategory.Nerve
import Mathlib.AlgebraicTopology.SimplicialSet.NerveAdjunction
import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.Order.Fin.Basic
import Mathlib.Data.Fintype.Pi

universe v u

open CategoryTheory SSet
open scoped Simplicial

/-- Helper: the two edges of an outer horn `Λ[2, 0]` in `N(0<1<2)`, as a family of edges: the
face opposite vertex 1 is `0 ≤ 0` and the face opposite vertex 2 is `0 ≤ 1`. -/
def outerHornEdges (j : Fin 3) (_ : j ≠ 0) : Δ[1] ⟶ nerve (Fin 3) :=
  SSet.yonedaEquiv.symm
    (if j = 1 then ComposableArrows.mk₁ (homOfLE (le_refl (0 : Fin 3)))
      else ComposableArrows.mk₁ (homOfLE (show (0 : Fin 3) ≤ 1 by decide)))

#print axioms outerHornEdges

/-- Helper: the two edges share their first vertex `0`, so they glue to a map `Λ[2, 0] ⟶ N(Fin 3)`. -/
theorem outerHornEdges_isCompatible : horn.IsCompatible outerHornEdges := by
  rw [horn.isCompatible_iff]
  intro j k hj hk hjk
  apply SSet.yonedaEquiv.injective
  rw [stdSimplex.yonedaEquiv_δ_comp, stdSimplex.yonedaEquiv_δ_comp]
  fin_cases j <;> fin_cases k <;>
    first
    | (exfalso; revert hj hk hjk; decide)
    | (ext x; fin_cases x; rfl)

#print axioms outerHornEdges_isCompatible

/-- The nerve of any category fills every inner horn exactly once: for `0 < i < n`, every map
from the horn `Λ[n, i]` into `N(C)` extends to exactly one `n`-simplex `Δ[n] ⟶ N(C)`.
In particular the nerve is a quasi-category, and composing is filling an inner horn. -/
theorem nerve_fills_each_inner_horn_exactly_once {C : Type u} [Category.{v} C]
    {n : ℕ} {i : Fin (n + 1)} (h0 : 0 < i) (hn : i < Fin.last n)
    (σ₀ : (Λ[n, i] : SSet) ⟶ nerve C) :
    ∃! σ : Δ[n] ⟶ nerve C, σ₀ = Λ[n, i].ι ≫ σ := by
  obtain ⟨σ, hσ⟩ := Quasicategory.hornFilling h0 hn σ₀
  refine ⟨σ, hσ, fun τ hτ => ?_⟩
  have h : Λ[n, i].ι ≫ τ = Λ[n, i].ι ≫ σ := hτ ▸ hσ
  obtain _ | _ | m := n
  · exact absurd (lt_of_lt_of_le h0 (Fin.le_last i)) (lt_irrefl _)
  · exact absurd hn (by have := Fin.lt_def.mp h0; rw [Fin.lt_def]; simp at this ⊢; omega)
  · -- A simplex of a nerve is fixed by its spine, and the spine lies inside the inner horn.
    apply SSet.yonedaEquiv.injective
    apply (Nerve.strictSegal C).spineInjective
    ext k
    have := congrArg (fun φ => φ.app (Opposite.op ⦋1⦌) ((horn.spineId i h0 hn).arrow k)) h
    simp only [StrictSegal.spineEquiv, Equiv.coe_fn_mk, spine_arrow, yonedaEquiv_naturality]
    rw [yonedaEquiv_comp, yonedaEquiv_comp]
    exact this

/-- The homotopy category of the nerve of a (small) category `C` is `C` itself:
sorting edges of `N(C)` into homotopy classes gives back the category, up to isomorphism. -/
theorem homotopy_category_of_nerve_is_the_category (C : Type u) [Category.{u} C] :
    Nonempty (hoFunctor.obj (nerve C) ≅ Cat.of C) := by
  exact ⟨nerveFunctorCompHoFunctorIso.app (Cat.of C)⟩

/-- The nerve of the order `0 < 1 < 2` is a quasi-category but not a Kan complex:
some outer horn (edges `0 ≤ 1` and `0 ≤ 0`, asking for an edge `1 ≤ 0`) has no filler. -/
theorem nerve_of_three_element_order_not_kan :
    Quasicategory (nerve (Fin 3)) ∧ ¬ KanComplex (nerve (Fin 3)) := by
  refine ⟨inferInstance, fun hK => ?_⟩
  obtain ⟨φ, hφ⟩ := (KanComplex.iff.mp hK) outerHornEdges outerHornEdges_isCompatible
  have h1 := congrArg (fun g : Δ[1] ⟶ nerve (Fin 3) =>
    (SSet.yonedaEquiv g : ComposableArrows (Fin 3) 1).obj 1) (hφ 1 (by decide))
  have h2 := congrArg (fun g : Δ[1] ⟶ nerve (Fin 3) =>
    (SSet.yonedaEquiv g : ComposableArrows (Fin 3) 1).obj 1) (hφ 2 (by decide))
  simp only [stdSimplex.yonedaEquiv_δ_comp, outerHornEdges, Equiv.apply_symm_apply] at h1 h2
  have hle := leOfHom ((SSet.yonedaEquiv φ : ComposableArrows (Fin 3) 2).map
    (homOfLE (show (1 : Fin 3) ≤ 2 by decide)))
  change (SSet.yonedaEquiv φ : ComposableArrows (Fin 3) 2).obj 2 = 0 at h1
  change (SSet.yonedaEquiv φ : ComposableArrows (Fin 3) 2).obj 1 = 1 at h2
  rw [h1, h2] at hle
  exact absurd hle (by decide)

/-! Worked counts from the card, for the order `0 < 1 < 2` (objects `Fin 3`). -/

-- Simplices of `N(0<1<2)` in dimensions 0 to 3 are non-decreasing lists: 3, 6, 10, 15.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => Monotone f)).card = 3 := by decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => Monotone f)).card = 6 := by decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => Monotone f)).card = 10 := by decide
example : (Finset.univ.filter (fun f : Fin 4 → Fin 3 => Monotone f)).card = 15 := by decide

-- Inner 2-horns: composable pairs a ≤ b ≤ c, 10 of them.
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2)).card = 10 := by decide
-- Outer 2-horns at vertex 0: pairs a ≤ b, a ≤ c, 14 of them; 10 fillable (b ≤ c), 4 not.
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2)).card = 14 := by decide
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2 ∧ t.2.1 ≤ t.2.2)).card = 10 := by decide
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2 ∧ ¬ t.2.1 ≤ t.2.2)).card = 4 := by decide
-- The order 0 < 1 < 2 < 3: 20 inner 2-horns, 30 outer at vertex 0, 10 unfillable.
example : (Finset.univ.filter (fun t : Fin 4 × Fin 4 × Fin 4 =>
    t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2)).card = 20 := by decide
example : (Finset.univ.filter (fun t : Fin 4 × Fin 4 × Fin 4 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2)).card = 30 := by decide
example : (Finset.univ.filter (fun t : Fin 4 × Fin 4 × Fin 4 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2 ∧ ¬ t.2.1 ≤ t.2.2)).card = 10 := by decide
-- Closed forms at m = 2 and m = 3: C(m+3, 3) inner, (m+1)(m+2)(2m+3)/6 outer.
example : Nat.choose 5 3 = 10 ∧ 3 * 4 * 7 / 6 = 14 := by decide
example : Nat.choose 6 3 = 20 ∧ 4 * 5 * 9 / 6 = 30 := by decide
-- Outer 2-horns at vertex 0, counted as 3^2 + 2^2 + 1^2.
example : 3 ^ 2 + 2 ^ 2 + 1 ^ 2 = 14 := by norm_num

#print axioms nerve_fills_each_inner_horn_exactly_once
#print axioms homotopy_category_of_nerve_is_the_category
#print axioms nerve_of_three_element_order_not_kan
