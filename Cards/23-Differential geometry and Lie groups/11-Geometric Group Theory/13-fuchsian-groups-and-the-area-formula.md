# Fuchsian groups: discrete groups of hyperbolic motions, their fundamental polygons, and the area 2 pi (2g - 2 + sum (1 - 1/m_i)) of a quotient surface of finite area

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Fuchsian groups

---

## General Overview

The modular group SL(2, ℤ) is the set of 2 by 2 tables (matrices) of whole numbers with determinant 1. Two of them generate it: the flip $`S`$ = `[[0, -1], [1, 0]]` and the shift $`T`$ = `[[1, 1], [0, 1]]`. Each table moves the hyperbolic plane, as in [SL(2, R) and the hyperbolic plane](../10-Lie%20and%20Topological%20Groups%20in%20Depth/05-sl2r-and-the-upper-half-plane.md). Copies of one small region, moved by every table in the group, cover the plane with no gaps and no overlaps, like floor tiles.

That one tile is the region above the unit circle between real parts −1/2 and 1/2. Its hyperbolic area is $`\pi/3`$ = 1.047198. A theorem predicts this number from three facts about the group alone: the folded-up plane is a sphere (genus 0), it has one corner where the plane folds in half, one where it folds in thirds, and one point at infinity. The prediction is $`2\pi(-2 + 1/2 + 2/3 + 1) = \pi/3`$.

The same theorem answers a question about symmetry. A closed surface with three handles (genus 3) can carry at most 168 symmetries. Here a symmetry keeps the surface's shape and does not mirror it: it preserves orientation. The reason is that no folded-up hyperbolic surface has area below $`\pi/21`$ = 0.149600, and a genus-3 surface has area $`8\pi`$. Klein's quartic curve has exactly 168.

**A discrete group of motions of the hyperbolic plane tiles the plane by one polygon; gluing the polygon's paired sides gives a surface of genus g with cone points of orders m_i and s cusps, and Gauss-Bonnet makes its area exactly 2π(2g − 2 + Σ(1 − 1/m_i) + s), whose smallest positive value π/21 caps the symmetries of a genus-g surface at 84(g − 1).**

**What kind of fact this is:** theorems. The area formula and the Hurwitz bound are proved on this card in Why it works, from Gauss-Bonnet. Three results are stated with a source and not proved here: that a discrete group's Dirichlet polygon is a tile of the plane (Katok, chapter 3); Poincaré's polygon theorem, that side pairings whose vertex cycles add to $`2\pi/m`$ generate a discrete group with the polygon as its tile, defined by the rules the cycles give; and that every closed surface of genus 2 or more is the plane folded up by a discrete group without fixed points (the uniformization theorem of Koebe and Poincaré, 1907). The area formula is global: it needs the whole quotient, with finite area.

### The picture: the (2, 3, 7) tile

<p align="center"><img src="../figures/fuchsian-groups-and-the-area-formula.svg" alt="Left: the Poincare disc with a small regular heptagon at its centre, cut into 14 triangles by spokes, with one kite of two triangles shaded and the heptagon's sides extended as dashed arcs meeting the rim at right angles. Right: the kite enlarged, with corners A at the centre (angle 2 pi/7), B and B prime (right angles) and C (angle 2 pi/3)." width="420"></p>

Drawn to scale from the checks' `figure,` line: 150 units per 1 on the left, 800 on the right, the disc's centre at A. B sits 0.266077 from the centre and C 0.300743. The side BC is an arc of the circle with centre 2.012192 and radius 1.746115, which meets the rim at right angles, so it is a hyperbolic straight line. The shaded kite is one tile of the (2, 3, 7) group, with area $`\pi/21`$.

---

## The formula

Notation first, in words.

- $`\mathbb{H}^2`$ is the hyperbolic plane, drawn as the upper half-plane $`z = x + iy`$, $`y > 0`$, or as the Poincaré disc ([Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md)). Its curvature is −1 and its area element is $`dx\, dy / y^2`$.
- A table $`\gamma`$ = `[[a, b], [c, d]]` in SL(2, ℝ) moves $`z`$ to $`(az + b)/(cz + d)`$. The tables $`\gamma`$ and $`-\gamma`$ make the same motion.
- A **Fuchsian group** $`\Gamma`$ ("gamma") is a **discrete** subgroup of SL(2, ℝ): no sequence of different tables in it closes in on a table. Equivalently, it acts **properly discontinuously**: each orbit $`\{\gamma z\}`$ meets each bounded region in finitely many points.
- $`\Gamma\backslash\mathbb{H}^2`$, the **quotient**, is the plane folded up by $`\Gamma`$: one point for each orbit.
- The **Dirichlet polygon** about a point $`p`$ is the set of points at least as close to $`p`$ as to any image $`\gamma p`$:

```math
D_p = \{\, z \in \mathbb{H}^2 : d(z, p) \le d(z, \gamma p) \text{ for every } \gamma \in \Gamma \,\}
```

Here $`d`$ is hyperbolic distance. Each condition cuts the plane along a perpendicular bisector, which is a hyperbolic line, so $`D_p`$ is a polygon with straight sides.

- The **signature** $`(g; m_1, \dots, m_r; s)`$ lists what the quotient is. $`g`$ is its genus (number of handles; elsewhere $`g`$ is gravity or a group element). The $`m_i`$ are the orders of its **cone points**, where the plane folds round a point $`m_i`$ times. $`s`$ counts its **cusps**, thin ends that reach infinity with finite area. A cusp may be written as $`m = \infty`$.

The area formula:

```math
\mathrm{area}(\Gamma\backslash\mathbb{H}^2) = 2\pi\Big(2g - 2 + \sum_{i=1}^{r}\Big(1 - \frac{1}{m_i}\Big) + s\Big)
```

**Read it aloud:** the area of the folded surface is two pi times the bracket: twice the genus minus two, plus one minus one over the order for each cone point, plus one for each cusp.

For the modular group, $`(0; 2, 3; 1)`$: the bracket is $`-2 + 1/2 + 2/3 + 1 = 1/6`$, and the area is $`\pi/3`$ = 1.047198. For the (2, 3, 7) group, $`(0; 2, 3, 7; 0)`$: the bracket is $`1/42`$ and the area is $`\pi/21`$ = 0.149600.

The consequence for symmetry. If a finite group $`G`$ acts on a closed surface of genus $`g \ge 2`$ keeping its shape and orientation, then

```math
\lvert G\rvert \le \frac{2\pi(2g - 2)}{\pi/21} = 84(g - 1)
```

**Read it aloud:** the number of symmetries is at most the surface's area over the smallest possible area, which is eighty-four times the genus minus one.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\Gamma`$, $`\gamma`$, Γ(N) | a discrete group of tables; one of its tables; the tables congruent to $`I`$ mod N | SL(2, ℤ); Γ(2), Γ(7) | a bigger group folds more: smaller area |
| $`S`$, $`T`$, $`\mathrm{tr}`$ | the flip and the shift; the trace, sum of the diagonal | traces 0 and 2 | — |
| $`\mathbb{H}^2`$, $`z`$, $`p`$ | the hyperbolic plane; a point; the Dirichlet centre | $`p = 2i`$ | — |
| $`d`$ | hyperbolic distance | $`\cosh d(z, w) = 1 + \lvert z - w\rvert^2/(2\,\mathrm{Im}\, z\,\mathrm{Im}\, w)`$ | — |
| $`D_p`$ | Dirichlet polygon: one tile | the region above $`\lvert z\rvert = 1`$, $`\lvert x\rvert \le 1/2`$ | — |
| $`n`$, $`\theta_j`$ | number of corners (and sides) of the tile; its corner angles | 4; 0, $`\pi/3`$, $`\pi`$, $`\pi/3`$ | more corners: more area |
| $`g`$, $`\chi`$ | genus of the quotient; Euler characteristic $`2 - 2g`$ | 0; 2 | each handle adds $`4\pi`$ |
| $`m_i`$, $`r`$ | orders of the cone points; how many | 2 and 3; $`r = 2`$ | a larger order adds area, at most $`2\pi`$ each |
| $`s`$ | number of cusps | 1 | each cusp adds $`2\pi`$ |
| $`G`$, $`\lvert G\rvert`$; $`x`$, $`y`$ | a finite group of symmetries of a closed surface; its size; two generators | PSL(2, 7) on genus 3; 168; orders 2 and 3 | capped by $`84(g - 1)`$ |
| $`Y`$, $`K`$ | a closed surface of genus 2 or more; the discrete group without fixed points that folds the plane into it | Klein's quartic | — |
| $`X`$, $`N(X)`$, $`\ell`$ | a size cap; the count of tables with $`a^2 + b^2 + c^2 + d^2 \le X`$; a ball's radius | $`X = 30000`$, $`N = 180020`$ | more tables, closer to $`\pi/3`$ each |

### When it holds

- **The group is discrete.** The shifts by $`m + n\sqrt 2`$ form a group whose shifts get as small as 0.005051 and smaller. Orbits pile up, no tile exists, and there is no area to compute.
- **The quotient has finite area.** A group with an infinite-area quotient, such as a Schottky group ([Kleinian and Schottky groups](14-kleinian-and-schottky-groups.md)), has a tile with sides that run off to the rim. The bracket then has no meaning.
- **Motions only, no mirrors.** Reflections reverse orientation and are not in SL(2, ℝ). A reflection group, as in [Coxeter groups](11-coxeter-groups.md), has a tile half the size of its motion subgroup's. For the same reason the Hurwitz bound counts only symmetries that keep orientation; with mirror images allowed, the cap doubles.
- **The Dirichlet centre is fixed by nothing but ±I.** Take $`p = i`$, which $`S`$ fixes. Then $`d(z, i) = d(z, S i)`$ for every $`z`$, and that bisector is the whole plane. The code uses $`p = 2i`$.
- **Genus 2 or more, for the Hurwitz bound.** At genus 1 the bound reads $`84(1 - 1) = 0`$, yet a torus has infinitely many shape-keeping shifts. A flat torus is not hyperbolic.

---

## Why it works

### Step 0: one tile, two ways to read its area

The copies $`\gamma D_p`$ tile the plane. So the folded surface has exactly the area of one tile. That area can be read in two ways. Gauss-Bonnet reads it from the tile's corner angles. Topology reads the genus from how the tile's sides glue. The area formula is the two readings set equal.

### Step 1: a discrete group has a tile

The set of tables in Γ that move $`p`$ less than a given distance is finite, by discreteness. So each orbit $`\Gamma z`$ has a point nearest to $`p`$, and that point lies in $`D_p`$. Two copies $`D_p`$ and $`\gamma D_p`$ meet only along their edges. This is the theorem that $`D_p`$ is a **fundamental domain** (Katok, chapter 3).

For integer tables discreteness is free. Two different whole-number tables differ by at least 1 in some entry. Among the 116 tables with entries from −3 to 3, the least squared distance from $`\pm I`$ is 1.

For SL(2, ℤ) with $`p = 2i`$, two bisectors do most of the work. The shift sends $`2i`$ to $`1 + 2i`$, and their bisector is the line $`x = 1/2`$. The flip sends $`2i`$ to $`i/2`$, and their bisector is the circle $`\lvert z\rvert = 1`$. The check tests every small table that moves $`2i`$, at 26200 grid points. 10654 lie in $`D_{2i}`$, and 0 disagree with the region above the circle between $`x = -1/2`$ and $`x = 1/2`$. This is the region of [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md), Step 0.

### Step 2: sides pair up, corners form cycles

Every side of $`D_p`$ lies on a bisector between $`p`$ and some $`\gamma p`$. The table $`\gamma^{-1}`$ carries that side onto another side. So the sides come in **pairs**, each glued by one table. For the modular tile, $`T`$ glues the left side to the right side. $`S`$ folds the bottom arc in half at $`i`$, gluing its left half to its right half.

Gluing paired sides also glues corners. The corners that become one point form a **vertex cycle**. For the modular tile, with corners in order $`\infty`$, $`-1/2 + (\sqrt 3/2)i`$, $`i`$, $`1/2 + (\sqrt 3/2)i`$, the cycles are $`\{\infty\}`$, the two side corners together, and $`\{i\}`$.

### Step 3: each cycle's angles add to 2π/m

Around a glued corner $`v`$, the copies of the tile fit round like slices. The tables fixing $`v`$ form a cyclic group of some order $`m`$ (counted as motions, so $`\pm I`$ is one). One full turn round $`v`$ passes through the cycle's corners $`m`$ times. So

```math
\theta_{\text{cycle}} = \frac{2\pi}{m}
```

**Read it aloud:** the angles of one vertex cycle add to a full turn divided by the order of the rotation that fixes it.

A cycle with $`m = 1`$ is an ordinary point of the surface. A corner at infinity has angle 0 and is a cusp.

For the modular tile: the two side corners have $`\pi/3`$ each, adding to $`2\pi/3`$, so $`m = 3`$. The corner at $`i`$ has angle $`\pi`$, so $`m = 2`$. The trace confirms both. $`S`$ has trace 0 and turns by 3.141593 rad (180°), order 2 as a motion. $`ST`$ = `[[0, -1], [1, 1]]` has trace 1 and turns by 2.094395 rad (120°), order 3. In SL(2, ℤ) the tables have orders 4 and 6, the Z/4 and Z/6 of [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md); $`-I`$ moves nothing, which halves them.

### Step 4: Euler's count gives the genus

Glue the tile and fill in each cusp with one point. The result is a closed surface cut into one face, $`n/2`$ edges and one vertex per cycle. By [Closed surfaces classified](../../17-Topology/03-Surfaces%20and%20Manifolds/02-surfaces-and-the-classification-theorem.md),

```math
2 - 2g = \#\text{cycles} - \frac{n}{2} + 1
```

**Read it aloud:** two minus twice the genus is the number of vertex cycles, minus half the number of sides, plus the one face.

The modular tile: 3 cycles, 4 sides, so $`2 - 2g = 3 - 2 + 1 = 2`$ and $`g = 0`$. A sphere.

### Step 5: Gauss-Bonnet, and the two readings set equal

On a surface of curvature −1, [Gauss-Bonnet](../02-Surfaces/10-gauss-bonnet-theorem.md) for a polygon with straight sides and corner angles $`\theta_j`$ gives

```math
\mathrm{area}(D_p) = (n - 2)\pi - (\theta_1 + \dots + \theta_n)
```

**Read it aloud:** the area is the angle sum of a flat polygon with as many corners, minus the actual angle sum.

Sort the corners by cycle and use Steps 3 and 4. The $`n`$ and the ordinary cycles cancel, and the bracket remains.

<details>
<summary>Detailed proof: from the angle sum to the bracket</summary>

Let the cycles be $`r`$ cone cycles of orders $`m_i`$, $`s`$ cusp cycles and $`t`$ ordinary cycles. By Step 3 the angles add to

$`\displaystyle \theta_1 + \dots + \theta_n = \sum_{i=1}^{r} \frac{2\pi}{m_i} + 0 \cdot s + 2\pi t`$

By Step 4, with $`r + s + t`$ cycles,

$`\displaystyle \frac{n}{2} = r + s + t - 1 + 2g`$

So $`(n - 2)\pi = 2\pi(n/2 - 1) = 2\pi(2g - 2 + r + s + t)`$. Subtract the angle sum:

$`\displaystyle \mathrm{area} = 2\pi\Big(2g - 2 + r + s + t - \sum_{i=1}^{r} \frac{1}{m_i} - t\Big) = 2\pi\Big(2g - 2 + \sum_{i=1}^{r}\Big(1 - \frac{1}{m_i}\Big) + s\Big)`$

The ordinary cycles $`t`$ cancel. That is why the formula does not depend on which tile was drawn.

</details>

The modular tile: $`(4 - 2)\pi - 5\pi/3 = \pi/3`$. The formula: $`2\pi \cdot 1/6 = \pi/3`$.

### Step 6: the smallest bracket is 1/42

The area is positive, so the bracket is positive. How small can it get?

- Genus 2 or more: the bracket is at least 2.
- Genus 1: it needs at least one cone point or cusp, and each adds at least 1/2.
- Genus 0: the terms $`1 - 1/m_i`$ and the cusps must add to more than 2. Each term is at least 1/2, so five or more terms give at least 1/2. With three or four terms the margin over 2 can be small, and the search below finds it.
- With exactly three cone points, the bracket is $`1 - 1/m_1 - 1/m_2 - 1/m_3`$. The smallest positive values are at $`(2, 3, 7)`$: 1/42, then $`(2, 3, 8)`$: 1/24, then $`(2, 4, 5)`$: 1/20.

The code checks this by brute force over all signatures with genus up to 2, up to four entries and orders up to 43. The least positive bracket is 1/42, at $`(0; 2, 3, 7)`$. Outside that box the bracket is larger: an order above 43 in $`(2, 3, m)`$ gives $`1/6 - 1/m`$, already above 1/42, and the cases above cover more terms or more genus.

### Step 7: Hurwitz's bound

Let $`G`$ act on a closed surface $`Y`$ of genus $`g \ge 2`$, keeping its shape and orientation, so that its lifts are motions in SL(2, ℝ). By uniformization $`Y`$ is $`K\backslash\mathbb{H}^2`$ for a discrete group $`K`$ with no fixed points, and its area is $`2\pi(2g - 2)`$. The symmetries lift to a bigger discrete group $`\Gamma`$ containing $`K`$, with $`\Gamma/K = G`$ ([Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md)). One tile of $`K`$ is made of $`\lvert G\rvert`$ tiles of $`\Gamma`$, so

```math
2\pi(2g - 2) = \lvert G\rvert \cdot \mathrm{area}(\Gamma\backslash\mathbb{H}^2) \ge \lvert G\rvert \cdot \frac{\pi}{21}
```

**Read it aloud:** the surface's area is the number of symmetries times the area of the folded-up surface, which is at least pi over twenty-one.

So $`\lvert G\rvert \le 84(g - 1)`$, with equality exactly when $`\Gamma`$ is the (2, 3, 7) group.

**Attaining it at genus 3.** The tables $`x`$ = `[[0, 6], [1, 0]]` and $`y`$ = `[[0, 6], [1, 1]]`, read mod 7, are $`S`$ and $`ST`$. In PSL(2, 7) (tables mod 7 of determinant 1, with $`\pm`$ identified) they have orders 2 and 3, and $`xy`$ has order 7. They generate all 168 elements. Copies of the kite tile the plane, as the triangles do in [Coxeter groups](11-coxeter-groups.md), so by Poincaré's polygon theorem the (2, 3, 7) group is discrete and is defined by exactly the rules $`x^2 = y^3 = (xy)^7 = 1`$, as motions. So it maps onto a group of 168 elements. The kernel $`K`$ has no turns: every turn in the (2, 3, 7) group turns about a corner of some copy of the kite, so it is a conjugate of a power of $`x`$, $`y`$ or $`xy`$, and these keep their full orders 2, 3 and 7 in PSL(2, 7). So $`K`$ fixes no point and is a surface group. Its surface has area $`168 \times \pi/21 = 8\pi`$, so $`2g - 2 = 4`$ and $`g = 3`$. This is Klein's quartic, with $`84(3 - 1) = 168`$ symmetries.

---

## Worked numbers, by hand

The (2, 3, 7) tile is two triangles with angles $`\pi/7`$, $`\pi/2`$, $`\pi/3`$, glued along a side. The kite has corners A, B, C, B′.

| Step | Arithmetic | Value |
| --- | --- | --- |
| kite angles | A: $`2 \times \pi/7`$; B, B′: $`\pi/2`$; C: $`2 \times \pi/3`$ | $`2\pi/7`$, $`\pi/2`$, $`2\pi/3`$, $`\pi/2`$ |
| angle sum | $`2/7 + 1/2 + 2/3 + 1/2`$ | $`41\pi/21`$ |
| Gauss-Bonnet | $`(4 - 2)\pi - 41\pi/21`$ | $`\pi/21`$ |
| side pairings | turn about A glues AB to AB′; turn about C glues CB to CB′ | 2 pairs |
| cycles | {A}, {B, B′}, {C} | 3 cycles |
| cone orders | $`2\pi / (2\pi/7)`$; $`2\pi/\pi`$; $`2\pi/(2\pi/3)`$ | 7, 2, 3 |
| genus | $`2 - 2g = 3 - 2 + 1`$ | 0 |
| bracket | $`-2 + 1/2 + 2/3 + 6/7`$ | 1/42 |
| area | $`2\pi \times 1/42`$ | **$`\pi/21`$ = 0.149600** |
| genus 3 | $`8\pi / (\pi/21)`$ | at most 168 symmetries |

So no hyperbolic surface, folded or not, has less area than this kite, and Klein's quartic is tiled by exactly 168 of them.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop discreteness: allow shifts by $`m + n\sqrt 2`$ | shifts of 0.029437, then 0.005051, closing in on 0 | no tile, no quotient surface, no area |
| Drop the cusp term for the modular group | $`-5\pi/3`$ = −5.235988 | a negative area: the cusp's $`2\pi`$ is missing |
| Read one corner's angle $`\pi/3`$ as the cone angle | order 6, area $`2\pi/3`$ = 2.094395 | the cone angle is the whole cycle's sum, $`2\pi/3`$, order 3 |
| Apply Hurwitz at genus 1 | $`84(1 - 1) = 0`$ | a torus is flat, not hyperbolic; it has infinitely many shifts |

---

## Code, from first principles, and it actually runs

The code first runs the proof on each tile. It reads the tile's side pairings, finds the vertex cycles, cone orders, cusps and genus, and checks Gauss-Bonnet on the angles against the signature formula, in exact fractions. That checks the bookkeeping, not the area: by the fold's algebra the two agree for any angles whose cycles give whole orders. The area itself comes by two independent roads. Road one integrates the area element: $`dx\, dy/y^2`$ over the modular tile, and $`4\, dA/(1 - \lvert z\rvert^2)^2`$ over the triangles in the disc, each at two step sizes. Road two counts the tables of SL(2, ℤ) in a big ball and divides the ball's area by the count. It also builds the Dirichlet polygon point by point, searches every small signature for the least area, and builds PSL(2, 7) to reach 168.

### Python

```python
# Fuchsian groups and the area formula -- the check behind the card.  Standard library only.
# Roads to each area: the signature formula, Gauss-Bonnet on the angles, an integral, a count of tiles.
import math
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr

def f6(x): return f"{x:.6f}"
def pi_str(q): return f"pi*{q} = {f6(math.pi * q)}"

# ---- 1. discreteness: integer tables cannot come close to I; translations by m + n*sqrt2 can ----
small = [(a, b, c, d) for a in range(-3, 4) for b in range(-3, 4) for c in range(-3, 4) for d in range(-3, 4)
         if a * d - b * c == 1 and (a, b, c, d) not in ((1, 0, 0, 1), (-1, 0, 0, -1))]
gap = min(min((a - 1) ** 2 + b * b + c * c + (d - 1) ** 2, (a + 1) ** 2 + b * b + c * c + (d + 1) ** 2) for a, b, c, d in small)
print("SL(2,Z): elements with entries in -3..3:", len(small) + 2, " least squared distance from +-I:", gap)
assert gap == 1
def least_shift(N): return min(abs(m + n * math.sqrt(2)) for n in range(1, N + 1) for m in range(-2 * N, 2 * N))
s12, s70 = least_shift(12), least_shift(70); print("<T, T_sqrt2>: least nonzero shift, |n| <= 12:", f6(s12), " |n| <= 70:", f6(s70))
assert s70 < s12 / 5
for name, tr in (("S", 0), ("ST", 1)):
    print(f"trace {name} = {tr}: elliptic, turn {f6(2 * math.acos(tr / 2))} rad, order {round(math.pi / math.acos(tr / 2))} in PSL")

# ---- 2. the Dirichlet polygon of SL(2,Z) about p = 2i is the region F: |x| <= 1/2, |z| >= 1 ----
def cosh_d(z, w): return 1 + abs(z - w) ** 2 / (2 * z.imag * w.imag)
def act(g, z): return (g[0] * z + g[1]) / (g[2] * z + g[3])
p = 2j
gens = [g for g in small if abs(act(g, p) - p) > 1e-9]
pts = inside = bad = 0
for i in range(131):
    for j in range(200):
        z = complex(-0.9 + i * 0.0139, 0.25 + j * 0.0137)
        in_d = all(cosh_d(z, p) <= cosh_d(z, act(g, p)) for g in gens)
        in_f = abs(z.real) <= 0.5 and abs(z) >= 1
        pts += 1; inside += in_d; bad += in_d != in_f
print("Dirichlet test:", pts, "grid points,", inside, "in the polygon,", bad, "disagree with F")
assert bad == 0 and inside > 1000

# ---- 3. reading a polygon: side pairings -> vertex cycles -> cone orders, cusps, genus ----
def read(name, angles, pairs):
    n = len(angles); up = list(range(n))
    def root(v):
        while up[v] != v: v = up[v]
        return v
    for i, j in pairs:                      # side i (v_i -> v_i+1) glued to side j, reversed
        up[root(i)] = root((j + 1) % n); up[root((i + 1) % n)] = root(j)
    cyc = {}
    for v in range(n): cyc.setdefault(root(v), []).append(v)
    orders, cusps, chi_terms = [], 0, Fr(0)
    for vs in cyc.values():
        s = sum(angles[v] for v in vs)      # angle sum of the cycle, in units of pi
        if s == 0: cusps += 1; chi_terms += 1
        else: m = Fr(2) / s; assert m.denominator == 1; orders += [m.numerator] if m > 1 else []; chi_terms += 1 - 1 / m
    genus = (2 - (len(cyc) - n // 2 + 1)) // 2
    gb = Fr(n - 2) - sum(angles)            # Gauss-Bonnet, K = -1: area = (n - 2) pi - angles
    formula = 2 * (2 * genus - 2 + chi_terms)
    print(f"{name}: {n} sides, cycles {sorted(cyc.values())}, cone orders {sorted(orders)}, cusps {cusps}, genus {genus}")
    print(f"  angle sum pi*{sum(angles)}, bracket {formula / 2}; area by Gauss-Bonnet {pi_str(gb)}; by the formula {pi_str(formula)}")
    assert gb == formula
    return gb
a_mod = read("modular F", [Fr(0), Fr(1, 3), Fr(1), Fr(1, 3)], [(0, 3), (1, 2)])
a_kite = read("(2,3,7) kite", [Fr(2, 7), Fr(1, 2), Fr(2, 3), Fr(1, 2)], [(0, 3), (1, 2)])
a_oct = read("genus-2 octagon", [Fr(1, 4)] * 8, [(0, 2), (1, 3), (4, 6), (5, 7)])

# ---- 4. the same areas by integrating dx dy / y^2 (half-plane) and 4 dA / (1 - |z|^2)^2 (disc) ----
def simpson(f, a, b, n):
    h = (b - a) / n
    return h / 3 * sum((1 if k in (0, n) else 4 if k % 2 else 2) * f(a + k * h) for k in range(n + 1))
for n in (4, 40):
    print(f"F by integral of 1/sqrt(1 - x^2), {n} steps:", f6(simpson(lambda x: 1 / math.sqrt(1 - x * x), -0.5, 0.5, n)))
def triangle(A, C, n):  # angle A at 0, right angle on the real axis, angle C on the ray at angle A
    rB = math.tanh(math.acosh(math.cos(C) / math.sin(A)) / 2)
    c0 = (1 + rB * rB) / (2 * rB); R0 = math.sqrt(c0 * c0 - 1)
    rho = lambda t: c0 * math.cos(t) - math.sqrt((c0 * math.cos(t)) ** 2 - 1)
    area = simpson(lambda t: 2 * rho(t) ** 2 / (1 - rho(t) ** 2), 0, A, n)
    Cz = rho(A) * complex(math.cos(A), math.sin(A)); t = 1j * (Cz - c0)
    t = t if (t * complex(math.cos(A), -math.sin(A))).imag < 0 else -t
    u = -Cz / abs(Cz); ang = math.acos((u.real * t.real + u.imag * t.imag) / abs(t))
    return area, ang, rB, abs(Cz), c0, R0
for n in (20, 400):
    k, angC = triangle(math.pi / 7, math.pi / 3, n)[:2]
    o = triangle(math.pi / 8, math.pi / 8, n)[0]
    print(f"{n} steps: kite = 2 triangles {f6(2 * k)}, octagon = 16 triangles {f6(16 * o)}, angle at C {f6(math.degrees(angC))} deg")
assert abs(2 * k - math.pi * a_kite) < 1e-8 and abs(16 * o - math.pi * a_oct) < 1e-6 and abs(angC - math.pi / 3) < 1e-9
_, _, rB, rC, c0, R0 = triangle(math.pi / 7, math.pi / 3, 200)
print("figure, rB", f6(rB), "rC", f6(rC), "arc centre", f6(c0), "arc radius", f6(R0))

# ---- 5. counting tiles: #{g in SL(2,Z): a^2+b^2+c^2+d^2 <= X} against the ball's area 2 pi (X/2 - 1) ----
def egcd(a, c):  # (u, v) with a u + c v = gcd(a, c)
    if c == 0: return (1 if a > 0 else -1), 0
    u, v = egcd(c, a % c); return v, u - (a // c) * v
def count(X):
    tot = 0
    for a in range(-math.isqrt(X), math.isqrt(X) + 1):
        for c in range(-math.isqrt(X - a * a), math.isqrt(X - a * a) + 1):
            if math.gcd(a, c) != 1: continue
            d0, b0 = egcd(a, c); b0 = -b0           # a d0 - b0 c = 1
            q = a * a + c * c; k0 = -((a * b0 + c * d0) // q)
            for sgn in (1, -1):
                k = k0 if sgn == 1 else k0 - 1
                while (b0 + k * a) ** 2 + (d0 + k * c) ** 2 + q <= X: tot += 1; k += sgn
    return tot
for X in (3000, 30000):
    N = count(X)
    print(f"X = {X}: {N} elements; area per tile 2 pi (X - 2) / N = {f6(2 * math.pi * (X - 2) / N)}")
assert abs(2 * math.pi * (X - 2) / N - math.pi / 3) < 0.001

# ---- 6. Hurwitz: the least positive 2g - 2 + sum(1 - 1/m) over signatures (0 = cusp) ----
sigs = [(2 * g - 2 + sum(Fr(1) if m == 0 else 1 - Fr(1, m) for m in t), g, t)
        for g in range(3) for r in range(5) for t in cwr(list(range(2, 44)) + [0], r)]
best = []
for v, g, t in sorted((s for s in sigs if s[0] > 0), key=lambda s: s[0]):
    if not best or v != best[-1][0]: best.append((v, g, t))
for v, g, t in best[:3]:
    print(f"signature ({g}; {', '.join('inf' if m == 0 else str(m) for m in t)}): bracket {v}, area {pi_str(2 * v)}")
assert best[0][0] == Fr(1, 42) and (best[0][1], best[0][2]) == (0, (2, 3, 7))
print("Hurwitz bound 84(g-1) for g = 2, 3, 7:", [84 * (g - 1) for g in (2, 3, 7)], "; genus 3: area 8 pi / (pi/21) =", 2 * (2 * 3 - 2) / a_kite)

# ---- 7. Klein's quartic: PSL(2,7) is a (2,3,7) quotient of order 168; Gamma(7) has 24 cusps, genus 3 ----
def mul(x, y): return tuple(sum(x[2 * i + k] * y[2 * k + j] for k in range(2)) % 7 for i in range(2) for j in range(2))
def norm(x): return min(x, tuple((-e) % 7 for e in x))
sl = [x for x in ((a, b, c, d) for a in range(7) for b in range(7) for c in range(7) for d in range(7)) if (x[0] * x[3] - x[1] * x[2]) % 7 == 1]
def order(x): return next(k for k in range(1, 9) if norm(power(x, k)) == (1, 0, 0, 1))
def power(x, k): return x if k == 1 else mul(power(x, k - 1), x)
x, y = (0, 6, 1, 0), (0, 6, 1, 1)
seen, todo = {(1, 0, 0, 1)}, [(1, 0, 0, 1)]
while todo:
    e = todo.pop()
    for w in (norm(mul(e, h)) for h in (x, y)):
        if w not in seen: seen.add(w); todo.append(w)
cusps7 = len({norm((u, v, 0, 0)) for u in range(7) for v in range(7) if (u, v) != (0, 0)})
g7 = (Fr(len(seen), 6) - cusps7 + 2) / 2
print(f"SL(2,7): {len(sl)} tables, PSL(2,7): {len(sl) // 2}; orders x {order(x)}, y {order(y)}, xy {order(mul(x, y))}; <x, y> has {len(seen)}")
print(f"Gamma(7): index {len(seen)}, area {pi_str(Fr(len(seen), 3))}, cusps {cusps7}, genus {g7}")
assert len(seen) == len(sl) // 2 == 84 * (3 - 1) and (order(x), order(y), order(mul(x, y))) == (2, 3, 7) and g7 == 3
gam2 = sum(1 for a in range(2) for b in range(2) for c in range(2) for d in range(2) if (a * d - b * c) % 2 == 1)
print(f"Gamma(2): index {gam2}, area {pi_str(gam2 * a_mod)}, signature (0; inf, inf, inf) gives {pi_str(Fr(2) * (-2 + 3))}")
assert gam2 * a_mod == 2 * (-2 + 3)
# ---- what breaks ----
print("drop the cusp:", pi_str(2 * (-2 + Fr(1, 2) + Fr(2, 3))), "; 1/m for 1 - 1/m:", pi_str(2 * (-2 + Fr(1, 2) + Fr(1, 3) + Fr(1, 7))))
print("one corner pi/3 read as order 6:", pi_str(2 * (-2 + Fr(1, 2) + Fr(5, 6) + 1)), "; Hurwitz at genus 1: 84(1-1) =", 84 * (1 - 1))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
SL(2,Z): elements with entries in -3..3: 116  least squared distance from +-I: 1
<T, T_sqrt2>: least nonzero shift, |n| <= 12: 0.029437  |n| <= 70: 0.005051
trace S = 0: elliptic, turn 3.141593 rad, order 2 in PSL
trace ST = 1: elliptic, turn 2.094395 rad, order 3 in PSL
Dirichlet test: 26200 grid points, 10654 in the polygon, 0 disagree with F
modular F: 4 sides, cycles [[0], [1, 3], [2]], cone orders [2, 3], cusps 1, genus 0
  angle sum pi*5/3, bracket 1/6; area by Gauss-Bonnet pi*1/3 = 1.047198; by the formula pi*1/3 = 1.047198
(2,3,7) kite: 4 sides, cycles [[0], [1, 3], [2]], cone orders [2, 3, 7], cusps 0, genus 0
  angle sum pi*41/21, bracket 1/42; area by Gauss-Bonnet pi*1/21 = 0.149600; by the formula pi*1/21 = 0.149600
genus-2 octagon: 8 sides, cycles [[0, 1, 2, 3, 4, 5, 6, 7]], cone orders [], cusps 0, genus 2
  angle sum pi*2, bracket 2; area by Gauss-Bonnet pi*4 = 12.566371; by the formula pi*4 = 12.566371
F by integral of 1/sqrt(1 - x^2), 4 steps: 1.047647
F by integral of 1/sqrt(1 - x^2), 40 steps: 1.047198
20 steps: kite = 2 triangles 0.149600, octagon = 16 triangles 12.568696, angle at C 60.000000 deg
400 steps: kite = 2 triangles 0.149600, octagon = 16 triangles 12.566371, angle at C 60.000000 deg
figure, rB 0.266077 rC 0.300743 arc centre 2.012192 arc radius 1.746115
X = 3000: 18036 elements; area per tile 2 pi (X - 2) / N = 1.044411
X = 30000: 180020 elements; area per tile 2 pi (X - 2) / N = 1.047011
signature (0; 2, 3, 7): bracket 1/42, area pi*1/21 = 0.149600
signature (0; 2, 3, 8): bracket 1/24, area pi*1/12 = 0.261799
signature (0; 2, 4, 5): bracket 1/20, area pi*1/10 = 0.314159
Hurwitz bound 84(g-1) for g = 2, 3, 7: [84, 168, 504] ; genus 3: area 8 pi / (pi/21) = 168
SL(2,7): 336 tables, PSL(2,7): 168; orders x 2, y 3, xy 7; <x, y> has 168
Gamma(7): index 168, area pi*56 = 175.929189, cusps 24, genus 3
Gamma(2): index 6, area pi*2 = 6.283185, signature (0; inf, inf, inf) gives pi*2 = 6.283185
drop the cusp: pi*-5/3 = -5.235988 ; 1/m for 1 - 1/m: pi*-43/21 = -6.432785
one corner pi/3 read as order 6: pi*2/3 = 2.094395 ; Hurwitz at genus 1: 84(1-1) = 0
ALL CHECKS PASS
```

### Rust

```rust
// Fuchsian groups and the area formula -- the check behind the card.  std only.
// Roads to each area: the signature formula, Gauss-Bonnet on the angles, an integral, a count of tiles.
use std::collections::HashSet;
use std::f64::consts::PI;
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i64, d: i64 } // a fraction n/d in lowest terms, d > 0
fn q(n: i64, d: i64) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n * b.d + b.n * a.d, a.d * b.d) }
fn mulq(a: Q, b: Q) -> Q { q(a.n * b.n, a.d * b.d) }
fn less(a: Q, b: Q) -> bool { a.n * b.d < b.n * a.d }
fn qs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn f6(x: f64) -> String { format!("{:.6}", x) }
fn pi_str(a: Q) -> String { format!("pi*{} = {}", qs(a), f6(PI * a.n as f64 / a.d as f64)) }
fn fdiv(a: i64, b: i64) -> i64 { let t = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { t - 1 } else { t } }
type C = (f64, f64); // complex numbers as (re, im)
fn cabs(z: C) -> f64 { z.0.hypot(z.1) }
fn cdiv(a: C, b: C) -> C { let m = b.0 * b.0 + b.1 * b.1; ((a.0 * b.0 + a.1 * b.1) / m, (a.1 * b.0 - a.0 * b.1) / m) }
fn cosh_d(z: C, w: C) -> f64 { let r = cabs((z.0 - w.0, z.1 - w.1)); 1.0 + r * r / (2.0 * z.1 * w.1) }
fn act(g: [i64; 4], z: C) -> C { let (a, b, c, d) = (g[0] as f64, g[1] as f64, g[2] as f64, g[3] as f64); cdiv((a * z.0 + b, a * z.1), (c * z.0 + d, c * z.1)) }
fn simpson(f: &dyn Fn(f64) -> f64, a: f64, b: f64, n: usize) -> f64 {
    let (h, mut s) = ((b - a) / n as f64, 0.0);
    for k in 0..=n { s += (if k == 0 || k == n { 1.0 } else if k % 2 == 1 { 4.0 } else { 2.0 }) * f(a + k as f64 * h); }
    h / 3.0 * s
}
// angle A at 0, right angle on the real axis, angle C on the ray at angle A
fn triangle(aa: f64, cc: f64, n: usize) -> (f64, f64, f64, f64, f64, f64) {
    let rb = ((cc.cos() / aa.sin()).acosh() / 2.0).tanh();
    let c0 = (1.0 + rb * rb) / (2.0 * rb); let r0 = (c0 * c0 - 1.0).sqrt();
    let rho = move |t: f64| c0 * t.cos() - ((c0 * t.cos()) * (c0 * t.cos()) - 1.0).sqrt();
    let area = simpson(&|t: f64| 2.0 * rho(t) * rho(t) / (1.0 - rho(t) * rho(t)), 0.0, aa, n);
    let cz = (rho(aa) * aa.cos(), rho(aa) * aa.sin()); let mut t = (-cz.1, cz.0 - c0);
    if !(t.1 * aa.cos() - t.0 * aa.sin() < 0.0) { t = (-t.0, -t.1); }
    let u = (-cz.0 / cabs(cz), -cz.1 / cabs(cz));
    (area, ((u.0 * t.0 + u.1 * t.1) / cabs(t)).acos(), rb, cabs(cz), c0, r0)
}
// reading a polygon: side pairings -> vertex cycles -> cone orders, cusps, genus
fn read(name: &str, angles: &[Q], pairs: &[(usize, usize)]) -> Q {
    let n = angles.len(); let mut up: Vec<usize> = (0..n).collect();
    fn root(up: &Vec<usize>, mut v: usize) -> usize { while up[v] != v { v = up[v]; } v }
    for &(i, j) in pairs { // side i (v_i -> v_i+1) glued to side j, reversed
        let (a, b) = (root(&up, i), root(&up, (j + 1) % n)); up[a] = b;
        let (a, b) = (root(&up, (i + 1) % n), root(&up, j)); up[a] = b;
    }
    let (mut cyc, mut roots): (Vec<Vec<usize>>, Vec<usize>) = (Vec::new(), Vec::new());
    for v in 0..n { let r = root(&up, v); match roots.iter().position(|&x| x == r) { Some(k) => cyc[k].push(v), None => { roots.push(r); cyc.push(vec![v]); } } }
    let (mut orders, mut cusps, mut chi) = (Vec::new(), 0, q(0, 1));
    for vs in &cyc {
        let s = vs.iter().fold(q(0, 1), |acc, &v| add(acc, angles[v])); // angle sum, in units of pi
        if s.n == 0 { cusps += 1; chi = add(chi, q(1, 1)); continue; }
        let m = q(2 * s.d, s.n); assert!(m.d == 1);
        if m.n > 1 { orders.push(m.n); } chi = add(chi, add(q(1, 1), q(-1, m.n)));
    }
    let genus = (2 - (cyc.len() as i64 - n as i64 / 2 + 1)) / 2;
    let gb = angles.iter().fold(q(n as i64 - 2, 1), |acc, &a| add(acc, q(-a.n, a.d)));
    let formula = mulq(q(2, 1), add(q(2 * genus - 2, 1), chi));
    cyc.sort(); orders.sort();
    println!("{}: {} sides, cycles {:?}, cone orders {:?}, cusps {}, genus {}", name, n, cyc, orders, cusps, genus);
    println!("  angle sum pi*{}, bracket {}; area by Gauss-Bonnet {}; by the formula {}", qs(angles.iter().fold(q(0, 1), |acc, &a| add(acc, a))), qs(mulq(formula, q(1, 2))), pi_str(gb), pi_str(formula));
    assert!(gb == formula);
    gb
}
fn egcd(a: i64, c: i64) -> (i64, i64) { // (u, v) with a u + c v = gcd(a, c)
    if c == 0 { return (if a > 0 { 1 } else { -1 }, 0); }
    let (u, v) = egcd(c, a - c * fdiv(a, c)); (v, u - fdiv(a, c) * v)
}
fn count(x: i64) -> i64 {
    let (mut tot, s) = (0, (x as f64).sqrt() as i64);
    for a in -s..=s {
        let t = ((x - a * a) as f64).sqrt() as i64;
        for c in -t..=t {
            if gcd(a, c) != 1 { continue; }
            let (d0, v) = egcd(a, c); let b0 = -v; // a d0 - b0 c = 1
            let qq = a * a + c * c; let k0 = -fdiv(a * b0 + c * d0, qq);
            for sgn in [1i64, -1] {
                let mut k = if sgn == 1 { k0 } else { k0 - 1 };
                while (b0 + k * a).pow(2) + (d0 + k * c).pow(2) + qq <= x { tot += 1; k += sgn; }
            }
        }
    }
    tot
}
fn cwr(vals: &[i64], r: usize, start: usize, cur: &mut Vec<i64>, out: &mut Vec<Vec<i64>>) {
    if cur.len() == r { out.push(cur.clone()); return; }
    for i in start..vals.len() { cur.push(vals[i]); cwr(vals, r, i, cur, out); cur.pop(); }
}
type M = [i64; 4];
fn mul7(x: M, y: M) -> M { [(x[0] * y[0] + x[1] * y[2]) % 7, (x[0] * y[1] + x[1] * y[3]) % 7, (x[2] * y[0] + x[3] * y[2]) % 7, (x[2] * y[1] + x[3] * y[3]) % 7] }
fn norm(x: M) -> M { let y = [(7 - x[0]) % 7, (7 - x[1]) % 7, (7 - x[2]) % 7, (7 - x[3]) % 7]; if y < x { y } else { x } }
fn order(x: M) -> usize { let mut y = x; let mut k = 1; while norm(y) != [1, 0, 0, 1] { y = mul7(y, x); k += 1; } k }
fn main() {
    // 1. discreteness
    let mut small: Vec<M> = Vec::new();
    for a in -3..4 { for b in -3..4 { for c in -3..4 { for d in -3..4 { if a * d - b * c == 1 && [a, b, c, d] != [1, 0, 0, 1] && [a, b, c, d] != [-1, 0, 0, -1] { small.push([a, b, c, d]); } } } } }
    let gap = small.iter().map(|g| ((g[0] - 1).pow(2) + g[1] * g[1] + g[2] * g[2] + (g[3] - 1).pow(2)).min((g[0] + 1).pow(2) + g[1] * g[1] + g[2] * g[2] + (g[3] + 1).pow(2))).min().unwrap();
    println!("SL(2,Z): elements with entries in -3..3: {}  least squared distance from +-I: {}", small.len() + 2, gap);
    assert!(gap == 1);
    let least_shift = |nn: i64| { let mut b = f64::MAX; for n in 1..=nn { for m in -2 * nn..2 * nn { let v = (m as f64 + n as f64 * 2f64.sqrt()).abs(); if v < b { b = v; } } } b };
    let (s12, s70) = (least_shift(12), least_shift(70)); println!("<T, T_sqrt2>: least nonzero shift, |n| <= 12: {}  |n| <= 70: {}", f6(s12), f6(s70));
    assert!(s70 < s12 / 5.0);
    for (name, tr) in [("S", 0.0f64), ("ST", 1.0)] {
        println!("trace {} = {}: elliptic, turn {} rad, order {} in PSL", name, tr as i64, f6(2.0 * (tr / 2.0).acos()), (PI / (tr / 2.0).acos()).round() as i64);
    }
    // 2. the Dirichlet polygon about p = 2i
    let p: C = (0.0, 2.0); let gens: Vec<M> = small.iter().cloned().filter(|&g| { let w = act(g, p); cabs((w.0 - p.0, w.1 - p.1)) > 1e-9 }).collect();
    let (mut pts, mut inside, mut bad) = (0, 0, 0);
    for i in 0..131 { for j in 0..200 {
        let z: C = (-0.9 + i as f64 * 0.0139, 0.25 + j as f64 * 0.0137);
        let in_d = gens.iter().all(|&g| cosh_d(z, p) <= cosh_d(z, act(g, p)));
        let in_f = z.0.abs() <= 0.5 && cabs(z) >= 1.0;
        pts += 1; if in_d { inside += 1; } if in_d != in_f { bad += 1; }
    } }
    println!("Dirichlet test: {} grid points, {} in the polygon, {} disagree with F", pts, inside, bad);
    assert!(bad == 0 && inside > 1000);
    // 3. reading polygons; 4. integrals
    let a_mod = read("modular F", &[q(0, 1), q(1, 3), q(1, 1), q(1, 3)], &[(0, 3), (1, 2)]);
    let a_kite = read("(2,3,7) kite", &[q(2, 7), q(1, 2), q(2, 3), q(1, 2)], &[(0, 3), (1, 2)]);
    let a_oct = read("genus-2 octagon", &[q(1, 4); 8], &[(0, 2), (1, 3), (4, 6), (5, 7)]);
    for n in [4, 40] { println!("F by integral of 1/sqrt(1 - x^2), {} steps: {}", n, f6(simpson(&|x: f64| 1.0 / (1.0 - x * x).sqrt(), -0.5, 0.5, n))); }
    let (mut k, mut ang_c, mut o) = (0.0, 0.0, 0.0); for n in [20, 400] {
        let t = triangle(PI / 7.0, PI / 3.0, n); k = t.0; ang_c = t.1; o = triangle(PI / 8.0, PI / 8.0, n).0;
        println!("{} steps: kite = 2 triangles {}, octagon = 16 triangles {}, angle at C {} deg", n, f6(2.0 * k), f6(16.0 * o), f6(ang_c.to_degrees()));
    }
    assert!((2.0 * k - PI * a_kite.n as f64 / a_kite.d as f64).abs() < 1e-8 && (16.0 * o - PI * a_oct.n as f64).abs() < 1e-6 && (ang_c - PI / 3.0).abs() < 1e-9);
    let (_, _, rb, rc, c0, r0) = triangle(PI / 7.0, PI / 3.0, 200);
    println!("figure, rB {} rC {} arc centre {} arc radius {}", f6(rb), f6(rc), f6(c0), f6(r0));
    // 5. counting tiles
    let mut est = 0.0; for x in [3000i64, 30000] {
        let n = count(x); est = 2.0 * PI * (x - 2) as f64 / n as f64;
        println!("X = {}: {} elements; area per tile 2 pi (X - 2) / N = {}", x, n, f6(est));
    }
    assert!((est - PI / 3.0).abs() < 0.001);
    // 6. Hurwitz: least positive 2g - 2 + sum(1 - 1/m), 0 = cusp
    let (vals, mut sigs): (Vec<i64>, Vec<(Q, i64, Vec<i64>)>) = ((2..44).chain([0]).collect(), Vec::new());
    for g in 0..3 { for r in 0..5 {
        let mut out = Vec::new(); cwr(&vals, r, 0, &mut Vec::new(), &mut out);
        for t in out {
            let v = t.iter().fold(q(2 * g - 2, 1), |acc, &m| add(acc, if m == 0 { q(1, 1) } else { q(m - 1, m) }));
            if v.n > 0 { sigs.push((v, g, t)); }
        }
    } }
    sigs.sort_by(|a, b| if less(a.0, b.0) { std::cmp::Ordering::Less } else if less(b.0, a.0) { std::cmp::Ordering::Greater } else { std::cmp::Ordering::Equal });
    let mut best: Vec<(Q, i64, Vec<i64>)> = Vec::new(); for s in sigs { if best.is_empty() || s.0 != best[best.len() - 1].0 { best.push(s); } }
    for (v, g, t) in best.iter().take(3) {
        let ms: Vec<String> = t.iter().map(|&m| if m == 0 { "inf".to_string() } else { m.to_string() }).collect();
        println!("signature ({}; {}): bracket {}, area {}", g, ms.join(", "), qs(*v), pi_str(mulq(q(2, 1), *v)));
    }
    assert!(best[0].0 == q(1, 42) && best[0].1 == 0 && best[0].2 == vec![2, 3, 7]);
    let hb: Vec<i64> = [2, 3, 7].iter().map(|g| 84 * (g - 1)).collect();
    println!("Hurwitz bound 84(g-1) for g = 2, 3, 7: {:?} ; genus 3: area 8 pi / (pi/21) = {}", hb, qs(mulq(q(2 * (2 * 3 - 2), 1), q(a_kite.d, a_kite.n))));
    // 7. Klein's quartic
    let mut sl = 0;
    for a in 0..7i64 { for b in 0..7 { for c in 0..7 { for d in 0..7 { if (a * d - b * c).rem_euclid(7) == 1 { sl += 1; } } } } }
    let (x, y): (M, M) = ([0, 6, 1, 0], [0, 6, 1, 1]);
    let (mut seen, mut todo): (HashSet<M>, Vec<M>) = (HashSet::from([[1, 0, 0, 1]]), vec![[1, 0, 0, 1]]);
    while let Some(e) = todo.pop() { for h in [x, y] { let w = norm(mul7(e, h)); if seen.insert(w) { todo.push(w); } } }
    let mut cs: HashSet<M> = HashSet::new(); for u in 0..7 { for v in 0..7 { if (u, v) != (0, 0) { cs.insert(norm([u, v, 0, 0])); } } }
    let (idx, cusps7) = (seen.len() as i64, cs.len() as i64); let g7 = mulq(add(q(idx, 6), q(2 - cusps7, 1)), q(1, 2));
    println!("SL(2,7): {} tables, PSL(2,7): {}; orders x {}, y {}, xy {}; <x, y> has {}", sl, sl / 2, order(x), order(y), order(mul7(x, y)), idx);
    println!("Gamma(7): index {}, area {}, cusps {}, genus {}", idx, pi_str(q(idx, 3)), cusps7, qs(g7));
    assert!(idx == sl / 2 && idx == 84 * (3 - 1) && (order(x), order(y), order(mul7(x, y))) == (2, 3, 7) && g7 == q(3, 1));
    let mut gam2 = 0; for a in 0..2i64 { for b in 0..2 { for c in 0..2 { for d in 0..2 { if (a * d - b * c).rem_euclid(2) == 1 { gam2 += 1; } } } } }
    println!("Gamma(2): index {}, area {}, signature (0; inf, inf, inf) gives {}", gam2, pi_str(mulq(q(gam2, 1), a_mod)), pi_str(q(2 * (-2 + 3), 1)));
    assert!(mulq(q(gam2, 1), a_mod) == q(2 * (-2 + 3), 1));
    // what breaks
    let two = |v: Q| mulq(q(2, 1), v);
    println!("drop the cusp: {} ; 1/m for 1 - 1/m: {}", pi_str(two(add(q(-2, 1), add(q(1, 2), q(2, 3))))), pi_str(two(add(q(-2, 1), add(q(1, 2), add(q(1, 3), q(1, 7)))))));
    println!("one corner pi/3 read as order 6: {} ; Hurwitz at genus 1: 84(1-1) = {}", pi_str(two(add(q(-2, 1), add(q(1, 2), add(q(5, 6), q(1, 1)))))), 84 * (1 - 1));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
SL(2,Z): elements with entries in -3..3: 116  least squared distance from +-I: 1
<T, T_sqrt2>: least nonzero shift, |n| <= 12: 0.029437  |n| <= 70: 0.005051
trace S = 0: elliptic, turn 3.141593 rad, order 2 in PSL
trace ST = 1: elliptic, turn 2.094395 rad, order 3 in PSL
Dirichlet test: 26200 grid points, 10654 in the polygon, 0 disagree with F
modular F: 4 sides, cycles [[0], [1, 3], [2]], cone orders [2, 3], cusps 1, genus 0
  angle sum pi*5/3, bracket 1/6; area by Gauss-Bonnet pi*1/3 = 1.047198; by the formula pi*1/3 = 1.047198
(2,3,7) kite: 4 sides, cycles [[0], [1, 3], [2]], cone orders [2, 3, 7], cusps 0, genus 0
  angle sum pi*41/21, bracket 1/42; area by Gauss-Bonnet pi*1/21 = 0.149600; by the formula pi*1/21 = 0.149600
genus-2 octagon: 8 sides, cycles [[0, 1, 2, 3, 4, 5, 6, 7]], cone orders [], cusps 0, genus 2
  angle sum pi*2, bracket 2; area by Gauss-Bonnet pi*4 = 12.566371; by the formula pi*4 = 12.566371
F by integral of 1/sqrt(1 - x^2), 4 steps: 1.047647
F by integral of 1/sqrt(1 - x^2), 40 steps: 1.047198
20 steps: kite = 2 triangles 0.149600, octagon = 16 triangles 12.568696, angle at C 60.000000 deg
400 steps: kite = 2 triangles 0.149600, octagon = 16 triangles 12.566371, angle at C 60.000000 deg
figure, rB 0.266077 rC 0.300743 arc centre 2.012192 arc radius 1.746115
X = 3000: 18036 elements; area per tile 2 pi (X - 2) / N = 1.044411
X = 30000: 180020 elements; area per tile 2 pi (X - 2) / N = 1.047011
signature (0; 2, 3, 7): bracket 1/42, area pi*1/21 = 0.149600
signature (0; 2, 3, 8): bracket 1/24, area pi*1/12 = 0.261799
signature (0; 2, 4, 5): bracket 1/20, area pi*1/10 = 0.314159
Hurwitz bound 84(g-1) for g = 2, 3, 7: [84, 168, 504] ; genus 3: area 8 pi / (pi/21) = 168
SL(2,7): 336 tables, PSL(2,7): 168; orders x 2, y 3, xy 7; <x, y> has 168
Gamma(7): index 168, area pi*56 = 175.929189, cusps 24, genus 3
Gamma(2): index 6, area pi*2 = 6.283185, signature (0; inf, inf, inf) gives pi*2 = 6.283185
drop the cusp: pi*-5/3 = -5.235988 ; 1/m for 1 - 1/m: pi*-43/21 = -6.432785
one corner pi/3 read as order 6: pi*2/3 = 2.094395 ; Hurwitz at genus 1: 84(1-1) = 0
ALL CHECKS PASS
```

How to read the tile count. A ball of radius $`\ell`$ about $`i`$ has area $`2\pi(\cosh \ell - 1)`$. The table $`\gamma`$ moves $`i`$ by $`\cosh d(i, \gamma i) = (a^2 + b^2 + c^2 + d^2)/2`$. So the $`N(X)`$ tables with $`a^2 + b^2 + c^2 + d^2 \le X`$ are the tiles in a ball of area $`2\pi(X/2 - 1)`$, each counted twice for $`\pm`$. The area per tile, $`2\pi(X - 2)/N`$, is 1.044411 at $`X = 3000`$ and 1.047011 at $`X = 30000`$, closing in on $`\pi/3`$ = 1.047198. The count is approximate: tiles cut by the ball's edge make the error.

### Lean

Lean proves the exact counting behind the area formula, Step 6 and Hurwitz's bound, for every tile and signature.

- Take a tile with $`n`$ corners, each vertex cycle's angles adding to $`2\pi/m`$ (0 at a cusp), and genus $`g`$ from Euler's count. Then $`(n - 2)\pi`$ minus its angle sum is $`2\pi`$ times the bracket.
- Take any signature with every cone order at least 2 and a positive bracket. Then the bracket is at least 1/42.
- The signature $`(0; 2, 3, 7)`$ has bracket exactly 1/42.
- Suppose $`N`$ symmetries cut a closed surface of genus $`g \ge 2`$ into $`N`$ tiles of a quotient. Then $`N \le 84(g - 1)`$.
- The worked numbers also check, from the modular tile and the kite to Γ(7).
- So do the orders 2, 3 and 7 of $`x`$, $`y`$ and $`xy`$ mod 7.

The Python and Rust checks keep the geometry: discreteness, the Dirichlet tile, areas by integral and count, and PSL(2, 7)'s 168 elements.

```lean
-- Fuchsian groups: Gauss-Bonnet on a tile with cone, cusp and ordinary vertex cycles gives area 2π(2g − 2 + Σ(1 − 1/mᵢ) + s), the least positive bracket is 1/42 at (0; 2, 3, 7), and so a closed surface of genus g ≥ 2 has at most 84(g − 1) orientation-keeping symmetries.
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic

open Finset Real

namespace FuchsianArea

/-! ### How the card's objects are written here

Mathlib has no area of a quotient `Γ\ℍ²`, no Dirichlet polygon and no Gauss-Bonnet for
hyperbolic polygons, so the geometry is taken as the card's Steps 3 to 5 hand it over, and
what Lean checks is the exact part.

* A tile has `n` corners `Fin n` with angles `θ : Fin n → ℝ` (radians). Gluing paired sides
  sorts the corners into `k` vertex cycles, `cyc : Fin n → Fin k`.
* Each cycle `j` has an order `ord j : ℕ`: `0` for a cusp (angles add to 0), `1` for an
  ordinary point (angles add to `2π`), and `m ≥ 2` for a cone point of order `m` (angles add
  to `2π/m`), as in Step 3.
* Euler's count (Step 4) for one face, `n/2` edges and `k` vertices: `2 - 2g = k - n/2 + 1`.
* Gauss-Bonnet with curvature −1 (Step 5): the tile's area is `(n - 2)π - Σ θ`.
* A signature `(g; m₁, …, m_r; s)` is a genus `g : ℕ`, cone orders `m : Fin r → ℕ` with every
  `mᵢ ≥ 2`, and a number of cusps `s : ℕ`. Its bracket is `2g - 2 + Σᵢ (1 - 1/mᵢ) + s`, and
  the area formula says the quotient's area is `2π` times the bracket. -/

lemma one_div_nat_le {k m : ℕ} (hk : 0 < k) (h : k ≤ m) : (1 : ℝ) / m ≤ 1 / k :=
  one_div_le_one_div_of_le (by exact_mod_cast hk) (by exact_mod_cast h)

lemma one_div_nat_pos {m : ℕ} (hm : 2 ≤ m) : (0 : ℝ) < 1 / m := by
  have : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  positivity

lemma bracket_two (a b : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (h : (0 : ℝ) < 1 - 1 / a - 1 / b) : 1 / 6 ≤ (1 : ℝ) - 1 / a - 1 / b := by
  rcases (show a = 2 ∨ 3 ≤ a by omega) with rfl | ha3 <;>
    rcases (show b = 2 ∨ 3 ≤ b by omega) with rfl | hb3
  · norm_num at h
  · have := one_div_nat_le (by norm_num) hb3; push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha3; push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha3; have := one_div_nat_le (by norm_num) hb3
    push_cast at *; linarith

lemma bracket_four (a b c d : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) (hd : 2 ≤ d)
    (h : (0 : ℝ) < 2 - 1 / a - 1 / b - 1 / c - 1 / d) :
    1 / 6 ≤ (2 : ℝ) - 1 / a - 1 / b - 1 / c - 1 / d := by
  have h2a := one_div_nat_le (by norm_num) ha
  have h2b := one_div_nat_le (by norm_num) hb
  have h2c := one_div_nat_le (by norm_num) hc
  have h2d := one_div_nat_le (by norm_num) hd
  rcases (show a = 2 ∨ 3 ≤ a by omega) with rfl | ha3
  · rcases (show b = 2 ∨ 3 ≤ b by omega) with rfl | hb3
    · rcases (show c = 2 ∨ 3 ≤ c by omega) with rfl | hc3
      · rcases (show d = 2 ∨ 3 ≤ d by omega) with rfl | hd3
        · norm_num at h
        · have := one_div_nat_le (by norm_num) hd3; push_cast at *; linarith
      · have := one_div_nat_le (by norm_num) hc3; push_cast at *; linarith
    · have := one_div_nat_le (by norm_num) hb3; push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha3; push_cast at *; linarith

lemma bracket_three_sorted (a b c : ℕ) (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (h : (0 : ℝ) < 1 - 1 / a - 1 / b - 1 / c) : 1 / 42 ≤ (1 : ℝ) - 1 / a - 1 / b - 1 / c := by
  have hc0 := one_div_nat_pos (show 2 ≤ c by omega)
  rcases (show a = 2 ∨ a = 3 ∨ 4 ≤ a by omega) with rfl | rfl | ha4
  · rcases (show b = 2 ∨ b = 3 ∨ b = 4 ∨ 5 ≤ b by omega) with rfl | rfl | rfl | hb5
    · push_cast at *; linarith
    · rcases (show c ≤ 6 ∨ 7 ≤ c by omega) with hc6 | hc7
      · interval_cases c <;> norm_num at h
      · have := one_div_nat_le (by norm_num) hc7; push_cast at *; linarith
    · rcases (show c = 4 ∨ 5 ≤ c by omega) with rfl | hc5
      · norm_num at h
      · have := one_div_nat_le (by norm_num) hc5; push_cast at *; linarith
    · have := one_div_nat_le (by norm_num) hb5
      have := one_div_nat_le (by norm_num) (hb5.trans hbc); push_cast at *; linarith
  · rcases (show b = 3 ∨ 4 ≤ b by omega) with rfl | hb4
    · rcases (show c = 3 ∨ 4 ≤ c by omega) with rfl | hc4
      · norm_num at h
      · have := one_div_nat_le (by norm_num) hc4; push_cast at *; linarith
    · have := one_div_nat_le (by norm_num) hb4
      have := one_div_nat_le (by norm_num) (hb4.trans hbc); push_cast at *; linarith
  · have := one_div_nat_le (by norm_num) ha4
    have := one_div_nat_le (by norm_num) (ha4.trans hab)
    have := one_div_nat_le (by norm_num) ((ha4.trans hab).trans hbc); linarith

lemma bracket_three (a b c : ℕ) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (h : (0 : ℝ) < 1 - 1 / a - 1 / b - 1 / c) : 1 / 42 ≤ (1 : ℝ) - 1 / a - 1 / b - 1 / c := by
  rcases le_total a b with h1 | h1 <;> rcases le_total b c with h2 | h2 <;>
    rcases le_total a c with h3 | h3 <;>
    first
    | linarith [bracket_three_sorted a b c (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted a c b (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted b a c (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted b c a (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted c a b (by omega) (by omega) (by omega) (by linarith)]
    | linarith [bracket_three_sorted c b a (by omega) (by omega) (by omega) (by linarith)]

#print axioms one_div_nat_le
#print axioms one_div_nat_pos
#print axioms bracket_two
#print axioms bracket_four
#print axioms bracket_three_sorted
#print axioms bracket_three

/-- The area formula, from Gauss-Bonnet (Steps 3 to 5 and the detailed proof). Take a tile with
`n` corners of angles `θ`, whose corners glue into `k` vertex cycles. Each cusp cycle has
angles adding to 0, and each other cycle `j` has angles adding to `2π / ord j`, where `ord j`
is the order of the turn fixing that corner (1 for an ordinary point). If Euler's count gives
genus `g`, so that `2 - 2g = k - n/2 + 1`, then the Gauss-Bonnet area `(n - 2)π - Σ θ` equals
`2π(2g - 2 + Σ(1 - 1/mᵢ) + s)`, the sum running over the cone cycles (order at least 2) and
`s` counting the cusps. The ordinary cycles cancel. -/
theorem area_formula_from_gauss_bonnet (n k g : ℕ) (θ : Fin n → ℝ) (cyc : Fin n → Fin k)
    (ord : Fin k → ℕ)
    (hcycle : ∀ j : Fin k, (∑ v ∈ univ.filter (fun v => cyc v = j), θ v) =
      if ord j = 0 then 0 else 2 * π / ord j)
    (heuler : (2 : ℝ) - 2 * g = k - (n : ℝ) / 2 + 1) :
    ((n : ℝ) - 2) * π - ∑ v, θ v =
      2 * π * (2 * g - 2
        + ∑ j ∈ univ.filter (fun j => 2 ≤ ord j), (1 - 1 / (ord j : ℝ))
        + (univ.filter (fun j => ord j = 0)).card) := by
  have hsum : ∑ v, θ v = ∑ j, (if ord j = 0 then (0 : ℝ) else 2 * π / ord j) := by
    rw [← Finset.sum_fiberwise univ cyc θ]
    exact Finset.sum_congr rfl (fun j _ => hcycle j)
  have hterm : ∀ j, (if ord j = 0 then (0 : ℝ) else 2 * π / ord j) =
      2 * π - 2 * π * (if 2 ≤ ord j then 1 - 1 / (ord j : ℝ) else 0)
        - 2 * π * (if ord j = 0 then 1 else 0) := by
    intro j
    rcases (show ord j = 0 ∨ ord j = 1 ∨ 2 ≤ ord j by omega) with h0 | h1 | h2
    · simp [h0]
    · simp [h1]
    · have hne : ord j ≠ 0 := by omega
      have hr : (ord j : ℝ) ≠ 0 := by exact_mod_cast hne
      simp only [hne, h2, ite_false, ite_true]
      field_simp
      ring
  have e1 : ∑ j, 2 * π * (if 2 ≤ ord j then 1 - 1 / (ord j : ℝ) else 0) =
      2 * π * ∑ j ∈ univ.filter (fun j => 2 ≤ ord j), (1 - 1 / (ord j : ℝ)) := by
    rw [Finset.sum_filter, Finset.mul_sum]
  have e2 : ∑ j, 2 * π * (if ord j = 0 then (1 : ℝ) else 0) =
      2 * π * ((univ.filter (fun j => ord j = 0)).card : ℝ) := by
    rw [Finset.natCast_card_filter, Finset.mul_sum]
  rw [hsum, Finset.sum_congr rfl (fun j _ => hterm j), Finset.sum_sub_distrib,
    Finset.sum_sub_distrib, e1, e2, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  linear_combination (2 * π) * heuler

/-- The smallest positive bracket (Step 6). For every signature `(g; m₁, …, m_r; s)` with cone
orders `mᵢ ≥ 2`, if the bracket `2g - 2 + Σ(1 - 1/mᵢ) + s` is positive then it is at least
`1/42`, and the value `1/42` is attained by `(0; 2, 3, 7; 0)`. So no quotient of the
hyperbolic plane by a discrete group has area below `2π/42 = π/21`. -/
theorem least_positive_bracket (g r s : ℕ) (m : Fin r → ℕ) (hm : ∀ i, 2 ≤ m i)
    (hpos : 0 < 2 * (g : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s) :
    1 / 42 ≤ 2 * (g : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s ∧
      2 * ((0 : ℕ) : ℝ) - 2 + ∑ i : Fin 3, (1 - 1 / ((![2, 3, 7] : Fin 3 → ℕ) i : ℝ))
        + ((0 : ℕ) : ℝ) = 1 / 42 := by
  refine ⟨?_, by norm_num [Fin.sum_univ_three]⟩
  have hterm : ∀ i, (1 : ℝ) / 2 ≤ 1 - 1 / (m i : ℝ) := by
    intro i
    have := one_div_nat_le (by norm_num) (hm i)
    push_cast at this
    linarith
  by_cases hbig : 5 ≤ 4 * g + 2 * s + r
  · have hT : (r : ℝ) * (1 / 2) ≤ ∑ i, (1 - 1 / (m i : ℝ)) := by
      have := Finset.sum_le_sum (fun i (_ : i ∈ (univ : Finset (Fin r))) => hterm i)
      simpa [Finset.sum_const, Finset.card_univ, Fintype.card_fin] using this
    have h5 : (5 : ℝ) ≤ 4 * g + 2 * s + r := by exact_mod_cast hbig
    linarith
  · push Not at hbig
    rcases (show (g = 0 ∧ s = 0 ∧ r ≤ 4) ∨ (g = 0 ∧ s = 1 ∧ r ≤ 2) ∨ (g = 0 ∧ s = 2 ∧ r = 0)
        ∨ (g = 1 ∧ s = 0 ∧ r = 0) by omega) with ⟨rfl, rfl, hr⟩ | ⟨rfl, rfl, hr⟩ |
        ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
    · interval_cases r
      · simp only [Fin.sum_univ_zero, Nat.cast_zero] at hpos; linarith
      · have := one_div_nat_pos (hm 0)
        simp only [Fin.sum_univ_one, Nat.cast_zero] at hpos ⊢; linarith
      · have := one_div_nat_pos (hm 0); have := one_div_nat_pos (hm 1)
        simp only [Fin.sum_univ_two, Nat.cast_zero] at hpos ⊢; linarith
      · have := bracket_three (m 0) (m 1) (m 2) (hm 0) (hm 1) (hm 2)
          (by simp only [Fin.sum_univ_three, Nat.cast_zero] at hpos; linarith)
        simp only [Fin.sum_univ_three, Nat.cast_zero]; linarith
      · have := bracket_four (m 0) (m 1) (m 2) (m 3) (hm 0) (hm 1) (hm 2) (hm 3)
          (by simp only [Fin.sum_univ_four, Nat.cast_zero] at hpos; linarith)
        simp only [Fin.sum_univ_four, Nat.cast_zero]; linarith
    · interval_cases r
      · simp only [Fin.sum_univ_zero, Nat.cast_zero, Nat.cast_one] at hpos; linarith
      · have := one_div_nat_pos (hm 0)
        simp only [Fin.sum_univ_one, Nat.cast_zero, Nat.cast_one] at hpos ⊢; linarith
      · have := bracket_two (m 0) (m 1) (hm 0) (hm 1)
          (by simp only [Fin.sum_univ_two, Nat.cast_zero, Nat.cast_one] at hpos; linarith)
        simp only [Fin.sum_univ_two, Nat.cast_zero, Nat.cast_one]; linarith
    · simp only [Fin.sum_univ_zero, Nat.cast_zero, Nat.cast_ofNat] at hpos; norm_num at hpos
    · simp only [Fin.sum_univ_zero, Nat.cast_zero, Nat.cast_one] at hpos; norm_num at hpos

/-- Hurwitz's bound (Step 7, the counting). A closed surface of genus `g ≥ 2` has area
`2π(2g - 2)`. If `N` symmetries fold it onto a quotient of signature `(h; m₁, …, m_r; s)`
(cone orders `mᵢ ≥ 2`), so that the surface's area is `N` times the quotient's area
`2π(2h - 2 + Σ(1 - 1/mᵢ) + s)`, then `N ≤ 84(g - 1)`. -/
theorem hurwitz_bound (g : ℕ) (hg : 2 ≤ g) (N h r s : ℕ) (m : Fin r → ℕ) (hm : ∀ i, 2 ≤ m i)
    (harea : (N : ℝ) * (2 * π * (2 * (h : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s)) =
      2 * π * (2 * (g : ℝ) - 2)) :
    N ≤ 84 * (g - 1) := by
  set B : ℝ := 2 * (h : ℝ) - 2 + ∑ i, (1 - 1 / (m i : ℝ)) + s with hBdef
  have hg2 : (2 : ℝ) ≤ g := by exact_mod_cast hg
  have hπ : (2 * π) ≠ 0 := by positivity
  have hNB : (N : ℝ) * B = 2 * g - 2 := by
    apply mul_left_cancel₀ hπ
    linear_combination harea
  have hBpos : 0 < B := by
    by_contra hle
    push Not at hle
    have := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg N) hle
    linarith
  have hB42 := (least_positive_bracket h r s m hm hBpos).1
  have hmul := mul_le_mul_of_nonneg_left hB42 (Nat.cast_nonneg (α := ℝ) N)
  have hN : (N : ℝ) ≤ ((84 * (g - 1) : ℕ) : ℝ) := by
    push_cast [Nat.cast_sub (show 1 ≤ g by omega)]
    linarith
  exact_mod_cast hN

/-! ### The card's worked numbers -/

-- The modular group, signature (0; 2, 3; 1): bracket −2 + 1/2 + 2/3 + 1 = 1/6, area π/3.
example : (2 * 0 - 2 + ((1 - 1 / 2) + (1 - 1 / 3)) + 1 : ℚ) = 1 / 6 := by norm_num
-- The modular tile by Gauss-Bonnet: angles 0, π/3, π, π/3, so (4 − 2)π − 5π/3 = π/3.
example : ((4 - 2) - (0 + 1 / 3 + 1 + 1 / 3) : ℚ) = 1 / 3 := by norm_num
-- Its cycles {∞}, {two side corners}, {i}: 2 − 2g = 3 − 4/2 + 1 = 2, so g = 0.
example : (3 - 4 / 2 + 1 : ℤ) = 2 - 2 * 0 := by norm_num
-- The (2, 3, 7) group: bracket −2 + 1/2 + 2/3 + 6/7 = 1/42, area π/21.
example : (-2 + 1 / 2 + 2 / 3 + 6 / 7 : ℚ) = 1 / 42 := by norm_num
-- The kite: angles 2π/7, π/2, 2π/3, π/2 add to 41π/21, and (4 − 2)π − 41π/21 = π/21.
example : (2 / 7 + 1 / 2 + 2 / 3 + 1 / 2 : ℚ) = 41 / 21 ∧ ((4 - 2) - 41 / 21 : ℚ) = 1 / 21 := by
  norm_num
-- The next brackets: (2, 3, 8) gives 1/24 and (2, 4, 5) gives 1/20.
example : (1 - 1 / 2 - 1 / 3 - 1 / 8 : ℚ) = 1 / 24 ∧ (1 - 1 / 2 - 1 / 4 - 1 / 5 : ℚ) = 1 / 20 := by
  norm_num
-- The genus-2 octagon: eight angles π/4, area (8 − 2)π − 2π = 4π = 2π(2·2 − 2).
example : ((8 - 2) - 8 * (1 / 4) : ℚ) = 2 * (2 * 2 - 2) := by norm_num
-- Genus 3: area 8π over π/21 gives 168 = 84(3 − 1); the bound at genus 2, 3, 7.
example : (2 * (2 * 3 - 2) : ℚ) / (2 / 42) = 168 ∧ 84 * (3 - 1) = 168 := by norm_num
example : [2, 3, 7].map (fun g => 84 * (g - 1)) = [84, 168, 504] := by decide
-- Γ(7): 168 tiles of area π/3 make 56π = 2π(2·3 − 2 + 24), genus 3 with 24 cusps.
example : (168 * (1 / 3) : ℚ) = 2 * (2 * 3 - 2 + 24) := by norm_num
-- Γ(2): 6 tiles of area π/3 make 2π = 2π(−2 + 3), signature (0; ∞, ∞, ∞).
example : (6 * (1 / 3) : ℚ) = 2 * (-2 + 3) := by norm_num
-- SL(2, ℤ/2) has 6 elements, the index of Γ(2).
example : Fintype.card (Matrix.SpecialLinearGroup (Fin 2) (ZMod 2)) = 6 := by decide
-- Mod 7, x = [[0, 6], [1, 0]] and y = [[0, 6], [1, 1]] have x² = −I, y³ = −I and (xy)⁷ = −I,
-- so as motions in PSL(2, 7) they have orders 2, 3 and 7.
example : (!![0, 6; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 7)) ^ 2 = -1 := by decide
example : (!![0, 6; 1, 1] : Matrix (Fin 2) (Fin 2) (ZMod 7)) ^ 3 = -1 := by decide
example : ((!![0, 6; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 7)) * !![0, 6; 1, 1]) ^ 7 = -1 := by
  decide
-- Hurwitz at genus 1 reads 84(1 − 1) = 0.
example : 84 * (1 - 1) = 0 := by decide

#print axioms area_formula_from_gauss_bonnet
#print axioms least_positive_bracket
#print axioms hurwitz_bound

end FuchsianArea
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'FuchsianArea.one_div_nat_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.one_div_nat_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.bracket_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.bracket_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.bracket_three_sorted' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.bracket_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.area_formula_from_gauss_bonnet' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.least_positive_bracket' depends on axioms: [propext, Classical.choice, Quot.sound]
'FuchsianArea.hurwitz_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: if no cone point may have order above 6, which signature has the least area? Change `range(2, 44)` to `range(2, 7)`. Answer: $`(0; 2, 4, 5)`$, bracket 1/20, area $`\pi/10`$ = 0.314159, and the assert that expects 1/42 stops the run.
> - Guess first: replace 7 by 8 in the triangle group. Change `Fr(2, 7)` to `Fr(2, 8)` in the kite line and `math.pi / 7` to `math.pi / 8` in the two triangle lines. Answer: cone orders [2, 3, 8], area $`\pi/12`$ = 0.261799 by the angles and by the integral, and the genus-3 line reads 96. The (2, 3, 7) group stays the smallest.
> - Guess first: does a ball ten times bigger bring the tile count closer to $`\pi/3`$? Change `(3000, 30000)` to `(3000, 300000)`. Answer: 1,799,012 elements and 1.047766, off by 0.000568 against 0.000187 at $`X = 30000`$. The tiles cut by the ball's edge make an error that changes sign rather than shrinking steadily.
> - Guess first: how rough is Simpson's rule on the genus-2 octagon with only 10 steps? Change `(20, 400)` to `(10, 400)`. Answer: 12.587914 against $`4\pi`$ = 12.566371, about nine times the 20-step error, while the kite is already exact to six decimals.

---

## The usual mistake

> [!warning]
> **A corner is not a cone point; a vertex cycle is.** The modular tile has two corners of angle $`\pi/3`$. Reading one corner's angle $`\pi/3`$ as the whole cone angle gives order 6 and area $`2\pi/3`$ = 2.094395, twice the truth. The shift $`T`$ glues the two corners into one point, so their angles add to $`2\pi/3`$, and the order is 3.
>
> - **Dropping the cusp.** A cusp adds a full $`2\pi`$. Without it the modular group's area comes out at −5.235988.
> - **Writing 1/m where 1 − 1/m belongs.** For (2, 3, 7) that gives $`2\pi(-2 + 1/2 + 1/3 + 1/7)`$ = −6.432785.
> - **Counting tables, not motions.** $`S`$ has order 4 as a table but order 2 as a motion, because $`-I`$ moves nothing. The cone order is the motion's order.
> - **Reading 84(g − 1) as the symmetry count of every surface.** It is a ceiling. Genus 3 reaches it with 168; a surface of genus 3 picked at random has no symmetry but the identity.

---

## Where you meet it in real life

- **Modular curves in number theory.** The surfaces Γ(N)\ℍ² carry modular forms, and their genus comes from this formula. Γ(7) has 24 cusps and genus 3.
- **Klein's quartic.** The curve $`x^3 y + y^3 z + z^3 x = 0`$ is the genus-3 surface with 168 symmetries, the most allowed. It is tiled by 24 heptagons, three at each corner.
- **Hyperbolic codes for quantum computing.** Error-correcting codes are built on tilings of closed hyperbolic surfaces. The area formula fixes how many tiles, and so how many qubits, a surface of genus $`g`$ holds.
- **Hyperbolic lattices in the lab.** Networks of microwave resonators arranged in a heptagon tiling imitate a particle moving on a hyperbolic surface. Their periodic patches are quotients by Fuchsian groups.
- **Ornamental tilings of the disc.** Tilings by triangles with angles $`\pi/p`$, $`\pi/q`$, $`\pi/r`$ exist exactly when the bracket is positive, which is when $`1/p + 1/q + 1/r < 1`$.

> **Say it back**
> A Fuchsian group is a discrete group of motions of the hyperbolic plane. Its Dirichlet polygon is one tile, and the group glues the tile's sides in pairs. The glued corners give cone points of order m, where the angles add to 2π/m, and cusps, where they add to 0. Gauss-Bonnet turns the angles into the area 2π(2g − 2 + Σ(1 − 1/m_i) + s). The smallest positive value is π/21, for (2, 3, 7), so a genus-g surface has at most 84(g − 1) symmetries, and Klein's quartic has all 168.

---

## What this builds on

- [SL(2, R) and the hyperbolic plane](../10-Lie%20and%20Topological%20Groups%20in%20Depth/05-sl2r-and-the-upper-half-plane.md): tables as distance-keeping motions, and the trace that sorts them into turns, shears and stretches.
- [Coxeter groups](11-coxeter-groups.md): groups generated by reflections; the (2, 3, 7) motions are half of the reflection group of the triangle with angles π/2, π/3, π/7.
- [Gauss-Bonnet](../02-Surfaces/10-gauss-bonnet-theorem.md): curvature plus turning is a full turn, which gives a hyperbolic polygon's area from its angles.
- [Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md): the half-plane and the disc, and the ruler each one uses.
- [Modular forms](../../21-Algebraic%20and%20analytic%20number%20theory/07-Diophantine%20and%20Modular/07-modular-forms-in-outline.md): the modular group's tile, built there and used here as the first example.
- [Closed surfaces classified](../../17-Topology/03-Surfaces%20and%20Manifolds/02-surfaces-and-the-classification-theorem.md): every closed surface is a sphere with g handles, with $`\chi = 2 - 2g`$.
- [Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md): the plane covers the quotient, and symmetries of the surface lift to the plane.
- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): SL(2, ℤ) as Z/4 and Z/6 glued along {I, −I}, whose orders become the cone orders 2 and 3.

---

## Where this goes next

- [Kleinian and Schottky groups](14-kleinian-and-schottky-groups.md): the next card; discrete groups of motions of hyperbolic 3-space, and groups whose quotient has infinite area.
- [Arithmetic groups](15-arithmetic-groups-and-congruence-subgroups.md): groups such as Γ(N), defined by whole numbers, whose quotients always have finite area.

The bound is reached at genus 3, but at which other genera does a surface with exactly 84(g − 1) symmetries exist?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Katok, Svetlana. *Fuchsian Groups*. Chicago Lectures in Mathematics, University of Chicago Press, 1992. [Publisher's page](https://press.uchicago.edu/ucp/books/book/chicago/F/bo3621076.html). Discreteness and proper discontinuity, Dirichlet regions as fundamental domains, side pairings, vertex cycles, the signature and the area formula.
- Beardon, Alan F. *The Geometry of Discrete Groups*. Graduate Texts in Mathematics 91, Springer, 1983. [DOI 10.1007/978-1-4612-1146-4](https://doi.org/10.1007/978-1-4612-1146-4). Fundamental domains, Dirichlet polygons, the signature of a finitely generated Fuchsian group, and triangle groups.
- Hurwitz, Adolf. "Ueber algebraische Gebilde mit eindeutigen Transformationen in sich." *Mathematische Annalen* 41 (1892), 403–442. [DOI 10.1007/BF01443420](https://doi.org/10.1007/BF01443420). The bound 84(g − 1) on the symmetries of a curve of genus g.
- Klein, Felix. "Ueber die Transformation siebenter Ordnung der elliptischen Functionen." *Mathematische Annalen* 14 (1878), 428–471. [DOI 10.1007/BF01677143](https://doi.org/10.1007/BF01677143). The genus-3 quartic with 168 symmetries, as the modular curve of level 7.
