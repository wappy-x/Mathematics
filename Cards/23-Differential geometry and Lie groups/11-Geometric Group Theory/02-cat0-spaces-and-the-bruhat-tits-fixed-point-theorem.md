# CAT(0) spaces: triangles at least as thin as flat ones, so shortest paths are unique and a finite group of isometries of a complete CAT(0) space fixes a point (Bruhat-Tits)

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → CAT(0) spaces

---

## General Overview

Draw a triangle in the hyperbolic plane with all three sides 2 units long. Measure from one corner to the midpoint of the opposite side. That line, the **median**, is 1.539380 units. A flat triangle with the same three sides has median $`\sqrt 3`$ = 1.732051. The hyperbolic triangle is thinner than its flat twin.

A tree is thinner still. Take three branches, 1, 2 and 3 units long, joined at one point o. Their tips are 3, 4 and 5 apart along the branches, the sides of a right triangle. The flat 3-4-5 triangle has median 2.5 to its long side. In the tree the same median is 1.5, because every path between tips runs through o.

Spaces whose triangles are all at least this thin are called **CAT(0)**. The thinness has two strong consequences:

- Between any two points there is exactly one shortest path.
- In a complete space, any bounded cluster of points has exactly one smallest ball around it.

The second one locks symmetries in place. Rotate the tree in which every vertex has four branches by a quarter turn about its centre o. Four vertices two steps out are carried round, one to the next. Their smallest enclosing ball has radius 2 and centre o. The turn moves the four points onto each other, so it must keep their one centre: o is fixed.

The modular group $`\mathrm{SL}(2, \mathbb{Z})`$, this shelf's house example, works the same way. Its matrix S sends a point z of the hyperbolic upper half-plane to $`-1/z`$. It swaps 2i and i/2, whose midpoint is i, and i is fixed.

**In a CAT(0) space every triangle is at least as thin as the flat triangle with the same sides; so shortest paths are unique, every bounded set has one smallest enclosing ball, and a finite group of isometries of a complete CAT(0) space fixes that ball's centre.**

**What kind of fact this is:** CAT(0) is a definition. That trees, flat space and the hyperbolic plane pass the CN test below, that shortest paths are unique, and the Bruhat-Tits fixed-point theorem are theorems, proved on this card in Why it works. Two theorems are stated with their source, not proved: that the CN test gives the full CAT(0) test, and that complete, simply connected manifolds of nonpositive curvature are CAT(0). All are global: they speak about the whole space.

### The picture: one triangle, two curvatures

<p align="center"><img src="../figures/cat0-spaces-and-the-bruhat-tits-fixed-point-theorem.svg" alt="Left: the Poincare disc with a hyperbolic equilateral triangle of side 2, its sides arcs meeting the rim at right angles, and its median 1.539 dashed. Right: the flat triangle with the same sides and median 1.732" width="420"></p>

To scale. Left: the triangle in the Poincaré disc map of the hyperbolic plane. Its corners sit 0.505277 disc radii from the centre and its bottom side's midpoint 0.210144. Each side is an arc of a circle of radius 2.274244 whose centre is 2.484388 from the disc's centre. Right: the flat comparison triangle, drawn at 60 px per unit.

---

## The formula

A **metric space** X is a set with a distance $`d(p, q)`$ between any two points. A **geodesic** is a path whose length equals the distance between its ends, a shortest path ([Length and geodesic spaces](01-geodesic-and-length-spaces.md)). X is a **geodesic space** when every two points are joined by one.

A **geodesic triangle** has corners x, y, z and a geodesic for each side. Its **comparison triangle** is the flat triangle $`\bar x \bar y \bar z`$ with the same three side lengths. Each point p on a side has a **comparison point** $`\bar p`$ on the matching flat side, the same distance from the corners.

X is **CAT(0)** when every geodesic triangle passes this test:

```math
d(p, q) \le \lvert \bar p - \bar q \rvert \quad \text{for all points } p, q \text{ on the triangle}
```

**Read it aloud:** any two points on the triangle are no further apart than their twins on the flat triangle.

The letters honour Cartan, Alexandrov and Toponogov, who compared curved triangles with model ones; the 0 is the curvature of the flat model.

One special case does most of the work. Let m be the midpoint of the side from y to z. Then

```math
d(x, m)^2 \le \tfrac12\, d(x, y)^2 + \tfrac12\, d(x, z)^2 - \tfrac14\, d(y, z)^2
```

**Read it aloud:** the median squared is at most half of each neighbouring side squared, less a quarter of the opposite side squared.

In the flat plane this is an equality: it is the median formula of Apollonius. Bruhat and Tits called the inequality the **CN inequality** ("courbure négative", negative curvature). In a geodesic space it is equivalent to the CAT(0) test (Bridson and Haefliger, chapter II.1). For the hyperbolic triangle of side 2 it reads 2.369691 ≤ 3, and for the tree tripod 2.25 ≤ 6.25.

The fixed-point theorem needs two more names. For a bounded set Q, the **radius** at a point c is $`r(c)`$, the largest distance from c to a point of Q. The smallest radius anywhere is $`r_Q`$, and the point that achieves it is the **circumcentre** $`c_Q`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$ | the space: a set with a distance | the hyperbolic plane; a tree | — |
| $`d(p, q)`$ | distance between two points | 2, a side of the triangle | longer medians |
| $`x, y, z`$ | corners of a geodesic triangle | three points 2 apart | — |
| $`\bar p`$ | comparison point on the flat triangle | the flat corner $`\bar x`$ | — |
| $`m`$ | midpoint of the side from y to z | 1 from y and from z | — |
| $`s`$ | half the side from y to z | 1 | the median shrinks (the other two sides fixed) |
| $`Q`$ | a bounded set, here an orbit | four tree vertices two steps out | bigger ball |
| $`r(c)`$, $`r_Q`$, $`c_Q`$ | the radius at c: furthest point of Q from c; the smallest radius over all c; the circumcentre, where $`r_Q`$ is reached | 2 at the tree's centre o; 2; o | — |
| $`\Gamma`$, $`g`$ | a group of isometries (distance-keeping maps) and one member | the quarter turns; S | more points to move |
| $`S`$, $`T`$ | the modular group's generators `[[0, -1], [1, 0]]` and `[[1, 1], [0, 1]]` | $`z \mapsto -1/z`$ and $`z \mapsto z + 1`$ | — |
| $`t`$, $`\varphi`$, $`\psi`$; $`h`$, $`t_0`$; $`\gamma`$, $`u`$, $`b`$, $`\theta`$ | proof quantities: time along a geodesic, squared distance to x, and $`\varphi - t^2`$ (Step 1); how far x is from a tree path, and where its branch leaves (Step 2); a geodesic, its distance from x, that distance at the start, and the starting angle to x (Step 3) | from y towards z: $`b = 2`$, $`\theta`$ = 37.81°, the corner angle | — |
| $`c`$, $`c'`$, $`w`$, $`q`$; $`\rho`$, $`c_k`$, $`N`$; $`z_*`$ | Steps 6 and 7: two trial centres, their midpoint, a point of Q; a bound on both radii, trial centres closing in on $`c_Q`$, and an index past which they are close; the point ST fixes | $`z_*`$ = (−0.5, 0.866025) | — |

S and T here are matrices. Elsewhere in this wing S is scalar curvature and T kinetic energy.

### When it holds

- **A geodesic space.** Without shortest paths there are no triangles to test. The plane with its origin removed has no shortest path from (−1, 0) to (1, 0).
- **Curvature never positive.** The globe fails. A triangle from the North Pole to two equator points 90° apart has sides 10,007.54 km. Its median is also 10,007.54 km, against 8,666.79 km for the flat triangle.
- **Simply connected**: every loop shrinks to a point. A loop of road 4 km round is flat everywhere, yet two routes tie between opposite points. A quarter turn of the loop has four smallest-ball centres and fixes none.
- **Complete**: every sequence whose terms crowd together has a limit in the space. The proof builds the circumcentre as such a limit.
- **A bounded orbit.** A finite group always has one. The translation $`T: z \mapsto z + 1`$ moves i by 0.962424, 4.624877 and 9.210540 after 1, 10 and 100 steps. No ball holds the orbit and nothing is fixed.

---

## Why it works

### Step 0: distance squared bends up at least as fast as on a flat sheet

Walk along a geodesic at unit speed and watch the squared distance to a fixed point x. On a flat sheet it is a parabola, $`t^2`$ plus a straight line, so its second derivative is exactly 2. In a tree, in the hyperbolic plane and in flat space it is at least 2, and Step 1 turns that into the CN inequality.

CAT(0) gives CN at once: take p = x and q = m in the test, and the flat distance $`\lvert \bar x - \bar m \rvert`$ is the flat median. The converse, that CN at every midpoint gives the whole CAT(0) test, is proved in Bridson and Haefliger, chapter II.1, and is used here without proof.

CN forces midpoints, and so geodesics, to be unique, and circumcentres too. A symmetry must keep anything unique.

### Step 1: flat space, the equality case

In the plane, write points as arrows. The midpoint is $`m = (y + z)/2`$. Expanding $`\lvert x - m\rvert^2`$ gives the median formula exactly:

```math
\lvert x - m \rvert^2 = \tfrac12 \lvert x - y\rvert^2 + \tfrac12 \lvert x - z\rvert^2 - \tfrac14 \lvert y - z\rvert^2
```

For the 3-4-5 triangle the right side is 6.25, so the median is 2.5. The same expansion works in any number of dimensions, so $`\mathbb{R}^n`$ is CAT(0) with equality.

The link to Step 0: if $`\varphi(t)`$ is a squared distance along a geodesic from y (t = 0) to z (t = 2s) and $`\varphi'' \ge 2`$, then $`\varphi(t) - t^2`$ is convex. Convexity at the midpoint is the CN inequality.

<details>
<summary>Detailed proof: a second derivative of at least 2 gives CN</summary>

Let $`\psi(t) = \varphi(t) - t^2`$. Then $`\psi'' = \varphi'' - 2 \ge 0`$, so ψ is convex and

$`\displaystyle \psi(s) \le \tfrac12\psi(0) + \tfrac12\psi(2s).`$

Substitute $`\psi = \varphi - t^2`$:

$`\displaystyle \varphi(s) - s^2 \le \tfrac12\varphi(0) + \tfrac12\varphi(2s) - 2s^2, \quad\text{so}\quad \varphi(s) \le \tfrac12\varphi(0) + \tfrac12\varphi(2s) - s^2.`$

Here $`\varphi(s) = d(x, m)^2`$, $`\varphi(0) = d(x, y)^2`$, $`\varphi(2s) = d(x, z)^2`$ and $`s^2 = \tfrac14 d(y, z)^2`$. A kink that bends upward, as in a tree, keeps ψ convex, so the argument still holds.

</details>

### Step 2: trees

A **metric tree** is a tree ([Trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/01-trees.md)) whose edges are real intervals, so points can sit partway along an edge. There is one route between any two points.

Walk along a geodesic past a point x. The distance to x is $`h + \lvert t - t_0\rvert`$: h is how far x is from the path and $`t_0`$ is where the branch to x leaves it. Squared, that is a parabola with an upward kink at $`t_0`$, so Step 1 applies.

The direct test agrees. Every tree triangle is a **tripod**: three branches from one point. For legs 1, 2 and 3 the check places points every quarter unit around the triangle. It compares all 2,601 ordered pairs with their twins on the flat 3-4-5 triangle. No pair is further apart in the tree, and the biggest margin is 1.897367.

### Step 3: the hyperbolic plane

Fix x and walk a geodesic $`\gamma`$ from a point $`\gamma(0)`$ at distance b from x, leaving at angle θ to the direction of x. Write u(t) for the distance from x to $`\gamma(t)`$. The hyperbolic law of cosines ([Hyperbolic trigonometry](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/10-hyperbolic-trigonometry.md)) gives

```math
\cosh u(t) = \cosh b \cosh t - \sinh b \sinh t \cos\theta
```

The right side equals its own second derivative, so $`(\cosh u)'' = \cosh u`$. From that, the second derivative of $`u^2`$ is at least 2, as the fold shows. So the hyperbolic plane is CAT(0).

<details>
<summary>Detailed proof: the second derivative of u squared is at least 2</summary>

Differentiate $`\cosh u`$ twice:

$`\displaystyle (\cosh u)'' = \cosh u\,(u')^2 + \sinh u\; u''.`$

Set this equal to $`\cosh u`$ and solve: $`\sinh u\; u'' = \cosh u\,(1 - (u')^2)`$. Then

$`\displaystyle \tfrac12 (u^2)'' = (u')^2 + u\,u'' = (u')^2 + u\coth u\,\bigl(1 - (u')^2\bigr).`$

Two facts finish it. First, $`\lvert u'\rvert \le 1`$: walking one unit changes a distance by at most one unit, so $`1 - (u')^2 \ge 0`$. Second, $`u \coth u \ge 1`$ for u > 0, since $`\tanh u \le u`$. So $`\tfrac12 (u^2)'' \ge (u')^2 + 1 - (u')^2 = 1`$.

</details>

The median itself has a closed form. At the midpoint m the median splits the base into two halves of length s, meeting it at angles θ and 180° − θ. Apply the law of cosines in each half and add: the cos θ terms cancel, leaving

```math
\cosh d(x, m) = \frac{\cosh d(x, y) + \cosh d(x, z)}{2 \cosh s}
```

For sides 2: cosh d(x, m) = 3.762196 / 1.543081 = 2.438107, so d(x, m) = 1.539380. The check gets the same number twice more: by placing the triangle in the upper half-plane with corners i and $`ie^2`$ and third corner (2.479117, 1.114915), and by adding the centre-to-corner distance 1.112735 to the centre-to-side distance 0.426645.

### Step 4: manifolds of nonpositive curvature

**Theorem, stated, not proved here.** A complete, simply connected Riemannian manifold whose sectional curvature is never positive is CAT(0) (Bridson and Haefliger, chapters II.1 and II.4). The local half is the [Jacobi field](../05-Riemannian%20Geometry/09-jacobi-fields-and-comparison-theorems.md) comparison: with curvature at most 0, nearby geodesics spread at least as fast as flat ones, so small triangles are thin. The global half is the Cartan-Hadamard theorem, stated on [Hopf-Rinow](../05-Riemannian%20Geometry/10-hopf-rinow-and-completeness.md): simply connected and complete, the exponential map has no ties and no refocusing.

The [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md) card met one such manifold: the 2-by-2 covariance matrices, with the affine-invariant distance. Its calm estimate A = `[[16, 2], [2, 4]]`, stress estimate B = `[[36, 9], [9, 9]]` and hedged estimate C = `[[9, -3], [-3, 9]]` pass the CN test:

- the midpoint M of A and B is `[[23.7801, 4.5416], [4.5416, 5.9450]]`, 0.536412 from each, half of d(A, B) = 1.072824;
- at C, the median squared is 2.261162 against the CN bound 2.267207.

The margin is small: close together, every smooth space looks nearly flat.

### Step 5: shortest paths are unique

Suppose y and z had two geodesics between them, with midpoints m and m′. Both midpoints are s from each end, where 2s = d(y, z). Put x = m′ into the CN inequality for m:

```math
d(m', m)^2 \le \tfrac12 s^2 + \tfrac12 s^2 - s^2 = 0
```

So m′ = m. Halving again, the quarter points agree, then the eighth points, and so on. Two continuous paths that agree at all these points are the same path.

### Step 6: one smallest ball

Take a bounded set Q and two points c and c′ whose radii are both at most some number ρ. Let w be their midpoint. Apply CN to each point q of Q with the side from c to c′:

```math
d(q, w)^2 \le \rho^2 - \tfrac14\, d(c, c')^2
```

So $`r(w)^2 \le \rho^2 - \tfrac14 d(c, c')^2`$. But no radius is below $`r_Q`$, so

```math
d(c, c')^2 \le 4\,(\rho^2 - r_Q^2)
```

**Read it aloud:** two points that are both nearly best are nearly the same point.

With $`\rho = r_Q`$ the right side is 0: there is at most one circumcentre. Take points whose radii fall to $`r_Q`$: by the same inequality they crowd together. Completeness gives them a limit, and that limit is the circumcentre.

<details>
<summary>Detailed proof: the circumcentre exists and is unique</summary>

Uniqueness. If $`r(c) = r(c') = r_Q`$, take $`\rho = r_Q`$ above: $`d(c, c')^2 \le 0`$.

Existence. Choose points $`c_k`$ with $`r(c_k) \le r_Q + 1/k`$. For $`j, k \ge N`$ take $`\rho = r_Q + 1/N`$:

$`\displaystyle d(c_j, c_k)^2 \le 4\bigl((r_Q + 1/N)^2 - r_Q^2\bigr) = 4\bigl(2r_Q/N + 1/N^2\bigr),`$

which shrinks to 0 as N grows. So the sequence is Cauchy (its terms crowd together). X is complete, so it has a limit c. The radius function moves by at most d(c, c′) when its centre moves from c to c′, so $`r(c) = \lim r(c_k) = r_Q`$.

</details>

### Step 7: the fixed point (Bruhat-Tits)

Let a group Γ act on X by isometries and let x be any point. If the orbit $`Q = \{ g x : g \in \Gamma \}`$ is bounded, it has one circumcentre $`c_Q`$. An isometry g maps Q onto itself and keeps every distance. So $`g(c_Q)`$ is a circumcentre of Q. There is only one, so $`g(c_Q) = c_Q`$ for every g in Γ. A finite group has finite, so bounded, orbits.

The check finds the centre by searching, and the fixed point by algebra, in two spaces:

- **The 4-regular tree, quarter turn.** Out to three steps the tree has 53 vertices. The orbit of the vertex o-0-1 has 4 points. Over every vertex and every edge midpoint, the smallest radius is 2.0, reached only at o. The only point the turn fixes is o.
- **The half-plane, ST.** The product ST sends z to $`-1/(z + 1)`$. As a matrix it has order 6, since $`(ST)^3 = -I`$; but $`-I`$ moves no point of the half-plane, so as a motion ST has order 3. The orbit of 2i is 2i, −0.2 + 0.4i and −1 + 0.5i. A search for the smallest ball finds centre (−0.500000, 0.866025) with radius 0.909954. Solving $`z = -1/(z + 1)`$, that is $`z^2 + z + 1 = 0`$, gives the fixed point $`z_* = -\tfrac12 + \tfrac{\sqrt3}{2} i`$, the same point.

The search works in the Klein disc, a map of the hyperbolic plane whose geodesics are straight chords. There every ball is convex, so the radius has a single dip, which repeated interval-splitting finds.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| hyperbolic: cosh of the sides | cosh 2 and cosh 1 | 3.762196 and 1.543081 |
| cosh of the median | (3.762196 + 3.762196) / (2 × 1.543081) | 2.438107 |
| the median | arccosh 2.438107 | **1.539380** |
| the flat median | $`\sqrt{4/2 + 4/2 - 4/4}`$ | 1.732051 |
| CN test | 1.539380² against 3 | 2.369691 ≤ 3 |
| tree: median of the tripod | 1 to o, then 0.5 along the leg of 3 | **1.5**, flat 2.5 |
| S on 2i | −1/(2i) | i/2, the point (0, 0.5) |
| midpoint of 2i and i/2 | on the imaginary axis, height $`\sqrt{2 \times 0.5}`$ | i, height **1** |
| radius of the smallest ball | distance from 2i to i, ln 2 | **0.693147** |

The median is 1.539380 against the flat 1.732051, so the triangle is thin. The smallest ball round S's orbit sits at i, the point S fixes.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Positive curvature: the globe, pole and two equator points 90° apart | median 10,007.54 km against flat 8,666.79 km | triangles are fat; CN fails |
| A loop instead of a tree: quarter turn of a 4 km loop | 4 centres, at 0.5, 1.5, 2.5, 3.5 km, radius 1.5 km; none fixed | the loop is not simply connected, so ties appear |
| The antipodal map of the globe, a group of order 2 | both poles 10,007.54 km from every equator point | centre not unique, and no point is fixed |
| An infinite cyclic group: $`T: z \mapsto z + 1`$ | i moved 0.962424, 4.624877, 9.210540 | the orbit is unbounded, so there is no smallest ball |

The code prints all four.

---

## Code, from first principles, and it actually runs

The script takes four sets of independent roads. The hyperbolic median comes three ways: the law-of-cosines identity, half-plane coordinates, and centre-to-corner plus centre-to-side. The tree test runs 2,601 brute-force pairs. The circumcentre found by search must equal the fixed point found by algebra, in a tree and in the half-plane. The covariance midpoint must sit halfway by the distance function.

### Python

```python
# CAT(0) spaces and the Bruhat-Tits fixed point -- the check behind the card.
# Standard library only: every distance, midpoint and centre is computed here.
import math

def cn_gap(dxm, dxy, dxz, dyz):        # right side minus left side of the CN inequality
    return dxy ** 2 / 2 + dxz ** 2 / 2 - dyz ** 2 / 4 - dxm ** 2

# 1. A tripod in a metric tree: legs 1, 2, 3 units from the centre o.
LEGS = [1.0, 2.0, 3.0]
def tree_d(p, q):                      # a point is (leg, distance from o)
    return abs(p[1] - q[1]) if p[0] == q[0] else p[1] + q[1]
def on_side(i, j, s):                  # the point s along the side from corner i to corner j
    return (i, LEGS[i] - s) if s <= LEGS[i] else (j, s - LEGS[i])
a, b, c = LEGS[1] + LEGS[2], LEGS[0] + LEGS[2], LEGS[0] + LEGS[1]
rx = (c * c + b * b - a * a) / (2 * c)
FLAT = [(0.0, 0.0), (c, 0.0), (rx, math.sqrt(b * b - rx * rx))]   # comparison triangle
pts = []
for i, j, L in [(0, 1, c), (1, 2, a), (0, 2, b)]:
    for k in range(int(L * 4) + 1):
        s = k / 4
        fx = FLAT[i][0] + s / L * (FLAT[j][0] - FLAT[i][0])
        fy = FLAT[i][1] + s / L * (FLAT[j][1] - FLAT[i][1])
        pts.append((on_side(i, j, s), (fx, fy)))
gaps = [math.dist(p[1], q[1]) - tree_d(p[0], q[0]) for p in pts for q in pts]
tree_med = tree_d((0, LEGS[0]), on_side(1, 2, a / 2))
flat_med = math.sqrt(b * b / 2 + c * c / 2 - a * a / 4)
print(f"tripod legs {LEGS[0]:.0f}, {LEGS[1]:.0f}, {LEGS[2]:.0f}: sides {c:.0f}, {b:.0f}, {a:.0f}; comparison triangle corner ({rx:.0f}, {FLAT[2][1]:.0f})")
print(f"tree median {tree_med:.6f} vs flat median {flat_med:.6f}; CN: {tree_med ** 2:.6f} <= {tree_med ** 2 + cn_gap(tree_med, c, b, a):.6f}")
print(f"pairs of points tested {len(gaps)}, violations {sum(g < -1e-12 for g in gaps)}, "
      f"largest room {max(gaps):.6f}")

# 2. Hyperbolic plane: equilateral triangle, side 2, three roads to its median.
def hp_cosh(z, w):                     # cosh of half-plane distance, z = (x, y), y > 0
    return 1 + ((z[0] - w[0]) ** 2 + (z[1] - w[1]) ** 2) / (2 * z[1] * w[1])
def hp_d(z, w):
    return math.acosh(hp_cosh(z, w))
med_a = math.acosh((math.cosh(2) + math.cosh(2)) / (2 * math.cosh(1)))  # road A
E, lo, hi = math.e, 1e-9, math.pi / 2  # road B: corners i and i e^2, third corner on |z| = e
for _ in range(200):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if hp_d((E * math.cos(mid), E * math.sin(mid)), (0, 1)) > 2 else (lo, mid)
xc = (E * math.cos(lo), E * math.sin(lo))
med_b = hp_d(xc, (0, E))
R = math.acosh(math.sqrt((math.cosh(2) + 0.5) / 1.5))      # road C: centre to corner
r = math.acosh(math.cosh(R) / math.cosh(1))                 # centre to side midpoint
med_c, ang = R + r, math.acos((math.cosh(2) ** 2 - math.cosh(2)) / math.sinh(2) ** 2)  # ang: corner angle
print(f"hyperbolic median: law of cosines {med_a:.6f}, half-plane coordinates {med_b:.6f}, "
      f"centre {R:.6f} + {r:.6f} = {med_c:.6f}")
print(f"flat median sqrt 3 = {math.sqrt(3):.6f}; CN: {med_a ** 2:.6f} <= {2 + 2 - 1:.6f}; corner angle {math.degrees(ang):.2f} deg, flat triangle with base 2 and those base angles: median {math.tan(ang):.6f}")
print(f"third corner in the half-plane ({xc[0]:.6f}, {xc[1]:.6f}); cosh 2 = {math.cosh(2):.6f}, "
      f"cosh 1 = {math.cosh(1):.6f}, ratio {math.cosh(2) / math.cosh(1):.6f}")
vr, mr = math.tanh(R / 2), math.tanh(r / 2)
D = (1 + vr * vr) / vr
print(f"figure, disc corner radius {vr:.6f}, side midpoint radius {mr:.6f}, "
      f"side arc centre {D:.6f}, arc radius {math.sqrt(D * D - 1):.6f}")

# 3. Covariance matrices A, B, C (percent squared), affine-invariant distance.
A, B, C = (16, 2, 4), (36, 9, 9), (9, -3, 9)        # (top-left, off-diagonal, bottom-right)
det = lambda P: P[0] * P[2] - P[1] ** 2
def spd_d(P, Q):                       # sqrt of the sum of log^2 of the eigenvalues of P^-1 Q
    tr = (P[0] * Q[2] + P[2] * Q[0] - 2 * P[1] * Q[1]) / det(P)
    disc = math.sqrt(tr * tr / 4 - det(Q) / det(P))
    return math.hypot(math.log(tr / 2 + disc), math.log(tr / 2 - disc))
sa, sb = math.sqrt(det(A)), math.sqrt(det(B))
S = tuple(sb * p + sa * q for p, q in zip(A, B))
M = tuple(t * math.sqrt(sa * sb / det(S)) for t in S)        # A # B, the 2-by-2 formula
print(f"midpoint of A and B: [[{M[0]:.4f}, {M[1]:.4f}], [{M[1]:.4f}, {M[2]:.4f}]]; "
      f"d(A, M) {spd_d(A, M):.6f}, d(M, B) {spd_d(M, B):.6f}, d(A, B) {spd_d(A, B):.6f}")
spd_gap = cn_gap(spd_d(C, M), spd_d(C, A), spd_d(C, B), spd_d(A, B))
print(f"CN at C: {spd_d(C, M) ** 2:.6f} <= {spd_d(C, M) ** 2 + spd_gap:.6f}")

# 4. Fixed points.  Quarter turn of the 4-regular tree, centre o, to depth 3.
V = [()] + [(i,) for i in range(4)]
V += [v + (k,) for v in V[1:] for k in range(3)]
V += [v + (k,) for v in V[5:] for k in range(3)]
def vd(u, v):
    n = 0
    while n < min(len(u), len(v)) and u[n] == v[n]: n += 1
    return len(u) + len(v) - 2 * n
turn = lambda v: v if not v else ((v[0] + 1) % 4,) + v[1:]
cands = [(v, 0.0) for v in V] + [(v, 0.5) for v in V if v]  # vertices, edge midpoints
def pd(p, w):                          # (v, h): h along the edge from v towards o
    return vd(p[0], w) if p[1] == 0 else min(vd(p[0], w), vd(p[0][:-1], w)) + 0.5
orbit = [(0, 1), (1, 1), (2, 1), (3, 1)]
rad = {p: max(pd(p, w) for w in orbit) for p in cands}
best = min(rad.values())
centres = [p for p in cands if rad[p] == best]
fixed = [(v, 0.0) for v in V if turn(v) == v]
name = lambda p: "o" + "".join(f"-{k}" for k in p[0]) + (" (edge midpoint)" if p[1] else "")
print(f"tree: {len(V)} vertices, orbit of {name((orbit[0], 0))} has {len(orbit)} points; smallest radius "
      f"{best:.1f} at {', '.join(map(name, centres))}; fixed by the turn: {', '.join(map(name, fixed))}")
crad = {t / 2: max(min(abs(t / 2 - k), 4 - abs(t / 2 - k)) for k in range(4)) for t in range(8)}
cbest = min(crad.values())
print(f"4-cycle, quarter turn: smallest radius {cbest:.1f} at {', '.join(f'{t:.1f}' for t in crad if crad[t] == cbest)}")
# Modular group: S z = -1/z and g = ST, z -> -1/(z + 1), acting on the half-plane.
def mob(z, m):                         # m = (a, b, c, d): z -> (a z + b) / (c z + d)
    nr, ni = m[0] * z[0] + m[1], m[0] * z[1]
    dr, di = m[2] * z[0] + m[3], m[2] * z[1]
    q = dr * dr + di * di
    return ((nr * dr + ni * di) / q, (ni * dr - nr * di) / q)
G, so = (0, -1, 1, 1), mob((0, 2), (0, -1, 1, 0))   # G is ST; so is S applied to 2i
print(f"S: orbit of 2i is 2i and ({so[0]:.6f}, {so[1]:.6f}); midpoint height {math.sqrt(2 * so[1]):.6f}, radius {hp_d((0, 2), (0, 1)):.6f}")
orb = [(0.0, 2.0), mob((0.0, 2.0), G), mob(mob((0.0, 2.0), G), G)]
rho = (-0.5, math.sqrt(3) / 2)                 # road A: z^2 + z + 1 = 0
def klein_to_hp(u, v):
    k = 1 + math.sqrt(max(0.0, 1 - u * u - v * v))
    p, q = u / k, v / k
    Dn = (1 - p) ** 2 + q * q
    return (-2 * q / Dn, (1 - p * p - q * q) / Dn)
f = lambda u, v: max(hp_cosh(klein_to_hp(u, v), w) for w in orb)
def tern(fn, lo, hi):                  # minimum of a one-dip function on [lo, hi]
    for _ in range(100):
        m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        lo, hi = (lo, m2) if fn(m1) < fn(m2) else (m1, hi)
    return (lo + hi) / 2
inner = lambda u: tern(lambda v: f(u, v), -0.999999 * math.sqrt(1 - u * u), 0.999999 * math.sqrt(1 - u * u))
u0 = tern(lambda u: f(u, inner(u)), -0.999999, 0.999999)
cen = klein_to_hp(u0, inner(u0))       # road B: centre of the smallest ball round the orbit
avg = (sum(z[0] for z in orb) / 3, sum(z[1] for z in orb) / 3)
print("ST orbit of 2i: " + ", ".join(f"({z[0]:.6f}, {z[1]:.6f})" for z in orb))
print(f"fixed point from z^2 + z + 1 = 0: ({rho[0]:.6f}, {rho[1]:.6f}); smallest ball centre ({cen[0]:.6f}, {cen[1]:.6f}), radius {hp_d(cen, orb[0]):.6f}")
print(f"coordinate average ({avg[0]:.6f}, {avg[1]:.6f}) is {hp_d(avg, rho):.6f} from the fixed point and moves {hp_d(avg, mob(avg, G)):.6f}")
print(f"T: z -> z + 1 moves i by {', '.join(f'{hp_d((0, 1), (n, 1)):.6f}' for n in (1, 10, 100))} after 1, 10, 100 steps")
arc = lambda u, v: 6371.0 * math.acos(max(-1.0, min(1.0, sum(p * q for p, q in zip(u, v)))))
NP, SP, Y, Z, MYZ = (0, 0, 1), (0, 0, -1), (1, 0, 0), (0, 1, 0), (0.5 ** 0.5, 0.5 ** 0.5, 0)
side, gmed = arc(Y, Z), arc(NP, MYZ)
glob_gap = cn_gap(gmed, side, side, side)
print(f"globe, pole and two equator points 90 deg apart: side {side:.2f} km, median {gmed:.2f} km, "
      f"flat median {math.sqrt(0.75 * side ** 2):.2f} km")
print(f"antipodal map: north pole {arc(NP, Y):.2f} km and south pole {arc(SP, Y):.2f} km from (0 E); "
      f"{arc(NP, Z):.2f} and {arc(SP, Z):.2f} km from (90 E)")

assert max(abs(med_a - med_b), abs(med_a - med_c), abs(math.tan(ang) - math.tanh(med_a) / math.sinh(1))) < 1e-9  # three roads; tan(angle) from the half triangle
assert med_a < math.sqrt(3) and tree_med < flat_med                  # thinner than flat
assert min(gaps) > -1e-12 and glob_gap < 0                          # tree holds; globe fails
assert abs(D - math.sqrt(D * D - 1) - mr) < 1e-12                    # arc passes the side midpoint
assert abs(spd_d(A, M) - spd_d(A, B) / 2) < 1e-9 and spd_gap > 0
assert centres == fixed == [((), 0.0)] and best == 2                 # tree: centre = fixed vertex
assert math.dist(cen, rho) < 1e-6 and hp_d(cen, mob(cen, G)) < 1e-6  # half-plane: centre = fixed
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
tripod legs 1, 2, 3: sides 3, 4, 5; comparison triangle corner (0, 4)
tree median 1.500000 vs flat median 2.500000; CN: 2.250000 <= 6.250000
pairs of points tested 2601, violations 0, largest room 1.897367
hyperbolic median: law of cosines 1.539380, half-plane coordinates 1.539380, centre 1.112735 + 0.426645 = 1.539380
flat median sqrt 3 = 1.732051; CN: 2.369691 <= 3.000000; corner angle 37.81 deg, flat triangle with base 2 and those base angles: median 0.776051
third corner in the half-plane (2.479117, 1.114915); cosh 2 = 3.762196, cosh 1 = 1.543081, ratio 2.438107
figure, disc corner radius 0.505277, side midpoint radius 0.210144, side arc centre 2.484388, arc radius 2.274244
midpoint of A and B: [[23.7801, 4.5416], [4.5416, 5.9450]]; d(A, M) 0.536412, d(M, B) 0.536412, d(A, B) 1.072824
CN at C: 2.261162 <= 2.267207
tree: 53 vertices, orbit of o-0-1 has 4 points; smallest radius 2.0 at o; fixed by the turn: o
4-cycle, quarter turn: smallest radius 1.5 at 0.5, 1.5, 2.5, 3.5
S: orbit of 2i is 2i and (0.000000, 0.500000); midpoint height 1.000000, radius 0.693147
ST orbit of 2i: (0.000000, 2.000000), (-0.200000, 0.400000), (-1.000000, 0.500000)
fixed point from z^2 + z + 1 = 0: (-0.500000, 0.866025); smallest ball centre (-0.500000, 0.866025), radius 0.909954
coordinate average (-0.400000, 0.966667) is 0.154907 from the fixed point and moves 0.268572
T: z -> z + 1 moves i by 0.962424, 4.624877, 9.210540 after 1, 10, 100 steps
globe, pole and two equator points 90 deg apart: side 10007.54 km, median 10007.54 km, flat median 8666.79 km
antipodal map: north pole 10007.54 km and south pole 10007.54 km from (0 E); 10007.54 and 10007.54 km from (90 E)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// CAT(0) spaces and the Bruhat-Tits fixed point -- the same check as the Python, in Rust.
// No crates: every distance, midpoint and centre is computed here.
type P2 = (f64, f64);

fn cn_gap(dxm: f64, dxy: f64, dxz: f64, dyz: f64) -> f64 {  // right side minus left side of CN
    dxy * dxy / 2.0 + dxz * dxz / 2.0 - dyz * dyz / 4.0 - dxm * dxm }
const LEGS: [f64; 3] = [1.0, 2.0, 3.0];                    // a tripod: legs from the centre o
fn tree_d(p: (usize, f64), q: (usize, f64)) -> f64 { if p.0 == q.0 { (p.1 - q.1).abs() } else { p.1 + q.1 } }
fn on_side(i: usize, j: usize, s: f64) -> (usize, f64) {   // s along the side from corner i to j
    if s <= LEGS[i] { (i, LEGS[i] - s) } else { (j, s - LEGS[i]) } }
fn dist(p: P2, q: P2) -> f64 { ((p.0 - q.0).powi(2) + (p.1 - q.1).powi(2)).sqrt() }
fn hp_cosh(z: P2, w: P2) -> f64 {                          // cosh of half-plane distance
    1.0 + ((z.0 - w.0).powi(2) + (z.1 - w.1).powi(2)) / (2.0 * z.1 * w.1) }
fn hp_d(z: P2, w: P2) -> f64 { hp_cosh(z, w).acosh() }
type Spd = (f64, f64, f64);                                // (top-left, off-diagonal, bottom-right)
fn det(p: Spd) -> f64 { p.0 * p.2 - p.1 * p.1 }
fn spd_d(p: Spd, q: Spd) -> f64 {                          // sqrt of sum of log^2 of eig(P^-1 Q)
    let tr = (p.0 * q.2 + p.2 * q.0 - 2.0 * p.1 * q.1) / det(p);
    let disc = (tr * tr / 4.0 - det(q) / det(p)).sqrt();
    (tr / 2.0 + disc).ln().hypot((tr / 2.0 - disc).ln())
}
fn vd(u: &[usize], v: &[usize]) -> f64 {                   // tree distance between vertices
    let mut n = 0;
    while n < u.len().min(v.len()) && u[n] == v[n] { n += 1 }
    (u.len() + v.len() - 2 * n) as f64
}
fn pd(p: &(Vec<usize>, f64), w: &[usize]) -> f64 {         // (v, h): h along the edge towards o
    if p.1 == 0.0 { vd(&p.0, w) } else { vd(&p.0, w).min(vd(&p.0[..p.0.len() - 1], w)) + 0.5 } }
fn name(p: &(Vec<usize>, f64)) -> String {
    let s: String = p.0.iter().map(|k| format!("-{}", k)).collect();
    format!("o{}{}", s, if p.1 != 0.0 { " (edge midpoint)" } else { "" }) }
fn mob(z: P2, m: (f64, f64, f64, f64)) -> P2 {             // z -> (a z + b) / (c z + d)
    let (nr, ni) = (m.0 * z.0 + m.1, m.0 * z.1);
    let (dr, di) = (m.2 * z.0 + m.3, m.2 * z.1);
    let q = dr * dr + di * di;
    ((nr * dr + ni * di) / q, (ni * dr - nr * di) / q)
}
fn klein_to_hp(u: f64, v: f64) -> P2 {
    let k = 1.0 + (1.0 - u * u - v * v).max(0.0).sqrt();
    let (p, q) = (u / k, v / k);
    let dn = (1.0 - p).powi(2) + q * q;
    (-2.0 * q / dn, (1.0 - p * p - q * q) / dn)
}
fn tern(f: &dyn Fn(f64) -> f64, mut lo: f64, mut hi: f64) -> f64 {  // minimum of a one-dip function
    for _ in 0..100 {
        let (m1, m2) = (lo + (hi - lo) / 3.0, hi - (hi - lo) / 3.0);
        if f(m1) < f(m2) { hi = m2 } else { lo = m1 }
    }
    (lo + hi) / 2.0
}
fn arc(u: [f64; 3], v: [f64; 3]) -> f64 {                 // great-circle distance on the globe, km
    6371.0 * (u[0] * v[0] + u[1] * v[1] + u[2] * v[2]).clamp(-1.0, 1.0).acos() }

fn main() {
    // 1. The tripod triangle against its flat comparison triangle.
    let (a, b, c) = (LEGS[1] + LEGS[2], LEGS[0] + LEGS[2], LEGS[0] + LEGS[1]);
    let rx = (c * c + b * b - a * a) / (2.0 * c);
    let flat: [P2; 3] = [(0.0, 0.0), (c, 0.0), (rx, (b * b - rx * rx).sqrt())];
    let mut pts: Vec<((usize, f64), P2)> = Vec::new();
    for &(i, j, l) in &[(0, 1, c), (1, 2, a), (0, 2, b)] {
        for k in 0..=((l * 4.0) as usize) {
            let s = k as f64 / 4.0;
            let fx = flat[i].0 + s / l * (flat[j].0 - flat[i].0);
            let fy = flat[i].1 + s / l * (flat[j].1 - flat[i].1);
            pts.push((on_side(i, j, s), (fx, fy)));
        }
    }
    let gaps: Vec<f64> = pts.iter().flat_map(|p| pts.iter().map(move |q| dist(p.1, q.1) - tree_d(p.0, q.0))).collect();
    let tree_med = tree_d((0, LEGS[0]), on_side(1, 2, a / 2.0));
    let flat_med = (b * b / 2.0 + c * c / 2.0 - a * a / 4.0).sqrt();
    println!("tripod legs {:.0}, {:.0}, {:.0}: sides {:.0}, {:.0}, {:.0}; comparison triangle corner ({:.0}, {:.0})",
             LEGS[0], LEGS[1], LEGS[2], c, b, a, rx, flat[2].1);
    println!("tree median {:.6} vs flat median {:.6}; CN: {:.6} <= {:.6}", tree_med, flat_med,
             tree_med * tree_med, tree_med * tree_med + cn_gap(tree_med, c, b, a));
    println!("pairs of points tested {}, violations {}, largest room {:.6}", gaps.len(),
             gaps.iter().filter(|&&g| g < -1e-12).count(), gaps.iter().cloned().fold(f64::MIN, f64::max));
    // 2. Hyperbolic equilateral triangle, side 2: three roads to its median.
    let med_a = ((2.0f64.cosh() + 2.0f64.cosh()) / (2.0 * 1.0f64.cosh())).acosh();
    let e = std::f64::consts::E;
    let (mut lo, mut hi) = (1e-9, std::f64::consts::FRAC_PI_2);
    for _ in 0..200 {
        let mid = (lo + hi) / 2.0;
        if hp_d((e * mid.cos(), e * mid.sin()), (0.0, 1.0)) > 2.0 { lo = mid } else { hi = mid }
    }
    let xc = (e * lo.cos(), e * lo.sin());
    let med_b = hp_d(xc, (0.0, e));
    let rr = ((2.0f64.cosh() + 0.5) / 1.5).sqrt().acosh();      // centre to corner
    let r = (rr.cosh() / 1.0f64.cosh()).acosh();                // centre to side midpoint
    let (med_c, ang) = (rr + r, ((2f64.cosh().powi(2) - 2f64.cosh()) / 2f64.sinh().powi(2)).acos()); // ang: corner angle
    println!("hyperbolic median: law of cosines {:.6}, half-plane coordinates {:.6}, centre {:.6} + {:.6} = {:.6}",
             med_a, med_b, rr, r, med_c);
    println!("flat median sqrt 3 = {:.6}; CN: {:.6} <= {:.6}; corner angle {:.2} deg, flat triangle with base 2 and those base angles: median {:.6}", 3f64.sqrt(), med_a * med_a, 2.0 + 2.0 - 1.0, ang.to_degrees(), ang.tan());
    println!("third corner in the half-plane ({:.6}, {:.6}); cosh 2 = {:.6}, cosh 1 = {:.6}, ratio {:.6}",
             xc.0, xc.1, 2f64.cosh(), 1f64.cosh(), 2f64.cosh() / 1f64.cosh());
    let (vr, mr) = ((rr / 2.0).tanh(), (r / 2.0).tanh());
    let dd = (1.0 + vr * vr) / vr;
    println!("figure, disc corner radius {:.6}, side midpoint radius {:.6}, side arc centre {:.6}, arc radius {:.6}",
             vr, mr, dd, (dd * dd - 1.0).sqrt());
    // 3. Covariance matrices, affine-invariant distance.
    let (ma, mb, mc): (Spd, Spd, Spd) = ((16.0, 2.0, 4.0), (36.0, 9.0, 9.0), (9.0, -3.0, 9.0));
    let (sa, sb) = (det(ma).sqrt(), det(mb).sqrt());
    let s: Spd = (sb * ma.0 + sa * mb.0, sb * ma.1 + sa * mb.1, sb * ma.2 + sa * mb.2);
    let k = (sa * sb / det(s)).sqrt();
    let m: Spd = (s.0 * k, s.1 * k, s.2 * k);                   // A # B, the 2-by-2 formula
    println!("midpoint of A and B: [[{:.4}, {:.4}], [{:.4}, {:.4}]]; d(A, M) {:.6}, d(M, B) {:.6}, d(A, B) {:.6}",
             m.0, m.1, m.1, m.2, spd_d(ma, m), spd_d(m, mb), spd_d(ma, mb));
    let spd_gap = cn_gap(spd_d(mc, m), spd_d(mc, ma), spd_d(mc, mb), spd_d(ma, mb));
    println!("CN at C: {:.6} <= {:.6}", spd_d(mc, m).powi(2), spd_d(mc, m).powi(2) + spd_gap);
    // 4. Fixed points.  Quarter turn of the 4-regular tree, centre o, to depth 3.
    let mut verts: Vec<Vec<usize>> = vec![vec![]];
    for i in 0..4 { verts.push(vec![i]) }
    for lv in [1usize, 5] {
        let layer: Vec<Vec<usize>> = verts[lv..].to_vec();
        for v in layer { for kk in 0..3 { let mut w = v.clone(); w.push(kk); verts.push(w) } }
    }
    let turn = |v: &Vec<usize>| -> Vec<usize> { let mut w = v.clone(); if !w.is_empty() { w[0] = (w[0] + 1) % 4 } w };
    let mut cands: Vec<(Vec<usize>, f64)> = verts.iter().map(|v| (v.clone(), 0.0)).collect();
    for v in &verts { if !v.is_empty() { cands.push((v.clone(), 0.5)) } }
    let orbit: Vec<Vec<usize>> = (0..4).map(|i| vec![i, 1]).collect();
    let rad: Vec<f64> = cands.iter().map(|p| orbit.iter().map(|w| pd(p, w)).fold(0.0, f64::max)).collect();
    let best = rad.iter().cloned().fold(f64::MAX, f64::min);
    let centres: Vec<&(Vec<usize>, f64)> = cands.iter().zip(&rad).filter(|(_, &x)| x == best).map(|(p, _)| p).collect();
    let fixed: Vec<(Vec<usize>, f64)> = verts.iter().filter(|v| turn(v) == **v).map(|v| (v.clone(), 0.0)).collect();
    let join = |v: Vec<String>| v.join(", ");
    println!("tree: {} vertices, orbit of {} has {} points; smallest radius {:.1} at {}; fixed by the turn: {}",
             verts.len(), name(&(orbit[0].clone(), 0.0)), orbit.len(), best,
             join(centres.iter().map(|p| name(p)).collect()), join(fixed.iter().map(name).collect()));
    let crad: Vec<(f64, f64)> = (0..8).map(|t| {
        let x = t as f64 / 2.0;
        (x, (0..4).map(|k| (x - k as f64).abs().min(4.0 - (x - k as f64).abs())).fold(0.0, f64::max))
    }).collect();
    let cbest = crad.iter().map(|p| p.1).fold(f64::MAX, f64::min);
    println!("4-cycle, quarter turn: smallest radius {:.1} at {}", cbest,
             join(crad.iter().filter(|p| p.1 == cbest).map(|p| format!("{:.1}", p.0)).collect()));
    // Modular group: S z = -1/z and g = ST, z -> -1/(z + 1), acting on the half-plane.
    let g = (0.0, -1.0, 1.0, 1.0);
    let so = mob((0.0, 2.0), (0.0, -1.0, 1.0, 0.0));
    println!("S: orbit of 2i is 2i and ({:.6}, {:.6}); midpoint height {:.6}, radius {:.6}",
             so.0, so.1, (2.0 * so.1).sqrt(), hp_d((0.0, 2.0), (0.0, 1.0)));
    let orb = [(0.0, 2.0), mob((0.0, 2.0), g), mob(mob((0.0, 2.0), g), g)];
    let rho = (-0.5, 3f64.sqrt() / 2.0);                         // road A: z^2 + z + 1 = 0
    let f = |u: f64, v: f64| orb.iter().map(|&w| hp_cosh(klein_to_hp(u, v), w)).fold(f64::MIN, f64::max);
    let inner = |u: f64| { let h = 0.999999 * (1.0 - u * u).sqrt(); tern(&|v| f(u, v), -h, h) };
    let u0 = tern(&|u| f(u, inner(u)), -0.999999, 0.999999);
    let cen = klein_to_hp(u0, inner(u0));                        // road B: smallest ball centre
    let avg = ((orb[0].0 + orb[1].0 + orb[2].0) / 3.0, (orb[0].1 + orb[1].1 + orb[2].1) / 3.0);
    println!("ST orbit of 2i: {}", join(orb.iter().map(|z| format!("({:.6}, {:.6})", z.0, z.1)).collect()));
    println!("fixed point from z^2 + z + 1 = 0: ({:.6}, {:.6}); smallest ball centre ({:.6}, {:.6}), radius {:.6}",
             rho.0, rho.1, cen.0, cen.1, hp_d(cen, orb[0]));
    println!("coordinate average ({:.6}, {:.6}) is {:.6} from the fixed point and moves {:.6}",
             avg.0, avg.1, hp_d(avg, rho), hp_d(avg, mob(avg, g)));
    println!("T: z -> z + 1 moves i by {} after 1, 10, 100 steps",
             join([1.0, 10.0, 100.0].iter().map(|&n| format!("{:.6}", hp_d((0.0, 1.0), (n, 1.0)))).collect()));
    let h = 0.5f64.sqrt();
    let (np, sp, y, z, myz) = ([0.0, 0.0, 1.0], [0.0, 0.0, -1.0], [1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [h, h, 0.0]);
    let (side, gmed) = (arc(y, z), arc(np, myz)); let glob_gap = cn_gap(gmed, side, side, side);
    println!("globe, pole and two equator points 90 deg apart: side {:.2} km, median {:.2} km, flat median {:.2} km",
             side, gmed, (0.75 * side * side).sqrt());
    println!("antipodal map: north pole {:.2} km and south pole {:.2} km from (0 E); {:.2} and {:.2} km from (90 E)",
             arc(np, y), arc(sp, y), arc(np, z), arc(sp, z));

    assert!((med_a - med_b).abs().max((med_a - med_c).abs()).max((ang.tan() - med_a.tanh() / 1f64.sinh()).abs()) < 1e-9); // three roads; tan(angle)
    assert!(med_a < 3f64.sqrt() && tree_med < flat_med);                // thinner than flat
    assert!(gaps.iter().cloned().fold(f64::MAX, f64::min) > -1e-12 && glob_gap < 0.0);
    assert!((dd - (dd * dd - 1.0).sqrt() - mr).abs() < 1e-12);         // arc passes the side midpoint
    assert!((spd_d(ma, m) - spd_d(ma, mb) / 2.0).abs() < 1e-9 && spd_gap > 0.0);
    assert!(centres.len() == 1 && *centres[0] == (vec![], 0.0) && fixed == vec![(vec![], 0.0)] && best == 2.0);
    assert!(dist(cen, rho) < 1e-6 && hp_d(cen, mob(cen, g)) < 1e-6);   // half-plane: centre = fixed
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
tripod legs 1, 2, 3: sides 3, 4, 5; comparison triangle corner (0, 4)
tree median 1.500000 vs flat median 2.500000; CN: 2.250000 <= 6.250000
pairs of points tested 2601, violations 0, largest room 1.897367
hyperbolic median: law of cosines 1.539380, half-plane coordinates 1.539380, centre 1.112735 + 0.426645 = 1.539380
flat median sqrt 3 = 1.732051; CN: 2.369691 <= 3.000000; corner angle 37.81 deg, flat triangle with base 2 and those base angles: median 0.776051
third corner in the half-plane (2.479117, 1.114915); cosh 2 = 3.762196, cosh 1 = 1.543081, ratio 2.438107
figure, disc corner radius 0.505277, side midpoint radius 0.210144, side arc centre 2.484388, arc radius 2.274244
midpoint of A and B: [[23.7801, 4.5416], [4.5416, 5.9450]]; d(A, M) 0.536412, d(M, B) 0.536412, d(A, B) 1.072824
CN at C: 2.261162 <= 2.267207
tree: 53 vertices, orbit of o-0-1 has 4 points; smallest radius 2.0 at o; fixed by the turn: o
4-cycle, quarter turn: smallest radius 1.5 at 0.5, 1.5, 2.5, 3.5
S: orbit of 2i is 2i and (0.000000, 0.500000); midpoint height 1.000000, radius 0.693147
ST orbit of 2i: (0.000000, 2.000000), (-0.200000, 0.400000), (-1.000000, 0.500000)
fixed point from z^2 + z + 1 = 0: (-0.500000, 0.866025); smallest ball centre (-0.500000, 0.866025), radius 0.909954
coordinate average (-0.400000, 0.966667) is 0.154907 from the fixed point and moves 0.268572
T: z -> z + 1 moves i by 0.962424, 4.624877, 9.210540 after 1, 10, 100 steps
globe, pole and two equator points 90 deg apart: side 10007.54 km, median 10007.54 km, flat median 8666.79 km
antipodal map: north pole 10007.54 km and south pole 10007.54 km from (0 E); 10007.54 and 10007.54 km from (90 E)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Steps 5, 6 and 7 in every geodesic space that passes the CN test, so in every CAT(0) space.

- Take a complete geodesic space, not empty, that passes the CN test. Then any finite group of isometries of it fixes a point.
- Take a complete geodesic space that passes the CN test, and a bounded set Q in it, not empty. Then Q has exactly one circumcentre.
- Take a geodesic space that passes the CN test, complete or not. Then two geodesics between the same two points are the same path.
- The flat 3-4-5 median, the tripod's CN test, the tree's 53 vertices and $`(ST)^3 = -I`$ are checked exactly.

Steps 1 to 4, the hyperbolic median and every centre found by search are left to the Python and Rust checks.

```lean
-- CAT(0) spaces: in a complete geodesic space satisfying the CN inequality, shortest paths are unique, every bounded set has one smallest enclosing ball, and a finite group of isometries fixes a point.
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.UniformSpace.Cauchy
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic

/-! The card's CAT(0) hypothesis is written out as two conditions on a metric space `X`:

* `hgeod`, a geodesic space: any two points `y`, `z` are joined by a path `γ` with
  `γ 0 = y`, `γ (dist y z) = z` and `dist (γ s) (γ t) = |s - t|` on `[0, dist y z]`;
* `hCN`, the CN inequality: for every midpoint `m` of `y` and `z` and every point `x`,
  `d(x, m)^2 ≤ d(x, y)^2 / 2 + d(x, z)^2 / 2 - d(y, z)^2 / 4`.

CAT(0) gives CN at once (take `p = x`, `q = m` in the comparison test), so a theorem assumed
under CN holds in every CAT(0) space. -/

open Metric Set

/-- A midpoint, read off a geodesic at half its length. -/
lemma cat0_midpoint {X : Type*} [MetricSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (p q : X) : ∃ m : X, dist p m = dist p q / 2 ∧ dist m q = dist p q / 2 := by
  obtain ⟨γ, h0, h1, h⟩ := hgeod p q
  have hd : 0 ≤ dist p q := dist_nonneg
  have hA := h 0 ⟨le_rfl, hd⟩ (dist p q / 2) ⟨by linarith, by linarith⟩
  have hB := h (dist p q / 2) ⟨by linarith, by linarith⟩ (dist p q) ⟨hd, le_rfl⟩
  rw [h0] at hA
  rw [h1] at hB
  refine ⟨γ (dist p q / 2), ?_, ?_⟩
  · rw [hA, abs_of_nonpos (by linarith)]; ring
  · rw [hB, abs_of_nonpos (by linarith)]; ring

/-- Two smallest enclosing balls of the same radius have the same centre. -/
lemma cat0_seb_center_unique {X : Type*} [MetricSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hne : Q.Nonempty) (c₁ c₂ : X) (r : ℝ)
    (h1 : Q ⊆ closedBall c₁ r) (h2 : Q ⊆ closedBall c₂ r)
    (hmin : ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r') : c₁ = c₂ := by
  obtain ⟨q0, hq0⟩ := hne
  have hr : 0 ≤ r := le_trans dist_nonneg (mem_closedBall.mp (h1 hq0))
  obtain ⟨m, hm1, hm2⟩ := cat0_midpoint hgeod c₁ c₂
  have hb : ∀ q ∈ Q, dist q m ^ 2 ≤ r ^ 2 - dist c₁ c₂ ^ 2 / 4 := by
    intro q hq
    have a1 := mem_closedBall.mp (h1 hq)
    have a2 := mem_closedBall.mp (h2 hq)
    have s1 : dist q c₁ ^ 2 ≤ r ^ 2 := pow_le_pow_left₀ dist_nonneg a1 2
    have s2 : dist q c₂ ^ 2 ≤ r ^ 2 := pow_le_pow_left₀ dist_nonneg a2 2
    have := hCN q c₁ c₂ m hm1 hm2
    linarith
  have hX0 : 0 ≤ r ^ 2 - dist c₁ c₂ ^ 2 / 4 := le_trans (sq_nonneg _) (hb q0 hq0)
  have hsub : Q ⊆ closedBall m (Real.sqrt (r ^ 2 - dist c₁ c₂ ^ 2 / 4)) := fun q hq =>
    mem_closedBall.mpr ((Real.le_sqrt dist_nonneg hX0).mpr (hb q hq))
  have h3 := (Real.le_sqrt hr hX0).mp (hmin m _ hsub)
  have h4 : dist c₁ c₂ ≤ 0 := by nlinarith [dist_nonneg (x := c₁) (y := c₂)]
  exact dist_le_zero.mp h4

/-- In a complete CN geodesic space a nonempty bounded set has a smallest enclosing ball. -/
lemma cat0_seb_exists {X : Type*} [MetricSpace X] [CompleteSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hQ : Bornology.IsBounded Q) (hne : Q.Nonempty) :
    ∃ c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r' := by
  obtain ⟨q0, hq0⟩ := hne
  set S : Set ℝ := {r | ∃ c, Q ⊆ closedBall c r} with hSdef
  have hSne : S.Nonempty := by
    obtain ⟨r, hr⟩ := hQ.subset_closedBall q0
    exact ⟨r, q0, hr⟩
  have hSlb : ∀ r ∈ S, 0 ≤ r := by
    rintro r ⟨c, hc⟩
    exact le_trans dist_nonneg (mem_closedBall.mp (hc hq0))
  have hSbdd : BddBelow S := ⟨0, hSlb⟩
  set R := sInf S with hRdef
  have hR0 : 0 ≤ R := le_csInf hSne hSlb
  have key : ∀ n : ℕ, ∃ c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      r ^ 2 < R ^ 2 + (1 / ((n : ℝ) + 1)) ^ 2 := by
    intro n
    have hε : 0 < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
    have hlt : R < Real.sqrt (R ^ 2 + (1 / ((n : ℝ) + 1)) ^ 2) :=
      (Real.lt_sqrt hR0).mpr (by nlinarith)
    obtain ⟨r, ⟨c, hc⟩, hr⟩ := exists_lt_of_csInf_lt hSne hlt
    exact ⟨c, r, hc, (Real.lt_sqrt (hSlb r ⟨c, hc⟩)).mp hr⟩
  choose c r hc hr using key
  have hRr : ∀ n, R ≤ r n := fun n => csInf_le hSbdd ⟨c n, hc n⟩
  have mid : ∀ n m, dist (c n) (c m) ^ 2 ≤ 2 * r n ^ 2 + 2 * r m ^ 2 - 4 * R ^ 2 := by
    intro n m
    obtain ⟨μ, h1, h2⟩ := cat0_midpoint hgeod (c n) (c m)
    have hb : ∀ q ∈ Q, dist q μ ^ 2 ≤
        r n ^ 2 / 2 + r m ^ 2 / 2 - dist (c n) (c m) ^ 2 / 4 := by
      intro q hq
      have a1 := mem_closedBall.mp (hc n hq)
      have a2 := mem_closedBall.mp (hc m hq)
      have s1 : dist q (c n) ^ 2 ≤ r n ^ 2 := pow_le_pow_left₀ dist_nonneg a1 2
      have s2 : dist q (c m) ^ 2 ≤ r m ^ 2 := pow_le_pow_left₀ dist_nonneg a2 2
      have := hCN q (c n) (c m) μ h1 h2
      linarith
    have hX0 : 0 ≤ r n ^ 2 / 2 + r m ^ 2 / 2 - dist (c n) (c m) ^ 2 / 4 :=
      le_trans (sq_nonneg _) (hb q0 hq0)
    have hsub : Q ⊆ closedBall μ
        (Real.sqrt (r n ^ 2 / 2 + r m ^ 2 / 2 - dist (c n) (c m) ^ 2 / 4)) := fun q hq =>
      mem_closedBall.mpr ((Real.le_sqrt dist_nonneg hX0).mpr (hb q hq))
    have h3 := (Real.le_sqrt hR0 hX0).mp (csInf_le hSbdd ⟨μ, hsub⟩)
    linarith
  have hcauchy : CauchySeq c := by
    refine cauchySeq_of_le_tendsto_0 (fun N : ℕ => 2 * (1 / ((N : ℝ) + 1))) ?_ ?_
    · intro n m N hn hm
      have hN : (N : ℝ) ≤ n := by exact_mod_cast hn
      have hM : (N : ℝ) ≤ m := by exact_mod_cast hm
      have en : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
      have em : 1 / ((m : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
      have p0 : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
      have p1 : 0 ≤ 1 / ((m : ℝ) + 1) := by positivity
      have sn : (1 / ((n : ℝ) + 1)) ^ 2 ≤ (1 / ((N : ℝ) + 1)) ^ 2 :=
        pow_le_pow_left₀ p0 en 2
      have sm : (1 / ((m : ℝ) + 1)) ^ 2 ≤ (1 / ((N : ℝ) + 1)) ^ 2 :=
        pow_le_pow_left₀ p1 em 2
      have := mid n m
      have := hr n
      have := hr m
      have hsq : dist (c n) (c m) ^ 2 ≤ (2 * (1 / ((N : ℝ) + 1))) ^ 2 := by nlinarith
      have hpos : 0 ≤ 2 * (1 / ((N : ℝ) + 1)) := by positivity
      exact (pow_le_pow_iff_left₀ dist_nonneg hpos two_ne_zero).mp hsq
    · simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
  obtain ⟨c₀, hlim⟩ := cauchySeq_tendsto_of_complete hcauchy
  refine ⟨c₀, R, ?_, fun c' r' h => csInf_le hSbdd ⟨c', h⟩⟩
  intro q hq
  rw [mem_closedBall, dist_comm]
  have t1 : Filter.Tendsto (fun n => dist (c n) q) Filter.atTop (nhds (dist c₀ q)) :=
    hlim.dist tendsto_const_nhds
  have t2 : Filter.Tendsto (fun n : ℕ => R + 1 / ((n : ℝ) + 1)) Filter.atTop (nhds R) := by
    simpa using (tendsto_const_nhds (x := R)).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  refine le_of_tendsto_of_tendsto' t1 t2 (fun n => ?_)
  have a := mem_closedBall.mp (hc n hq)
  rw [dist_comm] at a
  have hε : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
  have hsq : r n ^ 2 ≤ (R + 1 / ((n : ℝ) + 1)) ^ 2 := by nlinarith [hr n]
  have := (pow_le_pow_iff_left₀ (le_trans hR0 (hRr n)) (by positivity) two_ne_zero).mp hsq
  linarith

/-- Existence and uniqueness of the smallest enclosing ball's centre. -/
lemma cat0_seb_existsUnique {X : Type*} [MetricSpace X] [CompleteSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hQ : Bornology.IsBounded Q) (hne : Q.Nonempty) :
    ∃! c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r' := by
  obtain ⟨c, r, hc, hmin⟩ := cat0_seb_exists hgeod hCN Q hQ hne
  refine ⟨c, ⟨r, hc, hmin⟩, ?_⟩
  rintro c' ⟨r', hc', hmin'⟩
  have hrr : r' = r := le_antisymm (hmin' c r hc) (hmin c' r' hc')
  subst hrr
  exact cat0_seb_center_unique hgeod hCN Q hne c' c r' hc' hc hmin'

/-- Bruhat-Tits fixed-point theorem: a finite group of isometries of a complete CAT(0) space
(a complete geodesic space satisfying the CN inequality) fixes a point. -/
theorem bruhat_tits_fixed_point {X : Type*} [MetricSpace X] [CompleteSpace X] [Nonempty X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (G : Type*) [Group G] [Finite G] [MulAction G X] [IsIsometricSMul G X] :
    ∃ c : X, ∀ g : G, g • c = c := by
  obtain ⟨x0⟩ := ‹Nonempty X›
  have hQ : Bornology.IsBounded (range (fun g : G => g • x0)) := (finite_range _).isBounded
  obtain ⟨c, ⟨r, hc, hmin⟩, huniq⟩ :=
    cat0_seb_existsUnique hgeod hCN _ hQ (range_nonempty (fun g : G => g • x0))
  refine ⟨c, fun g => huniq (g • c) ⟨r, ?_, hmin⟩⟩
  rintro q ⟨h, rfl⟩
  rw [mem_closedBall]
  show dist (h • x0) (g • c) ≤ r
  have e : h • x0 = g • ((g⁻¹ * h) • x0) := by rw [smul_smul, mul_inv_cancel_left]
  rw [e, dist_smul]
  exact mem_closedBall.mp (hc ⟨g⁻¹ * h, rfl⟩)

/-- In a complete CAT(0) space every nonempty bounded set `Q` has exactly one smallest
enclosing ball: exactly one centre `c` admits a radius `r` with `Q` inside the closed ball
of radius `r` about `c`, no ball about any point holding `Q` having a smaller radius. -/
theorem unique_smallest_enclosing_ball {X : Type*} [MetricSpace X] [CompleteSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (Q : Set X) (hQ : Bornology.IsBounded Q) (hne : Q.Nonempty) :
    ∃! c : X, ∃ r : ℝ, Q ⊆ closedBall c r ∧
      ∀ c' : X, ∀ r' : ℝ, Q ⊆ closedBall c' r' → r ≤ r' := by
  exact cat0_seb_existsUnique hgeod hCN Q hQ hne

/-- In a CAT(0) space shortest paths are unique: two geodesics from `y` to `z`, each
parametrised by arc length on `[0, d(y, z)]`, agree at every time. -/
theorem geodesic_unique {X : Type*} [MetricSpace X]
    (hgeod : ∀ y z : X, ∃ γ : ℝ → X, γ 0 = y ∧ γ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ s) (γ t) = |s - t|)
    (hCN : ∀ x y z m : X, dist y m = dist y z / 2 → dist m z = dist y z / 2 →
      dist x m ^ 2 ≤ dist x y ^ 2 / 2 + dist x z ^ 2 / 2 - dist y z ^ 2 / 4)
    (y z : X) (γ₁ γ₂ : ℝ → X)
    (h₁ : γ₁ 0 = y ∧ γ₁ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ₁ s) (γ₁ t) = |s - t|)
    (h₂ : γ₂ 0 = y ∧ γ₂ (dist y z) = z ∧
      ∀ s ∈ Icc 0 (dist y z), ∀ t ∈ Icc 0 (dist y z), dist (γ₂ s) (γ₂ t) = |s - t|) :
    ∀ t ∈ Icc 0 (dist y z), γ₁ t = γ₂ t := by
  intro t ht
  obtain ⟨a0, a1, ha⟩ := h₁
  obtain ⟨b0, b1, hb⟩ := h₂
  have hd0 : 0 ≤ dist y z := dist_nonneg
  have e1 : dist y (γ₁ t) = t := by
    have := ha 0 ⟨le_rfl, hd0⟩ t ht
    rw [a0] at this
    rw [this, abs_of_nonpos (by linarith [ht.1])]; ring
  have e2 : dist (γ₁ t) z = dist y z - t := by
    have := ha t ht (dist y z) ⟨hd0, le_rfl⟩
    rw [a1] at this
    rw [this, abs_of_nonpos (by linarith [ht.2])]; ring
  have f1 : dist y (γ₂ t) = t := by
    have := hb 0 ⟨le_rfl, hd0⟩ t ht
    rw [b0] at this
    rw [this, abs_of_nonpos (by linarith [ht.1])]; ring
  have f2 : dist (γ₂ t) z = dist y z - t := by
    have := hb t ht (dist y z) ⟨hd0, le_rfl⟩
    rw [b1] at this
    rw [this, abs_of_nonpos (by linarith [ht.2])]; ring
  obtain ⟨m, hm1, hm2⟩ := cat0_midpoint hgeod (γ₁ t) (γ₂ t)
  have c1 := hCN y (γ₁ t) (γ₂ t) m hm1 hm2
  have c2 := hCN z (γ₁ t) (γ₂ t) m hm1 hm2
  rw [e1, f1] at c1
  rw [dist_comm z (γ₁ t), dist_comm z (γ₂ t), e2, f2, dist_comm z m] at c2
  have tri : dist y z ≤ dist y m + dist m z := dist_triangle _ _ _
  by_contra hne
  have hpos : 0 < dist (γ₁ t) (γ₂ t) := dist_pos.mpr hne
  have k1 : dist y m < t := by
    have hs : dist y m ^ 2 < t ^ 2 := by nlinarith
    exact (pow_lt_pow_iff_left₀ dist_nonneg ht.1 two_ne_zero).mp hs
  have k2 : dist m z < dist y z - t := by
    have hs : dist m z ^ 2 < (dist y z - t) ^ 2 := by nlinarith
    exact (pow_lt_pow_iff_left₀ dist_nonneg (by linarith [ht.2]) two_ne_zero).mp hs
  linarith

/-! Worked numbers from the card. -/

-- The flat 3-4-5 triangle: its median to the side 5 is 5/2 (Apollonius, with equality).
example : (3 : ℚ) ^ 2 / 2 + 4 ^ 2 / 2 - 5 ^ 2 / 4 = (5 / 2) ^ 2 := by norm_num

-- The tripod with legs 1, 2, 3: tree median 3/2, and CN reads 9/4 ≤ 25/4.
example : ((3 : ℚ) / 2) ^ 2 ≤ 3 ^ 2 / 2 + 4 ^ 2 / 2 - 5 ^ 2 / 4 := by norm_num

-- Equilateral triangle of side 2: the CN bound, the flat median squared, is 3.
example : (2 : ℚ) ^ 2 / 2 + 2 ^ 2 / 2 - 2 ^ 2 / 4 = 3 := by norm_num

-- The 4-regular tree out to three steps has 1 + 4 + 12 + 36 = 53 vertices.
example : 1 + 4 + 4 * 3 + 4 * 3 * 3 = 53 := by norm_num

-- The modular group: S = [[0, -1], [1, 0]], T = [[1, 1], [0, 1]], ST = [[0, -1], [1, 1]],
-- with S² = -I and (ST)³ = -I, so as motions S has order 2 and ST order 3.
example : !![(0 : ℤ), -1; 1, 0] * !![1, 1; 0, 1] = !![0, -1; 1, 1] := by decide
example : !![(0 : ℤ), -1; 1, 0] ^ 2 = -1 := by decide
example : !![(0 : ℤ), -1; 1, 1] ^ 3 = -1 := by decide

#print axioms cat0_midpoint
#print axioms cat0_seb_center_unique
#print axioms cat0_seb_exists
#print axioms cat0_seb_existsUnique
#print axioms bruhat_tits_fixed_point
#print axioms unique_smallest_enclosing_ball
#print axioms geodesic_unique
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'cat0_midpoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'cat0_seb_center_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'cat0_seb_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'cat0_seb_existsUnique' depends on axioms: [propext, Classical.choice, Quot.sound]
'bruhat_tits_fixed_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'unique_smallest_enclosing_ball' depends on axioms: [propext, Classical.choice, Quot.sound]
'geodesic_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: give the tripod three equal legs, `LEGS = [1.0, 1.0, 1.0]`. The sides become 2, 2, 2. The tree median falls to 1.000000 against the flat 1.732051, and all 729 pairs still pass.
> - Guess first: double the hyperbolic sides. In `med_a` use `math.cosh(4)` twice over `2 * math.cosh(2)`. The median is 2.670554 against the flat $`2\sqrt3`$ = 3.464102: bigger triangles are relatively thinner. The first assert then fails, because roads B and C still use side 2.
> - Guess first: start the ST orbit at 5i instead of 2i, changing each `2.0` in `orb` to `5.0`. The centre stays at (−0.500000, 0.866025); only the radius grows, to 1.763532. The centre belongs to the group, not to the starting point.
> - Guess first: search with S in place of ST, `G = (0, -1, 1, 0)`. The centre moves to i, (0, 1), radius 0.693147, and the last assert fails, since S fixes i, not $`z_*`$.

---

## The usual mistake

> [!warning]
> **Nonpositive curvature at every point does not make a space CAT(0).** Curvature is local; CAT(0) is global. A loop of road 4 km round is flat everywhere, but between opposite points two routes tie. A quarter turn of the loop has four smallest-ball centres, at 0.5, 1.5, 2.5 and 3.5 km, and fixes none. The space must also be simply connected and complete.
>
> - **Averaging coordinates.** The coordinate average of the ST orbit is (−0.400000, 0.966667). It is 0.154907 from the true fixed point, and ST moves it by 0.268572. A coordinate average depends on the chart; the circumcentre does not.
> - **The wrong comparison triangle.** The flat twin has the same three sides, not the same angles. The hyperbolic triangle's corners are 37.81° each, and no flat triangle has three such angles. Keep the base 2 and its two corner angles instead, and the flat median is 0.776051, below the hyperbolic 1.539380: the test would wrongly call the hyperbolic plane fat.
> - **"Finitely generated" in place of "finite".** T alone generates an infinite group, and it moves i by 9.210540 after 100 steps. The theorem needs a bounded orbit.
> - **Curvature of the wrong sign.** On the globe the antipodal map, a group of order 2, fixes nothing: both poles are 10,007.54 km from every equator point, so no single centre exists.

---

## Where you meet it in real life

- **Evolutionary biology.** The space of all family trees on a fixed set of species is CAT(0) (Billera, Holmes and Vogtmann, 2001). So any set of trees inferred from different genes has a unique average tree.
- **Risk and medical imaging.** Covariance matrices and the diffusion tensors of brain scans live in a CAT(0) manifold. Averages and midpoints are unique there, as in [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md).
- **Matrix groups.** A finite group of invertible matrices acts on the covariance matrices by $`P \mapsto g P g^{\mathsf T}`$, which is an isometry. Its fixed point is an inner product the whole group preserves, so the group is a group of rotations in disguise.
- **The modular group.** $`\mathrm{SL}(2, \mathbb{Z})`$ acts on a tree. Each finite subgroup fixes a vertex, so it sits inside a conjugate of the order-4 group generated by S or the order-6 group generated by ST.
- **Number theory.** Bruhat and Tits proved the theorem in 1972 for matrix groups over the p-adic numbers, acting on buildings, higher-dimensional cousins of trees.

> **Say it back**
> A CAT(0) space is one where every triangle is at most as fat as the flat triangle with the same sides. Trees, flat space and the hyperbolic plane qualify, and so do complete, simply connected manifolds of nonpositive curvature. Along any geodesic, distance squared bends up at least as fast as on a flat sheet, which is the CN inequality. CN forces one midpoint, hence one shortest path, and one smallest ball round any bounded set. A finite group of isometries permutes an orbit, so it must keep that ball's one centre: the Bruhat-Tits fixed point.

---

## What this builds on

- [Length and geodesic spaces](01-geodesic-and-length-spaces.md): metric spaces, path length and shortest paths, the setting for every triangle here.
- [Jacobi field](../05-Riemannian%20Geometry/09-jacobi-fields-and-comparison-theorems.md): with curvature at most zero, nearby geodesics spread at least as fast as flat ones, the local reason triangles are thin.
- [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md): a complete manifold of nonpositive curvature with real numbers, tested here with the CN inequality.
- [Hyperbolic trigonometry](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/10-hyperbolic-trigonometry.md): the law of cosines that proves the hyperbolic plane is CAT(0) and gives the median.
- [Trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/01-trees.md): one route between any two points, which makes every tree triangle a tripod.

## Where this goes next

- [Gromov-Hausdorff distance](03-gromov-hausdorff-distance.md): how far apart two metric spaces are as wholes.
- [Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md): a coarse version of thin triangles that a group's own word distance can satisfy.
- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): $`\mathrm{SL}(2, \mathbb{Z})`$ as the order-4 and order-6 groups glued along $`\{I, -I\}`$.
- [Bass-Serre theory](10-bass-serre-trees.md): the tree such a gluing acts on, where this card's fixed-point theorem places every finite subgroup at a vertex.
- [Coxeter groups](11-coxeter-groups.md): reflection groups, which act on CAT(0) spaces built from their own pieces.
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): discrete groups of hyperbolic motions, whose finite subgroups are rotations about a fixed point.

This card finds the fixed point of a finite group; which infinite groups can act on a CAT(0) space without any bounded orbit, and what such actions reveal, is the question it leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Bridson, Martin R., and André Haefliger. *Metric Spaces of Non-Positive Curvature*. Grundlehren der mathematischen Wissenschaften 319, Springer, 1999. [doi:10.1007/978-3-662-12494-9](https://doi.org/10.1007/978-3-662-12494-9). Part II, chapters 1, 2 and 4: the CAT(0) definition, the CN inequality, the manifold theorem (its global half, Cartan-Hadamard, in chapter 4), circumcentres and the fixed-point theorem.
- Burago, Dmitri, Yuri Burago and Sergei Ivanov. *A Course in Metric Geometry*. Graduate Studies in Mathematics 33, AMS, 2001. [doi:10.1090/gsm/033](https://doi.org/10.1090/gsm/033). Chapter 9: spaces of curvature bounded above and comparison triangles.
- Bruhat, François, and Jacques Tits. "Groupes réductifs sur un corps local: I. Données radicielles valuées." *Publications Mathématiques de l'IHÉS* 41 (1972). [doi:10.1007/BF02715544](https://doi.org/10.1007/BF02715544). The original fixed-point lemma for buildings.
- Billera, Louis J., Susan P. Holmes and Karen Vogtmann. "Geometry of the Space of Phylogenetic Trees." *Advances in Applied Mathematics* 27 (2001). [doi:10.1006/aama.2001.0759](https://doi.org/10.1006/aama.2001.0759). Tree space is CAT(0), so average trees are unique.
- Serre, Jean-Pierre. *Trees*. Springer, 1980. [doi:10.1007/978-3-642-61856-7](https://doi.org/10.1007/978-3-642-61856-7). Finite groups acting on trees, and SL(2, Z) as an amalgam acting on its tree.
