# Hyperbolic groups: every geodesic triangle in the Cayley graph is delta-thin, which for a finitely presented group happens exactly when the Dehn function is linear

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Hyperbolic groups

---

## General Overview

Walk the streets of a grid city, one block at a time. Mark three corners: (0, 0), (8, 0) and (0, 8). Join them by shortest walks: along the bottom street, up the left street, and down a staircase of alternate north and west blocks. The staircase passes the corner (4, 4). From there the bottom street is 4 blocks away, and so is the left street.

Make the triangle twice as big and that gap doubles. With corners at distance n the gap is n/2, so no fixed number bounds it. Now draw the biggest possible triangle in the hyperbolic plane, with its corners pushed out to infinity. Every point of every side stays within 0.881374 of the other two sides.

That contrast is the whole idea. Call a space **hyperbolic** if one number, written δ (delta), bounds the gap for every triangle at once. A group is hyperbolic when its Cayley graph (the network with one dot per group element and one edge per generator step) is. Such groups turn out to be the ones whose word problem (deciding whether a word in the generators equals the identity) a greedy shortcut solves. With a suitable finite list of defining rules, every nonempty reduced word that equals the identity contains more than half of one rule. Swapping that half for the shorter rest shrinks the word.

**A group is hyperbolic when one number δ bounds how far any point on one side of any triangle in its Cayley graph can be from the other two sides; trees have δ = 0, the hyperbolic plane has δ = ln(1 + √2) ≈ 0.881, the grid has no δ at all, the property survives quasi-isometry, and a finitely presented group has it exactly when its Dehn function is linear.**

**What kind of fact this is:** a definition, followed by theorems. Trees, the grid and the ideal triangle are proved on this card in Why it works. Quasi-isometry invariance, through the Morse lemma, and that hyperbolic implies a linear Dehn function are proved in outline. The sharpness of 0.881 for every hyperbolic triangle is stated with sources and checked numerically. The converse, that a linear Dehn function makes a group hyperbolic, is stated with sources and illustrated by $`\mathbb{Z}^2`$.

### The picture: a fat triangle and a thin one

<p align="center"><img src="../figures/hyperbolic-groups-and-thin-triangles.svg" alt="Left: a triangle in the grid with corners (0,0), (8,0), (0,8) and a staircase third side; the staircase corner (4,4) is 4 blocks from both other sides. Right: the ideal triangle with corners -1, 1 and infinity in the half-plane; its top point i is 0.881 from the side Re z = 1, reached along a dashed arc ending at (1, 1.414)" width="420"></p>

To scale. Left: the grid triangle with n = 8; the dashed lines are the two 4-block gaps. Right: the upper half-plane map of the hyperbolic plane ([Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md)). The ideal triangle has corners −1, 1 and the point at infinity. The dashed arc is the shortest path from i, the top point of the semicircle side, to the right-hand side; it is part of the circle of radius √2 about (1, 0).

---

## The formula

A **geodesic space** is a space with a distance d in which any two points p, q are joined by a shortest path, written [p, q], whose length is d(p, q) ([Length and geodesic spaces](01-geodesic-and-length-spaces.md)). A **geodesic triangle** is three points and a chosen shortest path between each pair. The distance from a point x to a set of points, such as two sides of a triangle, is the distance to the nearest point of the set.

The triangle with corners p, q, r is **δ-slim** when each side lies within δ of the other two:

```math
d\big(x,\ [q,r] \cup [r,p]\big) \le \delta \quad \text{for every point } x \text{ on } [p,q], \text{ and likewise for the other two sides}
```

**Read it aloud:** every point on one side is within delta of one of the other two sides.

The title's word "thin" means the same here. Some books keep "δ-thin" for a variant that holds, with a different δ, exactly when slimness does.

The space is **δ-hyperbolic** when every geodesic triangle in it is δ-slim. A finitely generated group G with a finite generating set S is **hyperbolic** when its Cayley graph, with each edge of length 1, is δ-hyperbolic for some δ.

The second half of the title links this geometry to algebra. Take a finite presentation of G: generators and a finite list of relators, words declared equal to 1. For a word w that equals 1 in G, its **area** is the fewest relators needed to reduce it to the empty word, with free cancellation (deleting a letter next to its inverse) free of charge. The **Dehn function** D(N) is the largest area of such a word of length at most N ([The word problem](05-word-problem-and-dehn-functions.md)).

```math
G \text{ is hyperbolic} \iff \text{there is a constant } C \text{ with } \mathrm{Area}(w) \le C\,\lvert w\rvert \text{ for every word } w \text{ equal to } 1
```

**Read it aloud:** a finitely presented group is hyperbolic exactly when the area of every word equal to one is at most a constant times its length.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`d(p,q)`$, $`d(x, [q,r] \cup [r,p])`$ | distance between two points; distance from x to the nearest point of the other two sides | 4, from (4, 4) to the bottom street | — |
| $`[p,q]`$; $`o`$ | a chosen shortest path from p to q; in a tree, the branch point where a triangle's three legs meet | the staircase from (8, 0) to (0, 8) | — |
| $`z = x + iy`$, $`\rho`$ | a point of the upper half-plane, at height y > 0; the height of its nearest point on a vertical line | top point i = (0, 1); ρ = √2 = 1.414214 | — |
| $`\delta`$ | the slimness bound, one number for all triangles | 0 for a tree, 0.881374 for the hyperbolic plane | more triangles pass |
| $`n`$ | side length of the grid triangle | 8 | the gap n/2 grows without bound |
| $`G`$, $`S`$ | a group and a finite set of generators | free group on a, b; or $`\mathbb{Z}^2`$ | — |
| $`w`$, $`\lvert w\rvert`$ | a word in the generators and its number of letters | aabABcdCDAcabABcdCDC, 20 letters | — |
| $`\mathrm{Area}(w)`$ | fewest relators that reduce w to the empty word | 2 for the word above | — |
| $`D(N)`$ | Dehn function: worst area over words of length at most N | linear for the surface group; quadratic for $`\mathbb{Z}^2`$, area 64 at length 32 | — |
| $`C`$ | the constant in the linear bound | 1/2 via Dehn's algorithm below | — |
| $`\lambda`$, $`\varepsilon`$; $`\gamma`$ | quasi-isometry constants: distances stretch by at most a factor λ plus ε; a quasi-geodesic path | λ = 2, ε = 0 for the bent grid path | the Morse distance R grows |
| $`R`$ | Morse distance: how far a quasi-geodesic can stray from a geodesic | bounded in hyperbolic spaces; unbounded in the grid, already 8 for the bent path | — |

Capital letters in words are inverses: A means a⁻¹. The letter δ is introduced here.

### When it holds

- **A geodesic space.** Slim triangles need shortest paths. Without them, Gromov's four-point condition (an inequality among the distances of four points) takes over.
- **A finite generating set.** Make every element of $`\mathbb{Z}^2`$ a generator and any two elements become 1 apart. Every side of a triangle is then at most one edge, whose midpoint is 0.5 from both ends, so the slimness is at most 0.5, and the grid triangle reaches it. The Cayley graph is bounded, so it is trivially hyperbolic, though $`\mathbb{Z}^2`$ is not. Finite generation is what keeps the Cayley graph shaped like the group.
- **"Some δ", not a particular δ.** Changing generators changes δ. Only the existence of δ is a property of the group.
- **A finite presentation, for the Dehn function.** The Dehn function needs finitely many relators. Changing the presentation changes D(N) only up to constants, so linear stays linear.
- **Coarse, not local.** Small triangles prove nothing. The grid's triangle with n = 2 is only 1 block fat; the failure appears as n grows.

---

## Why it works

### Step 0: thinness is coarse, so it survives bounded distortion

Slimness ignores everything smaller than δ. A map that stretches distances by at most a fixed factor, plus a fixed error, cannot turn a bounded gap into an unbounded one. So the property belongs to the group, whatever generators draw its Cayley graph.

### Step 1: in a tree every triangle is a tripod, so δ = 0

A **tree** is a connected graph with no loops. Between two points there is exactly one path without backtracking, so it is the geodesic. Take corners p, q, r. The paths from p to q and from p to r share a first stretch, then split at a branch point o. The three sides are the three legs from o, each used twice.

Any point on [p, q] lies on the leg from o to p or on the leg from o to q. Both legs belong to another side. So the distance is 0.

The free group on a, b has a 4-valent tree as Cayley graph, so it is hyperbolic with δ = 0. The checks build 60 random triangles from reduced words and find slimness 0 in every one.

### Step 2: the grid has no δ

In $`\mathbb{Z}^2`$ with generators a = (1, 0) and b = (0, 1), the Cayley graph distance is the block distance $`\lvert x - x'\rvert + \lvert y - y'\rvert`$. Take corners (0, 0), (n, 0), (0, n), with the staircase as the third side. For even n the staircase passes (n/2, n/2). Its block distance to the bottom street is n/2, and to the left street also n/2.

No other point does worse, so the slimness is exactly n/2. The checks find 1, 2, 4, 8, 16 for n = 2, 4, 8, 16, 32, by block distance and again by breadth-first search through the grid. Since n/2 grows without bound, no single δ works: $`\mathbb{Z}^2`$ is not hyperbolic. Neither is the flat plane, where the midpoint of the long side is n/2 from both short sides.

### Step 3: the hyperbolic plane, with its worst triangle

Work in the upper half-plane, points z = x + iy with y > 0, where the distance between two points satisfies

```math
\cosh d = 1 + \frac{(x - x')^2 + (y - y')^2}{2\,y\,y'}
```

([Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md)). The vertical line Re z = a is a geodesic. Minimising over its points gives the distance from z to it:

```math
\sinh d = \frac{\lvert x - a\rvert}{y}, \qquad \text{reached at height } \rho = \sqrt{(x-a)^2 + y^2}
```

**Read it aloud:** the sinh of the distance to a vertical line is the horizontal gap divided by the height.

<details>
<summary>Detailed proof: the distance to a vertical line</summary>

Put the point of the line at a + it. Write $`\rho^2 = (x-a)^2 + y^2`$. The distance formula gives

$`\displaystyle \cosh d(t) = 1 + \frac{\rho^2 - 2yt + t^2}{2yt} = \frac{\rho^2 + t^2}{2yt}.`$

The fraction $`(\rho^2 + t^2)/t`$ is smallest at $`t = \rho`$, where it equals $`2\rho`$. So $`\cosh d = \rho / y`$ and

$`\displaystyle \sinh^2 d = \frac{\rho^2}{y^2} - 1 = \frac{(x-a)^2}{y^2}.`$

</details>

The **ideal triangle** has corners −1, 1 and infinity. Its sides are the lines Re z = −1 and Re z = 1 and the unit semicircle. A point $`(\cos t, \sin t)`$ on the semicircle has distance to the right side with sinh equal to $`(1 - \cos t)/\sin t = \tan(t/2)`$. To the left side it is $`\cot(t/2)`$. The smaller of the two is largest when they are equal, at the top point i. There both sinh values are 1:

```math
\delta_{\text{ideal}} = \mathrm{arcsinh}\, 1 = \ln\big(1 + \sqrt{2}\big) = 0.881374
```

The vertical sides give the same value, because a symmetry of the plane permutes the three sides.

**Every triangle is thin.** A short area argument gives a bound for all triangles. Let x on [p, q] be at distance s from the other two sides. The half-disc of radius s about x, on the triangle's side of [p, q], meets no other side, so it lies inside the triangle. Its area is $`\pi(\cosh s - 1)`$. A hyperbolic triangle's area is π minus its angle sum (the angle defect of wing 05), so it is less than π. Hence $`\cosh s < 2`$ and $`s < \mathrm{arccosh}\, 2 = 1.316958`$.

So the hyperbolic plane is hyperbolic, with δ = 1.316958 proved here. The sharp value is the ideal triangle's 0.881374: no finite triangle exceeds it. This card states that fact with its sources and checks it. Equilateral triangles of side 1, 2, 4, 8, 16 have slimness 0.403191, 0.669384, 0.849537, 0.880781, 0.881373, climbing towards the ideal value. Twelve random triangles show that a sampled maximum needs care. Checking 200 points on each side gives 0.877165, and 400 points give 0.877671: samples can only fall short. Along a side the distance to one other side rises from 0 and the distance to the other falls to 0, so the smaller of the two has a single peak, which a ternary search finds: 0.880661, still below 0.881374.

### Step 4: in a hyperbolic space, quasi-geodesics stay close to geodesics

A **quasi-isometry** f from X to Y, with constants λ ≥ 1 and ε ≥ 0, satisfies

```math
\frac{1}{\lambda}\,d(x, x') - \varepsilon \le d\big(f(x), f(x')\big) \le \lambda\,d(x, x') + \varepsilon
```

and every point of Y is within ε of the image ([Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md)). A **quasi-geodesic** is the image of an interval under such a map: a path that is shortest up to a factor λ and an error ε.

The key fact is the **Morse lemma**. In a δ-hyperbolic space, a (λ, ε)-quasi-geodesic between two points stays within a distance R of every geodesic between them. Here R depends only on δ, λ and ε, not on the length of the path.

<details>
<summary>Detailed proof, in outline: why a detour costs exponentially much</summary>

First, in a δ-hyperbolic space, a path of length L from p to q passes within $`\delta \log_2 L + 1`$ of every point of a geodesic [p, q]. To see this, cut the path in half and join the midpoint to p and q by geodesics. Each point of [p, q] is within δ of one of those two geodesics, by slimness. Repeat on the half that is nearer. After $`\log_2 L`$ halvings the pieces have length about 1, so the error has grown by δ per halving.

Second, let x be the point of the geodesic farthest from the quasi-geodesic γ, at distance h. Step 2h along the geodesic each way from x, jump to γ (at most h), and follow γ between the two landing points. Every point of this detour is at least h from x. Its length L is at most a constant times h, because γ is a quasi-geodesic and the landing points are at most 6h apart. The first fact gives $`h \le \delta \log_2 L + 1`$. A logarithm of a multiple of h grows more slowly than h, so h is bounded. The bound is R; the other direction, γ staying near the geodesic, follows in the same way.

Full proof: Bridson and Haefliger, Part III.H, chapter 1.

</details>

In the grid the lemma fails. The checks build a bent path from (0, 0) up a staircase to (8, 8), then down another to (16, 0). Its 32 steps never exceed 2 times the block distance between their ends, so λ = 2, ε = 0. Yet it strays 8 from the straight geodesic along the bottom. With corners 2n apart it strays n, without bound.

### Step 5: hyperbolicity is a quasi-isometry invariant

Let f from X to Y be a (λ, ε)-quasi-isometry of geodesic spaces, with Y δ-hyperbolic. Take a geodesic triangle in X with corners p, q, r.

1. The image of each side, with gaps of size at most λ + ε filled by short geodesics, is a quasi-geodesic in Y.
2. By the Morse lemma each image side lies within R of a geodesic side of the triangle f(p), f(q), f(r) in Y, and that geodesic side lies within R of the image side.
3. That geodesic triangle is δ-slim. So each image side lies within R + δ + R of the union of the other two image sides, up to the small gaps.
4. Pull back through f. Points whose images are within K are within λ(K + ε) in X. So the original triangle is δ′-slim with δ′ = λ(2R + δ + ε) plus a constant from the gaps.

The δ′ depends only on λ, ε and δ, so X is hyperbolic. Two consequences follow.

- **Generators do not matter.** Cayley graphs of one group for two finite generating sets are quasi-isometric, so hyperbolicity is a property of the group.
- **Acting on a hyperbolic space is enough.** If a group acts on a geodesic space by isometries properly (each bounded region meets only finitely many of its own images) and with compact quotient, its Cayley graph is quasi-isometric to that space (the Švarc–Milnor lemma, on [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md)).

The fundamental group of a closed surface of genus 2 acts this way on the hyperbolic plane, with an octagon as its tile, so it is hyperbolic. In the house example SL(2, ℤ), send a to `[[1, 2], [0, 1]]` and b to `[[1, 0], [2, 1]]`. These two matrices generate a free group of index 12 (it has 12 cosets), a classical fact; the structure of SL(2, ℤ) itself is on [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md). The checks confirm freeness to length 6: 1,457 reduced words give 1,457 different matrices. A finite-index subgroup is quasi-isometric to the whole group, and the free group's Cayley graph is a tree, so SL(2, ℤ) is hyperbolic.

### Step 6: hyperbolic means linear Dehn function

**Dehn's algorithm** ([The word problem](05-word-problem-and-dehn-functions.md)) replaces a subword that is more than half of a relator, read cyclically or backwards, by the inverse of the shorter rest, cancels, and repeats.

Each step uses one relator and shortens the word by at least 1 letter. So if the algorithm always finds a subword, the area is at most |w|: a linear Dehn function with C = 1. A presentation where it always works is a **Dehn presentation**. When every relator has even length, as below, each step saves at least 2 letters and C = 1/2.

The genus-2 surface group has the presentation with generators a, b, c, d (The word problem's a1, b1, a2, b2) and one relator abABcdCD, of length 8. Two cyclic shifts of it, or of its inverse, share at most one letter in a row, so every 5-letter piece names its relator uniquely. The checks count 64 different pieces of length 5 to 8: 16 cyclic words times 4 lengths. In 1911 Dehn proved that every nonempty reduced word equal to 1 here contains 5 consecutive letters of a cyclic shift of the relator or its inverse. So his algorithm always succeeds.

<details>
<summary>Detailed proof, in outline: every hyperbolic group has a Dehn presentation</summary>

Let G be δ-hyperbolic in the word metric for a finite set S, and put k = 8δ + 1. Take as relators all words of length at most 2k that equal 1. There are finitely many.

Let w be a nonempty reduced word equal to 1. If its length is at most 2k, it is itself a relator. Otherwise it traces a closed loop longer than k in the Cayley graph.

In a δ-hyperbolic space, a path whose every stretch of length k is a geodesic stays within 2δ of a geodesic between its ends. A loop's ends coincide, so such a loop would stay in a ball of radius 2δ. A geodesic stretch of length k > 4δ does not fit in that ball. So some stretch u of w, of length at most k, is not a geodesic.

Replace u by a geodesic v between its ends, which is shorter. The word u followed by v⁻¹ equals 1 and has length less than 2k, so it is one of the chosen relators, and u is more than half of it.

So the presentation is a Dehn presentation, and the area of w is at most |w|. This argument is usually credited to Rips; Gromov's 1987 essay proves both directions. Full proofs of both directions: Bridson and Haefliger, Part III.H, chapter 2.

</details>

**The converse**, stated here with its source: if a finitely presented group has a linear Dehn function, it is hyperbolic. The proof turns ever fatter triangles into loops whose area grows faster than their length. The grid shows that picture. The word $`a^8 b^8 a^{-8} b^{-8}`$ traces the boundary of an 8 by 8 square. It has length 32 and area 64, the number of unit squares inside. With n in place of 8 the area is $`n^2`$ for length 4n, so $`\mathbb{Z}^2`$ has a quadratic Dehn function and Dehn's algorithm stalls on it at once.

---

## Worked numbers, by hand

The ideal triangle, from its top point i = (0, 1) to the side Re z = 1:

| Step | Arithmetic | Value |
| --- | --- | --- |
| foot height ρ | $`\sqrt{(0 - 1)^2 + 1^2} = \sqrt{2}`$ | 1.414214 |
| cosh of the distance | $`\rho / y = \sqrt{2} / 1`$ | 1.414214 |
| sinh of the distance | $`\lvert 0 - 1\rvert / 1`$ | 1 |
| the distance | $`\mathrm{arcsinh}\, 1 = \ln(1 + \sqrt{2})`$ | 0.881374 |
| same to Re z = −1 | by mirror symmetry | 0.881374 |
| grid point (4, 4) to the bottom street | 4 − 0 | 4 |
| grid point (4, 4) to the left street | 4 − 0 | 4 |
| Dehn: aabABcdCDAcabABcdCDC, 20 letters | delete abABcdCD; aA cancels | cabABcdCDC |
| Dehn, second step | delete abABcdCD; cC cancels | empty, area 2 |
| **slimness of the ideal triangle** | | **0.881374** |

So no point on any hyperbolic triangle is more than about 0.88 from the other two sides, while the grid triangle of side 8 already has a point 4 away.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Give $`\mathbb{Z}^2`$ every element as a generator | slimness 0.5 for the n = 8 triangle, whose sides are single edges | Any two elements are 1 apart, so every group looks bounded, hence hyperbolic; the generating set must be finite |
| Trust the Morse lemma in the grid | a path with stretch at most 2 strays 8 from the geodesic | The lemma needs δ-hyperbolicity; in $`\mathbb{Z}^2`$ the stray grows with the path |
| Run Dehn's algorithm on $`\mathbb{Z}^2 = \langle a, b \mid abAB\rangle`$ | stalls after 0 steps at length 32, true area 64 | No subword of 3 letters of the relator appears; quadratic area has no Dehn presentation |
| Take the half-disc bound as the plane's δ | 1.316958 | A valid bound, not the sharp one; the worst triangle gives 0.881374 |

---

## Code, from first principles, and it actually runs

The code measures slimness directly and reaches each answer by at least two roads. Trees: brute force over 60 random triangles against the tripod proof's 0. The grid: block distance, breadth-first search, and the formula n/2. The plane: the closed form arcsinh 1 against a ternary search (cutting an interval into thirds to trap a minimum) in the half-plane. Finite triangles on the hyperboloid model (the plane drawn as the sheet t² − x² − y² = 1) approach it from below, sampled at two step sizes and searched for each side's peak. Dehn's algorithm: 300 random words built from relators, all reduced to the empty word, against the stalled grid word. That word's area comes from the shoelace formula (a polygon's area from its corners) and from counting cells. The house example: matrix products against the free group's word count.

### Python

```python
# Hyperbolic groups and thin triangles -- the check behind the card. Standard library only.
# Slimness of a triangle = the largest distance from a point on one side to the other two sides.
from math import acosh, asinh, sinh, cosh, log, sqrt, pi, cos, sin, exp
MASK, seed = (1 << 64) - 1, [20261130]
def rnd():                                    # SplitMix64, written out so Rust matches
    z = seed[0] = (seed[0] + 0x9E3779B97F4A7C15) & MASK
    z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return z ^ (z >> 31)
def unif(): return (rnd() >> 11) / 9007199254740992.0
def inv(w): return w[::-1].swapcase()         # a capital letter is the inverse letter
def red(w):                                   # free reduction: cancel x X and X x
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase(): out.pop()
        else: out.append(ch)
    return "".join(out)
def randword(n, abc, w=""):                   # a random reduced word of n letters
    while len(w) < n:
        ch = abc[rnd() % len(abc)]; w += "" if w and w[-1] == ch.swapcase() else ch
    return w
def slim(sides, dist):                        # max over side points of the distance to the other two sides
    return max(min(dist(p, q) for j in range(3) if j != i for q in sides[j])
               for i in range(3) for p in sides[i])
# 1. A tree: the Cayley graph of the free group on a, b. Geodesics are unique; triangles are tripods.
def tside(u, v): g = red(inv(u) + v); return [red(u + g[:k]) for k in range(len(g) + 1)]
tdist = lambda x, y: len(red(inv(x) + y))
tree = max(slim([tside(u, v), tside(v, w), tside(w, u)], tdist)
           for u, v, w in [[randword(rnd() % 13, "aAbB") for _ in range(3)] for _ in range(60)])
print(f"tree (free group on a, b): 60 random triangles, largest slimness {tree}")
assert tree == 0
# 2. The grid Z^2: corners (0,0), (n,0), (0,n), third side a staircase. Road 1 by L1 distance, road 2 by BFS.
def grid_sides(n):
    stair = [p for j in range(n) for p in ((n - j, j), (n - j, j + 1))] + [(0, n)]
    return [[(k, 0) for k in range(n + 1)], stair, [(0, k) for k in range(n + 1)]]
l1 = lambda p, q: abs(p[0] - q[0]) + abs(p[1] - q[1])
def bfs_slim(n):                              # graph distance in the grid, box [-n, 2n]^2
    sides, best = grid_sides(n), 0
    for i in range(3):
        D = {p: 0 for j in range(3) if j != i for p in sides[j]}; frontier = list(D)
        while frontier:
            nxt = []
            for (x, y) in frontier:
                for q in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                    if q not in D and -n <= q[0] <= 2 * n and -n <= q[1] <= 2 * n: D[q] = D[(x, y)] + 1; nxt.append(q)
            frontier = nxt
        best = max(best, max(D[p] for p in sides[i]))
    return best
for n in (2, 4, 8, 16, 32):
    s = slim(grid_sides(n), l1)
    print(f"grid n = {n:2d}: slimness {s:2d} (L1), {bfs_slim(n):2d} (BFS), n/2 = {n // 2}")
    assert s == n // 2 == bfs_slim(n)
qp = [(0, 0)]                                  # a bent path: staircase up to (8, 8), staircase down to (16, 0)
for ch in "ur" * 8 + "rd" * 8: x, y = qp[-1]; qp.append((x + (ch == "r"), y + (ch == "u") - (ch == "d")))
assert all(2 * l1(qp[i], qp[j]) >= j - i for i in range(33) for j in range(i + 1, 33))
print(f"grid bent path (0,0)->(8,8)->(16,0): length {len(qp) - 1}, every stretch <= 2 x distance, strays {max(y for x, y in qp)} from the geodesic")
kn = lambda x, y: abs(x[2] - y[2]) if x[:2] == y[:2] else min(  # every element a generator: one edge joins any two
    dx + 4 * (e != f) + dy for e, dx in ((x[0], x[2]), (x[1], 4 - x[2])) for f, dy in ((y[0], y[2]), (y[1], 4 - y[2])))
every = slim([[(p, q, k) for k in range(5)] for p, q in (((0, 0), (8, 0)), ((8, 0), (0, 8)), ((0, 8), (0, 0)))], kn) / 4
print(f"wrong: grid with every element a generator, sides one edge long, points every quarter edge: slimness {every}")
# 3. The hyperbolic plane. Road 1: closed form for the ideal triangle -1, 1, infinity in the half-plane.
hp = lambda x, y, a, b: acosh(1 + ((x - a) ** 2 + (y - b) ** 2) / (2 * y * b))
def tern(f, lo, hi, n):                       # where a one-dip function is smallest, by ternary search
    for _ in range(n):
        m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        lo, hi = (lo, m2) if f(m1) < f(m2) else (m1, hi)
    return (lo + hi) / 2
def to_line(x, y, a):                         # distance to the vertical geodesic Re z = a, and its foot
    u = tern(lambda u: hp(x, y, a, exp(u)), -30.0, 30.0, 100); return hp(x, y, a, exp(u)), exp(u)
ideal = max(min(to_line(cos(t), sin(t), 1.0)[0], to_line(cos(t), sin(t), -1.0)[0]) for t in [pi * k / 2000 for k in range(1, 2000)])
foot = to_line(0.0, 1.0, 1.0)[1]
print(f"ideal triangle: arcsinh 1 = {asinh(1.0):.6f}, ln(1 + sqrt 2) = {log(1 + sqrt(2)):.6f}, searched {ideal:.6f}")
print(f"figure, half-plane: top point (0, 1), foot on Re z = 1 at (1, {foot:.6f}), arc centre (1, 0); grid n = 8: far point (4, 4)")
assert abs(ideal - log(1 + sqrt(2))) < 1e-7 and abs(foot - sqrt(2)) < 1e-6
# Road 2: finite triangles on the hyperboloid t^2 - x^2 - y^2 = 1, geodesics as sinh blends.
hd = lambda p, q: acosh(max(1.0, p[0] * q[0] - p[1] * q[1] - p[2] * q[2]))   # cosh d = the Minkowski product
def geo(p, q, t):
    d = hd(p, q); a, b = sinh((1 - t) * d) / sinh(d), sinh(t * d) / sinh(d)
    return (a * p[0] + b * q[0], a * p[1] + b * q[1], a * p[2] + b * q[2])
to_seg = lambda x, p, q: hd(x, geo(p, q, tern(lambda t: hd(x, geo(p, q, t)), 0.0, 1.0, 60)))  # convex along it
def hslim(P, M, sides):
    return max(min(to_seg(x, P[(i + 1) % 3], P[(i + 2) % 3]), to_seg(x, P[(i + 2) % 3], P[i]))
               for i in sides for x in [geo(P[i], P[(i + 1) % 3], k / M) for k in range(M + 1)])
polar = lambda r, th: (cosh(r), sinh(r) * cos(th), sinh(r) * sin(th)); last = 0.0
for L in (1, 2, 4, 8, 16):
    s = hslim([polar(asinh(sqrt((cosh(L) - 1) / 1.5)), 2 * pi * k / 3) for k in range(3)], 400, [0])
    print(f"equilateral side {L:2d}: slimness {s:.6f}")
    assert last < s < log(1 + sqrt(2)); last = s
def peak(P, i):   # along side i the distance to one other side rises from 0, to the other falls to 0: one peak
    a, b, c = P[i], P[(i + 1) % 3], P[(i + 2) % 3]; f = lambda t: min(to_seg(geo(a, b, t), c, a), to_seg(geo(a, b, t), b, c))
    return f(tern(lambda t: -f(t), 0.0, 1.0, 60))
tris = [[polar(6 * unif(), 2 * pi * unif()) for _ in range(3)] for _ in range(12)]
s200, s400 = (max(hslim(P, M, [0, 1, 2]) for P in tris) for M in (200, 400))
worst = max(peak(P, i) for P in tris for i in range(3))
print(f"12 random triangles, radius up to 6, largest slimness: {s200:.6f} (200 steps a side), {s400:.6f} (400 steps), "
      f"{worst:.6f} (each side's peak); half-disc area bound arccosh 2 = {acosh(2.0):.6f}")
assert worst < log(1 + sqrt(2)) and s400 <= worst + 1e-9   # the sharp bound holds; no sample beats the peak
# 4. Dehn's algorithm: genus-2 surface group <a, b, c, d | abAB cdCD> against Z^2 = <a, b | abAB>.
def table(r):
    cyc = [c[i:] + c[:i] for c in (r, inv(r)) for i in range(len(r))]
    return {c[:k]: inv(c[k:]) for c in cyc for k in range(len(r), len(r) // 2, -1)}
def dehn(w, tab, top):
    steps = 0
    while True:
        hit = next(((i, k) for i in range(len(w)) for k in range(top, top // 2, -1) if w[i:i + k] in tab and len(w[i:i + k]) == k), None)
        if hit is None: return w, steps
        i, k = hit; w = red(w[:i] + tab[w[i:i + k]] + w[i + k:]); steps += 1
R = "abABcdCD"; T2 = table(R); assert len(T2) == 64   # 16 cyclic words x 4 lengths: no long piece repeats
w0 = "a" + R + "A" + "c" + R + "C"; left, steps = dehn(w0, T2, 8)
print(f"worked word {w0}: length {len(w0)}, Dehn steps {steps}, letters left {len(left)}")
assert steps == 2 and left == ""
mx_len, mx_ratio = 0, 0.0
for _ in range(300):
    w = ""
    for _ in range(1 + rnd() % 6):
        g = randword(rnd() % 4, "aAbBcCdD"); w += g + (R if rnd() % 2 else inv(R)) + inv(g)
    w = red(w); left, steps = dehn(w, T2, 8)
    assert left == "" and 2 * steps <= len(w)
    mx_len = max(mx_len, len(w)); mx_ratio = max(mx_ratio, steps / max(1, len(w)))
print(f"300 random words equal to 1, longest {mx_len} letters: all reach the empty word; most steps per letter {mx_ratio:.4f}")
for nt in ("ab", "abAB", "abABcd"): assert dehn(nt, T2, 8)[0] != ""
z2 = "a" * 8 + "b" * 8 + "A" * 8 + "B" * 8
left, steps = dehn(z2, table("abAB"), 4)
pts = [(0, 0)]
for ch in z2: x, y = pts[-1]; pts.append((x + {"a": 1, "A": -1}.get(ch, 0), y + {"b": 1, "B": -1}.get(ch, 0)))
shoe = abs(sum(pts[i][0] * pts[i + 1][1] - pts[i + 1][0] * pts[i][1] for i in range(len(z2)))) // 2
cells = sum(1 for i in range(-1, 9) for j in range(-1, 9) if sum(1 for k in range(len(z2)) if pts[k][0] == pts[k + 1][0] > i
            and min(pts[k][1], pts[k + 1][1]) == j) % 2)
print(f"grid word a^8 b^8 A^8 B^8: Dehn stalls after {steps} steps at length {len(left)}; area {shoe} (shoelace), {cells} (cell count)")
assert steps == 0 and shoe == cells == 64
# 5. The house example: a -> [[1,2],[0,1]] and b -> [[1,0],[2,1]] in SL(2, Z) give a free group.
M = {"a": (1, 2, 0, 1), "A": (1, -2, 0, 1), "b": (1, 0, 2, 1), "B": (1, 0, -2, 1)}
mul = lambda p, q: (p[0] * q[0] + p[1] * q[2], p[0] * q[1] + p[1] * q[3], p[2] * q[0] + p[3] * q[2], p[2] * q[1] + p[3] * q[3])
level, seen = [("", (1, 0, 0, 1))], {(1, 0, 0, 1)}
for _ in range(6):
    level = [(w + ch, mul(m, M[ch])) for w, m in level for ch in "aAbB" if not (w and w[-1] == ch.swapcase())]
    seen |= {m for w, m in level}
print(f"SL(2, Z): reduced words in a, b of length <= 6: {len(seen)} different matrices (free group count 1457)")
assert len(seen) == 1457 and (-1, 0, 0, -1) not in seen
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
tree (free group on a, b): 60 random triangles, largest slimness 0
grid n =  2: slimness  1 (L1),  1 (BFS), n/2 = 1
grid n =  4: slimness  2 (L1),  2 (BFS), n/2 = 2
grid n =  8: slimness  4 (L1),  4 (BFS), n/2 = 4
grid n = 16: slimness  8 (L1),  8 (BFS), n/2 = 8
grid n = 32: slimness 16 (L1), 16 (BFS), n/2 = 16
grid bent path (0,0)->(8,8)->(16,0): length 32, every stretch <= 2 x distance, strays 8 from the geodesic
wrong: grid with every element a generator, sides one edge long, points every quarter edge: slimness 0.5
ideal triangle: arcsinh 1 = 0.881374, ln(1 + sqrt 2) = 0.881374, searched 0.881374
figure, half-plane: top point (0, 1), foot on Re z = 1 at (1, 1.414214), arc centre (1, 0); grid n = 8: far point (4, 4)
equilateral side  1: slimness 0.403191
equilateral side  2: slimness 0.669384
equilateral side  4: slimness 0.849537
equilateral side  8: slimness 0.880781
equilateral side 16: slimness 0.881373
12 random triangles, radius up to 6, largest slimness: 0.877165 (200 steps a side), 0.877671 (400 steps), 0.880661 (each side's peak); half-disc area bound arccosh 2 = 1.316958
worked word aabABcdCDAcabABcdCDC: length 20, Dehn steps 2, letters left 0
300 random words equal to 1, longest 76 letters: all reach the empty word; most steps per letter 0.1250
grid word a^8 b^8 A^8 B^8: Dehn stalls after 0 steps at length 32; area 64 (shoelace), 64 (cell count)
SL(2, Z): reduced words in a, b of length <= 6: 1457 different matrices (free group count 1457)
ALL CHECKS PASS
```

### Rust

```rust
// Hyperbolic groups and thin triangles -- the check behind the card. Rust std only.
// Slimness of a triangle = the largest distance from a point on one side to the other two sides.
use std::collections::{HashMap, HashSet};
use std::f64::consts::PI;
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 { // SplitMix64, written out so Python matches
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        let z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB); z ^ (z >> 31)
    }
    fn unif(&mut self) -> f64 { (self.next() >> 11) as f64 / 9007199254740992.0 }
    fn word(&mut self, n: usize, abc: &[u8]) -> Vec<u8> {
        let mut w: Vec<u8> = Vec::new(); while w.len() < n { let ch = abc[(self.next() % abc.len() as u64) as usize]; if w.last() != Some(&(ch ^ 32)) { w.push(ch); } } w
    }
}
fn inv(w: &[u8]) -> Vec<u8> { w.iter().rev().map(|c| c ^ 32).collect() } // capital = inverse letter
fn red(w: &[u8]) -> Vec<u8> { // free reduction: cancel x X and X x
    let mut out: Vec<u8> = Vec::new(); for &ch in w { if out.last() == Some(&(ch ^ 32)) { out.pop(); } else { out.push(ch); } } out
}
fn cat(parts: &[&[u8]]) -> Vec<u8> { parts.concat() }
fn slim<T>(sides: &[Vec<T>; 3], dist: &dyn Fn(&T, &T) -> i64) -> i64 {
    (0..3).flat_map(|i| sides[i].iter().map(move |p| (i, p)))
        .map(|(i, p)| (0..3).filter(|&j| j != i).flat_map(|j| sides[j].iter()).map(|q| dist(p, q)).min().unwrap()).max().unwrap()
}
type P = (i64, i64);
fn grid_sides(n: i64) -> [Vec<P>; 3] {
    let stair: Vec<P> = (0..n).flat_map(|j| [(n - j, j), (n - j, j + 1)]).chain([(0, n)]).collect(); [(0..=n).map(|k| (k, 0)).collect(), stair, (0..=n).map(|k| (0, k)).collect()]
}
fn l1(p: &P, q: &P) -> i64 { (p.0 - q.0).abs() + (p.1 - q.1).abs() }
fn bfs_slim(n: i64) -> i64 { // graph distance in the grid, box [-n, 2n]^2
    let (sides, mut best) = (grid_sides(n), 0);
    for i in 0..3 {
        let mut d: HashMap<P, i64> = (0..3).filter(|&j| j != i).flat_map(|j| sides[j].iter().map(|p| (*p, 0))).collect();
        let mut frontier: Vec<P> = d.keys().cloned().collect();
        while !frontier.is_empty() {
            let mut nxt = Vec::new();
            for &(x, y) in &frontier { for q in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] {
                if !d.contains_key(&q) && -n <= q.0 && q.0 <= 2 * n && -n <= q.1 && q.1 <= 2 * n { let v = d[&(x, y)] + 1; d.insert(q, v); nxt.push(q); }
            } }
            frontier = nxt;
        }
        for p in &sides[i] { best = best.max(d[p]); }
    }
    best
}
fn tern(f: &dyn Fn(f64) -> f64, mut lo: f64, mut hi: f64, n: usize) -> f64 { // ternary search: a one-dip function's minimum
    for _ in 0..n { let (m1, m2) = (lo + (hi - lo) / 3.0, hi - (hi - lo) / 3.0); if f(m1) < f(m2) { hi = m2; } else { lo = m1; } } (lo + hi) / 2.0
}
fn hp(x: f64, y: f64, a: f64, b: f64) -> f64 { (1.0 + ((x - a).powi(2) + (y - b).powi(2)) / (2.0 * y * b)).acosh() }
fn to_line(x: f64, y: f64, a: f64) -> (f64, f64) { let u = tern(&|u: f64| hp(x, y, a, u.exp()), -30.0, 30.0, 100); (hp(x, y, a, u.exp()), u.exp()) }
type H = [f64; 3]; // a point on the hyperboloid t^2 - x^2 - y^2 = 1
fn hd(p: &H, q: &H) -> f64 { (p[0] * q[0] - p[1] * q[1] - p[2] * q[2]).max(1.0).acosh() }
fn geo(p: &H, q: &H, t: f64) -> H {
    let d = hd(p, q); let (a, b) = (((1.0 - t) * d).sinh() / d.sinh(), (t * d).sinh() / d.sinh()); [a * p[0] + b * q[0], a * p[1] + b * q[1], a * p[2] + b * q[2]]
}
fn to_seg(x: &H, p: &H, q: &H) -> f64 { hd(x, &geo(p, q, tern(&|t: f64| hd(x, &geo(p, q, t)), 0.0, 1.0, 60))) }
fn hslim(p: &[H; 3], m: usize, sides: &[usize]) -> f64 {
    sides.iter().flat_map(|&i| (0..=m).map(move |k| (i, geo(&p[i], &p[(i + 1) % 3], k as f64 / m as f64))))
        .map(|(i, x)| to_seg(&x, &p[(i + 1) % 3], &p[(i + 2) % 3]).min(to_seg(&x, &p[(i + 2) % 3], &p[i]))).fold(f64::MIN, f64::max)
}
fn polar(r: f64, th: f64) -> H { [r.cosh(), r.sinh() * th.cos(), r.sinh() * th.sin()] }
fn peak(p: &[H; 3], i: usize) -> f64 { // along side i the distance to one other side rises from 0, to the other falls to 0: one peak
    let (a, b, c) = (&p[i], &p[(i + 1) % 3], &p[(i + 2) % 3]); let f = |t: f64| to_seg(&geo(a, b, t), c, a).min(to_seg(&geo(a, b, t), b, c));
    f(tern(&|t: f64| -f(t), 0.0, 1.0, 60)) }
fn table(r: &[u8]) -> HashMap<Vec<u8>, Vec<u8>> {
    let mut t = HashMap::new();
    for c0 in [r.to_vec(), inv(r)] { for i in 0..r.len() { let c = cat(&[&c0[i..], &c0[..i]]);
        for k in (r.len() / 2 + 1..=r.len()).rev() { t.insert(c[..k].to_vec(), inv(&c[k..])); } } }
    t
}
fn dehn(w0: &[u8], tab: &HashMap<Vec<u8>, Vec<u8>>, top: usize) -> (Vec<u8>, usize) {
    let (mut w, mut steps) = (w0.to_vec(), 0);
    'outer: loop {
        for i in 0..w.len() { for k in (top / 2 + 1..=top).rev() { if i + k <= w.len() { if let Some(rep) = tab.get(&w[i..i + k]) {
            w = red(&cat(&[&w[..i], rep, &w[i + k..]])); steps += 1; continue 'outer;
        } } } }
        return (w, steps);
    }
}
fn main() {
    let mut g = Rng(20261130);
    // 1. A tree: the Cayley graph of the free group on a, b.
    let tside = |u: &[u8], v: &[u8]| -> Vec<Vec<u8>> { let s = red(&cat(&[&inv(u), v])); (0..=s.len()).map(|k| red(&cat(&[u, &s[..k]]))).collect() };
    let tdist = |x: &Vec<u8>, y: &Vec<u8>| red(&cat(&[&inv(x), y])).len() as i64;
    let mut tree = 0;
    for _ in 0..60 { let ws: Vec<Vec<u8>> = (0..3).map(|_| { let n = (g.next() % 13) as usize; g.word(n, b"aAbB") }).collect();
        tree = tree.max(slim(&[tside(&ws[0], &ws[1]), tside(&ws[1], &ws[2]), tside(&ws[2], &ws[0])], &tdist)); }
    println!("tree (free group on a, b): 60 random triangles, largest slimness {}", tree);
    assert!(tree == 0);
    // 2. The grid Z^2: road 1 by L1 distance, road 2 by BFS.
    for n in [2i64, 4, 8, 16, 32] {
        let (s, b) = (slim(&grid_sides(n), &l1), bfs_slim(n));
        println!("grid n = {:2}: slimness {:2} (L1), {:2} (BFS), n/2 = {}", n, s, b, n / 2);
        assert!(s == n / 2 && n / 2 == b);
    }
    let mut qp: Vec<P> = vec![(0, 0)];
    for ch in "ur".repeat(8).chars().chain("rd".repeat(8).chars()) { let (x, y) = *qp.last().unwrap(); qp.push((x + (ch == 'r') as i64, y + (ch == 'u') as i64 - (ch == 'd') as i64)); }
    for i in 0..33 { for j in i + 1..33 { assert!(2 * l1(&qp[i], &qp[j]) >= (j - i) as i64); } }
    println!("grid bent path (0,0)->(8,8)->(16,0): length {}, every stretch <= 2 x distance, strays {} from the geodesic",
             qp.len() - 1, qp.iter().map(|p| p.1).max().unwrap());
    let kn = |x: &(P, P, i64), y: &(P, P, i64)| -> i64 { if (x.0, x.1) == (y.0, y.1) { (x.2 - y.2).abs() } else { // every element a generator: one edge joins any two
        [(x.0, x.2), (x.1, 4 - x.2)].iter().flat_map(|&(e, dx)| [(y.0, y.2), (y.1, 4 - y.2)].map(|(f, dy)| dx + 4 * (e != f) as i64 + dy)).min().unwrap() } };
    let side = |p: P, q: P| -> Vec<(P, P, i64)> { (0..5).map(|k| (p, q, k)).collect() }; let every = slim(&[side((0, 0), (8, 0)), side((8, 0), (0, 8)), side((0, 8), (0, 0))], &kn) as f64 / 4.0;
    println!("wrong: grid with every element a generator, sides one edge long, points every quarter edge: slimness {}", every);
    // 3. The hyperbolic plane: the ideal triangle by closed form and search, then finite triangles.
    let lns = (1.0 + 2f64.sqrt()).ln();
    let ideal = (1..2000).map(|k| PI * k as f64 / 2000.0)
        .map(|t| to_line(t.cos(), t.sin(), 1.0).0.min(to_line(t.cos(), t.sin(), -1.0).0)).fold(f64::MIN, f64::max);
    let foot = to_line(0.0, 1.0, 1.0).1;
    println!("ideal triangle: arcsinh 1 = {:.6}, ln(1 + sqrt 2) = {:.6}, searched {:.6}", 1f64.asinh(), lns, ideal);
    println!("figure, half-plane: top point (0, 1), foot on Re z = 1 at (1, {:.6}), arc centre (1, 0); grid n = 8: far point (4, 4)", foot);
    assert!((ideal - lns).abs() < 1e-7 && (foot - 2f64.sqrt()).abs() < 1e-6);
    let mut last = 0.0;
    for l in [1.0f64, 2.0, 4.0, 8.0, 16.0] {
        let rho = ((l.cosh() - 1.0) / 1.5).sqrt().asinh();
        let s = hslim(&[0.0, 1.0, 2.0].map(|k: f64| polar(rho, 2.0 * PI * k / 3.0)), 400, &[0]);
        println!("equilateral side {:2}: slimness {:.6}", l as i64, s);
        assert!(last < s && s < lns); last = s;
    }
    let tris: Vec<[H; 3]> = (0..12).map(|_| { let mut tri = [[0.0; 3]; 3];
        for v in tri.iter_mut() { let r = 6.0 * g.unif(); let th = 2.0 * PI * g.unif(); *v = polar(r, th); } tri }).collect();
    let samp = |m: usize| tris.iter().map(|t| hslim(t, m, &[0, 1, 2])).fold(f64::MIN, f64::max); let (s200, s400) = (samp(200), samp(400));
    let worst = tris.iter().flat_map(|t| (0..3).map(move |i| peak(t, i))).fold(f64::MIN, f64::max);
    println!("12 random triangles, radius up to 6, largest slimness: {:.6} (200 steps a side), {:.6} (400 steps), {:.6} (each side's peak); half-disc area bound arccosh 2 = {:.6}", s200, s400, worst, 2f64.acosh());
    assert!(worst < lns && s400 <= worst + 1e-9); // the sharp bound holds; no sample beats the peak
    // 4. Dehn's algorithm: genus-2 surface group <a, b, c, d | abAB cdCD> against Z^2 = <a, b | abAB>.
    let (r, t2): (&[u8], _) = (b"abABcdCD", table(b"abABcdCD"));
    assert!(t2.len() == 64); // 16 cyclic words x 4 lengths: no long piece repeats
    let w0 = cat(&[b"a", r, b"A", b"c", r, b"C"]);
    let (left, steps) = dehn(&w0, &t2, 8);
    println!("worked word {}: length {}, Dehn steps {}, letters left {}", String::from_utf8_lossy(&w0), w0.len(), steps, left.len());
    assert!(steps == 2 && left.is_empty());
    let (mut mx_len, mut mx_ratio) = (0usize, 0.0f64);
    for _ in 0..300 {
        let mut w: Vec<u8> = Vec::new();
        for _ in 0..1 + g.next() % 6 {
            let n = (g.next() % 4) as usize; let gw = g.word(n, b"aAbBcCdD");
            let rel = if g.next() % 2 == 1 { r.to_vec() } else { inv(r) }; w = cat(&[&w, &gw, &rel, &inv(&gw)]);
        }
        let w = red(&w); let (left, steps) = dehn(&w, &t2, 8);
        assert!(left.is_empty() && 2 * steps <= w.len()); mx_len = mx_len.max(w.len());
        mx_ratio = mx_ratio.max(steps as f64 / w.len().max(1) as f64);
    }
    println!("300 random words equal to 1, longest {} letters: all reach the empty word; most steps per letter {:.4}", mx_len, mx_ratio);
    for nt in [&b"ab"[..], b"abAB", b"abABcd"] { assert!(!dehn(nt, &t2, 8).0.is_empty()); }
    let z2 = cat(&[&[b'a'; 8], &[b'b'; 8], &[b'A'; 8], &[b'B'; 8]]);
    let (left, steps) = dehn(&z2, &table(b"abAB"), 4);
    let mut pts: Vec<P> = vec![(0, 0)];
    for &ch in &z2 { let (x, y) = *pts.last().unwrap(); pts.push((x + (ch == b'a') as i64 - (ch == b'A') as i64, y + (ch == b'b') as i64 - (ch == b'B') as i64)); }
    let shoe = (0..z2.len()).map(|i| pts[i].0 * pts[i + 1].1 - pts[i + 1].0 * pts[i].1).sum::<i64>().abs() / 2;
    let cells = (-1..9i64).flat_map(|i| (-1..9i64).map(move |j| (i, j))).filter(|&(i, j)| (0..z2.len())
        .filter(|&k| pts[k].0 == pts[k + 1].0 && pts[k + 1].0 > i && pts[k].1.min(pts[k + 1].1) == j).count() % 2 == 1).count();
    println!("grid word a^8 b^8 A^8 B^8: Dehn stalls after {} steps at length {}; area {} (shoelace), {} (cell count)", steps, left.len(), shoe, cells);
    assert!(steps == 0 && shoe == 64 && cells == 64);
    // 5. The house example: a -> [[1,2],[0,1]] and b -> [[1,0],[2,1]] in SL(2, Z) give a free group.
    type M = [i64; 4];
    let mat = |c: u8| -> M { match c { b'a' => [1, 2, 0, 1], b'A' => [1, -2, 0, 1], b'b' => [1, 0, 2, 1], _ => [1, 0, -2, 1] } };
    let mul = |p: M, q: M| -> M { [p[0] * q[0] + p[1] * q[2], p[0] * q[1] + p[1] * q[3], p[2] * q[0] + p[3] * q[2], p[2] * q[1] + p[3] * q[3]] };
    let mut level: Vec<(Vec<u8>, M)> = vec![(Vec::new(), [1, 0, 0, 1])];
    let mut seen: HashSet<M> = HashSet::from([[1, 0, 0, 1]]);
    for _ in 0..6 {
        level = level.iter().flat_map(|(w, m)| b"aAbB".iter().filter(move |&&ch| w.last() != Some(&(ch ^ 32)))
            .map(move |&ch| (cat(&[w, &[ch]]), mul(*m, mat(ch))))).collect();
        seen.extend(level.iter().map(|(_, m)| *m));
    }
    println!("SL(2, Z): reduced words in a, b of length <= 6: {} different matrices (free group count 1457)", seen.len());
    assert!(seen.len() == 1457 && !seen.contains(&[-1, 0, 0, -1]));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
tree (free group on a, b): 60 random triangles, largest slimness 0
grid n =  2: slimness  1 (L1),  1 (BFS), n/2 = 1
grid n =  4: slimness  2 (L1),  2 (BFS), n/2 = 2
grid n =  8: slimness  4 (L1),  4 (BFS), n/2 = 4
grid n = 16: slimness  8 (L1),  8 (BFS), n/2 = 8
grid n = 32: slimness 16 (L1), 16 (BFS), n/2 = 16
grid bent path (0,0)->(8,8)->(16,0): length 32, every stretch <= 2 x distance, strays 8 from the geodesic
wrong: grid with every element a generator, sides one edge long, points every quarter edge: slimness 0.5
ideal triangle: arcsinh 1 = 0.881374, ln(1 + sqrt 2) = 0.881374, searched 0.881374
figure, half-plane: top point (0, 1), foot on Re z = 1 at (1, 1.414214), arc centre (1, 0); grid n = 8: far point (4, 4)
equilateral side  1: slimness 0.403191
equilateral side  2: slimness 0.669384
equilateral side  4: slimness 0.849537
equilateral side  8: slimness 0.880781
equilateral side 16: slimness 0.881373
12 random triangles, radius up to 6, largest slimness: 0.877165 (200 steps a side), 0.877671 (400 steps), 0.880661 (each side's peak); half-disc area bound arccosh 2 = 1.316958
worked word aabABcdCDAcabABcdCDC: length 20, Dehn steps 2, letters left 0
300 random words equal to 1, longest 76 letters: all reach the empty word; most steps per letter 0.1250
grid word a^8 b^8 A^8 B^8: Dehn stalls after 0 steps at length 32; area 64 (shoelace), 64 (cell count)
SL(2, Z): reduced words in a, b of length <= 6: 1457 different matrices (free group count 1457)
ALL CHECKS PASS
```

### Lean

Lean proves the ideal triangle's exact slimness, the distance to a vertical line, and the grid triangle's slimness for every even n.

- Take the ideal triangle with corners −1, 1 and infinity. Then every point of each side is within $`\ln(1 + \sqrt{2})`$ of the other two sides. The top point i is exactly that far.
- Take a point z = x + iy of the upper half-plane, at distance d from the line Re z = a. Then $`\sinh d = \lvert x - a\rvert / y`$, reached at height $`\rho = \sqrt{(x-a)^2 + y^2}`$.
- Take the grid triangle with corners (0, 0), (n, 0), (0, n) and the staircase side, for even n. Then every dot on each side is within n/2 blocks of the other two sides.
- With the same triangle, some staircase dot is n/2 blocks or more from both other sides.
- Take n = 8 or n = 2. Then the staircase dots (4, 4) and (1, 1) are 4 and 1 blocks from the other two sides.

Trees, finite triangles, the bent path, Dehn's algorithm and SL(2, ℤ) are left to the Python and Rust checks.

```lean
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
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'HyperbolicGroupsAndThinTriangles.cosh_dist_coord' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.dist_le_iff_cosh' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.vline_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.sinh_infDist_vline_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.infDist_vline_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.arsinh_le_infDist_vline' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.infDist_semicircle_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.log_one_add_sqrt_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.ideal_triangle_slimness_eq_log_one_add_sqrt_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.sinh_infDist_vline' depends on axioms: [propext, Classical.choice, Quot.sound]
'HyperbolicGroupsAndThinTriangles.grid_triangle_slimness_eq_half' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how fat is the grid triangle with n = 64? In section 2, add 64 to the tuple `(2, 4, 8, 16, 32)`. Answer: slimness 32 by block distance and by breadth-first search, still n/2.
> - Guess first: can bigger random triangles beat 0.881374? In section 3, change `6 * unif()` to `12 * unif()`. Answer: no. The peak rises to 0.881370, closer but still below, while the 200-step sample drops to 0.875293, because longer sides leave wider gaps between sample points. The printed label still says 6.
> - Guess first: is the commutator abAB the identity in the genus-2 group? In section 4, set `w0 = "abAB"`. Answer: no. Dehn's algorithm finds no 5-letter piece, takes 0 steps and leaves all 4 letters, so the assert on 2 steps stops the program. In $`\mathbb{Z}^2`$ the same word is the identity.

---

## The usual mistake

> [!warning]
> **Treating δ as a number that belongs to the group.** δ depends on the generating set, just as coordinates depend on the chart. The free group on a, b has δ = 0 with generators a, b. Adding ab as a third generator puts triangles into the Cayley graph, and δ becomes positive. What belongs to the group is only that some δ exists, which quasi-isometry invariance protects.
>
> - **Testing one small triangle.** The grid triangle with n = 2 is only 1 block fat, which looks thin. At n = 32 it is 16. Hyperbolicity is about one bound for all sizes.
> - **Reading "solvable word problem" as "linear Dehn function".** $`\mathbb{Z}^2`$ has an easy word problem, yet the word $`a^8 b^8 a^{-8} b^{-8}`$ of length 32 needs area 64, and Dehn's algorithm stalls on it.
> - **Taking the half-disc bound as the answer.** The area argument proves 1.316958. The ideal triangle's 0.881374 is the sharp value.

---

## Where you meet it in real life

- **Solving the word problem fast.** Dehn's algorithm decides whether a word is the identity in a surface group, using time proportional to its length. The 300 random words here all reduce, at most one relator per 8 letters.
- **Shapes of spaces.** The fundamental group of a closed surface of genus at least 2, or of a closed 3-dimensional manifold with a hyperbolic metric, is a hyperbolic group. Its coarse geometry is that of the hyperbolic plane or space.
- **The modular group.** SL(2, ℤ) acts on the hyperbolic plane and on a tree, and is hyperbolic. This geometry underlies continued fractions and the Farey tessellation (the tiling of the half-plane by ideal triangles).
- **Most groups.** A group given by a fixed number of long random relators is hyperbolic with probability close to 1. Hyperbolic groups are the typical case, not the exception.

> **Say it back**
> A geodesic space is δ-hyperbolic when every point on any side of any triangle lies within δ of the other two sides. Trees have δ = 0, the hyperbolic plane has δ = ln(1 + √2) ≈ 0.881, and the grid has no δ because its triangle of side n has a point n/2 away. The Morse lemma keeps near-shortest paths close to shortest ones, so hyperbolicity survives quasi-isometry and is a property of a group, not of its generators. Free groups, surface groups and SL(2, ℤ) are hyperbolic. A finitely presented group is hyperbolic exactly when every word equal to 1 has area at most a constant times its length.

---

## What this builds on

- [The word problem](05-word-problem-and-dehn-functions.md): presentations, the area of a word and the Dehn function, here sorted into linear and not.
- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): the Cayley graph, quasi-isometries and the Švarc–Milnor lemma that Step 5 uses.
- [CAT(0) spaces](02-cat0-spaces-and-the-bruhat-tits-fixed-point-theorem.md): comparison triangles and nonpositive curvature; the flat plane is CAT(0) but not hyperbolic, so thin triangles ask for more.
- [Hyperbolic trigonometry](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/10-hyperbolic-trigonometry.md): sinh, cosh and the laws of hyperbolic triangles behind Step 3.
- [Three maps of one hyperbolic plane](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/09-hyperbolic-plane-models.md): the half-plane distance formula used for the ideal triangle.

## Where this goes next

- [Growth of groups](07-growth-of-groups.md): counting elements in balls; a non-elementary hyperbolic group grows exponentially, as the 1,457 words show.
- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): SL(2, ℤ) as Z/4 and Z/6 glued along {I, −I}, the house example's structure.
- [Bass-Serre theory](10-bass-serre-trees.md): groups acting on trees, the 0-hyperbolic spaces of Step 1.
- [Coxeter groups](11-coxeter-groups.md): reflection groups, which are hyperbolic exactly when they contain no copy of $`\mathbb{Z}^2`$ (Moussong's theorem).
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): discrete groups of motions of the hyperbolic plane, including the genus-2 surface group.
- [Kleinian and Schottky groups](14-kleinian-and-schottky-groups.md): discrete groups in hyperbolic 3-space, many of them hyperbolic groups.

The card leaves open what sits between: which groups have quadratic Dehn functions, and which subgroups of a hyperbolic group are themselves hyperbolic.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Gromov, M. (1987). [Hyperbolic groups](https://doi.org/10.1007/978-1-4613-9586-7_3). In Essays in Group Theory, MSRI Publications 8, Springer. The paper that defines hyperbolic groups and links them to linear isoperimetric inequalities.
- Bridson, M. R. and Haefliger, A. (1999). [Metric Spaces of Non-Positive Curvature](https://doi.org/10.1007/978-3-662-12494-9). Grundlehren 319, Springer. Part III.H, chapters 1 and 2: slim triangles, the Morse lemma, quasi-isometry invariance and the Dehn function theorem in both directions.
- Löh, C. (2017). [Geometric Group Theory: An Introduction](https://doi.org/10.1007/978-3-319-72254-2). Universitext, Springer. A textbook account of hyperbolic groups with trees, the grid and the hyperbolic plane as examples.
- Dehn, M. (1911). [Über unendliche diskontinuierliche Gruppen](https://doi.org/10.1007/BF01456932). Mathematische Annalen 71. The word problem and the greedy algorithm for surface groups that Step 6 runs.
