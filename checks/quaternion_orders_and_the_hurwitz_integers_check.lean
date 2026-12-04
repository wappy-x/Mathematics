-- Orders in quaternion algebras: in Hamilton's quaternions over Q, the Hurwitz quaternions form a maximal order with 24 units and a division algorithm, containing with index 2 the Lipschitz order, which has 8 units, is not maximal and has no division algorithm.
import Mathlib.Algebra.Quaternion
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Finiteness
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic

open Quaternion

namespace HurwitzOrder

/-- The quaternion i in Hamilton's algebra over Q. -/
def qi : ℍ[ℚ] := ⟨0, 1, 0, 0⟩
/-- The quaternion j. -/
def qj : ℍ[ℚ] := ⟨0, 0, 1, 0⟩
/-- The quaternion k = ij. -/
def qk : ℍ[ℚ] := ⟨0, 0, 0, 1⟩
/-- ω = (1 + i + j + k)/2. -/
def ω : ℍ[ℚ] := ⟨1/2, 1/2, 1/2, 1/2⟩

/-- An order in B = ℍ[ℚ]: a subring (containing 1) that is a lattice of rank 4, that is,
a finitely generated additive group whose rational span is all of B. -/
def IsOrder (O : Subring ℍ[ℚ]) : Prop :=
  O.toAddSubgroup.FG ∧ Submodule.span ℚ (O : Set ℍ[ℚ]) = ⊤

/-- A maximal order: an order contained in no strictly larger order. -/
def IsMaximalOrder (O : Subring ℍ[ℚ]) : Prop :=
  IsOrder O ∧ ∀ O' : Subring ℍ[ℚ], IsOrder O' → O ≤ O' → O' = O

/-- The Lipschitz quaternions L = Z⟨i, j⟩ = Z + Zi + Zj + Zk. -/
def lipschitz : Subring ℍ[ℚ] := Subring.closure {qi, qj}

/-- The Hurwitz quaternions H = Z⟨i, j, ω⟩ = Z + Zi + Zj + Zω. -/
def hurwitz : Subring ℍ[ℚ] := Subring.closure {qi, qj, ω}

/-- The discriminant of a lattice basis e₁, …, e₄: the determinant of the table of reduced
traces trd(e_m e_n) = 2 · re(e_m e_n). -/
noncomputable def disc (e : Fin 4 → ℍ[ℚ]) : ℚ :=
  Matrix.det (Matrix.of fun m n => 2 * (e m * e n).re)

lemma lipschitz_mem_iff (x : ℍ[ℚ]) :
    x ∈ lipschitz ↔ ∃ a b c d : ℤ, x = ⟨a, b, c, d⟩ := by
  let S : Subring ℍ[ℚ] :=
    { carrier := {x | ∃ a b c d : ℤ, x = ⟨a, b, c, d⟩}
      mul_mem' := by
        rintro x y ⟨a, b, c, d, rfl⟩ ⟨e, f, g, h, rfl⟩
        exact ⟨a*e - b*f - c*g - d*h, a*f + b*e + c*h - d*g, a*g - b*h + c*e + d*f,
          a*h + b*g - c*f + d*e, by ext <;> simp <;> ring⟩
      one_mem' := ⟨1, 0, 0, 0, by ext <;> simp⟩
      add_mem' := by
        rintro x y ⟨a, b, c, d, rfl⟩ ⟨e, f, g, h, rfl⟩
        exact ⟨a + e, b + f, c + g, d + h, by ext <;> simp⟩
      zero_mem' := ⟨0, 0, 0, 0, by ext <;> simp⟩
      neg_mem' := by
        rintro x ⟨a, b, c, d, rfl⟩
        exact ⟨-a, -b, -c, -d, by ext <;> simp⟩ }
  constructor
  · intro hx
    have hle : lipschitz ≤ S := by
      apply Subring.closure_le.2
      intro y hy
      rcases hy with rfl | rfl
      · exact ⟨0, 1, 0, 0, by ext <;> simp [qi]⟩
      · exact ⟨0, 0, 1, 0, by ext <;> simp [qj]⟩
    exact hle hx
  · rintro ⟨a, b, c, d, rfl⟩
    have hi : qi ∈ lipschitz := Subring.subset_closure (by simp)
    have hj : qj ∈ lipschitz := Subring.subset_closure (by simp)
    have e : (⟨a, b, c, d⟩ : ℍ[ℚ]) = (a : ℍ[ℚ]) + (b : ℍ[ℚ]) * qi + (c : ℍ[ℚ]) * qj
        + (d : ℍ[ℚ]) * (qi * qj) := by
      ext <;> simp [qi, qj]
    rw [e]
    exact add_mem (add_mem (add_mem (intCast_mem lipschitz a)
      (mul_mem (intCast_mem lipschitz b) hi)) (mul_mem (intCast_mem lipschitz c) hj))
      (mul_mem (intCast_mem lipschitz d) (mul_mem hi hj))

lemma hurwitz_mem_iff' (x : ℍ[ℚ]) :
    x ∈ hurwitz ↔ ∃ n b c d : ℤ, x = ⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩ := by
  let S : Subring ℍ[ℚ] :=
    { carrier := {x | ∃ n b c d : ℤ, x = ⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩}
      mul_mem' := by
        rintro x y ⟨n, b, c, d, rfl⟩ ⟨m, e, f, g, rfl⟩
        exact ⟨-n*m - n*(e+f+g) - m*(b+c+d) - 2*(b*e+c*f+d*g),
          n*m + n*(e+g) + m*(b+c) + c*g - d*f + b*e + c*f + d*g,
          n*m + n*(e+f) + m*(c+d) - b*g + d*e + b*e + c*f + d*g,
          n*m + n*(f+g) + m*(b+d) + b*f - c*e + b*e + c*f + d*g,
          by ext <;> simp <;> ring⟩
      one_mem' := ⟨2, -1, -1, -1, by ext <;> simp⟩
      add_mem' := by
        rintro x y ⟨a, b, c, d, rfl⟩ ⟨e, f, g, h, rfl⟩
        exact ⟨a + e, b + f, c + g, d + h, by ext <;> simp <;> ring⟩
      zero_mem' := ⟨0, 0, 0, 0, by ext <;> simp⟩
      neg_mem' := by
        rintro x ⟨a, b, c, d, rfl⟩
        exact ⟨-a, -b, -c, -d, by ext <;> simp <;> ring⟩ }
  constructor
  · intro hx
    have hle : hurwitz ≤ S := by
      apply Subring.closure_le.2
      intro y hy
      rcases hy with rfl | rfl | rfl
      · exact ⟨0, 1, 0, 0, by ext <;> simp [qi]⟩
      · exact ⟨0, 0, 1, 0, by ext <;> simp [qj]⟩
      · exact ⟨1, 0, 0, 0, by ext <;> simp [ω]⟩
    exact hle hx
  · rintro ⟨n, b, c, d, rfl⟩
    have hi : qi ∈ hurwitz := Subring.subset_closure (by simp)
    have hj : qj ∈ hurwitz := Subring.subset_closure (by simp)
    have hw : ω ∈ hurwitz := Subring.subset_closure (by simp)
    have e : (⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩ : ℍ[ℚ]) = (n : ℍ[ℚ]) * ω + (b : ℍ[ℚ]) * qi
        + (c : ℍ[ℚ]) * qj + (d : ℍ[ℚ]) * (qi * qj) := by
      ext <;> simp [qi, qj, ω] <;> ring
    rw [e]
    exact add_mem (add_mem (add_mem (mul_mem (intCast_mem hurwitz n) hw)
      (mul_mem (intCast_mem hurwitz b) hi)) (mul_mem (intCast_mem hurwitz c) hj))
      (mul_mem (intCast_mem hurwitz d) (mul_mem hi hj))


lemma hurwitz_mem_iff (x : ℍ[ℚ]) : x ∈ hurwitz ↔
      (∃ a b c d : ℤ, x = ⟨a, b, c, d⟩) ∨
      (∃ a b c d : ℤ, x = ⟨a + 1/2, b + 1/2, c + 1/2, d + 1/2⟩) := by
  rw [hurwitz_mem_iff']
  constructor
  · rintro ⟨n, b, c, d, rfl⟩
    obtain ⟨t, rfl | rfl⟩ := Int.even_or_odd' n
    · left; exact ⟨t, t + b, t + c, t + d, by ext <;> simp⟩
    · right; exact ⟨t, t + b, t + c, t + d, by ext <;> simp <;> ring⟩
  · rintro (⟨a, b, c, d, rfl⟩ | ⟨a, b, c, d, rfl⟩)
    · exact ⟨2 * a, b - a, c - a, d - a, by ext <;> simp⟩
    · exact ⟨2 * a + 1, b - a, c - a, d - a, by ext <;> simp <;> ring⟩

lemma hurwitz_mem_of_parity (A B C D : ℤ) (h1 : A % 2 = B % 2) (h2 : B % 2 = C % 2)
    (h3 : C % 2 = D % 2) : (⟨A/2, B/2, C/2, D/2⟩ : ℍ[ℚ]) ∈ hurwitz := by
  rw [hurwitz_mem_iff']
  obtain ⟨b, rfl⟩ : ∃ b, B = A + 2 * b := ⟨(B - A) / 2, by omega⟩
  obtain ⟨c, rfl⟩ : ∃ c, C = A + 2 * c := ⟨(C - A) / 2, by omega⟩
  obtain ⟨d, rfl⟩ : ∃ d, D = A + 2 * d := ⟨(D - A) / 2, by omega⟩
  exact ⟨A, b, c, d, by ext <;> simp <;> ring⟩

lemma parity_of_hurwitz (x : ℍ[ℚ]) (hx : x ∈ hurwitz) : ∃ A B C D : ℤ,
    x = ⟨A/2, B/2, C/2, D/2⟩ ∧ A % 2 = B % 2 ∧ B % 2 = C % 2 ∧ C % 2 = D % 2 := by
  obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 hx
  exact ⟨n, n + 2 * b, n + 2 * c, n + 2 * d, by ext <;> simp <;> ring, by omega, by omega,
    by omega⟩

lemma normSq_hurwitz (x : ℍ[ℚ]) (hx : x ∈ hurwitz) : ∃ N : ℤ, normSq x = N := by
  obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 hx
  exact ⟨n^2 + n*(b+c+d) + b^2 + c^2 + d^2, by rw [normSq_def']; push_cast; ring⟩

lemma star_hurwitz (x : ℍ[ℚ]) (hx : x ∈ hurwitz) : star x ∈ hurwitz := by
  obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 hx
  rw [hurwitz_mem_iff']
  exact ⟨n, -n - b, -n - c, -n - d, by ext <;> simp <;> ring⟩

lemma normSq_lipschitz (x : ℍ[ℚ]) (hx : x ∈ lipschitz) : ∃ N : ℤ, normSq x = N := by
  obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff x).1 hx
  exact ⟨a^2 + b^2 + c^2 + d^2, by rw [normSq_def']; push_cast; ring⟩

lemma star_lipschitz (x : ℍ[ℚ]) (hx : x ∈ lipschitz) : star x ∈ lipschitz := by
  obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff x).1 hx
  rw [lipschitz_mem_iff]
  exact ⟨a, -b, -c, -d, by ext <;> simp⟩

lemma not_mem_lipschitz_of_half (x : ℍ[ℚ]) (a : ℤ) (h : x.re = a + 1/2) : x ∉ lipschitz := by
  rw [lipschitz_mem_iff]
  rintro ⟨a', b', c', d', rfl⟩
  simp only at h
  have h2 : ((2 * a' : ℤ) : ℚ) = ((2 * a + 1 : ℤ) : ℚ) := by push_cast; linarith
  have := Int.cast_injective h2
  omega

lemma qi_mem_lipschitz : qi ∈ lipschitz := Subring.subset_closure (by simp)
lemma qj_mem_lipschitz : qj ∈ lipschitz := Subring.subset_closure (by simp)
lemma qi_mem_hurwitz : qi ∈ hurwitz := Subring.subset_closure (by simp)
lemma qj_mem_hurwitz : qj ∈ hurwitz := Subring.subset_closure (by simp)
lemma ω_mem_hurwitz : ω ∈ hurwitz := Subring.subset_closure (by simp)
lemma qk_eq : qk = qi * qj := by ext <;> simp [qi, qj, qk]

lemma lipschitz_le_hurwitz : lipschitz ≤ hurwitz := by
  apply Subring.closure_le.2
  intro y hy
  rcases hy with rfl | rfl
  · exact qi_mem_hurwitz
  · exact qj_mem_hurwitz

lemma span_top_of (O : Subring ℍ[ℚ]) (hi : qi ∈ O) (hj : qj ∈ O) :
    Submodule.span ℚ (O : Set ℍ[ℚ]) = ⊤ := by
  have hk : qk ∈ O := by rw [qk_eq]; exact mul_mem hi hj
  rw [eq_top_iff]
  intro x _
  have e : x = x.re • (1 : ℍ[ℚ]) + x.imI • qi + x.imJ • qj + x.imK • qk := by
    ext <;> simp [qi, qj, qk]
  rw [e]
  have m : ∀ y ∈ O, y ∈ Submodule.span ℚ (O : Set ℍ[ℚ]) := fun y hy => Submodule.subset_span hy
  exact add_mem (add_mem (add_mem (Submodule.smul_mem _ _ (m _ (one_mem O)))
    (Submodule.smul_mem _ _ (m _ hi))) (Submodule.smul_mem _ _ (m _ hj)))
    (Submodule.smul_mem _ _ (m _ hk))

lemma lipschitz_isOrder : IsOrder lipschitz := by
  have hi := qi_mem_lipschitz
  have hj := qj_mem_lipschitz
  have hk : qk ∈ lipschitz := by rw [qk_eq]; exact mul_mem hi hj
  refine ⟨?_, span_top_of _ hi hj⟩
  rw [AddSubgroup.fg_iff]
  refine ⟨{1, qi, qj, qk}, le_antisymm ?_ ?_, by simp⟩
  · rw [AddSubgroup.closure_le]
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact one_mem lipschitz
    · exact hi
    · exact hj
    · exact hk
  · intro x hx
    obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff x).1 (Subring.mem_toAddSubgroup.1 hx)
    have e : (⟨a, b, c, d⟩ : ℍ[ℚ]) = a • (1 : ℍ[ℚ]) + b • qi + c • qj + d • qk := by
      ext <;> simp [qi, qj, qk]
    rw [e]
    have m : ∀ y ∈ ({1, qi, qj, qk} : Set ℍ[ℚ]),
        y ∈ AddSubgroup.closure ({1, qi, qj, qk} : Set ℍ[ℚ]) :=
      fun y hy => AddSubgroup.subset_closure hy
    exact add_mem (add_mem (add_mem (zsmul_mem (m _ (by simp)) _) (zsmul_mem (m _ (by simp)) _))
      (zsmul_mem (m _ (by simp)) _)) (zsmul_mem (m _ (by simp)) _)

lemma hurwitz_isOrder : IsOrder hurwitz := by
  have hi := qi_mem_hurwitz
  have hj := qj_mem_hurwitz
  have hw := ω_mem_hurwitz
  have hk : qk ∈ hurwitz := by rw [qk_eq]; exact mul_mem hi hj
  refine ⟨?_, span_top_of _ hi hj⟩
  rw [AddSubgroup.fg_iff]
  refine ⟨{ω, qi, qj, qk}, le_antisymm ?_ ?_, by simp⟩
  · rw [AddSubgroup.closure_le]
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact hw
    · exact hi
    · exact hj
    · exact hk
  · intro x hx
    obtain ⟨n, b, c, d, rfl⟩ := (hurwitz_mem_iff' x).1 (Subring.mem_toAddSubgroup.1 hx)
    have e : (⟨n/2, n/2 + b, n/2 + c, n/2 + d⟩ : ℍ[ℚ]) = n • ω + b • qi + c • qj + d • qk := by
      ext <;> simp [qi, qj, qk, ω] <;> ring
    rw [e]
    have m : ∀ y ∈ ({ω, qi, qj, qk} : Set ℍ[ℚ]),
        y ∈ AddSubgroup.closure ({ω, qi, qj, qk} : Set ℍ[ℚ]) :=
      fun y hy => AddSubgroup.subset_closure hy
    exact add_mem (add_mem (add_mem (zsmul_mem (m _ (by simp)) _) (zsmul_mem (m _ (by simp)) _))
      (zsmul_mem (m _ (by simp)) _)) (zsmul_mem (m _ (by simp)) _)

lemma lipschitz_relIndex :
    lipschitz.toAddSubgroup.relIndex hurwitz.toAddSubgroup = 2 := by
  rw [AddSubgroup.relIndex_eq_two_iff]
  refine ⟨ω, ω_mem_hurwitz, ?_⟩
  intro y hy
  simp only [Subring.mem_toAddSubgroup] at hy ⊢
  rcases (hurwitz_mem_iff y).1 hy with ⟨a, b, c, d, rfl⟩ | ⟨a, b, c, d, rfl⟩
  · right
    refine ⟨(lipschitz_mem_iff _).2 ⟨a, b, c, d, rfl⟩, ?_⟩
    exact not_mem_lipschitz_of_half _ a (by simp [ω])
  · left
    refine ⟨?_, not_mem_lipschitz_of_half _ a (by simp)⟩
    rw [lipschitz_mem_iff]
    exact ⟨a + 1, b + 1, c + 1, d + 1, by ext <;> norm_num [ω] <;> ring⟩


lemma den_bound (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) :
    ∃ D : ℕ, 0 < D ∧ ∀ y ∈ O, ∃ z : ℤ, y.re * D = z := by
  obtain ⟨S, hS, hfin⟩ := (AddSubgroup.fg_iff _).1 hO
  refine ⟨∏ s ∈ hfin.toFinset, s.re.den, Finset.prod_pos (fun s _ => s.re.den_pos), ?_⟩
  intro y hy
  have hy' : y ∈ AddSubgroup.closure S := by rw [hS]; exact hy
  clear hy
  induction hy' using AddSubgroup.closure_induction with
  | mem s hs =>
    obtain ⟨k, hk⟩ := Finset.dvd_prod_of_mem (fun s : ℍ[ℚ] => s.re.den)
      (hfin.mem_toFinset.2 hs)
    refine ⟨s.re.num * k, ?_⟩
    rw [hk]; push_cast
    rw [← mul_assoc, Rat.mul_den_eq_num]
  | zero => exact ⟨0, by simp⟩
  | add a b _ _ ha hb =>
    obtain ⟨z1, h1⟩ := ha
    obtain ⟨z2, h2⟩ := hb
    exact ⟨z1 + z2, by show (a.re + b.re) * _ = _; rw [add_mul, h1, h2]; push_cast; ring⟩
  | neg a _ ha =>
    obtain ⟨z, h⟩ := ha
    exact ⟨-z, by show (-a.re) * _ = _; rw [neg_mul, h]; push_cast; ring⟩

lemma int_of_mem (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) (r : ℚ)
    (hr : (r : ℍ[ℚ]) ∈ O) : ∃ z : ℤ, r = z := by
  obtain ⟨D, hD, hb⟩ := den_bound O hO
  have key : ∀ n : ℕ, (r ^ n).den ∣ D := by
    intro n
    obtain ⟨z, hz⟩ := hb _ (pow_mem hr n)
    have hpow : ((r : ℍ[ℚ]) ^ n).re = r ^ n := by rw [← Rat.cast_pow]; rfl
    rw [hpow] at hz
    have hq : r ^ n = Rat.divInt z D := by
      rw [Rat.divInt_eq_div, ← hz]
      have : (D : ℚ) ≠ 0 := by exact_mod_cast hD.ne'
      push_cast
      field_simp
    have := Rat.den_dvd z D
    rw [← hq] at this
    exact_mod_cast this
  have hden : ∀ n : ℕ, r.den ^ n ≤ D := fun n =>
    Nat.le_of_dvd hD (by rw [← Rat.den_pow]; exact key n)
  have h1 : r.den = 1 := by
    by_contra hne
    have h2 : 2 ≤ r.den := by have := r.den_pos; omega
    have := hden D
    have : 2 ^ D ≤ r.den ^ D := Nat.pow_le_pow_left h2 D
    have := Nat.lt_two_pow_self (n := D)
    omega
  exact ⟨r.num, ((Rat.den_eq_one_iff r).1 h1).symm⟩

lemma sq_mod_four (A : ℤ) : (A % 2 = 0 ∧ A ^ 2 % 4 = 0) ∨ (A % 2 = 1 ∧ A ^ 2 % 4 = 1) := by
  obtain ⟨k, rfl | rfl⟩ := Int.even_or_odd' A
  · left
    have : (2 * k) ^ 2 = 4 * k ^ 2 := by ring
    rw [this]; omega
  · right
    have : (2 * k + 1) ^ 2 = 4 * (k ^ 2 + k) + 1 := by ring
    rw [this]; omega

lemma two_re_int (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) (hH : hurwitz ≤ O)
    (y : ℍ[ℚ]) (hy : y ∈ O) : ∃ n : ℤ, 2 * y.re = n := by
  have hi : qi ∈ O := hH qi_mem_hurwitz
  have hj : qj ∈ O := hH qj_mem_hurwitz
  have hni : -qi ∈ O := neg_mem hi
  have hnj : -qj ∈ O := neg_mem hj
  have four : ∀ w ∈ O, (∃ z : ℤ, 4 * w.re = z) ∧ ∃ z' : ℤ, 4 * (w.re ^ 2 + w.imI ^ 2) = z' := by
    intro w hw
    have hz : w + qi * w * (-qi) ∈ O := add_mem hw (mul_mem (mul_mem hi hw) hni)
    have hz' : qj * (w + qi * w * (-qi)) * (-qj) ∈ O := mul_mem (mul_mem hj hz) hnj
    have e1 : (w + qi * w * (-qi)) + qj * (w + qi * w * (-qi)) * (-qj) =
        ((4 * w.re : ℚ) : ℍ[ℚ]) := by
      ext <;> simp [qi, qj]; ring
    have e2 : (w + qi * w * (-qi)) * (qj * (w + qi * w * (-qi)) * (-qj)) =
        ((4 * (w.re ^ 2 + w.imI ^ 2) : ℚ) : ℍ[ℚ]) := by
      ext <;> simp [qi, qj] <;> ring
    obtain ⟨z, hz1⟩ := int_of_mem O hO _ (e1 ▸ add_mem hz hz')
    obtain ⟨z', hz2⟩ := int_of_mem O hO _ (e2 ▸ mul_mem hz hz')
    exact ⟨⟨z, hz1⟩, z', hz2⟩
  obtain ⟨⟨α, hα⟩, γ, hγ⟩ := four y hy
  obtain ⟨⟨β, hβ⟩, -⟩ := four (y * (-qi)) (mul_mem hy hni)
  have hre : (y * (-qi)).re = y.imI := by simp [qi]
  rw [hre] at hβ
  have hsum : α ^ 2 + β ^ 2 = 4 * γ := by
    have : ((α ^ 2 + β ^ 2 : ℤ) : ℚ) = ((4 * γ : ℤ) : ℚ) := by
      push_cast; rw [← hα, ← hβ, ← hγ]; ring
    exact_mod_cast this
  have hev : α % 2 = 0 := by
    rcases sq_mod_four α with h | h <;> rcases sq_mod_four β with h' | h' <;> omega
  obtain ⟨k, hk⟩ : ∃ k, α = 2 * k := ⟨α / 2, by omega⟩
  refine ⟨k, ?_⟩
  have : (α : ℚ) = 2 * k := by exact_mod_cast hk
  linarith

lemma le_hurwitz_of_order (O : Subring ℍ[ℚ]) (hO : O.toAddSubgroup.FG) (hH : hurwitz ≤ O) :
    O ≤ hurwitz := by
  intro y hy
  have hi : qi ∈ O := hH qi_mem_hurwitz
  have hj : qj ∈ O := hH qj_mem_hurwitz
  have hk : qk ∈ O := by rw [qk_eq]; exact mul_mem hi hj
  obtain ⟨A, hA⟩ := two_re_int O hO hH y hy
  obtain ⟨B, hB⟩ := two_re_int O hO hH _ (mul_mem hy (neg_mem hi))
  obtain ⟨C, hC⟩ := two_re_int O hO hH _ (mul_mem hy (neg_mem hj))
  obtain ⟨D, hD⟩ := two_re_int O hO hH _ (mul_mem hy (neg_mem hk))
  have eB : (y * -qi).re = y.imI := by simp [qi]
  have eC : (y * -qj).re = y.imJ := by simp [qj]
  have eD : (y * -qk).re = y.imK := by simp [qk]
  rw [eB] at hB; rw [eC] at hC; rw [eD] at hD
  have hstar : star y = (A : ℍ[ℚ]) - y := by
    ext <;> simp; linarith
  have hst : star y ∈ O := by rw [hstar]; exact sub_mem (intCast_mem O A) hy
  have hn : ((normSq y : ℚ) : ℍ[ℚ]) ∈ O := by
    have := mul_mem hy hst
    rw [self_mul_star] at this
    exact this
  obtain ⟨N, hN⟩ := int_of_mem O hO _ hn
  rw [normSq_def'] at hN
  have hsum : A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 = 4 * N := by
    have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = ((4 * N : ℤ) : ℚ) := by
      push_cast; rw [← hA, ← hB, ← hC, ← hD, ← hN]; ring
    exact_mod_cast this
  have hpar : A % 2 = B % 2 ∧ B % 2 = C % 2 ∧ C % 2 = D % 2 := by
    rcases sq_mod_four A with h1 | h1 <;> rcases sq_mod_four B with h2 | h2 <;>
      rcases sq_mod_four C with h3 | h3 <;> rcases sq_mod_four D with h4 | h4 <;> omega
  have hy' : y = ⟨A/2, B/2, C/2, D/2⟩ := by
    ext <;> simp <;> linarith
  rw [hy']
  exact hurwitz_mem_of_parity A B C D hpar.1 hpar.2.1 hpar.2.2


lemma round_close (x : ℚ) :
    (x - round x) ^ 2 + (x - (round (x - 1/2) + 1/2)) ^ 2 ≤ 1/4 := by
  have h1 := abs_sub_round x
  have h2 := abs_sub_round (x - 1/2)
  rw [abs_le] at h1 h2
  have hkm : round (x - 1/2) = round x ∨ round (x - 1/2) = round x - 1 := by
    have a1 : ((round (x - 1/2) - round x : ℤ) : ℚ) < 1 := by push_cast; linarith
    have a2 : ((round (x - 1/2) - round x : ℤ) : ℚ) > -2 := by push_cast; linarith
    have b1 : round (x - 1/2) - round x < 1 := by exact_mod_cast a1
    have b2 : round (x - 1/2) - round x > -2 := by exact_mod_cast a2
    omega
  rcases hkm with h | h
  · rw [h] at h2 ⊢
    nlinarith
  · rw [h] at h2 ⊢
    push_cast at h2 ⊢
    nlinarith

lemma exists_near (x : ℍ[ℚ]) : ∃ q ∈ hurwitz, 2 * normSq (x - q) ≤ 1 := by
  have h1 : (⟨round x.re, round x.imI, round x.imJ, round x.imK⟩ : ℍ[ℚ]) ∈ hurwitz :=
    (hurwitz_mem_iff _).2 (Or.inl ⟨_, _, _, _, rfl⟩)
  have h2 : (⟨round (x.re - 1/2) + 1/2, round (x.imI - 1/2) + 1/2, round (x.imJ - 1/2) + 1/2,
      round (x.imK - 1/2) + 1/2⟩ : ℍ[ℚ]) ∈ hurwitz :=
    (hurwitz_mem_iff _).2 (Or.inr ⟨_, _, _, _, rfl⟩)
  have hs : normSq (x - ⟨round x.re, round x.imI, round x.imJ, round x.imK⟩) +
      normSq (x - ⟨round (x.re - 1/2) + 1/2, round (x.imI - 1/2) + 1/2,
        round (x.imJ - 1/2) + 1/2, round (x.imK - 1/2) + 1/2⟩) ≤ 1 := by
    rw [normSq_def', normSq_def']
    simp only [QuaternionAlgebra.re_sub, QuaternionAlgebra.imI_sub, QuaternionAlgebra.imJ_sub,
      QuaternionAlgebra.imK_sub]
    linarith [round_close x.re, round_close x.imI, round_close x.imJ, round_close x.imK]
  rcases le_total (normSq (x - ⟨round x.re, round x.imI, round x.imJ, round x.imK⟩))
    (normSq (x - ⟨round (x.re - 1/2) + 1/2, round (x.imI - 1/2) + 1/2,
        round (x.imJ - 1/2) + 1/2, round (x.imK - 1/2) + 1/2⟩)) with h | h
  · exact ⟨_, h1, by linarith⟩
  · exact ⟨_, h2, by linarith⟩

lemma one_le_odd_sq (n : ℤ) : 1 ≤ (1 - 2 * n) ^ 2 := by
  rcases le_or_gt n 0 with h | h <;> nlinarith

lemma card_units (O : Subring ℍ[ℚ]) (T : Finset (ℤ × ℤ × ℤ × ℤ))
    (g : ℤ × ℤ × ℤ × ℤ → ℍ[ℚ]) (hg : Function.Injective g)
    (h : ∀ x, (x ∈ O ∧ ∃ y ∈ O, x * y = 1) ↔ ∃ t ∈ T, g t = x) :
    Nat.card Oˣ = T.card := by
  let f : Oˣ → ℍ[ℚ] := fun u => ((u : O) : ℍ[ℚ])
  have hf : Function.Injective f := by
    intro u v huv
    exact Units.ext (Subtype.ext huv)
  have hr : Set.range f = g '' (T : Set (ℤ × ℤ × ℤ × ℤ)) := by
    ext x
    simp only [Set.mem_range, Set.mem_image, Finset.mem_coe]
    rw [← h]
    constructor
    · rintro ⟨u, rfl⟩
      refine ⟨(u : O).2, ((u⁻¹ : Oˣ) : O), ((u⁻¹ : Oˣ) : O).2, ?_⟩
      have := congrArg Subtype.val u.mul_inv
      exact this
    · rintro ⟨hx, y, hy, hxy⟩
      have hx0 : x ≠ 0 := left_ne_zero_of_mul_eq_one hxy
      have hyx : y * x = 1 := by
        have : y = x⁻¹ := eq_inv_of_mul_eq_one_right hxy
        rw [this, inv_mul_cancel₀ hx0]
      exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, Subtype.ext hxy, Subtype.ext hyx⟩, rfl⟩
  rw [← Nat.card_range_of_injective hf, hr, Nat.card_image_of_injective hg]
  exact Nat.card_eq_finsetCard T

lemma normSq_eq_one_of_unit (O : Subring ℍ[ℚ]) (hN : ∀ x ∈ O, ∃ N : ℤ, normSq x = N)
    (x y : ℍ[ℚ]) (hx : x ∈ O) (hy : y ∈ O) (hxy : x * y = 1) : normSq x = 1 := by
  obtain ⟨N, hN1⟩ := hN x hx
  obtain ⟨M, hM⟩ := hN y hy
  have h1 : normSq x * normSq y = 1 := by rw [← map_mul, hxy, map_one]
  rw [hN1, hM] at h1
  have h2 : N * M = 1 := by exact_mod_cast h1
  have h3 : 0 ≤ N := by
    have : (0 : ℚ) ≤ N := hN1 ▸ normSq_nonneg
    exact_mod_cast this
  have : N = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one h2 with h | h <;> omega
  rw [hN1, this]; simp

lemma hurwitz_units_iff (x : ℍ[ℚ]) : (x ∈ hurwitz ∧ ∃ y ∈ hurwitz, x * y = 1) ↔
    ∃ t ∈ ((Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ
      Finset.Icc (-2 : ℤ) 2).filter (fun t : ℤ × ℤ × ℤ × ℤ =>
        t.1 ^ 2 + t.2.1 ^ 2 + t.2.2.1 ^ 2 + t.2.2.2 ^ 2 = 4 ∧ t.1 % 2 = t.2.1 % 2 ∧
        t.2.1 % 2 = t.2.2.1 % 2 ∧ t.2.2.1 % 2 = t.2.2.2 % 2)),
      (⟨t.1 / 2, t.2.1 / 2, t.2.2.1 / 2, t.2.2.2 / 2⟩ : ℍ[ℚ]) = x := by
  constructor
  · rintro ⟨hx, y, hy, hxy⟩
    have hn := normSq_eq_one_of_unit hurwitz normSq_hurwitz x y hx hy hxy
    obtain ⟨A, B, C, D, rfl, p1, p2, p3⟩ := parity_of_hurwitz x hx
    rw [normSq_def'] at hn
    have hs : A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 = 4 := by
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = ((4 : ℤ) : ℚ) := by
        push_cast; simp only at hn; linarith
      exact_mod_cast this
    refine ⟨(A, B, C, D), ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩, hs, p1, p2, p3⟩ <;> nlinarith [sq_nonneg A,
      sq_nonneg B, sq_nonneg C, sq_nonneg D]
  · rintro ⟨⟨A, B, C, D⟩, ht, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at ht
    obtain ⟨-, hs, p1, p2, p3⟩ := ht
    have hx := hurwitz_mem_of_parity A B C D p1 p2 p3
    refine ⟨hx, _, star_hurwitz _ hx, ?_⟩
    rw [self_mul_star]
    have : normSq (⟨A / 2, B / 2, C / 2, D / 2⟩ : ℍ[ℚ]) = 1 := by
      rw [normSq_def']
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = 4 := by rw [hs]; norm_num
      push_cast at this
      simp only
      linarith
    rw [this]; rfl

lemma lipschitz_units_iff (x : ℍ[ℚ]) : (x ∈ lipschitz ∧ ∃ y ∈ lipschitz, x * y = 1) ↔
    ∃ t ∈ ((Finset.Icc (-1 : ℤ) 1 ×ˢ Finset.Icc (-1 : ℤ) 1 ×ˢ Finset.Icc (-1 : ℤ) 1 ×ˢ
      Finset.Icc (-1 : ℤ) 1).filter (fun t : ℤ × ℤ × ℤ × ℤ =>
        t.1 ^ 2 + t.2.1 ^ 2 + t.2.2.1 ^ 2 + t.2.2.2 ^ 2 = 1)),
      (⟨t.1, t.2.1, t.2.2.1, t.2.2.2⟩ : ℍ[ℚ]) = x := by
  constructor
  · rintro ⟨hx, y, hy, hxy⟩
    have hn := normSq_eq_one_of_unit lipschitz normSq_lipschitz x y hx hy hxy
    obtain ⟨A, B, C, D, rfl⟩ := (lipschitz_mem_iff x).1 hx
    rw [normSq_def'] at hn
    have hs : A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 = 1 := by
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = ((1 : ℤ) : ℚ) := by
        push_cast; simp only at hn; linarith
      exact_mod_cast this
    refine ⟨(A, B, C, D), ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩, hs⟩ <;> nlinarith [sq_nonneg A,
      sq_nonneg B, sq_nonneg C, sq_nonneg D]
  · rintro ⟨⟨A, B, C, D⟩, ht, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at ht
    obtain ⟨-, hs⟩ := ht
    have hx : (⟨A, B, C, D⟩ : ℍ[ℚ]) ∈ lipschitz := (lipschitz_mem_iff _).2 ⟨A, B, C, D, rfl⟩
    refine ⟨hx, _, star_lipschitz _ hx, ?_⟩
    rw [self_mul_star]
    have : normSq (⟨A, B, C, D⟩ : ℍ[ℚ]) = 1 := by
      rw [normSq_def']
      have : ((A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 : ℤ) : ℚ) = 1 := by rw [hs]; norm_num
      push_cast at this
      simpa using this
    rw [this]; rfl

#print axioms lipschitz_mem_iff
#print axioms hurwitz_mem_iff'
#print axioms hurwitz_mem_iff
#print axioms hurwitz_mem_of_parity
#print axioms parity_of_hurwitz
#print axioms normSq_hurwitz
#print axioms star_hurwitz
#print axioms normSq_lipschitz
#print axioms star_lipschitz
#print axioms not_mem_lipschitz_of_half
#print axioms qi_mem_lipschitz
#print axioms qj_mem_lipschitz
#print axioms qi_mem_hurwitz
#print axioms qj_mem_hurwitz
#print axioms ω_mem_hurwitz
#print axioms qk_eq
#print axioms lipschitz_le_hurwitz
#print axioms span_top_of
#print axioms lipschitz_isOrder
#print axioms hurwitz_isOrder
#print axioms lipschitz_relIndex
#print axioms den_bound
#print axioms int_of_mem
#print axioms sq_mod_four
#print axioms two_re_int
#print axioms le_hurwitz_of_order
#print axioms round_close
#print axioms exists_near
#print axioms one_le_odd_sq
#print axioms card_units
#print axioms normSq_eq_one_of_unit
#print axioms hurwitz_units_iff
#print axioms lipschitz_units_iff

/-- The Hurwitz order is a maximal order and the Lipschitz order is not. L is the quaternions
with four whole coordinates and H those with four whole coordinates or four halves of odd
numbers; both are orders (subrings that are lattices of rank 4); L sits inside H with index 2;
H is contained in no larger order, while L is strictly contained in the order H. -/
theorem hurwitz_maximal_order_lipschitz_not :
    (∀ x : ℍ[ℚ], x ∈ lipschitz ↔
      ∃ a b c d : ℤ, x = ⟨a, b, c, d⟩) ∧
    (∀ x : ℍ[ℚ], x ∈ hurwitz ↔
      (∃ a b c d : ℤ, x = ⟨a, b, c, d⟩) ∨
      (∃ a b c d : ℤ, x = ⟨a + 1/2, b + 1/2, c + 1/2, d + 1/2⟩)) ∧
    IsOrder lipschitz ∧
    lipschitz < hurwitz ∧
    lipschitz.toAddSubgroup.relIndex hurwitz.toAddSubgroup = 2 ∧
    IsMaximalOrder hurwitz ∧
    ¬ IsMaximalOrder lipschitz := by
  refine ⟨lipschitz_mem_iff, hurwitz_mem_iff, lipschitz_isOrder, ?_, lipschitz_relIndex, ?_, ?_⟩
  · refine lt_of_le_of_ne lipschitz_le_hurwitz ?_
    intro h
    have hw : ω ∈ lipschitz := h ▸ ω_mem_hurwitz
    exact not_mem_lipschitz_of_half ω 0 (by norm_num [ω]) hw
  · exact ⟨hurwitz_isOrder, fun O' hO' hle => le_antisymm (le_hurwitz_of_order O' hO'.1 hle) hle⟩
  · rintro ⟨-, hmax⟩
    have h := hmax hurwitz hurwitz_isOrder lipschitz_le_hurwitz
    have hw : ω ∈ lipschitz := h ▸ ω_mem_hurwitz
    exact not_mem_lipschitz_of_half ω 0 (by norm_num [ω]) hw

/-- The Hurwitz order is left Euclidean for the reduced norm: any a in H can be divided by
any nonzero b in H, a = q b + r with q, r in H and nrd(r) < nrd(b) (indeed nrd(r) is at most
half of nrd(b)). The Lipschitz order has no such division: some a, b in L with b ≠ 0 leave
every remainder a − q b, q in L, of norm at least nrd(b). -/
theorem hurwitz_left_euclidean :
    (∀ a b : ℍ[ℚ], a ∈ hurwitz → b ∈ hurwitz → b ≠ 0 →
      ∃ q ∈ hurwitz, ∃ r ∈ hurwitz, a = q * b + r ∧
        normSq r < normSq b ∧ 2 * normSq r ≤ normSq b) ∧
    (∃ a b : ℍ[ℚ], a ∈ lipschitz ∧ b ∈ lipschitz ∧ b ≠ 0 ∧
      ∀ q ∈ lipschitz, normSq b ≤ normSq (a - q * b)) := by
  constructor
  · intro a b ha hb hb0
    obtain ⟨q, hq, hd⟩ := exists_near (a * b⁻¹)
    have e : a - q * b = (a * b⁻¹ - q) * b := by rw [sub_mul, inv_mul_cancel_right₀ hb0]
    have hpos : 0 < normSq b :=
      lt_of_le_of_ne normSq_nonneg (fun h => hb0 (normSq_eq_zero.1 h.symm))
    have hr : normSq (a - q * b) = normSq (a * b⁻¹ - q) * normSq b := by rw [e, map_mul]
    have h2 : 2 * normSq (a - q * b) ≤ normSq b := by rw [hr]; nlinarith
    exact ⟨q, hq, a - q * b, sub_mem ha (mul_mem hq hb), by abel, by linarith, h2⟩
  · refine ⟨⟨1, 1, 1, 1⟩, ⟨2, 0, 0, 0⟩, (lipschitz_mem_iff _).2 ⟨1, 1, 1, 1, by ext <;> simp⟩,
      (lipschitz_mem_iff _).2 ⟨2, 0, 0, 0, by ext <;> simp⟩, ?_, ?_⟩
    · intro h
      have := congrArg QuaternionAlgebra.re h
      norm_num at this
    · intro q hq
      obtain ⟨a, b, c, d, rfl⟩ := (lipschitz_mem_iff q).1 hq
      have e : (⟨1, 1, 1, 1⟩ : ℍ[ℚ]) - ⟨a, b, c, d⟩ * ⟨2, 0, 0, 0⟩ =
          ⟨((1 - 2 * a : ℤ) : ℚ), ((1 - 2 * b : ℤ) : ℚ), ((1 - 2 * c : ℤ) : ℚ),
            ((1 - 2 * d : ℤ) : ℚ)⟩ := by
        ext <;> simp <;> ring
      rw [e, normSq_def', normSq_def']
      have h := fun n : ℤ =>
        (by exact_mod_cast one_le_odd_sq n : (1 : ℚ) ≤ ((1 - 2 * n : ℤ) : ℚ) ^ 2)
      show (2 : ℚ) ^ 2 + 0 ^ 2 + 0 ^ 2 + 0 ^ 2 ≤ ((1 - 2 * a : ℤ) : ℚ) ^ 2 +
        ((1 - 2 * b : ℤ) : ℚ) ^ 2 + ((1 - 2 * c : ℤ) : ℚ) ^ 2 + ((1 - 2 * d : ℤ) : ℚ) ^ 2
      linarith [h a, h b, h c, h d]

/-- The Hurwitz order has 24 units (±1, ±i, ±j, ±k and the 16 elements (±1 ± i ± j ± k)/2),
the Lipschitz order only 8. -/
theorem hurwitz_units_card :
    Nat.card hurwitzˣ = 24 ∧ Nat.card lipschitzˣ = 8 := by
  constructor
  · rw [card_units hurwitz _
      (fun t => (⟨t.1 / 2, t.2.1 / 2, t.2.2.1 / 2, t.2.2.2 / 2⟩ : ℍ[ℚ])) ?_ hurwitz_units_iff]
    · decide
    · rintro ⟨A, B, C, D⟩ ⟨A', B', C', D'⟩ h
      simp only [QuaternionAlgebra.mk.injEq] at h
      obtain ⟨h1, h2, h3, h4⟩ := h
      have e1 : A = A' := by exact_mod_cast (by linarith : (A : ℚ) = A')
      have e2 : B = B' := by exact_mod_cast (by linarith : (B : ℚ) = B')
      have e3 : C = C' := by exact_mod_cast (by linarith : (C : ℚ) = C')
      have e4 : D = D' := by exact_mod_cast (by linarith : (D : ℚ) = D')
      rw [e1, e2, e3, e4]
  · rw [card_units lipschitz _
      (fun t => (⟨t.1, t.2.1, t.2.2.1, t.2.2.2⟩ : ℍ[ℚ])) ?_ lipschitz_units_iff]
    · decide
    · rintro ⟨A, B, C, D⟩ ⟨A', B', C', D'⟩ h
      simp only [QuaternionAlgebra.mk.injEq, Int.cast_inj] at h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      rfl

/- The card's worked numbers, checked exactly. -/

-- ω satisfies ω² = ω − 1, with trace 1 and norm 1.
example : ω * ω = ω - 1 := by
  ext <;> simp [ω] <;> norm_num
example : 2 * ω.re = 1 ∧ normSq ω = 1 := by
  refine ⟨by simp [ω], ?_⟩
  rw [normSq_def']; simp [ω]; norm_num

-- Discriminants from the trace form: −16 for L (reduced 4), −4 for H (reduced 2).
example : disc ![1, qi, qj, qk] = -16 := by
  simp [disc, qi, qj, qk, Matrix.det_succ_row_zero, Fin.sum_univ_succ]; norm_num
example : disc ![1, qi, qj, ω] = -4 := by
  have h : (Matrix.of fun m n => 2 * ((![1, qi, qj, ω] : Fin 4 → ℍ[ℚ]) m *
      (![1, qi, qj, ω] : Fin 4 → ℍ[ℚ]) n).re) =
      !![2, 0, 0, 1; 0, -2, 0, -1; 0, 0, -2, -1; 1, -1, -1, -1] := by
    ext m n; fin_cases m <;> fin_cases n <;> norm_num [qi, qj, ω]
  have h32 : Fin.succAbove (3 : Fin 4) 2 = 2 := by decide
  rw [disc, h]; simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, h32]; norm_num

-- The division example: (7 + 3i)(1 − i − j − k) = 10 − 4i − 4j − 10k, and
-- 7 + 3i = (2 − i − j − 2k)(1 + i + j + k) + (1 + i) with nrd(1 + i) = 2 < 4.
example : (⟨7, 3, 0, 0⟩ : ℍ[ℚ]) * star ⟨1, 1, 1, 1⟩ = ⟨10, -4, -4, -10⟩ := by
  ext <;> simp <;> norm_num
example : (⟨7, 3, 0, 0⟩ : ℍ[ℚ]) = ⟨2, -1, -1, -2⟩ * ⟨1, 1, 1, 1⟩ + ⟨1, 1, 0, 0⟩ := by
  ext <;> simp <;> norm_num
example : normSq (⟨1, 1, 0, 0⟩ : ℍ[ℚ]) = 2 ∧ normSq (⟨1, 1, 1, 1⟩ : ℍ[ℚ]) = 4 := by
  constructor <;> rw [normSq_def'] <;> norm_num

-- Rounding on the wrong side, q = 2 − i − 2j − k, leaves a remainder of norm 14.
example : normSq ((⟨7, 3, 0, 0⟩ : ℍ[ℚ]) - ⟨2, -1, -2, -1⟩ * ⟨1, 1, 1, 1⟩) = 14 := by
  rw [normSq_def']; simp; norm_num

-- Four squares: 7 = nrd(2 + i + j + k) = 4 + 1 + 1 + 1 and 47 = 4 + 9 + 25 + 9.
example : normSq (⟨2, 1, 1, 1⟩ : ℍ[ℚ]) = 7 := by rw [normSq_def']; norm_num
example : (7 : ℕ) = 4 + 1 + 1 + 1 ∧ (47 : ℕ) = 4 + 9 + 25 + 9 := by decide
example : (1 + 2 ^ 2 + 3 ^ 2 : ℕ) = 2 * 7 ∧ (1 + 2 ^ 2 + 18 ^ 2 : ℕ) = 7 * 47 := by decide

-- A unit clears the halves: ((−1 − i − j + k)/2)((1 + i + j + 5k)/2) = −1 − 2i + j − k.
example : (⟨-1/2, -1/2, -1/2, 1/2⟩ : ℍ[ℚ]) * ⟨1/2, 1/2, 1/2, 5/2⟩ = ⟨-1, -2, 1, -1⟩ := by
  ext <;> simp <;> norm_num

-- Integral elements do not add: (3/5)i + (4/5)j has norm 1, and adding i gives norm 16/5.
example : normSq (⟨0, 3/5, 4/5, 0⟩ : ℍ[ℚ]) = 1 ∧
    normSq ((⟨0, 3/5, 4/5, 0⟩ : ℍ[ℚ]) + qi) = 16/5 := by
  constructor <;> rw [normSq_def'] <;> simp [qi] <;> norm_num

-- Eichler order of level 6 in M₂(Z), basis E11, E12, 6E21, E22: trace-form determinant −36.
example : Matrix.det !![(1 : ℤ), 0, 0, 0; 0, 0, 6, 0; 0, 6, 0, 0; 0, 0, 0, 1] = -36 := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ]

#print axioms hurwitz_maximal_order_lipschitz_not
#print axioms hurwitz_left_euclidean
#print axioms hurwitz_units_card

end HurwitzOrder
