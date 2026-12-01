-- Sheaves on a site: on any site, the plus construction makes every presheaf of sets separated, makes a separated presheaf a sheaf, and done twice gives a sheaf that is left adjoint to forgetting the sheaf condition.
import Mathlib.CategoryTheory.Sites.ConcreteSheafification
import Mathlib.CategoryTheory.Sites.SheafOfTypes
import Mathlib.Data.Fintype.Pi

open CategoryTheory

universe u

variable {C : Type u} [SmallCategory C] (J : GrothendieckTopology C)

/-- Sheafification on a site `(C, J)`, for presheaves of sets: applying the plus construction
twice to any presheaf `P` gives a sheaf, meaning every matching family on every covering sieve
has exactly one amalgamation; and sending `P` to this sheaf is left adjoint to forgetting the
sheaf condition, the one-for-one, natural match `Hom(aP, F) ≅ Hom(P, iF)` being composition
with the unit `η : P → P⁺⁺`. -/
theorem plus_twice_is_sheaf_and_left_adjoint_to_forgetting :
    (∀ P : Cᵒᵖ ⥤ Type u, Presieve.IsSheaf J (J.plusObj (J.plusObj P))) ∧
      ∃ adj : plusPlusSheaf J (Type u) ⊣ sheafToPresheaf J (Type u),
        ∀ (P : Cᵒᵖ ⥤ Type u) (F : Sheaf J (Type u))
          (ψ : (plusPlusSheaf J (Type u)).obj P ⟶ F),
          adj.homEquiv P F ψ = J.toSheafify P ≫ ψ.hom := by
  refine ⟨fun P => (isSheaf_iff_isSheaf_of_type J _).mp (GrothendieckTopology.Plus.isSheaf_plus_plus J P),
    plusPlusAdjunction J (Type u), fun P F ψ => rfl⟩

/-- After one pass of the plus construction, every presheaf of sets is separated: on every
covering sieve, a matching family has at most one amalgamation. -/
theorem plus_is_separated (P : Cᵒᵖ ⥤ Type u) :
    Presieve.IsSeparated J (J.plusObj P) := by
  intro X S hS x t₁ t₂ h₁ h₂
  refine GrothendieckTopology.Plus.sep (J := J) P ⟨S, hS⟩ t₁ t₂ (fun I => ?_)
  exact (h₁ I.f I.hf).trans (h₂ I.f I.hf).symm

/-- A second pass turns a separated presheaf into a sheaf: if `P` is separated for `J`, then
`P⁺` is a sheaf for `J`. -/
theorem plus_of_separated_is_sheaf (P : Cᵒᵖ ⥤ Type u) (hP : Presieve.IsSeparated J P) :
    Presieve.IsSheaf J (J.plusObj P) := by
  rw [← isSheaf_iff_isSheaf_of_type]
  refine GrothendieckTopology.Plus.isSheaf_of_sep (J := J) P (fun X S x y h => ?_)
  exact (hP S.1 S.2).ext (fun Y f hf => h ⟨Y, f, hf⟩)

-- The card's whole-number worked examples on the discrete space {a, b}.
-- A free bit at each of two points: 2 × 2 = 4 sections of aP over {a, b}.
example : Fintype.card (Fin 2 → Fin 2) = 4 := by decide
-- Maps P → F: 2 bits, 6 places each; maps aP → F: 2^2 × 3^2; both are 36.
example : Fintype.card (Fin 2 → Fin 6) = 36 := by decide
example : (6 : ℕ) ^ 2 = 2 ^ 2 * 3 ^ 2 := by decide
-- Products: a(P × Q) over {a, b} has 6^2 = 36 sections, and aP × aQ has 4 × 9 = 36.
example : (6 : ℕ) ^ 2 = 4 * 9 := by decide
-- Try it: three points give 2^3 = 8; values Z/3 on two points give 3^2 = 9.
example : Fintype.card (Fin 3 → Fin 2) = 8 := by decide
example : Fintype.card (Fin 2 → Fin 3) = 9 := by decide

#print axioms plus_twice_is_sheaf_and_left_adjoint_to_forgetting
#print axioms plus_is_separated
#print axioms plus_of_separated_is_sheaf
