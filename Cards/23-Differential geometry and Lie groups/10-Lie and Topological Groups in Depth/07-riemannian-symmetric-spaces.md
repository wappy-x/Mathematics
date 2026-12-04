# Riemannian symmetric spaces: a space with a distance-keeping mirror at every point, whose curvature is a double bracket `R(X, Y)Z = -[[X, Y], Z]`

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Riemannian symmetric spaces

---

## General Overview

Take the hyperbolic plane drawn as the upper half-plane: the points $`z = x + iy`$ with $`y > 0`$, where a small step $`(dx, dy)`$ has length $`\sqrt{dx^2 + dy^2}/y`$. Distances grow without limit as $`y`$ falls towards 0.

The map $`z \mapsto -1/z`$ keeps every distance. It fixes the point i and turns every direction at i round: an arrow pointing up from i ends up pointing down. Call such a map a **mirror** at i (a point reflection, not a reflection in a line). Moving it around with the other symmetries gives a mirror at every point.

Two mirrors in a row make a slide. The mirror at i, then the mirror at $`q = 1 + i`$, is the map $`z \mapsto (2z + 1)/(z + 1)`$. That is the matrix g = `[[2, 1], [1, 1]]` from [Topological groups](01-topological-groups.md), acting on the half-plane as in [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md). It slides i along a semicircle from −0.618 to 1.618 by 1.925, twice the 0.962 between i and q.

A space with a distance-keeping mirror at every point is a **Riemannian symmetric space**. The mirrors make its geometry algebra. Its curvature at a point, one number per plane of directions, is a bracket of two-by-two matrices taken twice. For the hyperbolic plane it gives −1. Multiplying the direction matrices by $`i = \sqrt{-1}`$ gives +1: the round sphere, its **compact dual**.

**A Riemannian symmetric space is a space with a distance-keeping mirror at every point; the mirrors make it a group G divided by the fixed points K of a group involution, its tangent space becomes the matrices 𝔭 that the involution turns negative, and its curvature is the double bracket $`\mathrm{Rm}(X, Y)Z = -[[X, Y], Z]`$, which flips sign between each noncompact space and its compact dual.**

**What kind of fact this is:** a definition and a theorem. The curvature formula is derived in Why it works from the spread of nearby geodesics; two steps it uses (that geodesics are one-parameter groups, and that a curvature tensor is fixed by its sectional curvatures) are stated with sources. The formula is local. Cartan's list of all symmetric spaces is a global theorem stated, not proved here, with its source.

<p align="center"><img src="../figures/riemannian-symmetric-spaces.svg" alt="The upper half-plane with the semicircle from −0.618 to 1.618 that the house matrix g slides along; the points i, q = 1 + i and g i = 1.5 + 0.5i lie on it, 0.962 apart, and an arrow marks the slide from i to g i" width="420"></p>

The semicircle is the axis of g: the geodesic it slides along. Each half of the red arc is 0.962 long. The mirror at i followed by the mirror at q carries i to $`g\,i = 1.5 + 0.5i`$, twice 0.962 along the axis.

---

## The formula

A symmetric space is a quotient G/K ([Group action and homogeneous space](../06-Lie%20Groups/06-homogeneous-spaces-and-group-actions.md)). Its Lie algebra 𝔤, the matrices tangent to G at the identity, splits in two, and the curvature lives in the brackets:

```math
\mathfrak{g} = \mathfrak{k} \oplus \mathfrak{p}, \qquad [\mathfrak{p}, \mathfrak{p}] \subset \mathfrak{k}, \qquad \mathrm{Rm}(X, Y)Z = -[[X, Y], Z] \quad \text{for } X, Y, Z \in \mathfrak{p}
```

The sectional curvature of the plane of X and Y follows, as in [Riemann curvature tensor](../05-Riemannian%20Geometry/06-riemann-curvature-tensor.md):

```math
\mathrm{sec}(X, Y) = \frac{\langle \mathrm{Rm}(X, Y)Y, X \rangle}{\langle X, X\rangle \langle Y, Y\rangle - \langle X, Y\rangle^2} = -\frac{\langle [[X, Y], Y], X \rangle}{\langle X, X\rangle \langle Y, Y\rangle - \langle X, Y\rangle^2}
```

**Read it aloud:** "Bracket the two directions, bracket the result with the second direction again, and change the sign: that is how much the space bends in the plane of the two directions."

The title writes the curvature as R; this wing keeps R for the globe's radius, so the card writes Rm.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| M, o, $`d`$ | the space, a chosen base point, and distance in M | upper half-plane, $`o = i`$, $`d(i, q) = 0.962424`$ | — |
| $`s_p`$, q | the mirror at the point $`p`$: fixes $`p`$, keeps distances, turns every direction at $`p`$ round; q is the second mirror's point | $`s_i(z) = -1/z`$, slope −1 at i; $`q = 1 + i`$ | — |
| G, K, g | the group of motions (products of mirrors), the motions that fix o, and one motion | SL(2, ℝ) (real 2 × 2 matrices of determinant 1), SO(2) (rotations), g = `[[2, 1], [1, 1]]` | a bigger trace slides further |
| $`\sigma`$ | the involution (a map that undoes itself) $`\sigma(g) = s_o\, g\, s_o`$ | $`\sigma(g) = (g^T)^{-1}`$, the inverse of the transpose | — |
| 𝔤, 𝔨, 𝔭 | the Lie algebra, its part that $`\sigma`$ keeps, and its part that $`\sigma`$ negates; 𝔭 is the tangent space at o | traceless matrices; skew matrices; symmetric traceless matrices | dimension of 𝔭 = dimension of M |
| X, Y, $`Z`$; H, E | directions at o, as matrices in 𝔭; H and E span the algebra of the mirror-free group AN | X = `[[0.5, 0], [0, -0.5]]`, Y = `[[0, 0.5], [0.5, 0]]`; H = X, E = `[[0, 1], [0, 0]]` | — |
| $`[A, B]`$, $`\mathrm{ad}\, A`$ | the bracket $`AB - BA`$, and the map $`B \mapsto [A, B]`$ | $`[X, Y]`$ = `[[0, 0.5], [-0.5, 0]]` | bigger bracket, more bending |
| $`\langle A, B \rangle`$, $`\lVert A \rVert_F`$ | the metric at o, $`2\,\mathrm{tr}(AB)`$ with tr the sum of the diagonal; the square root of the sum of squared entries | $`\langle X, X\rangle = 1`$ | doubling the metric halves every curvature |
| $`\exp`$, $`\log`$, $`P`$ | the matrix exponential series and its inverse; $`P = g\,g^T`$ stands for the point $`g\,o`$ in the code | $`\log g`$ = `[[0.4304, 0.8608], [0.8608, -0.4304]]` | — |
| $`\gamma(t)`$, $`J(t)`$, $`\varepsilon`$, $`r`$, $`C`$ | a geodesic; the Jacobi field: the gap to a neighbouring geodesic whose start is tilted by $`\varepsilon Y`$, divided by $`\varepsilon`$; a circle's radius and circumference | $`J(t) = \sinh(t)\,Y`$; $`C(1) = 7.384007`$ | — |
| $`\mathrm{Rm}`$, $`\mathrm{sec}`$, $`\nabla`$ | the curvature tensor, the sectional curvature (per unit length squared), and the covariant derivative they are built from | $`\mathrm{Rm}(X, Y)Y = -X`$, sec = −1 | — |
| i𝔭, $`G_u/K`$, rank | the compact dual (𝔭 times $`i = \sqrt{-1}`$, in a compact group $`G_u`$); rank, the dimension of the largest flat, a set of directions whose brackets all vanish | SU(2)/SO(2), sec = +1; rank 1, and $`n - 1`$ for SL(n, ℝ)/SO(n) | more rank, more flat directions |

### When it holds

- **A mirror at every point, not only a motion to every point.** The upper half-plane is also moved around by the group AN of maps $`z \mapsto az + b`$ with $`a > 0`$, which has no mirror. Its algebra has no 𝔨 to catch $`[\mathfrak{p}, \mathfrak{p}]`$, and the formula gives 0 instead of −1.
- **A stated scale for the metric.** The metric on 𝔭 must be one that K preserves, and that fixes it only up to a scale on each irreducible piece. Use $`\mathrm{tr}(XY)`$ instead of $`2\,\mathrm{tr}(XY)`$, which K preserves just as well, and the hyperbolic plane's curvature becomes −2.
- **The wing's sign convention for Rm.** The formula assumes $`\mathrm{Rm}(X,Y)Z = \nabla_X\nabla_Y Z - \nabla_Y\nabla_X Z - \nabla_{[X,Y]}Z`$. Books with the opposite sign write $`+[[X, Y], Z]`$; the sectional curvature is the same.
- **Local formula, global list.** The bracket formula holds near every point of any space with mirrors nearby (a **locally symmetric** space, such as a closed hyperbolic surface). Cartan's list describes only complete, simply connected spaces (one piece, no holes, every geodesic runs forever).

---

## Why it works

### Step 0: a mirror kills everything odd

A mirror $`s_o`$ turns every direction at o round: $`v \mapsto -v`$. Any quantity built from $`m`$ directions picks up a factor $`(-1)^m`$. If the mirror keeps distances, it keeps every quantity made from the metric, so a quantity with an odd number of slots must equal its own negative: it is 0.

The derivative of the curvature, $`\nabla \mathrm{Rm}`$, has five slots, so it is 0. The curvature is the same in every parallel frame, which is why brackets at one point can describe the whole space.

### Step 1: two mirrors make a slide, and the slides make a group

Let $`\gamma`$ be a geodesic through o. The mirror at o sends $`\gamma(t)`$ to $`\gamma(-t)`$. The mirror at $`\gamma(c)`$ sends $`\gamma(c + t)`$ to $`\gamma(c - t)`$. Composed, they send $`\gamma(t)`$ to $`\gamma(t + 2c)`$: a slide along $`\gamma`$ by twice the gap between the mirrors.

In the house example, $`s_q \circ s_i = g`$. The checks confirm it at three test points, and confirm that $`d(i, q) = 0.962424`$ is half of $`d(i, g\,i) = 1.924847`$. Any two points of a complete space lie on a geodesic, so the mirror at their midpoint swaps them. The motions therefore reach every point, and $`M = G/K`$ with K the motions fixing o.

### Step 2: the mirror at o becomes an involution of the group

Set $`\sigma(g) = s_o\, g\, s_o`$. Applying it twice gives g back, since $`s_o s_o`$ is the identity. Take a motion $`k`$ that fixes o. Then $`k\, s_o\, k^{-1}`$ also fixes o and turns every direction there round. A distance-keeping map is fixed by where it sends one point and how it turns the directions there, so $`k\, s_o\, k^{-1} = s_o`$, and $`\sigma(k) = k`$. So K sits inside the fixed points of $`\sigma`$.

For the half-plane, $`s_i`$ is the matrix `[[0, -1], [1, 0]]`. Conjugating any g of determinant 1 by it gives $`(g^T)^{-1}`$. Its fixed points solve $`g^T g = I`$: the rotations SO(2), exactly the motions that fix i.

### Step 3: the involution splits the algebra by sign

On the algebra, $`\sigma`$ acts by $`A \mapsto -A^T`$. Its square is the identity, so every $`A`$ splits into a part it keeps (𝔨, here the skew matrices) and a part it negates (𝔭, here the symmetric traceless matrices).

The bracket multiplies the signs. Two negated parts give a kept part: $`[\mathfrak{p}, \mathfrak{p}] \subset \mathfrak{k}`$. The example shows it: $`[X, Y]`$ = `[[0, 0.5], [-0.5, 0]]` is skew.

𝔭 is the tangent space at o. A matrix X gives the velocity of $`\exp(tX)\,o`$ at $`t = 0`$. At i, X moves straight up at speed 1 and Y moves sideways at speed 1, matching $`\langle X, X\rangle = \langle Y, Y\rangle = 1`$ and $`\langle X, Y\rangle = 0`$.

### Step 4: geodesics and parallel transport are one-parameter groups

The geodesic leaving o in the direction X is $`\gamma(t) = \exp(tX)\,o`$ (stated with its source: Helgason, chapter IV). The house example is one: $`\log g`$ = `[[0.4304, 0.8608], [0.8608, -0.4304]]` lies in 𝔭, and $`\exp(t \log g)\,i`$ runs along the semicircle.

The slide $`\exp(tX)`$ carries vectors at o to vectors at $`\gamma(t)`$ by parallel transport ([Geodesic and exponential map](../05-Riemannian%20Geometry/04-geodesics-and-the-exponential-map.md)). The reason: it is two mirrors on $`\gamma`$, each turns a parallel field along $`\gamma`$ into minus a parallel field, and two minus signs cancel.

### Step 5: curvature from the spread of nearby geodesics

Start two geodesics from o in the directions X and $`X + \varepsilon Y`$, with $`\varepsilon`$ small. Their gap, divided by $`\varepsilon`$, is the **Jacobi field** $`J(t)`$. Brought back to o by the slide, it is a series in brackets:

```math
J(t) = tY + \frac{t^3}{3!}[X, [X, Y]] + \frac{t^5}{5!}[X, [X, [X, [X, Y]]]] + \cdots
```

Differentiate twice: $`J'' = [X, [X, J]]`$. The Jacobi equation says $`J'' = -\mathrm{Rm}(J, X)X`$, so

```math
\mathrm{Rm}(Y, X)X = -[X, [X, Y]] = -[[Y, X], X].
```

A curvature tensor is fixed by these values, so $`\mathrm{Rm}(X, Y)Z = -[[X, Y], Z]`$ for all three slots (Helgason, chapter IV, Theorem 4.2).

In the example $`[X, [X, Y]] = Y`$, so $`J(t) = \sinh(t)\,Y`$. Geodesics from i spread like $`\sinh t`$, and a circle of radius $`r`$ has circumference $`2\pi \sinh r`$: the signature of curvature −1. The checks measure that circumference directly in road 2.

<details>
<summary>Detailed proof: why the Jacobi field is that series</summary>

The derivative of the matrix exponential in a direction $`B`$ is

$`\displaystyle \frac{d}{d\varepsilon}\Big|_{0} \exp(A + \varepsilon B) = \exp(A) \sum_{k \ge 0} \frac{(-1)^k}{(k+1)!} (\mathrm{ad}\, A)^k B, \qquad \mathrm{ad}\, A\,(B) = [A, B].`$

Put $`A = tX`$ and $`B = tY`$. Bracketing with $`X \in \mathfrak{p}`$ swaps 𝔨 and 𝔭, so $`(\mathrm{ad}\, X)^k Y`$ lies in 𝔭 for even $`k`$ and in 𝔨 for odd $`k`$. A vector in 𝔨 moves o at speed 0, because K fixes o. Only even $`k = 2m`$ survive, with $`m`$ = 0, 1, 2 and so on:

$`\displaystyle J(t) = d\exp(tX)\Big[\sum_{m \ge 0} \frac{t^{2m+1}}{(2m+1)!} (\mathrm{ad}\, X)^{2m} Y\Big].`$

By Step 4, $`d\exp(tX)`$ is parallel transport, so in a parallel frame the bracket is $`J(t)`$ itself. Differentiating twice lowers each power of $`t`$ by two and leaves one factor $`(\mathrm{ad}\, X)^2`$ in front:

$`\displaystyle J''(t) = (\mathrm{ad}\, X)^2 J(t).`$

The Jacobi equation along a geodesic with velocity X is $`J'' + \mathrm{Rm}(J, X)X = 0`$. Matching gives $`\mathrm{Rm}(J, X)X = -[X, [X, J]]`$. The map $`(X, Y, Z) \mapsto -[[X, Y], Z]`$ has the four symmetries of a curvature tensor and agrees with Rm whenever its second and third slots are equal. A curvature tensor is determined by those values. So the two agree everywhere.

</details>

### Step 6: the compact dual flips the sign

Multiply 𝔭 by i. The set $`\mathfrak{k} \oplus i\mathfrak{p}`$ is again closed under brackets, because $`[iX, iY] = -[X, Y]`$ still lies in 𝔨. For SL(2, ℝ) it gives the algebra of SU(2), a compact group (closed and bounded). The quotient SU(2)/SO(2) is the round sphere of radius 1.

Use the metric $`-2\,\mathrm{tr}(XY)`$, which is positive on i𝔭. A double bracket of three factors from i𝔭 picks up $`i^3 = -i`$, one extra minus sign beyond the i that puts it back in i𝔭. So every sectional curvature flips: −1 becomes +1. The Jacobi field becomes $`\sin(t)\,Y`$, and circles have circumference $`2\pi \sin r`$.

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Circumference of a circle around o, measured in the matrix model"
    x-axis "radius r (units of length)" [0.00, 0.25, 0.50, 0.75, 1.00, 1.25, 1.50, 1.75, 2.00]
    y-axis "circumference C (units of length)" 0 --> 24
    line [0.00, 1.59, 3.27, 5.17, 7.38, 10.07, 13.38, 17.53, 22.79]
    line [0.00, 1.57, 3.14, 4.71, 6.28, 7.85, 9.42, 11.00, 12.57]
    line [0.00, 1.55, 3.01, 4.28, 5.29, 5.96, 6.27, 6.18, 5.71]
```

Orange: SL(2, ℝ)/SO(2), the hyperbolic plane, measured at 1024 steps; it tracks $`2\pi \sinh r`$. Green: the flat plane, $`2\pi r`$. Dark blue: SU(2)/SO(2), the sphere, tracking $`2\pi \sin r`$; it peaks near $`r = 1.50`$, at the equator, then shrinks. One sign flip in the brackets splits the two curves on opposite sides of the flat line.

### Step 7: never positive on the noncompact side, and the rank

For real matrices, $`[X, Y]`$ is skew, and a short trace calculation gives

```math
\mathrm{sec}(X, Y) = -\frac{2\,\lVert [X, Y] \rVert_F^2}{\langle X, X\rangle \langle Y, Y\rangle - \langle X, Y\rangle^2} \le 0,
```

where $`\lVert A \rVert_F`$ is the square root of the sum of the squared entries. So SL(n, ℝ)/SO(n) is curved, never positively; the same argument, with the involution in place of the transpose, covers every noncompact symmetric space. This proves, for the determinant-1 part, what [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md) stated in its Step 6.

Concretely, SL(n, ℝ)/SO(n) is the set of positive-definite matrices of determinant 1, through the map $`gK \mapsto g\,g^T`$, the code's model P. The map is well defined, since $`(gk)(gk)^T = g\,g^T`$ for a rotation k; one to one, since $`g\,g^T = h\,h^T`$ makes $`h^{-1}g`$ a rotation; and onto, since every such P is $`\sqrt{P}\,\sqrt{P}^T`$.

The curvature is 0 exactly when X and Y commute. A set of directions that all commute sweeps out a flat subspace, and the largest such dimension is the **rank**. In SL(3, ℝ)/SO(3) the planes through X = `diag(0.5, -0.5, 0)` range from −1 up to 0 (What breaks lists three).

The diagonal traceless matrices commute, so they form a flat of dimension $`n - 1`$; no larger flat exists. The checks count it by exact elimination for $`n`$ = 2, 3, 4, 5: ranks 1, 2, 3, 4, in spaces of dimension 2, 5, 9, 14. Rank 2 or more means flat planes beside curved ones, so the curvature cannot be constant. Among simply connected rank-one spaces, only the spheres and the real hyperbolic spaces have constant curvature: the [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md) models.

### Step 8: Cartan's list, in outline

**Theorem, stated, not proved here** (Cartan, 1926; Helgason, chapter X). A complete, simply connected symmetric space is a product of a flat space, spaces of compact type and spaces of noncompact type. Each irreducible noncompact space is one of these, and each has a compact dual with the same K:

| Family | Noncompact space | Compact dual | Dimension | Rank |
| --- | --- | --- | --- | --- |
| AI | SL(n, ℝ)/SO(n) | SU(n)/SO(n) | n(n + 1)/2 − 1 | n − 1 |
| AII | SU*(2n)/Sp(n) | SU(2n)/Sp(n) | (n − 1)(2n + 1) | n − 1 |
| AIII | SU(a, b)/S(U(a) × U(b)) | complex Grassmannian | 2ab | min(a, b) |
| BDI | SO(a, b)/SO(a) × SO(b) | real Grassmannian | ab | min(a, b) |
| DIII | SO*(2n)/U(n) | SO(2n)/U(n) | n(n − 1) | n/2 rounded down |
| CI | Sp(2n, ℝ)/U(n) | Sp(n)/U(n) | n(n + 1) | n |
| CII | Sp(a, b)/Sp(a) × Sp(b) | quaternionic Grassmannian | 4ab | min(a, b) |
| exceptional | twelve spaces from E6, E7, E8, F4, G2 | their duals | — | — |
| group type | G_ℂ/G, G_ℂ the complex form of G | a compact Lie group G | dim G | rank of G |

Here n, a and b are positive whole numbers, and a Grassmannian is the space of all a-dimensional subspaces of an (a + b)-dimensional space. Hyperbolic n-space is BDI with b = 1, rank 1. The rank-one spaces are the real, complex and quaternionic hyperbolic spaces and the octonionic hyperbolic plane; their duals are the spheres and projective spaces.

---

## Worked numbers, by hand

The hyperbolic plane SL(2, ℝ)/SO(2) at $`o = i`$, with X = `[[0.5, 0], [0, -0.5]]` and Y = `[[0, 0.5], [0.5, 0]]`.

| Step | Arithmetic | Value |
| --- | --- | --- |
| 1. Lengths | $`\langle X, X\rangle = 2(0.25 + 0.25)`$; the same for Y; $`\langle X, Y\rangle = 2 \times 0`$ | 1, 1, 0 |
| 2. $`XY`$ and $`YX`$ | row times column | `[[0, 0.25], [-0.25, 0]]`, `[[0, -0.25], [0.25, 0]]` |
| 3. $`[X, Y]`$ | $`XY - YX`$ | `[[0, 0.5], [-0.5, 0]]`, skew, in 𝔨 |
| 4. $`[[X, Y], Y]`$ | the same rule again | `[[0.5, 0], [0, -0.5]]` $`= X`$ |
| 5. $`\mathrm{Rm}(X, Y)Y`$ | minus step 4 | $`-X`$ |
| 6. sec | $`\langle -X, X\rangle / (1 \times 1 - 0^2)`$ | **−1** |
| 7. Compact dual | $`[iX, iY] = -[X, Y]`$, then $`[[iX, iY], iY] = -iX`$, so $`\mathrm{Rm} = iX`$; metric $`-2\,\mathrm{tr}`$ gives $`\langle iX, iX\rangle = 1`$ | **+1** |
| 8. House: $`\log g`$ | eigenvalues of g are $`(3 \pm \sqrt{5})/2`$ = 2.618034 and 0.381966; logs $`\pm 0.962424`$ | `[[0.4304, 0.8608], [0.8608, -0.4304]]` |
| 9. Length of the slide | $`\sqrt{2\,\mathrm{tr}((\log g)^2)} = \sqrt{2 \times 2 \times 0.962424^2}`$ | **1.924847** $`= 2\,\mathrm{arccosh}(3/2)`$ |

So the bracket of two traceless symmetric matrices says the half-plane bends at −1 per unit length squared, the sphere at +1, and the house matrix slides 1.924847 along its axis.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop the minus sign in $`-[[X, Y], Z]`$ | sec +1.000000 | The hyperbolic plane is read as a sphere. Under the wing's sign convention the minus is essential. |
| Metric $`\mathrm{tr}(XY)`$ instead of $`2\,\mathrm{tr}(XY)`$ | sec −2.000000; slide length 1.361073 | The scale changed. The space is the same shape, shrunk by the square root of 2, so it bends twice as hard. |
| Apply the formula to the AN group, $`H = X`$, $`E`$ = `[[0, 1], [0, 0]]` | sec 0.000000, true −1.000000 | AN moves the half-plane around but has no mirror. $`[H, E] = E`$, and $`[[H, E], E] = 0`$. |
| Read SL(3, ℝ)/SO(3)'s curvature from one plane | −1 claimed; other planes −0.25 and 0 | Rank 2: the space has flat planes, so no single number describes it. |

---

## Code, from first principles, and it actually runs

The script builds complex matrices, brackets, a series exponential and an exact elimination by hand. It reaches each answer by independent roads.

- **Curvature, road 1:** the double bracket on 𝔭 and on i𝔭.
- **Curvature, road 2:** no brackets. The space is modelled by the matrices $`P = g\,g^T`$, with length $`ds^2 = \pm\tfrac12 \mathrm{tr}\big((P^{-1}dP)^2\big)`$. The script walks a circle of radius 1 around o at 16 and 1024 steps, measures its length, and solves for the constant curvature that gives that length.
- **The house slide:** the size of $`\log g`$, the half-plane distance $`\mathrm{arccosh}\big(1 + |z - w|^2/(2\,\mathrm{Im}\,z\,\mathrm{Im}\,w)\big)`$, and $`2\,\mathrm{arccosh}(\mathrm{tr}\,g/2)`$. Then the mirror at i is checked to fix i and turn both directions there round (slope −1), and the two mirrors are composed and compared with g.
- **Rank:** flat dimension by exact elimination against $`n - 1`$; the dimension of 𝔭 against $`\dim G - \dim K`$.

### Python

```python
# Riemannian symmetric spaces: curvature from brackets, checked against circles measured in the space.
# Standard library only. Matrices are lists of rows of complex numbers; every tool is written out.
from math import pi, log, sqrt, sin, cos, sinh, acosh

def mul(A, B): return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def lin(A, B, s, t): return [[s * a + t * b for a, b in zip(r, q)] for r, q in zip(A, B)]
def br(A, B): return lin(mul(A, B), mul(B, A), 1, -1)            # the bracket [A, B] = AB - BA
def tr(A): return sum(A[i][i] for i in range(len(A)))
def eye(n): return [[complex(i == j) for j in range(n)] for i in range(n)]
def unit(n, i, j): return [[complex((a, b) == (i, j)) for b in range(n)] for a in range(n)]
def expm(A):                                                       # power series, 40 terms
    S = T = eye(len(A))
    for k in range(1, 40): T = lin(mul(T, A), T, 1 / k, 0); S = lin(S, T, 1, 1)
    return S
def ip(A, B, s): return (s * 2 * tr(mul(A, B))).real            # <A, B> = 2 tr(AB), sign s = -1 on the compact side
def rm(X, Y, Z): return lin(br(br(X, Y), Z), Z, -1, 0)           # Rm(X, Y)Z = -[[X, Y], Z]
def sec(X, Y, s): return ip(rm(X, Y, Y), X, s) / (ip(X, X, s) * ip(Y, Y, s) - ip(X, Y, s) ** 2)
def f(x): return 0.0 if abs(x) < 5e-13 else x
def show(A): return "[" + ", ".join("[" + ", ".join(f"{f(a.real):.4f}" for a in r) + "]" for r in A) + "]"
def gap(A, B): return max(abs(a - b) for r, q in zip(A, B) for a, b in zip(r, q))
def yn(ok): return "yes" if ok else "no"

X = [[0.5 + 0j, 0j], [0j, -0.5 + 0j]]                             # stretch along the axes
Y = [[0j, 0.5 + 0j], [0.5 + 0j, 0j]]                              # stretch along the diagonals
iX, iY = lin(X, X, 1j, 0), lin(Y, Y, 1j, 0)                       # the same directions on the compact dual
XY = br(X, Y)
print(f"<X, X> {ip(X, X, 1):.6f}, <Y, Y> {ip(Y, Y, 1):.6f}, <X, Y> {f(ip(X, Y, 1)):.6f}")
print(f"XY = {show(mul(X, Y))}, YX = {show(mul(Y, X))}")
skew = gap([[-XY[j][i] for j in range(2)] for i in range(2)], XY) < 1e-15 and abs(XY[0][1]) > 0
print(f"[X, Y] = {show(XY)}, nonzero and skew, so it lies in k, not p: {yn(skew)}")
print(f"Rm(X, Y)Y = {show(rm(X, Y, Y))}, equals -X: {yn(gap(rm(X, Y, Y), lin(X, X, -1, 0)) < 1e-15)}")
k_h, k_s = sec(X, Y, 1), sec(iX, iY, -1)
print(f"road 1, brackets: sec SL(2,R)/SO(2) {k_h:.6f}, sec SU(2)/SO(2) {k_s:.6f}")

# road 2: walk the circle of radius r around o in the matrix model P = g g^T, measure its length
# with ds^2 = +-(1/2) tr((P^-1 dP)^2), then find the constant curvature K that gives that length
def circle(r, s, N):
    c = 2 * r * (1 if s > 0 else 1j)
    P = lambda t, e: expm(lin(lin(X, Y, cos(t), sin(t)), X, e * c, 0))
    L = 0.0
    for k in range(N):
        a, b = 2 * pi * k / N, 2 * pi * (k + 1) / N
        M = mul(P((a + b) / 2, -1), lin(P(b, 1), P(a, 1), 1, -1))
        L += sqrt(s * 0.5 * tr(mul(M, M)).real)
    return L
def SK(K, r): return sin(sqrt(K) * r) / sqrt(K) if K > 0 else (sinh(sqrt(-K) * r) / sqrt(-K) if K < 0 else r)
def K_from(C, r):
    lo, hi = -4.0, 4.0
    for _ in range(100):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if 2 * pi * SK(mid, r) > C else (lo, mid)
    return (lo + hi) / 2
for N in (16, 1024):
    ch, cs = circle(1.0, 1, N), circle(1.0, -1, N)
    print(f"road 2, circle r = 1, {N} steps: hyperbolic C {ch:.6f} so K {K_from(ch, 1.0):.6f}; sphere C {cs:.6f} so K {K_from(cs, 1.0):.6f}")
assert abs(K_from(ch, 1.0) - k_h) < 1e-4 and abs(K_from(cs, 1.0) - k_s) < 1e-4
print(f"exact: 2 pi sinh 1 = {2 * pi * sinh(1):.6f}, 2 pi sin 1 = {2 * pi * sin(1):.6f}")

# the house example: g = [[2, 1], [1, 1]] on the upper half-plane
def mob(A, z): return (A[0][0] * z + A[0][1]) / (A[1][0] * z + A[1][1])
def dH(z, w): return acosh(1 + abs(z - w) ** 2 / (2 * z.imag * w.imag))
def house(g):
    t = tr(g).real; lam = (t + sqrt(t * t - 4)) / 2; root = sqrt(t * t - 4) / 2
    L = lin(lin(g, eye(2), 1, -t / 2), g, log(lam) / root, 0)    # log g: g = (t/2) I + root N with N^2 = I
    assert gap(expm(L), g) < 1e-12
    return L, sqrt(ip(L, L, 1)), dH(1j, mob(g, 1j)), 2 * acosh(t / 2)
g = [[2 + 0j, 1 + 0j], [1 + 0j, 1 + 0j]]
Lg, d1, d2, d3 = house(g)
fx = ((1 - sqrt(5)) / 2, (1 + sqrt(5)) / 2)
print(f"house g: trace 3, eigenvalues {(3 + sqrt(5)) / 2:.6f} and {(3 - sqrt(5)) / 2:.6f}, fixed points {fx[0]:.6f} and {fx[1]:.6f}, axis centre 0.5 radius {sqrt(5) / 2:.6f}")
print(f"log g = {show(Lg)}; |log g| {d1:.6f}, half-plane d(i, g i) {d2:.6f}, 2 arccosh(3/2) {d3:.6f}")
assert abs(d1 - d2) < 1e-12 and abs(d1 - d3) < 1e-12
h = lin(lin(g, eye(2), 1, 1), g, 1 / sqrt(5), 0)                  # square root of g: (g + I) / sqrt(tr g + 2)
q, gi = mob(h, 1j), mob(g, 1j)
print(f"g i = {gi.real:.6f} + {gi.imag:.6f}i; midpoint q = h i = {q.real:.6f} + {q.imag:.6f}i; d(i, q) {dH(1j, q):.6f}, d(q, g i) {dH(q, gi):.6f}")
s_i = lambda z: -1 / z
sl = [(s_i(1j + e) - s_i(1j - e)) / (2 * e) for e in (1e-6, 1e-6j)]          # slope of s_i at i, across and up
s_q = lambda z: mob(h, s_i(mob([[h[1][1], -h[0][1]], [-h[1][0], h[0][0]]], z)))   # mirror at q = h (mirror at i) h^-1
ok = all(abs(s_q(s_i(z)) - mob(g, z)) < 1e-12 for z in (0.3 + 0.7j, -2 + 1j, 5 + 0.1j))
print(f"mirror at i: z -> -1/z, fixes i: {yn(abs(s_i(1j) - 1j) < 1e-15)}, slope at i {sl[0].real:.6f}; mirror at q after mirror at i equals g: {yn(ok)}")
print("figure, axis centre (0.5, 0) radius 1.118034, ends (-0.618034, 0) (1.618034, 0), points i (0, 1), q (1, 1), g i (1.5, 0.5)")
assert ok and abs(s_i(1j) - 1j) < 1e-15 and all(abs(v + 1) < 1e-6 for v in sl) and all(abs(abs(z - 0.5) - sqrt(5) / 2) < 1e-12 for z in (1j, q, gi)) and abs(dH(1j, q) - d1 / 2) < 1e-12

# what breaks
print(f"wrong: drop the minus sign, sec {-k_h:.6f}; metric tr(XY) instead of 2 tr(XY): sec {k_h * 2:.6f}, |log g| {d1 / sqrt(2):.6f}")
H, E = [[0.5 + 0j, 0j], [0j, -0.5 + 0j]], [[0j, 1 + 0j], [0j, 0j]]   # the AN group: x + iy -> y z + x, no mirror
vel = [(mob(expm(lin(A, A, 1e-6, 0)), 1j) - mob(expm(lin(A, A, -1e-6, 0)), 1j)) / 2e-6 for A in (H, E, Y)]
naive = -(br(br(H, E), E)[0][0].real * 2)                          # -<[[H, E], E], H>: minus its H-coefficient
print(f"velocities at i: H = X gives {vel[0].imag:.6f}i, E gives {vel[1].real:.6f}, Y gives {vel[2].real:.6f}")
print(f"wrong: AN group, [H, E] = E: {yn(gap(br(H, E), E) < 1e-15)}, naive sec {f(naive):.6f}, true {k_h:.6f}")
assert skew and abs(naive - k_h) > 0.5
d = lambda *a: [[complex(a[i]) if i == j else 0j for j in range(3)] for i in range(3)]
X3, F3 = d(0.5, -0.5, 0), d(1 / sqrt(12), 1 / sqrt(12), -2 / sqrt(12))
P12, P13 = [lin(unit(3, i, j), unit(3, j, i), 0.5, 0.5) for i, j in ((0, 1), (0, 2))]
planes = [(X3, P12), (X3, P13), (X3, F3)]
nc = [sec(A, B, 1) for A, B in planes]
cp = [sec(lin(A, A, 1j, 0), lin(B, B, 1j, 0), -1) for A, B in planes]
print("SL(3,R)/SO(3) planes: sec " + ", ".join(f"{f(v):.6f}" for v in nc) + "; SU(3)/SO(3): " + ", ".join(f"{f(v):.6f}" for v in cp))
assert abs(nc[2]) < 1e-12 and abs(nc[1] + 0.25) < 1e-12 and all(abs(a + b) < 1e-12 for a, b in zip(nc, cp))

# rank: dimension of the largest flat (commuting) subspace of p, by exact elimination
def rank(rows):
    rows, rk = [r[:] for r in rows], 0
    for c in range(len(rows[0])):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c] != 0), None)
        if piv is None: continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        for i in range(len(rows)):
            if i != rk and rows[i][c] != 0:
                rows[i] = [rows[rk][c] * a - rows[i][c] * b for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk
out = []
for n in (2, 3, 4, 5):
    basis = [[[int(a == b == i) - int(a == b == n - 1) for b in range(n)] for a in range(n)] for i in range(n - 1)]
    basis += [[[int({a, b} == {i, j}) for b in range(n)] for a in range(n)] for i in range(n) for j in range(i + 1, n)]
    Hn = [[(n + 1 - 2 * (a + 1)) * (a == b) for b in range(n)] for a in range(n)]
    cols = [sum(br(Hn, B), []) for B in basis]                     # [H, B] flattened, one column per basis matrix
    flat = len(basis) - rank([list(r) for r in zip(*cols)])
    assert len(basis) == (n * n - 1) - n * (n - 1) // 2 and flat == n - 1
    out.append(f"n = {n}: dim p {len(basis)}, rank {flat}")
print("SL(n,R)/SO(n): " + "; ".join(out))

ai = sqrt(2 * (log(((3 + sqrt(5)) / 2) ** 2)) ** 2)                 # affine-invariant distance from I to g g^T = g^2
print(f"covariance ruler: d(I, g g^T) {ai:.6f} = sqrt 2 x {d1:.6f}, so sec {k_h / 2:.6f}")
assert abs(ai - sqrt(2) * d1) < 1e-12
rs = [0.25 * k for k in range(9)]
print("chart r: " + ", ".join(f"{r:.2f}" for r in rs))
print("chart flat: " + ", ".join(f"{2 * pi * r:.2f}" for r in rs))
print("chart hyperbolic: " + ", ".join(f"{circle(r, 1, 1024):.2f}" for r in rs))
print("chart sphere: " + ", ".join(f"{circle(r, -1, 1024):.2f}" for r in rs))
gt, rt = [[5 + 0j, 2 + 0j], [2 + 0j, 1 + 0j]], 2.5                         # try: change the matrix or the radius
_, e1, _, e3 = house(gt)
cth, cts = circle(rt, 1, 1024), circle(rt, -1, 1024)
print(f"try: g = [[{gt[0][0].real:.0f}, {gt[0][1].real:.0f}], [{gt[1][0].real:.0f}, {gt[1][1].real:.0f}]]: |log g| {e1:.6f}, 2 arccosh({tr(gt).real / 2:g}) {e3:.6f}; r = {rt:g}: flat C {2 * pi * rt:.6f}, hyperbolic C {cth:.6f} K {K_from(cth, rt):.6f}, sphere C {cts:.6f} K {K_from(cts, rt):.6f}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
<X, X> 1.000000, <Y, Y> 1.000000, <X, Y> 0.000000
XY = [[0.0000, 0.2500], [-0.2500, 0.0000]], YX = [[0.0000, -0.2500], [0.2500, 0.0000]]
[X, Y] = [[0.0000, 0.5000], [-0.5000, 0.0000]], nonzero and skew, so it lies in k, not p: yes
Rm(X, Y)Y = [[-0.5000, 0.0000], [0.0000, 0.5000]], equals -X: yes
road 1, brackets: sec SL(2,R)/SO(2) -1.000000, sec SU(2)/SO(2) 1.000000
road 2, circle r = 1, 16 steps: hyperbolic C 7.336652 so K -0.958944; sphere C 5.253211 so K 1.035903
road 2, circle r = 1, 1024 steps: hyperbolic C 7.383995 so K -0.999990; sphere C 5.287110 so K 1.000009
exact: 2 pi sinh 1 = 7.384007, 2 pi sin 1 = 5.287118
house g: trace 3, eigenvalues 2.618034 and 0.381966, fixed points -0.618034 and 1.618034, axis centre 0.5 radius 1.118034
log g = [[0.4304, 0.8608], [0.8608, -0.4304]]; |log g| 1.924847, half-plane d(i, g i) 1.924847, 2 arccosh(3/2) 1.924847
g i = 1.500000 + 0.500000i; midpoint q = h i = 1.000000 + 1.000000i; d(i, q) 0.962424, d(q, g i) 0.962424
mirror at i: z -> -1/z, fixes i: yes, slope at i -1.000000; mirror at q after mirror at i equals g: yes
figure, axis centre (0.5, 0) radius 1.118034, ends (-0.618034, 0) (1.618034, 0), points i (0, 1), q (1, 1), g i (1.5, 0.5)
wrong: drop the minus sign, sec 1.000000; metric tr(XY) instead of 2 tr(XY): sec -2.000000, |log g| 1.361073
velocities at i: H = X gives 1.000000i, E gives 1.000000, Y gives 1.000000
wrong: AN group, [H, E] = E: yes, naive sec 0.000000, true -1.000000
SL(3,R)/SO(3) planes: sec -1.000000, -0.250000, 0.000000; SU(3)/SO(3): 1.000000, 0.250000, 0.000000
SL(n,R)/SO(n): n = 2: dim p 2, rank 1; n = 3: dim p 5, rank 2; n = 4: dim p 9, rank 3; n = 5: dim p 14, rank 4
covariance ruler: d(I, g g^T) 2.722145 = sqrt 2 x 1.924847, so sec -0.500000
chart r: 0.00, 0.25, 0.50, 0.75, 1.00, 1.25, 1.50, 1.75, 2.00
chart flat: 0.00, 1.57, 3.14, 4.71, 6.28, 7.85, 9.42, 11.00, 12.57
chart hyperbolic: 0.00, 1.59, 3.27, 5.17, 7.38, 10.07, 13.38, 17.53, 22.79
chart sphere: 0.00, 1.55, 3.01, 4.28, 5.29, 5.96, 6.27, 6.18, 5.71
try: g = [[5, 2], [2, 1]]: |log g| 3.525494, 2 arccosh(3) 3.525494; r = 2.5: flat C 15.707963, hyperbolic C 38.014496 K -0.999998, sphere C 3.760305 K 1.000001
ALL CHECKS PASS
```

### Rust

```rust
// Riemannian symmetric spaces: curvature from brackets, checked against circles measured in the space.
// std only. Complex numbers and n-by-n complex matrices are written out here.
use std::f64::consts::PI;
use std::ops::{Add, Div, Mul, Sub};
#[derive(Clone, Copy, Debug)]
struct C { re: f64, im: f64 }
fn c(re: f64, im: f64) -> C { C { re, im } }
impl Add for C { type Output = C; fn add(self, o: C) -> C { c(self.re + o.re, self.im + o.im) } }
impl Sub for C { type Output = C; fn sub(self, o: C) -> C { c(self.re - o.re, self.im - o.im) } }
impl Mul for C { type Output = C; fn mul(self, o: C) -> C { c(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re) } }
impl Div for C { type Output = C; fn div(self, o: C) -> C { let d = o.re * o.re + o.im * o.im; c((self.re * o.re + self.im * o.im) / d, (self.im * o.re - self.re * o.im) / d) } }
impl C { fn abs(self) -> f64 { self.re.hypot(self.im) } }
type M = Vec<Vec<C>>;
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(c(0.0, 0.0), |s, k| s + a[i][k] * b[k][j])).collect()).collect() }
fn lin(a: &M, b: &M, s: C, t: C) -> M { a.iter().zip(b).map(|(r, q)| r.iter().zip(q).map(|(x, y)| s * *x + t * *y).collect()).collect() }
fn re(x: f64) -> C { c(x, 0.0) }
fn br(a: &M, b: &M) -> M { lin(&mul(a, b), &mul(b, a), re(1.0), re(-1.0)) }
fn tr(a: &M) -> C { (0..a.len()).fold(c(0.0, 0.0), |s, i| s + a[i][i]) }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| re(if i == j { 1.0 } else { 0.0 })).collect()).collect() }
fn sc(a: &M, s: C) -> M { lin(a, a, s, re(0.0)) }
fn expm(a: &M) -> M { // power series, 40 terms
    let (mut s, mut t) = (eye(a.len()), eye(a.len()));
    for k in 1..40 { t = sc(&mul(&t, a), re(1.0 / k as f64)); s = lin(&s, &t, re(1.0), re(1.0)); }
    s
}
fn ip(a: &M, b: &M, s: f64) -> f64 { s * 2.0 * tr(&mul(a, b)).re } // <A, B> = 2 tr(AB), s = -1 on the compact side
fn rm(x: &M, y: &M, z: &M) -> M { sc(&br(&br(x, y), z), re(-1.0)) } // Rm(X, Y)Z = -[[X, Y], Z]
fn sec(x: &M, y: &M, s: f64) -> f64 { ip(&rm(x, y, y), x, s) / (ip(x, x, s) * ip(y, y, s) - ip(x, y, s).powi(2)) }
fn f(x: f64) -> f64 { if x.abs() < 5e-13 { 0.0 } else { x } }
fn show(a: &M) -> String { format!("[{}]", a.iter().map(|r| format!("[{}]", r.iter().map(|v| format!("{:.4}", f(v.re))).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }
fn gap(a: &M, b: &M) -> f64 { a.iter().zip(b).flat_map(|(r, q)| r.iter().zip(q).map(|(x, y)| (*x - *y).abs())).fold(0.0, f64::max) }
fn yn(ok: bool) -> &'static str { if ok { "yes" } else { "no" } }
fn m2(a: f64, b: f64, cc: f64, d: f64) -> M { vec![vec![re(a), re(b)], vec![re(cc), re(d)]] }
fn circle(x: &M, y: &M, r: f64, s: f64, n: usize) -> f64 {
    let k = if s > 0.0 { re(2.0 * r) } else { c(0.0, 2.0 * r) };
    let p = |t: f64, e: f64| expm(&sc(&lin(x, y, re(t.cos()), re(t.sin())), k * re(e)));
    let mut l = 0.0;
    for j in 0..n {
        let (a, b) = (2.0 * PI * j as f64 / n as f64, 2.0 * PI * (j + 1) as f64 / n as f64);
        let m = mul(&p((a + b) / 2.0, -1.0), &lin(&p(b, 1.0), &p(a, 1.0), re(1.0), re(-1.0)));
        l += (s * 0.5 * tr(&mul(&m, &m)).re).sqrt();
    }
    l
}
fn sk(k: f64, r: f64) -> f64 { if k > 0.0 { (k.sqrt() * r).sin() / k.sqrt() } else if k < 0.0 { ((-k).sqrt() * r).sinh() / (-k).sqrt() } else { r } }
fn k_from(cl: f64, r: f64) -> f64 {
    let (mut lo, mut hi) = (-4.0, 4.0);
    for _ in 0..100 { let mid = (lo + hi) / 2.0; if 2.0 * PI * sk(mid, r) > cl { lo = mid } else { hi = mid } }
    (lo + hi) / 2.0
}
fn mob(a: &M, z: C) -> C { (a[0][0] * z + a[0][1]) / (a[1][0] * z + a[1][1]) }
fn dh(z: C, w: C) -> f64 { (1.0 + (z - w).abs().powi(2) / (2.0 * z.im * w.im)).acosh() }
fn house(g: &M) -> (M, f64, f64, f64) {
    let t = tr(g).re; let lam = (t + (t * t - 4.0).sqrt()) / 2.0; let root = (t * t - 4.0).sqrt() / 2.0;
    let l = sc(&lin(g, &eye(2), re(1.0), re(-t / 2.0)), re(lam.ln() / root)); // log g: g = (t/2) I + root N, N^2 = I
    assert!(gap(&expm(&l), g) < 1e-12);
    let d = ip(&l, &l, 1.0).sqrt();
    (l, d, dh(c(0.0, 1.0), mob(g, c(0.0, 1.0))), 2.0 * (t / 2.0).acosh())
}
fn rank(mut rows: Vec<Vec<i64>>) -> usize { // exact elimination, no division
    let mut rk = 0;
    for col in 0..rows[0].len() {
        let piv = match (rk..rows.len()).find(|&i| rows[i][col] != 0) { Some(p) => p, None => continue };
        rows.swap(rk, piv);
        for i in 0..rows.len() {
            if i != rk && rows[i][col] != 0 {
                let (p, q) = (rows[rk][col], rows[i][col]);
                rows[i] = rows[i].iter().zip(&rows[rk]).map(|(a, b)| p * a - q * b).collect();
            }
        }
        rk += 1;
    }
    rk
}
fn main() {
    let x = m2(0.5, 0.0, 0.0, -0.5); // stretch along the axes
    let y = m2(0.0, 0.5, 0.5, 0.0); // stretch along the diagonals
    let (ix, iy) = (sc(&x, c(0.0, 1.0)), sc(&y, c(0.0, 1.0))); // the same directions on the compact dual
    let xy = br(&x, &y);
    println!("<X, X> {:.6}, <Y, Y> {:.6}, <X, Y> {:.6}", ip(&x, &x, 1.0), ip(&y, &y, 1.0), f(ip(&x, &y, 1.0)));
    println!("XY = {}, YX = {}", show(&mul(&x, &y)), show(&mul(&y, &x)));
    let tneg: M = (0..2).map(|i| (0..2).map(|j| re(0.0) - xy[j][i]).collect()).collect();
    let skew = gap(&tneg, &xy) < 1e-15 && xy[0][1].abs() > 0.0;
    println!("[X, Y] = {}, nonzero and skew, so it lies in k, not p: {}", show(&xy), yn(skew));
    println!("Rm(X, Y)Y = {}, equals -X: {}", show(&rm(&x, &y, &y)), yn(gap(&rm(&x, &y, &y), &sc(&x, re(-1.0))) < 1e-15));
    let (kh, ks) = (sec(&x, &y, 1.0), sec(&ix, &iy, -1.0));
    println!("road 1, brackets: sec SL(2,R)/SO(2) {:.6}, sec SU(2)/SO(2) {:.6}", kh, ks);
    let (mut ch, mut cs) = (0.0, 0.0);
    for n in [16, 1024] {
        ch = circle(&x, &y, 1.0, 1.0, n); cs = circle(&x, &y, 1.0, -1.0, n);
        println!("road 2, circle r = 1, {} steps: hyperbolic C {:.6} so K {:.6}; sphere C {:.6} so K {:.6}", n, ch, k_from(ch, 1.0), cs, k_from(cs, 1.0));
    }
    assert!((k_from(ch, 1.0) - kh).abs() < 1e-4 && (k_from(cs, 1.0) - ks).abs() < 1e-4);
    println!("exact: 2 pi sinh 1 = {:.6}, 2 pi sin 1 = {:.6}", 2.0 * PI * 1f64.sinh(), 2.0 * PI * 1f64.sin());

    // the house example: g = [[2, 1], [1, 1]] on the upper half-plane
    let g = m2(2.0, 1.0, 1.0, 1.0);
    let (lg, d1, d2, d3) = house(&g);
    let s5 = 5f64.sqrt();
    println!("house g: trace 3, eigenvalues {:.6} and {:.6}, fixed points {:.6} and {:.6}, axis centre 0.5 radius {:.6}", (3.0 + s5) / 2.0, (3.0 - s5) / 2.0, (1.0 - s5) / 2.0, (1.0 + s5) / 2.0, s5 / 2.0);
    println!("log g = {}; |log g| {:.6}, half-plane d(i, g i) {:.6}, 2 arccosh(3/2) {:.6}", show(&lg), d1, d2, d3);
    assert!((d1 - d2).abs() < 1e-12 && (d1 - d3).abs() < 1e-12);
    let h = sc(&lin(&g, &eye(2), re(1.0), re(1.0)), re(1.0 / s5)); // square root of g: (g + I) / sqrt(tr g + 2)
    let i1 = c(0.0, 1.0);
    let (q, gi) = (mob(&h, i1), mob(&g, i1));
    println!("g i = {:.6} + {:.6}i; midpoint q = h i = {:.6} + {:.6}i; d(i, q) {:.6}, d(q, g i) {:.6}", gi.re, gi.im, q.re, q.im, dh(i1, q), dh(q, gi));
    let s_i = |z: C| re(-1.0) / z;
    let sl: Vec<C> = [c(1e-6, 0.0), c(0.0, 1e-6)].iter().map(|&e| (s_i(i1 + e) - s_i(i1 - e)) / (e * re(2.0))).collect(); // slope of s_i at i, across and up
    let hinv = vec![vec![h[1][1], re(0.0) - h[0][1]], vec![re(0.0) - h[1][0], h[0][0]]];
    let s_q = |z: C| mob(&h, s_i(mob(&hinv, z))); // mirror at q = h (mirror at i) h^-1
    let ok = [c(0.3, 0.7), c(-2.0, 1.0), c(5.0, 0.1)].iter().all(|&z| (s_q(s_i(z)) - mob(&g, z)).abs() < 1e-12);
    println!("mirror at i: z -> -1/z, fixes i: {}, slope at i {:.6}; mirror at q after mirror at i equals g: {}", yn((s_i(i1) - i1).abs() < 1e-15), sl[0].re, yn(ok));
    println!("figure, axis centre (0.5, 0) radius 1.118034, ends (-0.618034, 0) (1.618034, 0), points i (0, 1), q (1, 1), g i (1.5, 0.5)");
    assert!(ok && (s_i(i1) - i1).abs() < 1e-15 && sl.iter().all(|v| (*v + re(1.0)).abs() < 1e-6) && [i1, q, gi].iter().all(|&z| ((z - re(0.5)).abs() - s5 / 2.0).abs() < 1e-12) && (dh(i1, q) - d1 / 2.0).abs() < 1e-12);

    // what breaks
    println!("wrong: drop the minus sign, sec {:.6}; metric tr(XY) instead of 2 tr(XY): sec {:.6}, |log g| {:.6}", -kh, kh * 2.0, d1 / 2f64.sqrt());
    let (hh, e) = (m2(0.5, 0.0, 0.0, -0.5), m2(0.0, 1.0, 0.0, 0.0)); // the AN group: x + iy -> y z + x, no mirror
    let vel: Vec<C> = [&hh, &e, &y].iter().map(|a| (mob(&expm(&sc(a, re(1e-6))), i1) - mob(&expm(&sc(a, re(-1e-6))), i1)) / re(2e-6)).collect();
    let naive = -(br(&br(&hh, &e), &e)[0][0].re * 2.0); // -<[[H, E], E], H>: minus its H-coefficient
    println!("velocities at i: H = X gives {:.6}i, E gives {:.6}, Y gives {:.6}", vel[0].im, vel[1].re, vel[2].re);
    println!("wrong: AN group, [H, E] = E: {}, naive sec {:.6}, true {:.6}", yn(gap(&br(&hh, &e), &e) < 1e-15), f(naive), kh);
    assert!(skew && (naive - kh).abs() > 0.5);
    let d = |a: [f64; 3]| -> M { (0..3).map(|i| (0..3).map(|j| re(if i == j { a[i] } else { 0.0 })).collect()).collect() };
    let pair = |i: usize, j: usize| -> M { (0..3).map(|a| (0..3).map(|b| re(if (a, b) == (i, j) || (a, b) == (j, i) { 0.5 } else { 0.0 })).collect()).collect() };
    let t12 = 1.0 / 12f64.sqrt();
    let (x3, f3) = (d([0.5, -0.5, 0.0]), d([t12, t12, -2.0 * t12]));
    let planes = [(x3.clone(), pair(0, 1)), (x3.clone(), pair(0, 2)), (x3.clone(), f3)];
    let nc: Vec<f64> = planes.iter().map(|(a, b)| sec(a, b, 1.0)).collect();
    let cp: Vec<f64> = planes.iter().map(|(a, b)| sec(&sc(a, i1), &sc(b, i1), -1.0)).collect();
    let j = |v: &Vec<f64>| v.iter().map(|t| format!("{:.6}", f(*t))).collect::<Vec<_>>().join(", ");
    println!("SL(3,R)/SO(3) planes: sec {}; SU(3)/SO(3): {}", j(&nc), j(&cp));
    assert!(nc[2].abs() < 1e-12 && (nc[1] + 0.25).abs() < 1e-12 && nc.iter().zip(&cp).all(|(a, b)| (a + b).abs() < 1e-12));

    // rank: dimension of the largest flat (commuting) subspace of p, by exact elimination
    let mut out = vec![];
    for n in [2i64, 3, 4, 5] {
        let nu = n as usize;
        let mut basis: Vec<Vec<Vec<i64>>> = (0..nu - 1).map(|i| (0..nu).map(|a| (0..nu).map(|b| (a == b && b == i) as i64 - (a == b && b == nu - 1) as i64).collect()).collect()).collect();
        for i in 0..nu { for k in i + 1..nu { basis.push((0..nu).map(|a| (0..nu).map(|b| ((a, b) == (i, k) || (a, b) == (k, i)) as i64).collect()).collect()); } }
        let hd: Vec<i64> = (0..n).map(|a| n + 1 - 2 * (a + 1)).collect();
        // [H, B] for diagonal H has entries (h_a - h_b) B_ab; flattened, one column per basis matrix
        let cols: Vec<Vec<i64>> = basis.iter().map(|bm| (0..nu * nu).map(|t| (hd[t / nu] - hd[t % nu]) * bm[t / nu][t % nu]).collect()).collect();
        let rows: Vec<Vec<i64>> = (0..nu * nu).map(|t| cols.iter().map(|cl| cl[t]).collect()).collect();
        let flat = basis.len() - rank(rows);
        assert!(basis.len() as i64 == (n * n - 1) - n * (n - 1) / 2 && flat as i64 == n - 1);
        out.push(format!("n = {}: dim p {}, rank {}", n, basis.len(), flat));
    }
    println!("SL(n,R)/SO(n): {}", out.join("; "));

    let ai = (2.0 * (((3.0 + s5) / 2.0).powi(2)).ln().powi(2)).sqrt(); // affine-invariant distance from I to g g^T = g^2
    println!("covariance ruler: d(I, g g^T) {:.6} = sqrt 2 x {:.6}, so sec {:.6}", ai, d1, kh / 2.0);
    assert!((ai - 2f64.sqrt() * d1).abs() < 1e-12);
    let rs: Vec<f64> = (0..9).map(|k| 0.25 * k as f64).collect();
    let line = |v: Vec<f64>| v.iter().map(|t| format!("{:.2}", t)).collect::<Vec<_>>().join(", ");
    println!("chart r: {}", line(rs.clone()));
    println!("chart flat: {}", line(rs.iter().map(|r| 2.0 * PI * r).collect()));
    println!("chart hyperbolic: {}", line(rs.iter().map(|&r| circle(&x, &y, r, 1.0, 1024)).collect()));
    println!("chart sphere: {}", line(rs.iter().map(|&r| circle(&x, &y, r, -1.0, 1024)).collect()));
    let (gt, rt) = (m2(5.0, 2.0, 2.0, 1.0), 2.5); // try: change the matrix or the radius
    let (_, e1, _, e3) = house(&gt);
    let (cth, cts) = (circle(&x, &y, rt, 1.0, 1024), circle(&x, &y, rt, -1.0, 1024));
    println!("try: g = [[{:.0}, {:.0}], [{:.0}, {:.0}]]: |log g| {:.6}, 2 arccosh({}) {:.6}; r = {}: flat C {:.6}, hyperbolic C {:.6} K {:.6}, sphere C {:.6} K {:.6}",
             gt[0][0].re, gt[0][1].re, gt[1][0].re, gt[1][1].re, e1, tr(&gt).re / 2.0, e3, rt, 2.0 * PI * rt, cth, k_from(cth, rt), cts, k_from(cts, rt));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
<X, X> 1.000000, <Y, Y> 1.000000, <X, Y> 0.000000
XY = [[0.0000, 0.2500], [-0.2500, 0.0000]], YX = [[0.0000, -0.2500], [0.2500, 0.0000]]
[X, Y] = [[0.0000, 0.5000], [-0.5000, 0.0000]], nonzero and skew, so it lies in k, not p: yes
Rm(X, Y)Y = [[-0.5000, 0.0000], [0.0000, 0.5000]], equals -X: yes
road 1, brackets: sec SL(2,R)/SO(2) -1.000000, sec SU(2)/SO(2) 1.000000
road 2, circle r = 1, 16 steps: hyperbolic C 7.336652 so K -0.958944; sphere C 5.253211 so K 1.035903
road 2, circle r = 1, 1024 steps: hyperbolic C 7.383995 so K -0.999990; sphere C 5.287110 so K 1.000009
exact: 2 pi sinh 1 = 7.384007, 2 pi sin 1 = 5.287118
house g: trace 3, eigenvalues 2.618034 and 0.381966, fixed points -0.618034 and 1.618034, axis centre 0.5 radius 1.118034
log g = [[0.4304, 0.8608], [0.8608, -0.4304]]; |log g| 1.924847, half-plane d(i, g i) 1.924847, 2 arccosh(3/2) 1.924847
g i = 1.500000 + 0.500000i; midpoint q = h i = 1.000000 + 1.000000i; d(i, q) 0.962424, d(q, g i) 0.962424
mirror at i: z -> -1/z, fixes i: yes, slope at i -1.000000; mirror at q after mirror at i equals g: yes
figure, axis centre (0.5, 0) radius 1.118034, ends (-0.618034, 0) (1.618034, 0), points i (0, 1), q (1, 1), g i (1.5, 0.5)
wrong: drop the minus sign, sec 1.000000; metric tr(XY) instead of 2 tr(XY): sec -2.000000, |log g| 1.361073
velocities at i: H = X gives 1.000000i, E gives 1.000000, Y gives 1.000000
wrong: AN group, [H, E] = E: yes, naive sec 0.000000, true -1.000000
SL(3,R)/SO(3) planes: sec -1.000000, -0.250000, 0.000000; SU(3)/SO(3): 1.000000, 0.250000, 0.000000
SL(n,R)/SO(n): n = 2: dim p 2, rank 1; n = 3: dim p 5, rank 2; n = 4: dim p 9, rank 3; n = 5: dim p 14, rank 4
covariance ruler: d(I, g g^T) 2.722145 = sqrt 2 x 1.924847, so sec -0.500000
chart r: 0.00, 0.25, 0.50, 0.75, 1.00, 1.25, 1.50, 1.75, 2.00
chart flat: 0.00, 1.57, 3.14, 4.71, 6.28, 7.85, 9.42, 11.00, 12.57
chart hyperbolic: 0.00, 1.59, 3.27, 5.17, 7.38, 10.07, 13.38, 17.53, 22.79
chart sphere: 0.00, 1.55, 3.01, 4.28, 5.29, 5.96, 6.27, 6.18, 5.71
try: g = [[5, 2], [2, 1]]: |log g| 3.525494, 2 arccosh(3) 3.525494; r = 2.5: flat C 15.707963, hyperbolic C 38.014496 K -0.999998, sphere C 3.760305 K 1.000001
ALL CHECKS PASS
```

### Lean

Taking the double bracket as Rm, Lean proves the bracket facts of Steps 3, 6 and 7 for every n, and the worked numbers.

- Take an involution $`\sigma`$ of a Lie algebra that negates X and Y. Then $`\sigma`$ keeps $`[X, Y]`$, so $`[\mathfrak{p}, \mathfrak{p}] \subset \mathfrak{k}`$.
- Take X and Y in 𝔭 for SL(n, ℝ)/SO(n), with the metric $`2\,\mathrm{tr}(XY)`$. Then sec(X, Y) is $`-2\,\lVert [X, Y] \rVert_F^2`$ over the Step 7 denominator, so it is at most 0.
- Take the same X and Y, and give i𝔭 the metric $`-2\,\mathrm{tr}(XY)`$. Then sec(iX, iY) in the compact dual is minus sec(X, Y).
- Take X and Y from Worked numbers. Then the lengths are 1, 1 and 0, and $`[[X, Y], Y] = X`$.
- With the same X and Y, sec is −1 for SL(2, ℝ)/SO(2). It is +1 for SU(2)/SO(2).
- Take H = X and E = `[[0, 1], [0, 0]]` from the AN group. Then $`[H, E] = E`$ and $`[[H, E], E] = 0`$, so the formula gives 0.
- In SL(3, ℝ)/SO(3), the three planes through X = `diag(0.5, -0.5, 0)` in What breaks have sec −1, −0.25 and 0.
- The house matrix g has trace 3 and determinant 1. Conjugating it by the mirror at i, `[[0, -1], [1, 0]]`, gives $`(g^T)^{-1}`$.
- Take n = 2, 3, 4 or 5. Then $`(n^2 - 1) - n(n - 1)/2`$, the dimension of 𝔭, is 2, 5, 9 or 14.

Left to the Python and Rust checks: that the double bracket is the true curvature, the measured circles, the slide length and the rank.

```lean
-- Riemannian symmetric spaces: with the card's double-bracket curvature Rm(X, Y)Z = -[[X, Y], Z] on SL(n, ℝ)/SO(n) and its compact dual SU(n)/SO(n), the bracket of two directions an involution negates is kept by it, the noncompact sectional curvature is never positive, and it changes sign on the compact dual.
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Matrix.Trace

open Matrix

noncomputable section

variable {n : ℕ}

/-- 𝔭 for SL(n, ℝ)/SO(n): the symmetric traceless real n × n matrices, the part of the
algebra that the involution A ↦ -Aᵀ negates. -/
def InP (X : Matrix (Fin n) (Fin n) ℝ) : Prop := Xᵀ = X ∧ X.trace = 0

/-- The card's metric on 𝔭 for SL(n, ℝ)/SO(n): ⟨A, B⟩ = 2 tr(AB). -/
def ipR (A B : Matrix (Fin n) (Fin n) ℝ) : ℝ := 2 * (A * B).trace

/-- The card's curvature on the noncompact side: Rm(X, Y)Z = -[[X, Y], Z]. -/
def rmR (X Y Z : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ := -⁅⁅X, Y⁆, Z⁆

/-- The sectional curvature of SL(n, ℝ)/SO(n) in the plane of X and Y:
⟨Rm(X, Y)Y, X⟩ / (⟨X, X⟩⟨Y, Y⟩ - ⟨X, Y⟩²). -/
def secR (X Y : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ipR (rmR X Y Y) X / (ipR X X * ipR Y Y - ipR X Y ^ 2)

/-- The card's metric on the compact dual i𝔭: ⟨A, B⟩ = -2 tr(AB), real part. -/
def ipC (A B : Matrix (Fin n) (Fin n) ℂ) : ℝ := -(2 * (A * B).trace).re

/-- The card's curvature on the compact side: Rm(X, Y)Z = -[[X, Y], Z]. -/
def rmC (X Y Z : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ := -⁅⁅X, Y⁆, Z⁆

/-- The sectional curvature of the compact dual SU(n)/SO(n) in the plane of X and Y. -/
def secC (X Y : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ipC (rmC X Y Y) X / (ipC X X * ipC Y Y - ipC X Y ^ 2)

/-- The direction X of 𝔭 carried to i𝔭 in the compact dual: i times X. -/
def toDual (X : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℂ :=
  Complex.I • X.map (fun r : ℝ => (r : ℂ))


/-- Casting a real matrix to a complex one respects products. -/
lemma mapC_mul (A B : Matrix (Fin n) (Fin n) ℝ) :
    (A * B).map (fun r : ℝ => (r : ℂ)) = A.map (fun r : ℝ => (r : ℂ)) * B.map (fun r : ℝ => (r : ℂ)) :=
  Matrix.map_mul (f := Complex.ofRealHom)

/-- Casting a real matrix to a complex one respects brackets. -/
lemma mapC_lie (A B : Matrix (Fin n) (Fin n) ℝ) :
    ⁅A, B⁆.map (fun r : ℝ => (r : ℂ)) = ⁅A.map (fun r : ℝ => (r : ℂ)), B.map (fun r : ℝ => (r : ℂ))⁆ := by
  rw [Ring.lie_def, Ring.lie_def, ← mapC_mul, ← mapC_mul]
  ext i j
  simp

/-- The trace of the complex cast is the cast of the trace. -/
lemma trace_mapC (A : Matrix (Fin n) (Fin n) ℝ) :
    (A.map (fun r : ℝ => (r : ℂ))).trace = (A.trace : ℂ) :=
  (AddMonoidHom.map_trace Complex.ofRealHom A).symm

/-- The metric on i𝔭 at iA, iB is the metric on 𝔭 at A, B. -/
lemma ipC_toDual (A B : Matrix (Fin n) (Fin n) ℝ) : ipC (toDual A) (toDual B) = ipR A B := by
  unfold ipC toDual ipR
  rw [smul_mul_smul, ← mapC_mul, trace_smul, trace_mapC]
  simp

/-- The curvature on i𝔭 at iX, iY, iY is i times minus the curvature on 𝔭. -/
lemma rmC_toDual (X Y : Matrix (Fin n) (Fin n) ℝ) :
    rmC (toDual X) (toDual Y) (toDual Y) = toDual (-rmR X Y Y) := by
  unfold rmC toDual rmR
  rw [neg_neg, mapC_lie, mapC_lie]
  generalize X.map (fun r : ℝ => (r : ℂ)) = a
  generalize Y.map (fun r : ℝ => (r : ℂ)) = b
  simp only [Ring.lie_def, smul_mul_smul, Complex.I_mul_I, neg_smul, one_smul, sub_neg_eq_add,
    neg_sub]
  rw [smul_mul_assoc, mul_smul_comm, ← smul_sub]
  congr 1
  noncomm_ring

/-- The trace of a product, written out entrywise. -/
lemma trace_mul_entries (A B : Matrix (Fin n) (Fin n) ℝ) :
    (A * B).trace = ∑ i, ∑ j, A i j * B j i := by
  simp [Matrix.trace, Matrix.mul_apply]

/-- For symmetric B, tr(AB) is the entrywise (Frobenius) inner product. -/
lemma trace_mul_of_symm (A B : Matrix (Fin n) (Fin n) ℝ) (hB : Bᵀ = B) :
    (A * B).trace = ∑ i, ∑ j, A i j * B i j := by
  rw [trace_mul_entries]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [← hB, Matrix.transpose_apply, hB]

/-- The bracket of two symmetric matrices is skew. -/
lemma lie_transpose_of_symm (X Y : Matrix (Fin n) (Fin n) ℝ) (hX : Xᵀ = X) (hY : Yᵀ = Y) :
    (⁅X, Y⁆)ᵀ = -⁅X, Y⁆ := by
  rw [Ring.lie_def, Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_mul, hX, hY,
    neg_sub]

/-- The double-bracket numerator: tr(-[[X, Y], Y] X) = tr([X, Y] [X, Y]). -/
lemma trace_rmR_mul (X Y : Matrix (Fin n) (Fin n) ℝ) :
    (rmR X Y Y * X).trace = (⁅X, Y⁆ * ⁅X, Y⁆).trace := by
  have h : ∀ C : Matrix (Fin n) (Fin n) ℝ,
      ((-(C * Y - Y * C)) * X).trace = (C * (X * Y - Y * X)).trace := by
    intro C
    rw [neg_mul, sub_mul, mul_sub, Matrix.trace_neg, Matrix.trace_sub, Matrix.trace_sub,
      Matrix.mul_assoc, Matrix.mul_assoc, Matrix.trace_mul_comm Y (C * X), Matrix.mul_assoc]
    ring
  rw [rmR, Ring.lie_def ⁅X, Y⁆ Y, h, ← Ring.lie_def]

/-- Cauchy-Schwarz for the entrywise inner product. -/
lemma double_sum_cs (A B : Matrix (Fin n) (Fin n) ℝ) :
    (∑ i, ∑ j, A i j * B i j) ^ 2 ≤ (∑ i, ∑ j, A i j ^ 2) * ∑ i, ∑ j, B i j ^ 2 := by
  simp only [← Fintype.sum_prod_type']
  exact Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun p : Fin n × Fin n => A p.1 p.2)
    (fun p : Fin n × Fin n => B p.1 p.2)

#print axioms mapC_mul
#print axioms mapC_lie
#print axioms trace_mapC
#print axioms ipC_toDual
#print axioms rmC_toDual
#print axioms trace_mul_entries
#print axioms trace_mul_of_symm
#print axioms lie_transpose_of_symm
#print axioms trace_rmR_mul
#print axioms double_sum_cs

/-- The compact dual flips the curvature: for directions X and Y in 𝔭 (symmetric traceless
real matrices), the sectional curvature of SU(n)/SO(n) in the plane of iX and iY, with metric
-2 tr, is minus the sectional curvature of SL(n, ℝ)/SO(n) in the plane of X and Y, with
metric 2 tr; for the hyperbolic plane −1 becomes +1, the round sphere. -/
theorem sec_compact_dual_eq_neg_sec (X Y : Matrix (Fin n) (Fin n) ℝ)
    (hX : InP X) (hY : InP Y) :
    secC (toDual X) (toDual Y) = -secR X Y := by
  unfold secC secR
  rw [rmC_toDual, ipC_toDual, ipC_toDual, ipC_toDual, ipC_toDual, ← neg_div]
  congr 1
  unfold ipR
  rw [neg_mul, Matrix.trace_neg]
  ring

/-- SL(n, ℝ)/SO(n) is curved, never positively: for X and Y in 𝔭 the sectional curvature
is -2‖[X, Y]‖²_F / (⟨X, X⟩⟨Y, Y⟩ - ⟨X, Y⟩²), where ‖·‖_F is the square root of the sum of
squared entries, so it is at most 0. -/
theorem sec_eq_neg_frobenius_and_nonpos (X Y : Matrix (Fin n) (Fin n) ℝ)
    (hX : InP X) (hY : InP Y) :
    secR X Y = -(2 * ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2) / (ipR X X * ipR Y Y - ipR X Y ^ 2) ∧
      secR X Y ≤ 0 := by
  have hC := lie_transpose_of_symm X Y hX.1 hY.1
  have hnum : ipR (rmR X Y Y) X = -(2 * ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2) := by
    rw [ipR, trace_rmR_mul, trace_mul_entries]
    have : ∀ i j, ⁅X, Y⁆ j i = -⁅X, Y⁆ i j := fun i j => by
      rw [← Matrix.transpose_apply ⁅X, Y⁆ i j, hC, Matrix.neg_apply]
    have hs : ∑ i, ∑ j, ⁅X, Y⁆ i j * ⁅X, Y⁆ j i = -∑ i, ∑ j, ⁅X, Y⁆ i j ^ 2 := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [this i j]
      ring
    rw [hs]
    ring
  have h1 : secR X Y = -(2 * ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2) / (ipR X X * ipR Y Y - ipR X Y ^ 2) := by
    rw [secR, hnum]
  refine ⟨h1, ?_⟩
  rw [h1]
  apply div_nonpos_of_nonpos_of_nonneg
  · have : 0 ≤ ∑ i, ∑ j, (⁅X, Y⁆ i j) ^ 2 := by positivity
    linarith
  · have cs := double_sum_cs X Y
    rw [ipR, ipR, ipR, trace_mul_of_symm X X hX.1, trace_mul_of_symm Y Y hY.1,
      trace_mul_of_symm X Y hY.1]
    have hXX : ∑ i, ∑ j, X i j * X i j = ∑ i, ∑ j, X i j ^ 2 := by simp [sq]
    have hYY : ∑ i, ∑ j, Y i j * Y i j = ∑ i, ∑ j, Y i j ^ 2 := by simp [sq]
    rw [hXX, hYY]
    nlinarith

/-- The involution splits the algebra by sign and the bracket multiplies signs: if σ is an
involution of a Lie algebra and σ negates x and y (both in 𝔭), then σ keeps their bracket,
so [𝔭, 𝔭] ⊆ 𝔨. -/
theorem lie_mem_fixed_of_negated {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
    (σ : L →ₗ⁅R⁆ L) (hσ : ∀ x, σ (σ x) = x) {x y : L} (hx : σ x = -x) (hy : σ y = -y) :
    σ ⁅x, y⁆ = ⁅x, y⁆ := by
  rw [LieHom.map_lie, hx, hy, neg_lie, lie_neg, neg_neg]

/-! ### The card's worked numbers, exactly -/

/-- X = [[1/2, 0], [0, -1/2]], stretch along the axes. -/
abbrev X2 : Matrix (Fin 2) (Fin 2) ℝ := !![1/2, 0; 0, -1/2]
/-- Y = [[0, 1/2], [1/2, 0]], stretch along the diagonals. -/
abbrev Y2 : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1/2; 1/2, 0]
/-- E = [[0, 1], [0, 0]], the N direction of the AN group, which has no mirror. -/
abbrev E2 : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1; 0, 0]

-- Both lie in 𝔭, with lengths 1, 1 and ⟨X, Y⟩ = 0.
example : InP X2 ∧ InP Y2 := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;>
    first
    | (ext i j; fin_cases i <;> fin_cases j <;> simp)
    | norm_num [Matrix.trace_fin_two]
example : ipR X2 X2 = 1 ∧ ipR Y2 Y2 = 1 ∧ ipR X2 Y2 = 0 := by
  simp only [ipR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
-- [X, Y] = [[0, 1/2], [-1/2, 0]], skew, and [[X, Y], Y] = X, so Rm(X, Y)Y = -X.
example : ⁅X2, Y2⁆ = !![0, 1/2; -1/2, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two]
example : ⁅⁅X2, Y2⁆, Y2⁆ = X2 := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two]
-- Hyperbolic plane SL(2, ℝ)/SO(2): sec = -1; compact dual SU(2)/SO(2): sec = +1.
example : secR X2 Y2 = -1 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
example : secC (toDual X2) (toDual Y2) = 1 := by
  have hP : InP X2 ∧ InP Y2 := by
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;>
      first
      | (ext i j; fin_cases i <;> fin_cases j <;> simp)
      | norm_num [Matrix.trace_fin_two]
  have hR : secR X2 Y2 = -1 := by
    simp only [secR, ipR, rmR]
    norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
      Ring.lie_def]
  rw [sec_compact_dual_eq_neg_sec X2 Y2 hP.1 hP.2, hR]
  norm_num
-- What breaks: the AN group, H = X and E = [[0, 1], [0, 0]], has [H, E] = E and
-- [[H, E], E] = 0, so the double bracket gives 0 instead of -1.
example : ⁅X2, E2⁆ = E2 ∧ ⁅⁅X2, E2⁆, E2⁆ = 0 := by
  constructor <;>
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Ring.lie_def, Matrix.mul_apply, Fin.sum_univ_two]
-- SL(3, ℝ)/SO(3) has rank 2: through X = diag(1/2, -1/2, 0) the planes with
-- (E₁₂ + E₂₁)/2, (E₁₃ + E₃₁)/2 and diag(1, 1, -2) (the card's F3 times √12, the same
-- plane) have sectional curvature -1, -1/4 and 0.
example : secR (!![1/2, 0, 0; 0, -1/2, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ)
    !![0, 1/2, 0; 1/2, 0, 0; 0, 0, 0] = -1 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
example : secR (!![1/2, 0, 0; 0, -1/2, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ)
    !![0, 0, 1/2; 0, 0, 0; 1/2, 0, 0] = -1/4 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
example : secR (!![1/2, 0, 0; 0, -1/2, 0; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ)
    !![1, 0, 0; 0, 1, 0; 0, 0, -2] = 0 := by
  simp only [secR, ipR, rmR]
  norm_num [Matrix.trace_fin_two, Matrix.mul_fin_two, Matrix.trace_fin_three, Matrix.mul_fin_three,
    Ring.lie_def]
-- House example: g = [[2, 1], [1, 1]] has trace 3 and determinant 1, and conjugating by the
-- mirror at i, s_i = [[0, -1], [1, 0]], gives (gᵀ)⁻¹: s_i g s_i⁻¹ times gᵀ is the identity.
example : Matrix.trace (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 3 ∧
    Matrix.det (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  simp [Matrix.trace_fin_two, Matrix.det_fin_two_of]
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![2, 1; 1, 1] * !![0, 1; -1, 0] *
    (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- dim 𝔭 = dim SL(n, ℝ) - dim SO(n) = n(n + 1)/2 - 1: 2, 5, 9, 14 for n = 2, 3, 4, 5.
example : ∀ n ∈ [2, 3, 4, 5], (n * n - 1) - n * (n - 1) / 2 = n * (n + 1) / 2 - 1 := by
  decide
example : [2, 3, 4, 5].map (fun n => n * (n + 1) / 2 - 1) = [2, 5, 9, 14] := by
  decide

end

#print axioms sec_compact_dual_eq_neg_sec
#print axioms sec_eq_neg_frobenius_and_nonpos
#print axioms lie_mem_fixed_of_negated
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'mapC_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'mapC_lie' depends on axioms: [propext, Classical.choice, Quot.sound]
'trace_mapC' depends on axioms: [propext, Classical.choice, Quot.sound]
'ipC_toDual' depends on axioms: [propext, Classical.choice, Quot.sound]
'rmC_toDual' depends on axioms: [propext, Classical.choice, Quot.sound]
'trace_mul_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'trace_mul_of_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
'lie_transpose_of_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
'trace_rmR_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'double_sum_cs' depends on axioms: [propext, Classical.choice, Quot.sound]
'sec_compact_dual_eq_neg_sec' depends on axioms: [propext, Classical.choice, Quot.sound]
'sec_eq_neg_frobenius_and_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound]
'lie_mem_fixed_of_negated' depends on axioms: [propext]
```

> [!TIP]
> **Try changing**
> - Guess first: how far does a matrix of trace 11 slide? In the line `gt, rt = [[5 + 0j, 2 + 0j], [2 + 0j, 1 + 0j]], 2.5`, whose trace-6 matrix slides **3.525494** $`= 2\,\mathrm{arccosh}(3)`$, change the matrix to `[[10 + 0j, 3 + 0j], [3 + 0j, 1 + 0j]]`. Answer: **4.779053**, equal to $`2\,\mathrm{arccosh}(5.5)`$, and every check still passes.
> - Guess first: at radius 2.5 the flat circle is 15.707963 long, the hyperbolic one 38.014496 and the spherical one 3.760305. Which pulls further from flat at radius 3? In the same line, change `2.5` to `3.0`. Answer: hyperbolic **62.944066** against flat **18.849556**, while the spherical circle shrinks to **0.886682** as it nears the far pole, at radius π. Both still solve to curvature −0.999998 and 1.000000.
> - Guess first: how close do 64 steps come to curvature −1 and +1? In the line `for N in (16, 1024):`, change 16 to 64. Answer: −0.997434 and 1.002244, against −0.958944 and 1.035903 at 16 steps. A quarter of the step leaves about a sixteenth of the error: the error falls with the square of the step.
> - Guess first: what does road 1 report under the ruler of [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md), whose metric is twice this card's? In `def ip`, change `s * 2 * tr` to `s * 4 * tr`. Answer: **−0.500000** and **0.500000**, as the covariance line of the output predicts: that ruler puts $`g\,g^T`$ at **2.722145** from $`I`$, the square root of 2 times 1.924847. Road 2 measures its circles with its own ruler and still reports −0.999990 and 1.000009, so the assert comparing the two roads stops the run.

---

## The usual mistake

> [!warning]
> **Treating "the same from everywhere" as "symmetric".** A homogeneous space has a motion to every point; a symmetric space also has a mirror at every point. Without the mirror there is no split with $`[\mathfrak{p}, \mathfrak{p}] \subset \mathfrak{k}`$, and the double bracket is wrong: on the AN group it gives 0 for the hyperbolic plane, whose curvature is −1.
>
> Smaller traps:
> - **Forgetting the scale.** The metric on 𝔭 is a choice. With $`\mathrm{tr}(XY)`$ the half-plane reports −2, and with the covariance ruler −0.5. State the metric with the curvature.
> - **Calling rank-two spaces constant-curvature.** SL(3, ℝ)/SO(3) has planes at −1, −0.25 and 0.
> - **Building the dual from the same matrices.** The dual uses i𝔭 and the metric $`-2\,\mathrm{tr}`$. Leave out the i and the "sphere" reports −1.
> - **Reading a local result as global.** A closed hyperbolic surface satisfies the bracket formula everywhere, yet it is not on Cartan's list: its mirrors exist only near each point.

---

## Where you meet it in real life

- **Medical imaging.** Diffusion MRI records a positive-definite 3 × 3 matrix at each point of the brain. With determinant fixed, these form SL(3, ℝ)/SO(3), rank 2, and averaging them uses its geodesics.
- **Special relativity.** The possible velocities of a particle form hyperbolic 3-space, $`SO(3, 1)/SO(3)`$. The rapidity of a velocity is its distance from rest in that space.
- **Qubits.** The pure states of one qubit form the Bloch sphere, $`SU(2)/U(1)`$: the same sphere as this card's compact dual SU(2)/SO(2).
- **Subspace data.** A set of photos of one face spans a subspace. Comparing such subspaces works on a Grassmannian, a compact symmetric space, through its geodesic distances.
- **Number theory.** The modular surface, the half-plane divided by $`SL(2, \mathbb{Z})`$, is locally symmetric; the geometry of this card drives the dynamics in [Ratner's theorems in outline](14-ratner-theorems-and-the-oppenheim-conjecture.md).

> **Say it back**
> A Riemannian symmetric space has a distance-keeping mirror at every point. Two mirrors make a slide, the slides make a group G, and the space is G/K with K the fixed points of the involution the mirror induces. The involution splits the algebra into 𝔨 and 𝔭, with $`[\mathfrak{p}, \mathfrak{p}]`$ in 𝔨, and the curvature is $`-[[X, Y], Z]`$. For the hyperbolic plane that gives −1; multiplying 𝔭 by i gives the sphere at +1. The rank counts flat directions, and Cartan's list names every such space.

---

## What this builds on

- [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md): the split $`\mathfrak{g} = \mathfrak{k} \oplus \mathfrak{p}`$ and the AN group, here read as geometry.
- [Riemann curvature tensor](../05-Riemannian%20Geometry/06-riemann-curvature-tensor.md): Rm, sec, the sign convention, and circle circumference as a measure of curvature.
- [Geodesic and exponential map](../05-Riemannian%20Geometry/04-geodesics-and-the-exponential-map.md): geodesics, parallel transport and the Jacobi fields of Step 5.
- [Group action and homogeneous space](../06-Lie%20Groups/06-homogeneous-spaces-and-group-actions.md): the quotient G/K by the stabiliser of a point.
- [Covariance matrices](../07-Geometric%20Analysis%20and%20Physics/07-the-manifold-of-covariance-matrices.md): positive-definite matrices as a curved space; this card supplies the reason its curvature is never positive.
- [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md): the three model spaces, which reappear here as rank-one symmetric spaces and their duals.

## Where this goes next

- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): functions on G/K turned into representations of G.
- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the Laplacian of the hyperbolic plane, split into the representations of its motion group.
- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): why the slides of this card mix any finite-volume quotient.
- [Ratner's theorems in outline](14-ratner-theorems-and-the-oppenheim-conjecture.md): orbits of subgroups on quotients of symmetric spaces.

The question this card leaves open: on a finite-volume quotient of a symmetric space, which functions vibrate at which frequencies, and how does the rank shape that spectrum?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Cartan, Élie. "Sur une classe remarquable d'espaces de Riemann." *Bulletin de la Société Mathématique de France* 54 (1926): 214–264. [doi:10.24033/bsmf.1105](https://doi.org/10.24033/bsmf.1105). The definition by parallel curvature and the start of the classification.
- Helgason, Sigurdur. *Differential Geometry, Lie Groups, and Symmetric Spaces*. American Mathematical Society, Graduate Studies in Mathematics 34, 2001 (reprint of the 1978 Academic Press edition). [doi:10.1090/gsm/034](https://doi.org/10.1090/gsm/034). Chapter IV: the involution, geodesics as one-parameter groups, and the curvature formula (Theorem 4.2); chapter V: duality and rank; chapter X: the classification.
- Cheeger, Jeff, and David G. Ebin. *Comparison Theorems in Riemannian Geometry*. AMS Chelsea Publishing, 2008 (reprint of the 1975 North-Holland edition). [doi:10.1090/chel/365](https://doi.org/10.1090/chel/365). Chapter 3: symmetric spaces from the mirrors, and their curvature through Jacobi fields.
