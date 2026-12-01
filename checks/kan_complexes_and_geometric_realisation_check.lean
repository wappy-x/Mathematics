-- Kan complexes: the nerve of a category fills every horn exactly when the category is a groupoid, every nerve fills its inner horns, and the singular simplicial set of a space is a Kan complex.
import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
import Mathlib.AlgebraicTopology.Quasicategory.Nerve
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.CategoryTheory.Groupoid
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Topology.Order.Lattice

universe u v

open CategoryTheory SSet

section KanHelpers

open Simplicial Convexity

/-- Horn filling stated with simplices: dimension one is filled by degenerate edges, so only
horns of dimension at least two need to be filled. -/
theorem kan_of_simplices (X : SSet.{u})
    (h : ∀ (n : ℕ) (i : Fin (n + 3)) (x : ∀ j : Fin (n + 3), j ≠ i → X _⦋n + 1⦌),
      (∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k),
        X.δ (k.pred (Fin.ne_zero_of_lt hjk)) (x j hj) =
          X.δ (j.castPred (Fin.ne_last_of_lt hjk)) (x k hk)) →
      ∃ y : X _⦋n + 2⦌, ∀ j (hj : j ≠ i), X.δ j y = x j hj) :
    KanComplex X := by
  rw [KanComplex.iff]
  intro n i f hf
  rcases n with _ | n
  · -- dimension one
    have key : ∀ j : Fin 2, j ≠ i → j = i.rev := by
      intro j hj; fin_cases i <;> fin_cases j <;> simp_all
    have hne : i.rev ≠ i := by fin_cases i <;> decide
    refine ⟨yonedaEquiv.symm (X.σ 0 (yonedaEquiv (f i.rev hne))), fun j hj => ?_⟩
    obtain rfl := key j hj
    rw [stdSimplex.δ_comp_yonedaEquiv_symm]
    have : X.δ i.rev (X.σ 0 (yonedaEquiv (f i.rev hne))) = yonedaEquiv (f i.rev hne) := by
      fin_cases i
      · exact SSet.δ_comp_σ_succ_apply 0 _
      · exact SSet.δ_comp_σ_self_apply 0 _
    rw [this, Equiv.symm_apply_apply]
  · obtain ⟨y, hy⟩ := h n i (fun j hj => yonedaEquiv (f j hj)) (by
      intro j k hj hk hjk
      rw [← stdSimplex.yonedaEquiv_δ_comp, ← stdSimplex.yonedaEquiv_δ_comp]
      exact congrArg _ (hf j k hj hk hjk))
    refine ⟨yonedaEquiv.symm y, fun j hj => ?_⟩
    rw [stdSimplex.δ_comp_yonedaEquiv_symm, hy j hj, Equiv.symm_apply_apply]
#print axioms kan_of_simplices

theorem kan_fill {X : SSet.{u}} [KanComplex X] (n : ℕ) (i : Fin (n + 3))
    (x : ∀ j : Fin (n + 3), j ≠ i → X _⦋n + 1⦌)
    (hx : ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k),
        X.δ (k.pred (Fin.ne_zero_of_lt hjk)) (x j hj) =
          X.δ (j.castPred (Fin.ne_last_of_lt hjk)) (x k hk)) :
    ∃ y : X _⦋n + 2⦌, ∀ j (hj : j ≠ i), X.δ j y = x j hj := by
  obtain ⟨φ, hφ⟩ := KanComplex.iff.1 (inferInstance : KanComplex X) (n := n + 1) (i := i)
    (fun j hj => SSet.yonedaEquiv.symm (x j hj)) (by
      rw [horn.isCompatible_iff]
      intro j k hj hk hjk
      rw [stdSimplex.δ_comp_yonedaEquiv_symm, stdSimplex.δ_comp_yonedaEquiv_symm,
        hx j k hj hk hjk])
  refine ⟨SSet.yonedaEquiv φ, fun j hj => ?_⟩
  rw [← stdSimplex.yonedaEquiv_δ_comp, hφ j hj, Equiv.apply_symm_apply]
#print axioms kan_fill

theorem arrow_eq_of_mk₁_eq {C : Type u} [Category.{v} C] {a b a' b' : C} (f : a ⟶ b)
    (g : a' ⟶ b') (h : ComposableArrows.mk₁ f = ComposableArrows.mk₁ g) :
    Arrow.mk f = Arrow.mk g :=
  congrArg ComposableArrows.arrowEquiv h
#print axioms arrow_eq_of_mk₁_eq

theorem nerve_left_inv {C : Type u} [Category.{v} C] [KanComplex (nerve C)] {x y : C}
    (f : x ⟶ y) : ∃ g : y ⟶ x, f ≫ g = 𝟙 x := by
  obtain ⟨s, hs⟩ := kan_fill (X := nerve C) 0 0 (fun j _ =>
      (![ComposableArrows.mk₁ f, ComposableArrows.mk₁ (𝟙 x), ComposableArrows.mk₁ f] :
        Fin 3 → (nerve C) _⦋1⦌) j) (by
    intro j k hj hk hjk
    fin_cases j <;> fin_cases k
    all_goals first | (exfalso; revert hj hk hjk; decide) | exact ComposableArrows.ext₀ rfl)
  obtain ⟨X0, X1, X2, a, b, rfl⟩ := ComposableArrows.mk₂_surjective s
  have h1 := hs 1 (by decide)
  have h2 := hs 2 (by decide)
  change (nerve C).δ 1 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ (𝟙 x) at h1
  change (nerve C).δ 2 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ f at h2
  rw [nerve.δ₁_mk₂_eq] at h1
  rw [nerve.δ₂_mk₂_eq] at h2
  obtain ⟨rfl, rfl, e2⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h2)
  obtain ⟨_, rfl, e1⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h1)
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id] at e1 e2
  subst e2
  exact ⟨b, by simpa using e1⟩
#print axioms nerve_left_inv

theorem nerve_right_inv {C : Type u} [Category.{v} C] [KanComplex (nerve C)] {x y : C}
    (f : x ⟶ y) : ∃ g : y ⟶ x, g ≫ f = 𝟙 y := by
  obtain ⟨s, hs⟩ := kan_fill (X := nerve C) 0 2 (fun j _ =>
      (![ComposableArrows.mk₁ f, ComposableArrows.mk₁ (𝟙 y), ComposableArrows.mk₁ f] :
        Fin 3 → (nerve C) _⦋1⦌) j) (by
    intro j k hj hk hjk
    fin_cases j <;> fin_cases k
    all_goals first | (exfalso; revert hj hk hjk; decide) | exact ComposableArrows.ext₀ rfl)
  obtain ⟨X0, X1, X2, a, b, rfl⟩ := ComposableArrows.mk₂_surjective s
  have h0 := hs 0 (by decide)
  have h1 := hs 1 (by decide)
  change (nerve C).δ 0 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ f at h0
  change (nerve C).δ 1 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ (𝟙 y) at h1
  rw [nerve.δ₀_mk₂_eq] at h0
  rw [nerve.δ₁_mk₂_eq] at h1
  obtain ⟨rfl, rfl, e0⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h0)
  obtain ⟨rfl, _, e1⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h1)
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id] at e1 e0
  subst e0
  exact ⟨a, by simpa using e1⟩
#print axioms nerve_right_inv

theorem isGroupoid_of_nerve_kan (C : Type u) [Category.{v} C] [KanComplex (nerve C)] :
    IsGroupoid C where
  all_isIso f := by
    obtain ⟨g, hg⟩ := nerve_left_inv f
    obtain ⟨g', hg'⟩ := nerve_right_inv f
    have : g = g' := by
      calc g = (g' ≫ f) ≫ g := by rw [hg', Category.id_comp]
        _ = g' := by rw [Category.assoc, hg, Category.comp_id]
    subst this
    exact ⟨g, hg, hg'⟩
#print axioms isGroupoid_of_nerve_kan

theorem fin_val_succAbove {m : ℕ} (p : Fin (m + 1)) (x : Fin m) :
    ((p.succAbove x : Fin (m + 1)) : ℕ) = if (x : ℕ) < p then (x : ℕ) else x + 1 := by
  rcases lt_or_ge (x : ℕ) p with h | h
  · rw [Fin.succAbove_of_castSucc_lt _ _ (by simp [Fin.lt_def]; omega)]; simp [h]
  · rw [Fin.succAbove_of_le_castSucc _ _ (by simp [Fin.le_def]; omega)]; simp; omega
#print axioms fin_val_succAbove

theorem fin_succAbove_split {n : ℕ} (j j' : Fin (n + 3)) (h : j < j') (p p' : Fin (n + 2))
    (e : j.succAbove p = j'.succAbove p') :
    ∃ w : Fin (n + 1), p = (j'.pred (Fin.ne_zero_of_lt h)).succAbove w ∧
      p' = (j.castPred (Fin.ne_last_of_lt h)).succAbove w := by
  have he := congrArg Fin.val e
  rw [fin_val_succAbove, fin_val_succAbove] at he
  have hj : (j : ℕ) < j' := h
  have hp := p.isLt
  have hp' := p'.isLt
  refine ⟨⟨if (p : ℕ) < (j' : ℕ) - 1 then p else p - 1, by split_ifs <;> omega⟩, ?_, ?_⟩
  · apply Fin.ext
    rw [fin_val_succAbove]
    simp only [Fin.val_pred]
    split_ifs at he ⊢ <;> omega
  · apply Fin.ext
    rw [fin_val_succAbove]
    simp only [Fin.coe_castPred]
    split_ifs at he ⊢ <;> omega
#print axioms fin_succAbove_split

theorem fin_exists_ne_ne {n : ℕ} (i k : Fin (n + 3)) : ∃ j, j ≠ i ∧ j ≠ k := by
  by_contra h
  push Not at h
  have h0 := h ⟨0, by omega⟩
  have h1 := h ⟨1, by omega⟩
  have h2 := h ⟨2, by omega⟩
  simp only [ne_eq, Fin.ext_iff] at h0 h1 h2
  omega
#print axioms fin_exists_ne_ne

theorem fin_succAbove_comm {n : ℕ} (j k : Fin (n + 3)) (h : j < k) (w : Fin (n + 1)) :
    j.succAbove ((k.pred (Fin.ne_zero_of_lt h)).succAbove w) =
      k.succAbove ((j.castPred (Fin.ne_last_of_lt h)).succAbove w) := by
  have hjk : (j : ℕ) < k := h
  apply Fin.ext
  rw [fin_val_succAbove, fin_val_succAbove, fin_val_succAbove, fin_val_succAbove]
  simp only [Fin.val_pred, Fin.coe_castPred]
  by_cases h1 : (w : ℕ) < k - 1 <;> by_cases h2 : (w : ℕ) < j <;>
    simp only [h1, h2, ite_true, ite_false] <;> split_ifs <;> omega
#print axioms fin_succAbove_comm

theorem fin_succAbove_pred_of_lt {n : ℕ} (j k : Fin (n + 3)) (h : j < k) :
    j.succAbove (k.pred (Fin.ne_zero_of_lt h)) = k := by
  have hjk : (j : ℕ) < k := h
  apply Fin.ext
  simp only [fin_val_succAbove, Fin.val_pred]
  split_ifs <;> omega
#print axioms fin_succAbove_pred_of_lt

/-- Collapse `Fin (m + 2)` onto `Fin (m + 1)`, a left inverse of `j.succAbove`. -/
def finTau {m : ℕ} (j : Fin (m + 2)) (k : Fin (m + 2)) : Fin (m + 1) :=
  ⟨if (k : ℕ) < j then k else k - 1, by have := k.isLt; have := j.isLt; split_ifs <;> omega⟩

theorem finTau_succAbove {m : ℕ} (j : Fin (m + 2)) (k : Fin (m + 1)) :
    finTau j (j.succAbove k) = k := by
  apply Fin.ext
  simp only [finTau, fin_val_succAbove]
  split_ifs <;> omega
#print axioms finTau_succAbove

theorem succAbove_finTau {m : ℕ} (j k : Fin (m + 2)) (h : k ≠ j) :
    j.succAbove (finTau j k) = k := by
  have h' : (k : ℕ) ≠ j := fun e => h (Fin.ext e)
  apply Fin.ext
  simp only [finTau, fin_val_succAbove]
  split_ifs <;> simp_all <;> omega
#print axioms succAbove_finTau

section groupoid

variable {C : Type u} [Category.{v} C] [IsGroupoid C]

/-- In a groupoid, the arrow between any two vertices of a simplex, whichever order they are in. -/
noncomputable def zig {m : ℕ} (F : Fin m ⥤ C) (a c : Fin m) : F.obj a ⟶ F.obj c :=
  inv (F.map (homOfLE (min_le_left a c))) ≫ F.map (homOfLE (min_le_right a c))

theorem zig_base {m : ℕ} (F : Fin m ⥤ C) {a b c : Fin m} (hba : b ≤ a) (hbc : b ≤ c) :
    zig F a c = inv (F.map (homOfLE hba)) ≫ F.map (homOfLE hbc) := by
  have hbm : b ≤ min a c := le_min hba hbc
  have e1 : F.map (homOfLE hba) =
      F.map (homOfLE hbm) ≫ F.map (homOfLE (min_le_left a c)) := by
    rw [← F.map_comp]; rfl
  have e2 : F.map (homOfLE hbc) =
      F.map (homOfLE hbm) ≫ F.map (homOfLE (min_le_right a c)) := by
    rw [← F.map_comp]; rfl
  rw [zig, e1, e2, IsIso.inv_comp, Category.assoc, IsIso.inv_hom_id_assoc]
#print axioms zig_base

theorem zig_comp {m : ℕ} (F : Fin m ⥤ C) (a b c : Fin m) :
    zig F a b ≫ zig F b c = zig F a c := by
  have h1 : min a (min b c) ≤ a := min_le_left _ _
  have h2 : min a (min b c) ≤ b := (min_le_right _ _).trans (min_le_left _ _)
  have h3 : min a (min b c) ≤ c := (min_le_right _ _).trans (min_le_right _ _)
  rw [zig_base F h1 h2, zig_base F h2 h3, zig_base F h1 h3]
  simp
#print axioms zig_comp

theorem zig_of_le {m : ℕ} (F : Fin m ⥤ C) {a c : Fin m} (h : a ≤ c) :
    zig F a c = F.map (homOfLE h) := by
  rw [zig_base F le_rfl h]
  simp
#print axioms zig_of_le

theorem zig_inv_comp {m : ℕ} (F : Fin m ⥤ C) (a b c : Fin m) :
    inv (zig F a b) ≫ zig F a c = zig F b c := by
  rw [IsIso.inv_comp_eq, zig_comp]
#print axioms zig_inv_comp

omit [IsGroupoid C] in
theorem arrow_eqToHom_comp {X X' Y : C} (h : X = X') (f : X' ⟶ Y) :
    Arrow.mk (eqToHom h ≫ f) = Arrow.mk f := by
  subst h; simp
#print axioms arrow_eqToHom_comp

theorem arrow_inv_comp {P A B P' A' B' : C} (f : P ⟶ A) (g : P ⟶ B) (f' : P' ⟶ A')
    (g' : P' ⟶ B') (hf : Arrow.mk f = Arrow.mk f') (hg : Arrow.mk g = Arrow.mk g') :
    Arrow.mk (inv f ≫ g) = Arrow.mk (inv f' ≫ g') := by
  obtain ⟨rfl, rfl, rfl⟩ := (Arrow.mk_eq_mk_iff _ _).1 hf
  obtain ⟨_, rfl, rfl⟩ := (Arrow.mk_eq_mk_iff _ _).1 hg
  simp
#print axioms arrow_inv_comp

theorem zig_δ {n : ℕ} (j : Fin (n + 2)) (x : ComposableArrows C (n + 1)) (a c : Fin (n + 1)) :
    Arrow.mk (zig (m := n + 1) ((nerve C).δ j x : ComposableArrows C n) a c) =
      Arrow.mk (zig x (j.succAbove a) (j.succAbove c)) := by
  rw [zig_base x ((Fin.strictMono_succAbove j).monotone (min_le_left a c))
    ((Fin.strictMono_succAbove j).monotone (min_le_right a c))]
  rfl
#print axioms zig_δ

end groupoid

section filler

variable {C : Type u} [Category.{v} C] [IsGroupoid C] {n : ℕ} {i : Fin (n + 3)}

noncomputable def hornJ (i k : Fin (n + 3)) : Fin (n + 3) := (fin_exists_ne_ne i k).choose

theorem hornJ_ne_i (i k : Fin (n + 3)) : hornJ i k ≠ i := (fin_exists_ne_ne i k).choose_spec.1
#print axioms hornJ_ne_i

theorem hornJ_ne_k (i k : Fin (n + 3)) : hornJ i k ≠ k := (fin_exists_ne_ne i k).choose_spec.2
#print axioms hornJ_ne_k

noncomputable def hornPre (j k : Fin (n + 3)) (h : k ≠ j) : Fin (n + 2) :=
  (Fin.exists_succAbove_eq h).choose

theorem hornPre_spec (j k : Fin (n + 3)) (h : k ≠ j) : j.succAbove (hornPre j k h) = k :=
  (Fin.exists_succAbove_eq h).choose_spec
#print axioms hornPre_spec

def HornCompat (x : ∀ j : Fin (n + 3), j ≠ i → ComposableArrows C (n + 1)) : Prop :=
  ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k),
    (nerve C).δ (k.pred (Fin.ne_zero_of_lt hjk)) (x j hj) =
      (nerve C).δ (j.castPred (Fin.ne_last_of_lt hjk)) (x k hk)

variable (x : ∀ j : Fin (n + 3), j ≠ i → ComposableArrows C (n + 1))

theorem face_agree_lt (hx : HornCompat x) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i)
    (hjk : j < k) (p q p' q' : Fin (n + 2)) (ep : j.succAbove p = k.succAbove p')
    (eq : j.succAbove q = k.succAbove q') :
    Arrow.mk (zig (x j hj) p q) = Arrow.mk (zig (x k hk) p' q') := by
  obtain ⟨w, rfl, rfl⟩ := fin_succAbove_split j k hjk p p' ep
  obtain ⟨w', rfl, rfl⟩ := fin_succAbove_split j k hjk q q' eq
  rw [← zig_δ, ← zig_δ, hx j k hj hk hjk]
#print axioms face_agree_lt

theorem face_agree (hx : HornCompat x) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i)
    (p q p' q' : Fin (n + 2)) (ep : j.succAbove p = k.succAbove p')
    (eq : j.succAbove q = k.succAbove q') :
    Arrow.mk (zig (x j hj) p q) = Arrow.mk (zig (x k hk) p' q') := by
  rcases lt_trichotomy j k with h | rfl | h
  · exact face_agree_lt x hx j k hj hk h p q p' q' ep eq
  · rw [Fin.succAbove_right_inj] at ep eq
    subst ep; subst eq; rfl
  · exact (face_agree_lt x hx k j hk hj h p' q' p q ep.symm eq.symm).symm
#print axioms face_agree

noncomputable def hornVtx (k : Fin (n + 3)) : C :=
  (x (hornJ i k) (hornJ_ne_i i k)).obj (hornPre (hornJ i k) k (hornJ_ne_k i k).symm)

theorem vtx_agree (hx : HornCompat x) (j : Fin (n + 3)) (hj : j ≠ i) (m : Fin (n + 2))
    (k : Fin (n + 3)) (e : j.succAbove m = k) : (x j hj).obj m = hornVtx x k :=
  congrArg Arrow.left (face_agree x hx j (hornJ i k) hj (hornJ_ne_i i k) m m
    (hornPre _ k (hornJ_ne_k i k).symm) (hornPre _ k (hornJ_ne_k i k).symm)
    (by rw [hornPre_spec, e]) (by rw [hornPre_spec, e]))
#print axioms vtx_agree

noncomputable def hornE (hx : HornCompat x) (k : Fin (n + 3)) : hornVtx x i ⟶ hornVtx x k :=
  eqToHom (vtx_agree x hx (hornJ i k) (hornJ_ne_i i k)
      (hornPre (hornJ i k) i (hornJ_ne_i i k).symm) i (hornPre_spec _ _ _)).symm ≫
    zig (x (hornJ i k) (hornJ_ne_i i k)) (hornPre (hornJ i k) i (hornJ_ne_i i k).symm)
      (hornPre (hornJ i k) k (hornJ_ne_k i k).symm)

/-- The filler of a horn in the nerve of a groupoid: every arrow is routed through vertex `i`. -/
noncomputable def hornFiller (hx : HornCompat x) : ComposableArrows C (n + 2) where
  obj := hornVtx x
  map {a c} _ := inv (hornE x hx a) ≫ hornE x hx c
  map_id := by intro; simp
  map_comp := by intros; simp

theorem hornE_arrow (hx : HornCompat x) (j : Fin (n + 3)) (hj : j ≠ i) (m₀ m : Fin (n + 2))
    (k : Fin (n + 3)) (e0 : j.succAbove m₀ = i) (e : j.succAbove m = k) :
    Arrow.mk (hornE x hx k) = Arrow.mk (zig (x j hj) m₀ m) := by
  exact (arrow_eqToHom_comp _ _).trans (face_agree x hx _ _ _ _ _ _ _ _
    (by rw [hornPre_spec, e0]) (by rw [hornPre_spec, e]))
#print axioms hornE_arrow

theorem hornFiller_face (hx : HornCompat x) (j : Fin (n + 3)) (hj : j ≠ i) :
    (nerve C).δ j (hornFiller x hx) = x j hj := by
  obtain ⟨m₀, e0⟩ := Fin.exists_succAbove_eq (Ne.symm hj)
  refine ComposableArrows.ext (n := n + 1) (fun m => (vtx_agree x hx j hj m _ rfl).symm)
    (fun m hm => ?_)
  have key : Arrow.mk (((nerve C).δ j (hornFiller x hx) : ComposableArrows C (n + 1)).map'
      m (m + 1)) = Arrow.mk ((x j hj).map' m (m + 1)) := by
    calc _ = Arrow.mk (inv (hornE x hx (j.succAbove ⟨m, by omega⟩)) ≫
          hornE x hx (j.succAbove ⟨m + 1, by omega⟩)) := rfl
      _ = Arrow.mk (inv (zig (x j hj) m₀ ⟨m, by omega⟩) ≫
          zig (x j hj) m₀ ⟨m + 1, by omega⟩) :=
        arrow_inv_comp _ _ _ _ (hornE_arrow x hx j hj _ _ _ e0 rfl)
          (hornE_arrow x hx j hj _ _ _ e0 rfl)
      _ = Arrow.mk (zig (x j hj) ⟨m, by omega⟩ ⟨m + 1, by omega⟩) := by rw [zig_inv_comp]
      _ = _ := by rw [zig_of_le _ (by simp [Fin.le_def])]
  obtain ⟨_, _, e⟩ := (Arrow.mk_eq_mk_iff _ _).1 key
  exact e
#print axioms hornFiller_face

end filler

theorem nerve_kan_of_groupoid (C : Type u) [Category.{v} C] [IsGroupoid C] :
    KanComplex (nerve C) :=
  kan_of_simplices _ (fun _ _ x hx => ⟨hornFiller x hx, hornFiller_face x hx⟩)
#print axioms nerve_kan_of_groupoid

namespace KanAux

abbrev D (m : ℕ) := StdSimplex ℝ (Fin m)

noncomputable def mkPt {m : ℕ} (w : Fin m → ℝ) (h0 : ∀ k, 0 ≤ w k) (h1 : ∑ k, w k = 1) :
    D m where
  weights := Finsupp.equivFunOnFinite.symm w
  nonneg k := by simpa using h0 k
  total := by simpa [Finsupp.sum_fintype] using h1

@[simp]
theorem mkPt_weights {m : ℕ} (w : Fin m → ℝ) (h0) (h1) (k : Fin m) :
    (mkPt w h0 h1).weights k = w k := by
  simp [mkPt]
#print axioms mkPt_weights

theorem continuous_to_D {T : Type*} [TopologicalSpace T] {m : ℕ} (f : T → D m)
    (hf : ∀ k, Continuous fun t => (f t).weights k) : Continuous f :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin m)).continuous_iff.2
    (continuous_pi hf)
#print axioms continuous_to_D

theorem map_eq_self {M : ℕ} (u : D M) (f : Fin M → Fin M)
    (hf : ∀ k, u.weights k ≠ 0 → f k = k) : StdSimplex.map f u = u := by
  ext k
  simp only [StdSimplex.weights_map]
  rw [Finsupp.mapDomain_congr (g := id) (fun x hx => hf x (by simpa using hx)),
    Finsupp.mapDomain_id]
#print axioms map_eq_self

theorem weights_map_succAbove {m : ℕ} (j : Fin (m + 1)) (v : D m) (k : Fin m) :
    (StdSimplex.map j.succAbove v).weights (j.succAbove k) = v.weights k := by
  simp only [StdSimplex.weights_map]
  exact Finsupp.mapDomain_apply_of_injective Fin.succAbove_right_injective _ _
#print axioms weights_map_succAbove

theorem weights_map_succAbove_self {m : ℕ} (j : Fin (m + 1)) (v : D m) :
    (StdSimplex.map j.succAbove v).weights j = 0 := by
  simp only [StdSimplex.weights_map]
  exact Finsupp.mapDomain_of_notMem_range _ _ (by simp)
#print axioms weights_map_succAbove_self

theorem map_finTau_map {m : ℕ} (j : Fin (m + 2)) (v : D (m + 1)) :
    StdSimplex.map (finTau j) (StdSimplex.map j.succAbove v) = v := by
  rw [StdSimplex.map_map]
  simp only [finTau_succAbove]
  exact StdSimplex.map_id v
#print axioms map_finTau_map

theorem face_char {m : ℕ} (j : Fin (m + 2)) (u : D (m + 2)) (h : u.weights j = 0) :
    StdSimplex.map j.succAbove (StdSimplex.map (finTau j) u) = u := by
  rw [StdSimplex.map_map]
  apply map_eq_self
  intro k hk
  exact succAbove_finTau j k (by rintro rfl; exact hk h)
#print axioms face_char

section retraction

variable {n : ℕ} (i : Fin (n + 3))

theorem erase_nonempty : (Finset.univ.erase i).Nonempty :=
  ⟨i.succAbove 0, by simp [Fin.succAbove_ne]⟩
#print axioms erase_nonempty

noncomputable def sval (t : D (n + 3)) : ℝ :=
  (Finset.univ.erase i).inf' (erase_nonempty i) (fun k => t.weights k)

theorem sval_le (t : D (n + 3)) (k : Fin (n + 3)) (hk : k ≠ i) : sval i t ≤ t.weights k :=
  Finset.inf'_le _ (by simp [hk])
#print axioms sval_le

theorem sval_nonneg (t : D (n + 3)) : 0 ≤ sval i t :=
  Finset.le_inf' _ _ (fun k _ => StdSimplex.weights_nonneg k)
#print axioms sval_nonneg

theorem exists_sval (t : D (n + 3)) : ∃ k, k ≠ i ∧ t.weights k = sval i t := by
  obtain ⟨k, hk, e⟩ := Finset.exists_mem_eq_inf' (erase_nonempty i) (fun k => t.weights k)
  exact ⟨k, (Finset.mem_erase.1 hk).1, e.symm⟩
#print axioms exists_sval

theorem sval_continuous : Continuous (sval (n := n) i) :=
  Continuous.finset_inf'_apply (erase_nonempty i)
    (fun k _ => StdSimplex.continuous_weights_apply ℝ k)
#print axioms sval_continuous

noncomputable def rfun (t : D (n + 3)) (k : Fin (n + 3)) : ℝ :=
  if k = i then t.weights i + (n + 2) * sval i t else t.weights k - sval i t

theorem rfun_nonneg (t : D (n + 3)) (k : Fin (n + 3)) : 0 ≤ rfun i t k := by
  unfold rfun
  split_ifs with hk
  · have := sval_nonneg i t
    have := StdSimplex.weights_nonneg (w := t) i
    positivity
  · exact sub_nonneg.2 (sval_le i t k hk)
#print axioms rfun_nonneg

theorem rfun_sum (t : D (n + 3)) : ∑ k, rfun i t k = 1 := by
  have h : ∀ k, rfun i t k =
      t.weights k - sval i t + (if k = i then (n + 3) * sval i t else 0) := by
    intro k; unfold rfun; split_ifs with hk
    · subst hk; ring
    · ring
  simp only [h, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, StdSimplex.total_of_fintype, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  push_cast
  ring
#print axioms rfun_sum

/-- The retraction of the solid simplex onto the horn at `i`: subtract the least coordinate away
from vertex `i` from every other coordinate and move that mass to vertex `i`. -/
noncomputable def retr (t : D (n + 3)) : D (n + 3) :=
  mkPt (rfun i t) (rfun_nonneg i t) (rfun_sum i t)

theorem retr_weights (t : D (n + 3)) (k : Fin (n + 3)) : (retr i t).weights k = rfun i t k :=
  mkPt_weights _ _ _ _
#print axioms retr_weights

theorem retr_continuous : Continuous (retr (n := n) i) := by
  apply continuous_to_D
  intro k
  simp only [retr_weights, rfun]
  split_ifs
  · exact (StdSimplex.continuous_weights_apply ℝ i).add
      (continuous_const.mul (sval_continuous i))
  · exact (StdSimplex.continuous_weights_apply ℝ k).sub (sval_continuous i)
#print axioms retr_continuous

theorem retr_of_face (t : D (n + 3)) (j : Fin (n + 3)) (hj : j ≠ i) (h : t.weights j = 0) :
    retr i t = t := by
  have hs : sval i t = 0 := le_antisymm (h ▸ sval_le i t j hj) (sval_nonneg i t)
  ext k
  rw [retr_weights, rfun, hs]
  split_ifs with hk
  · subst hk; simp
  · simp
#print axioms retr_of_face

theorem exists_zero (t : D (n + 3)) : ∃ k, k ≠ i ∧ (retr i t).weights k = 0 := by
  obtain ⟨k, hk, e⟩ := exists_sval i t
  exact ⟨k, hk, by rw [retr_weights, rfun]; simp [hk, e]⟩
#print axioms exists_zero

end retraction

section filler

variable {n : ℕ} {i : Fin (n + 3)} {Y : Type*} [TopologicalSpace Y]
  (σ : ∀ j : Fin (n + 3), j ≠ i → C(D (n + 2), Y))

def TopCompat : Prop :=
  ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k) (w : D (n + 1)),
    σ j hj (StdSimplex.map (k.pred (Fin.ne_zero_of_lt hjk)).succAbove w) =
      σ k hk (StdSimplex.map (j.castPred (Fin.ne_last_of_lt hjk)).succAbove w)

theorem wd_lt (hσ : TopCompat σ) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k)
    (u : D (n + 3)) (huj : u.weights j = 0) (huk : u.weights k = 0) :
    σ j hj (StdSimplex.map (finTau j) u) = σ k hk (StdSimplex.map (finTau k) u) := by
  have hu := face_char j u huj
  have hvk : (StdSimplex.map (finTau j) u).weights (k.pred (Fin.ne_zero_of_lt hjk)) = 0 := by
    have := weights_map_succAbove j (StdSimplex.map (finTau j) u) (k.pred (Fin.ne_zero_of_lt hjk))
    rw [fin_succAbove_pred_of_lt j k hjk, hu] at this
    rw [← this]; exact huk
  have hw := face_char (k.pred (Fin.ne_zero_of_lt hjk)) (StdSimplex.map (finTau j) u) hvk
  generalize StdSimplex.map (finTau j) u = V at hu hw hvk ⊢
  generalize StdSimplex.map (finTau (k.pred (Fin.ne_zero_of_lt hjk))) V = W at hw
  subst hw
  subst hu
  have e : StdSimplex.map j.succAbove
      (StdSimplex.map (k.pred (Fin.ne_zero_of_lt hjk)).succAbove W) =
      StdSimplex.map k.succAbove
        (StdSimplex.map (j.castPred (Fin.ne_last_of_lt hjk)).succAbove W) := by
    rw [StdSimplex.map_map, StdSimplex.map_map]
    congr 1
    funext x
    exact fin_succAbove_comm j k hjk x
  rw [e, map_finTau_map, hσ j k hj hk hjk W]
#print axioms wd_lt

theorem wd (hσ : TopCompat σ) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i)
    (u : D (n + 3)) (huj : u.weights j = 0) (huk : u.weights k = 0) :
    σ j hj (StdSimplex.map (finTau j) u) = σ k hk (StdSimplex.map (finTau k) u) := by
  rcases lt_trichotomy j k with h | rfl | h
  · exact wd_lt σ hσ j k hj hk h u huj huk
  · rfl
  · exact (wd_lt σ hσ k j hk hj h u huk huj).symm
#print axioms wd

/-- The filling simplex: retract onto the horn, then read off the face the point landed in. -/
noncomputable def fill (t : D (n + 3)) : Y :=
  σ (exists_zero i t).choose (exists_zero i t).choose_spec.1
    (StdSimplex.map (finTau (exists_zero i t).choose) (retr i t))

theorem fill_eq (hσ : TopCompat σ) (j : Fin (n + 3)) (hj : j ≠ i) (t : D (n + 3))
    (h : (retr i t).weights j = 0) :
    fill σ t = σ j hj (StdSimplex.map (finTau j) (retr i t)) :=
  wd σ hσ _ _ _ _ _ (exists_zero i t).choose_spec.2 h
#print axioms fill_eq

theorem fill_continuous (hσ : TopCompat σ) : Continuous (fill σ) := by
  apply LocallyFinite.continuous
    (f := fun (j : {j : Fin (n + 3) // j ≠ i}) =>
      Set.ofPred (fun t : D (n + 3) => (retr i t).weights j.1 = 0))
    (locallyFinite_of_finite _)
  · refine Set.eq_univ_of_forall fun t => Set.mem_iUnion.2 ?_
    obtain ⟨k, hk, h⟩ := exists_zero i t
    exact ⟨⟨k, hk⟩, h⟩
  · intro j
    exact isClosed_eq ((StdSimplex.continuous_weights_apply ℝ j.1).comp (retr_continuous i))
      continuous_const
  · intro j
    exact ((σ j.1 j.2).continuous.comp ((StdSimplex.continuous_map ℝ (finTau j.1)).comp
      (retr_continuous i))).continuousOn.congr (fun t ht => fill_eq σ hσ j.1 j.2 t ht)
#print axioms fill_continuous

theorem fill_face (hσ : TopCompat σ) (j : Fin (n + 3)) (hj : j ≠ i) (v : D (n + 2)) :
    fill σ (StdSimplex.map j.succAbove v) = σ j hj v := by
  have h0 := weights_map_succAbove_self j v
  rw [fill_eq σ hσ j hj _ (by rw [retr_of_face i _ j hj h0]; exact h0),
    retr_of_face i _ j hj h0, map_finTau_map]
#print axioms fill_face

end filler

end KanAux

end KanHelpers

/-- The nerve of a category is a Kan complex (every horn, inner and outer, in every
dimension, has a filler) exactly when the category is a groupoid (every arrow has an
inverse). -/
theorem nerve_kanComplex_iff_isGroupoid (C : Type u) [Category.{v} C] :
    KanComplex (nerve C) ↔ IsGroupoid C := by
  constructor
  · intro h
    exact @isGroupoid_of_nerve_kan C _ h
  · intro h
    exact @nerve_kan_of_groupoid C _ h

/-- The nerve of every category fills all of its inner horns: filling an inner horn is
composing arrows, so no inverses are needed. -/
theorem nerve_fills_inner_horns (C : Type u) [Category.{v} C] :
    Quasicategory (nerve C) := by
  infer_instance

/-- The singular simplicial set of any space is a Kan complex: a solid simplex retracts
onto each of its horns, so every horn of continuous simplices extends to a full one. -/
theorem singular_set_kanComplex (Y : TopCat.{u}) :
    KanComplex (TopCat.toSSet.obj Y) := by
  apply kan_of_simplices
  intro n i x hx
  let σ : ∀ j : Fin (n + 3), j ≠ i → C(KanAux.D (n + 2), Y) :=
    fun j hj => Y.toSSetObjEquiv _ (x j hj)
  have hσ : KanAux.TopCompat σ := by
    intro j k hj hk hjk w
    exact congrArg (fun s => Y.toSSetObjEquiv _ s w) (hx j k hj hk hjk)
  refine ⟨(Y.toSSetObjEquiv _).symm ⟨KanAux.fill σ, KanAux.fill_continuous σ hσ⟩,
    fun j hj => ?_⟩
  apply (Y.toSSetObjEquiv _).injective
  ext v
  exact KanAux.fill_face σ hσ j hj v

-- Register A is the monoid ({0, 1}, ×), here `ZMod 2` under multiplication: keep = 1, wipe = 0.
-- The horn at vertex 0 with f = wipe and h = keep asks for g with "wipe, then g" = keep: none.
example : ¬ ∃ g : ZMod 2, g * 0 = 1 := by decide
-- The horn (f, h) = (wipe, wipe) has 2 fillers, keep and wipe.
example : (Finset.univ.filter (fun g : ZMod 2 => g * 0 = 0)).card = 2 := by decide
-- Of the four horns at vertex 0 of register A, exactly one has no filler.
example : (Finset.univ.filter (fun fh : ZMod 2 × ZMod 2 =>
    ¬ ∃ g : ZMod 2, g * fh.1 = fh.2)).card = 1 := by decide
-- Register B is Z/2 under addition: every horn at vertex 0 has exactly one filler, g = h - f.
example : ∀ f h : ZMod 2, (Finset.univ.filter (fun g : ZMod 2 => f + g = h)).card = 1 := by decide
example : ∀ f h : ZMod 2, f + (h - f) = h := by decide
-- The nerve of 0 < 1 < 2 has 3, 6 and 10 simplices in dimensions 0, 1 and 2,
-- of which 3, 3 and 1 are non-degenerate; Euler characteristic 3 - 3 + 1 = 1.
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 => p.1 ≤ p.2)).card = 6 := by decide
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 × Fin 3 =>
    p.1 ≤ p.2.1 ∧ p.2.1 ≤ p.2.2)).card = 10 := by decide
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 => p.1 < p.2)).card = 3 := by decide
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 × Fin 3 =>
    p.1 < p.2.1 ∧ p.2.1 < p.2.2)).card = 1 := by decide
example : (3 : ℤ) - 3 + 1 = 1 := by norm_num
-- Of the 81 tables on {0, 1, 2} with unit 0, 11 are monoids.
example : (Finset.univ.filter (fun c : Fin 3 × Fin 3 × Fin 3 × Fin 3 =>
    let m : Fin 3 → Fin 3 → Fin 3 := fun a b =>
      if a = 0 then b else if b = 0 then a else
      if a = 1 then (if b = 1 then c.1 else c.2.1) else (if b = 1 then c.2.2.1 else c.2.2.2)
    ∀ a b d : Fin 3, m (m a b) d = m a (m b d))).card = 11 := by decide
-- The retraction onto the horn at vertex 0, from p = (-1, 1, 1), moves q = (1/5, 1/2, 3/10)
-- by s = min(1, 3/7) = 3/7 to r(q) = (5/7, 2/7, 0).
example : min ((1/2 : ℚ) / (1 - 1/2)) ((3/10) / (1 - 3/10)) = 3/7 := by norm_num
example : ((1/5 : ℚ) + 3/7 * (1/5 + 1), (1/2 : ℚ) + 3/7 * (1/2 - 1), (3/10 : ℚ) + 3/7 * (3/10 - 1))
    = (5/7, 2/7, 0) := by norm_num

#print axioms nerve_kanComplex_iff_isGroupoid
#print axioms nerve_fills_inner_horns
#print axioms singular_set_kanComplex
