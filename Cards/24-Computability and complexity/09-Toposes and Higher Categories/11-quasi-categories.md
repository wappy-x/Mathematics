# Quasi-categories: composition defined only up to a contractible choice, the working model of an infinity-category

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Quasi-categories

---

## General Overview

Take the order 0 < 1 < 2 as a tiny category: three objects, and one arrow a → b whenever a ≤ b. Its nerve, the simplicial set (points, edges, triangles and higher simplices, glued along shared faces) that records every chain a ≤ b ≤ c ≤ …, has 3 points, 6 edges and 10 triangles ([Simplicial sets](07-simplicial-sets-and-nerves.md)). Each triangle is a composable pair together with its composite.

Two edges a → b and b → c, meeting at the middle vertex, form an **inner horn**: a triangle with its third side and inside missing. There are 10, and each is filled by exactly one triangle. Filling an inner horn is composing.

Two edges a → b and a → c sharing their first vertex form an **outer horn**. Of the 14, only 10 can be filled. The edges 0 → 2 and 0 → 1 ask for an edge 2 → 1, and none exists. Filling outer horns is dividing, which an order cannot do.

The circle behaves differently. A loop once round, followed by another, has many composites: a steady double loop, the two loops at double speed, a slow start, a route that backs up first. None is "the" composite. Yet any two are joined by a triangle, so the choice is harmless.

A **quasi-category** is a simplicial set in which every inner horn can be filled. Nerves qualify, with one filler each; singular sets of spaces (every map from a solid simplex into the space) qualify, with many. Both model an **infinity-category**: a category whose composites are defined only up to higher arrows, at every level.

**A quasi-category is a simplicial set in which every inner horn has a filler: composition exists but is chosen, any two choices are joined by higher simplices, and sorting arrows into classes recovers an ordinary category, the category itself from a nerve and the fundamental groupoid from a space.**

**What kind of fact this is:** quasi-category, inner horn and homotopy category are definitions. That a nerve fills inner horns uniquely, that two composites are homotopic, and that the homotopy category of a nerve is the category, are theorems proved on this card in Why it works. Contractibility of the choice in general, and the comparison of models, are theorems stated with named sources (Lurie, *Higher Topos Theory*: Corollary 2.3.2.2, credited to Joyal, for the choice; Chapter 1 for the comparison).

### The picture: an inner horn fills, an outer horn may not

<p align="center"><img src="../figures/quasi-categories.svg" alt="Two triangles from the nerve of 0 &lt; 1 &lt; 2. Left: given edges 0 ≤ 1 and 1 ≤ 2, the shaded triangle 0 ≤ 1 ≤ 2 fills the horn and supplies the dashed edge 0 ≤ 2. Right: given edges 0 ≤ 2 and 0 ≤ 1, a filler would need the dashed edge 2 ≤ 1, which does not exist." width="420"></p>

Schematic. Left, the inner horn at the middle vertex 1 has one filler. Right, the outer horn at vertex 0 has none. Vertices sit at (60, 240), (150, 80), (240, 240) and (300, 240), (390, 80), (480, 240) in drawing units.

---

## The formula

Notation first, in words, as a reminder ([Simplicial sets](07-simplicial-sets-and-nerves.md), [Kan complexes](08-kan-complexes-and-geometric-realisation.md)). A simplicial set $`X`$ has a set $`X_n`$ of $`n`$-simplices for each $`n`$. Face maps $`d_i`$ delete vertex $`i`$. $`\Delta^n`$ is one solid $`n`$-simplex.

The horn $`\Lambda^n_k`$ is $`\Delta^n`$ without its inside and its face opposite vertex $`k`$. A map from it into $`X`$ is a list of simplices $`x_i`$ in $`X_{n-1}`$, one for each $`i \ne k`$, agreeing where they meet: $`d_i x_j = d_{j-1} x_i`$ for $`i < j`$. A **filler** is an $`n`$-simplex $`\sigma`$ with $`d_i \sigma = x_i`$ for every $`i \ne k`$. The horn is **inner** when $`0 < k < n`$.

A Kan complex fills every horn. A quasi-category asks for less:

```math
X \text{ is a quasi-category} \iff \text{every map } \Lambda^n_k \to X \text{ with } 0 < k < n \text{ extends to a map } \Delta^n \to X
```

**Read it aloud:** whenever the edges and faces of a simplex are all there except the inside and one face opposite a middle vertex, some simplex fills the gap.

In dimension 2 the only inner horn is $`\Lambda^2_1`$: an edge $`f`$ from 0 to 1 and an edge $`g`$ from 1 to 2. A filler $`\sigma`$ supplies a third edge $`h = d_1 \sigma`$ from 0 to 2, called a composite of $`f`$ and $`g`$, together with the triangle that witnesses it.

The **homotopy category** $`\mathrm{ho}(X)`$ turns this back into an ordinary category. Its objects are the points of $`X`$. Two edges $`f, f'`$ from $`x`$ to $`y`$ are **homotopic**, $`f \sim f'`$, when some triangle has edges $`f`$, then the identity edge $`\mathrm{id}_y`$ at $`y`$, and $`f'`$ as its long side:

```math
f \sim f' \iff \exists\, \sigma \in X_2 : \; d_2 \sigma = f,\; d_0 \sigma = \mathrm{id}_y,\; d_1 \sigma = f', \qquad [g] \circ [f] = [\, d_1 \sigma \,] \text{ for any filler } \sigma \text{ of the horn } (f, g)
```

**Read it aloud:** two edges count as the same arrow when a triangle joins them with a do-nothing third side, and the composite of two classes is the class of the long side of any triangle filling their horn.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$; $`X_n`$ | a simplicial set; its $`n`$-simplices | the nerve of 0 < 1 < 2: 3, 6, 10, 15 in dimensions 0 to 3 | more objects: more simplices in every dimension |
| $`d_i`$; $`i`$, $`j`$ | face map: delete vertex $`i`$ (vertices numbered from 0); inside a chain, compose the two arrows that meet there | $`d_1`$ of the chain 0 ≤ 1 ≤ 2 is the edge 0 ≤ 2 | — |
| $`\Delta^n`$; $`\Lambda^n_k`$ | the solid $`n`$-simplex; the horn missing the face opposite vertex $`k`$ | $`\Lambda^2_1`$: two edges meeting in the middle | — |
| $`n`$; $`k`$ | dimension; the missing vertex's face, inner when $`0 < k < n`$ | 10 inner 2-horns, 14 outer at $`k = 0`$ | more horns, more conditions |
| $`f`$, $`g`$; $`h`$; $`t`$; $`p(t)`$ | the horn's edges 0 → 1 and 1 → 2; a composite, the edge 0 → 2; time along a path, 0 to 1; a circle path's position, in turns, unrolled onto the line | two loops, each 1 turn; composites of 2 turns | — |
| $`\sigma`$; $`\tau`$ | a filler: a simplex whose faces are the given ones; one in dimension 3 | the triangle 0 ≤ 1 ≤ 2 | — |
| $`N(C)`$; $`m`$; $`e`$ | nerve of a category $`C`$: chains of composable arrows; the top of the order 0 < … < m; an element with $`e \cdot e = 0`$ | $`N(0<1<2)`$; $`N(\mathbb{Z}/3)`$, the group of rotations of a triangle by 0, 1 or 2 thirds of a turn; the monoid $`\{1, e, 0\}`$ of the fold | — |
| $`\mathrm{Sing}(Y)`$; $`S^1`$ | singular set of a space $`Y`$: every continuous map from a solid simplex into it; the circle | $`\mathrm{Sing}(S^1)`$ | — |
| $`x`$, $`y`$; $`\mathrm{id}_y`$ | points of $`X`$; identity edge at $`y`$: the degenerate edge that stays put | the arrow $`y \le y`$; the constant path | — |
| $`f \sim f'`$; $`[f]`$ | homotopic edges; the class of $`f`$ | in a nerve, $`f \sim f'`$ only when $`f = f'`$ | — |
| $`\mathrm{ho}(X)`$; $`\mathrm{Map}_X(x, y)`$ | homotopy category: points, and edges up to $`\sim`$; the space of all arrows from $`x`$ to $`y`$ | 3 objects and 6 arrows, the order back | — |
| $`w`$; $`\mathbb{Z}`$ | winding number of a loop, in turns; the integers | $`f`$ and $`g`$ wind 1; composites wind 2 | loops at a point form $`\mathbb{Z}`$ |

### When it holds

- **Inner horns only.** Ask outer horns to fill as well and the nerve of 0 < 1 < 2 fails: 4 of the 14 horns at vertex 0 have no filler. That stronger condition defines a Kan complex, and among nerves it picks out the groupoids, such as $`\mathbb{Z}/3`$.
- **Fillers exist, but need not be unique.** Uniqueness in every dimension holds exactly for nerves of categories. Demand it and $`\mathrm{Sing}(S^1)`$ is excluded, though it has the right shape.
- **The identity edge in the homotopy relation.** Without the condition $`d_0 \sigma = \mathrm{id}_y`$, edges with a common start get merged in these examples: the order 0 < 1 < 2 collapses from 6 classes to 3, and $`\mathbb{Z}/3`$ from 3 to 1.
- **Higher inner horns, not just triangles.** Showing that composition of classes is well defined uses 3-dimensional inner horns. Filling 2-dimensional ones alone gives composites that need not agree up to homotopy.

---

## Why it works

### Step 0: composites as triangles

In a category, composing is a function: a composable pair goes in, one arrow comes out. In a quasi-category, a composable pair is an inner horn, and a composite is any triangle that fills it. The triangle is part of the data: it says *why* $`h`$ counts as $`g`$ after $`f`$.

Higher inner horns do the bookkeeping. A 3-dimensional inner horn gives three faces and asks for the fourth, which says that two composites agree, or that composing is associative, up to a triangle.

### Step 1: a nerve fills each inner horn exactly once

An $`n`$-simplex of $`N(C)`$ is a chain of $`n`$ composable arrows. Take an inner horn, $`0 < k < n`$. In dimension 2 it is a composable pair $`(f, g)`$, and the only filler is the chain $`(f, g)`$ itself, with long side $`g \circ f`$.

From dimension 3 on, the horn already contains every edge, so at most one chain can fill it. That chain does fill it when the horn also contains the triangles that make each long edge a composite. An inner 3-horn contains the ones it needs, and associativity does the rest; from dimension 4 every horn contains every triangle. An outer 3-horn misses one and can fail, as the fold shows.

<details>
<summary>Detailed proof: the nerve fills inner horns uniquely, and outer horns ask for division</summary>

**Every edge is in the horn when $`n \ge 3`$.** The edge between vertices $`i`$ and $`j`$ lies in each face $`d_m`$ with $`m \ne i, j`$. There are $`n - 1 \ge 2`$ such $`m`$, so at least one differs from $`k`$.

**Uniqueness.** Let $`f_i`$ be the given arrow from vertex $`i`$ to vertex $`i + 1`$. Any filler is a chain, and its arrows must be the $`f_i`$, so there is at most one: the chain $`(f_0, \dots, f_{n-1})`$. For $`n = 2`$ and $`k = 1`$ it is $`(f, g)`$, which fills the horn, and $`d_1 (f, g) = g \circ f`$.

**Existence needs triangles, not just edges.** For each $`m \ne k`$, the face $`d_m`$ of the chain must equal the given face $`x_m`$. Both are chains, fixed by their consecutive edges, and these agree except, when $`0 < m < n`$, across the gap at $`m`$. There the chain gives the composite $`f_m \circ f_{m-1}`$, while $`x_m`$ gives the horn's edge from $`m - 1`$ to $`m + 1`$. The two agree when the triangle on $`m - 1, m, m + 1`$ lies in the horn, because a triangle of a nerve has the composite as its long edge. A triangle lies in face $`d_j`$ for each $`j`$ outside its three vertices. For $`n \ge 4`$ there are at least two such $`j`$, one of them not $`k`$, so every horn contains every triangle and fills. For $`n = 3`$ and $`k = 1`$ the one triangle needed, on 1, 2, 3, is the given face $`d_0`$; for $`k = 2`$ it is $`d_3`$, on 0, 1, 2. Associativity then makes the new face fit: for $`k = 1`$ its long edge is $`f_2 \circ (f_1 \circ f_0)`$, and the horn's edge from 0 to 3 is $`(f_2 \circ f_1) \circ f_0`$.

**Where the inner condition is used.** For $`n = 2`$ and $`k = 0`$ the horn gives $`f : a \to b`$ and $`h : a \to c`$, and a filler needs $`g`$ with $`g \circ f = h`$. In an order that exists only when $`b \le c`$. The Kan complexes card shows it always exists exactly for groupoids.

For $`n = 3`$ and $`k = 0`$ the triangle on 1, 2, 3 is the missing face itself, so nothing forces the edge from 1 to 3 to be $`f_2 \circ f_1`$. Take the monoid $`\{1, e, 0\}`$ with $`e \cdot e = 0`$: a one-object category with one arrow per element, composed by multiplying. Set $`f_0 = 0`$, $`f_1 = f_2 = 1`$ and the edge from 1 to 3 equal to $`e`$. The three faces agree where they meet, since both routes from 0 to 3 give $`e \cdot 0 = 0 = 1 \cdot 1 \cdot 0`$. Yet the only candidate chain $`(0, 1, 1)`$ has $`1 \cdot 1 = 1`$, not $`e`$, from 1 to 3: no filler. In $`N(0<1<2)`$ and $`N(\mathbb{Z}/3)`$ every outer 3-horn fills only because an order has at most one arrow between two objects and a group can cancel.

**The converse.** A simplicial set in which every inner horn of every dimension has exactly one filler is isomorphic to the nerve of a category, namely its own homotopy category. Lurie states and proves this in Chapter 1 of *Higher Topos Theory*.

</details>

The check builds the nerves from composition tables and searches every family of faces. For $`N(0<1<2)`$: 10 inner 2-horns, each with one filler; 15 horns of each kind in dimension 3, each with one filler; and 4 of 14 outer 2-horns with none. For $`N(\mathbb{Z}/3)`$, every horn in dimensions 2 and 3 has exactly one filler: 9 per kind and 27 per kind. The outer 3-horns fill here only because these two examples are special: an order has at most one arrow between two objects, and a group can cancel.

A second road counts with binomials. Chains in 0 < … < m are non-decreasing lists, so there are $`\binom{m+3}{3}`$ inner 2-horns and $`\tfrac{(m+1)(m+2)(2m+3)}{6}`$ outer ones at vertex 0. For m = 2 that is 10 and 14; for m = 3, 20 and 30, with 10 unfillable. Both roads agree.

### Step 2: a space fills every horn, many times

$`\mathrm{Sing}(Y)`$ is a Kan complex for every space $`Y`$, so it fills inner horns in particular ([Kan complexes](08-kan-complexes-and-geometric-realisation.md)). The interest is in how many fillers there are, and how they relate.

Unroll the circle onto the real line, measuring position in turns ([Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md)). A path becomes a real function $`p(t)`$, $`t`$ from 0 to 1, and a loop's winding number $`w`$ is $`p(1) - p(0)`$. Take loops $`f(t) = t`$ and $`g(t) = t^2`$, each winding 1.

A filler of the horn $`(f, g)`$ is a map from a solid triangle to the circle with $`f`$ and $`g`$ on two sides. Its third side $`h`$ is a composite. Such a map exists exactly when the loop round the triangle's edge, $`f`$ then $`g`$ then $`h`$ backwards, winds 0 times. That loop then lifts to a closed loop on the line, and a cone from the centre fills it.

So every path from the base point winding 2 times is a composite. The check builds the cone filler on a grid for four of them. Its largest step between neighbouring grid points is about 0.06 turns and halves when the grid doubles: evidence of a continuous map, which the cone construction guarantees. For a third side winding 1 or 3, the lifted loop does not close, and the cone tears by about half a turn at the seam however fine the grid.

### Step 3: the choice is contractible

The composites are different maps. At $`t = 0.75`$ the four sit at 1.500, 1.250, 0.844 and 2.100 turns. But their lifts all run from 0 to 2, and that set of functions is convex: a straight-line mix of two of them, part one and part the other at every time, runs from 0 to 2 as well.

A convex set can be shrunk to any one of its points, so it is **contractible** ([Contractible and simply connected](../../17-Topology/04-Homotopy/02-contractible-and-simply-connected.md)). Each straight-line mix is a triangle joining two composites, with the constant path as its third side. The check runs all 6 pairs through 11 stages each: all 66 stages wind exactly 2.

In general, stated with its source: in any quasi-category the fillers of an inner 2-horn, the composites with their triangles, form a contractible space (Lurie, *Higher Topos Theory*, Corollary 2.3.2.2, which credits Joyal). A nerve is the case where that space is one point.

### Step 4: the homotopy category

The key fact behind $`\mathrm{ho}(X)`$: the class $`[d_1 \sigma]`$ does not depend on the filler $`\sigma`$ or on the representatives chosen. A 3-dimensional inner horn proves it.

<details>
<summary>Detailed proof: two composites of the same pair are homotopic</summary>

Let $`\sigma`$ and $`\sigma'`$ both fill the horn $`(f, g)`$, with long sides $`h`$ and $`h'`$. Build a horn $`\Lambda^3_1`$ on vertices 0, 1, 2, 3 from three faces:

- $`d_3 = \sigma`$, on vertices 0, 1, 2: edges $`f`$, $`g`$ and long side $`h`$;
- $`d_2 = \sigma'`$, on vertices 0, 1, 3: edges $`f`$, $`g`$ and long side $`h'`$;
- $`d_0`$ = the degenerate triangle on vertices 1, 2, 3: edges $`g`$, then $`\mathrm{id}`$, and long side $`g`$.

These agree on shared edges, and the missing face $`d_1`$ is opposite vertex 1, an inner vertex. A filler $`\tau`$ exists because $`X`$ is a quasi-category. Its face $`d_1 \tau`$, on vertices 0, 2, 3, has edges $`h`$, then $`\mathrm{id}`$, and long side $`h'`$:

$`\displaystyle d_2(d_1 \tau) = h, \qquad d_0(d_1 \tau) = \mathrm{id}, \qquad d_1(d_1 \tau) = h'.`$

That is exactly $`h \sim h'`$. The same move, with the degenerate face placed elsewhere, shows that $`\sim`$ is symmetric and transitive, that composition respects $`\sim`$ in each slot, and that composition of classes is associative. Boardman and Vogt (1973) and Joyal (2002) give the full argument.

</details>

Two cases recover familiar categories.

- **A nerve.** A triangle $`(f, \mathrm{id}_y)`$ has long side $`\mathrm{id}_y \circ f = f`$, so $`f \sim f'`$ only when $`f = f'`$. The homotopy category of $`N(C)`$ is $`C`$ itself. The check finds 6 classes for 0 < 1 < 2 and 3 for $`\mathbb{Z}/3`$, with the composite class well defined in 10 of 10 and 9 of 9 composable pairs. That it equals the category's composite holds by construction, since the nerve's long edges are computed with the category's own composition.
- **A space.** A triangle with edges $`p`$, a constant path and $`p'`$ is a homotopy from $`p`$ to $`p'`$ with both ends held still. So $`\mathrm{ho}(\mathrm{Sing}\,Y)`$ is the fundamental groupoid of $`Y`$ ([Groupoids](../08-Categories%20in%20Depth/01-groupoids-and-the-fundamental-groupoid.md)). For the circle, classes of loops at a point are winding numbers, and composing adds them: 25 of 25 pairs from $`-2`$ to 2. A loop followed by its reverse winds 0 in 5 of 5. That is $`\mathbb{Z}`$ under addition ([The circle's fundamental group is the integers](../../17-Topology/04-Homotopy/04-fundamental-group-of-the-circle.md)).

### Step 5: what is built on top, in outline

- **Mapping spaces.** The edges from $`x`$ to $`y`$, with the simplices between them, form a Kan complex $`\mathrm{Map}_X(x, y)`$. In $`N(C)`$ it is the set of arrows. In $`\mathrm{Sing}(S^1)`$ at the base point it has one contractible piece per integer.
- **Equivalences.** A map of quasi-categories is an equivalence when it is essentially surjective on $`\mathrm{ho}`$ and an equivalence on every mapping space: the test of [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md), with spaces for sets.
- **Limits and colimits.** A limit is a cone through which every cone factors, with a contractible space of factorisations. [Homotopy pushouts](10-homotopy-colimits-and-quillen-adjunctions.md) are colimits of this kind.
- **Other models.** Simplicial categories (arrows form simplicial sets) and complete Segal spaces (Rezk 2001) give the same theory, linked by Quillen equivalences of [Model categories](09-model-categories.md).
- **2-categories as a first step.** A 2-category keeps composites up to a chosen 2-cell and stops there ([2-categories](../08-Categories%20in%20Depth/09-two-categories-and-bicategories.md)). A quasi-category keeps every level.

---

## Worked numbers, by hand

The example: the nerve of 0 < 1 < 2, the group $`\mathbb{Z}/3`$, and two loops on the circle.

| Step | Arithmetic | Value |
| --- | --- | --- |
| simplices of $`N(0<1<2)`$ | non-decreasing lists of length 1 to 4 from {0, 1, 2}: $`\binom{3}{2}`$, $`\binom{4}{2}`$, $`\binom{5}{2}`$, $`\binom{6}{2}`$ | 3, 6, 10, 15 |
| inner 2-horns | pairs a ≤ b ≤ c: one per triangle | 10, each with 1 filler |
| outer 2-horns at vertex 0 | pairs a ≤ b, a ≤ c: $`3^2 + 2^2 + 1^2`$ | 14 |
| fillable outer horns | need b ≤ c: same count as triangles | 10, so 4 have none |
| 3-horns of $`N(0<1<2)`$ | every edge given, so the chain is fixed | 15 of each kind, 1 filler each |
| $`\mathrm{ho}(N(0<1<2))`$ | triangles $`(f, \mathrm{id})`$ force $`f' = f`$ | 6 classes, the 6 arrows |
| composite "steady" $`h(t) = 2t`$ | edge loop: $`1 + 1 - 2`$ | winds 0: **a filler** |
| third side "only 1 turn" | edge loop: $`1 + 1 - 1`$ | winds 1: no filler |
| four composites at $`t = 0.75`$ | $`2(0.75)`$; $`1 + 0.5^2`$; $`2(0.75)^3`$; $`1.5 - 0.6 \sin(1.5\pi)`$ | 1.500, 1.250, 0.844, 2.100 |
| loops at the base point of $`\mathrm{ho}(\mathrm{Sing}\, S^1)`$ | winding numbers add | **$`\mathbb{Z}`$** |

The nerve has one composite for each pair and recovers the order exactly; the circle has many composites, all equivalent, and its loop classes form the integers.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Demand outer fillers too | 4 of 14 horns at vertex 0 unfilled in $`N(0<1<2)`$ | That is the Kan condition; an order cannot divide |
| Take a third side winding 1 as a composite | edge loop winds 1; cone tears by 0.4975 turns | Only paths winding 2 close up the triangle's edge |
| Insist on one composite | 4 different maps: 1.500, 1.250, 0.844, 2.100 at $`t = 0.75`$ | Composites are equal only up to triangles |
| Drop the identity edge from $`\sim`$ | 3 classes instead of 6; 1 instead of 3 for $`\mathbb{Z}/3`$ | Edges with a common start get merged |

---

## Code, from first principles, and it actually runs

Python imports only sin, cos, atan2 and pi; Rust uses std only. Part one builds the nerve of a finite category from its composition table. It finds every horn by brute force over families of faces, counts fillers by searching all simplices, and checks the counts against binomial formulas as a second road. It then builds the homotopy category from triangles and compares it with the category. Part two stores circle paths by their lifts. It reads each winding number back from the circle points alone, by adding small angle steps, and compares that with an explicit cone filler built on a grid: two independent roads to "filler or not". It then joins composites by straight-line homotopies and checks that loop classes add.

### Python

```python
# Quasi-categories -- the check behind the card.  Only sin, cos, atan2 and pi are imported.
# Part 1, nerves.  The nerve of a finite category is built from its composition table:
# an n-simplex (n >= 1) is a chain of n composable arrows, a 0-simplex is (object,).
# Horns are found by brute force over every family of faces that agree where they meet;
# fillers by searching every n-simplex.  A binomial count is the second road.
# Part 2, the singular set of the circle.  A path is stored by its lift to the real line,
# in turns; the circle point at time t is (cos 2 pi p(t), sin 2 pi p(t)).
from math import sin, cos, atan2, pi

def poset(m):                        # 0 < 1 < ... < m: one arrow a -> b whenever a <= b
    arr = [(a, b) for a in range(m + 1) for b in range(a, m + 1)]
    return dict(obj=m + 1, arr=arr, idn=[arr.index((x, x)) for x in range(m + 1)],
                comp=lambda g, f: arr.index((arr[f][0], arr[g][1])))
def cyclic(q):                       # the group Z/q, adding mod q, as a one-object category
    return dict(obj=1, arr=[(0, 0)] * q, idn=[0], comp=lambda g, f: (g + f) % q)

def simplices(C, n):
    if n == 0: return [(x,) for x in range(C['obj'])]
    out = [(f,) for f in range(len(C['arr']))]
    for _ in range(n - 1):
        out = [s + (f,) for s in out for f in range(len(C['arr'])) if C['arr'][s[-1]][1] == C['arr'][f][0]]
    return out
def face(C, i, x, n):                # d_i: delete vertex i; inside, compose the two arrows that meet there
    if n == 1: return (C['arr'][x[0]][1 - i],)
    if i == 0: return x[1:]
    if i == n: return x[:-1]
    return x[:i - 1] + (C['comp'](x[i], x[i - 1]),) + x[i + 1:]
def odometer(S, r):                  # every r-tuple from S, last place fastest
    out = [()]
    for _ in range(r): out = [t + (s,) for t in out for s in S]
    return out
def horns(C, n, k):                  # every map from the horn: faces i != k agreeing on shared faces
    S, Z, idx = simplices(C, n - 1), simplices(C, n), [i for i in range(n + 1) if i != k]
    found = []
    for fam in odometer(S, n):
        x = dict(zip(idx, fam))
        if all(face(C, i, x[j], n - 1) == face(C, j - 1, x[i], n - 1) for i in idx for j in idx if i < j):
            found.append((x, sum(all(face(C, i, z, n) == x[i] for i in idx) for z in Z)))
    return found
def classes(E, rel):                 # connected pieces of a relation, by spreading the smallest label
    lab, moved = {e: e for e in E}, True
    while moved:
        moved = False
        for a, b in rel:
            m = min(lab[a], lab[b])
            if (lab[a], lab[b]) != (m, m): lab[a] = lab[b] = m; moved = True
    return lab

P2, Z3, verdict, inner = poset(2), cyclic(3), {}, {}
print(f"simplices of N(0<1<2) in dims 0-3: {[len(simplices(P2, n)) for n in range(4)]}; "
      f"binomial C(n+3, 2): {[(n + 3) * (n + 2) // 2 for n in range(4)]}")
for C, nm in ((P2, "N(0<1<2)"), (Z3, "N(Z/3)")):
    allk = []
    for n in (2, 3):
        row = []
        for k in range(n + 1):
            H = horns(C, n, k); allk.append((n, k, H))
            row.append(f"k={k}: {len(H)} horns, {sum(c == 1 for _, c in H)} one filler, {sum(c == 0 for _, c in H)} none")
        print(f"{nm} dim {n}: " + "; ".join(row))
    verdict[nm] = (all(c >= 1 for n, k, H in allk if 0 < k < n for _, c in H), all(c >= 1 for _, _, H in allk for _, c in H))
    inner[nm] = all(c == 1 for n, k, H in allk if 0 < k < n for _, c in H)
    print(f"{nm}: every inner horn has exactly one filler: {'yes' if inner[nm] else 'no'}; quasi-category: "
          f"{'yes' if verdict[nm][0] else 'no'}; Kan complex: {'yes' if verdict[nm][1] else 'no'}")
bad = [x for x, c in horns(P2, 2, 0) if c == 0]
A = P2['arr']
print("outer horns at vertex 0 with no filler (a->b, a->c; missing b->c):",
      ", ".join(f"{A[x[2][0]][0]}->{A[x[2][0]][1]} & {A[x[1][0]][0]}->{A[x[1][0]][1]}" for x in bad))
for m in (2, 3):                     # second road: closed forms against brute force
    Cm = poset(m); i2, o2 = horns(Cm, 2, 1), horns(Cm, 2, 0)
    f_in, f_out = (m + 3) * (m + 2) * (m + 1) // 6, (m + 1) * (m + 2) * (2 * m + 3) // 6
    print(f"N(0<..<{m}): inner 2-horns {len(i2)} (formula {f_in}); outer at 0: {len(o2)} (formula {f_out}); "
          f"unfillable {sum(c == 0 for _, c in o2)} (formula {f_out - f_in})")
    assert len(i2) == f_in and len(o2) == f_out and sum(c == 0 for _, c in o2) == f_out - f_in

def ho(C, strict=True):              # homotopy category: f ~ g when a 2-simplex has faces (identity, g, f)
    E, T = simplices(C, 1), simplices(C, 2)
    rel = [(face(C, 2, s, 2), face(C, 1, s, 2)) for s in T if not strict or s[1] in C['idn']]
    lab = classes(E, rel); good = pairs = 0
    for f in E:
        for g in E:
            if C['arr'][f[0]][1] != C['arr'][g[0]][0]: continue
            fills = {lab[face(C, 1, z, 2)] for z in T if face(C, 0, z, 2) == g and face(C, 2, z, 2) == f}
            pairs += 1; good += len(fills) == 1 and fills == {lab[(C['comp'](g[0], f[0]),)]}
    return len(set(lab.values())), pairs, good
hP, hZ = ho(P2), ho(Z3)
for nm, C, h in (("N(0<1<2)", P2, hP), ("N(Z/3)", Z3, hZ)):
    print(f"homotopy category of {nm}: objects {C['obj']}, arrow classes {h[0]} (category has {len(C['arr'])}); "
          f"composite class well defined and equal to the category's in {h[2]} of {h[1]} composable pairs")
print(f"drop the identity edge from the relation: N(0<1<2) gets {ho(P2, False)[0]} classes, N(Z/3) gets {ho(Z3, False)[0]}")

def turns(p, N=2000):                # winding read from circle points alone: add up the small angle steps
    tot, prev = 0.0, (1.0, 0.0)
    for j in range(N + 1):
        a = 2 * pi * p(j / N); pt = (cos(a), sin(a))
        if j: tot += atan2(prev[0] * pt[1] - prev[1] * pt[0], prev[0] * pt[0] + prev[1] * pt[1])
        prev = pt
    return tot / (2 * pi)
def concat(p, q): return lambda t: p(2 * t) if t < 0.5 else p(1) + q(2 * t - 1)
def reverse(p): return lambda t: p(1 - t) - p(1)
f, g = (lambda t: t), (lambda t: t * t)
H = [("steady, 2 turns", lambda t: 2 * t), ("f then g, double speed", concat(f, g)),
     ("slow start", lambda t: 2 * t ** 3), ("backs up first", lambda t: 2 * t - 0.6 * sin(2 * pi * t)),
     ("only 1 turn", lambda t: t), ("3 turns", lambda t: 3 * t)]
def cone_gap(h, NS, NU):             # cone filler on a grid; largest step between neighbours, in turns
    def beta(u):                     # lift of the triangle's edge: f, then g, then h backwards
        return f(u) if u <= 1 else 1 + g(u - 1) if u <= 2 else 2 + h(3 - u) - h(1)
    row = [beta(3 * j / NU) for j in range(NU)]
    pts = [[1 + s / NS * (b - 1) for b in row] for s in range(NS + 1)]
    gap = lambda a, b: min((a - b) % 1, (b - a) % 1)
    return max(max(gap(r[j], r[(j + 1) % NU]) for r in pts for j in range(NU)),
               max(gap(pts[s][j], pts[s + 1][j]) for s in range(NS) for j in range(NU)))
wf, wg = turns(f), turns(g)
print(f"loops at the base point: f(t) = t winds {round(wf)}, g(t) = t^2 winds {round(wg)}")
res = []
for nm, h in H:
    b = turns(lambda t: (f(3 * t) if t <= 1 / 3 else 1 + g(3 * t - 1) if t <= 2 / 3 else 2 + h(3 - 3 * t) - h(1)))
    c1, c2 = cone_gap(h, 20, 300), cone_gap(h, 40, 600); res.append((round(b), c1, c2))
    print(f"edge 02 = {nm}: end point {h(1):.0f}; boundary loop winds {round(b)}; cone filler largest step "
          f"{c1:.4f} then {c2:.4f}: {'a filler' if c2 < 0.1 else 'no filler'}")
print("the four composites at t = 0.75:", ", ".join(f"{h(0.75):.3f}" for _, h in H[:4]))
stages = [turns(lambda t, a=a, b=b, s=s: (1 - s / 10) * a(t) + s / 10 * b(t)) for i, (_, a) in enumerate(H[:4])
          for _, b in H[i + 1:4] for s in range(11)]
print(f"composites joined by straight-line homotopies: 6 pairs, 66 stages, windings from {min(stages):.4f} to {max(stages):.4f}")
loops = [(w, lambda t, w=w: w * t) for w in range(-2, 3)]
adds = sum(round(turns(concat(p, q))) == v + w for v, p in loops for w, q in loops)
inv = sum(round(turns(concat(p, reverse(p)))) == 0 for _, p in loops)
print(f"homotopy category at the base point: composite of loops winding v and w winds v + w in {adds} of 25; "
      f"loop then its reverse winds 0 in {inv} of 5")
print("figure, inner 0(60,240) 1(150,80) 2(240,240); outer 0(300,240) 2(390,80) 1(480,240)")

assert [len(simplices(P2, n)) for n in range(4)] == [3, 6, 10, 15] and len(bad) == 4
assert inner["N(0<1<2)"] and inner["N(Z/3)"] and verdict["N(0<1<2)"] == (True, False) and verdict["N(Z/3)"] == (True, True)
assert hP == (6, 10, 10) and hZ == (3, 9, 9) and ho(P2, False)[0] == 3 and ho(Z3, False)[0] == 1
assert abs(wf - 1) < 1e-9 and abs(wg - 1) < 1e-9 and [r[0] for r in res] == [0, 0, 0, 0, 1, -1]
assert all(r[2] < r[1] < 0.1 for r in res[:4]) and all(r[2] > 0.45 for r in res[4:])
assert all(abs(s - 2) < 1e-9 for s in stages) and adds == 25 and inv == 5
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
simplices of N(0<1<2) in dims 0-3: [3, 6, 10, 15]; binomial C(n+3, 2): [3, 6, 10, 15]
N(0<1<2) dim 2: k=0: 14 horns, 10 one filler, 4 none; k=1: 10 horns, 10 one filler, 0 none; k=2: 14 horns, 10 one filler, 4 none
N(0<1<2) dim 3: k=0: 15 horns, 15 one filler, 0 none; k=1: 15 horns, 15 one filler, 0 none; k=2: 15 horns, 15 one filler, 0 none; k=3: 15 horns, 15 one filler, 0 none
N(0<1<2): every inner horn has exactly one filler: yes; quasi-category: yes; Kan complex: no
N(Z/3) dim 2: k=0: 9 horns, 9 one filler, 0 none; k=1: 9 horns, 9 one filler, 0 none; k=2: 9 horns, 9 one filler, 0 none
N(Z/3) dim 3: k=0: 27 horns, 27 one filler, 0 none; k=1: 27 horns, 27 one filler, 0 none; k=2: 27 horns, 27 one filler, 0 none; k=3: 27 horns, 27 one filler, 0 none
N(Z/3): every inner horn has exactly one filler: yes; quasi-category: yes; Kan complex: yes
outer horns at vertex 0 with no filler (a->b, a->c; missing b->c): 0->1 & 0->0, 0->2 & 0->0, 0->2 & 0->1, 1->2 & 1->1
N(0<..<2): inner 2-horns 10 (formula 10); outer at 0: 14 (formula 14); unfillable 4 (formula 4)
N(0<..<3): inner 2-horns 20 (formula 20); outer at 0: 30 (formula 30); unfillable 10 (formula 10)
homotopy category of N(0<1<2): objects 3, arrow classes 6 (category has 6); composite class well defined and equal to the category's in 10 of 10 composable pairs
homotopy category of N(Z/3): objects 1, arrow classes 3 (category has 3); composite class well defined and equal to the category's in 9 of 9 composable pairs
drop the identity edge from the relation: N(0<1<2) gets 3 classes, N(Z/3) gets 1
loops at the base point: f(t) = t winds 1, g(t) = t^2 winds 1
edge 02 = steady, 2 turns: end point 2; boundary loop winds 0; cone filler largest step 0.0500 then 0.0250: a filler
edge 02 = f then g, double speed: end point 2; boundary loop winds 0; cone filler largest step 0.0500 then 0.0250: a filler
edge 02 = slow start: end point 2; boundary loop winds 0; cone filler largest step 0.0594 then 0.0299: a filler
edge 02 = backs up first: end point 2; boundary loop winds 0; cone filler largest step 0.0593 then 0.0297: a filler
edge 02 = only 1 turn: end point 1; boundary loop winds 1; cone filler largest step 0.4950 then 0.4975: no filler
edge 02 = 3 turns: end point 3; boundary loop winds -1; cone filler largest step 0.4850 then 0.4925: no filler
the four composites at t = 0.75: 1.500, 1.250, 0.844, 2.100
composites joined by straight-line homotopies: 6 pairs, 66 stages, windings from 2.0000 to 2.0000
homotopy category at the base point: composite of loops winding v and w winds v + w in 25 of 25; loop then its reverse winds 0 in 5 of 5
figure, inner 0(60,240) 1(150,80) 2(240,240); outer 0(300,240) 2(390,80) 1(480,240)
ALL CHECKS PASS
```

### Rust

```rust
// Quasi-categories -- the check behind the card.  std only.  Same steps as the Python:
// Part 1, nerves: an n-simplex is a chain of n composable arrows, a 0-simplex [object];
// horns by brute force over face families, fillers by search, binomials as a second road.
// Part 2, the singular set of the circle: a path is stored by its lift, in turns.
use std::f64::consts::PI;
use std::rc::Rc;
type Sx = Vec<usize>;
struct Cat { obj: usize, arr: Vec<(usize, usize)>, idn: Vec<usize>, q: usize } // q > 0: the group Z/q
fn poset(m: usize) -> Cat { // 0 < 1 < ... < m: one arrow a -> b whenever a <= b
    let arr: Vec<(usize, usize)> = (0..=m).flat_map(|a| (a..=m).map(move |b| (a, b))).collect();
    let idn = (0..=m).map(|x| arr.iter().position(|&p| p == (x, x)).unwrap()).collect();
    Cat { obj: m + 1, arr, idn, q: 0 }
}
fn cyclic(q: usize) -> Cat { Cat { obj: 1, arr: vec![(0, 0); q], idn: vec![0], q } }
fn comp(c: &Cat, g: usize, f: usize) -> usize {
    if c.q > 0 { (g + f) % c.q } else { c.arr.iter().position(|&p| p == (c.arr[f].0, c.arr[g].1)).unwrap() }
}
fn simplices(c: &Cat, n: usize) -> Vec<Sx> {
    if n == 0 { return (0..c.obj).map(|x| vec![x]).collect(); }
    let mut out: Vec<Sx> = (0..c.arr.len()).map(|f| vec![f]).collect();
    for _ in 1..n { out = out.iter().flat_map(|s| (0..c.arr.len()).filter(|&f| c.arr[*s.last().unwrap()].1 == c.arr[f].0)
        .map(move |f| { let mut t = s.clone(); t.push(f); t })).collect(); }
    out
}
fn face(c: &Cat, i: usize, x: &Sx, n: usize) -> Sx { // d_i: delete vertex i; inside, compose the two arrows there
    if n == 1 { return vec![if i == 0 { c.arr[x[0]].1 } else { c.arr[x[0]].0 }]; }
    if i == 0 { return x[1..].to_vec(); }
    if i == n { return x[..n - 1].to_vec(); }
    let mut out = x[..i - 1].to_vec(); out.push(comp(c, x[i], x[i - 1])); out.extend_from_slice(&x[i + 1..]); out
}
fn horns(c: &Cat, n: usize, k: usize) -> Vec<(Vec<Sx>, usize)> { // faces i != k agreeing on shared faces
    let (s, z) = (simplices(c, n - 1), simplices(c, n));
    let idx: Vec<usize> = (0..=n).filter(|&i| i != k).collect();
    let mut found = vec![];
    for code in 0..s.len().pow(n as u32) { // odometer, last place fastest
        let mut x: Vec<Sx> = vec![vec![]; n + 1];
        for (p, &i) in idx.iter().enumerate() { x[i] = s[(code / s.len().pow((n - 1 - p) as u32)) % s.len()].clone(); }
        let ok = idx.iter().all(|&i| idx.iter().all(|&j| i >= j || face(c, i, &x[j], n - 1) == face(c, j - 1, &x[i], n - 1)));
        if ok { let cnt = z.iter().filter(|w| idx.iter().all(|&i| face(c, i, w, n) == x[i])).count(); found.push((x, cnt)); }
    }
    found
}
fn classes(e: &[Sx], rel: &[(Sx, Sx)]) -> Vec<usize> { // connected pieces, by spreading the smallest label
    let mut lab: Vec<usize> = (0..e.len()).collect();
    let pos = |x: &Sx| e.iter().position(|y| y == x).unwrap();
    let mut moved = true;
    while moved { moved = false; for (a, b) in rel {
        let (i, j) = (pos(a), pos(b)); let m = lab[i].min(lab[j]);
        if lab[i] != m || lab[j] != m { lab[i] = m; lab[j] = m; moved = true; }
    } }
    lab
}
fn ho(c: &Cat, strict: bool) -> (usize, usize, usize) { // f ~ g when a 2-simplex has faces (identity, g, f)
    let (e, t) = (simplices(c, 1), simplices(c, 2));
    let rel: Vec<(Sx, Sx)> = t.iter().filter(|s| !strict || c.idn.contains(&s[1])).map(|s| (face(c, 2, s, 2), face(c, 1, s, 2))).collect();
    let lab = classes(&e, &rel);
    let cl = |x: &Sx| lab[e.iter().position(|y| y == x).unwrap()];
    let (mut good, mut pairs) = (0, 0);
    for f in &e { for g in &e {
        if c.arr[f[0]].1 != c.arr[g[0]].0 { continue; }
        let mut fills: Vec<usize> = t.iter().filter(|z| face(c, 0, z, 2) == *g && face(c, 2, z, 2) == *f).map(|z| cl(&face(c, 1, z, 2))).collect();
        fills.dedup(); pairs += 1;
        if fills.len() == 1 && fills[0] == cl(&vec![comp(c, g[0], f[0])]) { good += 1; }
    } }
    let mut d = lab.clone(); d.sort(); d.dedup();
    (d.len(), pairs, good)
}
type Path = Rc<dyn Fn(f64) -> f64>;
fn turns(p: &dyn Fn(f64) -> f64) -> f64 { // winding read from circle points alone: add the small angle steps
    let n = 2000; let (mut tot, mut prev) = (0.0, (1.0f64, 0.0f64));
    for j in 0..=n {
        let a = 2.0 * PI * p(j as f64 / n as f64); let pt = (a.cos(), a.sin());
        if j > 0 { tot += (prev.0 * pt.1 - prev.1 * pt.0).atan2(prev.0 * pt.0 + prev.1 * pt.1); }
        prev = pt;
    }
    tot / (2.0 * PI)
}
fn concat(p: Path, q: Path) -> Path { Rc::new(move |t| if t < 0.5 { p(2.0 * t) } else { p(1.0) + q(2.0 * t - 1.0) }) }
fn reverse(p: Path) -> Path { Rc::new(move |t| p(1.0 - t) - p(1.0)) }
fn beta(f: &Path, g: &Path, h: &Path, u: f64) -> f64 { // lift of the triangle's edge: f, then g, then h backwards
    if u <= 1.0 { f(u) } else if u <= 2.0 { 1.0 + g(u - 1.0) } else { 2.0 + h(3.0 - u) - h(1.0) }
}
fn cone_gap(f: &Path, g: &Path, h: &Path, ns: usize, nu: usize) -> f64 { // cone filler on a grid; largest step, in turns
    let row: Vec<f64> = (0..nu).map(|j| beta(f, g, h, 3.0 * j as f64 / nu as f64)).collect();
    let pts: Vec<Vec<f64>> = (0..=ns).map(|s| row.iter().map(|b| 1.0 + s as f64 / ns as f64 * (b - 1.0)).collect()).collect();
    let gap = |a: f64, b: f64| ((a - b).rem_euclid(1.0)).min((b - a).rem_euclid(1.0));
    let mut m: f64 = 0.0;
    for r in &pts { for j in 0..nu { m = m.max(gap(r[j], r[(j + 1) % nu])); } }
    for s in 0..ns { for j in 0..nu { m = m.max(gap(pts[s][j], pts[s + 1][j])); } }
    m
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn main() {
    let (p2, z3) = (poset(2), cyclic(3));
    let sz: Vec<usize> = (0..4).map(|n| simplices(&p2, n).len()).collect();
    let bin: Vec<usize> = (0..4).map(|n| (n + 3) * (n + 2) / 2).collect();
    println!("simplices of N(0<1<2) in dims 0-3: {:?}; binomial C(n+3, 2): {:?}", sz, bin);
    let mut res_v = vec![];
    for (c, nm) in [(&p2, "N(0<1<2)"), (&z3, "N(Z/3)")] {
        let (mut quasi, mut kan, mut inner) = (true, true, true);
        for n in [2usize, 3] {
            let mut row = vec![];
            for k in 0..=n {
                let h = horns(c, n, k);
                let (one, none) = (h.iter().filter(|x| x.1 == 1).count(), h.iter().filter(|x| x.1 == 0).count());
                if k > 0 && k < n { quasi &= none == 0; inner &= one == h.len(); }
                kan &= none == 0;
                row.push(format!("k={}: {} horns, {} one filler, {} none", k, h.len(), one, none));
            }
            println!("{} dim {}: {}", nm, n, row.join("; "));
        }
        println!("{}: every inner horn has exactly one filler: {}; quasi-category: {}; Kan complex: {}", nm, yn(inner), yn(quasi), yn(kan));
        res_v.push((inner, quasi, kan));
    }
    let bad: Vec<Vec<Sx>> = horns(&p2, 2, 0).into_iter().filter(|x| x.1 == 0).map(|x| x.0).collect();
    let a = &p2.arr;
    let txt: Vec<String> = bad.iter().map(|x| format!("{}->{} & {}->{}", a[x[2][0]].0, a[x[2][0]].1, a[x[1][0]].0, a[x[1][0]].1)).collect();
    println!("outer horns at vertex 0 with no filler (a->b, a->c; missing b->c): {}", txt.join(", "));
    for m in [2usize, 3] { // second road: closed forms against brute force
        let cm = poset(m); let (i2, o2) = (horns(&cm, 2, 1), horns(&cm, 2, 0));
        let (f_in, f_out) = ((m + 3) * (m + 2) * (m + 1) / 6, (m + 1) * (m + 2) * (2 * m + 3) / 6);
        let un = o2.iter().filter(|x| x.1 == 0).count();
        println!("N(0<..<{}): inner 2-horns {} (formula {}); outer at 0: {} (formula {}); unfillable {} (formula {})", m, i2.len(), f_in, o2.len(), f_out, un, f_out - f_in);
        assert!(i2.len() == f_in && o2.len() == f_out && un == f_out - f_in);
    }
    let (hp, hz) = (ho(&p2, true), ho(&z3, true));
    for (nm, c, h) in [("N(0<1<2)", &p2, hp), ("N(Z/3)", &z3, hz)] { println!("homotopy category of {}: objects {}, arrow classes {} (category has {}); composite class well defined and equal to the category's in {} of {} composable pairs", nm, c.obj, h.0, c.arr.len(), h.2, h.1); }
    let (wp, wz) = (ho(&p2, false).0, ho(&z3, false).0);
    println!("drop the identity edge from the relation: N(0<1<2) gets {} classes, N(Z/3) gets {}", wp, wz);
    let f: Path = Rc::new(|t| t); let g: Path = Rc::new(|t| t * t);
    let hs: Vec<(&str, Path)> = vec![("steady, 2 turns", Rc::new(|t| 2.0 * t)), ("f then g, double speed", concat(f.clone(), g.clone())),
        ("slow start", Rc::new(|t: f64| 2.0 * t.powi(3))), ("backs up first", Rc::new(|t: f64| 2.0 * t - 0.6 * (2.0 * PI * t).sin())),
        ("only 1 turn", Rc::new(|t| t)), ("3 turns", Rc::new(|t| 3.0 * t))];
    let (wf, wg) = (turns(&*f), turns(&*g));
    println!("loops at the base point: f(t) = t winds {}, g(t) = t^2 winds {}", wf.round() as i64, wg.round() as i64);
    let mut res = vec![];
    for (nm, h) in &hs {
        let b = turns(&|t: f64| if t <= 1.0 / 3.0 { f(3.0 * t) } else if t <= 2.0 / 3.0 { 1.0 + g(3.0 * t - 1.0) } else { 2.0 + h(3.0 - 3.0 * t) - h(1.0) });
        let (c1, c2) = (cone_gap(&f, &g, h, 20, 300), cone_gap(&f, &g, h, 40, 600));
        res.push((b.round() as i64, c1, c2));
        println!("edge 02 = {}: end point {:.0}; boundary loop winds {}; cone filler largest step {:.4} then {:.4}: {}", nm, h(1.0), b.round() as i64, c1, c2, if c2 < 0.1 { "a filler" } else { "no filler" });
    }
    let at: Vec<String> = hs[..4].iter().map(|(_, h)| format!("{:.3}", h(0.75))).collect();
    println!("the four composites at t = 0.75: {}", at.join(", "));
    let mut stages = vec![];
    for i in 0..4 { for j in i + 1..4 { for s in 0..11 {
        let (pa, pb) = (hs[i].1.clone(), hs[j].1.clone()); let w = s as f64 / 10.0;
        stages.push(turns(&move |t| (1.0 - w) * pa(t) + w * pb(t)));
    } } }
    let (lo, hi) = stages.iter().fold((f64::MAX, f64::MIN), |(l, h), &x| (l.min(x), h.max(x)));
    println!("composites joined by straight-line homotopies: 6 pairs, {} stages, windings from {:.4} to {:.4}", stages.len(), lo, hi);
    let loops: Vec<(i64, Path)> = (-2i64..3).map(|w| (w, Rc::new(move |t: f64| w as f64 * t) as Path)).collect();
    let mut adds = 0;
    for (v, p) in &loops { for (w, q) in &loops { if turns(&*concat(p.clone(), q.clone())).round() as i64 == v + w { adds += 1; } } }
    let inv = loops.iter().filter(|(_, p)| turns(&*concat(p.clone(), reverse(p.clone()))).round() as i64 == 0).count();
    println!("homotopy category at the base point: composite of loops winding v and w winds v + w in {} of 25; loop then its reverse winds 0 in {} of 5", adds, inv);
    println!("figure, inner 0(60,240) 1(150,80) 2(240,240); outer 0(300,240) 2(390,80) 1(480,240)");
    assert!(sz == vec![3, 6, 10, 15] && bad.len() == 4);
    assert!(res_v[0] == (true, true, false) && res_v[1] == (true, true, true));
    assert!(hp == (6, 10, 10) && hz == (3, 9, 9) && wp == 3 && wz == 1);
    assert!((wf - 1.0).abs() < 1e-9 && (wg - 1.0).abs() < 1e-9 && res.iter().map(|r| r.0).collect::<Vec<_>>() == vec![0, 0, 0, 0, 1, -1]);
    assert!(res[..4].iter().all(|r| r.2 < r.1 && r.1 < 0.1) && res[4..].iter().all(|r| r.2 > 0.45));
    assert!(stages.iter().all(|s| (s - 2.0).abs() < 1e-9) && adds == 25 && inv == 5);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
simplices of N(0<1<2) in dims 0-3: [3, 6, 10, 15]; binomial C(n+3, 2): [3, 6, 10, 15]
N(0<1<2) dim 2: k=0: 14 horns, 10 one filler, 4 none; k=1: 10 horns, 10 one filler, 0 none; k=2: 14 horns, 10 one filler, 4 none
N(0<1<2) dim 3: k=0: 15 horns, 15 one filler, 0 none; k=1: 15 horns, 15 one filler, 0 none; k=2: 15 horns, 15 one filler, 0 none; k=3: 15 horns, 15 one filler, 0 none
N(0<1<2): every inner horn has exactly one filler: yes; quasi-category: yes; Kan complex: no
N(Z/3) dim 2: k=0: 9 horns, 9 one filler, 0 none; k=1: 9 horns, 9 one filler, 0 none; k=2: 9 horns, 9 one filler, 0 none
N(Z/3) dim 3: k=0: 27 horns, 27 one filler, 0 none; k=1: 27 horns, 27 one filler, 0 none; k=2: 27 horns, 27 one filler, 0 none; k=3: 27 horns, 27 one filler, 0 none
N(Z/3): every inner horn has exactly one filler: yes; quasi-category: yes; Kan complex: yes
outer horns at vertex 0 with no filler (a->b, a->c; missing b->c): 0->1 & 0->0, 0->2 & 0->0, 0->2 & 0->1, 1->2 & 1->1
N(0<..<2): inner 2-horns 10 (formula 10); outer at 0: 14 (formula 14); unfillable 4 (formula 4)
N(0<..<3): inner 2-horns 20 (formula 20); outer at 0: 30 (formula 30); unfillable 10 (formula 10)
homotopy category of N(0<1<2): objects 3, arrow classes 6 (category has 6); composite class well defined and equal to the category's in 10 of 10 composable pairs
homotopy category of N(Z/3): objects 1, arrow classes 3 (category has 3); composite class well defined and equal to the category's in 9 of 9 composable pairs
drop the identity edge from the relation: N(0<1<2) gets 3 classes, N(Z/3) gets 1
loops at the base point: f(t) = t winds 1, g(t) = t^2 winds 1
edge 02 = steady, 2 turns: end point 2; boundary loop winds 0; cone filler largest step 0.0500 then 0.0250: a filler
edge 02 = f then g, double speed: end point 2; boundary loop winds 0; cone filler largest step 0.0500 then 0.0250: a filler
edge 02 = slow start: end point 2; boundary loop winds 0; cone filler largest step 0.0594 then 0.0299: a filler
edge 02 = backs up first: end point 2; boundary loop winds 0; cone filler largest step 0.0593 then 0.0297: a filler
edge 02 = only 1 turn: end point 1; boundary loop winds 1; cone filler largest step 0.4950 then 0.4975: no filler
edge 02 = 3 turns: end point 3; boundary loop winds -1; cone filler largest step 0.4850 then 0.4925: no filler
the four composites at t = 0.75: 1.500, 1.250, 0.844, 2.100
composites joined by straight-line homotopies: 6 pairs, 66 stages, windings from 2.0000 to 2.0000
homotopy category at the base point: composite of loops winding v and w winds v + w in 25 of 25; loop then its reverse winds 0 in 5 of 5
figure, inner 0(60,240) 1(150,80) 2(240,240); outer 0(300,240) 2(390,80) 1(480,240)
ALL CHECKS PASS
```

### Lean

Lean proves the nerve facts for every category and dimension, and the horn counts for two small orders.

- Take any category $`C`$ and a map from an inner horn $`\Lambda^n_k`$ into $`N(C)`$. Then exactly one $`n`$-simplex fills it.
- Take any category $`C`$. Then $`\mathrm{ho}(N(C))`$ is $`C`$ again, up to renaming objects and arrows.
- $`N(0<1<2)`$ is a quasi-category but not a Kan complex. The outer horn with edges 0 → 1 and 0 → 0 has no filler: it asks for an edge 1 → 0.
- $`N(0<1<2)`$ has 3, 6, 10 and 15 simplices in dimensions 0 to 3, and 10 inner 2-horns.
- Its outer 2-horns at vertex 0 are pairs a ≤ b and a ≤ c. There are 14, and 4 have c < b.
- For 0 < 1 < 2 < 3 the counts are 20 inner, 30 outer and 10 with c < b.
- The binomial formulas give these counts at m = 2 and m = 3.

The circle's composites, $`\mathbb{Z}/3`$, the 3-horns and the class counts in $`\mathrm{ho}`$ are left to the Python and Rust checks.

```lean
-- Quasi-categories: the nerve of a category fills every inner horn exactly once, its homotopy category is the category again, and the nerve of 0 < 1 < 2 is not a Kan complex.
import Mathlib.AlgebraicTopology.Quasicategory.Nerve
import Mathlib.AlgebraicTopology.SimplicialSet.NerveAdjunction
import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.Order.Fin.Basic
import Mathlib.Data.Fintype.Pi

universe v u

open CategoryTheory SSet
open scoped Simplicial

/-- Helper: the two edges of an outer horn `Λ[2, 0]` in `N(0<1<2)`, as a family of edges: the
face opposite vertex 1 is `0 ≤ 0` and the face opposite vertex 2 is `0 ≤ 1`. -/
def outerHornEdges (j : Fin 3) (_ : j ≠ 0) : Δ[1] ⟶ nerve (Fin 3) :=
  SSet.yonedaEquiv.symm
    (if j = 1 then ComposableArrows.mk₁ (homOfLE (le_refl (0 : Fin 3)))
      else ComposableArrows.mk₁ (homOfLE (show (0 : Fin 3) ≤ 1 by decide)))

#print axioms outerHornEdges

/-- Helper: the two edges share their first vertex `0`, so they glue to a map `Λ[2, 0] ⟶ N(Fin 3)`. -/
theorem outerHornEdges_isCompatible : horn.IsCompatible outerHornEdges := by
  rw [horn.isCompatible_iff]
  intro j k hj hk hjk
  apply SSet.yonedaEquiv.injective
  rw [stdSimplex.yonedaEquiv_δ_comp, stdSimplex.yonedaEquiv_δ_comp]
  fin_cases j <;> fin_cases k <;>
    first
    | (exfalso; revert hj hk hjk; decide)
    | (ext x; fin_cases x; rfl)

#print axioms outerHornEdges_isCompatible

/-- The nerve of any category fills every inner horn exactly once: for `0 < i < n`, every map
from the horn `Λ[n, i]` into `N(C)` extends to exactly one `n`-simplex `Δ[n] ⟶ N(C)`.
In particular the nerve is a quasi-category, and composing is filling an inner horn. -/
theorem nerve_fills_each_inner_horn_exactly_once {C : Type u} [Category.{v} C]
    {n : ℕ} {i : Fin (n + 1)} (h0 : 0 < i) (hn : i < Fin.last n)
    (σ₀ : (Λ[n, i] : SSet) ⟶ nerve C) :
    ∃! σ : Δ[n] ⟶ nerve C, σ₀ = Λ[n, i].ι ≫ σ := by
  obtain ⟨σ, hσ⟩ := Quasicategory.hornFilling h0 hn σ₀
  refine ⟨σ, hσ, fun τ hτ => ?_⟩
  have h : Λ[n, i].ι ≫ τ = Λ[n, i].ι ≫ σ := hτ ▸ hσ
  obtain _ | _ | m := n
  · exact absurd (lt_of_lt_of_le h0 (Fin.le_last i)) (lt_irrefl _)
  · exact absurd hn (by have := Fin.lt_def.mp h0; rw [Fin.lt_def]; simp at this ⊢; omega)
  · -- A simplex of a nerve is fixed by its spine, and the spine lies inside the inner horn.
    apply SSet.yonedaEquiv.injective
    apply (Nerve.strictSegal C).spineInjective
    ext k
    have := congrArg (fun φ => φ.app (Opposite.op ⦋1⦌) ((horn.spineId i h0 hn).arrow k)) h
    simp only [StrictSegal.spineEquiv, Equiv.coe_fn_mk, spine_arrow, yonedaEquiv_naturality]
    rw [yonedaEquiv_comp, yonedaEquiv_comp]
    exact this

/-- The homotopy category of the nerve of a (small) category `C` is `C` itself:
sorting edges of `N(C)` into homotopy classes gives back the category, up to isomorphism. -/
theorem homotopy_category_of_nerve_is_the_category (C : Type u) [Category.{u} C] :
    Nonempty (hoFunctor.obj (nerve C) ≅ Cat.of C) := by
  exact ⟨nerveFunctorCompHoFunctorIso.app (Cat.of C)⟩

/-- The nerve of the order `0 < 1 < 2` is a quasi-category but not a Kan complex:
some outer horn (edges `0 ≤ 1` and `0 ≤ 0`, asking for an edge `1 ≤ 0`) has no filler. -/
theorem nerve_of_three_element_order_not_kan :
    Quasicategory (nerve (Fin 3)) ∧ ¬ KanComplex (nerve (Fin 3)) := by
  refine ⟨inferInstance, fun hK => ?_⟩
  obtain ⟨φ, hφ⟩ := (KanComplex.iff.mp hK) outerHornEdges outerHornEdges_isCompatible
  have h1 := congrArg (fun g : Δ[1] ⟶ nerve (Fin 3) =>
    (SSet.yonedaEquiv g : ComposableArrows (Fin 3) 1).obj 1) (hφ 1 (by decide))
  have h2 := congrArg (fun g : Δ[1] ⟶ nerve (Fin 3) =>
    (SSet.yonedaEquiv g : ComposableArrows (Fin 3) 1).obj 1) (hφ 2 (by decide))
  simp only [stdSimplex.yonedaEquiv_δ_comp, outerHornEdges, Equiv.apply_symm_apply] at h1 h2
  have hle := leOfHom ((SSet.yonedaEquiv φ : ComposableArrows (Fin 3) 2).map
    (homOfLE (show (1 : Fin 3) ≤ 2 by decide)))
  change (SSet.yonedaEquiv φ : ComposableArrows (Fin 3) 2).obj 2 = 0 at h1
  change (SSet.yonedaEquiv φ : ComposableArrows (Fin 3) 2).obj 1 = 1 at h2
  rw [h1, h2] at hle
  exact absurd hle (by decide)

/-! Worked counts from the card, for the order `0 < 1 < 2` (objects `Fin 3`). -/

-- Simplices of `N(0<1<2)` in dimensions 0 to 3 are non-decreasing lists: 3, 6, 10, 15.
example : (Finset.univ.filter (fun f : Fin 1 → Fin 3 => Monotone f)).card = 3 := by decide
example : (Finset.univ.filter (fun f : Fin 2 → Fin 3 => Monotone f)).card = 6 := by decide
example : (Finset.univ.filter (fun f : Fin 3 → Fin 3 => Monotone f)).card = 10 := by decide
example : (Finset.univ.filter (fun f : Fin 4 → Fin 3 => Monotone f)).card = 15 := by decide

-- Inner 2-horns: composable pairs a ≤ b ≤ c, 10 of them.
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2)).card = 10 := by decide
-- Outer 2-horns at vertex 0: pairs a ≤ b, a ≤ c, 14 of them; 10 fillable (b ≤ c), 4 not.
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2)).card = 14 := by decide
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2 ∧ t.2.1 ≤ t.2.2)).card = 10 := by decide
example : (Finset.univ.filter (fun t : Fin 3 × Fin 3 × Fin 3 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2 ∧ ¬ t.2.1 ≤ t.2.2)).card = 4 := by decide
-- The order 0 < 1 < 2 < 3: 20 inner 2-horns, 30 outer at vertex 0, 10 unfillable.
example : (Finset.univ.filter (fun t : Fin 4 × Fin 4 × Fin 4 =>
    t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2)).card = 20 := by decide
example : (Finset.univ.filter (fun t : Fin 4 × Fin 4 × Fin 4 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2)).card = 30 := by decide
example : (Finset.univ.filter (fun t : Fin 4 × Fin 4 × Fin 4 =>
    t.1 ≤ t.2.1 ∧ t.1 ≤ t.2.2 ∧ ¬ t.2.1 ≤ t.2.2)).card = 10 := by decide
-- Closed forms at m = 2 and m = 3: C(m+3, 3) inner, (m+1)(m+2)(2m+3)/6 outer.
example : Nat.choose 5 3 = 10 ∧ 3 * 4 * 7 / 6 = 14 := by decide
example : Nat.choose 6 3 = 20 ∧ 4 * 5 * 9 / 6 = 30 := by decide
-- Outer 2-horns at vertex 0, counted as 3^2 + 2^2 + 1^2.
example : 3 ^ 2 + 2 ^ 2 + 1 ^ 2 = 14 := by norm_num

#print axioms nerve_fills_each_inner_horn_exactly_once
#print axioms homotopy_category_of_nerve_is_the_category
#print axioms nerve_of_three_element_order_not_kan
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'outerHornEdges' depends on axioms: [propext, Classical.choice, Quot.sound]
'outerHornEdges_isCompatible' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_fills_each_inner_horn_exactly_once' depends on axioms: [propext, Classical.choice, Quot.sound]
'homotopy_category_of_nerve_is_the_category' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_of_three_element_order_not_kan' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: write `for m in (2, 3, 4):` in the formula loop. The order 0 < … < 4 has 35 inner 2-horns and 55 outer ones at vertex 0, 20 unfillable. All checks pass.
> - Guess first: replace `cyclic(3)` by `cyclic(4)`. Every horn still has one filler, 16 per kind in dimension 2 and 64 in dimension 3, and the homotopy category has 4 arrows. The third assert stops the run.
> - Guess first: make "only 1 turn" the path `t + t * t`, which ends at 2. It becomes a composite: the edge loop winds 0, cone step 0.0500 then 0.0250. The fourth assert stops the run.
> - Guess first: make `g` the loop `t ** 3`. It still winds 1, so every verdict stays; the cone step for "f then g" moves to 0.0588 then 0.0297.

---

## The usual mistake

> [!warning]
> **Looking for "the" composite.** A quasi-category gives a composable pair many composites, none preferred. On the circle, four composites of two 1-turn loops sit at 1.500, 1.250, 0.844 and 2.100 turns at $`t = 0.75`$. Only the class of the composite is unique, and the space of choices is contractible. Code that compares composites for equality rejects a valid structure.
>
> - **Filling outer horns.** In $`N(0<1<2)`$, 4 of 14 outer horns at vertex 0 have no filler, and correctly so: 2 → 1 does not exist.
> - **Taking any third side as a composite.** A side winding 1 leaves the edge loop winding 1: no filler, and the cone tears by 0.4975 turns.
> - **Dropping the identity edge from the homotopy relation.** The order collapses to 3 classes and $`\mathbb{Z}/3`$ to 1.
> - **Confusing quasi-categories with Kan complexes.** Every Kan complex is a quasi-category, not the reverse: $`N(0<1<2)`$ has 4 empty outer horns at vertex 0.

---

## Where you meet it in real life

- **Homotopy theory.** Spaces, maps, homotopies and homotopies between those form an infinity-category; quasi-categories give it a concrete form with well-behaved limits and colimits.
- **Algebra.** Chain complexes form an infinity-category whose homotopy category is the derived category. The derived category loses what is needed to glue; the quasi-category keeps it.
- **Algebraic geometry.** Derived algebraic geometry and higher stacks are built in quasi-categories, taking [Descent and stacks](06-descent-and-stacks.md) up every level.
- **Type theory.** In homotopy type theory, equalities between terms have equalities between them, at every level: each type behaves as a Kan complex.

> **Say it back**
> A quasi-category is a simplicial set in which every inner horn has a filler, and a filler of a two-edge horn is a chosen composite. The nerve of a category fills every inner horn exactly once: 10 of 10 in the order 0 < 1 < 2, while 4 of its 14 outer horns at vertex 0 stay empty, so it is not a Kan complex. The singular set of the circle has many composites of two 1-turn loops, all winding 2 and all joined by straight-line triangles, so the choice is contractible. Classing edges by triangles with an identity side gives the homotopy category: the order back from its nerve, and the integers as loops on the circle.

---

## What this builds on

- [Kan complexes](08-kan-complexes-and-geometric-realisation.md): the condition for all horns, the Kan property of singular sets, and the infinity-groupoids that quasi-categories generalise.
- [Simplicial sets](07-simplicial-sets-and-nerves.md): simplices, face maps and the nerve of a category, the raw material here.
- [2-categories](../08-Categories%20in%20Depth/09-two-categories-and-bicategories.md): composition up to a chosen 2-cell, which a quasi-category extends to composition up to a contractible choice.
- [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): essential surjectivity and full faithfulness, the test for an equivalence of quasi-categories in outline.
- [Groupoids](../08-Categories%20in%20Depth/01-groupoids-and-the-fundamental-groupoid.md): the fundamental groupoid, which the homotopy category of a space recovers.
- [Model categories](09-model-categories.md): the setting in which quasi-categories, simplicial categories and complete Segal spaces are compared.

## Where this goes next

- [Stable infinity-categories in outline](12-stable-infinity-categories-in-outline.md): the next card; quasi-categories with a zero object in which pushout and pullback squares coincide, whose homotopy categories are triangulated.

This card defines infinity-categories and their homotopy categories; it leaves open how to compute their limits and colimits in practice, beyond the outline given here.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Boardman, J. M., and R. M. Vogt. *Homotopy Invariant Algebraic Structures on Topological Spaces*. Lecture Notes in Mathematics 347. Springer, 1973. [doi:10.1007/BFb0068547](https://doi.org/10.1007/BFb0068547). Introduces the inner horn condition, as "weak Kan complexes", and the homotopy category built from it.
- Joyal, André. "Quasi-categories and Kan complexes." *Journal of Pure and Applied Algebra* 175 (2002): 207–222. [doi:10.1016/S0022-4049(02)00135-4](https://doi.org/10.1016/S0022-4049(02)00135-4). Names quasi-categories, and shows that a quasi-category whose homotopy category is a groupoid is a Kan complex.
- Lurie, Jacob. *Higher Topos Theory*. Annals of Mathematics Studies 170. Princeton University Press, 2009. [doi:10.1515/9781400830558](https://doi.org/10.1515/9781400830558). Chapter 1: infinity-categories as quasi-categories, the homotopy category, mapping spaces and the comparison of models. Corollary 2.3.2.2, credited to Joyal: composites form a contractible space.
- Riehl, Emily, and Dominic Verity. *Elements of ∞-Category Theory*. Cambridge Studies in Advanced Mathematics 194. Cambridge University Press, 2022. [doi:10.1017/9781108936880](https://doi.org/10.1017/9781108936880). Chapter 1: quasi-categories, their homotopy categories and their equivalences, from first principles.
- Rezk, Charles. "A model for the homotopy theory of homotopy theory." *Transactions of the American Mathematical Society* 353 (2001): 973–1007. [doi:10.1090/S0002-9947-00-02653-2](https://doi.org/10.1090/S0002-9947-00-02653-2). Complete Segal spaces, a second model of infinity-categories.
