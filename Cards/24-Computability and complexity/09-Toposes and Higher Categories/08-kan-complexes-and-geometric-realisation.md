# Kan complexes: simplicial sets in which every horn can be filled, the combinatorial model of a space

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Kan complexes

---

## General Overview

A one-bit memory register holds 0 or 1. Two instruction sets act on it.

- **Register A** has *keep* (leave the bit alone) and *wipe* (set it to 0). Wipe then anything is wipe. These are the numbers 1 and 0 under multiplication: the monoid ({0, 1}, ×). A **monoid** is a set with an associative way of combining and a do-nothing element.
- **Register B** has *keep* and *flip* (swap 0 and 1). Flip twice is keep. These are 0 and 1 under addition with wrap-round: the group Z/2. A **group** is a monoid in which every element can be undone.

Ask one question of each. An instruction f has run. The overall effect wanted is h. Is there an instruction g to run next so that "f, then g" does h?

On register B the answer is always yes, and g is unique: g = h − f, with wrap-round. On register A, with f = wipe and h = keep, the answer is no. The bit is gone, and no instruction brings it back.

Record every run of instructions as a shape: a vertex for each moment, an edge for each instruction, a triangle for each "f, then g" with its composite. Those shapes form a **simplicial set** (points, edges, triangles and higher **simplices**, glued along their faces), called the **nerve** of the instruction set.

The question above is a **horn**: a triangle with two sides given and the third missing. A **filler** is a triangle that completes it. A simplicial set in which every horn, in every dimension, has a filler is a **Kan complex**. Register B's nerve is one. Register A's is not, and one unfillable horn, like the one above, is already enough to show it.

**A Kan complex is a simplicial set in which every horn (a simplex with one face missing) can be completed; the nerve of a category is one exactly when every arrow can be undone, and Kan complexes are, up to homotopy, the same thing as spaces.**

**What kind of fact this is:** horn and Kan complex are definitions. "The nerve is Kan exactly for groupoids", "the singular simplicial set of a space is Kan" and the adjunction between realisation and the singular set are theorems proved on this card in Why it works, the last two in outline. That the adjunction matches Kan complexes with spaces up to homotopy is a theorem stated without proof, with named sources (Quillen, 1967; Goerss and Jardine, Chapter I).

### The picture: the horn register A cannot fill

```mermaid
flowchart LR
    V0(("vertex 0")) -->|"f = wipe"| V1(("vertex 1"))
    V0 -->|"h = keep"| V2(("vertex 2"))
    V1 -.->|"g = ? none exists"| V2
```

Schematic. The two solid edges are the horn Λ²₀: the triangle's two sides that meet at vertex 0. A filler is a third edge g with "f, then g" equal to h, together with the triangle that records that equation.

---

## The formula

Notation first, in words. A **simplicial set** $`X`$ is a list of sets $`X_0, X_1, X_2, \dots`$ of points, edges, triangles and higher **simplices**, with **face maps** $`d_i`$ that send an n-simplex to the (n − 1)-simplex opposite its vertex i, and **degeneracies** that repeat a vertex, squashing an n-simplex flat into an (n + 1)-simplex ([Simplicial sets](07-simplicial-sets-and-nerves.md)). $`\Delta^n`$ is the standard n-simplex, the simplicial set with vertices 0 to n; a map $`\Delta^n \to X`$ is the same as one n-simplex of $`X`$. [Simplicial sets](07-simplicial-sets-and-nerves.md) writes it $`\Delta[n]`$, and writes register B's group Z/2 as $`C_2`$.

The **nerve** $`N(\mathcal{C})`$ of a category $`\mathcal{C}`$ has as n-simplices the chains of n arrows that can be composed in a row. For a one-object category, that is a run of n instructions. The faces drop the first arrow, drop the last, or compose two neighbours.

The **horn** $`\Lambda^n_k`$ is $`\Delta^n`$ with its interior and its k-th face removed: all faces but the one opposite vertex k. A map $`\tau : \Lambda^n_k \to X`$ is a list of n faces, one for each $`i \ne k`$, that agree where they meet. A horn is **inner** when $`0 < k < n`$, else **outer**.

$`X`$ is a **Kan complex** when every horn has a filler:

```math
\text{for all } n \ge 1,\ 0 \le k \le n,\ \tau : \Lambda^n_k \to X \ \text{ there is } \sigma : \Delta^n \to X \ \text{ with } \sigma\vert_{\Lambda^n_k} = \tau
```

**Read it aloud:** whenever all faces of a simplex but one are present and agree, some simplex of $`X`$ has exactly those faces. Here $`\sigma\vert_{\Lambda^n_k}`$ is $`\sigma`$ restricted to the horn: its faces other than face k.

The card's theorem about nerves:

```math
N(\mathcal{C}) \text{ is a Kan complex} \iff \text{every arrow of } \mathcal{C} \text{ has an inverse}
```

**Read it aloud:** a category's runs of arrows fill every horn exactly when the category is a groupoid.

For a space $`Y`$, the **singular simplicial set** $`\mathrm{Sing}\, Y`$ has as n-simplices all continuous maps from the solid n-simplex into $`Y`$. The **geometric realisation** $`\lvert X\rvert`$ glues one solid n-simplex for each n-simplex of $`X`$, along the faces. Below, $`\mathbf{Top}`$ is spaces with continuous maps, $`\mathbf{sSet}`$ is simplicial sets with simplicial maps (maps that respect faces and degeneracies), and $`\mathrm{Hom}`$ is the set of maps between two objects. The two constructions form an adjoint pair ([Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md)):

```math
\mathrm{Hom}_{\mathbf{Top}}(\lvert X\rvert, Y) \cong \mathrm{Hom}_{\mathbf{sSet}}(X, \mathrm{Sing}\, Y)
```

**Read it aloud:** a continuous map out of the glued-up space is the same thing as a simplicial map into the space's singular simplices.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$, $`X_n`$ | a simplicial set; its n-simplices | runs of n instructions | — |
| $`d_i`$ | face map: leave out vertex i | $`d_1`$ of (wipe, keep) is wipe | — |
| $`\Delta^n`$ | the standard n-simplex, $`\Delta[n]`$ on Simplicial sets | a triangle for n = 2 | — |
| $`\Lambda^n_k`$, $`\tau`$ | horn: all faces but face k; a map of a horn into $`X`$ | the edges f and h at vertex 0 | — |
| $`n`$, $`k`$ | the dimension; the missing face | 2 and 0 | from n = 4 every horn of a nerve fills |
| $`\sigma`$ | a filler: an n-simplex with the horn's faces | the pair (f, g) | — |
| $`\mathcal{C}`$, $`N(\mathcal{C})`$, $`\mathrm{id}_x`$ | a category; its nerve; the do-nothing arrow at object x | ({0, 1}, ×) or Z/2 ($`C_2`$ on Simplicial sets) | — |
| $`f`$, $`g`$, $`h`$; $`a_{ij}`$ | the edges 0 → 1, 1 → 2 and 0 → 2 of a triangle; the composite arrow from vertex i to vertex j | wipe, none, keep | — |
| $`Y`$, $`\mathrm{Sing}\, Y`$ | a space; its continuous simplices | the solid triangle | — |
| $`\lvert X\rvert`$; $`\mathrm{Hom}`$ | geometric realisation; the set of maps between two objects | $`\lvert N(0 < 1 < 2)\rvert`$ is a solid triangle | more simplices: more cells |
| $`r`$, $`p`$, $`q`$, $`s`$; $`t_0`$, $`t_1`$, $`t_2`$ | the retraction onto a horn; the point it projects from; a point moved; how far it moves; a point's weights on the corners | $`p = (-1, 1, 1)`$, $`q = (0.2, 0.5, 0.3)`$, $`s = 3/7`$ | — |
| $`\pi_n`$ | the n-th homotopy group | $`\pi_1 \lvert N(\mathbb{Z}/2)\rvert = \mathbb{Z}/2`$ | — |

### When it holds

- **Every horn, outer ones included.** Register A fills all 68 of its inner horns up to dimension 4, yet it is no groupoid. Asking only for inner horns gives a different, weaker notion: a quasi-category.
- **A filler, not a unique filler.** The Kan condition asks only for existence. Register B's fillers are unique, but for a space such as an interval, $`\mathrm{Sing}\, Y`$ has infinitely many for each horn.
- **Matching with spaces is up to homotopy.** $`\mathrm{Sing}\, \lvert X\rvert`$ is far larger than $`X`$: it has uncountably many edges even when $`X`$ is one edge. The two match only after homotopy is taken into account.
- **The homotopy groups need the Kan condition.** In a simplicial set that is not Kan, "joined by an edge" need not even be symmetric. In the nerve of 0 < 1 < 2 there is an edge 0 → 1 and none 1 → 0.

---

## Why it works

### Step 0: a horn is an equation with one unknown

In a nerve, a 2-simplex is a pair (f, g) of arrows, and its three faces are f, g and the composite "f, then g". The horn at the middle vertex gives f and g and asks for the composite: composition always provides it. The horn at vertex 0 gives f and h and asks for g with "f, then g" = h. The horn at vertex 2 gives g and h and asks for f.

The middle horn is multiplication. The outer horns are division. Division is possible exactly when arrows can be undone.

### Step 1: a Kan nerve forces inverses

Take any arrow $`f : x \to y`$. Fill the horn at vertex 0 with edges f and $`\mathrm{id}_x`$ (the do-nothing arrow at x). The filler's third edge is a g with "f, then g" = $`\mathrm{id}_x`$: a left inverse.

Fill the horn at vertex 2 with edges f (as 1 → 2) and $`\mathrm{id}_y`$. That gives an e with "e, then f" = $`\mathrm{id}_y`$: a right inverse. A left and a right inverse agree, since $`g = g \circ (f \circ e) = (g \circ f) \circ e = e`$. So f is invertible.

Register A's unfillable horn is exactly this horn with f = wipe: wipe has no left inverse.

### Step 2: a groupoid fills horns in dimensions 1 and 2

A 1-horn is one vertex x, filled by the identity at x. The 2-horns are filled by formulas:

- inner, $`k = 1`$: $`h = g \circ f`$;
- outer, $`k = 0`$: $`g = h \circ f^{-1}`$;
- outer, $`k = 2`$: $`f = g^{-1} \circ h`$.

On register B, flip is its own inverse, so the $`k = 0`$ filler is $`g = h - f`$ with wrap-round. The code checks this formula against the brute-force search on all 4 horns.

### Step 3: in dimension 3, the missing triangle commutes

A 3-simplex of a nerve is a chain $`x_0 \to x_1 \to x_2 \to x_3`$. Write $`a_{ij}`$ for its composite arrow from $`x_i`$ to $`x_j`$. A horn $`\Lambda^3_k`$ contains all six edges and three of the four triangles. It fills exactly when the fourth triangle also commutes.

For $`k = 1`$ or $`k = 2`$ this follows from composition alone, in any category. For $`k = 0`$ and $`k = 3`$ it needs one cancellation, which needs an inverse.

<details>
<summary>Detailed proof: the missing triangle of an outer 3-horn commutes in a groupoid</summary>

Take $`k = 0`$. The missing face is the triangle on vertices 1, 2, 3, so the claim is $`a_{23} \circ a_{12} = a_{13}`$. The three given triangles say:

$`\displaystyle a_{12} \circ a_{01} = a_{02}, \qquad a_{23} \circ a_{02} = a_{03}, \qquad a_{13} \circ a_{01} = a_{03}.`$

Then

$`\displaystyle a_{23} \circ a_{12} \circ a_{01} = a_{23} \circ a_{02} = a_{03} = a_{13} \circ a_{01}.`$

Compose on the right with $`a_{01}^{-1}`$ and the claim follows.

For $`k = 3`$ the missing triangle is 0, 1, 2. The given faces give $`a_{23} \circ (a_{12} \circ a_{01}) = a_{13} \circ a_{01} = a_{03} = a_{23} \circ a_{02}`$, and composing on the left with $`a_{23}^{-1}`$ gives $`a_{12} \circ a_{01} = a_{02}`$.

For $`k = 1`$ the missing triangle is 0, 2, 3, and $`a_{23} \circ a_{02} = a_{23} \circ a_{12} \circ a_{01} = a_{13} \circ a_{01} = a_{03}`$ uses no inverse. The case $`k = 2`$ is the mirror image.

</details>

The code sees the failure: register A has 12 horns at $`k = 0`$ in dimension 3, and 4 of them have no filler.

### Step 4: from dimension 4 up, every horn of every nerve fills

A simplex of a nerve is fixed by its edges, and any set of edges whose triangles all commute is a simplex. A horn $`\Lambda^n_k`$ with $`n \ge 4`$ already contains every triangle. A triangle on vertices a, b, c lies in face j for any j outside a, b, c, and with at least 5 vertices there are two such j, so one of them is not k.

So the horn's triangles all commute and its unique filler exists, in any category. The code confirms it in dimension 4: register A has 16 horns at each of the five values of k, and every one fills. Steps 1 to 4 together prove the theorem: a nerve is Kan exactly when its category is a groupoid.

### Step 5: the singular simplicial set of any space is Kan

A horn in $`\mathrm{Sing}\, Y`$ is a continuous map from the geometric horn (the union of the faces through vertex k) into $`Y`$. It extends to the whole solid simplex if there is a **retraction** $`r`$: a continuous map from the simplex onto the horn that fixes every point of the horn. Then the filler is "first $`r`$, then the horn's map".

The retraction is a straight-line projection. For the triangle and the horn at vertex 0, write a point as weights $`(t_0, t_1, t_2)`$ on the three corners, summing to 1. Take the point $`p = (-1, 1, 1)`$, outside the triangle beyond the missing face. Push each point q away from p in a straight line until it hits the horn:

```math
r(q) = q + s\,(q - p), \qquad s = \min\!\left( \frac{t_1}{1 - t_1},\ \frac{t_2}{1 - t_2} \right)
```

**Read it aloud:** slide q directly away from p by the smallest amount that brings one of its weights $`t_1`$ or $`t_2`$ down to 0.

For $`q = (0.2, 0.5, 0.3)`$, $`s = \min(1, 3/7) = 3/7`$, about 0.4286, so $`r(q) = (5/7, 2/7, 0)`$, about (0.7143, 0.2857, 0.0000): a point on the edge from vertex 0 to vertex 1.

<p align="center"><img src="../figures/kan-complexes-and-geometric-realisation.svg" alt="A triangle with corners v0, v1, v2. The two thick edges from v0 are the horn; the dashed edge from v1 to v2 is the missing face. A red ray from the outside point p, beyond the missing face, passes through the point q inside the triangle and lands at r(q) on the bottom edge." width="420"></p>

Drawn to scale: v0 (60.0, 300.0), v1 (360.0, 300.0), v2 (210.0, 40.2), p (510.0, 40.2), q (255.0, 222.1) and r(q) (145.7, 300.0). The code checks 66 grid points: all land on the horn, and the horn's own points do not move. The same projection works in every dimension, so $`\mathrm{Sing}\, Y`$ is a Kan complex for every space Y.

### Step 6: realisation and the singular set are adjoint

A continuous map $`\lvert X\rvert \to Y`$ is a continuous map on each glued solid simplex, agreeing along the faces. So it is a choice, for each n-simplex of $`X`$, of an n-simplex of $`\mathrm{Sing}\, Y`$, compatible with faces and degeneracies (realisation squashes each degenerate simplex onto the smaller one it repeats). That is a simplicial map $`X \to \mathrm{Sing}\, Y`$. The correspondence is one for one and is not disturbed by relabelling, which is the adjunction.

Realisation keeps only the non-degenerate simplices: those whose chain holds no identity arrow. The nerve of 0 < 1 < 2 has 3, 6 and 10 simplices in dimensions 0, 1 and 2, but only 3, 3 and 1 non-degenerate ones. So its realisation is one solid triangle, with Euler characteristic (vertices minus edges plus triangles) 3 − 3 + 1 = 1.

### Step 7: Kan complexes are spaces, up to homotopy (stated)

For a Kan complex $`X`$ with a vertex x, Kan defined homotopy groups $`\pi_n(X, x)`$ directly from simplices. The Kan condition is what makes "these two simplices are homotopic" an equivalence relation. These groups agree with the homotopy groups $`\pi_n(\lvert X\rvert, x)`$ of the realisation ([Higher homotopy groups](../../17-Topology/07-Higher%20Homotopy%20and%20Mapping%20Spaces/02-higher-homotopy-groups-and-fibrations.md)).

The full statement has two halves.

1. For every simplicial set $`X`$, the map $`X \to \mathrm{Sing}\, \lvert X\rvert`$ is a weak equivalence: after realisation it matches all homotopy groups.
2. For every space $`Y`$, the map $`\lvert \mathrm{Sing}\, Y\rvert \to Y`$ is a weak equivalence.

So realisation and the singular set match Kan complexes with spaces once homotopy is the notion of sameness. Quillen (1967) phrased this as an equivalence of model categories. Goerss and Jardine, Chapter I, give the long proof. The slogan "spaces are infinity-groupoids" is called the **homotopy hypothesis**.

The nerve of a group realises to its classifying space (a space whose loops, up to homotopy, form that group). For register B, $`\lvert N(\mathbb{Z}/2)\rvert`$ is infinite-dimensional real projective space: $`\pi_1 = \mathbb{Z}/2`$, and $`\pi_n = 0`$ for $`n \ge 2`$. This is stated, not computed here.

---

## Worked numbers, by hand

The 2-horns at vertex 0 for both registers. Each horn gives f (0 → 1) and h (0 → 2) and asks for g with "f, then g" = h.

| Step | Arithmetic | Value |
| --- | --- | --- |
| A: f = keep, h = keep | keep then g = keep | g = keep |
| A: f = wipe, h = keep | wipe then anything = wipe | **no filler** |
| A: f = keep, h = wipe | keep then g = wipe | g = wipe |
| A: f = wipe, h = wipe | wipe then anything = wipe | g = keep or wipe: 2 fillers |
| B: all four (f, h) | g = h − f, wrap-round | 1 filler each |
| B: horns in dimension n | one per n-simplex: $`2^n`$ | 4, 8, 16 for n = 2, 3, 4 |
| A, dimension 3, k = 0 | horns found by search | 12, of which **4 unfilled** |
| A, dimension 4 | every triangle is already in the horn | 16 at each k, all filled |
| monoids on 3 elements with unit 0 | search all 81 tables (3 choices in 4 cells) | 11 monoids, 1 group |
| Kan test against group test | horn search to dimension 3 | **agree on 11 of 11** |

Register A fails on one horn: wipe followed by anything is never keep. On all 11 three-element monoids, horn search and inverse search agree.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Testing only inner horns | register A passes all 68 | inner horns are composition; only outer horns need inverses |
| Reading a filler as unique | horn (wipe, wipe) has 2 fillers | the Kan condition asks for existence only |
| Treating the nerve of 0 < 1 < 2 as Kan | 4 outer 2-horns unfilled at k = 0, and 4 at k = 2 | an order has no arrow back from 1 to 0 |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code builds a nerve from a category's table, finds every horn up to dimension 4 by brute force, and counts fillers. Three roads meet: the horn search, a direct hunt for inverse arrows (on both registers and all 11 three-element monoids), and a count, since a group's horns must equal its simplices, $`2^n`$. The retraction is checked on a grid and against the exact values $`s = 3/7`$ and $`5/7`$.

### Python

```python
# Kan complexes and geometric realisation -- the check behind the card.  Nothing
# is imported.  A small category is a list of arrows (source, target) and a rule
# for composing them.  Its nerve is built simplex by simplex, every horn is
# found by brute force, and that Kan test is set against the groupoid test.

def cat_from_monoid(names, mul):          # one object, 0; mul[g][f] is "f, then g"
    return [(0, 0)] * len(names), (lambda g, f: mul[g][f]), [0]

def simplices(cat, nmax):                 # an n-simplex: start object, n arrows in a row
    arrows, comp, objs = cat
    xs = [[(x, ()) for x in objs]]
    for n in range(1, nmax + 1):
        xs.append([(x0, a + (b,)) for x0, a in xs[-1] for b in range(len(arrows))
                   if arrows[b][0] == (arrows[a[-1]][1] if a else x0)])
    return xs

def face(cat, s, i):                      # d_i: leave out vertex i
    arrows, comp, objs = cat
    x0, a = s
    if i == 0: return (arrows[a[0]][1], a[1:])
    if i == len(a): return (x0, a[:-1])
    return (x0, a[:i - 1] + (comp(a[i], a[i - 1]),) + a[i + 1:])

def horns(cat, xs, n, k):                 # every horn: compatible faces, all but face k
    idx = [i for i in range(n + 1) if i != k]
    found = [()]
    for i in idx:                         # build the tuple one face at a time
        found = [t + (y,) for t in found for y in xs[n - 1]
                 if all(face(cat, y, p) == face(cat, t[q], i - 1) for q, p in enumerate(idx[:len(t)]))]
    fill = {}
    for s in xs[n]:
        key = tuple(face(cat, s, i) for i in idx)
        fill.setdefault(key, []).append(s)
    return [(h, fill.get(h, [])) for h in found]

def report(name, cat, nmax):
    xs = simplices(cat, nmax)
    arrows, comp, objs = cat
    ident = {x: next(f for f in range(len(arrows)) if arrows[f] == (x, x)
                     and all(comp(f, g) == g for g in range(len(arrows)) if arrows[g][1] == x)) for x in objs}
    grpd = all(any(arrows[g] == (arrows[f][1], arrows[f][0]) and comp(g, f) == ident[arrows[f][0]]
                   and comp(f, g) == ident[arrows[f][1]] for g in range(len(arrows))) for f in range(len(arrows)))
    table, kan, inner = {}, True, True
    for n in range(1, nmax + 1):
        rows = [horns(cat, xs, n, k) for k in range(n + 1)]
        table[n] = rows
        bad = [sum(1 for h, f in r if not f) for r in rows]
        kan = kan and not any(bad)
        inner = inner and not any(bad[1:n])
        if name: print(f"  dim {n}: horns by k {[len(r) for r in rows]}, unfillable {bad}, "
                       f"fillers of one horn {min(len(f) for r in rows for h, f in r)} to "
                       f"{max(len(f) for r in rows for h, f in r)}")
    return xs, table, kan, inner, grpd

def yn(c): return "yes" if c else "no"

KEEP_WIPE = cat_from_monoid(["keep", "wipe"], [[0, 1], [1, 1]])     # keep = 1, wipe = 0 in ({0, 1}, x)
KEEP_FLIP = cat_from_monoid(["keep", "flip"], [[0, 1], [1, 0]])     # Z/2: keep = 0, flip = 1
results = {}
for name, cat, words in [("A, keep and wipe = the monoid ({0, 1}, x)", KEEP_WIPE, ["keep", "wipe"]),
                         ("B, keep and flip = the group Z/2", KEEP_FLIP, ["keep", "flip"])]:
    print(f"bit register {name}")
    xs, table, kan, inner, grpd = report(name, cat, 4)
    results[words[1]] = (xs, table, kan, inner, grpd)
    print(f"  groupoid by inverse search: {yn(grpd)}; Kan by horn search to dim 4: {yn(kan)}; "
          f"every inner horn fills: {yn(inner)}")
    line = []
    for (y1, y2), fl in table[2][0]:      # horn at k = 0: y2 = f (0 to 1), y1 = h (0 to 2)
        line.append(f"({words[y2[1][0]]}, {words[y1[1][0]]}) -> [{', '.join(words[s[1][1]] for s in fl)}]")
    print("  horns at k = 0 as (f, h), fillers g: " + "; ".join(line))

xs, table, _, _, _ = results["flip"]
unique = all(len(f) == 1 for n in table if n > 1 for r in table[n] for h, f in r)
counted = all(len(r) == len(xs[n]) == 2 ** n for n in table if n > 1 for r in table[n])
formula = all(f[0][1][1] == (y1[1][0] - y2[1][0]) % 2 for (y1, y2), f in table[2][0])
print(f"Z/2, dims 2 to 4: every horn has exactly one filler: {yn(unique)}; horns of each kind = n-simplices = 2^n: "
      f"{yn(counted)}; filler g = h - f by formula: {yn(formula)}")

monoids, agree, groups = 0, 0, 0          # every monoid on {0, 1, 2} with 0 as the unit
for cells in range(81):
    m = [[0, 1, 2], [1, 0, 0], [2, 0, 0]]
    m[1][1], m[1][2], m[2][1], m[2][2] = cells % 3, cells // 3 % 3, cells // 9 % 3, cells // 27
    if all(m[m[a][b]][c] == m[a][m[b][c]] for a in range(3) for b in range(3) for c in range(3)):
        _, _, kan, _, grpd = report("", cat_from_monoid(["e", "a", "b"], m), 3)
        monoids, agree, groups = monoids + 1, agree + (kan == grpd), groups + grpd
print(f"monoids on {{0, 1, 2}} with unit 0, among {3 ** 4} tables: {monoids}; groups among them: {groups}; "
      f"Kan to dim 3 exactly when a group: {agree} of {monoids}")

ORDER = [(i, j) for i in range(3) for j in range(3) if i <= j]      # the poset 0 < 1 < 2
POSET = (ORDER, lambda g, f: ORDER.index((ORDER[f][0], ORDER[g][1])), [0, 1, 2])
print("nerve of 0 < 1 < 2")
pxs, ptab, pkan, _, pgrpd = report("poset", POSET, 3)
counts = [len(x) for x in pxs[:3]]
nondeg = [sum(1 for x0, a in pxs[n] if all(ORDER[b][0] != ORDER[b][1] for b in a)) for n in range(3)]
print(f"  simplices in dims 0, 1, 2: {counts}; non-degenerate: {nondeg}; Euler characteristic "
      f"{nondeg[0] - nondeg[1] + nondeg[2]}; Kan: {yn(pkan)}; edge 0 -> 1: {yn((0, 1) in ORDER)}, "
      f"edge 1 -> 0: {yn((1, 0) in ORDER)}")

def ratios(t):                            # s is the smaller of t1 / (1 - t1) and t2 / (1 - t2)
    return [t[i] / (1 - t[i]) if t[i] < 1 else 0 for i in (1, 2)]
def retract(t):                           # project from p = (-1, 1, 1), past the missing face
    s = min(ratios(t))
    return (t[0] + s * (t[0] + 1), t[1] + s * (t[1] - 1), t[2] + s * (t[2] - 1))
grid = [(i / 10, j / 10, (10 - i - j) / 10) for i in range(11) for j in range(11 - i)]
lands = all(min(r[1], r[2]) < 1e-12 and r[0] > -1e-12 and abs(sum(r) - 1) < 1e-12 for r in map(retract, grid))
fixed = all(max(abs(a - b) for a, b in zip(retract(t), t)) < 1e-12 for t in grid if min(t[1], t[2]) == 0)
Q = (0.2, 0.5, 0.3)
rq, rs = retract(Q), ratios(Q)
print(f"retraction of the triangle onto the horn at vertex 0: {len(grid)} grid points, all land on the horn: "
      f"{yn(lands)}; horn points fixed: {yn(fixed)}")
print(f"  q = ({Q[0]:.1f}, {Q[1]:.1f}, {Q[2]:.1f}), s = min({rs[0]:.4f}, {rs[1]:.4f}) = {min(rs):.4f}, "
      f"goes to ({rq[0]:.4f}, {rq[1]:.4f}, {rq[2]:.4f})")
V = [(60.0, 300.0), (360.0, 300.0), (210.0, 300.0 - 300.0 * 0.8660254037844386)]
def pt(t): return f"({sum(c * v[0] for c, v in zip(t, V)):.1f}, {sum(c * v[1] for c, v in zip(t, V)):.1f})"
print(f"figure, v0 {pt((1, 0, 0))} v1 {pt((0, 1, 0))} v2 {pt((0, 0, 1))} p {pt((-1, 1, 1))} "
      f"q {pt(Q)} r(q) {pt(rq)}")
_, wtab, wkan, winner, _ = results["wipe"]
outer = [sum(1 for h, f in r if not f) for r in (ptab[2][0], ptab[2][2])]
ins = [len(r) for n in wtab for r in wtab[n][1:n]]
print(f"mistake 1, inner horns only: keep and wipe fills all {sum(ins)} inner horns to dim 4, yet wipe has no inverse")
print(f"mistake 2, filler read as unique: horn (wipe, wipe) has {len(wtab[2][0][3][1])} fillers")
print(f"mistake 3, nerve of 0 < 1 < 2 read as Kan: outer 2-horns with no filler, k = 0: {outer[0]}, k = 2: {outer[1]}")
assert agree == monoids == 11 and groups == 1                # horn search = inverse search
assert not wkan and winner and results["flip"][2] and results["flip"][4] and sum(ins) == 68
assert all(f for r in wtab[4] for h, f in r) and all(f for r in ptab[3] for h, f in r)   # 4-horns of a nerve fill
assert all(f for h, f in ptab[2][1]) and all(f for h, f in wtab[2][1])                 # inner 2-horns: composition
assert [[len(f) for h, f in r] for r in wtab[2][:1]] == [[1, 0, 1, 2]]         # only (wipe, keep) fails
assert unique and counted and formula                                         # Z/2: 2^n horns, one filler each
assert counts == [3, 6, 10] and nondeg == [3, 3, 1] and not pkan and not pgrpd and outer == [4, 4]
assert lands and fixed and abs(min(rs) - 3 / 7) < 1e-12 and abs(rq[0] - 5 / 7) < 1e-12 and abs(rq[1] - 2 / 7) < 1e-12
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
bit register A, keep and wipe = the monoid ({0, 1}, x)
  dim 1: horns by k [1, 1], unfillable [0, 0], fillers of one horn 2 to 2
  dim 2: horns by k [4, 4, 4], unfillable [1, 0, 1], fillers of one horn 0 to 2
  dim 3: horns by k [12, 8, 8, 12], unfillable [4, 0, 0, 4], fillers of one horn 0 to 1
  dim 4: horns by k [16, 16, 16, 16, 16], unfillable [0, 0, 0, 0, 0], fillers of one horn 1 to 1
  groupoid by inverse search: no; Kan by horn search to dim 4: no; every inner horn fills: yes
  horns at k = 0 as (f, h), fillers g: (keep, keep) -> [keep]; (wipe, keep) -> []; (keep, wipe) -> [wipe]; (wipe, wipe) -> [keep, wipe]
bit register B, keep and flip = the group Z/2
  dim 1: horns by k [1, 1], unfillable [0, 0], fillers of one horn 2 to 2
  dim 2: horns by k [4, 4, 4], unfillable [0, 0, 0], fillers of one horn 1 to 1
  dim 3: horns by k [8, 8, 8, 8], unfillable [0, 0, 0, 0], fillers of one horn 1 to 1
  dim 4: horns by k [16, 16, 16, 16, 16], unfillable [0, 0, 0, 0, 0], fillers of one horn 1 to 1
  groupoid by inverse search: yes; Kan by horn search to dim 4: yes; every inner horn fills: yes
  horns at k = 0 as (f, h), fillers g: (keep, keep) -> [keep]; (flip, keep) -> [flip]; (keep, flip) -> [flip]; (flip, flip) -> [keep]
Z/2, dims 2 to 4: every horn has exactly one filler: yes; horns of each kind = n-simplices = 2^n: yes; filler g = h - f by formula: yes
monoids on {0, 1, 2} with unit 0, among 81 tables: 11; groups among them: 1; Kan to dim 3 exactly when a group: 11 of 11
nerve of 0 < 1 < 2
  dim 1: horns by k [3, 3], unfillable [0, 0], fillers of one horn 1 to 3
  dim 2: horns by k [14, 10, 14], unfillable [4, 0, 4], fillers of one horn 0 to 1
  dim 3: horns by k [15, 15, 15, 15], unfillable [0, 0, 0, 0], fillers of one horn 1 to 1
  simplices in dims 0, 1, 2: [3, 6, 10]; non-degenerate: [3, 3, 1]; Euler characteristic 1; Kan: no; edge 0 -> 1: yes, edge 1 -> 0: no
retraction of the triangle onto the horn at vertex 0: 66 grid points, all land on the horn: yes; horn points fixed: yes
  q = (0.2, 0.5, 0.3), s = min(1.0000, 0.4286) = 0.4286, goes to (0.7143, 0.2857, 0.0000)
figure, v0 (60.0, 300.0) v1 (360.0, 300.0) v2 (210.0, 40.2) p (510.0, 40.2) q (255.0, 222.1) r(q) (145.7, 300.0)
mistake 1, inner horns only: keep and wipe fills all 68 inner horns to dim 4, yet wipe has no inverse
mistake 2, filler read as unique: horn (wipe, wipe) has 2 fillers
mistake 3, nerve of 0 < 1 < 2 read as Kan: outer 2-horns with no filler, k = 0: 4, k = 2: 4
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Kan complexes and geometric realisation -- the same check as the Python, in
// Rust.  No crates.  A small category is a list of arrows (source, target) and a
// rule for composing them.  Its nerve is built simplex by simplex, every horn is
// found by brute force, and that Kan test is set against the groupoid test.
type Simplex = (usize, Vec<usize>);                  // start object, n arrows in a row
type Horn = (Vec<Simplex>, Vec<Simplex>);            // the given faces, and every filler
struct Cat { arrows: Vec<(usize, usize)>, comp: Box<dyn Fn(usize, usize) -> usize>, objs: Vec<usize> }

fn monoid(mul: Vec<Vec<usize>>) -> Cat {             // one object, 0; mul[g][f] is "f, then g"
    Cat { arrows: vec![(0, 0); mul.len()], comp: Box::new(move |g, f| mul[g][f]), objs: vec![0] }
}
fn simplices(c: &Cat, nmax: usize) -> Vec<Vec<Simplex>> {
    let mut xs: Vec<Vec<Simplex>> = vec![c.objs.iter().map(|&x| (x, vec![])).collect()];
    for _ in 1..=nmax {
        let mut next = Vec::new();
        for (x0, a) in xs.last().unwrap() {
            let end = if a.is_empty() { *x0 } else { c.arrows[a[a.len() - 1]].1 };
            for b in 0..c.arrows.len() {
                if c.arrows[b].0 == end { let mut v = a.clone(); v.push(b); next.push((*x0, v)); }
            }
        }
        xs.push(next);
    }
    xs
}
fn face(c: &Cat, s: &Simplex, i: usize) -> Simplex {  // d_i: leave out vertex i
    let (x0, a) = s;
    if i == 0 { return (c.arrows[a[0]].1, a[1..].to_vec()); }
    if i == a.len() { return (*x0, a[..a.len() - 1].to_vec()); }
    let mut v = a[..i - 1].to_vec();
    v.push((c.comp)(a[i], a[i - 1]));
    v.extend_from_slice(&a[i + 1..]);
    (*x0, v)
}
fn horns(c: &Cat, xs: &[Vec<Simplex>], n: usize, k: usize) -> Vec<Horn> {
    let idx: Vec<usize> = (0..=n).filter(|&i| i != k).collect();
    let mut found: Vec<Vec<Simplex>> = vec![vec![]];
    for &i in &idx {                                 // build the tuple one face at a time
        let mut next = Vec::new();
        for t in &found { for y in &xs[n - 1] {
            if (0..t.len()).all(|q| face(c, y, idx[q]) == face(c, &t[q], i - 1)) {
                let mut u = t.clone(); u.push(y.clone()); next.push(u);
            }
        } }
        found = next;
    }
    found.into_iter().map(|h| {
        let fl = xs[n].iter().filter(|s| idx.iter().zip(&h).all(|(&i, y)| face(c, s, i) == *y)).cloned().collect();
        (h, fl)
    }).collect()
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
struct Rep { xs: Vec<Vec<Simplex>>, table: Vec<Vec<Vec<Horn>>>, kan: bool, inner: bool, grpd: bool }
fn report(talk: bool, c: &Cat, nmax: usize) -> Rep {
    let xs = simplices(c, nmax);
    let m = c.arrows.len();
    let ident = |x: usize| (0..m).find(|&f| c.arrows[f] == (x, x)
        && (0..m).filter(|&g| c.arrows[g].1 == x).all(|g| (c.comp)(f, g) == g)).unwrap();
    let grpd = (0..m).all(|f| (0..m).any(|g| c.arrows[g] == (c.arrows[f].1, c.arrows[f].0)
        && (c.comp)(g, f) == ident(c.arrows[f].0) && (c.comp)(f, g) == ident(c.arrows[f].1)));
    let (mut table, mut kan, mut inner) = (vec![vec![]], true, true);
    for n in 1..=nmax {
        let rows: Vec<Vec<Horn>> = (0..=n).map(|k| horns(c, &xs, n, k)).collect();
        let bad: Vec<usize> = rows.iter().map(|r| r.iter().filter(|h| h.1.is_empty()).count()).collect();
        kan = kan && bad.iter().all(|&b| b == 0);
        inner = inner && bad[1..n].iter().all(|&b| b == 0);
        let sizes: Vec<usize> = rows.iter().flatten().map(|h| h.1.len()).collect();
        if talk { println!("  dim {}: horns by k {:?}, unfillable {:?}, fillers of one horn {} to {}", n,
            rows.iter().map(|r| r.len()).collect::<Vec<_>>(), bad, sizes.iter().min().unwrap(), sizes.iter().max().unwrap()); }
        table.push(rows);
    }
    Rep { xs, table, kan, inner, grpd }
}
fn main() {
    let mut reps = Vec::new();
    for (name, mul, words) in [("A, keep and wipe = the monoid ({0, 1}, x)", vec![vec![0, 1], vec![1, 1]], ["keep", "wipe"]),
                               ("B, keep and flip = the group Z/2", vec![vec![0, 1], vec![1, 0]], ["keep", "flip"])] {
        println!("bit register {}", name);
        let r = report(true, &monoid(mul), 4);
        println!("  groupoid by inverse search: {}; Kan by horn search to dim 4: {}; every inner horn fills: {}",
                 yn(r.grpd), yn(r.kan), yn(r.inner));
        let line: Vec<String> = r.table[2][0].iter().map(|(h, fl)| format!("({}, {}) -> [{}]", words[h[1].1[0]],
            words[h[0].1[0]], fl.iter().map(|s| words[s.1[1]]).collect::<Vec<_>>().join(", "))).collect();
        println!("  horns at k = 0 as (f, h), fillers g: {}", line.join("; "));
        reps.push(r);
    }
    let fr = &reps[1];
    let unique = (2..=4).all(|n| fr.table[n].iter().flatten().all(|h| h.1.len() == 1));
    let counted = (2..=4).all(|n| fr.table[n].iter().all(|r| r.len() == fr.xs[n].len() && r.len() == 1 << n));
    let formula = fr.table[2][0].iter().all(|(h, fl)| fl[0].1[1] == (h[0].1[0] + 2 - h[1].1[0]) % 2);
    println!("Z/2, dims 2 to 4: every horn has exactly one filler: {}; horns of each kind = n-simplices = 2^n: {}; filler g = h - f by formula: {}",
             yn(unique), yn(counted), yn(formula));
    let (mut monoids, mut agree, mut groups) = (0, 0, 0);   // every monoid on {0, 1, 2} with 0 as the unit
    for cells in 0..81usize {
        let mut m = vec![vec![0, 1, 2], vec![1, 0, 0], vec![2, 0, 0]];
        m[1][1] = cells % 3; m[1][2] = cells / 3 % 3; m[2][1] = cells / 9 % 3; m[2][2] = cells / 27;
        if (0..27).all(|t| { let (a, b, c) = (t / 9, t / 3 % 3, t % 3); m[m[a][b]][c] == m[a][m[b][c]] }) {
            let r = report(false, &monoid(m), 3);
            monoids += 1; agree += (r.kan == r.grpd) as usize; groups += r.grpd as usize;
        }
    }
    println!("monoids on {{0, 1, 2}} with unit 0, among {} tables: {}; groups among them: {}; Kan to dim 3 exactly when a group: {} of {}",
             3usize.pow(4), monoids, groups, agree, monoids);
    let order: Vec<(usize, usize)> = (0..3).flat_map(|i| (0..3).filter(move |&j| i <= j).map(move |j| (i, j))).collect();
    let o2 = order.clone();                         // the poset 0 < 1 < 2
    let poset = Cat { arrows: order.clone(), objs: vec![0, 1, 2],
        comp: Box::new(move |g, f| o2.iter().position(|&p| p == (o2[f].0, o2[g].1)).unwrap()) };
    println!("nerve of 0 < 1 < 2");
    let pr = report(true, &poset, 3);
    let counts: Vec<usize> = (0..3).map(|n| pr.xs[n].len()).collect();
    let nondeg: Vec<usize> = (0..3).map(|n| pr.xs[n].iter().filter(|s| s.1.iter().all(|&b| order[b].0 != order[b].1)).count()).collect();
    println!("  simplices in dims 0, 1, 2: {:?}; non-degenerate: {:?}; Euler characteristic {}; Kan: {}; edge 0 -> 1: {}, edge 1 -> 0: {}",
             counts, nondeg, nondeg[0] + nondeg[2] - nondeg[1], yn(pr.kan), yn(order.contains(&(0, 1))), yn(order.contains(&(1, 0))));
    let ratios = |t: [f64; 3]| [1usize, 2].map(|i| if t[i] < 1.0 { t[i] / (1.0 - t[i]) } else { 0.0 });  // s is the smaller
    let retract = |t: [f64; 3]| {                   // project from p = (-1, 1, 1), past the missing face
        let s = ratios(t)[0].min(ratios(t)[1]);
        [t[0] + s * (t[0] + 1.0), t[1] + s * (t[1] - 1.0), t[2] + s * (t[2] - 1.0)]
    };
    let grid: Vec<[f64; 3]> = (0..11).flat_map(|i| (0..11 - i).map(move |j|
        [i as f64 / 10.0, j as f64 / 10.0, (10 - i - j) as f64 / 10.0])).collect();
    let lands = grid.iter().map(|&t| retract(t)).all(|r| r[1].min(r[2]) < 1e-12 && r[0] > -1e-12 && (r[0] + r[1] + r[2] - 1.0).abs() < 1e-12);
    let fixed = grid.iter().filter(|t| t[1].min(t[2]) == 0.0).all(|&t| { let r = retract(t); (0..3).all(|i| (r[i] - t[i]).abs() < 1e-12) });
    let q = [0.2, 0.5, 0.3];
    let (rq, rs) = (retract(q), ratios(q));
    println!("retraction of the triangle onto the horn at vertex 0: {} grid points, all land on the horn: {}; horn points fixed: {}",
             grid.len(), yn(lands), yn(fixed));
    println!("  q = ({:.1}, {:.1}, {:.1}), s = min({:.4}, {:.4}) = {:.4}, goes to ({:.4}, {:.4}, {:.4})",
             q[0], q[1], q[2], rs[0], rs[1], rs[0].min(rs[1]), rq[0], rq[1], rq[2]);
    let v = [(60.0, 300.0), (360.0, 300.0), (210.0, 300.0 - 300.0 * 0.8660254037844386)];
    let pt = |t: [f64; 3]| format!("({:.1}, {:.1})", t[0] * v[0].0 + t[1] * v[1].0 + t[2] * v[2].0,
                                   t[0] * v[0].1 + t[1] * v[1].1 + t[2] * v[2].1);
    println!("figure, v0 {} v1 {} v2 {} p {} q {} r(q) {}", pt([1.0, 0.0, 0.0]), pt([0.0, 1.0, 0.0]),
             pt([0.0, 0.0, 1.0]), pt([-1.0, 1.0, 1.0]), pt(q), pt(rq));
    let wr = &reps[0];
    let outer: Vec<usize> = [0, 2].iter().map(|&k| pr.table[2][k].iter().filter(|h| h.1.is_empty()).count()).collect();
    let ins: usize = (1..=4).map(|n| wr.table[n][1..n].iter().map(|r| r.len()).sum::<usize>()).sum();
    println!("mistake 1, inner horns only: keep and wipe fills all {} inner horns to dim 4, yet wipe has no inverse", ins);
    println!("mistake 2, filler read as unique: horn (wipe, wipe) has {} fillers", wr.table[2][0][3].1.len());
    println!("mistake 3, nerve of 0 < 1 < 2 read as Kan: outer 2-horns with no filler, k = 0: {}, k = 2: {}", outer[0], outer[1]);
    assert!(agree == monoids && monoids == 11 && groups == 1);                   // horn search = inverse search
    assert!(!wr.kan && wr.inner && reps[1].kan && reps[1].grpd && ins == 68);
    assert!(wr.table[4].iter().flatten().all(|h| !h.1.is_empty()) && pr.table[3].iter().flatten().all(|h| !h.1.is_empty())
        && pr.table[2][1].iter().all(|h| !h.1.is_empty()));
    assert!(wr.table[2][0].iter().map(|h| h.1.len()).collect::<Vec<_>>() == vec![1, 0, 1, 2]);   // only (wipe, keep) fails
    assert!(unique && counted && formula);                                       // Z/2: 2^n horns, one filler each
    assert!(counts == vec![3, 6, 10] && nondeg == vec![3, 3, 1] && !pr.kan && !pr.grpd && outer == vec![4, 4]);
    assert!(lands && fixed && (rs[0].min(rs[1]) - 3.0 / 7.0).abs() < 1e-12 && (rq[0] - 5.0 / 7.0).abs() < 1e-12
        && (rq[1] - 2.0 / 7.0).abs() < 1e-12);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
bit register A, keep and wipe = the monoid ({0, 1}, x)
  dim 1: horns by k [1, 1], unfillable [0, 0], fillers of one horn 2 to 2
  dim 2: horns by k [4, 4, 4], unfillable [1, 0, 1], fillers of one horn 0 to 2
  dim 3: horns by k [12, 8, 8, 12], unfillable [4, 0, 0, 4], fillers of one horn 0 to 1
  dim 4: horns by k [16, 16, 16, 16, 16], unfillable [0, 0, 0, 0, 0], fillers of one horn 1 to 1
  groupoid by inverse search: no; Kan by horn search to dim 4: no; every inner horn fills: yes
  horns at k = 0 as (f, h), fillers g: (keep, keep) -> [keep]; (wipe, keep) -> []; (keep, wipe) -> [wipe]; (wipe, wipe) -> [keep, wipe]
bit register B, keep and flip = the group Z/2
  dim 1: horns by k [1, 1], unfillable [0, 0], fillers of one horn 2 to 2
  dim 2: horns by k [4, 4, 4], unfillable [0, 0, 0], fillers of one horn 1 to 1
  dim 3: horns by k [8, 8, 8, 8], unfillable [0, 0, 0, 0], fillers of one horn 1 to 1
  dim 4: horns by k [16, 16, 16, 16, 16], unfillable [0, 0, 0, 0, 0], fillers of one horn 1 to 1
  groupoid by inverse search: yes; Kan by horn search to dim 4: yes; every inner horn fills: yes
  horns at k = 0 as (f, h), fillers g: (keep, keep) -> [keep]; (flip, keep) -> [flip]; (keep, flip) -> [flip]; (flip, flip) -> [keep]
Z/2, dims 2 to 4: every horn has exactly one filler: yes; horns of each kind = n-simplices = 2^n: yes; filler g = h - f by formula: yes
monoids on {0, 1, 2} with unit 0, among 81 tables: 11; groups among them: 1; Kan to dim 3 exactly when a group: 11 of 11
nerve of 0 < 1 < 2
  dim 1: horns by k [3, 3], unfillable [0, 0], fillers of one horn 1 to 3
  dim 2: horns by k [14, 10, 14], unfillable [4, 0, 4], fillers of one horn 0 to 1
  dim 3: horns by k [15, 15, 15, 15], unfillable [0, 0, 0, 0], fillers of one horn 1 to 1
  simplices in dims 0, 1, 2: [3, 6, 10]; non-degenerate: [3, 3, 1]; Euler characteristic 1; Kan: no; edge 0 -> 1: yes, edge 1 -> 0: no
retraction of the triangle onto the horn at vertex 0: 66 grid points, all land on the horn: yes; horn points fixed: yes
  q = (0.2, 0.5, 0.3), s = min(1.0000, 0.4286) = 0.4286, goes to (0.7143, 0.2857, 0.0000)
figure, v0 (60.0, 300.0) v1 (360.0, 300.0) v2 (210.0, 40.2) p (510.0, 40.2) q (255.0, 222.1) r(q) (145.7, 300.0)
mistake 1, inner horns only: keep and wipe fills all 68 inner horns to dim 4, yet wipe has no inverse
mistake 2, filler read as unique: horn (wipe, wipe) has 2 fillers
mistake 3, nerve of 0 < 1 < 2 read as Kan: outer 2-horns with no filler, k = 0: 4, k = 2: 4
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the theorem about nerves for every category, the Kan property of $`\mathrm{Sing}\, Y`$ for every space, and the small counts.

- A category's nerve is a Kan complex exactly when every arrow has an inverse, that is, when the category is a groupoid.
- Every category's nerve fills all of its inner horns, so it is a quasi-category, groupoid or not.
- Take any space $`Y`$. Then $`\mathrm{Sing}\, Y`$ is a Kan complex.
- On register A, the horn with f = wipe and h = keep has no filler. The horn (wipe, wipe) has 2 fillers.
- Of register A's four horns at vertex 0, exactly one has no filler.
- On register B, every horn at vertex 0 has exactly one filler, g = h − f with wrap-round.
- The nerve of 0 < 1 < 2 has 3, 6 and 10 simplices in dimensions 0, 1 and 2. Of these, 3, 3 and 1 are non-degenerate, so the Euler characteristic is 1.
- Of the 81 tables on {0, 1, 2} with unit 0, 11 are monoids.
- Take $`q = (0.2, 0.5, 0.3)`$ and the horn at vertex 0. Then $`s = 3/7`$ and $`r(q) = (5/7, 2/7, 0)`$.

The horn counts in dimensions 3 and 4, the agreement on all 11 monoids and the 66-point grid are left to the Python and Rust checks.

```lean
-- Kan complexes: the nerve of a category fills every horn exactly when the category is a groupoid, every nerve fills its inner horns, and the singular simplicial set of a space is a Kan complex.
import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
import Mathlib.AlgebraicTopology.Quasicategory.Nerve
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.CategoryTheory.Groupoid
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Topology.Order.Lattice

universe u v

open CategoryTheory SSet

section KanHelpers

open Simplicial Convexity

/-- Horn filling stated with simplices: dimension one is filled by degenerate edges, so only
horns of dimension at least two need to be filled. -/
theorem kan_of_simplices (X : SSet.{u})
    (h : ∀ (n : ℕ) (i : Fin (n + 3)) (x : ∀ j : Fin (n + 3), j ≠ i → X _⦋n + 1⦌),
      (∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k),
        X.δ (k.pred (Fin.ne_zero_of_lt hjk)) (x j hj) =
          X.δ (j.castPred (Fin.ne_last_of_lt hjk)) (x k hk)) →
      ∃ y : X _⦋n + 2⦌, ∀ j (hj : j ≠ i), X.δ j y = x j hj) :
    KanComplex X := by
  rw [KanComplex.iff]
  intro n i f hf
  rcases n with _ | n
  · -- dimension one
    have key : ∀ j : Fin 2, j ≠ i → j = i.rev := by
      intro j hj; fin_cases i <;> fin_cases j <;> simp_all
    have hne : i.rev ≠ i := by fin_cases i <;> decide
    refine ⟨yonedaEquiv.symm (X.σ 0 (yonedaEquiv (f i.rev hne))), fun j hj => ?_⟩
    obtain rfl := key j hj
    rw [stdSimplex.δ_comp_yonedaEquiv_symm]
    have : X.δ i.rev (X.σ 0 (yonedaEquiv (f i.rev hne))) = yonedaEquiv (f i.rev hne) := by
      fin_cases i
      · exact SSet.δ_comp_σ_succ_apply 0 _
      · exact SSet.δ_comp_σ_self_apply 0 _
    rw [this, Equiv.symm_apply_apply]
  · obtain ⟨y, hy⟩ := h n i (fun j hj => yonedaEquiv (f j hj)) (by
      intro j k hj hk hjk
      rw [← stdSimplex.yonedaEquiv_δ_comp, ← stdSimplex.yonedaEquiv_δ_comp]
      exact congrArg _ (hf j k hj hk hjk))
    refine ⟨yonedaEquiv.symm y, fun j hj => ?_⟩
    rw [stdSimplex.δ_comp_yonedaEquiv_symm, hy j hj, Equiv.symm_apply_apply]
#print axioms kan_of_simplices

theorem kan_fill {X : SSet.{u}} [KanComplex X] (n : ℕ) (i : Fin (n + 3))
    (x : ∀ j : Fin (n + 3), j ≠ i → X _⦋n + 1⦌)
    (hx : ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k),
        X.δ (k.pred (Fin.ne_zero_of_lt hjk)) (x j hj) =
          X.δ (j.castPred (Fin.ne_last_of_lt hjk)) (x k hk)) :
    ∃ y : X _⦋n + 2⦌, ∀ j (hj : j ≠ i), X.δ j y = x j hj := by
  obtain ⟨φ, hφ⟩ := KanComplex.iff.1 (inferInstance : KanComplex X) (n := n + 1) (i := i)
    (fun j hj => SSet.yonedaEquiv.symm (x j hj)) (by
      rw [horn.isCompatible_iff]
      intro j k hj hk hjk
      rw [stdSimplex.δ_comp_yonedaEquiv_symm, stdSimplex.δ_comp_yonedaEquiv_symm,
        hx j k hj hk hjk])
  refine ⟨SSet.yonedaEquiv φ, fun j hj => ?_⟩
  rw [← stdSimplex.yonedaEquiv_δ_comp, hφ j hj, Equiv.apply_symm_apply]
#print axioms kan_fill

theorem arrow_eq_of_mk₁_eq {C : Type u} [Category.{v} C] {a b a' b' : C} (f : a ⟶ b)
    (g : a' ⟶ b') (h : ComposableArrows.mk₁ f = ComposableArrows.mk₁ g) :
    Arrow.mk f = Arrow.mk g :=
  congrArg ComposableArrows.arrowEquiv h
#print axioms arrow_eq_of_mk₁_eq

theorem nerve_left_inv {C : Type u} [Category.{v} C] [KanComplex (nerve C)] {x y : C}
    (f : x ⟶ y) : ∃ g : y ⟶ x, f ≫ g = 𝟙 x := by
  obtain ⟨s, hs⟩ := kan_fill (X := nerve C) 0 0 (fun j _ =>
      (![ComposableArrows.mk₁ f, ComposableArrows.mk₁ (𝟙 x), ComposableArrows.mk₁ f] :
        Fin 3 → (nerve C) _⦋1⦌) j) (by
    intro j k hj hk hjk
    fin_cases j <;> fin_cases k
    all_goals first | (exfalso; revert hj hk hjk; decide) | exact ComposableArrows.ext₀ rfl)
  obtain ⟨X0, X1, X2, a, b, rfl⟩ := ComposableArrows.mk₂_surjective s
  have h1 := hs 1 (by decide)
  have h2 := hs 2 (by decide)
  change (nerve C).δ 1 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ (𝟙 x) at h1
  change (nerve C).δ 2 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ f at h2
  rw [nerve.δ₁_mk₂_eq] at h1
  rw [nerve.δ₂_mk₂_eq] at h2
  obtain ⟨rfl, rfl, e2⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h2)
  obtain ⟨_, rfl, e1⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h1)
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id] at e1 e2
  subst e2
  exact ⟨b, by simpa using e1⟩
#print axioms nerve_left_inv

theorem nerve_right_inv {C : Type u} [Category.{v} C] [KanComplex (nerve C)] {x y : C}
    (f : x ⟶ y) : ∃ g : y ⟶ x, g ≫ f = 𝟙 y := by
  obtain ⟨s, hs⟩ := kan_fill (X := nerve C) 0 2 (fun j _ =>
      (![ComposableArrows.mk₁ f, ComposableArrows.mk₁ (𝟙 y), ComposableArrows.mk₁ f] :
        Fin 3 → (nerve C) _⦋1⦌) j) (by
    intro j k hj hk hjk
    fin_cases j <;> fin_cases k
    all_goals first | (exfalso; revert hj hk hjk; decide) | exact ComposableArrows.ext₀ rfl)
  obtain ⟨X0, X1, X2, a, b, rfl⟩ := ComposableArrows.mk₂_surjective s
  have h0 := hs 0 (by decide)
  have h1 := hs 1 (by decide)
  change (nerve C).δ 0 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ f at h0
  change (nerve C).δ 1 (ComposableArrows.mk₂ a b) = ComposableArrows.mk₁ (𝟙 y) at h1
  rw [nerve.δ₀_mk₂_eq] at h0
  rw [nerve.δ₁_mk₂_eq] at h1
  obtain ⟨rfl, rfl, e0⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h0)
  obtain ⟨rfl, _, e1⟩ := (Arrow.mk_eq_mk_iff _ _).1 (arrow_eq_of_mk₁_eq _ _ h1)
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id] at e1 e0
  subst e0
  exact ⟨a, by simpa using e1⟩
#print axioms nerve_right_inv

theorem isGroupoid_of_nerve_kan (C : Type u) [Category.{v} C] [KanComplex (nerve C)] :
    IsGroupoid C where
  all_isIso f := by
    obtain ⟨g, hg⟩ := nerve_left_inv f
    obtain ⟨g', hg'⟩ := nerve_right_inv f
    have : g = g' := by
      calc g = (g' ≫ f) ≫ g := by rw [hg', Category.id_comp]
        _ = g' := by rw [Category.assoc, hg, Category.comp_id]
    subst this
    exact ⟨g, hg, hg'⟩
#print axioms isGroupoid_of_nerve_kan

theorem fin_val_succAbove {m : ℕ} (p : Fin (m + 1)) (x : Fin m) :
    ((p.succAbove x : Fin (m + 1)) : ℕ) = if (x : ℕ) < p then (x : ℕ) else x + 1 := by
  rcases lt_or_ge (x : ℕ) p with h | h
  · rw [Fin.succAbove_of_castSucc_lt _ _ (by simp [Fin.lt_def]; omega)]; simp [h]
  · rw [Fin.succAbove_of_le_castSucc _ _ (by simp [Fin.le_def]; omega)]; simp; omega
#print axioms fin_val_succAbove

theorem fin_succAbove_split {n : ℕ} (j j' : Fin (n + 3)) (h : j < j') (p p' : Fin (n + 2))
    (e : j.succAbove p = j'.succAbove p') :
    ∃ w : Fin (n + 1), p = (j'.pred (Fin.ne_zero_of_lt h)).succAbove w ∧
      p' = (j.castPred (Fin.ne_last_of_lt h)).succAbove w := by
  have he := congrArg Fin.val e
  rw [fin_val_succAbove, fin_val_succAbove] at he
  have hj : (j : ℕ) < j' := h
  have hp := p.isLt
  have hp' := p'.isLt
  refine ⟨⟨if (p : ℕ) < (j' : ℕ) - 1 then p else p - 1, by split_ifs <;> omega⟩, ?_, ?_⟩
  · apply Fin.ext
    rw [fin_val_succAbove]
    simp only [Fin.val_pred]
    split_ifs at he ⊢ <;> omega
  · apply Fin.ext
    rw [fin_val_succAbove]
    simp only [Fin.coe_castPred]
    split_ifs at he ⊢ <;> omega
#print axioms fin_succAbove_split

theorem fin_exists_ne_ne {n : ℕ} (i k : Fin (n + 3)) : ∃ j, j ≠ i ∧ j ≠ k := by
  by_contra h
  push Not at h
  have h0 := h ⟨0, by omega⟩
  have h1 := h ⟨1, by omega⟩
  have h2 := h ⟨2, by omega⟩
  simp only [ne_eq, Fin.ext_iff] at h0 h1 h2
  omega
#print axioms fin_exists_ne_ne

theorem fin_succAbove_comm {n : ℕ} (j k : Fin (n + 3)) (h : j < k) (w : Fin (n + 1)) :
    j.succAbove ((k.pred (Fin.ne_zero_of_lt h)).succAbove w) =
      k.succAbove ((j.castPred (Fin.ne_last_of_lt h)).succAbove w) := by
  have hjk : (j : ℕ) < k := h
  apply Fin.ext
  rw [fin_val_succAbove, fin_val_succAbove, fin_val_succAbove, fin_val_succAbove]
  simp only [Fin.val_pred, Fin.coe_castPred]
  by_cases h1 : (w : ℕ) < k - 1 <;> by_cases h2 : (w : ℕ) < j <;>
    simp only [h1, h2, ite_true, ite_false] <;> split_ifs <;> omega
#print axioms fin_succAbove_comm

theorem fin_succAbove_pred_of_lt {n : ℕ} (j k : Fin (n + 3)) (h : j < k) :
    j.succAbove (k.pred (Fin.ne_zero_of_lt h)) = k := by
  have hjk : (j : ℕ) < k := h
  apply Fin.ext
  simp only [fin_val_succAbove, Fin.val_pred]
  split_ifs <;> omega
#print axioms fin_succAbove_pred_of_lt

/-- Collapse `Fin (m + 2)` onto `Fin (m + 1)`, a left inverse of `j.succAbove`. -/
def finTau {m : ℕ} (j : Fin (m + 2)) (k : Fin (m + 2)) : Fin (m + 1) :=
  ⟨if (k : ℕ) < j then k else k - 1, by have := k.isLt; have := j.isLt; split_ifs <;> omega⟩

theorem finTau_succAbove {m : ℕ} (j : Fin (m + 2)) (k : Fin (m + 1)) :
    finTau j (j.succAbove k) = k := by
  apply Fin.ext
  simp only [finTau, fin_val_succAbove]
  split_ifs <;> omega
#print axioms finTau_succAbove

theorem succAbove_finTau {m : ℕ} (j k : Fin (m + 2)) (h : k ≠ j) :
    j.succAbove (finTau j k) = k := by
  have h' : (k : ℕ) ≠ j := fun e => h (Fin.ext e)
  apply Fin.ext
  simp only [finTau, fin_val_succAbove]
  split_ifs <;> simp_all <;> omega
#print axioms succAbove_finTau

section groupoid

variable {C : Type u} [Category.{v} C] [IsGroupoid C]

/-- In a groupoid, the arrow between any two vertices of a simplex, whichever order they are in. -/
noncomputable def zig {m : ℕ} (F : Fin m ⥤ C) (a c : Fin m) : F.obj a ⟶ F.obj c :=
  inv (F.map (homOfLE (min_le_left a c))) ≫ F.map (homOfLE (min_le_right a c))

theorem zig_base {m : ℕ} (F : Fin m ⥤ C) {a b c : Fin m} (hba : b ≤ a) (hbc : b ≤ c) :
    zig F a c = inv (F.map (homOfLE hba)) ≫ F.map (homOfLE hbc) := by
  have hbm : b ≤ min a c := le_min hba hbc
  have e1 : F.map (homOfLE hba) =
      F.map (homOfLE hbm) ≫ F.map (homOfLE (min_le_left a c)) := by
    rw [← F.map_comp]; rfl
  have e2 : F.map (homOfLE hbc) =
      F.map (homOfLE hbm) ≫ F.map (homOfLE (min_le_right a c)) := by
    rw [← F.map_comp]; rfl
  rw [zig, e1, e2, IsIso.inv_comp, Category.assoc, IsIso.inv_hom_id_assoc]
#print axioms zig_base

theorem zig_comp {m : ℕ} (F : Fin m ⥤ C) (a b c : Fin m) :
    zig F a b ≫ zig F b c = zig F a c := by
  have h1 : min a (min b c) ≤ a := min_le_left _ _
  have h2 : min a (min b c) ≤ b := (min_le_right _ _).trans (min_le_left _ _)
  have h3 : min a (min b c) ≤ c := (min_le_right _ _).trans (min_le_right _ _)
  rw [zig_base F h1 h2, zig_base F h2 h3, zig_base F h1 h3]
  simp
#print axioms zig_comp

theorem zig_of_le {m : ℕ} (F : Fin m ⥤ C) {a c : Fin m} (h : a ≤ c) :
    zig F a c = F.map (homOfLE h) := by
  rw [zig_base F le_rfl h]
  simp
#print axioms zig_of_le

theorem zig_inv_comp {m : ℕ} (F : Fin m ⥤ C) (a b c : Fin m) :
    inv (zig F a b) ≫ zig F a c = zig F b c := by
  rw [IsIso.inv_comp_eq, zig_comp]
#print axioms zig_inv_comp

omit [IsGroupoid C] in
theorem arrow_eqToHom_comp {X X' Y : C} (h : X = X') (f : X' ⟶ Y) :
    Arrow.mk (eqToHom h ≫ f) = Arrow.mk f := by
  subst h; simp
#print axioms arrow_eqToHom_comp

theorem arrow_inv_comp {P A B P' A' B' : C} (f : P ⟶ A) (g : P ⟶ B) (f' : P' ⟶ A')
    (g' : P' ⟶ B') (hf : Arrow.mk f = Arrow.mk f') (hg : Arrow.mk g = Arrow.mk g') :
    Arrow.mk (inv f ≫ g) = Arrow.mk (inv f' ≫ g') := by
  obtain ⟨rfl, rfl, rfl⟩ := (Arrow.mk_eq_mk_iff _ _).1 hf
  obtain ⟨_, rfl, rfl⟩ := (Arrow.mk_eq_mk_iff _ _).1 hg
  simp
#print axioms arrow_inv_comp

theorem zig_δ {n : ℕ} (j : Fin (n + 2)) (x : ComposableArrows C (n + 1)) (a c : Fin (n + 1)) :
    Arrow.mk (zig (m := n + 1) ((nerve C).δ j x : ComposableArrows C n) a c) =
      Arrow.mk (zig x (j.succAbove a) (j.succAbove c)) := by
  rw [zig_base x ((Fin.strictMono_succAbove j).monotone (min_le_left a c))
    ((Fin.strictMono_succAbove j).monotone (min_le_right a c))]
  rfl
#print axioms zig_δ

end groupoid

section filler

variable {C : Type u} [Category.{v} C] [IsGroupoid C] {n : ℕ} {i : Fin (n + 3)}

noncomputable def hornJ (i k : Fin (n + 3)) : Fin (n + 3) := (fin_exists_ne_ne i k).choose

theorem hornJ_ne_i (i k : Fin (n + 3)) : hornJ i k ≠ i := (fin_exists_ne_ne i k).choose_spec.1
#print axioms hornJ_ne_i

theorem hornJ_ne_k (i k : Fin (n + 3)) : hornJ i k ≠ k := (fin_exists_ne_ne i k).choose_spec.2
#print axioms hornJ_ne_k

noncomputable def hornPre (j k : Fin (n + 3)) (h : k ≠ j) : Fin (n + 2) :=
  (Fin.exists_succAbove_eq h).choose

theorem hornPre_spec (j k : Fin (n + 3)) (h : k ≠ j) : j.succAbove (hornPre j k h) = k :=
  (Fin.exists_succAbove_eq h).choose_spec
#print axioms hornPre_spec

def HornCompat (x : ∀ j : Fin (n + 3), j ≠ i → ComposableArrows C (n + 1)) : Prop :=
  ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k),
    (nerve C).δ (k.pred (Fin.ne_zero_of_lt hjk)) (x j hj) =
      (nerve C).δ (j.castPred (Fin.ne_last_of_lt hjk)) (x k hk)

variable (x : ∀ j : Fin (n + 3), j ≠ i → ComposableArrows C (n + 1))

theorem face_agree_lt (hx : HornCompat x) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i)
    (hjk : j < k) (p q p' q' : Fin (n + 2)) (ep : j.succAbove p = k.succAbove p')
    (eq : j.succAbove q = k.succAbove q') :
    Arrow.mk (zig (x j hj) p q) = Arrow.mk (zig (x k hk) p' q') := by
  obtain ⟨w, rfl, rfl⟩ := fin_succAbove_split j k hjk p p' ep
  obtain ⟨w', rfl, rfl⟩ := fin_succAbove_split j k hjk q q' eq
  rw [← zig_δ, ← zig_δ, hx j k hj hk hjk]
#print axioms face_agree_lt

theorem face_agree (hx : HornCompat x) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i)
    (p q p' q' : Fin (n + 2)) (ep : j.succAbove p = k.succAbove p')
    (eq : j.succAbove q = k.succAbove q') :
    Arrow.mk (zig (x j hj) p q) = Arrow.mk (zig (x k hk) p' q') := by
  rcases lt_trichotomy j k with h | rfl | h
  · exact face_agree_lt x hx j k hj hk h p q p' q' ep eq
  · rw [Fin.succAbove_right_inj] at ep eq
    subst ep; subst eq; rfl
  · exact (face_agree_lt x hx k j hk hj h p' q' p q ep.symm eq.symm).symm
#print axioms face_agree

noncomputable def hornVtx (k : Fin (n + 3)) : C :=
  (x (hornJ i k) (hornJ_ne_i i k)).obj (hornPre (hornJ i k) k (hornJ_ne_k i k).symm)

theorem vtx_agree (hx : HornCompat x) (j : Fin (n + 3)) (hj : j ≠ i) (m : Fin (n + 2))
    (k : Fin (n + 3)) (e : j.succAbove m = k) : (x j hj).obj m = hornVtx x k :=
  congrArg Arrow.left (face_agree x hx j (hornJ i k) hj (hornJ_ne_i i k) m m
    (hornPre _ k (hornJ_ne_k i k).symm) (hornPre _ k (hornJ_ne_k i k).symm)
    (by rw [hornPre_spec, e]) (by rw [hornPre_spec, e]))
#print axioms vtx_agree

noncomputable def hornE (hx : HornCompat x) (k : Fin (n + 3)) : hornVtx x i ⟶ hornVtx x k :=
  eqToHom (vtx_agree x hx (hornJ i k) (hornJ_ne_i i k)
      (hornPre (hornJ i k) i (hornJ_ne_i i k).symm) i (hornPre_spec _ _ _)).symm ≫
    zig (x (hornJ i k) (hornJ_ne_i i k)) (hornPre (hornJ i k) i (hornJ_ne_i i k).symm)
      (hornPre (hornJ i k) k (hornJ_ne_k i k).symm)

/-- The filler of a horn in the nerve of a groupoid: every arrow is routed through vertex `i`. -/
noncomputable def hornFiller (hx : HornCompat x) : ComposableArrows C (n + 2) where
  obj := hornVtx x
  map {a c} _ := inv (hornE x hx a) ≫ hornE x hx c
  map_id := by intro; simp
  map_comp := by intros; simp

theorem hornE_arrow (hx : HornCompat x) (j : Fin (n + 3)) (hj : j ≠ i) (m₀ m : Fin (n + 2))
    (k : Fin (n + 3)) (e0 : j.succAbove m₀ = i) (e : j.succAbove m = k) :
    Arrow.mk (hornE x hx k) = Arrow.mk (zig (x j hj) m₀ m) := by
  exact (arrow_eqToHom_comp _ _).trans (face_agree x hx _ _ _ _ _ _ _ _
    (by rw [hornPre_spec, e0]) (by rw [hornPre_spec, e]))
#print axioms hornE_arrow

theorem hornFiller_face (hx : HornCompat x) (j : Fin (n + 3)) (hj : j ≠ i) :
    (nerve C).δ j (hornFiller x hx) = x j hj := by
  obtain ⟨m₀, e0⟩ := Fin.exists_succAbove_eq (Ne.symm hj)
  refine ComposableArrows.ext (n := n + 1) (fun m => (vtx_agree x hx j hj m _ rfl).symm)
    (fun m hm => ?_)
  have key : Arrow.mk (((nerve C).δ j (hornFiller x hx) : ComposableArrows C (n + 1)).map'
      m (m + 1)) = Arrow.mk ((x j hj).map' m (m + 1)) := by
    calc _ = Arrow.mk (inv (hornE x hx (j.succAbove ⟨m, by omega⟩)) ≫
          hornE x hx (j.succAbove ⟨m + 1, by omega⟩)) := rfl
      _ = Arrow.mk (inv (zig (x j hj) m₀ ⟨m, by omega⟩) ≫
          zig (x j hj) m₀ ⟨m + 1, by omega⟩) :=
        arrow_inv_comp _ _ _ _ (hornE_arrow x hx j hj _ _ _ e0 rfl)
          (hornE_arrow x hx j hj _ _ _ e0 rfl)
      _ = Arrow.mk (zig (x j hj) ⟨m, by omega⟩ ⟨m + 1, by omega⟩) := by rw [zig_inv_comp]
      _ = _ := by rw [zig_of_le _ (by simp [Fin.le_def])]
  obtain ⟨_, _, e⟩ := (Arrow.mk_eq_mk_iff _ _).1 key
  exact e
#print axioms hornFiller_face

end filler

theorem nerve_kan_of_groupoid (C : Type u) [Category.{v} C] [IsGroupoid C] :
    KanComplex (nerve C) :=
  kan_of_simplices _ (fun _ _ x hx => ⟨hornFiller x hx, hornFiller_face x hx⟩)
#print axioms nerve_kan_of_groupoid

namespace KanAux

abbrev D (m : ℕ) := StdSimplex ℝ (Fin m)

noncomputable def mkPt {m : ℕ} (w : Fin m → ℝ) (h0 : ∀ k, 0 ≤ w k) (h1 : ∑ k, w k = 1) :
    D m where
  weights := Finsupp.equivFunOnFinite.symm w
  nonneg k := by simpa using h0 k
  total := by simpa [Finsupp.sum_fintype] using h1

@[simp]
theorem mkPt_weights {m : ℕ} (w : Fin m → ℝ) (h0) (h1) (k : Fin m) :
    (mkPt w h0 h1).weights k = w k := by
  simp [mkPt]
#print axioms mkPt_weights

theorem continuous_to_D {T : Type*} [TopologicalSpace T] {m : ℕ} (f : T → D m)
    (hf : ∀ k, Continuous fun t => (f t).weights k) : Continuous f :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin m)).continuous_iff.2
    (continuous_pi hf)
#print axioms continuous_to_D

theorem map_eq_self {M : ℕ} (u : D M) (f : Fin M → Fin M)
    (hf : ∀ k, u.weights k ≠ 0 → f k = k) : StdSimplex.map f u = u := by
  ext k
  simp only [StdSimplex.weights_map]
  rw [Finsupp.mapDomain_congr (g := id) (fun x hx => hf x (by simpa using hx)),
    Finsupp.mapDomain_id]
#print axioms map_eq_self

theorem weights_map_succAbove {m : ℕ} (j : Fin (m + 1)) (v : D m) (k : Fin m) :
    (StdSimplex.map j.succAbove v).weights (j.succAbove k) = v.weights k := by
  simp only [StdSimplex.weights_map]
  exact Finsupp.mapDomain_apply_of_injective Fin.succAbove_right_injective _ _
#print axioms weights_map_succAbove

theorem weights_map_succAbove_self {m : ℕ} (j : Fin (m + 1)) (v : D m) :
    (StdSimplex.map j.succAbove v).weights j = 0 := by
  simp only [StdSimplex.weights_map]
  exact Finsupp.mapDomain_of_notMem_range _ _ (by simp)
#print axioms weights_map_succAbove_self

theorem map_finTau_map {m : ℕ} (j : Fin (m + 2)) (v : D (m + 1)) :
    StdSimplex.map (finTau j) (StdSimplex.map j.succAbove v) = v := by
  rw [StdSimplex.map_map]
  simp only [finTau_succAbove]
  exact StdSimplex.map_id v
#print axioms map_finTau_map

theorem face_char {m : ℕ} (j : Fin (m + 2)) (u : D (m + 2)) (h : u.weights j = 0) :
    StdSimplex.map j.succAbove (StdSimplex.map (finTau j) u) = u := by
  rw [StdSimplex.map_map]
  apply map_eq_self
  intro k hk
  exact succAbove_finTau j k (by rintro rfl; exact hk h)
#print axioms face_char

section retraction

variable {n : ℕ} (i : Fin (n + 3))

theorem erase_nonempty : (Finset.univ.erase i).Nonempty :=
  ⟨i.succAbove 0, by simp [Fin.succAbove_ne]⟩
#print axioms erase_nonempty

noncomputable def sval (t : D (n + 3)) : ℝ :=
  (Finset.univ.erase i).inf' (erase_nonempty i) (fun k => t.weights k)

theorem sval_le (t : D (n + 3)) (k : Fin (n + 3)) (hk : k ≠ i) : sval i t ≤ t.weights k :=
  Finset.inf'_le _ (by simp [hk])
#print axioms sval_le

theorem sval_nonneg (t : D (n + 3)) : 0 ≤ sval i t :=
  Finset.le_inf' _ _ (fun k _ => StdSimplex.weights_nonneg k)
#print axioms sval_nonneg

theorem exists_sval (t : D (n + 3)) : ∃ k, k ≠ i ∧ t.weights k = sval i t := by
  obtain ⟨k, hk, e⟩ := Finset.exists_mem_eq_inf' (erase_nonempty i) (fun k => t.weights k)
  exact ⟨k, (Finset.mem_erase.1 hk).1, e.symm⟩
#print axioms exists_sval

theorem sval_continuous : Continuous (sval (n := n) i) :=
  Continuous.finset_inf'_apply (erase_nonempty i)
    (fun k _ => StdSimplex.continuous_weights_apply ℝ k)
#print axioms sval_continuous

noncomputable def rfun (t : D (n + 3)) (k : Fin (n + 3)) : ℝ :=
  if k = i then t.weights i + (n + 2) * sval i t else t.weights k - sval i t

theorem rfun_nonneg (t : D (n + 3)) (k : Fin (n + 3)) : 0 ≤ rfun i t k := by
  unfold rfun
  split_ifs with hk
  · have := sval_nonneg i t
    have := StdSimplex.weights_nonneg (w := t) i
    positivity
  · exact sub_nonneg.2 (sval_le i t k hk)
#print axioms rfun_nonneg

theorem rfun_sum (t : D (n + 3)) : ∑ k, rfun i t k = 1 := by
  have h : ∀ k, rfun i t k =
      t.weights k - sval i t + (if k = i then (n + 3) * sval i t else 0) := by
    intro k; unfold rfun; split_ifs with hk
    · subst hk; ring
    · ring
  simp only [h, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, StdSimplex.total_of_fintype, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  push_cast
  ring
#print axioms rfun_sum

/-- The retraction of the solid simplex onto the horn at `i`: subtract the least coordinate away
from vertex `i` from every other coordinate and move that mass to vertex `i`. -/
noncomputable def retr (t : D (n + 3)) : D (n + 3) :=
  mkPt (rfun i t) (rfun_nonneg i t) (rfun_sum i t)

theorem retr_weights (t : D (n + 3)) (k : Fin (n + 3)) : (retr i t).weights k = rfun i t k :=
  mkPt_weights _ _ _ _
#print axioms retr_weights

theorem retr_continuous : Continuous (retr (n := n) i) := by
  apply continuous_to_D
  intro k
  simp only [retr_weights, rfun]
  split_ifs
  · exact (StdSimplex.continuous_weights_apply ℝ i).add
      (continuous_const.mul (sval_continuous i))
  · exact (StdSimplex.continuous_weights_apply ℝ k).sub (sval_continuous i)
#print axioms retr_continuous

theorem retr_of_face (t : D (n + 3)) (j : Fin (n + 3)) (hj : j ≠ i) (h : t.weights j = 0) :
    retr i t = t := by
  have hs : sval i t = 0 := le_antisymm (h ▸ sval_le i t j hj) (sval_nonneg i t)
  ext k
  rw [retr_weights, rfun, hs]
  split_ifs with hk
  · subst hk; simp
  · simp
#print axioms retr_of_face

theorem exists_zero (t : D (n + 3)) : ∃ k, k ≠ i ∧ (retr i t).weights k = 0 := by
  obtain ⟨k, hk, e⟩ := exists_sval i t
  exact ⟨k, hk, by rw [retr_weights, rfun]; simp [hk, e]⟩
#print axioms exists_zero

end retraction

section filler

variable {n : ℕ} {i : Fin (n + 3)} {Y : Type*} [TopologicalSpace Y]
  (σ : ∀ j : Fin (n + 3), j ≠ i → C(D (n + 2), Y))

def TopCompat : Prop :=
  ∀ (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k) (w : D (n + 1)),
    σ j hj (StdSimplex.map (k.pred (Fin.ne_zero_of_lt hjk)).succAbove w) =
      σ k hk (StdSimplex.map (j.castPred (Fin.ne_last_of_lt hjk)).succAbove w)

theorem wd_lt (hσ : TopCompat σ) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i) (hjk : j < k)
    (u : D (n + 3)) (huj : u.weights j = 0) (huk : u.weights k = 0) :
    σ j hj (StdSimplex.map (finTau j) u) = σ k hk (StdSimplex.map (finTau k) u) := by
  have hu := face_char j u huj
  have hvk : (StdSimplex.map (finTau j) u).weights (k.pred (Fin.ne_zero_of_lt hjk)) = 0 := by
    have := weights_map_succAbove j (StdSimplex.map (finTau j) u) (k.pred (Fin.ne_zero_of_lt hjk))
    rw [fin_succAbove_pred_of_lt j k hjk, hu] at this
    rw [← this]; exact huk
  have hw := face_char (k.pred (Fin.ne_zero_of_lt hjk)) (StdSimplex.map (finTau j) u) hvk
  generalize StdSimplex.map (finTau j) u = V at hu hw hvk ⊢
  generalize StdSimplex.map (finTau (k.pred (Fin.ne_zero_of_lt hjk))) V = W at hw
  subst hw
  subst hu
  have e : StdSimplex.map j.succAbove
      (StdSimplex.map (k.pred (Fin.ne_zero_of_lt hjk)).succAbove W) =
      StdSimplex.map k.succAbove
        (StdSimplex.map (j.castPred (Fin.ne_last_of_lt hjk)).succAbove W) := by
    rw [StdSimplex.map_map, StdSimplex.map_map]
    congr 1
    funext x
    exact fin_succAbove_comm j k hjk x
  rw [e, map_finTau_map, hσ j k hj hk hjk W]
#print axioms wd_lt

theorem wd (hσ : TopCompat σ) (j k : Fin (n + 3)) (hj : j ≠ i) (hk : k ≠ i)
    (u : D (n + 3)) (huj : u.weights j = 0) (huk : u.weights k = 0) :
    σ j hj (StdSimplex.map (finTau j) u) = σ k hk (StdSimplex.map (finTau k) u) := by
  rcases lt_trichotomy j k with h | rfl | h
  · exact wd_lt σ hσ j k hj hk h u huj huk
  · rfl
  · exact (wd_lt σ hσ k j hk hj h u huk huj).symm
#print axioms wd

/-- The filling simplex: retract onto the horn, then read off the face the point landed in. -/
noncomputable def fill (t : D (n + 3)) : Y :=
  σ (exists_zero i t).choose (exists_zero i t).choose_spec.1
    (StdSimplex.map (finTau (exists_zero i t).choose) (retr i t))

theorem fill_eq (hσ : TopCompat σ) (j : Fin (n + 3)) (hj : j ≠ i) (t : D (n + 3))
    (h : (retr i t).weights j = 0) :
    fill σ t = σ j hj (StdSimplex.map (finTau j) (retr i t)) :=
  wd σ hσ _ _ _ _ _ (exists_zero i t).choose_spec.2 h
#print axioms fill_eq

theorem fill_continuous (hσ : TopCompat σ) : Continuous (fill σ) := by
  apply LocallyFinite.continuous
    (f := fun (j : {j : Fin (n + 3) // j ≠ i}) =>
      Set.ofPred (fun t : D (n + 3) => (retr i t).weights j.1 = 0))
    (locallyFinite_of_finite _)
  · refine Set.eq_univ_of_forall fun t => Set.mem_iUnion.2 ?_
    obtain ⟨k, hk, h⟩ := exists_zero i t
    exact ⟨⟨k, hk⟩, h⟩
  · intro j
    exact isClosed_eq ((StdSimplex.continuous_weights_apply ℝ j.1).comp (retr_continuous i))
      continuous_const
  · intro j
    exact ((σ j.1 j.2).continuous.comp ((StdSimplex.continuous_map ℝ (finTau j.1)).comp
      (retr_continuous i))).continuousOn.congr (fun t ht => fill_eq σ hσ j.1 j.2 t ht)
#print axioms fill_continuous

theorem fill_face (hσ : TopCompat σ) (j : Fin (n + 3)) (hj : j ≠ i) (v : D (n + 2)) :
    fill σ (StdSimplex.map j.succAbove v) = σ j hj v := by
  have h0 := weights_map_succAbove_self j v
  rw [fill_eq σ hσ j hj _ (by rw [retr_of_face i _ j hj h0]; exact h0),
    retr_of_face i _ j hj h0, map_finTau_map]
#print axioms fill_face

end filler

end KanAux

end KanHelpers

/-- The nerve of a category is a Kan complex (every horn, inner and outer, in every
dimension, has a filler) exactly when the category is a groupoid (every arrow has an
inverse). -/
theorem nerve_kanComplex_iff_isGroupoid (C : Type u) [Category.{v} C] :
    KanComplex (nerve C) ↔ IsGroupoid C := by
  constructor
  · intro h
    exact @isGroupoid_of_nerve_kan C _ h
  · intro h
    exact @nerve_kan_of_groupoid C _ h

/-- The nerve of every category fills all of its inner horns: filling an inner horn is
composing arrows, so no inverses are needed. -/
theorem nerve_fills_inner_horns (C : Type u) [Category.{v} C] :
    Quasicategory (nerve C) := by
  infer_instance

/-- The singular simplicial set of any space is a Kan complex: a solid simplex retracts
onto each of its horns, so every horn of continuous simplices extends to a full one. -/
theorem singular_set_kanComplex (Y : TopCat.{u}) :
    KanComplex (TopCat.toSSet.obj Y) := by
  apply kan_of_simplices
  intro n i x hx
  let σ : ∀ j : Fin (n + 3), j ≠ i → C(KanAux.D (n + 2), Y) :=
    fun j hj => Y.toSSetObjEquiv _ (x j hj)
  have hσ : KanAux.TopCompat σ := by
    intro j k hj hk hjk w
    exact congrArg (fun s => Y.toSSetObjEquiv _ s w) (hx j k hj hk hjk)
  refine ⟨(Y.toSSetObjEquiv _).symm ⟨KanAux.fill σ, KanAux.fill_continuous σ hσ⟩,
    fun j hj => ?_⟩
  apply (Y.toSSetObjEquiv _).injective
  ext v
  exact KanAux.fill_face σ hσ j hj v

-- Register A is the monoid ({0, 1}, ×), here `ZMod 2` under multiplication: keep = 1, wipe = 0.
-- The horn at vertex 0 with f = wipe and h = keep asks for g with "wipe, then g" = keep: none.
example : ¬ ∃ g : ZMod 2, g * 0 = 1 := by decide
-- The horn (f, h) = (wipe, wipe) has 2 fillers, keep and wipe.
example : (Finset.univ.filter (fun g : ZMod 2 => g * 0 = 0)).card = 2 := by decide
-- Of the four horns at vertex 0 of register A, exactly one has no filler.
example : (Finset.univ.filter (fun fh : ZMod 2 × ZMod 2 =>
    ¬ ∃ g : ZMod 2, g * fh.1 = fh.2)).card = 1 := by decide
-- Register B is Z/2 under addition: every horn at vertex 0 has exactly one filler, g = h - f.
example : ∀ f h : ZMod 2, (Finset.univ.filter (fun g : ZMod 2 => f + g = h)).card = 1 := by decide
example : ∀ f h : ZMod 2, f + (h - f) = h := by decide
-- The nerve of 0 < 1 < 2 has 3, 6 and 10 simplices in dimensions 0, 1 and 2,
-- of which 3, 3 and 1 are non-degenerate; Euler characteristic 3 - 3 + 1 = 1.
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 => p.1 ≤ p.2)).card = 6 := by decide
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 × Fin 3 =>
    p.1 ≤ p.2.1 ∧ p.2.1 ≤ p.2.2)).card = 10 := by decide
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 => p.1 < p.2)).card = 3 := by decide
example : (Finset.univ.filter (fun p : Fin 3 × Fin 3 × Fin 3 =>
    p.1 < p.2.1 ∧ p.2.1 < p.2.2)).card = 1 := by decide
example : (3 : ℤ) - 3 + 1 = 1 := by norm_num
-- Of the 81 tables on {0, 1, 2} with unit 0, 11 are monoids.
example : (Finset.univ.filter (fun c : Fin 3 × Fin 3 × Fin 3 × Fin 3 =>
    let m : Fin 3 → Fin 3 → Fin 3 := fun a b =>
      if a = 0 then b else if b = 0 then a else
      if a = 1 then (if b = 1 then c.1 else c.2.1) else (if b = 1 then c.2.2.1 else c.2.2.2)
    ∀ a b d : Fin 3, m (m a b) d = m a (m b d))).card = 11 := by decide
-- The retraction onto the horn at vertex 0, from p = (-1, 1, 1), moves q = (1/5, 1/2, 3/10)
-- by s = min(1, 3/7) = 3/7 to r(q) = (5/7, 2/7, 0).
example : min ((1/2 : ℚ) / (1 - 1/2)) ((3/10) / (1 - 3/10)) = 3/7 := by norm_num
example : ((1/5 : ℚ) + 3/7 * (1/5 + 1), (1/2 : ℚ) + 3/7 * (1/2 - 1), (3/10 : ℚ) + 3/7 * (3/10 - 1))
    = (5/7, 2/7, 0) := by norm_num

#print axioms nerve_kanComplex_iff_isGroupoid
#print axioms nerve_fills_inner_horns
#print axioms singular_set_kanComplex
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'kan_of_simplices' depends on axioms: [propext, Classical.choice, Quot.sound]
'kan_fill' depends on axioms: [propext, Classical.choice, Quot.sound]
'arrow_eq_of_mk₁_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_left_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_right_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'isGroupoid_of_nerve_kan' depends on axioms: [propext, Classical.choice, Quot.sound]
'fin_val_succAbove' depends on axioms: [propext, Classical.choice, Quot.sound]
'fin_succAbove_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'fin_exists_ne_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'fin_succAbove_comm' depends on axioms: [propext, Classical.choice, Quot.sound]
'fin_succAbove_pred_of_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
'finTau_succAbove' depends on axioms: [propext, Classical.choice, Quot.sound]
'succAbove_finTau' depends on axioms: [propext, Classical.choice, Quot.sound]
'zig_base' depends on axioms: [propext, Classical.choice, Quot.sound]
'zig_comp' depends on axioms: [propext, Classical.choice, Quot.sound]
'zig_of_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'zig_inv_comp' depends on axioms: [propext, Classical.choice, Quot.sound]
'arrow_eqToHom_comp' depends on axioms: [propext]
'arrow_inv_comp' depends on axioms: [propext, Classical.choice, Quot.sound]
'zig_δ' depends on axioms: [propext, Classical.choice, Quot.sound]
'hornJ_ne_i' depends on axioms: [propext, Classical.choice, Quot.sound]
'hornJ_ne_k' depends on axioms: [propext, Classical.choice, Quot.sound]
'hornPre_spec' depends on axioms: [propext, Classical.choice]
'face_agree_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
'face_agree' depends on axioms: [propext, Classical.choice, Quot.sound]
'vtx_agree' depends on axioms: [propext, Classical.choice, Quot.sound]
'hornE_arrow' depends on axioms: [propext, Classical.choice, Quot.sound]
'hornFiller_face' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_kan_of_groupoid' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.mkPt_weights' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.continuous_to_D' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.map_eq_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.weights_map_succAbove' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.weights_map_succAbove_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.map_finTau_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.face_char' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.erase_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.sval_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.sval_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.exists_sval' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.sval_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.rfun_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.rfun_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.retr_weights' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.retr_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.retr_of_face' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.exists_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.wd_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.wd' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.fill_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.fill_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'KanAux.fill_face' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_kanComplex_iff_isGroupoid' depends on axioms: [propext, Classical.choice, Quot.sound]
'nerve_fills_inner_horns' depends on axioms: [propext, Classical.choice, Quot.sound]
'singular_set_kanComplex' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Make wipe undo itself.** In `KEEP_WIPE`, change the table to `[[0, 1], [1, 0]]`. Guess first: how many horns stay unfilled? None: the table is now Z/2, register A becomes Kan, and the assert that expects it not to be stops the run.
> - **Test the monoids in dimension 2 only.** In the monoid loop, change the `3` passed to `report` to `2`. Guess first: does the verdict change? No: the line still reads 11 of 11, because Step 1 needs only 2-horns, and Steps 2 to 4 show that a groupoid then fills every higher horn.
> - **Move the point q.** Change `Q = (0.2, 0.5, 0.3)` to `Q = (0.1, 0.3, 0.6)`. Guess first: which edge does it land on? The edge from vertex 0 to vertex 2, at (0.5714, 0.0000, 0.4286), and the assert pinned to 5/7 stops the run.

---

## The usual mistake

> [!warning]
> **Checking only the inner horns.** Every nerve fills its inner horns, because filling them is composing. Register A fills all 68 inner horns up to dimension 4 and is still not a Kan complex: the outer horn (f = wipe, h = keep) asks for an undo of wipe, and none exists. Inner horns alone define quasi-categories, a different idea.
>
> - **Expecting a unique filler.** The horn (wipe, wipe) has 2 fillers, keep and wipe. Kan asks for at least one.
> - **Calling an ordered set Kan because its nerve is a nice triangle.** The nerve of 0 < 1 < 2 realises to a solid triangle, a contractible space (one that shrinks to a point), yet 4 of its outer 2-horns at k = 0 and 4 at k = 2 are unfilled. The realisation is fine; the simplicial set is not Kan.
> - **Confusing a Kan complex with a Kan extension.** Both carry Daniel Kan's name. [Kan extensions](../07-Category%20Theory%20in%20Outline/12-kan-extensions.md) extend functors; Kan complexes are simplicial sets that fill horns.

---

## Where you meet it in real life

- **Reversible computing.** A gate set whose runs form a Kan nerve has an undo for every instruction, like flip. Register A's wipe is an erasure, the kind of step that Landauer's principle says costs energy.
- **Algebraic topology by computer.** Software that computes homology and homotopy groups stores a space as a simplicial set: finite lists of simplices and face maps, which realisation turns back into the space.
- **Homotopy type theory.** Voevodsky's model of type theory interprets every type as a Kan complex. Paths between points are edges, and the horn fillers give the composition and reversal of paths.

> **Say it back**
> A horn is a simplex with one face missing, and a Kan complex is a simplicial set that can always supply the missing face. In the nerve of a category, the inner horns ask for composites and the outer horns ask for quotients, so the nerve is Kan exactly when every arrow has an inverse. Register A's wipe cannot be undone, so the horn "wipe, then what gives keep?" stays empty; register B's flip can, so every horn fills, uniquely. The singular simplicial set of any space is Kan, because a simplex retracts onto any of its horns. Realisation and the singular set form an adjoint pair that matches Kan complexes with spaces up to homotopy.

---

## What this builds on

- [Simplicial sets](07-simplicial-sets-and-nerves.md): simplices, face maps and the nerve of a category, which this card tests for horn filling.
- [Groupoids](../08-Categories%20in%20Depth/01-groupoids-and-the-fundamental-groupoid.md): categories in which every arrow can be undone, exactly the categories whose nerves are Kan.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): two functors whose arrows correspond one for one, the shape of realisation and the singular set.
- [Homotopy](../../17-Topology/04-Homotopy/01-homotopy-and-homotopy-equivalence.md): sliding maps into each other, the sameness under which Kan complexes and spaces match.
- [Higher homotopy groups](../../17-Topology/07-Higher%20Homotopy%20and%20Mapping%20Spaces/02-higher-homotopy-groups-and-fibrations.md): the groups that Kan's combinatorial definition reproduces, and weak equivalences.
- [Singular homology](../../17-Topology/05-Homology/09-singular-homology-and-excision.md): continuous maps of simplices into a space, which are the simplices of $`\mathrm{Sing}\, Y`$.

## Where this goes next

- [Model categories](09-model-categories.md): the framework in which realisation and the singular set become a Quillen equivalence, with Kan complexes as the fibrant objects.
- [Homotopy pushouts](10-homotopy-colimits-and-quillen-adjunctions.md): gluing up to homotopy, and adjunctions such as this one that respect it.
- [Quasi-categories](11-quasi-categories.md): simplicial sets that fill only inner horns, so arrows need not be undone; every nerve is one, register A included.
- [Stable infinity-categories in outline](12-stable-infinity-categories-in-outline.md): infinity-categories in which loops and suspension can be undone.

The question this card leaves open: a Kan complex models a space in which every path can be reversed, so what model keeps paths that run only one way, such as register A's wipe?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, and every DOI was checked against its title and first author.

- Kan, Daniel M. "A Combinatorial Definition of Homotopy Groups." *Annals of Mathematics* 67, no. 2 (1958): 282–312. [doi:10.2307/1970006](https://doi.org/10.2307/1970006). The extension condition on horns and homotopy groups defined from simplices.
- Milnor, John. "The Geometric Realization of a Semi-Simplicial Complex." *Annals of Mathematics* 65, no. 2 (1957): 357–362. [doi:10.2307/1969967](https://doi.org/10.2307/1969967). Geometric realisation and its cell structure.
- Quillen, Daniel G. *Homotopical Algebra*. Lecture Notes in Mathematics 43. Springer, 1967. [doi:10.1007/BFb0097438](https://doi.org/10.1007/BFb0097438). Model categories, and realisation with the singular set as an equivalence of homotopy theories.
- Goerss, Paul G., and John F. Jardine. *Simplicial Homotopy Theory*. Birkhäuser, 1999; Modern Birkhäuser Classics, 2009. [doi:10.1007/978-3-0346-0189-4](https://doi.org/10.1007/978-3-0346-0189-4). Chapter I: horns, Kan complexes, nerves of groupoids, the realisation adjunction and the proof that it is a Quillen equivalence.
- May, J. Peter. *Simplicial Objects in Algebraic Topology*. University of Chicago Press, 1967; reissued 1992. [Publisher page](https://press.uchicago.edu/ucp/books/book/chicago/S/bo5956688.html). Chapter I: Kan complexes and their combinatorial homotopy groups.
