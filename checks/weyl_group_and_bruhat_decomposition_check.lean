-- The Weyl group and the Bruhat decomposition: every invertible matrix over a field is b₁ w b₂ with b₁, b₂ invertible upper triangular for exactly one permutation matrix w, the diagonal torus has Weyl group S_n when the field has at least 3 elements, and over F_q the cell of w holds |B| q^ℓ(w) matrices.
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Algebra.Group.Pi.Units
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Data.Set.Card
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.NormNum

open Matrix

/-- The length ℓ(w) of a permutation: its number of inversions, the pairs i < j with
w(j) < w(i). -/
def inversions {n : ℕ} (w : Equiv.Perm (Fin n)) : ℕ :=
  ((Finset.univ : Finset (Fin n × Fin n)).filter (fun p => p.1 < p.2 ∧ w p.2 < w p.1)).card

/-- The diagonal torus T of GL_n(k): the invertible diagonal matrices diag(t₁, ..., tₙ),
each tᵢ a nonzero element of k. -/
def diagonalTorus (n : ℕ) (k : Type*) [Field k] : Subgroup (GL (Fin n) k) :=
  ((Units.map (Matrix.diagonalRingHom (Fin n) k : (Fin n → k) →* Matrix (Fin n) (Fin n) k)).comp
    (MulEquiv.piUnits.symm : (Fin n → kˣ) ≃* (Fin n → k)ˣ).toMonoidHom).range

/-! ### Helper lemmas -/
lemma permMatrix_apply' {n : ℕ} {k : Type*} [Field k] (w : Equiv.Perm (Fin n)) (i j : Fin n) :
    w.permMatrix k i j = if w i = j then 1 else 0 := by
  simp [PEquiv.toMatrix_apply, Equiv.toPEquiv_apply]
#print axioms permMatrix_apply'

lemma mul_permMatrix_apply' {n : ℕ} {k : Type*} [Field k] (M : Matrix (Fin n) (Fin n) k)
    (w : Equiv.Perm (Fin n)) (i j : Fin n) : (M * w.permMatrix k) i j = M i (w.symm j) := by
  rw [Equiv.Perm.permMatrix, PEquiv.mul_toMatrix_toPEquiv]; rfl
#print axioms mul_permMatrix_apply'

lemma permMatrix_mul_apply' {n : ℕ} {k : Type*} [Field k] (M : Matrix (Fin n) (Fin n) k)
    (w : Equiv.Perm (Fin n)) (i j : Fin n) : (w.permMatrix k * M) i j = M (w i) j := by
  rw [Equiv.Perm.permMatrix, PEquiv.toMatrix_toPEquiv_mul]; rfl
#print axioms permMatrix_mul_apply'

/-- The permutation matrix of `w` as an element of `GL_n(k)`. -/
def permGL {n : ℕ} (k : Type*) [Field k] (w : Equiv.Perm (Fin n)) : GL (Fin n) k :=
  ⟨w.permMatrix k, w⁻¹.permMatrix k, by rw [← permMatrix_mul]; simp,
    by rw [← permMatrix_mul]; simp⟩
lemma coe_permGL {n : ℕ} (k : Type*) [Field k] (w : Equiv.Perm (Fin n)) :
    ((permGL k w : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) = w.permMatrix k := rfl
#print axioms coe_permGL

lemma coe_permGL_inv {n : ℕ} (k : Type*) [Field k] (w : Equiv.Perm (Fin n)) :
    (((permGL k w)⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) = w⁻¹.permMatrix k := rfl
#print axioms coe_permGL_inv

lemma det_ne_zero_GL {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    (g : Matrix (Fin n) (Fin n) k).det ≠ 0 :=
  ((Matrix.isUnit_iff_isUnit_det _).mp g.isUnit).ne_zero
#print axioms det_ne_zero_GL

lemma upper_inv_GL {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k)
    (h : (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular) :
    ((g⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k).IsUpperTriangular := by
  have := g.invertible
  rw [Matrix.coe_units_inv]
  exact Matrix.blockTriangular_inv_of_blockTriangular h
#print axioms upper_inv_GL

/-- The Borel subgroup: invertible upper triangular matrices. -/
def borel (n : ℕ) (k : Type*) [Field k] : Subgroup (GL (Fin n) k) where
  carrier := {b | (b : Matrix (Fin n) (Fin n) k).IsUpperTriangular}
  mul_mem' ha hb := by simpa using Matrix.BlockTriangular.mul ha hb
  one_mem' := by simpa using (Matrix.blockTriangular_one : (1 : Matrix (Fin n) (Fin n) k).BlockTriangular id)
  inv_mem' {g} h := upper_inv_GL g h
lemma mem_borel {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    g ∈ borel n k ↔ (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular := Iff.rfl
#print axioms mem_borel

lemma diag_ne_zero_of_upper {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k)
    (h : (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular) (i : Fin n) :
    (g : Matrix (Fin n) (Fin n) k) i i ≠ 0 :=
  (Matrix.IsUpperTriangular.det_ne_zero_iff h).mp (det_ne_zero_GL g) i
#print axioms diag_ne_zero_of_upper

/-- The row operation matrix: add `x i` times row `r` to each row `i < r`. -/
def rowOp {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k) : Matrix (Fin n) (Fin n) k :=
  1 + Matrix.of fun i s => if s = r ∧ i < r then x i else 0
/-- The column operation matrix: add `y d` times column `c` to each column `d > c`. -/
def colOp {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k) : Matrix (Fin n) (Fin n) k :=
  1 + Matrix.of fun e d => if e = c ∧ c < d then y d else 0
lemma rowOp_mul_apply {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k)
    (M : Matrix (Fin n) (Fin n) k) (i c : Fin n) :
    (rowOp r x * M) i c = M i c + if i < r then x i * M r c else 0 := by
  rw [rowOp, Matrix.add_mul, Matrix.one_mul, Matrix.add_apply, Matrix.mul_apply]
  congr 1
  rw [Finset.sum_eq_single r]
  · by_cases h : i < r <;> simp [h]
  · intro s _ hs; simp [hs]
  · simp
#print axioms rowOp_mul_apply

lemma mul_colOp_apply {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k)
    (M : Matrix (Fin n) (Fin n) k) (i d : Fin n) :
    (M * colOp c y) i d = M i d + if c < d then M i c * y d else 0 := by
  rw [colOp, Matrix.mul_add, Matrix.mul_one, Matrix.add_apply, Matrix.mul_apply]
  congr 1
  rw [Finset.sum_eq_single c]
  · by_cases h : c < d <;> simp [h]
  · intro s _ hs; simp [hs]
  · simp
#print axioms mul_colOp_apply

lemma rowOp_upper {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k) :
    (rowOp r x).IsUpperTriangular := by
  intro i s hsi
  have hne : i ≠ s := (ne_of_lt hsi).symm
  simp only [rowOp, Matrix.add_apply, Matrix.one_apply_ne hne, Matrix.of_apply, zero_add]
  rw [ite_eq_right_iff.mpr]
  rintro ⟨rfl, h⟩
  exact absurd (lt_trans hsi h) (lt_irrefl _)
#print axioms rowOp_upper

lemma colOp_upper {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k) :
    (colOp c y).IsUpperTriangular := by
  intro e d hde
  have hne : e ≠ d := (ne_of_lt hde).symm
  simp only [colOp, Matrix.add_apply, Matrix.one_apply_ne hne, Matrix.of_apply, zero_add]
  rw [ite_eq_right_iff.mpr]
  rintro ⟨rfl, h⟩
  exact absurd (lt_trans hde h) (lt_irrefl _)
#print axioms colOp_upper

lemma rowOp_det {n : ℕ} {k : Type*} [Field k] (r : Fin n) (x : Fin n → k) :
    (rowOp r x).det ≠ 0 := by
  rw [Matrix.det_of_isUpperTriangular (rowOp_upper r x)]
  have : ∀ i, ¬ (i = r ∧ i < r) := by rintro i ⟨rfl, h⟩; exact lt_irrefl _ h
  simp [rowOp, this]
#print axioms rowOp_det

lemma colOp_det {n : ℕ} {k : Type*} [Field k] (c : Fin n) (y : Fin n → k) :
    (colOp c y).det ≠ 0 := by
  rw [Matrix.det_of_isUpperTriangular (colOp_upper c y)]
  have : ∀ i, ¬ (i = c ∧ c < i) := by rintro i ⟨rfl, h⟩; exact lt_irrefl _ h
  simp [colOp, this]
#print axioms colOp_det

/-- The first `j` columns of `M` are cleared: each has a single nonzero entry, alone in its row. -/
def Reduced {n : ℕ} {k : Type*} [Field k] (j : ℕ) (M : Matrix (Fin n) (Fin n) k) : Prop :=
  ∀ c : Fin n, (c : ℕ) < j → ∃ r, M r c ≠ 0 ∧ (∀ i, i ≠ r → M i c = 0) ∧ ∀ d, d ≠ c → M r d = 0
lemma reduced_step {n : ℕ} {k : Type*} [Field k] (j : ℕ) (hj : j < n)
    (M : Matrix (Fin n) (Fin n) k) (hM : M.det ≠ 0) (hR : Reduced j M) :
    ∃ r : Fin n, ∃ x y : Fin n → k, Reduced (j + 1) (rowOp r x * M * colOp ⟨j, hj⟩ y) := by
  set jj : Fin n := ⟨j, hj⟩ with hjj
  have hcol : ∃ i, M i jj ≠ 0 := by
    by_contra h
    push Not at h
    exact hM (Matrix.det_eq_zero_of_column_eq_zero jj h)
  classical
  have hSne : (Finset.univ.filter fun i => M i jj ≠ 0).Nonempty := by
    obtain ⟨i, hi⟩ := hcol; exact ⟨i, by simp [hi]⟩
  set r := (Finset.univ.filter fun i => M i jj ≠ 0).max' hSne with hr
  have hrj : M r jj ≠ 0 := by
    have := Finset.max'_mem _ hSne
    rw [← hr] at this; simpa using this
  have hbelow : ∀ i, r < i → M i jj = 0 := by
    intro i hi
    by_contra h
    have : i ≤ r := Finset.le_max' _ i (by simp [h])
    exact absurd hi (not_lt.mpr this)
  -- the pivot rows of earlier columns
  have hrc : ∀ c : Fin n, (c : ℕ) < j → M r c = 0 := by
    intro c hc
    obtain ⟨rc, h1, h2, h3⟩ := hR c hc
    by_cases h : r = rc
    · subst h
      exact absurd (h3 jj (fun e => by rw [← e] at hc; simp [hjj] at hc)) hrj
    · exact h2 r h
  set x : Fin n → k := fun i => -(M i jj / M r jj) with hx
  set M' := rowOp r x * M with hM'
  have hM'apply : ∀ i c, M' i c = M i c + if i < r then x i * M r c else 0 :=
    fun i c => rowOp_mul_apply r x M i c
  set y : Fin n → k := fun d => -(M' r d / M' r jj) with hy
  refine ⟨r, x, y, ?_⟩
  have hM''apply : ∀ i d, (M' * colOp jj y) i d = M' i d + if jj < d then M' i jj * y d else 0 :=
    fun i d => mul_colOp_apply jj y M' i d
  have hM'r : ∀ c, M' r c = M r c := by intro c; simp [hM'apply]
  have hM'jj : ∀ i, M' i jj = if i = r then M r jj else 0 := by
    intro i
    rw [hM'apply]
    rcases lt_trichotomy i r with h | h | h
    · simp [h, ne_of_lt h, hx]; field_simp; ring
    · subst h; simp
    · simp [not_lt.mpr h.le, ne_of_gt h, hbelow i h]
  intro c hc
  rcases Nat.lt_succ_iff_lt_or_eq.mp hc with hc | hc
  · obtain ⟨rc, h1, h2, h3⟩ := hR c hc
    have hcjj : c < jj := hc
    have hrcjj : M rc jj = 0 := h3 jj (ne_of_gt hcjj)
    have hM'rc : ∀ d, M' rc d = M rc d := by
      intro d; rw [hM'apply]; simp [hx, hrcjj]
    have hM'c : ∀ i, M' i c = M i c := by
      intro i; rw [hM'apply]; simp [hrc c hc]
    refine ⟨rc, ?_, ?_, ?_⟩
    · rw [hM''apply]; simp [not_lt.mpr hcjj.le, hM'c, h1]
    · intro i hi; rw [hM''apply]; simp [not_lt.mpr hcjj.le, hM'c, h2 i hi]
    · intro d hd
      rw [hM''apply, hM'rc, h3 d hd, hM'rc, hrcjj]
      simp
  · have hcjj : c = jj := Fin.ext hc
    subst hcjj
    refine ⟨r, ?_, ?_, ?_⟩
    · rw [hM''apply]; simp [hM'jj, hrj]
    · intro i hi; rw [hM''apply]; simp [hM'jj, hi]
    · intro d hd
      rw [hM''apply]
      rcases lt_or_gt_of_ne hd with h | h
      · simp [not_lt.mpr h.le, hM'r, hrc d h]
      · simp [h, hy, hM'jj]
        field_simp
        ring
#print axioms reduced_step

lemma reduced_exists {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    ∀ j, j ≤ n → ∃ b b' : GL (Fin n) k, b ∈ borel n k ∧ b' ∈ borel n k ∧
      Reduced j ((b * g * b' : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) := by
  intro j
  induction j with
  | zero =>
    intro _
    exact ⟨1, 1, one_mem _, one_mem _, fun c hc => absurd hc (Nat.not_lt_zero _)⟩
  | succ j ih =>
    intro hj
    obtain ⟨b, b', hb, hb', hR⟩ := ih (Nat.le_of_succ_le hj)
    obtain ⟨r, x, y, hR'⟩ := reduced_step j hj _ (det_ne_zero_GL _) hR
    refine ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero _ (rowOp_det r x) * b,
      b' * Matrix.GeneralLinearGroup.mkOfDetNeZero _ (colOp_det ⟨j, hj⟩ y),
      mul_mem (rowOp_upper r x) hb, mul_mem hb' (colOp_upper _ y), ?_⟩
    simpa [Matrix.mul_assoc] using hR'
#print axioms reduced_exists

lemma monomial_of_reduced {n : ℕ} {k : Type*} [Field k] (M : Matrix (Fin n) (Fin n) k)
    (hR : Reduced n M) : ∃ w : Equiv.Perm (Fin n), (∀ i, M i (w i) ≠ 0) ∧
      M = Matrix.diagonal (fun i => M i (w i)) * w.permMatrix k := by
  have h : ∀ c : Fin n, ∃ r, M r c ≠ 0 ∧ (∀ i, i ≠ r → M i c = 0) ∧ ∀ d, d ≠ c → M r d = 0 :=
    fun c => hR c c.2
  choose f hf1 hf2 hf3 using h
  have hinj : Function.Injective f := by
    intro c c' hcc'
    by_contra hne
    exact hf1 c' (hcc' ▸ hf3 c c' (Ne.symm hne))
  set σ := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hinj) with hσ
  refine ⟨σ.symm, ?_, ?_⟩
  · intro i
    have := hf1 (σ.symm i)
    have e : f (σ.symm i) = i := σ.apply_symm_apply i
    rwa [e] at this
  · ext i j
    rw [Matrix.diagonal_mul, permMatrix_apply']
    by_cases hij : σ.symm i = j
    · simp [hij]
    · simp only [hij, ↓reduceIte, mul_zero]
      have e : f (σ.symm i) = i := σ.apply_symm_apply i
      have := hf3 (σ.symm i) j (Ne.symm hij)
      rwa [e] at this
#print axioms monomial_of_reduced

lemma bruhat_exists {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    ∃ w : Equiv.Perm (Fin n), ∃ b₁ b₂ : GL (Fin n) k,
      (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (g : Matrix (Fin n) (Fin n) k) = (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂ := by
  obtain ⟨b, b', hb, hb', hR⟩ := reduced_exists g n le_rfl
  set M := ((b * g * b' : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) with hM
  obtain ⟨w, hw, hMw⟩ := monomial_of_reduced M hR
  have hD : (Matrix.diagonal (fun i => M i (w i))).det ≠ 0 := by
    rw [Matrix.det_diagonal]; exact Finset.prod_ne_zero_iff.mpr (fun i _ => hw i)
  set D := Matrix.GeneralLinearGroup.mkOfDetNeZero _ hD with hDdef
  have hDu : D ∈ borel n k := Matrix.blockTriangular_diagonal _
  refine ⟨w, b⁻¹ * D, b'⁻¹, mul_mem (inv_mem hb) hDu, inv_mem hb', ?_⟩
  have hg : g = b⁻¹ * (b * g * b') * b'⁻¹ := by group
  have hg' : (g : Matrix (Fin n) (Fin n) k) =
      ((b⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) * M *
        ((b'⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) := by
    conv_lhs => rw [hg]
    simp [hM]
  rw [hg', hMw]
  simp [D, Matrix.mul_assoc]
#print axioms bruhat_exists

lemma bruhat_le {n : ℕ} {k : Type*} [Field k] (w w' : Equiv.Perm (Fin n))
    (b₁ b₂ c₁ c₂ : GL (Fin n) k) (h1 : b₁ ∈ borel n k) (h2 : b₂ ∈ borel n k)
    (h3 : c₁ ∈ borel n k) (h4 : c₂ ∈ borel n k)
    (h : b₁ * permGL k w * b₂ = c₁ * permGL k w' * c₂) (i : Fin n) : w' i ≤ w i := by
  have e : (c₁⁻¹ * b₁) * permGL k w = permGL k w' * (c₂ * b₂⁻¹) := by
    calc (c₁⁻¹ * b₁) * permGL k w = c₁⁻¹ * (b₁ * permGL k w * b₂) * b₂⁻¹ := by group
      _ = c₁⁻¹ * (c₁ * permGL k w' * c₂) * b₂⁻¹ := by rw [h]
      _ = permGL k w' * (c₂ * b₂⁻¹) := by group
  have hx : c₁⁻¹ * b₁ ∈ borel n k := mul_mem (inv_mem h3) h1
  have hy : c₂ * b₂⁻¹ ∈ borel n k := mul_mem h4 (inv_mem h2)
  have e' := congrArg (fun z : GL (Fin n) k => (z : Matrix (Fin n) (Fin n) k) i (w i)) e
  simp only [Units.val_mul, coe_permGL, mul_permMatrix_apply', permMatrix_mul_apply',
    Equiv.symm_apply_apply] at e'
  by_contra hlt
  push Not at hlt
  have h0 : ((c₂ * b₂⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) (w' i) (w i) = 0 := hy hlt
  rw [Units.val_mul] at h0
  rw [h0] at e'
  exact diag_ne_zero_of_upper _ hx i (by simpa using e')
#print axioms bruhat_le

lemma mem_diagonalTorus_iff {n : ℕ} {k : Type*} [Field k] (g : GL (Fin n) k) :
    g ∈ diagonalTorus n k ↔ ∀ i j, i ≠ j → (g : Matrix (Fin n) (Fin n) k) i j = 0 := by
  constructor
  · rintro ⟨u, rfl⟩ i j hij
    simp [Matrix.diagonal_apply_ne _ hij]
  · intro h
    have hu : (g : Matrix (Fin n) (Fin n) k).IsUpperTriangular :=
      fun i j hji => h i j (ne_of_lt hji).symm
    refine ⟨fun i => Units.mk0 _ (diag_ne_zero_of_upper g hu i), ?_⟩
    apply Units.ext
    ext i j
    by_cases hij : i = j
    · subst hij; simp
    · simp [Matrix.diagonal_apply_ne _ hij, h i j hij]
#print axioms mem_diagonalTorus_iff

lemma permGL_conj_apply {n : ℕ} {k : Type*} [Field k] (σ : Equiv.Perm (Fin n))
    (t : GL (Fin n) k) (i j : Fin n) :
    ((permGL k σ * t * (permGL k σ)⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) i j =
      (t : Matrix (Fin n) (Fin n) k) (σ i) (σ j) := by
  simp only [Units.val_mul, coe_permGL, coe_permGL_inv, mul_permMatrix_apply',
    permMatrix_mul_apply']
  simp [Equiv.Perm.inv_def]
#print axioms permGL_conj_apply

lemma permGL_mem_normalizer {n : ℕ} {k : Type*} [Field k] (σ : Equiv.Perm (Fin n)) :
    permGL k σ ∈ Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k)) := by
  rw [Subgroup.mem_normalizer_iff]
  intro t
  simp only [mem_diagonalTorus_iff, permGL_conj_apply]
  constructor
  · intro h i j hij
    exact h _ _ (σ.injective.ne hij)
  · intro h i j hij
    have := h (σ.symm i) (σ.symm j) (σ.symm.injective.ne hij)
    simpa using this
#print axioms permGL_mem_normalizer

lemma permGL_one {n : ℕ} {k : Type*} [Field k] : permGL k (1 : Equiv.Perm (Fin n)) = 1 := by
  apply Units.ext; simp [coe_permGL]
#print axioms permGL_one

lemma permGL_mul {n : ℕ} {k : Type*} [Field k] (σ τ : Equiv.Perm (Fin n)) :
    permGL k (σ * τ) = permGL k τ * permGL k σ := by
  apply Units.ext; simp [coe_permGL]
#print axioms permGL_mul

/-- `σ ↦ P(σ⁻¹)` as a homomorphism into the normaliser of the torus. -/
def permToNormalizer (n : ℕ) (k : Type*) [Field k] :
    Equiv.Perm (Fin n) →* Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k)) where
  toFun σ := ⟨permGL k σ⁻¹, permGL_mem_normalizer _⟩
  map_one' := by ext1; simp [permGL_one]
  map_mul' σ τ := by ext1; simp [permGL_mul]
universe u in
lemma exists_ne_zero_one {k : Type u} [Field k] (hk : 3 ≤ Cardinal.mk k) :
    ∃ t : k, t ≠ 0 ∧ t ≠ 1 := by
  by_contra h
  push Not at h
  have hs : Function.Surjective (fun b : ULift.{u} Bool => if b.down then (1 : k) else 0) := by
    intro t
    by_cases ht : t = 0
    · exact ⟨⟨false⟩, by simp [ht]⟩
    · exact ⟨⟨true⟩, by simp [h t ht]⟩
  have := Cardinal.mk_le_of_surjective hs
  rw [Cardinal.mk_fintype (ULift.{u} Bool)] at this
  simp only [Fintype.card_ulift, Fintype.card_bool, Nat.cast_ofNat] at this
  have h32 : (3 : Cardinal) ≤ 2 := hk.trans this
  exact absurd h32 (by exact_mod_cast (by norm_num : ¬ (3 : ℕ) ≤ 2))
#print axioms exists_ne_zero_one

lemma monomial_of_mem_normalizer {n : ℕ} {k : Type*} [Field k] (t : k) (ht0 : t ≠ 0)
    (ht1 : t ≠ 1) (g : GL (Fin n) k)
    (hg : g ∈ Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))) :
    ∃ σ : Equiv.Perm (Fin n), ∀ r c, (g : Matrix (Fin n) (Fin n) k) r c ≠ 0 → c = σ r := by
  -- each row has at most one nonzero entry
  have huniq : ∀ r c₁ c₂, (g : Matrix (Fin n) (Fin n) k) r c₁ ≠ 0 →
      (g : Matrix (Fin n) (Fin n) k) r c₂ ≠ 0 → c₂ = c₁ := by
    intro r c₁ c₂ h1 h2
    by_contra hne
    set v : Fin n → k := Function.update 1 c₁ t with hv
    have hvdet : (Matrix.diagonal v).det ≠ 0 := by
      rw [Matrix.det_diagonal]
      refine Finset.prod_ne_zero_iff.mpr (fun i _ => ?_)
      by_cases hi : i = c₁
      · subst hi; simp [hv, ht0]
      · simp [hv, hi]
    set d := Matrix.GeneralLinearGroup.mkOfDetNeZero _ hvdet with hd
    have hdT : d ∈ diagonalTorus n k := by
      rw [mem_diagonalTorus_iff]
      intro i j hij
      simp [hd, Matrix.diagonal_apply_ne _ hij]
    have heT : g * d * g⁻¹ ∈ diagonalTorus n k := (Subgroup.mem_normalizer_iff.mp hg d).mp hdT
    set e := g * d * g⁻¹ with he
    have hed : e * g = g * d := by rw [he]; group
    have hmat : ∀ c, ((e : Matrix (Fin n) (Fin n) k) r r) * (g : Matrix (Fin n) (Fin n) k) r c =
        (g : Matrix (Fin n) (Fin n) k) r c * v c := by
      intro c
      have := congrArg (fun z : GL (Fin n) k => (z : Matrix (Fin n) (Fin n) k) r c) hed
      simp only [Units.val_mul] at this
      rw [Matrix.mul_apply, Finset.sum_eq_single r] at this
      · rw [this, hd]
        simp [Matrix.mul_diagonal]
      · intro s _ hs
        rw [(mem_diagonalTorus_iff e).mp heT r s (Ne.symm hs), zero_mul]
      · simp
    have e1 := hmat c₁
    have e2 := hmat c₂
    simp only [hv, Function.update_self] at e1
    rw [hv, Function.update_of_ne hne] at e2
    simp only [Pi.one_apply, mul_one] at e2
    have a1 : (e : Matrix (Fin n) (Fin n) k) r r = t := by
      rw [mul_comm] at e1; exact mul_left_cancel₀ h1 e1
    have a2 : (e : Matrix (Fin n) (Fin n) k) r r = 1 := by
      have : (e : Matrix (Fin n) (Fin n) k) r r * (g : Matrix (Fin n) (Fin n) k) r c₂ =
          1 * (g : Matrix (Fin n) (Fin n) k) r c₂ := by rw [e2, one_mul]
      exact mul_right_cancel₀ h2 this
    exact ht1 (a1.symm.trans a2)
  have hrow : ∀ r, ∃ c, (g : Matrix (Fin n) (Fin n) k) r c ≠ 0 := by
    intro r
    by_contra h
    push Not at h
    exact det_ne_zero_GL g (Matrix.det_eq_zero_of_row_eq_zero r h)
  choose f hf using hrow
  have hsurj : Function.Surjective f := by
    intro c
    have : ∃ r, (g : Matrix (Fin n) (Fin n) k) r c ≠ 0 := by
      by_contra h
      push Not at h
      exact det_ne_zero_GL g (Matrix.det_eq_zero_of_column_eq_zero c h)
    obtain ⟨r, hr⟩ := this
    exact ⟨r, huniq r c (f r) hr (hf r)⟩
  refine ⟨Equiv.ofBijective f (Finite.surjective_iff_bijective.mp hsurj), ?_⟩
  intro r c hrc
  exact huniq r (f r) c (hf r) hrc
#print axioms monomial_of_mem_normalizer

/-- The entries allowed at position `(i, j)` by a support pattern `Z`: a nonzero entry on the
diagonal, anything where `Z` holds, and zero elsewhere. -/
def patt {n : ℕ} (k : Type*) [Field k] [Fintype k] [DecidableEq k] (Z : Fin n → Fin n → Prop)
    [DecidableRel Z] (i j : Fin n) : Finset k :=
  if i = j then Finset.univ.filter (· ≠ 0) else if Z i j then Finset.univ else {0}
lemma ncard_pattern {n : ℕ} {k : Type*} [Field k] [Fintype k] [DecidableEq k]
    (Z : Fin n → Fin n → Prop) [DecidableRel Z] :
    {M : Matrix (Fin n) (Fin n) k | (∀ i j, i ≠ j → ¬ Z i j → M i j = 0) ∧ ∀ i, M i i ≠ 0}.ncard =
      ∏ i, ∏ j, (patt k Z i j).card := by
  have e : ({M : Matrix (Fin n) (Fin n) k |
      (∀ i j, i ≠ j → ¬ Z i j → M i j = 0) ∧ ∀ i, M i i ≠ 0} : Set (Fin n → Fin n → k)) =
      ((Fintype.piFinset fun i => Fintype.piFinset fun j => patt k Z i j :
        Finset (Fin n → Fin n → k)) : Set (Fin n → Fin n → k)) := by
    ext M
    simp only [Finset.mem_coe, Fintype.mem_piFinset, patt]
    constructor
    · rintro ⟨h1, h2⟩ i j
      split_ifs with hij hZ
      · subst hij; simp [h2]
      · simp
      · simp [h1 i j hij hZ]
    · intro h
      refine ⟨fun i j hij hZ => ?_, fun i => ?_⟩
      · have := h i j
        simpa [hij, hZ] using this
      · have := h i i
        simpa using this
  have e2 := congrArg Set.ncard e
  rw [Set.ncard_coe_finset, Fintype.card_piFinset] at e2
  simp only [Fintype.card_piFinset] at e2
  exact e2
#print axioms ncard_pattern

lemma ncard_GL_upper {n : ℕ} {k : Type*} [Field k] (Q : Matrix (Fin n) (Fin n) k → Prop) :
    {z : GL (Fin n) k | (z : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧ Q z}.ncard =
      {M : Matrix (Fin n) (Fin n) k | M.IsUpperTriangular ∧ Q M ∧ ∀ i, M i i ≠ 0}.ncard := by
  rw [← Set.ncard_image_of_injective _ (Units.val_injective (α := Matrix (Fin n) (Fin n) k))]
  congr 1
  ext M
  constructor
  · rintro ⟨z, ⟨hu, hQ⟩, rfl⟩
    exact ⟨hu, hQ, diag_ne_zero_of_upper z hu⟩
  · rintro ⟨hu, hQ, hd⟩
    have hdet : M.det ≠ 0 := (Matrix.IsUpperTriangular.det_ne_zero_iff hu).mpr hd
    exact ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero M hdet, ⟨hu, hQ⟩, rfl⟩
#print axioms ncard_GL_upper

lemma prod_patt_relation {n : ℕ} {k : Type*} [Field k] [Fintype k] [DecidableEq k]
    (w : Equiv.Perm (Fin n)) :
    ∏ i, ∏ j, (patt k (fun i j : Fin n => i < j) i j).card =
      (∏ i, ∏ j, (patt k (fun i j : Fin n => i < j ∧ w i < w j) i j).card) *
        Fintype.card k ^ inversions w := by
  have hterm : ∀ i j, (patt k (fun i j : Fin n => i < j) i j).card =
      (patt k (fun i j : Fin n => i < j ∧ w i < w j) i j).card *
        (if i < j ∧ w j < w i then Fintype.card k else 1) := by
    intro i j
    by_cases hij : i = j
    · subst hij; simp [patt]
    · by_cases h1 : i < j
      · by_cases h2 : w i < w j
        · simp [patt, hij, h1, h2, not_lt.mpr h2.le]
        · have h3 : w j < w i :=
            lt_of_le_of_ne (not_lt.mp h2) (w.injective.ne (Ne.symm hij))
          simp [patt, hij, h1, h2, h3]
      · simp [patt, hij, h1]
  simp_rw [hterm, Finset.prod_mul_distrib]
  congr 1
  rw [← Fintype.prod_prod_type' (fun i j : Fin n => if i < j ∧ w j < w i then Fintype.card k else 1),
    ← Finset.prod_filter, Finset.prod_const, inversions]
#print axioms prod_patt_relation

lemma card_cell_mul {n : ℕ} {k : Type*} [Field k] (w : Equiv.Perm (Fin n)) :
    (borel n k : Set (GL (Fin n) k)).ncard * (borel n k : Set (GL (Fin n) k)).ncard =
      {g : GL (Fin n) k | ∃ b₁ ∈ borel n k, ∃ b₂ ∈ borel n k, g = b₁ * permGL k w * b₂}.ncard *
      {z : GL (Fin n) k | z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k}.ncard := by
  set W := permGL k w with hW
  set C := {g : GL (Fin n) k | ∃ b₁ ∈ borel n k, ∃ b₂ ∈ borel n k, g = b₁ * W * b₂} with hC
  set S := {z : GL (Fin n) k | z ∈ borel n k ∧ W⁻¹ * z * W ∈ borel n k} with hS
  set B := (borel n k : Set (GL (Fin n) k)) with hB
  have hβ : ∀ g : C, ∃ p : GL (Fin n) k × GL (Fin n) k,
      p.1 ∈ borel n k ∧ p.2 ∈ borel n k ∧ (g : GL (Fin n) k) = p.1 * W * p.2 := by
    rintro ⟨g, b₁, h1, b₂, h2, rfl⟩
    exact ⟨(b₁, b₂), h1, h2, rfl⟩
  choose β hβ1 hβ2 hβ3 using hβ
  let f : C × S → B × B := fun x =>
    (⟨(β x.1).1 * (x.2 : GL (Fin n) k)⁻¹, mul_mem (hβ1 x.1) (inv_mem x.2.2.1)⟩,
     ⟨W⁻¹ * x.2 * W * (β x.1).2, mul_mem x.2.2.2 (hβ2 x.1)⟩)
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨g, z⟩ ⟨g', z'⟩ h
      simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at h
      obtain ⟨h1, h2⟩ := h
      have hg : (g : GL (Fin n) k) = (g' : GL (Fin n) k) := by
        rw [hβ3 g, hβ3 g']
        calc (β g).1 * W * (β g).2
            = ((β g).1 * (z : GL (Fin n) k)⁻¹) * W * (W⁻¹ * z * W * (β g).2) := by group
          _ = ((β g').1 * (z' : GL (Fin n) k)⁻¹) * W * (W⁻¹ * z' * W * (β g').2) := by
              rw [h1, h2]
          _ = (β g').1 * W * (β g').2 := by group
      have hg' : g = g' := Subtype.ext hg
      subst hg'
      have hz : (z : GL (Fin n) k) = z' := inv_injective (mul_left_cancel h1)
      exact Prod.ext rfl (Subtype.ext hz)
    · rintro ⟨⟨c₁, hc₁⟩, ⟨c₂, hc₂⟩⟩
      let g : C := ⟨c₁ * W * c₂, c₁, hc₁, c₂, hc₂, rfl⟩
      have h := hβ3 g
      have hgv : (g : GL (Fin n) k) = c₁ * W * c₂ := rfl
      rw [hgv] at h
      have hb : (β g).1 = c₁ * W * c₂ * ((β g).2)⁻¹ * W⁻¹ := by rw [h]; group
      have e : W⁻¹ * (c₁⁻¹ * (β g).1) * W = c₂ * ((β g).2)⁻¹ := by rw [hb]; group
      have hz : c₁⁻¹ * (β g).1 ∈ S := by
        refine ⟨mul_mem (inv_mem hc₁) (hβ1 g), ?_⟩
        rw [e]; exact mul_mem hc₂ (inv_mem (hβ2 g))
      refine ⟨(g, ⟨_, hz⟩), ?_⟩
      simp only [f, Prod.mk.injEq, Subtype.mk.injEq]
      constructor
      · group
      · rw [e]; group
  have := Nat.card_congr (Equiv.ofBijective f hf)
  rw [Nat.card_prod, Nat.card_prod, Nat.card_coe_set_eq, Nat.card_coe_set_eq,
    Nat.card_coe_set_eq] at this
  exact this.symm
#print axioms card_cell_mul

/-! ### The theorems -/

/-- The Bruhat decomposition. Over any field k, every invertible n × n matrix g can be written
as g = b₁ w b₂, with b₁ and b₂ invertible upper triangular matrices (members of the Borel
subgroup B) and w a permutation matrix, and the permutation w is unique. So GL_n(k) is the
disjoint union of the n! double cosets B w B, one for each permutation. -/
theorem bruhat_decomposition {k : Type*} [Field k] (n : ℕ) (g : GL (Fin n) k) :
    ∃! w : Equiv.Perm (Fin n), ∃ b₁ b₂ : GL (Fin n) k,
      (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
      (g : Matrix (Fin n) (Fin n) k) = (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂ := by
  obtain ⟨w, b₁, b₂, h1, h2, hg⟩ := bruhat_exists g
  refine ⟨w, ⟨b₁, b₂, h1, h2, hg⟩, ?_⟩
  rintro w' ⟨c₁, c₂, h3, h4, hg'⟩
  have e : b₁ * permGL k w * b₂ = c₁ * permGL k w' * c₂ := by
    apply Units.ext
    simp only [Units.val_mul, coe_permGL]
    rw [← hg, ← hg']
  have le1 := bruhat_le w w' b₁ b₂ c₁ c₂ h1 h2 h3 h4 e
  have le2 := bruhat_le w' w c₁ c₂ b₁ b₂ h3 h4 h1 h2 e.symm
  ext i
  exact congrArg Fin.val (le_antisymm (le1 i) (le2 i))

/-- The Weyl group of GL_n is the symmetric group. If the field k has at least 3 elements,
the normaliser N(T) of the diagonal torus T in GL_n(k), divided by T, is isomorphic to the
group S_n of permutations of n things. -/
theorem weyl_group_of_GL_is_symmetric_group {k : Type*} [Field k] (n : ℕ)
    (hk : 3 ≤ Cardinal.mk k) :
    Nonempty ((Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))) ⧸
        (diagonalTorus n k).subgroupOf
          (Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))) ≃*
      Equiv.Perm (Fin n)) := by
  obtain ⟨t, ht0, ht1⟩ := exists_ne_zero_one hk
  set N := Subgroup.normalizer (diagonalTorus n k : Set (GL (Fin n) k))
  let ψ : Equiv.Perm (Fin n) →* N ⧸ (diagonalTorus n k).subgroupOf N :=
    (QuotientGroup.mk' _).comp (permToNormalizer n k)
  have hinj : Function.Injective ψ := by
    rw [injective_iff_map_eq_one]
    intro σ hσ
    rw [MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff,
      Subgroup.mem_subgroupOf, mem_diagonalTorus_iff] at hσ
    have hfix : ∀ i, σ⁻¹ i = i := by
      intro i
      by_contra hne
      have := hσ i (σ⁻¹ i) (Ne.symm hne)
      simp [permToNormalizer, coe_permGL] at this
    exact inv_eq_one.mp (Equiv.ext hfix)
  have hsurj : Function.Surjective ψ := by
    intro q
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    obtain ⟨σ, hσ⟩ := monomial_of_mem_normalizer t ht0 ht1 (g : GL (Fin n) k) g.2
    refine ⟨σ⁻¹, ?_⟩
    rw [MonoidHom.comp_apply, QuotientGroup.mk'_apply, QuotientGroup.eq,
      Subgroup.mem_subgroupOf, mem_diagonalTorus_iff]
    intro i j hij
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, permToNormalizer, MonoidHom.coe_mk,
      OneHom.coe_mk, inv_inv]
    rw [Units.val_mul, coe_permGL_inv, permMatrix_mul_apply']
    by_contra hne
    have := hσ _ _ hne
    simp at this
    exact hij this.symm
  exact ⟨(MulEquiv.ofBijective ψ ⟨hinj, hsurj⟩).symm⟩

/-- Counting a cell over a finite field. Over a field with q elements, the double coset B w B
holds |B| · q^ℓ(w) matrices, where B is the group of invertible upper triangular matrices and
ℓ(w) is the number of inversions of w. -/
theorem card_bruhat_cell {k : Type*} [Field k] [Fintype k] (n : ℕ) (w : Equiv.Perm (Fin n)) :
    {g : GL (Fin n) k | ∃ b₁ b₂ : GL (Fin n) k,
        (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (g : Matrix (Fin n) (Fin n) k) =
          (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂}.ncard =
      {b : GL (Fin n) k | (b : Matrix (Fin n) (Fin n) k).IsUpperTriangular}.ncard *
        Fintype.card k ^ inversions w := by
  classical
  have hcell : {g : GL (Fin n) k | ∃ b₁ b₂ : GL (Fin n) k,
        (b₁ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (b₂ : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
        (g : Matrix (Fin n) (Fin n) k) =
          (b₁ : Matrix (Fin n) (Fin n) k) * w.permMatrix k * b₂} =
      {g : GL (Fin n) k | ∃ b₁ ∈ borel n k, ∃ b₂ ∈ borel n k, g = b₁ * permGL k w * b₂} := by
    ext g
    constructor
    · rintro ⟨b₁, b₂, h1, h2, h⟩
      exact ⟨b₁, h1, b₂, h2, Units.ext (by simpa [coe_permGL] using h)⟩
    · rintro ⟨b₁, h1, b₂, h2, rfl⟩
      exact ⟨b₁, b₂, h1, h2, by simp [coe_permGL]⟩
  have hB : {b : GL (Fin n) k | (b : Matrix (Fin n) (Fin n) k).IsUpperTriangular} =
      (borel n k : Set (GL (Fin n) k)) := rfl
  rw [hcell, hB]
  have hmul := card_cell_mul (k := k) w
  have hBc : (borel n k : Set (GL (Fin n) k)).ncard =
      ∏ i, ∏ j, (patt k (fun i j : Fin n => i < j) i j).card := by
    have e1 : (borel n k : Set (GL (Fin n) k)) =
        {z : GL (Fin n) k | (z : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧ True} := by
      ext z; simp [mem_borel]
    rw [e1]
    refine (ncard_GL_upper (Q := fun _ => True)).trans ?_
    rw [← ncard_pattern]
    congr 1
    ext M
    constructor
    · rintro ⟨hu, -, hd⟩
      exact ⟨fun i j hij hlt => hu (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hij)), hd⟩
    · rintro ⟨h, hd⟩
      exact ⟨fun i j hji => h i j (ne_of_gt hji) (not_lt.mpr hji.le), trivial, hd⟩
  have hSc : {z : GL (Fin n) k | z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k}.ncard =
      ∏ i, ∏ j, (patt k (fun i j : Fin n => i < j ∧ w i < w j) i j).card := by
    have e1 : {z : GL (Fin n) k | z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k} =
        {z : GL (Fin n) k | (z : Matrix (Fin n) (Fin n) k).IsUpperTriangular ∧
          (w⁻¹.permMatrix k * (z : Matrix (Fin n) (Fin n) k) * w.permMatrix k).IsUpperTriangular} := by
      ext z
      simp only [Set.mem_ofPred_eq, mem_borel, Units.val_mul, coe_permGL_inv, coe_permGL]
    rw [e1]
    refine (ncard_GL_upper
      (Q := fun M => (w⁻¹.permMatrix k * M * w.permMatrix k).IsUpperTriangular)).trans ?_
    rw [← ncard_pattern]
    congr 1
    ext M
    have hQ : ∀ a b, (w⁻¹.permMatrix k * M * w.permMatrix k) a b = M (w⁻¹ a) (w.symm b) := by
      intro a b; rw [mul_permMatrix_apply', permMatrix_mul_apply']
    constructor
    · rintro ⟨hu, hq, hd⟩
      refine ⟨fun i j hij hZ => ?_, hd⟩
      by_cases hji : j < i
      · exact hu hji
      · have hij' : i < j := lt_of_le_of_ne (not_lt.mp hji) hij
        have hw : w j < w i :=
          lt_of_le_of_ne (not_lt.mp (fun h => hZ ⟨hij', h⟩)) (w.injective.ne (Ne.symm hij))
        have := hq hw
        rw [hQ] at this
        simpa using this
    · rintro ⟨h, hd⟩
      refine ⟨fun i j hji => h i j (ne_of_gt hji) (fun hZ => absurd hZ.1 (not_lt.mpr hji.le)),
        fun a b hba => ?_, hd⟩
      rw [hQ]
      have hi : w (w⁻¹ a) = a := by simp
      have hj : w (w.symm b) = b := Equiv.apply_symm_apply w b
      refine h _ _ ?_ ?_
      · intro e
        rw [e, hj] at hi
        exact absurd hi (ne_of_lt hba)
      · rintro ⟨-, hlt⟩
        rw [hi, hj] at hlt
        exact absurd hlt (not_lt.mpr hba.le)
  have hpos : 0 < {z : GL (Fin n) k |
      z ∈ borel n k ∧ (permGL k w)⁻¹ * z * permGL k w ∈ borel n k}.ncard := by
    rw [hSc]
    apply Finset.prod_pos
    intro i _
    apply Finset.prod_pos
    intro j _
    apply Finset.card_pos.mpr
    unfold patt
    split_ifs
    exacts [⟨1, by simp⟩, ⟨0, by simp⟩, ⟨0, by simp⟩]
  have hrel := prod_patt_relation (k := k) w
  rw [← hBc, ← hSc] at hrel
  apply Nat.eq_of_mul_eq_mul_left hpos
  rw [mul_comm, ← hmul, congrArg (_ * ·) hrel]
  ring

/-! ### The card's worked numbers -/

-- |GL_2(F_3)| = (9 - 1)(9 - 3) = 48, and the cells hold 12 and 12 × 3 = 36, adding to 48.
example : (9 - 1) * (9 - 3) = 48 := by norm_num
example : 2 * 2 * 3 = 12 ∧ 12 * 3 ^ 1 = 36 ∧ 12 + 36 = 48 := by norm_num

-- The swap s = [[0, 1], [1, 0]] has length 1.
example : inversions (Equiv.swap (0 : Fin 2) 1) = 1 := by decide

-- The six permutations of 3 things have lengths 0, 1, 1, 2, 2, 3.
example : (Finset.univ.val.map (fun w : Equiv.Perm (Fin 3) => inversions w)) =
    ({0, 1, 1, 2, 2, 3} : Multiset ℕ) := by decide

-- Over F_2 the flags of F_2^3 number 1 + 2 + 2 + 4 + 4 + 8 = 21 = (1)(1 + 2)(1 + 2 + 4),
-- and 21 × 8 = 168 = |GL_3(F_2)| = 7 × 6 × 4.
example : ∑ w : Equiv.Perm (Fin 3), 2 ^ inversions w = 21 := by decide
example : 1 * (1 + 2) * (1 + 2 + 4) = 21 ∧ 21 * 8 = 168 ∧ (8 - 1) * (8 - 2) * (8 - 4) = 168 := by
  norm_num

-- For n = 4 and q = 3: the sum of 3^ℓ(w) over the 24 permutations is 2080 = 1 · 4 · 13 · 40.
example : ∑ w : Equiv.Perm (Fin 4), 3 ^ inversions w = 2080 := by decide
example : 1 * (1 + 3) * (1 + 3 + 9) * (1 + 3 + 9 + 27) = 2080 := by norm_num

-- Over F_3, 36 of the 48 invertible 2 × 2 matrices have a nonzero lower-left entry,
-- and 12 are upper triangular.
example : (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
    M.det ≠ 0 ∧ M 1 0 ≠ 0)).card = 36 := by decide
example : (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
    M.det ≠ 0 ∧ M 1 0 = 0)).card = 12 := by decide

#print axioms bruhat_decomposition
#print axioms weyl_group_of_GL_is_symmetric_group
#print axioms card_bruhat_cell
