# Kleinian and Schottky groups: Mobius maps of the Riemann sphere that pair off disjoint circles generate a free group, and the points they accumulate on form a fractal dust

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Kleinian and Schottky groups

---

## General Overview

Draw four circles of radius 1 on the complex plane, centred at 2, −2, 2i and −2i. No two of them touch. Now take the map $`a(z) = (2z + 3)/(z + 2)`$. It sends the points −1, −3 and −2 + i on the left circle to 1, 3 and 2 + i on the right circle. It sends the left circle's centre −2 to infinity.

So $`a`$ turns the left circle inside out and lays it on the right circle. Everything outside the left circle lands inside the right one. A second map $`b(z) = (2z + 3i)/(-iz + 2)`$ does the same from the bottom circle to the top circle.

Feed any point to long strings of $`a`$, $`b`$ and their undos. Each map pushes the point into one of the four discs, then into a smaller disc inside that, and so on. Different strings never cancel by accident: the group the two maps generate is **free**. The points the maps pile up on form a dust of separate specks, a Cantor set. Its fractal dimension, a size measure that is 0 for a point and 1 for a curve, is about 0.513485.

Groups like this are **Kleinian groups**: discrete groups of Mobius maps, where discrete means no sequence of different elements tends to the identity. They act as symmetries of hyperbolic 3-space, and the dust is the shadow they cast on its boundary sphere. The circle-pairing ones are **Schottky groups**. This pair also keeps the circle $`|z| = \sqrt{3}`$ in place, so it is a Fuchsian group as well, and its dust lies on that circle (Step 2).

**Mobius maps that pair off disjoint circles, each sending the outside of one circle onto the inside of its partner, generate a free Kleinian group, and the nested discs that their words carve out shrink to a Cantor set, the limit set.**

**What kind of fact this is:** definitions (Kleinian group, Schottky group, limit set) and theorems. Proved on this card in Why it works: the circle pairing, freeness by ping-pong, the count $`4 \cdot 3^{n-1}`$ of elements of length n, the nesting of the discs, and the genus-2 quotient surface. Stated with a source and not proved: that Mobius maps are the motions of hyperbolic 3-space, Mostow rigidity, and the hyperbolic structure on the figure-eight knot complement. The dimension 0.513485 is a numerical estimate, settled to six decimals; that such estimates converge to the dimension is Bowen's formula, stated. All of these are global statements about the whole group.

### The picture: three levels of nested discs

<p align="center"><img src="../figures/kleinian-and-schottky-groups.svg" alt="Four black unit circles centred at 2, -2, 2i and -2i. Inside each sit three small blue level-2 discs, and inside those, red level-3 specks, clustering near plus and minus the square root of 3 and plus and minus i times the square root of 3. Drawn to scale." width="420"></p>

To scale, 60 pixels per unit, origin at the centre. Black: the four level-1 discs. Blue: the twelve level-2 discs. Red: the thirty-six level-3 discs, filled; those of radius 0.010 or less are drawn as dots of radius 0.9 pixels, slightly larger than to scale. Every level sits inside the one before, and the specks crowd towards a Cantor set.

---

## The formula

Notation first, in words.

- A **Mobius map** is $`z \mapsto (pz + q)/(rz + s)`$ with complex numbers $`p, q, r, s`$ and $`ps - qr = 1`$ ([Mobius transformations](../../07-Complex%20analysis/07-Conformal%20Maps%20and%20Harmonic%20Functions/02-mobius-transformations-and-the-point-at-infinity.md)). It acts on the **Riemann sphere** $`\hat{\mathbb{C}}`$, the plane plus one point $`\infty`$.
- The matrix $`\begin{pmatrix} p & q \\ r & s \end{pmatrix}`$ and its negative give the same map. The group of these matrices, with $`M`$ and $`-M`$ counted as one, is $`\mathrm{PSL}(2, \mathbb{C})`$.
- A **Kleinian group** is a **discrete** subgroup of $`\mathrm{PSL}(2, \mathbb{C})`$: no sequence of different elements tends to the identity.
- For each generator $`x`$ in $`\{a, A, b, B\}`$ there is an open disc $`D_x`$, where $`A = a^{-1}`$ and $`B = b^{-1}`$ are the undos. Here $`D_a`$, $`D_A`$, $`D_b`$, $`D_B`$ have radius 1 and centres 2, −2, 2i, −2i.
- A **reduced word** is a string of letters with no letter beside its own undo, like $`abAB`$ but not $`aA`$.

The pairing rule, the count and the limit set:

```math
x\big(\hat{\mathbb{C}} \setminus D_{x^{-1}}\big) = \overline{D_x}, \qquad N(n) = 4 \cdot 3^{\,n-1}, \qquad \Lambda = \bigcap_{n \ge 1} \ \bigcup_{|w| = n} D_w, \quad D_{x_1 x_2 \cdots x_n} = x_1 x_2 \cdots x_{n-1}\big(D_{x_n}\big)
```

**Read it aloud:** each generator sends everything outside its undo's disc onto its own closed disc; there are four times three to the n minus one group elements of word length n; and the limit set is what survives in the discs of every level, where a word's disc is its last letter's disc carried by the rest of the word.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`a`$, $`b`$; $`A`$, $`B`$ | the two generators; their undos | $`a`$ = `[[2, 3], [1, 2]]`, $`b`$ = `[[2, 3i], [-i, 2]]` | — |
| $`p, q, r, s`$ | a map's four matrix entries, with $`ps - qr = 1`$ | for $`a`$: 2, 3, 1, 2 | — |
| $`z`$, $`\hat{\mathbb{C}}`$, $`\infty`$ | a point; the Riemann sphere; its extra point | $`a(-2) = \infty`$, $`a(\infty) = 2`$ | — |
| $`\mathrm{PSL}(2, \mathbb{C})`$, $`\Gamma`$; $`\mathbb{H}^3`$, $`t`$ | all Mobius maps; the group the generators build; hyperbolic 3-space and its height | $`\Gamma = \langle a, b \rangle`$, free on two letters | — |
| $`D_x`$, $`\overline{D_x}`$, $`E_x`$ | the open disc of letter $`x`$; with its rim; the outside of the undo's disc | $`D_a`$: centre 2, radius 1 | bigger discs touch, ping-pong fails |
| $`w`$, $`n`$, $`D_w`$; $`c, \rho \to c', \rho'`$ | a reduced word, its length, its nested disc; a disc's centre and radius, before and after a map | $`D_{aa}`$: centre 1.733, radius 0.067 | discs shrink fast |
| $`N(n)`$ | group elements of word length exactly n | 8,748 at $`n = 8`$ | multiplies by 3 |
| $`\Lambda`$, $`\Omega`$ | the limit set, where orbits pile up; the rest of the sphere, where the group acts tamely | a Cantor set on $`\lvert z\rvert = \sqrt{3}`$ | — |
| $`\lambda`$ | a fixed point's multiplier, the map's stretch there | 0.071797 at $`\sqrt{3}`$ for $`a`$ | nearer 1: slower shrinking |
| $`\delta`$, $`s`$ | the limit set's dimension estimate; the trial power | 0.513485 | bigger discs: larger |
| $`\chi`$, genus; $`S`$, $`T`$, $`I`$ | Euler characteristic, number of handles; the modular group's generators and the identity matrix | −2, genus 2; $`S^2 = -I`$ | — |
| $`x, y, \omega, W`$; $`L(\theta)`$, $`k`$ | the figure-eight matrices, a cube root of 1, a word in them; the Lobachevsky function and its series index | $`3L(\pi/3) = 1.014941606`$ | — |

### When it holds

- **The discs are disjoint.** The proof needs room between the discs. The modular group's generators S and T pair sides that touch, and $`S^2 = -I`$: a word of length 2 acts as the identity, so that group is not free.
- **Each map sends the outside onto the inside.** A map that sends a circle onto another, but the inside to the inside, does not play ping-pong.
- **Words are reduced.** The count $`4 \cdot 3^{n-1}`$ counts reduced words. All strings of length 8 number 65,536.
- **Discrete is a real condition.** A group of Mobius maps can be free and still not discrete. The circle pairing gives discreteness too: every non-identity element moves 0 into some disc, a fixed distance away.

---

## Why it works

### Step 0: squeeze into a disc, and you can never come back

Each generator takes the whole sphere, minus one disc, and squeezes it into another disc. Apply a word, letter by letter, from the right. Each letter pushes the point into its own disc. So the whole word lands the point in its first letter's disc.

A point that starts outside all four discs is therefore moved by every non-empty word. No word acts as the identity, and the group is free. Repeating the squeeze makes nested discs, and their sizes shrink geometrically. What survives at every level is a dust.

### Step 1: Kleinian groups are the motions of hyperbolic 3-space

**Hyperbolic 3-space** $`\mathbb{H}^3`$ is the half-space of points $`(z, t)`$ with $`z`$ complex and height $`t > 0`$, with length element $`|d(z, t)|/t`$. It is the three-dimensional cousin of the half-plane $`\mathbb{H}^2`$ in [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md). Its boundary at infinity is the Riemann sphere.

Every Mobius map of the sphere extends to a unique isometry of $`\mathbb{H}^3`$ that keeps orientation, and every such isometry arises this way. This is stated here, with Marden as the source. So $`\mathrm{PSL}(2, \mathbb{C})`$ is the motion group of $`\mathbb{H}^3`$, exactly as $`\mathrm{PSL}(2, \mathbb{R})`$ is for $`\mathbb{H}^2`$.

A Kleinian group is a discrete group of these motions. [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md) are the special case that keeps a round disc or half-plane in place. Discreteness means the group tiles $`\mathbb{H}^3`$ by copies of one region. The quotient $`\mathbb{H}^3/\Gamma`$ is a hyperbolic 3-manifold when $`\Gamma`$ has no element of finite order, as for Schottky groups. Otherwise it is an **orbifold** with **cone lines**, axes it folds round like a cone: the 3-dimensional cousins of the cone points of Fuchsian groups. For example $`S`$ = `[[0, -1], [1, 0]]` has order 2 as a map and fixes the hyperbolic line from $`i`$ to $`-i`$.

### Step 2: a pairs the left circle with the right one

The matrix of $`a`$ is `[[2, 3], [1, 2]]`. Its determinant is $`2 \times 2 - 3 \times 1 = 1`$.

- **Three rim points.** $`a(-1) = 1/1 = 1`$. $`a(-3) = -3/-1 = 3`$. $`a(-2 + i) = (-1 + 2i)/i = 2 + i`$. A Mobius map sends circles to circles, and three points fix a circle. So $`a`$ carries the circle $`|z + 2| = 1`$ onto $`|z - 2| = 1`$.
- **Which side goes where.** The centre −2 makes the bottom $`z + 2`$ zero, so $`a(-2) = \infty`$. The inside of the left circle goes to the side holding $`\infty`$: the outside of the right circle.
- **So the outside goes inside.** The outside of the left circle holds $`\infty`$, and $`a(\infty) = 2/1 = 2`$, the right centre. So the outside of $`D_A`$ lands on $`D_a`$.

For $`b`$ = `[[2, 3i], [-i, 2]]` the determinant is $`4 - (3i)(-i) = 4 - 3 = 1`$. It sends −i, −3i and 1 − 2i to i, 3i and 1 + 2i, sends −2i to $`\infty`$, and $`\infty`$ to $`2/(-i) = 2i`$.

The four discs are disjoint: the centres 2 and 2i are $`2\sqrt{2}`$ apart, more than the 2 that two unit discs need. Both maps have trace 4. A trace that is real and bigger than 2 in size makes a map **loxodromic**: it has one attracting and one repelling fixed point.

**This Schottky group is also Fuchsian.** Each circle meets the circle $`|z| = \sqrt{3}`$ at right angles, since $`2^2 = 3 + 1^2`$. On that circle $`|2z + 3|^2 = 21 + 12\,\mathrm{Re}\, z = 3\,|z + 2|^2`$, with $`\mathrm{Re}\, z`$ the real part, so $`|a(z)|^2 = 3`$; $`b`$ works the same way with the imaginary part. So $`\langle a, b \rangle`$ keeps the disc $`|z| < \sqrt{3}`$ in place, and its limit set lies on the circle; the code checks every disc up to level 8. Maps that keep a disc have real traces, so a Schottky group with a trace that is not real is Kleinian and not Fuchsian. The last experiment in Try changing builds one.

### Step 3: ping-pong proves the group is free

[Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) proves the ping-pong lemma for two real matrices acting on vectors. The same lemma works with discs on the sphere.

Take a non-empty reduced word $`w = x_1 x_2 \cdots x_n`$ and the start point 0, outside all four discs. The last letter $`x_n`$ sends 0 into $`D_{x_n}`$. The next letter $`x_{n-1}`$ is not the undo of $`x_n`$, so $`D_{x_n}`$ lies outside $`D_{x_{n-1}^{-1}}`$. So $`x_{n-1}`$ sends the point into $`D_{x_{n-1}}`$. The bounce repeats, and $`w(0)`$ lands in $`D_{x_1}`$.

The point 0 is not in $`D_{x_1}`$, so $`w(0) \neq 0`$ and $`w`$ is not the identity. Two different reduced words $`u`$ and $`v`$ give different maps, since $`u v^{-1}`$ reduces to a non-empty word. So $`\Gamma`$ is the free group $`F_2`$.

The code checks all 1,456 reduced words of length 1 to 6. For example $`abAB(0) = 1.706358 + 0.291329i`$, inside $`D_a`$. That word is the commutator, the word that measures how far $`a`$ and $`b`$ fail to commute.

<details>
<summary>Detailed proof: why the bounce never escapes</summary>

Write $`E_x = \hat{\mathbb{C}} \setminus D_{x^{-1}}`$ for the outside of the undo's disc. The pairing rule says $`x(E_x) = \overline{D_x}`$.

One step is special to discs. The closed discs are disjoint, so when $`x_n \neq x_{n-1}^{-1}`$ the closed disc $`\overline{D_{x_n}}`$ lies inside $`E_{x_{n-1}}`$: wherever one letter lands the point, the next letter can take it. With that step, the bounce is the ping-pong argument of [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md), with the discs of $`a`$ and $`A`$ as its region $`P`$ and those of $`b`$ and $`B`$ as $`Q`$. Applied letter by letter, it puts $`w(z)`$ in $`\overline{D_{x_1}}`$ for every $`z`$ in $`E_{x_n}`$.

The point 0 lies in every $`E_x`$ and in no closed disc. So $`w(0) \neq 0`$ for every non-empty reduced word.

Discreteness follows the same way. Every element other than the identity sends 0 into one of the four closed discs, at distance at least 1 from 0. A sequence of different elements tending to the identity would move 0 less and less. So none exists.

</details>

### Step 4: counting the elements

The first letter of a reduced word has 4 choices. Each later letter has 3, since it may not undo the one before. So there are $`N(n) = 4 \cdot 3^{n-1}`$ reduced words of length n, and by Step 3 as many different maps.

The code does not trust the words. It multiplies the exact matrices, whose entries are whole complex numbers, and keeps each new map once, up to sign. The counts for $`n = 1`$ to 8 come out 4, 12, 36, 108, 324, 972, 2,916, 8,748: the formula exactly.

This is the exponential growth of [Growth of groups](07-growth-of-groups.md), with rate 3. A free group is the simplest case of [Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md). Its Cayley graph, one point per element with an edge for each letter ([Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md)), is the 4-branch tree.

### Step 5: the nested discs shrink to a Cantor set

Each disc of level $`n`$ holds three discs of level $`n + 1`$, one for each letter that may come next. The images are discs again, because the map's pole (the point it sends to $`\infty`$) lies outside. The code finds each one from the exact circle-image formula, for a map of determinant 1:

```math
x\big(\{|z - c| < \rho\}\big) = \Big\{\, |z - c'| < \rho' \,\Big\}, \qquad \rho' = \frac{\rho}{\big|\, |rc + s|^2 - |r|^2 \rho^2 \,\big|}
```

**Read it aloud:** the map sends the disc of centre c and radius rho to another disc. The new radius is rho divided by the gap between $`|rc + s|^2`$ and $`|r|^2 \rho^2`$. The code computes the new centre $`c'`$ from the same terms.

For $`a`$ acting on $`D_a`$: $`c = 2`$, $`\rho = 1`$, $`rc + s = 4`$, so $`\rho' = 1/(16 - 1) = 0.066667`$. That is $`D_{aa}`$, the smallest disc of level 2.

| Level | Discs | Largest radius | Smallest radius |
| --- | ---: | ---: | ---: |
| 1 | 4 | 1.000000e+00 | 1.000000e+00 |
| 2 | 12 | 1.428571e-01 | 6.666667e-02 |
| 3 | 36 | 2.439024e-02 | 4.784689e-03 |
| 4 | 108 | 4.184100e-03 | 3.435246e-04 |
| 8 | 8,748 | 3.625724e-06 | 9.128037e-09 |

Every disc lies inside its parent, and the discs of each level up to 4 are pairwise disjoint. The radii shrink geometrically. The limit set $`\Lambda`$ is the intersection of all levels: a Cantor set, closed, with no isolated points, and totally disconnected: its only connected pieces are single points. Here it lies on the circle $`|z| = \sqrt{3}`$ of Step 2.

**Why it is the limit set.** Pick any point and any infinite reduced word. The point's images under longer and longer beginnings of the word fall into nested discs. They converge to the one point those discs share. So every orbit piles up on $`\Lambda`$, and nowhere else.

### Step 6: fixed points and multipliers, the link to Julia sets

The fixed points of $`a`$ solve $`z = (2z + 3)/(z + 2)`$, that is $`z^2 = 3`$: $`z = \pm 1.732051`$. The **multiplier** $`\lambda`$ is the derivative there, $`a'(z) = 1/(z + 2)^2`$.

- At $`+\sqrt{3}`$: $`\lambda = 1/(2 + \sqrt{3})^2 = 0.071797`$. Points near it are pulled in: it **attracts**.
- At $`-\sqrt{3}`$: $`\lambda = 13.928203`$. Points near it are pushed away: it **repels**.

This is the language of [Attracting and repelling cycles](../../07-Complex%20analysis/11-Complex%20Dynamics/02-multipliers-and-the-fatou-and-julia-sets.md). The smallest disc at each level is $`D_{aa \cdots a}`$, crowding onto $`\sqrt{3}`$. From level 7 to level 8 its radius is multiplied by 0.071797, matching the multiplier.

Every **cyclically reduced** word, whose first letter does not undo its last, has its attracting fixed point inside its own disc $`D_w`$. The code finds all of them up to length 5: 4, 12, 28, 84, 244, matching the count $`3^n + 2 + (-1)^n`$. The fixed point of $`ab`$ is $`1.718246 + 0.218246i`$; of $`b`$, $`1.732051i`$. These fixed points lie dense in $`\Lambda`$.

**Sullivan's dictionary.** Kleinian groups and the iteration of one rational map run in parallel. The limit set $`\Lambda`$ plays the part of the Julia set, and its complement $`\Omega`$ the part of the Fatou set. A loxodromic element plays a repelling cycle, and the multiplier measures both. Theorems often cross from one side to the other.

### Step 7: how big is the dust?

The level-n discs cover $`\Lambda`$. Raise each radius to a power $`s`$ and add. (This $`s`$ is a trial power, not the matrix entry.) From one level to the next the sum changes by a nearly fixed factor, which falls as $`s`$ grows. The dimension $`\delta`$ is the $`s`$ where that factor is exactly 1. This is Bowen's formula, stated here and not proved; McMullen (1998) built a fast algorithm for the dimension on it. The code finds the $`s`$ that makes the level-n and level-(n + 1) sums equal. That $`s`$ is an estimate, and it converges to $`\delta`$ as the levels deepen.

From levels (4, 5) it gets 0.513488; from (5, 6), (6, 7) and (7, 8) it gets 0.513485. So $`\delta \approx 0.513485`$: more than a point's 0, less than a curve's 1. The limit set is dust, not a curve. It has no area.

### Step 8: the quotient is a genus-2 surface

The group acts tamely on $`\Omega`$. A **fundamental domain**, one region that meets each orbit once, is the sphere minus the four open discs. Steps 3 and 5 show why. That region lies in every $`E_x`$, so every element other than the identity carries it into one of the four closed discs, and two copies of it meet at most along a rim. And every point of $`\Omega`$ lies in some copy. A point in no copy lies in some disc $`D_x`$; pulling it back by $`x`$ and repeating puts it in a disc of every level, so it lies in $`\Lambda`$. The generators glue its rim circles in pairs: the rim of $`D_A`$ onto the rim of $`D_a`$, and $`D_B`$ onto $`D_b`$.

The sphere minus 4 discs has Euler characteristic $`\chi = 2 - 4 = -2`$. Gluing circles adds nothing, since a circle has $`\chi = 0`$. A closed surface with $`\chi = -2`$ has genus 2: two handles. So $`\Omega/\Gamma`$ is a genus-2 surface, and $`\mathbb{H}^3/\Gamma`$ is a solid with two handles, whose boundary that surface is.

Every closed Riemann surface arises this way from some Schottky group. This is stated, with Maskit as the source.

### Step 9: Mostow rigidity and the figure-eight knot (stated)

**Mostow rigidity.** Take two complete hyperbolic 3-manifolds of finite volume. Complete means no geodesic runs off an edge in finite length. If their loop groups ([Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md)) are isomorphic, the manifolds are isometric. Mostow proved this for closed manifolds in 1968; the finite-volume case followed in 1973. So shape and volume are fixed by topology alone. The Schottky quotient above has infinite volume, and it does bend: moving the circles changes it.

**The figure-eight knot.** The space around the figure-eight knot, in the 3-sphere, carries a complete hyperbolic structure (Riley 1975). Its loop group is isomorphic to the Kleinian group generated by

```math
x = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}, \qquad y = \begin{pmatrix} 1 & 0 \\ -\omega & 1 \end{pmatrix}, \qquad \omega^2 + \omega + 1 = 0
```

Here $`x`$ and $`y`$ name these two matrices, not generator letters. **Read it aloud:** x shifts by 1, and y is its partner built from omega, a cube root of 1 other than 1 itself. Both have trace 2: they are **parabolic**, with one fixed point each. The code checks the knot's relation $`Wx = yW`$, with $`W = x^{-1} y x y^{-1}`$, in exact arithmetic.

The space is two regular ideal tetrahedra glued face to face. Each has volume $`3L(\pi/3) = 1.014941606`$, where $`L(\theta) = -\int_0^\theta \log|2\sin u|\,du`$ is the **Lobachevsky function**, with $`\theta`$ an angle and $`u`$ the variable of integration. The code computes it twice: by this integral, and by the series $`L(\theta) = \tfrac{1}{2}\sum_{k \ge 1} \sin(2k\theta)/k^2`$. So the volume is 2.029883213. By Mostow, that number is a topological invariant of the knot.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| det $`a`$ | 2 × 2 − 3 × 1 | 1 |
| $`a(-1)`$, $`a(-3)`$ | (−2 + 3)/1; (−6 + 3)/(−1) | 1; 3 |
| $`a(-2 + i)`$ | (−1 + 2i)/i | 2 + i |
| $`a(-2)`$, $`a(\infty)`$ | bottom 0; 2/1 | ∞; 2 |
| $`D_{aa}`$ radius | 1/(4² − 1²) | 0.066667 |
| fixed points of $`a`$ | $`z^2 = 3`$ | ±1.732051 |
| multiplier at $`\sqrt{3}`$ | $`1/(2 + 1.732051)^2`$ | 0.071797 |
| elements of length 8 | 4 × 3⁷ | **8,748** |
| quotient surface | χ = 2 − 4 = −2 | **genus 2** |

The two pairings build a free group of 8,748 elements of length 8. Its orbits pile up on a Cantor dust of dimension about 0.513485, and the quiet part of the sphere folds up into a two-handled surface.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| "The centre goes to the centre" | $`a(-2) = \infty`$, not 2 | Mobius maps keep circles, not centres |
| "Inside goes to inside" | $`a(-1.5) = 0`$, outside $`D_a`$ | the inside of $`D_A`$ goes to the outside of $`D_a`$ |
| Counting strings, not reduced words | 65,536 strings of length 8, for 8,748 elements | strings with $`aA`$ cancel |
| Touching sides (the modular group) | $`S^2 = -I`$ and $`(ST)^3 = -I`$ | words of length 2 and 6 act as the identity: not free |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds the group from exact matrices with whole complex entries, and checks each claim by two roads. The element count comes from a search over matrices and from the reduced-word formula. Freeness comes from the count and from ping-pong images of 0. The nested discs come from the circle-image formula and are met by fixed points found from a quadratic, while the shrink rate is met by the multiplier. The figure-eight volume comes from an integral and from a series. A last test checks that every disc meets the circle $`|z| = \sqrt{3}`$ at right angles, the sign that this group is also Fuchsian.

### Python

```python
# Kleinian and Schottky groups -- the check behind the card.  Standard library only.
# a(z) = (2z+3)/(z+2) pairs the circles |z+2| = 1 and |z-2| = 1; b(z) = (2z+3i)/(-iz+2)
# pairs |z+2i| = 1 and |z-2i| = 1.  Roads: exact matrices counted by breadth-first search
# against the reduced-word count; ping-pong images of 0; nested discs from a circle formula
# against fixed points from a quadratic; the figure-eight volume by two integrals.
import math

def cmul(p, q): return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0])
def cadd(p, q): return (p[0] + q[0], p[1] + q[1])
def cdiv(p, q):
    d = q[0] * q[0] + q[1] * q[1]
    return ((p[0] * q[0] + p[1] * q[1]) / d, (p[1] * q[0] - p[0] * q[1]) / d)
def mmul(m, n):                          # 2-by-2 complex matrices, stored row by row
    return (cadd(cmul(m[0], n[0]), cmul(m[1], n[2])), cadd(cmul(m[0], n[1]), cmul(m[1], n[3])),
            cadd(cmul(m[2], n[0]), cmul(m[3], n[2])), cadd(cmul(m[2], n[1]), cmul(m[3], n[3])))
def neg(m): return tuple((-x[0], -x[1]) for x in m)
def mob(m, z):                           # the Mobius map; None is the point at infinity
    if z is None: return None if m[2] == (0, 0) else cdiv(m[0], m[2])
    den = cadd(cmul(m[2], z), m[3])
    return None if den == (0, 0) else cdiv(cadd(cmul(m[0], z), m[1]), den)
def fz(z): return "inf" if z is None else f"{z[0] + 0.0:.6f}{z[1] + 0.0:+.6f}i"
def yn(c): return "yes" if c else "no"
L = "aAbB"                               # A and B are the inverses of a and b
INV = {"a": "A", "A": "a", "b": "B", "B": "b"}
G = {"a": ((2, 0), (3, 0), (1, 0), (2, 0)), "A": ((2, 0), (-3, 0), (-1, 0), (2, 0)),
     "b": ((2, 0), (0, 3), (0, -1), (2, 0)), "B": ((2, 0), (0, -3), (0, 1), (2, 0))}
CEN = {"a": (2, 0), "A": (-2, 0), "b": (0, 2), "B": (0, -2)}   # disc x maps the outside of disc X into
I2 = ((1, 0), (0, 0), (0, 0), (1, 0))
for x in "ab":
    print(f"det {x} = {fz(cadd(cmul(G[x][0], G[x][3]), neg((cmul(G[x][1], G[x][2]),))[0]))}, trace {x} = {fz(cadd(G[x][0], G[x][3]))}")
for x, pts in [("a", [(-1, 0), (-3, 0), (-2, 1), (-2, 0), None]), ("b", [(0, -1), (0, -3), (1, -2), (0, -2), None])]:
    print(f"{x}: " + ", ".join(f"{fz(z)} -> {fz(mob(G[x], z))}" for z in pts))
print(f"a(-1.5) = {fz(mob(G['a'], (-1.5, 0)))}: inside |z+2| = 1 goes outside |z-2| = 1")
print(f"fixed points of a: +-sqrt 3 = +-{math.sqrt(3):.6f}, multipliers 1/(z+2)^2 = "
      f"{1 / (2 + math.sqrt(3)) ** 2:.6f} and {1 / (2 - math.sqrt(3)) ** 2:.6f}")
# road 1: distinct group elements by breadth-first search on exact matrices (up to sign)
key = lambda m: max(m, neg(m))
seen, front, spheres = {key(I2)}, [I2], []
for n in range(1, 9):
    new = []
    for g in front:
        for x in L:
            h = mmul(g, G[x])
            if key(h) not in seen:
                seen.add(key(h)); new.append(h)
    front = new; spheres.append(len(new))
print("distinct maps of word length n = 1..8: " + ", ".join(map(str, spheres)))
print(f"  formula 4 x 3^(n-1): {yn(spheres == [4 * 3 ** (n - 1) for n in range(1, 9)])}; "
      f"strings of length 8: {4 ** 8}, group elements: {spheres[7]}")
# road 2: ping-pong -- every reduced word sends 0 into the disc of its first letter
words = list(L); allw = list(words)
for n in range(2, 7):
    words = [x + w for w in words for x in L if x != INV[w[0]]]
    allw += words
def act(w, z): return mob(G[w[0]], z if len(w) == 1 else act(w[1:], z))
ping = all(math.hypot(act(w, (0, 0))[0] - CEN[w[0]][0], act(w, (0, 0))[1] - CEN[w[0]][1]) < 1 for w in allw)
print(f"ping-pong: {len(allw)} reduced words of length 1..6 send 0 into their first letter's disc: {yn(ping)}")
print(f"  abAB(0) = {fz(act('abAB', (0, 0)))}, a(0) = {fz(act('a', (0, 0)))}")
# nested discs D_xw = x(D_w): image circle of |z-c| = r under a map of determinant 1
def disc(m, d):
    c, r = (d[0], d[1]), d[2]
    t = cadd(cmul(m[2], c), m[3])
    den = t[0] * t[0] + t[1] * t[1] - (m[2][0] ** 2 + m[2][1] ** 2) * r * r
    num = cadd(cmul(cadd(cmul(m[0], c), m[1]), (t[0], -t[1])), cmul(cmul(m[0], (m[2][0], -m[2][1])), (-r * r, 0)))
    return (num[0] / den, num[1] / den, r / abs(den))
lev = [{x: (float(CEN[x][0]), float(CEN[x][1]), 1.0) for x in L}]
for n in range(2, 9):
    lev.append({x + w: disc(G[x], d) for w, d in lev[-1].items() for x in L if x != INV[w[0]]})
inside = lambda d, e: math.hypot(d[0] - e[0], d[1] - e[1]) + d[2] < e[2]
nest = all(inside(d, lev[n - 1][w[:-1]]) for n in range(1, 8) for w, d in lev[n].items())
apart = all(math.hypot(d[0] - e[0], d[1] - e[1]) > d[2] + e[2] for n in range(4)
            for i, d in enumerate(lev[n].values()) for j, e in enumerate(lev[n].values()) if i < j)
print("level n = 1..8: discs, largest radius, smallest radius")
for n in range(8):
    rs = [d[2] for d in lev[n].values()]
    print(f"  {n + 1}  {len(rs):5d}  {max(rs):.6e}  {min(rs):.6e}")
rmin = [min(d[2] for d in lev[n].values()) for n in range(8)]
print(f"  each disc inside its parent: {yn(nest)}; levels 1..4 pairwise disjoint: {yn(apart)}; "
      f"smallest-radius ratio {rmin[7] / rmin[6]:.6f}")
orth = all(abs(d[0] ** 2 + d[1] ** 2 - d[2] ** 2 - 3) < 1e-9 for l in lev for d in l.values())
print(f"  every disc of levels 1..8 meets |z| = sqrt 3 at right angles, |c|^2 = 3 + r^2: {yn(orth)}")
# fixed points: the attracting fixed point of a cyclically reduced word lies in its disc
def csqrt(z):
    r = math.hypot(z[0], z[1])
    return (math.sqrt((r + z[0]) / 2), math.copysign(math.sqrt(max(r - z[0], 0) / 2), z[1]))
def attract(m):                          # roots of r z^2 + (s - p) z - q = 0, keep |rz + s| > 1
    p, q, r, s = m
    pm = cadd(p, neg((s,))[0]); rt = csqrt(cadd(cmul(pm, pm), cmul((4, 0), cmul(q, r))))
    for sg in (1, -1):
        z = cdiv(cadd(pm, (sg * rt[0], sg * rt[1])), cmul((2, 0), r))
        if math.hypot(*cadd(cmul(r, z), s)) > 1: return z
def matw(w): return G[w[0]] if len(w) == 1 else mmul(G[w[0]], matw(w[1:]))
cyc = [[w for w in lev[n] if w[0] != INV[w[-1]]] for n in range(5)]
fixok = all(inside((*attract(matw(w)), 0.0), lev[n][w]) for n in range(5) for w in cyc[n])
print(f"cyclically reduced words n = 1..5: {', '.join(str(len(c)) for c in cyc)}; "
      f"formula 3^n + 2 + (-1)^n: {', '.join(str(3 ** n + 2 + (-1) ** n) for n in range(1, 6))}")
print(f"  attracting fixed point of each inside its own disc: {yn(fixok)}; "
      f"of ab: {fz(attract(matw('ab')))}, of b: {fz(attract(G['b']))}")
# Hausdorff dimension estimate: the s where level n and level n+1 give the same sum of r^s
def delta(n):
    lo, hi = 0.0, 2.0
    for _ in range(60):
        mid = (lo + hi) / 2
        if sum(d[2] ** mid for d in lev[n].values()) > sum(d[2] ** mid for d in lev[n - 1].values()): lo = mid
        else: hi = mid
    return lo
dims = [delta(n) for n in range(4, 8)]
print("dimension estimate from levels (4,5) (5,6) (6,7) (7,8): " + ", ".join(f"{v:.6f}" for v in dims))
print(f"quotient surface: sphere minus {len(lev[0])} discs, chi = 2 - {len(lev[0])} = {2 - len(lev[0])}, "
      f"circles glued in pairs, genus {1 - (2 - len(lev[0])) // 2}")
S, T = ((0, 0), (-1, 0), (1, 0), (0, 0)), ((1, 0), (1, 0), (0, 0), (1, 0))
ST = mmul(S, T)
print(f"modular group: S^2 = -I: {yn(mmul(S, S) == neg(I2))}, (ST)^3 = -I: {yn(mmul(ST, mmul(ST, ST)) == neg(I2))}")
# figure-eight knot (Riley): exact entries u + v w with w^2 = -1 - w
def em(p, q): return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0] - p[1] * q[1])
def emm(m, n): return tuple(cadd(em(m[i], n[j]), em(m[i + 1], n[j + 2])) for i in (0, 2) for j in (0, 1))
x8, y8, X8, Y8 = [((1, 0), (u, 0), (0, v), (1, 0)) for u, v in [(1, 0), (0, -1), (-1, 0), (0, 1)]]
w8 = emm(emm(X8, y8), emm(x8, Y8))
print(f"figure-eight: x = [[1,1],[0,1]], y = [[1,0],[-w,1]], W = x^-1 y x y^-1; Wx = yW exactly: "
      f"{yn(emm(w8, x8) == emm(y8, w8))}; trace x = trace y = {x8[0][0] + x8[3][0]}")
t3, h = math.pi / 3, math.pi / 6000      # Lobachevsky: -int_0^t log|2 sin u| du, log(2u) part exact
smooth = lambda u: math.log(math.sin(u) / u) if u > 0 else 0.0
simp = h / 3 * sum((1 if k in (0, 2000) else 4 if k % 2 else 2) * smooth(k * h) for k in range(2001))
lob1 = -(t3 * math.log(2 * t3) - t3) - simp
lob2 = 0.5 * sum(math.sin(2 * k * t3) / (k * k) for k in range(1, 200001))
print(f"regular ideal tetrahedron 3 L(pi/3): integral {3 * lob1:.9f}, series {3 * lob2:.9f}; "
      f"figure-eight volume {6 * lob1:.9f}")
print("figure, level 1: " + "; ".join(f"{w} {d[0]:.3f} {d[1]:.3f} {d[2]:.3f}" for w, d in lev[0].items()))
for n in (1, 2):
    items = list(lev[n].items())
    for i in range(0, len(items), 6):
        print(f"figure, level {n + 1}: " + "; ".join(f"{w} {d[0] + 0.0:.3f} {d[1] + 0.0:.3f} {d[2]:.3f}" for w, d in items[i:i + 6]))
assert spheres == [4 * 3 ** (n - 1) for n in range(1, 9)]                  # search = word count
assert ping and nest and apart and orth                                     # ping-pong discs
assert fixok and [len(c) for c in cyc] == [3 ** n + 2 + (-1) ** n for n in range(1, 6)]
assert abs(rmin[7] / rmin[6] - 1 / (2 + math.sqrt(3)) ** 2) < 1e-6          # multiplier of a
assert abs(dims[3] - dims[2]) < 1e-6 and abs(dims[0] - dims[3]) < 1e-5
assert emm(w8, x8) == emm(y8, w8) and abs(lob1 - lob2) < 1e-9
assert mmul(S, S) == neg(I2) and mmul(ST, mmul(ST, ST)) == neg(I2)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
det a = 1.000000+0.000000i, trace a = 4.000000+0.000000i
det b = 1.000000+0.000000i, trace b = 4.000000+0.000000i
a: -1.000000+0.000000i -> 1.000000+0.000000i, -3.000000+0.000000i -> 3.000000+0.000000i, -2.000000+1.000000i -> 2.000000+1.000000i, -2.000000+0.000000i -> inf, inf -> 2.000000+0.000000i
b: 0.000000-1.000000i -> 0.000000+1.000000i, 0.000000-3.000000i -> 0.000000+3.000000i, 1.000000-2.000000i -> 1.000000+2.000000i, 0.000000-2.000000i -> inf, inf -> 0.000000+2.000000i
a(-1.5) = 0.000000+0.000000i: inside |z+2| = 1 goes outside |z-2| = 1
fixed points of a: +-sqrt 3 = +-1.732051, multipliers 1/(z+2)^2 = 0.071797 and 13.928203
distinct maps of word length n = 1..8: 4, 12, 36, 108, 324, 972, 2916, 8748
  formula 4 x 3^(n-1): yes; strings of length 8: 65536, group elements: 8748
ping-pong: 1456 reduced words of length 1..6 send 0 into their first letter's disc: yes
  abAB(0) = 1.706358+0.291329i, a(0) = 1.500000+0.000000i
level n = 1..8: discs, largest radius, smallest radius
  1      4  1.000000e+00  1.000000e+00
  2     12  1.428571e-01  6.666667e-02
  3     36  2.439024e-02  4.784689e-03
  4    108  4.184100e-03  3.435246e-04
  5    324  7.178751e-04  2.466395e-05
  6    972  1.231679e-04  1.770792e-06
  7   2916  2.113227e-05  1.271372e-07
  8   8748  3.625724e-06  9.128037e-09
  each disc inside its parent: yes; levels 1..4 pairwise disjoint: yes; smallest-radius ratio 0.071797
  every disc of levels 1..8 meets |z| = sqrt 3 at right angles, |c|^2 = 3 + r^2: yes
cyclically reduced words n = 1..5: 4, 12, 28, 84, 244; formula 3^n + 2 + (-1)^n: 4, 12, 28, 84, 244
  attracting fixed point of each inside its own disc: yes; of ab: 1.718246+0.218246i, of b: 0.000000+1.732051i
dimension estimate from levels (4,5) (5,6) (6,7) (7,8): 0.513488, 0.513485, 0.513485, 0.513485
quotient surface: sphere minus 4 discs, chi = 2 - 4 = -2, circles glued in pairs, genus 2
modular group: S^2 = -I: yes, (ST)^3 = -I: yes
figure-eight: x = [[1,1],[0,1]], y = [[1,0],[-w,1]], W = x^-1 y x y^-1; Wx = yW exactly: yes; trace x = trace y = 2
regular ideal tetrahedron 3 L(pi/3): integral 1.014941606, series 1.014941606; figure-eight volume 2.029883213
figure, level 1: a 2.000 0.000 1.000; A -2.000 0.000 1.000; b 0.000 2.000 1.000; B 0.000 -2.000 1.000
figure, level 2: aa 1.733 0.000 0.067; ba 0.286 1.714 0.143; Ba 0.286 -1.714 0.143; AA -1.733 0.000 0.067; bA -0.286 1.714 0.143; BA -0.286 -1.714 0.143
figure, level 2: ab 1.714 0.286 0.143; Ab -1.714 0.286 0.143; bb 0.000 1.733 0.067; aB 1.714 -0.286 0.143; AB -1.714 -0.286 0.143; BB 0.000 -1.733 0.067
figure, level 3: aaa 1.732 0.000 0.005; baa 0.248 1.714 0.010; Baa 0.248 -1.714 0.010; aba 1.719 0.211 0.018; Aba -1.707 0.293 0.024; bba 0.021 1.732 0.010
figure, level 3: aBa 1.719 -0.211 0.018; ABa -1.707 -0.293 0.024; BBa 0.021 -1.732 0.010; AAA -1.732 0.000 0.005; bAA -0.248 1.714 0.010; BAA -0.248 -1.714 0.010
figure, level 3: abA 1.707 0.293 0.024; AbA -1.719 0.211 0.018; bbA -0.021 1.732 0.010; aBA 1.707 -0.293 0.024; ABA -1.719 -0.211 0.018; BBA -0.021 -1.732 0.010
figure, level 3: aab 1.732 0.021 0.010; bab 0.211 1.719 0.018; Bab 0.293 -1.707 0.024; AAb -1.732 0.021 0.010; bAb -0.211 1.719 0.018; BAb -0.293 -1.707 0.024
figure, level 3: abb 1.714 0.248 0.010; Abb -1.714 0.248 0.010; bbb 0.000 1.732 0.005; aaB 1.732 -0.021 0.010; baB 0.293 1.707 0.024; BaB 0.211 -1.719 0.018
figure, level 3: AAB -1.732 -0.021 0.010; bAB -0.293 1.707 0.024; BAB -0.211 -1.719 0.018; aBB 1.714 -0.248 0.010; ABB -1.714 -0.248 0.010; BBB 0.000 -1.732 0.005
ALL CHECKS PASS
```

### Rust

```rust
// Kleinian and Schottky groups -- the check behind the card.  std only, no crates.
// a(z) = (2z+3)/(z+2) pairs the circles |z+2| = 1 and |z-2| = 1; b(z) = (2z+3i)/(-iz+2)
// pairs |z+2i| = 1 and |z-2i| = 1.  Roads: exact matrices counted by breadth-first search
// against the reduced-word count; ping-pong images of 0; nested discs from a circle formula
// against fixed points from a quadratic; the figure-eight volume by two integrals.
use std::collections::{HashMap, HashSet};
type C = (f64, f64);
type M = [(i64, i64); 4]; // exact Gaussian-integer matrix, row by row
fn cmul(p: C, q: C) -> C { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0) }
fn cadd(p: C, q: C) -> C { (p.0 + q.0, p.1 + q.1) }
fn cdiv(p: C, q: C) -> C { let d = q.0 * q.0 + q.1 * q.1; ((p.0 * q.0 + p.1 * q.1) / d, (p.1 * q.0 - p.0 * q.1) / d) }
fn imul(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0) }
fn iadd(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 + q.0, p.1 + q.1) }
fn mmul(m: &M, n: &M) -> M {
    [iadd(imul(m[0], n[0]), imul(m[1], n[2])), iadd(imul(m[0], n[1]), imul(m[1], n[3])),
     iadd(imul(m[2], n[0]), imul(m[3], n[2])), iadd(imul(m[2], n[1]), imul(m[3], n[3]))]
}
fn neg(m: &M) -> M { [(-m[0].0, -m[0].1), (-m[1].0, -m[1].1), (-m[2].0, -m[2].1), (-m[3].0, -m[3].1)] }
fn f(m: &M, i: usize) -> C { (m[i].0 as f64, m[i].1 as f64) }
fn mob(m: &M, z: Option<C>) -> Option<C> { // the Mobius map; None is the point at infinity
    match z {
        None => if m[2] == (0, 0) { None } else { Some(cdiv(f(m, 0), f(m, 2))) },
        Some(z) => { let den = cadd(cmul(f(m, 2), z), f(m, 3));
            if den == (0.0, 0.0) { None } else { Some(cdiv(cadd(cmul(f(m, 0), z), f(m, 1)), den)) } }
    }
}
fn fz(z: Option<C>) -> String { match z { None => "inf".to_string(), Some(z) => format!("{:.6}{:+.6}i", z.0 + 0.0, z.1 + 0.0) } }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn sci(x: f64) -> String { let s = format!("{:.6e}", x); let (a, e) = s.split_once('e').unwrap(); format!("{}e{:+03}", a, e.parse::<i32>().unwrap()) }
const L: [char; 4] = ['a', 'A', 'b', 'B']; // A and B are the inverses of a and b
fn inv(x: char) -> char { match x { 'a' => 'A', 'A' => 'a', 'b' => 'B', _ => 'b' } }
fn g(x: char) -> M { match x { 'a' => [(2, 0), (3, 0), (1, 0), (2, 0)], 'A' => [(2, 0), (-3, 0), (-1, 0), (2, 0)],
    'b' => [(2, 0), (0, 3), (0, -1), (2, 0)], _ => [(2, 0), (0, -3), (0, 1), (2, 0)] } }
fn cen(x: char) -> C { match x { 'a' => (2.0, 0.0), 'A' => (-2.0, 0.0), 'b' => (0.0, 2.0), _ => (0.0, -2.0) } }
fn first(w: &str) -> char { w.chars().next().unwrap() }
fn act(w: &str, z: C) -> C { let z2 = if w.len() == 1 { Some(z) } else { Some(act(&w[1..], z)) }; mob(&g(first(w)), z2).unwrap() }
fn matw(w: &str) -> M { if w.len() == 1 { g(first(w)) } else { mmul(&g(first(w)), &matw(&w[1..])) } }
type D = (f64, f64, f64);
fn disc(m: &M, d: D) -> D { // image circle of |z-c| = r under a map of determinant 1
    let (c, r) = ((d.0, d.1), d.2);
    let t = cadd(cmul(f(m, 2), c), f(m, 3));
    let den = t.0 * t.0 + t.1 * t.1 - (f(m, 2).0 * f(m, 2).0 + f(m, 2).1 * f(m, 2).1) * r * r;
    let num = cadd(cmul(cadd(cmul(f(m, 0), c), f(m, 1)), (t.0, -t.1)), cmul(cmul(f(m, 0), (f(m, 2).0, -f(m, 2).1)), (-r * r, 0.0)));
    (num.0 / den, num.1 / den, r / den.abs())
}
fn inside(d: D, e: D) -> bool { (d.0 - e.0).hypot(d.1 - e.1) + d.2 < e.2 }
fn csqrt(z: C) -> C { let r = z.0.hypot(z.1); (((r + z.0) / 2.0).sqrt(), (f64::max(r - z.0, 0.0) / 2.0).sqrt().copysign(z.1)) }
fn attract(m: &M) -> C { // roots of r z^2 + (s - p) z - q = 0, keep |rz + s| > 1
    let (p, q, r, s) = (f(m, 0), f(m, 1), f(m, 2), f(m, 3));
    let pm = (p.0 - s.0, p.1 - s.1); let rt = csqrt(cadd(cmul(pm, pm), cmul((4.0, 0.0), cmul(q, r))));
    for sg in [1.0, -1.0] {
        let z = cdiv(cadd(pm, (sg * rt.0, sg * rt.1)), cmul((2.0, 0.0), r));
        let u = cadd(cmul(r, z), s);
        if u.0.hypot(u.1) > 1.0 { return z; }
    }
    panic!("no attracting fixed point")
}
fn em(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0 - p.1 * q.1) }
fn emm(m: &M, n: &M) -> M {
    [iadd(em(m[0], n[0]), em(m[1], n[2])), iadd(em(m[0], n[1]), em(m[1], n[3])),
     iadd(em(m[2], n[0]), em(m[3], n[2])), iadd(em(m[2], n[1]), em(m[3], n[3]))]
}
fn main() {
    let i2: M = [(1, 0), (0, 0), (0, 0), (1, 0)];
    for x in ['a', 'b'] {
        let m = g(x);
        let dt = iadd(imul(m[0], m[3]), (-imul(m[1], m[2]).0, -imul(m[1], m[2]).1));
        let tr = iadd(m[0], m[3]);
        println!("det {} = {}, trace {} = {}", x, fz(Some((dt.0 as f64, dt.1 as f64))), x, fz(Some((tr.0 as f64, tr.1 as f64))));
    }
    let pts: [(char, [Option<C>; 5]); 2] = [('a', [Some((-1.0, 0.0)), Some((-3.0, 0.0)), Some((-2.0, 1.0)), Some((-2.0, 0.0)), None]),
        ('b', [Some((0.0, -1.0)), Some((0.0, -3.0)), Some((1.0, -2.0)), Some((0.0, -2.0)), None])];
    for (x, ps) in pts.iter() {
        let s: Vec<String> = ps.iter().map(|z| format!("{} -> {}", fz(*z), fz(mob(&g(*x), *z)))).collect();
        println!("{}: {}", x, s.join(", "));
    }
    println!("a(-1.5) = {}: inside |z+2| = 1 goes outside |z-2| = 1", fz(mob(&g('a'), Some((-1.5, 0.0)))));
    let r3 = 3f64.sqrt();
    println!("fixed points of a: +-sqrt 3 = +-{:.6}, multipliers 1/(z+2)^2 = {:.6} and {:.6}", r3,
             1.0 / ((2.0 + r3) * (2.0 + r3)), 1.0 / ((2.0 - r3) * (2.0 - r3)));
    // road 1: distinct group elements by breadth-first search on exact matrices (up to sign)
    let key = |m: &M| if *m > neg(m) { *m } else { neg(m) };
    let mut seen: HashSet<M> = HashSet::new(); seen.insert(key(&i2));
    let (mut front, mut spheres) = (vec![i2], Vec::new());
    for _ in 1..9 {
        let mut new = Vec::new();
        for h0 in &front { for &x in &L { let h = mmul(h0, &g(x)); if seen.insert(key(&h)) { new.push(h); } } }
        spheres.push(new.len() as u64); front = new;
    }
    let formula: Vec<u64> = (1..9).map(|n| 4 * 3u64.pow(n - 1)).collect();
    println!("distinct maps of word length n = 1..8: {}", spheres.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(", "));
    println!("  formula 4 x 3^(n-1): {}; strings of length 8: {}, group elements: {}", yn(spheres == formula), 4u64.pow(8), spheres[7]);
    // road 2: ping-pong -- every reduced word sends 0 into the disc of its first letter
    let mut words: Vec<String> = L.iter().map(|c| c.to_string()).collect();
    let mut allw = words.clone();
    for _ in 2..7 {
        words = words.iter().flat_map(|w| L.iter().filter(move |&&x| x != inv(first(w))).map(move |&x| format!("{}{}", x, w))).collect();
        allw.extend(words.iter().cloned());
    }
    let ping = allw.iter().all(|w| { let z = act(w, (0.0, 0.0)); let c = cen(first(w)); (z.0 - c.0).hypot(z.1 - c.1) < 1.0 });
    println!("ping-pong: {} reduced words of length 1..6 send 0 into their first letter's disc: {}", allw.len(), yn(ping));
    println!("  abAB(0) = {}, a(0) = {}", fz(Some(act("abAB", (0.0, 0.0)))), fz(Some(act("a", (0.0, 0.0)))));
    // nested discs D_xw = x(D_w)
    let mut lev: Vec<Vec<(String, D)>> = vec![L.iter().map(|&x| (x.to_string(), (cen(x).0, cen(x).1, 1.0))).collect()];
    for _ in 2..9 {
        let next: Vec<(String, D)> = lev.last().unwrap().iter().flat_map(|(w, d)| L.iter()
            .filter(move |&&x| x != inv(first(w))).map(move |&x| (format!("{}{}", x, w), disc(&g(x), *d)))).collect();
        lev.push(next);
    }
    let idx: Vec<HashMap<String, D>> = lev.iter().map(|l| l.iter().cloned().collect()).collect();
    let nest = (1..8).all(|n| lev[n].iter().all(|(w, d)| inside(*d, idx[n - 1][&w[..w.len() - 1]])));
    let apart = (0..4).all(|n| { let v = &lev[n]; (0..v.len()).all(|i| (i + 1..v.len()).all(|j|
        (v[i].1 .0 - v[j].1 .0).hypot(v[i].1 .1 - v[j].1 .1) > v[i].1 .2 + v[j].1 .2)) });
    println!("level n = 1..8: discs, largest radius, smallest radius");
    let mut rmin = Vec::new();
    for n in 0..8 {
        let rs: Vec<f64> = lev[n].iter().map(|(_, d)| d.2).collect();
        let (mx, mn) = (rs.iter().cloned().fold(f64::MIN, f64::max), rs.iter().cloned().fold(f64::MAX, f64::min));
        println!("  {}  {:5}  {}  {}", n + 1, rs.len(), sci(mx), sci(mn)); rmin.push(mn);
    }
    println!("  each disc inside its parent: {}; levels 1..4 pairwise disjoint: {}; smallest-radius ratio {:.6}", yn(nest), yn(apart), rmin[7] / rmin[6]);
    let orth = lev.iter().all(|l| l.iter().all(|(_, d)| (d.0 * d.0 + d.1 * d.1 - d.2 * d.2 - 3.0).abs() < 1e-9)); println!("  every disc of levels 1..8 meets |z| = sqrt 3 at right angles, |c|^2 = 3 + r^2: {}", yn(orth));
    // fixed points: the attracting fixed point of a cyclically reduced word lies in its disc
    let cyc: Vec<Vec<String>> = (0..5).map(|n| lev[n].iter().map(|(w, _)| w.clone())
        .filter(|w| first(w) != inv(w.chars().last().unwrap())).collect()).collect();
    let fixok = (0..5).all(|n| cyc[n].iter().all(|w| { let z = attract(&matw(w)); inside((z.0, z.1, 0.0), idx[n][w]) }));
    let cf: Vec<i64> = (1..6).map(|n: u32| 3i64.pow(n) + 2 + (-1i64).pow(n)).collect();
    println!("cyclically reduced words n = 1..5: {}; formula 3^n + 2 + (-1)^n: {}", cyc.iter().map(|c| c.len().to_string()).collect::<Vec<_>>().join(", "),
             cf.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(", "));
    println!("  attracting fixed point of each inside its own disc: {}; of ab: {}, of b: {}", yn(fixok), fz(Some(attract(&matw("ab")))), fz(Some(attract(&g('b')))));
    // Hausdorff dimension estimate: the s where level n and level n+1 give the same sum of r^s
    let delta = |n: usize| { let (mut lo, mut hi) = (0.0f64, 2.0f64);
        for _ in 0..60 { let mid = (lo + hi) / 2.0;
            let s1: f64 = lev[n].iter().map(|(_, d)| d.2.powf(mid)).sum(); let s0: f64 = lev[n - 1].iter().map(|(_, d)| d.2.powf(mid)).sum();
            if s1 > s0 { lo = mid } else { hi = mid } }
        lo };
    let dims: Vec<f64> = (4..8).map(delta).collect();
    println!("dimension estimate from levels (4,5) (5,6) (6,7) (7,8): {}", dims.iter().map(|v| format!("{:.6}", v)).collect::<Vec<_>>().join(", "));
    let nd = lev[0].len() as i64; println!("quotient surface: sphere minus {} discs, chi = 2 - {} = {}, circles glued in pairs, genus {}", nd, nd, 2 - nd, 1 - (2 - nd) / 2);
    let (s, t): (M, M) = ([(0, 0), (-1, 0), (1, 0), (0, 0)], [(1, 0), (1, 0), (0, 0), (1, 0)]);
    let st = mmul(&s, &t);
    let (s2, st3) = (mmul(&s, &s), mmul(&st, &mmul(&st, &st)));
    println!("modular group: S^2 = -I: {}, (ST)^3 = -I: {}", yn(s2 == neg(&i2)), yn(st3 == neg(&i2)));
    // figure-eight knot (Riley): exact entries u + v w with w^2 = -1 - w
    let e8 = |u: i64, v: i64| -> M { [(1, 0), (u, 0), (0, v), (1, 0)] };
    let (x8, y8, xi8, yi8) = (e8(1, 0), e8(0, -1), e8(-1, 0), e8(0, 1));
    let w8 = emm(&emm(&xi8, &y8), &emm(&x8, &yi8));
    let rel = emm(&w8, &x8) == emm(&y8, &w8);
    println!("figure-eight: x = [[1,1],[0,1]], y = [[1,0],[-w,1]], W = x^-1 y x y^-1; Wx = yW exactly: {}; trace x = trace y = {}", yn(rel), x8[0].0 + x8[3].0);
    let (t3, h) = (std::f64::consts::PI / 3.0, std::f64::consts::PI / 6000.0); // Lobachevsky, log(2u) part exact
    let smooth = |u: f64| if u > 0.0 { (u.sin() / u).ln() } else { 0.0 };
    let simp = h / 3.0 * (0..2001).map(|k| (if k == 0 || k == 2000 { 1.0 } else if k % 2 == 1 { 4.0 } else { 2.0 }) * smooth(k as f64 * h)).sum::<f64>();
    let lob1 = -(t3 * (2.0 * t3).ln() - t3) - simp;
    let lob2 = 0.5 * (1..200001).map(|k| (2.0 * k as f64 * t3).sin() / (k as f64 * k as f64)).sum::<f64>();
    println!("regular ideal tetrahedron 3 L(pi/3): integral {:.9}, series {:.9}; figure-eight volume {:.9}", 3.0 * lob1, 3.0 * lob2, 6.0 * lob1);
    println!("figure, level 1: {}", lev[0].iter().map(|(w, d)| format!("{} {:.3} {:.3} {:.3}", w, d.0, d.1, d.2)).collect::<Vec<_>>().join("; "));
    for n in [1, 2] {
        for ch in lev[n].chunks(6) {
            println!("figure, level {}: {}", n + 1, ch.iter().map(|(w, d)| format!("{} {:.3} {:.3} {:.3}", w, d.0 + 0.0, d.1 + 0.0, d.2)).collect::<Vec<_>>().join("; "));
        }
    }
    assert!(spheres == formula); // search = word count
    assert!(ping && nest && apart && orth); // ping-pong discs
    assert!(fixok && cyc.iter().map(|c| c.len() as i64).collect::<Vec<_>>() == cf);
    assert!((rmin[7] / rmin[6] - 1.0 / ((2.0 + r3) * (2.0 + r3))).abs() < 1e-6); // multiplier of a
    assert!((dims[3] - dims[2]).abs() < 1e-6 && (dims[0] - dims[3]).abs() < 1e-5);
    assert!(rel && (lob1 - lob2).abs() < 1e-9);
    assert!(s2 == neg(&i2) && st3 == neg(&i2));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
det a = 1.000000+0.000000i, trace a = 4.000000+0.000000i
det b = 1.000000+0.000000i, trace b = 4.000000+0.000000i
a: -1.000000+0.000000i -> 1.000000+0.000000i, -3.000000+0.000000i -> 3.000000+0.000000i, -2.000000+1.000000i -> 2.000000+1.000000i, -2.000000+0.000000i -> inf, inf -> 2.000000+0.000000i
b: 0.000000-1.000000i -> 0.000000+1.000000i, 0.000000-3.000000i -> 0.000000+3.000000i, 1.000000-2.000000i -> 1.000000+2.000000i, 0.000000-2.000000i -> inf, inf -> 0.000000+2.000000i
a(-1.5) = 0.000000+0.000000i: inside |z+2| = 1 goes outside |z-2| = 1
fixed points of a: +-sqrt 3 = +-1.732051, multipliers 1/(z+2)^2 = 0.071797 and 13.928203
distinct maps of word length n = 1..8: 4, 12, 36, 108, 324, 972, 2916, 8748
  formula 4 x 3^(n-1): yes; strings of length 8: 65536, group elements: 8748
ping-pong: 1456 reduced words of length 1..6 send 0 into their first letter's disc: yes
  abAB(0) = 1.706358+0.291329i, a(0) = 1.500000+0.000000i
level n = 1..8: discs, largest radius, smallest radius
  1      4  1.000000e+00  1.000000e+00
  2     12  1.428571e-01  6.666667e-02
  3     36  2.439024e-02  4.784689e-03
  4    108  4.184100e-03  3.435246e-04
  5    324  7.178751e-04  2.466395e-05
  6    972  1.231679e-04  1.770792e-06
  7   2916  2.113227e-05  1.271372e-07
  8   8748  3.625724e-06  9.128037e-09
  each disc inside its parent: yes; levels 1..4 pairwise disjoint: yes; smallest-radius ratio 0.071797
  every disc of levels 1..8 meets |z| = sqrt 3 at right angles, |c|^2 = 3 + r^2: yes
cyclically reduced words n = 1..5: 4, 12, 28, 84, 244; formula 3^n + 2 + (-1)^n: 4, 12, 28, 84, 244
  attracting fixed point of each inside its own disc: yes; of ab: 1.718246+0.218246i, of b: 0.000000+1.732051i
dimension estimate from levels (4,5) (5,6) (6,7) (7,8): 0.513488, 0.513485, 0.513485, 0.513485
quotient surface: sphere minus 4 discs, chi = 2 - 4 = -2, circles glued in pairs, genus 2
modular group: S^2 = -I: yes, (ST)^3 = -I: yes
figure-eight: x = [[1,1],[0,1]], y = [[1,0],[-w,1]], W = x^-1 y x y^-1; Wx = yW exactly: yes; trace x = trace y = 2
regular ideal tetrahedron 3 L(pi/3): integral 1.014941606, series 1.014941606; figure-eight volume 2.029883213
figure, level 1: a 2.000 0.000 1.000; A -2.000 0.000 1.000; b 0.000 2.000 1.000; B 0.000 -2.000 1.000
figure, level 2: aa 1.733 0.000 0.067; ba 0.286 1.714 0.143; Ba 0.286 -1.714 0.143; AA -1.733 0.000 0.067; bA -0.286 1.714 0.143; BA -0.286 -1.714 0.143
figure, level 2: ab 1.714 0.286 0.143; Ab -1.714 0.286 0.143; bb 0.000 1.733 0.067; aB 1.714 -0.286 0.143; AB -1.714 -0.286 0.143; BB 0.000 -1.733 0.067
figure, level 3: aaa 1.732 0.000 0.005; baa 0.248 1.714 0.010; Baa 0.248 -1.714 0.010; aba 1.719 0.211 0.018; Aba -1.707 0.293 0.024; bba 0.021 1.732 0.010
figure, level 3: aBa 1.719 -0.211 0.018; ABa -1.707 -0.293 0.024; BBa 0.021 -1.732 0.010; AAA -1.732 0.000 0.005; bAA -0.248 1.714 0.010; BAA -0.248 -1.714 0.010
figure, level 3: abA 1.707 0.293 0.024; AbA -1.719 0.211 0.018; bbA -0.021 1.732 0.010; aBA 1.707 -0.293 0.024; ABA -1.719 -0.211 0.018; BBA -0.021 -1.732 0.010
figure, level 3: aab 1.732 0.021 0.010; bab 0.211 1.719 0.018; Bab 0.293 -1.707 0.024; AAb -1.732 0.021 0.010; bAb -0.211 1.719 0.018; BAb -0.293 -1.707 0.024
figure, level 3: abb 1.714 0.248 0.010; Abb -1.714 0.248 0.010; bbb 0.000 1.732 0.005; aaB 1.732 -0.021 0.010; baB 0.293 1.707 0.024; BaB 0.211 -1.719 0.018
figure, level 3: AAB -1.732 -0.021 0.010; bAB -0.293 1.707 0.024; BAB -0.211 -1.719 0.018; aBB 1.714 -0.248 0.010; ABB -1.714 -0.248 0.010; BBB 0.000 -1.732 0.005
ALL CHECKS PASS
```

### Lean

Lean proves freeness and discreteness for every circle pairing, the count of reduced words, and the example's exact numbers.

- Take Mobius maps of determinant 1 with pairwise disjoint closed discs, each map sending the outside of its undo's disc onto its own closed disc. Then no non-empty reduced word acts as the identity, so the group is free.
- Take finitely many such maps. Then the group they generate is discrete, so it is a Kleinian group.
- Take the free group on $`a`$ and $`b`$, and a length $`n \ge 1`$. Then exactly $`4 \cdot 3^{n-1}`$ elements have reduced words of length $`n`$.
- The matrices of $`a`$ and $`b`$ have determinant 1, and $`a`$ has trace 4.
- The map $`a`$ sends −1, −3 and −2 + i to 1, 3 and 2 + i, and −1.5 to 0.
- The counts 4 to 8,748, the 1,456 words of length 1 to 6, and $`\chi = -2`$ with genus 2 all check exactly.
- The modular group's matrices satisfy $`S^2 = -I`$ and $`(ST)^3 = -I`$.

The nested discs, the Cantor set, its dimension 0.513485, the fixed points and the figure-eight volume are left to the Python and Rust checks.

```lean
-- Kleinian and Schottky groups: Mobius maps that pair off disjoint discs of the Riemann sphere, each sending the outside of one disc onto its partner's closed disc, generate a free discrete group, and the free group on two letters has 4 * 3^(n-1) reduced words of length n.
import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Set.Card

open Matrix OnePoint Complex

/-- Ping-pong for the circle pairing: every reduced word with first letter `x` sends `∞` into the
closed disc of `x`. -/
theorem schottky_ping_pong {ι : Type*} (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true))) :
    ∀ (L : List (ι × Bool)), FreeGroup.IsReduced L → ∀ x, L.head? = Option.some x →
      (FreeGroup.lift (fun i =>
        MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i)))
        (FreeGroup.mk L)) ∞ ∈
        ((↑) '' Metric.closedBall (c x) (r x) : Set (OnePoint ℂ)) := by
  set F := fun i => MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))
    with hF
  set D : ι × Bool → Set (OnePoint ℂ) := fun x => (↑) '' Metric.closedBall (c x) (r x) with hD
  have hFapp : ∀ i p, F i p = SpecialLinearGroup.toGL (g i) • p := fun _ _ => rfl
  have hinf : ∀ x, (∞ : OnePoint ℂ) ∉ D x := by
    intro x h
    obtain ⟨z, -, hz⟩ := h
    exact OnePoint.coe_ne_infty z hz
  have hDdisj : ∀ x y, x ≠ y → Disjoint (D x) (D y) := by
    intro x y hxy
    exact (Set.disjoint_image_iff OnePoint.coe_injective).mpr (hdisj hxy)
  -- one letter
  have hletter : ∀ x : ι × Bool, ∀ p : OnePoint ℂ, p ∉ D (x.1, !x.2) →
      (cond x.2 (F x.1) (F x.1)⁻¹) p ∈ D x := by
    rintro ⟨i, b⟩ p hp
    cases b with
    | true =>
      simp only [Bool.cond_true]
      have hp' : p ∈ ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ := by
        rintro ⟨z, hz, rfl⟩
        exact hp ⟨z, Metric.ball_subset_closedBall hz, rfl⟩
      have := Set.mem_image_of_mem (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) hp'
      rw [hpair i] at this
      rw [hFapp]
      exact this
    | false =>
      simp only [Bool.cond_false]
      set q := (F i)⁻¹ p with hq
      have hpq : F i q = p := by simp [hq]
      by_contra hcon
      apply hp
      have hq' : q ∈ ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ := by
        rintro ⟨z, hz, hzq⟩
        exact hcon ⟨z, Metric.ball_subset_closedBall hz, hzq⟩
      have := Set.mem_image_of_mem (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) hq'
      rw [hpair i] at this
      rw [← hpq, hFapp]
      exact this
  intro L
  induction L with
  | nil => intro _ x hx; simp at hx
  | cons x L ih =>
    intro hred y hy
    simp only [List.head?_cons, Option.some.injEq] at hy
    subst hy
    rw [FreeGroup.lift_mk, List.map_cons, List.prod_cons, Equiv.Perm.mul_apply,
      ← FreeGroup.lift_mk]
    apply hletter
    cases L with
    | nil =>
      have h1 : FreeGroup.mk ([] : List (ι × Bool)) = 1 := rfl
      rw [h1, map_one]
      exact hinf _
    | cons z L' =>
      rw [FreeGroup.IsReduced, List.isChain_cons_cons] at hred
      have hz := ih hred.2 z rfl
      have hne : z ≠ (x.1, !x.2) := by
        rintro rfl
        have := hred.1 rfl
        simp at this
      exact Set.disjoint_left.mp (hDdisj _ _ hne) hz

#print axioms schottky_ping_pong

/-- Every non-trivial element of the free group sends `∞` into one of the closed discs. -/
theorem schottky_moves_infty {ι : Type*} (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true)))
    (w : FreeGroup ι) (hw : w ≠ 1) :
    ∃ x, (FreeGroup.lift (fun i =>
        MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))) w) ∞ ∈
        ((↑) '' Metric.closedBall (c x) (r x) : Set (OnePoint ℂ)) := by
  classical
  have hL : w.toWord ≠ [] := by rwa [Ne, FreeGroup.toWord_eq_nil_iff]
  obtain ⟨x, hx⟩ : ∃ x, w.toWord.head? = Option.some x := by
    cases h : w.toWord with
    | nil => exact absurd h hL
    | cons x _ => exact ⟨x, rfl⟩
  refine ⟨x, ?_⟩
  have := schottky_ping_pong g c r hdisj hpair w.toWord FreeGroup.isReduced_toWord x hx
  rwa [FreeGroup.mk_toWord] at this

#print axioms schottky_moves_infty

/-- The reduced words of length `n` that can follow the letter `x` number `3 ^ n`. -/
theorem card_reduced_continuations (n : ℕ) : ∀ x : Fin 2 × Bool,
    Finite {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = n} ∧
    Nat.card {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = n} = 3 ^ n := by
  induction n with
  | zero =>
    intro x
    have hu : ∀ L : {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = 0},
        L = ⟨[], by simp [FreeGroup.IsReduced], rfl⟩ := by
      rintro ⟨L, -, hL⟩
      simp only [List.length_eq_zero_iff] at hL
      subst hL
      rfl
    have : Unique {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = 0} :=
      ⟨⟨⟨[], by simp [FreeGroup.IsReduced], rfl⟩⟩, hu⟩
    exact ⟨inferInstance, Nat.card_unique⟩
  | succ n ih =>
    intro x
    have hchain : ∀ y : Fin 2 × Bool, (x.1 = y.1 → x.2 = y.2) ↔ y ≠ (x.1, !x.2) := by
      revert x; decide
    let f : (Σ y : {y : Fin 2 × Bool // y ≠ (x.1, !x.2)},
        {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (y.1 :: L) ∧ L.length = n}) →
        {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = n + 1} :=
      fun p => ⟨p.1.1 :: p.2.1, by
        refine ⟨?_, by simp [p.2.2.2]⟩
        rw [FreeGroup.IsReduced, List.isChain_cons_cons]
        exact ⟨(hchain _).mpr p.1.2, p.2.2.1⟩⟩
    have hf : Function.Bijective f := by
      constructor
      · rintro ⟨⟨y, hy⟩, ⟨L, hL⟩⟩ ⟨⟨y', hy'⟩, ⟨L', hL'⟩⟩ h
        simp only [f, Subtype.mk.injEq, List.cons.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        rfl
      · rintro ⟨L, hL, hlen⟩
        cases L with
        | nil => simp at hlen
        | cons y L =>
          rw [FreeGroup.IsReduced, List.isChain_cons_cons] at hL
          exact ⟨⟨⟨y, (hchain y).mp hL.1⟩, ⟨L, hL.2, by simpa using hlen⟩⟩, rfl⟩
    have : ∀ y : {y : Fin 2 × Bool // y ≠ (x.1, !x.2)},
        Finite {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (y.1 :: L) ∧ L.length = n} :=
      fun y => (ih y.1).1
    refine ⟨Finite.of_surjective f hf.2, ?_⟩
    rw [← Nat.card_eq_of_bijective f hf, Nat.card_sigma]
    simp only [fun y : {y : Fin 2 × Bool // y ≠ (x.1, !x.2)} => (ih y.1).2]
    simp [Fintype.card_subtype_compl, pow_succ, mul_comm]

#print axioms card_reduced_continuations

/-- **Schottky groups are free.** Take Mobius maps `g i` of determinant 1 (matrices in
`SL(2, ℂ)`, acting on the Riemann sphere `OnePoint ℂ`), one for each index `i`, and for each
letter `x = (i, true)` (the map `g i`) or `x = (i, false)` (its undo) an open disc `D x` of the
plane, of centre `c x` and radius `r x > 0`. Suppose the closed discs are pairwise disjoint and
each `g i` sends everything outside the undo's disc `D (i, false)` onto the closed disc of
`D (i, true)`. Then no non-empty reduced word in the maps acts as the identity on the sphere:
the map from the free group to Mobius maps of the sphere is injective. -/
theorem schottky_group_is_free {ι : Type*} (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ) (hr : ∀ x, 0 < r x)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true))) :
    Function.Injective (FreeGroup.lift fun i =>
      MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))) := by
  rw [injective_iff_map_eq_one]
  intro w hw
  by_contra hne
  obtain ⟨x, hx⟩ := schottky_moves_infty g c r hdisj hpair w hne
  rw [hw] at hx
  obtain ⟨z, -, hz⟩ := hx
  exact OnePoint.coe_ne_infty z hz

/-- **Schottky groups are Kleinian.** Under the same circle pairing, with finitely many maps,
the group the maps generate is discrete in `SL(2, ℂ)`: no sequence of different elements tends
to the identity. -/
theorem schottky_group_is_discrete {ι : Type*} [Finite ι] (g : ι → SpecialLinearGroup (Fin 2) ℂ)
    (c : ι × Bool → ℂ) (r : ι × Bool → ℝ) (hr : ∀ x, 0 < r x)
    (hdisj : Pairwise fun x y => Disjoint (Metric.closedBall (c x) (r x))
      (Metric.closedBall (c y) (r y)))
    (hpair : ∀ i, (fun z : OnePoint ℂ => SpecialLinearGroup.toGL (g i) • z) ''
        ((↑) '' Metric.ball (c (i, false)) (r (i, false)) : Set (OnePoint ℂ))ᶜ =
      (↑) '' Metric.closedBall (c (i, true)) (r (i, true))) :
    DiscreteTopology (Subgroup.closure (Set.range g)) := by
  classical
  have := Fintype.ofFinite ι
  set R : ℝ := ∑ x : ι × Bool, (‖c x‖ + r x) with hRdef
  have hR0 : 0 ≤ R := Finset.sum_nonneg (fun x _ => add_nonneg (norm_nonneg _) (hr x).le)
  have hbound : ∀ γ ∈ Subgroup.closure (Set.range g), γ ≠ 1 →
      γ 1 0 ≠ 0 ∧ ‖γ 0 0‖ ≤ R * ‖γ 1 0‖ := by
    intro γ hγ hne
    rw [← FreeGroup.range_lift_eq_closure] at hγ
    obtain ⟨w, rfl⟩ := hγ
    have hw : w ≠ 1 := by rintro rfl; exact hne (map_one _)
    obtain ⟨x, hx⟩ := schottky_moves_infty g c r hdisj hpair w hw
    have hcomp : (MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ)).comp
        ((SpecialLinearGroup.toGL).comp (FreeGroup.lift g)) = FreeGroup.lift (fun i =>
        MulAction.toPermHom (GL (Fin 2) ℂ) (OnePoint ℂ) (SpecialLinearGroup.toGL (g i))) := by
      ext i; simp
    rw [← hcomp] at hx
    change SpecialLinearGroup.toGL (FreeGroup.lift g w) • (∞ : OnePoint ℂ) ∈ _ at hx
    rw [OnePoint.smul_infty_eq_ite] at hx
    set γ := FreeGroup.lift g w
    have e00 : (SpecialLinearGroup.toGL γ) 0 0 = γ 0 0 := rfl
    have e10 : (SpecialLinearGroup.toGL γ) 1 0 = γ 1 0 := rfl
    rw [e00, e10] at hx
    by_cases h10 : γ 1 0 = 0
    · simp only [h10, ↓reduceIte] at hx
      obtain ⟨z, -, hz⟩ := hx
      exact absurd hz (OnePoint.coe_ne_infty z)
    · simp only [h10, ↓reduceIte] at hx
      obtain ⟨z, hz, hz'⟩ := hx
      have hzeq : z = γ 0 0 / γ 1 0 := OnePoint.coe_injective hz'
      refine ⟨h10, ?_⟩
      have hzR : ‖z‖ ≤ R := by
        have h1 : ‖z‖ ≤ ‖c x‖ + r x := by
          have := Metric.mem_closedBall.mp hz
          calc ‖z‖ = ‖(z - c x) + c x‖ := by ring_nf
            _ ≤ ‖z - c x‖ + ‖c x‖ := norm_add_le _ _
            _ ≤ r x + ‖c x‖ := by rw [← dist_eq_norm]; linarith
            _ = ‖c x‖ + r x := by ring
        exact h1.trans (Finset.single_le_sum (f := fun x : ι × Bool => ‖c x‖ + r x)
          (fun y _ => add_nonneg (norm_nonneg _) (hr y).le) (Finset.mem_univ x))
      have : γ 0 0 = z * γ 1 0 := by rw [hzeq]; field_simp
      rw [this, norm_mul]
      exact mul_le_mul_of_nonneg_right hzR (norm_nonneg _)
  rw [discreteTopology_iff_isOpen_singleton_one, isOpen_induced_iff]
  refine ⟨{A : SpecialLinearGroup (Fin 2) ℂ | 1 / 2 < ‖A 0 0‖ ∧ ‖A 1 0‖ * (2 * (R + 1)) < 1},
    ?_, ?_⟩
  · exact (isOpen_lt continuous_const
      (show Continuous fun A : SpecialLinearGroup (Fin 2) ℂ => ‖A 0 0‖ by fun_prop)).inter
      (isOpen_lt (show Continuous fun A : SpecialLinearGroup (Fin 2) ℂ =>
        ‖A 1 0‖ * (2 * (R + 1)) by fun_prop) continuous_const)
  · ext ⟨γ, hγ⟩
    simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      by_contra hne
      have hne' : γ ≠ 1 := fun h => hne (Subtype.ext h)
      obtain ⟨h10, hle⟩ := hbound γ hγ hne'
      have hpos : 0 < ‖γ 1 0‖ := norm_pos_iff.mpr h10
      nlinarith
    · intro h
      rw [Subtype.ext_iff] at h
      simp only [Subgroup.coe_one] at h
      subst h
      norm_num

/-- **Counting reduced words.** In the free group on two letters `a`, `b`, the elements whose
reduced word has length exactly `n ≥ 1` number `4 * 3^(n-1)`: four choices for the first letter,
three for each later one. -/
theorem card_reduced_words_length (n : ℕ) (hn : 1 ≤ n) :
    {w : FreeGroup (Fin 2) | w.norm = n}.ncard = 4 * 3 ^ (n - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  let f : (Σ x : Fin 2 × Bool,
      {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = m}) →
      {w : FreeGroup (Fin 2) | w.norm = m + 1} :=
    fun p => ⟨FreeGroup.mk (p.1 :: p.2.1), by
      simp [FreeGroup.norm, FreeGroup.toWord_mk, p.2.2.1.reduce_eq, p.2.2.2]⟩
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨x, ⟨L, hL⟩⟩ ⟨x', ⟨L', hL'⟩⟩ h
      have h1 := congrArg Subtype.val h
      simp only [f] at h1
      have h2 := congrArg FreeGroup.toWord h1
      rw [FreeGroup.toWord_mk, FreeGroup.toWord_mk, hL.1.reduce_eq, hL'.1.reduce_eq,
        List.cons.injEq] at h2
      obtain ⟨rfl, rfl⟩ := h2
      rfl
    · rintro ⟨w, hw⟩
      simp only [Set.mem_ofPred_eq, FreeGroup.norm] at hw
      have hred : FreeGroup.IsReduced w.toWord := FreeGroup.isReduced_toWord
      cases h : w.toWord with
      | nil => rw [h] at hw; simp at hw
      | cons x L =>
        rw [h] at hw hred
        refine ⟨⟨x, ⟨L, hred, by simpa using hw⟩⟩, ?_⟩
        apply Subtype.ext
        change FreeGroup.mk (x :: L) = w
        rw [← h, FreeGroup.mk_toWord]
  have : ∀ x : Fin 2 × Bool,
      Finite {L : List (Fin 2 × Bool) // FreeGroup.IsReduced (x :: L) ∧ L.length = m} :=
    fun x => (card_reduced_continuations m x).1
  rw [← Nat.card_coe_set_eq, ← Nat.card_eq_of_bijective f hf, Nat.card_sigma]
  simp only [fun x : Fin 2 × Bool => (card_reduced_continuations m x).2]
  simp

-- det a = 2 * 2 - 3 * 1 = 1 and trace a = 4, for a = [[2, 3], [1, 2]]
example : (!![2, 3; 1, 2] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  norm_num [det_fin_two_of]
example : (!![2, 3; 1, 2] : Matrix (Fin 2) (Fin 2) ℤ).trace = 4 := by
  norm_num [trace_fin_two_of]
-- det b = 4 - (3i)(-i) = 1, for b = [[2, 3i], [-i, 2]]
example : (!![2, 3 * I; -I, 2] : Matrix (Fin 2) (Fin 2) ℂ).det = 1 := by
  norm_num [det_fin_two_of, mul_assoc]
-- a(-1) = 1, a(-3) = 3, a(-2 + i) = 2 + i: rim points of |z + 2| = 1 go to |z - 2| = 1
example : (2 * (-1 : ℂ) + 3) / (-1 + 2) = 1 := by norm_num
example : (2 * (-3 : ℂ) + 3) / (-3 + 2) = 3 := by norm_num
example : (2 * (-2 + I) + 3) / ((-2 + I) + 2) = 2 + I := by
  norm_num [div_eq_iff, Complex.ext_iff]
-- a(-1.5) = 0: the inside of the left disc goes outside the right one
example : (2 * (-3 / 2 : ℂ) + 3) / (-3 / 2 + 2) = 0 := by norm_num
-- the radius of D_aa is 1 / (4^2 - 1^2) = 1/15
example : (1 : ℚ) / (4 ^ 2 - 1 ^ 2) = 1 / 15 := by norm_num
-- the circles are disjoint: centres 2 and 2i are 2 sqrt 2 apart, and (2 sqrt 2)^2 = 8 > 2^2
example : (2 : ℤ) ^ 2 + 2 ^ 2 > (1 + 1) ^ 2 := by decide
-- each circle meets |z| = sqrt 3 at right angles: 2^2 = 3 + 1^2
example : (2 : ℤ) ^ 2 = 3 + 1 ^ 2 := by decide
-- elements of length 1..8: 4, 12, 36, 108, 324, 972, 2916, 8748; strings of length 8: 65,536
example : (List.range 8).map (fun n => 4 * 3 ^ n) = [4, 12, 36, 108, 324, 972, 2916, 8748] := by
  decide
example : 4 ^ 8 = 65536 := by norm_num
-- the 1,456 reduced words of length 1 to 6 that the ping-pong check runs over
example : ((List.range 6).map (fun n => 4 * 3 ^ n)).sum = 1456 := by decide
-- cyclically reduced words of length 1..5: 3^n + 2 + (-1)^n = 4, 12, 28, 84, 244
example : (List.range 5).map (fun n : ℕ => (3 : ℤ) ^ (n + 1) + 2 + (-1) ^ (n + 1)) =
    [4, 12, 28, 84, 244] := by decide
-- the quotient surface: chi = 2 - 4 = -2, and 2 - 2 * genus = -2 gives genus 2
example : (2 : ℤ) - 4 = -2 ∧ (2 : ℤ) - 2 * 2 = -2 := by decide
-- the modular group is not free: S^2 = -I and (ST)^3 = -I
example : (!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![0, -1; 1, 0] = -1 := by
  decide
example : ((!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 1; 0, 1]) ^ 3 = -1 := by
  decide

#print axioms schottky_group_is_free
#print axioms schottky_group_is_discrete
#print axioms card_reduced_words_length
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'schottky_ping_pong' depends on axioms: [propext, Classical.choice, Quot.sound]
'schottky_moves_infty' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_reduced_continuations' depends on axioms: [propext, Classical.choice, Quot.sound]
'schottky_group_is_free' depends on axioms: [propext, Classical.choice, Quot.sound]
'schottky_group_is_discrete' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_reduced_words_length' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many elements have length 10? Change every `range(1, 9)` to `range(1, 11)`. The formula says $`4 \cdot 3^9`$, and the search agrees.
> - Guess first: does ping-pong still work from another start? Replace `(0, 0)` in the ping-pong line by `(5, 5)`, a point outside all four discs. Every word still lands in its first letter's disc.
> - Guess first: what if the start sits inside a disc? Use `(1.8, 0)`, inside $`D_a`$. The check now prints no: the word $`A`$ carries the point out of its disc, so the start must lie outside all four.
> - Guess first: what if $`b`$ turns the bottom disc half round before pairing it? In `G`, set `"b"` to `((0, -2), (5, 0), (-1, 0), (0, -2))` and `"B"` to `((0, -2), (-5, 0), (1, 0), (0, -2))`. Ping-pong and the counts still hold, but the trace of $`b`$ is −4i, not real, so the group keeps no disc: the right-angle line prints no, the dimension estimates drift near 0.4794, and the asserts stop the run.

---

## The usual mistake

> [!warning]
> **The biggest trap is thinking a Mobius map sends the inside of a circle to the inside of its image.** It depends on where the pole goes. The map $`a`$ sends the centre −2 of the left disc to $`\infty`$, so the left disc's inside goes to the right circle's outside. The point −1.5, inside the left disc, goes to 0, outside both. Ping-pong needs the outside to go in.
>
> Smaller traps:
> - **Centres to centres.** $`a(-2) = \infty`$, not the right centre 2. The point that lands on the centre 2 is $`\infty`$.
> - **Counting strings.** There are 65,536 strings of length 8 but 8,748 group elements. The other strings contain cancelling pairs like $`aA`$.
> - **Free without room.** The modular group's sides touch, and $`(ST)^3 = -I`$: a word of length 6 is the identity.
> - **The limit set as a curve.** Its dimension is 0.513485, below 1. It is a dust with no area.

---

## Where you meet it in real life

- **Knot tables.** Programs that tell knots apart compute the hyperbolic volume of each knot's complement. Mostow rigidity makes the volume a true invariant: the figure-eight knot's 2.029883213 is its fingerprint.
- **Computer graphics and fractal art.** Drawing limit sets by iterating Mobius maps on circles produces the fractal pictures of Indra's Pearls. The algorithm is the disc nesting of Step 5.
- **Riemann surfaces.** Every closed Riemann surface is $`\Omega/\Gamma`$ for a Schottky group. Mathematical physics uses these coordinates to write down surfaces of any genus.
- **3-manifold topology.** Many 3-manifolds carry a hyperbolic structure, and its Kleinian group is the tool that computes their geometry and invariants.

> **Say it back**
> A Kleinian group is a discrete group of Mobius maps of the Riemann sphere, the motions of hyperbolic 3-space. A Schottky group pairs off disjoint circles, each map sending the outside of one circle onto the inside of its partner. Ping-pong then shows the group is free: every non-empty word moves a point into a disc. The nested discs of longer words shrink to a Cantor set, the limit set, where all orbits pile up. Mostow rigidity says a finite-volume hyperbolic 3-manifold, like the figure-eight knot complement, has its shape fixed by its group.

---

## What this builds on

- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): discrete groups of motions of the hyperbolic plane; Kleinian groups are the same idea one dimension up.
- [Mobius transformations](../../07-Complex%20analysis/07-Conformal%20Maps%20and%20Harmonic%20Functions/02-mobius-transformations-and-the-point-at-infinity.md): the maps, their matrices, and the fact that they send circles to circles.
- [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md): free groups, reduced words and the ping-pong lemma for matrices.
- [Attracting and repelling cycles](../../07-Complex%20analysis/11-Complex%20Dynamics/02-multipliers-and-the-fatou-and-julia-sets.md): multipliers and Julia sets, the dynamical side of Sullivan's dictionary.
- [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md): the hyperbolic plane, whose 3-dimensional cousin these groups move.

## Where this goes next

- [Arithmetic groups](15-arithmetic-groups-and-congruence-subgroups.md): groups of integer matrices, like the figure-eight knot's group with entries built from $`\omega`$.

The question this card leaves open: which Kleinian groups come from arithmetic, as the figure-eight group does from the whole numbers $`u + v\omega`$?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mumford, David, Caroline Series and David Wright. *Indra's Pearls: The Vision of Felix Klein*. Cambridge University Press, 2002. [doi:10.1017/CBO9781107050051](https://doi.org/10.1017/CBO9781107050051). Schottky groups by circle pairing, limit sets drawn by iterating words.
- Maskit, Bernard. *Kleinian Groups*. Grundlehren der mathematischen Wissenschaften 287, Springer, 1987. [doi:10.1007/978-3-642-61590-0](https://doi.org/10.1007/978-3-642-61590-0). Kleinian groups, Schottky groups and the surfaces they uniformise.
- Marden, Albert. *Hyperbolic Manifolds: An Introduction in 2 and 3 Dimensions*. Cambridge University Press, 2016. [doi:10.1017/CBO9781316337776](https://doi.org/10.1017/CBO9781316337776). Mobius maps as motions of hyperbolic 3-space, discreteness and limit sets.
- Mostow, G. D. "Quasi-conformal mappings in n-space and the rigidity of hyperbolic space forms." *Publications Mathématiques de l'IHÉS* 34 (1968). [doi:10.1007/BF02684590](https://doi.org/10.1007/BF02684590). The rigidity theorem.
- Riley, Robert. "A quadratic parabolic group." *Mathematical Proceedings of the Cambridge Philosophical Society* 77 (1975). [doi:10.1017/S0305004100051094](https://doi.org/10.1017/S0305004100051094). The parabolic matrices that give the figure-eight knot complement its hyperbolic structure.
