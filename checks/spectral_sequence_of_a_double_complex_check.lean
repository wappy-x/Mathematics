-- The spectral sequence of a double complex: for projective resolutions P of M and Q of N, the total complex of P ⊗ Q has the homology of P ⊗ N, so Tor computed by resolving M equals Tor computed by resolving N.
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Homology.Monoidal
import Mathlib.CategoryTheory.Preadditive.Projective.Resolution
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Homology.Refinements
import Mathlib.Algebra.Homology.BifunctorFlip
import Mathlib.RingTheory.Flat.CategoryTheory
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.CategoryTheory.Abelian.Refinements

open CategoryTheory MonoidalCategory

universe u

variable {R : Type u} [CommRing R]

section Staircase

open Limits HomologicalComplex
variable {C : Type*} [Category C] [Abelian C] (F : C ⥤ C ⥤ C)
  [F.PreservesZeroMorphisms] [∀ X, (F.obj X).PreservesZeroMorphisms]
  (K₁ K₂ : ChainComplex C ℕ) [HasMapBifunctor K₁ K₂ F (ComplexShape.down ℕ)]

noncomputable def ssPr (i j n : ℕ) :
    (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X n ⟶ (F.obj (K₁.X i)).obj (K₂.X j) :=
  mapBifunctorDesc (K₁ := K₁) (K₂ := K₂) (F := F) (c := ComplexShape.down ℕ) (j := n)
    (fun i' j' _ => if hh : i' = i ∧ j' = j then eqToHom (by rw [hh.1, hh.2]) else 0)

@[reassoc]
lemma ss_ι_pr_self (i j n : ℕ) (h : i + j = n) :
    ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) i j n h ≫ ssPr F K₁ K₂ i j n = 𝟙 _ := by
  simp [ssPr]

lemma ss_ι_pr_ne (i j i' j' n : ℕ) (h : i + j = n) (hne : i ≠ i') :
    ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) i j n h ≫ ssPr F K₁ K₂ i' j' n = 0 := by
  simp [ssPr, hne]

lemma ss_ι_pr_ne' (i j i' j' n : ℕ) (h : i + j = n) (hne : j ≠ j') :
    ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) i j n h ≫ ssPr F K₁ K₂ i' j' n = 0 := by
  simp [ssPr, hne]

lemma ss_ext (n : ℕ) {A : C} (f g : A ⟶ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X n)
    (H : ∀ i j, i + j = n → f ≫ ssPr F K₁ K₂ i j n = g ≫ ssPr F K₁ K₂ i j n) : f = g := by
  have key : 𝟙 _ = ∑ i ∈ Finset.range (n + 1), ssPr F K₁ K₂ i (n - i) n ≫
      ιMapBifunctorOrZero K₁ K₂ F (ComplexShape.down ℕ) i (n - i) n := by
    ext a b h
    rw [Preadditive.comp_sum, Finset.sum_eq_single a]
    · have e : b = n - a := by
        change a + b = n at h
        omega
      subst e
      rw [ιMapBifunctorOrZero_eq _ _ _ _ _ _ _ h, reassoc_of% (ss_ι_pr_self F K₁ K₂ a (n - a) n h)]
      simp
    · intro i _ hi
      rw [reassoc_of% (ss_ι_pr_ne F K₁ K₂ a b i (n - i) n h (Ne.symm hi)), zero_comp]
    · intro ha
      exfalso
      change a + b = n at h
      simp at ha
      omega
  rw [← Category.comp_id f, ← Category.comp_id g, key, Preadditive.comp_sum, Preadditive.comp_sum]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  simp at hi
  rw [← Category.assoc, ← Category.assoc, H i (n - i) (by omega)]


lemma ss_d₁_pr_ne (i j n a b : ℕ) (hne : i ≠ a + 1) :
    mapBifunctor.d₁ K₁ K₂ F (ComplexShape.down ℕ) i j n ≫ ssPr F K₁ K₂ a b n = 0 := by
  rcases i with _ | i
  · rw [mapBifunctor.d₁_eq_zero _ _ _ _ _ _ _ (by simp), zero_comp]
  · rw [mapBifunctor.d₁_eq' _ _ _ _ (i₁' := i) (by simp), Linear.units_smul_comp, Category.assoc]
    by_cases hh : ComplexShape.π (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (i, j) = n
    · rw [ιMapBifunctorOrZero_eq _ _ _ _ _ _ _ hh, ss_ι_pr_ne _ _ _ _ _ _ _ _ _ (by omega),
        comp_zero, smul_zero]
    · rw [ιMapBifunctorOrZero_eq_zero _ _ _ _ _ _ _ hh, zero_comp, comp_zero, smul_zero]

lemma ss_d₂_pr_ne (i j n a b : ℕ) (hne : i ≠ a) :
    mapBifunctor.d₂ K₁ K₂ F (ComplexShape.down ℕ) i j n ≫ ssPr F K₁ K₂ a b n = 0 := by
  rcases j with _ | j
  · rw [mapBifunctor.d₂_eq_zero _ _ _ _ _ _ _ (by simp), zero_comp]
  · rw [mapBifunctor.d₂_eq' _ _ _ _ _ (i₂' := j) (by simp), Linear.units_smul_comp, Category.assoc]
    by_cases hh : ComplexShape.π (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (i, j) = n
    · rw [ιMapBifunctorOrZero_eq _ _ _ _ _ _ _ hh, ss_ι_pr_ne _ _ _ _ _ _ _ _ _ hne,
        comp_zero, smul_zero]
    · rw [ιMapBifunctorOrZero_eq_zero _ _ _ _ _ _ _ hh, zero_comp, comp_zero, smul_zero]

lemma ss_d₁_pr_self (a b : ℕ) :
    mapBifunctor.d₁ K₁ K₂ F (ComplexShape.down ℕ) (a + 1) b (a + b) ≫ ssPr F K₁ K₂ a b (a + b) =
      (F.map (K₁.d (a + 1) a)).app (K₂.X b) := by
  rw [mapBifunctor.d₁_eq K₁ K₂ F _ (i₁' := a) (by simp) b (a + b) rfl, Linear.units_smul_comp,
    Category.assoc, ss_ι_pr_self]
  simp

lemma ss_d₂_pr_self (a b : ℕ) :
    mapBifunctor.d₂ K₁ K₂ F (ComplexShape.down ℕ) a (b + 1) (a + b) ≫ ssPr F K₁ K₂ a b (a + b) =
      (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (a, b + 1)) •
        (F.obj (K₁.X a)).map (K₂.d (b + 1) b) := by
  rw [mapBifunctor.d₂_eq K₁ K₂ F _ a (i₂' := b) (by simp) (a + b) rfl, Linear.units_smul_comp,
    Category.assoc, ss_ι_pr_self, Category.comp_id]

lemma ss_d_pr (a b : ℕ) :
    (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (a + b + 1) (a + b) ≫ ssPr F K₁ K₂ a b (a + b) =
      ssPr F K₁ K₂ (a + 1) b (a + b + 1) ≫ (F.map (K₁.d (a + 1) a)).app (K₂.X b) +
      (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (a, b + 1)) •
        (ssPr F K₁ K₂ a (b + 1) (a + b + 1) ≫ (F.obj (K₁.X a)).map (K₂.d (b + 1) b)) := by
  ext i j h
  change i + j = a + b + 1 at h
  simp only [mapBifunctor.d_eq, Preadditive.add_comp, Preadditive.comp_add, mapBifunctor.ι_D₁_assoc,
    mapBifunctor.ι_D₂_assoc, Linear.comp_units_smul]
  obtain ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2⟩ :
      (i = a + 1 ∧ j = b) ∨ (i = a ∧ j = b + 1) ∨ (i ≠ a + 1 ∧ i ≠ a) := by omega
  · rw [ss_d₁_pr_self, ss_d₂_pr_ne _ _ _ _ _ _ _ _ (by omega), reassoc_of% (ss_ι_pr_self F K₁ K₂),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ (by omega)), zero_comp, smul_zero]
  · rw [ss_d₂_pr_self, ss_d₁_pr_ne _ _ _ _ _ _ _ _ (by omega), reassoc_of% (ss_ι_pr_self F K₁ K₂),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ (by omega)), zero_comp]
  · rw [ss_d₂_pr_ne _ _ _ _ _ _ _ _ h2, ss_d₁_pr_ne _ _ _ _ _ _ _ _ (by omega),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ h1),
      reassoc_of% (ss_ι_pr_ne F K₁ K₂ _ _ _ _ _ _ h2)]
    simp

lemma ss_d_pr' (a b n : ℕ) (h : a + b = n) :
    (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (n + 1) n ≫ ssPr F K₁ K₂ a b n =
      ssPr F K₁ K₂ (a + 1) b (n + 1) ≫ (F.map (K₁.d (a + 1) a)).app (K₂.X b) +
      (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ) (a, b + 1)) •
        (ssPr F K₁ K₂ a (b + 1) (n + 1) ≫ (F.obj (K₁.X a)).map (K₂.d (b + 1) b)) := by
  subst h
  exact ss_d_pr F K₁ K₂ a b

variable {K₁ K₂} {Y : C} (ε : K₂.X 0 ⟶ Y)

lemma ss_stair
    (hcol : ∀ (i j : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 1))),
      x ≫ (F.obj (K₁.X i)).map (K₂.d (j + 1) j) = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 2))),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d (j + 2) (j + 1)))
    (haug : ∀ (i : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X 0)),
      x ≫ (F.obj (K₁.X i)).map ε = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X 1)),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d 1 0)) :
    ∀ (r n : ℕ) ⦃A : C⦄ (x : A ⟶ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X n),
      x ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d n (n - 1) = 0 →
      (∀ i j, i + j = n → r ≤ i → x ≫ ssPr F K₁ K₂ i j n = 0) →
      x ≫ ssPr F K₁ K₂ n 0 n ≫ (F.obj (K₁.X n)).map ε = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π)
        (z : A' ⟶ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).X (n + 1)),
        π ≫ x = z ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (n + 1) n ∧
        z ≫ ssPr F K₁ K₂ (n + 1) 0 (n + 1) = 0 := by
  intro r
  induction r with
  | zero =>
    intro n A x _ hx _
    have : x = 0 := ss_ext F K₁ K₂ n x 0 (fun i j h => by rw [hx i j h (Nat.zero_le _), zero_comp])
    subst this
    exact ⟨A, 𝟙 A, inferInstance, 0, by simp, by simp⟩
  | succ r ih =>
    intro n A x hcyc hx htop
    by_cases hrn : n < r
    · exact ih n x hcyc (fun i j h hi => hx i j h (by omega)) htop
    obtain ⟨j, rfl⟩ : ∃ j, n = r + j := ⟨n - r, by omega⟩
    obtain ⟨A₁, π₁, hπ₁, y, hy⟩ : ∃ (A₁ : C) (π₁ : A₁ ⟶ A) (_ : Epi π₁)
        (y : A₁ ⟶ (F.obj (K₁.X r)).obj (K₂.X (j + 1))),
        π₁ ≫ x ≫ ssPr F K₁ K₂ r j (r + j) = y ≫ (F.obj (K₁.X r)).map (K₂.d (j + 1) j) := by
      rcases j with _ | j
      · exact haug r _ (by simpa using htop)
      · apply hcol r j
        have h1 := ss_d_pr F K₁ K₂ r j
        have h3 : x ≫ ssPr F K₁ K₂ (r + 1) j (r + j + 1) = 0 := hx (r + 1) j (by omega) le_rfl
        have h4 : x ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j + 1) (r + j) ≫
            ssPr F K₁ K₂ r j (r + j) = 0 := by
          have hcyc' : x ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j + 1) (r + j) = 0 :=
            hcyc
          rw [reassoc_of% hcyc', zero_comp]
        rw [h1, Preadditive.comp_add, reassoc_of% h3, zero_comp, zero_add,
          Linear.comp_units_smul, smul_eq_zero_iff_eq] at h4
        rw [Category.assoc]
        exact h4
    set s := ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ)
      (r, j + 1) with hs
    set z₀ := y ≫ ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) r (j + 1) (r + j + 1) rfl with hz₀
    set x' := π₁ ≫ x - s⁻¹ • (z₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d
      (r + j + 1) (r + j)) with hx'
    have hcomp : ∀ i b, i + b = r + j → r ≤ i → x' ≫ ssPr F K₁ K₂ i b (r + j) = 0 := by
      intro i b hib hri
      have e1 : z₀ ≫ ssPr F K₁ K₂ (i + 1) b (r + j + 1) = 0 := by
        rw [hz₀, Category.assoc, ss_ι_pr_ne F K₁ K₂ r (j + 1) (i + 1) b (r + j + 1) rfl (by omega),
          comp_zero]
      have e4 : z₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j + 1) (r + j) ≫
          ssPr F K₁ K₂ i b (r + j) = (z₀ ≫ ssPr F K₁ K₂ (i + 1) b (r + j + 1)) ≫
            (F.map (K₁.d (i + 1) i)).app (K₂.X b) +
          (ComplexShape.ε₂ (ComplexShape.down ℕ) (ComplexShape.down ℕ) (ComplexShape.down ℕ)
            (i, b + 1)) • ((z₀ ≫ ssPr F K₁ K₂ i (b + 1) (r + j + 1)) ≫
              (F.obj (K₁.X i)).map (K₂.d (b + 1) b)) := by
        rw [ss_d_pr' F K₁ K₂ i b (r + j) hib, Preadditive.comp_add, Linear.comp_units_smul]
        simp only [Category.assoc]
      rw [hx', Preadditive.sub_comp, Linear.units_smul_comp, Category.assoc, Category.assoc, e4, e1,
        zero_comp, zero_add]
      by_cases hir : i = r
      · subst hir
        obtain rfl : b = j := by omega
        have e3 : z₀ ≫ ssPr F K₁ K₂ i (b + 1) (i + b + 1) = y := by
          rw [hz₀, Category.assoc, ss_ι_pr_self, Category.comp_id]
        rw [e3, ← hs, smul_smul, inv_mul_cancel, one_smul]
        rw [hy, sub_self]
      · have e2 : z₀ ≫ ssPr F K₁ K₂ i (b + 1) (r + j + 1) = 0 := by
          rw [hz₀, Category.assoc,
            ss_ι_pr_ne F K₁ K₂ r (j + 1) i (b + 1) (r + j + 1) rfl (Ne.symm hir), comp_zero]
        rw [e2, zero_comp, smul_zero, smul_zero, sub_zero, hx i b hib (by omega), comp_zero]
    have hcyc' : x' ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (r + j) (r + j - 1) = 0 := by
      rw [hx', Preadditive.sub_comp, Category.assoc, hcyc, comp_zero, Linear.units_smul_comp,
        Category.assoc, HomologicalComplex.d_comp_d, comp_zero, smul_zero, sub_zero]
    obtain ⟨A₂, π₂, hπ₂, z', hz'1, hz'2⟩ := ih (r + j) x' hcyc' hcomp
      (by rw [reassoc_of% (hcomp (r + j) 0 rfl (by omega)), zero_comp])
    refine ⟨A₂, π₂ ≫ π₁, epi_comp _ _, z' + s⁻¹ • (π₂ ≫ z₀), ?_, ?_⟩
    · have : π₁ ≫ x = x' + s⁻¹ • (z₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d
          (r + j + 1) (r + j)) := by rw [hx', sub_add_cancel]
      rw [Category.assoc, this, Preadditive.comp_add, hz'1, Linear.comp_units_smul]
      simp only [Preadditive.add_comp, Linear.units_smul_comp, Category.assoc]
    · rw [Preadditive.add_comp, hz'2, zero_add, Linear.units_smul_comp, hz₀, Category.assoc,
        Category.assoc, ss_ι_pr_ne' F K₁ K₂ r (j + 1) (r + j + 1) 0 (r + j + 1) rfl (by omega),
        comp_zero, comp_zero, smul_zero]

omit [∀ X, (F.obj X).PreservesZeroMorphisms] in
lemma ss_flip_map_zero (X Z : C) : (F.flip.obj Y).map (0 : X ⟶ Z) = 0 := by
  simp

instance ss_flip_pzm : (F.flip.obj Y).PreservesZeroMorphisms :=
  ⟨fun X Z => ss_flip_map_zero F X Z⟩

variable (K₁)

noncomputable def ssMap (hε : K₂.d 1 0 ≫ ε = 0) :
    mapBifunctor K₁ K₂ F (ComplexShape.down ℕ) ⟶
      ((F.flip.obj Y).mapHomologicalComplex (ComplexShape.down ℕ)).obj K₁ where
  f n := ssPr F K₁ K₂ n 0 n ≫ (F.obj (K₁.X n)).map ε
  comm' i j hij := by
    obtain rfl : i = j + 1 := by simpa using hij.symm
    dsimp
    rw [← Category.assoc _ (ssPr F K₁ K₂ j 0 j), ss_d_pr' F K₁ K₂ j 0 j (add_zero j)]
    simp only [zero_add, Preadditive.add_comp, Linear.units_smul_comp, Category.assoc,
      ← Functor.map_comp, hε, Functor.map_zero, comp_zero, smul_zero, add_zero, NatTrans.naturality]

lemma ssMap_f (hε : K₂.d 1 0 ≫ ε = 0) (n : ℕ) :
    (ssMap F K₁ ε hε).f n = ssPr F K₁ K₂ n 0 n ≫ (F.obj (K₁.X n)).map ε := rfl

lemma ss_next_down (k : ℕ) : (ComplexShape.down ℕ).next k = k - 1 := by
  cases k with
  | zero => simp
  | succ k => simp

lemma ss_quasiIsoAt (hε : K₂.d 1 0 ≫ ε = 0)
    (hcol : ∀ (i j : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 1))),
      x ≫ (F.obj (K₁.X i)).map (K₂.d (j + 1) j) = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X (j + 2))),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d (j + 2) (j + 1)))
    (haug : ∀ (i : ℕ) ⦃A : C⦄ (x : A ⟶ (F.obj (K₁.X i)).obj (K₂.X 0)),
      x ≫ (F.obj (K₁.X i)).map ε = 0 →
      ∃ (A' : C) (π : A' ⟶ A) (_ : Epi π) (y : A' ⟶ (F.obj (K₁.X i)).obj (K₂.X 1)),
        π ≫ x = y ≫ (F.obj (K₁.X i)).map (K₂.d 1 0))
    (hepi : ∀ i, Epi ((F.obj (K₁.X i)).map ε)) (k : ℕ) :
    QuasiIsoAt (ssMap F K₁ ε hε) k := by
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have hmono : Mono (homologyMap (ssMap F K₁ ε hε) k) := by
    rw [mono_homologyMap_iff_up_to_refinements _ (k + 1) k (k - 1) (by simp) (ss_next_down k)]
    intro A x₂ hx₂ y₁ hxy
    obtain ⟨A₁, π₁, hπ₁, w, hw⟩ := surjective_up_to_refinements_of_epi
      ((F.obj (K₁.X (k + 1))).map ε) y₁
    set ι₀ := ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) (k + 1) 0 (k + 1) rfl with hι₀
    set x' := π₁ ≫ x₂ - w ≫ ι₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (k + 1) k with hx'
    have hcyc : x' ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d k (k - 1) = 0 := by
      rw [hx', Preadditive.sub_comp, Category.assoc, hx₂, comp_zero, Category.assoc, Category.assoc,
        HomologicalComplex.d_comp_d, comp_zero, comp_zero, sub_zero]
    have hι₀f : ι₀ ≫ (ssMap F K₁ ε hε).f (k + 1) = (F.obj (K₁.X (k + 1))).map ε := by
      rw [ssMap_f, hι₀, ss_ι_pr_self_assoc]
    have htop : x' ≫ ssPr F K₁ K₂ k 0 k ≫ (F.obj (K₁.X k)).map ε = 0 := by
      rw [← ssMap_f F K₁ ε hε, hx', Preadditive.sub_comp, Category.assoc, hxy, Category.assoc,
        Category.assoc, ← (ssMap F K₁ ε hε).comm, reassoc_of% hι₀f, ← reassoc_of% hw, sub_self]
    obtain ⟨A₂, π₂, hπ₂, z, hz, -⟩ := ss_stair F ε hcol haug (k + 1) k x' hcyc
      (fun i j h hi => by omega) htop
    refine ⟨A₂, π₂ ≫ π₁, epi_comp _ _, z + π₂ ≫ w ≫ ι₀, ?_⟩
    have : π₁ ≫ x₂ = x' + w ≫ ι₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (k + 1) k := by
      rw [hx', sub_add_cancel]
    rw [Category.assoc, this, Preadditive.comp_add, hz, Preadditive.add_comp]
    simp only [Category.assoc]
  have hepi' : Epi (homologyMap (ssMap F K₁ ε hε) k) := by
    rw [epi_homologyMap_iff_up_to_refinements _ (k + 1) k (k - 1) (by simp) (ss_next_down k)]
    intro A y₂ hy₂
    obtain ⟨A₁, π₁, hπ₁, w, hw⟩ := surjective_up_to_refinements_of_epi
      ((F.obj (K₁.X k)).map ε) y₂
    set x₀ := w ≫ ιMapBifunctor K₁ K₂ F (ComplexShape.down ℕ) k 0 k rfl with hx₀
    have hx₀f : x₀ ≫ (ssMap F K₁ ε hε).f k = π₁ ≫ y₂ := by
      rw [ssMap_f, hx₀, Category.assoc, ss_ι_pr_self_assoc, hw]
    cases k with
    | zero =>
      refine ⟨A₁, π₁, hπ₁, x₀, ?_, 0, ?_⟩
      · rw [(mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).shape 0 (0 - 1) (by simp), comp_zero]
      · rw [zero_comp, add_zero, hx₀f]
    | succ m =>
      set u := x₀ ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (m + 1) m with hu
      have hcyc : u ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d m (m - 1) = 0 := by
        rw [hu, Category.assoc, HomologicalComplex.d_comp_d, comp_zero]
      have htop : u ≫ ssPr F K₁ K₂ m 0 m ≫ (F.obj (K₁.X m)).map ε = 0 := by
        have hy₂' : y₂ ≫ (((F.flip.obj Y).mapHomologicalComplex (ComplexShape.down ℕ)).obj K₁).d
            (m + 1) m = 0 := hy₂
        rw [← ssMap_f F K₁ ε hε, hu, Category.assoc, ← (ssMap F K₁ ε hε).comm, reassoc_of% hx₀f,
          hy₂', comp_zero]
      obtain ⟨A₂, π₂, hπ₂, z, hz1, hz2⟩ := ss_stair F ε hcol haug (m + 1) m u hcyc
        (fun i j h hi => by omega) htop
      refine ⟨A₂, π₂ ≫ π₁, epi_comp _ _, π₂ ≫ x₀ - z, ?_, 0, ?_⟩
      · show (π₂ ≫ x₀ - z) ≫ (mapBifunctor K₁ K₂ F (ComplexShape.down ℕ)).d (m + 1) m = 0
        rw [Preadditive.sub_comp, Category.assoc, ← hu, hz1, sub_self]
      · rw [zero_comp, add_zero, Preadditive.sub_comp]
        simp only [Category.assoc]
        rw [hx₀f, ssMap_f, reassoc_of% hz2, zero_comp, sub_zero]
  exact isIso_of_mono_of_epi _

#print axioms ss_ι_pr_self
#print axioms ss_ι_pr_ne
#print axioms ss_ι_pr_ne'
#print axioms ss_ext
#print axioms ss_d₁_pr_ne
#print axioms ss_d₂_pr_ne
#print axioms ss_d₁_pr_self
#print axioms ss_d₂_pr_self
#print axioms ss_d_pr
#print axioms ss_d_pr'
#print axioms ss_stair
#print axioms ss_flip_map_zero
#print axioms ssMap_f
#print axioms ss_next_down
#print axioms ss_quasiIsoAt

end Staircase

@[instance_reducible]
def ssSymm : TotalComplexShapeSymmetry (ComplexShape.down ℕ) (ComplexShape.down ℕ)
    (ComplexShape.down ℕ) where
  symm p q := add_comm q p
  σ p q := (-1 : ℤˣ) ^ (p * q)
  σ_ε₁ := by
    rintro _ p rfl q
    simp only [ComplexShape.ε₁, ComplexShape.ε₂]
    dsimp
    rw [mul_one, add_mul, one_mul, pow_add, mul_comm]
  σ_ε₂ := by
    rintro p _ q rfl
    simp only [ComplexShape.ε₁, ComplexShape.ε₂]
    dsimp
    rw [one_mul, mul_add, mul_one, pow_add, mul_assoc, Int.units_mul_self, mul_one]

lemma ss_epi_whiskerLeft (X : ModuleCat.{u} R) {A B : ModuleCat.{u} R} (f : A ⟶ B) (hf : Epi f) :
    Epi (X ◁ f) := by
  rw [ModuleCat.epi_iff_surjective]
  change Function.Surjective (ModuleCat.Hom.hom (X ◁ f))
  rw [ModuleCat.hom_whiskerLeft]
  exact LinearMap.lTensor_surjective _ ((ModuleCat.epi_iff_surjective f).1 hf)

lemma ss_epi_whiskerRight (X : ModuleCat.{u} R) {A B : ModuleCat.{u} R} (f : A ⟶ B) (hf : Epi f) :
    Epi (f ▷ X) := by
  rw [ModuleCat.epi_iff_surjective]
  change Function.Surjective (ModuleCat.Hom.hom (f ▷ X))
  rw [ModuleCat.hom_whiskerRight]
  exact LinearMap.rTensor_surjective _ ((ModuleCat.epi_iff_surjective f).1 hf)

lemma ss_total_iso {M N : ModuleCat.{u} R}
    (P : ProjectiveResolution M) (Q : ProjectiveResolution N) (k : ℕ) :
    Nonempty
      ((HomologicalComplex.tensorObj P.complex Q.complex).homology k ≅
        (((tensorRight N).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex).homology k) := by
  have hS : (ShortComplex.mk _ _ Q.complex_d_comp_π_f_zero).Exact :=
    ShortComplex.exact_of_g_is_cokernel _ Q.isColimitCokernelCofork
  have hπ : Epi (Q.π.f 0) := inferInstance
  have := ss_quasiIsoAt (curriedTensor (ModuleCat.{u} R)) P.complex (Y := N) (Q.π.f 0)
    Q.complex_d_comp_π_f_zero
    (fun i j A x hx => (Module.Flat.lTensor_shortComplex_exact (P.complex.X i) _
      (Q.exact_succ j)).exact_up_to_refinements x hx)
    (fun i A x hx => (Module.Flat.lTensor_shortComplex_exact (P.complex.X i) _
      hS).exact_up_to_refinements x hx)
    (fun i => ss_epi_whiskerLeft _ _ hπ) k
  exact ⟨isoOfQuasiIsoAt (ssMap (curriedTensor (ModuleCat.{u} R)) P.complex (Y := N) (Q.π.f 0)
    Q.complex_d_comp_π_f_zero) k⟩

#print axioms ss_epi_whiskerLeft
#print axioms ss_epi_whiskerRight
#print axioms ss_total_iso

/-- Tor is balanced: if `P` is a projective (for instance free) resolution of `M` and `Q` a
projective resolution of `N`, then for every degree `k` the homology of `P ⊗ N` (Tor by
resolving `M`) is isomorphic to the homology of `M ⊗ Q` (Tor by resolving `N`). -/
theorem tor_balanced {M N : ModuleCat.{u} R}
    (P : ProjectiveResolution M) (Q : ProjectiveResolution N) (k : ℕ) :
    Nonempty
      ((((tensorRight N).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex).homology k ≅
        (((tensorLeft M).mapHomologicalComplex (ComplexShape.down ℕ)).obj Q.complex).homology k) := by
  let := ssSymm
  obtain ⟨e₁⟩ := ss_total_iso P Q k
  have hS : (ShortComplex.mk _ _ P.complex_d_comp_π_f_zero).Exact :=
    ShortComplex.exact_of_g_is_cokernel _ P.isColimitCokernelCofork
  have hπ : Epi (P.π.f 0) := inferInstance
  have := ss_quasiIsoAt (curriedTensor (ModuleCat.{u} R)).flip Q.complex (Y := M) (P.π.f 0)
    P.complex_d_comp_π_f_zero
    (fun i j A x hx => (Module.Flat.rTensor_shortComplex_exact (Q.complex.X i) _
      (P.exact_succ j)).exact_up_to_refinements x hx)
    (fun i A x hx => (Module.Flat.rTensor_shortComplex_exact (Q.complex.X i) _
      hS).exact_up_to_refinements x hx)
    (fun i => ss_epi_whiskerRight _ _ hπ) k
  exact ⟨e₁.symm ≪≫ HomologicalComplex.homologyMapIso
    (HomologicalComplex.mapBifunctorFlipIso P.complex Q.complex (curriedTensor _)
      (ComplexShape.down ℕ)).symm k ≪≫
    isoOfQuasiIsoAt (ssMap (curriedTensor (ModuleCat.{u} R)).flip Q.complex
      (Y := M) (P.π.f 0) P.complex_d_comp_π_f_zero) k⟩

/-- The columns-first spectral sequence of the double complex `P_p ⊗ Q_q` collapses: when `Q` is a
projective resolution of `N`, each column `P_p ⊗ Q` has homology `P_p ⊗ N` in row 0 only, so the
homology of the total complex `Tot(P ⊗ Q)` in degree `k` is the homology of `P ⊗ N` in degree `k`. -/
theorem homology_total_tensor_iso_homology_tensor_right {M N : ModuleCat.{u} R}
    (P : ProjectiveResolution M) (Q : ProjectiveResolution N) (k : ℕ) :
    Nonempty
      ((HomologicalComplex.tensorObj P.complex Q.complex).homology k ≅
        (((tensorRight N).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex).homology k) := by
  exact ss_total_iso P Q k

/-! The card's worked numbers for `M = ℤ/4` (resolved by `ℤ --×4--> ℤ`) and
`N = ℤ/6` (resolved by `ℤ --×6--> ℤ`). -/

-- The total complex: `d₂ e(1,1) = (4, -6)`, `d₁ (a, b) = 6a + 4b`, and `d₁ d₂ = 0`.
example : (6 : ℤ) * 4 + 4 * (-6) = 0 := by norm_num

-- Without the sign `(-1)^p` the two paths add: `d₁ d₂ = 48`.
example : (6 : ℤ) * 4 + 4 * 6 = 48 := by norm_num

-- The degree-1 class `2 e(0,1) - 3 e(1,0)` is a cycle, and `d₂ e(1,1)` is twice it.
example : (6 : ℤ) * 2 + 4 * (-3) = 0 ∧ ((4 : ℤ), (-6 : ℤ)) = (2 * 2, 2 * (-3)) := by norm_num

-- Columns first: times 4 on `ℤ/6` has kernel {0, 3} and image {0, 2, 4}.
example : (Finset.univ.filter fun x : ZMod 6 => 4 * x = 0) = {0, 3} := by decide
example : Finset.univ.image (fun x : ZMod 6 => 4 * x) = {0, 2, 4} := by decide

-- Rows first: times 6 on `ℤ/4` has kernel {0, 2} and image {0, 2}.
example : (Finset.univ.filter fun x : ZMod 4 => 6 * x = 0) = {0, 2} := by decide
example : Finset.univ.image (fun x : ZMod 4 => 6 * x) = {0, 2} := by decide

-- The gcd rule: `gcd(4, 6) = 2`.
example : Nat.gcd 4 6 = 2 := by decide

#print axioms tor_balanced
#print axioms homology_total_tensor_iso_homology_tensor_right
