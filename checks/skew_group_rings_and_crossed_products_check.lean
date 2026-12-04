-- Skew group rings and crossed products: for a finite Galois extension L/K with group G of order n, the skew group ring L * G is the ring End_K(L) of all K-linear maps of L, hence the matrix ring M_n(K), and when |G| is invertible in R every R * G-submodule with an R-complement has an R * G-complement (Maschke).
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.FieldTheory.Galois.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

open SkewMonoidAlgebra Quaternion

/-- For a finite Galois extension `L/K` with group `G = Gal(L/K)`, the skew group ring `L * G`
(sums `∑ a_g g` multiplied by the rule `g a = g(a) g`) is isomorphic as a ring to `End_K(L)`,
the ring of all `K`-linear maps of `L`, by the map sending `∑ a_g g` to `x ↦ ∑ a_g g(x)`. -/
theorem skewGroupRing_of_galois_equiv_end (K L : Type*) [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] :
    ∃ e : SkewMonoidAlgebra L (L ≃ₐ[K] L) ≃+* Module.End K L,
      ∀ (g : L ≃ₐ[K] L) (a x : L), e (single g a) x = a * g x := by
  classical
  let φ : SkewMonoidAlgebra L (L ≃ₐ[K] L) →+* Module.End K L :=
    liftNCRingHom (Algebra.lmul K L).toRingHom (AlgEquiv.toLinearMapHom K L) (by
      intro x y; ext z; simp [AlgEquiv.smul_def])
  have hφ : ∀ (g : L ≃ₐ[K] L) (a x : L), φ (single g a) x = a * g x := by
    intro g a x; simp [φ, liftNCRingHom]
  let v : (L ≃ₐ[K] L) → (L →ₗ[K] L) := fun g => (g : L →ₐ[K] L).toLinearMap
  have hv : LinearIndependent L v :=
    (linearIndependent_toLinearMap K L L).comp (fun g : L ≃ₐ[K] L => (g : L →ₐ[K] L))
      (fun g h hgh => AlgEquiv.coe_toAlgHom_injective hgh)
  have hlc : ∀ y, φ y = Finsupp.linearCombination L v y.coeff := by
    intro y
    induction y using SkewMonoidAlgebra.induction_on with
    | zero => simp
    | single g a => ext x; simp [hφ, v]
    | add f g hf hg => simp [hf, hg]
  let Φ : SkewMonoidAlgebra L (L ≃ₐ[K] L) →ₗ[L] Module.End K L :=
    { toFun := φ
      map_add' := φ.map_add
      map_smul' := fun c y => by
        simp only [hlc, coeff_smul, map_smul, RingHom.id_apply] }
  have inj : Function.Injective φ := by
    rw [injective_iff_map_eq_zero]
    intro y hy
    rw [hlc] at hy
    have := linearIndependent_iff.mp hv y.coeff hy
    simpa using this
  have hdim : Module.finrank L (SkewMonoidAlgebra L (L ≃ₐ[K] L)) =
      Module.finrank L (Module.End K L) := by
    rw [Module.finrank_eq_card_basis basisSingleOne, Module.finrank_linearMap_self,
      ← IsGalois.card_aut_eq_finrank, Nat.card_eq_fintype_card]
  have : Module.Finite L (SkewMonoidAlgebra L (L ≃ₐ[K] L)) := Module.Finite.of_basis basisSingleOne
  have surj : Function.Surjective φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim (f := Φ)).mp inj
  exact ⟨RingEquiv.ofBijective φ ⟨inj, surj⟩, hφ⟩

/-- The same skew group ring `L * G` is the full matrix ring `M_n(K)`, where `n = |G|`
is the order of the Galois group. -/
theorem skewGroupRing_of_galois_equiv_matrix (K L : Type*) [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] :
    Nonempty (SkewMonoidAlgebra L (L ≃ₐ[K] L) ≃+*
      Matrix (Fin (Nat.card (L ≃ₐ[K] L))) (Fin (Nat.card (L ≃ₐ[K] L))) K) := by
  obtain ⟨e, -⟩ := skewGroupRing_of_galois_equiv_end K L
  let b := Module.finBasisOfFinrankEq K L (IsGalois.card_aut_eq_finrank K L).symm
  exact ⟨e.trans (LinearMap.toMatrixAlgEquiv b).toRingEquiv⟩

/-- Maschke's theorem for skew group rings: let a finite group `G` act on a ring `R` with `|G|`
invertible in `R`, and let `M` be an `R * G`-module. If an `R * G`-submodule `N` of `M` has a
complement as an `R`-module, then it has a complement as an `R * G`-module. -/
theorem maschke_skewGroupRing {R G M : Type*} [Ring R] [Group G] [Finite G]
    [MulSemiringAction G R] (hG : IsUnit (Nat.card G : R))
    [AddCommGroup M] [Module (SkewMonoidAlgebra R G) M] [Module R M]
    [IsScalarTower R (SkewMonoidAlgebra R G) M]
    (N : Submodule (SkewMonoidAlgebra R G) M)
    (hN : ∃ P : Submodule R M, IsCompl (N.restrictScalars R) P) :
    ∃ P : Submodule (SkewMonoidAlgebra R G) M, IsCompl N P := by
  classical
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨P, hP⟩ := hN
  have hc : ∀ (r : R) (m : M), (single (1 : G) r : SkewMonoidAlgebra R G) • m = r • m := by
    intro r m
    rw [← smul_one_smul (SkewMonoidAlgebra R G) r m]
    congr 1
    rw [one_def, smul_single, smul_eq_mul, mul_one]
  let p : M →ₗ[R] M := (N.restrictScalars R).subtype ∘ₗ Submodule.projectionOnto _ P hP
  have hpN : ∀ m, p m ∈ N := fun m => (Submodule.projectionOnto _ P hP m).2
  have hpid : ∀ m ∈ N, p m = m := fun m hm => by
    simp [p, Submodule.projectionOnto_apply_of_mem_left hP
      (show m ∈ N.restrictScalars R from hm)]
  set v : R := ↑hG.unit⁻¹ with hv
  have hv1 : v * (Nat.card G : R) = 1 := hG.val_inv_mul
  have hvcomm : ∀ r : R, v * r = r * v := fun r =>
    (Commute.units_inv_left (u := hG.unit) (Nat.cast_commute _ r))
  have hgn : ∀ g : G, g • (Nat.card G : R) = Nat.card G := fun g => by
    have := map_natCast (MulSemiringAction.toRingHom G R g) (Nat.card G)
    rwa [MulSemiringAction.toRingHom_apply] at this
  have hgv : ∀ g : G, g • v = v := fun g => by
    calc g • v = (v * (Nat.card G : R)) * g • v := by rw [hv1, one_mul]
      _ = v * (g • ((Nat.card G : R) * v)) := by rw [smul_mul', hgn, mul_assoc]
      _ = v := by rw [hG.mul_val_inv, smul_one, mul_one]
  let T : G → M → M := fun g m => (single g (1 : R) : SkewMonoidAlgebra R G) • m
  have hT : ∀ (g : G) (r : R) (m : M), T g (r • m) = (g • r) • T g m := by
    intro g r m
    simp only [T]
    rw [← hc, ← hc, ← mul_smul, ← mul_smul, single_mul_single, single_mul_single]
    simp
  have hTT : ∀ (g h : G) (m : M), T g (T h m) = T (g * h) m := by
    intro g h m
    simp only [T]
    rw [← mul_smul, single_mul_single]
    simp
  have hT1 : ∀ m, T 1 m = m := fun m => by simp [T]
  let q0 : M → M := fun m => v • ∑ g : G, T g (p (T g⁻¹ m))
  have hq0r : ∀ (r : R) (m : M), q0 (r • m) = r • q0 m := by
    intro r m
    simp only [q0, hT, map_smul, Finset.smul_sum, smul_smul, mul_inv_cancel,
      one_smul, hvcomm]
  have hq0T : ∀ (h : G) (m : M), q0 (T h m) = T h (q0 m) := by
    intro h m
    simp only [q0, hTT]
    rw [← Equiv.sum_comp (Equiv.mulLeft h)]
    simp only [Equiv.coe_mulLeft, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
    simp only [← hTT h, hT, hgv]
    simp only [T, Finset.smul_sum]
  have hq0add : ∀ x y, q0 (x + y) = q0 x + q0 y := fun x y => by
    simp [q0, T, smul_add, map_add, Finset.sum_add_distrib]
  let q : M →ₗ[SkewMonoidAlgebra R G] M :=
    { toFun := q0
      map_add' := hq0add
      map_smul' := fun a m => by
        induction a using SkewMonoidAlgebra.induction_on with
        | zero => simp [q0, T]
        | single g r =>
          have hs : (single g r : SkewMonoidAlgebra R G) = single 1 r * single g 1 := by simp
          rw [hs, RingHom.id_apply, mul_smul, mul_smul, hc, hc, hq0r]
          exact congrArg _ (hq0T g m)
        | add a b ha hb =>
          simp only [RingHom.id_apply] at ha hb ⊢
          rw [add_smul, hq0add, ha, hb, add_smul] }
  have hqN : ∀ m, q m ∈ N := by
    intro m
    show v • _ ∈ N
    rw [← hc]
    exact N.smul_mem _ (N.sum_mem fun g _ => N.smul_mem _ (hpN _))
  have hqid : ∀ m ∈ N, q m = m := by
    intro m hm
    show v • _ = m
    have : ∀ g : G, T g (p (T g⁻¹ m)) = m := fun g => by
      rw [hpid _ (N.smul_mem _ hm), hTT, mul_inv_cancel, hT1]
    simp only [this, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card,
      ← Nat.cast_smul_eq_nsmul R, smul_smul, hv1, one_smul]
  let f : M →ₗ[SkewMonoidAlgebra R G] N := q.codRestrict N hqN
  exact ⟨LinearMap.ker f, LinearMap.isCompl_of_proj (f := f) fun x => Subtype.ext (hqid x x.2)⟩

/-! Worked numbers for `C * G = M_2(R)`, `G = {1, c}`: the images of `1, i, c, ic` are the
real matrices `[[1,0],[0,1]]`, `[[0,-1],[1,0]]`, `[[1,0],[0,-1]]`, `[[0,1],[1,0]]`. -/

-- image of i times image of c is the image of ic
example : !![(0 : ℤ), -1; 1, 0] * !![1, 0; 0, -1] = !![0, 1; 1, 0] := by decide

-- the skew rule c i = -i c, read in matrices
example : !![(1 : ℤ), 0; 0, -1] * !![0, -1; 1, 0] = -!![0, 1; 1, 0] := by decide

-- the four images, flattened to rows, have determinant -4
example : !![(1 : ℤ), 0, 0, 1; 0, -1, 1, 0; 1, 0, 0, -1; 0, 1, 1, 0].det = -4 := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

-- (1 + c)(1 - c) = 0: images [[2,0],[0,0]] and [[0,0],[0,2]]
example : !![(2 : ℤ), 0; 0, 0] * !![0, 0; 0, 2] = 0 := by decide

-- the twist c c = -1 is Hamilton's quaternions: (1 + i + j + k)(1 - i - j - k) = 4
example : (⟨1, 1, 1, 1⟩ : ℍ[ℤ]) * ⟨1, -1, -1, -1⟩ = ⟨4, 0, 0, 0⟩ := by
  ext <;> simp

-- rescaling c by 1 + i or 1 + 2i multiplies the carry by |λ|^2 = 2 or 5
example : Zsqrtd.norm (⟨1, 1⟩ : GaussianInt) = 2 ∧ Zsqrtd.norm (⟨1, 2⟩ : GaussianInt) = 5 := by
  decide

-- F_8 * G with G of order 3: 8^3 = 512 elements, and 2^(3*3) = 512 F_2-linear maps of F_8
example : (8 : ℕ) ^ 3 = 2 ^ (3 * 3) := by norm_num

-- Maschke fails over F_2 for G of order 2 acting trivially: span(1 + t) has 2 complement
-- lines, and none is fixed by t (which swaps the coordinates)
example :
    ((Finset.univ : Finset (ZMod 2 × ZMod 2)).filter
      (fun v => v.1 * 1 - v.2 * 1 ≠ 0)).card = 2 ∧
    ((Finset.univ : Finset (ZMod 2 × ZMod 2)).filter
      (fun v => v.1 * 1 - v.2 * 1 ≠ 0 ∧ (v.2, v.1) = v)).card = 0 := by
  decide

#print axioms skewGroupRing_of_galois_equiv_end
#print axioms skewGroupRing_of_galois_equiv_matrix
#print axioms maschke_skewGroupRing
