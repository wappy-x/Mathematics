-- 2-categories: natural transformations obey the interchange law, and spans of finite sets compose by pullback, multiplying their count matrices and associating up to a leg-preserving bijection.
import Mathlib.CategoryTheory.Functor.Category
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Fintype.Prod

open CategoryTheory

universe v₁ v₂ v₃ u₁ u₂ u₃

/-! ## The 2-category of categories: the interchange law

Card notation: `α' · α` (vertical, stacked) is Mathlib's `α ≫ α'`, and `β * α`
(horizontal, side by side, from `h ∘ f` to `h' ∘ g`) is Mathlib's `α ◫ β : f ⋙ h ⟶ g ⋙ h'`,
whose component at `x` is `h'(α_x) ∘ β_{f(x)}` (`NatTrans.hcomp_app`). -/

section Cat

variable {A : Type u₁} [Category.{v₁} A] {B : Type u₂} [Category.{v₂} B]
  {C : Type u₃} [Category.{v₃} C]

/-- Interchange law for natural transformations: for `α : f ⇒ g`, `α' : g ⇒ g'` between functors
`A → B`, and `β : h ⇒ h'`, `β' : h' ⇒ h''` between functors `B → C`, stacking each column first
and then joining the columns gives the same 2-cell as joining each row first and then stacking:
`(β' · β) * (α' · α) = (β' * α') · (β * α)`. -/
theorem interchange_law {f g g' : A ⥤ B} {h h' h'' : B ⥤ C}
    (α : f ⟶ g) (α' : g ⟶ g') (β : h ⟶ h') (β' : h' ⟶ h'') :
    (α ≫ α') ◫ (β ≫ β') = (α ◫ β) ≫ (α' ◫ β') := by
  ext x
  simp [NatTrans.hcomp_app]

end Cat

/-! ## Spans of finite sets

A span from `X` to `Y` is an apex `S` with legs `σ : S → X` and `τ : S → Y`. Its count matrix
has entry `M_S(x, y)` = the number of apex points with `σ = x` and `τ = y`. Spans `S : X → Y` and
`T : Y → Z` compose by pullback: the apex of `S;T` is `{(s, t) : τ(s) = σ(t)}`. -/

section Spans

/-- The count matrix of a span `X ← S → Y`: entry `(x, y)` counts apex points over `x` and `y`. -/
def countMatrix {S X Y : Type*} [Fintype S] [DecidableEq X] [DecidableEq Y]
    (σ : S → X) (τ : S → Y) : Matrix X Y ℕ :=
  fun x y => Fintype.card {s : S // σ s = x ∧ τ s = y}

/-- Composing spans of finite sets by pullback multiplies their count matrices:
`M_{S;T}(x, z) = ∑_y M_S(x, y) M_T(y, z)`, that is `M_{S;T} = M_S M_T`. -/
theorem span_composite_count_matrix {X Y Z S T : Type*} [Fintype S] [Fintype T] [Fintype Y]
    [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    (σ : S → X) (τ : S → Y) (σ' : T → Y) (τ' : T → Z) :
    countMatrix (fun p : {p : S × T // τ p.1 = σ' p.2} => σ p.1.1) (fun p => τ' p.1.2) =
      countMatrix σ τ * countMatrix σ' τ' := by
  ext x z
  simp only [countMatrix, Matrix.mul_apply]
  rw [show (∑ y, Fintype.card {s : S // σ s = x ∧ τ s = y} *
      Fintype.card {t : T // σ' t = y ∧ τ' t = z}) =
      Fintype.card (Σ y, {s : S // σ s = x ∧ τ s = y} × {t : T // σ' t = y ∧ τ' t = z}) by
    simp [Fintype.card_sigma, Fintype.card_prod]]
  exact Fintype.card_congr
    { toFun := fun q => ⟨τ q.1.1.1, ⟨q.1.1.1, q.2.1, rfl⟩, ⟨q.1.1.2, q.1.2.symm, q.2.2⟩⟩
      invFun := fun r => ⟨⟨(r.2.1.1, r.2.2.1), r.2.1.2.2.trans r.2.2.2.1.symm⟩,
        r.2.1.2.1, r.2.2.2.2⟩
      left_inv := by rintro ⟨⟨⟨s, t⟩, h⟩, hx, hz⟩; rfl
      right_inv := by rintro ⟨y, ⟨s, hs1, rfl⟩, ⟨t, ht1, ht2⟩⟩; rfl }

/-- Spans compose associatively up to a chosen invertible 2-cell: the apexes of `(S;T);U` and
`S;(T;U)` (points `((s, t), u)` and `(s, (t, u))`) are matched one for one by a bijection that
keeps both legs, the associator `((s, t), u) ↦ (s, (t, u))`. -/
theorem span_associator {X Y Z W S T U : Type*}
    (σ : S → X) (τ : S → Y) (σ' : T → Y) (τ' : T → Z) (σ'' : U → Z) (τ'' : U → W) :
    ∃ e : {q : {p : S × T // τ p.1 = σ' p.2} × U // τ' q.1.1.2 = σ'' q.2} ≃
        {q : S × {p : T × U // τ' p.1 = σ'' p.2} // τ q.1 = σ' q.2.1.1},
      ∀ q, (e q).1.1 = q.1.1.1.1 ∧ (e q).1.2.1.1 = q.1.1.1.2 ∧ (e q).1.2.1.2 = q.1.2 ∧
        σ (e q).1.1 = σ q.1.1.1.1 ∧ τ'' (e q).1.2.1.2 = τ'' q.1.2 := by
  refine ⟨
    { toFun := fun q => ⟨⟨q.1.1.1.1, ⟨⟨q.1.1.1.2, q.1.2⟩, q.2⟩⟩, q.1.1.2⟩
      invFun := fun q => ⟨⟨⟨⟨q.1.1, q.1.2.1.1⟩, q.2⟩, q.1.2.1.2⟩, q.1.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }, ?_⟩
  intro q
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end Spans

/-! ## The card's span STEP: the machine "has a b appeared?"

States 1, 2 are `0, 1 : Fin 2`. The 4 moves: a at 1 (1 → 1), b at 1 (1 → 2), a at 2 (2 → 2),
b at 2 (2 → 2). -/

/-- The "from" leg of STEP. -/
def stepFrom : Fin 4 → Fin 2 := ![0, 0, 1, 1]
/-- The "to" leg of STEP. -/
def stepTo : Fin 4 → Fin 2 := ![0, 1, 1, 1]

-- STEP has count matrix with rows (1, 1), (0, 2).
example : countMatrix stepFrom stepTo = !![1, 1; 0, 2] := by decide
-- STEP;STEP by pullback has an apex of 8 points ...
example : Fintype.card {p : Fin 4 × Fin 4 // stepTo p.1 = stepFrom p.2} = 8 := by decide
-- ... and count matrix with rows (1, 3), (0, 4).
example : countMatrix (fun p : {p : Fin 4 × Fin 4 // stepTo p.1 = stepFrom p.2} => stepFrom p.1.1)
    (fun p => stepTo p.1.2) = !![1, 3; 0, 4] := by decide
-- The matrix square and the matrix cube (16 three-move runs).
example : (!![1, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℕ) * !![1, 1; 0, 2] = !![1, 3; 0, 4] := by decide
example : (!![1, 3; 0, 4] : Matrix (Fin 2) (Fin 2) ℕ) * !![1, 1; 0, 2] = !![1, 7; 0, 8] := by decide
-- Plain product with no matching: 16 points, not 8.
example : Fintype.card (Fin 4 × Fin 4) = 16 := by decide

#print axioms interchange_law
#print axioms span_composite_count_matrix
#print axioms span_associator
