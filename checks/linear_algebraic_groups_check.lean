-- Linear algebraic groups: a group whose translates of chosen functions stay in their span embeds in some GL_n through the translation coefficients, translates of a function split as f(xg) = Σ f_j(x) h_j(g) span a finite-dimensional stable space, and under a Noetherian topology with continuous slides and inverse the identity component is a normal subgroup of finite index.
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Connected.Basic
import Mathlib.GroupTheory.Index
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.LinearCombination

open Matrix

/-- **The embedding theorem (Step 6).** Let `G` be a group and `f₁, …, fₙ` linearly independent
`k`-valued functions on `G` whose span is stable under right translation (each `x ↦ fᵢ(x g)`
is again a combination of the `fⱼ`) and which separate the points of `G`, as the coordinates
do. Then the coefficients of translation, `fᵢ(x g) = ∑ⱼ fⱼ(x) aⱼᵢ(g)`, form an invertible
matrix `(aⱼᵢ(g))`, and `g ↦ (aⱼᵢ(g))` is a one-to-one group homomorphism `G → GL_n(k)`: the
group sits inside the invertible `n × n` matrices. -/
theorem translation_coefficients_embed_in_GL
    {G k : Type*} [Group G] [Field k] {n : ℕ} (f : Fin n → G → k)
    (hind : LinearIndependent k f)
    (hstable : ∀ i (g : G), (fun x => f i (x * g)) ∈ Submodule.span k (Set.range f))
    (hsep : ∀ a b : G, (∀ i, f i a = f i b) → a = b) :
    ∃ ρ : G →* GL (Fin n) k, Function.Injective ρ ∧
      ∀ (g x : G) (i : Fin n), f i (x * g) = ∑ j, f j x * (ρ g : Matrix (Fin n) (Fin n) k) j i := by
  classical
  have huniq : ∀ c d : Fin n → k, (∀ x, ∑ j, f j x * c j = ∑ j, f j x * d j) → c = d := by
    intro c d h
    have h0 := Fintype.linearIndependent_iff.mp hind (fun j => c j - d j) (by
      funext x
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, sub_mul,
        Finset.sum_sub_distrib]
      rw [sub_eq_zero]
      simpa only [mul_comm] using h x)
    funext j
    exact sub_eq_zero.mp (h0 j)
  have hex : ∀ (g : G) (i : Fin n), ∃ c : Fin n → k, ∀ x, f i (x * g) = ∑ j, f j x * c j := by
    intro g i
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun k).mp (hstable i g)
    refine ⟨c, fun x => ?_⟩
    have := congrFun hc x
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    rw [← this]
    exact Finset.sum_congr rfl (fun j _ => mul_comm _ _)
  choose A hA using hex
  let M : G → Matrix (Fin n) (Fin n) k := fun g => Matrix.of fun j i => A g i j
  have hM : ∀ g x i, f i (x * g) = ∑ j, f j x * M g j i := fun g x i => hA g i x
  have hM1 : M 1 = 1 := by
    ext j i
    have := huniq (fun j => M 1 j i) (fun j => (1 : Matrix (Fin n) (Fin n) k) j i) (fun x => by
      rw [← hM, mul_one]
      simp [Matrix.one_apply])
    exact congrFun this j
  have hMmul : ∀ g h, M (g * h) = M g * M h := by
    intro g h
    ext j i
    have := huniq (fun j => M (g * h) j i) (fun j => (M g * M h) j i) (fun x => by
      rw [← hM, ← mul_assoc, hM h (x * g) i]
      simp only [hM g x, Matrix.mul_apply, Finset.sum_mul, Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun j _ => by ring)
    exact congrFun this j
  let ρ0 : G →* Matrix (Fin n) (Fin n) k :=
    { toFun := M, map_one' := hM1, map_mul' := hMmul }
  refine ⟨ρ0.toHomUnits, ?_, ?_⟩
  · intro a b hab
    have hab' : M a = M b := congrArg Units.val hab
    apply hsep
    intro i
    have h1 := hM a 1 i
    have h2 := hM b 1 i
    rw [one_mul] at h1 h2
    rw [h1, h2, hab']
  · intro g x i
    exact hM g x i

/-- **Local finiteness (Step 5).** If a function `f` on a group splits under translation as
`f(x g) = ∑ⱼ fⱼ(x) hⱼ(g)` with finitely many terms, as every polynomial function on an
algebraic group does, then all the translates `x ↦ f(x g)` span a finite-dimensional space,
and translation keeps that space inside itself. -/
theorem translates_span_finite_dimensional_stable
    {G k : Type*} [Group G] [Field k] {n : ℕ} (f : G → k) (fj hj : Fin n → G → k)
    (hsplit : ∀ x g : G, f (x * g) = ∑ j, fj j x * hj j g) :
    FiniteDimensional k (Submodule.span k (Set.range fun g : G => fun x : G => f (x * g))) ∧
      ∀ φ ∈ Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)), ∀ g : G,
        (fun x => φ (x * g)) ∈ Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)) := by
  classical
  have hle : Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)) ≤
      Submodule.span k (Set.range fj) := by
    rw [Submodule.span_le]
    rintro _ ⟨g, rfl⟩
    rw [SetLike.mem_coe, Submodule.mem_span_range_iff_exists_fun]
    refine ⟨fun j => hj j g, ?_⟩
    funext x
    simp [hsplit, mul_comm]
  have hfin : FiniteDimensional k (Submodule.span k (Set.range fj)) :=
    FiniteDimensional.span_of_finite k (Set.finite_range fj)
  refine ⟨Submodule.finiteDimensional_of_le hle, ?_⟩
  intro φ hφ g
  have hcomap : Submodule.span k (Set.range fun g : G => fun x : G => f (x * g)) ≤
      (Submodule.span k (Set.range fun g : G => fun x : G => f (x * g))).comap
        (LinearMap.funLeft k k (fun x : G => x * g)) := by
    rw [Submodule.span_le]
    rintro _ ⟨g', rfl⟩
    apply Submodule.subset_span
    exact ⟨g * g', by funext x; simp [LinearMap.funLeft_apply, mul_assoc]⟩
  exact hcomap hφ

/-- **The identity component (Step 3).** Give a group a Noetherian topology (as the Zariski
topology of a variety is) in which sliding by a fixed member on either side and taking inverses
are continuous (as polynomial maps are). Then the piece through the identity, its connected
component `G°`, is a normal subgroup of finite index: `G` is a union of finitely many disjoint
slid copies `g G°`. -/
theorem identity_component_normal_finite_index
    {G : Type*} [Group G] [TopologicalSpace G] [TopologicalSpace.NoetherianSpace G]
    (hleft : ∀ g : G, Continuous fun x : G => g * x)
    (hright : ∀ g : G, Continuous fun x : G => x * g)
    (hinv : Continuous fun x : G => x⁻¹) :
    ∃ H : Subgroup G, (H : Set G) = connectedComponent (1 : G) ∧ H.Normal ∧ H.FiniteIndex := by
  classical
  -- a continuous self-map fixing `1` keeps the identity component inside itself
  have hsub : ∀ φ : G → G, Continuous φ → φ 1 = 1 →
      ∀ x ∈ connectedComponent (1 : G), φ x ∈ connectedComponent (1 : G) := by
    intro φ hφ h1 x hx
    have hs : φ '' connectedComponent 1 ⊆ connectedComponent 1 :=
      (isConnected_connectedComponent.image φ hφ.continuousOn).isPreconnected.subset_connectedComponent
        ⟨1, mem_connectedComponent, h1⟩
    exact hs ⟨x, hx, rfl⟩
  -- left translation carries components to components
  have htrans : ∀ a c x : G, x ∈ connectedComponent c → a * x ∈ connectedComponent (a * c) := by
    intro a c x hx
    have hs : (fun y => a * y) '' connectedComponent c ⊆ connectedComponent (a * c) :=
      (isConnected_connectedComponent.image _ (hleft a).continuousOn).isPreconnected.subset_connectedComponent
        ⟨c, mem_connectedComponent, rfl⟩
    exact hs ⟨x, hx, rfl⟩
  have hcc : ∀ a b : G, a⁻¹ * b ∈ connectedComponent (1 : G) ↔
      connectedComponent a = connectedComponent b := by
    intro a b
    constructor
    · intro h
      have := htrans a 1 _ h
      rw [mul_one, ← mul_assoc, mul_inv_cancel, one_mul] at this
      exact connectedComponent_eq this
    · intro h
      have hb : b ∈ connectedComponent a := h ▸ mem_connectedComponent
      have := htrans a⁻¹ a b hb
      rwa [inv_mul_cancel] at this
  let H : Subgroup G :=
    { carrier := connectedComponent 1
      one_mem' := mem_connectedComponent
      mul_mem' := by
        intro a b ha hb
        have := htrans a 1 b hb
        rw [mul_one, ← connectedComponent_eq ha] at this
        exact this
      inv_mem' := fun {x} hx => hsub _ hinv inv_one x hx }
  refine ⟨H, rfl, ⟨fun m hm g => ?_⟩, ?_⟩
  · exact hsub (fun x => g * x * g⁻¹) ((hright g⁻¹).comp (hleft g)) (by simp) m hm
  · -- finitely many connected components, since there are finitely many irreducible components
    have hfin : (Set.range (connectedComponent : G → Set G)).Finite := by
      refine ((TopologicalSpace.NoetherianSpace.finite_irreducibleComponents (α := G)).image
        (fun Z => ⋃ z ∈ Z, connectedComponent z)).subset ?_
      rintro _ ⟨x, rfl⟩
      refine ⟨irreducibleComponent x, irreducibleComponent_mem_irreducibleComponents x, ?_⟩
      apply Set.Subset.antisymm
      · refine Set.iUnion₂_subset fun z hz => ?_
        have hz' : z ∈ connectedComponent x :=
          isIrreducible_irreducibleComponent.isConnected.isPreconnected.subset_connectedComponent
            mem_irreducibleComponent hz
        rw [← connectedComponent_eq hz']
      · exact Set.subset_biUnion_of_mem (u := fun z => connectedComponent z)
          (mem_irreducibleComponent (x := x))
    have : Finite (Set.range (connectedComponent : G → Set G)) := hfin.to_subtype
    let F : G ⧸ H → Set.range (connectedComponent : G → Set G) :=
      Quotient.lift (fun g => ⟨connectedComponent g, g, rfl⟩) (fun a b hab =>
        Subtype.ext ((hcc a b).1 (QuotientGroup.leftRel_apply.mp hab)))
    have hF : Function.Injective F := by
      intro p q hpq
      induction p using QuotientGroup.induction_on with | H a => ?_
      induction q using QuotientGroup.induction_on with | H b => ?_
      rw [QuotientGroup.eq]
      exact (hcc a b).2 (congrArg Subtype.val hpq)
    have : Finite (G ⧸ H) := Finite.of_injective F hF
    exact Subgroup.finiteIndex_of_finite_quotient

-- The circle point g = (3/5, 4/5): 9/25 + 16/25 = 1, g·g = (-7/25, 24/25), g·g⁻¹ = (1, 0).
example : (3 / 5 : ℚ) ^ 2 + (4 / 5) ^ 2 = 1 ∧
    ((3 / 5 : ℚ) * (3 / 5) - (4 / 5) * (4 / 5), (3 / 5 : ℚ) * (4 / 5) + (3 / 5) * (4 / 5))
      = (-7 / 25, 24 / 25) ∧
    ((3 / 5 : ℚ) * (3 / 5) - (4 / 5) * (-4 / 5), (3 / 5 : ℚ) * (-4 / 5) + (3 / 5) * (4 / 5))
      = (1, 0) := by
  norm_num

-- The matrix of g, [[3/5, 4/5], [-4/5, 3/5]], has determinant 1, and its square is the
-- matrix of g·g, [[-7/25, 24/25], [-24/25, -7/25]].
example : (!![3 / 5, 4 / 5; -4 / 5, 3 / 5] : Matrix (Fin 2) (Fin 2) ℚ).det = 1 ∧
    (!![3 / 5, 4 / 5; -4 / 5, 3 / 5] : Matrix (Fin 2) (Fin 2) ℚ) * !![3 / 5, 4 / 5; -4 / 5, 3 / 5]
      = !![-7 / 25, 24 / 25; -24 / 25, -7 / 25] := by
  rw [Matrix.det_fin_two_of, Matrix.mul_fin_two]
  norm_num

-- G_a in GL_2: [[1, 2], [0, 1]] [[1, 5], [0, 1]] = [[1, 7], [0, 1]].
example : (!![1, 2; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 5; 0, 1] = !![1, 7; 0, 1] := by
  rw [Matrix.mul_fin_two]
  norm_num

-- Points of the circle x² + y² = 1 over F_p for p = 3, 5, 7, 13: 4, 4, 8, 12, against
-- p - 1 = 2, 4, 6, 12 points of G_m.
example : (Finset.univ.filter fun q : ZMod 3 × ZMod 3 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 4 ∧
    (Finset.univ.filter fun q : ZMod 5 × ZMod 5 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 4 ∧
    (Finset.univ.filter fun q : ZMod 7 × ZMod 7 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 8 ∧
    (Finset.univ.filter fun q : ZMod 13 × ZMod 13 => q.1 ^ 2 + q.2 ^ 2 = 1).card = 12 := by
  decide

-- Over F_5, where 2² = -1, u = x + 2y sends the circle onto 1, 2, 3, 4 and the circle's
-- product to multiplication: the circle is G_m there.
example : (Finset.univ.filter fun q : ZMod 5 × ZMod 5 => q.1 ^ 2 + q.2 ^ 2 = 1).image
      (fun q => q.1 + 2 * q.2) = {1, 2, 3, 4} ∧
    ∀ a b : ZMod 5 × ZMod 5, a.1 ^ 2 + a.2 ^ 2 = 1 → b.1 ^ 2 + b.2 ^ 2 = 1 →
      (a.1 * b.1 - a.2 * b.2) + 2 * (a.1 * b.2 + b.1 * a.2) = (a.1 + 2 * a.2) * (b.1 + 2 * b.2) := by
  refine ⟨by decide, ?_⟩
  intro a b _ _
  have h5 : (5 : ZMod 5) = 0 := by decide
  linear_combination (-(a.2 * b.2)) * h5

-- Over F_3: |GL_2| = 48 = (3² - 1)(3² - 3), |SL_2| = 24 = 3(3² - 1), and 33 of the 81
-- matrices have no inverse.
example : Fintype.card (GL (Fin 2) (ZMod 3)) = 48 ∧
    Fintype.card (SpecialLinearGroup (Fin 2) (ZMod 3)) = 24 ∧
    (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A.det = 0).card = 33 := by
  refine ⟨?_, ?_, ?_⟩
  · have h := Matrix.card_GL_field (𝔽 := ZMod 3) 2
    rw [← Nat.card_eq_fintype_card]
    convert h using 1
    simp [Fin.prod_univ_two, ZMod.card]
  · have h := Matrix.card_SL_field (𝔽 := ZMod 3) 2
    rw [← Nat.card_eq_fintype_card]
    convert h using 1
    simp [Fin.prod_univ_two, ZMod.card]
  · simp only [Matrix.det_fin_two]
    decide

/-- The invertible upper triangular 2 × 2 matrices over F_3: the Borel subgroup B of GL_2(F_3). -/
def borelF3 : Finset (Matrix (Fin 2) (Fin 2) (ZMod 3)) :=
  Finset.univ.filter fun A => A.det ≠ 0 ∧ A 1 0 = 0

/-- The double coset B s B in GL_2(F_3), with s the swap matrix [[0, 1], [1, 0]]. -/
def bsbF3 : Finset (Matrix (Fin 2) (Fin 2) (ZMod 3)) :=
  (borelF3 ×ˢ borelF3).image fun bb => bb.1 * !![0, 1; 1, 0] * bb.2

-- The house example over F_3: B has 12 members, B s B has 36, and together they make all
-- 48 invertible matrices.
example : borelF3.card = 12 ∧ bsbF3.card = 36 ∧ (borelF3 ∪ bsbF3).card = 48 ∧
    borelF3 ∪ bsbF3 = Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => A.det ≠ 0 := by
  simp only [bsbF3, borelF3, Matrix.det_fin_two]
  refine ⟨?_, ?_, ?_, ?_⟩
  · decide
  · set_option maxRecDepth 100000 in decide
  · set_option maxRecDepth 100000 in decide
  · set_option maxRecDepth 100000 in decide

-- O_2 over F_3: 8 matrices with AᵀA = I, 4 of determinant 1 (SO(2), the circle's 4 points)
-- and 4 of determinant -1, so the identity component has index 2.
example : (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) => Aᵀ * A = 1).card = 8 ∧
    (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      Aᵀ * A = 1 ∧ A.det = 1).card = 4 ∧
    (Finset.univ.filter fun A : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      Aᵀ * A = 1 ∧ A.det = -1).card = 4 := by
  simp only [Matrix.det_fin_two]
  decide

#print axioms translation_coefficients_embed_in_GL
#print axioms translates_span_finite_dimensional_stable
#print axioms identity_component_normal_finite_index
