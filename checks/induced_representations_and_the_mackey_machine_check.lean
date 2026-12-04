-- Induced representations: for a finite group, the representation induced from a subgroup has the Frobenius character formula and satisfies Frobenius reciprocity, Mackey's orbit count adds the squared dimensions up to the order of the group, and the affine group of F_5 has 20 members, 5 conjugacy classes and squared dimensions 1 + 1 + 1 + 1 + 16 = 20.
import Mathlib.RepresentationTheory.Character
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.PID

open Representation

/-- Helper: the trace of an endomorphism of `ι → V` built from blocks `A x` placed at
`(x, h x)` adds up the traces of the blocks sitting on the diagonal. -/
theorem trace_sum_single_comp_proj {ι V : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (A : ι → V →ₗ[ℂ] V) (h : ι → ι) :
    LinearMap.trace ℂ (ι → V)
        (∑ x, LinearMap.single ℂ (fun _ => V) x ∘ₗ A x ∘ₗ LinearMap.proj (h x)) =
      ∑ x, if h x = x then LinearMap.trace ℂ V (A x) else 0 := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc]
  split_ifs with hx
  · rw [hx, LinearMap.proj_comp_single_same, LinearMap.comp_id]
  · rw [LinearMap.proj_comp_single_ne ℂ (fun _ => V) _ _ hx, LinearMap.comp_zero, map_zero]

open scoped Classical in
/-- Helper: the Frobenius character formula, proved before its first use. -/
theorem coind_character_formula {G : Type*} [Group G] [Fintype G] (K : Subgroup G)
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (σ : Representation ℂ K V) (g : G) :
    (coind K.subtype σ).character g =
      (Nat.card K : ℂ)⁻¹ * ∑ x : G,
        if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0 := by
  have : Fintype K := Fintype.ofFinite K
  set n : ℂ := (Nat.card K : ℂ) with hn
  have hn0 : n ≠ 0 := by
    rw [hn]; exact_mod_cast Nat.card_pos.ne'
  let Φ : (G → V) →ₗ[ℂ] (G → V) := n⁻¹ • ∑ κ : K, ∑ x : G,
    LinearMap.single ℂ (fun _ => V) x ∘ₗ σ κ⁻¹ ∘ₗ LinearMap.proj (κ.1 * x * g)
  have hΦ : ∀ f x, Φ f x = n⁻¹ • ∑ κ : K, σ κ⁻¹ (f (κ.1 * x * g)) := by
    intro f x
    simp [Φ, LinearMap.sum_apply, Finset.sum_apply, Pi.single_apply]
  have hmem : ∀ f, Φ f ∈ coindV K.subtype σ := by
    intro f κ' y
    simp only [Subgroup.subtype_apply, hΦ, map_smul, map_sum]
    congr 1
    refine Fintype.sum_equiv (Equiv.mulRight κ') _ _ fun κ => ?_
    simp only [Equiv.coe_mulRight, Subgroup.coe_mul, mul_assoc, ← Module.End.mul_apply,
      ← map_mul, mul_inv_rev, mul_inv_cancel_left]
  have hres : coind K.subtype σ g = Φ.restrict (fun f _ => hmem f) := by
    ext f x
    rw [LinearMap.coe_restrict_apply, hΦ]
    have h1 : ∀ κ : K, σ κ⁻¹ (f.1 (κ.1 * x * g)) = f.1 (x * g) := by
      intro κ
      have := f.2 κ (x * g)
      simp only [Subgroup.subtype_apply] at this
      rw [mul_assoc, this, ← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one,
        Module.End.one_apply]
    simp only [h1, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card]
    rw [← Nat.cast_smul_eq_nsmul ℂ, ← hn, smul_smul, inv_mul_cancel₀ hn0, one_smul]
    rfl
  rw [character, hres, LinearMap.trace_restrict_eq_of_forall_mem _ _ hmem]
  have ht : ∀ κ : K, LinearMap.trace ℂ (G → V) (∑ x : G,
      LinearMap.single ℂ (fun _ => V) x ∘ₗ σ κ⁻¹ ∘ₗ LinearMap.proj (κ.1 * x * g)) =
      ∑ x : G, if κ.1 * x * g = x then σ.character κ⁻¹ else 0 := fun κ =>
    trace_sum_single_comp_proj (fun _ => σ κ⁻¹) (fun x => κ.1 * x * g)
  simp only [Φ, map_smul, map_sum, ht, smul_eq_mul]
  rw [hn]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  split_ifs with hx
  · rw [Finset.sum_eq_single (⟨x * g * x⁻¹, hx⟩⁻¹ : K)]
    · split_ifs with h'
      · rw [inv_inv]
      · exact absurd (by simp [mul_assoc]) h'
    · intro κ _ hκ
      refine ite_eq_right_iff.mpr fun h => ?_
      exfalso
      apply hκ
      ext
      simp only [Subgroup.coe_inv]
      rw [eq_inv_iff_mul_eq_one]
      calc κ.1 * (x * g * x⁻¹) = (κ.1 * x * g) * x⁻¹ := by group
        _ = 1 := by rw [h, mul_inv_cancel]
    · intro h; exact absurd (Finset.mem_univ _) h
  · refine Finset.sum_eq_zero fun κ _ => ?_
    refine ite_eq_right_iff.mpr fun h => ?_
    exfalso
    apply hx
    have : x * g * x⁻¹ = κ.1⁻¹ := by
      calc x * g * x⁻¹ = κ.1⁻¹ * (κ.1 * x * g) * x⁻¹ := by group
        _ = κ.1⁻¹ := by rw [h]; group
    rw [this]
    exact K.inv_mem κ.2

/-- Frobenius reciprocity. Let G be a finite group, K a subgroup, σ a finite-dimensional complex
representation of K and ρ one of G. Induce σ to G as on the card: the functions f : G → V with
f(κ x) = σ(κ) f(x) for κ in K, with g acting by (π(g) f)(x) = f(x g). Then
⟨Ind χ_σ, χ⟩_G = ⟨χ_σ, Res_K χ⟩_K: the number of times the piece χ = χ_ρ sits inside the induced
representation equals the number of times σ sits inside χ cut down to K. Here ⟨φ, ψ⟩ is the
average of φ(g) ψ(g⁻¹), which for a finite group is the average of φ(g) times the complex
conjugate of ψ(g). -/
theorem frobenius_reciprocity {G : Type*} [Group G] [Fintype G] (K : Subgroup G) [Fintype K]
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (σ : Representation ℂ K V) (ρ : Representation ℂ G W) :
    (Nat.card G : ℂ)⁻¹ * ∑ g : G, (coind K.subtype σ).character g * ρ.character g⁻¹ =
      (Nat.card K : ℂ)⁻¹ * ∑ κ : K, σ.character κ * Representation.character (ρ.comp K.subtype) κ⁻¹ := by
  classical
  set S : ℂ := ∑ κ : K, σ.character κ * ρ.character (κ⁻¹ : K).1 with hS
  have hR : ∑ κ : K, σ.character κ * Representation.character (ρ.comp K.subtype) κ⁻¹ = S := rfl
  have hx : ∀ x : G, (∑ g : G,
      (if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0) * ρ.character g⁻¹) = S := by
    intro x
    let F : G → ℂ := fun h => if hh : h ∈ K then σ.character ⟨h, hh⟩ * ρ.character h⁻¹ else 0
    have h1 : ∀ g : G,
        (if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0) * ρ.character g⁻¹ =
          F (x * g * x⁻¹) := by
      intro g
      simp only [F]
      split_ifs with h
      · congr 1
        rw [← ρ.char_conj g⁻¹ x]
        congr 1
        group
      · simp
    simp only [h1]
    rw [Fintype.sum_equiv (MulAut.conj x).toEquiv (fun g => F (x * g * x⁻¹)) F (fun g => rfl)]
    rw [← Fintype.sum_subtype_add_sum_subtype (fun h => h ∈ K) F]
    rw [Finset.sum_eq_zero (s := Finset.univ) (f := fun h : {h // h ∉ K} => F h.1)
      (fun h _ => by simp [F, h.2]), add_zero]
    rw [hS]
    refine Finset.sum_congr (by congr 1; exact Subsingleton.elim _ _) fun κ _ => ?_
    simp [F]
  have h2 : ∀ g : G, (coind K.subtype σ).character g * ρ.character g⁻¹ =
      (Nat.card K : ℂ)⁻¹ * ∑ x : G,
        (if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0) * ρ.character g⁻¹ := by
    intro g
    rw [coind_character_formula, mul_assoc, Finset.sum_mul]
  simp only [h2, ← Finset.mul_sum]
  rw [Finset.sum_comm]
  simp only [hx, hR, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Nat.card_eq_fintype_card]
  have hG : (Nat.card G : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  field_simp

open scoped Classical in
/-- The Frobenius character formula. For a subgroup K of a finite group G and a
finite-dimensional complex representation σ of K, the character of the induced representation
at g is found by conjugating g into K in every possible way, adding the character of σ there, and
dividing by the size of K: χ_Ind(g) = (1/|K|) ∑ over x in G with x g x⁻¹ in K of χ_σ(x g x⁻¹). -/
theorem frobenius_character_formula {G : Type*} [Group G] [Fintype G] (K : Subgroup G)
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (σ : Representation ℂ K V) (g : G) :
    (coind K.subtype σ).character g =
      (Nat.card K : ℂ)⁻¹ * ∑ x : G,
        if h : x * g * x⁻¹ ∈ K then σ.character ⟨x * g * x⁻¹, h⟩ else 0 := by
  exact coind_character_formula K σ g

/-- Mackey's completeness count. Let a finite group H act on a finite set X of frequencies (for
the machine, the |N| characters of the abelian normal subgroup N). Each orbit O, with the
stabiliser H_ψ of a chosen ψ in it, contributes squared dimensions adding to |O|² · |H_ψ|, and
over all orbits these add to |X| · |H|, which is |N| · |H| = |G|: no irreducible is missing. -/
theorem mackey_count {H X : Type*} [Group H] [MulAction H X] [Finite H] [Finite X] :
    ∑ᶠ O : MulAction.orbitRel.Quotient H X,
        Nat.card (MulAction.orbit H O.out) ^ 2 * Nat.card (MulAction.stabilizer H O.out) =
      Nat.card X * Nat.card H := by
  classical
  have : Fintype (MulAction.orbitRel.Quotient H X) := Fintype.ofFinite _
  rw [finsum_eq_sum_of_fintype]
  have key : ∀ O : MulAction.orbitRel.Quotient H X,
      Nat.card (MulAction.orbit H O.out) ^ 2 * Nat.card (MulAction.stabilizer H O.out) =
        Nat.card (MulAction.orbit H O.out) * Nat.card H := by
    intro O
    rw [← Subgroup.card_mul_index (MulAction.stabilizer H O.out), MulAction.index_stabilizer, Nat.card_coe_set_eq]
    ring
  simp_rw [key, ← Finset.sum_mul]
  congr 1
  rw [Nat.card_congr (MulAction.selfEquivSigmaOrbits H X), Nat.card_sigma]

-- The affine group x ↦ a x + b of F_5, as pairs (a, b): 4 stretches times 5 shifts.
example : Fintype.card ((ZMod 5)ˣ × ZMod 5) = 20 := by decide

-- Conjugating (c, d) by (a, b) gives (c, a d + (1 - c) b); this makes exactly 5 classes.
example : (Finset.univ.image (fun g : (ZMod 5)ˣ × ZMod 5 =>
    Finset.univ.image (fun x : (ZMod 5)ˣ × ZMod 5 =>
      ((g.1 : ZMod 5), (x.1 : ZMod 5) * g.2 + (1 - (g.1 : ZMod 5)) * x.2)))).card = 5 := by
  decide

-- Class sizes 1, 4, 5, 5, 5 add to 20.
example : 1 + 4 + 5 + 5 + 5 = 20 := by norm_num

-- The stretches move the nonzero frequencies as one orbit, and only a = 1 fixes frequency 1.
example : ∀ k j : ZMod 5, k ≠ 0 → j ≠ 0 → ∃ a : (ZMod 5)ˣ, j = k * a := by decide
example : ∀ a : (ZMod 5)ˣ, (1 : ZMod 5) * a = 1 → a = 1 := by decide

-- Orbit {0} with stabiliser 4 and orbit {1, 2, 3, 4} with stabiliser 1: 1² · 4 + 4² · 1 = 5 · 4.
example : 1 ^ 2 * 4 + 4 ^ 2 * 1 = 5 * 4 := by norm_num

-- Dimensions: four 1s and one 4.
example : 4 * 1 ^ 2 + 4 ^ 2 = 20 := by norm_num

-- The 4-dimensional character (4, -1, 0, 0, 0) on classes of sizes 1, 4, 5, 5, 5 has norm 1.
example : ((1 * 4 ^ 2 + 4 * (-1) ^ 2 + 15 * 0 ^ 2 : ℚ)) / 20 = 1 := by norm_num

-- Reciprocity from the stretches: 5 · 4 / 20 on G against 4 / 4 on the stretches.
example : (5 * 4 : ℚ) / 20 = 4 / 4 := by norm_num

#print axioms trace_sum_single_comp_proj
#print axioms coind_character_formula
#print axioms frobenius_reciprocity
#print axioms frobenius_character_formula
#print axioms mackey_count
