-- Unitary representations of a locally compact group: every continuous positive-definite function with value 1 at the identity is the correlation of a cyclic unit vector in a strongly continuous unitary representation, the station's correlation (1/2)^|n| is the wave average of a never-negative spectrum, and the group algebra of a finite abelian group is the functions on its dual.
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Algebra.Star.Unitary
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.Complex.CauchyIntegral

open Filter Complex
open scoped Topology ComplexOrder InnerProductSpace

universe u

/-- The form `∑ⱼ ∑ₖ conj(a j) b k φ(j⁻¹ k)` on finitely supported functions on `G`. -/
noncomputable def gnsForm {G : Type u} [Group G] (φ : G → ℂ) (a b : G →₀ ℂ) : ℂ :=
  a.sum fun j x => b.sum fun k y => star x * y * φ (j⁻¹ * k)

/-- The two properties of `φ` that the GNS construction uses. -/
class GnsPosDef {G : Type u} [Group G] (φ : G → ℂ) : Prop where
  symm : ∀ g, φ g⁻¹ = star (φ g)
  nonneg : ∀ a : G →₀ ℂ, 0 ≤ (gnsForm φ a a).re

/-- The pre-Hilbert space: finitely supported functions on `G`, with the form from `φ`. -/
def GnsPre {G : Type u} (_φ : G → ℂ) : Type u := G →₀ ℂ

lemma gnsForm_add_left {G : Type u} [Group G] (φ : G → ℂ) (a b c : G →₀ ℂ) :
    gnsForm φ (a + b) c = gnsForm φ a c + gnsForm φ b c := by
  unfold gnsForm
  rw [Finsupp.sum_add_index']
  · intro i; simp
  · intro i x y; simp [Finsupp.sum, add_mul, Finset.sum_add_distrib]
#print axioms gnsForm_add_left

lemma gnsForm_smul_left {G : Type u} [Group G] (φ : G → ℂ) (a b : G →₀ ℂ) (r : ℂ) :
    gnsForm φ (r • a) b = starRingEnd ℂ r * gnsForm φ a b := by
  unfold gnsForm
  rw [Finsupp.sum_smul_index']
  · simp only [Finsupp.sum, Finset.mul_sum, smul_eq_mul, star_mul', starRingEnd_apply]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
    ring
  · intro i; simp
#print axioms gnsForm_smul_left

namespace GnsPre

variable {G : Type u} [Group G] (φ : G → ℂ)

noncomputable instance : AddCommGroup (GnsPre φ) := inferInstanceAs (AddCommGroup (G →₀ ℂ))
noncomputable instance : Module ℂ (GnsPre φ) := inferInstanceAs (Module ℂ (G →₀ ℂ))

noncomputable instance core [GnsPosDef φ] : PreInnerProductSpace.Core ℂ (GnsPre φ) where
  inner a b := gnsForm φ a b
  conj_inner_symm a b := by
    simp only [gnsForm, Finsupp.sum, map_sum, map_mul, starRingEnd_apply, star_star]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
    have h := GnsPosDef.symm (φ := φ) (k⁻¹ * j)
    rw [mul_inv_rev, inv_inv] at h
    rw [← h]; ring
  re_inner_nonneg a := GnsPosDef.nonneg a
  add_left a b c := gnsForm_add_left φ a b c
  smul_left a b r := gnsForm_smul_left φ a b r

noncomputable instance [GnsPosDef φ] : SeminormedAddCommGroup (GnsPre φ) :=
  @InnerProductSpace.Core.toSeminormedAddCommGroup ℂ (GnsPre φ) _ _ _ (core φ)

noncomputable instance [GnsPosDef φ] : InnerProductSpace ℂ (GnsPre φ) :=
  InnerProductSpace.ofCore (core φ)

lemma inner_def [GnsPosDef φ] (a b : GnsPre φ) : ⟪a, b⟫_ℂ = gnsForm φ a b := rfl
#print axioms inner_def



lemma gnsForm_shift_left (g : G) (a b : G →₀ ℂ) :
    gnsForm φ (Finsupp.mapDomain (g * ·) a) b
      = a.sum fun j x => b.sum fun k y => star x * y * φ ((g * j)⁻¹ * k) := by
  unfold gnsForm
  rw [Finsupp.sum_mapDomain_index_inj (mul_right_injective g)]
#print axioms gnsForm_shift_left

lemma gnsForm_shift_shift (g : G) (a b : G →₀ ℂ) :
    gnsForm φ (Finsupp.mapDomain (g * ·) a) (Finsupp.mapDomain (g * ·) b) = gnsForm φ a b := by
  rw [gnsForm_shift_left]
  unfold gnsForm
  congr 1
  funext j x
  rw [Finsupp.sum_mapDomain_index_inj (mul_right_injective g)]
  simp [mul_inv_rev, mul_assoc]
#print axioms gnsForm_shift_shift

lemma mapDomain_mul_mul (g h : G) (a : G →₀ ℂ) :
    Finsupp.mapDomain (fun x => g * h * x) a
      = Finsupp.mapDomain (fun x => g * x) (Finsupp.mapDomain (fun x => h * x) a) := by
  rw [← Finsupp.mapDomain_comp]
  congr 1
  funext x
  simp [mul_assoc]
#print axioms mapDomain_mul_mul

lemma gnsForm_single (j k : G) :
    gnsForm φ (Finsupp.single j 1) (Finsupp.single k 1) = φ (j⁻¹ * k) := by
  simp [gnsForm, Finsupp.sum_single_index]
#print axioms gnsForm_single

/-- Left translation by `g`. -/
noncomputable def shift (g : G) : GnsPre φ →ₗ[ℂ] GnsPre φ := Finsupp.lmapDomain ℂ ℂ (g * ·)

lemma shift_apply (g : G) (a : GnsPre φ) :
    shift φ g a = (Finsupp.mapDomain (g * ·) (a : G →₀ ℂ) : G →₀ ℂ) := rfl
#print axioms shift_apply

/-- The point mass at `g`. -/
noncomputable def delta (g : G) : GnsPre φ := (Finsupp.single g (1 : ℂ) : G →₀ ℂ)

lemma shift_delta (g h : G) : shift φ g (delta φ h) = delta φ (g * h) := by
  change Finsupp.mapDomain (g * ·) (Finsupp.single h (1 : ℂ)) = Finsupp.single (g * h) (1 : ℂ)
  exact Finsupp.mapDomain_single
#print axioms shift_delta

lemma shift_mul (g h : G) (a : GnsPre φ) : shift φ (g * h) a = shift φ g (shift φ h a) := by
  exact mapDomain_mul_mul g h a
#print axioms shift_mul

lemma shift_one (a : GnsPre φ) : shift φ 1 a = a := by
  change (Finsupp.mapDomain (fun x => 1 * x) a : G →₀ ℂ) = a
  simp only [one_mul]
  exact Finsupp.mapDomain_id
#print axioms shift_one

variable [GnsPosDef φ]

lemma norm_shift (g : G) (a : GnsPre φ) : ‖shift φ g a‖ = ‖a‖ := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℂ), norm_eq_sqrt_re_inner (𝕜 := ℂ), inner_def, inner_def,
    shift_apply]
  exact congrArg (fun z : ℂ => √(RCLike.re z)) (gnsForm_shift_shift φ g (a : G →₀ ℂ) a)
#print axioms norm_shift

lemma shift_uc (g : G) : UniformContinuous (shift φ g) :=
  (AddMonoidHomClass.isometry_of_norm _ (norm_shift φ g)).uniformContinuous
#print axioms shift_uc

open UniformSpace in
/-- Left translation by `g`, extended to the completion. -/
noncomputable def ushift (g : G) : Completion (GnsPre φ) →ₗᵢ[ℂ] Completion (GnsPre φ) where
  toFun := Completion.map (shift φ g)
  map_add' x y := by
    have hc : Continuous (Completion.map (shift φ g)) := Completion.continuous_map
    refine Completion.induction_on₂ x y ?_ fun a b => ?_
    · exact isClosed_eq (by fun_prop) (by fun_prop)
    · rw [← Completion.coe_add, Completion.map_coe (shift_uc φ g),
        Completion.map_coe (shift_uc φ g), Completion.map_coe (shift_uc φ g), map_add,
        Completion.coe_add]
  map_smul' c x := by
    have hc : Continuous (Completion.map (shift φ g)) := Completion.continuous_map
    have h1 : Continuous fun x : Completion (GnsPre φ) => c • x := continuous_const_smul c
    refine Completion.induction_on x ?_ fun a => ?_
    · exact isClosed_eq (hc.comp h1) (h1.comp hc)
    · rw [← Completion.coe_smul, Completion.map_coe (shift_uc φ g),
        Completion.map_coe (shift_uc φ g), map_smul, Completion.coe_smul]
      rfl
  norm_map' x := by
    refine Completion.induction_on x ?_ fun a => ?_
    · exact isClosed_eq (continuous_norm.comp Completion.continuous_map) continuous_norm
    · change ‖Completion.map (shift φ g) (a : Completion (GnsPre φ))‖ = _
      rw [Completion.map_coe (shift_uc φ g), Completion.norm_coe, Completion.norm_coe, norm_shift]

open UniformSpace in
lemma ushift_coe (g : G) (a : GnsPre φ) :
    ushift φ g (a : Completion (GnsPre φ)) = (shift φ g a : Completion (GnsPre φ)) :=
  Completion.map_coe (shift_uc φ g) a
#print axioms ushift_coe

open UniformSpace in
lemma ushift_mul (g h : G) (x : Completion (GnsPre φ)) :
    ushift φ (g * h) x = ushift φ g (ushift φ h x) := by
  refine Completion.induction_on x ?_ fun a => ?_
  · exact isClosed_eq (ushift φ (g * h)).continuous
      ((ushift φ g).continuous.comp (ushift φ h).continuous)
  · rw [ushift_coe, ushift_coe, ushift_coe, shift_mul]
#print axioms ushift_mul

open UniformSpace in
lemma ushift_one (x : Completion (GnsPre φ)) : ushift φ 1 x = x := by
  refine Completion.induction_on x ?_ fun a => ?_
  · exact isClosed_eq (ushift φ 1).continuous continuous_id
  · rw [ushift_coe, shift_one]
#print axioms ushift_one

open UniformSpace in
/-- The unitary representation on the completion. -/
noncomputable def piRep : G →* unitary (Completion (GnsPre φ) →L[ℂ] Completion (GnsPre φ)) where
  toFun g := Unitary.linearIsometryEquiv.symm
    (LinearIsometryEquiv.ofSurjective (ushift φ g)
      (fun x => ⟨ushift φ g⁻¹ x, by rw [← ushift_mul, mul_inv_cancel, ushift_one]⟩))
  map_one' := by
    refine Subtype.ext (ContinuousLinearMap.ext fun x => ?_)
    exact ushift_one φ x
  map_mul' g h := by
    refine Subtype.ext (ContinuousLinearMap.ext fun x => ?_)
    exact ushift_mul φ g h x

open UniformSpace in
lemma piRep_apply (g : G) (x : Completion (GnsPre φ)) :
    ((piRep φ g : unitary (Completion (GnsPre φ) →L[ℂ] Completion (GnsPre φ))) :
      Completion (GnsPre φ) →L[ℂ] Completion (GnsPre φ)) x = ushift φ g x := rfl
#print axioms piRep_apply

omit [GnsPosDef φ] in
lemma tendsto_shift_aux [TopologicalSpace G] [IsTopologicalGroup G] (hcont : Continuous φ)
    (a : G →₀ ℂ) :
    Continuous fun g : G => a.sum fun j x => a.sum fun k y => star x * y * φ ((g * j)⁻¹ * k) := by
  unfold Finsupp.sum
  fun_prop
#print axioms tendsto_shift_aux

lemma tendsto_shift [TopologicalSpace G] [IsTopologicalGroup G] (hcont : Continuous φ)
    (a : GnsPre φ) : Tendsto (fun g => shift φ g a) (𝓝 1) (𝓝 a) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hsq : ∀ g, ‖shift φ g a - a‖ ^ 2
      = 2 * ‖a‖ ^ 2 - 2 * RCLike.re (gnsForm φ (shift φ g a) a) := by
    intro g
    rw [norm_sub_sq (𝕜 := ℂ), norm_shift, inner_def]
    ring
  have hcont' : Continuous fun g => gnsForm φ (shift φ g a) a := by
    have := tendsto_shift_aux φ hcont (a : G →₀ ℂ)
    refine this.congr fun g => ?_
    exact (gnsForm_shift_left φ g a a).symm
  have h1 : Tendsto (fun g => RCLike.re (gnsForm φ (shift φ g a) a)) (𝓝 1) (𝓝 (‖a‖ ^ 2)) := by
    have := ((RCLike.continuous_re (K := ℂ)).comp hcont').tendsto 1
    rw [Function.comp_apply, shift_one, ← inner_def, ← norm_sq_eq_re_inner (𝕜 := ℂ)] at this
    exact this
  have h2 : Tendsto (fun g => ‖shift φ g a - a‖ ^ 2) (𝓝 1) (𝓝 0) := by
    simp_rw [hsq]
    have := (tendsto_const_nhds (x := 2 * ‖a‖ ^ 2)).sub (h1.const_mul 2)
    simpa using this
  have h3 := h2.sqrt
  simpa [Real.sqrt_sq (norm_nonneg _)] using h3
#print axioms tendsto_shift

end GnsPre

lemma station_pointwise (m : ℕ) (θ : ℝ) :
    Complex.exp ((m : ℂ) * θ * I) * ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi)
      = (2 * Real.pi * I)⁻¹ *
        ((fun z : ℂ => z * I * ((z - 1 / 2)⁻¹ * (z ^ m * (3 / 4) / (1 - z / 2))))
          (circleMap 0 1 θ)) := by
  have hcos : 0 < 5 / 4 - Real.cos θ := by linarith [Real.cos_le_one θ]
  set z := Complex.exp (θ * I) with hzdef
  have hc : circleMap 0 1 θ = z := by simp [circleMap_zero, hzdef]
  have hz : z ≠ 0 := Complex.exp_ne_zero _
  have hnorm : ‖z‖ = 1 := by rw [hzdef, Complex.norm_exp_ofReal_mul_I]
  have hcosz : Complex.cos (θ : ℂ) = (z + z⁻¹) / 2 := by
    rw [Complex.cos, hzdef, ← Complex.exp_neg]; ring_nf
  have hexp : Complex.exp ((m : ℂ) * θ * I) = z ^ m := by
    rw [hzdef, ← Complex.exp_nat_mul]; ring_nf
  have h1 : z - 1 / 2 ≠ 0 := by
    intro h
    have : z = 1 / 2 := by linear_combination h
    rw [this] at hnorm; norm_num at hnorm
  have h2 : 1 - z / 2 ≠ 0 := by
    intro h
    have : z = 2 := by linear_combination -2 * h
    rw [this] at hnorm; norm_num at hnorm
  have key : (5 / 4 : ℂ) - (z + z⁻¹) / 2 = (z - 1 / 2) * (1 - z / 2) / z := by
    field_simp; ring
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [hc]
  push_cast
  rw [hexp, hcosz, key]
  field_simp
#print axioms station_pointwise

lemma station_nat (m : ℕ) :
    ∫ θ in (-Real.pi)..Real.pi,
        Complex.exp ((m : ℂ) * θ * I) * ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi)
      = (1 / 2 : ℂ) ^ m := by
  set g : ℂ → ℂ := fun z : ℂ => z * I * ((z - 1 / 2)⁻¹ * (z ^ m * (3 / 4) / (1 - z / 2)))
    with hg
  simp_rw [station_pointwise m]
  rw [intervalIntegral.integral_const_mul]
  have hper : Function.Periodic (fun θ => g (circleMap 0 1 θ)) (2 * Real.pi) :=
    (periodic_circleMap 0 1).comp g
  have hshift := hper.intervalIntegral_add_eq (-Real.pi) 0
  rw [show -Real.pi + 2 * Real.pi = Real.pi by ring, zero_add] at hshift
  rw [hshift]
  have hcirc : (∫ θ in (0:ℝ)..2 * Real.pi, g (circleMap 0 1 θ))
      = ∮ z in C(0, 1), (z - 1 / 2)⁻¹ • (z ^ m * (3 / 4) / (1 - z / 2)) := by
    rw [circleIntegral]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [hg, deriv_circleMap, smul_eq_mul, circleMap_zero]
  rw [hcirc]
  have hd : DifferentiableOn ℂ (fun z : ℂ => z ^ m * (3 / 4) / (1 - z / 2))
      (Metric.closedBall 0 1) := by
    refine DifferentiableOn.div (by fun_prop) (by fun_prop) fun z hz => ?_
    intro h
    have : z = 2 := by linear_combination -2 * h
    rw [this, Metric.mem_closedBall] at hz; norm_num at hz
  have hw : (1 / 2 : ℂ) ∈ Metric.ball (0 : ℂ) 1 := by
    rw [Metric.mem_ball, dist_zero_right]; norm_num
  rw [hd.circleIntegral_sub_inv_smul hw, smul_eq_mul]
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  field_simp
  norm_num
#print axioms station_nat

/-- **GNS for groups.** Let `G` be a locally compact group and `φ` a continuous function on `G`
that is positive-definite (every correlation table `∑ⱼ ∑ₖ c̄ⱼ cₖ φ(gⱼ⁻¹ gₖ)` is a nonnegative
real number) with `φ(e) = 1`. Then there is a complex Hilbert space `H`, a unitary
representation `π` of `G` on `H` that is strongly continuous (each single vector `π(g) v`
tends to `v` as `g` tends to `e`), and a unit vector `Ω` with `φ(g) = ⟨Ω, π(g) Ω⟩` for every
`g`, whose moved copies `π(g) Ω` span a dense subspace (`Ω` is cyclic). -/
theorem positive_definite_function_is_correlation_of_cyclic_vector
    {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    (φ : G → ℂ) (hcont : Continuous φ)
    (hpos : ∀ (m : ℕ) (g : Fin m → G) (c : Fin m → ℂ),
      0 ≤ ∑ j, ∑ k, star (c j) * c k * φ ((g j)⁻¹ * g k))
    (hone : φ 1 = 1) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (π : G →* unitary (H →L[ℂ] H)) (Ω : H),
      (∀ v : H, Tendsto (fun g => (π g : H →L[ℂ] H) v) (𝓝 1) (𝓝 v)) ∧
      ‖Ω‖ = 1 ∧
      (∀ g : G, φ g = ⟪Ω, (π g : H →L[ℂ] H) Ω⟫_ℂ) ∧
      Dense (Submodule.span ℂ (Set.range fun g : G => (π g : H →L[ℂ] H) Ω) : Set H) := by
  classical
  have hsymm : ∀ g, φ g⁻¹ = star (φ g) := by
    intro g
    have h1 := Complex.le_def.1 (hpos 2 ![1, g] ![1, 1])
    have h2 := Complex.le_def.1 (hpos 2 ![1, g] ![1, I])
    simp [Fin.sum_univ_two, hone] at h1 h2
    apply Complex.ext <;> simp <;> linarith
  have hnn : ∀ a : G →₀ ℂ, 0 ≤ (gnsForm φ a a).re := by
    intro a
    let e := a.support.equivFin
    have h := hpos a.support.card (fun i => (e.symm i : G)) (fun i => a (e.symm i))
    have heq : (∑ j : Fin a.support.card, ∑ k : Fin a.support.card,
        star (a (e.symm j)) * a (e.symm k) * φ ((e.symm j : G)⁻¹ * e.symm k))
        = gnsForm φ a a := by
      unfold gnsForm Finsupp.sum
      dsimp only
      rw [← Finset.sum_coe_sort a.support, ← e.symm.sum_comp]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← Finset.sum_coe_sort a.support, ← e.symm.sum_comp]
    rw [← heq]
    exact (Complex.le_def.1 h).1
  have : GnsPosDef φ := ⟨hsymm, hnn⟩
  let H := UniformSpace.Completion (GnsPre φ)
  let Ω : H := (GnsPre.delta φ 1 : H)
  refine ⟨H, inferInstance, inferInstance, inferInstance, GnsPre.piRep φ, Ω, ?_, ?_, ?_, ?_⟩
  · -- strong continuity
    intro v
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨a, ha⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt v
      (by positivity : (0 : ℝ) < ε / 3)
    have hA : Tendsto (fun g => ((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) (a : H))
        (𝓝 1) (𝓝 (a : H)) := by
      simp only [GnsPre.piRep_apply, GnsPre.ushift_coe]
      exact ((UniformSpace.Completion.continuous_coe _).tendsto _).comp
        (GnsPre.tendsto_shift φ hcont a)
    filter_upwards [Metric.tendsto_nhds.1 hA (ε / 3) (by positivity)] with g hg
    have e1 : dist (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) v)
        (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) (a : H)) = dist v (a : H) := by
      simp only [GnsPre.piRep_apply]
      exact (GnsPre.ushift φ g).dist_map v a
    have e2 := dist_triangle4 (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) v)
      (((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) (a : H)) (a : H) v
    rw [dist_comm (a : H) v] at e2
    linarith
  · -- unit vector
    change ‖((GnsPre.delta φ 1 : GnsPre φ) : H)‖ = 1
    rw [UniformSpace.Completion.norm_coe, norm_eq_sqrt_re_inner (𝕜 := ℂ), GnsPre.inner_def]
    change √(RCLike.re (gnsForm φ (Finsupp.single 1 1) (Finsupp.single 1 1))) = 1
    rw [GnsPre.gnsForm_single]
    simp [hone]
  · -- correlation
    intro g
    change φ g = ⟪((GnsPre.delta φ 1 : GnsPre φ) : H),
      GnsPre.ushift φ g ((GnsPre.delta φ 1 : GnsPre φ) : H)⟫_ℂ
    rw [GnsPre.ushift_coe, UniformSpace.Completion.inner_coe, GnsPre.shift_delta,
      GnsPre.inner_def, mul_one]
    change φ g = gnsForm φ (Finsupp.single 1 1) (Finsupp.single g 1)
    rw [GnsPre.gnsForm_single, inv_one, one_mul]
  · -- cyclic
    set S := Submodule.span ℂ
      (Set.range fun g : G => ((GnsPre.piRep φ g : unitary (H →L[ℂ] H)) : H →L[ℂ] H) Ω)
    have hdelta : ∀ g : G, ((GnsPre.delta φ g : GnsPre φ) : H) ∈ S := by
      intro g
      refine Submodule.subset_span ⟨g, ?_⟩
      change GnsPre.ushift φ g ((GnsPre.delta φ 1 : GnsPre φ) : H) = _
      rw [GnsPre.ushift_coe, GnsPre.shift_delta, mul_one]
    have hsub : Set.range (fun a : GnsPre φ => (a : H)) ⊆ (S : Set H) := by
      rintro _ ⟨a, rfl⟩
      refine Finsupp.induction_linear
        (motive := fun b : G →₀ ℂ => ((@id (GnsPre φ) b) : H) ∈ S) a ?_ ?_ ?_
      · exact (UniformSpace.Completion.coe_zero (α := GnsPre φ)) ▸ S.zero_mem
      · intro f h hf hh
        have := S.add_mem hf hh
        rw [← UniformSpace.Completion.coe_add] at this
        exact this
      · intro g c
        have e : (@id (GnsPre φ) (Finsupp.single g c)) = c • GnsPre.delta φ g := by
          change Finsupp.single g c = c • Finsupp.single g (1 : ℂ)
          rw [Finsupp.smul_single, smul_eq_mul, mul_one]
        change (((@id (GnsPre φ) (Finsupp.single g c)) : GnsPre φ) : H) ∈ S
        rw [e, UniformSpace.Completion.coe_smul]
        exact S.smul_mem c (hdelta g)
    exact UniformSpace.Completion.denseRange_coe.mono hsub

/-- **The station's correlation as a sum of waves (Herglotz).** For every whole number `n`,
`(1/2)^|n|` equals the average over `θ` in `[-π, π]` of the wave `e^{inθ}` weighted by the
spectrum `w(θ) = (3/4)/(5/4 - cos θ)` against `dθ/2π`, and that spectrum is never negative
(indeed positive everywhere). -/
theorem station_correlation_is_wave_average_of_positive_spectrum :
    (∀ n : ℤ, ((1 / 2 : ℂ) ^ n.natAbs) =
      ∫ θ in (-Real.pi)..Real.pi,
        Complex.exp (n * θ * I) * ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi)) ∧
    (∀ θ : ℝ, 0 < (3 / 4 : ℝ) / (5 / 4 - Real.cos θ)) := by
  refine ⟨fun n => ?_, fun θ => ?_⟩
  · rcases Int.natAbs_eq n with hn | hn
    · rw [← station_nat n.natAbs]
      refine intervalIntegral.integral_congr fun θ _ => ?_
      have hn' : (n : ℂ) = (n.natAbs : ℂ) := by
        simpa only [Int.cast_natCast] using congrArg (Int.cast : ℤ → ℂ) hn
      rw [hn']
    · rw [← station_nat n.natAbs]
      have := intervalIntegral.integral_comp_neg (a := -Real.pi) (b := Real.pi)
        (fun θ : ℝ => Complex.exp ((n.natAbs : ℂ) * θ * I) *
          ((3 / 4 : ℝ) / (5 / 4 - Real.cos θ) : ℝ) / (2 * Real.pi))
      simp only [neg_neg] at this
      rw [← this]
      refine intervalIntegral.integral_congr fun θ _ => ?_
      have hn' : (n : ℂ) = -(n.natAbs : ℂ) := by
        simpa only [Int.cast_neg, Int.cast_natCast] using congrArg (Int.cast : ℤ → ℂ) hn
      simp only [Real.cos_neg, hn']
      push_cast; ring_nf
  · have : 0 < 5 / 4 - Real.cos θ := by linarith [Real.cos_le_one θ]
    positivity

/-- **C\*(G) of a finite abelian group is the functions on its dual.** For a finite abelian
group `G` (such as the clock `ℤ/12`), reading a function `f` on `G` by every character,
`χ ↦ ∑_g f(g) χ(g)`, is one to one and onto the functions on the characters, turns
convolution `(f * h)(x) = ∑_y f(y) h(x - y)` into the pointwise product, and turns the star
`f*(x) = conj f(-x)` into the pointwise complex conjugate. -/
theorem finite_abelian_group_algebra_is_functions_on_dual
    {G : Type*} [AddCommGroup G] [Fintype G] :
    let F : (G → ℂ) → (AddChar G ℂ → ℂ) := fun f χ => ∑ g, f g * χ g
    Function.Bijective F ∧
    (∀ f h : G → ℂ, F (fun x => ∑ y, f y * h (x - y)) = F f * F h) ∧
    (∀ f : G → ℂ, F (fun x => star (f (-x))) = star (F f)) := by
  intro F
  classical
  refine ⟨?_, ?_, ?_⟩
  · let L : (G → ℂ) →ₗ[ℂ] (AddChar G ℂ → ℂ) :=
      { toFun := F
        map_add' := fun f h => by
          funext χ; simp [F, add_mul, Finset.sum_add_distrib]
        map_smul' := fun c f => by
          funext χ; simp [F, Finset.mul_sum, mul_assoc] }
    have hinj : Function.Injective L := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro f hf
      funext a
      have h1 : ∀ χ : AddChar G ℂ, ∑ g, f g * χ g = 0 := fun χ => congrFun hf χ
      have h2 : ∑ χ : AddChar G ℂ, χ (-a) * ∑ g, f g * χ g = 0 := by simp [h1]
      have h3 : ∑ χ : AddChar G ℂ, χ (-a) * ∑ g, f g * χ g
          = ∑ g, f g * ∑ χ : AddChar G ℂ, χ (g - a) := by
        simp_rw [Finset.mul_sum]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun χ _ => ?_
        rw [sub_eq_add_neg, AddChar.map_add_eq_mul]; ring
      rw [h3] at h2
      simp_rw [AddChar.sum_apply_eq_ite, sub_eq_zero] at h2
      simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ] at h2
      have hc : (Fintype.card G : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
      simpa [hc] using h2
    have hsurj : Function.Surjective L := by
      rwa [← LinearMap.injective_iff_surjective_of_finrank_eq_finrank]
      simp [Module.finrank_fintype_fun_eq_card]
    exact ⟨hinj, hsurj⟩
  · intro f h
    funext χ
    simp only [F, Pi.mul_apply]
    rw [Finset.sum_mul_sum]
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [← Equiv.sum_comp (Equiv.addRight y)]
    refine Finset.sum_congr rfl fun x _ => ?_
    simp only [Equiv.coe_addRight, add_sub_cancel_right, AddChar.map_add_eq_mul]
    ring
  · intro f
    funext χ
    simp only [F, Pi.star_apply, star_sum, star_mul']
    rw [← Equiv.sum_comp (Equiv.neg G)]
    refine Finset.sum_congr rfl fun x _ => ?_
    simp [AddChar.map_neg_eq_conj]

/-- The flat top (1 at gaps -1, 0, 1, else 0) is not positive-definite: on days 0 to 7 the
alternating weights `(1, -1, 1, ..., -1)` get squared length `-6`. -/
example :
    (∑ j : Fin 8, ∑ k : Fin 8,
      (-1 : ℤ) ^ (j : ℕ) * (-1) ^ (k : ℕ) *
        (if ((k : ℤ) - (j : ℤ)).natAbs ≤ 1 then 1 else 0)) = -6 := by
  decide

/-- The three-tap filter `f = δ₀ + δ₁ - δ₂`: `f* * f = 3δ₀ - δ₂ - δ₋₂`, read off at gaps
`-2, -1, 0, 1, 2`. -/
example :
    [-2, -1, 0, 1, 2].map (fun n : ℤ =>
      ∑ x ∈ Finset.range 3,
        (fun m : ℤ => if m = 0 then (1 : ℤ) else if m = 1 then 1 else if m = 2 then -1 else 0) x *
        (fun m : ℤ => if m = 0 then (1 : ℤ) else if m = 1 then 1 else if m = 2 then -1 else 0)
          (x + n)) = [-1, 0, 3, 0, -1] := by
  decide

/-- Total weights: `‖f‖₁ = 3`, `‖f* * f‖₁ = 5`, and `‖f‖₁² = 9 ≠ 5`, so `L¹` breaks the C* rule. -/
example : |(1 : ℤ)| + |1| + |-1| = 3 ∧ |(-1 : ℤ)| + |0| + |3| + |0| + |-1| = 5 ∧
    (3 : ℤ) ^ 2 = 9 ∧ (9 : ℤ) ≠ 5 := by
  decide

/-- S3 has 6 members, its irreducible representations have dimensions 1, 1 and 2, and
`1 + 1 + 2 * 2 = 6`. -/
example : Fintype.card (Equiv.Perm (Fin 3)) = 6 ∧ 1 + 1 + 2 * 2 = 6 := by
  decide

#print axioms positive_definite_function_is_correlation_of_cyclic_vector
#print axioms station_correlation_is_wave_average_of_positive_spectrum
#print axioms finite_abelian_group_algebra_is_functions_on_dual
