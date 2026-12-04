# Length and geodesic spaces: distance as the length of the shortest path, and Hopf-Rinow for a complete, locally compact length space

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Length and geodesic spaces

---

## General Overview

A taxi in a grid city must go 3 blocks east and 2 blocks north. Along the streets, every route that never turns back is 5 blocks long, and there are exactly 10 of them. The distance, 5 blocks, is the length of a shortest route, and shortest routes are plentiful.

Now take a flat field, measured in kilometres, and remove one point: the origin. Two posts stand at (−1, 0) and (1, 0), 2 km apart. Every route between them that avoids the hole is longer than 2 km. A detour 0.1 km above the hole is 2.009975 km; one 0.001 km above it is 2.000001 km. Routes come as close to 2 km as anyone likes, yet no shortest route exists.

This card makes both situations precise, for any space with a distance:

1. **The length of a path** uses the distance alone: cut the path into pieces and add the distances between the cut points.
2. **A length space** is one where distance is the greatest lower bound of path lengths. Both examples are length spaces.
3. **A geodesic space** is a length space where that bound is always reached. The grid city is one; the field with the hole is not.
4. **The Hopf-Rinow-Cohn-Vossen theorem** says a length space reaches the bound when the space has no holes (complete) and is compact close up (locally compact).

<p align="center"><img src="../figures/geodesic-and-length-spaces.svg" alt="Left: a 3 by 2 street grid with all ten 5-block routes from (0, 0) to (3, 2), one drawn bold in red, and the straight diagonal dashed. Right: the points (-1, 0) and (1, 0) with a hollow circle at the missing origin, and three detours over it at heights 0.5, 0.25 and 0.1" width="420"></p>

Drawn to scale. Left, 80 pixels to a block: the 10 grid routes in blue, one in red, and the dashed diagonal, also 5 blocks long when measured in blocks east plus blocks north. Right, 120 pixels to a kilometre: the dashed 2 km segment runs through the hole, and the detours shrink towards it.

**In a length space the distance between two points is the greatest lower bound of the lengths of paths joining them; if the space is also complete and locally compact, its closed balls are compact and the bound is reached, so every two points are joined by a shortest path.**

**What kind of fact this is:** length, length space and geodesic space are definitions. The Hopf-Rinow-Cohn-Vossen theorem is a global theorem, proved on this card in Why it works (Steps 3 and 4, with the ball step in a fold). The counterexamples are checked by the code.

---

## The formula

Notation from earlier cards. A **metric space** $`(X, d)`$ is a set $`X`$ with a distance $`d`$ that is zero only from a point to itself, symmetric, and obeys the triangle inequality ([Metric space](../../17-Topology/01-Metric%20Spaces/01-metric-spaces.md)). A **path** from $`x`$ to $`y`$ is a continuous map $`\gamma`$ from a closed interval $`[a, b]`$ into $`X`$, with $`\gamma(a) = x`$ and $`\gamma(b) = y`$.

**Length of a path.** Cut $`[a, b]`$ at times $`a = t_0 < t_1 < \dots < t_n = b`$ (a partition) and add the distances between consecutive points. The length is the largest value these sums approach:

```math
L(\gamma) = \sup \Big\{ \sum_{i=1}^{n} d\big(\gamma(t_{i-1}), \gamma(t_i)\big) \;:\; a = t_0 < t_1 < \dots < t_n = b \Big\}
```

**Read it aloud:** the length of a path is the least upper bound, over all ways of cutting it into pieces, of the sum of the straight distances between the cut points.

**Length space.** The space is a length space when, for every two points,

```math
d(x, y) = \inf \{\, L(\gamma) : \gamma \text{ a path from } x \text{ to } y \,\}
```

**Read it aloud:** the distance from x to y is the greatest lower bound of the lengths of all paths from x to y.

**Geodesic space.** A length space is a geodesic space when that bound is always reached: for every $`x, y`$ some path has $`L(\gamma) = d(x, y)`$. Such a path is a **shortest path**, also called a geodesic segment.

**Hopf-Rinow-Cohn-Vossen.** A space is **complete** when every Cauchy sequence (a list whose late terms all bunch together) has a limit in the space. It is **locally compact** when every point is the centre of some compact closed ball of positive radius, $`\overline{B}(x, r)`$, the points at distance at most $`r`$ from $`x`$. The theorem:

```math
(X, d) \text{ a complete, locally compact length space} \;\Longrightarrow\; \overline{B}(x, r) \text{ compact for all } x, r, \text{ and } X \text{ is a geodesic space}
```

**Read it aloud:** if a length space has no holes and is compact close up, then every closed ball is compact and every two points are joined by a shortest path.

The two distances in the examples are the **taxicab distance** $`d_1`$, blocks east plus blocks north, and the **straight-line distance** $`d_2`$:

```math
d_1(x, y) = \lvert x_1 - y_1 \rvert + \lvert x_2 - y_2 \rvert, \qquad d_2(x, y) = \sqrt{(x_1 - y_1)^2 + (x_2 - y_2)^2}
```

**Read it aloud:** taxicab distance adds the east-west gap and the north-south gap; straight-line distance is Pythagoras.

From (0, 0) to (3, 2): $`d_1 = 3 + 2 = 5`$ blocks, and $`d_2 = \sqrt{13} = 3.605551`$ blocks.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$, $`d`$ | the space and its distance | the plane with $`d_1`$; the plane without the origin with $`d_2`$ | — |
| $`x`$, $`y`$, $`m`$; $`u`$, $`w`$, $`z`$ | two points; a midpoint between them; other points in the proofs | (0, 0), (3, 2); (1.5, 1) | — |
| $`p`$, $`q`$, $`x_n`$ | the two vertices of a graph; the point 1/2 from $`p`$ on edge $`n`$ | edges of length $`1 + 1/n`$ | — |
| $`\gamma`$, $`[a, b]`$, $`\gamma_j`$, $`s`$ | a path and its interval of times; the j-th path of a sequence; a time | a staircase along the streets | — |
| $`t_0 < \dots < t_n`$ | a partition: the times where the path is cut | the diagonal cut into 10 equal pieces | more cuts never lower the sum |
| $`L(\gamma)`$; $`\sup`$, $`\inf`$ | the length of the path; least upper bound, and greatest lower bound, which need not be reached | 5 blocks for every grid route; $`\inf`$ = 2 km round the hole, never reached | — |
| $`d_1`$, $`d_2`$ | taxicab distance; straight-line distance | 5 and 3.605551 blocks | — |
| $`\overline{B}(x, r)`$, $`B(x, r)`$ | closed ball: points at distance at most $`r`$ from $`x`$; open ball, less than $`r`$ | radius 1 round $`p`$ in the graph | — |
| $`h`$ | height of a detour over the hole, in km | 0.1, 0.01, 0.001 | the detour gets longer |
| $`k`$ | steps in a staircase | 1, 10, 100 | the gap to the diagonal shrinks: 1.664101, 0.166410, 0.016641; the length stays 5.000000 |
| $`g`$; $`C(a, b)`$ | grid spacing $`1/g`$ block; a choose b: the number of ways to pick which b of a steps go north | $`g`$ = 1, 2, 3; $`C(5, 2)`$ = 10 grid routes | more shortest grid routes: 10, 210, 5005 |
| $`\varepsilon`$, $`\delta`$, $`\rho`$, $`N`$ | small tolerances and a radius in the proof; edges kept in the graph | $`N`$ = 10, 100, 1000 | larger $`N`$, $`d(p, q)`$ closer to 1 |

### When it holds

- **The space must be complete.** Remove the origin from the plane: detours between (−1, 0) and (1, 0) come within 0.000001 km of 2 km, but no route is 2 km. The best route would run through the hole.
- **The space must be locally compact.** Join two points $`p`$ and $`q`$ by infinitely many edges, edge $`n`$ of length $`1 + 1/n`$ for $`n = 1, 2, 3, \dots`$. The space is complete, but the infimum 1 is never reached: the best of the first 1000 edges is still 1.001000.
- **The distance must be a length distance.** On a circle with the chord distance (the straight line through the inside), (1, 0) and (−1, 0) are 2 apart. Every path along the circle is at least $`\pi`$ = 3.141593 long. The theorem says nothing here, because the chord is not a path in the space.
- **The theorem promises existence, not uniqueness.** In the grid city, 10 grid routes and the diagonal all have length 5.

---

## Why it works

### Step 0: take better and better paths, and let compactness catch their limit

Pick paths whose lengths come down towards the distance. If they all live in a compact region, some of them settle onto a limit path. A limit is never longer than the paths before it, so the limit is a shortest path.

Two things can go wrong. The limit can pass through a missing point, as in the field with the hole. Or the region is not compact and no limit exists, as in the graph below. Completeness and local compactness rule out both.

### Step 1: length comes from distance alone

Cutting a path at one more time never lowers the partition sum. If a new cut point $`z`$ sits between $`u`$ and $`w`$, the triangle inequality gives $`d(u, w) \le d(u, z) + d(z, w)`$. So finer partitions give larger sums, and the length is the value they climb towards.

The upper half of a circle shows this. Measure it with the chord distance and cut it into $`n`$ equal pieces:

| pieces $`n`$ | sum of chords |
| ---: | ---: |
| 1 | 2.000000 |
| 2 | 2.828427 |
| 4 | 3.061467 |
| 16 | 3.136548 |
| 256 | 3.141573 |

The sums climb to $`\pi`$ = 3.141593, the arc length. At 256 pieces the gap is 0.000020.

The one-piece partition gives the basic bound $`L(\gamma) \ge d(x, y)`$ for every path from $`x`$ to $`y`$. So $`d(x, y) \le \inf L(\gamma)`$ in every metric space. A length space is exactly the case of equality. On the chord circle the two sides are 2 and $`\pi`$, so the chord circle is not a length space.

Length depends on the distance used. The diagonal from (0, 0) to (3, 2), cut into 1, 10 or 100 pieces, has $`d_1`$ length 5.000000 and $`d_2`$ length 3.605551 every time. Under $`d_1`$ it is one more shortest route.

### Step 2: the midpoint test

Halfway along a shortest path from $`x`$ to $`y`$ sits a **midpoint** $`m`$: a point with $`d(x, m) = d(m, y) = d(x, y)/2`$. So a geodesic space has a midpoint for every pair.

In the grid city, (0.5, 2), (1.5, 1) and (2.5, 0) are all midpoints of (0, 0) and (3, 2): each is 2.5 blocks from both ends. There is a whole segment of midpoints, from (0.5, 2) to (2.5, 0), and different shortest routes pass through different ones. Many midpoints are the sign of many shortest paths.

On the chord circle, a midpoint of (1, 0) and (−1, 0) would need to be 1 from each. A search over the upper half circle in steps of 0.1° finds the best candidate at 90°, the top of the circle. Its worse distance is 1.414214, which is $`\sqrt{2}`$, not 1. There is no midpoint, not even an approximate one.

The test runs backwards in a complete space. Take the midpoint, then the midpoints of each half, and so on: that fixes a path at the halving times, and completeness fills in the rest. So a complete space with midpoints is geodesic, and one with approximate midpoints is a length space (Burago, Burago and Ivanov, Chapter 2).

### Step 3: compact closed balls give shortest paths

Assume every closed ball is compact. Take $`x`$, $`y`$ and paths $`\gamma_j`$ from $`x`$ to $`y`$ with $`L(\gamma_j)`$ coming down to $`d(x, y)`$.

1. **Run each path at constant speed** on $`[0, 1]`$. Then two times $`s`$ and $`s'`$ give points at most $`L(\gamma_j) \lvert s - s' \rvert`$ apart. Once $`L(\gamma_j) < d(x, y) + 1`$, one speed limit serves every path: the family is equicontinuous.
2. **All the paths stay in one compact ball**, $`\overline{B}(x, d(x, y) + 1)`$, since no point of a path is farther from $`x`$ than the path is long.
3. **Arzela-Ascoli** gives a subsequence that converges uniformly (the worst gap to the limit heads to 0) to a continuous limit path $`\gamma`$ ([Arzela-Ascoli](../../17-Topology/01-Metric%20Spaces/09-arzela-ascoli.md)). That card proves it for real-valued curves; the same proof works for paths into a compact metric space, with the sup distance between paths.
4. **Length can only drop in the limit.** For one fixed partition, the partition sum of $`\gamma`$ is the limit of the partition sums of the $`\gamma_j`$, and each of those is at most $`L(\gamma_j)`$. So every partition sum of $`\gamma`$ is at most $`d(x, y)`$, and so is $`L(\gamma)`$. With Step 1's bound, $`L(\gamma) = d(x, y)`$.

Item 4 is only an inequality, and it can be strict. Staircases of $`k`$ steps from (0, 0) to (3, 2), measured with $`d_2`$, all have length 5.000000. Their largest gap to the diagonal is $`6/(k\sqrt{13})`$: 1.664101, 0.166410, 0.016641 for $`k`$ = 1, 10, 100. They converge uniformly to the diagonal, whose $`d_2`$ length is 3.605551. The limit is strictly shorter. This is lower semicontinuity: length is never larger than the limit of lengths, but can be smaller.

The field with the hole shows where Step 3 needs compactness. The detours over $`(0, h)`$ have lengths 2.009975, 2.000100, 2.000001 for $`h`$ = 0.1, 0.01, 0.001. Their largest gap to the straight segment is $`h`$, so they converge uniformly to it. In the full plane that limit is a shortest path of length 2. In the field without the origin, it passes through a missing point, so it is not a path at all. The ball $`\overline{B}((1, 0), 1)`$ there is not compact: the points $`(1/j, 0)`$ form a Cauchy sequence whose limit is the hole.

### Step 4: no holes and compact close up give compact closed balls

The Arzela-Ascoli step needs every closed ball compact (such a space is called **proper**). The hypotheses give only small compact balls. The bridge is the length structure: a point inside a slightly bigger ball can be reached by a path, and a point on that path lies in the smaller ball nearby. So compactness spreads outwards, one small step at a time, and never stops.

<details>
<summary>Detailed proof: a complete, locally compact length space has every closed ball compact</summary>

Fix $`x`$. Let $`\rho`$ be the supremum of the radii $`r`$ for which $`\overline{B}(x, r)`$ is compact. Local compactness makes $`\rho > 0`$. Suppose $`\rho`$ is finite.

**The ball of radius $`\rho`$ is compact.** Take $`\varepsilon`$ with $`0 < \varepsilon < \rho`$ and a point $`y`$ with $`d(x, y) \le \rho`$. The length space gives a path from $`x`$ to $`y`$ of length less than $`d(x, y) + \varepsilon/2`$. If that length is at most $`\rho - \varepsilon/2`$, set $`z = y`$. Otherwise let $`z`$ be the point on the path after length $`\rho - \varepsilon/2`$. Then

$`\displaystyle d(x, z) \le \rho - \varepsilon/2, \qquad d(z, y) < \varepsilon.`$

The ball $`\overline{B}(x, \rho - \varepsilon/2)`$ is compact, so finitely many balls of radius $`\varepsilon`$ cover it. Doubling their radii covers $`\overline{B}(x, \rho)`$. So that ball is totally bounded: finitely many balls of any chosen radius cover it. It is closed in a complete space, so it is complete. Complete and totally bounded is compact ([Compactness three ways](../../17-Topology/01-Metric%20Spaces/06-compactness-in-metric-spaces.md)).

**A slightly bigger ball is compact too.** Each point $`z`$ of $`\overline{B}(x, \rho)`$ has some $`\delta_z > 0`$ with $`\overline{B}(z, 2\delta_z)`$ compact. The open balls $`B(z, \delta_z)`$ cover the compact ball, so finitely many do, at centres $`z_i`$. Let $`\delta`$ be the smallest of their $`\delta_{z_i}`$.

Take $`y`$ with $`d(x, y) \le \rho + \delta/2`$, and a path from $`x`$ to $`y`$ of length less than $`d(x, y) + \delta/4`$. Cut it after length $`\rho`$ (or take $`y`$ itself if the path is shorter) to get $`w`$ with $`d(x, w) \le \rho`$ and $`d(w, y) < 3\delta/4`$. The point $`w`$ lies in some $`B(z_i, \delta_{z_i})`$, so

$`\displaystyle d(z_i, y) < \delta_{z_i} + 3\delta/4 < 2\delta_{z_i}.`$

So $`\overline{B}(x, \rho + \delta/2)`$ is a closed subset of the finite union of the compact balls $`\overline{B}(z_i, 2\delta_{z_i})`$. It is compact, which contradicts the choice of $`\rho`$. So $`\rho`$ is infinite and every closed ball is compact.

The argument follows Bridson and Haefliger, Part I, Chapter 3, and Burago, Burago and Ivanov, Chapter 2.

</details>

### Step 5: each hypothesis does a separate job

The two-point graph shows local compactness at work. Join $`p`$ and $`q`$ by edges $`n = 1, 2, 3, \dots`$ of length $`1 + 1/n`$, and measure along the edges. Dijkstra's algorithm (repeatedly fix the nearest unfinished vertex) on the first $`N`$ edges gives $`d(p, q)`$ = 1.100000, 1.010000, 1.001000 for $`N`$ = 10, 100, 1000. The infimum over all edges is 1, and no edge has length 1.

The space is complete, but it is not locally compact at $`p`$. Let $`x_n`$ be the point 1/2 from $`p`$ along edge $`n`$. Every two of them are exactly 1.000000 apart, so the sequence has no convergent subsequence. The ball $`\overline{B}(p, 1)`$ is not compact, and Step 3 has no limit to catch.

[Hopf-Rinow](../05-Riemannian%20Geometry/10-hopf-rinow-and-completeness.md) proves the theorem for a Riemannian metric (lengths and angles measured at each point). A connected one is a locally compact length space, so this card recovers the existence half: complete gives shortest paths. That proof shoots geodesics with the exponential map; this one uses no equations, so it also covers grids, graphs and polyhedra.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| taxicab distance, (0, 0) to (3, 2) | $`3 + 2`$ | 5 blocks |
| straight-line distance | $`\sqrt{9 + 4}`$ | 3.605551 blocks |
| grid routes | $`C(5, 2) = 5!/(2!\,3!) = 120/12`$ | 10 |
| routes on a half-block grid | $`C(10, 4)`$ | 210 |
| one midpoint | $`d_1`$ from (0, 0) to (1.5, 1): $`1.5 + 1`$ | 2.5 blocks |
| chord circle, 2 pieces | $`2 \times \sqrt{2}`$ | 2.828427 |
| field without the origin, straight distance | $`1 - (-1)`$ | 2 km |
| detour over $`h`$ = 0.1 | $`2\sqrt{1 + 0.01}`$ | 2.009975 km |
| detour over $`h`$ = 0.01 | $`2\sqrt{1 + 0.0001}`$ | 2.000100 km |
| shortest path around the hole | infimum 2 km, never reached | **none exists** |

In the grid city a shortest route exists and there are 10 along the streets alone. In the field without the origin, every route is longer than 2 km and none is shortest.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Expecting one shortest path | 10 grid routes of 5 blocks; 210 on a half-block grid; 5005 on a third-block grid | The theorem gives existence only; taxicab shortest paths come in families |
| Dropping completeness: the plane without the origin | detours 2.009975, 2.000100, 2.000001 km, never 2 | The limit path runs through the missing point |
| Dropping local compactness: edges of length $`1 + 1/n`$ | best of 10, 100, 1000 edges: 1.100000, 1.010000, 1.001000; infimum 1 not reached | Points $`x_n`$ are pairwise 1.000000 apart, so the ball has no convergent subsequence |
| Dropping the length condition: the chord circle | distance 2, every path at least 3.141593; best midpoint 1.414214 from an end | The chord is not a path in the space |
| Expecting length to pass to the limit | staircases 5.000000 each, converging to a diagonal of length 3.605551 | Length is only lower semicontinuous |

---

## Code, from first principles, and it actually runs

The code builds each example from its distance function and measures paths by partition sums. It takes five independent roads:

1. grid routes counted by listing every 5-step string, by factorials and by Pascal's table;
2. partition sums against closed forms: 5 and $`\sqrt{13}`$ for the diagonal, $`6/(k\sqrt{13})`$ for staircase gaps, $`2n \sin(\pi/2n)`$ for the chord circle;
3. detour lengths against the rearranged extra length $`2h^2/(\sqrt{1 + h^2} + 1)`$;
4. the two-point graph by Dijkstra's algorithm against $`1 + 1/N`$ and $`\min(1, 2 + 1/m)`$;
5. the midpoint search on the circle against $`\sqrt{2}`$.

### Python

```python
# Length and geodesic spaces: measure paths from a distance, and see when a shortest path exists.
import math

def d1(p, q):  # taxicab distance: blocks east plus blocks north
    return abs(p[0] - q[0]) + abs(p[1] - q[1])

def d2(p, q):  # straight-line distance
    return math.sqrt((p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2)

def chain(pts, d):  # one partition sum: add the distances between consecutive points
    return sum(d(pts[i], pts[i + 1]) for i in range(len(pts) - 1))

def binom(n, k):  # n choose k from factorials written out
    f = [1]
    for i in range(1, n + 1):
        f.append(f[-1] * i)
    return f[n] // (f[k] * f[n - k])

def pascal(m, n):  # routes on an m by n grid, each corner the sum of its west and south neighbours
    row = [1] * (m + 1)
    for _ in range(n):
        for i in range(1, m + 1):
            row[i] += row[i - 1]
    return row[m]

def dijkstra(nn, adj, s):  # shortest distances from node s in a graph with weighted edges
    dist, done = [math.inf] * nn, [False] * nn
    dist[s] = 0.0
    for _ in range(nn):
        u = min((i for i in range(nn) if not done[i]), key=lambda i: dist[i])
        done[u] = True
        for v, w in adj[u]:
            dist[v] = min(dist[v], dist[u] + w)
    return dist

A, B, R13 = (0.0, 0.0), (3.0, 2.0), math.sqrt(13.0)
print(f"taxicab plane, (0, 0) to (3, 2): d1 = {d1(A, B):.6f} blocks, straight line {d2(A, B):.6f}")
routes = []
for code in range(32):  # every string of 5 steps; bit 1 = one block east, bit 0 = one block north
    steps = [(code >> i) & 1 for i in range(5)]
    if sum(steps) == 3:
        pts = [(0.0, 0.0)]
        for s in steps:
            x, y = pts[-1]
            pts.append((x + 1, y) if s else (x, y + 1))
        routes.append(pts)
lens = [chain(r, d1) for r in routes]
print(f"grid routes: listed {len(routes)}, C(5,2) {binom(5, 2)}, Pascal table {pascal(3, 2)}; d1 lengths min {min(lens):.6f} max {max(lens):.6f}")
assert len(routes) == binom(5, 2) == pascal(3, 2) == 10
assert max(abs(L - d1(A, B)) for L in lens) < 1e-12
for g in (1, 2, 3):  # grid of spacing 1/g block: more and more shortest routes
    print(f"  spacing 1/{g} block: Pascal table {pascal(3 * g, 2 * g)}, C({5 * g},{2 * g}) {binom(5 * g, 2 * g)}")
    assert pascal(3 * g, 2 * g) == binom(5 * g, 2 * g)
for x in (0.5, 1.5, 2.5):
    m = (x, 2.5 - x)
    print(f"  midpoint ({m[0]:.1f}, {m[1]:.1f}): d1 to start {d1(A, m):.6f}, to end {d1(m, B):.6f}")
    assert abs(d1(A, m) - 2.5) < 1e-12
    assert abs(d1(m, B) - 2.5) < 1e-12
for n in (1, 10, 100):  # the straight diagonal, measured with each metric
    pts = [(3.0 * i / n, 2.0 * i / n) for i in range(n + 1)]
    print(f"  diagonal in {n:3d} equal pieces: d1 length {chain(pts, d1):.6f}, straight-line length {chain(pts, d2):.6f}")
    assert abs(chain(pts, d1) - 5.0) < 1e-9
    assert abs(chain(pts, d2) - R13) < 1e-9
print("staircases of k steps, straight-line metric: length, largest gap to the diagonal (measured, 6/(k sqrt 13))")
for k in (1, 10, 100):
    pts = [(0.0, 0.0)]
    for i in range(k):
        pts += [(3.0 * (i + 1) / k, 2.0 * i / k), (3.0 * (i + 1) / k, 2.0 * (i + 1) / k)]
    gap = max(abs(2 * x - 3 * y) / R13 for x, y in pts)
    print(f"  k {k:3d}: length {chain(pts, d2):.6f}, gap {gap:.6f}, {6 / (k * R13):.6f}")
    assert abs(chain(pts, d2) - 5.0) < 1e-9
    assert abs(gap - 6 / (k * R13)) < 1e-12
print(f"  limit path, the diagonal: length {R13:.6f}, below the staircases' 5.000000")
print("circle with the chord metric, (1, 0) to (-1, 0): chord 2.000000; upper half cut into n pieces")
prev = 0.0
for n in (1, 2, 4, 16, 256):
    pts = [(math.cos(math.pi * i / n), math.sin(math.pi * i / n)) for i in range(n + 1)]
    s, cf = chain(pts, d2), 2 * n * math.sin(math.pi / (2 * n))
    print(f"  n {n:3d}: sum of chords {s:.6f}, 2n sin(pi/2n) {cf:.6f}")
    assert abs(s - cf) < 1e-12
    assert s > prev
    prev = s
print(f"  limit pi = {math.pi:.6f}; gap at n = {n}: {math.pi - prev:.6f}")
assert 0 < math.pi - prev < 1e-4
best = min((max(d2((math.cos(t), math.sin(t)), (1.0, 0.0)), d2((math.cos(t), math.sin(t)), (-1.0, 0.0))), j)
           for j in range(1801) for t in [math.radians(j / 10)])
print(f"  best midpoint on the circle: at {best[1] / 10:.1f} deg, worst distance {best[0]:.6f}; a midpoint needs 1.000000")
assert abs(best[0] - math.sqrt(2.0)) < 1e-12
P, Q = (-1.0, 0.0), (1.0, 0.0)
print(f"plane without the origin, (-1, 0) to (1, 0): d2 = {d2(P, Q):.6f}; detour through (0, h)")
for h in (0.1, 0.01, 0.001):
    L = chain([P, (0.0, h), Q], d2)
    ex = 2 * h * h / (math.sqrt(1 + h * h) + 1)
    print(f"  h {h:.3f}: length {L:.6f}, extra {L - 2:.6f}, 2h^2/(sqrt(1+h^2)+1) {ex:.6f}, largest gap to the segment {h:.3f}")
    assert abs((L - 2) - ex) < 1e-12
    assert L > d2(P, Q)
print("two points p, q joined by edges of lengths 1 + 1/n; x_n is the point 1/2 from p on edge n")
for N in (10, 100, 1000):
    adj = [[] for _ in range(N + 2)]  # node 0 = p, node 1 = q, node n + 1 = x_n
    for n in range(1, N + 1):
        adj[0].append((n + 1, 0.5)); adj[n + 1].append((0, 0.5))
        adj[1].append((n + 1, 0.5 + 1 / n)); adj[n + 1].append((1, 0.5 + 1 / n))
    dist = dijkstra(N + 2, adj, 0)
    print(f"  first {N:4d} edges: d(p, q) by Dijkstra {dist[1]:.6f}, 1 + 1/N {1 + 1 / N:.6f}")
    assert abs(dist[1] - (1 + 1 / N)) < 1e-12
dx = dijkstra(N + 2, adj, 2)
print("  d(x_1, x_m), m = 2..6: " + " ".join(f"{dx[m + 1]:.6f}" for m in range(2, 7)) + "; formula min(1, 2 + 1/m) = 1")
assert max(abs(dx[m + 1] - min(1.0, 2.0 + 1 / m)) for m in range(2, 7)) < 1e-12
print("figure, grid (0,0) at (40, 230), 80 px a block, (3,2) at (280, 70); (-1,0) at (340, 200), hole (460, 200), "
      + "(1,0) at (580, 200); detour tops y " + " ".join(f"{200 - 120 * h:.1f}" for h in (0.5, 0.25, 0.1)))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
taxicab plane, (0, 0) to (3, 2): d1 = 5.000000 blocks, straight line 3.605551
grid routes: listed 10, C(5,2) 10, Pascal table 10; d1 lengths min 5.000000 max 5.000000
  spacing 1/1 block: Pascal table 10, C(5,2) 10
  spacing 1/2 block: Pascal table 210, C(10,4) 210
  spacing 1/3 block: Pascal table 5005, C(15,6) 5005
  midpoint (0.5, 2.0): d1 to start 2.500000, to end 2.500000
  midpoint (1.5, 1.0): d1 to start 2.500000, to end 2.500000
  midpoint (2.5, 0.0): d1 to start 2.500000, to end 2.500000
  diagonal in   1 equal pieces: d1 length 5.000000, straight-line length 3.605551
  diagonal in  10 equal pieces: d1 length 5.000000, straight-line length 3.605551
  diagonal in 100 equal pieces: d1 length 5.000000, straight-line length 3.605551
staircases of k steps, straight-line metric: length, largest gap to the diagonal (measured, 6/(k sqrt 13))
  k   1: length 5.000000, gap 1.664101, 1.664101
  k  10: length 5.000000, gap 0.166410, 0.166410
  k 100: length 5.000000, gap 0.016641, 0.016641
  limit path, the diagonal: length 3.605551, below the staircases' 5.000000
circle with the chord metric, (1, 0) to (-1, 0): chord 2.000000; upper half cut into n pieces
  n   1: sum of chords 2.000000, 2n sin(pi/2n) 2.000000
  n   2: sum of chords 2.828427, 2n sin(pi/2n) 2.828427
  n   4: sum of chords 3.061467, 2n sin(pi/2n) 3.061467
  n  16: sum of chords 3.136548, 2n sin(pi/2n) 3.136548
  n 256: sum of chords 3.141573, 2n sin(pi/2n) 3.141573
  limit pi = 3.141593; gap at n = 256: 0.000020
  best midpoint on the circle: at 90.0 deg, worst distance 1.414214; a midpoint needs 1.000000
plane without the origin, (-1, 0) to (1, 0): d2 = 2.000000; detour through (0, h)
  h 0.100: length 2.009975, extra 0.009975, 2h^2/(sqrt(1+h^2)+1) 0.009975, largest gap to the segment 0.100
  h 0.010: length 2.000100, extra 0.000100, 2h^2/(sqrt(1+h^2)+1) 0.000100, largest gap to the segment 0.010
  h 0.001: length 2.000001, extra 0.000001, 2h^2/(sqrt(1+h^2)+1) 0.000001, largest gap to the segment 0.001
two points p, q joined by edges of lengths 1 + 1/n; x_n is the point 1/2 from p on edge n
  first   10 edges: d(p, q) by Dijkstra 1.100000, 1 + 1/N 1.100000
  first  100 edges: d(p, q) by Dijkstra 1.010000, 1 + 1/N 1.010000
  first 1000 edges: d(p, q) by Dijkstra 1.001000, 1 + 1/N 1.001000
  d(x_1, x_m), m = 2..6: 1.000000 1.000000 1.000000 1.000000 1.000000; formula min(1, 2 + 1/m) = 1
figure, grid (0,0) at (40, 230), 80 px a block, (3,2) at (280, 70); (-1,0) at (340, 200), hole (460, 200), (1,0) at (580, 200); detour tops y 140.0 170.0 188.0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Length and geodesic spaces: measure paths from a distance, and see when a shortest path exists.
use std::f64::consts::PI;

type Pt = (f64, f64);

fn d1(p: Pt, q: Pt) -> f64 { (p.0 - q.0).abs() + (p.1 - q.1).abs() } // taxicab distance
fn d2(p: Pt, q: Pt) -> f64 { ((p.0 - q.0) * (p.0 - q.0) + (p.1 - q.1) * (p.1 - q.1)).sqrt() } // straight line

// One partition sum: add the distances between consecutive points.
fn chain(pts: &[Pt], d: fn(Pt, Pt) -> f64) -> f64 {
    let mut s = 0.0;
    for i in 0..pts.len() - 1 { s += d(pts[i], pts[i + 1]); }
    s
}

fn binom(n: u64, k: u64) -> u64 { // n choose k from factorials written out
    let mut f = vec![1u64];
    for i in 1..=n { let last = f[f.len() - 1]; f.push(last * i); }
    f[n as usize] / (f[k as usize] * f[(n - k) as usize])
}

fn pascal(m: usize, n: usize) -> u64 { // each corner is the sum of its west and south neighbours
    let mut row = vec![1u64; m + 1];
    for _ in 0..n { for i in 1..=m { row[i] += row[i - 1]; } }
    row[m]
}

fn dijkstra(nn: usize, adj: &Vec<Vec<(usize, f64)>>, s: usize) -> Vec<f64> {
    let (mut dist, mut done) = (vec![f64::INFINITY; nn], vec![false; nn]);
    dist[s] = 0.0;
    for _ in 0..nn {
        let mut u = usize::MAX;
        for i in 0..nn { if !done[i] && (u == usize::MAX || dist[i] < dist[u]) { u = i; } }
        done[u] = true;
        for &(v, w) in &adj[u] { dist[v] = dist[v].min(dist[u] + w); }
    }
    dist
}

fn main() {
    let (a, b, r13): (Pt, Pt, f64) = ((0.0, 0.0), (3.0, 2.0), 13f64.sqrt());
    println!("taxicab plane, (0, 0) to (3, 2): d1 = {:.6} blocks, straight line {:.6}", d1(a, b), d2(a, b));
    let mut routes: Vec<Vec<Pt>> = vec![];
    for code in 0..32u32 { // every string of 5 steps; bit 1 = one block east, bit 0 = one block north
        let steps: Vec<u32> = (0..5).map(|i| (code >> i) & 1).collect();
        if steps.iter().sum::<u32>() == 3 {
            let mut pts: Vec<Pt> = vec![(0.0, 0.0)];
            for &s in &steps {
                let (x, y) = pts[pts.len() - 1];
                pts.push(if s == 1 { (x + 1.0, y) } else { (x, y + 1.0) });
            }
            routes.push(pts);
        }
    }
    let lens: Vec<f64> = routes.iter().map(|r| chain(r, d1)).collect();
    let (lmin, lmax) = (lens.iter().cloned().fold(f64::INFINITY, f64::min), lens.iter().cloned().fold(0.0, f64::max));
    println!("grid routes: listed {}, C(5,2) {}, Pascal table {}; d1 lengths min {:.6} max {:.6}",
             routes.len(), binom(5, 2), pascal(3, 2), lmin, lmax);
    assert!(routes.len() as u64 == binom(5, 2) && binom(5, 2) == pascal(3, 2) && pascal(3, 2) == 10);
    assert!(lens.iter().all(|l| (l - d1(a, b)).abs() < 1e-12));
    for g in 1..=3usize { // grid of spacing 1/g block: more and more shortest routes
        let g6 = g as u64;
        println!("  spacing 1/{} block: Pascal table {}, C({},{}) {}", g, pascal(3 * g, 2 * g), 5 * g, 2 * g, binom(5 * g6, 2 * g6));
        assert_eq!(pascal(3 * g, 2 * g), binom(5 * g6, 2 * g6));
    }
    for x in [0.5, 1.5, 2.5] {
        let m = (x, 2.5 - x);
        println!("  midpoint ({:.1}, {:.1}): d1 to start {:.6}, to end {:.6}", m.0, m.1, d1(a, m), d1(m, b));
        assert!((d1(a, m) - 2.5).abs() < 1e-12);
        assert!((d1(m, b) - 2.5).abs() < 1e-12);
    }
    for n in [1usize, 10, 100] { // the straight diagonal, measured with each metric
        let pts: Vec<Pt> = (0..=n).map(|i| (3.0 * i as f64 / n as f64, 2.0 * i as f64 / n as f64)).collect();
        println!("  diagonal in {:3} equal pieces: d1 length {:.6}, straight-line length {:.6}", n, chain(&pts, d1), chain(&pts, d2));
        assert!((chain(&pts, d1) - 5.0).abs() < 1e-9);
        assert!((chain(&pts, d2) - r13).abs() < 1e-9);
    }
    println!("staircases of k steps, straight-line metric: length, largest gap to the diagonal (measured, 6/(k sqrt 13))");
    for k in [1usize, 10, 100] {
        let kf = k as f64;
        let mut pts: Vec<Pt> = vec![(0.0, 0.0)];
        for i in 0..k {
            let fi = i as f64;
            pts.push((3.0 * (fi + 1.0) / kf, 2.0 * fi / kf));
            pts.push((3.0 * (fi + 1.0) / kf, 2.0 * (fi + 1.0) / kf));
        }
        let gap = pts.iter().map(|&(x, y)| (2.0 * x - 3.0 * y).abs() / r13).fold(0.0, f64::max);
        println!("  k {:3}: length {:.6}, gap {:.6}, {:.6}", k, chain(&pts, d2), gap, 6.0 / (kf * r13));
        assert!((chain(&pts, d2) - 5.0).abs() < 1e-9);
        assert!((gap - 6.0 / (kf * r13)).abs() < 1e-12);
    }
    println!("  limit path, the diagonal: length {:.6}, below the staircases' 5.000000", r13);
    println!("circle with the chord metric, (1, 0) to (-1, 0): chord 2.000000; upper half cut into n pieces");
    let (mut prev, mut last_n) = (0.0, 0usize);
    for n in [1usize, 2, 4, 16, 256] {
        let nf = n as f64;
        let pts: Vec<Pt> = (0..=n).map(|i| ((PI * i as f64 / nf).cos(), (PI * i as f64 / nf).sin())).collect();
        let (s, cf) = (chain(&pts, d2), 2.0 * nf * (PI / (2.0 * nf)).sin());
        println!("  n {:3}: sum of chords {:.6}, 2n sin(pi/2n) {:.6}", n, s, cf);
        assert!((s - cf).abs() < 1e-12);
        assert!(s > prev);
        prev = s;
        last_n = n;
    }
    println!("  limit pi = {:.6}; gap at n = {}: {:.6}", PI, last_n, PI - prev);
    assert!(PI - prev > 0.0 && PI - prev < 1e-4);
    let (mut bv, mut bj) = (f64::INFINITY, 0usize);
    for j in 0..=1800usize {
        let t = (j as f64 / 10.0) * (PI / 180.0);
        let p = (t.cos(), t.sin());
        let v = d2(p, (1.0, 0.0)).max(d2(p, (-1.0, 0.0)));
        if v < bv { bv = v; bj = j; }
    }
    println!("  best midpoint on the circle: at {:.1} deg, worst distance {:.6}; a midpoint needs 1.000000", bj as f64 / 10.0, bv);
    assert!((bv - 2f64.sqrt()).abs() < 1e-12);
    let (p, q): (Pt, Pt) = ((-1.0, 0.0), (1.0, 0.0));
    println!("plane without the origin, (-1, 0) to (1, 0): d2 = {:.6}; detour through (0, h)", d2(p, q));
    for h in [0.1, 0.01, 0.001] {
        let l = chain(&[p, (0.0, h), q], d2);
        let ex = 2.0 * h * h / ((1.0 + h * h).sqrt() + 1.0);
        println!("  h {:.3}: length {:.6}, extra {:.6}, 2h^2/(sqrt(1+h^2)+1) {:.6}, largest gap to the segment {:.3}", h, l, l - 2.0, ex, h);
        assert!(((l - 2.0) - ex).abs() < 1e-12);
        assert!(l > d2(p, q));
    }
    println!("two points p, q joined by edges of lengths 1 + 1/n; x_n is the point 1/2 from p on edge n");
    let mut adj: Vec<Vec<(usize, f64)>> = vec![];
    let mut nn = 0;
    for big_n in [10usize, 100, 1000] {
        nn = big_n + 2;
        adj = vec![vec![]; nn]; // node 0 = p, node 1 = q, node n + 1 = x_n
        for n in 1..=big_n {
            let w = 0.5 + 1.0 / n as f64;
            adj[0].push((n + 1, 0.5)); adj[n + 1].push((0, 0.5));
            adj[1].push((n + 1, w)); adj[n + 1].push((1, w));
        }
        let dist = dijkstra(nn, &adj, 0);
        let f = 1.0 + 1.0 / big_n as f64;
        println!("  first {:4} edges: d(p, q) by Dijkstra {:.6}, 1 + 1/N {:.6}", big_n, dist[1], f);
        assert!((dist[1] - f).abs() < 1e-12);
    }
    let dx = dijkstra(nn, &adj, 2);
    let row: Vec<String> = (2..7).map(|m| format!("{:.6}", dx[m + 1])).collect();
    println!("  d(x_1, x_m), m = 2..6: {}; formula min(1, 2 + 1/m) = 1", row.join(" "));
    assert!((2..7).all(|m| (dx[m + 1] - 1.0f64.min(2.0 + 1.0 / m as f64)).abs() < 1e-12));
    let tops: Vec<String> = [0.5, 0.25, 0.1].iter().map(|h| format!("{:.1}", 200.0 - 120.0 * h)).collect();
    println!("figure, grid (0,0) at (40, 230), 80 px a block, (3,2) at (280, 70); (-1,0) at (340, 200), hole (460, 200), (1,0) at (580, 200); detour tops y {}", tops.join(" "));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
taxicab plane, (0, 0) to (3, 2): d1 = 5.000000 blocks, straight line 3.605551
grid routes: listed 10, C(5,2) 10, Pascal table 10; d1 lengths min 5.000000 max 5.000000
  spacing 1/1 block: Pascal table 10, C(5,2) 10
  spacing 1/2 block: Pascal table 210, C(10,4) 210
  spacing 1/3 block: Pascal table 5005, C(15,6) 5005
  midpoint (0.5, 2.0): d1 to start 2.500000, to end 2.500000
  midpoint (1.5, 1.0): d1 to start 2.500000, to end 2.500000
  midpoint (2.5, 0.0): d1 to start 2.500000, to end 2.500000
  diagonal in   1 equal pieces: d1 length 5.000000, straight-line length 3.605551
  diagonal in  10 equal pieces: d1 length 5.000000, straight-line length 3.605551
  diagonal in 100 equal pieces: d1 length 5.000000, straight-line length 3.605551
staircases of k steps, straight-line metric: length, largest gap to the diagonal (measured, 6/(k sqrt 13))
  k   1: length 5.000000, gap 1.664101, 1.664101
  k  10: length 5.000000, gap 0.166410, 0.166410
  k 100: length 5.000000, gap 0.016641, 0.016641
  limit path, the diagonal: length 3.605551, below the staircases' 5.000000
circle with the chord metric, (1, 0) to (-1, 0): chord 2.000000; upper half cut into n pieces
  n   1: sum of chords 2.000000, 2n sin(pi/2n) 2.000000
  n   2: sum of chords 2.828427, 2n sin(pi/2n) 2.828427
  n   4: sum of chords 3.061467, 2n sin(pi/2n) 3.061467
  n  16: sum of chords 3.136548, 2n sin(pi/2n) 3.136548
  n 256: sum of chords 3.141573, 2n sin(pi/2n) 3.141573
  limit pi = 3.141593; gap at n = 256: 0.000020
  best midpoint on the circle: at 90.0 deg, worst distance 1.414214; a midpoint needs 1.000000
plane without the origin, (-1, 0) to (1, 0): d2 = 2.000000; detour through (0, h)
  h 0.100: length 2.009975, extra 0.009975, 2h^2/(sqrt(1+h^2)+1) 0.009975, largest gap to the segment 0.100
  h 0.010: length 2.000100, extra 0.000100, 2h^2/(sqrt(1+h^2)+1) 0.000100, largest gap to the segment 0.010
  h 0.001: length 2.000001, extra 0.000001, 2h^2/(sqrt(1+h^2)+1) 0.000001, largest gap to the segment 0.001
two points p, q joined by edges of lengths 1 + 1/n; x_n is the point 1/2 from p on edge n
  first   10 edges: d(p, q) by Dijkstra 1.100000, 1 + 1/N 1.100000
  first  100 edges: d(p, q) by Dijkstra 1.010000, 1 + 1/N 1.010000
  first 1000 edges: d(p, q) by Dijkstra 1.001000, 1 + 1/N 1.001000
  d(x_1, x_m), m = 2..6: 1.000000 1.000000 1.000000 1.000000 1.000000; formula min(1, 2 + 1/m) = 1
figure, grid (0,0) at (40, 230), 80 px a block, (3,2) at (280, 70); (-1,0) at (340, 200), hole (460, 200), (1,0) at (580, 200); detour tops y 140.0 170.0 188.0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the Hopf-Rinow-Cohn-Vossen theorem for every metric space, then the facts about the plane without the origin and the grid city.

- Take a complete, locally compact length space. Then every closed ball is compact, and every two points are joined by a shortest path.
- The plane without the origin, with the straight-line distance $`d_2`$, is a length space.
- Take (−1, 0) and (1, 0) in the plane without the origin. Then they are 2 apart, yet every path between them is longer than 2.
- Take the 5-step routes from (0, 0) to (3, 2). Then exactly 10 of them have 3 east steps, matching $`C(5, 2)`$ = 10.
- Finer grids give $`C(10, 4)`$ = 210 and $`C(15, 6)`$ = 5005 routes, and the taxicab distance is $`3 + 2`$ = 5 blocks.

The decimal lengths, the chord circle and the two-point graph are left to the Python and Rust checks.

```lean
-- Length and geodesic spaces: a complete, locally compact length space has compact closed balls and a shortest path between any two points, while the plane without the origin is a length space with no shortest path from (-1, 0) to (1, 0).
import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Topology.Path
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Nat.Choose.Basic

open scoped ENNReal unitInterval

/-- The length of a path `γ : [0, 1] → X`: the supremum, over all partitions
`t₀ ≤ t₁ ≤ ⋯ ≤ tₙ` of the time interval, of `∑ d(γ(tᵢ₋₁), γ(tᵢ))`. -/
noncomputable def pathLength {X : Type*} [PseudoEMetricSpace X] {x y : X} (γ : Path x y) : ℝ≥0∞ :=
  eVariationOn (γ : I → X) Set.univ

/-- A length space: the distance between any two points is the infimum of the lengths of the
paths joining them. -/
def IsLengthSpace (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, edist x y = ⨅ γ : Path x y, pathLength γ

/-- A geodesic space: a length space in which that infimum is always attained, so any two
points are joined by a shortest path. -/
def IsGeodesicSpace (X : Type*) [MetricSpace X] : Prop :=
  IsLengthSpace X ∧ ∀ x y : X, ∃ γ : Path x y, pathLength γ = edist x y

theorem gls_eVariation_le_of_lipschitz {X : Type*} [PseudoMetricSpace X] (γ : I → X) (L : ℝ)
    (hL : 0 ≤ L) (h : ∀ s t : I, dist (γ s) (γ t) ≤ L * |(s : ℝ) - t|) :
    eVariationOn γ Set.univ ≤ ENNReal.ofReal L := by
  refine iSup_le fun p => ?_
  obtain ⟨n, u, hu, -⟩ := p
  calc ∑ i ∈ Finset.range n, edist (γ (u (i + 1))) (γ (u i))
      ≤ ∑ i ∈ Finset.range n, ENNReal.ofReal (L * ((u (i + 1) : ℝ) - u i)) := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [edist_dist]
        apply ENNReal.ofReal_le_ofReal
        have h1 := h (u (i + 1)) (u i)
        have h2 : (u i : ℝ) ≤ u (i + 1) := hu (Nat.le_succ i)
        rwa [abs_of_nonneg (by linarith)] at h1
    _ = ENNReal.ofReal (∑ i ∈ Finset.range n, L * ((u (i + 1) : ℝ) - u i)) := by
        rw [ENNReal.ofReal_sum_of_nonneg]
        intro i _
        have h2 : (u i : ℝ) ≤ u (i + 1) := hu (Nat.le_succ i)
        exact mul_nonneg hL (by linarith)
    _ ≤ ENNReal.ofReal L := by
        apply ENNReal.ofReal_le_ofReal
        rw [← Finset.mul_sum, Finset.sum_range_sub (fun i => (u i : ℝ))]
        have h3 := (u n).2.2
        have h4 := (u 0).2.1
        nlinarith

theorem gls_edist_add_edist_le {X : Type*} [PseudoEMetricSpace X] (γ : I → X) (t : I) :
    edist (γ 0) (γ t) + edist (γ t) (γ 1) ≤ eVariationOn γ Set.univ := by
  calc edist (γ 0) (γ t) + edist (γ t) (γ 1)
      ≤ eVariationOn γ (Set.univ ∩ Set.Icc 0 t) + eVariationOn γ (Set.univ ∩ Set.Icc t 1) :=
        add_le_add
          (eVariationOn.edist_le γ (show (0 : I) ∈ Set.univ ∩ Set.Icc 0 t from ⟨trivial, le_rfl, t.2.1⟩)
            (show t ∈ Set.univ ∩ Set.Icc 0 t from ⟨trivial, t.2.1, le_rfl⟩))
          (eVariationOn.edist_le γ (show t ∈ Set.univ ∩ Set.Icc t 1 from ⟨trivial, le_rfl, t.2.2⟩)
            (show (1 : I) ∈ Set.univ ∩ Set.Icc t 1 from ⟨trivial, t.2.2, le_rfl⟩))
    _ = eVariationOn γ (Set.univ ∩ Set.Icc 0 1) :=
        eVariationOn.Icc_add_Icc γ t.2.1 t.2.2 trivial
    _ ≤ eVariationOn γ Set.univ := eVariationOn.mono γ Set.inter_subset_left

theorem gls_approx_split {X : Type*} [MetricSpace X] (hX : IsLengthSpace X) (z y : X)
    {a b ε : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hε : 0 < ε) (hzy : dist z y ≤ a + b) :
    ∃ w, dist z w ≤ a ∧ dist w y < b + ε := by
  by_cases hle : dist z y ≤ a
  · exact ⟨y, hle, by simp; linarith⟩
  push Not at hle
  have hlt : edist z y < edist z y + ENNReal.ofReal ε :=
    ENNReal.lt_add_right (edist_ne_top z y) (by simpa using hε)
  have hlt' : (⨅ γ : Path z y, pathLength γ) < edist z y + ENNReal.ofReal ε := by
    rw [← hX z y]; exact hlt
  obtain ⟨γ, hγ⟩ := iInf_lt_iff.mp hlt'
  have hc : Continuous fun t : I => dist z (γ t) := continuous_const.dist γ.continuous
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hc
    (show a ∈ Set.Icc (dist z (γ 0)) (dist z (γ 1)) by simp; exact ⟨ha, hle.le⟩)
  simp only at ht
  refine ⟨γ t, ht.le, ?_⟩
  have h1 := gls_edist_add_edist_le (γ : I → X) t
  have h2 : edist (γ 0) (γ t) + edist (γ t) (γ 1) < edist z y + ENNReal.ofReal ε :=
    lt_of_le_of_lt h1 hγ
  simp only [Path.source, Path.target, edist_dist] at h2
  rw [← ENNReal.ofReal_add dist_nonneg dist_nonneg, ← ENNReal.ofReal_add dist_nonneg hε.le,
    ENNReal.ofReal_lt_ofReal_iff (by positivity)] at h2
  linarith

theorem gls_exact_split {X : Type*} [MetricSpace X] (hX : IsLengthSpace X) (z y : X)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hK : IsCompact (Metric.closedBall z a))
    (hzy : dist z y ≤ a + b) : ∃ w, dist z w ≤ a ∧ dist w y ≤ b := by
  obtain ⟨w, hw, hmin⟩ := hK.exists_isMinOn ⟨z, Metric.mem_closedBall_self ha⟩
    (f := fun w => dist w y) (continuous_id.dist continuous_const).continuousOn
  refine ⟨w, by rw [dist_comm]; exact hw, ?_⟩
  refine le_of_forall_pos_lt_add fun ε hε => ?_
  obtain ⟨v, hv1, hv2⟩ := gls_approx_split hX z y ha hb hε hzy
  have := hmin (show v ∈ Metric.closedBall z a by rw [Metric.mem_closedBall, dist_comm]; exact hv1)
  simp only [Set.mem_ofPred_eq] at this
  linarith

theorem gls_proper {X : Type*} [MetricSpace X] [CompleteSpace X] [LocallyCompactSpace X]
    (hX : IsLengthSpace X) (p : X) (r : ℝ) : IsCompact (Metric.closedBall p r) := by
  set S : Set ℝ := {r | IsCompact (Metric.closedBall p r)} with hS
  have hdown : ∀ r r', r' ≤ r → r ∈ S → r' ∈ S := fun r r' h hr =>
    IsCompact.of_isClosed_subset hr Metric.isClosed_closedBall
      (Metric.closedBall_subset_closedBall h)
  have h0 : (0 : ℝ) ∈ S := by
    show IsCompact (Metric.closedBall p 0)
    rw [Metric.closedBall_zero]; exact isCompact_singleton
  by_contra hr
  have hbdd : BddAbove S := ⟨r, fun r' hr' => by
    by_contra h; exact hr (hdown r' r (le_of_not_ge h) hr')⟩
  set ρ := sSup S with hρ
  have hρ0 : 0 ≤ ρ := le_csSup hbdd h0
  have hbelow : ∀ r' < ρ, r' ∈ S := fun r' h => by
    obtain ⟨s, hs, hlt⟩ := exists_lt_of_lt_csSup ⟨0, h0⟩ h
    exact hdown s r' hlt.le hs
  -- the ball of radius ρ is compact
  have hρS : ρ ∈ S := by
    apply TotallyBounded.isCompact_of_isClosed _ Metric.isClosed_closedBall
    rw [Metric.totallyBounded_iff]
    intro ε hε
    set r₀ := max (ρ - ε / 2) 0 with hr₀
    have hr₀S : r₀ ∈ S := by
      rcases le_total (ρ - ε / 2) 0 with h | h
      · rw [hr₀, max_eq_right h]; exact h0
      · rw [hr₀, max_eq_left h]; exact hbelow _ (by linarith)
    obtain ⟨t, -, htf, hcov⟩ := finite_cover_balls_of_compact hr₀S (e := ε / 4) (by linarith)
    refine ⟨t, htf, fun x hx => ?_⟩
    rw [Metric.mem_closedBall, dist_comm] at hx
    have hr₀0 : 0 ≤ r₀ := le_max_right _ _
    have hr₀ρ : ρ - ε / 2 ≤ r₀ := le_max_left _ _
    have hr₀ρ' : r₀ ≤ ρ := max_le (by linarith) hρ0
    obtain ⟨w, hw1, hw2⟩ := gls_approx_split hX p x hr₀0 (b := ρ - r₀) (ε := ε / 4)
      (by linarith) (by linarith) (by linarith)
    have hwmem : w ∈ Metric.closedBall p r₀ := by rw [Metric.mem_closedBall, dist_comm]; exact hw1
    obtain ⟨c, hc, hwc⟩ := Set.mem_iUnion₂.mp (hcov hwmem)
    refine Set.mem_iUnion₂.mpr ⟨c, hc, ?_⟩
    rw [Metric.mem_ball] at hwc ⊢
    have := dist_triangle x w c
    rw [dist_comm x w] at this
    linarith
  -- and it extends a bit further
  obtain ⟨K', hK'c, hK'⟩ := exists_compact_superset hρS
  obtain ⟨δ, hδ, hthick⟩ := hρS.exists_thickening_subset_open isOpen_interior hK'
  have : ρ + δ / 2 ∈ S := by
    refine IsCompact.of_isClosed_subset hK'c Metric.isClosed_closedBall fun x hx => ?_
    rw [Metric.mem_closedBall, dist_comm] at hx
    obtain ⟨w, hw1, hw2⟩ := gls_approx_split hX p x hρ0 (b := δ / 2) (ε := δ / 2)
      (by linarith) (by linarith) hx
    apply interior_subset
    apply hthick
    rw [Metric.mem_thickening_iff]
    exact ⟨w, by rw [Metric.mem_closedBall, dist_comm]; exact hw1, by rw [dist_comm]; linarith⟩
  have := le_csSup hbdd this
  linarith

theorem gls_finite_chain {X : Type*} [MetricSpace X] (hX : IsLengthSpace X)
    (hP : ∀ (p : X) (r : ℝ), IsCompact (Metric.closedBall p r)) (x y : X) (F : Finset I) :
    ∃ f : I → X, f 0 = x ∧ f 1 = y ∧ (∀ t, dist x (f t) ≤ dist x y) ∧
      ∀ s ∈ insert 0 (insert 1 F), ∀ t ∈ insert 0 (insert 1 F),
        dist (f s) (f t) ≤ dist x y * |(s : ℝ) - t| := by
  set D := dist x y with hD
  have hD0 : 0 ≤ D := dist_nonneg
  induction F using Finset.induction_on with
  | empty =>
    refine ⟨fun t => if t = 1 then y else x, by simp, by simp, fun t => ?_, ?_⟩
    · by_cases ht : t = 1 <;> simp [ht, hD]
    · intro s hs t ht
      simp only [insert_empty_eq, Finset.mem_insert, Finset.mem_singleton] at hs ht
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> simp [hD, dist_comm]
  | insert t F htF ih =>
    obtain ⟨f, hf0, hf1, hfx, hf⟩ := ih
    set G := insert (0 : I) (insert 1 F) with hG
    by_cases htG : t ∈ G
    · refine ⟨f, hf0, hf1, hfx, ?_⟩
      have : insert (0 : I) (insert 1 (insert t F)) = G := by
        ext u; simp only [hG, Finset.mem_insert] at htG ⊢
        constructor
        · rintro (h | h | h | h)
          · exact Or.inl h
          · exact Or.inr (Or.inl h)
          · subst h; exact htG
          · exact Or.inr (Or.inr h)
        · tauto
      rw [this]; exact hf
    have ht0 : (0 : I) ≠ t := fun h => htG (by rw [hG, h]; exact Finset.mem_insert_self _ _)
    have ht1 : (1 : I) ≠ t := fun h => htG (by
      rw [hG, h]; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
    have h0t : (0 : I) < t := lt_of_le_of_ne t.2.1 ht0
    have ht1' : t < (1 : I) := lt_of_le_of_ne t.2.2 ht1.symm
    have hLo : (G.filter (· < t)).Nonempty :=
      ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_insert_self _ _, h0t⟩⟩
    have hHi : (G.filter (t < ·)).Nonempty :=
      ⟨1, Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), ht1'⟩⟩
    set sl := (G.filter (· < t)).max' hLo with hsl
    set sh := (G.filter (t < ·)).min' hHi with hsh
    have hslm := Finset.mem_filter.mp ((G.filter (· < t)).max'_mem hLo)
    have hshm := Finset.mem_filter.mp ((G.filter (t < ·)).min'_mem hHi)
    rw [← hsl] at hslm
    rw [← hsh] at hshm
    have hslt : (sl : ℝ) < t := hslm.2
    have htsh : (t : ℝ) < sh := hshm.2
    have hsplit : dist (f sl) (f sh) ≤ D * ((t : ℝ) - sl) + D * ((sh : ℝ) - t) := by
      have := hf sl hslm.1 sh hshm.1
      rw [abs_of_neg (by linarith)] at this
      linarith
    obtain ⟨w, hw1, hw2⟩ := gls_exact_split hX (f sl) (f sh)
      (mul_nonneg hD0 (by linarith)) (mul_nonneg hD0 (by linarith)) (hP _ _) hsplit
    have hw : ∀ u ∈ G, dist (f u) w ≤ D * |(u : ℝ) - t| := by
      intro u hu
      have hut : u ≠ t := fun h => htG (by rw [← h]; exact hu)
      rcases lt_or_gt_of_ne hut with h | h
      · have hle : u ≤ sl := Finset.le_max' _ u (Finset.mem_filter.mpr ⟨hu, h⟩)
        have h1 := hf u hu sl hslm.1
        have hle' : (u : ℝ) ≤ sl := hle
        have hut' : (u : ℝ) < t := h
        rw [abs_of_nonpos (by linarith)] at h1
        rw [abs_of_neg (by linarith)]
        calc dist (f u) w ≤ dist (f u) (f sl) + dist (f sl) w := dist_triangle _ _ _
          _ ≤ D * -((u : ℝ) - sl) + D * ((t : ℝ) - sl) := add_le_add h1 hw1
          _ = D * -((u : ℝ) - t) := by ring
      · have hle : sh ≤ u := Finset.min'_le _ u (Finset.mem_filter.mpr ⟨hu, h⟩)
        have h1 := hf u hu sh hshm.1
        have hle' : (sh : ℝ) ≤ u := hle
        have hut' : (t : ℝ) < u := h
        rw [abs_of_nonneg (by linarith)] at h1
        rw [abs_of_pos (by linarith)]
        calc dist (f u) w ≤ dist (f u) (f sh) + dist (f sh) w := dist_triangle _ _ _
          _ ≤ D * ((u : ℝ) - sh) + D * ((sh : ℝ) - t) := add_le_add h1 (by rw [dist_comm]; exact hw2)
          _ = D * ((u : ℝ) - t) := by ring
    refine ⟨Function.update f t w, by rw [Function.update_of_ne ht0]; exact hf0,
      by rw [Function.update_of_ne ht1]; exact hf1, fun u => ?_, ?_⟩
    · by_cases hu : u = t
      · subst hu
        rw [Function.update_self, ← hf0]
        have := hw 0 (Finset.mem_insert_self _ _)
        have h2 : |((0 : I) : ℝ) - u| ≤ 1 := by
          rw [abs_le]; have := u.2.1; have := u.2.2; constructor <;> simp <;> linarith
        calc dist (f 0) w ≤ D * |((0 : I) : ℝ) - u| := this
          _ ≤ D * 1 := mul_le_mul_of_nonneg_left h2 hD0
          _ = D := mul_one D
      · rw [Function.update_of_ne hu]; exact hfx u
    · have hmem : ∀ u, u ∈ insert (0 : I) (insert 1 (insert t F)) → u = t ∨ u ∈ G := by
        intro u hu
        simp only [hG, Finset.mem_insert] at hu ⊢
        tauto
      intro s hs u hu
      rcases hmem s hs with rfl | hs' <;> rcases hmem u hu with rfl | hu'
      · simp
      · rw [Function.update_self, Function.update_of_ne (fun h => htG (by rw [← h]; exact hu')), dist_comm,
          abs_sub_comm]
        exact hw u hu'
      · rw [Function.update_self, Function.update_of_ne (fun h => htG (by rw [← h]; exact hs'))]
        exact hw s hs'
      · rw [Function.update_of_ne (fun h => htG (by rw [← h]; exact hs')),
          Function.update_of_ne (fun h => htG (by rw [← h]; exact hu'))]
        exact hf s hs' u hu'

theorem gls_geodesic {X : Type*} [MetricSpace X] (hX : IsLengthSpace X)
    (hP : ∀ (p : X) (r : ℝ), IsCompact (Metric.closedBall p r)) (x y : X) :
    ∃ γ : Path x y, pathLength γ = edist x y := by
  set D := dist x y with hD
  have hD0 : 0 ≤ D := dist_nonneg
  let T : I × I → Set (I → X) := fun i =>
    {f | f 0 = x ∧ f 1 = y ∧ dist (f i.1) (f i.2) ≤ D * |(i.1 : ℝ) - i.2|}
  have hTc : ∀ i, IsClosed (T i) := fun i =>
    (isClosed_eq (continuous_apply 0) continuous_const).inter
      ((isClosed_eq (continuous_apply 1) continuous_const).inter
      (isClosed_le ((continuous_apply i.1).dist (continuous_apply i.2)) continuous_const))
  have hK : IsCompact (Set.pi Set.univ fun _ : I => Metric.closedBall x D) :=
    isCompact_univ_pi fun _ => hP x D
  obtain ⟨f, hfK, hfT⟩ := hK.inter_iInter_nonempty T hTc (fun u => by
    obtain ⟨f, hf0, hf1, hfx, hf⟩ :=
      gls_finite_chain hX hP x y (u.image Prod.fst ∪ u.image Prod.snd)
    refine ⟨f, fun t _ => by rw [Metric.mem_closedBall, dist_comm]; exact hfx t, ?_⟩
    refine Set.mem_iInter₂.mpr fun i hi => ⟨hf0, hf1, hf i.1 ?_ i.2 ?_⟩
    · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hi)))
    · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hi))))
  have hfT' := Set.mem_iInter.mp hfT
  have hf0 : f 0 = x := (hfT' (0, 0)).1
  have hf1 : f 1 = y := (hfT' (0, 0)).2.1
  have hlip : ∀ s t : I, dist (f s) (f t) ≤ D * |(s : ℝ) - t| := fun s t => (hfT' (s, t)).2.2
  have hcont : Continuous f := by
    refine (LipschitzWith.of_dist_le_mul (K := Real.toNNReal D) fun s t => ?_).continuous
    rw [Real.coe_toNNReal _ hD0, Subtype.dist_eq, Real.dist_eq]
    exact hlip s t
  let γ : Path x y := { toFun := f, continuous_toFun := hcont, source' := hf0, target' := hf1 }
  refine ⟨γ, le_antisymm ?_ ?_⟩
  · rw [edist_dist]
    exact gls_eVariation_le_of_lipschitz f D hD0 hlip
  · have := eVariationOn.edist_le f (Set.mem_univ (0 : I)) (Set.mem_univ (1 : I))
    rw [hf0, hf1] at this
    exact this

/-- Hopf-Rinow-Cohn-Vossen: in a complete, locally compact length space every closed ball is
compact, and the distance between any two points is the length of some path joining them, so
the space is a geodesic space. -/
theorem complete_locally_compact_length_space_is_geodesic
    (X : Type*) [MetricSpace X] [CompleteSpace X] [LocallyCompactSpace X]
    (hX : IsLengthSpace X) :
    (∀ (x : X) (r : ℝ), IsCompact (Metric.closedBall x r)) ∧ IsGeodesicSpace X := by
  exact ⟨fun x r => gls_proper hX x r, hX, gls_geodesic hX (fun x r => gls_proper hX x r)⟩

/-- The plane without the origin, with the ordinary straight-line distance. -/
abbrev PuncturedPlane : Type := {p : EuclideanSpace ℝ (Fin 2) // p ≠ 0}

/-- The point (-1, 0) of the punctured plane. -/
noncomputable def ptLeft : PuncturedPlane := ⟨!₂[-1, 0], by
  intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 0) h; simp at this⟩

/-- The point (1, 0) of the punctured plane. -/
noncomputable def ptRight : PuncturedPlane := ⟨!₂[1, 0], by
  intro h; have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 0) h; simp at this⟩

theorem gls_euclid_eq_zero {v : EuclideanSpace ℝ (Fin 2)} (h0 : v 0 = 0) (h1 : v 1 = 0) :
    v = 0 := by
  ext i; fin_cases i <;> simp [h0, h1]

theorem gls_dist_plane (v w : EuclideanSpace ℝ (Fin 2)) :
    dist v w = Real.sqrt ((v 0 - w 0) ^ 2 + (v 1 - w 1) ^ 2) := by
  rw [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, Real.dist_eq, sq_abs, sq_abs]

theorem gls_punctured_path (x y : PuncturedPlane) {h : ℝ} (hh : 0 < h) :
    ∃ γ : Path x y, pathLength γ ≤ ENNReal.ofReal (dist x y * (1 + h)) := by
  obtain ⟨x, hx⟩ := x
  obtain ⟨y, hy⟩ := y
  set a := y 0 - x 0 with ha
  set b := y 1 - x 1 with hb
  set k := -(x 0) * b + x 1 * a with hk
  set c : ℝ := if 0 ≤ k then h else -h with hc
  have hck : 0 ≤ c * k := by
    rw [hc]; split_ifs with h' <;> nlinarith
  have hc2 : c ^ 2 = h ^ 2 := by rw [hc]; split_ifs <;> ring
  set J : EuclideanSpace ℝ (Fin 2) := !₂[-b, a] with hJ
  let m : ℝ → ℝ := fun t => min t (1 - t)
  let g : I → EuclideanSpace ℝ (Fin 2) := fun t =>
    x + (t : ℝ) • (y - x) + (c * m t) • J
  have hg0 : ∀ t : I, g t 0 = x 0 + t * a - c * m t * b := by
    intro t; simp [g, hJ, ha]; ring
  have hg1 : ∀ t : I, g t 1 = x 1 + t * b + c * m t * a := by
    intro t; simp [g, hJ, hb]
  have hgne : ∀ t : I, g t ≠ 0 := by
    intro t ht
    have e0 := hg0 t
    have e1 := hg1 t
    rw [ht] at e0 e1
    simp only [PiLp.zero_apply] at e0 e1
    have hm0 : 0 ≤ m t := le_min t.2.1 (by linarith [t.2.2])
    have hkey : k + c * m t * (a ^ 2 + b ^ 2) = 0 := by
      linear_combination b * e0 - a * e1
    have hkey2 : h ^ 2 * (m t * (a ^ 2 + b ^ 2)) = 0 := by
      have : c * k + c ^ 2 * (m t * (a ^ 2 + b ^ 2)) = 0 := by linear_combination c * hkey
      rw [hc2] at this
      have h1 : 0 ≤ h ^ 2 * (m t * (a ^ 2 + b ^ 2)) := by positivity
      linarith
    rcases mul_eq_zero.mp hkey2 with h2 | h2
    · exact absurd h2 (by positivity)
    rcases mul_eq_zero.mp h2 with h3 | h3
    · rcases min_choice (t : ℝ) (1 - t) with h4 | h4
      · have : (t : ℝ) = 0 := by rw [← h4]; exact h3
        rw [h3, this] at e0 e1
        exact hx (gls_euclid_eq_zero (by linarith) (by linarith))
      · have : (1 : ℝ) - t = 0 := by rw [← h4]; exact h3
        have : (t : ℝ) = 1 := by linarith
        rw [h3, this] at e0 e1
        exact hy (gls_euclid_eq_zero (by linarith) (by linarith))
    · have ha0 : a = 0 := by nlinarith
      have hb0 : b = 0 := by nlinarith
      rw [ha0, hb0] at e0 e1
      exact hx (gls_euclid_eq_zero (by linarith) (by linarith))
  have hgc : Continuous g := by
    have : Continuous m := continuous_id.min (continuous_const.sub continuous_id)
    fun_prop
  let γ : Path (⟨x, hx⟩ : PuncturedPlane) ⟨y, hy⟩ :=
    { toFun := fun t => ⟨g t, hgne t⟩
      continuous_toFun := hgc.subtype_mk _
      source' := by ext1; simp [g, m]
      target' := by ext1; simp [g, m] }
  refine ⟨γ, ?_⟩
  have hD : dist (⟨x, hx⟩ : PuncturedPlane) ⟨y, hy⟩ = Real.sqrt (a ^ 2 + b ^ 2) := by
    rw [Subtype.dist_eq, gls_dist_plane]; congr 1; ring
  rw [hD]
  apply gls_eVariation_le_of_lipschitz _ _ (by positivity)
  intro s t
  show dist (g s) (g t) ≤ _
  rw [gls_dist_plane, hg0, hg0, hg1, hg1]
  have hm : (m s - m t) ^ 2 ≤ ((s : ℝ) - t) ^ 2 := by
    rw [sq_le_sq]
    have := abs_min_sub_min_le_max (s : ℝ) (1 - s) t (1 - t)
    rw [show (1 - (s : ℝ)) - (1 - t) = -((s : ℝ) - t) by ring, abs_neg, max_self] at this
    exact this
  rw [Real.sqrt_le_iff]
  refine ⟨by positivity, ?_⟩
  rw [mul_pow, mul_pow, sq_abs, Real.sq_sqrt (by positivity)]
  have hE : (x 0 + s * a - c * m s * b - (x 0 + t * a - c * m t * b)) ^ 2 +
      (x 1 + s * b + c * m s * a - (x 1 + t * b + c * m t * a)) ^ 2 =
      (a ^ 2 + b ^ 2) * (((s : ℝ) - t) ^ 2 + h ^ 2 * (m s - m t) ^ 2) := by
    linear_combination (a ^ 2 + b ^ 2) * (m s - m t) ^ 2 * hc2
  rw [hE]
  have hab : 0 ≤ a ^ 2 + b ^ 2 := by positivity
  have : ((s : ℝ) - t) ^ 2 + h ^ 2 * (m s - m t) ^ 2 ≤ (1 + h) ^ 2 * ((s : ℝ) - t) ^ 2 := by
    nlinarith [mul_le_mul_of_nonneg_left hm (sq_nonneg h), mul_nonneg hh.le (sq_nonneg ((s : ℝ) - t))]
  calc (a ^ 2 + b ^ 2) * (((s : ℝ) - t) ^ 2 + h ^ 2 * (m s - m t) ^ 2)
      ≤ (a ^ 2 + b ^ 2) * ((1 + h) ^ 2 * ((s : ℝ) - t) ^ 2) := mul_le_mul_of_nonneg_left this hab
    _ = _ := by ring

/-- The plane with the origin removed, with the ordinary distance, is a length space. -/
theorem punctured_plane_is_length_space : IsLengthSpace PuncturedPlane := by
  intro x y
  apply le_antisymm
  · refine le_iInf fun γ => ?_
    have := eVariationOn.edist_le (γ : I → PuncturedPlane) (Set.mem_univ (0 : I))
      (Set.mem_univ (1 : I))
    simpa [pathLength] using this
  · refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
    set D := dist x y with hD
    have hD0 : 0 ≤ D := dist_nonneg
    have hε' : (0 : ℝ) < ε := hε
    obtain ⟨γ, hγ⟩ := gls_punctured_path x y (h := ε / (D + 1)) (by positivity)
    refine (iInf_le _ γ).trans (hγ.trans ?_)
    rw [edist_dist, ← hD, ← ENNReal.ofReal_coe_nnreal, ← ENNReal.ofReal_add hD0 hε'.le]
    apply ENNReal.ofReal_le_ofReal
    have : D * (ε / (D + 1)) ≤ ε := by
      rw [mul_div_assoc', div_le_iff₀ (by positivity)]
      nlinarith
    nlinarith

/-- In the plane without the origin, (-1, 0) and (1, 0) are at distance 2, but every path
between them avoiding the origin is longer than 2: no shortest path exists, so the punctured
plane is not a geodesic space. -/
theorem punctured_plane_no_shortest_path :
    edist ptLeft ptRight = 2 ∧ ∀ γ : Path ptLeft ptRight, 2 < pathLength γ := by
  constructor
  · rw [Subtype.edist_eq, edist_dist, gls_dist_plane]
    simp [ptLeft, ptRight]
    rw [show ((-1 : ℝ) - 1) ^ 2 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · intro γ
    have hc : Continuous fun t : I => (γ t : EuclideanSpace ℝ (Fin 2)) 0 := by fun_prop
    obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hc
      (show (0 : ℝ) ∈ Set.Icc ((γ 0 : EuclideanSpace ℝ (Fin 2)) 0) ((γ 1 : EuclideanSpace ℝ (Fin 2)) 0) by
        rw [γ.source, γ.target]; simp [ptLeft, ptRight])
    simp only at ht
    set v : EuclideanSpace ℝ (Fin 2) := (γ t : EuclideanSpace ℝ (Fin 2)) with hv
    have hv1 : v 1 ≠ 0 := fun h => (γ t).2 (gls_euclid_eq_zero ht h)
    have hsq : 0 < v 1 ^ 2 := by positivity
    have h1 : 1 < dist ptLeft (γ t) := by
      rw [Subtype.dist_eq, gls_dist_plane, ← hv, ht]
      simp [ptLeft]
      rw [Real.lt_sqrt (by norm_num)]
      nlinarith
    have h2 : 1 < dist (γ t) ptRight := by
      rw [Subtype.dist_eq, gls_dist_plane, ← hv, ht]
      simp [ptRight]
      rw [Real.lt_sqrt (by norm_num)]
      nlinarith
    have h3 := gls_edist_add_edist_le (γ : I → PuncturedPlane) t
    simp only [Path.source, Path.target, edist_dist] at h3
    rw [← ENNReal.ofReal_add dist_nonneg dist_nonneg] at h3
    refine lt_of_lt_of_le ?_ h3
    have h4 : ENNReal.ofReal 2 < ENNReal.ofReal (dist ptLeft (γ t) + dist (γ t) ptRight) :=
      (ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (by linarith)
    rwa [ENNReal.ofReal_ofNat] at h4

-- The 5-step routes along the grid from (0, 0) to (3, 2): strings of 5 steps with exactly
-- 3 east steps. There are 10 of them, which is C(5, 2).
example : (Finset.univ.filter
    (fun s : Fin 5 → Bool => (Finset.univ.filter (fun i => s i = true)).card = 3)).card = 10 := by
  decide
example : Nat.choose 5 2 = 10 := by decide
-- Half-block and third-block grids: C(10, 4) = 210 and C(15, 6) = 5005 shortest grid routes.
example : Nat.choose 10 4 = 210 := by decide
example : Nat.choose 15 6 = 5005 := by decide
-- Taxicab distance from (0, 0) to (3, 2): 3 blocks east plus 2 blocks north.
example : |(3 : ℤ) - 0| + |(2 : ℤ) - 0| = 5 := by decide

#print axioms complete_locally_compact_length_space_is_geodesic
#print axioms punctured_plane_is_length_space
#print axioms punctured_plane_no_shortest_path
#print axioms gls_eVariation_le_of_lipschitz
#print axioms gls_edist_add_edist_le
#print axioms gls_approx_split
#print axioms gls_exact_split
#print axioms gls_proper
#print axioms gls_finite_chain
#print axioms gls_geodesic
#print axioms gls_euclid_eq_zero
#print axioms gls_dist_plane
#print axioms gls_punctured_path
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'complete_locally_compact_length_space_is_geodesic' depends on axioms: [propext, Classical.choice, Quot.sound]
'punctured_plane_is_length_space' depends on axioms: [propext, Classical.choice, Quot.sound]
'punctured_plane_no_shortest_path' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_eVariation_le_of_lipschitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_edist_add_edist_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_approx_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_exact_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_proper' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_finite_chain' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_geodesic' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_euclid_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_dist_plane' depends on axioms: [propext, Classical.choice, Quot.sound]
'gls_punctured_path' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the Python.
> - **A finer street grid.** Change `for g in (1, 2, 3):` to `for g in (1, 2, 3, 4):`. On a quarter-block grid, how many shortest routes? 125970, by both counts. The number grows without limit, which is why the taxicab plane has infinitely many shortest paths.
> - **A finer staircase.** Change `for k in (1, 10, 100):` to `for k in (1, 10, 100, 1000):`. The gap to the diagonal falls to 0.001664, and the length? Still 5.000000. Closeness of paths says nothing about closeness of lengths.
> - **More chords.** Change `for n in (1, 2, 4, 16, 256):` to add `4096`. The sum prints as 3.141593, the same as $`\pi`$ to six decimals, and the gap prints as 0.000000. The assert that the gap is positive still passes: no partition sum reaches the arc length, they only approach it.

---

## The usual mistake

> [!warning]
> **Thinking that a greatest lower bound of path lengths must be the length of some path.** In the plane without the origin, (−1, 0) and (1, 0) are 2 km apart, and detours come within 0.000001 km of that, but every route avoiding the hole is longer. A shortest path needs the theorem's hypotheses or a direct construction.
>
> - **Thinking a shortest path is unique.** In the taxicab plane there are 10 grid routes from (0, 0) to (3, 2), and the diagonal is a shortest path too, all of length 5.
> - **Thinking the metric distance is always a path length.** On the chord circle the distance is 2, but every path along the circle is at least 3.141593. Path lengths only bound the distance from above.
> - **Thinking lengths converge when paths do.** Staircases 0.016641 from the diagonal are still 5.000000 long; the diagonal is 3.605551.
> - **Thinking complete is enough.** The graph with edges of length $`1 + 1/n`$ is complete, yet the best of 1000 edges is 1.001000 and no path has length 1.

---

## Where you meet it in real life

- **Chip and circuit-board wiring.** Wires run on horizontal and vertical tracks, so wire length is taxicab length. Between two pins 3 tracks across and 2 up there are 10 shortest grid routes, and routers use that freedom to steer around crowded areas.
- **Robot path planning.** Planners keep each obstacle's boundary in the free space, which makes it complete, so a shortest path exists and hugs the obstacle's edge. Remove a point obstacle with nothing kept, and the planner chases detours that never settle, like the 2.000001 km route over the hole.
- **Road networks.** Roads with lengths form a metric graph. A network with finitely many roads is complete and locally compact, so the shortest route navigation software looks for really exists.
- **Groups seen as shapes.** A group with a finite set of generators becomes a graph, each edge of length 1. That graph is a geodesic space, and the rest of this shelf studies groups through its shortest paths.

> **Say it back**
> The length of a path is the limit of the sums of distances between cut points along it, and it needs nothing but the distance. In a length space the distance between two points is the greatest lower bound of the lengths of paths between them. In a geodesic space that bound is always reached by a shortest path, though not always by only one. A complete, locally compact length space has compact closed balls, and then Arzela-Ascoli turns a sequence of nearly shortest paths into a shortest one. Remove a point, or let edges pile up at a vertex, and the bound is no longer reached.

---

## What this builds on

- [Metric space](../../17-Topology/01-Metric%20Spaces/01-metric-spaces.md): the three rules for a distance, and the triangle inequality that makes partition sums grow.
- [Compactness three ways](../../17-Topology/01-Metric%20Spaces/06-compactness-in-metric-spaces.md): complete and totally bounded equals compact, the tool that makes the big closed ball compact.
- [Arzela-Ascoli](../../17-Topology/01-Metric%20Spaces/09-arzela-ascoli.md): equicontinuous paths in a compact region have a uniformly convergent subsequence, which becomes the shortest path.
- [Lattice paths](../../04-Combinatorics%20and%20graphs/06-Lattice%20Paths%20and%20Catalan%20Numbers/01-lattice-paths.md): the count $`C(m + n, n)`$ of grid routes, here $`C(5, 2)`$ = 10.
- [Hopf-Rinow](../05-Riemannian%20Geometry/10-hopf-rinow-and-completeness.md): the same theorem for Riemannian manifolds, proved with geodesics and the exponential map.

## Where this goes next

- [CAT(0) spaces](02-cat0-spaces-and-the-bruhat-tits-fixed-point-theorem.md): the next card; geodesic spaces whose triangles are no fatter than flat ones, where shortest paths become unique.
- [Gromov-Hausdorff distance](03-gromov-hausdorff-distance.md): a distance between whole metric spaces, under which limits of length spaces are length spaces.
- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): a group's Cayley graph is a geodesic space, and its large-scale shape is a property of the group.
- [Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md): geodesic spaces whose geodesic triangles are thin.
- [Bass-Serre theory](10-bass-serre-trees.md): trees as geodesic spaces, where the shortest path between two points is unique, and groups such as the modular group acting on them.

The theorem says a shortest path exists, but not how many there are; which geometric condition forces it to be unique?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Bridson, Martin R., and André Haefliger. *Metric Spaces of Non-Positive Curvature*. Grundlehren der mathematischen Wissenschaften 319, Springer, 1999. [DOI 10.1007/978-3-662-12494-9](https://doi.org/10.1007/978-3-662-12494-9). Part I, Chapter 1: lengths of curves and geodesic spaces; Chapter 3: length spaces and the metric Hopf-Rinow theorem.
- Burago, Dmitri, Yuri Burago and Sergei Ivanov. *A Course in Metric Geometry*. Graduate Studies in Mathematics 33, American Mathematical Society, 2001. [DOI 10.1090/gsm/033](https://doi.org/10.1090/gsm/033). Chapter 2: length structures, the midpoint test and the Hopf-Rinow-Cohn-Vossen theorem.
- Cohn-Vossen, Stefan. "Existenz kürzester Wege." *Compositio Mathematica* 3 (1936). [Numdam](https://www.numdam.org/item/CM_1936__3__441_0/). The existence of shortest paths in locally compact length spaces, the metric form of the theorem.
- Hopf, Heinz, and Willi Rinow. "Ueber den Begriff der vollständigen differentialgeometrischen Fläche." *Commentarii Mathematici Helvetici* 3 (1931). [DOI 10.1007/BF01601813](https://doi.org/10.1007/BF01601813). The original theorem for complete surfaces.
