-- Global dimension: the left global dimension of a ring is reached by the cyclic modules R/I and by injective dimension (Auslander), is at most 0 exactly for semisimple rings, and goes up by exactly one when a polynomial variable is added.
import Mathlib.Algebra.Category.ModuleCat.ProjectiveDimension
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.CategoryTheory.Abelian.Injective.Dimension
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Category.ModuleCat.Ext.Baer
import Mathlib.RingTheory.SimpleModule.InjectiveProjective
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs

open CategoryTheory

universe u

/-- The left global dimension of a ring `R`: the supremum of the projective dimensions of all
left `R`-modules (with values in `WithBot ℕ∞`, so it can be infinite). Mathlib has projective
dimension but no global dimension, so it is defined here from Mathlib's `projectiveDimension`. -/
noncomputable def leftGlobalDimension (R : Type u) [Ring R] : WithBot ℕ∞ :=
  ⨆ M : ModuleCat.{u} R, projectiveDimension M

section GDHelpers

open Polynomial

noncomputable section

namespace GDPoly

variable {R : Type u} [Ring R]

/-- `N[x]`: polynomials with coefficients in an `R`-module `N`. -/
def Pol (N : Type u) [AddCommGroup N] : Type u := ℕ →₀ N

variable (N : Type u) [AddCommGroup N] [Module R N]

instance : AddCommGroup (Pol N) := inferInstanceAs (AddCommGroup (ℕ →₀ N))
instance : Module R (Pol N) := inferInstanceAs (Module R (ℕ →₀ N))

/-- the shift `m x^k ↦ m x^(k+1)` -/
noncomputable def shift : AddMonoid.End (Pol N) :=
  (Finsupp.mapDomain.addMonoidHom Nat.succ : (ℕ →₀ N) →+ (ℕ →₀ N))

lemma shift_apply (f : Pol N) : shift N f = (Finsupp.mapDomain Nat.succ f : ℕ →₀ N) := rfl

lemma shift_commute (r : R) : Commute (Module.toAddMonoidEnd R (Pol N) r) (shift N) :=
  AddMonoidHom.ext fun f => by
    show r • shift N f = shift N (r • f)
    simp only [shift_apply]
    exact (Finsupp.mapDomain_smul r f).symm

noncomputable def polHom : R[X] →+* AddMonoid.End (Pol N) :=
  eval₂RingHom' (Module.toAddMonoidEnd R (Pol N)) (shift N) (shift_commute N)

noncomputable instance : Module R[X] (Pol N) := Module.compHom (Pol N) (polHom N)

lemma smul_def (p : R[X]) (f : Pol N) : p • f = polHom N p f := rfl

lemma C_smul (r : R) (f : Pol N) : (C r : R[X]) • f = r • f := by
  rw [smul_def, polHom, eval₂RingHom'_apply, eval₂_C]
  rfl

lemma X_smul (f : Pol N) : (X : R[X]) • f = shift N f := by
  rw [smul_def, polHom, eval₂RingHom'_apply, eval₂_X]

instance : IsScalarTower R R[X] (Pol N) where
  smul_assoc r p f := by
    rw [smul_eq_C_mul, mul_smul, C_smul]


instance : FunLike (Pol N) ℕ N := inferInstanceAs (FunLike (ℕ →₀ N) ℕ N)

variable {N}

/-- the monomial `m x^k` -/
def ps (k : ℕ) (m : N) : Pol N := Finsupp.single k m

@[ext] lemma pol_ext {f g : Pol N} (h : ∀ k, f k = g k) : f = g := Finsupp.ext h

lemma ps_apply (k : ℕ) (m : N) (j : ℕ) : ps k m j = if k = j then m else 0 :=
  Finsupp.single_apply

lemma ps_apply_same (k : ℕ) (m : N) : ps k m k = m := Finsupp.single_eq_same

lemma ps_apply_ne {k j : ℕ} (h : k ≠ j) (m : N) : ps k m j = 0 := Finsupp.single_eq_of_ne' h

lemma ps_add (k : ℕ) (m m' : N) : ps k (m + m') = ps k m + ps k m' := Finsupp.single_add k m m'

lemma ps_zero (k : ℕ) : ps k (0 : N) = 0 := Finsupp.single_zero k

lemma pol_add_apply (f g : Pol N) (k : ℕ) : (f + g) k = f k + g k := Finsupp.add_apply f g k
lemma pol_sub_apply (f g : Pol N) (k : ℕ) : (f - g) k = f k - g k := Finsupp.sub_apply f g k
lemma pol_zero_apply (k : ℕ) : (0 : Pol N) k = 0 := Finsupp.zero_apply
lemma pol_rsmul_apply (r : R) (f : Pol N) (k : ℕ) : (r • f) k = r • f k := Finsupp.smul_apply r f k

lemma pol_induction {P : Pol N → Prop} (f : Pol N) (h0 : P 0)
    (hadd : ∀ f g, P f → P g → P (f + g)) (hs : ∀ k m, P (ps k m)) : P f :=
  Finsupp.induction_linear f h0 hadd hs

lemma rsmul_ps (r : R) (k : ℕ) (m : N) : r • ps k m = ps k (r • m) := Finsupp.smul_single r k m

lemma X_smul_apply_zero (f : Pol N) : ((X : R[X]) • f) 0 = 0 := by
  rw [X_smul, shift_apply]
  exact Finsupp.mapDomain_of_notMem_range _ _ (by simp)

lemma X_smul_apply_succ (f : Pol N) (k : ℕ) : ((X : R[X]) • f) (k + 1) = f k := by
  rw [X_smul, shift_apply]
  exact Finsupp.mapDomain_apply_of_injective Nat.succ_injective f k

lemma X_smul_ps (k : ℕ) (m : N) : (X : R[X]) • ps k m = ps (k + 1) m := by
  rw [X_smul, shift_apply]
  exact Finsupp.mapDomain_single

lemma X_pow_smul_ps (k j : ℕ) (m : N) : (X ^ j : R[X]) • ps k m = ps (k + j) m := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', mul_smul, ih, X_smul_ps]; rfl

end GDPoly

section general

variable {R : Type u} [Ring R]

/-- An additive map commuting with constants and `X` is `R[X]`-linear. -/
def mkS {A B : Type u} [AddCommGroup A] [Module R[X] A] [AddCommGroup B] [Module R[X] B]
    (g : A →+ B) (hC : ∀ (r : R) a, g ((C r : R[X]) • a) = (C r : R[X]) • g a)
    (hX : ∀ a, g ((X : R[X]) • a) = (X : R[X]) • g a) : A →ₗ[R[X]] B where
  toFun := g
  map_add' := g.map_add
  map_smul' p a := by
    simp only [RingHom.id_apply]
    induction p using Polynomial.induction_on generalizing a with
    | C r => exact hC r a
    | add p q hp hq => rw [add_smul, add_smul, map_add, hp, hq]
    | monomial n r ih =>
      rw [pow_succ, ← mul_assoc, mul_smul, ih, hX, ← mul_smul]

lemma mkS_apply {A B : Type u} [AddCommGroup A] [Module R[X] A] [AddCommGroup B] [Module R[X] B]
    (g : A →+ B) hC hX (a : A) : mkS (R := R) g hC hX a = g a := rfl

lemma C_smul_eq {A : Type u} [AddCommGroup A] [Module R A] [Module R[X] A]
    [IsScalarTower R R[X] A] (r : R) (a : A) : (C r : R[X]) • a = r • a := by
  rw [← smul_one_smul R[X] r a, smul_eq_C_mul, mul_one]

/-- multiplication by `X`, which is central -/
def xmul (A : Type u) [AddCommGroup A] [Module R[X] A] : A →ₗ[R[X]] A where
  toFun a := (X : R[X]) • a
  map_add' := smul_add _
  map_smul' p a := by
    simp only [RingHom.id_apply, smul_smul, (commute_X p).eq]

lemma xmul_apply (A : Type u) [AddCommGroup A] [Module R[X] A] (a : A) :
    xmul (R := R) A a = (X : R[X]) • a := rfl

/-- multiplication by `X` as an `R`-linear map -/
def xmulR (A : Type u) [AddCommGroup A] [Module R A] [Module R[X] A]
    [IsScalarTower R R[X] A] : A →ₗ[R] A where
  toFun a := (X : R[X]) • a
  map_add' := smul_add _
  map_smul' r a := by
    simp only [RingHom.id_apply]
    rw [← C_smul_eq (R := R) r, ← C_smul_eq (R := R) r, smul_smul, smul_smul,
      (commute_X (C r)).eq]

end general

namespace GDPoly

variable {R : Type u} [Ring R]

/-- `N[x] → N'[x]` induced by an `R`-linear map -/
def mapS {N N' : Type u} [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N']
    (g : N →ₗ[R] N') : Pol N →ₗ[R[X]] Pol N' :=
  mkS (Finsupp.mapRange.addMonoidHom g.toAddMonoidHom : (ℕ →₀ N) →+ (ℕ →₀ N'))
    (fun r f => by
      rw [C_smul, C_smul]
      exact Finsupp.mapRange_smul' (hf := g.toAddMonoidHom.map_zero) r r f
        (fun m => g.map_smul r m))
    (fun f => by
      rw [X_smul, X_smul, shift_apply, shift_apply]
      exact (Finsupp.mapDomain_mapRange _ _ _ g.map_zero (fun _ _ => g.map_add _ _)).symm)

lemma mapS_apply {N N' : Type u} [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N']
    (g : N →ₗ[R] N') (f : Pol N) (k : ℕ) : mapS g f k = g (f k) :=
  Finsupp.mapRange_apply (hf := g.map_zero)

lemma mapS_ps {N N' : Type u} [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N']
    (g : N →ₗ[R] N') (k : ℕ) (m : N) : mapS g (ps k m) = ps k (g m) :=
  Finsupp.mapRange_single (hf := g.map_zero)

end GDPoly


namespace GDPoly

variable {R : Type u} [Ring R]

section eps

variable (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M] [IsScalarTower R R[X] M]

/-- `Σ m_k x^k ↦ Σ x^k m_k` -/
def epsAdd : Pol M →+ M :=
  (Finsupp.liftAddHom (fun k => AddMonoidHom.mk' (fun m : M => ((X : R[X]) ^ k) • m) (smul_add _)) :
    (ℕ →₀ M) →+ M)

omit [Module R M] [IsScalarTower R R[X] M] in
lemma epsAdd_ps (k : ℕ) (m : M) : epsAdd (R := R) M (ps k m) = ((X : R[X]) ^ k) • m :=
  Finsupp.liftAddHom_apply_single _ _ _

def eps : Pol M →ₗ[R[X]] M :=
  mkS (epsAdd M)
    (fun r f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
      rw [C_smul, rsmul_ps, epsAdd_ps (R := R), epsAdd_ps (R := R), ← C_smul_eq (R := R) r m, smul_smul, smul_smul,
        (commute_X_pow (C r) k).eq])
    (fun f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
      rw [X_smul_ps, epsAdd_ps (R := R), epsAdd_ps (R := R), pow_succ', mul_smul])

lemma eps_ps (k : ℕ) (m : M) : eps (R := R) M (ps k m) = ((X : R[X]) ^ k) • m := by
  rw [eps, mkS_apply]; exact epsAdd_ps (R := R) M k m

/-- `X ⊗ 1 - 1 ⊗ X` -/
def delta : Pol M →ₗ[R[X]] Pol M := xmul (R := R) (Pol M) - mapS (xmulR (R := R) M)

lemma delta_ps (k : ℕ) (m : M) :
    delta (R := R) M (ps k m) = ps (k + 1) m - ps k ((X : R[X]) • m) := by
  simp only [delta, LinearMap.sub_apply, xmul_apply, X_smul_ps, mapS_ps]
  rfl

lemma delta_apply_succ (f : Pol M) (k : ℕ) :
    delta (R := R) M f (k + 1) = f k - (X : R[X]) • f (k + 1) := by
  simp only [delta, LinearMap.sub_apply, xmul_apply, pol_sub_apply, X_smul_apply_succ, mapS_apply]
  rfl

lemma eps_surjective : Function.Surjective (eps (R := R) M) :=
  fun m => ⟨ps 0 m, by rw [eps_ps, pow_zero, one_smul]⟩

lemma eps_delta (f : Pol M) : eps (R := R) M (delta (R := R) M f) = 0 := by
  induction f using pol_induction with
  | h0 => rw [map_zero, map_zero]
  | hadd f g hf hg => rw [map_add, map_add, hf, hg, add_zero]
  | hs k m =>
  rw [delta_ps, map_sub, eps_ps, eps_ps, pow_succ, mul_smul, sub_self]

lemma sub_mem_range (f : Pol M) :
    f - ps 0 (eps (R := R) M f) ∈ LinearMap.range (delta (R := R) M) := by
  induction f using pol_induction with
  | h0 => rw [map_zero, ps_zero, sub_zero]; exact zero_mem _
  | hadd f g hf hg =>
    have : f + g - ps 0 (eps (R := R) M (f + g)) =
        (f - ps 0 (eps (R := R) M f)) + (g - ps 0 (eps (R := R) M g)) := by
      rw [map_add, ps_add]; abel
    rw [this]
    exact add_mem hf hg
  | hs k m =>
    induction k generalizing m with
    | zero => simp [eps_ps]
    | succ k ih =>
      have h := ih ((X : R[X]) • m)
      rw [eps_ps] at h ⊢
      have : ps (k + 1) m - ps 0 (((X : R[X]) ^ (k + 1)) • m) =
          delta (R := R) M (ps k m) + (ps k ((X : R[X]) • m) - ps 0 ((X : R[X]) ^ k • (X : R[X]) • m)) := by
        rw [delta_ps, pow_succ, mul_smul]; abel
      rw [this]
      exact add_mem (LinearMap.mem_range_self _ _) h

lemma delta_injective : Function.Injective (delta (R := R) M) := by
  rw [injective_iff_map_eq_zero]
  intro f hf
  by_contra hne
  have hsupp : (show ℕ →₀ M from f).support.Nonempty := by
    rw [Finsupp.support_nonempty_iff]; exact hne
  set d := (show ℕ →₀ M from f).support.max' hsupp with hd
  have hdmem : d ∈ (show ℕ →₀ M from f).support := Finset.max'_mem _ _
  have hd1 : f (d + 1) = 0 := by
    by_contra h1
    have : d + 1 ∈ (show ℕ →₀ M from f).support := Finsupp.mem_support_iff.2 h1
    have := Finset.le_max' _ _ this
    omega
  have := congrArg (fun g : Pol M => g (d + 1)) hf
  simp only [delta_apply_succ, hd1, smul_zero, sub_zero, pol_zero_apply] at this
  exact (Finsupp.mem_support_iff.1 hdmem) this

lemma exact_delta_eps : Function.Exact (delta (R := R) M) (eps (R := R) M) := by
  rw [LinearMap.exact_iff]
  apply le_antisymm
  · intro f hf
    rw [LinearMap.mem_ker] at hf
    have := sub_mem_range (R := R) M f
    rwa [hf, ps_zero, sub_zero] at this
  · rintro _ ⟨f, rfl⟩
    exact eps_delta (R := R) M f

end eps

lemma shortExact_of {T : Type u} [Ring T] {A B C : Type u} [AddCommGroup A] [Module T A]
    [AddCommGroup B] [Module T B] [AddCommGroup C] [Module T C] (f : A →ₗ[T] B) (g : B →ₗ[T] C)
    (hf : Function.Injective f) (hg : Function.Surjective g) (h : Function.Exact f g) :
    (ShortComplex.mk (ModuleCat.ofHom f) (ModuleCat.ofHom g)
      (by ext x; exact h.apply_apply_eq_zero x)).ShortExact where
  exact := (ShortComplex.ShortExact.moduleCat_exact_iff_function_exact _).2 h
  mono_f := (ModuleCat.mono_iff_injective _).2 hf
  epi_g := (ModuleCat.epi_iff_surjective _).2 hg


section proj

variable (N : Type u) [AddCommGroup N] [Module R N]

/-- the `R[X]`-linear map `(N →₀ R[X]) → N[x]`, `e_n ↦ n` -/
def pfin : (N →₀ R[X]) →ₗ[R[X]] Pol N := Finsupp.linearCombination R[X] (fun n => ps 0 n)

lemma C_smul_ps (r : R) (k : ℕ) (m : N) : (C r : R[X]) • ps k m = ps k (r • m) := by
  rw [C_smul, rsmul_ps]

lemma pfin_mapRange (v : N →₀ R) :
    pfin N (Finsupp.mapRange C (map_zero _) v) = ps 0 (Finsupp.linearCombination R id v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp [ps_zero]
  | add v w hv hw =>
    rw [Finsupp.mapRange_add (map_add _), map_add, hv, hw, map_add, ps_add]
  | single n r =>
    rw [Finsupp.mapRange_single, pfin, Finsupp.linearCombination_single,
      Finsupp.linearCombination_single, C_smul_ps]
    rfl

/-- additive part of `pinc` -/
def pincAdd (s : N →ₗ[R] (N →₀ R)) : Pol N →+ (N →₀ R[X]) :=
  (Finsupp.liftAddHom (fun k => AddMonoidHom.mk'
      (fun m : N => ((X : R[X]) ^ k) • Finsupp.mapRange C (map_zero _) (s m))
      (fun a b => by rw [map_add, Finsupp.mapRange_add (map_add _), smul_add])) :
      (ℕ →₀ N) →+ (N →₀ R[X]))

lemma pincAdd_ps (s : N →ₗ[R] (N →₀ R)) (k : ℕ) (m : N) :
    pincAdd N s (ps k m) = ((X : R[X]) ^ k) • Finsupp.mapRange C (map_zero _) (s m) :=
  Finsupp.liftAddHom_apply_single _ _ _

/-- the `R[X]`-linear map `N[x] → (N →₀ R[X])` built from a splitting `s` of `N` -/
def pinc (s : N →ₗ[R] (N →₀ R)) : Pol N →ₗ[R[X]] (N →₀ R[X]) :=
  mkS (pincAdd N s)
    (fun r f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
        rw [C_smul_ps, pincAdd_ps, pincAdd_ps, map_smul, smul_smul,
          ← (commute_X_pow (C r) k).eq, mul_smul]
        congr 1
        ext n
        simp [Finsupp.mapRange_apply])
    (fun f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
        rw [X_smul_ps, pincAdd_ps, pincAdd_ps, pow_succ', mul_smul])

lemma pinc_ps (s : N →ₗ[R] (N →₀ R)) (k : ℕ) (m : N) :
    pinc N s (ps k m) = ((X : R[X]) ^ k) • Finsupp.mapRange C (map_zero _) (s m) := by
  rw [pinc, mkS_apply, pincAdd_ps]

lemma pol_projective [Module.Projective R N] : Module.Projective R[X] (Pol N) := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 (inferInstance : Module.Projective R N)
  refine Module.Projective.of_split (pinc N s) (pfin N) ?_
  refine LinearMap.ext fun f => ?_
  induction f using pol_induction with
  | h0 => simp
  | hadd f g hf hg =>
    simp only [LinearMap.comp_apply, LinearMap.id_apply, map_add] at hf hg ⊢; rw [hf, hg]
  | hs k m =>
    rw [LinearMap.comp_apply, pinc_ps, map_smul, pfin_mapRange, X_pow_smul_ps, zero_add,
      LinearMap.id_apply]
    have := LinearMap.congr_fun hs m
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at this
    rw [this]

end proj

/-- A projective `R[X]`-module killed by `X` is zero. -/
lemma subsingleton_of_projective_X {P : Type u} [AddCommGroup P] [Module R[X] P]
    [Module.Projective R[X] P] (h : ∀ p : P, (X : R[X]) • p = 0) : Subsingleton P := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 (inferInstance : Module.Projective R[X] P)
  refine ⟨fun a b => ?_⟩
  have key : ∀ p : P, p = 0 := by
    intro p
    have h1 : s p = 0 := by
      have h2 : (X : R[X]) • s p = 0 := by rw [← map_smul, h p, map_zero]
      refine Finsupp.ext fun i => ?_
      have := congrArg (fun v => v i) h2
      simp only [Finsupp.smul_apply, smul_eq_mul, Finsupp.coe_zero, Pi.zero_apply] at this
      rw [Finsupp.coe_zero, Pi.zero_apply]
      exact isRegular_X.left (show (X : R[X]) * (s p) i = X * 0 by rw [this, mul_zero])
    have := LinearMap.congr_fun hs p
    simp only [LinearMap.comp_apply, LinearMap.id_apply, h1, map_zero] at this
    exact this.symm
  rw [key a, key b]


lemma upper_zero (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M]
    [IsScalarTower R R[X] M] [Module.Projective R M] :
    HasProjectiveDimensionLT (ModuleCat.of R[X] M) 2 := by
  have hS := shortExact_of (delta (R := R) M) (eps (R := R) M) (delta_injective M)
    (eps_surjective M) (exact_delta_eps M)
  have : Module.Projective R[X] (Pol M) := pol_projective M
  have hP : Projective (ModuleCat.of R[X] (Pol M)) := (IsProjective.iff_projective (Pol M)).1 this
  exact hS.hasProjectiveDimensionLT_X₃ 1 inferInstance inferInstance

lemma upper (n : ℕ) : ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M]
    [IsScalarTower R R[X] M], HasProjectiveDimensionLT (ModuleCat.of R M) (n + 1) →
      HasProjectiveDimensionLT (ModuleCat.of R[X] M) (n + 2) := by
  induction n with
  | zero =>
    intro M _ _ _ _ h
    have : Projective (ModuleCat.of R M) := inferInstance
    have : Module.Projective R M := (IsProjective.iff_projective M).2 this
    exact upper_zero M
  | succ n ih =>
    intro M _ _ _ _ h
    let π : (M →₀ R) →ₗ[R] M := Finsupp.linearCombination R id
    let Φ : Pol (M →₀ R) →ₗ[R[X]] M := eps (R := R) M ∘ₗ mapS π
    have hΦ : Function.Surjective Φ := fun m => ⟨ps 0 (Finsupp.single m 1), by
      simp [Φ, π, mapS_ps, eps_ps]⟩
    have hS := LinearMap.shortExact_shortComplexKer hΦ
    have hR := shortExact_of ((LinearMap.ker Φ).subtype.restrictScalars R) (Φ.restrictScalars R)
      (LinearMap.ker Φ).injective_subtype hΦ (LinearMap.exact_subtype_ker_map Φ)
    have : Module.Projective R (Pol (M →₀ R)) :=
      inferInstanceAs (Module.Projective R (ℕ →₀ (M →₀ R)))
    have : Module.Projective R[X] (Pol (M →₀ R)) := pol_projective (M →₀ R)
    have hK : HasProjectiveDimensionLT (ModuleCat.of R (LinearMap.ker Φ)) (n + 1) :=
      (hR.hasProjectiveDimensionLT_X₃_iff n ((IsProjective.iff_projective _).1 inferInstance)).1 h
    have := ih (LinearMap.ker Φ) hK
    exact (hS.hasProjectiveDimensionLT_X₃_iff (n + 1)
      ((IsProjective.iff_projective _).1 inferInstance)).2 this


section zer

/-- an `R`-module viewed as an `R[X]`-module with `X` acting by zero -/
def Zer (N : Type u) : Type u := N

variable (N : Type u) [AddCommGroup N] [Module R N]

instance : AddCommGroup (Zer N) := inferInstanceAs (AddCommGroup N)
instance : Module R (Zer N) := inferInstanceAs (Module R N)
instance : Module R[X] (Zer N) := Module.compHom (Zer N) (constantCoeff : R[X] →+* R)

variable {N}

lemma zer_smul (p : R[X]) (n : Zer N) : p • n = (p.coeff 0) • n := rfl

instance : IsScalarTower R R[X] (Zer N) where
  smul_assoc r p n := by rw [zer_smul, zer_smul, coeff_smul, smul_eq_mul, mul_smul]

lemma zer_X_smul (n : Zer N) : (X : R[X]) • n = 0 := by rw [zer_smul, coeff_X_zero, zero_smul]

/-- the `R[X]`-linear map induced by an `R`-linear map -/
def zerMap {N' : Type u} [AddCommGroup N'] [Module R N'] (g : N →ₗ[R] N') :
    Zer N →ₗ[R[X]] Zer N' where
  toFun n := (g n : N')
  map_add' := g.map_add
  map_smul' p n := g.map_smul (p.coeff 0) n

end zer

lemma lower_zero (N : Type u) [AddCommGroup N] [Module R N]
    (h : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) 1) :
    HasProjectiveDimensionLT (ModuleCat.of R N) 0 := by
  have : Projective (ModuleCat.of R[X] (Zer N)) := inferInstance
  have : Module.Projective R[X] (Zer N) := (IsProjective.iff_projective _).2 this
  have hs : Subsingleton (Zer N) := subsingleton_of_projective_X (zer_X_smul (R := R))
  apply Limits.IsZero.hasProjectiveDimensionLT_zero
  rw [ModuleCat.isZero_iff_subsingleton]
  exact hs

lemma lower_step (d : ℕ) (ih : ∀ (N : Type u) [AddCommGroup N] [Module R N],
      HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) (d + 2) →
        HasProjectiveDimensionLT (ModuleCat.of R N) (d + 1))
    (N : Type u) [AddCommGroup N] [Module R N]
    (h : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) (d + 3)) :
    HasProjectiveDimensionLT (ModuleCat.of R N) (d + 2) := by
  let π : (N →₀ R) →ₗ[R] N := Finsupp.linearCombination R id
  have hπ : Function.Surjective π := fun n => ⟨Finsupp.single n 1, by simp [π]⟩
  have hR := LinearMap.shortExact_shortComplexKer hπ
  have hS := shortExact_of (zerMap (R := R) (N := LinearMap.ker π) (LinearMap.ker π).subtype) (zerMap π)
    (LinearMap.ker π).injective_subtype hπ (LinearMap.exact_subtype_ker_map π)
  have : Module.Projective R (Zer (N →₀ R)) := inferInstanceAs (Module.Projective R (N →₀ R))
  have hF : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer (N →₀ R))) 2 := upper_zero _
  have hF' : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer (N →₀ R))) (d + 2) :=
    hasProjectiveDimensionLT_of_ge _ 2 _ (by omega)
  have hK := hS.hasProjectiveDimensionLT_X₁ (d + 2) hF' h
  have hK' := ih (LinearMap.ker π) hK
  exact (hR.hasProjectiveDimensionLT_X₃_iff d ((IsProjective.iff_projective _).1 inferInstance)).2 hK'


section tail

variable {N : Type u} [AddCommGroup N] [Module R N]

/-- `Σ m_k x^k ↦ Σ m_(k+1) x^k` -/
def tail (f : Pol N) : Pol N :=
  Finsupp.comapDomain Nat.succ (show ℕ →₀ N from f) Nat.succ_injective.injOn

lemma tail_apply (f : Pol N) (k : ℕ) : tail f k = f (k + 1) :=
  Finsupp.comapDomain_apply _ _ _ _

lemma eq_ps_add_X_smul_tail (f : Pol N) : f = ps 0 (f 0) + (X : R[X]) • tail f := by
  refine pol_ext fun k => ?_
  rw [pol_add_apply]
  cases k with
  | zero => rw [X_smul_apply_zero, ps_apply_same, add_zero]
  | succ k => rw [X_smul_apply_succ, ps_apply_ne (by omega), zero_add, tail_apply]

end tail

/-- additive part of `f ↦ π (f 0)` -/
def psiAdd {F N : Type u} [AddCommGroup F] [AddCommGroup N] (π : F →+ N) : Pol F →+ Zer N where
  toFun f := (π (f 0) : N)
  map_zero' := by simp only [pol_zero_apply, map_zero]; rfl
  map_add' f g := by simp only [pol_add_apply, map_add]; rfl

lemma lower_one (N : Type u) [AddCommGroup N] [Module R N]
    (h : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) 2) :
    HasProjectiveDimensionLT (ModuleCat.of R N) 1 := by
  let π : (N →₀ R) →ₗ[R] N := Finsupp.linearCombination R id
  have hπ : Function.Surjective π := fun n => ⟨Finsupp.single n 1, by simp [π]⟩
  let ψ : Pol (N →₀ R) →ₗ[R[X]] Zer N := mkS (psiAdd π.toAddMonoidHom)
    (fun r f => by
      show π ((C r • f) 0) = (C r : R[X]) • (show Zer N from π (f 0))
      rw [zer_smul, coeff_C_zero, C_smul, pol_rsmul_apply, map_smul]; rfl)
    (fun f => by
      show π (((X : R[X]) • f) 0) = (X : R[X]) • (show Zer N from π (f 0))
      rw [zer_X_smul, X_smul_apply_zero, map_zero]; rfl)
  have hψ_apply : ∀ f, (ψ f : N) = π (f 0) := fun f => rfl
  have hψ : Function.Surjective ψ := fun n => by
    obtain ⟨v, rfl⟩ := hπ n
    exact ⟨ps 0 v, by rw [hψ_apply, ps_apply_same]⟩
  set L := LinearMap.ker ψ with hL
  have hSL := LinearMap.shortExact_shortComplexKer hψ
  have : Module.Projective R[X] (Pol (N →₀ R)) := pol_projective (N →₀ R)
  have hP : Projective (ModuleCat.of R[X] (Pol (N →₀ R))) :=
    (IsProjective.iff_projective _).1 inferInstance
  have hL1 : HasProjectiveDimensionLT (ModuleCat.of R[X] L) 1 :=
    hSL.hasProjectiveDimensionLT_X₁ 1 inferInstance h
  have hLproj : Module.Projective R[X] L := (IsProjective.iff_projective _).2 inferInstance
  -- the surjection `K[x] × F[x] → L`, `(a, b) ↦ a + X b`
  set K := LinearMap.ker π with hK
  let Φ' : Pol K × Pol (N →₀ R) →ₗ[R[X]] Pol (N →₀ R) :=
    LinearMap.coprod (mapS K.subtype) (xmul (R := R) (Pol (N →₀ R)))
  have hΦ'_apply : ∀ x, Φ' x = mapS K.subtype x.1 + (X : R[X]) • x.2 := fun x => rfl
  have hrange : ∀ x, Φ' x ∈ L := fun x => by
    rw [hL, LinearMap.mem_ker, hΦ'_apply, map_add, map_smul, zer_X_smul, add_zero]
    show π ((mapS K.subtype x.1) 0) = 0
    rw [mapS_apply]
    exact (x.1 0).2
  let Φ : Pol K × Pol (N →₀ R) →ₗ[R[X]] L := Φ'.codRestrict L hrange
  have hΦ : Function.Surjective Φ := fun ℓ => by
    have h0 : (ℓ : Pol (N →₀ R)) 0 ∈ K := by
      have h' : ψ (ℓ : Pol (N →₀ R)) = 0 := LinearMap.mem_ker.1 ℓ.2
      exact LinearMap.mem_ker.2 ((hψ_apply _).symm.trans h')
    refine ⟨(ps 0 ⟨_, h0⟩, tail (ℓ : Pol (N →₀ R))), Subtype.ext ?_⟩
    rw [LinearMap.codRestrict_apply, hΦ'_apply, mapS_ps]
    exact (eq_ps_add_X_smul_tail (R := R) (ℓ : Pol (N →₀ R))).symm
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property Φ LinearMap.id hΦ
  have hσ' : ∀ ℓ, Φ (σ ℓ) = ℓ := fun ℓ => LinearMap.congr_fun hσ ℓ
  have memL : ∀ v : N →₀ R, (X : R[X]) • ps 0 v ∈ L := fun v => by
    rw [hL, LinearMap.mem_ker, map_smul, zer_X_smul]
  have xL : ∀ v w : N →₀ R, (⟨(X : R[X]) • ps 0 (v + w), memL _⟩ : L) =
      ⟨(X : R[X]) • ps 0 v, memL v⟩ + ⟨(X : R[X]) • ps 0 w, memL w⟩ :=
    fun v w => Subtype.ext (by simp only [ps_add, smul_add, Submodule.coe_add])
  have xLs : ∀ (r : R) (v : N →₀ R), (⟨(X : R[X]) • ps 0 (r • v), memL _⟩ : L) =
      (C r : R[X]) • ⟨(X : R[X]) • ps 0 v, memL v⟩ := fun r v => Subtype.ext (by
    show (X : R[X]) • ps 0 (r • v) = (C r : R[X]) • ((X : R[X]) • ps 0 v)
    rw [← C_smul_ps, smul_smul, smul_smul, (commute_X (C r)).eq])
  let τ : (N →₀ R) →ₗ[R] (N →₀ R) :=
    { toFun := fun v => (σ ⟨(X : R[X]) • ps 0 v, memL v⟩).2 0
      map_add' := fun v w => by
        simp only [xL, map_add, Prod.snd_add, pol_add_apply]
      map_smul' := fun r v => by
        simp only [xLs, map_smul, Prod.smul_snd, C_smul, pol_rsmul_apply, RingHom.id_apply] }
  have hτK : K ≤ LinearMap.ker τ := fun k hk => by
    rw [LinearMap.mem_ker]
    have hkL : ps 0 k ∈ L := by
      rw [hL, LinearMap.mem_ker]
      show π (ps 0 k 0) = 0
      rw [ps_apply_same]; exact hk
    have : (⟨(X : R[X]) • ps 0 k, memL k⟩ : L) = (X : R[X]) • ⟨ps 0 k, hkL⟩ := rfl
    show (σ ⟨(X : R[X]) • ps 0 k, memL k⟩).2 0 = 0
    rw [this, map_smul, Prod.smul_snd, X_smul_apply_zero]
  have hπτ : ∀ v, π (τ v) = π v := fun v => by
    have e := congrArg (fun ℓ : L => (ℓ : Pol (N →₀ R)) 1) (hσ' ⟨(X : R[X]) • ps 0 v, memL v⟩)
    simp only [Φ, LinearMap.codRestrict_apply, hΦ'_apply, pol_add_apply, mapS_apply,
      X_smul_apply_succ, ps_apply_same] at e
    have e' : (σ ⟨(X : R[X]) • ps 0 v, memL v⟩).2 0 =
        v - ((σ ⟨(X : R[X]) • ps 0 v, memL v⟩).1 1 : N →₀ R) := by
      rw [eq_sub_iff_add_eq, add_comm]; exact e
    show π ((σ ⟨(X : R[X]) • ps 0 v, memL v⟩).2 0) = π v
    rw [e', map_sub, ((σ ⟨(X : R[X]) • ps 0 v, memL v⟩).1 1).2, sub_zero]
  let e := π.quotKerEquivOfSurjective hπ
  let sec : N →ₗ[R] (N →₀ R) := (K.liftQ τ hτK) ∘ₗ e.symm.toLinearMap
  have hsec : π ∘ₗ sec = LinearMap.id := by
    refine LinearMap.ext fun n => ?_
    obtain ⟨v, rfl⟩ := hπ n
    have : e.symm (π v) = Submodule.Quotient.mk v := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    simp only [sec, LinearMap.comp_apply, LinearEquiv.coe_coe, this, Submodule.liftQ_apply,
      LinearMap.id_apply]
    exact hπτ v
  have : Module.Projective R N := Module.Projective.of_split sec π hsec
  have : Projective (ModuleCat.of R N) := (IsProjective.iff_projective N).1 this
  infer_instance


lemma lower (d : ℕ) : ∀ (N : Type u) [AddCommGroup N] [Module R N],
    HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) (d + 1) →
      HasProjectiveDimensionLT (ModuleCat.of R N) d := by
  induction d with
  | zero => intro N _ _ h; exact lower_zero N h
  | succ d ih =>
    cases d with
    | zero => intro N _ _ h; exact lower_one N h
    | succ d => intro N _ _ h; exact lower_step d ih N h

#print axioms shift_apply
#print axioms shift_commute
#print axioms smul_def
#print axioms C_smul
#print axioms X_smul
#print axioms ps_apply
#print axioms ps_apply_same
#print axioms ps_apply_ne
#print axioms ps_add
#print axioms ps_zero
#print axioms pol_add_apply
#print axioms pol_sub_apply
#print axioms pol_zero_apply
#print axioms pol_rsmul_apply
#print axioms pol_ext
#print axioms pol_induction
#print axioms rsmul_ps
#print axioms X_smul_apply_zero
#print axioms X_smul_apply_succ
#print axioms X_smul_ps
#print axioms X_pow_smul_ps
#print axioms mkS_apply
#print axioms C_smul_eq
#print axioms xmul_apply
#print axioms mapS_apply
#print axioms mapS_ps
#print axioms epsAdd_ps
#print axioms eps_ps
#print axioms delta_ps
#print axioms delta_apply_succ
#print axioms eps_surjective
#print axioms eps_delta
#print axioms sub_mem_range
#print axioms delta_injective
#print axioms exact_delta_eps
#print axioms shortExact_of
#print axioms C_smul_ps
#print axioms pfin_mapRange
#print axioms pincAdd_ps
#print axioms pinc_ps
#print axioms pol_projective
#print axioms subsingleton_of_projective_X
#print axioms upper_zero
#print axioms upper
#print axioms zer_smul
#print axioms zer_X_smul
#print axioms lower_zero
#print axioms lower_step
#print axioms tail_apply
#print axioms eq_ps_add_X_smul_tail
#print axioms lower_one
#print axioms lower

end GDPoly

end

end GDHelpers

lemma gd_iSup_le_iSup_of_lt {ι κ : Sort*} (a : ι → WithBot ℕ∞) (b : κ → WithBot ℕ∞)
    (h : ∀ n : ℕ, (∀ j, b j < n) → ∀ i, a i < n) : (⨆ i, a i) ≤ ⨆ j, b j := by
  generalize hB : (⨆ j, b j) = B
  induction B with
  | bot =>
    have hb : ∀ j, b j < (0 : ℕ) := fun j => by
      have : b j ≤ ⊥ := hB ▸ le_iSup b j
      rw [le_bot_iff] at this; rw [this]; exact WithBot.bot_lt_coe _
    refine iSup_le fun i => ?_
    have := h 0 hb i
    simpa [← WithBot.lt_coe_bot] using this
  | coe B =>
    induction B with
    | top => exact le_top
    | coe k =>
      have hb : ∀ j, b j < ((k + 1 : ℕ) : WithBot ℕ∞) := fun j => by
        have : b j ≤ ((k : ℕ∞) : WithBot ℕ∞) := hB ▸ le_iSup b j
        refine lt_of_le_of_lt this ?_
        exact_mod_cast (by exact_mod_cast Nat.lt_succ_self k : ((k : ℕ∞)) < ((k+1 : ℕ) : ℕ∞))
      refine iSup_le fun i => ?_
      have := h (k + 1) hb i
      exact (ENat.WithBot.lt_add_one_iff).1 (by simpa using this)

#print axioms gd_iSup_le_iSup_of_lt

lemma gd_iSup_le_iSup_add_one {ι κ : Sort*} (a : ι → WithBot ℕ∞) (b : κ → WithBot ℕ∞)
    (h0 : (∀ j, b j < (0 : ℕ)) → ∀ i, a i < (0 : ℕ))
    (h : ∀ n : ℕ, (∀ j, b j < n) → ∀ i, a i < (n + 1 : ℕ)) : (⨆ i, a i) ≤ (⨆ j, b j) + 1 := by
  generalize hB : (⨆ j, b j) = B
  induction B with
  | bot =>
    have hb : ∀ j, b j < (0 : ℕ) := fun j => by
      have : b j ≤ ⊥ := hB ▸ le_iSup b j
      rw [le_bot_iff] at this; rw [this]; exact WithBot.bot_lt_coe _
    refine (iSup_le fun i => ?_).trans bot_le
    have := h0 hb i
    simpa [← WithBot.lt_coe_bot] using this
  | coe B =>
    induction B with
    | top => simp
    | coe k =>
      have hb : ∀ j, b j < ((k + 1 : ℕ) : WithBot ℕ∞) := fun j => by
        have : b j ≤ ((k : ℕ∞) : WithBot ℕ∞) := hB ▸ le_iSup b j
        refine lt_of_le_of_lt this ?_
        exact_mod_cast (by exact_mod_cast Nat.lt_succ_self k : ((k : ℕ∞)) < ((k+1 : ℕ) : ℕ∞))
      refine iSup_le fun i => ?_
      have h' := h (k + 1) hb i
      rw [Nat.cast_succ] at h'
      have := ENat.WithBot.lt_add_one_iff.1 h'
      simpa using this

lemma gd_iSup_add_one_le_iSup {ι κ : Sort*} (a : ι → WithBot ℕ∞) (b : κ → WithBot ℕ∞)
    (h : ∀ n : ℕ, (∀ i, a i < (n + 1 : ℕ)) → ∀ j, b j < n) : (⨆ j, b j) + 1 ≤ ⨆ i, a i := by
  have hbot : (∀ j, b j < (0 : ℕ)) → (⨆ j, b j) + 1 ≤ ⨆ i, a i := fun hb => by
    have : (⨆ j, b j) = ⊥ := by
      rw [iSup_eq_bot]
      intro j
      simpa [← WithBot.lt_coe_bot] using hb j
    rw [this, WithBot.bot_add]
    exact bot_le
  generalize hA : (⨆ i, a i) = A
  induction A with
  | bot =>
    rw [← hA]
    apply hbot
    refine h 0 fun i => ?_
    have : a i ≤ ⊥ := hA ▸ le_iSup a i
    rw [le_bot_iff] at this; rw [this]; exact WithBot.bot_lt_coe _
  | coe A =>
    induction A with
    | top => exact le_top
    | coe k =>
      have ha : ∀ i, a i < ((k + 1 : ℕ) : WithBot ℕ∞) := fun i => by
        have : a i ≤ ((k : ℕ∞) : WithBot ℕ∞) := hA ▸ le_iSup a i
        refine lt_of_le_of_lt this ?_
        exact_mod_cast (by exact_mod_cast Nat.lt_succ_self k : ((k : ℕ∞)) < ((k+1 : ℕ) : ℕ∞))
      have hb := h k ha
      cases k with
      | zero => rw [← hA]; exact hbot hb
      | succ m =>
        have : (⨆ j, b j) ≤ (m : WithBot ℕ∞) :=
          iSup_le fun j => by
            have h' := hb j
            rw [Nat.cast_succ] at h'
            exact ENat.WithBot.lt_add_one_iff.1 h'
        have := (ENat.WithBot.add_le_add_one_right_iff (b := (m : WithBot ℕ∞))).2 this
        simpa using this

#print axioms gd_iSup_le_iSup_add_one
#print axioms gd_iSup_add_one_le_iSup

/-- Auslander's theorem: for any ring `R` with 1, the left global dimension (the supremum of
the projective dimensions of all left modules) equals the supremum of the projective dimensions
of the cyclic modules `R/I` over all left ideals `I`, and also equals the supremum of the
injective dimensions of all left modules. -/
theorem auslander_global_dimension_eq_iSup_cyclic (R : Type u) [Ring R] :
    leftGlobalDimension R =
        (⨆ I : Submodule R R, projectiveDimension (ModuleCat.of R (R ⧸ I))) ∧
      leftGlobalDimension R = (⨆ N : ModuleCat.{u} R, injectiveDimension N) := by
  have h1 : (⨆ I : Submodule R R, projectiveDimension (ModuleCat.of R (R ⧸ I))) ≤
      leftGlobalDimension R :=
    iSup_le fun I => le_iSup (fun M : ModuleCat.{u} R => projectiveDimension M) _
  have h2 : leftGlobalDimension R ≤ ⨆ N : ModuleCat.{u} R, injectiveDimension N := by
    refine gd_iSup_le_iSup_of_lt _ _ fun n hn M => ?_
    rw [projectiveDimension_lt_iff]
    refine HasProjectiveDimensionLT.mk fun i hi Y e => ?_
    have : HasInjectiveDimensionLT Y n := injectiveDimension_lt_iff.1 (hn Y)
    exact e.eq_zero_of_hasInjectiveDimensionLT n hi
  have h3 : (⨆ N : ModuleCat.{u} R, injectiveDimension N) ≤
      ⨆ I : Submodule R R, projectiveDimension (ModuleCat.of R (R ⧸ I)) := by
    refine gd_iSup_le_iSup_of_lt _ _ fun n hn N => ?_
    rw [injectiveDimension_lt_iff]
    refine ModuleCat.hasInjectiveDimensionLT_of_quotients N n fun I => ?_
    have h := projectiveDimension_lt_iff.1 (hn I)
    have : HasProjectiveDimensionLT (ModuleCat.of R (Shrink.{u} (R ⧸ I))) n :=
      hasProjectiveDimensionLT_of_iso (Shrink.linearEquiv R (R ⧸ I)).toModuleIso.symm n
    exact HasProjectiveDimensionLT.subsingleton _ n n le_rfl N
  exact ⟨le_antisymm (h2.trans h3) h1, le_antisymm h2 (h3.trans h1)⟩

/-- Global dimension 0 exactly for semisimple rings: every left module over `R` is projective
(global dimension at most 0, which is 0 for a nonzero ring) exactly when `R` is semisimple. -/
theorem global_dimension_le_zero_iff_isSemisimpleRing (R : Type u) [Ring R] :
    leftGlobalDimension R ≤ 0 ↔ IsSemisimpleRing R := by
  have key : leftGlobalDimension R ≤ 0 ↔ ∀ M : ModuleCat.{u} R, Projective M := by
    rw [leftGlobalDimension, iSup_le_iff]
    refine forall_congr' fun M => ?_
    rw [projective_iff_hasProjectiveDimensionLE_zero, ← projectiveDimension_le_iff]
    simp
  rw [key]
  constructor
  · intro h
    rw [IsSemisimpleRing, isSemisimpleModule_iff]
    refine ⟨fun I => ?_⟩
    have : Module.Projective R (R ⧸ I) := (IsProjective.iff_projective (R ⧸ I)).2 (h _)
    obtain ⟨s, hs⟩ := Module.projective_lifting_property I.mkQ LinearMap.id I.mkQ_surjective
    refine ⟨LinearMap.range s, ?_⟩
    constructor
    · rw [Submodule.disjoint_def]
      rintro x hx ⟨y, rfl⟩
      have : I.mkQ (s y) = y := LinearMap.congr_fun hs y
      rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero I).2 hx] at this
      rw [← this, map_zero]
    · rw [codisjoint_iff, eq_top_iff]
      intro x _
      have hx : x - s (I.mkQ x) ∈ I := by
        rw [← Submodule.Quotient.mk_eq_zero I, ← Submodule.mkQ_apply, map_sub]
        have : I.mkQ (s (I.mkQ x)) = I.mkQ x := LinearMap.congr_fun hs _
        rw [this, sub_self]
      have : x = (x - s (I.mkQ x)) + s (I.mkQ x) := by abel
      rw [this]
      exact Submodule.add_mem_sup hx (LinearMap.mem_range_self s _)
  · intro h M
    have := Module.projective_of_isSemisimpleRing R M
    exact (IsProjective.iff_projective M).1 this

/-- A polynomial variable adds exactly one: `gldim R[x] = gldim R + 1` for any ring `R`, where
the new letter `x` commutes with `R` (and `∞ + 1 = ∞`). -/
theorem global_dimension_polynomial (R : Type u) [Ring R] :
    leftGlobalDimension (Polynomial R) = leftGlobalDimension R + 1 := by
  apply le_antisymm
  · apply gd_iSup_le_iSup_add_one
    · intro hb M
      have h1 : HasProjectiveDimensionLT (ModuleCat.of R R) 0 :=
        projectiveDimension_lt_iff.1 (hb (ModuleCat.of R R))
      have : Subsingleton R := by
        have := (hasProjectiveDimensionLT_zero_iff_isZero _).1 h1
        rwa [ModuleCat.isZero_iff_subsingleton] at this
      have : Subsingleton (Polynomial R) := inferInstance
      have : Subsingleton M := Module.subsingleton (Polynomial R) M
      rw [projectiveDimension_lt_iff, hasProjectiveDimensionLT_zero_iff_isZero,
        ModuleCat.isZero_iff_subsingleton]
      exact this
    · intro n hb M
      letI : Module R M := Module.compHom M (Polynomial.C : R →+* (Polynomial R))
      haveI : IsScalarTower R (Polynomial R) M := ⟨fun r p m => by
        show (r • p) • m = (Polynomial.C r : Polynomial R) • (p • m)
        rw [Polynomial.smul_eq_C_mul, mul_smul]⟩
      have hR : HasProjectiveDimensionLT (ModuleCat.of R M) n :=
        projectiveDimension_lt_iff.1 (hb (ModuleCat.of R M))
      rw [projectiveDimension_lt_iff]
      cases n with
      | zero =>
        have : Subsingleton M := by
          have := (hasProjectiveDimensionLT_zero_iff_isZero _).1 hR
          rwa [ModuleCat.isZero_iff_subsingleton] at this
        have h0 : HasProjectiveDimensionLT M 0 := by
          rw [hasProjectiveDimensionLT_zero_iff_isZero, ModuleCat.isZero_iff_subsingleton]
          exact this
        exact hasProjectiveDimensionLT_of_ge _ 0 _ (by omega)
      | succ n => exact GDPoly.upper n M hR
  · apply gd_iSup_add_one_le_iSup
    intro n ha N
    rw [projectiveDimension_lt_iff]
    have := projectiveDimension_lt_iff.1 (ha (ModuleCat.of (Polynomial R) (GDPoly.Zer N)))
    exact GDPoly.lower n N this

-- Z/4: the kernel of "times 2" is {0, 2}, and it equals the image, so the resolution of Z/2 repeats forever
example : (Finset.univ.filter fun a : ZMod 4 => 2 * a = 0) = {0, 2} := by decide
example : (Finset.univ.filter fun a : ZMod 4 => 2 * a = 0) = Finset.univ.image fun a : ZMod 4 => 2 * a := by
  decide
-- Z/6: the kernel of "times 3" is {0, 2, 4} but the image is {0, 3}, so the chain does not repeat
example : (Finset.univ.filter fun a : ZMod 6 => 3 * a = 0) = {0, 2, 4} := by decide
example : (Finset.univ.image fun a : ZMod 6 => 3 * a) = {0, 3} := by decide
-- Z/4: no map Z/2 -> Z/4 splits the reduction Z/4 -> Z/2: 1 would go to t with 2t = 0 and t odd
example : ¬ ∃ t : ZMod 4, 2 * t = 0 ∧ t.val % 2 = 1 := by decide
-- Z/4: Baer's test, both maps {0, 2} -> Z/4 (2 ↦ u with 2u = 0) extend to Z/4 (u = 2r)
example : ∀ u : ZMod 4, 2 * u = 0 → ∃ r : ZMod 4, 2 * r = u := by decide
-- the ladder: gldim Q[x, y, z] = 0 + 1 + 1 + 1 and gldim Z[x] = 1 + 1
example : (0 + 1 + 1 + 1 : ℕ) = 3 ∧ (1 + 1 : ℕ) = 2 := by norm_num

#print axioms auslander_global_dimension_eq_iSup_cyclic
#print axioms global_dimension_le_zero_iff_isSemisimpleRing
#print axioms global_dimension_polynomial
