# Cayley graphs and quasi-isometry: a finitely generated group drawn as a graph, and Svarc-Milnor: a group acting properly and cocompactly on a geodesic space looks like that space from far away

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Cayley graphs and quasi-isometry

---

## General Overview

A taxi in a grid city drives from the corner (0, 0) to the corner (3, 2): 3 blocks east and 2 blocks north. With only east-west and north-south streets, the shortest trip is 5 blocks. Now replace the north-south streets with diagonal avenues running north-east through every corner. The same trip takes 3 moves: 1 block east, then 2 diagonal blocks.

The two street maps give different distances. But switching from one street plan to the other never makes a trip more than twice as long, or less than half as long. Seen from an aircraft, both cities look like the same flat plane. This card turns that observation into mathematics.

The corners with their moves form a group (a set with an operation, an identity and undos): $`\mathbb{Z}^2`$, the pairs of whole numbers added place by place. A chosen list of moves is a **generating set**. The street map is the group's **Cayley graph**, and the shortest trip is the **word length**: the fewest moves that spell the element. Changing the moves changes the lengths only by a bounded factor, here 2.

The second half of the card goes the other way. Start with a space, and a group that moves it around. The integers slide the real line along itself. The loop group of a two-holed doughnut (its fundamental group: loops from one base point, up to deformation, combined by running one after the other) moves copies of an octagon around the hyperbolic plane $`\mathbb{H}^2`$ (the plane of constant curvature −1, met in [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md)). The Svarc-Milnor lemma says that, under three conditions, the group seen through its Cayley graph and the space seen from far away are the same shape.

**A finitely generated group, drawn as its Cayley graph, has a large-scale shape that does not depend on the chosen generators; and a group that acts on a proper geodesic space by isometries, properly and cocompactly, has the large-scale shape of that space.**

**What kind of fact this is:** the Cayley graph, word length and quasi-isometry are definitions; the change-of-generators bound and the Svarc-Milnor lemma are theorems, both proved on this card in Why it works. That the glued octagon's universal cover is $`\mathbb{H}^2`$, tiled by copies of the octagon, is stated, not proved: it rests on the Cartan-Hadamard theorem, stated with its source on [Hopf-Rinow](../05-Riemannian%20Geometry/10-hopf-rinow-and-completeness.md), and on the Killing-Hopf theorem from the same source (Lee, Chapter 12): a complete, simply connected surface of constant curvature −1 is $`\mathbb{H}^2`$. The code checks its consequences on words up to 5 letters.

### The picture: one group, two street maps

<p align="center"><img src="../figures/cayley-graphs-and-quasi-isometry.svg" alt="Two grids of dots, 5 wide and 4 high. Left: only horizontal and vertical edges, with a thick path of 5 steps from (0,0) east to (3,0) then north to (3,2). Right: horizontal and north-east diagonal edges, with a thick path of 3 steps from (0,0) to (1,0), then diagonally to (2,1) and (3,2)." width="420"></p>

Drawn to scale, one grid square per unit. The left map is the Cayley graph for the moves (1, 0) and (0, 1); the right one is for (1, 0) and (1, 1). The thick line is a shortest word to (3, 2) in each.

---

## The formula

Notation first, in words. $`G`$ is a group with identity $`e`$. A **generating set** $`S`$ is a finite list of members such that every member is a product of members of $`S`$ and their undos, the set $`S^{-1}`$. Here $`S`$ means a generating set, not the scalar curvature of shelf 05.

- The **Cayley graph** $`\mathrm{Cay}(G, S)`$ has one vertex per member of $`G`$, and an edge from $`g`$ to $`gs`$ for each $`s`$ in $`S`$. Each edge has length 1.
- The **word length** $`\lvert g\rvert_S`$ is the fewest letters from $`S \cup S^{-1}`$ whose product is $`g`$. The **word metric** is $`d_S(g, h) = \lvert g^{-1}h\rvert_S`$: the number of edges on a shortest path from $`g`$ to $`h`$ in the Cayley graph.

```math
\lvert g\rvert_{S_1} \;\le\; \lambda\,\lvert g\rvert_{S_2}, \qquad \lambda = \max_{s \in S_2} \lvert s\rvert_{S_1}
```

**Read it aloud:** spell each new move in old moves; if the longest spelling takes $`\lambda`$ old moves, no word gets more than $`\lambda`$ times longer.

A map $`f`$ from a metric space $`X`$ to a metric space $`Y`$ is a **quasi-isometry** if there are constants $`\lambda \ge 1`$ and $`C \ge 0`$ with

```math
\frac{1}{\lambda}\, d_X(x, x') - C \;\le\; d_Y\big(f(x), f(x')\big) \;\le\; \lambda\, d_X(x, x') + C
```

and every point of $`Y`$ lies within $`C`$ of some $`f(x)`$.

**Read it aloud:** $`f`$ stretches or shrinks distances by at most the factor $`\lambda`$, up to an error of $`C`$, and it leaves no part of $`Y`$ more than $`C`$ away from its image.

The **Svarc-Milnor lemma.** Let $`G`$ act on $`X`$ by isometries (maps that keep every distance), where $`X`$ is a **proper geodesic space**: closed balls are compact, and any two points are joined by a path whose length is their distance ([Length and geodesic spaces](01-geodesic-and-length-spaces.md)). Suppose the action is

- **proper:** for every compact set, only finitely many $`g`$ move it to overlap itself; and
- **cocompact:** for some base point $`x_0`$ and radius $`D`$, the closed balls of radius $`D`$ round the orbit points $`g x_0`$ cover all of $`X`$.

Then $`G`$ is finitely generated, and the orbit map $`g \mapsto g x_0`$ is a quasi-isometry. With $`S`$ the members that move $`x_0`$ at most $`2D + 1`$, and $`\mu`$ the largest such move:

```math
\frac{1}{\mu}\, d(x_0, g x_0) \;\le\; \lvert g\rvert_S \;\le\; d(x_0, g x_0) + 1, \qquad S = \{\, g \ne e : d(x_0, g x_0) \le 2D + 1 \,\}
```

**Read it aloud:** the number of letters needed for $`g`$ is at least its displacement of $`x_0`$ divided by the biggest single step, and at most that displacement plus one.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$; $`g`$, $`h`$; $`e`$ | a group; its members; the identity | $`\mathbb{Z}^2`$, pairs of whole numbers; (3, 2); (0, 0) | — |
| $`S`$, $`S_1`$, $`S_2`$; $`S^{-1}`$ | finite generating sets; their undos | $`S_1`$: (1, 0), (0, 1); $`S_2`$: (1, 0), (1, 1) | more generators, shorter words |
| $`\mathrm{Cay}(G, S)`$ | the Cayley graph: members joined by one-letter steps | the street grid of the figure | — |
| $`\lvert g\rvert_S`$ | word length: fewest letters spelling $`g`$ | (3, 2): 5 for $`S_1`$, 3 for $`S_2`$ | grows with the element's distance from $`e`$ |
| $`d_S(g, h)`$ | word metric: $`\lvert g^{-1}h\rvert_S`$ | trip length between two corners | — |
| $`\lambda`$ | stretch factor: longest generator spelled in the other set | 2 both ways | a looser comparison |
| $`C`$ | additive error allowed by a quasi-isometry | 0.5 for $`\mathbb{Z}`$ inside $`\mathbb{R}`$ | small scales matter less |
| $`f`$; $`X`$, $`Y`$; $`d`$; $`\gamma`$, $`L`$ | a map; metric spaces; their distance; a shortest path and its length | $`n \mapsto n`$ from $`\mathbb{Z}`$ to $`\mathbb{R}`$; $`X = \mathbb{H}^2`$ | — |
| $`x_0`$; $`B`$, $`p_i`$, $`g_i`$, $`s_i`$, $`n`$, $`k`$ | base point; in the proof: the ball of radius $`2D + 1`$, marked points, nearby members, steps, and counts | 0 on the line; the octagon's centre in $`\mathbb{H}^2`$ | — |
| $`D`$ | covering radius: balls this big round the orbit cover $`X`$ | 0.5 on the line; 2.448452 in $`\mathbb{H}^2`$ | a bigger generating set $`S`$ |
| $`\mu`$ | largest move of $`x_0`$ by one letter of the generating set in use | 2 on the line; 3.057142 for a side pairing | a looser lower bound |
| $`r`$, $`R`$; $`\chi`$; $`a_1, b_1, a_2, b_2`$ | the octagon's inradius (centre to a side's middle) and circumradius (centre to a corner); Euler characteristic; the surface group's generators, with $`[a, b] = a b a^{-1} b^{-1}`$ | 1.528571 and 2.448452; −2 | — |

### When it holds

- **Finitely many generators.** Allow every integer as a generator of $`\mathbb{Z}`$ and the element 1000 has length 1: the Cayley graph has diameter 1 and looks like a point, not a line.
- **Isometries.** Each letter must keep distances, so that one letter moves any orbit point at most $`\mu`$.
- **A proper action.** Let $`\mathbb{Z}^2`$ act on the line by $`x \mapsto x + m + n\sqrt 2`$. The member (−99, 70) takes 169 letters but moves 0 by only 0.005051. So word length is not bounded by displacement plus a constant, and the lemma's set $`S`$ is infinite.
- **A cocompact action.** Let $`\mathbb{Z}`$ slide the plane sideways. The point (0, 100) lies 100 from the nearest orbit point, and points higher up lie farther still: no $`C`$ covers the plane.
- **A geodesic space.** The proof walks along a shortest path in steps of length at most 1. Give the line the distance $`\sqrt{\lvert x - y\rvert}`$: balls stay compact, and $`\mathbb{Z}`$ still slides it by isometries, properly and cocompactly. But no path between two points is as short as their distance, and $`n`$ sits only $`\sqrt{\lvert n\rvert}`$ from 0, which grows too slowly for any factor $`\lambda`$.

---

## Why it works

### Step 0: every long trip is a chain of short trips

Let the group copy one bounded patch all over the space. A long path then crosses a chain of copies, each touching the next, and each touch is one small group move. So the moves number at most the path length plus one, and no move travels farther than a fixed amount. The card uses this idea twice.

### Step 1: the Cayley graph turns word length into distance

A path in $`\mathrm{Cay}(G, S)`$ from $`e`$ to $`g`$ reads off a word: one letter per edge. So the graph distance from $`e`$ to $`g`$ is $`\lvert g\rvert_S`$.

The group acts on its own Cayley graph. Multiplying on the left by $`h`$ sends the edge from $`g`$ to $`gs`$ to the edge from $`hg`$ to $`hgs`$. Distances stay the same: $`d_S(hg, hg') = \lvert g^{-1}h^{-1}hg'\rvert_S = d_S(g, g')`$. The action is proper (each vertex has finitely many edges, and only the identity fixes a vertex) and cocompact (balls of radius 1/2 round the vertices cover the graph).

In $`\mathbb{Z}^2`$ with $`S_1`$, the word length of (x, y) is $`\lvert x\rvert + \lvert y\rvert`$: (3, 2) needs 5 letters. With $`S_2`$, write (x, y) as $`(x - y)`$ copies of (1, 0) plus $`y`$ copies of (1, 1). These two moves are a basis, so this spelling is the only one up to order and cancelling, and the length is $`\lvert x - y\rvert + \lvert y\rvert`$: (3, 2) needs 1 + 2 = 3.

### Step 2: changing generators changes length by a bounded factor

Each letter of $`S_2`$ can be spelled in $`S_1`$ with at most $`\lambda`$ letters. Replace each letter of a shortest $`S_2`$-word for $`g`$ by its $`S_1`$-spelling: the result spells $`g`$ in at most $`\lambda\,\lvert g\rvert_{S_2}`$ letters. Swapping the roles gives the bound the other way.

In $`\mathbb{Z}^2`$: (1, 1) is (1, 0) then (0, 1), 2 letters of $`S_1`$. And (0, 1) is (1, 1) then the undo of (1, 0), 2 letters of $`S_2`$. So $`\lambda = 2`$ both ways. The search over all 169 elements with coordinates up to 6 finds the ratio reaching exactly 2, at (1, 1) one way and at (0, 1) the other.

The identity map from $`(G, d_{S_1})`$ to $`(G, d_{S_2})`$ is therefore **bi-Lipschitz**: it changes distances by at most the factor $`\lambda`$, with no additive error.

### Step 3: quasi-isometry forgets small scales

Bi-Lipschitz is too strict to compare a group with a space. The integers inside the real line are a good example. The inclusion $`n \mapsto n`$ keeps distances exactly, but it misses the points between the integers. Every real number lies within $`C = 0.5`$ of an integer, so the inclusion is a quasi-isometry with $`\lambda = 1`$.

The map back, rounding to the nearest integer, needs the additive constant. It sends 0.499 to 0 and 0.501 to 1: a gap of 0.002 becomes a gap of 1, a stretch of 500. Closer pairs stretch more, so no factor $`\lambda`$ alone works. With $`C = 1`$ the rounding map is a quasi-isometry.

Composites of quasi-isometries are quasi-isometries, and each one has a reverse up to bounded error, as rounding reverses the inclusion. So being quasi-isometric is an equivalence relation. By Step 2, all Cayley graphs of one group for finite generating sets are quasi-isometric: the group's large-scale shape is well defined.

### Step 4: the Svarc-Milnor lemma

The proof has four parts. The line example runs alongside: $`\mathbb{Z}`$ slides $`\mathbb{R}`$, $`x_0 = 0`$, and $`D = 0.5`$.

1. **S is finite.** Every member of $`S`$ moves a point of the closed ball of radius $`2D + 1`$ round $`x_0`$ into that ball. The ball is compact, because $`X`$ is proper, and the action is proper. On the line, $`2D + 1 = 2`$, so $`S`$ is −2, −1, 1, 2.
2. **Upper bound on displacement.** Each letter moves $`x_0`$ at most $`\mu`$. Since the group acts by isometries, a word of $`n`$ letters moves it at most $`n\mu`$, by the triangle inequality. On the line, $`\mu = 2`$.
3. **Upper bound on word length.** Take a shortest path from $`x_0`$ to $`g x_0`$, of length $`L`$. Mark points on it at most 1 apart: about $`L + 1`$ of them. Each marked point lies within $`D`$ of some orbit point $`g_i x_0`$. Neighbouring orbit points are then at most $`D + 1 + D`$ apart, so each step $`g_i^{-1} g_{i+1}`$ lies in $`S`$ or is the identity. Multiplying the steps spells $`g`$. This proves both that $`S`$ generates $`G`$ and that $`\lvert g\rvert_S \le L + 1`$.
4. **Nothing is missed.** Every point of $`X`$ is within $`D`$ of the orbit, by cocompactness.

On the line, the search gives $`\lvert n\rvert_S = \lceil \lvert n\rvert / 2 \rceil`$ (half of $`\lvert n\rvert`$, rounded up). For 7 that is 4. The two bounds read 4 ≤ 7 + 1 and 7 ≤ 2 × 4, and the code checks them for every $`n`$ from −50 to 50.

<details>
<summary>Detailed proof: the Svarc-Milnor lemma</summary>

Let $`B`$ be the closed ball of radius $`2D + 1`$ round $`x_0`$, and $`S = \{ g \ne e : d(x_0, g x_0) \le 2D + 1 \}`$. If $`s`$ is in $`S`$, then $`s x_0`$ is in $`B \cap sB`$, so $`sB`$ meets $`B`$. Since $`X`$ is proper, $`B`$ is compact, and since the action is proper, only finitely many $`g`$ make $`gB`$ meet $`B`$. So $`S`$ is finite. It is closed under undos, since $`d(x_0, s^{-1}x_0) = d(s x_0, x_0)`$.

Fix $`g`$ and let $`L = d(x_0, g x_0)`$. Take a geodesic $`\gamma`$ from $`x_0`$ to $`g x_0`$ and let $`n = \lceil L \rceil`$, or $`n = 1`$ if $`L = 0`$. Put $`p_i = \gamma(iL/n)`$ for $`i = 0, \dots, n`$, so neighbouring points are at most 1 apart. By cocompactness choose $`g_i`$ with $`d(p_i, g_i x_0) \le D`$, taking $`g_0 = e`$ and $`g_n = g`$. Then

$`\displaystyle d(x_0, g_i^{-1} g_{i+1} x_0) = d(g_i x_0, g_{i+1} x_0) \le D + 1 + D,`$

so $`s_i = g_i^{-1} g_{i+1}`$ is in $`S`$ or equals $`e`$. Now $`g = s_0 s_1 \cdots s_{n-1}`$, so $`S`$ generates $`G`$ and $`\lvert g\rvert_S \le n \le L + 1`$.

For the other side, write $`g = s_1 \cdots s_k`$ with $`k = \lvert g\rvert_S`$. Each $`s_1 \cdots s_{j-1}`$ is an isometry, so

$`\displaystyle d(x_0, g x_0) \le \sum_{j=1}^{k} d(s_1 \cdots s_{j-1} x_0,\ s_1 \cdots s_j x_0) = \sum_{j=1}^{k} d(x_0, s_j x_0) \le \mu k.`$

Finally $`d(g x_0, h x_0) = d(x_0, g^{-1}h x_0)`$, so both bounds hold for every pair, and the orbit map $`g \mapsto g x_0`$ is a quasi-isometry with $`\lambda = \max(\mu, 1)`$ and $`C = \max(1, D)`$.

</details>

### Step 5: the genus-2 surface group looks like the hyperbolic plane

Glue the sides of an octagon in the pattern $`a_1 b_1 a_1^{-1} b_1^{-1} a_2 b_2 a_2^{-1} b_2^{-1}`$ and the result is the two-holed doughnut, with $`\chi = 1 - 4 + 1 = -2`$: one vertex, four edges, one face ([Closed surfaces classified](../../17-Topology/03-Surfaces%20and%20Manifolds/02-surfaces-and-the-classification-theorem.md)). Its loop group has four generators and one rule, $`[a_1, b_1][a_2, b_2] = e`$, where $`[a, b] = a b a^{-1} b^{-1}`$ ([Presentations](../../03-Algebra/08-Groups/15-group-presentations.md)).

In $`\mathbb{H}^2`$ there is a regular octagon whose eight corners are each 45° (π/4 radians). The eight corners meet at one vertex after gluing, and add to a full turn. Its numbers:

- inradius $`r = \mathrm{arccosh}(1 + \sqrt 2) = 1.528571`$;
- circumradius $`R = 2.448452`$, found two ways: from $`\cosh R = \cot^2(\pi/8)`$ and from $`\tanh r = \tanh R \cos(\pi/8)`$;
- area $`(8 - 2)\pi - 8 \cdot \pi/4 = 4\pi = -2\pi\chi = 12.566371`$ by Gauss-Bonnet, and 12.566373 by Simpson's rule with 256 steps (12.571308 with 32).

Glued up, the octagon is the genus-2 surface with curvature −1 everywhere, with no corner left over. Its universal cover is complete, has no loops that fail to shrink, and has curvature −1. So by the Cartan-Hadamard theorem it is a plane, and with curvature −1 everywhere it is $`\mathbb{H}^2`$ (the Killing-Hopf theorem), tiled by copies of the octagon. The loop group acts on this cover as its deck transformations, the maps that shuffle the layers ([Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md)). The generators act as the **side pairings**: each one maps the octagon onto its neighbour across one side, so it moves the centre $`x_0`$ by exactly $`2r = 3.057142`$.

The action is proper, because the copies do not overlap. It is cocompact with $`D = 2.448452`$, the circumradius: balls of that radius round the centres hold the whole octagons. So Svarc-Milnor applies: the genus-2 surface group is quasi-isometric to the hyperbolic plane. The lemma's own generating set, the members that move $`x_0`$ at most $`2D + 1 = 5.896905`$, holds 8, 32, 32 and 8 members of word lengths 1 to 4, and none of length 5 (the code's "in S" column). Milnor used the same argument in 1968 for any compact manifold's loop group acting on its universal cover.

The code counts the group's members by their orbit points, since only the identity fixes $`x_0`$. Words of length 4 give 2736 members, not the 2744 reduced words: the one rule of length 8 makes 8 pairs of 4-letter words equal. So the count sees the rule: the genus-2 group is not free.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| (3, 2) in $`S_1`$ | 3 east + 2 north | **5** |
| (3, 2) in $`S_2`$ | (3 − 2) east + 2 diagonal | **3** |
| $`\lambda`$, $`S_2`$ into $`S_1`$ | (1, 1) = east, north | 2 |
| $`\lambda`$, $`S_1`$ into $`S_2`$ | (0, 1) = diagonal, west | 2 |
| check the bound | 5 ≤ 2 × 3 and 3 ≤ 2 × 5 | holds |
| $`\mathbb{Z}`$ on $`\mathbb{R}`$: $`S`$ | moves of 0 at most 2 × 0.5 + 1 | −2, −1, 1, 2 |
| length of 7 | 2 + 2 + 2 + 1 | **4** |
| octagon side pairing | $`2\,\mathrm{arccosh}(1 + \sqrt 2)`$ | **3.057142** |
| genus 2, 5 letters | longest move: 5 × 3.057142 | 15.285709 |
| genus 2, 4 letters | shortest move: across a corner, 2 × 2.448452 | 4.896905 |

The two word metrics on $`\mathbb{Z}^2`$ differ by at most a factor of 2, and in the genus-2 group every 5-letter word moves the octagon's centre between 6.783590 and 15.285709: distance and word length track each other within fixed factors.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Every integer a generator | $`\lvert 1000\rvert = 1`$ | The generating set must be finite, or the graph collapses to a point |
| $`\mathbb{Z}^2`$ on the line by $`x + m + n\sqrt 2`$ | (−99, 70): 169 letters, moves 0.005051 | The action is not proper: displacement says nothing about length |
| $`\mathbb{Z}`$ sliding the plane sideways | (0, 100) lies 100 from the orbit | The action is not cocompact: the orbit misses most of the space |
| Rounding with no additive constant | 0.499 and 0.501 go 0.002 → 1, stretch 500 | Quasi-isometry needs $`C`$; no factor alone works |

---

## Code, from first principles, and it actually runs

The code takes six independent roads, importing only basic maths:

1. word lengths in $`\mathbb{Z}^2`$ by breadth-first search in each Cayley graph, against the closed forms;
2. the stretch factor by search over 169 elements, against spelling the generators;
3. lengths on the line by search, against $`\lceil \lvert n\rvert/2 \rceil`$;
4. the octagon's circumradius by two identities, and its area by Gauss-Bonnet against Simpson's rule at two step sizes;
5. each side pairing's move, from 3 × 3 matrices on the hyperboloid model, against $`2r`$;
6. the genus-2 member count as orbit points, against a count of words.

The hyperboloid model is the sheet $`x^2 + y^2 - z^2 = -1`$, $`z > 0`$; the distance of a point from $`x_0 = (0, 0, 1)`$ is $`\mathrm{arccosh}\, z`$.

### Python

```python
# Cayley graphs and quasi-isometry -- the check behind the card.  Only math is
# imported.  Part 1 measures words in Z^2 for two generating sets, by search in
# the Cayley graph and by closed form.  Part 2 runs the Svarc-Milnor recipe for
# Z sliding along the line.  Part 3 builds the genus-2 surface group from the
# regular octagon in the hyperbolic plane and compares word length with distance.
import math

def acosh(x): return math.log(x + math.sqrt(x * x - 1.0))
def atanh(x): return 0.5 * math.log((1.0 + x) / (1.0 - x))
def cosh(x): return 0.5 * (math.exp(x) + math.exp(-x))
def yn(c): return "yes" if c else "no"

def lengths(steps, radius):              # breadth-first search from the identity
    dist = {(0,) * len(steps[0]): 0}
    front = list(dist)
    for n in range(1, radius + 1):
        new = []
        for v in front:
            for s in steps:
                w = tuple(a + b for a, b in zip(v, s))
                if w not in dist:
                    dist[w] = n
                    new.append(w)
        front = new
    return dist

def walk(word):                          # the vertices a word visits from (0, 0)
    pts = [(0, 0)]
    for a, b in word:
        pts.append((pts[-1][0] + a, pts[-1][1] + b))
    return " ".join(f"({x},{y})" for x, y in pts)

# ---- Part 1: Z^2 with S1 = (1,0), (0,1) and S2 = (1,0), (1,1) ----
S1, S2 = [(1, 0), (0, 1)], [(1, 0), (1, 1)]
d1 = lengths(S1 + [(-a, -b) for a, b in S1], 30)
d2 = lengths(S2 + [(-a, -b) for a, b in S2], 30)
cx = S2[1][0]
box = [(x, y) for x in range(-6, 7) for y in range(-6, 7)]
nz = [b for b in box if b != (0, 0)]
form1 = {(x, y): abs(x) + abs(y) for x, y in box}
form2 = {(x, y): abs(x - cx * y) + abs(y) for x, y in box}
K12, K21 = max(d1[s] for s in S2), max(d2[s] for s in S1)
r12, r21 = max(d1[b] / d2[b] for b in nz), max(d2[b] / d1[b] for b in nz)
x, y = 3, 2
print(f"Z2: (3, 2) has word length {d1[(x, y)]} for S1 and {d2[(x, y)]} for S2 "
      f"(closed forms {form1[(x, y)]} and {form2[(x, y)]})")
print(f"Z2: search equals closed form on all {len(box)} elements with |x|, |y| <= 6: "
      f"S1 {yn(all(d1[b] == form1[b] for b in box))}, S2 {yn(all(d2[b] == form2[b] for b in box))}")
print(f"Z2: longest S2 generator in S1 letters {K12}; longest S1 generator in S2 letters {K21}")
print(f"Z2: largest |g|_S1 / |g|_S2 = {r12:.1f}, at (1, 1): {d1[(1, 1)]} / {d2[(1, 1)]}; "
      f"largest |g|_S2 / |g|_S1 = {r21:.1f}, at (0, 1): {d2[(0, 1)]} / {d1[(0, 1)]}")
print(f"figure, S1 path {walk([S1[0]] * x + [S1[1]] * y)}; S2 path {walk([S2[0]] * (x - cx * y) + [S2[1]] * y)}")

# ---- Part 2: Z acting on the line by translation; the Svarc-Milnor recipe ----
D = 0.5                                  # balls of radius D round the integers cover R
S = [n for n in range(-5, 6) if n != 0 and abs(n) <= 2 * D + 1]
dz = lengths([(s,) for s in S], 40)
ok = all(dz[(n,)] == (abs(n) + 1) // 2 for n in range(-50, 51))
sm = all(dz[(n,)] <= abs(n) + 1 and abs(n) <= max(S) * dz[(n,)] for n in range(-50, 51))
print(f"Z on R: D = {D}; S = {{s : |s| <= 2D + 1, s != 0}} = {S}; mu = {max(S)}")
print(f"Z on R: search gives ceil(|n|/2) for |n| <= 50: {yn(ok)}; |7|_S = {dz[(7,)]}")
print(f"Z on R: |n|_S <= |n| + 1 and |n| <= {max(S)} |n|_S for all |n| <= 50: {yn(sm)}")

# ---- Part 3: the regular octagon with 45-degree corners, on the hyperboloid ----
r = acosh(1.0 + math.sqrt(2.0))          # inradius: centre to the middle of a side
R1 = acosh(1.0 / math.tan(math.pi / 8) ** 2)               # circumradius, road one
R2 = atanh(math.tanh(r) / math.cos(math.pi / 8))           # circumradius, road two
def simpson(n):                          # area as 8 wedges in polar coordinates
    a, h, t = -math.pi / 8, math.pi / 4 / n, math.tanh(r)
    f = lambda p: 1.0 / math.sqrt(1.0 - (t / math.cos(p)) ** 2) - 1.0
    s = f(a) + f(-a) + sum((4 if i % 2 else 2) * f(a + i * h) for i in range(1, n))
    return 8.0 * s * h / 3.0
gb = 6.0 * math.pi - 8.0 * math.pi / 4   # Gauss-Bonnet: (8 - 2) pi minus the corners
print(f"octagon: inradius {r:.12f}; circumradius {R1:.12f} and {R2:.12f}")
print(f"octagon: area by Gauss-Bonnet {gb:.12f} = -2 pi chi with chi = 1 - 4 + 1 = {1 - 4 + 1}")
print(f"octagon: area by Simpson, 32 steps {simpson(32):.12f}, 256 steps {simpson(256):.12f}")

L = [1.0, 1.0, -1.0]                     # the Lorentz form x^2 + y^2 - z^2
def mul(A, v): return [sum(A[i][k] * v[k] for k in range(3)) for i in range(3)]
def side_mirror(k):                      # reflection in the geodesic through side k
    th = math.pi * k / 4
    m = [cosh(r) * math.cos(th), cosh(r) * math.sin(th), math.sqrt(cosh(r) ** 2 - 1.0)]
    return [[(1.0 if i == j else 0.0) - 2.0 * m[i] * L[j] * m[j] for j in range(3)] for i in range(3)]
def centre_mirror(k):                    # reflection in the line through x0 and side k's middle
    c, s = math.cos(math.pi * k / 2), math.sin(math.pi * k / 2)
    return [[c, s, 0.0], [s, -c, 0.0], [0.0, 0.0, 1.0]]
gens = []
for j in (0, 1, 4, 5):                   # side j is glued to side j + 2
    A, B = side_mirror(j + 2), centre_mirror(j + 1)
    g = [[sum(A[i][k] * B[k][l] for k in range(3)) for l in range(3)] for i in range(3)]
    gens += [g, [[g[l][i] * L[i] * L[l] for l in range(3)] for i in range(3)]]
x0 = [0.0, 0.0, 1.0]
moves = [acosh(mul(g, x0)[2]) for g in gens]
print(f"octagon: each of the 8 side pairings moves x0 by {min(moves):.12f} to {max(moves):.12f}; 2 r = {2 * r:.12f}")
key = lambda v: tuple(math.floor(c * 1e4 + 0.5) for c in v)
seen, front, rows = {key(x0)}, [x0], []
for n in range(1, 6):                    # spheres in the Cayley graph, found as orbit points
    new = []
    for v in front:
        for g in gens:
            w = mul(g, v)
            if key(w) not in seen:
                seen.add(key(w))
                new.append(w)
    ds = [acosh(w[2]) for w in new]
    rows.append((n, len(new), min(ds), max(ds), sum(d <= 2 * R1 + 1 for d in ds)))
    front = new
print(f"genus 2: covering radius D = {R1:.6f}; Svarc-Milnor set S: d(x0, g x0) <= 2D + 1 = {2 * R1 + 1:.6f}")
for n, c, lo, hi, s in rows:
    print(f"genus 2: word length {n}: {c:5d} elements, distance {lo:.6f} to {hi:.6f}, "
          f"ratio {lo / n:.4f} to {hi / n:.4f}, in S {s}")
print(f"genus 2: free group on 4 letters has {8 * 7 ** 3} words of length 4; the octagon's one rule merges 8 pairs")

# ---- What breaks ----
big = lengths([(s,) for s in range(-1000, 1001) if s], 1)
n70 = 70
m70 = -math.floor(n70 * math.sqrt(2.0) + 0.5)
best = min(range(1, 101), key=lambda n: abs(-math.floor(n * math.sqrt(2.0) + 0.5) + n * math.sqrt(2.0)))
gap = min(math.hypot(n, 100.0) for n in range(-200, 201))
print(f"break 1, every integer a generator: |1000| = {big[(1000,)]}, so the graph has diameter 1")
print(f"break 2, Z2 on R by x + m + n sqrt 2 (not proper): g = ({m70}, {n70}) has word length {abs(m70) + n70} "
      f"but moves 0 by {abs(m70 + n70 * math.sqrt(2.0)):.6f}; best n <= 100 is {best}")
print(f"break 3, Z on R2 by horizontal shifts (not cocompact): (0, 100) lies {gap:.1f} from the orbit")
print(f"break 4, rounding R to Z with no additive constant: 0.499 and 0.501 go to "
      f"{math.floor(0.499 + 0.5)} and {math.floor(0.501 + 0.5)}, stretch {1 / (0.501 - 0.499):.1f}")

assert all(d1[b] == form1[b] for b in box) and all(d2[b] == form2[b] for b in box)
assert all(d1[b] <= K12 * d2[b] and d2[b] <= K21 * d1[b] for b in box) and r12 == K12 and r21 == K21
assert ok and sm and dz[(7,)] == 4
assert abs(R1 - R2) < 1e-9 and abs(simpson(256) - gb) < 1e-5 < abs(simpson(32) - gb)
assert all(abs(m - 2 * r) < 1e-9 for m in moves)
assert [c for _, c, *_ in rows[:4]] == [8, 56, 392, 8 * 7 ** 3 - 8]
assert all(hi <= n * 2 * r + 1e-9 and n <= 4 * (lo + 1) for n, _, lo, hi, _ in rows)
assert best == n70
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z2: (3, 2) has word length 5 for S1 and 3 for S2 (closed forms 5 and 3)
Z2: search equals closed form on all 169 elements with |x|, |y| <= 6: S1 yes, S2 yes
Z2: longest S2 generator in S1 letters 2; longest S1 generator in S2 letters 2
Z2: largest |g|_S1 / |g|_S2 = 2.0, at (1, 1): 2 / 1; largest |g|_S2 / |g|_S1 = 2.0, at (0, 1): 2 / 1
figure, S1 path (0,0) (1,0) (2,0) (3,0) (3,1) (3,2); S2 path (0,0) (1,0) (2,1) (3,2)
Z on R: D = 0.5; S = {s : |s| <= 2D + 1, s != 0} = [-2, -1, 1, 2]; mu = 2
Z on R: search gives ceil(|n|/2) for |n| <= 50: yes; |7|_S = 4
Z on R: |n|_S <= |n| + 1 and |n| <= 2 |n|_S for all |n| <= 50: yes
octagon: inradius 1.528570919481; circumradius 2.448452447678 and 2.448452447678
octagon: area by Gauss-Bonnet 12.566370614359 = -2 pi chi with chi = 1 - 4 + 1 = -2
octagon: area by Simpson, 32 steps 12.571308049015, 256 steps 12.566372626354
octagon: each of the 8 side pairings moves x0 by 3.057141838962 to 3.057141838962; 2 r = 3.057141838962
genus 2: covering radius D = 2.448452; Svarc-Milnor set S: d(x0, g x0) <= 2D + 1 = 5.896905
genus 2: word length 1:     8 elements, distance 3.057142 to 3.057142, ratio 3.0571 to 3.0571, in S 8
genus 2: word length 2:    56 elements, distance 4.218425 to 6.114284, ratio 2.1092 to 3.0571, in S 32
genus 2: word length 3:   392 elements, distance 4.741097 to 9.171426, ratio 1.5804 to 3.0571, in S 32
genus 2: word length 4:  2736 elements, distance 4.896905 to 12.228567, ratio 1.2242 to 3.0571, in S 8
genus 2: word length 5: 19096 elements, distance 6.783590 to 15.285709, ratio 1.3567 to 3.0571, in S 0
genus 2: free group on 4 letters has 2744 words of length 4; the octagon's one rule merges 8 pairs
break 1, every integer a generator: |1000| = 1, so the graph has diameter 1
break 2, Z2 on R by x + m + n sqrt 2 (not proper): g = (-99, 70) has word length 169 but moves 0 by 0.005051; best n <= 100 is 70
break 3, Z on R2 by horizontal shifts (not cocompact): (0, 100) lies 100.0 from the orbit
break 4, rounding R to Z with no additive constant: 0.499 and 0.501 go to 0 and 1, stretch 500.0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Cayley graphs and quasi-isometry -- the same check as the Python, in Rust.  No
// crates.  Part 1 measures words in Z^2 for two generating sets, by search in
// the Cayley graph and by closed form.  Part 2 runs the Svarc-Milnor recipe for
// Z sliding along the line.  Part 3 builds the genus-2 surface group from the
// regular octagon in the hyperbolic plane and compares word length with distance.
use std::collections::{HashMap, HashSet};
use std::f64::consts::PI;
type M3 = [[f64; 3]; 3];

fn acosh(x: f64) -> f64 { (x + (x * x - 1.0).sqrt()).ln() }
fn atanh(x: f64) -> f64 { 0.5 * ((1.0 + x) / (1.0 - x)).ln() }
fn cosh(x: f64) -> f64 { 0.5 * (x.exp() + (-x).exp()) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn lengths(steps: &[Vec<i64>], radius: i64) -> HashMap<Vec<i64>, i64> { // breadth-first search
    let mut dist = HashMap::new();
    dist.insert(vec![0; steps[0].len()], 0);
    let mut front: Vec<Vec<i64>> = dist.keys().cloned().collect();
    for n in 1..=radius {
        let mut new = Vec::new();
        for v in &front {
            for s in steps {
                let w: Vec<i64> = v.iter().zip(s).map(|(a, b)| a + b).collect();
                if !dist.contains_key(&w) { dist.insert(w.clone(), n); new.push(w); }
            }
        }
        front = new;
    }
    dist
}

fn walk(word: &[(i64, i64)]) -> String {     // the vertices a word visits from (0, 0)
    let mut p = (0, 0);
    let mut out = vec!["(0,0)".to_string()];
    for &(a, b) in word { p = (p.0 + a, p.1 + b); out.push(format!("({},{})", p.0, p.1)); }
    out.join(" ")
}

fn mul(a: &M3, v: &[f64; 3]) -> [f64; 3] {
    [0, 1, 2].map(|i| a[i][0] * v[0] + a[i][1] * v[1] + a[i][2] * v[2])
}

fn main() {
    // ---- Part 1: Z^2 with S1 = (1,0), (0,1) and S2 = (1,0), (1,1) ----
    let (s1, s2) = ([(1i64, 0i64), (0, 1)], [(1i64, 0i64), (1, 1)]);
    let pm = |s: &[(i64, i64)]| -> Vec<Vec<i64>> {
        let mut v: Vec<Vec<i64>> = s.iter().map(|&(a, b)| vec![a, b]).collect();
        v.extend(s.iter().map(|&(a, b)| vec![-a, -b]));
        v
    };
    let (d1, d2) = (lengths(&pm(&s1), 30), lengths(&pm(&s2), 30));
    let l1 = |p: (i64, i64)| d1[&vec![p.0, p.1]];
    let l2 = |p: (i64, i64)| d2[&vec![p.0, p.1]];
    let cx = s2[1].0;
    let bx: Vec<(i64, i64)> = (-6..7).flat_map(|x| (-6..7).map(move |y| (x, y))).collect();
    let nz: Vec<(i64, i64)> = bx.iter().cloned().filter(|&b| b != (0, 0)).collect();
    let f1 = |(x, y): (i64, i64)| x.abs() + y.abs();
    let f2 = |(x, y): (i64, i64)| (x - cx * y).abs() + y.abs();
    let k12 = s2.iter().map(|&s| l1(s)).max().unwrap();
    let k21 = s1.iter().map(|&s| l2(s)).max().unwrap();
    let r12 = nz.iter().map(|&b| l1(b) as f64 / l2(b) as f64).fold(0.0, f64::max);
    let r21 = nz.iter().map(|&b| l2(b) as f64 / l1(b) as f64).fold(0.0, f64::max);
    let (x, y) = (3i64, 2i64);
    let (ok1, ok2) = (bx.iter().all(|&b| l1(b) == f1(b)), bx.iter().all(|&b| l2(b) == f2(b)));
    println!("Z2: (3, 2) has word length {} for S1 and {} for S2 (closed forms {} and {})", l1((x, y)), l2((x, y)), f1((x, y)), f2((x, y)));
    println!("Z2: search equals closed form on all {} elements with |x|, |y| <= 6: S1 {}, S2 {}", bx.len(), yn(ok1), yn(ok2));
    println!("Z2: longest S2 generator in S1 letters {}; longest S1 generator in S2 letters {}", k12, k21);
    println!("Z2: largest |g|_S1 / |g|_S2 = {:.1}, at (1, 1): {} / {}; largest |g|_S2 / |g|_S1 = {:.1}, at (0, 1): {} / {}",
             r12, l1((1, 1)), l2((1, 1)), r21, l2((0, 1)), l1((0, 1)));
    let mut w1 = vec![s1[0]; x as usize]; w1.extend(vec![s1[1]; y as usize]);
    let mut w2 = vec![s2[0]; (x - cx * y) as usize]; w2.extend(vec![s2[1]; y as usize]);
    println!("figure, S1 path {}; S2 path {}", walk(&w1), walk(&w2));

    // ---- Part 2: Z acting on the line by translation; the Svarc-Milnor recipe ----
    let dd = 0.5;                            // balls of radius D round the integers cover R
    let s: Vec<i64> = (-5..6i64).filter(|&n| n != 0 && (n.abs() as f64) <= 2.0 * dd + 1.0).collect();
    let mu = *s.iter().max().unwrap();
    let dz = lengths(&s.iter().map(|&n| vec![n]).collect::<Vec<_>>(), 40);
    let lz = |n: i64| dz[&vec![n]];
    let ok = (-50..51).all(|n: i64| lz(n) == (n.abs() + 1) / 2);
    let sm = (-50..51).all(|n: i64| lz(n) <= n.abs() + 1 && n.abs() <= mu * lz(n));
    println!("Z on R: D = {}; S = {{s : |s| <= 2D + 1, s != 0}} = {:?}; mu = {}", dd, s, mu);
    println!("Z on R: search gives ceil(|n|/2) for |n| <= 50: {}; |7|_S = {}", yn(ok), lz(7));
    println!("Z on R: |n|_S <= |n| + 1 and |n| <= {} |n|_S for all |n| <= 50: {}", mu, yn(sm));

    // ---- Part 3: the regular octagon with 45-degree corners, on the hyperboloid ----
    let r = acosh(1.0 + 2f64.sqrt());        // inradius: centre to the middle of a side
    let big_r1 = acosh(1.0 / (PI / 8.0).tan().powi(2));             // circumradius, road one
    let big_r2 = atanh(r.tanh() / (PI / 8.0).cos());                // circumradius, road two
    let simpson = |n: usize| -> f64 {        // area as 8 wedges in polar coordinates
        let (a, h, t) = (-PI / 8.0, PI / 4.0 / n as f64, r.tanh());
        let f = |p: f64| 1.0 / (1.0 - (t / p.cos()).powi(2)).sqrt() - 1.0;
        let mut s = f(a) + f(-a);
        for i in 1..n { s += (if i % 2 == 1 { 4.0 } else { 2.0 }) * f(a + i as f64 * h); }
        8.0 * s * h / 3.0
    };
    let gb = 6.0 * PI - 8.0 * PI / 4.0;      // Gauss-Bonnet: (8 - 2) pi minus the corners
    println!("octagon: inradius {:.12}; circumradius {:.12} and {:.12}", r, big_r1, big_r2);
    println!("octagon: area by Gauss-Bonnet {:.12} = -2 pi chi with chi = 1 - 4 + 1 = {}", gb, 1 - 4 + 1);
    println!("octagon: area by Simpson, 32 steps {:.12}, 256 steps {:.12}", simpson(32), simpson(256));

    let lf = [1.0, 1.0, -1.0];               // the Lorentz form x^2 + y^2 - z^2
    let side_mirror = |k: f64| -> M3 {       // reflection in the geodesic through side k
        let th = PI * k / 4.0;
        let m = [cosh(r) * th.cos(), cosh(r) * th.sin(), (cosh(r).powi(2) - 1.0).sqrt()];
        [0, 1, 2].map(|i| [0, 1, 2].map(|j| (if i == j { 1.0 } else { 0.0 }) - 2.0 * m[i] * lf[j] * m[j]))
    };
    let centre_mirror = |k: f64| -> M3 {     // reflection in the line through x0 and side k's middle
        let (c, s) = ((PI * k / 2.0).cos(), (PI * k / 2.0).sin());
        [[c, s, 0.0], [s, -c, 0.0], [0.0, 0.0, 1.0]]
    };
    let mut gens: Vec<M3> = Vec::new();
    for j in [0.0, 1.0, 4.0, 5.0] {          // side j is glued to side j + 2
        let (a, b) = (side_mirror(j + 2.0), centre_mirror(j + 1.0));
        let g: M3 = [0, 1, 2].map(|i| [0, 1, 2].map(|l| a[i][0] * b[0][l] + a[i][1] * b[1][l] + a[i][2] * b[2][l]));
        gens.push(g);
        gens.push([0, 1, 2].map(|i| [0, 1, 2].map(|l| g[l][i] * lf[i] * lf[l])));
    }
    let x0 = [0.0, 0.0, 1.0];
    let moves: Vec<f64> = gens.iter().map(|g| acosh(mul(g, &x0)[2])).collect();
    let (mvlo, mvhi) = (moves.iter().cloned().fold(f64::MAX, f64::min), moves.iter().cloned().fold(0.0, f64::max));
    println!("octagon: each of the 8 side pairings moves x0 by {:.12} to {:.12}; 2 r = {:.12}", mvlo, mvhi, 2.0 * r);
    let key = |v: &[f64; 3]| -> [i64; 3] { [0, 1, 2].map(|i| (v[i] * 1e4 + 0.5).floor() as i64) };
    let mut seen: HashSet<[i64; 3]> = HashSet::from([key(&x0)]);
    let mut front = vec![x0];
    let mut rows: Vec<(usize, usize, f64, f64, usize)> = Vec::new();
    for n in 1..6 {                          // spheres in the Cayley graph, found as orbit points
        let mut new = Vec::new();
        for v in &front {
            for g in &gens {
                let w = mul(g, v);
                if seen.insert(key(&w)) { new.push(w); }
            }
        }
        let ds: Vec<f64> = new.iter().map(|w| acosh(w[2])).collect();
        let (lo, hi) = (ds.iter().cloned().fold(f64::MAX, f64::min), ds.iter().cloned().fold(0.0, f64::max));
        rows.push((n, new.len(), lo, hi, ds.iter().filter(|&&d| d <= 2.0 * big_r1 + 1.0).count()));
        front = new;
    }
    println!("genus 2: covering radius D = {:.6}; Svarc-Milnor set S: d(x0, g x0) <= 2D + 1 = {:.6}", big_r1, 2.0 * big_r1 + 1.0);
    for &(n, c, lo, hi, s) in &rows {
        println!("genus 2: word length {}: {:5} elements, distance {:.6} to {:.6}, ratio {:.4} to {:.4}, in S {}",
                 n, c, lo, hi, lo / n as f64, hi / n as f64, s);
    }
    println!("genus 2: free group on 4 letters has {} words of length 4; the octagon's one rule merges 8 pairs", 8 * 7i64.pow(3));

    // ---- What breaks ----
    let big = lengths(&(-1000..1001i64).filter(|&s| s != 0).map(|s| vec![s]).collect::<Vec<_>>(), 1);
    let (rt2, n70) = (2f64.sqrt(), 70i64);
    let m70 = -((n70 as f64 * rt2 + 0.5).floor() as i64);
    let off = |n: i64| (-((n as f64 * rt2 + 0.5).floor()) + n as f64 * rt2).abs();
    let best = (1..101i64).fold(1, |b, n| if off(n) < off(b) { n } else { b });
    let gap = (-200..201).map(|n: i64| (n as f64).hypot(100.0)).fold(f64::MAX, f64::min);
    println!("break 1, every integer a generator: |1000| = {}, so the graph has diameter 1", big[&vec![1000]]);
    println!("break 2, Z2 on R by x + m + n sqrt 2 (not proper): g = ({}, {}) has word length {} but moves 0 by {:.6}; best n <= 100 is {}",
             m70, n70, m70.abs() + n70, (m70 as f64 + n70 as f64 * rt2).abs(), best);
    println!("break 3, Z on R2 by horizontal shifts (not cocompact): (0, 100) lies {:.1} from the orbit", gap);
    println!("break 4, rounding R to Z with no additive constant: 0.499 and 0.501 go to {} and {}, stretch {:.1}",
             (0.499f64 + 0.5).floor() as i64, (0.501f64 + 0.5).floor() as i64, 1.0 / (0.501 - 0.499));

    assert!(ok1 && ok2);
    assert!(bx.iter().all(|&b| l1(b) <= k12 * l2(b) && l2(b) <= k21 * l1(b)) && r12 == k12 as f64 && r21 == k21 as f64);
    assert!(ok && sm && lz(7) == 4);
    assert!((big_r1 - big_r2).abs() < 1e-9 && (simpson(256) - gb).abs() < 1e-5 && 1e-5 < (simpson(32) - gb).abs());
    assert!(moves.iter().all(|m| (m - 2.0 * r).abs() < 1e-9));
    assert!(rows[..4].iter().map(|t| t.1 as i64).collect::<Vec<_>>() == vec![8, 56, 392, 8 * 7i64.pow(3) - 8]);
    assert!(rows.iter().all(|&(n, _, lo, hi, _)| hi <= n as f64 * 2.0 * r + 1e-9 && n as f64 <= 4.0 * (lo + 1.0)));
    assert!(best == n70);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z2: (3, 2) has word length 5 for S1 and 3 for S2 (closed forms 5 and 3)
Z2: search equals closed form on all 169 elements with |x|, |y| <= 6: S1 yes, S2 yes
Z2: longest S2 generator in S1 letters 2; longest S1 generator in S2 letters 2
Z2: largest |g|_S1 / |g|_S2 = 2.0, at (1, 1): 2 / 1; largest |g|_S2 / |g|_S1 = 2.0, at (0, 1): 2 / 1
figure, S1 path (0,0) (1,0) (2,0) (3,0) (3,1) (3,2); S2 path (0,0) (1,0) (2,1) (3,2)
Z on R: D = 0.5; S = {s : |s| <= 2D + 1, s != 0} = [-2, -1, 1, 2]; mu = 2
Z on R: search gives ceil(|n|/2) for |n| <= 50: yes; |7|_S = 4
Z on R: |n|_S <= |n| + 1 and |n| <= 2 |n|_S for all |n| <= 50: yes
octagon: inradius 1.528570919481; circumradius 2.448452447678 and 2.448452447678
octagon: area by Gauss-Bonnet 12.566370614359 = -2 pi chi with chi = 1 - 4 + 1 = -2
octagon: area by Simpson, 32 steps 12.571308049015, 256 steps 12.566372626354
octagon: each of the 8 side pairings moves x0 by 3.057141838962 to 3.057141838962; 2 r = 3.057141838962
genus 2: covering radius D = 2.448452; Svarc-Milnor set S: d(x0, g x0) <= 2D + 1 = 5.896905
genus 2: word length 1:     8 elements, distance 3.057142 to 3.057142, ratio 3.0571 to 3.0571, in S 8
genus 2: word length 2:    56 elements, distance 4.218425 to 6.114284, ratio 2.1092 to 3.0571, in S 32
genus 2: word length 3:   392 elements, distance 4.741097 to 9.171426, ratio 1.5804 to 3.0571, in S 32
genus 2: word length 4:  2736 elements, distance 4.896905 to 12.228567, ratio 1.2242 to 3.0571, in S 8
genus 2: word length 5: 19096 elements, distance 6.783590 to 15.285709, ratio 1.3567 to 3.0571, in S 0
genus 2: free group on 4 letters has 2744 words of length 4; the octagon's one rule merges 8 pairs
break 1, every integer a generator: |1000| = 1, so the graph has diameter 1
break 2, Z2 on R by x + m + n sqrt 2 (not proper): g = (-99, 70) has word length 169 but moves 0 by 0.005051; best n <= 100 is 70
break 3, Z on R2 by horizontal shifts (not cocompact): (0, 100) lies 100.0 from the orbit
break 4, rounding R to Z with no additive constant: 0.499 and 0.501 go to 0 and 1, stretch 500.0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the change-of-generators bound and the Svarc-Milnor lemma in general, and the card's word lengths exactly.

- Take finite generating sets $`S_1`$ and $`S_2`$, and $`\lambda`$ the longest spelling of a member of $`S_2`$ in $`S_1`$ letters. Then $`\lvert g\rvert_{S_1} \le \lambda\,\lvert g\rvert_{S_2}`$ for every member $`g`$.
- Take a group acting by isometries, properly and cocompactly, on a proper geodesic space $`X`$. Then the group is finitely generated, and for some finite generating set the orbit map $`g \mapsto g x_0`$ is a quasi-isometry.
- Take $`(x, y)`$ in $`\mathbb{Z}^2`$. Then its word length is $`\lvert x\rvert + \lvert y\rvert`$ for $`S_1`$, and $`\lvert x - y\rvert + \lvert y\rvert`$ for $`S_2`$.
- Take (3, 2) in $`\mathbb{Z}^2`$. Then its word length is 5 for $`S_1`$ and 3 for $`S_2`$, and the stretch factor is 2 both ways.
- Take the integers sliding the line, with $`S`$ = −2, −1, 1, 2. Then the member 7 has word length 4.

The bounds with $`\mu`$, the genus-2 octagon and the What breaks cases are left to the Python and Rust checks.

```lean
-- Cayley graphs and quasi-isometry: a group acting by isometries, properly and cocompactly, on a proper geodesic space is finitely generated and quasi-isometric to that space, and changing finite generators changes word length by at most a fixed factor.
import Mathlib.Geometry.Group.WordMetric
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.Tactic.FinCases

open Pointwise

/-- A metric space is geodesic when any two points `x`, `y` are joined by a path whose length is
their distance: a copy of the segment `[0, d(x, y)]` that keeps every distance. -/
def IsGeodesicSpace (X : Type*) [MetricSpace X] : Prop :=
  ∀ x y : X, ∃ γ : ℝ → X, γ 0 = x ∧ γ (dist x y) = y ∧
    ∀ s ∈ Set.Icc 0 (dist x y), ∀ t ∈ Set.Icc 0 (dist x y), dist (γ s) (γ t) = |s - t|

/-- A map `f` between spaces with distances `dα` and `dβ` is a quasi-isometry when for some
`λ ≥ 1` and `C ≥ 0` it changes every distance by at most the factor `λ`, up to the error `C`,
and every point of the target lies within `C` of the image. -/
def IsQuasiIsometry {α β : Type*} (dα : α → α → ℝ) (dβ : β → β → ℝ) (f : α → β) : Prop :=
  ∃ lam : ℝ, 1 ≤ lam ∧ ∃ C : ℝ, 0 ≤ C ∧
    (∀ a a' : α, dα a a' / lam - C ≤ dβ (f a) (f a') ∧ dβ (f a) (f a') ≤ lam * dα a a' + C) ∧
    ∀ b : β, ∃ a : α, dβ b (f a) ≤ C

/-- A lower bound on word length: any `f` that is `0` at `1` and grows by at most one per letter. -/
lemma Group.Generators.le_wordLength_of {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (f : G → ℕ) (h1 : f 1 = 0)
    (hstep : ∀ (i : ι) (b : Bool) (p : G), f (cond b (P.val i) (P.val i)⁻¹ * p) ≤ f p + 1)
    (g : G) : f g ≤ P.wordLength g := by
  obtain ⟨l, hl, rfl⟩ := P.exists_isGeodesic g
  rw [hl.eq]
  clear hl
  induction l with
  | nil => simp [h1]
  | cons a l ih =>
    obtain ⟨i, b⟩ := a
    rw [Group.Generators.wordProd_cons]
    simpa using (hstep i b _).trans (Nat.add_le_add_right ih 1)

lemma Group.Generators.wordLength_val_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (i : ι) : P.wordLength (P.val i) ≤ 1 :=
  (P.wordLength_le_iff _).2 ⟨[(i, true)], by simp, by simp⟩

lemma Group.Generators.wordLength_pow_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (a : G) (m : ℕ) : P.wordLength (a ^ m) ≤ m * P.wordLength a := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ, Nat.succ_mul]
    exact (P.wordLength_mul_le _ _).trans (Nat.add_le_add_right ih _)

lemma Group.Generators.wordLength_zpow_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (a : G) (n : ℤ) : P.wordLength (a ^ n) ≤ n.natAbs * P.wordLength a := by
  cases n with
  | ofNat m => simpa using P.wordLength_pow_le a m
  | negSucc m =>
    rw [zpow_negSucc, Group.Generators.wordLength_inv]
    exact P.wordLength_pow_le a (m + 1)

lemma Group.Generators.wordLength_val_zpow_le {G ι : Type*} [Group G]
    (P : Group.Generators G ι) (i : ι) (n : ℤ) : P.wordLength (P.val i ^ n) ≤ n.natAbs :=
  (P.wordLength_zpow_le _ n).trans
    (by simpa using Nat.mul_le_mul_left n.natAbs (P.wordLength_val_le i))

/-- An upper bound on distance moved: each letter moves `x₀` by at most `M`. -/
lemma Group.Generators.dist_smul_le {G ι X : Type*} [Group G] [MetricSpace X] [MulAction G X]
    [IsIsometricSMul G X] (P : Group.Generators G ι) (x₀ : X) (M : ℝ)
    (hM : ∀ i, dist x₀ (P.val i • x₀) ≤ M) (g : G) :
    dist x₀ (g • x₀) ≤ M * P.wordLength g := by
  obtain ⟨l, hl, rfl⟩ := P.exists_isGeodesic g
  rw [hl.eq]
  clear hl
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨i, b⟩ := a
    rw [Group.Generators.wordProd_cons, mul_smul]
    have hc : dist x₀ (cond b (P.val i) (P.val i)⁻¹ • x₀) ≤ M := by
      cases b
      · simp only [Bool.cond_false]
        calc dist x₀ ((P.val i)⁻¹ • x₀) = dist (P.val i • x₀) x₀ := by
              rw [← dist_smul (P.val i), smul_inv_smul]
          _ ≤ M := by rw [dist_comm]; exact hM i
      · simpa using hM i
    calc dist x₀ (cond b (P.val i) (P.val i)⁻¹ • P.wordProd l • x₀)
        ≤ dist x₀ (cond b (P.val i) (P.val i)⁻¹ • x₀)
          + dist (cond b (P.val i) (P.val i)⁻¹ • x₀)
            (cond b (P.val i) (P.val i)⁻¹ • P.wordProd l • x₀) := dist_triangle _ _ _
      _ = dist x₀ (cond b (P.val i) (P.val i)⁻¹ • x₀) + dist x₀ (P.wordProd l • x₀) := by
          rw [dist_smul]
      _ ≤ M + M * (l.length : ℝ) := add_le_add hc ih
      _ = M * (((i, b) :: l).length : ℕ) := by rw [List.length_cons]; push_cast; ring

/-- The chain step of Svarc-Milnor: in a geodesic space covered by `D`-balls round the orbit,
an orbit point `h x₀` near a point `y` at distance at most `k` from `x₀` is a product of at most
`k + 1` elements that move `x₀` by at most `2D + 1`. -/
lemma svarc_chain {G X : Type*} [Group G] [MetricSpace X] (hX : IsGeodesicSpace X)
    [MulAction G X] [IsIsometricSMul G X] (x₀ : X) (D : ℝ)
    (hcover : ∀ x : X, ∃ g : G, dist x (g • x₀) ≤ D) (k : ℕ) :
    ∀ y : X, dist x₀ y ≤ k → ∀ h : G, dist y (h • x₀) ≤ D →
      ∃ l : List G, (∀ s ∈ l, dist x₀ (s • x₀) ≤ 2 * D + 1) ∧ l.prod = h ∧ l.length ≤ k + 1 := by
  have hD : 0 ≤ D := by
    obtain ⟨g, hg⟩ := hcover x₀
    exact (dist_nonneg).trans hg
  induction k with
  | zero =>
    intro y hy h hh
    refine ⟨[h], ?_, by simp, by simp⟩
    intro s hs
    rw [List.mem_singleton] at hs
    subst hs
    have := dist_triangle x₀ y (s • x₀)
    push_cast at hy
    linarith
  | succ k ih =>
    intro y hy h hh
    obtain ⟨γ, hγ0, hγL, hγ⟩ := hX x₀ y
    by_cases hyk : dist x₀ y ≤ k
    · obtain ⟨l, hl, hprod, hlen⟩ := ih y hyk h hh
      exact ⟨l, hl, hprod, by omega⟩
    push Not at hyk
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have hkmem : (k : ℝ) ∈ Set.Icc 0 (dist x₀ y) := ⟨hk0, hyk.le⟩
    have h0mem : (0 : ℝ) ∈ Set.Icc 0 (dist x₀ y) := ⟨le_rfl, dist_nonneg⟩
    have hLmem : dist x₀ y ∈ Set.Icc 0 (dist x₀ y) := ⟨dist_nonneg, le_rfl⟩
    set z := γ k with hz
    have hxz : dist x₀ z = k := by
      rw [← hγ0, hγ 0 h0mem k hkmem]; simp [abs_of_nonneg hk0]
    have hzy : dist z y ≤ 1 := by
      have := hγ k hkmem (dist x₀ y) hLmem
      rw [hγL] at this
      rw [this, abs_sub_comm, abs_of_nonneg (by linarith)]
      push_cast at hy
      linarith
    obtain ⟨h', hh'⟩ := hcover z
    obtain ⟨l, hl, hprod, hlen⟩ := ih z hxz.le h' hh'
    refine ⟨l ++ [h'⁻¹ * h], ?_, by simp [hprod], by simp; omega⟩
    intro s hs
    rw [List.mem_append, List.mem_singleton] at hs
    rcases hs with hs | rfl
    · exact hl s hs
    · rw [← dist_smul h', smul_smul, mul_inv_cancel_left]
      have h1 := dist_triangle (h' • x₀) z y
      have h2 := dist_triangle (h' • x₀) y (h • x₀)
      rw [dist_comm] at hh'
      linarith

/-- Word length of a product of generator values: a product of `l.length` elements, each of
word length at most `1`, has word length at most `l.length`. -/
lemma Group.Generators.wordLength_prod_le {G ι : Type*} [Group G] (P : Group.Generators G ι)
    (l : List G) (hl : ∀ s ∈ l, P.wordLength s ≤ 1) : P.wordLength l.prod ≤ l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.prod_cons, List.length_cons]
    have ha := hl a (by simp)
    have := ih (fun s hs => hl s (by simp [hs]))
    exact (P.wordLength_mul_le _ _).trans (by omega)

/-- The Svarc-Milnor lemma. Let a group `G` act by isometries on a proper geodesic space `X`.
If the action is proper (for every compact set `K`, only finitely many `g` make `g K` meet `K`)
and cocompact (closed balls of radius `D` round the orbit points `g x₀` cover `X`), then `G` is
finitely generated, and for a finite generating set the orbit map `g ↦ g x₀` is a
quasi-isometry from `G` with its word metric `d(g, h) = |g⁻¹ h|` to `X`. -/
theorem svarc_milnor {G X : Type*} [Group G] [MetricSpace X] [ProperSpace X]
    (hX : IsGeodesicSpace X) [MulAction G X] [IsIsometricSMul G X]
    (hproper : ∀ K : Set X, IsCompact K → {g : G | ((g • K) ∩ K).Nonempty}.Finite)
    (x₀ : X) (D : ℝ) (hcover : ∀ x : X, ∃ g : G, dist x (g • x₀) ≤ D) :
    Group.FG G ∧ ∃ (n : ℕ) (P : Group.Generators G (Fin n)),
      IsQuasiIsometry (fun g h : G => (P.wordLength (g⁻¹ * h) : ℝ)) dist (fun g : G => g • x₀) := by
  have hD : 0 ≤ D := by
    obtain ⟨g, hg⟩ := hcover x₀
    exact dist_nonneg.trans hg
  let S : Set G := {s | dist x₀ (s • x₀) ≤ 2 * D + 1}
  have hSfin : S.Finite := by
    refine (hproper (Metric.closedBall x₀ (2 * D + 1)) (isCompact_closedBall _ _)).subset ?_
    intro s hs
    refine ⟨s • x₀, Set.smul_mem_smul_set (Metric.mem_closedBall_self (by linarith)), ?_⟩
    rw [Metric.mem_closedBall, dist_comm]
    exact hs
  have hchain : ∀ g : G, ∃ l : List G, (∀ s ∈ l, s ∈ S) ∧ l.prod = g ∧
      (l.length : ℝ) ≤ dist x₀ (g • x₀) + 2 := by
    intro g
    obtain ⟨l, hl, hprod, hlen⟩ := svarc_chain hX x₀ D hcover ⌈dist x₀ (g • x₀)⌉₊ (g • x₀)
      (Nat.le_ceil _) g (by simp [hD])
    refine ⟨l, hl, hprod, ?_⟩
    have h1 : (l.length : ℝ) ≤ (⌈dist x₀ (g • x₀)⌉₊ : ℝ) + 1 := by exact_mod_cast hlen
    have h2 := Nat.ceil_lt_add_one (dist_nonneg (x := x₀) (y := g • x₀))
    linarith
  have hcl : Subgroup.closure S = ⊤ := by
    rw [eq_top_iff]
    intro g _
    obtain ⟨l, hl, rfl, -⟩ := hchain g
    exact list_prod_mem (fun s hs => Subgroup.subset_closure (hl s hs))
  let _ : Fintype S := hSfin.fintype
  let P := (Group.Generators.ofSet hcl).reindex (Fintype.equivFin S).symm.surjective
  have hPval : ∀ i, dist x₀ (P.val i • x₀) ≤ 2 * D + 1 :=
    fun i => ((Fintype.equivFin S).symm i).2
  have hPS : ∀ s ∈ S, P.wordLength s ≤ 1 := by
    intro s hs
    have : P.val (Fintype.equivFin S ⟨s, hs⟩) = s := by simp [P]
    rw [← this]
    exact P.wordLength_val_le _
  refine ⟨P.fg, Fintype.card S, P, 2 * D + 1, by linarith, D + 2, by linarith, ?_, ?_⟩
  · intro a b
    have e : dist (a • x₀) (b • x₀) = dist x₀ ((a⁻¹ * b) • x₀) := by
      rw [← dist_smul a⁻¹, inv_smul_smul, smul_smul]
    simp only [e]
    constructor
    · obtain ⟨l, hl, hprod, hlen⟩ := hchain (a⁻¹ * b)
      have h1 : (P.wordLength (a⁻¹ * b) : ℝ) ≤ l.length := by
        rw [← hprod]
        exact_mod_cast P.wordLength_prod_le l (fun s hs => hPS s (hl s hs))
      have hw : (0 : ℝ) ≤ P.wordLength (a⁻¹ * b) := Nat.cast_nonneg _
      have : (P.wordLength (a⁻¹ * b) : ℝ) / (2 * D + 1) ≤ P.wordLength (a⁻¹ * b) :=
        div_le_self hw (by linarith)
      linarith
    · have := P.dist_smul_le x₀ (2 * D + 1) hPval (a⁻¹ * b)
      linarith
  · intro x
    obtain ⟨g, hg⟩ := hcover x
    exact ⟨g, by linarith⟩

/-- Changing generators changes word length by a bounded factor: for finite generating sets
`S₁` and `S₂`, with `λ` the longest spelling of a member of `S₂` in letters of `S₁`,
every `g` has `|g|_{S₁} ≤ λ |g|_{S₂}`. -/
theorem wordLength_le_mul_of_change_generators {G ι₁ ι₂ : Type*} [Group G] [Finite ι₁]
    [Fintype ι₂] (P₁ : Group.Generators G ι₁) (P₂ : Group.Generators G ι₂) (g : G) :
    P₁.wordLength g ≤ (Finset.univ.sup fun i => P₁.wordLength (P₂.val i)) * P₂.wordLength g := by
  set M := Finset.univ.sup fun i => P₁.wordLength (P₂.val i) with hM
  obtain ⟨l, hl, rfl⟩ := P₂.exists_isGeodesic g
  rw [hl.eq]
  clear hl
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨i, b⟩ := a
    rw [Group.Generators.wordProd_cons, List.length_cons, Nat.mul_succ]
    have hi : P₁.wordLength (P₂.val i) ≤ M :=
      Finset.le_sup (f := fun i => P₁.wordLength (P₂.val i)) (Finset.mem_univ i)
    have hc : P₁.wordLength (cond b (P₂.val i) (P₂.val i)⁻¹) ≤ M := by
      cases b <;> simpa using hi
    exact (P₁.wordLength_mul_le _ _).trans (by omega)

/-- `ℤ²` (written multiplicatively) with the generators `(1, 0)` and `(0, 1)`. -/
def zzS₁ : Group.Generators (Multiplicative (ℤ × ℤ)) (Fin 2) where
  val := ![Multiplicative.ofAdd (1, 0), Multiplicative.ofAdd (0, 1)]
  closure_eq_top := by
    rw [eq_top_iff]
    intro g _
    have hg : g = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) ^ (Multiplicative.toAdd g).1 *
        Multiplicative.ofAdd ((0 : ℤ), (1 : ℤ)) ^ (Multiplicative.toAdd g).2 := by
      apply Multiplicative.toAdd.injective
      ext <;> simp
    rw [hg]
    exact Subgroup.mul_mem _
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 0)) _)
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 1)) _)

/-- `ℤ²` (written multiplicatively) with the generators `(1, 0)` and `(1, 1)`. -/
def zzS₂ : Group.Generators (Multiplicative (ℤ × ℤ)) (Fin 2) where
  val := ![Multiplicative.ofAdd (1, 0), Multiplicative.ofAdd (1, 1)]
  closure_eq_top := by
    rw [eq_top_iff]
    intro g _
    have hg : g = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) ^
          ((Multiplicative.toAdd g).1 - (Multiplicative.toAdd g).2) *
        Multiplicative.ofAdd ((1 : ℤ), (1 : ℤ)) ^ (Multiplicative.toAdd g).2 := by
      apply Multiplicative.toAdd.injective
      ext <;> simp
    rw [hg]
    exact Subgroup.mul_mem _
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 0)) _)
      (Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 1)) _)

/-- `ℤ` (written multiplicatively) with the Svarc-Milnor generators of the line: the moves
`1` and `2` (with their undos `-1` and `-2`). -/
def zLine : Group.Generators (Multiplicative ℤ) (Fin 2) where
  val := ![Multiplicative.ofAdd 1, Multiplicative.ofAdd 2]
  closure_eq_top := by
    rw [eq_top_iff]
    intro g _
    have hg : g = Multiplicative.ofAdd (1 : ℤ) ^ Multiplicative.toAdd g := by
      apply Multiplicative.toAdd.injective
      simp
    rw [hg]
    exact Subgroup.zpow_mem _ (Subgroup.subset_closure (Set.mem_range_self 0)) _

/-- Word length in `ℤ²`: `(x, y)` has length `|x| + |y|` for the generators `(1, 0)`, `(0, 1)`,
and `|x - y| + |y|` for the generators `(1, 0)`, `(1, 1)`. -/
theorem zz_wordLength (x y : ℤ) :
    zzS₁.wordLength (Multiplicative.ofAdd (x, y)) = x.natAbs + y.natAbs ∧
      zzS₂.wordLength (Multiplicative.ofAdd (x, y)) = (x - y).natAbs + y.natAbs := by
  have e1 : Multiplicative.ofAdd (x, y) = zzS₁.val 0 ^ x * zzS₁.val 1 ^ y := by
    apply Multiplicative.toAdd.injective
    ext <;> simp [zzS₁]
  have e2 : Multiplicative.ofAdd (x, y) = zzS₂.val 0 ^ (x - y) * zzS₂.val 1 ^ y := by
    apply Multiplicative.toAdd.injective
    ext <;> simp [zzS₂]
  constructor
  · apply le_antisymm
    · rw [e1]
      have := zzS₁.wordLength_mul_le (zzS₁.val 0 ^ x) (zzS₁.val 1 ^ y)
      have := zzS₁.wordLength_val_zpow_le 0 x
      have := zzS₁.wordLength_val_zpow_le 1 y
      omega
    · have := zzS₁.le_wordLength_of
        (fun p => (Multiplicative.toAdd p).1.natAbs + (Multiplicative.toAdd p).2.natAbs)
        (by simp) (by intro i b p; fin_cases i <;> cases b <;> simp [zzS₁] <;> omega)
        (Multiplicative.ofAdd (x, y))
      simpa using this
  · apply le_antisymm
    · rw [e2]
      have := zzS₂.wordLength_mul_le (zzS₂.val 0 ^ (x - y)) (zzS₂.val 1 ^ y)
      have := zzS₂.wordLength_val_zpow_le 0 (x - y)
      have := zzS₂.wordLength_val_zpow_le 1 y
      omega
    · have := zzS₂.le_wordLength_of
        (fun p => ((Multiplicative.toAdd p).1 - (Multiplicative.toAdd p).2).natAbs +
          (Multiplicative.toAdd p).2.natAbs)
        (by simp) (by intro i b p; fin_cases i <;> cases b <;> simp [zzS₂] <;> omega)
        (Multiplicative.ofAdd (x, y))
      simpa using this

-- (3, 2) has word length 5 for (1, 0), (0, 1).
example : zzS₁.wordLength (Multiplicative.ofAdd ((3 : ℤ), (2 : ℤ))) = 5 := by
  rw [(zz_wordLength 3 2).1]
  rfl
-- (3, 2) has word length 3 for (1, 0), (1, 1).
example : zzS₂.wordLength (Multiplicative.ofAdd ((3 : ℤ), (2 : ℤ))) = 3 := by
  rw [(zz_wordLength 3 2).2]
  rfl
-- The stretch factor is 2 both ways.
example : (Finset.univ.sup fun i => zzS₁.wordLength (zzS₂.val i)) = 2 := by
  have h0 : zzS₁.wordLength (zzS₂.val 0) = 1 := by
    rw [show zzS₂.val 0 = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) from rfl, (zz_wordLength 1 0).1]
    rfl
  have h1 : zzS₁.wordLength (zzS₂.val 1) = 2 := by
    rw [show zzS₂.val 1 = Multiplicative.ofAdd ((1 : ℤ), (1 : ℤ)) from rfl, (zz_wordLength 1 1).1]
    rfl
  apply le_antisymm
  · apply Finset.sup_le
    intro i _
    fin_cases i
    · simp [h0]
    · simp [h1]
  · exact h1.ge.trans <|
      Finset.le_sup (f := fun i => zzS₁.wordLength (zzS₂.val i)) (Finset.mem_univ 1)
example : (Finset.univ.sup fun i => zzS₂.wordLength (zzS₁.val i)) = 2 := by
  have h0 : zzS₂.wordLength (zzS₁.val 0) = 1 := by
    rw [show zzS₁.val 0 = Multiplicative.ofAdd ((1 : ℤ), (0 : ℤ)) from rfl, (zz_wordLength 1 0).2]
    rfl
  have h1 : zzS₂.wordLength (zzS₁.val 1) = 2 := by
    rw [show zzS₁.val 1 = Multiplicative.ofAdd ((0 : ℤ), (1 : ℤ)) from rfl, (zz_wordLength 0 1).2]
    rfl
  apply le_antisymm
  · apply Finset.sup_le
    intro i _
    fin_cases i
    · simp [h0]
    · simp [h1]
  · exact h1.ge.trans <|
      Finset.le_sup (f := fun i => zzS₂.wordLength (zzS₁.val i)) (Finset.mem_univ 1)
-- The bound holds at (3, 2): 5 ≤ 2 × 3 and 3 ≤ 2 × 5.
example : (5 : ℕ) ≤ 2 * 3 ∧ (3 : ℕ) ≤ 2 * 5 := by decide
-- ℤ on the line with S = {-2, -1, 1, 2}: the element 7 has word length 4.
example : zLine.wordLength (Multiplicative.ofAdd (7 : ℤ)) = 4 := by
  apply le_antisymm
  · have e : Multiplicative.ofAdd (7 : ℤ) = zLine.val 1 ^ (3 : ℤ) * zLine.val 0 ^ (1 : ℤ) := by
      apply Multiplicative.toAdd.injective
      simp [zLine]
    rw [e]
    have := zLine.wordLength_mul_le (zLine.val 1 ^ (3 : ℤ)) (zLine.val 0 ^ (1 : ℤ))
    have := zLine.wordLength_val_zpow_le 1 3
    have := zLine.wordLength_val_zpow_le 0 1
    simp only [Int.reduceAbs] at *
    omega
  · have := zLine.le_wordLength_of (fun p => ((Multiplicative.toAdd p).natAbs + 1) / 2)
      (by simp) (by intro i b p; fin_cases i <;> cases b <;> simp [zLine] <;> omega)
      (Multiplicative.ofAdd (7 : ℤ))
    simpa using this

#print axioms Group.Generators.le_wordLength_of
#print axioms Group.Generators.wordLength_val_le
#print axioms Group.Generators.wordLength_pow_le
#print axioms Group.Generators.wordLength_zpow_le
#print axioms Group.Generators.wordLength_val_zpow_le
#print axioms Group.Generators.dist_smul_le
#print axioms svarc_chain
#print axioms Group.Generators.wordLength_prod_le
#print axioms svarc_milnor
#print axioms wordLength_le_mul_of_change_generators
#print axioms zz_wordLength
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'Group.Generators.le_wordLength_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'Group.Generators.wordLength_val_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Group.Generators.wordLength_pow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Group.Generators.wordLength_zpow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Group.Generators.wordLength_val_zpow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Group.Generators.dist_smul_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'svarc_chain' depends on axioms: [propext, Classical.choice, Quot.sound]
'Group.Generators.wordLength_prod_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'svarc_milnor' depends on axioms: [propext, Classical.choice, Quot.sound]
'wordLength_le_mul_of_change_generators' depends on axioms: [propext, Classical.choice, Quot.sound]
'zz_wordLength' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first:** what happens to (3, 2) if the diagonal runs north-west? Set `S2` to `[(1, 0), (-1, 1)]` (in Rust, `s2`). Answer: (3, 2) now takes 7 letters, but both stretch factors stay 2, so the large-scale shape is unchanged.
> - **Guess first:** what does a bigger covering radius do on the line? Set `D = 1.0` (in Rust, `dd`). Answer: $`S`$ becomes −3 to 3 without 0, $`\lvert 7\rvert_S`$ drops to 3, and the formula $`\lceil \lvert n\rvert/2 \rceil`$ stops matching, so the third assert stops the run. The Svarc-Milnor bounds still hold.
> - **Guess first:** how many genus-2 members have 6 letters? Change `range(1, 6)` to `range(1, 7)` in the sphere loop (in Rust, `1..6` to `1..7`). Answer: 133288, moving $`x_0`$ between 7.561987 and 18.342851.
> - **Guess first:** what if each side is glued to the side three along? Change `side_mirror(j + 2)` to `side_mirror(j + 3)` (in Rust, `j + 2.0` to `j + 3.0`). Answer: the gluing no longer matches the surface, and an assert stops the run.

---

## The usual mistake

> [!warning]
> **Treating word length as a property of the group alone.** It depends on the generating set: (3, 2) has length 5 for one set and 3 for another. Only facts that survive a bounded stretch, such as "grows like the plane" or "looks like $`\mathbb{H}^2`$", belong to the group.
>
> - **Dropping the additive constant.** Rounding the line to the integers stretches 0.499 and 0.501 by a factor of 500; only $`C`$ rescues it.
> - **Forgetting the undos.** In $`\mathbb{Z}`$ with generator 1, the element −3 has no word at all unless the undo −1 is allowed; with it, the length is 3.
> - **Checking only one direction.** $`\lvert g\rvert_{S_1} \le 2\,\lvert g\rvert_{S_2}`$ alone does not make the metrics equivalent; the bound $`\lvert g\rvert_{S_2} \le 2\,\lvert g\rvert_{S_1}`$ is needed too.
> - **Skipping properness.** $`\mathbb{Z}^2`$ acting by $`x + m + n\sqrt 2`$ covers the line, yet (−99, 70) moves 0 by 0.005051 after 169 letters.

---

## Where you meet it in real life

- **Puzzle solvers.** A Rubik's Cube's positions form a finite group generated by the face turns. A computer search, published in 2014, proved the hardest position needs twenty moves when a half turn counts as one. Counting it as two quarter turns changes lengths by at most a factor of 2.
- **Grid path planning.** Robot and game maps let a cell step to four or to eight neighbours: two Cayley graphs of $`\mathbb{Z}^2`$, whose path costs stay within a factor of 2.
- **Crystals.** The translations of a crystal form a copy of $`\mathbb{Z}^3`$ acting on space properly and cocompactly. By Svarc-Milnor, the crystal's lattice has the large-scale shape of ordinary three-dimensional space.
- **Hyperbolic tilings.** The *Circle Limit* woodcuts tile the Poincaré disc with copies of one shape, moved by a group. The tiles shrink toward the rim in the drawing but are all the same size in hyperbolic distance, as the octagons are here.

> **Say it back**
> A finite list of moves turns a group into a graph, the Cayley graph, and the fewest moves to reach a member is its word length. Changing the moves changes every length by at most a fixed factor, so the group's large-scale shape is well defined. A quasi-isometry compares shapes up to a factor and an additive error, so the integers and the real line count as the same. The Svarc-Milnor lemma says a group acting by isometries, properly and cocompactly, on a proper geodesic space has that space's large-scale shape. So the genus-2 surface group looks like the hyperbolic plane.

---

## What this builds on

- [Length and geodesic spaces](01-geodesic-and-length-spaces.md): the shortest paths that the Svarc-Milnor proof walks along.
- [Presentations](../../03-Algebra/08-Groups/15-group-presentations.md): groups given by generators and rules, and words in the generators.
- [Nielsen-Schreier](../../17-Topology/04-Homotopy/10-nielsen-schreier-and-covers-of-graphs.md): coset graphs as covers of the figure eight. A group with two generators has as its Cayley graph the coset graph of the words that spell the identity, such as the square grid for $`\mathbb{Z}^2`$; only the free group's own Cayley graph, a tree, is the universal cover.
- [Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md): the loop group acting on the universal cover, the action Svarc-Milnor needs.
- [Closed surfaces classified](../../17-Topology/03-Surfaces%20and%20Manifolds/02-surfaces-and-the-classification-theorem.md): the octagon with its gluing word, and $`\chi = -2`$ for genus 2.
- [Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md): the hyperbolic plane $`\mathbb{H}^2`$ and its distance.
- [Hopf-Rinow](../05-Riemannian%20Geometry/10-hopf-rinow-and-completeness.md): a complete surface is a proper geodesic space, so $`\mathbb{H}^2`$ meets the lemma's conditions.

## Where this goes next

- [The word problem](05-word-problem-and-dehn-functions.md): deciding whether a word in the generators spells the identity, and how the area of a loop in the Cayley graph measures the difficulty.
- [Hyperbolic groups](06-hyperbolic-groups-and-thin-triangles.md): groups whose Cayley graphs have thin triangles, a property quasi-isometries keep; the genus-2 group is one.
- [Growth of groups](07-growth-of-groups.md): how fast balls in the Cayley graph grow, polynomially for $`\mathbb{Z}^2`$ and exponentially for the genus-2 group, so the two are not quasi-isometric.
- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): the modular group SL(2, Z) built by gluing two finite groups, and its action on a tree.
- [Bass-Serre theory](10-bass-serre-trees.md): groups acting on trees, where Svarc-Milnor makes the group look like the tree.
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): discrete groups of motions of $`\mathbb{H}^2`$, such as the genus-2 group here, and the area of a region that one copy of the group's tile fills.

This card shows that a group has a large-scale shape, but leaves open which properties of a group that shape actually determines.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Löh, Clara. *Geometric Group Theory: An Introduction.* Universitext, Springer, 2017. [doi:10.1007/978-3-319-72254-2](https://doi.org/10.1007/978-3-319-72254-2). Cayley graphs, quasi-isometry and the Svarc-Milnor lemma, chapters 3 to 5.
- Bridson, Martin R., and André Haefliger. *Metric Spaces of Non-Positive Curvature.* Grundlehren 319, Springer, 1999. [doi:10.1007/978-3-662-12494-9](https://doi.org/10.1007/978-3-662-12494-9). Part I, chapter 8: quasi-isometries and the proof given here.
- Milnor, J. "A note on curvature and fundamental group." *Journal of Differential Geometry* 2 (1968), 1–7. [doi:10.4310/jdg/1214501132](https://doi.org/10.4310/jdg/1214501132). The lemma applied to the loop group of a compact manifold acting on its universal cover.
- Rokicki, Tomas, Herbert Kociemba, Morley Davidson and John Dethridge. "The Diameter of the Rubik's Cube Group Is Twenty." *SIAM Review* 56 (2014). [doi:10.1137/140973499](https://doi.org/10.1137/140973499). The Cayley-graph diameter quoted in real life.
