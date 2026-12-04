-- Auslander-Reiten theory: two almost split sequences ending in the same module over a finite-dimensional algebra are isomorphic, and the positive roots of A_3 and D_4 are exactly the 6 and 12 dimension vectors that knitting produces.
import Mathlib.Algebra.Module.Projective
import Mathlib.Algebra.Exact.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.Artinian.Module
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith

universe u v

namespace AuslanderReiten

variable (k : Type u) (A : Type u) [Field k] [Ring A] [Algebra k A]

/-- A module is indecomposable when it is nonzero and is no direct sum of two nonzero
submodules. -/
def IsIndecomposable (M : Type v) [AddCommGroup M] [Module A M] : Prop :=
  Nontrivial M ∧ ∀ p q : Submodule A M, IsCompl p q → p = ⊥ ∨ q = ⊥

/-- `0 → L --f--> E --g--> N → 0` is an almost split sequence of finite-dimensional modules:
it is short exact and non-split, `L` and `N` are indecomposable, and every map from a
finite-dimensional module `V` to `N` that is not a split epimorphism factors through `g`. -/
structure IsAlmostSplit {L E N : Type v}
    [AddCommGroup L] [Module A L] [AddCommGroup E] [Module A E] [AddCommGroup N] [Module A N]
    (f : L →ₗ[A] E) (g : E →ₗ[A] N) : Prop where
  indec_left : IsIndecomposable A L
  indec_right : IsIndecomposable A N
  injective : Function.Injective f
  surjective : Function.Surjective g
  exact : Function.Exact f g
  not_split : ¬ ∃ s : N →ₗ[A] E, g ∘ₗ s = LinearMap.id
  factors : ∀ (V : Type v) [AddCommGroup V] [Module A V] [Module k V] [IsScalarTower k A V]
    [Module.Finite k V] (h : V →ₗ[A] N),
    (¬ ∃ s : N →ₗ[A] V, h ∘ₗ s = LinearMap.id) → ∃ t : V →ₗ[A] E, g ∘ₗ t = h

/-- A map into `E'` whose values lie in the range of an injective `f'` factors through `f'`. -/
theorem factor_through_injective {L L' E' : Type v}
    [AddCommGroup L] [Module A L] [AddCommGroup L'] [Module A L'] [AddCommGroup E'] [Module A E']
    (f' : L' →ₗ[A] E') (hf' : Function.Injective f') (α : L →ₗ[A] E')
    (hα : ∀ x, α x ∈ LinearMap.range f') : ∃ β : L →ₗ[A] L', f' ∘ₗ β = α := by
  refine ⟨(LinearEquiv.ofInjective f' hf').symm.toLinearMap ∘ₗ α.codRestrict _ hα, ?_⟩
  ext x
  simp [LinearEquiv.ofInjective_symm_apply]

/-- Fitting's lemma for an indecomposable finite-dimensional module: an endomorphism is bijective
or nilpotent. -/
theorem bijective_or_nilpotent {M : Type v} [AddCommGroup M] [Module A M] [Module k M]
    [IsScalarTower k A M] [Module.Finite k M] (hM : IsIndecomposable A M) (ψ : M →ₗ[A] M) :
    Function.Bijective ψ ∨ ∃ n : ℕ, ψ ^ n = 0 := by
  have : IsNoetherian A M := isNoetherian_of_tower k inferInstance
  have : IsArtinian A M := isArtinian_of_tower k inferInstance
  obtain ⟨n, hc, hn⟩ :=
    ((LinearMap.eventually_isCompl_ker_pow_range_pow ψ).and (Filter.eventually_ge_atTop 1)).exists
  rcases hM.2 _ _ hc with hk | hr
  · left
    apply IsArtinian.bijective_of_injective_endomorphism
    have hinj : Function.Injective (ψ ^ n) := LinearMap.ker_eq_bot.mp hk
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [pow_succ, Module.End.mul_eq_comp, LinearMap.coe_comp] at hinj
    exact hinj.of_comp
  · right
    exact ⟨n, LinearMap.range_eq_bot.mp hr⟩

/-- An endomorphism `φ` of the middle term of an almost split sequence with `g ∘ φ = g` is an
automorphism. -/
theorem bijective_of_comp_eq {L E N : Type v}
    [AddCommGroup L] [Module A L] [Module k L] [IsScalarTower k A L] [Module.Finite k L]
    [AddCommGroup E] [Module A E] [Module k E] [IsScalarTower k A E] [Module.Finite k E]
    [AddCommGroup N] [Module A N]
    (f : L →ₗ[A] E) (g : E →ₗ[A] N) (h : IsAlmostSplit k A f g) (φ : E →ₗ[A] E)
    (hφ : g ∘ₗ φ = g) : Function.Bijective φ := by
  have : IsArtinian A E := isArtinian_of_tower k inferInstance
  have hgφ : ∀ x, g (φ x) = g x := fun x => LinearMap.congr_fun hφ x
  obtain ⟨ψ, hψ⟩ := factor_through_injective A f h.injective (φ ∘ₗ f) (fun x => by
    have := (h.exact (φ (f x))).mp (by simp [hgφ, h.exact.apply_apply_eq_zero])
    simpa using this)
  have hψx : ∀ x, f (ψ x) = φ (f x) := fun x => LinearMap.congr_fun hψ x
  rcases bijective_or_nilpotent k A h.indec_left ψ with hb | ⟨n, hn⟩
  · apply IsArtinian.bijective_of_injective_endomorphism
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have hgx : g x = 0 := by rw [← hgφ, hx, map_zero]
    obtain ⟨l, rfl⟩ := (h.exact x).mp hgx
    have : ψ l = 0 := by
      apply h.injective
      rw [hψx, hx, map_zero]
    have hl : l = 0 := hb.1 (by rw [this, map_zero])
    rw [hl, map_zero]
  · exfalso
    have hpow : ∀ m x, (φ ^ m) (f x) = f ((ψ ^ m) x) := by
      intro m
      induction m with
      | zero => intro x; simp
      | succ m ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply,
          ← hψx, ih]
    have hgpow : ∀ m x, g ((φ ^ m) x) = g x := by
      intro m
      induction m with
      | zero => intro x; simp
      | succ m ih => intro x; rw [pow_succ', Module.End.mul_apply, hgφ, ih]
    have hle : LinearMap.ker g ≤ LinearMap.ker (φ ^ n) := by
      intro x hx
      obtain ⟨l, rfl⟩ := (h.exact x).mp hx
      rw [LinearMap.mem_ker, hpow, hn, LinearMap.zero_apply, map_zero]
    apply h.not_split
    refine ⟨(LinearMap.ker g).liftQ (φ ^ n) hle ∘ₗ
      (g.quotKerEquivOfSurjective h.surjective).symm.toLinearMap, ?_⟩
    ext y
    obtain ⟨x, rfl⟩ := h.surjective y
    simp [LinearMap.quotKerEquivOfSurjective_symm_apply, hgpow]

/-- Uniqueness of almost split sequences: over a finite-dimensional algebra `A` over a field
`k`, if `N` is an indecomposable, non-projective finite-dimensional module, then any two almost
split sequences `0 → L → E → N → 0` and `0 → L' → E' → N → 0` ending in `N` are isomorphic,
by isomorphisms `L ≅ L'` and `E ≅ E'` that commute with the maps and fix `N`. -/
theorem almost_split_sequence_unique [FiniteDimensional k A]
    {L E L' E' N : Type v}
    [AddCommGroup L] [Module A L] [Module k L] [IsScalarTower k A L] [Module.Finite k L]
    [AddCommGroup E] [Module A E] [Module k E] [IsScalarTower k A E] [Module.Finite k E]
    [AddCommGroup L'] [Module A L'] [Module k L'] [IsScalarTower k A L'] [Module.Finite k L']
    [AddCommGroup E'] [Module A E'] [Module k E'] [IsScalarTower k A E'] [Module.Finite k E']
    [AddCommGroup N] [Module A N] [Module k N] [IsScalarTower k A N] [Module.Finite k N]
    (hN : IsIndecomposable A N) (hNproj : ¬ Module.Projective A N)
    (f : L →ₗ[A] E) (g : E →ₗ[A] N) (f' : L' →ₗ[A] E') (g' : E' →ₗ[A] N)
    (h : IsAlmostSplit k A f g) (h' : IsAlmostSplit k A f' g') :
    ∃ (u : L ≃ₗ[A] L') (e : E ≃ₗ[A] E'),
      e.toLinearMap ∘ₗ f = f' ∘ₗ u.toLinearMap ∧ g' ∘ₗ e.toLinearMap = g := by
  obtain ⟨t, ht⟩ := h.factors E' g' h'.not_split
  obtain ⟨t', ht'⟩ := h'.factors E g h.not_split
  have b1 : Function.Bijective (t ∘ₗ t') :=
    bijective_of_comp_eq k A f g h _ (by rw [← LinearMap.comp_assoc, ht, ht'])
  have b2 : Function.Bijective (t' ∘ₗ t) :=
    bijective_of_comp_eq k A f' g' h' _ (by rw [← LinearMap.comp_assoc, ht', ht])
  have hinj : Function.Injective t' := by
    have := b1.1; rw [LinearMap.coe_comp] at this; exact this.of_comp
  have hsurj : Function.Surjective t' := by
    have := b2.2; rw [LinearMap.coe_comp] at this; exact this.of_comp
  let e : E ≃ₗ[A] E' := LinearEquiv.ofBijective t' ⟨hinj, hsurj⟩
  have he : ∀ x, e x = t' x := fun x => rfl
  have hge : ∀ x, g' (e x) = g x := fun x => by rw [he]; exact LinearMap.congr_fun ht' x
  have hge' : ∀ y, g (e.symm y) = g' y := fun y => by
    rw [← hge, LinearEquiv.apply_symm_apply]
  obtain ⟨u0, hu0⟩ := factor_through_injective A f' h'.injective (e.toLinearMap ∘ₗ f)
    (fun x => by
      have := (h'.exact (e (f x))).mp (by rw [hge]; exact h.exact.apply_apply_eq_zero x)
      simpa using this)
  obtain ⟨v0, hv0⟩ := factor_through_injective A f h.injective (e.symm.toLinearMap ∘ₗ f')
    (fun x => by
      have := (h.exact (e.symm (f' x))).mp (by rw [hge']; exact h'.exact.apply_apply_eq_zero x)
      simpa using this)
  have hu0x : ∀ x, f' (u0 x) = e (f x) := fun x => LinearMap.congr_fun hu0 x
  have hv0x : ∀ x, f (v0 x) = e.symm (f' x) := fun x => LinearMap.congr_fun hv0 x
  let u : L ≃ₗ[A] L' := LinearEquiv.ofLinearMap u0 v0
    (by ext x; apply h'.injective; simp [hu0x, hv0x])
    (by ext x; apply h.injective; simp [hu0x, hv0x])
  refine ⟨u, e, ?_, ?_⟩
  · ext x; exact (hu0x x).symm
  · ext x; exact hge x

end AuslanderReiten

/-- The Tits form of `1 → 2 → 3`: `q(x) = x₁² + x₂² + x₃² - x₁x₂ - x₂x₃`. -/
def titsA3 (a b c : ℤ) : ℤ := a ^ 2 + b ^ 2 + c ^ 2 - a * b - b * c

/-- The Tits form of `D₄`, arms 1, 2, 3 with an arrow each into the centre 4. -/
def titsD4 (a b c d : ℤ) : ℤ := a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 - a * d - b * d - c * d

/-- The positive roots of `A₃` (nonzero vectors of natural numbers with Tits form 1) are exactly
the six dimension vectors knitted on the card: 100, 010, 001, 110, 011, 111. -/
theorem a3_positive_roots (a b c : ℕ) :
    ((a, b, c) ≠ (0, 0, 0) ∧ titsA3 a b c = 1) ↔
      (a, b, c) ∈ ({(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (0, 1, 1), (1, 1, 1)} :
        Finset (ℕ × ℕ × ℕ)) := by
  constructor
  · rintro ⟨hne, hq⟩
    unfold titsA3 at hq
    have ha : a ≤ 1 := by
      by_contra! h
      have : (2 : ℤ) ≤ a := by exact_mod_cast h
      nlinarith [sq_nonneg ((a : ℤ) - b), sq_nonneg ((b : ℤ) - c), sq_nonneg (c : ℤ)]
    have hb : b ≤ 1 := by
      by_contra! h
      have : (2 : ℤ) ≤ b := by exact_mod_cast h
      nlinarith [sq_nonneg ((a : ℤ) - b), sq_nonneg ((b : ℤ) - c), sq_nonneg (c : ℤ),
        sq_nonneg (a : ℤ)]
    have hc : c ≤ 1 := by
      by_contra! h
      have : (2 : ℤ) ≤ c := by exact_mod_cast h
      nlinarith [sq_nonneg ((a : ℤ) - b), sq_nonneg ((b : ℤ) - c), sq_nonneg (a : ℤ)]
    interval_cases a <;> interval_cases b <;> interval_cases c <;> simp_all
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;> simp [titsA3]

/-- The positive roots of `D₄` are exactly the twelve dimension vectors knitted on the card,
in four τ-orbits of three: {1001, 0111, 1000}, {0101, 1011, 0100}, {0011, 1101, 0010},
{0001, 1112, 1111}. -/
theorem d4_positive_roots (a b c d : ℕ) :
    ((a, b, c, d) ≠ (0, 0, 0, 0) ∧ titsD4 a b c d = 1) ↔
      (a, b, c, d) ∈ ({(1, 0, 0, 1), (0, 1, 1, 1), (1, 0, 0, 0),
                       (0, 1, 0, 1), (1, 0, 1, 1), (0, 1, 0, 0),
                       (0, 0, 1, 1), (1, 1, 0, 1), (0, 0, 1, 0),
                       (0, 0, 0, 1), (1, 1, 1, 2), (1, 1, 1, 1)} :
        Finset (ℕ × ℕ × ℕ × ℕ)) := by
  constructor
  · rintro ⟨hne, hq⟩
    unfold titsD4 at hq
    have key : (2 * (a : ℤ) - d) ^ 2 + (2 * (b : ℤ) - d) ^ 2 + (2 * (c : ℤ) - d) ^ 2
        + (d : ℤ) ^ 2 = 4 := by nlinarith
    have hd : d ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ d := by exact_mod_cast h
      nlinarith [sq_nonneg (2 * (a : ℤ) - d), sq_nonneg (2 * (b : ℤ) - d),
        sq_nonneg (2 * (c : ℤ) - d)]
    have ha : a ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ a := by exact_mod_cast h
      have : (d : ℤ) ≤ 2 := by exact_mod_cast hd
      nlinarith [sq_nonneg (2 * (b : ℤ) - d), sq_nonneg (2 * (c : ℤ) - d), sq_nonneg (d : ℤ)]
    have hb : b ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ b := by exact_mod_cast h
      have : (d : ℤ) ≤ 2 := by exact_mod_cast hd
      nlinarith [sq_nonneg (2 * (a : ℤ) - d), sq_nonneg (2 * (c : ℤ) - d), sq_nonneg (d : ℤ)]
    have hc : c ≤ 2 := by
      by_contra! h
      have : (3 : ℤ) ≤ c := by exact_mod_cast h
      have : (d : ℤ) ≤ 2 := by exact_mod_cast hd
      nlinarith [sq_nonneg (2 * (a : ℤ) - d), sq_nonneg (2 * (b : ℤ) - d), sq_nonneg (d : ℤ)]
    clear key
    interval_cases a <;> interval_cases b <;> interval_cases c <;> interval_cases d <;>
      simp_all
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> simp [titsD4]

-- Projectives of 1 → 2 → 3 are 111, 011, 001, so dim A = 3 + 2 + 1 = 6.
example : (3 + 2 + 1 : ℕ) = 6 := by decide
-- Knitting 1 → 2 → 3 by the mesh rule.
example : (![0, 1, 1] - ![0, 0, 1] : Fin 3 → ℤ) = ![0, 1, 0] := by decide
example : (![1, 1, 1] + ![0, 1, 0] - ![0, 1, 1] : Fin 3 → ℤ) = ![1, 1, 0] := by decide
example : (![1, 1, 0] - ![0, 1, 0] : Fin 3 → ℤ) = ![1, 0, 0] := by decide
-- Injectives stop the knitting: the mesh rule at 111, 110, 100 gives negative vectors.
example : (![1, 1, 0] - ![1, 1, 1] : Fin 3 → ℤ) = ![0, 0, -1] := by decide
example : (![1, 0, 0] - ![1, 1, 0] : Fin 3 → ℤ) = ![0, -1, 0] := by decide
example : (0 - ![1, 0, 0] : Fin 3 → ℤ) = ![-1, 0, 0] := by decide
-- Dimension vectors add along 0 → 010 → 110 → 100 → 0 and 0 → 001 → 011 → 010 → 0.
example : (![0, 1, 0] + ![1, 0, 0] : Fin 3 → ℤ) = ![1, 1, 0] := by decide
example : (![0, 0, 1] + ![0, 1, 0] : Fin 3 → ℤ) = ![0, 1, 1] := by decide
-- The mesh at the centre of D₄: 1001 + 0101 + 0011 - 0001 = 1112.
example : (![1, 0, 0, 1] + ![0, 1, 0, 1] + ![0, 0, 1, 1] - ![0, 0, 0, 1] : Fin 4 → ℤ)
    = ![1, 1, 1, 2] := by decide
-- Tits form values: q(1, 1, 0) = 1 on A₃, and q(1, 1, 1, 2) = 1 on D₄.
example : titsA3 1 1 0 = 1 := by decide
example : titsD4 1 1 1 2 = 1 := by decide
-- Hom-counting: dim Hom(011, 110) = 1 + 1 - 1 = 1; orbit sizes 3 + 2 + 1 = 6; D₄ has 4 · 3 = 12.
example : (1 + 1 - 1 : ℤ) = 1 := by decide
example : (3 + 2 + 1 : ℕ) = 6 ∧ (4 * 3 : ℕ) = 12 := by decide

open AuslanderReiten in
#print axioms factor_through_injective
open AuslanderReiten in
#print axioms bijective_or_nilpotent
open AuslanderReiten in
#print axioms bijective_of_comp_eq
open AuslanderReiten in
#print axioms almost_split_sequence_unique
#print axioms a3_positive_roots
#print axioms d4_positive_roots
