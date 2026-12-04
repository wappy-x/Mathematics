# SL(2, R) and the hyperbolic plane: by the size of its trace every element is a rotation, a shear or a stretch, and every element is a rotation times a stretch times a shear (Iwasawa)

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → SL(2, R) and the hyperbolic plane

---

## General Overview

The table $`g`$ = `[[2, 1], [1, 1]]` (a matrix; this card calls matrices tables) is famous in chaos theory as Arnold's cat map: applied to a square picture wrapped round a doughnut, it stretches the picture by 2.618034 each step and scrambles it in a few steps. Its determinant (the factor by which it scales area) is 1, so it belongs to SL(2, ℝ), the group of all real 2 by 2 tables with determinant 1.

The same table also moves the hyperbolic plane. Draw that plane as the **upper half-plane**: the points $`z = x + iy`$ with height $`y > 0`$, measured with the ruler of [Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md). The table sends $`z`$ to $`(2z + 1)/(z + 1)`$. It sends the point $`i`$ (height 1, above 0) to $`1.5 + 0.5i`$, and it keeps every hyperbolic distance.

What does this motion look like? One number decides. The trace (the sum of the diagonal) of $`g`$ is 3, which is bigger than 2. So $`g`$ is a **stretch**: it holds two points of the real edge still, $`(1 + \sqrt 5)/2 = 1.618034`$ and $`(1 - \sqrt 5)/2 = -0.618034`$, and slides every point of the half-circle between them along itself by the hyperbolic length $`2\,\mathrm{arccosh}(3/2) = 1.924847`$. A trace below 2 in size would make it a **rotation** about one point; a trace of exactly 2 in size makes it a **shear**, which slides points around a single point of the edge.

Gram-Schmidt (straightening the two columns into perpendicular arrows of length 1) also splits $`g`$ as a rotation, times a vertical stretch diag(√5, 1/√5), times a shear `[[1, 3/5], [0, 1]]`, a sideways slide. This **Iwasawa decomposition** gives the plane its x and y coordinates.

**SL(2, ℝ) moves the hyperbolic plane by Mobius maps that keep distance; the size of the trace sorts each element into a rotation about a point (below 2), a shear about one point of the edge (equal to 2, other than $`\pm I`$) or a stretch along a line (above 2), which slides that line by $`2\,\mathrm{arccosh}(\lvert\mathrm{tr}\rvert/2)`$; and every element splits uniquely as a rotation times a stretch times a shear.**

**What kind of fact this is:** theorems, proved on this card in Why it works: that SL(2, ℝ) keeps hyperbolic distance, the sorting by trace, the slide length and the two splittings of a 2 by 2 table. The half-plane distance formula is taken from [Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md). That these maps are *all* the orientation-keeping isometries of the plane is stated, not proved; Beardon proves it in chapter 7. Every statement is global: it holds on the whole plane.

### The picture: the axis of g

<p align="center"><img src="../figures/sl2r-and-the-upper-half-plane.svg" alt="The upper half-plane with the half-circle from -0.618034 to 1.618034, the axis of g. The points g inverse of i, i, g i and g squared of i sit on it, each 1.924847 from the next, crowding towards 1.618034. The point 2i lies off the axis and g sends it to 1.8 + 0.4i, 2.212726 away." width="420"></p>

Drawn to scale from the checks' `figure,` line: 100 units per 1, with 0 at the foot of the dashed vertical. The half-circle is the **axis** of $`g`$: the hyperbolic line (geodesic, shortest path) joining its two fixed points. The points $`-0.6 + 0.2i`$, $`i`$, $`1.5 + 0.5i`$ and $`1.615385 + 0.076923i`$ are $`g^{-1}i`$, $`i`$, $`g\,i`$ and $`g^2 i`$. They look closer and closer on paper, but each is exactly 1.924847 from the next by the hyperbolic ruler. The point $`2i`$, off the axis, moves further: 2.212726.

---

## The formula

Notation first, in words. A table $`g`$ = `[[a, b], [c, d]]` in SL(2, ℝ) has real entries and $`ad - bc = 1`$ ([Lie group](../06-Lie%20Groups/01-lie-groups-and-matrix-groups.md)). $`\mathbb{H}^2`$ is the hyperbolic plane ([Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md)), drawn here as the upper half-plane. The table acts by the Mobius map of [Mobius transformations](../../07-Complex%20analysis/07-Conformal%20Maps%20and%20Harmonic%20Functions/02-mobius-transformations-and-the-point-at-infinity.md):

```math
g \cdot z = \frac{az + b}{cz + d}, \qquad \mathrm{Im}(g \cdot z) = \frac{\mathrm{Im}\, z}{\lvert cz + d\rvert^2}, \qquad \mathrm{tr}\, g = a + d
```

**Read it aloud:** g sends z to a z plus b over c z plus d; the new height is the old one over the squared size of c z plus d, so it stays positive.

The sorting rule, with the fixed points and the slide length:

```math
\lvert \mathrm{tr}\, g\rvert < 2: \text{elliptic}, \qquad \lvert \mathrm{tr}\, g\rvert = 2: \text{parabolic}, \qquad \lvert \mathrm{tr}\, g\rvert > 2: \text{hyperbolic}, \qquad z_\pm = \frac{(a - d) \pm \sqrt{(\mathrm{tr}\, g)^2 - 4}}{2c}, \qquad \ell(g) = 2\,\mathrm{arccosh}\frac{\lvert \mathrm{tr}\, g\rvert}{2}
```

**Read it aloud:** trace below 2 in size, a rotation; exactly 2, a shear (unless $`g = \pm I`$, which moves nothing); above 2, a stretch, which slides its axis by twice the arc-cosh of half the trace.

The fixed-point formula needs $`c \ne 0`$; when $`c = 0`$, one fixed point is $`\infty`$.

For $`g`$: trace 3, so $`(\mathrm{tr}\, g)^2 - 4 = 5`$ and $`z_\pm = (1 \pm \sqrt 5)/2`$, that is 1.618034 and −0.618034. The slide is $`2\,\mathrm{arccosh}(1.5) = 1.924847`$.

The two splittings, with $`k_\theta`$ a rotation table, $`a_y`$ = diag(√y, 1/√y) and $`n_x`$ = `[[1, x], [0, 1]]`:

```math
g = k_\theta\, a_y\, n_x \ \text{ with } \ y = a^2 + c^2, \quad x = \frac{ab + cd}{a^2 + c^2}, \quad \tan\theta = \frac{c}{a}; \qquad g = k_\alpha\, a_y\, k_\beta \ \text{ with } \ \cosh d(i, g \cdot i) = \cosh \ln y = \frac{a^2 + b^2 + c^2 + d^2}{2}
```

**Read it aloud:** every table is a rotation times a vertical stretch times a shear (Iwasawa); and every table is a rotation, a stretch and a rotation (Cartan), where the stretch's log is how far g moves i.

For $`g`$: $`y = 4 + 1 = 5`$, $`x = (2 + 1)/5 = 3/5`$, $`\theta = \arctan(1/2) = 0.463648`$ rad (26.565051°). And $`(4 + 1 + 1 + 1)/2 = 3.5`$, so $`g`$ moves $`i`$ by $`\mathrm{arccosh}\, 3.5 = 1.924847`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| SL(2, ℝ), $`g`$; $`a, b, c, d`$ | real 2 by 2 tables of determinant 1; one of them, and its entries | `[[2, 1], [1, 1]]` | — |
| $`\mathbb{H}^2`$, $`z = x + iy`$, $`i`$ | the hyperbolic plane as the upper half-plane; a point, across x and up y; the point (0, 1) | $`i`$, $`2i`$, $`1.5 + 0.5i`$ | higher points move less in drawn size |
| $`g \cdot z`$ | where $`g`$ sends $`z`$ (Mobius map) | $`g \cdot i = 1.5 + 0.5i`$ | — |
| $`\mathrm{tr}\, g`$ | trace, $`a + d`$; only its size matters, since $`g`$ and $`-g`$ act alike | 3 | above 2: a longer slide |
| $`d(z, w)`$, $`\cosh`$ | hyperbolic distance, from $`\cosh d = 1 + \lvert z - w\rvert^2/(2 y_1 y_2)`$; hyperbolic cosine | $`\cosh d(i, g \cdot i) = 3.5`$ | — |
| $`z_+`$, $`z_-`$; axis | the two fixed points on the real edge; the half-circle joining them | 1.618034, −0.618034; centre 0.5, radius 1.118034 | — |
| $`\ell(g)`$, $`\lambda`$ | slide length, the least distance $`g`$ moves any point; the larger eigenvalue | 1.924847 = 2 ln 2.618034 | grows like 2 ln of the trace |
| $`\theta`$, $`k_\theta`$; $`\alpha`$, $`\beta`$ | an angle; the rotation table `[[cos θ, -sin θ], [sin θ, cos θ]]`, which turns the plane about $`i`$ by $`2\theta`$; the two turns of the Cartan split | 0.463648 rad in $`g = k\,a\,n`$; $`\alpha`$ = 0.553574 and $`\beta`$ = −0.553574 rad | — |
| $`a_y`$, $`y`$ | the stretch diag(√y, 1/√y), which sends $`z`$ to $`y z`$ | $`y = 5`$ (Iwasawa), $`y = 6.854102`$ (Cartan) | the image of $`i`$ climbs to $`yi`$ |
| $`n_x`$, $`x`$ | the shear `[[1, x], [0, 1]]`, which slides $`z`$ to $`z + x`$ | $`x = 0.6`$ | — |
| $`I`$; $`g^{T}`$; $`g'(z)`$ | the identity table `[[1, 0], [0, 1]]`; the transpose, rows written as columns; the derivative of the Mobius map, $`1/(cz + d)^2`$ | $`g'(z_+) = 0.145898`$ | — |
| SO(2); $`s`$, $`e`$, $`p`$ | the rotation tables; three more examples: a half turn, a third of a turn, a shear | `[[0, -1], [1, 0]]`, `[[1, -1], [1, 0]]`, `[[1, 1], [0, 1]]` | — |

Two letters do double duty, said once. The entry $`a`$ of a table and the stretch $`a_y`$ differ by the subscript. The height $`y`$ of a point and the $`y`$ of $`a_y`$ agree on purpose: $`a_y`$ lifts $`i`$ to height $`y`$.

### When it holds

- **Determinant 1.** The table `[[2, 0], [0, 1]]` has trace 3 too, but determinant 2. The rule then predicts 1.924847, while the map $`z \mapsto 2z`$ slides by ln 2 = 0.693147. Divide the trace by √det first: 3/√2 = 2.121320 gives 0.693147.
- **Real entries and a positive determinant.** Then the half-plane goes to itself. A determinant of −1 swaps the upper and lower halves, and complex entries tilt the real edge into a circle.
- **The size of the trace, not its sign.** $`g`$ and $`-g`$ give the same map. The table −g has trace −3 and is just as hyperbolic.
- **Elliptic or hyperbolic, for the least move to be reached.** A rotation reaches its least move, 0, at its fixed point, and a stretch reaches its slide length all along its axis. A shear's least move is 0 but is never reached: `[[1, 1], [0, 1]]` moves points at heights 1, 10 and 100 by 0.962424, 0.099958 and 0.010000, never by 0.
- **A positive diagonal, for a unique Iwasawa split.** Allow negative entries in $`a_y`$ and both $`k\,a\,n`$ and $`(-k)(-a)\,n`$ work.

---

## Why it works

### Step 0: one number survives every change of viewpoint

Move the plane by some $`h`$, apply $`g`$, and move back. The result $`h g h^{-1}`$ is $`g`$ seen from a new place, a **conjugate** of $`g`$ ([Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md)). It is the same motion, by the same amount, and it has the same trace: $`\mathrm{tr}(h g h^{-1}) = \mathrm{tr}(g h^{-1} h)`$.

So the plan: three model motions with easy traces, and every $`g`$ a conjugate of one.

| Model motion | Table | Trace | What it does |
| --- | --- | --- | --- |
| rotation | $`k_\theta`$ | $`2\cos\theta`$, size below 2 | turns the plane about $`i`$ by $`2\theta`$ |
| shear | $`n_1`$ | 2 | slides every point 1 to the right |
| stretch | $`a_y`$ | $`\sqrt y + 1/\sqrt y`$, above 2 | sends $`z`$ to $`yz`$, sliding the vertical line up by ln y |

### Step 1: SL(2, ℝ) keeps the half-plane and its distance

The height of $`g \cdot z`$ is $`\mathrm{Im}\, z / \lvert cz + d\rvert^2`$, so a point above the edge stays above it. Drawn gaps change by a matching factor: $`\lvert g \cdot z - g \cdot w\rvert = \lvert z - w\rvert / (\lvert cz + d\rvert \lvert cw + d\rvert)`$. The squared gap over the two heights is therefore unchanged, and that ratio fixes $`\cosh d`$.

<details>
<summary>Detailed proof: the height and the gap</summary>

Multiply top and bottom of $`g \cdot z`$ by the mirror image of $`cz + d`$, written $`c\bar z + d`$:

$`\displaystyle g \cdot z = \frac{(az + b)(c\bar z + d)}{\lvert cz + d\rvert^2} = \frac{ac\lvert z\rvert^2 + bd + adz + bc\bar z}{\lvert cz + d\rvert^2}`$

Only $`adz + bc\bar z`$ has an imaginary part, which is $`(ad - bc)\,\mathrm{Im}\, z = \mathrm{Im}\, z`$. That gives the height. For the gap,

$`\displaystyle g \cdot z - g \cdot w = \frac{(az + b)(cw + d) - (aw + b)(cz + d)}{(cz + d)(cw + d)} = \frac{(ad - bc)(z - w)}{(cz + d)(cw + d)}`$

Square the sizes and divide by the two heights: the factors $`\lvert cz + d\rvert^2 \lvert cw + d\rvert^2`$ cancel.

</details>

On 1000 random tables and point pairs the distance agrees to 1e-12 in 1000 of 1000. [Schwarz-Pick](../../07-Complex%20analysis/07-Conformal%20Maps%20and%20Harmonic%20Functions/09-schwarz-pick-and-the-hyperbolic-disc.md) gives the disc's side: its holomorphic isometries are Mobius maps.

### Step 2: the plane is SL(2, ℝ) divided by the rotations

**Every point is reachable.** $`n_x a_y`$ sends $`i`$ to $`yi`$ and then to $`x + iy`$. So the action is **transitive**: it carries $`i`$ to every point.

**The stabiliser of $`i`$ (the tables that leave $`i`$ where it is) is SO(2).** If $`g \cdot i = i`$ then $`ai + b = i(ci + d)`$, so $`a = d`$ and $`b = -c`$. With $`ad - bc = a^2 + c^2 = 1`$, that is a rotation table.

So by [Group action and homogeneous space](../06-Lie%20Groups/06-homogeneous-spaces-and-group-actions.md), $`\mathbb{H}^2 = \mathrm{SL}(2, \mathbb{R})/\mathrm{SO}(2)`$, matching the coset $`g\,\mathrm{SO}(2)`$ with $`g \cdot i`$; dimensions 3 − 1 = 2. Since $`I`$ and $`-I`$ move nothing, the group acting without repeats is SL(2, ℝ)/{±I}, written PSL(2, ℝ).

### Step 3: the fixed points come from a quadratic

$`g \cdot z = z`$ means $`cz^2 + (d - a)z - b = 0`$. Its discriminant is $`(d - a)^2 + 4bc = (a + d)^2 - 4(ad - bc) = (\mathrm{tr}\, g)^2 - 4`$.

- Negative ($`\lvert\mathrm{tr}\rvert < 2`$): two complex roots, mirror images; exactly one lies in the half-plane. **Elliptic.**
- Zero ($`\lvert\mathrm{tr}\rvert = 2`$): one real double root, or only $`\infty`$ when $`c = 0`$. **Parabolic**, except $`\pm I`$, which fix everything.
- Positive ($`\lvert\mathrm{tr}\rvert > 2`$): two real roots on the edge. **Hyperbolic.**

For $`g`$: $`z^2 - z - 1 = 0`$, so 1.618034 and −0.618034. Road two: 40 steps of $`g`$ from $`i`$ land at $`1.618034 + 0.000000i`$, and 40 of $`g^{-1}`$ at −0.618034. One fixed point attracts, one repels.

Now conjugate the fixed points into model positions. An elliptic fixed point goes to $`i`$ (Step 2); a table fixing $`i`$ is a rotation. Two hyperbolic fixed points go to 0 and $`\infty`$; a table fixing both is diagonal, a stretch. One parabolic fixed point goes to $`\infty`$, giving $`\pm n_x`$.

<details>
<summary>Detailed proof: moving two edge points to 0 and infinity</summary>

Let $`u \ne v`$ be real. The map $`h(z) = (z - u)/(z - v)`$ sends $`u`$ to 0 and $`v`$ to $`\infty`$. Its table `[[1, -u], [1, -v]]` has determinant $`u - v`$. If that is negative, swap the roles of $`u`$ and $`v`$; then divide every entry by $`\sqrt{\lvert u - v\rvert}`$ to reach determinant 1.

Then $`h g h^{-1}`$ fixes 0 and $`\infty`$. Fixing $`\infty`$ forces $`c = 0`$, fixing 0 forces $`b = 0`$, so it is diag(λ, 1/λ). Its trace is $`\lambda + 1/\lambda = \mathrm{tr}\, g`$, so λ is an eigenvalue of $`g`$.

</details>

### Step 4: the slide length and the turning angle

**Stretch.** The model $`a_y`$ sends $`i`$ to $`yi`$, at distance ln y straight up. A point off the vertical moves further: with $`z = x + iy_0`$,

```math
\cosh d(z, yz) = 1 + \frac{(y - 1)^2 \lvert z\rvert^2}{2y\,y_0^2} \ \ge\ 1 + \frac{(y - 1)^2}{2y} = \cosh \ln y
```

**Read it aloud:** the stretch moves a point by at least ln y, with equality exactly when the point is on the vertical line, where $`\lvert z\rvert = y_0`$.

The trace is $`\sqrt y + 1/\sqrt y = 2\cosh(\tfrac12 \ln y)`$, so $`\ln y = 2\,\mathrm{arccosh}(\mathrm{tr}/2)`$. Conjugating carries the vertical line to the axis, keeping all distances.

For $`g`$ the code takes five roads to the same 1.924847:

| Road | Arithmetic | Value |
| --- | --- | --- |
| trace | $`2\,\mathrm{arccosh}(3/2)`$ | 1.924847 |
| eigenvalue | $`\lambda = (3 + \sqrt 5)/2 = 2.618034`$; $`2\ln\lambda`$ | 1.924847 |
| distance formula | $`\cosh d(i, g \cdot i) = 1 + 2.5/1 = 3.5`$ | 1.924847 |
| stretch at the fixed point | $`g'(z_+) = 1/(z_+ + 1)^2 = 0.145898`$; minus its log | 1.924847 |
| search | smallest $`d(z, g \cdot z)`$ over 60200 grid points | 1.924847, at $`0.3 + 1.1i`$ |

Why the fourth road works: the fixed point gives an eigenvector. Since $`a z_+ + b = z_+ (c z_+ + d)`$, the table sends $`(z_+, 1)`$ to $`(c z_+ + d)(z_+, 1)`$, so $`c z_+ + d = z_+ + 1`$ is the eigenvalue $`\lambda = 2.618034`$. Near $`z_+`$, $`g`$ shrinks lengths along the edge by $`g'(z_+) = 1/\lambda^2 = e^{-\ell}`$, so $`-\ln g'(z_+) = 2\ln\lambda = \ell`$.

The grid's winner $`0.3 + 1.1i`$ lies on the axis: it is 1.118034 from the centre 0.5, the axis radius. So does $`i`$, which is why $`d(i, g \cdot i)`$ is the slide length itself.

**Rotation.** The model $`k_\theta`$ fixes $`i`$ and turns the plane about it by $`2\theta`$, clockwise. Its trace is $`2\cos\theta`$, so the turn is $`2\arccos(\lvert\mathrm{tr}\rvert/2)`$.

| Table | Trace | Fixed point | Turn from the trace | Turn from the derivative at the fixed point |
| --- | --- | --- | --- | --- |
| $`s`$ = `[[0, -1], [1, 0]]` | 0 | $`i`$ | 180° | −180° |
| $`e`$ = `[[1, -1], [1, 0]]` | 1 | $`0.5 + 0.866025i`$ | 120° | −120° (clockwise) |

The derivative $`g'(z) = 1/(cz + d)^2`$ at the fixed point is a pure turn, the second road. Three turns of 120° undo each other: $`e^3`$ = `[[-1, 0], [0, -1]]`.

**Shear.** `[[1, 1], [0, 1]]` slides every point 1 to the right, a shorter hyperbolic step the higher the point (When it holds).

### Step 5: Iwasawa, by Gram-Schmidt on the columns

[QR](../../16-Numerical%20analysis/03-Numerical%20Linear%20Algebra/05-qr-householder-and-gram-schmidt.md) writes any table of positive determinant as a rotation times an upper triangle with a positive diagonal. With determinant 1, the triangle has diagonal $`(\sqrt y, 1/\sqrt y)`$, and it splits as $`a_y n_x`$.

For $`g`$, the first column (2, 1) has length √5 = 2.236068. Turning it onto the x-axis takes $`\theta = 0.463648`$ rad. Then

```math
k_\theta^{T} g = \begin{pmatrix} \sqrt 5 & 3/\sqrt 5 \\ 0 & 1/\sqrt 5 \end{pmatrix} = \begin{pmatrix} 2.236068 & 1.341641 \\ 0 & 0.447214 \end{pmatrix} = a_5\, n_{3/5}
```

**Read it aloud:** undoing the rotation leaves a triangle with diagonal root 5 and one over root 5; that is a stretch by 5 times a shear by three fifths.

Road two uses no rotation. Since $`g^{T} g = n^{T} a^2 n`$, a Cholesky split (a triangle times its own transpose) of `[[5, 3], [3, 2]]` gives $`a^2`$ = diag(5, 0.2) and shear 0.6; the corner checks: 5 × 0.6² + 0.2 = 2. On 1000 random tables the roads agree, and $`k\,a\,n`$ rebuilds the table, in 1000 of 1000.

**What the factors do to $`i`$.** Read right to left: shear, stretch, turn.

| Step | Map | Point |
| --- | --- | --- |
| start | — | $`i`$ |
| shear $`n_{0.6}`$ | $`z + 0.6`$ | $`0.6 + i`$ |
| stretch $`a_5`$ | $`5z`$ | $`3 + 5i`$ |
| turn $`k_\theta`$ about $`i`$ | $`(2z - 1)/(z + 2)`$ | **$`1.5 + 0.5i`$**, equal to $`g \cdot i`$ |

The turn keeps the distance from $`i`$: $`\cosh d`$ is 3.5 both for $`3 + 5i`$ and for $`1.5 + 0.5i`$.

This is why Iwasawa gives coordinates: each point $`x + iy`$ is $`n_x a_y \cdot i`$ for exactly one shear and one stretch. Inverted, $`g = k\,a_5\,n_{0.6}`$ says $`g^{-1} \cdot i = -0.6 + 0.2i`$.

### Step 6: Cartan, polar coordinates about i

Now read a table as turn, stretch, turn: $`g = k_\alpha a_y k_\beta`$. The last turn fixes $`i`$, the stretch lifts it to $`yi`$, the first turn swings it about $`i`$. So $`\ln y`$ is the distance from $`i`$ to $`g \cdot i`$. This is [The singular value decomposition](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/06-singular-value-decomposition.md) with both turns kept in SO(2).

For $`g`$, $`g g^{T}`$ = `[[5, 3], [3, 2]]` has eigenvalues $`y = 6.854102`$ and $`1/y`$. The stretch is diag(2.618034, 0.381966), the turns are $`\alpha = 0.553574`$ rad (31.717474°) and $`\beta = -0.553574`$ rad, and ln y = 1.924847.

Road two needs no eigenvalues. Because $`y + 1/y`$ is the trace of $`g g^{T}`$, the sum of the squares of the entries,

```math
\cosh d(i, g \cdot i) = \frac{y + 1/y}{2} = \frac{a^2 + b^2 + c^2 + d^2}{2} = \frac{7}{2} = 3.5
```

**Read it aloud:** the hyperbolic cosine of how far g moves i is half the sum of the squares of its four entries.

On 1000 random tables, $`\ln y`$ and $`d(i, h \cdot i)`$ agree to 1e-12 in 1000 of 1000. [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md) turns both splits into theorems for every semisimple Lie group.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| determinant, trace | 2 × 1 − 1 × 1; 2 + 1 | 1 and 3 |
| kind | $`3^2 - 4 = 5 > 0`$ | hyperbolic |
| fixed points | $`z^2 - z - 1 = 0`$: $`(1 \pm \sqrt 5)/2`$ | 1.618034 and −0.618034 |
| axis | centre (1.618034 − 0.618034)/2, radius √5/2 | 0.5 and 1.118034 |
| $`g \cdot i`$ | $`(2i + 1)/(i + 1) = (2i + 1)(1 - i)/2`$ | $`1.5 + 0.5i`$ |
| $`\cosh d(i, g \cdot i)`$ | $`1 + (1.5^2 + 0.5^2)/(2 \times 1 \times 0.5)`$ | 3.5 |
| slide length | $`2\,\mathrm{arccosh}(3/2) = \mathrm{arccosh}(2 \times 1.5^2 - 1)`$ | **1.924847** |
| Iwasawa $`y`$, $`x`$ | $`2^2 + 1^2`$; $`(2 \times 1 + 1 \times 1)/5`$ | 5 and 0.6 |
| Iwasawa angle | $`\arctan(1/2)`$ | 0.463648 rad |
| Cartan $`y`$ | larger root of $`t^2 - 7t + 1 = 0`$ | 6.854102, ln y = 1.924847 |

So $`g`$ slides the half-circle from −0.618034 to 1.618034 along itself by 1.924847, and moves every other point further.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Sorting by the trace's sign: −g has trace −3, below 2, so "elliptic" | −g sends $`i`$ to $`1.5 + 0.5i`$, exactly as $`g`$ does | $`g`$ and $`-g`$ are one map; only the size of the trace counts |
| $`\mathrm{arccosh}(3/2)`$ without the 2 | 0.962424, half of $`d(i, g \cdot i)`$ = 1.924847 | the trace is $`2\cosh(\ell/2)`$, not $`2\cosh\ell`$ |
| Measuring the slide at any point, here $`2i`$ | $`g`$ sends $`2i`$ to $`1.8 + 0.4i`$, 2.212726 away | the slide length is the least move, reached only on the axis |
| Reading $`k\,a\,n`$'s numbers as $`g \cdot i`$ | $`0.6 + 5i`$, but $`g \cdot i = 1.5 + 0.5i`$, 2.334778 away | the turn acts last; $`n_x a_y \cdot i`$ gives the point only in the order $`n\,a\,k`$ |
| `[[2, 0], [0, 1]]`, determinant 2, raw trace 3 | 1.924847; the true slide is ln 2 = 0.693147 | scale to determinant 1 first: 3/√2 = 2.121320 gives 0.693147 |

---

## Code, from first principles, and it actually runs

The scripts move points by the Mobius formula in real arithmetic and measure with the half-plane distance, nothing imported. The slide length of $`g`$ takes five independent roads: trace, eigenvalue, orbit distance, stretch at the fixed point, and a 60200-point grid search. Fixed points: quadratic against iteration. Turns: trace against derivative. Iwasawa: Gram-Schmidt against Cholesky. Cartan: eigenvalues against the sum of squares. Random tables come from SplitMix64, seed 2026, written out in both languages.

### Python

```python
# SL(2,R) and the hyperbolic plane -- the check behind the card.  Standard library
# only: math gives sqrt, log, cos, sin, acos and atan2.  A table g = [[a, b], [c, d]]
# with ad - bc = 1 moves a point z = x + iy (y > 0) of the upper half-plane to
# (az + b)/(cz + d), written out in real arithmetic so Python and Rust agree.
import math

def mul(p, q): return [[p[i][0] * q[0][j] + p[i][1] * q[1][j] for j in range(2)] for i in range(2)]
def tr(g): return g[0][0] + g[1][1]
def act(g, z):
    (a, b), (c, d) = g
    x, y = z
    den = (c * x + d) * (c * x + d) + (c * y) * (c * y)
    return (((a * x + b) * (c * x + d) + a * c * y * y) / den, y / den)
def ratio(z, w): return ((z[0] - w[0]) * (z[0] - w[0]) + (z[1] - w[1]) * (z[1] - w[1])) / (2 * z[1] * w[1])
def acosh(u): return math.log(u + math.sqrt(u * u - 1))
def dist(z, w): return acosh(1 + ratio(z, w))       # half-plane distance: cosh d = 1 + ratio
def deg(t): return t * 180 / math.pi
def rot(t): return [[math.cos(t), -math.sin(t)], [math.sin(t), math.cos(t)]]
def f6(x): return f"{x:.6f}"
def pt(z): return f"{f6(z[0])} + {f6(z[1])}i"
def mat(g): return "[[" + "], [".join(", ".join(f"{v + 0.0:.0f}" for v in row) for row in g) + "]]"
def kind(g): return "elliptic" if abs(tr(g)) < 2 - 1e-12 else ("hyperbolic" if abs(tr(g)) > 2 + 1e-12 else "parabolic")
def kan(g):                                     # Gram-Schmidt on the columns: g = k(th) a n
    (a, b), (c, d) = g
    th = math.atan2(c, a)
    k = rot(th)
    r = mul([[k[0][0], k[1][0]], [k[0][1], k[1][1]]], g)        # k^T g is a triangle
    return th, r[0][0] * r[0][0], r[0][1] / r[0][0], r
state, MASK = 2026, 2**64 - 1
def rand():                                     # SplitMix64, written out; uniform in [0, 1)
    global state
    state = (state + 0x9E3779B97F4A7C15) & MASK
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return ((z ^ (z >> 31)) >> 11) / 2.0**53
def rand_sl2():
    a, b, c = 0.5 + 1.5 * rand(), 4 * rand() - 2, 4 * rand() - 2
    return [[a, b], [c, (1 + b * c) / a]]

g, I0 = [[2.0, 1.0], [1.0, 1.0]], (0.0, 1.0)
print(f"part 1: the house example g = {mat(g)} acting on the upper half-plane")
(a, b), (c, d) = g
t, gi = tr(g), [[d, -b], [-c, a]]
print(f"trace {t:.0f}, det {a * d - b * c:.0f}, trace^2 - 4 = {t * t - 4:.0f}: g is {kind(g)}")
s5 = math.sqrt(t * t - 4)                       # fixed points solve c z^2 + (d - a) z - b = 0
zp, zm = ((a - d) + s5) / (2 * c), ((a - d) - s5) / (2 * c)
fw, bw = I0, I0
for _ in range(40): fw, bw = act(g, fw), act(gi, bw)
print(f"fixed points from the quadratic: {f6(zp)} and {f6(zm)}")
print(f"road two, 40 steps from i: g lands at {pt(fw)}, g^-1 at {pt(bw)}")
orbit = [act(gi, I0), I0, act(g, I0), act(g, act(g, I0))]
print("orbit of i, n = -1, 0, 1, 2: " + "; ".join(pt(z) for z in orbit))
print(f"axis: half-circle with centre {f6((zp + zm) / 2)}, radius {f6((zp - zm) / 2)}; orbit points from the centre: "
      + ", ".join(f6(math.sqrt((z[0] - 0.5) * (z[0] - 0.5) + z[1] * z[1])) for z in orbit))
steps = [dist(orbit[n], orbit[n + 1]) for n in range(3)]
print("each step along the orbit, by the half-plane distance: " + ", ".join(f6(s) for s in steps))
lam, ell, mult = (t + s5) / 2, 2 * acosh(t / 2), 1 / ((c * zp + d) * (c * zp + d))
print(f"translation length: 2 arccosh({t:.0f}/2) = {f6(ell)}; 2 ln(eigenvalue {f6(lam)}) = {f6(2 * math.log(lam))}")
print(f"cosh d(i, g i) = {f6(1 + ratio(I0, orbit[2]))}, d = {f6(steps[1])}; at z+ g stretches by g'(z+) = {f6(mult)}, -ln of it = {f6(-math.log(mult))}")
best, arg = 9e9, I0
for i in range(301):                            # road three: smallest move over a grid of points
    for j in range(1, 201):
        z = (-1 + i / 100, j / 100)
        r = ratio(z, act(g, z))
        if r < best: best, arg = r, z
print(f"grid of 60200 points: smallest d(z, g z) = {f6(acosh(1 + best))} at z = {pt(arg)}, {f6(math.sqrt((arg[0] - 0.5) * (arg[0] - 0.5) + arg[1] * arg[1]))} from the axis centre")
iso = 0
for _ in range(1000):                           # every table in SL(2,R) keeps the distance
    h, z = rand_sl2(), (4 * rand() - 2, 0.1 + 3 * rand())
    w = (4 * rand() - 2, 0.1 + 3 * rand())
    iso += abs(dist(act(h, z), act(h, w)) - dist(z, w)) < 1e-12
print(f"1000 random tables h and point pairs z, w: d(hz, hw) = d(z, w) to 1e-12 in {iso} of 1000")
print("part 2: the three kinds, sorted by |trace|")
S, E, P = [[0.0, -1.0], [1.0, 0.0]], [[1.0, -1.0], [1.0, 0.0]], [[1.0, 1.0], [0.0, 1.0]]
for name, h in (("s", S), ("e", E), ("p", P), ("g", g)):
    print(f"{name} = {mat(h)}: trace {tr(h):.0f}, trace^2 - 4 = {tr(h) * tr(h) - 4:.0f}, {kind(h)}")
angles = []
for name, h in (("s", S), ("e", E)):
    (a2, b2), (c2, d2) = h
    z0 = ((a2 - d2) / (2 * c2), math.sqrt(4 - tr(h) * tr(h)) / (2 * abs(c2)))
    ang = (deg(2 * math.acos(abs(tr(h)) / 2)), deg(-2 * math.atan2(c2 * z0[1], c2 * z0[0] + d2)))
    angles.append(ang)
    print(f"{name}: fixed point {pt(z0)}, moved by {f6(dist(z0, act(h, z0)))}; turn 2 arccos(|trace|/2) = {f6(ang[0])} degrees, derivative angle {f6(ang[1])}")
print(f"e^3 = {mat(mul(mul(E, E), E))}: three turns of {angles[1][0]:.0f} degrees make {3 * angles[1][0]:.0f}")
moves = [dist((0.0, y), act(P, (0.0, y))) for y in (1.0, 10.0, 100.0)]
print(f"p fixes only {'infinity' if P[1][0] == 0 else f6((P[0][0] - P[1][1]) / (2 * P[1][0]))}; it moves points at height 1, 10, 100 by " + ", ".join(f6(m) for m in moves))
print("part 3: Iwasawa, g = k a n (slide, then stretch, then turn)")
th, y1, x1, r = kan(g)
print(f"Gram-Schmidt: first column length {f6(math.sqrt(a * a + c * c))}, k turns by {f6(th)} rad = {f6(deg(th))} degrees")
print(f"k^T g = [[{f6(r[0][0])}, {f6(r[0][1])}], [{f6(abs(r[1][0]))}, {f6(r[1][1])}]]: a = diag({f6(r[0][0])}, {f6(r[1][1])}), n = [[1, {f6(x1)}], [0, 1]]")
A, B, C = a * a + c * c, a * b + c * d, b * b + d * d          # road two: Cholesky of g^T g = n^T a^2 n
print(f"road two, Cholesky: g^T g = [[{A:.0f}, {B:.0f}], [{B:.0f}, {C:.0f}]] = n^T a^2 n gives a^2 = diag({f6(A)}, {f6(1 / A)}), n entry {f6(B / A)}; corner {f6(A * (B / A) * (B / A) + 1 / A)}")
p1 = act([[1.0, x1], [0.0, 1.0]], I0)
p2 = act([[math.sqrt(y1), 0.0], [0.0, 1 / math.sqrt(y1)]], p1)
p3 = act(rot(th), p2)
print(f"i -> n -> {pt(p1)} -> a -> {pt(p2)} -> k -> {pt(p3)}; g i directly = {pt(orbit[2])}")
print(f"cosh d from i: to {pt(p2)} {f6(1 + ratio(I0, p2))}, to {pt(p3)} {f6(1 + ratio(I0, p3))} (k turns about i)")
nkan = 0
for _ in range(1000):                           # rebuild h from k a n; compare with Cholesky
    h = rand_sl2()
    th2, y2, x2, _ = kan(h)
    back = mul(mul(rot(th2), [[math.sqrt(y2), 0.0], [0.0, 1 / math.sqrt(y2)]]), [[1.0, x2], [0.0, 1.0]])
    A2, B2 = h[0][0] * h[0][0] + h[1][0] * h[1][0], h[0][0] * h[0][1] + h[1][0] * h[1][1]
    nkan += max(abs(back[i][j] - h[i][j]) for i in range(2) for j in range(2)) + abs(A2 - y2) + abs(B2 / A2 - x2) < 1e-12
print(f"1000 random tables h: k a n rebuilds h and matches Cholesky to 1e-12 in {nkan} of 1000")
print("part 4: Cartan, g = k a k' (turn, stretch up the imaginary axis, turn)")
A, B, C = a * a + b * b, a * c + b * d, c * c + d * d          # g g^T, eigen-split by hand
al, yk = math.atan2(2 * B, A - C) / 2, (A + C + math.sqrt((A - C) * (A - C) + 4 * B * B)) / 2
kb = mul(mul([[1 / math.sqrt(yk), 0.0], [0.0, math.sqrt(yk)]], rot(-al)), g)
be = math.atan2(kb[1][0], kb[0][0])
print(f"g g^T = [[{A:.0f}, {B:.0f}], [{B:.0f}, {C:.0f}]]: top eigenvalue y = {f6(yk)}, a = diag({f6(math.sqrt(yk))}, {f6(1 / math.sqrt(yk))})")
print(f"first turn {f6(al)} rad = {f6(deg(al))} degrees, second turn {f6(be)} rad; ln y = {f6(math.log(yk))}")
print(f"road two: cosh d(i, g i) = (a^2 + b^2 + c^2 + d^2)/2 = {f6((A + C) / 2)}, d = {f6(acosh((A + C) / 2))}")
ncar = 0
for _ in range(1000):
    (p, q), (u, v) = rand_sl2()
    Ah, Bh, Ch = p * p + q * q, p * u + q * v, u * u + v * v
    ncar += abs(math.log((Ah + Ch + math.sqrt((Ah - Ch) * (Ah - Ch) + 4 * Bh * Bh)) / 2) - dist(I0, act([[p, q], [u, v]], I0))) < 1e-12
print(f"1000 random tables h: ln y = d(i, h i) to 1e-12 in {ncar} of 1000")
print("what breaks")
neg = [[-v for v in row] for row in g]
print(f"-g: trace {tr(neg):.0f}, so 'trace < 2' calls it elliptic; it sends i to {pt(act(neg, I0))}, the same map as g")
print(f"arccosh({t:.0f}/2) without the 2: {f6(acosh(t / 2))}, half of the slide {f6(ell)}")
off = act(g, (0.0, 2.0))
print(f"measured off the axis: g sends 2i to {pt(off)}, d(2i, g 2i) = {f6(dist((0.0, 2.0), off))}, more than {f6(ell)}")
print(f"k a n numbers read as g i: {pt((x1, y1))}, but g i = {pt(orbit[2])}, {f6(dist((x1, y1), orbit[2]))} away")
print(f"det 2 table [[2, 0], [0, 1]]: raw trace 3 gives {f6(2 * acosh(1.5))}; trace/sqrt(det) = {f6(3 / math.sqrt(2))} gives {f6(2 * acosh(1.5 / math.sqrt(2)))} = ln 2 = d(i, 2i) {f6(dist(I0, (0.0, 2.0)))}")
print("figure, " + "; ".join(f"{f6(z[0])} {f6(z[1])}" for z in [(zm, 0.0), (zp, 0.0)] + orbit + [(0.0, 2.0), off]))
assert abs(fw[0] - zp) < 1e-9 and abs(bw[0] - zm) < 1e-9 and fw[1] < 1e-9           # iteration against the quadratic
assert all(abs(s - ell) < 1e-12 for s in steps) and abs(2 * math.log(lam) - ell) < 1e-12 and abs(-math.log(mult) - ell) < 1e-12
assert ell - 1e-12 <= acosh(1 + best) < ell + 1e-3                    # grid search against the trace formula
assert iso == nkan == ncar == 1000
assert all(abs(u + v) < 1e-9 for u, v in angles) and moves[0] > moves[1] > moves[2] > 0
assert abs(p3[0] - orbit[2][0]) < 1e-12 and abs(p3[1] - orbit[2][1]) < 1e-12 and abs(r[1][0]) < 1e-12
assert abs(math.log(yk) - steps[1]) < 1e-12 and abs(acosh((A + C) / 2) - ell) < 1e-12
assert kind(neg) == "hyperbolic" and dist((0.0, 2.0), off) > ell + 0.1
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
part 1: the house example g = [[2, 1], [1, 1]] acting on the upper half-plane
trace 3, det 1, trace^2 - 4 = 5: g is hyperbolic
fixed points from the quadratic: 1.618034 and -0.618034
road two, 40 steps from i: g lands at 1.618034 + 0.000000i, g^-1 at -0.618034 + 0.000000i
orbit of i, n = -1, 0, 1, 2: -0.600000 + 0.200000i; 0.000000 + 1.000000i; 1.500000 + 0.500000i; 1.615385 + 0.076923i
axis: half-circle with centre 0.500000, radius 1.118034; orbit points from the centre: 1.118034, 1.118034, 1.118034, 1.118034
each step along the orbit, by the half-plane distance: 1.924847, 1.924847, 1.924847
translation length: 2 arccosh(3/2) = 1.924847; 2 ln(eigenvalue 2.618034) = 1.924847
cosh d(i, g i) = 3.500000, d = 1.924847; at z+ g stretches by g'(z+) = 0.145898, -ln of it = 1.924847
grid of 60200 points: smallest d(z, g z) = 1.924847 at z = 0.300000 + 1.100000i, 1.118034 from the axis centre
1000 random tables h and point pairs z, w: d(hz, hw) = d(z, w) to 1e-12 in 1000 of 1000
part 2: the three kinds, sorted by |trace|
s = [[0, -1], [1, 0]]: trace 0, trace^2 - 4 = -4, elliptic
e = [[1, -1], [1, 0]]: trace 1, trace^2 - 4 = -3, elliptic
p = [[1, 1], [0, 1]]: trace 2, trace^2 - 4 = 0, parabolic
g = [[2, 1], [1, 1]]: trace 3, trace^2 - 4 = 5, hyperbolic
s: fixed point 0.000000 + 1.000000i, moved by 0.000000; turn 2 arccos(|trace|/2) = 180.000000 degrees, derivative angle -180.000000
e: fixed point 0.500000 + 0.866025i, moved by 0.000000; turn 2 arccos(|trace|/2) = 120.000000 degrees, derivative angle -120.000000
e^3 = [[-1, 0], [0, -1]]: three turns of 120 degrees make 360
p fixes only infinity; it moves points at height 1, 10, 100 by 0.962424, 0.099958, 0.010000
part 3: Iwasawa, g = k a n (slide, then stretch, then turn)
Gram-Schmidt: first column length 2.236068, k turns by 0.463648 rad = 26.565051 degrees
k^T g = [[2.236068, 1.341641], [0.000000, 0.447214]]: a = diag(2.236068, 0.447214), n = [[1, 0.600000], [0, 1]]
road two, Cholesky: g^T g = [[5, 3], [3, 2]] = n^T a^2 n gives a^2 = diag(5.000000, 0.200000), n entry 0.600000; corner 2.000000
i -> n -> 0.600000 + 1.000000i -> a -> 3.000000 + 5.000000i -> k -> 1.500000 + 0.500000i; g i directly = 1.500000 + 0.500000i
cosh d from i: to 3.000000 + 5.000000i 3.500000, to 1.500000 + 0.500000i 3.500000 (k turns about i)
1000 random tables h: k a n rebuilds h and matches Cholesky to 1e-12 in 1000 of 1000
part 4: Cartan, g = k a k' (turn, stretch up the imaginary axis, turn)
g g^T = [[5, 3], [3, 2]]: top eigenvalue y = 6.854102, a = diag(2.618034, 0.381966)
first turn 0.553574 rad = 31.717474 degrees, second turn -0.553574 rad; ln y = 1.924847
road two: cosh d(i, g i) = (a^2 + b^2 + c^2 + d^2)/2 = 3.500000, d = 1.924847
1000 random tables h: ln y = d(i, h i) to 1e-12 in 1000 of 1000
what breaks
-g: trace -3, so 'trace < 2' calls it elliptic; it sends i to 1.500000 + 0.500000i, the same map as g
arccosh(3/2) without the 2: 0.962424, half of the slide 1.924847
measured off the axis: g sends 2i to 1.800000 + 0.400000i, d(2i, g 2i) = 2.212726, more than 1.924847
k a n numbers read as g i: 0.600000 + 5.000000i, but g i = 1.500000 + 0.500000i, 2.334778 away
det 2 table [[2, 0], [0, 1]]: raw trace 3 gives 1.924847; trace/sqrt(det) = 2.121320 gives 0.693147 = ln 2 = d(i, 2i) 0.693147
figure, -0.618034 0.000000; 1.618034 0.000000; -0.600000 0.200000; 0.000000 1.000000; 1.500000 0.500000; 1.615385 0.076923; 0.000000 2.000000; 1.800000 0.400000
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// SL(2,R) and the hyperbolic plane -- the same check as the Python, in Rust.  No
// crates.  A table g = [[a, b], [c, d]] with ad - bc = 1 moves a point z = x + iy
// (y > 0) of the upper half-plane to (az + b)/(cz + d), written out in real
// arithmetic so Python and Rust agree.
type Mat = [[f64; 2]; 2];
type Pt = (f64, f64);

fn mul(p: &Mat, q: &Mat) -> Mat {
    let mut r = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { r[i][j] = p[i][0] * q[0][j] + p[i][1] * q[1][j] } }
    r
}
fn tr(g: &Mat) -> f64 { g[0][0] + g[1][1] }
fn act(g: &Mat, z: Pt) -> Pt {
    let ([a, b], [c, d]) = (g[0], g[1]);
    let (x, y) = z;
    let den = (c * x + d) * (c * x + d) + (c * y) * (c * y);
    (((a * x + b) * (c * x + d) + a * c * y * y) / den, y / den)
}
fn ratio(z: Pt, w: Pt) -> f64 { ((z.0 - w.0) * (z.0 - w.0) + (z.1 - w.1) * (z.1 - w.1)) / (2.0 * z.1 * w.1) }
fn acosh(u: f64) -> f64 { (u + (u * u - 1.0).sqrt()).ln() }
fn dist(z: Pt, w: Pt) -> f64 { acosh(1.0 + ratio(z, w)) }   // half-plane distance: cosh d = 1 + ratio
fn deg(t: f64) -> f64 { t * 180.0 / std::f64::consts::PI }
fn rot(t: f64) -> Mat { [[t.cos(), -t.sin()], [t.sin(), t.cos()]] }
fn f6(x: f64) -> String { format!("{:.6}", x) }
fn pt(z: Pt) -> String { format!("{} + {}i", f6(z.0), f6(z.1)) }
fn mat(g: &Mat) -> String { format!("[[{:.0}, {:.0}], [{:.0}, {:.0}]]", g[0][0] + 0.0, g[0][1] + 0.0, g[1][0] + 0.0, g[1][1] + 0.0) }
fn kind(g: &Mat) -> &'static str {
    if tr(g).abs() < 2.0 - 1e-12 { "elliptic" } else if tr(g).abs() > 2.0 + 1e-12 { "hyperbolic" } else { "parabolic" }
}
fn kan(g: &Mat) -> (f64, f64, f64, Mat) {        // Gram-Schmidt on the columns: g = k(th) a n
    let th = g[1][0].atan2(g[0][0]);
    let k = rot(th);
    let r = mul(&[[k[0][0], k[1][0]], [k[0][1], k[1][1]]], g);   // k^T g is a triangle
    (th, r[0][0] * r[0][0], r[0][1] / r[0][0], r)
}
fn diag(y: f64) -> Mat { [[y.sqrt(), 0.0], [0.0, 1.0 / y.sqrt()]] }
struct SplitMix(u64);
impl SplitMix {                                  // SplitMix64, written out; uniform in [0, 1)
    fn rand(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) >> 11) as f64 / 2f64.powi(53)
    }
    fn sl2(&mut self) -> Mat {
        let a = 0.5 + 1.5 * self.rand();
        let b = 4.0 * self.rand() - 2.0;
        let c = 4.0 * self.rand() - 2.0;
        [[a, b], [c, (1.0 + b * c) / a]]
    }
}

fn main() {
    let mut rng = SplitMix(2026);
    let (g, i0): (Mat, Pt) = ([[2.0, 1.0], [1.0, 1.0]], (0.0, 1.0));
    println!("part 1: the house example g = {} acting on the upper half-plane", mat(&g));
    let ([a, b], [c, d]) = (g[0], g[1]);
    let (t, gi): (f64, Mat) = (tr(&g), [[d, -b], [-c, a]]);
    println!("trace {:.0}, det {:.0}, trace^2 - 4 = {:.0}: g is {}", t, a * d - b * c, t * t - 4.0, kind(&g));
    let s5 = (t * t - 4.0).sqrt();               // fixed points solve c z^2 + (d - a) z - b = 0
    let (zp, zm) = (((a - d) + s5) / (2.0 * c), ((a - d) - s5) / (2.0 * c));
    let (mut fw, mut bw) = (i0, i0);
    for _ in 0..40 { fw = act(&g, fw); bw = act(&gi, bw) }
    println!("fixed points from the quadratic: {} and {}", f6(zp), f6(zm));
    println!("road two, 40 steps from i: g lands at {}, g^-1 at {}", pt(fw), pt(bw));
    let orbit = [act(&gi, i0), i0, act(&g, i0), act(&g, act(&g, i0))];
    println!("orbit of i, n = -1, 0, 1, 2: {}", orbit.iter().map(|&z| pt(z)).collect::<Vec<_>>().join("; "));
    let radii: Vec<String> = orbit.iter().map(|z| f6(((z.0 - 0.5) * (z.0 - 0.5) + z.1 * z.1).sqrt())).collect();
    println!("axis: half-circle with centre {}, radius {}; orbit points from the centre: {}", f6((zp + zm) / 2.0), f6((zp - zm) / 2.0), radii.join(", "));
    let steps: Vec<f64> = (0..3).map(|n| dist(orbit[n], orbit[n + 1])).collect();
    println!("each step along the orbit, by the half-plane distance: {}", steps.iter().map(|&s| f6(s)).collect::<Vec<_>>().join(", "));
    let (lam, ell, mult) = ((t + s5) / 2.0, 2.0 * acosh(t / 2.0), 1.0 / ((c * zp + d) * (c * zp + d)));
    println!("translation length: 2 arccosh({:.0}/2) = {}; 2 ln(eigenvalue {}) = {}", t, f6(ell), f6(lam), f6(2.0 * lam.ln()));
    println!("cosh d(i, g i) = {}, d = {}; at z+ g stretches by g'(z+) = {}, -ln of it = {}", f6(1.0 + ratio(i0, orbit[2])), f6(steps[1]), f6(mult), f6(-mult.ln()));
    let (mut best, mut arg) = (9e9f64, i0);
    for i in 0..301 {                            // road three: smallest move over a grid of points
        for j in 1..201 {
            let z = (-1.0 + i as f64 / 100.0, j as f64 / 100.0);
            let r = ratio(z, act(&g, z));
            if r < best { best = r; arg = z }
        }
    }
    println!("grid of 60200 points: smallest d(z, g z) = {} at z = {}, {} from the axis centre", f6(acosh(1.0 + best)), pt(arg), f6(((arg.0 - 0.5) * (arg.0 - 0.5) + arg.1 * arg.1).sqrt()));
    let mut iso = 0;
    for _ in 0..1000 {                           // every table in SL(2,R) keeps the distance
        let h = rng.sl2();
        let z = (4.0 * rng.rand() - 2.0, 0.1 + 3.0 * rng.rand());
        let w = (4.0 * rng.rand() - 2.0, 0.1 + 3.0 * rng.rand());
        if (dist(act(&h, z), act(&h, w)) - dist(z, w)).abs() < 1e-12 { iso += 1 }
    }
    println!("1000 random tables h and point pairs z, w: d(hz, hw) = d(z, w) to 1e-12 in {} of 1000", iso);
    println!("part 2: the three kinds, sorted by |trace|");
    let (s, e, p): (Mat, Mat, Mat) = ([[0.0, -1.0], [1.0, 0.0]], [[1.0, -1.0], [1.0, 0.0]], [[1.0, 1.0], [0.0, 1.0]]);
    for (name, h) in [("s", s), ("e", e), ("p", p), ("g", g)] {
        println!("{} = {}: trace {:.0}, trace^2 - 4 = {:.0}, {}", name, mat(&h), tr(&h), tr(&h) * tr(&h) - 4.0, kind(&h));
    }
    let mut angles = vec![];
    for (name, h) in [("s", s), ("e", e)] {
        let ([a2, _], [c2, d2]) = (h[0], h[1]);
        let z0 = ((a2 - d2) / (2.0 * c2), (4.0 - tr(&h) * tr(&h)).sqrt() / (2.0 * c2.abs()));
        let ang = (deg(2.0 * (tr(&h).abs() / 2.0).acos()), deg(-2.0 * (c2 * z0.1).atan2(c2 * z0.0 + d2)));
        angles.push(ang);
        println!("{}: fixed point {}, moved by {}; turn 2 arccos(|trace|/2) = {} degrees, derivative angle {}", name, pt(z0), f6(dist(z0, act(&h, z0))), f6(ang.0), f6(ang.1));
    }
    println!("e^3 = {}: three turns of {:.0} degrees make {:.0}", mat(&mul(&mul(&e, &e), &e)), angles[1].0, 3.0 * angles[1].0);
    let moves: Vec<f64> = [1.0, 10.0, 100.0].iter().map(|&y| dist((0.0, y), act(&p, (0.0, y)))).collect();
    let pfix = if p[1][0] == 0.0 { "infinity".to_string() } else { f6((p[0][0] - p[1][1]) / (2.0 * p[1][0])) };
    println!("p fixes only {}; it moves points at height 1, 10, 100 by {}", pfix, moves.iter().map(|&m| f6(m)).collect::<Vec<_>>().join(", "));
    println!("part 3: Iwasawa, g = k a n (slide, then stretch, then turn)");
    let (th, y1, x1, r) = kan(&g);
    println!("Gram-Schmidt: first column length {}, k turns by {} rad = {} degrees", f6((a * a + c * c).sqrt()), f6(th), f6(deg(th)));
    println!("k^T g = [[{}, {}], [{}, {}]]: a = diag({}, {}), n = [[1, {}], [0, 1]]", f6(r[0][0]), f6(r[0][1]), f6(r[1][0].abs()), f6(r[1][1]), f6(r[0][0]), f6(r[1][1]), f6(x1));
    let (ca, cb, cc) = (a * a + c * c, a * b + c * d, b * b + d * d);   // road two: Cholesky of g^T g = n^T a^2 n
    println!("road two, Cholesky: g^T g = [[{:.0}, {:.0}], [{:.0}, {:.0}]] = n^T a^2 n gives a^2 = diag({}, {}), n entry {}; corner {}",
             ca, cb, cb, cc, f6(ca), f6(1.0 / ca), f6(cb / ca), f6(ca * (cb / ca) * (cb / ca) + 1.0 / ca));
    let p1 = act(&[[1.0, x1], [0.0, 1.0]], i0);
    let p2 = act(&diag(y1), p1);
    let p3 = act(&rot(th), p2);
    println!("i -> n -> {} -> a -> {} -> k -> {}; g i directly = {}", pt(p1), pt(p2), pt(p3), pt(orbit[2]));
    println!("cosh d from i: to {} {}, to {} {} (k turns about i)", pt(p2), f6(1.0 + ratio(i0, p2)), pt(p3), f6(1.0 + ratio(i0, p3)));
    let mut nkan = 0;
    for _ in 0..1000 {                           // rebuild h from k a n; compare with Cholesky
        let h = rng.sl2();
        let (th2, y2, x2, _) = kan(&h);
        let back = mul(&mul(&rot(th2), &diag(y2)), &[[1.0, x2], [0.0, 1.0]]);
        let (a2, b2) = (h[0][0] * h[0][0] + h[1][0] * h[1][0], h[0][0] * h[0][1] + h[1][0] * h[1][1]);
        let mut err: f64 = 0.0;
        for i in 0..2 { for j in 0..2 { err = err.max((back[i][j] - h[i][j]).abs()) } }
        if err + (a2 - y2).abs() + (b2 / a2 - x2).abs() < 1e-12 { nkan += 1 }
    }
    println!("1000 random tables h: k a n rebuilds h and matches Cholesky to 1e-12 in {} of 1000", nkan);
    println!("part 4: Cartan, g = k a k' (turn, stretch up the imaginary axis, turn)");
    let (ga, gb, gc) = (a * a + b * b, a * c + b * d, c * c + d * d);   // g g^T, eigen-split by hand
    let (al, yk) = ((2.0 * gb).atan2(ga - gc) / 2.0, (ga + gc + ((ga - gc) * (ga - gc) + 4.0 * gb * gb).sqrt()) / 2.0);
    let kb = mul(&mul(&[[1.0 / yk.sqrt(), 0.0], [0.0, yk.sqrt()]], &rot(-al)), &g);
    let be = kb[1][0].atan2(kb[0][0]);
    println!("g g^T = [[{:.0}, {:.0}], [{:.0}, {:.0}]]: top eigenvalue y = {}, a = diag({}, {})", ga, gb, gb, gc, f6(yk), f6(yk.sqrt()), f6(1.0 / yk.sqrt()));
    println!("first turn {} rad = {} degrees, second turn {} rad; ln y = {}", f6(al), f6(deg(al)), f6(be), f6(yk.ln()));
    println!("road two: cosh d(i, g i) = (a^2 + b^2 + c^2 + d^2)/2 = {}, d = {}", f6((ga + gc) / 2.0), f6(acosh((ga + gc) / 2.0)));
    let mut ncar = 0;
    for _ in 0..1000 {
        let h = rng.sl2();
        let ([hp, hq], [hu, hv]) = (h[0], h[1]);
        let (ah, bh, ch) = (hp * hp + hq * hq, hp * hu + hq * hv, hu * hu + hv * hv);
        let ly = ((ah + ch + ((ah - ch) * (ah - ch) + 4.0 * bh * bh).sqrt()) / 2.0).ln();
        if (ly - dist(i0, act(&h, i0))).abs() < 1e-12 { ncar += 1 }
    }
    println!("1000 random tables h: ln y = d(i, h i) to 1e-12 in {} of 1000", ncar);
    println!("what breaks");
    let neg: Mat = [[-a, -b], [-c, -d]];
    println!("-g: trace {:.0}, so 'trace < 2' calls it elliptic; it sends i to {}, the same map as g", tr(&neg), pt(act(&neg, i0)));
    println!("arccosh({:.0}/2) without the 2: {}, half of the slide {}", t, f6(acosh(t / 2.0)), f6(ell));
    let off = act(&g, (0.0, 2.0));
    println!("measured off the axis: g sends 2i to {}, d(2i, g 2i) = {}, more than {}", pt(off), f6(dist((0.0, 2.0), off)), f6(ell));
    println!("k a n numbers read as g i: {}, but g i = {}, {} away", pt((x1, y1)), pt(orbit[2]), f6(dist((x1, y1), orbit[2])));
    println!("det 2 table [[2, 0], [0, 1]]: raw trace 3 gives {}; trace/sqrt(det) = {} gives {} = ln 2 = d(i, 2i) {}",
             f6(2.0 * acosh(1.5)), f6(3.0 / 2f64.sqrt()), f6(2.0 * acosh(1.5 / 2f64.sqrt())), f6(dist(i0, (0.0, 2.0))));
    let fig: Vec<Pt> = [(zm, 0.0), (zp, 0.0)].iter().chain(orbit.iter()).chain([(0.0, 2.0), off].iter()).copied().collect();
    println!("figure, {}", fig.iter().map(|z| format!("{} {}", f6(z.0), f6(z.1))).collect::<Vec<_>>().join("; "));
    assert!((fw.0 - zp).abs() < 1e-9 && (bw.0 - zm).abs() < 1e-9 && fw.1 < 1e-9);          // iteration against the quadratic
    assert!(steps.iter().all(|s| (s - ell).abs() < 1e-12) && (2.0 * lam.ln() - ell).abs() < 1e-12 && (-mult.ln() - ell).abs() < 1e-12);
    assert!(ell - 1e-12 <= acosh(1.0 + best) && acosh(1.0 + best) < ell + 1e-3);    // grid search against the trace formula
    assert!(iso == 1000 && nkan == 1000 && ncar == 1000);
    assert!(angles.iter().all(|(u, v)| (u + v).abs() < 1e-9) && moves[0] > moves[1] && moves[1] > moves[2] && moves[2] > 0.0);
    assert!((p3.0 - orbit[2].0).abs() < 1e-12 && (p3.1 - orbit[2].1).abs() < 1e-12 && r[1][0].abs() < 1e-12);
    assert!((yk.ln() - steps[1]).abs() < 1e-12 && (acosh((ga + gc) / 2.0) - ell).abs() < 1e-12);
    assert!(kind(&neg) == "hyperbolic" && dist((0.0, 2.0), off) > ell + 0.1);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
part 1: the house example g = [[2, 1], [1, 1]] acting on the upper half-plane
trace 3, det 1, trace^2 - 4 = 5: g is hyperbolic
fixed points from the quadratic: 1.618034 and -0.618034
road two, 40 steps from i: g lands at 1.618034 + 0.000000i, g^-1 at -0.618034 + 0.000000i
orbit of i, n = -1, 0, 1, 2: -0.600000 + 0.200000i; 0.000000 + 1.000000i; 1.500000 + 0.500000i; 1.615385 + 0.076923i
axis: half-circle with centre 0.500000, radius 1.118034; orbit points from the centre: 1.118034, 1.118034, 1.118034, 1.118034
each step along the orbit, by the half-plane distance: 1.924847, 1.924847, 1.924847
translation length: 2 arccosh(3/2) = 1.924847; 2 ln(eigenvalue 2.618034) = 1.924847
cosh d(i, g i) = 3.500000, d = 1.924847; at z+ g stretches by g'(z+) = 0.145898, -ln of it = 1.924847
grid of 60200 points: smallest d(z, g z) = 1.924847 at z = 0.300000 + 1.100000i, 1.118034 from the axis centre
1000 random tables h and point pairs z, w: d(hz, hw) = d(z, w) to 1e-12 in 1000 of 1000
part 2: the three kinds, sorted by |trace|
s = [[0, -1], [1, 0]]: trace 0, trace^2 - 4 = -4, elliptic
e = [[1, -1], [1, 0]]: trace 1, trace^2 - 4 = -3, elliptic
p = [[1, 1], [0, 1]]: trace 2, trace^2 - 4 = 0, parabolic
g = [[2, 1], [1, 1]]: trace 3, trace^2 - 4 = 5, hyperbolic
s: fixed point 0.000000 + 1.000000i, moved by 0.000000; turn 2 arccos(|trace|/2) = 180.000000 degrees, derivative angle -180.000000
e: fixed point 0.500000 + 0.866025i, moved by 0.000000; turn 2 arccos(|trace|/2) = 120.000000 degrees, derivative angle -120.000000
e^3 = [[-1, 0], [0, -1]]: three turns of 120 degrees make 360
p fixes only infinity; it moves points at height 1, 10, 100 by 0.962424, 0.099958, 0.010000
part 3: Iwasawa, g = k a n (slide, then stretch, then turn)
Gram-Schmidt: first column length 2.236068, k turns by 0.463648 rad = 26.565051 degrees
k^T g = [[2.236068, 1.341641], [0.000000, 0.447214]]: a = diag(2.236068, 0.447214), n = [[1, 0.600000], [0, 1]]
road two, Cholesky: g^T g = [[5, 3], [3, 2]] = n^T a^2 n gives a^2 = diag(5.000000, 0.200000), n entry 0.600000; corner 2.000000
i -> n -> 0.600000 + 1.000000i -> a -> 3.000000 + 5.000000i -> k -> 1.500000 + 0.500000i; g i directly = 1.500000 + 0.500000i
cosh d from i: to 3.000000 + 5.000000i 3.500000, to 1.500000 + 0.500000i 3.500000 (k turns about i)
1000 random tables h: k a n rebuilds h and matches Cholesky to 1e-12 in 1000 of 1000
part 4: Cartan, g = k a k' (turn, stretch up the imaginary axis, turn)
g g^T = [[5, 3], [3, 2]]: top eigenvalue y = 6.854102, a = diag(2.618034, 0.381966)
first turn 0.553574 rad = 31.717474 degrees, second turn -0.553574 rad; ln y = 1.924847
road two: cosh d(i, g i) = (a^2 + b^2 + c^2 + d^2)/2 = 3.500000, d = 1.924847
1000 random tables h: ln y = d(i, h i) to 1e-12 in 1000 of 1000
what breaks
-g: trace -3, so 'trace < 2' calls it elliptic; it sends i to 1.500000 + 0.500000i, the same map as g
arccosh(3/2) without the 2: 0.962424, half of the slide 1.924847
measured off the axis: g sends 2i to 1.800000 + 0.400000i, d(2i, g 2i) = 2.212726, more than 1.924847
k a n numbers read as g i: 0.600000 + 5.000000i, but g i = 1.500000 + 0.500000i, 2.334778 away
det 2 table [[2, 0], [0, 1]]: raw trace 3 gives 1.924847; trace/sqrt(det) = 2.121320 gives 0.693147 = ln 2 = d(i, 2i) 0.693147
figure, -0.618034 0.000000; 1.618034 0.000000; -0.600000 0.200000; 0.000000 1.000000; 1.500000 0.500000; 1.615385 0.076923; 0.000000 2.000000; 1.800000 0.400000
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves distance keeping, the sorting by trace and both splittings, for every table in SL(2, ℝ).

- Take a table $`g`$ in SL(2, ℝ) and two points $`z`$, $`w`$. Then $`d(g \cdot z, g \cdot w) = d(z, w)`$.
- Suppose $`\lvert\mathrm{tr}\, g\rvert < 2`$. Then $`g`$ fixes exactly one point of the half-plane, as a rotation does.
- Suppose $`\lvert\mathrm{tr}\, g\rvert = 2`$ and $`g \ne \pm I`$. Then $`g`$ fixes no point, yet moves some points by less than any amount you choose.
- Suppose $`\lvert\mathrm{tr}\, g\rvert > 2`$. Then $`g`$ moves every point at least $`2\,\mathrm{arccosh}(\lvert\mathrm{tr}\, g\rvert/2)`$, and some point exactly that much.
- Take any table $`g`$ in SL(2, ℝ). Then $`g = k_\theta\, a_y\, n_x`$ for exactly one rotation table, one $`y > 0`$ and one $`x`$.
- Take any table $`g`$ in SL(2, ℝ). Then $`g = k_\alpha\, a_y\, k_\beta`$ with $`y \ge 1`$, and $`\ln y = d(i, g \cdot i)`$.
- Take $`g`$ = `[[a, b], [c, d]]` in SL(2, ℝ). Then $`\cosh d(i, g \cdot i) = (a^2 + b^2 + c^2 + d^2)/2`$.
- Take $`g`$ = `[[2, 1], [1, 1]]`. Then $`g \cdot i = 1.5 + 0.5i`$, $`\cosh d(i, g \cdot i) = 3.5`$, and Iwasawa gives $`y = 5`$ and $`x = 0.6`$.

The fixed-point formula, the turn angles, the random-table counts and every printed decimal are left to the Python and Rust checks.

```lean
-- SL(2, R) and the hyperbolic plane: SL(2, R) moves the upper half-plane by distance-keeping Mobius maps, the size of the trace sorts each element into a rotation, a shear or a stretch that slides by 2 arcosh(|trace|/2), and every element splits uniquely as rotation times stretch times shear (Iwasawa) and as rotation, stretch, rotation (Cartan).
import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
import Mathlib.Analysis.Complex.UpperHalfPlane.FixedPoints
import Mathlib.Analysis.SpecialFunctions.Arcosh
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum

open UpperHalfPlane Matrix
open scoped MatrixGroups

lemma sl2_det_entries (g : SL(2, ℝ)) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.det_coe
  rwa [Matrix.det_fin_two] at this

lemma sl2_coe_smul (g : SL(2, ℝ)) (z : ℍ) :
    ((g • z : ℍ) : ℂ) = (g 0 0 * z + g 0 1) / (g 1 0 * z + g 1 1) := by
  simpa using coe_specialLinearGroup_apply g z

lemma sl2_denom_ne_zero (g : SL(2, ℝ)) (z : ℍ) : ((g 1 0 : ℂ) * z + g 1 1) ≠ 0 := by
  intro h
  have him := congrArg Complex.im h
  have hre := congrArg Complex.re h
  simp at him hre
  have hy := z.im_pos
  have hdet := sl2_det_entries g
  have hc : g 1 0 = 0 := by
    rcases him with h | h
    · exact h
    · linarith
  rw [hc] at hre hdet
  simp at hre
  rw [hre] at hdet
  simp at hdet

lemma sl2_normSq_denom (g : SL(2, ℝ)) (z : ℍ) :
    Complex.normSq ((g 1 0 : ℂ) * z + g 1 1) = (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 := by
  rw [Complex.normSq_apply]
  simp
  ring

lemma sl2_N_pos (g : SL(2, ℝ)) (z : ℍ) :
    0 < (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 := by
  rw [← sl2_normSq_denom]
  exact Complex.normSq_pos.mpr (sl2_denom_ne_zero g z)

lemma sl2_im_smul (g : SL(2, ℝ)) (z : ℍ) :
    (g • z).im = z.im / ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) := by
  have hdet := sl2_det_entries g
  rw [← coe_im, sl2_coe_smul, Complex.div_im, sl2_normSq_denom, ← sub_div]
  congr 1
  simp
  linear_combination (z.im) * hdet

lemma sl2_cosh_dist_smul (g : SL(2, ℝ)) (z : ℍ) :
    Real.cosh (dist z (g • z)) = (g 0 0 + g 1 1) ^ 2 / 2 - 1 +
      (g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1) ^ 2 / (2 * z.im ^ 2) := by
  have hdet := sl2_det_entries g
  have hD := sl2_denom_ne_zero g z
  have hN := (sl2_N_pos g z).ne'
  have hy := z.im_pos
  have h1 : (z : ℂ) - ↑(g • z) =
      (g 1 0 * (z : ℂ) ^ 2 + (g 1 1 - g 0 0) * z - g 0 1) / (g 1 0 * z + g 1 1) := by
    rw [sl2_coe_smul, eq_div_iff hD, sub_mul, div_mul_cancel₀ _ hD]
    ring
  rw [cosh_dist, sl2_im_smul, Complex.dist_eq, h1, norm_div, div_pow, Complex.sq_norm,
    Complex.sq_norm, sl2_normSq_denom, Complex.normSq_apply]
  simp [pow_two]
  have key : (g 1 0 * (z.re * z.re - z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) *
        (g 1 0 * (z.re * z.re - z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) +
      (g 1 0 * (z.re * z.im + z.im * z.re) + (g 1 1 - g 0 0) * z.im) *
        (g 1 0 * (z.re * z.im + z.im * z.re) + (g 1 1 - g 0 0) * z.im) =
      (g 1 0 * (z.re * z.re + z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) *
        (g 1 0 * (z.re * z.re + z.im * z.im) + (g 1 1 - g 0 0) * z.re - g 0 1) +
      ((g 0 0 + g 1 1) * (g 0 0 + g 1 1) - 4) * (z.im * z.im) := by
    linear_combination (-4 * z.im * z.im) * hdet
  have hN' : (g 1 0 * z.re + g 1 1) * (g 1 0 * z.re + g 1 1) + g 1 0 * z.im * (g 1 0 * z.im) ≠ 0 := by
    simpa [pow_two] using hN
  rw [key]
  generalize (g 1 0 * z.re + g 1 1) * (g 1 0 * z.re + g 1 1) + g 1 0 * z.im * (g 1 0 * z.im) = N at hN' ⊢
  have hy' := hy.ne'
  field_simp
  ring

lemma sl2_fixed_eqs (g : SL(2, ℝ)) (z : ℍ) (h : g • z = z) :
    g 1 0 * (z.re ^ 2 - z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1 = 0 ∧
      2 * g 1 0 * z.re + g 1 1 - g 0 0 = 0 := by
  have hD := sl2_denom_ne_zero g z
  have h' : ((g • z : ℍ) : ℂ) = z := by rw [h]
  rw [sl2_coe_smul, div_eq_iff hD] at h'
  have hre := congrArg Complex.re h'
  have him := congrArg Complex.im h'
  simp at hre him
  have hy := z.im_pos
  constructor
  · linear_combination -hre
  · have : (2 * g 1 0 * z.re + g 1 1 - g 0 0) * z.im = 0 := by linear_combination -him
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h hy.ne'


lemma sl2_elliptic_part (g : SL(2, ℝ)) : (|g 0 0 + g 1 1| < 2 → ∃! z : ℍ, g • z = z) := by
  intro ht
  have hdet := sl2_det_entries g
  have hpos : 0 < (Matrix.SpecialLinearGroup.mapGL ℝ g : GL (Fin 2) ℝ).val.det := by
    simp [Matrix.SpecialLinearGroup.mapGL_coe_matrix]
  have hell : (Matrix.SpecialLinearGroup.mapGL ℝ g : GL (Fin 2) ℝ).IsElliptic := by
    have h2 : (g 0 0 + g 1 1) ^ 2 < 4 := by
      have := abs_lt.mp ht
      nlinarith
    simp [Matrix.GeneralLinearGroup.IsElliptic, Matrix.IsElliptic, Matrix.discr_fin_two,
      Matrix.trace_fin_two, Matrix.SpecialLinearGroup.mapGL_coe_matrix]
    linarith
  have key := fun z => UpperHalfPlane.gl_smul_eq_self_iff_eq_fixedPt (z := z) hpos hell
  exact ⟨_, (key _).mpr rfl, fun z hz => (key z).mp hz⟩

lemma sl2_dist_lt_of_cosh (z w : ℍ) (ε : ℝ) (hε : 0 < ε) (h : Real.cosh (dist z w) < Real.cosh ε) :
    dist z w < ε := by
  rw [Real.cosh_lt_cosh, abs_of_nonneg dist_nonneg, abs_of_pos hε] at h
  exact h

lemma sl2_parabolic_part (g : SL(2, ℝ)) : (|g 0 0 + g 1 1| = 2 → g ≠ 1 → g ≠ -1 →
      (∀ z : ℍ, g • z ≠ z) ∧ ∀ ε : ℝ, 0 < ε → ∃ z : ℍ, dist z (g • z) < ε) := by
  intro ht h1 hm1
  have hdet := sl2_det_entries g
  have ht2 : (g 0 0 + g 1 1) ^ 2 = 4 := by
    rw [← sq_abs, ht]; norm_num
  constructor
  · intro z hz
    obtain ⟨hre, him⟩ := sl2_fixed_eqs g z hz
    have hy := z.im_pos
    have hc2 : 4 * (g 1 0) ^ 2 * z.im ^ 2 = 0 := by
      linear_combination (-4 * g 1 0) * hre + (2 * g 1 0 * z.re - (g 0 0 - g 1 1)) * him - ht2 + 4 * hdet
    have hc : g 1 0 = 0 := by
      have : g 1 0 ^ 2 * z.im ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h
      · exact absurd (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h) hy.ne'
    have had : g 0 0 = g 1 1 := by rw [hc] at him; linarith
    have hb : g 0 1 = 0 := by rw [hc, had] at hre; linarith
    rw [hc, hb, had] at hdet
    have : g 1 1 = 1 ∨ g 1 1 = -1 := by
      have : (g 1 1 - 1) * (g 1 1 + 1) = 0 := by linear_combination hdet
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    rcases this with h | h
    · apply h1
      ext i j
      fin_cases i <;> fin_cases j <;> simp [hc, hb, had, h]
    · apply hm1
      ext i j
      fin_cases i <;> fin_cases j <;> simp [hc, hb, had, h]
  · intro ε hε
    have hδ : 0 < Real.cosh ε - 1 := by
      have := Real.one_lt_cosh.mpr hε.ne'
      linarith
    set δ := Real.cosh ε - 1 with hδdef
    by_cases hc : g 1 0 = 0
    · have had : g 0 0 = g 1 1 := by
        rw [hc] at hdet
        nlinarith
      set y0 := Real.sqrt ((g 0 1 ^ 2 + 1) / δ) with hy0
      have hy0pos : 0 < y0 := Real.sqrt_pos.mpr (by positivity)
      have hy0sq : y0 ^ 2 = (g 0 1 ^ 2 + 1) / δ := Real.sq_sqrt (by positivity)
      refine ⟨⟨⟨0, y0⟩, hy0pos⟩, sl2_dist_lt_of_cosh _ _ ε hε ?_⟩
      rw [sl2_cosh_dist_smul]
      change (g 0 0 + g 1 1) ^ 2 / 2 - 1 +
        (g 1 0 * (0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * 0 - g 0 1) ^ 2 / (2 * y0 ^ 2) < Real.cosh ε
      rw [ht2, hc, hy0sq]
      have : (0 * (0 ^ 2 + (g 0 1 ^ 2 + 1) / δ) + (g 1 1 - g 0 0) * 0 - g 0 1) ^ 2 /
          (2 * ((g 0 1 ^ 2 + 1) / δ)) = δ * (g 0 1 ^ 2 / (2 * (g 0 1 ^ 2 + 1))) := by
        field_simp
        ring
      rw [this]
      have : g 0 1 ^ 2 / (2 * (g 0 1 ^ 2 + 1)) < 1 := by
        rw [div_lt_one (by positivity)]; nlinarith
      nlinarith
    · set x0 := (g 0 0 - g 1 1) / (2 * g 1 0) with hx0
      set y0 := Real.sqrt δ / |g 1 0| with hy0
      have hcabs : 0 < |g 1 0| := abs_pos.mpr hc
      have hy0pos : 0 < y0 := div_pos (Real.sqrt_pos.mpr hδ) hcabs
      have hy0sq : g 1 0 ^ 2 * y0 ^ 2 = δ := by
        rw [hy0, div_pow, Real.sq_sqrt hδ.le, sq_abs]
        field_simp
      refine ⟨⟨⟨x0, y0⟩, hy0pos⟩, sl2_dist_lt_of_cosh _ _ ε hε ?_⟩
      rw [sl2_cosh_dist_smul]
      change (g 0 0 + g 1 1) ^ 2 / 2 - 1 +
        (g 1 0 * (x0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * x0 - g 0 1) ^ 2 / (2 * y0 ^ 2) < Real.cosh ε
      have hf : g 1 0 * (x0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * x0 - g 0 1 = g 1 0 * y0 ^ 2 := by
        rw [hx0]
        field_simp
        linear_combination -ht2 + 4 * hdet
      rw [hf, ht2]
      have : (g 1 0 * y0 ^ 2) ^ 2 / (2 * y0 ^ 2) = δ / 2 := by
        rw [← hy0sq]
        field_simp
      rw [this]
      linarith

lemma sl2_hyperbolic_part (g : SL(2, ℝ)) : (2 < |g 0 0 + g 1 1| →
      IsLeast (Set.range fun z : ℍ => dist z (g • z)) (2 * Real.arcosh (|g 0 0 + g 1 1| / 2))) := by
  intro ht
  have hdet := sl2_det_entries g
  set T := |g 0 0 + g 1 1| / 2 with hT
  have hT1 : 1 ≤ T := by rw [hT]; linarith
  have hcoshT : Real.cosh (2 * Real.arcosh T) = (g 0 0 + g 1 1) ^ 2 / 2 - 1 := by
    rw [Real.cosh_two_mul, Real.sinh_sq, Real.cosh_arcosh hT1, hT, div_pow, sq_abs]
    ring
  have hnn : 0 ≤ 2 * Real.arcosh T := by
    have := Real.arcosh_nonneg hT1
    linarith
  have hD : 0 < (g 0 0 + g 1 1) ^ 2 - 4 := by
    have : (2 : ℝ) ^ 2 < |g 0 0 + g 1 1| ^ 2 := by
      apply pow_lt_pow_left₀ ht (by norm_num) (by norm_num)
    rw [sq_abs] at this
    linarith
  constructor
  · -- a point on the axis
    have hex : ∃ z : ℍ, g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1 = 0 := by
      by_cases hc : g 1 0 = 0
      · have had : g 1 1 - g 0 0 ≠ 0 := by
          intro h
          have h' : g 0 0 = g 1 1 := by linarith
          rw [hc, h'] at hdet
          rw [h'] at hD
          nlinarith
        refine ⟨⟨⟨g 0 1 / (g 1 1 - g 0 0), 1⟩, one_pos⟩, ?_⟩
        change g 1 0 * ((g 0 1 / (g 1 1 - g 0 0)) ^ 2 + 1 ^ 2) +
          (g 1 1 - g 0 0) * (g 0 1 / (g 1 1 - g 0 0)) - g 0 1 = 0
        rw [hc]
        field_simp
        ring
      · set x0 := (g 0 0 - g 1 1) / (2 * g 1 0) with hx0
        set y0 := Real.sqrt ((g 0 0 + g 1 1) ^ 2 - 4) / (2 * |g 1 0|) with hy0
        have hcabs : 0 < |g 1 0| := abs_pos.mpr hc
        have hy0pos : 0 < y0 := div_pos (Real.sqrt_pos.mpr hD) (by positivity)
        have hy0sq : 4 * g 1 0 ^ 2 * y0 ^ 2 = (g 0 0 + g 1 1) ^ 2 - 4 := by
          rw [hy0, div_pow, Real.sq_sqrt hD.le, mul_pow, sq_abs]
          field_simp
          norm_num
        refine ⟨⟨⟨x0, y0⟩, hy0pos⟩, ?_⟩
        change g 1 0 * (x0 ^ 2 + y0 ^ 2) + (g 1 1 - g 0 0) * x0 - g 0 1 = 0
        have : g 1 0 * y0 ^ 2 = ((g 0 0 + g 1 1) ^ 2 - 4) / (4 * g 1 0) := by
          field_simp
          linear_combination hy0sq
        rw [mul_add, this, hx0]
        field_simp
        linear_combination 16 * hdet
    obtain ⟨z, hz⟩ := hex
    refine ⟨z, ?_⟩
    have hc : Real.cosh (dist z (g • z)) = Real.cosh (2 * Real.arcosh T) := by
      rw [sl2_cosh_dist_smul, hz, hcoshT]
      simp
    have h1 := (Real.cosh_le_cosh.mp hc.le)
    have h2 := (Real.cosh_le_cosh.mp hc.ge)
    rw [abs_of_nonneg dist_nonneg, abs_of_nonneg hnn] at h1 h2
    exact le_antisymm h1 h2
  · rintro _ ⟨z, rfl⟩
    have hc : Real.cosh (2 * Real.arcosh T) ≤ Real.cosh (dist z (g • z)) := by
      rw [sl2_cosh_dist_smul, hcoshT]
      have : 0 ≤ (g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 1 1 - g 0 0) * z.re - g 0 1) ^ 2 /
          (2 * z.im ^ 2) := by positivity
      linarith
    have h1 := Real.cosh_le_cosh.mp hc
    rwa [abs_of_nonneg dist_nonneg, abs_of_nonneg hnn] at h1

lemma sl2_kan_entries (k s y x : ℝ) :
    !![k, -s; s, k] * !![√y, 0; 0, 1 / √y] * !![1, x; 0, 1] =
      !![k * √y, k * √y * x - s / √y; s * √y, s * √y * x + k / √y] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

lemma sl2_mat_eq_iff (a b c d p q r s : ℝ) :
    !![a, b; c, d] = !![p, q; r, s] ↔ a = p ∧ b = q ∧ c = r ∧ d = s := by
  constructor
  · intro h
    have h1 := congrFun (congrFun h 0) 0
    have h2 := congrFun (congrFun h 0) 1
    have h3 := congrFun (congrFun h 1) 0
    have h4 := congrFun (congrFun h 1) 1
    simp at h1 h2 h3 h4
    exact ⟨h1, h2, h3, h4⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    rfl

lemma sl2_coe_eta (g : SL(2, ℝ)) :
    (g : Matrix (Fin 2) (Fin 2) ℝ) = !![g 0 0, g 0 1; g 1 0, g 1 1] :=
  Matrix.eta_fin_two _

lemma iwasawa_aux (a b c d : ℝ) (hdet : a * d - b * c = 1) :
    ∃! p : ℝ × ℝ × ℝ × ℝ, p.1 ^ 2 + p.2.1 ^ 2 = 1 ∧ 0 < p.2.2.1 ∧
      !![a, b; c, d] =
        !![p.1, -p.2.1; p.2.1, p.1] * !![√p.2.2.1, 0; 0, 1 / √p.2.2.1] * !![1, p.2.2.2; 0, 1] := by
  have hy : 0 < a ^ 2 + c ^ 2 := by
    by_contra h
    have ha0 : a = 0 := by nlinarith
    have hc0 : c = 0 := by nlinarith
    rw [ha0, hc0] at hdet
    simp at hdet
  obtain ⟨y, hydef⟩ : ∃ y, y = a ^ 2 + c ^ 2 := ⟨_, rfl⟩
  rw [← hydef] at hy
  have hr : 0 < √y := Real.sqrt_pos.mpr hy
  have hr2 : √y ^ 2 = y := Real.sq_sqrt hy.le
  have hr' := hr.ne'
  refine ⟨(a / √y, c / √y, y, (a * b + c * d) / y), ⟨?_, hy, ?_⟩, ?_⟩
  · simp only
    rw [div_pow, div_pow, hr2, ← add_div, ← hydef, div_self hy.ne']
  · simp only
    rw [sl2_kan_entries, sl2_mat_eq_iff]
    refine ⟨?_, ?_, ?_, ?_⟩
    · field_simp
    · field_simp
      rw [hr2, hydef]
      linear_combination (-c * (a ^ 2 + c ^ 2)) * hdet
    · field_simp
    · field_simp
      rw [hr2, hydef]
      linear_combination (a * (a ^ 2 + c ^ 2)) * hdet
  · rintro ⟨k, s, y', x'⟩ ⟨hks, hy', hM⟩
    simp only at hks hy' hM
    rw [sl2_kan_entries, sl2_mat_eq_iff] at hM
    obtain ⟨h1, h2, h3, h4⟩ := hM
    have hrp : 0 < √y' := Real.sqrt_pos.mpr hy'
    have hr2' : √y' ^ 2 = y' := Real.sq_sqrt hy'.le
    have hyy : y' = y := by
      rw [hydef, h1, h3, mul_pow, mul_pow, hr2']
      linear_combination (-y') * hks
    subst hyy
    have hx : x' = (a * b + c * d) / y' := by
      rw [eq_div_iff hy'.ne', h1, h2, h3, h4]
      field_simp
      rw [hr2']
      linear_combination (-(y' * x')) * hks
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext rfl hx))
    · simp only
      rw [eq_div_iff hrp.ne', h1]
    · simp only
      rw [eq_div_iff hrp.ne', h3]

lemma sl2_kak_entries (c₁ s₁ c₂ s₂ L M : ℝ) :
    !![c₁, -s₁; s₁, c₁] * !![L, 0; 0, M] * !![c₂, -s₂; s₂, c₂] =
      !![c₁ * L * c₂ - s₁ * M * s₂, -(c₁ * L * s₂) - s₁ * M * c₂;
        s₁ * L * c₂ + c₁ * M * s₂, -(s₁ * L * s₂) + c₁ * M * c₂] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

lemma sl2_norm_sq_mk (x y : ℝ) : ‖(⟨x, y⟩ : ℂ)‖ ^ 2 = x ^ 2 + y ^ 2 := by
  rw [Complex.norm_eq_sqrt_sq_add_sq, Real.sq_sqrt (by positivity)]

lemma cartan_aux (a b c d : ℝ) (hdet : a * d - b * c = 1) :
    ∃ c₁ s₁ c₂ s₂ y : ℝ, c₁ ^ 2 + s₁ ^ 2 = 1 ∧ c₂ ^ 2 + s₂ ^ 2 = 1 ∧ 1 ≤ y ∧
      !![a, b; c, d] = !![c₁, -s₁; s₁, c₁] * !![√y, 0; 0, 1 / √y] * !![c₂, -s₂; s₂, c₂] ∧
      (y + y⁻¹) / 2 = (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) / 2 := by
  obtain ⟨u, hu⟩ : ∃ u : ℂ, u = ⟨(a + d) / 2, (c - b) / 2⟩ := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℂ, v = ⟨(a - d) / 2, (b + c) / 2⟩ := ⟨_, rfl⟩
  have hμc : ‖u‖ * Real.cos (Complex.arg u) = (a + d) / 2 := by
    rw [Complex.norm_mul_cos_arg, hu]
  have hμs : ‖u‖ * Real.sin (Complex.arg u) = (c - b) / 2 := by
    rw [Complex.norm_mul_sin_arg, hu]
  have hνc : ‖v‖ * Real.cos (Complex.arg v) = (a - d) / 2 := by
    rw [Complex.norm_mul_cos_arg, hv]
  have hνs : ‖v‖ * Real.sin (Complex.arg v) = (b + c) / 2 := by
    rw [Complex.norm_mul_sin_arg, hv]
  have hμ2 : ‖u‖ ^ 2 = ((a + d) / 2) ^ 2 + ((c - b) / 2) ^ 2 := by rw [hu, sl2_norm_sq_mk]
  have hν2 : ‖v‖ ^ 2 = ((a - d) / 2) ^ 2 + ((b + c) / 2) ^ 2 := by rw [hv, sl2_norm_sq_mk]
  obtain ⟨μ, hμ⟩ : ∃ μ, μ = ‖u‖ := ⟨_, rfl⟩
  obtain ⟨ν, hν⟩ : ∃ ν, ν = ‖v‖ := ⟨_, rfl⟩
  obtain ⟨α, hα⟩ : ∃ α, α = Complex.arg u := ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β, β = Complex.arg v := ⟨_, rfl⟩
  rw [← hμ, ← hα] at hμc hμs
  rw [← hν, ← hβ] at hνc hνs
  rw [← hμ] at hμ2
  rw [← hν] at hν2
  have hμ0 : 0 ≤ μ := hμ ▸ norm_nonneg _
  have hν0 : 0 ≤ ν := hν ▸ norm_nonneg _
  have hμν : μ ^ 2 - ν ^ 2 = 1 := by
    rw [hμ2, hν2]
    linear_combination hdet
  have hμ1 : 1 ≤ μ := by nlinarith
  have hL : 1 ≤ μ + ν := by linarith
  have hsq : √((μ + ν) ^ 2) = μ + ν := Real.sqrt_sq (by linarith)
  have hinv : 1 / (μ + ν) = μ - ν := by
    rw [div_eq_iff (by linarith)]
    linear_combination -hμν
  have hadd : Real.cos ((α + β) / 2) * Real.cos ((α - β) / 2) -
      Real.sin ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.cos α := by
    rw [← Real.cos_add]; congr 1; ring
  have hsub : Real.cos ((α + β) / 2) * Real.cos ((α - β) / 2) +
      Real.sin ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.cos β := by
    rw [← Real.cos_sub]; congr 1; ring
  have hsadd : Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) +
      Real.cos ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.sin α := by
    rw [← Real.sin_add]; congr 1; ring
  have hssub : Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) -
      Real.cos ((α + β) / 2) * Real.sin ((α - β) / 2) = Real.sin β := by
    rw [← Real.sin_sub]; congr 1; ring
  refine ⟨Real.cos ((α + β) / 2), Real.sin ((α + β) / 2), Real.cos ((α - β) / 2),
    Real.sin ((α - β) / 2), (μ + ν) ^ 2, by rw [add_comm]; exact Real.sin_sq_add_cos_sq _,
    by rw [add_comm]; exact Real.sin_sq_add_cos_sq _, by nlinarith, ?_, ?_⟩
  · rw [hsq, hinv, sl2_kak_entries, sl2_mat_eq_iff]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-μ) * hadd + (-ν) * hsub - hμc - hνc
    · linear_combination μ * hsadd - ν * hssub + hμs - hνs
    · linear_combination (-μ) * hsadd + (-ν) * hssub - hμs - hνs
    · linear_combination (-μ) * hadd + ν * hsub - hμc + hνc
  · have h1 : ((μ + ν) ^ 2)⁻¹ = (μ - ν) ^ 2 := by
      rw [← hinv, div_pow, one_pow, one_div]
    rw [h1]
    linear_combination hμ2 + hν2

#print axioms sl2_det_entries
#print axioms sl2_coe_smul
#print axioms sl2_denom_ne_zero
#print axioms sl2_normSq_denom
#print axioms sl2_N_pos
#print axioms sl2_im_smul
#print axioms sl2_cosh_dist_smul
#print axioms sl2_fixed_eqs
#print axioms sl2_elliptic_part
#print axioms sl2_dist_lt_of_cosh
#print axioms sl2_parabolic_part
#print axioms sl2_hyperbolic_part
#print axioms sl2_kan_entries
#print axioms sl2_mat_eq_iff
#print axioms sl2_coe_eta
#print axioms iwasawa_aux
#print axioms sl2_kak_entries
#print axioms sl2_norm_sq_mk
#print axioms cartan_aux

/-- SL(2, ℝ) moves the hyperbolic plane, drawn as the upper half-plane ℍ, by Mobius maps
z ↦ (az + b)/(cz + d) that keep hyperbolic distance; and the size of the trace a + d sorts every
element. Below 2 it is a rotation: it fixes exactly one point of ℍ. Equal to 2, and other than
±I, it is a shear: it fixes no point of ℍ, yet moves some points by as little as we like. Above 2
it is a stretch: the least distance it moves any point is 2 arcosh(|trace|/2), and some point
(any point of its axis) is moved by exactly that much. -/
theorem sl2r_isometry_and_trace_trichotomy (g : SL(2, ℝ)) :
    (∀ z w : ℍ, dist (g • z) (g • w) = dist z w) ∧
    (|g 0 0 + g 1 1| < 2 → ∃! z : ℍ, g • z = z) ∧
    (|g 0 0 + g 1 1| = 2 → g ≠ 1 → g ≠ -1 →
      (∀ z : ℍ, g • z ≠ z) ∧ ∀ ε : ℝ, 0 < ε → ∃ z : ℍ, dist z (g • z) < ε) ∧
    (2 < |g 0 0 + g 1 1| →
      IsLeast (Set.range fun z : ℍ => dist z (g • z)) (2 * Real.arcosh (|g 0 0 + g 1 1| / 2))) := by
  exact ⟨fun z w => dist_smul g z w, sl2_elliptic_part g, sl2_parabolic_part g,
    sl2_hyperbolic_part g⟩

/-- Iwasawa: every g in SL(2, ℝ) splits in exactly one way as a rotation table
[[cos θ, -sin θ], [sin θ, cos θ]] (written with c = cos θ, s = sin θ, c² + s² = 1), times a
stretch diag(√y, 1/√y) with y > 0, times a shear [[1, x], [0, 1]]. -/
theorem iwasawa_rotation_stretch_shear_unique (g : SL(2, ℝ)) :
    ∃! p : ℝ × ℝ × ℝ × ℝ, p.1 ^ 2 + p.2.1 ^ 2 = 1 ∧ 0 < p.2.2.1 ∧
      (g : Matrix (Fin 2) (Fin 2) ℝ) =
        !![p.1, -p.2.1; p.2.1, p.1] * !![√p.2.2.1, 0; 0, 1 / √p.2.2.1] * !![1, p.2.2.2; 0, 1] := by
  rw [sl2_coe_eta]
  exact iwasawa_aux _ _ _ _ (sl2_det_entries g)

/-- Cartan: every g in SL(2, ℝ) is a rotation, times a stretch diag(√y, 1/√y) with y ≥ 1, times
a rotation, and ln y is the hyperbolic distance g moves the point i; that distance d satisfies
cosh d = (a² + b² + c² + d²)/2, half the sum of the squares of the four entries. -/
theorem cartan_rotation_stretch_rotation (g : SL(2, ℝ)) :
    (∃ c₁ s₁ c₂ s₂ y : ℝ, c₁ ^ 2 + s₁ ^ 2 = 1 ∧ c₂ ^ 2 + s₂ ^ 2 = 1 ∧ 1 ≤ y ∧
      (g : Matrix (Fin 2) (Fin 2) ℝ) =
        !![c₁, -s₁; s₁, c₁] * !![√y, 0; 0, 1 / √y] * !![c₂, -s₂; s₂, c₂] ∧
      dist I (g • I) = Real.log y) ∧
    Real.cosh (dist I (g • I)) = (g 0 0 ^ 2 + g 0 1 ^ 2 + g 1 0 ^ 2 + g 1 1 ^ 2) / 2 := by
  have hdet := sl2_det_entries g
  have hcosh : Real.cosh (dist I (g • I)) =
      (g 0 0 ^ 2 + g 0 1 ^ 2 + g 1 0 ^ 2 + g 1 1 ^ 2) / 2 := by
    rw [sl2_cosh_dist_smul, I_re, I_im]
    linear_combination hdet
  refine ⟨?_, hcosh⟩
  obtain ⟨c₁, s₁, c₂, s₂, y, h1, h2, hy, hM, hS⟩ := cartan_aux _ _ _ _ hdet
  refine ⟨c₁, s₁, c₂, s₂, y, h1, h2, hy, by rw [sl2_coe_eta]; exact hM, ?_⟩
  have hc : Real.cosh (dist I (g • I)) = Real.cosh (Real.log y) := by
    rw [hcosh, Real.cosh_log (by linarith), hS]
  have hlog : 0 ≤ Real.log y := Real.log_nonneg hy
  have e1 := Real.cosh_le_cosh.mp hc.le
  have e2 := Real.cosh_le_cosh.mp hc.ge
  rw [abs_of_nonneg dist_nonneg, abs_of_nonneg hlog] at e1 e2
  exact le_antisymm e1 e2

/-! Worked numbers, by hand. -/

-- g = [[2, 1], [1, 1]]: determinant 2 × 1 − 1 × 1 = 1, trace 3, trace² − 4 = 5 > 0 (hyperbolic)
example : (2 : ℤ) * 1 - 1 * 1 = 1 ∧ (2 : ℤ) + 1 = 3 ∧ (3 : ℤ) ^ 2 - 4 = 5 ∧ (0 : ℤ) < 5 := by
  decide

-- the three other examples: s = [[0, -1], [1, 0]] has trace 0, e = [[1, -1], [1, 0]] trace 1,
-- p = [[1, 1], [0, 1]] trace 2; each has determinant 1
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace = 0 ∧
    (!![1, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).trace = 1 ∧
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 2 := by
  norm_num [Matrix.trace_fin_two]

-- three turns of 120 degrees: e³ = −I
example : (!![1, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) ^ 3 = !![-1, 0; 0, -1] := by
  decide

-- g gᵀ = [[5, 3], [3, 2]] and gᵀ g = [[5, 3], [3, 2]]
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) * (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ)ᵀ
    = !![5, 3; 3, 2] := by
  decide

-- g · i = (2i + 1)/(i + 1) = 3/2 + i/2
example : (2 * Complex.I + 1) = (3 / 2 + Complex.I / 2) * (Complex.I + 1) := by
  norm_num [Complex.ext_iff]

-- cosh d(i, g · i) = 1 + ((3/2)² + (1/2)²)/(2 × 1 × 1/2) = 7/2 = (2² + 1² + 1² + 1²)/2
example : (1 : ℚ) + ((3 / 2) ^ 2 + (1 / 2) ^ 2) / (2 * 1 * (1 / 2)) = 7 / 2 ∧
    ((2 : ℚ) ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2) / 2 = 7 / 2 := by
  norm_num

-- Iwasawa numbers: y = 2² + 1² = 5, x = (2 × 1 + 1 × 1)/5 = 3/5;
-- Cholesky corner 5 × (3/5)² + 1/5 = 2
example : (2 : ℚ) ^ 2 + 1 ^ 2 = 5 ∧ ((2 : ℚ) * 1 + 1 * 1) / 5 = 3 / 5 ∧
    (5 : ℚ) * (3 / 5) ^ 2 + 1 / 5 = 2 := by
  norm_num

-- Cholesky: gᵀ g = nᵀ a² n with a² = diag(5, 1/5) and n = [[1, 3/5], [0, 1]]
example : (!![1, 0; 3 / 5, 1] : Matrix (Fin 2) (Fin 2) ℚ) * !![5, 0; 0, 1 / 5] * !![1, 3 / 5; 0, 1]
    = !![5, 3; 3, 2] := by
  norm_num [Matrix.mul_fin_two]

-- the factors move i: shear to 3/5 + i, stretch by 5 to 3 + 5i, turn (2z − 1)/(z + 2) to 3/2 + i/2
example : (5 : ℂ) * (3 / 5 + Complex.I) = 3 + 5 * Complex.I ∧
    (2 * (3 + 5 * Complex.I) - 1) = (3 / 2 + Complex.I / 2) * ((3 + 5 * Complex.I) + 2) := by
  norm_num [Complex.ext_iff]

#print axioms sl2r_isometry_and_trace_trichotomy
#print axioms iwasawa_rotation_stretch_shear_unique
#print axioms cartan_rotation_stretch_rotation
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'sl2_det_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_coe_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_denom_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_normSq_denom' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_N_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_im_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_cosh_dist_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_fixed_eqs' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_elliptic_part' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_dist_lt_of_cosh' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_parabolic_part' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_hyperbolic_part' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_kan_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_mat_eq_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_coe_eta' depends on axioms: [propext, Classical.choice, Quot.sound]
'iwasawa_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_kak_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_norm_sq_mk' depends on axioms: [propext, Classical.choice, Quot.sound]
'cartan_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2r_isometry_and_trace_trichotomy' depends on axioms: [propext, Classical.choice, Quot.sound]
'iwasawa_rotation_stretch_shear_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'cartan_rotation_stretch_rotation' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A table whose axis misses i.** In the line `g, I0 = [[2.0, 1.0], [1.0, 1.0]], (0.0, 1.0)`, change the table to `[[3.0, 1.0], [2.0, 1.0]]`. Guess first: does $`i`$ still move by exactly the slide length? Answer: no. The trace 4 gives a slide of 2.633916, and the eigenvalue, the fixed-point stretch and the grid all agree, but the axis now has centre 0.5 and radius 0.866025, $`i`$ sits off it and moves 2.703576. The assert on the orbit steps stops the run.
> - **Another half turn.** In the line starting `S, E, P =`, change the middle table `[[1.0, -1.0], [1.0, 0.0]]` to `[[1.0, -2.0], [1.0, -1.0]]`. Guess first: where is its fixed point, and how far does it turn? Answer: trace 0, fixed point $`1 + i`$, a turn of 180°. Now $`e^3`$ = `[[-1, 2], [-1, 1]]` is −e, so it is $`e^2`$ that acts as the identity.
> - **A shear about 0 instead of infinity.** In the same line, change the last table `[[1.0, 1.0], [0.0, 1.0]]` to `[[1.0, 0.0], [1.0, 1.0]]`. Guess first: do points high up still barely move? Answer: no. This shear fixes 0, so high points move far: 0.962424, 4.624877 and 9.210540 at heights 1, 10 and 100. The assert that the moves shrink stops the run.

---

## The usual mistake

> [!warning]
> **Measuring a stretch at a convenient point.** The slide length is the *least* distance a hyperbolic element moves any point, and only points on its axis achieve it. The point $`i`$ happens to lie on the axis of $`g`$, so $`d(i, g \cdot i) = 1.924847`$ is right. The point $`2i`$ does not: it moves 2.212726. Find the axis from the fixed points, or use $`2\,\mathrm{arccosh}(\lvert\mathrm{tr}\rvert/2)`$, which needs no point at all.
>
> - **The sign of the trace.** −g has trace −3 yet is the same map as $`g`$.
> - **A missing 2.** arccosh(3/2) = 0.962424 is half the slide.
> - **Determinant not 1.** `[[2, 0], [0, 1]]` has trace 3 but slides by ln 2 = 0.693147.
> - **Factors read in the wrong order.** $`0.6 + 5i`$ is 2.334778 from the true $`g \cdot i = 1.5 + 0.5i`$.

---

## Where you meet it in real life

- **Laser cavities.** A beam bouncing between two curved mirrors follows a determinant 1 ray table per round trip. The cavity holds a steady beam exactly when that table is elliptic; the beam's shape is its fixed point in the upper half-plane (Kogelnik and Li).
- **Particle accelerators.** One lap of a ring is a determinant 1 table acting on a particle's offset and slope. Orbits stay bounded when it is elliptic, and its turn angle μ, with cos μ = tr/2, sets the ring's tune (Courant and Snyder). A hyperbolic lap loses the beam.
- **Chaos on a doughnut.** As the cat map, $`g`$ stretches by λ = 2.618034 per step, so nearby points separate at rate ln 2.618034 = 0.962424. Hyperbolic means chaotic; an elliptic table only turns the picture.
- **Lattices and number theory.** Each half-plane point names the shape of a lattice (a grid of points in the plane), and the whole-number tables SL(2, ℤ) relabel the same grid. The fixed points $`i`$ and $`0.5 + 0.866025i`$ are the square and hexagonal grids.

> **Say it back**
> SL(2, ℝ) moves the upper half-plane by Mobius maps, and every one keeps hyperbolic distance. The rotations are exactly the tables that fix $`i`$, so the plane is SL(2, ℝ)/SO(2). The size of the trace sorts each table: below 2 a rotation about one point, equal to 2 a shear, above 2 a stretch that slides a half-circle by $`2\,\mathrm{arccosh}(\lvert\mathrm{tr}\rvert/2)`$. The cat map `[[2, 1], [1, 1]]` has trace 3 and slides the half-circle from −0.618034 to 1.618034 by 1.924847. Gram-Schmidt splits every table as a rotation times a stretch times a shear, here with stretch 5 and shear 0.6, and a turn-stretch-turn split reads off how far the table moves $`i`$.

---

## What this builds on

- [Group action and homogeneous space](../06-Lie%20Groups/06-homogeneous-spaces-and-group-actions.md): a transitive action makes a space a group divided by a stabiliser, here SL(2, ℝ)/SO(2).
- [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md): the hyperbolic plane $`\mathbb{H}^2`$ as the model space of curvature −1.
- [Lie group](../06-Lie%20Groups/01-lie-groups-and-matrix-groups.md): SL(2, ℝ) and SO(2) as matrix groups, with dimensions 3 and 1.
- [Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md): the upper half-plane, its distance formula and its geodesics, half-circles standing on the real edge.
- [Mobius transformations](../../07-Complex%20analysis/07-Conformal%20Maps%20and%20Harmonic%20Functions/02-mobius-transformations-and-the-point-at-infinity.md): the map $`(az + b)/(cz + d)`$, its fixed points and its composition by matrix product.
- [Schwarz-Pick](../../07-Complex%20analysis/07-Conformal%20Maps%20and%20Harmonic%20Functions/09-schwarz-pick-and-the-hyperbolic-disc.md): the Mobius maps of the disc as its holomorphic isometries.
- [QR](../../16-Numerical%20analysis/03-Numerical%20Linear%20Algebra/05-qr-householder-and-gram-schmidt.md): Gram-Schmidt as a rotation times a triangle, the Iwasawa split for 2 by 2 tables.

## Where this goes next

- [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md): both splits for every semisimple Lie group, with this card's 2 by 2 formulas as the first case.
- [Riemannian symmetric spaces](07-riemannian-symmetric-spaces.md): $`\mathbb{H}^2 = \mathrm{SL}(2, \mathbb{R})/\mathrm{SO}(2)`$ as the first noncompact symmetric space.
- [Unitary representations of SL(2, R)](12-unitary-representations-of-sl2r.md): the irreducible unitary representations of SL(2, ℝ), some built from functions on the half-plane.
- [Howe-Moore for SL(2, R)](13-howe-moore-and-moores-ergodicity-theorem.md): why stretches, the hyperbolic elements, mix any finite-volume quotient.
- [Ratner's theorems in outline](14-ratner-theorems-and-the-oppenheim-conjecture.md): where the orbits of the shears, the parabolic elements, can go on such quotients.

This card sorts single elements, but leaves open what happens when a whole discrete group of them acts, such as SL(2, ℤ): which shapes do its orbits trace, and how evenly do they spread over the plane?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lang, Serge. *SL2(R)*. Graduate Texts in Mathematics 105, Springer, 1985. [Publisher page](https://doi.org/10.1007/978-1-4612-5142-2). The Iwasawa and Cartan splits of SL(2, ℝ) and its action on the upper half-plane.
- Beardon, Alan F. *The Geometry of Discrete Groups*. Graduate Texts in Mathematics 91, Springer, 1983. [Publisher page](https://doi.org/10.1007/978-1-4612-1146-4). Sorting Mobius maps by trace, translation lengths, and the isometries of the hyperbolic plane.
- Iwasawa, Kenkichi. "On some types of topological groups." *Annals of Mathematics* 50 (1949), 507. [DOI](https://doi.org/10.2307/1969548). The decomposition now named after him.
- Kogelnik, Herwig, and Tingye Li. "Laser beams and resonators." *Applied Optics* 5 (1966), 1550. [DOI](https://doi.org/10.1364/AO.5.001550). Ray tables, the Mobius rule for the beam parameter, and the stability condition of a cavity.
- Courant, Ernest D., and Hartland S. Snyder. "Theory of the alternating-gradient synchrotron." *Annals of Physics* 3 (1958), 1–48. [DOI](https://doi.org/10.1016/0003-4916(58)90012-5). Stable particle orbits when the trace of the lap table is below 2 in size.
