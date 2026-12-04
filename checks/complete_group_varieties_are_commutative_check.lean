-- Complete group varieties are commutative: a complete connected group variety over a field is commutative, and every morphism between two of them is a homomorphism followed by a translation.
import Mathlib.AlgebraicGeometry.Group.Abelian
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.Data.ZMod.Basic

open CategoryTheory Limits MonoidalCategory CartesianMonoidalCategory MonObj AlgebraicGeometry

universe u

theorem subsingleton_image_of_finite_of_isPreconnected {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [JacobsonSpace Y] {f : X → Y} {S : Set X} (hS : IsClosed S)
    (hS' : IsPreconnected S) (hf₁ : Continuous f) (hf₂ : IsClosedMap f)
    (hfS : (f '' S).Finite) : (f '' S).Subsingleton := by
  have hT : IsClosed (f '' S) := hf₂ _ hS
  have H₁ : (f '' S ∩ closedPoints Y).Finite := hfS.subset Set.inter_subset_left
  have H₂ : IsClosed (f '' S ∩ closedPoints Y) := by
    rw [← (f '' S ∩ closedPoints Y).biUnion_of_singleton]
    exact H₁.isClosed_biUnion fun x hx ↦ hx.2
  have H₃ : f '' S ⊆ closedPoints Y := by
    have := JacobsonSpace.closure_inter_closedPoints_eq_closure hT.isLocallyClosed
    rw [H₂.closure_eq, hT.closure_eq] at this
    rw [← this]; exact Set.inter_subset_right
  have hD : IsDiscrete (f '' S) := hfS.isDiscrete_of_subset_closedPoints H₃
  have hC : IsPreconnected (f '' S) := hS'.image _ hf₁.continuousOn
  have : DiscreteTopology (f '' S) := hD.to_subtype
  have : PreconnectedSpace (f '' S) := isPreconnected_iff_preconnectedSpace.mp hC
  intro a ha b hb
  have := (isPreconnected_univ (α := f '' S)).subsingleton (Set.mem_univ ⟨a, ha⟩)
    (Set.mem_univ ⟨b, hb⟩)
  exact congr($(this).1)

#print axioms subsingleton_image_of_finite_of_isPreconnected

theorem connectedSpace_pullback_of_section {K L : Type u} [Field K] [Field L]
    {X : Scheme.{u}} (p : X ⟶ Spec (.of K)) (s : Spec (.of K) ⟶ X) (hs : s ≫ p = 𝟙 _)
    [ConnectedSpace X] (g : Spec (.of L) ⟶ Spec (.of K)) [UniversallyClosed g] :
    ConnectedSpace ↥(pullback p g) := by
  have hsub : (pullback.fst p g ⁻¹' Set.range s).Subsingleton := by
    have := Scheme.Pullback.range_map (𝟙 _) g p g s (𝟙 _) (𝟙 _) (by simp [hs]) (by simp)
    simp only [Scheme.Hom.id_base, TopCat.coe_id, Set.range_id, Set.preimage_univ,
      Set.inter_univ] at this
    rw [← this]
    have : Subsingleton ↥(pullback (𝟙 (Spec (.of K))) g) :=
      (asIso (pullback.snd (𝟙 (Spec (.of K))) g)).hom.homeomorph.toEquiv.subsingleton
    exact Set.subsingleton_range _
  have : Nonempty X := ⟨s (IsLocalRing.closedPoint K)⟩
  rw [connectedSpace_iff_clopen]
  refine ⟨inferInstance, fun U hU ↦ ?_⟩
  by_contra hne
  push Not at hne
  obtain ⟨h₁, h₂⟩ := hne
  have key : ∀ V : Set ↥(pullback p g), IsClopen V → V.Nonempty →
      ∃ v ∈ V, pullback.fst p g v ∈ Set.range s := by
    intro V hV hVne
    have hc : IsClopen (pullback.fst p g '' V) :=
      ⟨(pullback.fst p g).isClosedMap _ hV.1, (pullback.fst p g).isOpenMap _ hV.2⟩
    have := (isClopen_iff.mp hc).resolve_left (by simpa [← Set.nonempty_iff_ne_empty] using hVne)
    obtain ⟨v, hv, hv'⟩ : s (IsLocalRing.closedPoint K) ∈ pullback.fst p g '' V := by
      rw [this]; trivial
    exact ⟨v, hv, _, hv'.symm⟩
  obtain ⟨a, ha, ha'⟩ := key U hU h₁
  obtain ⟨b, hb, hb'⟩ := key Uᶜ hU.compl (by
    rw [Set.nonempty_compl]; exact h₂)
  exact hb (hsub ha' hb' ▸ ha)

#print axioms connectedSpace_pullback_of_section

set_option backward.isDefEq.respectTransparency false in
theorem rigidity_of_isAlgClosed {K : Type u} [Field K] [IsAlgClosed K]
    (G B : Over (Spec (.of K))) [GrpObj G] [GrpObj B] [IsProper G.hom] [IsProper B.hom]
    [ConnectedSpace G.left] [IsReduced (G ⊗ G).left] (φ : G ⊗ G ⟶ B)
    (h₁ : lift (toUnit G ≫ η[G]) (𝟙 G) ≫ φ = toUnit G ≫ η[B])
    (h₂ : lift (𝟙 G) (toUnit G ≫ η[G]) ≫ φ = toUnit G ≫ η[B]) :
    φ = toUnit _ ≫ η[B] := by
  let S := Spec (.of K)
  let point : S := IsLocalRing.closedPoint K
  have hpoint : IsClosed {point} := isClosed_discrete _
  have : Nonempty G.left := ⟨η[G].left point⟩
  have : IsProper (G ⊗ G).hom := by dsimp; infer_instance
  have : JacobsonSpace (G ⊗ G).left := LocallyOfFiniteType.jacobsonSpace (Y := Spec _) (G ⊗ G).hom
  have : IsProper (G ⊗ B).hom := by dsimp; infer_instance
  have : JacobsonSpace (G ⊗ B).left := LocallyOfFiniteType.jacobsonSpace (Y := Spec _) (G ⊗ B).hom
  have : JacobsonSpace G.left := LocallyOfFiniteType.jacobsonSpace (Y := Spec _) G.hom
  have : Surjective G.hom := ⟨Function.surjective_to_subsingleton (α := G.left) (β := Spec _) _⟩
  have : IsProper (fst G G).left := by dsimp; infer_instance
  have : UniversallyOpen (fst G G).left := by dsimp; infer_instance
  have : IsProper (fst G B).left := by dsimp; infer_instance
  have : IsProper (fst (G ⊗ B) (G ⊗ B)).left := by dsimp; infer_instance
  have : Surjective (fst G G).left := by dsimp; infer_instance
  have : IsProper (φ.left ≫ B.hom) := by rw [Over.w]; infer_instance
  let γ : G ⊗ G ⟶ G ⊗ B := lift (fst _ _) φ
  let σ : G ⟶ G ⊗ B := lift (𝟙 G) (toUnit G ≫ η[B])
  let ε : G ⊗ G ⟶ G ⊗ B := fst G G ≫ σ
  have : IsProper (γ.left ≫ (fst G B).left) := by simpa [γ]
  have : IsProper γ.left := .of_comp _ (fst G B).left
  have : IsClosedImmersion (σ.left ≫ (fst G B).left) := by
    rw [← Over.comp_left]; simp only [σ, lift_fst, Over.id_left]; infer_instance
  have : IsClosedImmersion σ.left := .of_comp _ (g := (fst G B).left)
  -- Points `y` with `fst y = x` closed satisfy `γ y = ε y` near any good closed `x`.
  have hloc : ∀ x : G.left, IsClosed {x} →
      (∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y = x → γ.left y = ε.left y) →
      ∃ U : G.left.Opens, x ∈ U ∧
        ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y ∈ U → γ.left y = ε.left y := by
    intro x hx hgood
    have hpx : IsClosed {σ.left x} := by simpa using σ.left.isClosedMap _ hx
    have H : γ.left '' ((fst G G).left ⁻¹' {x}) ⊆ {σ.left x} := by
      rw [Set.image_subset_iff, ← Set.sdiff_eq_empty, ← Set.not_nonempty_iff_eq_empty]
      intro H
      obtain ⟨c₀, ⟨hc₁, hc₂⟩, hc₃⟩ := nonempty_inter_closedPoints H <| by
        rw [Set.sdiff_eq_compl_inter]
        refine (IsOpen.isLocallyClosed ?_).inter (IsClosed.isLocallyClosed ?_)
        · exact (hpx.preimage γ.left.continuous).isOpen_compl
        · exact hx.preimage (fst G G).left.continuous
      apply hc₂
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hc₁ ⊢
      rw [hgood c₀ hc₃ hc₁, ← hc₁]
      simp [ε, ← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base]
    obtain ⟨U, hxU, H⟩ := exists_finite_imageι_comp_morphismRestrict_of_finite_image_preimage
      γ.left (fst G B).left x (by
        dsimp [-Scheme.Hom.comp_base, γ]
        simp only [pullback.lift_fst]
        exact (Set.finite_singleton _).subset H)
    have H (x : U) : ((pullback.fst G.hom B.hom) ⁻¹' {x.1} ∩ Set.range ⇑γ.left).Finite := by
      refine ((((γ.left.imageι ≫ (fst G B).left) ∣_ U).finite_preimage_singleton x).image
        (Scheme.Opens.ι _ ≫ γ.left.imageι)).subset ?_
      have : U.ι ⁻¹' {x.1} = {x} := by ext; simp
      rw [← this, ← Set.preimage_comp, ← TopCat.coe_comp, ← Scheme.Hom.comp_base,
        morphismRestrict_ι, ← Category.assoc, Scheme.Hom.comp_base (_ ≫ _) (fst G B).left,
        TopCat.coe_comp, Set.preimage_comp, Set.image_preimage_eq_inter_range]
      simp only [Scheme.Hom.comp_base, TopCat.coe_comp, Set.range_comp, Scheme.Opens.range_ι]
      dsimp
      rw [Set.image_preimage_eq_inter_range, Scheme.IdealSheafData.range_subschemeι,
        Scheme.Hom.support_ker, ← Set.inter_assoc, ← Set.preimage_inter,
        Set.singleton_inter_of_mem x.2, IsClosed.closure_eq
        (by exact γ.left.isClosedMap.isClosed_range)]
    refine ⟨U, hxU, fun y hy hyU ↦ ?_⟩
    have hx : IsClosed {(fst G G).left y} := by simpa using (fst G G).left.isClosedMap _ hy
    let x : 𝟙_ _ ⟶ G := Over.homMk (pointOfClosedPoint G.hom _ hx) (by simp)
    let α : G ⊗ G ⟶ G ⊗ G := (toUnit _ ≫ x) ⊗ₘ 𝟙 _
    let α' : G ⟶ G ⊗ G := lift (toUnit _ ≫ x) (𝟙 _)
    have hα : α = snd G G ≫ α' := by ext1 <;> simp [α, α']
    have hα' : α' = lift (𝟙 G) (𝟙 G) ≫ α := by ext1 <;> simp [α, α']
    have hrange : Set.range α.left = Set.range α'.left := by
      apply subset_antisymm
      · rw [hα, Over.comp_left, Scheme.Hom.comp_base, TopCat.coe_comp]
        exact Set.range_comp_subset_range _ _
      · rw [hα', Over.comp_left, Scheme.Hom.comp_base, TopCat.coe_comp]
        exact Set.range_comp_subset_range _ _
    have hS : (fst G G).left ⁻¹' {(fst G G).left y} = Set.range α.left := by
      rw [Over.tensorHom_left]
      simp [Set.range_comp, Scheme.Pullback.range_map, x]
    refine subsingleton_image_of_finite_of_isPreconnected
      (hx.preimage (fst G G).left.continuous) ?_ γ.left.continuous
      γ.left.isClosedMap ((H ⟨_, hyU⟩).subset (Set.image_subset_iff.mpr fun _ ↦ by
        simp [← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base, γ])) ?_ ?_
    · rw [hS, hrange]; exact isPreconnected_range α'.left.continuous
    · exact ⟨y, by simp, rfl⟩
    · refine ⟨(fst G G ≫ lift (𝟙 G) (toUnit G ≫ η[G])).left y, ?_, ?_⟩
      · simp [← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base]
      · have hEq : (fst G G ≫ lift (𝟙 G) (toUnit G ≫ η[G])) ≫ γ = ε := by
          ext1
          · simp [γ, ε, σ]
          · simp only [γ, ε, σ, Category.assoc, lift_snd, h₂]
        rw [← Scheme.Hom.comp_apply, ← Over.comp_left, hEq]
  -- The good locus `A` is open.
  let A : Set G.left := {x | ∃ U : G.left.Opens, x ∈ U ∧
    ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y ∈ U → γ.left y = ε.left y}
  have hAopen : IsOpen A := by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨U, hxU, hU⟩
    exact ⟨U, fun z hz ↦ ⟨U, hz, hU⟩, U.2, hxU⟩
  -- Closed points over the identity are good.
  have hgood_e : ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y = η[G].left point →
      γ.left y = ε.left y := by
    intro y hy hye
    obtain ⟨⟨c, hc⟩, e⟩ := (pointEquivClosedPoint (G ⊗ G).hom).surjective ⟨y, hy⟩
    obtain rfl : c point = y := congr(($e).1)
    let c' : 𝟙_ (Over S) ⟶ G := Over.homMk c hc ≫ snd G G
    let fc : 𝟙_ (Over S) ⟶ 𝟙_ (Over S) ⊗ G := lift (𝟙 _) c'
    have : c ≫ pullback.fst G.hom G.hom = η[G].left :=
      ext_of_apply_closedPoint_eq G.hom (by simpa) (by simp) (by simpa)
    have H₁ : c = fc.left ≫ (η[G] ▷ G).left := by dsimp; ext <;> simp [fc, c', S, this]
    have H₃ : fc ≫ η[G] ▷ G = c' ≫ lift (toUnit G ≫ η[G]) (𝟙 G) := by
      ext1 <;> simp [fc, c', S]
    have H₂ : fc ≫ η[G] ▷ G ≫ γ = lift η[G] η[B] := by
      rw [reassoc_of% H₃]
      ext1
      · simp [γ, S]
      · simp only [γ, lift_snd, Category.assoc, h₁]
        simp [S]
    have H₄ : fc ≫ η[G] ▷ G ≫ ε = lift η[G] η[B] := by
      rw [reassoc_of% H₃]
      ext1
      · simp [ε, σ, S]
      · simp [ε, σ, S]
    have e1 := congr(($H₂).left point)
    have e2 := congr(($H₄).left point)
    rw [H₁]
    simp only [Over.comp_left, Scheme.Hom.comp_apply] at e1 e2 ⊢
    exact e1.trans e2.symm
  have heA : η[G].left point ∈ A := by
    have hx : IsClosed {η[G].left point} := by simpa using η[G].left.isClosedMap _ hpoint
    obtain ⟨U, hU, H⟩ := hloc _ hx hgood_e
    exact ⟨U, hU, H⟩
  -- The bad locus `W` is open.
  let Δ : G ⊗ B ⟶ (G ⊗ B) ⊗ (G ⊗ B) := lift (𝟙 _) (𝟙 _)
  have : IsClosedImmersion (Δ.left ≫ (fst (G ⊗ B) (G ⊗ B)).left) := by
    rw [← Over.comp_left]; simp only [Δ, lift_fst, Over.id_left]; infer_instance
  have : IsClosedImmersion Δ.left := .of_comp _ (g := (fst (G ⊗ B) (G ⊗ B)).left)
  let W : Set (G ⊗ G).left := (lift γ ε).left ⁻¹' (Set.range Δ.left)ᶜ
  have hWopen : IsOpen W :=
    (Δ.left.isClosedEmbedding.isClosed_range.isOpen_compl).preimage (lift γ ε).left.continuous
  have hW₁ : ∀ y, γ.left y ≠ ε.left y → y ∈ W := by
    rintro y hne ⟨w, hw⟩
    apply hne
    have e₁ := congr((fst (G ⊗ B) (G ⊗ B)).left $hw)
    have e₂ := congr((snd (G ⊗ B) (G ⊗ B)).left $hw)
    simp only [← Scheme.Hom.comp_apply, ← Over.comp_left, Δ, lift_fst, lift_snd,
      Over.id_left] at e₁ e₂
    exact e₂.symm.trans e₁ |>.symm
  have hW₂ : ∀ y, IsClosed {y} → γ.left y = ε.left y → y ∉ W := by
    intro y hy hyy hyW
    obtain ⟨⟨c, hc⟩, e⟩ := (pointEquivClosedPoint (G ⊗ G).hom).surjective ⟨y, hy⟩
    obtain rfl : c point = y := congr(($e).1)
    let c' : 𝟙_ (Over S) ⟶ G ⊗ G := Over.homMk c hc
    have hcc : c' ≫ γ = c' ≫ ε := by
      apply Over.OverMorphism.ext
      refine ext_of_apply_closedPoint_eq (G ⊗ B).hom ?_ ?_ ?_
      · exact Over.w (c' ≫ γ)
      · exact Over.w (c' ≫ ε)
      · simp only [c', Over.comp_left, Over.homMk_left, Scheme.Hom.comp_apply]
        exact hyy
    apply hyW
    refine ⟨γ.left (c point), ?_⟩
    have : c' ≫ lift γ ε = c' ≫ γ ≫ Δ := by
      ext1
      · simp only [Category.assoc, lift_fst, Δ, Category.comp_id]
      · simp only [Category.assoc, lift_snd, Δ, Category.comp_id, hcc]
    have := congr(($this).left point)
    simp only [c', Over.comp_left, Over.homMk_left, Scheme.Hom.comp_apply] at this
    exact this.symm
  let V : Set G.left := (fst G G).left '' W
  have hVopen : IsOpen V := (fst G G).left.isOpenMap _ hWopen
  have hAV₁ : A ∩ V = ∅ := by
    by_contra hne
    obtain ⟨x, ⟨hxA, hxV⟩, hx⟩ := nonempty_inter_closedPoints
      (Set.nonempty_iff_ne_empty.mpr hne) (hAopen.inter hVopen).isLocallyClosed
    obtain ⟨w, hwW, rfl⟩ := hxV
    obtain ⟨y, ⟨hyW, hy₁⟩, hy⟩ := nonempty_inter_closedPoints (Z := W ∩ (fst G G).left ⁻¹' {(fst G G).left w})
      ⟨w, hwW, rfl⟩ (hWopen.isLocallyClosed.inter
        (hx.preimage (fst G G).left.continuous).isLocallyClosed)
    obtain ⟨U, hU, HU⟩ := hxA
    have hy₁' : (fst G G).left y = (fst G G).left w := hy₁
    exact hW₂ y hy (HU y hy (by rw [hy₁']; exact hU)) hyW
  have hAV₂ : A ∪ V = Set.univ := by
    by_contra hne
    have hc : IsClosed (A ∪ V)ᶜ := (hAopen.union hVopen).isClosed_compl
    obtain ⟨x, hxc, hx⟩ := nonempty_inter_closedPoints
      (by rwa [Set.nonempty_compl]) hc.isLocallyClosed
    simp only [Set.mem_compl_iff, Set.mem_union, not_or] at hxc
    apply hxc.1
    by_cases hg : ∀ y : (G ⊗ G).left, IsClosed {y} → (fst G G).left y = x → γ.left y = ε.left y
    · obtain ⟨U, hU, H⟩ := hloc x hx hg
      exact ⟨U, hU, H⟩
    · push Not at hg
      obtain ⟨y, -, hy, hne⟩ := hg
      exact absurd ⟨y, hW₁ y hne, hy⟩ hxc.2
  have hAclosed : IsClosed A := by
    have : A = Vᶜ := by
      ext x
      constructor
      · intro hx hxV
        exact (Set.ext_iff.mp hAV₁ x).mp ⟨hx, hxV⟩
      · intro hx
        have := (Set.ext_iff.mp hAV₂ x).mpr trivial
        exact this.resolve_right hx
    rw [this]; exact hVopen.isClosed_compl
  have hAuniv : A = Set.univ :=
    (isClopen_iff.mp ⟨hAclosed, hAopen⟩).resolve_left (Set.nonempty_iff_ne_empty.mp ⟨_, heA⟩)
  ext1
  refine ext_of_apply_eq B.hom (S := Set.univ) isOpen_univ.isLocallyClosed dense_univ ?_ ?_
  · intro y _ hy
    obtain ⟨U, hU, HU⟩ : (fst G G).left y ∈ A := by rw [hAuniv]; trivial
    have := HU y hy hU
    convert congr((snd G B).left $this) using 1
    · simp [γ, ← Scheme.Hom.comp_apply]
    · simp [ε, σ, ← Scheme.Hom.comp_apply, -Scheme.Hom.comp_base]
  · simp

#print axioms rigidity_of_isAlgClosed

theorem hom_key_of_isAlgClosed {K : Type u} [Field K] [IsAlgClosed K]
    (A B : Over (Spec (.of K))) [GrpObj A] [GrpObj B] [IsProper A.hom] [IsProper B.hom]
    [ConnectedSpace A.left] [IsReduced (A ⊗ A).left] (α : A ⟶ B) :
    (fst A A * snd A A) ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹) *
      (snd A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ *
      (fst A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ = 1 := by
  rw [Hom.one_def (X := A ⊗ A)]
  refine rigidity_of_isAlgClosed A B _ ?_ ?_
  · simp only [comp_mul, comp_mul_assoc, GrpObj.comp_inv, lift_fst, lift_snd, lift_fst_assoc, lift_snd_assoc, ← Hom.one_def,
      Category.id_comp, _root_.one_mul, comp_one_assoc]
    group
  · simp only [comp_mul, comp_mul_assoc, GrpObj.comp_inv, lift_fst, lift_snd, lift_fst_assoc, lift_snd_assoc, ← Hom.one_def,
      Category.id_comp, _root_.mul_one, comp_one_assoc]
    group

#print axioms hom_key_of_isAlgClosed

theorem comm_of_isAlgClosed {K : Type u} [Field K] [IsAlgClosed K]
    (G : Over (Spec (.of K))) [GrpObj G] [IsProper G.hom]
    [ConnectedSpace G.left] [IsReduced (G ⊗ G).left] :
    GrpObj.commutator G = toUnit _ ≫ η[G] := by
  refine rigidity_of_isAlgClosed G G _ ?_ ?_
  · rw [GrpObj.lift_commutator_eq_mul_mul_inv_inv, ← Hom.one_def]
    simp
  · rw [GrpObj.lift_commutator_eq_mul_mul_inv_inv, ← Hom.one_def]
    simp

#print axioms comm_of_isAlgClosed

theorem connectedSpace_baseChange {K : Type u} [Field K] (G : Over (Spec (.of K))) [GrpObj G]
    [ConnectedSpace G.left] :
    ConnectedSpace ((Over.pullback (Spec.map (CommRingCat.ofHom
      (algebraMap K (AlgebraicClosure K))))).obj G).left := by
  have : IsIntegralHom (Spec.map (CommRingCat.ofHom (algebraMap K (AlgebraicClosure K)))) := by
    rw [IsIntegralHom.SpecMap_iff]
    exact fun x ↦ Algebra.IsIntegral.isIntegral x
  exact connectedSpace_pullback_of_section G.hom η[G].left (Over.w η[G]) _

#print axioms connectedSpace_baseChange

/-- A complete connected group variety over a field k is commutative: if G is a group variety
over k (a geometrically reduced group scheme over k) that is complete (proper over k) and
connected, then xy = yx for all x and y in G. -/
theorem complete_connected_group_variety_is_commutative {K : Type u} [Field K]
    (G : Over (Spec (.of K))) [GrpObj G] [IsProper G.hom] [ConnectedSpace G.left]
    [GeometricallyReduced G.hom] :
    IsCommMonObj G := by
  let f := Spec.map (CommRingCat.ofHom <| algebraMap K (AlgebraicClosure K))
  let G' := (Over.pullback f).obj G
  have : IsProper G'.hom := by dsimp [G']; infer_instance
  have : ConnectedSpace G'.left := connectedSpace_baseChange G
  have : IsReduced (G' ⊗ G').left := by dsimp [G']; infer_instance
  let : GrpObj G' := Functor.grpObjObj
  have := comm_of_isAlgClosed G'
  rw [isCommMonObj_iff_commutator_eq_toUnit_η]
  apply (Over.pullback f).map_injective
  rw [← cancel_epi (Functor.Monoidal.μIso (Over.pullback f) G G).hom]
  dsimp [GrpObj.commutator] at this ⊢
  simpa only [Functor.map_mul, one_eq_one, comp_one, Functor.map_one, Functor.map_inv',
    comp_mul, GrpObj.comp_inv, Functor.Monoidal.μ_fst, Functor.Monoidal.μ_snd]

/-- Every morphism α : A → B between abelian varieties (complete connected group varieties over a
field k) is a homomorphism h followed by the translation by α(0): α(x) = h(x) + α(0). -/
theorem morphism_of_abelian_varieties_is_homomorphism_plus_translation {K : Type u} [Field K]
    (A B : Over (Spec (.of K))) [GrpObj A] [GrpObj B]
    [IsProper A.hom] [ConnectedSpace A.left] [GeometricallyReduced A.hom]
    [IsProper B.hom] [ConnectedSpace B.left] [GeometricallyReduced B.hom] (α : A ⟶ B) :
    ∃ h : A ⟶ B, IsMonHom h ∧ α = h * (toUnit A ≫ η[A] ≫ α) := by
  refine ⟨α * (toUnit A ≫ η[A] ≫ α)⁻¹, ?_, (inv_mul_cancel_right _ _).symm⟩
  have hc : toUnit A ≫ η[A] ≫ α = (1 : A ⟶ A) ≫ α := by rw [Hom.one_def, Category.assoc]
  rw [hc]
  have key : (fst A A * snd A A) ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹) *
      (snd A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ *
      (fst A A ≫ (α * ((1 : A ⟶ A) ≫ α)⁻¹))⁻¹ = 1 := by
    let f := Spec.map (CommRingCat.ofHom <| algebraMap K (AlgebraicClosure K))
    let A' := (Over.pullback f).obj A
    let B' := (Over.pullback f).obj B
    have : IsProper A'.hom := by dsimp [A']; infer_instance
    have : IsProper B'.hom := by dsimp [B']; infer_instance
    have : ConnectedSpace A'.left := connectedSpace_baseChange A
    have : IsReduced (A' ⊗ A').left := by dsimp [A']; infer_instance
    let : GrpObj A' := Functor.grpObjObj
    let : GrpObj B' := Functor.grpObjObj
    have := hom_key_of_isAlgClosed A' B' ((Over.pullback f).map α)
    apply (Over.pullback f).map_injective
    rw [← cancel_epi (Functor.Monoidal.μIso (Over.pullback f) A A).hom]
    simpa only [Functor.map_mul, one_eq_one, comp_one, comp_one_assoc, Functor.map_one,
      Functor.map_inv', Functor.map_comp, comp_mul, comp_mul_assoc, GrpObj.comp_inv,
      Functor.Monoidal.μ_fst, Functor.Monoidal.μ_snd, Functor.Monoidal.μ_fst_assoc,
      Functor.Monoidal.μ_snd_assoc, Functor.Monoidal.μIso_hom] using this
  set h := α * ((1 : A ⟶ A) ≫ α)⁻¹
  have key' : (fst A A * snd A A) ≫ h = fst A A ≫ h * snd A A ≫ h := by
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at key; exact key
  refine ⟨?_, ?_⟩
  · simp only [h, comp_mul, GrpObj.comp_inv, comp_one_assoc, ← one_eq_one]
    rw [one_eq_one, Hom.one_def, toUnit_unique (toUnit _) (𝟙 _), Category.id_comp,
      mul_inv_cancel, ← one_eq_one]
  · rw [MonObj.mul_eq_mul A, key', Hom.mul_def]
    congr 1

-- The curve y^2 = x^3 - 2 has 6 affine points over F_7 (x = 3, 5, 6, two y each), so 7 with O.
example : ((Finset.univ : Finset (ZMod 7 × ZMod 7)).filter
    (fun p => p.2 ^ 2 = p.1 ^ 3 - 2)).card = 6 := by decide

-- The affine maps z ↦ az + b of the line: 2z after z + 1 is 2z + 2, z + 1 after 2z is 2z + 1.
example : ∀ z : ZMod 7, 2 * (z + 1) = 2 * z + 2 ∧ 2 * z + 1 ≠ 2 * z + 2 := by decide

-- Of the 42 × 42 = 1764 ordered pairs of affine maps mod 7, exactly 294 commute:
-- (a, b) and (c, d) commute when a d + b = c b + d.
example : ((Finset.univ : Finset ((ZMod 7 × ZMod 7) × (ZMod 7 × ZMod 7))).filter
    (fun q => q.1.1 ≠ 0 ∧ q.2.1 ≠ 0 ∧
      q.1.1 * q.2.2 + q.1.2 = q.2.1 * q.1.2 + q.2.2)).card = 294 := by decide +kernel

-- The 6 affine maps mod 3, a finite and disconnected group: 18 of its 36 pairs commute.
example : ((Finset.univ : Finset ((ZMod 3 × ZMod 3) × (ZMod 3 × ZMod 3))).filter
    (fun q => q.1.1 ≠ 0 ∧ q.2.1 ≠ 0 ∧
      q.1.1 * q.2.2 + q.1.2 = q.2.1 * q.1.2 + q.2.2)).card = 18 := by decide

-- x ↦ x^2 on the line fixes 0 but does not add: (1 + 1)^2 = 4, 1^2 + 1^2 = 2.
example : ((1 : ℤ) + 1) ^ 2 = 4 ∧ (1 : ℤ) ^ 2 + 1 ^ 2 = 2 := by norm_num

#print axioms complete_connected_group_variety_is_commutative
#print axioms morphism_of_abelian_varieties_is_homomorphism_plus_translation
