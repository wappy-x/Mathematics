-- Hyperbolic groups: the ideal triangle in the hyperbolic plane has slimness exactly ln(1 + √2), the sinh of the distance to a vertical line is the horizontal gap over the height, and the grid triangle of side n has slimness n/2, so no single δ works for ℤ².
import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
import Mathlib.Analysis.SpecialFunctions.Arsinh
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Algebra.Group.Int.Even
import Mathlib.Data.Finset.Image
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

namespace HyperbolicGroupsAndThinTriangles

open UpperHalfPlane

/-! Setting. `ℍ` is Mathlib's upper half-plane with its hyperbolic distance, where
`cosh (dist z w) = 1 + |z - w|² / (2 z.im w.im)`. `Metric.infDist z S` is the distance from `z`
to the nearest point of the set `S`. The ideal triangle has corners −1, 1 and the point at
infinity; its sides are the vertical lines `Re z = 1` and `Re z = −1` and the unit semicircle.

The grid `ℤ²` with generators a = (1, 0) and b = (0, 1) has the block distance
`|x − x'| + |y − y'|` as its Cayley graph distance on the dots. The card's grid triangle has
corners (0, 0), (n, 0), (0, n): the bottom street, the left street and, as third side, the
staircase of alternate west and north blocks from (n, 0) to (0, n). -/

/-- The vertical line `Re z = a` in the upper half-plane, a geodesic. -/
def vline (a : ℝ) : Set ℍ := {w | w.re = a}

/-- The unit semicircle `|z| = 1` in the upper half-plane, the geodesic from −1 to 1. -/
def semicircle : Set ℍ := {w | ‖(w : ℂ)‖ = 1}


/-- Hyperbolic cosine of the distance in coordinates. -/
lemma cosh_dist_coord (z w : ℍ) :
    Real.cosh (dist z w) = 1 + ((z.re - w.re) ^ 2 + (z.im - w.im) ^ 2) / (2 * z.im * w.im) := by
  rw [cosh_dist, Complex.dist_eq, Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.sub_im, coe_re, coe_im]
  ring

lemma dist_le_iff_cosh (z w : ℍ) {r : ℝ} (hr : 0 ≤ r) :
    dist z w ≤ r ↔ Real.cosh (dist z w) ≤ Real.cosh r := by
  rw [Real.cosh_le_cosh, abs_of_nonneg dist_nonneg, abs_of_nonneg hr]

lemma vline_nonempty (a : ℝ) : (vline a).Nonempty :=
  ⟨mk ⟨a, 1⟩ (by norm_num), rfl⟩

lemma sinh_infDist_vline_aux (z : ℍ) (a : ℝ) :
    Real.sinh (Metric.infDist z (vline a)) = |z.re - a| / z.im ∧
      ∃ w ∈ vline a, w.im = √((z.re - a) ^ 2 + z.im ^ 2) ∧
        dist z w = Metric.infDist z (vline a) := by
  have hy : 0 < z.im := z.im_pos
  set ρ := √((z.re - a) ^ 2 + z.im ^ 2) with hρ
  have hρpos : 0 < ρ := Real.sqrt_pos.2 (by positivity)
  have hρsq : ρ ^ 2 = (z.re - a) ^ 2 + z.im ^ 2 := Real.sq_sqrt (by positivity)
  have hxa : (z.re - a) ^ 2 = ρ ^ 2 - z.im ^ 2 := by linarith
  let w0 : ℍ := mk ⟨a, ρ⟩ hρpos
  have hw0re : w0.re = a := rfl
  have hw0im : w0.im = ρ := rfl
  have hw0 : w0 ∈ vline a := hw0re
  have hcw0 : Real.cosh (dist z w0) = ρ / z.im := by
    rw [cosh_dist_coord, hw0re, hw0im, hxa]
    field_simp
    ring
  have hinf : Metric.infDist z (vline a) = dist z w0 := by
    apply le_antisymm (Metric.infDist_le_dist_of_mem hw0)
    rw [Metric.le_infDist (vline_nonempty a)]
    intro w hw
    have hw' : w.re = a := hw
    have ht := w.im_pos
    rw [dist_le_iff_cosh _ _ dist_nonneg, hcw0, cosh_dist_coord, hw', hxa]
    have key : 1 + (ρ ^ 2 - z.im ^ 2 + (z.im - w.im) ^ 2) / (2 * z.im * w.im) - ρ / z.im
        = (ρ - w.im) ^ 2 / (2 * z.im * w.im) := by
      field_simp
      ring
    have : 0 ≤ (ρ - w.im) ^ 2 / (2 * z.im * w.im) := by positivity
    linarith
  refine ⟨?_, w0, hw0, hw0im, hinf.symm⟩
  rw [hinf]
  have hs : 0 ≤ Real.sinh (dist z w0) := Real.sinh_nonneg_iff.2 dist_nonneg
  rw [← sq_eq_sq₀ hs (by positivity), div_pow, sq_abs, hxa]
  have := Real.cosh_sq (dist z w0)
  rw [hcw0] at this
  field_simp at this ⊢
  linarith

lemma infDist_vline_le (z : ℍ) (a : ℝ) (h : |z.re - a| ≤ z.im) :
    Metric.infDist z (vline a) ≤ Real.arsinh 1 := by
  rw [← Real.sinh_le_sinh, Real.sinh_arsinh, (sinh_infDist_vline_aux z a).1,
    div_le_one z.im_pos]
  exact h

lemma arsinh_le_infDist_vline (z : ℍ) (a : ℝ) (h : z.im ≤ |z.re - a|) :
    Real.arsinh 1 ≤ Metric.infDist z (vline a) := by
  rw [← Real.sinh_le_sinh, Real.sinh_arsinh, (sinh_infDist_vline_aux z a).1,
    one_le_div z.im_pos]
  exact h

lemma infDist_semicircle_le (z : ℍ) (ε : ℝ) (hε : ε ^ 2 = 1) (hz : z.re = ε) (h2 : z.im ≤ 2) :
    Metric.infDist z semicircle ≤ Real.arsinh 1 := by
  have hy : 0 < z.im := z.im_pos
  set y := z.im with hydef
  set s := √(y ^ 2 + 4) with hsdef
  have hspos : 0 < s := Real.sqrt_pos.2 (by positivity)
  have hssq : s ^ 2 = y ^ 2 + 4 := Real.sq_sqrt (by positivity)
  have hD : 0 < 2 + y ^ 2 := by positivity
  set u := 2 / (2 + y ^ 2) with hu
  set v := y * s / (2 + y ^ 2) with hv
  have hvpos : 0 < v := by positivity
  have huv : u ^ 2 + v ^ 2 = 1 := by
    rw [hu, hv]; field_simp; rw [hssq]; ring
  let w : ℍ := mk ⟨ε * u, v⟩ hvpos
  have hwre : w.re = ε * u := rfl
  have hwim : w.im = v := rfl
  have hw : w ∈ semicircle := by
    show ‖(w : ℂ)‖ = 1
    rw [Complex.norm_def, Complex.normSq_apply, coe_re, coe_im, hwre, hwim, Real.sqrt_eq_one]
    nlinarith [huv, hε]
  have hcosh : Real.cosh (dist z w) = s / 2 := by
    rw [cosh_dist_coord, hz, hwre, hwim]
    have e1 : (ε - ε * u) ^ 2 = (1 - u) ^ 2 := by
      have : (ε - ε * u) ^ 2 = ε ^ 2 * (1 - u) ^ 2 := by ring
      rw [this, hε, one_mul]
    rw [e1]
    have hnum : (1 - u) ^ 2 + (y - v) ^ 2 = y ^ 2 * (y ^ 2 + 4) / (2 + y ^ 2) - 2 * y * v := by
      have : (1 - u) ^ 2 + (y - v) ^ 2 = 1 + y ^ 2 - 2 * u - 2 * y * v + (u ^ 2 + v ^ 2) := by ring
      rw [this, huv, hu]
      field_simp
      ring
    rw [hnum, hv]
    field_simp
    rw [hssq]
    ring
  calc Metric.infDist z semicircle ≤ dist z w := Metric.infDist_le_dist_of_mem hw
    _ ≤ Real.arsinh 1 := by
      rw [dist_le_iff_cosh _ _ (Real.arsinh_nonneg_iff.2 (zero_le_one : (0:ℝ) ≤ 1)), hcosh, Real.cosh_arsinh]
      have h8 : s ^ 2 ≤ 8 := by nlinarith
      have e : (1 : ℝ) + 1 ^ 2 = 2 := by norm_num
      rw [e]
      have h2' : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
      have h2pos : 0 ≤ (√2 : ℝ) := Real.sqrt_nonneg _
      nlinarith [sq_nonneg (s - 2 * √2), sq_nonneg (s + 2 * √2)]

lemma log_one_add_sqrt_two : Real.log (1 + √2) = Real.arsinh 1 := by
  rw [Real.arsinh]; norm_num

/-- The card's main exact number. In the hyperbolic plane, the ideal triangle with corners −1, 1
and infinity is `ln(1 + √2)`-slim and no less: every point on each side lies within
`ln(1 + √2) = arsinh 1 ≈ 0.881374` of the union of the other two sides, and the top point `i`
of the semicircle is exactly that far from the two vertical sides. -/
theorem ideal_triangle_slimness_eq_log_one_add_sqrt_two :
    IsGreatest
      ((fun z => Metric.infDist z (vline 1 ∪ vline (-1))) '' semicircle ∪
        (fun z => Metric.infDist z (semicircle ∪ vline (-1))) '' vline 1 ∪
        (fun z => Metric.infDist z (semicircle ∪ vline 1)) '' vline (-1))
      (Real.log (1 + √2)) := by
  rw [log_one_add_sqrt_two]
  constructor
  · refine Or.inl (Or.inl ⟨UpperHalfPlane.I, ?_, ?_⟩)
    · show ‖(UpperHalfPlane.I : ℂ)‖ = 1
      simp [coe_I]
    · apply le_antisymm
      · calc Metric.infDist UpperHalfPlane.I (vline 1 ∪ vline (-1))
            ≤ Metric.infDist UpperHalfPlane.I (vline 1) :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_left (vline_nonempty 1)
          _ ≤ Real.arsinh 1 := infDist_vline_le _ _ (by simp [I_re, I_im])
      · rw [Metric.le_infDist ((vline_nonempty 1).mono Set.subset_union_left)]
        rintro w (hw | hw)
        · exact (arsinh_le_infDist_vline _ 1 (by simp [I_re, I_im])).trans
            (Metric.infDist_le_dist_of_mem hw)
        · exact (arsinh_le_infDist_vline _ (-1) (by simp [I_re, I_im])).trans
            (Metric.infDist_le_dist_of_mem hw)
  · rintro r ((⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩) | ⟨z, hz, rfl⟩)
    · have hz' : ‖(z : ℂ)‖ = 1 := hz
      have hy := z.im_pos
      have hxy : z.re ^ 2 + z.im ^ 2 = 1 := by
        have h := congrArg (· ^ 2) hz'
        simp only [Complex.sq_norm, Complex.normSq_apply, coe_re, coe_im] at h
        nlinarith [h]
      rcases le_or_gt 0 z.re with hx | hx
      · calc Metric.infDist z (vline 1 ∪ vline (-1)) ≤ Metric.infDist z (vline 1) :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_left (vline_nonempty 1)
          _ ≤ Real.arsinh 1 := infDist_vline_le _ _ (by
              rw [abs_le]; constructor <;> nlinarith [mul_nonneg hx hy.le])
      · calc Metric.infDist z (vline 1 ∪ vline (-1)) ≤ Metric.infDist z (vline (-1)) :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_right (vline_nonempty (-1))
          _ ≤ Real.arsinh 1 := infDist_vline_le _ _ (by
              rw [abs_le]; constructor <;> nlinarith [mul_pos (neg_pos.2 hx) hy])
    · have hz' : z.re = 1 := hz
      rcases le_or_gt z.im 2 with h2 | h2
      · calc Metric.infDist z (semicircle ∪ vline (-1)) ≤ Metric.infDist z semicircle :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_left
                ⟨UpperHalfPlane.I, by show ‖(UpperHalfPlane.I : ℂ)‖ = 1; simp [coe_I]⟩
          _ ≤ Real.arsinh 1 := infDist_semicircle_le z 1 (by norm_num) hz' h2
      · calc Metric.infDist z (semicircle ∪ vline (-1)) ≤ Metric.infDist z (vline (-1)) :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_right (vline_nonempty (-1))
          _ ≤ Real.arsinh 1 := infDist_vline_le _ _ (by
              rw [hz']; norm_num; linarith)
    · have hz' : z.re = -1 := hz
      rcases le_or_gt z.im 2 with h2 | h2
      · calc Metric.infDist z (semicircle ∪ vline 1) ≤ Metric.infDist z semicircle :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_left
                ⟨UpperHalfPlane.I, by show ‖(UpperHalfPlane.I : ℂ)‖ = 1; simp [coe_I]⟩
          _ ≤ Real.arsinh 1 := infDist_semicircle_le z (-1) (by norm_num) hz' h2
      · calc Metric.infDist z (semicircle ∪ vline 1) ≤ Metric.infDist z (vline 1) :=
              Metric.infDist_le_infDist_of_subset Set.subset_union_right (vline_nonempty 1)
          _ ≤ Real.arsinh 1 := infDist_vline_le _ _ (by
              rw [hz']; norm_num; linarith)

/-- Distance to a vertical line. For a point `z = x + iy` of the upper half-plane and the
vertical geodesic `Re z = a`, the sinh of the distance from `z` to the line is the horizontal gap
divided by the height, `sinh d = |x − a| / y`, and the nearest point of the line sits at height
`ρ = √((x − a)² + y²)`. -/
theorem sinh_infDist_vline (z : ℍ) (a : ℝ) :
    Real.sinh (Metric.infDist z (vline a)) = |z.re - a| / z.im ∧
      ∃ w ∈ vline a, w.im = √((z.re - a) ^ 2 + z.im ^ 2) ∧
        dist z w = Metric.infDist z (vline a) := by
  exact sinh_infDist_vline_aux z a

/-- Block distance in the grid `ℤ²`, the Cayley graph distance for generators (1, 0) and (0, 1). -/
def l1 (p q : ℤ × ℤ) : ℤ := |p.1 - q.1| + |p.2 - q.2|

/-- The bottom street of the grid triangle, from (0, 0) to (n, 0). -/
def gridBottom (n : ℕ) : Finset (ℤ × ℤ) := (Finset.range (n + 1)).image fun k : ℕ => ((k : ℤ), 0)

/-- The left street of the grid triangle, from (0, 0) to (0, n). -/
def gridLeft (n : ℕ) : Finset (ℤ × ℤ) := (Finset.range (n + 1)).image fun k : ℕ => (0, (k : ℤ))

/-- The staircase from (n, 0) to (0, n): the dots (n − j, j) and (n − j, j + 1), a shortest path
for the block distance. -/
def gridStair (n : ℕ) : Finset (ℤ × ℤ) :=
  (Finset.range (n + 1)).image (fun j : ℕ => ((n : ℤ) - j, (j : ℤ))) ∪
    (Finset.range n).image (fun j : ℕ => ((n : ℤ) - j, (j : ℤ) + 1))

/-- The grid has no δ. For even `n`, the grid triangle with corners (0, 0), (n, 0), (0, n) and
the staircase as third side has slimness exactly `n / 2`: every dot on each side is within `n / 2`
blocks of the other two sides, and the staircase dot (n/2, n/2) is `n / 2` blocks from both of
them. Since `n / 2` grows without bound, no single δ makes every triangle in `ℤ²` δ-slim. -/
theorem grid_triangle_slimness_eq_half (n : ℕ) (hn : Even n) :
    (∀ p ∈ gridBottom n, ∃ q ∈ gridStair n ∪ gridLeft n, l1 p q ≤ ((n / 2 : ℕ) : ℤ)) ∧
      (∀ p ∈ gridStair n, ∃ q ∈ gridBottom n ∪ gridLeft n, l1 p q ≤ ((n / 2 : ℕ) : ℤ)) ∧
      (∀ p ∈ gridLeft n, ∃ q ∈ gridBottom n ∪ gridStair n, l1 p q ≤ ((n / 2 : ℕ) : ℤ)) ∧
      ∃ p ∈ gridStair n, ∀ q ∈ gridBottom n ∪ gridLeft n, ((n / 2 : ℕ) : ℤ) ≤ l1 p q := by
  obtain ⟨m, rfl⟩ := hn
  have hm : (m + m) / 2 = m := by omega
  rw [hm]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro p hp
    simp only [gridBottom, Finset.mem_image, Finset.mem_range] at hp
    obtain ⟨k, hk, rfl⟩ := hp
    by_cases h : k ≤ m
    · refine ⟨(0, ((0 : ℕ) : ℤ)), Finset.mem_union_right _
        (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
      simp only [l1, abs_eq_max_neg]; push_cast; omega
    · refine ⟨(((m + m : ℕ) : ℤ) - ((0 : ℕ) : ℤ), ((0 : ℕ) : ℤ)), Finset.mem_union_left _
        (Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega)))), ?_⟩
      simp only [l1, abs_eq_max_neg]; push_cast; omega
  · intro p hp
    simp only [gridStair, Finset.mem_union, Finset.mem_image, Finset.mem_range] at hp
    rcases hp with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩
    · by_cases h : j ≤ m
      · refine ⟨(((m + m - j : ℕ) : ℤ), 0), Finset.mem_union_left _
          (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
        simp only [l1, abs_eq_max_neg]; push_cast [Nat.cast_sub (show j ≤ m + m by omega)]; omega
      · refine ⟨(0, ((j : ℕ) : ℤ)), Finset.mem_union_right _
          (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
        simp only [l1, abs_eq_max_neg]; push_cast; omega
    · by_cases h : j + 1 ≤ m
      · refine ⟨(((m + m - j : ℕ) : ℤ), 0), Finset.mem_union_left _
          (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
        simp only [l1, abs_eq_max_neg]; push_cast [Nat.cast_sub (show j ≤ m + m by omega)]; omega
      · refine ⟨(0, ((j + 1 : ℕ) : ℤ)), Finset.mem_union_right _
          (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
        simp only [l1, abs_eq_max_neg]; push_cast; omega
  · intro p hp
    simp only [gridLeft, Finset.mem_image, Finset.mem_range] at hp
    obtain ⟨k, hk, rfl⟩ := hp
    by_cases h : k ≤ m
    · refine ⟨(((0 : ℕ) : ℤ), 0), Finset.mem_union_left _
        (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
      simp only [l1, abs_eq_max_neg]; push_cast; omega
    · refine ⟨(((m + m : ℕ) : ℤ) - ((m + m : ℕ) : ℤ), ((m + m : ℕ) : ℤ)), Finset.mem_union_right _
        (Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega)))), ?_⟩
      simp only [l1, abs_eq_max_neg]; push_cast; omega
  · refine ⟨(((m + m : ℕ) : ℤ) - ((m : ℕ) : ℤ), ((m : ℕ) : ℤ)), Finset.mem_union_left _
      (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), ?_⟩
    intro q hq
    simp only [gridBottom, gridLeft, Finset.mem_union, Finset.mem_image, Finset.mem_range] at hq
    rcases hq with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩ <;>
      · simp only [l1, abs_eq_max_neg]; push_cast; omega

-- The card's n = 8 triangle: the staircase corner (4, 4) is 4 blocks from the bottom and left streets.
example : (4, 4) ∈ gridStair 8 := by decide
example : ∀ q ∈ gridBottom 8 ∪ gridLeft 8, 4 ≤ l1 (4, 4) q := by decide
example : ∀ p ∈ gridStair 8, ∃ q ∈ gridBottom 8 ∪ gridLeft 8, l1 p q ≤ 4 := by decide
-- The card's n = 2 triangle is only 1 block fat.
example : ∀ q ∈ gridBottom 2 ∪ gridLeft 2, 1 ≤ l1 (1, 1) q := by decide
example : ∀ p ∈ gridStair 2, ∃ q ∈ gridBottom 2 ∪ gridLeft 2, l1 p q ≤ 1 := by decide

#print axioms cosh_dist_coord
#print axioms dist_le_iff_cosh
#print axioms vline_nonempty
#print axioms sinh_infDist_vline_aux
#print axioms infDist_vline_le
#print axioms arsinh_le_infDist_vline
#print axioms infDist_semicircle_le
#print axioms log_one_add_sqrt_two
#print axioms ideal_triangle_slimness_eq_log_one_add_sqrt_two
#print axioms sinh_infDist_vline
#print axioms grid_triangle_slimness_eq_half

end HyperbolicGroupsAndThinTriangles
