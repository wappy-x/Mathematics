-- Tori: the characters of the split torus G_m^n over a field are exactly the monomials t^m, one for each m in Z^n, its cocharacters are Z^n paired with the characters by the dot product, and maps of diagonalisable groups match maps of their character groups with arrows reversed.
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open LaurentPolynomial

/-! The split torus `G_m^n` over a field `k` has coordinate ring the Laurent polynomials
`k[t_1^{±1}, ..., t_n^{±1}] = k[ℤ^n]` (`AddMonoidAlgebra k (Fin n → ℤ)`), with the group law
recorded by the comultiplication `t^m ↦ t^m ⊗ t^m`; the multiplicative group `G_m` has coordinate
ring `k[s, 1/s]` (`LaurentPolynomial k`, with `s = T 1`).  A homomorphism of algebraic groups
`T → G_m` is a bialgebra map `k[s, 1/s] → k[T]` the other way, determined by where it sends `s`. -/

/-- Integer vectors `a ∈ ℤ^n` are the additive maps `ℤ^n → ℤ`, via `m ↦ m ⬝ᵥ a`. -/
def intVecEquivAddHom (n : ℕ) : (Fin n → ℤ) ≃ ((Fin n → ℤ) →+ ℤ) where
  toFun a := ⟨⟨fun m => m ⬝ᵥ a, by simp⟩, fun x y => by simp [add_dotProduct]⟩
  invFun f i := f (Pi.single i 1)
  left_inv a := by funext i; simp [single_dotProduct]
  right_inv f := by
    ext i
    simp [single_dotProduct]

theorem intVecEquivAddHom_apply (n : ℕ) (a m : Fin n → ℤ) :
    intVecEquivAddHom n a m = m ⬝ᵥ a := rfl

#print axioms intVecEquivAddHom
#print axioms intVecEquivAddHom_apply

/-- **The characters of `G_m^n` are exactly the monomials, a lattice `ℤ^n`.**  Over any field `k`,
the characters `χ : G_m^n → G_m` (homomorphisms of algebraic groups, i.e. bialgebra maps
`k[s, 1/s] → k[t_1^{±1}, ..., t_n^{±1}]`) correspond one to one with the integer vectors
`m ∈ ℤ^n`, the character of `m` being the monomial `χ_m(t) = t^m = t_1^{m_1} ⋯ t_n^{m_n}`. -/
theorem characters_of_split_torus_are_monomials (k : Type*) [Field k] (n : ℕ) :
    ∃ e : (Fin n → ℤ) ≃ (LaurentPolynomial k →ₐc[k] AddMonoidAlgebra k (Fin n → ℤ)),
      ∀ m : Fin n → ℤ, e m (T 1) = AddMonoidAlgebra.single m 1 := by
  refine ⟨(zmultiplesHom (Fin n → ℤ)).trans AddMonoidAlgebra.mapDomainBialgHomEquiv, fun m => ?_⟩
  change AddMonoidAlgebra.mapDomainBialgHom k (zmultiplesHom (Fin n → ℤ) m)
    (AddMonoidAlgebra.single 1 1) = _
  rw [AddMonoidAlgebra.mapDomainBialgHom_single, zmultiplesHom_apply, one_zsmul]

/-- **Cocharacters of `G_m^n` and the pairing.**  Over any field `k`, the cocharacters
`λ : G_m → G_m^n` (bialgebra maps `k[t_1^{±1}, ..., t_n^{±1}] → k[s, 1/s]`) correspond one to one
with the integer vectors `a ∈ ℤ^n`, `λ_a(s) = (s^{a_1}, ..., s^{a_n})`; and the character `t^m`
after the cocharacter `λ_a` is `s ↦ s^{⟨m, a⟩}` with `⟨m, a⟩ = m_1 a_1 + ⋯ + m_n a_n`. -/
theorem cocharacters_of_split_torus_and_dot_product_pairing (k : Type*) [Field k] (n : ℕ) :
    ∃ e : (Fin n → ℤ) ≃ (AddMonoidAlgebra k (Fin n → ℤ) →ₐc[k] LaurentPolynomial k),
      ∀ a m : Fin n → ℤ, e a (AddMonoidAlgebra.single m 1) = T (m ⬝ᵥ a) := by
  refine ⟨(intVecEquivAddHom n).trans AddMonoidAlgebra.mapDomainBialgHomEquiv, fun a m => ?_⟩
  change AddMonoidAlgebra.mapDomainBialgHom k (intVecEquivAddHom n a)
    (AddMonoidAlgebra.single m 1) = AddMonoidAlgebra.single (m ⬝ᵥ a) 1
  rw [AddMonoidAlgebra.mapDomainBialgHom_single, intVecEquivAddHom_apply]

/-- **Diagonalisable groups match finitely generated abelian groups, with arrows reversed.**
For diagonalisable groups `D = Spec k[M]` and `D' = Spec k[M']` over a field `k`, with character
groups the finitely generated abelian groups `M` and `M'`, the homomorphisms `D → D'` (bialgebra
maps `k[M'] → k[M]`) correspond one to one with the group homomorphisms `M' → M`
(`Hom(D, D') ≅ Hom(X^*(D'), X^*(D))`), the map `f` sending each character `x^m` of `D'` to the
character `x^{f(m)}` of `D`. -/
theorem diagonalisable_homs_match_character_homs_reversed (k : Type*) [Field k]
    (M M' : Type*) [AddCommGroup M] [AddCommGroup M'] [AddGroup.FG M] [AddGroup.FG M'] :
    ∃ e : (M' →+ M) ≃ (AddMonoidAlgebra k M' →ₐc[k] AddMonoidAlgebra k M),
      ∀ (f : M' →+ M) (m : M'),
        e f (AddMonoidAlgebra.single m 1) = AddMonoidAlgebra.single (f m) 1 := by
  refine ⟨AddMonoidAlgebra.mapDomainBialgHomEquiv, fun f m => ?_⟩
  simp [AddMonoidAlgebra.mapDomainBialgHom_single]

/-! The card's worked numbers, at `t = diag(2, 3, 1/6)` in the diagonal torus of `SL_3`. -/

-- t is in SL_3: 2 × 3 × 1/6 = 1
example : (2 : ℚ) * 3 * (1 / 6) = 1 := by norm_num

-- the character e1 - e2 at t is 2/3
example : (2 : ℚ) ^ (1 : ℤ) * 3 ^ (-1 : ℤ) * (1 / 6 : ℚ) ^ (0 : ℤ) = 2 / 3 := by norm_num

-- its other name (2, 0, 1) also gives 2/3
example : (2 : ℚ) ^ (2 : ℤ) * 3 ^ (0 : ℤ) * (1 / 6 : ℚ) ^ (1 : ℤ) = 2 / 3 := by norm_num

-- (1, 1, 1) reads 1 at t: the zero character of X*(T) = Z^3 / Z(1, 1, 1)
example : (2 : ℚ) ^ (1 : ℤ) * 3 ^ (1 : ℤ) * (1 / 6 : ℚ) ^ (1 : ℤ) = 1 := by norm_num

-- the cocharacter (1, -1, 0) at s = 5 is diag(5, 1/5, 1); e1 - e2 then reads 5 / (1/5) = 25 = 5^2
example : (5 : ℚ) / (1 / 5) = 5 ^ 2 := by norm_num

-- the pairings <e1 - e2, (1, -1, 0)> = 2 and <(2, 0, 1), (1, -1, 0)> = 2
example : ![(1 : ℤ), -1, 0] ⬝ᵥ ![1, -1, 0] = 2 := by decide
example : ![(2 : ℤ), 0, 1] ⬝ᵥ ![1, -1, 0] = 2 := by decide

-- Ad(t) scales E_12, E_13, E_23 by 2/3, 12, 18
example : (2 : ℚ) / 3 = 2 / 3 ∧ (2 : ℚ) / (1 / 6) = 12 ∧ (3 : ℚ) / (1 / 6) = 18 := by norm_num

-- the 3 diagonal units (weight 0) and the 6 roots fill the 9-dimensional space
example : 3 + 6 = 9 := by norm_num

/-! `μ_6` over `F_7`: all six nonzero residues are sixth roots of 1, and `x ↦ x^j` for
`j = 0, ..., 5` are six different characters (3 has order 6), so the character group is `Z/6`. -/

example : ∀ x : ZMod 7, x ≠ 0 → x ^ 6 = 1 := by decide

example : ((Finset.univ : Finset (ZMod 7)).filter (fun x => x ^ 6 = 1)).card = 6 := by decide

example : ((Finset.univ : Finset (ZMod 13)).filter (fun x => x ^ 6 = 1)).card = 6 := by decide

example : ∀ j ∈ Finset.range 6, j ≠ 0 → (3 : ZMod 7) ^ j ≠ 1 := by decide

/-! The circle `x^2 + y^2 = 1` over `F_q` has `q - ε` points, `ε = +1` when `q ≡ 1 mod 4` and
`-1` otherwise: 4, 4, 8, 12, 12 points for `q = 3, 5, 7, 11, 13`.  A split one-dimensional torus
over `F_3` would have `3 - 1 = 2`. -/

example : ((Finset.univ : Finset (ZMod 3 × ZMod 3)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 4 := by decide

example : ((Finset.univ : Finset (ZMod 5 × ZMod 5)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 4 := by decide

example : ((Finset.univ : Finset (ZMod 7 × ZMod 7)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 8 := by decide

example : ((Finset.univ : Finset (ZMod 11 × ZMod 11)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 12 := by decide

example : ((Finset.univ : Finset (ZMod 13 × ZMod 13)).filter
    (fun p => p.1 ^ 2 + p.2 ^ 2 = 1)).card = 12 := by decide

-- the point (3/5, 4/5) is on the real circle: u times its conjugate is 9/25 + 16/25 = 1
example : (3 / 5 : ℚ) ^ 2 + (4 / 5) ^ 2 = 1 := by norm_num

/-! The house example `GL_2(F_3)`: 48 invertible matrices `[[a, b], [c, d]]`, of which 12 are
upper triangular (`c = 0`). -/

example : ((Finset.univ : Finset (ZMod 3 × ZMod 3 × ZMod 3 × ZMod 3)).filter
    (fun x => x.1 * x.2.2.2 - x.2.1 * x.2.2.1 ≠ 0)).card = 48 := by decide

example : ((Finset.univ : Finset (ZMod 3 × ZMod 3 × ZMod 3 × ZMod 3)).filter
    (fun x => x.2.2.1 = 0 ∧ x.1 * x.2.2.2 - x.2.1 * x.2.2.1 ≠ 0)).card = 12 := by decide

#print axioms characters_of_split_torus_are_monomials
#print axioms cocharacters_of_split_torus_and_dot_product_pairing
#print axioms diagonalisable_homs_match_character_homs_reversed
