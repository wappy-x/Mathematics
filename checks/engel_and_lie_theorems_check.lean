-- Engel's and Lie's theorems: a Lie algebra of nilpotent matrices is strictly upper triangular in one basis, a solvable one over an algebraically closed field of characteristic 0 is upper triangular in one basis, and an algebra is nilpotent exactly when every ad x is.
import Mathlib.Algebra.Lie.Engel
import Mathlib.Algebra.Lie.LieTheorem
import Mathlib.Algebra.Lie.Solvable
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.ZMod.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Lie.Matrix
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable

-- Square matrices form a Lie algebra under the commutator `[X, Y] = X * Y - Y * X`.
attribute [local instance 100] LieRing.ofAssociativeRing

theorem engelLie_flag {K L : Type*} [Field K] [LieRing L] [LieAlgebra K L] {n : ℕ}
    [LieRingModule L (Fin n → K)] [LieModule K L (Fin n → K)] (p : Prop)
    (hstep : ∀ W : LieSubmodule K L (Fin n → K), W ≠ ⊤ →
      ∃ u ∉ W, ∀ x : L, ∃ a : K, (¬p → a = 0) ∧ ⁅x, u⁆ - a • u ∈ W) :
    ∃ v : Fin n → (Fin n → K), LinearIndependent K v ∧ ∀ (x : L) (j : Fin n),
      ∃ c : Fin n → K, (∀ i, c i ≠ 0 → i < j ∨ (p ∧ i = j)) ∧ ⁅x, v j⁆ = ∑ i, c i • v i := by
  suffices H : ∀ k ≤ n, ∃ v : Fin k → (Fin n → K), LinearIndependent K v ∧
      ∀ (x : L) (j : Fin k), ∃ c : Fin k → K, (∀ i, c i ≠ 0 → i < j ∨ (p ∧ i = j)) ∧
        ⁅x, v j⁆ = ∑ i, c i • v i from H n le_rfl
  intro k
  induction k with
  | zero => intro _; exact ⟨Fin.elim0, linearIndependent_empty_type, fun _ j => j.elim0⟩
  | succ k ih =>
    intro hk
    obtain ⟨v, hv, hc⟩ := ih (by omega)
    have hinv : ∀ (x : L), ∀ w ∈ Submodule.span K (Set.range v),
        ⁅x, w⁆ ∈ Submodule.span K (Set.range v) := by
      intro x w hw
      induction hw using Submodule.span_induction with
      | mem w hw =>
        obtain ⟨j, rfl⟩ := hw
        obtain ⟨c, -, hcj⟩ := hc x j
        rw [hcj]
        exact Submodule.sum_mem _ fun i _ =>
          Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
      | zero => simp
      | add a b _ _ ha hb => rw [lie_add]; exact Submodule.add_mem _ ha hb
      | smul a w _ hw => rw [lie_smul]; exact Submodule.smul_mem _ _ hw
    let W : LieSubmodule K L (Fin n → K) :=
      { Submodule.span K (Set.range v) with lie_mem := fun {x w} hw => hinv x w hw }
    have hWtop : W ≠ ⊤ := by
      intro hW
      have h1 : Submodule.span K (Set.range v) = ⊤ := by
        have := congrArg LieSubmodule.toSubmodule hW
        simpa [W] using this
      have h2 := finrank_span_eq_card hv
      rw [h1, finrank_top, Module.finrank_fin_fun, Fintype.card_fin] at h2
      omega
    obtain ⟨u, hu, hux⟩ := hstep W hWtop
    have huW : u ∉ Submodule.span K (Set.range v) := hu
    choose a ha hmem using hux
    refine ⟨Fin.snoc v u, hv.finSnoc huW, fun x j => ?_⟩
    induction j using Fin.lastCases with
    | last =>
      have hm : ⁅x, u⁆ - a x • u ∈ Submodule.span K (Set.range v) := hmem x
      obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp hm
      refine ⟨Fin.snoc b (a x), fun i hi => ?_, ?_⟩
      · induction i using Fin.lastCases with
        | last =>
          right
          refine ⟨?_, rfl⟩
          by_contra hp
          exact hi (by simp [ha x hp])
        | cast i => left; exact Fin.castSucc_lt_last i
      · rw [Fin.sum_univ_castSucc]
        simp only [Fin.snoc_last, Fin.snoc_castSucc]
        rw [hb, sub_add_cancel]
    | cast j =>
      obtain ⟨c, hc1, hc2⟩ := hc x j
      refine ⟨Fin.snoc c 0, fun i hi => ?_, ?_⟩
      · induction i using Fin.lastCases with
        | last => simp at hi
        | cast i =>
          simp only [Fin.snoc_castSucc] at hi
          rcases hc1 i hi with h | ⟨hp, rfl⟩
          · left; exact Fin.castSucc_lt_castSucc_iff.mpr h
          · right; exact ⟨hp, rfl⟩
      · rw [Fin.sum_univ_castSucc]
        simp only [Fin.snoc_last, Fin.snoc_castSucc, zero_smul, add_zero]
        exact hc2

#print axioms engelLie_flag

theorem engelLie_matrix {K : Type*} [Field K] {n : ℕ} (v : Fin n → (Fin n → K))
    (hv : LinearIndependent K v) (X : Matrix (Fin n) (Fin n) K) (R : Fin n → Fin n → Prop)
    (hX : ∀ j, ∃ c : Fin n → K, (∀ i, c i ≠ 0 → R i j) ∧ X.mulVec (v j) = ∑ i, c i • v i) :
    IsUnit (Matrix.of fun i j => v j i).det ∧
      ∀ i j, ¬ R i j → ((Matrix.of fun i j => v j i)⁻¹ * X * (Matrix.of fun i j => v j i)) i j = 0 := by
  set Q : Matrix (Fin n) (Fin n) K := Matrix.of fun i j => v j i with hQdef
  have hQ : IsUnit Q := Matrix.linearIndependent_col_iff_isUnit.mp (show LinearIndependent K Q.col from hv)
  have hQd : IsUnit Q.det := (Matrix.isUnit_iff_isUnit_det Q).mp hQ
  refine ⟨hQd, ?_⟩
  choose c hc1 hc2 using hX
  set C : Matrix (Fin n) (Fin n) K := Matrix.of fun i j => c j i
  have hXQ : X * Q = Q * C := by
    ext r j
    have := congrFun (hc2 j) r
    simp only [Matrix.mulVec, dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simp only [Matrix.mul_apply, Q, C, Matrix.of_apply, this]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have hC : Q⁻¹ * X * Q = C := by
    rw [Matrix.mul_assoc, hXQ, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hQd, Matrix.one_mul]
  intro i j hij
  rw [hC]
  by_contra h
  exact hij (hc1 j i h)

#print axioms engelLie_matrix

theorem engelLie_engel_step {K L V : Type*} [Field K] [LieRing L] [LieAlgebra K L]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V] [LieRingModule L V] [LieModule K L V]
    (h : ∀ x : L, IsNilpotent (LieModule.toEnd K L V x))
    (W : LieSubmodule K L V) (hW : W ≠ ⊤) : ∃ u ∉ W, ∀ x : L, ⁅x, u⁆ ∈ W := by
  have hV : LieModule.IsNilpotent L V := (LieModule.isNilpotent_iff_forall' (R := K)).mpr h
  have hQ : LieModule.IsNilpotent L (V ⧸ W) := by
    rw [LieModule.isNilpotent_quotient_iff K L V W]
    obtain ⟨k, hk⟩ := (LieModule.isNilpotent_iff K L V).mp hV
    exact ⟨k, hk ▸ bot_le⟩
  have : Nontrivial (V ⧸ W) := by
    obtain ⟨v, hv⟩ : ∃ v, v ∉ W := by
      by_contra hc
      push Not at hc
      exact hW (eq_top_iff.mpr fun v _ => hc v)
    exact ⟨⟨LieSubmodule.Quotient.mk' W v, 0, by rwa [Ne, LieSubmodule.Quotient.mk_eq_zero]⟩⟩
  have := LieModule.nontrivial_max_triv_of_isNilpotent K L (V ⧸ W)
  obtain ⟨⟨q, hq⟩, hq0⟩ := exists_ne (0 : LieModule.maxTrivSubmodule K L (V ⧸ W))
  obtain ⟨u, rfl⟩ := LieSubmodule.Quotient.surjective_mk' W q
  refine ⟨u, ?_, fun x => ?_⟩
  · intro hu
    apply hq0
    ext
    simpa [LieSubmodule.Quotient.mk_eq_zero] using hu
  · have := (LieModule.mem_maxTrivSubmodule K L _ _).mp hq x
    rw [← LieModuleHom.map_lie, LieSubmodule.Quotient.mk_eq_zero] at this
    exact this

#print axioms engelLie_engel_step

theorem engelLie_lie_step {K L V : Type*} [Field K] [IsAlgClosed K] [CharZero K]
    [LieRing L] [LieAlgebra K L] [LieAlgebra.IsSolvable L]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V] [LieRingModule L V] [LieModule K L V]
    (W : LieSubmodule K L V) (hW : W ≠ ⊤) : ∃ u ∉ W, ∀ x : L, ∃ a : K, ⁅x, u⁆ - a • u ∈ W := by
  have : Nontrivial (V ⧸ W) := by
    obtain ⟨v, hv⟩ : ∃ v, v ∉ W := by
      by_contra hc
      push Not at hc
      exact hW (eq_top_iff.mpr fun v _ => hc v)
    exact ⟨⟨LieSubmodule.Quotient.mk' W v, 0, by rwa [Ne, LieSubmodule.Quotient.mk_eq_zero]⟩⟩
  have : LieModule.IsTriangularizable K L (V ⧸ W) :=
    ⟨fun x => Module.End.iSup_maxGenEigenspace_eq_top _⟩
  obtain ⟨χ, hχ⟩ := LieModule.exists_nontrivial_weightSpace_of_isSolvable K L (V ⧸ W)
  obtain ⟨⟨q, hq⟩, hq0⟩ := exists_ne (0 : LieModule.weightSpace (V ⧸ W) χ)
  obtain ⟨u, rfl⟩ := LieSubmodule.Quotient.surjective_mk' W q
  refine ⟨u, ?_, fun x => ⟨χ x, ?_⟩⟩
  · intro hu
    apply hq0
    ext
    simpa [LieSubmodule.Quotient.mk_eq_zero] using hu
  · have := (LieModule.mem_weightSpace _ _).mp hq x
    rw [← LieModuleHom.map_lie, ← map_smul, ← sub_eq_zero, ← map_sub,
      LieSubmodule.Quotient.mk_eq_zero] at this
    exact this

#print axioms engelLie_lie_step

/-- **Engel's theorem, matrix form.** Over any field, if a family of `n` by `n` matrices is closed
under the commutator `XY - YX` (a Lie subalgebra `g` of all matrices) and every member is a
nilpotent matrix, then one change of basis `Q` makes every member strictly upper triangular at
once: `Q⁻¹ X Q` is zero on and below the diagonal for every `X` in `g`. -/
theorem engel_nilpotent_matrices_strictly_upper_triangular
    {K : Type*} [Field K] {n : ℕ} (g : LieSubalgebra K (Matrix (Fin n) (Fin n) K))
    (hg : ∀ X ∈ g, IsNilpotent X) :
    ∃ Q : Matrix (Fin n) (Fin n) K, IsUnit Q.det ∧
      ∀ X ∈ g, ∀ i j : Fin n, j ≤ i → (Q⁻¹ * X * Q) i j = 0 := by
  let f : g →ₗ⁅K⁆ Module.End K (Fin n → K) :=
    (lieEquivMatrix' (R := K) (n := Fin n)).symm.toLieHom.comp g.incl
  let := LieRingModule.compLieHom (Fin n → K) f
  have := LieModule.compLieHom (R := K) (Fin n → K) f
  have hbr : ∀ (x : g) (w : Fin n → K), ⁅x, w⁆ = (x : Matrix (Fin n) (Fin n) K).mulVec w :=
    fun x w => rfl
  have hnil : ∀ x : g, IsNilpotent (LieModule.toEnd K g (Fin n → K) x) := by
    intro x
    have h1 := (hg x x.2).map (Matrix.toLinAlgEquiv' (R := K) (n := Fin n))
    convert h1 using 1
    exact LinearMap.ext fun w => hbr x w
  obtain ⟨v, hv, hc⟩ := engelLie_flag (K := K) (L := g) (n := n) False (fun W hW => by
    obtain ⟨u, hu, hux⟩ := engelLie_engel_step hnil W hW
    exact ⟨u, hu, fun x => ⟨0, fun _ => rfl, by simpa using hux x⟩⟩)
  refine ⟨_, (engelLie_matrix v hv 0 (fun i j => i < j ∨ (False ∧ i = j))
    (fun j => ⟨0, by simp, by simp⟩)).1, fun X hX i j hji => ?_⟩
  refine (engelLie_matrix v hv X (fun i j => i < j ∨ (False ∧ i = j)) (fun j => ?_)).2 i j ?_
  · obtain ⟨c, hc1, hc2⟩ := hc ⟨X, hX⟩ j
    exact ⟨c, hc1, by rw [← hc2]; rfl⟩
  · rintro (h | ⟨h, -⟩)
    · exact absurd h (not_lt.mpr hji)
    · exact h

/-- **Lie's theorem, matrix form.** Over an algebraically closed field of characteristic 0 (such as
the complex numbers), if a family of `n` by `n` matrices closed under the commutator is solvable
(its derived series `g, [g, g], [[g, g], [g, g]], ...` reaches 0), then one change of basis `Q`
makes every member upper triangular at once: `Q⁻¹ X Q` is zero below the diagonal for every `X`
in `g`. -/
theorem lie_solvable_matrices_upper_triangular
    {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {n : ℕ}
    (g : LieSubalgebra k (Matrix (Fin n) (Fin n) k))
    (hg : ∃ s, LieAlgebra.derivedSeries k g s = ⊥) :
    ∃ Q : Matrix (Fin n) (Fin n) k, IsUnit Q.det ∧
      ∀ X ∈ g, ∀ i j : Fin n, j < i → (Q⁻¹ * X * Q) i j = 0 := by
  have : LieAlgebra.IsSolvable g := (LieAlgebra.isSolvable_iff k g).mpr hg
  let f : g →ₗ⁅k⁆ Module.End k (Fin n → k) :=
    (lieEquivMatrix' (R := k) (n := Fin n)).symm.toLieHom.comp g.incl
  let := LieRingModule.compLieHom (Fin n → k) f
  have := LieModule.compLieHom (R := k) (Fin n → k) f
  obtain ⟨v, hv, hc⟩ := engelLie_flag (K := k) (L := g) (n := n) True (fun W hW => by
    obtain ⟨u, hu, hux⟩ := engelLie_lie_step (K := k) (L := g) (V := Fin n → k) W hW
    exact ⟨u, hu, fun x => by
      obtain ⟨a, ha⟩ := hux x
      exact ⟨a, fun h => (h trivial).elim, ha⟩⟩)
  refine ⟨_, (engelLie_matrix v hv 0 (fun i j => i < j ∨ (True ∧ i = j))
    (fun j => ⟨0, by simp, by simp⟩)).1, fun X hX i j hji => ?_⟩
  refine (engelLie_matrix v hv X (fun i j => i < j ∨ (True ∧ i = j)) (fun j => ?_)).2 i j ?_
  · obtain ⟨c, hc1, hc2⟩ := hc ⟨X, hX⟩ j
    exact ⟨c, hc1, by rw [← hc2]; rfl⟩
  · rintro (h | ⟨-, h⟩)
    · exact absurd h (lt_asymm hji)
    · exact absurd h hji.ne'

/-- **Engel's test.** Over any field, a finite-dimensional Lie algebra `g` is nilpotent (its lower
central series `g, [g, g], [g, [g, g]], ...` reaches 0) exactly when bracketing by any one member,
`ad x : y ↦ [x, y]`, is a nilpotent map for every `x` in `g`. -/
theorem nilpotent_iff_every_ad_nilpotent
    {K : Type*} [Field K] {g : Type*} [LieRing g] [LieAlgebra K g] [FiniteDimensional K g] :
    (∀ x : g, IsNilpotent (LieAlgebra.ad K g x)) ↔
      ∃ s, LieModule.lowerCentralSeries K g g s = ⊥ :=
  (LieAlgebra.isNilpotent_iff_forall (R := K)).symm.trans (LieModule.isNilpotent_iff K g g)

-- The Heisenberg family X, Y, Z: the disguise P has determinant 1 and X P = P E₁₂, Y P = P E₂₃,
-- Z P = P E₁₃.
example : (!![1, 1, 0; 1, 2, 1; 0, 1, 2] : Matrix (Fin 3) (Fin 3) ℤ).det = 1 := by
  simp [Matrix.det_fin_three]
example :
    let P : Matrix (Fin 3) (Fin 3) ℤ := !![1, 1, 0; 1, 2, 1; 0, 1, 2]
    !![-2, 2, -1; -2, 2, -1; 0, 0, 0] * P = P * !![0, 1, 0; 0, 0, 0; 0, 0, 0] ∧
    !![1, -1, 1; 2, -2, 2; 1, -1, 1] * P = P * !![0, 0, 0; 0, 0, 1; 0, 0, 0] ∧
    !![1, -1, 1; 1, -1, 1; 0, 0, 0] * P = P * !![0, 0, 1; 0, 0, 0; 0, 0, 0] := by
  intro P
  simp only [P, Matrix.mul_fin_three]
  norm_num
-- [X, Y] = Z, [X, Z] = 0 and [Y, Z] = 0.
example :
    let X : Matrix (Fin 3) (Fin 3) ℤ := !![-2, 2, -1; -2, 2, -1; 0, 0, 0]
    let Y : Matrix (Fin 3) (Fin 3) ℤ := !![1, -1, 1; 2, -2, 2; 1, -1, 1]
    let Z : Matrix (Fin 3) (Fin 3) ℤ := !![1, -1, 1; 1, -1, 1; 0, 0, 0]
    X * Y - Y * X = Z ∧ X * Z - Z * X = 0 ∧ Y * Z - Z * Y = 0 := by
  intro X Y Z
  simp only [X, Y, Z, Matrix.mul_fin_three]
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> norm_num
-- The flag basis (1, 1, 0), (2, 1, -1), (2, 2, 1), as the columns of Q (determinant -1), makes
-- X, Y, Z strictly upper triangular: X Q = Q T for the triangles on the card.
example :
    let Q : Matrix (Fin 3) (Fin 3) ℤ := !![1, 2, 2; 1, 1, 2; 0, -1, 1]
    Q.det = -1 ∧
    !![-2, 2, -1; -2, 2, -1; 0, 0, 0] * Q = Q * !![0, -1, -1; 0, 0, 0; 0, 0, 0] ∧
    !![1, -1, 1; 2, -2, 2; 1, -1, 1] * Q = Q * !![0, 0, 3; 0, 0, -1; 0, 0, 0] ∧
    !![1, -1, 1; 1, -1, 1; 0, 0, 0] * Q = Q * !![0, 0, 1; 0, 0, 0; 0, 0, 0] := by
  intro Q
  simp only [Q, Matrix.mul_fin_three, Matrix.det_fin_three]
  norm_num
-- All 27 products of three of X, Y, Z are zero.
example :
    let L : List (Matrix (Fin 3) (Fin 3) ℤ) :=
      [!![-2, 2, -1; -2, 2, -1; 0, 0, 0], !![1, -1, 1; 2, -2, 2; 1, -1, 1],
        !![1, -1, 1; 1, -1, 1; 0, 0, 0]]
    ∀ A ∈ L, ∀ B ∈ L, ∀ C ∈ L, A * B * C = 0 := by
  intro L
  simp only [L, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, forall_const,
    and_true, Matrix.mul_fin_three]
  norm_num
  ext i j
  fin_cases i <;> fin_cases j <;> rfl
-- The algebra [x, y] = y as X = !![2, -2; 1, -1], Y = !![-2, 4; -1, 2]: [X, Y] = Y, and
-- (ad X)^5 Y = Y, so the chain never dies.
example :
    let X : Matrix (Fin 2) (Fin 2) ℤ := !![2, -2; 1, -1]
    let Y : Matrix (Fin 2) (Fin 2) ℤ := !![-2, 4; -1, 2]
    X * Y - Y * X = Y ∧ (fun W => X * W - W * X)^[5] Y = Y := by
  intro X Y
  have h : X * Y - Y * X = Y := by
    simp only [X, Y, Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> norm_num
  exact ⟨h, Function.iterate_fixed h 5⟩
-- Lie's common eigenvector (2, 1) and the basis (2, 1), (1, 1): X becomes !![1, 0; 0, 0] and Y
-- becomes !![0, 1; 0, 0], so the weight is 1 on x and 0 on y.
example :
    let P : Matrix (Fin 2) (Fin 2) ℤ := !![2, 1; 1, 1]
    !![2, -2; 1, -1] * P = P * !![1, 0; 0, 0] ∧ !![-2, 4; -1, 2] * P = P * !![0, 1; 0, 0] := by
  intro P
  simp only [P, Matrix.mul_fin_two]
  norm_num
-- What breaks, a basis of nilpotent matrices: e, f, m all square to 0, yet (e + f)^2 = I.
example :
    let e : Matrix (Fin 2) (Fin 2) ℤ := !![0, 1; 0, 0]
    let f : Matrix (Fin 2) (Fin 2) ℤ := !![0, 0; 1, 0]
    let m : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; -1, -1]
    e * e = 0 ∧ f * f = 0 ∧ m * m = 0 ∧ (e + f) * (e + f) = 1 := by
  intro e f m
  simp only [e, f, m]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- What breaks, characteristic 2: over F2, h = [e, f] is the identity, and no nonzero vector is
-- an eigenvector of both e and f.
example :
    let e : Matrix (Fin 2) (Fin 2) (ZMod 2) := !![0, 1; 0, 0]
    let f : Matrix (Fin 2) (Fin 2) (ZMod 2) := !![0, 0; 1, 0]
    e * f - f * e = 1 ∧
      ¬ ∃ v : Fin 2 → ZMod 2, v ≠ 0 ∧ (∃ a : ZMod 2, e.mulVec v = a • v) ∧
        ∃ b : ZMod 2, f.mulVec v = b • v := by
  decide
-- What breaks, the real numbers: J = !![0, -1; 1, 0] has J^2 = -I and no real eigenvector.
example :
    let J : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0]
    J * J = -1 ∧ ¬ ∃ (t : ℝ) (v : Fin 2 → ℝ), v ≠ 0 ∧ J.mulVec v = t • v := by
  intro J
  refine ⟨?_, ?_⟩
  · simp only [J]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · rintro ⟨t, v, hv, h⟩
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp [J, Matrix.mulVec, dotProduct, Fin.sum_univ_two] at h0 h1
    apply hv
    have hv1 : v 1 = 0 := by
      have h2 : v 1 * (1 + t ^ 2) = 0 := by rw [h1] at h0; linear_combination -h0
      rcases mul_eq_zero.mp h2 with h3 | h3
      · exact h3
      · nlinarith [sq_nonneg t]
    have hv0 : v 0 = 0 := by rw [hv1] at h1; linarith
    ext i; fin_cases i <;> simp [hv0, hv1]

#print axioms engel_nilpotent_matrices_strictly_upper_triangular
#print axioms lie_solvable_matrices_upper_triangular
#print axioms nilpotent_iff_every_ad_nilpotent
