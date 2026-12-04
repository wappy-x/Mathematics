-- Jordan decomposition in an algebraic group: every invertible matrix over an algebraically closed field is in exactly one way a commuting product of a diagonalisable and a unipotent matrix, linear maps that respect a matrix respect both factors, and a group of unipotent matrices fixes a nonzero vector and is conjugate into the upper unitriangular matrices.
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib

open Matrix Polynomial

section JordanHelpers

open Module

variable {k : Type*} [Field k]

lemma jd_aeval_conj {ι : Type*} [Fintype ι] [DecidableEq ι] (P Q A : Matrix ι ι k)
    (hQP : Q * P = 1) (hPQ : P * Q = 1) (p : k[X]) :
    aeval (P * A * Q) p = P * aeval A p * Q := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp [hp, hq, Matrix.mul_add, Matrix.add_mul]
  | monomial n a =>
    have h : (P * A * Q) ^ n = P * A ^ n * Q := by
      induction n with
      | zero => simp [hPQ]
      | succ n ih =>
        rw [pow_succ, ih, pow_succ]
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc Q P, hQP, Matrix.one_mul]
    simp only [aeval_monomial, h, Algebra.algebraMap_eq_smul_one]
    simp [Matrix.mul_assoc]

lemma jd_isSemisimple_conj_diagonal {ι : Type*} [Fintype ι] [DecidableEq ι] (P Q : Matrix ι ι k)
    (hQP : Q * P = 1) (hPQ : P * Q = 1) (d : ι → k) :
    End.IsSemisimple (toLin' (P * diagonal d * Q)) := by
  classical
  set p : k[X] := ∏ μ ∈ Finset.univ.image d, (X - C μ) with hp
  refine End.isSemisimple_of_squarefree_aeval_eq_zero (p := p) ?_ ?_
  · exact ((separable_prod_X_sub_C_iff' (f := id)).mpr (fun x _ y _ h => h)).squarefree
  · have h0 : aeval d p = 0 := by
      funext i
      simp only [hp, map_prod, map_sub, aeval_X, aeval_C, Finset.prod_apply, Pi.sub_apply,
        Pi.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, Pi.zero_apply]
      exact Finset.prod_eq_zero (Finset.mem_image_of_mem d (Finset.mem_univ i)) (sub_self _)
    have h1 : aeval (diagonal d) p = 0 := by
      have : diagonal d = diagonalAlgHom k d := rfl
      rw [this, aeval_algHom_apply, h0, map_zero]
    change aeval (toLinAlgEquiv' (P * diagonal d * Q)) p = 0
    rw [aeval_algHom_apply, jd_aeval_conj P Q _ hQP hPQ, h1]
    simp

lemma jd_exists_conj_diagonal [IsAlgClosed k] {n : ℕ} (s : Matrix (Fin n) (Fin n) k)
    (hs : End.IsSemisimple (toLin' s)) :
    ∃ P : GL (Fin n) k, ∃ d : Fin n → k, s = (P : Matrix (Fin n) (Fin n) k) * diagonal d *
      ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) := by
  classical
  set f := toLin' s with hf
  let T : Set (Fin n → k) := {v | ∃ μ : k, f v = μ • v}
  have hT : Submodule.span k T = ⊤ := by
    rw [eq_top_iff, ← hs.iSup_eigenspace_eq_top, iSup_le_iff]
    intro μ v hv
    exact Submodule.subset_span ⟨μ, End.mem_eigenspace_iff.mp hv⟩
  obtain ⟨B, hBT, hBspan, hBli⟩ := exists_linearIndependent k T
  let b0 : Basis B k (Fin n → k) := Basis.mk hBli (by rw [Subtype.range_coe, hBspan, hT])
  have : Fintype B := FiniteDimensional.fintypeBasisIndex b0
  have hcard : Fintype.card B = n := by
    have := Module.finrank_eq_card_basis b0; simpa using this.symm
  let b := b0.reindex (Fintype.equivFinOfCardEq hcard)
  have hb : ∀ j, ∃ μ : k, f (b j) = μ • b j := fun j => by
    apply hBT
    simp [b, b0]
  choose d hd using hb
  let E := Pi.basisFun k (Fin n)
  let P : GL (Fin n) k := ⟨E.toMatrix b, b.toMatrix E, E.toMatrix_mul_toMatrix_flip b,
    b.toMatrix_mul_toMatrix_flip E⟩
  refine ⟨P, d, ?_⟩
  have hsP : s * E.toMatrix b = E.toMatrix b * diagonal d := by
    ext i j
    have := congrFun (hd j) i
    simp only [hf, toLin'_apply, Pi.smul_apply, smul_eq_mul] at this
    simp only [Matrix.mul_apply, Basis.toMatrix_apply, E, Pi.basisFun_repr, diagonal_apply,
      mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [mul_comm]
    exact this
  change s = E.toMatrix b * diagonal d * b.toMatrix E
  calc s = s * (E.toMatrix b * b.toMatrix E) := by rw [E.toMatrix_mul_toMatrix_flip, Matrix.mul_one]
    _ = E.toMatrix b * diagonal d * b.toMatrix E := by rw [← Matrix.mul_assoc, hsP]


lemma jd_jc_matrix [PerfectField k] {ι : Type*} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι k) :
    ∃ F : k[X], End.IsSemisimple (toLin' (aeval A F)) ∧ IsNilpotent (A - aeval A F) ∧
      ∀ S : Matrix ι ι k, End.IsSemisimple (toLin' S) → Commute S A → IsNilpotent (A - S) →
        S = aeval A F := by
  set f := toLinAlgEquiv' A with hf
  obtain ⟨n₀, hn₀, s₀, hs₀, hn₀nil, hs₀ss, hfns⟩ := End.exists_isNilpotent_isSemisimple (f := f)
  obtain ⟨F, hF⟩ : ∃ F : k[X], aeval f F = s₀ := by
    rw [Algebra.adjoin_singleton_eq_range_aeval] at hs₀
    exact hs₀
  have hsF : toLinAlgEquiv' (aeval A F) = s₀ := by rw [← aeval_algHom_apply, ← hF]
  have hnF : toLinAlgEquiv' (A - aeval A F) = n₀ := by
    rw [map_sub, hsF, ← hf, hfns]; abel
  refine ⟨F, ?_, ?_, ?_⟩
  · change End.IsSemisimple (toLinAlgEquiv' (aeval A F))
    rw [hsF]; exact hs₀ss
  · have := hn₀nil.map (toLinAlgEquiv' (R := k) (n := ι)).symm
    rwa [← hnF, AlgEquiv.symm_apply_apply] at this
  · intro S hS hSA hAS
    have hc₀ : Commute n₀ s₀ := by
      have h1 : Commute f n₀ := Algebra.commute_of_mem_adjoin_singleton_of_commute hn₀ (Commute.refl f)
      exact Algebra.commute_of_mem_adjoin_singleton_of_commute hs₀ h1.symm
    have hc : Commute (toLinAlgEquiv' (A - S)) (toLinAlgEquiv' S) := by
      apply Commute.map
      exact (Commute.sub_left hSA.symm (Commute.refl S))
    have huniq := End.isNilpotent_isSemisimple_unique hn₀nil hs₀ss (hAS.map (toLinAlgEquiv' (R := k)))
      hS hc₀ hc (by
        change n₀ + s₀ = toLinAlgEquiv' (A - S) + toLinAlgEquiv' S
        rw [← hfns, ← map_add, sub_add_cancel])
    apply (toLinAlgEquiv' (R := k) (n := ι)).injective
    rw [hsF]; exact huniq.2.symm

set_option maxHeartbeats 1000000 in
lemma jd_kolchin_fixed [IsAlgClosed k] {V : Type*} [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] [Nontrivial V] (S : Submonoid (Module.End k V))
    (hS : ∀ s ∈ S, IsNilpotent (s - 1)) :
    ∃ v : V, v ≠ 0 ∧ ∀ s ∈ S, s v = v := by
  classical
  let B : Subalgebra k (Module.End k V) := Algebra.adjoin k (S : Set (Module.End k V))
  have hSB : ∀ s ∈ S, s ∈ B := fun s hs => Algebra.subset_adjoin hs
  have hBspan : ∀ x : Module.End k V, x ∈ B → x ∈ Submodule.span k (S : Set (Module.End k V)) := by
    intro x hx
    have : x ∈ Subalgebra.toSubmodule B := hx
    rwa [Algebra.adjoin_eq_span, Submonoid.closure_eq] at this
  have : IsArtinian B V := isArtinian_of_tower k inferInstance
  obtain ⟨W, hW, -⟩ := (eq_bot_or_exists_atom_le (⊤ : Submodule B V)).resolve_left top_ne_bot
  have : IsSimpleModule B W := (isSimpleModule_iff_isAtom).mpr hW
  have : FiniteDimensional k W :=
    LinearEquiv.finiteDimensional ((Submodule.restrictScalarsEquiv k B V W).restrictScalars k)
  have : Nontrivial W := IsSimpleModule.nontrivial B W
  let ρ : B →ₐ[k] Module.End k W := Algebra.lsmul k k W
  have hρ : ∀ (r : B) (w : W), ρ r w = r • w := fun r w => rfl
  -- density: every k-linear endomorphism of W is the action of some r
  have hdense : ∀ φ : Module.End k W, ∃ r : B, ρ r = φ := by
    intro φ
    have hcomm : ∀ (ψ : Module.End B W) (w : W), φ (ψ w) = ψ (φ w) := by
      intro ψ w
      obtain ⟨c, rfl⟩ :=
        (IsSimpleModule.algebraMap_end_bijective_of_isAlgClosed k (A := B) (V := W)).2 ψ
      simp [Module.algebraMap_end_apply]
    let f : Module.End (Module.End B W) W :=
      { toFun := φ, map_add' := φ.map_add, map_smul' := fun ψ w => hcomm ψ w }
    obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := k) (M := W)
    obtain ⟨r, hr⟩ := jacobson_density f s
    exact ⟨r, LinearMap.ext_on hs (fun w hw => (hr w hw).symm)⟩
  let W' : Submodule k V := W.restrictScalars k
  let e : W' ≃ₗ[k] W := (Submodule.restrictScalarsEquiv k B V W).restrictScalars k
  have : Nontrivial W' := e.toEquiv.nontrivial
  let c : Module.End k W ≃ₐ[k] Module.End k W' := LinearEquiv.conjAlgEquiv k e.symm
  let ρ' : B →ₐ[k] Module.End k W' := c.toAlgHom.comp ρ
  have hdense' : ∀ φ : Module.End k W', ∃ r : B, ρ' r = φ := by
    intro φ
    obtain ⟨r, hr⟩ := hdense (c.symm φ)
    refine ⟨r, ?_⟩
    change c (ρ r) = φ
    rw [hr, AlgEquiv.apply_symm_apply]
  have hρ' : ∀ (r : B) (w : W'), ((ρ' r w : W') : V) = (r : Module.End k V) w := fun r w => rfl
  clear_value ρ' c ρ
  -- traces
  have htr1 : ∀ h (hh : h ∈ S), LinearMap.trace k W' (ρ' ⟨h, hSB h ‹_›⟩) = Module.finrank k W' := by
    intro h hh
    obtain ⟨N, hN⟩ := hS h hh
    have hnil : IsNilpotent (ρ' ⟨h, hSB h hh⟩ - (1 : Module.End k W')) := by
      refine ⟨N, ?_⟩
      have e : ρ' ⟨h, hSB h hh⟩ - (1 : Module.End k W') = ρ' (⟨h, hSB h hh⟩ - 1) := by rw [map_sub, map_one]
      rw [e, ← map_pow]
      have : (⟨h, hSB h hh⟩ - 1 : B) ^ N = 0 := Subtype.ext (by simpa using hN)
      rw [this, map_zero]
    have h0 : LinearMap.trace k W' (ρ' ⟨h, hSB h hh⟩ - (1 : Module.End k W')) = 0 :=
      (LinearMap.isNilpotent_trace_of_isNilpotent hnil).eq_zero
    rw [map_sub, LinearMap.trace_one, sub_eq_zero] at h0
    exact h0
  have hspanB : ∀ x, x ∈ Submodule.span k (S : Set (Module.End k V)) → x ∈ B := fun x hx =>
    (Submodule.span_le (p := Subalgebra.toSubmodule B)).mpr (fun s hs => hSB s hs) hx
  have hfix : ∀ g (hg : g ∈ S) (w : W'), ρ' ⟨g, hSB g hg⟩ w = w := by
    intro g hg
    set T := ρ' ⟨g, hSB g hg⟩ - (1 : Module.End k W') with hT
    have hΦ : ∀ r : B, LinearMap.trace k W' (T * ρ' r) = 0 := by
      rintro ⟨x, hx⟩
      have hxs := hBspan x hx
      revert hx
      refine Submodule.span_induction
        (p := fun x _ => ∀ hx : x ∈ B, LinearMap.trace k W' (T * ρ' ⟨x, hx⟩) = 0)
        ?_ ?_ ?_ ?_ hxs
      · intro x hxS hx
        have e : ρ' ⟨g, hSB g hg⟩ * ρ' ⟨x, hx⟩ = ρ' ⟨g * x, hSB _ (S.mul_mem hg hxS)⟩ := by
          rw [← map_mul]; rfl
        rw [hT, sub_mul, e, one_mul, map_sub, htr1 _ (S.mul_mem hg hxS), htr1 _ hxS, sub_self]
      · intro hx
        have : (⟨0, hx⟩ : B) = 0 := rfl
        rw [this, map_zero, mul_zero, map_zero]
      · intro x y hx hy ihx ihy hxy
        have : (⟨x + y, hxy⟩ : B) = ⟨x, hspanB x hx⟩ + ⟨y, hspanB y hy⟩ := rfl
        rw [this, map_add, mul_add, map_add, ihx, ihy, add_zero]
      · intro a x hx ihx hax
        have : (⟨a • x, hax⟩ : B) = a • ⟨x, hspanB x hx⟩ := rfl
        rw [this, map_smul, mul_smul_comm, map_smul, ihx, smul_zero]
    intro w
    have hTw : T w = 0 := by
      rw [← Module.forall_dual_apply_eq_zero_iff k]
      intro f
      obtain ⟨r, hr⟩ := hdense' (f.smulRight w)
      have h := hΦ r
      rw [hr] at h
      have e : T * f.smulRight w = f.smulRight (T w) := by
        ext v; simp
      rwa [e, LinearMap.trace_smulRight] at h
    rw [hT, LinearMap.sub_apply, sub_eq_zero] at hTw
    exact hTw
  obtain ⟨w0, hw0⟩ := exists_ne (0 : W')
  refine ⟨(w0 : V), fun h => hw0 (Subtype.ext h), fun s hs => ?_⟩
  have := congrArg Subtype.val (hfix s hs w0)
  rwa [hρ'] at this

lemma jd_kolchin_flag [IsAlgClosed k] {V : Type*} [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] (S : Submonoid (Module.End k V))
    (hS : ∀ s ∈ S, IsNilpotent (s - 1)) :
    ∀ j ≤ Module.finrank k V, ∃ b : ℕ → V, LinearIndependent k (fun i : Fin j => b i) ∧
      ∀ i < j, ∀ s ∈ S, s (b i) - b i ∈ Submodule.span k (b '' Set.Iio i) := by
  intro j
  induction j with
  | zero =>
    intro _
    exact ⟨fun _ => 0, linearIndependent_empty_type, fun i hi => absurd hi (Nat.not_lt_zero _)⟩
  | succ j ih =>
    intro hj
    obtain ⟨b, hli, hb⟩ := ih (Nat.le_of_succ_le hj)
    set W : Submodule k V := Submodule.span k (Set.range (fun i : Fin j => b i)) with hW
    have hWeq : ∀ i ≤ j, Submodule.span k (b '' Set.Iio i) ≤ W := by
      intro i hi
      apply Submodule.span_mono
      rintro _ ⟨l, hl, rfl⟩
      exact ⟨⟨l, lt_of_lt_of_le hl hi⟩, rfl⟩
    have hWj : W = Submodule.span k (b '' Set.Iio j) := by
      rw [hW]
      congr 1
      ext x
      constructor
      · rintro ⟨l, rfl⟩; exact ⟨l, l.2, rfl⟩
      · rintro ⟨l, hl, rfl⟩; exact ⟨⟨l, hl⟩, rfl⟩
    have hinv : ∀ s ∈ S, W ≤ W.comap s := by
      intro s hs
      rw [hW, Submodule.span_le]
      rintro _ ⟨l, rfl⟩
      have h1 := hWeq l l.2.le (hb l l.2 s hs)
      have h2 : b l ∈ W := Submodule.subset_span ⟨l, rfl⟩
      show s (b l) ∈ W
      have := W.add_mem h1 h2
      simpa using this
    have hWne : W ≠ ⊤ := by
      intro h
      have h1 := finrank_span_eq_card hli
      rw [← hW, h, finrank_top, Fintype.card_fin] at h1
      omega
    have : Nontrivial (V ⧸ W) :=
      (Submodule.Quotient.nontrivial_iff (p := W)).mpr hWne
    let S' : Submonoid (Module.End k (V ⧸ W)) :=
      { carrier := {t | ∃ s ∈ S, t ∘ₗ W.mkQ = W.mkQ ∘ₗ s}
        one_mem' := ⟨1, S.one_mem, rfl⟩
        mul_mem' := by
          rintro t₁ t₂ ⟨s₁, hs₁, h₁⟩ ⟨s₂, hs₂, h₂⟩
          refine ⟨s₁ * s₂, S.mul_mem hs₁ hs₂, ?_⟩
          rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.comp_assoc, h₂,
            ← LinearMap.comp_assoc, h₁, LinearMap.comp_assoc] }
    have hS' : ∀ t ∈ S', IsNilpotent (t - 1) := by
      rintro t ⟨s, hs, hts⟩
      obtain ⟨N, hN⟩ := hS s hs
      refine ⟨N, ?_⟩
      have h1 : (t - 1) ∘ₗ W.mkQ = W.mkQ ∘ₗ (s - 1) := by
        rw [LinearMap.sub_comp, LinearMap.comp_sub, hts]; rfl
      have key : ∀ m : ℕ, ((t - 1) ^ m) ∘ₗ W.mkQ = W.mkQ ∘ₗ ((s - 1) ^ m) := by
        intro m
        induction m with
        | zero => rfl
        | succ m ihm =>
          rw [pow_succ, pow_succ, Module.End.mul_eq_comp, Module.End.mul_eq_comp,
            LinearMap.comp_assoc, h1, ← LinearMap.comp_assoc, ihm, LinearMap.comp_assoc]
      have h := key N
      rw [hN, LinearMap.comp_zero] at h
      exact LinearMap.ext fun q => by
        obtain ⟨v, rfl⟩ := W.mkQ_surjective q
        exact LinearMap.congr_fun h v
    obtain ⟨q, hq0, hq⟩ := jd_kolchin_fixed S' hS'
    obtain ⟨v, rfl⟩ := W.mkQ_surjective q
    have hvW : v ∉ W := fun h => hq0 ((Submodule.Quotient.mk_eq_zero W).mpr h)
    have hsv : ∀ s ∈ S, s v - v ∈ W := by
      intro s hs
      have ht : W.mapQ W s (hinv s hs) ∈ S' := ⟨s, hs, W.mapQ_mkQ W s⟩
      have h := hq _ ht
      rw [← LinearMap.comp_apply, W.mapQ_mkQ, LinearMap.comp_apply] at h
      rw [← Submodule.Quotient.mk_eq_zero W, Submodule.Quotient.mk_sub]
      exact sub_eq_zero.mpr h
    let b' : ℕ → V := fun i => if i < j then b i else v
    refine ⟨b', ?_, ?_⟩
    · have e : (fun i : Fin (j + 1) => b' i) = Fin.snoc (fun i : Fin j => b i) v := by
        funext i
        refine Fin.lastCases ?_ (fun i => ?_) i
        · simp [b']
        · simp [b', i.2]
      rw [e]
      exact hli.finSnoc hvW
    · intro i hi s hs
      have hij : i ≤ j := Nat.lt_succ_iff.mp hi
      have himg : b' '' Set.Iio i = b '' Set.Iio i := by
        ext x
        constructor
        · rintro ⟨l, hl, rfl⟩
          exact ⟨l, hl, by simp [b', lt_of_lt_of_le hl hij]⟩
        · rintro ⟨l, hl, rfl⟩
          exact ⟨l, hl, by simp [b', lt_of_lt_of_le hl hij]⟩
      rw [himg]
      rcases lt_or_eq_of_le hij with hij' | rfl
      · simp only [b', hij', ite_true]
        exact hb i hij' s hs
      · simp only [b', lt_irrefl, ite_false]
        rw [← hWj]
        exact hsv s hs

end JordanHelpers

#print axioms jd_aeval_conj
#print axioms jd_isSemisimple_conj_diagonal
#print axioms jd_exists_conj_diagonal
#print axioms jd_jc_matrix
#print axioms jd_kolchin_fixed
#print axioms jd_kolchin_flag

/-- **Multiplicative Jordan decomposition in `GL_n`.** Over an algebraically closed field `k`,
every invertible `n × n` matrix `g` is a product `g = g_s * g_u` with `g_s` semisimple
(some basis makes it diagonal: `g_s = P * diagonal d * P⁻¹`), `g_u` unipotent (`g_u - 1`
nilpotent) and `g_s`, `g_u` commuting; `g_s` is a polynomial in `g`; and any other such
commuting split `g = s * u` has `s = g_s` and `u = g_u`. (Mathlib has no linear algebraic
groups, so the card's claim is stated for the group of all invertible matrices.) -/
theorem jordan_decomposition_semisimple_mul_unipotent {k : Type*} [Field k] [IsAlgClosed k]
    {n : ℕ} (g : GL (Fin n) k) :
    ∃ s u : Matrix (Fin n) (Fin n) k,
      (∃ P : GL (Fin n) k, ∃ d : Fin n → k, s = (P : Matrix (Fin n) (Fin n) k) * diagonal d *
        ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k)) ∧
      IsNilpotent (u - 1) ∧ Commute s u ∧ (g : Matrix (Fin n) (Fin n) k) = s * u ∧
      (∃ f : k[X], s = aeval (g : Matrix (Fin n) (Fin n) k) f) ∧
      ∀ s' u' : Matrix (Fin n) (Fin n) k,
        (∃ P : GL (Fin n) k, ∃ d : Fin n → k, s' = (P : Matrix (Fin n) (Fin n) k) * diagonal d *
          ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k)) →
        IsNilpotent (u' - 1) → Commute s' u' → (g : Matrix (Fin n) (Fin n) k) = s' * u' →
        s' = s ∧ u' = u := by
  set G : Matrix (Fin n) (Fin n) k := (g : Matrix (Fin n) (Fin n) k) with hG
  obtain ⟨F, hFss, hFnil, hFuniq⟩ := jd_jc_matrix G
  set s := aeval G F with hs
  have hsG : Commute s G :=
    (Algebra.commute_of_mem_adjoin_singleton_of_commute (R := k)
      (by rw [Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨F, rfl⟩) (Commute.refl G)).symm
  have hsn : Commute (G - s) s := (hsG.symm.sub_left (Commute.refl s))
  have hsunit : IsUnit s := by
    have h := (hFnil.neg).isUnit_add_left_of_commute (Units.isUnit g)
      ((Commute.refl G).sub_left hsG).neg_left
    convert h using 1; rw [← hG]; abel
  obtain ⟨U, hU⟩ := hsunit
  set u := (↑U⁻¹ : Matrix (Fin n) (Fin n) k) * G with hu
  have hsU : Commute s (↑U⁻¹ : Matrix (Fin n) (Fin n) k) := by
    rw [← hU]; exact (Commute.refl (U : Matrix (Fin n) (Fin n) k)).units_inv_right
  have hGsu : G = s * u := by
    rw [hu, ← Matrix.mul_assoc, ← hU, Units.mul_inv, Matrix.one_mul]
  refine ⟨s, u, jd_exists_conj_diagonal s hFss, ?_, hsU.mul_right hsG, hGsu, ⟨F, rfl⟩, ?_⟩
  · have e : u - 1 = (↑U⁻¹ : Matrix (Fin n) (Fin n) k) * (G - s) := by
      rw [Matrix.mul_sub, ← hu, ← hU, Units.inv_mul]
    rw [e]
    have hUG : Commute (↑U⁻¹ : Matrix (Fin n) (Fin n) k) G := by
      have h := hsG; rw [← hU] at h; exact h.units_inv_left
    exact Commute.isNilpotent_mul_left (hUG.sub_right hsU.symm) hFnil
  · intro s' u' hs' hu' hc' hG'
    obtain ⟨P, d, hP⟩ := hs'
    have hss' : Module.End.IsSemisimple (toLin' s') := by
      rw [hP]
      exact jd_isSemisimple_conj_diagonal _ _ (by simp) (by simp) d
    have hs'G : Commute s' G := by rw [hG']; exact (Commute.refl s').mul_right hc'
    have hnil' : IsNilpotent (G - s') := by
      have : G - s' = s' * (u' - 1) := by rw [Matrix.mul_sub, Matrix.mul_one, hG']
      rw [this]
      exact Commute.isNilpotent_mul_left (hc'.sub_right (Commute.one_right _)) hu'
    have h1 : s' = s := hFuniq s' hss' hs'G hnil'
    refine ⟨h1, ?_⟩
    have : s * u' = s * u := by rw [← h1, ← hG', h1]; exact hGsu
    have := congrArg (fun M => (↑U⁻¹ : Matrix (Fin n) (Fin n) k) * M) this
    simpa [← Matrix.mul_assoc, ← hU] using this

/-- **Linear maps that respect `g` respect both parts.** Let `y` act on `k^n` and `z` on `k^m`,
both invertible, with commuting splits `y = s₁ * u₁` and `z = s₂ * u₂` (semisimple times
unipotent), and let `L : k^n → k^m` be linear with `L y = z L`. Then `L s₁ = s₂ L` and
`L u₁ = u₂ L`. -/
theorem jordan_parts_respect_intertwining_map {k : Type*} [Field k] [IsAlgClosed k]
    {n m : ℕ} (y : GL (Fin n) k) (z : GL (Fin m) k) (L : Matrix (Fin m) (Fin n) k)
    (hL : L * (y : Matrix (Fin n) (Fin n) k) = (z : Matrix (Fin m) (Fin m) k) * L)
    (s₁ u₁ : Matrix (Fin n) (Fin n) k)
    (hs₁ : ∃ P : GL (Fin n) k, ∃ d : Fin n → k, s₁ = (P : Matrix (Fin n) (Fin n) k) *
      diagonal d * ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k))
    (hu₁ : IsNilpotent (u₁ - 1)) (hc₁ : Commute s₁ u₁)
    (hy : (y : Matrix (Fin n) (Fin n) k) = s₁ * u₁)
    (s₂ u₂ : Matrix (Fin m) (Fin m) k)
    (hs₂ : ∃ P : GL (Fin m) k, ∃ d : Fin m → k, s₂ = (P : Matrix (Fin m) (Fin m) k) *
      diagonal d * ((P⁻¹ : GL (Fin m) k) : Matrix (Fin m) (Fin m) k))
    (hu₂ : IsNilpotent (u₂ - 1)) (hc₂ : Commute s₂ u₂)
    (hz : (z : Matrix (Fin m) (Fin m) k) = s₂ * u₂) :
    L * s₁ = s₂ * L ∧ L * u₁ = u₂ * L := by
  obtain ⟨P₁, d₁, rfl⟩ := hs₁
  obtain ⟨P₂, d₂, rfl⟩ := hs₂
  set s₁ := (P₁ : Matrix (Fin n) (Fin n) k) * diagonal d₁ * ((P₁⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) with hs₁
  set s₂ := (P₂ : Matrix (Fin m) (Fin m) k) * diagonal d₂ * ((P₂⁻¹ : GL (Fin m) k) : Matrix (Fin m) (Fin m) k) with hs₂
  set Y : Matrix (Fin n ⊕ Fin m) (Fin n ⊕ Fin m) k := fromBlocks (y : Matrix (Fin n) (Fin n) k) 0 0 (z : Matrix (Fin m) (Fin m) k)
  set S : Matrix (Fin n ⊕ Fin m) (Fin n ⊕ Fin m) k := fromBlocks s₁ 0 0 s₂ with hS
  have hSss : Module.End.IsSemisimple (toLin' S) := by
    have hconj : S = fromBlocks (P₁ : Matrix (Fin n) (Fin n) k) 0 0 (P₂ : Matrix (Fin m) (Fin m) k) *
        diagonal (Sum.elim d₁ d₂) * fromBlocks ((P₁⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) 0 0
          ((P₂⁻¹ : GL (Fin m) k) : Matrix (Fin m) (Fin m) k) := by
      rw [← fromBlocks_diagonal, fromBlocks_multiply, fromBlocks_multiply]; simp [hS, s₁, s₂]
    rw [hconj]
    apply jd_isSemisimple_conj_diagonal
    · rw [fromBlocks_multiply]; simp
    · rw [fromBlocks_multiply]; simp
  have hSY : Commute S Y := by
    have h1 : s₁ * (s₁ * u₁) = (s₁ * u₁) * s₁ := ((Commute.refl s₁).mul_right hc₁).eq
    have h2 : s₂ * (s₂ * u₂) = (s₂ * u₂) * s₂ := ((Commute.refl s₂).mul_right hc₂).eq
    show S * Y = Y * S
    simp only [S, Y, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
    rw [hy, hz, h1, h2]
  have hYS : IsNilpotent (Y - S) := by
    have e : Y - S = fromBlocks (s₁ * (u₁ - 1)) 0 0 (s₂ * (u₂ - 1)) := by
      ext (i|i) (j|j) <;> simp [Y, S, hy, hz, Matrix.mul_sub]
    obtain ⟨a, ha⟩ := (Commute.isNilpotent_mul_left (hc₁.sub_right (Commute.one_right _)) hu₁)
    obtain ⟨b, hb⟩ := (Commute.isNilpotent_mul_left (hc₂.sub_right (Commute.one_right _)) hu₂)
    refine ⟨a + b, ?_⟩
    rw [e, fromBlocks_diagonal_pow, pow_add, pow_add, ha, hb]; simp
  obtain ⟨F, -, -, huniq⟩ := jd_jc_matrix Y
  have hSF : S = aeval Y F := huniq S hSss hSY hYS
  set L' : Matrix (Fin n ⊕ Fin m) (Fin n ⊕ Fin m) k := fromBlocks 0 0 L 0 with hL'
  have hLY : Commute L' Y := by
    show L' * Y = Y * L'
    simp only [L', Y, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, hL]
  have hLS : Commute L' S := by
    rw [hSF]
    exact Algebra.commute_of_mem_adjoin_singleton_of_commute (R := k)
      (by rw [Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨F, rfl⟩) hLY
  have h1 : L * s₁ = s₂ * L := by
    have h := hLS.eq
    simp only [L', S, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero,
      zero_add] at h
    exact (fromBlocks_inj.mp h).2.2.1
  refine ⟨h1, ?_⟩
  have hs₂u : IsUnit s₂ := by
    rw [Matrix.isUnit_iff_isUnit_det]
    have hz' : IsUnit (z : Matrix (Fin m) (Fin m) k).det :=
      (Matrix.isUnit_iff_isUnit_det _).mp (Units.isUnit z)
    rw [hz, Matrix.det_mul] at hz'
    exact isUnit_of_mul_isUnit_left hz'
  obtain ⟨V, hV⟩ := hs₂u
  have h2 : s₂ * (L * u₁) = s₂ * (u₂ * L) := by
    rw [← Matrix.mul_assoc, ← h1, Matrix.mul_assoc, ← hy, hL, hz, Matrix.mul_assoc]
  have := congrArg (fun M => (↑V⁻¹ : Matrix (Fin m) (Fin m) k) * M) h2
  simpa [← Matrix.mul_assoc, ← hV] using this

/-- **Kolchin's theorem.** Over an algebraically closed field `k`, with `n ≥ 1`, a group `G` of
invertible `n × n` matrices, every one of them unipotent, fixes some nonzero vector `v`; and
one change of basis `P` makes every member upper unitriangular (1 on the diagonal, 0 below). -/
theorem kolchin_unipotent_group_fixes_vector_and_is_unitriangular {k : Type*} [Field k]
    [IsAlgClosed k] {n : ℕ} (hn : 1 ≤ n) (G : Subgroup (GL (Fin n) k))
    (hG : ∀ u ∈ G, IsNilpotent ((u : Matrix (Fin n) (Fin n) k) - 1)) :
    (∃ v : Fin n → k, v ≠ 0 ∧ ∀ u ∈ G, (u : Matrix (Fin n) (Fin n) k) *ᵥ v = v) ∧
    ∃ P : GL (Fin n) k, ∀ u ∈ G,
      (∀ i, (((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
          (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k)) i i = 1) ∧
      ∀ i j, j < i → (((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
          (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k)) i j = 0 := by
  classical
  let φ : GL (Fin n) k →* Module.End k (Fin n → k) :=
    (toLinAlgEquiv' (R := k) (n := Fin n)).toAlgHom.toRingHom.toMonoidHom.comp (Units.coeHom _)
  have hφ : ∀ u : GL (Fin n) k, φ u = toLin' (u : Matrix (Fin n) (Fin n) k) := fun u => rfl
  let S : Submonoid (Module.End k (Fin n → k)) := G.toSubmonoid.map φ
  have hS : ∀ s ∈ S, IsNilpotent (s - 1) := by
    rintro s ⟨u, hu, rfl⟩
    have h := (hG u hu).map (toLinAlgEquiv' (R := k) (n := Fin n))
    rw [map_sub, map_one] at h
    exact h
  have hmemS : ∀ u ∈ G, toLin' (u : Matrix (Fin n) (Fin n) k) ∈ S := fun u hu => ⟨u, hu, rfl⟩
  have : Nontrivial (Fin n → k) := by
    have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    infer_instance
  refine ⟨?_, ?_⟩
  · obtain ⟨v, hv0, hv⟩ := jd_kolchin_fixed S hS
    refine ⟨v, hv0, fun u hu => ?_⟩
    have := hv _ (hmemS u hu)
    rwa [toLin'_apply] at this
  · obtain ⟨b, hli, hb⟩ := jd_kolchin_flag S hS n (by simp)
    have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    let bb : Module.Basis (Fin n) k (Fin n → k) :=
      basisOfLinearIndependentOfCardEqFinrank hli (by simp)
    have hbb : ∀ i : Fin n, bb i = b i := fun i => by
      simp [bb]
    let E := Pi.basisFun k (Fin n)
    let P : GL (Fin n) k := ⟨E.toMatrix bb, bb.toMatrix E, E.toMatrix_mul_toMatrix_flip bb,
      bb.toMatrix_mul_toMatrix_flip E⟩
    refine ⟨P, fun u hu => ?_⟩
    have hconj : ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
        (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k) =
        LinearMap.toMatrix bb bb (toLin' (u : Matrix (Fin n) (Fin n) k)) := by
      rw [← basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix bb E bb E,
        LinearMap.toMatrix_eq_toMatrix', LinearMap.toMatrix'_toLin']
      rfl
    have hentry : ∀ i j, (((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
        (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k)) i j =
        (if i = j then 1 else 0) +
          bb.repr (toLin' (u : Matrix (Fin n) (Fin n) k) (bb j) - bb j) i := by
      intro i j
      rw [hconj, LinearMap.toMatrix_apply, map_sub, Finsupp.sub_apply, bb.repr_self,
        Finsupp.single_apply]
      split_ifs with h1 h2 h2 <;> subst_vars <;> simp_all
    have hsupp : ∀ j, ↑(bb.repr (toLin' (u : Matrix (Fin n) (Fin n) k) (bb j) - bb j)).support ⊆
        {l : Fin n | l < j} := by
      intro j
      rw [← bb.mem_span_image]
      have h := hb j j.2 _ (hmemS u hu)
      rw [hbb]
      convert h using 2
      ext x
      constructor
      · rintro ⟨l, hl, rfl⟩; exact ⟨l, hl, (hbb l).symm⟩
      · rintro ⟨l, hl, rfl⟩
        exact ⟨⟨l, lt_trans hl j.2⟩, hl, hbb _⟩
    have hzero : ∀ i j, ¬ i < j →
        bb.repr (toLin' (u : Matrix (Fin n) (Fin n) k) (bb j) - bb j) i = 0 := by
      intro i j hij
      by_contra h
      exact hij (hsupp j (Finsupp.mem_support_iff.mpr h))
    refine ⟨fun i => ?_, fun i j hji => ?_⟩
    · rw [hentry, hzero i i (lt_irrefl _), add_zero]; simp
    · rw [hentry, hzero i j (not_lt.mpr hji.le), add_zero]; simp [ne_of_gt hji]

-- The frame change g = [[2, 1], [0, 2]] is the zoom [[2, 0], [0, 2]] times the boost
-- [[1, 1/2], [0, 1]], in either order, and the boost minus I squares to 0.
example :
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℚ) = !![2, 0; 0, 2] * !![1, 1/2; 0, 1] ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℚ) = !![1, 1/2; 0, 1] * !![2, 0; 0, 2] ∧
    (!![1, 1/2; 0, 1] - 1 : Matrix (Fin 2) (Fin 2) ℚ) ^ 2 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply, Fin.sum_univ_two, pow_two, Matrix.one_apply]

-- Ten frame changes: g^10 = [[1024, 5120], [0, 1024]].
example : (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℤ) ^ 10 = !![1024, 5120; 0, 1024] := by
  decide

-- In characteristic p, [[1, 1], [0, 1]]^p = I for p = 2, 3, 5, 7.
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 2)) ^ 2 = 1 := by decide
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 3 = 1 := by decide
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 5)) ^ 5 = 1 := by decide
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 7)) ^ 7 = 1 := by decide

-- Over F_3, g has order 6, g^3 = [[2, 0], [0, 2]] = g_s and g^4 = [[1, 2], [0, 1]] = g_u.
example :
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 3 = !![2, 0; 0, 2] ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 4 = !![1, 2; 0, 1] ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 6 = 1 ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 2 ≠ 1 ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 3 ≠ 1 := by
  decide

-- Step 2: for rho(g) = [[2, 1, 1], [0, 2, 2], [0, 0, 4]], f(t) = 2 + (t - 2)^2 / 2 gives
-- f(rho(g)) = [[2, 0, 2], [0, 2, 2], [0, 0, 4]].
example :
    let R : Matrix (Fin 3) (Fin 3) ℚ := !![2, 1, 1; 0, 2, 2; 0, 0, 4]
    2 + (1 / 2 : ℚ) • ((R - 2) * (R - 2)) = !![2, 0, 2; 0, 2, 2; 0, 0, 4] := by
  intro R
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [R, Matrix.mul_apply, Fin.sum_univ_three, Matrix.ofNat_apply, Matrix.one_apply]

-- Step 3: Sym^2(g) = [[4, 2, 1], [0, 4, 4], [0, 0, 4]] is 4I times [[1, 1/2, 1/4], [0, 1, 1], [0, 0, 1]].
example :
    (!![4, 2, 1; 0, 4, 4; 0, 0, 4] : Matrix (Fin 3) (Fin 3) ℚ) =
      !![4, 0, 0; 0, 4, 0; 0, 0, 4] * !![1, 1/2, 1/4; 0, 1, 1; 0, 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

-- What breaks: a = [[1, 1], [0, 1]] and b = [[1, 0], [1, 1]] are unipotent, but ab has trace 3.
example :
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 1, 1] = !![2, 1; 1, 1] ∧
    (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 3 := by
  decide

-- U_3 over F_2 has 8 members, and the commutator of I + E12 and I + E23 is I + E13.
example :
    (Finset.univ.filter (fun M : Matrix (Fin 3) (Fin 3) (ZMod 2) =>
      M 0 0 = 1 ∧ M 1 1 = 1 ∧ M 2 2 = 1 ∧ M 1 0 = 0 ∧ M 2 0 = 0 ∧ M 2 1 = 0)).card = 8 := by
  decide

example :
    let a : Matrix (Fin 3) (Fin 3) (ZMod 2) := !![1, 1, 0; 0, 1, 0; 0, 0, 1]
    let b : Matrix (Fin 3) (Fin 3) (ZMod 2) := !![1, 0, 0; 0, 1, 1; 0, 0, 1]
    a * a = 1 ∧ b * b = 1 ∧ a * b * a * b = !![1, 0, 1; 0, 1, 0; 0, 0, 1] := by
  decide

-- GL_2(F_3) has 48 members.
example :
    (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0)).card = 48 := by
  decide

#print axioms jordan_decomposition_semisimple_mul_unipotent
#print axioms jordan_parts_respect_intertwining_map
#print axioms kolchin_unipotent_group_fixes_vector_and_is_unitriangular
