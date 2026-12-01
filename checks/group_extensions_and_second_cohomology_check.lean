-- Group extensions: when A is abelian, equivalence classes of extensions of G by A with a given action match H^2(G, A) one for one, the zero class being the split ones, complements of a split extension up to conjugation by A match H^1(G, A), and Schur-Zassenhaus gives a complement for coprime orders.
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.GroupExtension.Basic
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion

open groupCohomology Multiplicative

/-- An extension `1 → A → E → G → 1` of `G` by the abelian group `A` (written with `+`, so it
enters `GroupExtension` as `Multiplicative A`) whose conjugation action on `A` is the given action:
conjugating `a` by any `e` in `E` gives `p(e) • a`. -/
structure ExtensionWithAction (G A : Type) [Group G] [AddCommGroup A] [DistribMulAction G A] where
  /-- The middle group. -/
  E : Type
  [grp : Group E]
  /-- The short exact sequence `1 → A → E → G → 1`. -/
  S : GroupExtension (Multiplicative A) E G
  /-- `g • a = s(g) a s(g)⁻¹` for every lift `s(g)` of `g`. -/
  conj_eq : ∀ (e : E) (a : A), S.inl (ofAdd (S.rightHom e • a)) = e * S.inl (ofAdd a) * e⁻¹

attribute [instance] ExtensionWithAction.grp

variable {G A : Type} [Group G] [AddCommGroup A] [DistribMulAction G A]

/-- Equivalence of extensions: an isomorphism `E → E'` that is the identity on `A` and on `G`. -/
def ExtensionWithAction.equivalent (X Y : ExtensionWithAction G A) : Prop :=
  Nonempty (X.S.Equiv Y.S)

/-! Helpers: the carry table of a section, change of section, the twisted product `A × G`, and
the cocycle of a complement. -/

namespace ExtensionWithAction

section Basic

variable (X : ExtensionWithAction G A)

theorem inl_add (a b : A) :
    X.S.inl (ofAdd (a + b)) = X.S.inl (ofAdd a) * X.S.inl (ofAdd b) := by
  rw [ofAdd_add, map_mul]

theorem inl_neg (a : A) : X.S.inl (ofAdd (-a)) = (X.S.inl (ofAdd a))⁻¹ := by
  rw [ofAdd_neg, map_inv]

theorem inl_zero : X.S.inl (ofAdd (0 : A)) = 1 := by
  rw [ofAdd_zero, map_one]

theorem inl_sub (a b : A) :
    X.S.inl (ofAdd (a - b)) = X.S.inl (ofAdd a) * (X.S.inl (ofAdd b))⁻¹ := by
  rw [sub_eq_add_neg, inl_add, inl_neg]

theorem inl_inj {a b : A} : X.S.inl (ofAdd a) = X.S.inl (ofAdd b) ↔ a = b :=
  X.S.inl_injective.eq_iff.trans ofAdd.injective.eq_iff

theorem exists_inl {e : X.E} (h : X.S.rightHom e = 1) : ∃ a : A, X.S.inl (ofAdd a) = e := by
  have : e ∈ X.S.rightHom.ker := h
  rw [← X.S.range_inl_eq_ker_rightHom] at this
  obtain ⟨a, ha⟩ := this
  exact ⟨toAdd a, ha⟩

theorem exists_decomp (s : X.S.Section) (e : X.E) :
    ∃ a : A, X.S.inl (ofAdd a) * s (X.S.rightHom e) = e := by
  obtain ⟨a, ha⟩ := X.exists_inl (e := e * (s (X.S.rightHom e))⁻¹) (by simp)
  exact ⟨a, by rw [ha, inv_mul_cancel_right]⟩

theorem inl_smul_section (s : X.S.Section) (g : G) (b : A) :
    X.S.inl (ofAdd (g • b)) = s g * X.S.inl (ofAdd b) * (s g)⁻¹ := by
  rw [← X.conj_eq, GroupExtension.Section.rightHom_section]

/-- `f` is the carry table of the section `s`. -/
def IsCarry (s : X.S.Section) (f : G × G → A) : Prop :=
  ∀ g h : G, X.S.inl (ofAdd (f (g, h))) = s g * s h * (s (g * h))⁻¹

theorem isCocycle_of_isCarry {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) :
    IsCocycle₂ f := by
  unfold IsCarry at hf
  intro g h j
  rw [add_comm (f (g * h, j)), ← X.inl_inj, X.inl_add, X.inl_add, X.inl_smul_section s]
  simp only [hf]
  rw [mul_assoc g h j]
  group

theorem section_one {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) :
    s 1 = X.S.inl (ofAdd (f (1, 1))) := by
  rw [hf 1 1, mul_one (1 : G), mul_inv_cancel_right]

theorem mul_formula {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) (a b : A) (g h : G) :
    X.S.inl (ofAdd a) * s g * (X.S.inl (ofAdd b) * s h) =
      X.S.inl (ofAdd (a + g • b + f (g, h))) * s (g * h) := by
  rw [X.inl_add, X.inl_add, X.inl_smul_section s, hf]
  group

/-- The carry table of a section, read off through `inl`. -/
noncomputable def carry (s : X.S.Section) (p : G × G) : A :=
  Classical.choose (X.exists_inl (e := s p.1 * s p.2 * (s (p.1 * p.2))⁻¹) (by simp))

theorem isCarry_carry (s : X.S.Section) : X.IsCarry s (X.carry s) := fun g h =>
  Classical.choose_spec (X.exists_inl (e := s g * s h * (s (g * h))⁻¹) (by simp))

/-- The section `g ↦ c(g) s(g)`. -/
def shiftSection (s : X.S.Section) (c : G → A) : X.S.Section :=
  ⟨fun g => X.S.inl (ofAdd (c g)) * s g, fun g => by simp⟩

theorem shiftSection_apply (s : X.S.Section) (c : G → A) (g : G) :
    X.shiftSection s c g = X.S.inl (ofAdd (c g)) * s g := rfl

theorem isCarry_shift {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) (c : G → A) :
    X.IsCarry (X.shiftSection s c) (fun p => f p + (p.1 • c p.2 - c (p.1 * p.2) + c p.1)) := by
  intro g h
  have e : f (g, h) + (g • c h - c (g * h) + c g) = c g + g • c h + f (g, h) - c (g * h) := by
    abel
  try dsimp only
  rw [e, X.inl_sub, X.inl_add, X.inl_add, X.inl_smul_section s, hf, X.shiftSection_apply,
    X.shiftSection_apply, X.shiftSection_apply]
  group

theorem exists_shift (s s' : X.S.Section) :
    ∃ c : G → A, ∀ g, s' g = X.S.inl (ofAdd (c g)) * s g := by
  choose c hc using fun g => X.exists_inl (e := s' g * (s g)⁻¹) (by simp)
  exact ⟨c, fun g => by rw [hc, inv_mul_cancel_right]⟩

theorem carry_diff {s s' : X.S.Section} {f f' : G × G → A} (hf : X.IsCarry s f)
    (hf' : X.IsCarry s' f') :
    ∃ c : G → A, ∀ g h, f' (g, h) = f (g, h) + (g • c h - c (g * h) + c g) := by
  obtain ⟨c, hc⟩ := X.exists_shift s s'
  have hs : s' = X.shiftSection s c := DFunLike.coe_injective (funext hc)
  subst hs
  exact ⟨c, fun g h => X.inl_inj.mp ((hf' g h).trans (X.isCarry_shift hf c g h).symm)⟩

theorem H2π_eq_of_isCarry {s s' : X.S.Section} {f f' : G × G → A} (hf : X.IsCarry s f)
    (hf' : X.IsCarry s' f') :
    H2π (Rep.ofDistribMulAction ℤ G A) (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry hf)) =
      H2π (Rep.ofDistribMulAction ℤ G A) (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry hf')) := by
  obtain ⟨c, hc⟩ := X.carry_diff hf hf'
  rw [H2π_eq_iff]
  have hb : IsCoboundary₂ (f - f') := ⟨-c, fun g h => by
    simp only [Pi.sub_apply, Pi.neg_apply, hc, smul_neg]
    abel⟩
  exact (coboundariesOfIsCoboundary₂ (k := ℤ) hb).2

/-- The class in `H²(G, A)` of an extension, from an arbitrary section. -/
noncomputable def cls : H2 (Rep.ofDistribMulAction ℤ G A) :=
  H2π _ (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry (X.isCarry_carry X.S.surjInvRightHom)))

theorem cls_eq {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) :
    X.cls = H2π _ (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry hf)) :=
  X.H2π_eq_of_isCarry (X.isCarry_carry _) hf

/-- The coordinate `a` of `e = a s(g)`. -/
noncomputable def coord (s : X.S.Section) (e : X.E) : A :=
  Classical.choose (X.exists_decomp s e)

theorem coord_spec (s : X.S.Section) (e : X.E) :
    X.S.inl (ofAdd (X.coord s e)) * s (X.S.rightHom e) = e :=
  Classical.choose_spec (X.exists_decomp s e)

theorem coord_eq {s : X.S.Section} {e : X.E} {a : A} {g : G}
    (h : X.S.inl (ofAdd a) * s g = e) : X.coord s e = a ∧ X.S.rightHom e = g := by
  have hg : X.S.rightHom e = g := by rw [← h]; simp
  refine ⟨X.inl_inj.mp (mul_right_cancel (b := s g) ?_), hg⟩
  rw [h, ← hg, X.coord_spec]

#print axioms inl_add
#print axioms inl_neg
#print axioms inl_zero
#print axioms inl_sub
#print axioms inl_inj
#print axioms exists_inl
#print axioms exists_decomp
#print axioms inl_smul_section
#print axioms isCocycle_of_isCarry
#print axioms section_one
#print axioms mul_formula
#print axioms isCarry_carry
#print axioms shiftSection_apply
#print axioms isCarry_shift
#print axioms exists_shift
#print axioms carry_diff
#print axioms H2π_eq_of_isCarry
#print axioms cls_eq
#print axioms coord_spec
#print axioms coord_eq

end Basic

theorem isCarry_equiv {X Y : ExtensionWithAction G A} (φ : X.S.Equiv Y.S) {s : X.S.Section}
    {f : G × G → A} (hf : X.IsCarry s f) :
    Y.IsCarry ⟨fun g => φ (s g), fun g => by simp⟩ f := by
  intro g h
  change Y.S.inl (ofAdd (f (g, h))) = φ (s g) * φ (s h) * (φ (s (g * h)))⁻¹
  rw [← map_mul, ← map_inv, ← map_mul, ← hf, GroupExtension.Equiv.map_inl]

theorem cls_resp {X Y : ExtensionWithAction G A} (h : X.equivalent Y) : X.cls = Y.cls := by
  obtain ⟨φ⟩ := h
  rw [Y.cls_eq (isCarry_equiv φ (X.isCarry_carry X.S.surjInvRightHom))]
  rfl

theorem equivalent_of_isCarry {X Y : ExtensionWithAction G A} {s : X.S.Section}
    {t : Y.S.Section} {f : G × G → A} (hs : X.IsCarry s f) (ht : Y.IsCarry t f) :
    X.equivalent Y := by
  let φ : X.E →* Y.E :=
    MonoidHom.mk' (fun e => Y.S.inl (ofAdd (X.coord s e)) * t (X.S.rightHom e)) (by
      intro e₁ e₂
      have h := X.mul_formula hs (X.coord s e₁) (X.coord s e₂) (X.S.rightHom e₁)
        (X.S.rightHom e₂)
      rw [X.coord_spec, X.coord_spec] at h
      obtain ⟨h1, h2⟩ := X.coord_eq h.symm
      rw [h1, h2, Y.mul_formula ht])
  refine ⟨GroupExtension.Equiv.ofMonoidHom φ ?_ ?_⟩
  · refine MonoidHom.ext fun x => ?_
    have hx : X.S.inl (ofAdd (toAdd x - f (1, 1))) * s 1 = X.S.inl x := by
      rw [X.section_one hs, ← X.inl_add, sub_add_cancel]
      rfl
    obtain ⟨h1, h2⟩ := X.coord_eq hx
    simp only [MonoidHom.comp_apply, φ, MonoidHom.mk'_apply]
    rw [h1, h2, Y.section_one ht, ← Y.inl_add, sub_add_cancel]
    rfl
  · refine MonoidHom.ext fun e => ?_
    simp [φ]

theorem equivalent_of_cls_eq {X Y : ExtensionWithAction G A} (h : X.cls = Y.cls) :
    X.equivalent Y := by
  rw [cls, cls, H2π_eq_iff] at h
  obtain ⟨x, hx⟩ := isCoboundary₂_of_mem_coboundaries₂ _ h
  have hY' := Y.isCarry_shift (Y.isCarry_carry Y.S.surjInvRightHom) x
  have hfun : (fun p : G × G => Y.carry Y.S.surjInvRightHom p +
      (p.1 • x p.2 - x (p.1 * p.2) + x p.1)) = X.carry X.S.surjInvRightHom := by
    funext ⟨g, k⟩
    have := hx g k
    change _ = X.carry X.S.surjInvRightHom (g, k) - Y.carry Y.S.surjInvRightHom (g, k) at this
    dsimp only
    rw [this]
    abel
  rw [hfun] at hY'
  exact equivalent_of_isCarry (X.isCarry_carry X.S.surjInvRightHom) hY'

theorem cls_eq_zero_of_splitting (X : ExtensionWithAction G A) (σ : X.S.Splitting) :
    X.cls = 0 := by
  have hσ : X.IsCarry σ.toSection 0 := by
    intro g h
    change X.S.inl (ofAdd 0) = σ g * σ h * (σ (g * h))⁻¹
    rw [X.inl_zero, map_mul, mul_inv_cancel]
  rw [X.cls_eq hσ, H2π_eq_zero_iff]
  exact (coboundaries₂ _).zero_mem

theorem splitting_of_cls_eq_zero (X : ExtensionWithAction G A) (h : X.cls = 0) :
    Nonempty X.S.Splitting := by
  rw [cls, H2π_eq_zero_iff] at h
  obtain ⟨x, hx⟩ := isCoboundary₂_of_mem_coboundaries₂ _ h
  have h' := X.isCarry_shift (X.isCarry_carry X.S.surjInvRightHom) (fun g => -x g)
  have hmul : ∀ g k, X.shiftSection X.S.surjInvRightHom (fun g => -x g) (g * k) =
      X.shiftSection X.S.surjInvRightHom (fun g => -x g) g *
        X.shiftSection X.S.surjInvRightHom (fun g => -x g) k := by
    intro g k
    have e := h' g k
    have h0 : X.carry X.S.surjInvRightHom (g, k) + (g • -x k - -x (g * k) + -x g) = 0 := by
      have := hx g k
      change _ = X.carry X.S.surjInvRightHom (g, k) at this
      rw [← this, smul_neg]
      abel
    dsimp only at e
    rw [h0, X.inl_zero] at e
    exact (mul_inv_eq_one.mp e.symm).symm
  exact ⟨⟨MonoidHom.mk' _ hmul,
    (X.shiftSection X.S.surjInvRightHom (fun g => -x g)).rightInverse_rightHom⟩⟩

#print axioms isCarry_equiv
#print axioms cls_resp
#print axioms equivalent_of_isCarry
#print axioms equivalent_of_cls_eq
#print axioms cls_eq_zero_of_splitting
#print axioms splitting_of_cls_eq_zero

end ExtensionWithAction

/-- The group `A × G` with multiplication twisted by a 2-cocycle `f`. -/
@[ext]
structure Tw (f : G × G → A) (hf : IsCocycle₂ f) : Type where
  /-- The `A` coordinate. -/
  a : A
  /-- The `G` coordinate. -/
  g : G

namespace Tw

variable {f : G × G → A} {hf : IsCocycle₂ f}

instance : Mul (Tw f hf) := ⟨fun x y => ⟨x.a + x.g • y.a + f (x.g, y.g), x.g * y.g⟩⟩
instance : One (Tw f hf) := ⟨⟨-f (1, 1), 1⟩⟩
instance : Inv (Tw f hf) := ⟨fun x => ⟨-f (1, 1) - x.g⁻¹ • x.a - f (x.g⁻¹, x.g), x.g⁻¹⟩⟩

theorem mul_a (x y : Tw f hf) : (x * y).a = x.a + x.g • y.a + f (x.g, y.g) := rfl
theorem mul_g (x y : Tw f hf) : (x * y).g = x.g * y.g := rfl
theorem one_a : (1 : Tw f hf).a = -f (1, 1) := rfl
theorem one_g : (1 : Tw f hf).g = 1 := rfl
theorem inv_a (x : Tw f hf) : x⁻¹.a = -f (1, 1) - x.g⁻¹ • x.a - f (x.g⁻¹, x.g) := rfl
theorem inv_g (x : Tw f hf) : x⁻¹.g = x.g⁻¹ := rfl

instance : Group (Tw f hf) := Group.ofLeftAxioms
  (fun x y z => by
    ext
    · simp only [mul_a, mul_g, smul_add, mul_smul]
      have := hf x.g y.g z.g
      calc _ = x.a + x.g • y.a + x.g • y.g • z.a + (f (x.g * y.g, z.g) + f (x.g, y.g)) := by abel
        _ = _ := by rw [this]; abel
    · simp only [mul_g, mul_assoc])
  (fun x => by
    ext
    · simp only [mul_a, one_a, one_g, one_smul, map_one_fst_of_isCocycle₂ hf]
      abel
    · simp only [mul_g, one_g, one_mul])
  (fun x => by
    ext
    · simp only [mul_a, inv_a, inv_g, one_a]
      abel
    · simp only [mul_g, inv_g, one_g, inv_mul_cancel])

/-- `A` inside the twisted product. -/
def inlHom : Multiplicative A →* Tw f hf where
  toFun x := ⟨toAdd x - f (1, 1), 1⟩
  map_one' := by
    ext
    · simp only [toAdd_one, zero_sub]; rfl
    · rfl
  map_mul' x y := by
    ext
    · simp only [toAdd_mul, mul_a, one_smul]
      rw [map_one_fst_of_isCocycle₂ hf]
      abel
    · simp only [mul_g, mul_one]

/-- The projection of the twisted product to `G`. -/
def rightHom : Tw f hf →* G where
  toFun x := x.g
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The twisted product as an extension. -/
def extension : GroupExtension (Multiplicative A) (Tw f hf) G where
  inl := inlHom
  rightHom := rightHom
  inl_injective x y h := by
    have := congrArg Tw.a h
    simp only [inlHom, MonoidHom.coe_mk, OneHom.coe_mk, sub_left_inj] at this
    exact toAdd.injective this
  range_inl_eq_ker_rightHom := by
    ext x
    simp only [MonoidHom.mem_range, MonoidHom.mem_ker]
    constructor
    · rintro ⟨y, rfl⟩
      rfl
    · intro hx
      refine ⟨ofAdd (x.a + f (1, 1)), ?_⟩
      ext
      · simp [inlHom]
      · exact hx.symm
  rightHom_surjective g := ⟨⟨0, g⟩, rfl⟩

#print axioms mul_a
#print axioms mul_g
#print axioms one_a
#print axioms one_g
#print axioms inv_a
#print axioms inv_g

end Tw

/-- The extension built from a 2-cocycle. -/
def ExtensionWithAction.ofCocycle {f : G × G → A} (hf : IsCocycle₂ f) :
    ExtensionWithAction G A where
  E := Tw f hf
  S := Tw.extension
  conj_eq e a := by
    rw [eq_mul_inv_iff_mul_eq]
    ext
    · change e.g • a - f (1, 1) + (1 : G) • e.a + f (1, e.g) = e.a + e.g • (a - f (1, 1)) + f (e.g, 1)
      rw [map_one_fst_of_isCocycle₂ hf e.g, map_one_snd_of_isCocycle₂ hf e.g, one_smul, smul_sub]
      abel
    · change (1 : G) * e.g = e.g * 1
      rw [one_mul, mul_one]

theorem ExtensionWithAction.isCarry_ofCocycle {f : G × G → A} (hf : IsCocycle₂ f) :
    (ExtensionWithAction.ofCocycle hf).IsCarry ⟨fun g => (⟨0, g⟩ : Tw f hf), fun _ => rfl⟩ f := by
  intro g h
  rw [eq_mul_inv_iff_mul_eq]
  apply Tw.ext
  · change f (g, h) - f (1, 1) + (1 : G) • (0 : A) + f (1, g * h) = 0 + g • (0 : A) + f (g, h)
    rw [map_one_fst_of_isCocycle₂ hf (g * h), smul_zero, smul_zero]
    abel
  · change (1 : G) * (g * h) = g * h
    rw [one_mul]

namespace ExtensionWithAction

section Complements

variable {X : ExtensionWithAction G A} (σ : X.S.Splitting)

theorem inl_smul_splitting (g : G) (b : A) :
    X.S.inl (ofAdd (g • b)) = σ g * X.S.inl (ofAdd b) * (σ g)⁻¹ := by
  rw [← X.conj_eq, GroupExtension.Splitting.rightHom_splitting]

theorem exists_decomp_splitting (e : X.E) :
    ∃ a : A, X.S.inl (ofAdd a) * σ (X.S.rightHom e) = e :=
  X.exists_decomp σ.toSection e

theorem compl_exists {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K) (g : G) :
    ∃ a : A, X.S.inl (ofAdd a) * σ g ∈ K := by
  obtain ⟨⟨⟨n, hn⟩, ⟨k, hk⟩⟩, h⟩ := hK.2 (σ g)
  rw [SetLike.mem_coe, MonoidHom.mem_range] at hn
  obtain ⟨b, rfl⟩ := hn
  dsimp only at h
  refine ⟨-toAdd b, ?_⟩
  rw [X.inl_neg, ofAdd_toAdd, ← h, inv_mul_cancel_left]
  exact hk

theorem compl_unique {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K) {g : G}
    {a b : A} (ha : X.S.inl (ofAdd a) * σ g ∈ K) (hb : X.S.inl (ofAdd b) * σ g ∈ K) : a = b := by
  have h1 : X.S.inl (ofAdd (a - b)) ∈ K := by
    have := K.mul_mem ha (K.inv_mem hb)
    rwa [mul_inv_rev, mul_assoc, mul_inv_cancel_left, ← X.inl_sub] at this
  have h2 : X.S.inl (ofAdd (a - b)) ∈ X.S.inl.range := ⟨_, rfl⟩
  have := Subgroup.disjoint_def.mp hK.disjoint h2 h1
  rwa [← X.inl_zero, X.inl_inj, sub_eq_zero] at this

/-- The cocycle of a complement: `c(g) σ(g)` is its member over `g`. -/
noncomputable def compCocycle {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K)
    (g : G) : A :=
  Classical.choose (compl_exists σ hK g)

theorem compCocycle_spec {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K)
    (g : G) : X.S.inl (ofAdd (compCocycle σ hK g)) * σ g ∈ K :=
  Classical.choose_spec (compl_exists σ hK g)

theorem compCocycle_eq {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K) {g : G}
    {a : A} (h : X.S.inl (ofAdd a) * σ g ∈ K) : compCocycle σ hK g = a :=
  compl_unique σ hK (compCocycle_spec σ hK g) h

theorem splitting_mul_formula (a b : A) (g h : G) :
    X.S.inl (ofAdd a) * σ g * (X.S.inl (ofAdd b) * σ h) =
      X.S.inl (ofAdd (a + g • b)) * σ (g * h) := by
  rw [X.inl_add, inl_smul_splitting σ, map_mul]
  group

theorem isCocycle_compCocycle {K : Subgroup X.E}
    (hK : Subgroup.IsComplement' X.S.inl.range K) : IsCocycle₁ (compCocycle σ hK) := by
  intro g h
  have := K.mul_mem (compCocycle_spec σ hK g) (compCocycle_spec σ hK h)
  rw [splitting_mul_formula] at this
  rw [compCocycle_eq σ hK this, add_comm]

theorem conj_elem (a c : A) (g : G) :
    (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom (X.S.inl (ofAdd c) * σ g) =
      X.S.inl (ofAdd (a + c - g • a)) * σ g := by
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  rw [X.inl_sub, X.inl_add, inl_smul_splitting σ]
  group

/-- The class in `H¹(G, A)` of a complement. -/
noncomputable def h1cls (K : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}) :
    H1 (Rep.ofDistribMulAction ℤ G A) :=
  H1π _ (cocyclesOfIsCocycle₁ (isCocycle_compCocycle σ K.2))

theorem compCocycle_map {K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}}
    (a : A) (h : K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom) (g : G) :
    compCocycle σ K'.2 g = a + compCocycle σ K.2 g - g • a := by
  apply compCocycle_eq
  rw [h, ← conj_elem]
  exact Subgroup.mem_map_of_mem _ (compCocycle_spec σ K.2 g)

theorem h1cls_resp {K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}}
    (h : ∃ a : A, K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom) :
    h1cls σ K = h1cls σ K' := by
  obtain ⟨a, ha⟩ := h
  rw [h1cls, h1cls, H1π_eq_iff]
  have hb : IsCoboundary₁ (compCocycle σ K.2 - compCocycle σ K'.2) := ⟨a, fun g => by
    rw [Pi.sub_apply, compCocycle_map σ a ha]
    abel⟩
  exact (coboundariesOfIsCoboundary₁ (k := ℤ) hb).2

theorem rel_of_h1cls_eq {K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}}
    (h : h1cls σ K = h1cls σ K') :
    ∃ a : A, K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom := by
  rw [h1cls, h1cls, H1π_eq_iff] at h
  obtain ⟨x, hx⟩ := isCoboundary₁_of_mem_coboundaries₁ _ h
  have hc : ∀ g, compCocycle σ K'.2 g = x + compCocycle σ K.2 g - g • x := by
    intro g
    have := hx g
    change _ = compCocycle σ K.2 g - compCocycle σ K'.2 g at this
    rw [show compCocycle σ K'.2 g = compCocycle σ K.2 g - (g • x - x) by rw [this]; abel]
    abel
  refine ⟨x, ?_⟩
  ext e
  rw [Subgroup.mem_map]
  constructor
  · intro he
    obtain ⟨b, hb⟩ := exists_decomp_splitting σ e
    have he' : X.S.inl (ofAdd b) * σ (X.S.rightHom e) ∈ K'.1 := by rw [hb]; exact he
    have hb' : compCocycle σ K'.2 (X.S.rightHom e) = b := compCocycle_eq σ K'.2 he'
    refine ⟨X.S.inl (ofAdd (compCocycle σ K.2 (X.S.rightHom e))) * σ (X.S.rightHom e),
      compCocycle_spec σ K.2 _, ?_⟩
    rw [conj_elem, ← hc, hb', hb]
  · rintro ⟨k, hk, rfl⟩
    obtain ⟨b, hb⟩ := exists_decomp_splitting σ k
    have hk' : X.S.inl (ofAdd b) * σ (X.S.rightHom k) ∈ K.1 := by rw [hb]; exact hk
    have hb' : compCocycle σ K.2 (X.S.rightHom k) = b := compCocycle_eq σ K.2 hk'
    rw [← hb, conj_elem, ← hb', ← hc]
    exact compCocycle_spec σ K'.2 _

/-- The complement `{c(g) σ(g)}` of a 1-cocycle `c`, as the range of a homomorphism. -/
def compOf {c : G → A} (hc : IsCocycle₁ c) : G →* X.E :=
  MonoidHom.mk' (fun g => X.S.inl (ofAdd (c g)) * σ g) (by
    intro g h
    rw [splitting_mul_formula, hc, add_comm])

theorem isComplement_compOf {c : G → A} (hc : IsCocycle₁ c) :
    Subgroup.IsComplement' X.S.inl.range (compOf σ hc).range := by
  refine Subgroup.isComplement'_of_disjoint_and_mul_eq_univ ?_ ?_
  · rw [Subgroup.disjoint_def]
    rintro e ⟨b, rfl⟩ ⟨g, hg⟩
    have h1 : g = 1 := by
      have := congrArg X.S.rightHom hg
      simpa [compOf] using this
    subst h1
    rw [← hg, map_one]
  · refine Set.eq_univ_of_forall fun e => ?_
    rw [Set.mem_mul]
    refine ⟨e * (compOf σ hc (X.S.rightHom e))⁻¹, ?_, compOf σ hc (X.S.rightHom e), ⟨_, rfl⟩,
      inv_mul_cancel_right _ _⟩
    rw [SetLike.mem_coe, X.S.range_inl_eq_ker_rightHom, MonoidHom.mem_ker]
    simp [compOf]

#print axioms ExtensionWithAction.isCarry_ofCocycle
#print axioms inl_smul_splitting
#print axioms exists_decomp_splitting
#print axioms compl_exists
#print axioms compl_unique
#print axioms compCocycle_spec
#print axioms compCocycle_eq
#print axioms splitting_mul_formula
#print axioms isCocycle_compCocycle
#print axioms conj_elem
#print axioms compCocycle_map
#print axioms h1cls_resp
#print axioms rel_of_h1cls_eq
#print axioms isComplement_compOf

end Complements

end ExtensionWithAction

/-- A complement of `N`, read as a class of transversals. -/
noncomputable def complClass {E : Type} [Group E] {N : Subgroup E} [IsMulCommutative N]
    [N.FiniteIndex] (L : Subgroup E) (hL : N.IsComplement' L) : N.QuotientDiff :=
  Quotient.mk'' ⟨(L : Set E), Subgroup.isComplement'_def.mp hL.symm⟩

theorem complClass_eq_stabilizer {E : Type} [Group E] [Finite E] {N : Subgroup E} [N.Normal]
    [IsMulCommutative N] (hN : Nat.Coprime (Nat.card N) N.index) (L : Subgroup E)
    (hL : N.IsComplement' L) : L = MulAction.stabilizer E (complClass L hL) := by
  have hle : L ≤ MulAction.stabilizer E (complClass L hL) := by
    intro k hk
    rw [MulAction.mem_stabilizer_iff]
    change Quotient.mk'' (MulOpposite.op k⁻¹ • _) = _
    congr 1
    apply Subtype.ext
    exact op_smul_coe_set (L.inv_mem hk)
  have hS := Subgroup.isComplement'_stabilizer_of_coprime (α := complClass L hL) hN
  apply Subgroup.eq_of_le_of_card_ge hle
  have h1 := hL.card_mul_card
  have h2 := hS.card_mul_card
  exact (Nat.eq_of_mul_eq_mul_left Nat.card_pos (h2.trans h1.symm)).le

#print axioms complClass_eq_stabilizer

/-- **H² classifies extensions.** Let `A` be abelian, with `G` acting on it. For an extension
`1 → A → E → G → 1` inducing that action, any section `s` gives a carry table `f` with
`s(g) s(h) = f(g, h) s(gh)`; that table is a 2-cocycle, and its class in `H²(G, A)` depends only on
the equivalence class of the extension. This gives a one-for-one match between equivalence classes
of extensions with this action and `H²(G, A)`, and the zero class is exactly the extensions that
split (the semidirect product `A ⋊ G`). -/
theorem h2_classifies_extensions :
    ∃ Φ : Quot (ExtensionWithAction.equivalent (G := G) (A := A)) ≃
        H2 (Rep.ofDistribMulAction ℤ G A),
      (∀ (X : ExtensionWithAction G A) (s : X.S.Section) (f : G × G → A),
        (∀ g h : G, X.S.inl (ofAdd (f (g, h))) = s g * s h * (s (g * h))⁻¹) →
          ∃ hf : IsCocycle₂ f, Φ (Quot.mk _ X) = H2π _ (cocyclesOfIsCocycle₂ hf)) ∧
      (∀ X : ExtensionWithAction G A, Φ (Quot.mk _ X) = 0 ↔ Nonempty X.S.Splitting) := by
  refine ⟨Equiv.ofBijective (Quot.lift ExtensionWithAction.cls
      (fun X Y h => ExtensionWithAction.cls_resp h)) ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨X⟩ ⟨Y⟩ h
    exact Quot.sound (ExtensionWithAction.equivalent_of_cls_eq h)
  · intro y
    induction y using H2_induction_on with
    | h x =>
      have hx := isCocycle₂_of_mem_cocycles₂ (k := ℤ) (A := A) x.1 x.2
      refine ⟨Quot.mk _ (ExtensionWithAction.ofCocycle hx), ?_⟩
      change (ExtensionWithAction.ofCocycle hx).cls = _
      rw [ExtensionWithAction.cls_eq _ (ExtensionWithAction.isCarry_ofCocycle hx)]
      rfl
  · intro X s f hf
    exact ⟨X.isCocycle_of_isCarry hf, X.cls_eq hf⟩
  · intro X
    change X.cls = 0 ↔ _
    exact ⟨X.splitting_of_cls_eq_zero, fun ⟨σ⟩ => X.cls_eq_zero_of_splitting σ⟩

/-- **H¹ classifies complements in a split extension.** If the extension splits with splitting
`σ`, every complement `K` of `A` holds exactly one element `c(g) σ(g)` over each `g`; that `c` is a
1-cocycle (`c(gh) = c(g) + g • c(h)`), and its class in `H¹(G, A)` matches the complements up to
conjugation by members of `A`, one for one. -/
theorem h1_classifies_complements (X : ExtensionWithAction G A) (σ : X.S.Splitting) :
    ∃ Ψ : Quot (fun K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K} =>
          ∃ a : A, K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom) ≃
        H1 (Rep.ofDistribMulAction ℤ G A),
      ∀ (K : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}) (c : G → A),
        (∀ g : G, X.S.inl (ofAdd (c g)) * σ g ∈ K.1) →
          ∃ hc : IsCocycle₁ c, Ψ (Quot.mk _ K) = H1π _ (cocyclesOfIsCocycle₁ hc) := by
  refine ⟨Equiv.ofBijective (Quot.lift (ExtensionWithAction.h1cls σ)
      (fun K K' h => ExtensionWithAction.h1cls_resp σ h)) ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨K⟩ ⟨K'⟩ h
    exact Quot.sound (ExtensionWithAction.rel_of_h1cls_eq σ h)
  · intro y
    induction y using H1_induction_on with
    | h x =>
      have hx := isCocycle₁_of_mem_cocycles₁ (k := ℤ) (A := A) x.1 x.2
      refine ⟨Quot.mk _ ⟨_, ExtensionWithAction.isComplement_compOf σ hx⟩, ?_⟩
      change ExtensionWithAction.h1cls σ ⟨_, ExtensionWithAction.isComplement_compOf σ hx⟩ = _
      have hc : ExtensionWithAction.compCocycle σ
          (ExtensionWithAction.isComplement_compOf σ hx) = x.1 :=
        funext fun g => ExtensionWithAction.compCocycle_eq σ _ ⟨g, rfl⟩
      rw [ExtensionWithAction.h1cls]
      congr 1
      ext g
      exact congrFun hc g
  · intro K c hc
    have : c = ExtensionWithAction.compCocycle σ K.2 :=
      funext fun g => (ExtensionWithAction.compCocycle_eq σ K.2 (hc g)).symm
    subst this
    exact ⟨ExtensionWithAction.isCocycle_compCocycle σ K.2, rfl⟩

/-- **Schur–Zassenhaus.** If a finite group `E` has a normal subgroup `N` whose order shares no
factor with the order of `E/N`, then `N` has a complement. When `N` is abelian (the case the card
proves by averaging), all complements are conjugate by members of `N`. -/
theorem schur_zassenhaus {E : Type} [Group E] [Finite E] (N : Subgroup E) [N.Normal]
    (hN : Nat.Coprime (Nat.card N) N.index) :
    (∃ K : Subgroup E, N.IsComplement' K) ∧
      (IsMulCommutative N → ∀ K K' : Subgroup E, N.IsComplement' K → N.IsComplement' K' →
        ∃ n ∈ N, K' = K.map (MulAut.conj n).toMonoidHom) := by
  refine ⟨Subgroup.exists_right_complement'_of_coprime hN, ?_⟩
  intro hcomm K K' hK hK'
  obtain ⟨n, hn⟩ := Subgroup.exists_smul_eq hN (complClass K hK) (complClass K' hK')
  refine ⟨n, n.2, ?_⟩
  rw [complClass_eq_stabilizer hN K' hK', complClass_eq_stabilizer hN K hK, ← hn]
  exact MulAction.stabilizer_smul_eq_stabilizer_map_conj (n : E) _

/-! Worked numbers from the card. -/

-- Z/2 by Z/2, trivial action: of the 16 carry tables, 4 are 2-cocycles ...
example : (Finset.univ.filter (fun f : ZMod 2 × ZMod 2 → ZMod 2 =>
    ∀ g h k : ZMod 2, f (h, k) - f (g + h, k) + f (g, h + k) - f (g, h) = 0)).card = 4 := by
  decide

-- ... and 2 are coboundaries δc, so H^2 has 4 / 2 = 2 classes.
example : (Finset.univ.image (fun c : ZMod 2 → ZMod 2 =>
    fun p : ZMod 2 × ZMod 2 => c p.1 + c p.2 - c (p.1 + p.2))).card = 2 := by
  decide

-- The carry f(1,1) = 1 builds the 4-clock: the pair (a, g) read as 2a + g multiplies like Z/4.
example : ∀ a g b h : ZMod 2,
    ((2 * (a + b + (if g = 1 ∧ h = 1 then 1 else 0)).val + (g + h).val : ℕ) : ZMod 4) =
      ((2 * a.val + g.val : ℕ) : ZMod 4) + ((2 * b.val + h.val : ℕ) : ZMod 4) := by
  decide

-- On the 4-clock both lifts of odd carry: 1 + 1 = 2 and 3 + 3 = 2; the only member of order 2
-- is 2, already inside, so there is no complement.
example : (1 + 1 : ZMod 4) = 2 ∧ (3 + 3 : ZMod 4) = 2 := by decide
example : ∀ x : ZMod 4, x ≠ 0 → x + x = 0 → x = 2 := by decide

-- The four groups built over V: members of order 2 are 7, 3, 5 and 1.
example : (Finset.univ.filter (fun x : ZMod 2 × ZMod 2 × ZMod 2 => x ≠ 0 ∧ x + x = 0)).card = 7 := by
  decide
example : (Finset.univ.filter (fun x : ZMod 4 × ZMod 2 => x ≠ 0 ∧ x + x = 0)).card = 3 := by
  decide
example : (Finset.univ.filter (fun x : DihedralGroup 4 => x ≠ 1 ∧ x * x = 1)).card = 5 := by
  decide
example : (Finset.univ.filter (fun x : QuaternionGroup 2 => x ≠ 1 ∧ x * x = 1)).card = 1 := by
  decide

-- The tile D4 = Z/4 ⋊ Z/2, flip negates: Z^1 has 4 members, B^1 has 2, so H^1 has 2.
example : (Finset.univ.filter (fun c : ZMod 2 → ZMod 4 =>
    ∀ g h : ZMod 2, c (g + h) = c g + (if g = 1 then -c h else c h))).card = 4 := by
  decide
example : (Finset.univ.image (fun a : ZMod 4 =>
    fun g : ZMod 2 => (if g = 1 then -a else a) - a)).card = 2 := by
  decide

-- S3 = Z/3 ⋊ Z/2, flip negates: Z^1 and B^1 both have 3 members, so H^1 = 0.
example : (Finset.univ.filter (fun c : ZMod 2 → ZMod 3 =>
    ∀ g h : ZMod 2, c (g + h) = c g + (if g = 1 then -c h else c h))).card = 3 := by
  decide
example : (Finset.univ.image (fun a : ZMod 3 =>
    fun g : ZMod 2 => (if g = 1 then -a else a) - a)).card = 3 := by
  decide

#print axioms h2_classifies_extensions
#print axioms h1_classifies_complements
#print axioms schur_zassenhaus
