# Gromov-Hausdorff distance: how far apart two compact metric spaces are when neither sits inside the other, and Gromov's compactness criterion

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Gromov-Hausdorff distance

---

## General Overview

A clock face has 12 hour marks on its rim. Take the rim as a circle of radius 1. Measure distance along the rim, in radians, the way an ant walking round it would. Neighbouring marks are then $`2\pi/12`$ = 0.5236 apart.

How well do the 12 marks stand in for the whole rim? Every point of the rim lies within 0.2618 (15° of arc) of some mark, so the marks are a good sample of the rim.

That was easy because the marks sit on the rim. Often two shapes share no home: a statue scanned in two labs gives two point clouds in unrelated coordinate frames. Small sets show the problem too: two towns 1 km apart, against three towns at the corners of a triangle with 1 km sides. Neither sits inside the other.

The **Gromov-Hausdorff distance** compares such spaces using only the distances inside each one. Pair every point of one space with points of the other, so that every point on both sides has at least one partner. Then look at the worst disagreement between a distance in one space and the matching distance in the other. The best pairing's worst disagreement, halved, is the distance.

For the two towns against the triangle, the answer is 0.5 km. For the clock, it is exactly 0.2618. With $`n`$ evenly spaced marks it is exactly $`\pi/n`$, so finer and finer samples converge to the rim.

**The Gromov-Hausdorff distance between two compact metric spaces is half the smallest worst mismatch of distances over all ways of pairing their points, and a family whose spaces all have bounded size and need a bounded number of small balls to cover them has a convergent subsequence in every sequence.**

**What kind of fact this is:** a definition (the distance) and three theorems, all proved on this card in Why it works: the pairing formula equals the distance measured in a shared home, the worked distances, and Gromov's compactness criterion. The criterion's proof uses one fact stated with a source: the space of all compact metric spaces, under this distance, is complete.

### The picture: twelve marks on a rim

<p align="center"><img src="../figures/gromov-hausdorff-distance.svg" alt="A circle of radius 1 with twelve evenly spaced marks; the arc of rim points whose nearest mark is mark 0 is drawn in orange, and its end sits 15 degrees, pi/12 radians, from mark 0" width="420"></p>

Drawn to scale, 150 pixels to one unit of radius. Every rim point belongs to the orange arc of its nearest mark. The arc ends, halfway between two marks, are the rim points farthest from any mark: $`\pi/12`$ = 0.2618 away.

---

## The formula

Notation first, in words.

- A **metric space** $`(X, d_X)`$ is a set $`X`$ with a distance $`d_X`$ that obeys the three rules of [Metric space](../../17-Topology/01-Metric%20Spaces/01-metric-spaces.md). Here every space is **compact**: every sequence in it has a subsequence that converges to a point of it ([Compactness three ways](../../17-Topology/01-Metric%20Spaces/06-compactness-in-metric-spaces.md)).
- The **diameter** $`\mathrm{diam}\,X`$ is the largest distance between two points of $`X`$.
- The **Hausdorff distance** $`d_H(S, T)`$ between two sets in one space is the farthest any point of one set is from the nearest point of the other ([The distance menu](../../17-Topology/01-Metric%20Spaces/02-distances-on-vectors-and-functions.md)).
- An **isometric embedding** $`f: X \to Z`$ is a map into a space $`Z`$ that keeps every distance: $`d_Z(f(x), f(x')) = d_X(x, x')`$. It places a copy of $`X`$ inside $`Z`$.

The definition puts both spaces into one shared home and takes the best placement:

```math
d_{GH}(X, Y) = \inf_{Z,\ f,\ h} \ d_H\big(f(X),\, h(Y)\big)
```

**Read it aloud:** over every space $`Z`$ and every distance-keeping way to place $`X`$ and $`Y`$ inside it, take the smallest Hausdorff distance between the two copies.

Here $`\inf`$ means the greatest value that every candidate is at least, the "best possible".

No one can search all spaces directly. The working formula searches over pairings instead. A **correspondence** $`R`$ between $`X`$ and $`Y`$ is a set of pairs $`(x, y)`$ such that every $`x`$ appears in at least one pair and every $`y`$ appears in at least one pair. Its **distortion** is its worst mismatch of distances:

```math
\mathrm{dis}\,R = \sup_{(x, y),\,(x', y') \in R} \big\lvert\, d_X(x, x') - d_Y(y, y') \,\big\rvert
```

**Read it aloud:** take any two pairs; compare the distance between the two $`X`$ points with the distance between the two $`Y`$ points; the distortion is the worst such gap.

Here $`\sup`$ is the largest value, or the value the gaps approach. The theorem:

```math
d_{GH}(X, Y) = \tfrac12 \inf_R \, \mathrm{dis}\,R
```

**Read it aloud:** the Gromov-Hausdorff distance is half the smallest distortion of any correspondence.

For the two towns and the triangle, the best correspondence has distortion 1 km, so the distance is 0.5 km. Two bounds follow straight from the formula:

```math
\tfrac12 \big\lvert \mathrm{diam}\,X - \mathrm{diam}\,Y \big\rvert \ \le \ d_{GH}(X, Y) \ \le \ \tfrac12 \max(\mathrm{diam}\,X,\ \mathrm{diam}\,Y)
```

**Read it aloud:** two spaces are at least half their difference in diameter apart, and at most half the larger diameter apart.

**Gromov's compactness criterion.** A family of compact metric spaces is **uniformly totally bounded** when two numbers work for all its members at once. One is a cap $`D`$ on the diameter. The other is a count $`N(\varepsilon)`$: for each radius $`\varepsilon`$, every member can be covered by at most $`N(\varepsilon)`$ balls of radius $`\varepsilon`$ (points within $`\varepsilon`$ of a centre).

```math
\mathrm{diam}\,X \le D \ \text{ and } \ N_X(\varepsilon) \le N(\varepsilon) \ \text{ for every member } X \ \Longrightarrow \ \text{every sequence of members has a subsequence converging in } d_{GH}
```

**Read it aloud:** if every member has diameter at most $`D`$ and needs at most $`N(\varepsilon)`$ balls of radius $`\varepsilon`$, for every $`\varepsilon`$, then any sequence of members has a subsequence that converges to a compact metric space.

A family with this property is called **precompact**. [Bishop-Gromov](../05-Riemannian%20Geometry/14-bishop-gromov-volume-comparison.md) supplies such families. On a complete space of dimension $`m`$ with Ricci curvature at least $`(m-1)k`$ and diameter at most $`D`$:

```math
N(\varepsilon) \le \frac{V_k(D)}{V_k(\varepsilon/2)}
```

**Read it aloud:** the number of $`\varepsilon`$-balls needed is at most the model ball's volume at radius $`D`$ divided by its volume at radius $`\varepsilon/2`$.

Here $`V_k(\rho)`$ is the volume of a ball of radius $`\rho`$ in the model space of constant curvature $`k`$. The Bishop-Gromov card calls the dimension $`n`$; this card renames it $`m`$, since $`n`$ counts marks.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$, $`Y`$, $`d_X`$, $`d_Y`$ | two compact metric spaces and their distances | the 12 marks and the rim, arc distance | — |
| $`Z`$, $`f`$, $`h`$ | a shared home and two distance-keeping placements in it | the rim itself, marks placed where they sit | — |
| $`d_H`$, $`d_{GH}`$ | Hausdorff distance between two sets in one space; Gromov-Hausdorff distance between two spaces | 0.2618 between the marks and the rim; 0.5 for two towns against the triangle | — |
| $`R`$, $`(x, y)`$ | a correspondence, and one pair in it | each rim point with its nearest mark | more pairs: distortion can only rise |
| $`\mathrm{dis}\,R`$ | distortion: the worst mismatch of distances | 0.5236 for the nearest-mark pairing | $`d_{GH}`$ rises with the best one |
| $`\mathrm{diam}`$ | diameter: the largest distance in a space | $`\pi`$ for the rim, 1 for the triangle | wider gap allowed |
| $`C_n`$, $`n`$ | $`n`$ evenly spaced marks on the circle of radius 1, with arc distance; their number | $`C_{12}`$, $`n = 12`$ | $`d_{GH}(C_n, \text{rim}) = \pi/n`$ falls |
| $`S^1`$, $`\Delta_n`$ | the circle of radius 1 with arc distance; $`n`$ points, every two at distance 1 | the rim; two towns $`\Delta_2`$, triangle $`\Delta_3`$ | — |
| $`\varepsilon`$, $`N_X(\varepsilon)`$, $`N(\varepsilon)`$ | a ball radius; the fewest such balls covering one space $`X`$, and a cap on that count across a family | 0.5: 7 for the rim, at most 12 for any $`C_n`$ | fewer balls |
| $`D`$, $`r`$, $`r'`$ | a diameter cap; a half-distortion used when gluing; a Hausdorff bound in a shared home | $`\pi`$; 0.5; 0.2618 | — |
| $`m`$, $`k`$, $`V_k`$, $`\rho`$, $`\mathrm{Vol}\,B_\rho`$ | dimension, Ricci lower bound $`(m-1)k`$, model ball volume at radius $`\rho`$; a ball's volume in the space itself | a surface, $`k = 0`$: $`V_0(\rho) = \pi \rho^2`$ | larger $`k`$: fewer balls |
| $`x_1, x_2`$, $`(a_1, b_1)`$, $`(a_2, b_2)`$; $`S`$, $`S'`$, $`p`$, $`s_i`$, $`s'_i`$, $`d'`$ | fold labels: two points of $`X`$ and the pairs their cheapest crossings use; two nets, their size, their points, the second net's distance | $`S = C_{12}`$, a net of the rim within 0.2618 | — |

### When it holds

- **Compact spaces.** For spaces that are not compact the distance can be 0 between spaces that differ. The closed interval from 0 to 1 and the same interval with its two ends removed are at distance 0, yet they are not the same space. On compact spaces, distance 0 means the spaces are identical up to a distance-keeping relabelling (isometric).
- **Partners on both sides.** A correspondence needs every point of both spaces paired. A one-way map from the two towns into the triangle keeps every distance, distortion 0, and wrongly calls the spaces 0 apart.
- **Uniform bounds, not just bounded diameter.** The spaces $`\Delta_2, \Delta_3, \Delta_4, \ldots`$ all have diameter 1. But $`\Delta_n`$ needs $`n`$ balls of radius 0.5, and any two of them are 0.5 apart, so no subsequence converges.
- **For Bishop-Gromov, both bounds.** The covering count needs the Ricci lower bound and the diameter cap together. Round spheres of growing radius have curvature at least 0 but no diameter cap, and their diameters run off to infinity.

---

## Why it works

### Step 0: compare distances, not positions

Two spaces in different frames have no positions to compare. They do have distances. If a pairing gets every distance right to within $`2r`$, the two spaces can be glued into one in which every point sits within $`r`$ of its partner. Conversely, if a shared home puts every point within $`r`$ of the other copy, pairing each point with a nearby point gets every distance right to within about $`2r`$. Steps 1 and 2 make the two directions exact. Together they prove the formula.

### Step 1: a shared home gives a good pairing

Place $`X`$ and $`Y`$ in a space $`Z`$ with Hausdorff distance below some $`r'`$. Pair each point with every point of the other copy within $`r'`$ of it. Every point gets a partner, so this is a correspondence.

Take two pairs $`(x, y)`$ and $`(x', y')`$. The triangle rule in $`Z`$ gives $`d(x, x') \le d(x, y) + d(y, y') + d(y', x')`$. Both outer terms are below $`r'`$, so the mismatch is below $`2r'`$. Hence $`\tfrac12 \inf_R \mathrm{dis}\,R`$ is at most $`d_{GH}`$.

### Step 2: a good pairing builds a shared home

Take a correspondence $`R`$ with distortion $`2r`$, and $`r > 0`$. Build a space $`Z`$ from $`X`$ and $`Y`$ side by side. Keep the old distances inside each. Between $`x`$ and $`y`$, take the cheapest route that crosses through one pair of $`R`$, paying $`r`$ for the crossing:

```math
d_Z(x, y) = \min_{(x', y') \in R} \big( d_X(x, x') + r + d_Y(y', y) \big)
```

**Read it aloud:** walk in $`X`$ to some paired point, step across for a fixed toll of $`r`$, then walk in $`Y`$ to the destination; take the cheapest such walk.

Every point has a partner at distance exactly $`r`$, so the Hausdorff distance of the two copies is at most $`r`$. The fold proves $`d_Z`$ obeys the triangle rule. For infinite spaces, replace the minimum by an infimum.

For the two towns and the triangle, with the best correspondence and $`r = 0.5`$, the code builds $`Z`$ on 5 points. Its cross distances run from 0.5 to 1.5, the triangle rule holds for every triple of points, and the Hausdorff distance is 0.500000.

<details>
<summary>Detailed proof: the glued distance obeys the triangle rule</summary>

Distances inside $`X`$ or inside $`Y`$ are the old ones, so only routes that cross need checking. There are two kinds.

**Two points on one side, one on the other.** Take $`x_1, x_2`$ in $`X`$ and $`y`$ in $`Y`$. Walking from $`x_1`$ to $`x_2`$ first and then on to $`y`$ is one crossing route from $`x_1`$, so $`d_Z(x_1, y) \le d_X(x_1, x_2) + d_Z(x_2, y)`$.

The other order needs the toll. Let the best crossing routes from $`x_1`$ and $`x_2`$ to $`y`$ go through pairs $`(a_1, b_1)`$ and $`(a_2, b_2)`$. Then:

$`\displaystyle d_X(x_1, x_2) \le d_X(x_1, a_1) + d_X(a_1, a_2) + d_X(a_2, x_2)`$

The distortion bound gives $`d_X(a_1, a_2) \le d_Y(b_1, b_2) + 2r`$, and $`d_Y(b_1, b_2) \le d_Y(b_1, y) + d_Y(y, b_2)`$. Collecting the pieces:

$`\displaystyle d_X(x_1, x_2) \le \big(d_X(x_1, a_1) + r + d_Y(b_1, y)\big) + \big(d_X(x_2, a_2) + r + d_Y(b_2, y)\big) = d_Z(x_1, y) + d_Z(x_2, y)`$

The same argument with $`X`$ and $`Y`$ swapped covers two points in $`Y`$.

**Opposite sides never touch.** Since $`r > 0`$, a point of $`X`$ and a point of $`Y`$ are never at distance 0, so $`Z`$ is a genuine metric space. The three rules hold, and $`d_{GH} \le r = \tfrac12 \mathrm{dis}\,R`$.

</details>

### Step 3: the worked distances

**One point against anything.** A one-point space has only one correspondence: pair the point with all of $`X`$. Its distortion is the largest distance in $`X`$, so the distance is $`\mathrm{diam}\,X/2`$. For the triangle this is 0.5; for the 12 marks it is $`\pi/2`$ = 1.570796.

**Two towns against the triangle.** Each of the 3 triangle corners needs a partner among only 2 towns. So two corners share a town. Those two corners are 1 apart; their partners are 0 apart. Every correspondence has distortion at least 1. No correspondence exceeds 1, since all distances lie between 0 and 1. So the distance is exactly 0.5.

**The diameter bounds.** Pair the two farthest points of $`X`$ with any partners: their partners are at most $`\mathrm{diam}\,Y`$ apart, which gives the lower bound. Pairing everything with everything gives the upper bound.

The code confirms the triangle case by brute force. It lists all 25 correspondences between 2 and 3 points and finds smallest distortion 1.

### Step 4: finite samples converge to what they sample

Suppose a finite set $`S`$ inside $`X`$ has every point of $`X`$ within $`\varepsilon`$ of it: an $`\varepsilon`$-**net**. Then $`X`$ itself is a shared home with Hausdorff distance at most $`\varepsilon`$. So $`d_{GH}(S, X) \le \varepsilon`$.

For the marks $`C_n`$ on the rim, the farthest rim point from any mark is halfway between two marks, $`\pi/n`$ away. So $`d_{GH}(C_n, S^1) \le \pi/n`$, which falls to 0. The code gets $`\pi/n`$ twice: as a Hausdorff distance in the rim, and as half the distortion of the nearest-mark correspondence. For $`n = 12`$ both are 0.261799.

The bound $`\pi/n`$ is exact, because the rim is **connected**: it cannot be split into pieces with a gap between them.

- A correspondence sorts the rim into groups, one per mark: the rim points paired with that mark. Every mark has a partner, so for $`n \ge 2`$ there are at least two groups.
- If one rim point sits in two groups, its two marks are at least $`2\pi/n`$ apart while it is 0 from itself: a mismatch of at least $`2\pi/n`$.
- Otherwise the groups split the rim. Since the rim is connected, two different groups hold points as close together as we like, yet their marks are at least $`2\pi/n`$ apart. The mismatch again comes as close to $`2\pi/n`$ as we like.

So every correspondence has distortion at least $`2\pi/n`$, and $`d_{GH}(C_n, S^1) = \pi/n`$ exactly. The code prints this floor, half the smallest gap between marks, beside the two upper bounds; all three agree for every $`n`$. For $`C_3`$ the gap floor is $`\pi/3`$ = 1.047198, well above the diameter floor $`(\pi - 2\pi/3)/2`$ = 0.523599.

The obvious shared home need not be the best. $`C_3`$ sits inside $`C_6`$ as every other mark, at Hausdorff distance 1.047198, yet brute force gives $`d_{GH}(C_3, C_6)`$ = 0.523599, the diameter floor: the best pairing sends neighbouring marks of $`C_6`$ to one mark of $`C_3`$.

### Step 5: Gromov's criterion

The idea: a uniformly totally bounded family looks, at each scale, like finite spaces with a bounded number of points. Finite spaces of bounded size and diameter are tables of numbers in a bounded box, and bounded boxes are compact.

- **Approximate.** Each member $`X`$ has an $`\varepsilon`$-net of at most $`N(\varepsilon)`$ points. By Step 4 it is within $`\varepsilon`$ of $`X`$.
- **Extract.** The net's distance table has at most $`N(\varepsilon)^2`$ entries, each between 0 and $`D`$. By Heine-Borel, from [Compactness three ways](../../17-Topology/01-Metric%20Spaces/06-compactness-in-metric-spaces.md), a sequence of such tables has a convergent subsequence.
- **Repeat at finer scales.** Do this for $`\varepsilon = 1, \tfrac12, \tfrac14, \ldots`$, each time inside the previous subsequence. The diagonal subsequence (the first member of the first pick, the second of the second, and so on) has nets that converge at every scale.
- **Conclude.** Members of the diagonal subsequence get within $`3\varepsilon`$ of each other for every $`\varepsilon`$, by the triangle rule for $`d_{GH}`$: each is within $`\varepsilon`$ of its net, and the nets are within $`\varepsilon`$. The rule comes from the pairing formula: chain a pairing of $`X`$ with $`Y`$ and one of $`Y`$ with a third space through shared partners in $`Y`$; every point keeps a partner, and the distortions add. So the subsequence is Cauchy (its terms end up all close to each other). The space of compact metric spaces under $`d_{GH}`$ is complete, as in [Complete space](../../17-Topology/01-Metric%20Spaces/05-completeness-and-completion.md); that fact is proved in Burago, Burago and Ivanov (Sources). So the subsequence converges.

<details>
<summary>Detailed proof: why nearby tables mean nearby nets</summary>

Two nets $`S`$ and $`S'`$ with the same number of points $`p`$, labelled $`s_1, \ldots, s_p`$ and $`s'_1, \ldots, s'_p`$, give a correspondence: pair $`s_i`$ with $`s'_i`$. Its distortion is the largest gap between matching table entries:

$`\displaystyle \mathrm{dis}\,R = \max_{i, j} \big\lvert d(s_i, s_j) - d'(s'_i, s'_j) \big\rvert`$

So if two tables differ by less than $`2\varepsilon`$ in every entry, the nets are less than $`\varepsilon`$ apart. A sequence of nets with at most $`N(\varepsilon)`$ points has, by pigeonhole, a subsequence with one fixed count $`p`$, so the tables all have the same shape.

</details>

The converse also holds: a precompact family is uniformly totally bounded. It is stated here, with its proof in the same source.

### Step 6: Bishop-Gromov supplies the bound

Pick points pairwise more than $`\varepsilon`$ apart, as many as possible. Then every point is within $`\varepsilon`$ of one of them, so their $`\varepsilon`$-balls cover. Balls of radius $`\varepsilon/2`$ round them do not overlap.

Bishop-Gromov says the ratio $`\mathrm{Vol}\,B_\rho/V_k(\rho)`$ never rises with $`\rho`$. A ball of radius $`D`$ is the whole space, since the diameter is at most $`D`$. So each small ball has at least the fraction $`V_k(\varepsilon/2)/V_k(D)`$ of the total volume. Disjoint balls cannot hold more than the whole, which caps the count at $`V_k(D)/V_k(\varepsilon/2)`$.

With $`\varepsilon = 0.5`$:

| Family | Cap | Value |
| --- | --- | --- |
| circles of length $`2\pi`$ (dimension 1, length as volume) | $`2\pi/\varepsilon`$ | 12.5664, so at most 12 |
| surfaces with curvature at least 0 and diameter at most $`\pi`$ | $`(2\pi/\varepsilon)^2`$ | 157.9137, so at most 157 |
| the unit sphere, $`k = 1`$ | $`2/(1 - \cos(\varepsilon/2))`$ | 64.3344, so at most 64 |

The marks $`C_n`$ inherit the circle's cap: marks pairwise more than 0.5 apart are rim points pairwise more than 0.5 apart. The code counts the fewest balls of radius 0.5 covering $`C_n`$ by formula for every $`n`$ up to 1,000, and checks the formula against a greedy walk for $`n`$ up to 60. The largest count is 12, at $`n = 12`$, where neighbouring marks are 0.5236 apart and no ball reaches a neighbour. So the samples $`C_n`$ form a precompact family, as Step 4's convergence already showed.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| one point against the triangle | diameter 1, halved | 0.5 |
| one point against $`C_{12}`$ | diameter $`\pi`$, halved | 1.570796 |
| two towns against the triangle | 3 corners, 2 towns: two corners share a town, mismatch $`\lvert 1 - 0 \rvert`$ = 1, halved | **0.5** |
| glued 5-point space, $`r = 0.5`$ | each point has a partner exactly $`r`$ away | Hausdorff 0.5 |
| $`C_{12}`$ against the rim | halfway between marks: $`2\pi/24 = \pi/12`$ | **0.261799**, 15° |
| $`C_3`$ against the rim | gap floor $`2\pi/3`$ halved, met by the nearest-mark pairing | 1.047198 |
| $`C_3`$ against $`C_6`$ | diameter floor $`(\pi - 2\pi/3)/2`$, met by brute force | 0.523599 |
| balls of radius 0.5 for any $`C_n`$ | at most $`2\pi/0.5`$ = 12.5664 points more than 0.5 apart | at most 12 |

The 12 marks are exactly **0.2618** from the whole rim as metric spaces, using only distances along each; 24 marks halve that to 0.130900.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Distortion not halved | 1.000000 for two towns against the triangle | The formula has a factor of one half; the glued space puts partners $`r`$ apart, not $`2r`$ |
| Pairing in one direction only | 0.000000 for two towns against the triangle | The third corner has no partner, so it is never checked |
| Hausdorff distance in the obvious home | 1.047198 for $`C_3`$ inside $`C_6`$, against the true 0.523599 | $`d_{GH}`$ takes the best home; the obvious one is only an upper bound |
| Bounded diameter, no uniform ball count | $`\Delta_3`$ and $`\Delta_4`$ 0.500000 apart, as are $`\Delta_2`$ and $`\Delta_3`$ | Every pair of simplices is 0.5 apart, so no subsequence converges |

---

## Code, from first principles, and it actually runs

Each finite space is a table of distances. Three independent roads reach the distances. Road one is brute force over correspondences, done twice: over every pair of maps $`f: X \to Y`$ and $`h: Y \to X`$ (every correspondence contains the pairs of one such couple), and over all $`2^{ab}`$ sets of pairs for $`a`$ and $`b`$ points. Road two is a Hausdorff distance in a shared home: the glued space of Step 2, or the rim. Road three is the diameter bounds. Ball counts come from a formula and from a greedy walk round the marks.

### Python

```python
# Gromov-Hausdorff distance -- the check behind the card.  Standard library only.
# A finite metric space is a table of distances.  Road one searches every
# correspondence (every pairing in which each point has a partner); road two
# builds an actual common space and measures the Hausdorff distance in it.
import itertools, math

PI = math.pi

def simplex(n):                          # n points, every two at distance 1
    return [[0.0 if i == j else 1.0 for j in range(n)] for i in range(n)]

def roots(n):                            # n-th roots of unity, arc distance
    return [[min(abs(i - j), n - abs(i - j)) * 2 * PI / n for j in range(n)] for i in range(n)]

def diam(A):
    return max(max(row) for row in A)

def dis(A, B, R):                        # distortion: worst mismatch of distances
    return max(abs(A[x][u] - B[y][v]) for (x, y) in R for (u, v) in R)

def gh_brute(A, B):                      # every correspondence holds graph(f) + graph(h)
    a, b, best = len(A), len(B), float("inf")
    for f in itertools.product(range(b), repeat=a):
        for h in itertools.product(range(a), repeat=b):
            R = set((i, f[i]) for i in range(a)) | set((h[j], j) for j in range(b))
            best = min(best, dis(A, B, R))
    return best / 2

def gh_all_relations(A, B):              # 2^(ab) subsets, keep the correspondences
    a, b, best, count = len(A), len(B), float("inf"), 0
    pairs = [(i, j) for i in range(a) for j in range(b)]
    for mask in range(1, 2 ** len(pairs)):
        R = [p for k, p in enumerate(pairs) if mask >> k & 1]
        if {x for x, _ in R} == set(range(a)) and {y for _, y in R} == set(range(b)):
            count += 1
            best = min(best, dis(A, B, R))
    return best / 2, count

def glue(A, B, R, r):                    # one metric on A and B together, from R
    a, b = len(A), len(B)
    Z = [[0.0] * (a + b) for _ in range(a + b)]
    for i in range(a + b):
        for j in range(a + b):
            if i < a and j < a: Z[i][j] = A[i][j]
            elif i >= a and j >= a: Z[i][j] = B[i - a][j - a]
            else:
                x, y = (i, j - a) if i < a else (j, i - a)
                Z[i][j] = min(A[x][u] + r + B[v][y] for (u, v) in R)
    return Z

def circle_bounds(n, m):                 # circle sampled at 2*n*m points, midpoints included
    G = 2 * n * m
    pts = [2 * PI * k / G for k in range(G)]
    arcd = lambda s, t: min(abs(s - t), 2 * PI - abs(s - t))
    root = [2 * PI * k / n for k in range(n)]
    haus = max(min(arcd(p, q) for q in root) for p in pts)
    R = []                               # each sample paired with its nearest root(s)
    for p in pts:
        near = min(arcd(p, q) for q in root)
        R += [(p, q) for q in root if arcd(p, q) <= near + 1e-12]
    distort = max(abs(arcd(p, s) - arcd(q, t)) for (p, q) in R for (s, t) in R)
    return haus, distort / 2

def net_formula(n, eps):                 # fewest closed eps-balls covering C_n
    k = min(int(eps * n / (2 * PI) + 1e-12), (n - 1) // 2)
    return -(-n // (2 * k + 1))

def net_greedy(n, eps):                  # walk round from every start, best count
    D, best = roots(n), n
    for s in range(n):
        covered, used, i = [False] * n, 0, s
        while not all(covered):
            j = i                        # farthest point ahead that still covers i
            while D[i][(j + 1) % n] <= eps + 1e-12 and (j + 1) % n != i: j = (j + 1) % n
            used += 1
            for t in range(n):
                if D[j][t] <= eps + 1e-12: covered[t] = True
            i = next((t for t in range(s, s + n) if not covered[t % n]), s) % n
        best = min(best, used)
    return best

P1, T2, T3, T4, C3, C6, C12 = simplex(1), simplex(2), simplex(3), simplex(4), roots(3), roots(6), roots(12)
print("one point vs triangle: brute %.6f, diam/2 %.6f" % (gh_brute(P1, T3), diam(T3) / 2))
print("one point vs C_12: brute %.6f, diam/2 %.6f" % (gh_brute(P1, C12), diam(C12) / 2))
g23, g23all, ncorr = gh_brute(T2, T3), *gh_all_relations(T2, T3)
print("two points vs triangle: by maps %.6f, all %d correspondences %.6f" % (g23, ncorr, g23all))
Rbest = [(0, 0), (0, 1), (1, 2)]
Z = glue(T2, T3, Rbest, 0.5)
yn = lambda c: "yes" if c else "no"
tri = all(Z[i][k] <= Z[i][j] + Z[j][k] + 1e-12 for i in range(5) for j in range(5) for k in range(5))
hz = max(max(min(Z[i][j] for j in range(2, 5)) for i in range(2)), max(min(Z[i][j] for j in range(2)) for i in range(2, 5)))
cross = [Z[i][j] for i in range(2) for j in range(2, 5)]
print("glued space: triangle rule %s, Hausdorff %.6f, cross distances %.6f to %.6f" % (yn(tri), hz, min(cross), max(cross)))
print("n, Hausdorff in circle, half distortion, pi/n, diameter floor, gap floor")
rows = []
for n in (3, 4, 6, 12, 24):
    h, hd = circle_bounds(n, 4)
    low, gap = (PI - diam(roots(n))) / 2, min(roots(n)[0][1:]) / 2   # gap: rim is connected
    rows.append((n, h, hd, gap))
    print("%d, %.6f, %.6f, %.6f, %.6f, %.6f" % (n, h, hd, PI / n, low, gap))
print("C_12 to circle exactly %.6f rad = %.1f degrees; neighbouring marks %.6f apart" % (PI / 12, 180 / 12, C12[0][1]))
g36 = gh_brute(C3, C6)
print("C_3 vs C_6: brute %.6f, Hausdorff of C_3 inside C_6 %.6f, diameter bound %.6f" % (g36, PI / 3, (diam(C6) - diam(C3)) / 2))
nets = [net_formula(n, 0.5) for n in range(1, 1001)]
same = all(net_formula(n, 0.5) == net_greedy(n, 0.5) for n in range(1, 61))
print("eps 0.5 nets for C_n, n = 3, 6, 12, 13, 100: %s; max over n <= 1000: %d at n = %d; formula = greedy: %s"
      % ([nets[n - 1] for n in (3, 6, 12, 13, 100)], max(nets), nets.index(max(nets)) + 1, yn(same)))
print("circle: net %d balls; packing cap 2*pi/eps = %.4f" % (math.ceil(PI / 0.5), 2 * PI / 0.5))
print("surfaces K >= 0, diam <= pi: cap (2 pi/eps)^2 = %.4f; unit sphere, k = 1: 2/(1 - cos(eps/2)) = %.4f"
      % ((2 * PI / 0.5) ** 2, 2 / (1 - math.cos(0.25))))
g34 = gh_brute(T3, T4)
print("simplices: diameter 1, eps 0.5 nets need n balls; gh(T3, T4) = %.6f, gh(T2, T3) = %.6f" % (g34, g23))
fmap = dis(T2, T3, [(0, 0), (1, 1)])
print("mistakes: forget the half %.6f; one-way map only %.6f; C_3 inside C_6 %.6f" % (2 * g23, fmap / 2, PI / 3))
xy = lambda t: "(%.2f, %.2f)" % (210 + 150 * math.sin(t), 210 - 150 * math.cos(t))
print("figure, centre (210, 210), radius 150, roots 0 1 3 at %s %s %s, farthest point %s"
      % (xy(0), xy(PI / 6), xy(PI / 2), xy(PI / 12)))
assert abs(gh_brute(P1, T3) - diam(T3) / 2) < 1e-12 and abs(gh_brute(P1, C12) - PI / 2) < 1e-12
assert abs(g23 - 0.5) < 1e-12 and abs(g23all - g23) < 1e-12 and tri and abs(hz - 0.5) < 1e-12
assert all(abs(h - PI / n) < 1e-9 and abs(hd - PI / n) < 1e-9 and abs(gap - h) < 1e-9 for (n, h, hd, gap) in rows)
assert abs(g36 - (diam(C6) - diam(C3)) / 2) < 1e-12 and g36 < PI / 3 - 0.1
assert same and max(nets) == int(2 * PI / 0.5) and abs(g34 - 0.5) < 1e-12
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
one point vs triangle: brute 0.500000, diam/2 0.500000
one point vs C_12: brute 1.570796, diam/2 1.570796
two points vs triangle: by maps 0.500000, all 25 correspondences 0.500000
glued space: triangle rule yes, Hausdorff 0.500000, cross distances 0.500000 to 1.500000
n, Hausdorff in circle, half distortion, pi/n, diameter floor, gap floor
3, 1.047198, 1.047198, 1.047198, 0.523599, 1.047198
4, 0.785398, 0.785398, 0.785398, 0.000000, 0.785398
6, 0.523599, 0.523599, 0.523599, 0.000000, 0.523599
12, 0.261799, 0.261799, 0.261799, 0.000000, 0.261799
24, 0.130900, 0.130900, 0.130900, 0.000000, 0.130900
C_12 to circle exactly 0.261799 rad = 15.0 degrees; neighbouring marks 0.523599 apart
C_3 vs C_6: brute 0.523599, Hausdorff of C_3 inside C_6 1.047198, diameter bound 0.523599
eps 0.5 nets for C_n, n = 3, 6, 12, 13, 100: [3, 6, 12, 5, 7]; max over n <= 1000: 12 at n = 12; formula = greedy: yes
circle: net 7 balls; packing cap 2*pi/eps = 12.5664
surfaces K >= 0, diam <= pi: cap (2 pi/eps)^2 = 157.9137; unit sphere, k = 1: 2/(1 - cos(eps/2)) = 64.3344
simplices: diameter 1, eps 0.5 nets need n balls; gh(T3, T4) = 0.500000, gh(T2, T3) = 0.500000
mistakes: forget the half 1.000000; one-way map only 0.000000; C_3 inside C_6 1.047198
figure, centre (210, 210), radius 150, roots 0 1 3 at (210.00, 60.00) (285.00, 80.10) (360.00, 210.00), farthest point (248.82, 65.11)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Gromov-Hausdorff distance -- the same check as the Python, in Rust.  No crates.
// A finite metric space is a table of distances.  Road one searches every
// correspondence (every pairing in which each point has a partner); road two
// builds an actual common space and measures the Hausdorff distance in it.
use std::f64::consts::PI;
type M = Vec<Vec<f64>>;

fn simplex(n: usize) -> M {              // n points, every two at distance 1
    (0..n).map(|i| (0..n).map(|j| if i == j { 0.0 } else { 1.0 }).collect()).collect()
}
fn roots(n: usize) -> M {                // n-th roots of unity, arc distance
    let st = |i: usize, j: usize| { let d = if i > j { i - j } else { j - i }; d.min(n - d) as f64 };
    (0..n).map(|i| (0..n).map(|j| st(i, j) * 2.0 * PI / n as f64).collect()).collect()
}
fn diam(a: &M) -> f64 { a.iter().flatten().cloned().fold(0.0, f64::max) }
fn dis(a: &M, b: &M, r: &[(usize, usize)]) -> f64 {   // distortion: worst mismatch
    let mut d: f64 = 0.0;
    for &(x, y) in r { for &(u, v) in r { d = d.max((a[x][u] - b[y][v]).abs()) } }
    d
}
fn next(c: &mut Vec<usize>, base: usize) -> bool {    // odometer over all maps
    for k in 0..c.len() { c[k] += 1; if c[k] < base { return true } c[k] = 0 }
    false
}
fn gh_brute(a: &M, b: &M) -> f64 {       // every correspondence holds graph(f) + graph(h)
    let (na, nb) = (a.len(), b.len());
    let (mut best, mut f) = (f64::INFINITY, vec![0; na]);
    loop {
        let mut h = vec![0; nb];
        loop {
            let mut r: Vec<(usize, usize)> = (0..na).map(|i| (i, f[i])).collect();
            for j in 0..nb { if !r.contains(&(h[j], j)) { r.push((h[j], j)) } }
            best = best.min(dis(a, b, &r));
            if !next(&mut h, na) { break }
        }
        if !next(&mut f, nb) { break }
    }
    best / 2.0
}
fn gh_all_relations(a: &M, b: &M) -> (f64, usize) {  // 2^(ab) subsets, keep correspondences
    let pairs: Vec<(usize, usize)> = (0..a.len()).flat_map(|i| (0..b.len()).map(move |j| (i, j))).collect();
    let (mut best, mut count) = (f64::INFINITY, 0);
    for mask in 1u32..(1 << pairs.len()) {
        let r: Vec<(usize, usize)> = (0..pairs.len()).filter(|k| mask >> k & 1 == 1).map(|k| pairs[k]).collect();
        if (0..a.len()).all(|x| r.iter().any(|p| p.0 == x)) && (0..b.len()).all(|y| r.iter().any(|p| p.1 == y)) {
            count += 1;
            best = best.min(dis(a, b, &r));
        }
    }
    (best / 2.0, count)
}
fn glue(a: &M, b: &M, r: &[(usize, usize)], rr: f64) -> M {  // one metric on A and B together
    let (na, nb) = (a.len(), b.len());
    let mut z = vec![vec![0.0; na + nb]; na + nb];
    for i in 0..na + nb { for j in 0..na + nb {
        z[i][j] = if i < na && j < na { a[i][j] } else if i >= na && j >= na { b[i - na][j - na] } else {
            let (x, y) = if i < na { (i, j - na) } else { (j, i - na) };
            r.iter().map(|&(u, v)| a[x][u] + rr + b[v][y]).fold(f64::INFINITY, f64::min)
        };
    } }
    z
}
fn arcd(s: f64, t: f64) -> f64 { (s - t).abs().min(2.0 * PI - (s - t).abs()) }
fn circle_bounds(n: usize, m: usize) -> (f64, f64) {  // circle sampled at 2nm points
    let g = 2 * n * m;
    let pts: Vec<f64> = (0..g).map(|k| 2.0 * PI * k as f64 / g as f64).collect();
    let root: Vec<f64> = (0..n).map(|k| 2.0 * PI * k as f64 / n as f64).collect();
    let near = |p: f64| root.iter().map(|&q| arcd(p, q)).fold(f64::INFINITY, f64::min);
    let haus = pts.iter().map(|&p| near(p)).fold(0.0, f64::max);
    let mut r: Vec<(f64, f64)> = Vec::new();         // each sample with its nearest root(s)
    for &p in &pts { for &q in &root { if arcd(p, q) <= near(p) + 1e-12 { r.push((p, q)) } } }
    let mut d: f64 = 0.0;
    for &(p, q) in &r { for &(s, t) in &r { d = d.max((arcd(p, s) - arcd(q, t)).abs()) } }
    (haus, d / 2.0)
}
fn net_formula(n: usize, eps: f64) -> usize {         // fewest closed eps-balls covering C_n
    let k = ((eps * n as f64 / (2.0 * PI) + 1e-12) as usize).min((n - 1) / 2);
    (n + 2 * k) / (2 * k + 1)
}
fn net_greedy(n: usize, eps: f64) -> usize {          // walk round from every start, best count
    let (d, mut best) = (roots(n), n);
    for s in 0..n {
        let (mut covered, mut used, mut i) = (vec![false; n], 0, s);
        while !covered.iter().all(|&c| c) {
            let mut j = i;                                 // farthest point ahead still covering i
            while d[i][(j + 1) % n] <= eps + 1e-12 && (j + 1) % n != i { j = (j + 1) % n }
            used += 1;
            for t in 0..n { if d[j][t] <= eps + 1e-12 { covered[t] = true } }
            i = (s..s + n).find(|&t| !covered[t % n]).unwrap_or(s) % n;
        }
        best = best.min(used);
    }
    best
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn xy(t: f64) -> String { format!("({:.2}, {:.2})", 210.0 + 150.0 * t.sin(), 210.0 - 150.0 * t.cos()) }

fn main() {
    let (p1, t2, t3, t4) = (simplex(1), simplex(2), simplex(3), simplex(4));
    let (c3, c6, c12) = (roots(3), roots(6), roots(12));
    let (g1t, g1c) = (gh_brute(&p1, &t3), gh_brute(&p1, &c12));
    println!("one point vs triangle: brute {:.6}, diam/2 {:.6}", g1t, diam(&t3) / 2.0);
    println!("one point vs C_12: brute {:.6}, diam/2 {:.6}", g1c, diam(&c12) / 2.0);
    let g23 = gh_brute(&t2, &t3);
    let (g23all, ncorr) = gh_all_relations(&t2, &t3);
    println!("two points vs triangle: by maps {:.6}, all {} correspondences {:.6}", g23, ncorr, g23all);
    let z = glue(&t2, &t3, &[(0, 0), (0, 1), (1, 2)], 0.5);
    let tri = (0..5).all(|i| (0..5).all(|j| (0..5).all(|k| z[i][k] <= z[i][j] + z[j][k] + 1e-12)));
    let h1 = (0..2).map(|i| (2..5).map(|j| z[i][j]).fold(f64::INFINITY, f64::min)).fold(0.0, f64::max);
    let h2 = (2..5).map(|i| (0..2).map(|j| z[i][j]).fold(f64::INFINITY, f64::min)).fold(0.0, f64::max);
    let hz = h1.max(h2);
    let cross: Vec<f64> = (0..2).flat_map(|i| (2..5).map(move |j| (i, j))).map(|(i, j)| z[i][j]).collect();
    println!("glued space: triangle rule {}, Hausdorff {:.6}, cross distances {:.6} to {:.6}", yn(tri), hz,
             cross.iter().cloned().fold(f64::INFINITY, f64::min), cross.iter().cloned().fold(0.0, f64::max));
    println!("n, Hausdorff in circle, half distortion, pi/n, diameter floor, gap floor");
    let mut rows = Vec::new();
    for n in [3usize, 4, 6, 12, 24] {
        let (h, hd) = circle_bounds(n, 4);
        let low = (PI - diam(&roots(n))) / 2.0;
        let gap = roots(n)[0][1..].iter().cloned().fold(f64::INFINITY, f64::min) / 2.0;  // rim is connected
        rows.push((n, h, hd, gap));
        println!("{}, {:.6}, {:.6}, {:.6}, {:.6}, {:.6}", n, h, hd, PI / n as f64, low, gap);
    }
    println!("C_12 to circle exactly {:.6} rad = {:.1} degrees; neighbouring marks {:.6} apart", PI / 12.0, 180.0 / 12.0, c12[0][1]);
    let g36 = gh_brute(&c3, &c6);
    println!("C_3 vs C_6: brute {:.6}, Hausdorff of C_3 inside C_6 {:.6}, diameter bound {:.6}", g36, PI / 3.0,
             (diam(&c6) - diam(&c3)) / 2.0);
    let nets: Vec<usize> = (1..=1000).map(|n| net_formula(n, 0.5)).collect();
    let same = (1..=60).all(|n| net_formula(n, 0.5) == net_greedy(n, 0.5));
    let mx = *nets.iter().max().unwrap();
    let at = nets.iter().position(|&v| v == mx).unwrap() + 1;
    let pick: Vec<usize> = [3usize, 6, 12, 13, 100].iter().map(|&n| nets[n - 1]).collect();
    println!("eps 0.5 nets for C_n, n = 3, 6, 12, 13, 100: {:?}; max over n <= 1000: {} at n = {}; formula = greedy: {}",
             pick, mx, at, yn(same));
    println!("circle: net {} balls; packing cap 2*pi/eps = {:.4}", (PI / 0.5).ceil() as usize, 2.0 * PI / 0.5);
    println!("surfaces K >= 0, diam <= pi: cap (2 pi/eps)^2 = {:.4}; unit sphere, k = 1: 2/(1 - cos(eps/2)) = {:.4}",
             (2.0 * PI / 0.5).powi(2), 2.0 / (1.0 - 0.25f64.cos()));
    let g34 = gh_brute(&t3, &t4);
    println!("simplices: diameter 1, eps 0.5 nets need n balls; gh(T3, T4) = {:.6}, gh(T2, T3) = {:.6}", g34, g23);
    let fmap = dis(&t2, &t3, &[(0, 0), (1, 1)]);
    println!("mistakes: forget the half {:.6}; one-way map only {:.6}; C_3 inside C_6 {:.6}", 2.0 * g23, fmap / 2.0, PI / 3.0);
    println!("figure, centre (210, 210), radius 150, roots 0 1 3 at {} {} {}, farthest point {}",
             xy(0.0), xy(PI / 6.0), xy(PI / 2.0), xy(PI / 12.0));
    assert!((g1t - diam(&t3) / 2.0).abs() < 1e-12 && (g1c - PI / 2.0).abs() < 1e-12);
    assert!((g23 - 0.5).abs() < 1e-12 && (g23all - g23).abs() < 1e-12 && tri && (hz - 0.5).abs() < 1e-12);
    assert!(rows.iter().all(|&(n, h, hd, gap)| (h - PI / n as f64).abs() < 1e-9 && (hd - PI / n as f64).abs() < 1e-9
        && (gap - h).abs() < 1e-9));
    assert!((g36 - (diam(&c6) - diam(&c3)) / 2.0).abs() < 1e-12 && g36 < PI / 3.0 - 0.1);
    assert!(same && mx == (2.0 * PI / 0.5) as usize && (g34 - 0.5).abs() < 1e-12);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
one point vs triangle: brute 0.500000, diam/2 0.500000
one point vs C_12: brute 1.570796, diam/2 1.570796
two points vs triangle: by maps 0.500000, all 25 correspondences 0.500000
glued space: triangle rule yes, Hausdorff 0.500000, cross distances 0.500000 to 1.500000
n, Hausdorff in circle, half distortion, pi/n, diameter floor, gap floor
3, 1.047198, 1.047198, 1.047198, 0.523599, 1.047198
4, 0.785398, 0.785398, 0.785398, 0.000000, 0.785398
6, 0.523599, 0.523599, 0.523599, 0.000000, 0.523599
12, 0.261799, 0.261799, 0.261799, 0.000000, 0.261799
24, 0.130900, 0.130900, 0.130900, 0.000000, 0.130900
C_12 to circle exactly 0.261799 rad = 15.0 degrees; neighbouring marks 0.523599 apart
C_3 vs C_6: brute 0.523599, Hausdorff of C_3 inside C_6 1.047198, diameter bound 0.523599
eps 0.5 nets for C_n, n = 3, 6, 12, 13, 100: [3, 6, 12, 5, 7]; max over n <= 1000: 12 at n = 12; formula = greedy: yes
circle: net 7 balls; packing cap 2*pi/eps = 12.5664
surfaces K >= 0, diam <= pi: cap (2 pi/eps)^2 = 157.9137; unit sphere, k = 1: 2/(1 - cos(eps/2)) = 64.3344
simplices: diameter 1, eps 0.5 nets need n balls; gh(T3, T4) = 0.500000, gh(T2, T3) = 0.500000
mistakes: forget the half 1.000000; one-way map only 0.000000; C_3 inside C_6 1.047198
figure, centre (210, 210), radius 150, roots 0 1 3 at (210.00, 60.00) (285.00, 80.10) (360.00, 210.00), farthest point (248.82, 65.11)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the pairing formula and Gromov's criterion for all compact metric spaces, and the exact distance from the marks to the rim.

- Take two compact metric spaces, each with at least one point. Then their Gromov-Hausdorff distance is half the smallest distortion of any correspondence between them.
- Take a family of compact metric spaces with a diameter cap $`D`$ and a ball count $`N(\varepsilon)`$ for every $`\varepsilon > 0`$. Then every sequence of members has a subsequence converging in $`d_{GH}`$ to a compact metric space.
- Take the marks $`C_n`$ on the rim, with $`n \ge 2`$. Then $`d_{GH}(C_n, S^1) = \pi/n`$ exactly, so finer samples converge to the rim.
- There are exactly 25 correspondences between the two towns and the triangle's three corners.
- Any pairing of the three corners with the two towns sends two corners to one town.

The other worked numbers, the diameter bounds and the ball counts are left to the Python and Rust checks.

```lean
-- Gromov-Hausdorff distance: the distance between two compact metric spaces is half the smallest distortion of a correspondence, uniformly totally bounded families have convergent subsequences, and n evenly spaced marks on the unit circle are exactly pi/n from it.
import Mathlib.Topology.MetricSpace.GromovHausdorff
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

open Filter Topology GromovHausdorff Real

/-- A correspondence between `X` and `Y`: a set of pairs in which every point of `X`
and every point of `Y` has at least one partner. -/
def IsCorrespondence {X Y : Type*} (R : Set (X × Y)) : Prop :=
  (∀ x : X, ∃ y : Y, (x, y) ∈ R) ∧ ∀ y : Y, ∃ x : X, (x, y) ∈ R

/-- The distortion of a set of pairs: the worst mismatch `|d_X(x, x') - d_Y(y, y')|`
over two pairs `(x, y)` and `(x', y')` in it. -/
noncomputable def distortion {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (R : Set (X × Y)) : ℝ :=
  ⨆ (p : R) (q : R), |dist p.1.1 q.1.1 - dist p.1.2 q.1.2|

theorem distortion_nonneg {X Y : Type*} [MetricSpace X] [MetricSpace Y] (R : Set (X × Y)) :
    0 ≤ distortion R :=
  Real.iSup_nonneg fun _ => Real.iSup_nonneg fun _ => abs_nonneg _

#print axioms distortion_nonneg

theorem distortion_le_of_forall {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (R : Set (X × Y)) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ p ∈ R, ∀ q ∈ R, |dist p.1 q.1 - dist p.2 q.2| ≤ c) : distortion R ≤ c :=
  Real.iSup_le (fun p => Real.iSup_le (fun q => h p.1 p.2 q.1 q.2) hc) hc

#print axioms distortion_le_of_forall

theorem le_distortion_of_mem {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] (R : Set (X × Y)) {p q : X × Y} (hp : p ∈ R)
    (hq : q ∈ R) : |dist p.1 q.1 - dist p.2 q.2| ≤ distortion R := by
  set C := Metric.diam (Set.univ : Set X) + Metric.diam (Set.univ : Set Y)
  have hb : ∀ a b : X × Y, |dist a.1 b.1 - dist a.2 b.2| ≤ C := by
    intro a b
    have h1 : dist a.1 b.1 ≤ Metric.diam (Set.univ : Set X) :=
      Metric.dist_le_diam_of_mem isCompact_univ.isBounded (Set.mem_univ _) (Set.mem_univ _)
    have h2 : dist a.2 b.2 ≤ Metric.diam (Set.univ : Set Y) :=
      Metric.dist_le_diam_of_mem isCompact_univ.isBounded (Set.mem_univ _) (Set.mem_univ _)
    rw [abs_le]
    constructor <;> nlinarith [dist_nonneg (x := a.1) (y := b.1), dist_nonneg (x := a.2) (y := b.2)]
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hb p p)
  have inner : ∀ a : R, BddAbove (Set.range fun b : R => |dist a.1.1 b.1.1 - dist a.1.2 b.1.2|) :=
    fun a => ⟨C, by rintro _ ⟨b, rfl⟩; exact hb _ _⟩
  have outer : BddAbove (Set.range fun a : R => ⨆ b : R, |dist a.1.1 b.1.1 - dist a.1.2 b.1.2|) :=
    ⟨C, by rintro _ ⟨a, rfl⟩; exact Real.iSup_le (fun b => hb _ _) hC⟩
  exact le_ciSup_of_le outer ⟨p, hp⟩ (le_ciSup (inner ⟨p, hp⟩) ⟨q, hq⟩)

#print axioms le_distortion_of_mem

theorem ghDist_le_half_distortion (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y] (R : Set (X × Y))
    (hR : IsCorrespondence R) : ghDist X Y ≤ distortion R / 2 := by
  refine le_of_forall_pos_le_add fun δ δ0 => ?_
  obtain ⟨x0⟩ := ‹Nonempty X›
  obtain ⟨y0, hy0⟩ := hR.1 x0
  have : Nonempty R := ⟨⟨(x0, y0), hy0⟩⟩
  set ε := distortion R / 2 + δ with hε
  have ε0 : 0 < ε := by have := distortion_nonneg R; linarith
  have H : ∀ p q : R, |dist (p.1.1) (q.1.1) - dist (p.1.2) (q.1.2)| ≤ 2 * ε := by
    intro p q
    have := le_distortion_of_mem R p.2 q.2
    linarith
  let _ : MetricSpace (X ⊕ Y) :=
    Metric.glueMetricApprox (fun p : R => p.1.1) (fun p : R => p.1.2) ε ε0 H
  let Fl := @Sum.inl X Y
  let Fr := @Sum.inr X Y
  have Il : Isometry Fl := Isometry.of_dist_eq fun x y => rfl
  have Ir : Isometry Fr := Isometry.of_dist_eq fun x y => rfl
  have h1 : ghDist X Y ≤ Metric.hausdorffDist (Set.range Fl) (Set.range Fr) :=
    ghDist_le_hausdorffDist Il Ir
  have h2 : Metric.hausdorffDist (Set.range Fl) (Set.range Fr) ≤ ε := by
    refine Metric.hausdorffDist_le_of_mem_dist ε0.le ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨y, hy⟩ := hR.1 x
      refine ⟨Fr y, Set.mem_range_self _, le_of_eq ?_⟩
      exact Metric.glueDist_glued_points (fun p : R => p.1.1) (fun p : R => p.1.2) ε ⟨(x, y), hy⟩
    · rintro _ ⟨y, rfl⟩
      obtain ⟨x, hx⟩ := hR.2 y
      refine ⟨Fl x, Set.mem_range_self _, le_of_eq ?_⟩
      rw [dist_comm]
      exact Metric.glueDist_glued_points (fun p : R => p.1.1) (fun p : R => p.1.2) ε ⟨(x, y), hx⟩
  linarith

#print axioms ghDist_le_half_distortion

/-- The pairing formula: the Gromov-Hausdorff distance between two compact metric spaces
equals half the smallest distortion of any correspondence between them. -/
theorem ghDist_eq_half_inf_distortion (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y] :
    ghDist X Y = (1 / 2) * ⨅ R : {R : Set (X × Y) // IsCorrespondence R}, distortion R.1 := by
  have hcorr : IsCorrespondence (Set.univ : Set (X × Y)) :=
    ⟨fun x => ⟨Classical.arbitrary Y, trivial⟩, fun y => ⟨Classical.arbitrary X, trivial⟩⟩
  have : Nonempty {R : Set (X × Y) // IsCorrespondence R} := ⟨⟨_, hcorr⟩⟩
  have bdd : BddBelow (Set.range fun R : {R : Set (X × Y) // IsCorrespondence R} =>
      distortion R.1) := ⟨0, by rintro _ ⟨R, rfl⟩; exact distortion_nonneg _⟩
  set S := ⨅ R : {R : Set (X × Y) // IsCorrespondence R}, distortion R.1 with hS
  apply le_antisymm
  · have : 2 * ghDist X Y ≤ S := le_ciInf fun R => by
      have := ghDist_le_half_distortion X Y R.1 R.2
      linarith
    linarith
  · set r := ghDist X Y
    let Φ := optimalGHInjl X Y
    let Ψ := optimalGHInjr X Y
    have hΦ : Isometry Φ := isometry_optimalGHInjl X Y
    have hΨ : Isometry Ψ := isometry_optimalGHInjr X Y
    have hH : Metric.hausdorffDist (Set.range Φ) (Set.range Ψ) = r := hausdorffDist_optimal
    have fin : Metric.hausdorffEDist (Set.range Φ) (Set.range Ψ) ≠ ⊤ :=
      Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded (Set.range_nonempty _)
        (Set.range_nonempty _) (isCompact_range hΦ.continuous).isBounded
        (isCompact_range hΨ.continuous).isBounded
    suffices S ≤ 2 * r by linarith
    refine le_of_forall_pos_le_add fun ε ε0 => ?_
    let R : Set (X × Y) := {p | dist (Φ p.1) (Ψ p.2) < r + ε / 2}
    have hRc : IsCorrespondence R := by
      constructor
      · intro x
        obtain ⟨_, ⟨y, rfl⟩, hy⟩ := Metric.exists_dist_lt_of_hausdorffDist_lt (r := r + ε / 2)
          (Set.mem_range_self x) (by rw [hH]; linarith) fin
        exact ⟨y, hy⟩
      · intro y
        obtain ⟨_, ⟨x, rfl⟩, hx⟩ := Metric.exists_dist_lt_of_hausdorffDist_lt' (r := r + ε / 2)
          (Set.mem_range_self y) (by rw [hH]; linarith) fin
        exact ⟨x, hx⟩
    have hr : 0 ≤ r := by rw [← hH]; exact Metric.hausdorffDist_nonneg
    have hdis : distortion R ≤ 2 * r + ε := by
      refine distortion_le_of_forall R (by linarith) ?_
      intro p hp q hq
      have hp' : dist (Φ p.1) (Ψ p.2) < r + ε / 2 := hp
      have hq' : dist (Φ q.1) (Ψ q.2) < r + ε / 2 := hq
      rw [← hΦ.dist_eq, ← hΨ.dist_eq]
      have t1 := dist_triangle4 (Φ p.1) (Ψ p.2) (Ψ q.2) (Φ q.1)
      have t2 := dist_triangle4 (Ψ p.2) (Φ p.1) (Φ q.1) (Ψ q.2)
      rw [dist_comm (Ψ q.2) (Φ q.1)] at t1
      rw [dist_comm (Ψ p.2) (Φ p.1)] at t2
      rw [abs_le]
      constructor <;> linarith
    exact le_trans (ciInf_le bdd ⟨R, hRc⟩) hdis

/-- Gromov's compactness criterion: if every member of a family of compact metric spaces has
diameter at most `D` and, for every radius `ε > 0`, can be covered by at most `N ε` balls of
radius `ε`, then every sequence of members has a subsequence converging in the
Gromov-Hausdorff distance to a compact metric space. -/
theorem gromov_compactness_criterion (t : Set GHSpace) (D : ℝ) (N : ℝ → ℕ)
    (hdiam : ∀ p ∈ t, Metric.diam (Set.univ : Set p.Rep) ≤ D)
    (hcov : ∀ p ∈ t, ∀ ε > 0, ∃ s : Finset p.Rep, s.card ≤ N ε ∧
      ∀ x : p.Rep, ∃ c ∈ s, dist x c ≤ ε)
    (u : ℕ → GHSpace) (hu : ∀ n, u n ∈ t) :
    ∃ L : GHSpace, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (fun k => ghDist (u (φ k)).Rep L.Rep) atTop (𝓝 0) := by
  have hT : TotallyBounded t := by
    refine GromovHausdorff.totallyBounded (u := fun n : ℕ => 1 / ((n : ℝ) + 1))
      (K := fun n : ℕ => N (1 / ((n : ℝ) + 2))) tendsto_one_div_add_atTop_nhds_zero_nat hdiam ?_
    intro p hp n
    obtain ⟨s, hs, hc⟩ := hcov p hp (1 / ((n : ℝ) + 2)) (by positivity)
    refine ⟨(s : Set p.Rep), ?_, ?_⟩
    · rw [Finset.coe_sort_coe, Cardinal.mk_coe_finset]
      exact_mod_cast hs
    · intro x _
      obtain ⟨c, hcs, hd⟩ := hc x
      have hlt : 1 / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      exact Set.mem_iUnion₂.2 ⟨c, hcs, Metric.mem_ball.2 (lt_of_le_of_lt hd hlt)⟩
  have hK : IsCompact (closure t) := hT.closure.isCompact_of_isClosed isClosed_closure
  obtain ⟨L, -, φ, hφ, hlim⟩ := hK.tendsto_subseq (fun n => subset_closure (hu n))
  refine ⟨L, φ, hφ, ?_⟩
  have := (tendsto_iff_dist_tendsto_zero.1 hlim)
  simpa [Function.comp, dist_ghDist] using this

instance : Fact (0 < 2 * π) := ⟨two_pi_pos⟩

theorem circle_dist_coe_le (s t : ℝ) :
    dist (s : AddCircle (2 * π)) (t : AddCircle (2 * π)) ≤ |s - t| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub]
  exact (QuotientAddGroup.norm_mk_le_norm).trans_eq (Real.norm_eq_abs _)

#print axioms circle_dist_coe_le

theorem circle_marks_sep (n : ℕ) [NeZero n] (k j : Fin n) (hkj : k ≠ j) :
    2 * π / n ≤ dist ((2 * π * k / n : ℝ) : AddCircle (2 * π))
      ((2 * π * j / n : ℝ) : AddCircle (2 * π)) := by
  have hn : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  rw [dist_eq_norm, ← AddCircle.coe_sub, AddCircle.norm_eq]
  set m := round ((2 * π)⁻¹ * (2 * π * k / n - 2 * π * j / n))
  have heq : 2 * π * k / n - 2 * π * j / n - m * (2 * π) =
      2 * π * (((k : ℤ) - j - m * n : ℤ) : ℝ) / n := by
    push_cast
    field_simp
  rw [heq]
  have hz : ((k : ℤ) - j - m * n : ℤ) ≠ 0 := by
    intro h
    apply hkj
    have hk := k.isLt
    have hj := j.isLt
    have hm : m = 0 := by
      rcases lt_trichotomy m 0 with hm | hm | hm
      · have : m * (n : ℤ) ≤ -(n : ℤ) := by nlinarith
        omega
      · exact hm
      · have : (n : ℤ) ≤ m * (n : ℤ) := by nlinarith
        omega
    rw [hm] at h
    ext
    omega
  have h1 : (1 : ℝ) ≤ |(((k : ℤ) - j - m * n : ℤ) : ℝ)| := by
    exact_mod_cast Int.one_le_abs hz
  rw [abs_div, abs_mul, abs_of_pos two_pi_pos, abs_of_pos hn]
  apply div_le_div_of_nonneg_right _ hn.le
  nlinarith [two_pi_pos]

#print axioms circle_marks_sep

theorem circle_marks_cover (n : ℕ) [NeZero n] (z : AddCircle (2 * π)) :
    ∃ k : Fin n, dist z ((2 * π * k / n : ℝ) : AddCircle (2 * π)) ≤ π / n := by
  have hn : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  have hnz : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  induction z using QuotientAddGroup.induction_on with
  | H t =>
  set m := round (t * n / (2 * π))
  have h0 : 0 ≤ m % (n : ℤ) := Int.emod_nonneg _ hnz.ne'
  have h1 : m % (n : ℤ) < n := Int.emod_lt_of_pos _ hnz
  set k := (m % (n : ℤ)).toNat with hkdef
  have hk : (k : ℤ) = m % n := Int.toNat_of_nonneg h0
  have hklt : k < n := by omega
  refine ⟨⟨k, hklt⟩, ?_⟩
  have hdiv := Int.emod_def m n
  have hkr : (k : ℝ) = m - n * ((m / n : ℤ) : ℝ) := by
    have : (k : ℤ) = m - n * (m / n) := by omega
    exact_mod_cast this
  have eq : ((2 * π * ((⟨k, hklt⟩ : Fin n) : ℕ) / n : ℝ) : AddCircle (2 * π)) =
      ((2 * π * m / n : ℝ) : AddCircle (2 * π)) := by
    rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
    refine ⟨-(m / n), ?_⟩
    rw [zsmul_eq_mul]
    simp only [hkr]
    push_cast
    field_simp
    ring
  show dist ((t : ℝ) : AddCircle (2 * π)) _ ≤ _
  rw [eq]
  refine (circle_dist_coe_le _ _).trans ?_
  have : t - 2 * π * m / n = (2 * π / n) * (t * n / (2 * π) - m) := by
    field_simp
  rw [this, abs_mul, abs_of_pos (by positivity)]
  have := abs_sub_round (t * n / (2 * π))
  calc 2 * π / n * |t * n / (2 * π) - m| ≤ 2 * π / n * (1 / 2) :=
        mul_le_mul_of_nonneg_left this (by positivity)
    _ = π / n := by ring

#print axioms circle_marks_cover

/-- Finite samples converge to the circle: the `n` evenly spaced marks `2πk/n` on the circle
of radius 1 with arc distance (`AddCircle (2 * π)`), for `n ≥ 2`, are at Gromov-Hausdorff
distance exactly `π / n` from the whole circle. -/
theorem ghDist_marks_circle (n : ℕ) [NeZero n] (hn : 2 ≤ n) :
    ghDist (Set.range (fun k : Fin n => ((2 * π * k / n : ℝ) : AddCircle (2 * π))))
      (AddCircle (2 * π)) = π / n := by
  set M := Set.range (fun k : Fin n => ((2 * π * k / n : ℝ) : AddCircle (2 * π))) with hM
  have hnpos : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  apply le_antisymm
  · calc ghDist M (AddCircle (2 * π))
        ≤ Metric.hausdorffDist (Set.range (Subtype.val : M → AddCircle (2 * π)))
            (Set.range (id : AddCircle (2 * π) → AddCircle (2 * π))) :=
          ghDist_le_hausdorffDist isometry_subtype_coe isometry_id
      _ ≤ π / n := by
          refine Metric.hausdorffDist_le_of_mem_dist (by positivity) ?_ ?_
          · rintro x ⟨y, rfl⟩
            exact ⟨y.1, ⟨y.1, rfl⟩, by rw [dist_self]; positivity⟩
          · rintro y -
            obtain ⟨k, hk⟩ := circle_marks_cover n y
            exact ⟨_, ⟨⟨_, k, rfl⟩, rfl⟩, hk⟩
  · rw [ghDist_eq_half_inf_distortion]
    suffices h : 2 * π / n ≤ ⨅ R : {R : Set (M × AddCircle (2 * π)) // IsCorrespondence R},
        distortion R.1 by
      have : π / n = 1 / 2 * (2 * π / n) := by ring
      rw [this]
      exact mul_le_mul_of_nonneg_left h (by norm_num)
    have : Nonempty M := ⟨⟨_, ⟨0, rfl⟩⟩⟩
    have : Nonempty {R : Set (M × AddCircle (2 * π)) // IsCorrespondence R} :=
      ⟨⟨Set.univ, fun _ => ⟨0, trivial⟩, fun _ => ⟨Classical.arbitrary M, trivial⟩⟩⟩
    refine le_ciInf fun R => ?_
    by_contra hlt
    push Not at hlt
    set d := distortion R.1
    set δ := 2 * π / n - d with hδ
    have δpos : 0 < δ := by linarith
    choose f hf using R.2.2
    have sep : ∀ a b : M, a ≠ b → 2 * π / n ≤ dist a b := by
      rintro ⟨_, k, rfl⟩ ⟨_, j, rfl⟩ hab
      have hkj : k ≠ j := by
        rintro rfl
        exact hab rfl
      exact circle_marks_sep n k j hkj
    have loc : ∀ s t : ℝ, |s - t| < δ →
        f (s : AddCircle (2 * π)) = f (t : AddCircle (2 * π)) := by
      intro s t hst
      have h := le_distortion_of_mem R.1 (hf (s : AddCircle (2 * π))) (hf t)
      have h2 := circle_dist_coe_le s t
      by_contra hne
      have h3 := sep _ _ hne
      rw [abs_le] at h
      simp only at h
      linarith [h.2]
    have chain : ∀ K : ℕ, ∀ t : ℝ, 0 ≤ t → t ≤ K * (δ / 2) →
        f (t : AddCircle (2 * π)) = f ((0 : ℝ) : AddCircle (2 * π)) := by
      intro K
      induction K with
      | zero =>
        intro t h0 h1
        have : t = 0 := by simp at h1; linarith
        rw [this]
      | succ K ih =>
        intro t h0 h1
        by_cases ht : t ≤ δ / 2
        · apply loc
          rw [sub_zero, abs_of_nonneg h0]
          linarith
        · have e := ih (t - δ / 2) (by linarith) (by push_cast at h1; linarith)
          rw [← e]
          apply loc
          rw [show t - (t - δ / 2) = δ / 2 by ring, abs_of_pos (by linarith)]
          linarith
    obtain ⟨K, hK⟩ := exists_nat_ge (π / (δ / 2))
    have hπ : π ≤ K * (δ / 2) := by
      rwa [div_le_iff₀ (by linarith)] at hK
    have e := chain K π pi_pos.le hπ
    have h := le_distortion_of_mem R.1 (hf ((0 : ℝ) : AddCircle (2 * π))) (hf (π : AddCircle (2 * π)))
    simp only at h
    rw [e, dist_self] at h
    have hd : dist ((0 : ℝ) : AddCircle (2 * π)) (π : AddCircle (2 * π)) = π := by
      rw [dist_comm, dist_eq_norm, ← AddCircle.coe_sub, sub_zero]
      have := AddCircle.norm_half_period_eq (p := 2 * π)
      rw [abs_of_pos two_pi_pos, show 2 * π / 2 = π by ring] at this
      exact this
    rw [hd, zero_sub, abs_neg, abs_of_pos pi_pos] at h
    have : 2 * π / n ≤ π := by
      rw [div_le_iff₀ hnpos]
      nlinarith [pi_pos]
    linarith

-- Two towns against the triangle: all 25 correspondences between 2 points and 3 points.
example : ((Finset.univ : Finset (Finset (Fin 2 × Fin 3))).filter
    (fun R => (∀ x, ∃ y, (x, y) ∈ R) ∧ ∀ y, ∃ x, (x, y) ∈ R)).card = 25 := by decide

-- Three corners, two towns: every pairing sends two corners to one town.
example : ∀ f : Fin 3 → Fin 2, ¬ Function.Injective f := by decide

#print axioms ghDist_eq_half_inf_distortion
#print axioms gromov_compactness_criterion
#print axioms ghDist_marks_circle
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'distortion_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'distortion_le_of_forall' depends on axioms: [propext, Classical.choice, Quot.sound]
'le_distortion_of_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ghDist_le_half_distortion' depends on axioms: [propext, Classical.choice, Quot.sound]
'circle_dist_coe_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'circle_marks_sep' depends on axioms: [propext, Classical.choice, Quot.sound]
'circle_marks_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'ghDist_eq_half_inf_distortion' depends on axioms: [propext, Classical.choice, Quot.sound]
'gromov_compactness_criterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'ghDist_marks_circle' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does the bound keep halving? Change `for n in (3, 4, 6, 12, 24):` to `for n in (3, 4, 6, 12, 24, 48):`. The new row reads 0.065450 four times, $`\pi/48`$, and every assert still passes.
> - Guess first: are larger simplices farther apart? Change `simplex(4)` in the line that builds `T4` to `simplex(5)`. The triangle against five points is still 0.500000 apart.
> - Guess first: can the glued space use a smaller toll? Change `glue(T2, T3, Rbest, 0.5)` to `glue(T2, T3, Rbest, 0.4)`. The triangle rule fails ("no"), the Hausdorff distance reads 0.400000, and an assert stops the run.
> - Guess first: how many balls of radius 0.3? Change `net_formula(n, 0.5) for n in range(1, 1001)` to use 0.3. The largest count becomes 20, at $`n = 20`$, which is $`2\pi/0.3`$ rounded down; the last assert stops the run, since it pins the radius 0.5.

---

## The usual mistake

> [!warning]
> **Measuring the Hausdorff distance in the obvious shared home and calling it the Gromov-Hausdorff distance.** $`C_3`$ sits inside $`C_6`$ at Hausdorff distance 1.047198, but the true distance is 0.523599: a better pairing sends neighbouring marks of $`C_6`$ to one mark of $`C_3`$. One home gives only an upper bound.
>
> - **Forgetting the half.** The best distortion for two towns against the triangle is 1; the distance is 0.5, not 1.000000.
> - **Pairing one way only.** Placing the two towns on two corners of the triangle keeps every distance, distortion 0.000000, yet the spaces differ: the third corner was never paired.
> - **Taking bounded diameter for precompact.** The simplices $`\Delta_n`$ all have diameter 1, yet each pair is 0.500000 apart, since $`\Delta_n`$ needs $`n`$ balls of radius 0.5.

---

## Where you meet it in real life

- **Shape matching.** Two 3D scans of one object come in unrelated frames. Mémoli and Sapiro (Sources) compare them by this distance, using bounds, since the exact search over correspondences grows exponentially: already 25 for 2 and 3 points.
- **Topological data analysis.** Persistence diagrams of two clouds' Rips complexes (points joined when closer than a chosen scale) are at most twice the clouds' Gromov-Hausdorff distance apart, in bottleneck distance (Chazal and coauthors, Sources). This carries [Persistence diagram and stability](../../17-Topology/06-Topological%20Data%20Analysis/04-persistence-diagrams-and-stability.md) to clouds in different frames.
- **Limits of curved spaces.** Bishop-Gromov plus this criterion gives limits of manifolds with a Ricci lower bound and bounded diameter. The limits can have singular points.
- **Groups of polynomial growth.** Gromov introduced the criterion in 1981 to prove that a group whose balls grow no faster than a power of the radius has a nilpotent subgroup of finite index: in it, nesting the commutator $`xyx^{-1}y^{-1}`$ a fixed number of times always gives the identity. He shrank the group's Cayley graph by larger and larger factors and took a limit (Sources).

> **Say it back**
> Two metric spaces with no shared home are compared by pairing their points, every point on both sides getting a partner. The distortion of a pairing is the worst mismatch of distances, and the Gromov-Hausdorff distance is half the best distortion. It equals the best Hausdorff distance over all shared homes, so a sample within $`\varepsilon`$ of a space is within $`\varepsilon`$ of it: 12 marks on a rim of radius 1 are exactly 0.2618 from it. A family with a diameter cap and a uniform ball count has a convergent subsequence in every sequence, and Bishop-Gromov supplies such families.

---

## What this builds on

- [Length and geodesic spaces](01-geodesic-and-length-spaces.md): the arc distance on the rim is the rim's length metric, the one every number here uses; a limit of length spaces in this distance is again a length space (Burago, Burago and Ivanov, Sources).
- [Bishop-Gromov](../05-Riemannian%20Geometry/14-bishop-gromov-volume-comparison.md): the volume ratio that caps the number of small balls, and its statement of Gromov's precompactness theorem, proved here.
- [Compactness three ways](../../17-Topology/01-Metric%20Spaces/06-compactness-in-metric-spaces.md): total boundedness and Heine-Borel, which the criterion lifts from points to whole spaces.
- [Persistence diagram and stability](../../17-Topology/06-Topological%20Data%20Analysis/04-persistence-diagrams-and-stability.md): the Hausdorff form of stability, which this distance carries to clouds in different frames.

## Where this goes next

- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): a group as a graph, compared at large scale; shrinking the graph and taking limits of this kind gives its asymptotic cones (the space seen from far away).
- [Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md): groups whose Cayley graphs, seen from far away, look like trees, such as the modular group SL(2, Z) of 2 × 2 integer matrices with determinant 1.
- [Growth of groups](07-growth-of-groups.md): how fast balls in a Cayley graph grow, and Gromov's polynomial growth theorem, whose proof runs on this criterion.

The exact search over correspondences grows exponentially with the number of points, and no fast exact method is known; how to compute or closely approximate the distance between large point clouds is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Burago, Dmitri, Yuri Burago, and Sergei Ivanov. *A Course in Metric Geometry*. Graduate Studies in Mathematics 33. American Mathematical Society, 2001. [doi:10.1090/gsm/033](https://doi.org/10.1090/gsm/033). Chapter 7: correspondences and distortion, the glued metric, completeness of the space of compact metric spaces, and Gromov's criterion with proof.
- Gromov, Misha. *Metric Structures for Riemannian and Non-Riemannian Spaces*. Modern Birkhäuser Classics. Birkhäuser, 2007. [doi:10.1007/978-0-8176-4583-0](https://doi.org/10.1007/978-0-8176-4583-0). Chapter 3: the distance between metric spaces and precompact families, by its inventor.
- Gromov, Michael. "Groups of polynomial growth and expanding maps." *Publications Mathématiques de l'IHÉS* 53 (1981): 53–78. [doi:10.1007/BF02698687](https://doi.org/10.1007/BF02698687). The compactness criterion's first use: limits of shrunk Cayley graphs.
- Mémoli, Facundo, and Guillermo Sapiro. "A theoretical and computational framework for isometry invariant recognition of point cloud data." *Foundations of Computational Mathematics* 5 (2005): 313–347. [doi:10.1007/s10208-004-0145-y](https://doi.org/10.1007/s10208-004-0145-y). Shape matching with this distance, and its sampling bounds.
- Chazal, Frédéric, David Cohen-Steiner, Leonidas Guibas, Facundo Mémoli, and Steve Oudot. "Gromov-Hausdorff stable signatures for shapes using persistence." *Computer Graphics Forum* 28 (2009): 1393–1403. [doi:10.1111/j.1467-8659.2009.01516.x](https://doi.org/10.1111/j.1467-8659.2009.01516.x). Persistence diagrams of Rips complexes move by at most twice this distance.
