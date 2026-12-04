# Primitive permutation groups: a transitive group that keeps no nontrivial system of blocks, and Jordan's theorem that a primitive group with a 3-cycle contains A_n

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Primitive permutation groups

---

## General Overview

Label the corners of a square 1, 2, 3, 4, going round. The square has 8 symmetries: 4 turns and 4 flips. Each one shuffles the corners, and together they form the group $`D_4`$ of order 8. Any corner can be carried to any other, so the group is **transitive**: it has one orbit ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md)).

Yet the symmetries respect a hidden pattern. Corners 1 and 3 sit on one diagonal, and 2 and 4 on the other. Every turn and every flip sends a diagonal to a diagonal. So the pair {1, 3} always moves as a unit: it lands on itself or on {2, 4}, never half on each.

A set of points that moves as a unit like this is a **block**. A transitive group with a block other than a single point or the whole set is **imprimitive**: it shuffles the points by first shuffling the blocks. A transitive group with no such block is **primitive**. The square is imprimitive. The pentagon's 10 symmetries are primitive, because 5 points cannot be cut into equal blocks.

Primitivity lets a few small moves force a huge group. Jordan's theorem says that a primitive group on $`n`$ points that contains one 3-cycle contains every even shuffle. Take the two shuffles (1 2 3 4 5) and (1 2 3) of five points. Their group is primitive and holds a 3-cycle, so it holds all 60 even shuffles of five points. Both generators are even, so it holds nothing else: it is $`A_5`$.

**A transitive group is primitive when no set of points other than one point or all of them always moves as a unit; the blocks match the subgroups between a point's stabiliser and the whole group, and a primitive group that contains one 3-cycle contains every even shuffle.**

**What kind of fact this is:** definitions (block, primitive) and four theorems, all proved on this card in Why it works: the match between blocks and subgroups, that 2-transitive groups are primitive, that a normal subgroup of a primitive group is transitive, and Jordan's 3-cycle theorem. Jordan's prime-cycle theorem and the O'Nan–Scott theorem are stated with a source.

### The picture: the square's two diagonals move as units

```mermaid
flowchart LR
    S["the square's 8 symmetries<br/>shuffle corners 1, 2, 3, 4"] --> A["block {1, 3}<br/>one diagonal"]
    S --> B["block {2, 4}<br/>the other diagonal"]
    A <-->|"quarter turn, or a flip<br/>across a side's midline"| B
    A -->|"half turn, or a flip<br/>across a diagonal"| A
```

Every one of the 8 moves either keeps both diagonals in place or swaps them. No move splits a diagonal.

---

## The formula

Notation first, in words. The group $`G`$ shuffles the points 1 to $`n`$. A point is written $`\alpha`$ (alpha). The **stabiliser** $`G_\alpha`$ is the set of moves that leave $`\alpha`$ where it is. For a set of points $`B`$ and a move $`g`$, the set $`gB`$ is where $`g`$ sends the points of $`B`$. The **set stabiliser** $`G_B`$ is the set of moves that carry $`B`$ onto itself. The sign $`\varnothing`$ is the empty set, and $`\langle x, y\rangle`$ is the group made by combining $`x`$ and $`y`$ in every way.

A set $`B`$ is a **block** when every move sends it onto itself or off it completely:

```math
gB = B \quad\text{or}\quad gB \cap B = \varnothing \qquad\text{for every } g \text{ in } G
```

**Read it aloud:** each move either keeps the set as it is or moves it to points it does not share.

The blocks through a point match the subgroups $`H`$ that sit between that point's stabiliser and $`G`$. A block goes to its set stabiliser, and a subgroup goes to the points it can send $`\alpha`$ to, written $`H\alpha`$:

```math
B \;\longmapsto\; G_B, \qquad H \;\longmapsto\; H\alpha, \qquad \lvert B\rvert = [\,G_B : G_\alpha\,]
```

**Read it aloud:** a block gives the subgroup that keeps it, a subgroup gives the points it reaches from alpha, and the block's size is the stabiliser's index in that subgroup.

On the square, the block {1, 3} gives a subgroup of order 4 above a stabiliser of order 2, and 4 ÷ 2 = 2 is the size of the block. So a transitive group on at least two points is primitive exactly when its point stabiliser is a **maximal subgroup**, one with no subgroup strictly between it and the whole group.

Jordan's theorem uses that structure to build a whole alternating group from one 3-cycle:

```math
G \text{ primitive on } n \text{ points and } G \text{ holds a 3-cycle} \;\Longrightarrow\; A_n \subseteq G
```

**Read it aloud:** if a primitive group holds one 3-cycle, it holds every even shuffle of its points, so it is $`A_n`$ or $`S_n`$.

For $`G = \langle (1\ 2\ 3\ 4\ 5),\ (1\ 2\ 3)\rangle`$, Jordan gives at least the 60 members of $`A_5`$, and the code finds exactly 60.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`n`$, $`p`$ | how many points are shuffled; a prime | 4 corners; 5 corners | more ways to cut into blocks, unless $`n`$ is prime |
| $`G`$ | the group of moves | $`D_4`$, order 8 | a bigger group breaks more blocks |
| $`g`$, $`h`$, $`e`$ | moves in $`G`$; do-nothing | the quarter turn (1 2 3 4) | — |
| $`\alpha`$, $`\beta`$, $`\gamma`$, $`\delta`$, $`\varepsilon`$ | points; $`\alpha`$ is the chosen one | corner 1 | — |
| $`G_\alpha`$ | the stabiliser: moves fixing $`\alpha`$ | do nothing, and the flip (2 4): order 2 | a bigger stabiliser leaves less room above it |
| $`B`$, $`gB`$, $`\Delta`$ | a block; where $`g`$ sends it; a full set in Jordan's proof (Step 5) | {1, 3}; the quarter turn sends it to {2, 4} | — |
| $`G_B`$ | the set stabiliser: moves carrying $`B`$ onto itself | order 4 for {1, 3} | — |
| $`H`$, $`H\alpha`$, $`[H : G_\alpha]`$ | a subgroup above $`G_\alpha`$; the points it reaches from $`\alpha`$; its number of cosets of $`G_\alpha`$ | $`G_B`$; {1, 3}; 2 | a bigger $`H`$ gives a bigger block |
| $`S_n`$, $`A_n`$, $`\lvert X\rvert`$, $`\varnothing`$ | all shuffles of $`n`$ points; the even ones; the size of a set; the empty set | $`S_4`$: 24; $`A_5`$: 60 | — |
| $`N`$ | a normal subgroup of $`G`$ | $`\{e, (1\ 3)(2\ 4)\}`$ in $`D_4`$ | — |
| $`\langle x, y\rangle`$ | the group made from $`x`$ and $`y`$ | $`\langle (1\ 2\ 3\ 4\ 5), (1\ 2\ 3)\rangle`$, order 60 | — |
| $`D_4`$, $`D_5`$, $`S_3 \wr S_2`$ | the square's 8 symmetries; the pentagon's 10; the 72 shuffles of six points that keep the triples {1, 2, 3} and {4, 5, 6} together | 8, 10, 72 | — |

### When it holds

- **The group is transitive.** Without it, subgroups above the stabiliser stop matching blocks, and the code's two lists come apart (Try changing).
- **Blocks are tested against every move.** The quarter turn sends {1, 2} to {2, 3}, a partial overlap, so {1, 2} is no block.
- **Jordan needs primitivity.** $`S_3 \wr S_2`$ holds (1 2 3) but keeps the block {1, 2, 3}: 72 members, not the 360 of $`A_6`$.
- **Jordan needs a 3-cycle.** $`D_5`$ is primitive but holds no 3-cycle: 10 members, not 60.
- **Finitely many points.** The counts and Jordan's argument assume a finite set.

---

## Why it works

### Step 0: moves carry blocks to blocks, and the moves that keep a block form a subgroup

If $`B`$ is a block, so is every image $`gB`$. Suppose some move $`h`$ sent $`gB`$ to a set that overlaps it only partly. Then the move $`g^{-1} h g`$ (do $`g`$, then $`h`$, then undo $`g`$) would send $`B`$ to a set that overlaps $`B`$ only partly, which a block forbids.

The moves that keep $`B`$ in place form a subgroup. It contains the stabiliser of each point of $`B`$ and sits inside $`G`$. Everything below reads off that sandwich.

### Step 1: a block's images cut the points into equal pieces

Pick a block $`B`$ in a transitive group. Every point lies in some image $`gB`$, since some move carries a point of $`B`$ there. Two images either coincide or share nothing. So the images split the points into pieces of equal size: a **system of blocks**.

On the square the images of {1, 3} are {1, 3} and {2, 4}. Two blocks of size 2 make 4 points.

Equal pieces mean the block size divides $`n`$. When $`n`$ is a prime $`p`$, the only sizes are 1 and $`p`$. So **every transitive group of prime degree is primitive**. The pentagon's group $`D_5`$ and the group $`\langle (1\ 2\ 3\ 4\ 5), (1\ 2\ 3)\rangle`$ are both transitive on 5 points, through the 5-cycle, so both are primitive.

### Step 2: blocks through a point match the subgroups above its stabiliser

Fix the point $`\alpha`$. Send a block $`B`$ through $`\alpha`$ to its set stabiliser $`G_B`$. Send a subgroup $`H`$ above $`G_\alpha`$ to the set $`H\alpha`$ of points it can carry $`\alpha`$ to. The two trips undo each other.

On the square, with $`\alpha`$ = corner 1:

- $`G_1`$ is do-nothing and the flip (2 4) across the diagonal through 1 and 3: order 2.
- The moves keeping {1, 3} are do-nothing, the half turn (1 3)(2 4), and the flips (2 4) and (1 3): order 4.
- That subgroup carries corner 1 to corners 1 and 3 only, which gives back the block {1, 3}.

By orbit-stabiliser applied to $`H`$, the block $`H\alpha`$ has $`\lvert H\rvert / \lvert G_\alpha\rvert`$ points: 4 ÷ 2 = 2.

<details>
<summary>Detailed proof: the two trips undo each other</summary>

**Block to subgroup and back.** Let $`B`$ be a block through $`\alpha`$, and $`H = G_B`$. Any $`g`$ in $`G_\alpha`$ sends $`B`$ to a set that holds $`\alpha`$, so it meets $`B`$, and so it equals $`B`$: $`G_\alpha`$ sits inside $`H`$. Every $`h`$ in $`H`$ sends $`\alpha`$ into $`B`$, so $`H\alpha`$ lies inside $`B`$. For a point $`\beta`$ of $`B`$, transitivity gives some $`g`$ with $`g\alpha = \beta`$. Then $`gB`$ meets $`B`$ at $`\beta`$, so $`gB = B`$ and $`g`$ is in $`H`$. So $`H\alpha = B`$.

**Subgroup to block and back.** Let $`H`$ contain $`G_\alpha`$, and $`B = H\alpha`$. Suppose $`gB`$ meets $`B`$: $`g h \alpha = h' \alpha`$ for some $`h`$, $`h'`$ in $`H`$. Then $`h'^{-1} g h`$ fixes $`\alpha`$, so it lies in $`G_\alpha`$, inside $`H`$. So $`g`$ is in $`H`$, and $`gB = gH\alpha = H\alpha = B`$. So $`B`$ is a block. A move keeps $`B`$ exactly when it lies in $`H`$, by the same argument, so $`G_B = H`$.

**The size.** $`H`$ acts transitively on $`B`$, and its stabiliser of $`\alpha`$ is $`G_\alpha`$. Orbit-stabiliser gives $`\lvert B\rvert = [H : G_\alpha]`$.

</details>

The trivial block $`\{\alpha\}`$ matches $`G_\alpha`$ itself, and the block of all points matches $`G`$. So a nontrivial block exists exactly when a subgroup sits strictly between them. **Primitive means the point stabiliser is maximal.** The code finds blocks both ways, by testing every set of points against every move and by testing which unions of cosets of $`G_\alpha`$ are subgroups, and the two lists agree for all five groups.

### Step 3: a 2-transitive group is primitive

A group is **2-transitive** when it can carry any ordered pair of different points to any other such pair. In the same way it is 3-transitive, 4-transitive and so on when it carries any ordered list of that many different points to any other such list; each level implies the ones below it. $`S_4`$ and $`A_5`$ are; the code confirms that the pair (1, 2) reaches all $`n(n-1)`$ ordered pairs.

Suppose a 2-transitive group had a block $`B`$ with two points $`\alpha`$, $`\beta`$ and missing some point $`\gamma`$. Some move fixes $`\alpha`$ and sends $`\beta`$ to $`\gamma`$. Its image of $`B`$ shares $`\alpha`$ with $`B`$, so it equals $`B`$. But it holds $`\gamma`$, which $`B`$ does not. That is a contradiction, so no such block exists.

The converse fails. $`D_5`$ is primitive but not 2-transitive: a pentagon's symmetry keeps neighbouring corners neighbours, so the pair (1, 2) never goes to (1, 3).

### Step 4: a normal subgroup of a primitive group is transitive

A **normal subgroup** $`N`$ is one that every conjugation leaves in place: $`g N g^{-1} = N`$ for every $`g`$ ([The isomorphism theorems](../../03-Algebra/08-Groups/09-isomorphism-theorems-and-correspondence.md)). Its orbits form a system of blocks. The reason is that $`g`$ carries the $`N`$-orbit of $`\alpha`$ to the $`N`$-orbit of $`g\alpha`$, because $`gN = Ng`$.

In a primitive group those blocks must be single points or everything. Single points would mean $`N`$ moves nothing, so $`N`$ holds only do-nothing. So **every normal subgroup other than do-nothing is transitive**.

The square shows the failure. Its normal subgroup $`\{e, (1\ 3)(2\ 4)\}`$, the half turn, has orbits {1, 3} and {2, 4}: exactly the diagonals. In $`S_4`$, the normal subgroup of the 3 double swaps with do-nothing, 4 moves in all, is transitive on the 4 corners. The code builds, for each move, the smallest normal subgroup holding it. Every normal subgroup other than do-nothing contains one of these, and in $`S_4`$, $`D_5`$ and $`A_5`$ all of them are transitive.

### Step 5: Jordan's theorem, by growing a set

Call a set $`\Delta`$ (delta) of points **full** when $`G`$ holds every even shuffle of $`\Delta`$ that fixes the other points. A 3-cycle's three points form a full set, because its two powers and do-nothing are all the even shuffles of three points.

Take a largest full set $`\Delta`$. If it is not every point, it is not a block, since $`G`$ is primitive. So some move $`g`$ sends $`\Delta`$ to a set $`g\Delta`$ that overlaps $`\Delta`$ without equalling it. That set is full too, since $`G`$ holds every conjugate of what it holds.

Two overlapping full sets supply a 3-cycle with two points in $`\Delta`$ and one outside. That 3-cycle and the even shuffles of $`\Delta`$ give every 3-cycle on $`\Delta`$ plus one point. Every even shuffle is a product of 3-cycles ([A_n is simple for n at least 5](../../03-Algebra/08-Groups/13-simplicity-of-alternating-groups.md)). So $`\Delta`$ plus that point is full, against the choice of $`\Delta`$ as largest. Hence $`\Delta`$ is every point and $`A_n \subseteq G`$. Since $`A_n`$ is exactly half of $`S_n`$, a group of shuffles that contains it is $`A_n`$ itself or all of $`S_n`$: its size is a multiple of the size of $`A_n`$ and divides the size of $`S_n`$.

<details>
<summary>Detailed proof: finding the 3-cycle and growing the set</summary>

Pick $`\alpha`$ in both $`\Delta`$ and $`g\Delta`$, and $`\beta`$ in $`g\Delta`$ but not in $`\Delta`$.

**If the overlap has a second point $`\gamma`$,** the 3-cycle $`(\alpha\ \gamma\ \beta)`$ is an even shuffle of $`g\Delta`$, so it is in $`G`$.

**If the overlap is $`\alpha`$ alone,** pick $`\gamma`$, $`\delta`$ in $`\Delta`$ and a third point $`\varepsilon`$ in $`g\Delta`$, all different from $`\alpha`$ and $`\beta`$. Both $`(\alpha\ \gamma\ \delta)`$ and $`(\alpha\ \beta\ \varepsilon)`$ are in $`G`$. Two 3-cycles that share exactly one point make all 60 even shuffles of their five points; the code checks this for (1 2 3) and (3 4 5), and any five labels behave the same way. That group holds $`(\alpha\ \gamma\ \beta)`$.

**Growing.** Now $`G`$ holds $`(\alpha\ \gamma\ \beta)`$ with $`\alpha`$, $`\gamma`$ in $`\Delta`$. Conjugating it by even shuffles of $`\Delta`$ moves $`\alpha`$ and $`\gamma`$ to any ordered pair of points of $`\Delta`$. With 4 or more points the even shuffles reach every ordered pair. With exactly 3, the rotations and the inverse 3-cycles reach them all. So $`G`$ holds every 3-cycle $`(x\ y\ \beta)`$ with $`x`$, $`y`$ in $`\Delta`$. Together with the 3-cycles inside $`\Delta`$, these are all the 3-cycles on $`\Delta`$ plus $`\beta`$. They make every even shuffle of that larger set, so it is full.

</details>

For the overview's example: $`\langle (1\ 2\ 3\ 4\ 5), (1\ 2\ 3)\rangle`$ is primitive by Step 1 and holds a 3-cycle, so it contains all 60 members of $`A_5`$. Both generators are even, so every product of them is even, and the group lies inside $`A_5`$. So it is $`A_5`$. The code reaches the same 60 by multiplying out every product and comparing with the even shuffles of five points, counted by out-of-order pairs.

### Step 6: two relatives of Jordan's theorem, and where they are used

- **A transposition.** A primitive group that holds one swap of two points is all of $`S_n`$. The proof is Step 5 with swaps in place of 3-cycles. [Solvable by radicals](../05-Fields%20and%20Galois%20Theory/07-solvability-by-radicals-and-the-quintic.md) reaches $`S_5`$ for the Galois group of $`x^5 - x - 1`$ by a direct lemma on a 5-cycle and a swap. Primitivity gives a second road: that group is transitive on 5 roots, so primitive, and it holds a swap (found by reducing mod 2), so it is $`S_5`$. The code confirms that a 5-cycle and a swap make all 120 shuffles of five points.
- **A prime cycle (stated).** Jordan proved in 1873 that a primitive group on $`n`$ points holding a $`p`$-cycle, for a prime $`p \le n - 3`$, contains $`A_n`$ (Dixon and Mortimer, chapter 3). The bound matters: $`D_5`$ holds the 5-cycle (1 2 3 4 5), and $`5 > 5 - 3`$, so the theorem says nothing, and indeed $`D_5`$ has only 10 members.

### Step 7: the O'Nan–Scott theorem, stated

A **minimal normal subgroup** is a normal subgroup, other than do-nothing, with no smaller such subgroup inside it. The **socle** of a finite group is the subgroup made by all its minimal normal subgroups. A **simple group** is one whose only normal subgroups are itself and do-nothing. The O'Nan–Scott theorem, stated here and not proved, says a primitive group's socle is a product of copies of one simple group, and sorts primitive groups into a few types (Cameron, chapter 4). Two types appear on this card:

- **Affine:** the socle is abelian (its moves commute) and acts like the translations of a grid. $`S_4`$ is one, with socle the double swaps and do-nothing; $`D_5`$ is another, with socle its 5 turns.
- **Almost simple:** the socle is one simple group whose moves do not all commute, as for $`A_5`$ on 5 points.

The theorem turns questions about primitive groups into questions about simple groups ([Finite simple groups in outline](06-finite-simple-groups-in-outline.md)).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the square's moves | 4 turns + 4 flips | 8 |
| corner 1's orbit | 8 ÷ 2, by orbit-stabiliser | 4: transitive |
| corner 1's stabiliser $`G_1`$ | do-nothing, flip (2 4) | 2 |
| moves keeping {1, 3} | do-nothing, (1 3)(2 4), (2 4), (1 3) | 4 |
| block size from the subgroup | 4 ÷ 2 | 2 = size of {1, 3} |
| the block system | images of {1, 3} | {1, 3}, {2, 4}: **imprimitive** |
| pentagon block sizes | divisors of 5 | 1 or 5: **primitive** |
| Jordan's group | primitive, holds (1 2 3), generators even | **$`A_5`$, 60 members** |

The square's corners split into two diagonals that always travel together. The five-point group has no such split, and one 3-cycle is enough to force all 60 even shuffles.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop primitivity: $`S_3 \wr S_2`$, with the 3-cycle (1 2 3) | 72 members, not the 360 of $`A_6`$; the 3-cycle (1 2 4) is missing | the block {1, 2, 3} stops 3-cycles from crossing between the triples |
| Drop the 3-cycle: $`D_5`$, primitive | 10 members, not 60; no 3-cycles at all | primitivity alone forces nothing |
| Drop transitivity: $`\langle (1\ 2\ 3)\rangle`$ on 5 points | 3 members | points 4 and 5 are never reached |
| Take transitive as primitive: $`D_4`$ | normal subgroup $`\{e, (1\ 3)(2\ 4)\}`$ with orbits {1, 3}, {2, 4} | a normal subgroup can be intransitive once blocks exist |

The code prints every row.

---

## Code, from first principles, and it actually runs

The code builds each group by multiplying its generators until nothing new appears. It then finds blocks by two independent roads. Road one tests every set of points through point 1 against every move. Road two tests which unions of cosets of the stabiliser are closed under multiplication, which never mentions blocks. The two lists must agree. For each block the code also finds its set stabiliser directly, as the moves that carry the block onto itself; it must be the subgroup road two found, and the block's size must be its index over the stabiliser of point 1. A third road checks Jordan's conclusion: the generated group is compared with the even shuffles of five points, found by counting out-of-order pairs in all 120 shuffles.

### Python

```python
# Primitive permutation groups and blocks -- the check behind the card.
# Standard library only.  A permutation of n points is a tuple p with p[i] the
# image of point i (points 0..n-1 here, printed as 1..n).  Blocks are found
# twice: by testing every subset against every move (road one), and from the
# subgroups that sit between a point stabiliser and the group (road two).
from itertools import combinations, permutations

def mul(p, q):                                # p after q: q acts first
    return tuple(p[q[i]] for i in range(len(q)))

def closure(gens):                            # every product of the generators
    e = tuple(range(len(gens[0])))
    group, todo = {e}, [e]
    while todo:
        g = todo.pop()
        for s in gens:
            h = mul(s, g)
            if h not in group:
                group.add(h)
                todo.append(h)
    return group

def cyc(n, *cycles):                          # build a permutation from 1-based cycles
    p = list(range(n))
    for c in cycles:
        for a, b in zip(c, c[1:] + c[:1]):
            p[a - 1] = b - 1
    return tuple(p)

def even(p):                                  # parity by counting out-of-order pairs
    return sum(p[i] > p[j] for i, j in combinations(range(len(p)), 2)) % 2 == 0

def yn(claim):
    return "yes" if claim else "no"

def show(points):
    return "{" + ", ".join(str(x + 1) for x in sorted(points)) + "}"

def blocks_by_test(G, n):                     # road one: gB = B or gB misses B, for every g
    out = []
    for k in range(2, n):
        for rest in combinations(range(1, n), k - 1):
            B = {0, *rest}
            if all({g[x] for x in B} == B or not ({g[x] for x in B} & B) for g in G):
                out.append(frozenset(B))
    return out

def blocks_by_subgroups(G, n):                # road two: subgroups H with G_0 < H < G
    out, stab = [], {g for g in G if g[0] == 0}
    for k in range(2, n):
        for rest in combinations(range(1, n), k - 1):
            T = {0, *rest}
            H = {g for g in G if g[0] in T}   # union of the cosets of G_0 landing in T
            if all(mul(a, b) in H for a in H for b in H):
                out.append((frozenset(T), len(H), len(stab)))
    return out

def transitive(G, n):
    return {g[0] for g in G} == set(range(n))

def two_transitive(G, n):                     # does (1, 2) reach every ordered pair?
    return len({(g[0], g[1]) for g in G}) == n * (n - 1)

def normal_closures(G):                       # smallest normal subgroup holding each g
    inv = {g: next(h for h in G if mul(g, h) == tuple(range(len(g)))) for g in G}
    return [closure(sorted({mul(mul(x, g), inv[x]) for x in G})) for g in G if g != tuple(range(len(g)))]

def three_cycles(G):
    return [g for g in G if sum(g[i] != i for i in range(len(g))) == 3 and mul(g, mul(g, g)) == tuple(range(len(g)))]

D4 = closure([cyc(4, [1, 2, 3, 4]), cyc(4, [2, 4])])            # the square's corners, in order
S4 = closure([cyc(4, [1, 2, 3, 4]), cyc(4, [1, 2])])
D5 = closure([cyc(5, [1, 2, 3, 4, 5]), cyc(5, [2, 5], [3, 4])])  # the pentagon's corners
J = closure([cyc(5, [1, 2, 3, 4, 5]), cyc(5, [1, 2, 3])])       # Jordan's example
W = closure([cyc(6, [1, 2, 3]), cyc(6, [1, 2]), cyc(6, [1, 4], [2, 5], [3, 6])])
groups = [("D4 on the square", D4, 4), ("S4", S4, 4), ("D5 on the pentagon", D5, 5),
          ("<(1 2 3 4 5), (1 2 3)>", J, 5), ("S3 wr S2", W, 6)]

print("group                    | order | transitive | 2-transitive | blocks with 1 | primitive")
verdict = {}
for name, G, n in groups:
    road1 = blocks_by_test(G, n)
    road2 = blocks_by_subgroups(G, n)
    assert sorted(map(sorted, road1)) == sorted(sorted(T) for T, _, _ in road2)  # two roads agree
    for T, h, s in road2:                     # |B| = [G_B : G_1], G_B = the moves carrying B onto itself
        GB = {g for g in G if {g[x] for x in T} == T}
        assert GB == {g for g in G if g[0] in T} and len(GB) == len(T) * s
    verdict[name] = transitive(G, n) and not road1
    print(f"{name:24} | {len(G):5} | {yn(transitive(G, n)):10} | {yn(two_transitive(G, n)):12} | "
          f"{', '.join(show(B) for B in road1) or 'none':13} | {yn(verdict[name])}")
    for T, h, s in road2:
        print(f"  block {show(T)} <-> subgroup of order {h} over the stabiliser's {s}: index {h // s}")

sys4 = sorted({frozenset(g[x] for x in (0, 2)) for g in D4}, key=sorted)
print("D4's block system, the orbit of {1, 3}:", ", ".join(show(B) for B in sys4))
st1, stB = len({g for g in D4 if g[0] == 0}), len({g for g in D4 if {g[0], g[2]} == {0, 2}})
print("in D4: stabiliser of corner 1 has", st1, "members; stabiliser of the block {1, 3} has", stB)
r2 = closure([cyc(4, [1, 3], [2, 4])])
print("D4's normal subgroup {e, (1 3)(2 4)}: orbits", ", ".join(show({g[x] for g in r2}) for x in (0, 1)))
for name, G, n in groups[1:4]:
    sizes = sorted({len(N) for N in normal_closures(G)})
    print(f"{name}: normal closures of size {sizes}, all transitive: "
          f"{yn(all(transitive(N, n) for N in normal_closures(G)))}")
    assert all(transitive(N, n) for N in normal_closures(G))       # primitive => normal is transitive

A5 = {p for p in permutations(range(5)) if even(p)}
print("Jordan: <(1 2 3 4 5), (1 2 3)> has", len(J), "members; all even:", yn(all(even(g) for g in J)),
      "| even shuffles of 5:", len(A5), "| equal:", yn(J == A5))
share1 = closure([cyc(5, [1, 2, 3]), cyc(5, [3, 4, 5])])
share2 = closure([cyc(5, [1, 2, 3]), cyc(5, [2, 3, 4])])
print("two 3-cycles sharing one point generate", len(share1), "| sharing two points:", len(share2))
quintic = closure([cyc(5, [1, 2, 3, 4, 5]), cyc(5, [1, 2])])
all5 = len(list(permutations(range(5))))
A6 = sum(even(p) for p in permutations(range(6)))
print("5-cycle and a swap (primitive, prime degree) generate", len(quintic), "| all shuffles of 5:", all5)
print("drop primitive, S3 wr S2: has (1 2 3):", yn(cyc(6, [1, 2, 3]) in W), "| order", len(W),
      "against A6's", A6, "| holds (1 2 4):", yn(cyc(6, [1, 2, 4]) in W))
print("drop the 3-cycle, D5: primitive", yn(verdict["D5 on the pentagon"]), "| 3-cycles",
      len(three_cycles(D5)), "| order", len(D5), "against", len(A5))
C3 = closure([cyc(5, [1, 2, 3])])
print("drop transitive, <(1 2 3)> on 5 points: transitive", yn(transitive(C3, 5)), "| order", len(C3))
assert len(D4) == 8 and len(D5) == 10 and len(S4) == 24 and len(W) == 72 and (st1, stB) == (2, 4)  # orders against counts
assert J == A5 and len(share1) == 60 and len(share2) == 12 and len(quintic) == all5
assert [verdict[k] for k, _, _ in groups] == [False, True, True, True, False]
assert [two_transitive(G, n) for _, G, n in groups] == [False, True, False, True, False]
assert not three_cycles(D5) and cyc(6, [1, 2, 4]) not in W and not transitive(C3, 5)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
group                    | order | transitive | 2-transitive | blocks with 1 | primitive
D4 on the square         |     8 | yes        | no           | {1, 3}        | no
  block {1, 3} <-> subgroup of order 4 over the stabiliser's 2: index 2
S4                       |    24 | yes        | yes          | none          | yes
D5 on the pentagon       |    10 | yes        | no           | none          | yes
<(1 2 3 4 5), (1 2 3)>   |    60 | yes        | yes          | none          | yes
S3 wr S2                 |    72 | yes        | no           | {1, 2, 3}     | no
  block {1, 2, 3} <-> subgroup of order 36 over the stabiliser's 12: index 3
D4's block system, the orbit of {1, 3}: {1, 3}, {2, 4}
in D4: stabiliser of corner 1 has 2 members; stabiliser of the block {1, 3} has 4
D4's normal subgroup {e, (1 3)(2 4)}: orbits {1, 3}, {2, 4}
S4: normal closures of size [4, 12, 24], all transitive: yes
D5 on the pentagon: normal closures of size [5, 10], all transitive: yes
<(1 2 3 4 5), (1 2 3)>: normal closures of size [60], all transitive: yes
Jordan: <(1 2 3 4 5), (1 2 3)> has 60 members; all even: yes | even shuffles of 5: 60 | equal: yes
two 3-cycles sharing one point generate 60 | sharing two points: 12
5-cycle and a swap (primitive, prime degree) generate 120 | all shuffles of 5: 120
drop primitive, S3 wr S2: has (1 2 3): yes | order 72 against A6's 360 | holds (1 2 4): no
drop the 3-cycle, D5: primitive yes | 3-cycles 0 | order 10 against 60
drop transitive, <(1 2 3)> on 5 points: transitive no | order 3
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Primitive permutation groups and blocks -- the same check as the Python, in Rust.
// No crates.  A permutation of n points is a Vec p with p[i] the image of point i
// (points 0..n-1 here, printed as 1..n).  Blocks are found twice: by testing every
// subset against every move (road one), and from the subgroups that sit between a
// point stabiliser and the group (road two).
use std::collections::BTreeSet;
type Perm = Vec<usize>;
type Group = BTreeSet<Perm>;

fn mul(p: &Perm, q: &Perm) -> Perm { q.iter().map(|&x| p[x]).collect() } // p after q
fn id(n: usize) -> Perm { (0..n).collect() }

fn closure(gens: &[Perm]) -> Group {               // every product of the generators
    let e = id(gens[0].len());
    let (mut group, mut todo) = (Group::new(), vec![e.clone()]);
    group.insert(e);
    while let Some(g) = todo.pop() {
        for s in gens {
            let h = mul(s, &g);
            if group.insert(h.clone()) { todo.push(h) }
        }
    }
    group
}

fn cyc(n: usize, cycles: &[&[usize]]) -> Perm {    // a permutation from 1-based cycles
    let mut p = id(n);
    for c in cycles {
        for i in 0..c.len() { p[c[i] - 1] = c[(i + 1) % c.len()] - 1 }
    }
    p
}

fn even(p: &Perm) -> bool {                        // parity by out-of-order pairs
    let mut k = 0;
    for i in 0..p.len() { for j in i + 1..p.len() { if p[i] > p[j] { k += 1 } } }
    k % 2 == 0
}

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn show(points: &BTreeSet<usize>) -> String {
    let v: Vec<String> = points.iter().map(|x| (x + 1).to_string()).collect();
    format!("{{{}}}", v.join(", "))
}

fn subsets_with_0(n: usize) -> Vec<BTreeSet<usize>> { // sizes 2..n-1, in Python's order
    let mut out = Vec::new();
    for k in 2..n {
        let mut c: Vec<usize> = (1..k).collect();
        loop {
            out.push(std::iter::once(0).chain(c.iter().copied()).collect());
            let mut i = k - 1;
            while i > 0 && c[i - 1] == n - k + i { i -= 1 }
            if i == 0 { break }
            c[i - 1] += 1;
            for j in i..k - 1 { c[j] = c[j - 1] + 1 }
        }
    }
    out
}

fn image(g: &Perm, b: &BTreeSet<usize>) -> BTreeSet<usize> { b.iter().map(|&x| g[x]).collect() }
fn blocks_by_test(g: &Group, n: usize) -> Vec<BTreeSet<usize>> { // road one
    subsets_with_0(n).into_iter().filter(|b| g.iter().all(|x| {
        let gb = image(x, b);
        gb == *b || gb.is_disjoint(b)
    })).collect()
}

fn blocks_by_subgroups(g: &Group, n: usize) -> Vec<(BTreeSet<usize>, usize, usize)> { // road two
    let stab = g.iter().filter(|x| x[0] == 0).count();
    let mut out = Vec::new();
    for t in subsets_with_0(n) {
        let h: Group = g.iter().filter(|x| t.contains(&x[0])).cloned().collect();
        if h.iter().all(|a| h.iter().all(|b| h.contains(&mul(a, b)))) { out.push((t, h.len(), stab)) }
    }
    out
}

fn transitive(g: &Group, n: usize) -> bool { g.iter().map(|x| x[0]).collect::<BTreeSet<_>>().len() == n }
fn two_transitive(g: &Group, n: usize) -> bool {
    g.iter().map(|x| (x[0], x[1])).collect::<BTreeSet<_>>().len() == n * (n - 1)
}

fn normal_closures(g: &Group) -> Vec<Group> {      // smallest normal subgroup holding each g
    let n = g.iter().next().unwrap().len();
    let inv = |x: &Perm| g.iter().find(|h| mul(x, h) == id(n)).unwrap().clone();
    g.iter().filter(|x| **x != id(n)).map(|x| {
        let gens: Vec<Perm> = g.iter().map(|y| mul(&mul(y, x), &inv(y))).collect::<Group>().into_iter().collect();
        closure(&gens)
    }).collect()
}

fn three_cycles(g: &Group) -> usize {
    g.iter().filter(|x| (0..x.len()).filter(|&i| x[i] != i).count() == 3 && mul(x, &mul(x, x)) == id(x.len())).count()
}

fn all_perms(n: usize) -> Vec<Perm> {              // every shuffle of n points
    if n == 0 { return vec![vec![]] }
    let mut out = Vec::new();
    for p in all_perms(n - 1) {
        for i in 0..n { let mut q = p.clone(); q.insert(i, n - 1); out.push(q) }
    }
    out
}

fn main() {
    let d4 = closure(&[cyc(4, &[&[1, 2, 3, 4]]), cyc(4, &[&[2, 4]])]);
    let s4 = closure(&[cyc(4, &[&[1, 2, 3, 4]]), cyc(4, &[&[1, 2]])]);
    let d5 = closure(&[cyc(5, &[&[1, 2, 3, 4, 5]]), cyc(5, &[&[2, 5], &[3, 4]])]);
    let j = closure(&[cyc(5, &[&[1, 2, 3, 4, 5]]), cyc(5, &[&[1, 2, 3]])]);
    let w = closure(&[cyc(6, &[&[1, 2, 3]]), cyc(6, &[&[1, 2]]), cyc(6, &[&[1, 4], &[2, 5], &[3, 6]])]);
    let groups: Vec<(&str, &Group, usize)> = vec![("D4 on the square", &d4, 4), ("S4", &s4, 4),
        ("D5 on the pentagon", &d5, 5), ("<(1 2 3 4 5), (1 2 3)>", &j, 5), ("S3 wr S2", &w, 6)];
    println!("group                    | order | transitive | 2-transitive | blocks with 1 | primitive");
    let mut verdict = Vec::new();
    for (name, g, n) in &groups {
        let road1 = blocks_by_test(g, *n);
        let road2 = blocks_by_subgroups(g, *n);
        assert!(road1 == road2.iter().map(|r| r.0.clone()).collect::<Vec<_>>()); // two roads agree
        assert!(road2.iter().all(|(t, _, s)| { let gb: Group = g.iter().filter(|x| image(x, t) == *t).cloned().collect();
            gb == g.iter().filter(|x| t.contains(&x[0])).cloned().collect::<Group>() && gb.len() == t.len() * s })); // |B| = [G_B : G_1]
        let prim = transitive(g, *n) && road1.is_empty();
        verdict.push(prim);
        let bl: Vec<String> = road1.iter().map(show).collect();
        let bl = if bl.is_empty() { "none".to_string() } else { bl.join(", ") };
        println!("{:24} | {:5} | {:10} | {:12} | {:13} | {}", name, g.len(), yn(transitive(g, *n)),
                 yn(two_transitive(g, *n)), bl, yn(prim));
        for (t, h, s) in &road2 {
            println!("  block {} <-> subgroup of order {} over the stabiliser's {}: index {}", show(t), h, s, h / s);
        }
    }
    let sys4: BTreeSet<BTreeSet<usize>> = d4.iter().map(|g| [g[0], g[2]].into_iter().collect()).collect();
    println!("D4's block system, the orbit of {{1, 3}}: {}", sys4.iter().map(show).collect::<Vec<_>>().join(", "));
    let blk: BTreeSet<usize> = [0, 2].into_iter().collect();
    let (st1, stb) = (d4.iter().filter(|g| g[0] == 0).count(), d4.iter().filter(|g| image(g, &blk) == blk).count());
    println!("in D4: stabiliser of corner 1 has {} members; stabiliser of the block {{1, 3}} has {}", st1, stb);
    let r2 = closure(&[cyc(4, &[&[1, 3], &[2, 4]])]);
    let orb = |x: usize| -> BTreeSet<usize> { r2.iter().map(|g| g[x]).collect() };
    println!("D4's normal subgroup {{e, (1 3)(2 4)}}: orbits {}, {}", show(&orb(0)), show(&orb(1)));
    for (name, g, n) in &groups[1..4] {
        let ncs = normal_closures(g);
        let sizes: BTreeSet<usize> = ncs.iter().map(|x| x.len()).collect();
        let all_t = ncs.iter().all(|x| transitive(x, *n));
        println!("{}: normal closures of size {:?}, all transitive: {}", name, sizes.iter().collect::<Vec<_>>(), yn(all_t));
        assert!(all_t);                                  // primitive => normal is transitive
    }
    let a5: Group = all_perms(5).into_iter().filter(even).collect();
    println!("Jordan: <(1 2 3 4 5), (1 2 3)> has {} members; all even: {} | even shuffles of 5: {} | equal: {}",
             j.len(), yn(j.iter().all(even)), a5.len(), yn(j == a5));
    let share1 = closure(&[cyc(5, &[&[1, 2, 3]]), cyc(5, &[&[3, 4, 5]])]);
    let share2 = closure(&[cyc(5, &[&[1, 2, 3]]), cyc(5, &[&[2, 3, 4]])]);
    println!("two 3-cycles sharing one point generate {} | sharing two points: {}", share1.len(), share2.len());
    let quintic = closure(&[cyc(5, &[&[1, 2, 3, 4, 5]]), cyc(5, &[&[1, 2]])]);
    let all5 = all_perms(5).len();
    let a6 = all_perms(6).iter().filter(|p| even(p)).count();
    println!("5-cycle and a swap (primitive, prime degree) generate {} | all shuffles of 5: {}", quintic.len(), all5);
    println!("drop primitive, S3 wr S2: has (1 2 3): {} | order {} against A6's {} | holds (1 2 4): {}",
             yn(w.contains(&cyc(6, &[&[1, 2, 3]]))), w.len(), a6, yn(w.contains(&cyc(6, &[&[1, 2, 4]]))));
    println!("drop the 3-cycle, D5: primitive {} | 3-cycles {} | order {} against {}",
             yn(verdict[2]), three_cycles(&d5), d5.len(), a5.len());
    let c3 = closure(&[cyc(5, &[&[1, 2, 3]])]);
    println!("drop transitive, <(1 2 3)> on 5 points: transitive {} | order {}", yn(transitive(&c3, 5)), c3.len());
    assert!(d4.len() == 8 && d5.len() == 10 && s4.len() == 24 && w.len() == 72 && (st1, stb) == (2, 4)); // orders against counts
    assert!(j == a5 && share1.len() == 60 && share2.len() == 12 && quintic.len() == all5);
    assert!(verdict == vec![false, true, true, true, false]);
    assert!(groups.iter().map(|(_, g, n)| two_transitive(g, *n)).collect::<Vec<_>>() == vec![false, true, false, true, false]);
    assert!(three_cycles(&d5) == 0 && !w.contains(&cyc(6, &[&[1, 2, 4]])) && !transitive(&c3, 5));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
group                    | order | transitive | 2-transitive | blocks with 1 | primitive
D4 on the square         |     8 | yes        | no           | {1, 3}        | no
  block {1, 3} <-> subgroup of order 4 over the stabiliser's 2: index 2
S4                       |    24 | yes        | yes          | none          | yes
D5 on the pentagon       |    10 | yes        | no           | none          | yes
<(1 2 3 4 5), (1 2 3)>   |    60 | yes        | yes          | none          | yes
S3 wr S2                 |    72 | yes        | no           | {1, 2, 3}     | no
  block {1, 2, 3} <-> subgroup of order 36 over the stabiliser's 12: index 3
D4's block system, the orbit of {1, 3}: {1, 3}, {2, 4}
in D4: stabiliser of corner 1 has 2 members; stabiliser of the block {1, 3} has 4
D4's normal subgroup {e, (1 3)(2 4)}: orbits {1, 3}, {2, 4}
S4: normal closures of size [4, 12, 24], all transitive: yes
D5 on the pentagon: normal closures of size [5, 10], all transitive: yes
<(1 2 3 4 5), (1 2 3)>: normal closures of size [60], all transitive: yes
Jordan: <(1 2 3 4 5), (1 2 3)> has 60 members; all even: yes | even shuffles of 5: 60 | equal: yes
two 3-cycles sharing one point generate 60 | sharing two points: 12
5-cycle and a swap (primitive, prime degree) generate 120 | all shuffles of 5: 120
drop primitive, S3 wr S2: has (1 2 3): yes | order 72 against A6's 360 | holds (1 2 4): no
drop the 3-cycle, D5: primitive yes | 3-cycles 0 | order 10 against 60
drop transitive, <(1 2 3)> on 5 points: transitive no | order 3
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves three of the card's theorems in general, and checks the card's numbers for the square and for five points.

- Take a primitive group of shuffles of finitely many points that holds one 3-cycle. Then it contains every even shuffle, all of $`A_n`$.
- Take a transitive group on at least two points. Then it is primitive exactly when a point's stabiliser is a maximal subgroup.
- In a primitive group, every normal subgroup other than do-nothing is transitive.
- The square's 8 moves are all different, and they carry corner 1 to every corner.
- Every move of the square sends the diagonal {1, 3} onto itself or off it, and its images are the two diagonals.
- The quarter turn sends {1, 2} to {2, 3}, so {1, 2} is no block.
- In the square's group, corner 1's stabiliser has 2 members and the moves keeping {1, 3} number 4.
- The half turn's orbits are the two diagonals.
- (1 2 3) is a 3-cycle, and both (1 2 3 4 5) and (1 2 3) are even.
- 5 is prime, and its only divisors are 1 and 5.
- Take $`A_5`$, the even shuffles of five points. Then it has 60 members.

Left to the Python and Rust checks: finding every block two ways, 2-transitivity, each move's smallest normal subgroup, Jordan's group of 60, and What breaks.

```lean
-- Primitive permutation groups: a primitive group of permutations of a finite set that holds a 3-cycle contains the alternating group, a transitive action is primitive exactly when a point stabiliser is maximal, and a normal subgroup of a primitive group other than the trivial one is transitive.
import Mathlib.GroupTheory.GroupAction.Jordan
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.Perm.Cycle.Concrete

open Equiv Equiv.Perm MulAction

/-- Jordan's theorem: a group of permutations of finitely many points that acts primitively
(transitively, with no block other than single points and the whole set) and holds one
3-cycle contains every even permutation, the alternating group `A_n`. -/
theorem primitive_group_with_three_cycle_contains_alternating
    {α : Type*} [Fintype α] [DecidableEq α] (G : Subgroup (Perm α))
    (hG : IsPreprimitive G α) {g : Perm α} (h3 : g.IsThreeCycle) (hg : g ∈ G) :
    alternatingGroup α ≤ G := by
  exact alternatingGroup_le_of_isPreprimitive_of_isThreeCycle_mem hG h3 hg

/-- A transitive action on a set with at least two points is primitive exactly when the
stabiliser of a point is a maximal subgroup: no subgroup sits strictly between it and the
whole group. -/
theorem primitive_iff_stabilizer_maximal
    {G X : Type*} [Group G] [MulAction G X] [IsPretransitive G X] [Nontrivial X] (a : X) :
    IsPreprimitive G X ↔ IsCoatom (stabilizer G a) := by
  exact (isCoatom_stabilizer_iff_preprimitive (G := G) a).symm

/-- In a primitive group of permutations, every normal subgroup other than the trivial one
is transitive. -/
theorem normal_subgroup_of_primitive_is_transitive
    {α : Type*} (G : Subgroup (Perm α)) (hG : IsPreprimitive G α)
    (N : Subgroup G) (hN : N.Normal) (hN1 : N ≠ ⊥) :
    IsPretransitive N α := by
  have hQ : IsQuasiPreprimitive G α := inferInstance
  apply hQ.isPretransitive_of_normal
  intro hfix
  apply hN1
  rw [eq_bot_iff]
  intro n hn
  rw [Subgroup.mem_bot]
  apply Subtype.ext
  ext x
  have hx : x ∈ fixedPoints N α := by rw [hfix]; trivial
  exact hx ⟨n, hn⟩

/-- The square's 8 symmetries acting on its corners, labelled 0, 1, 2, 3 going round
(the card's corners 1, 2, 3, 4): 4 turns and 4 flips. -/
def squareMoves : List (Perm (Fin 4)) :=
  [1, c[0, 1, 2, 3], c[0, 2] * c[1, 3], c[0, 3, 2, 1],
   c[1, 3], c[0, 2], c[0, 1] * c[2, 3], c[0, 3] * c[1, 2]]

/-- The image of a set of corners under a move. -/
def imageOf (g : Perm (Fin 4)) (B : Finset (Fin 4)) : Finset (Fin 4) := B.map g.toEmbedding

-- 8 distinct moves, and any corner can be carried to any other: the action is transitive.
example : squareMoves.length = 8 ∧ squareMoves.Nodup := by decide
example : ∀ j : Fin 4, ∃ g ∈ squareMoves, g 0 = j := by decide

-- The diagonal {1, 3} (here {0, 2}) is a block: every move keeps it or moves it off itself.
example : ∀ g ∈ squareMoves,
    imageOf g {0, 2} = {0, 2} ∨ Disjoint (imageOf g {0, 2}) {0, 2} := by decide

-- Its images are the two diagonals {1, 3} and {2, 4}.
example : (squareMoves.map (fun g => imageOf g {0, 2})).toFinset = {{0, 2}, {1, 3}} := by decide

-- {1, 2} is no block: the quarter turn sends it to {2, 3}, a partial overlap.
example : imageOf c[0, 1, 2, 3] {0, 1} = {1, 2} := by decide

-- The stabiliser of corner 1 has 2 members, the stabiliser of the block {1, 3} has 4,
-- and 4 / 2 = 2 is the block's size.
example : (squareMoves.filter (fun g => g 0 = 0)).length = 2 := by decide
example : (squareMoves.filter (fun g => imageOf g {0, 2} = {0, 2})).length = 4 := by decide

-- The half turn's orbits are the two diagonals.
example : ({0, 2} : Finset (Fin 4)).image (fun x => (c[0, 2] * c[1, 3] : Perm (Fin 4)) x) = {0, 2} ∧
    ({1, 3} : Finset (Fin 4)).image (fun x => (c[0, 2] * c[1, 3] : Perm (Fin 4)) x) = {1, 3} := by
  decide

-- Jordan's example on five points: (1 2 3) is a 3-cycle and both generators are even.
example : (c[0, 1, 2] : Perm (Fin 5)).IsThreeCycle := by
  rw [← card_support_eq_three_iff]; decide
example : sign (c[0, 1, 2, 3, 4] : Perm (Fin 5)) = 1 ∧ sign (c[0, 1, 2] : Perm (Fin 5)) = 1 := by
  decide

-- 5 is prime, so a block's size, which divides 5, is 1 or 5.
example : Nat.Prime 5 := by decide
example : Nat.divisors 5 = {1, 5} := by decide

-- The even shuffles of five points number 60.
example : Fintype.card (alternatingGroup (Fin 5)) = 60 := by decide

#print axioms primitive_group_with_three_cycle_contains_alternating
#print axioms primitive_iff_stabilizer_maximal
#print axioms normal_subgroup_of_primitive_is_transitive
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'primitive_group_with_three_cycle_contains_alternating' depends on axioms: [propext, Classical.choice, Quot.sound]
'primitive_iff_stabilizer_maximal' depends on axioms: [propext, Classical.choice, Quot.sound]
'normal_subgroup_of_primitive_is_transitive' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's groups, so expect some runs to stop.
> - **Guess first: a swap of neighbours for the square's flip.** Change `cyc(4, [2, 4])` to `cyc(4, [1, 2])`. The group grows to all 24 of $`S_4`$, the diagonals stop being a block, and the orders assert stops the run.
> - **Guess first: a swap in Jordan's group.** Change `cyc(5, [1, 2, 3])` in `J` to `cyc(5, [1, 2])`. The group becomes all 120 shuffles, the transposition case of Step 6, and the assert comparing it with $`A_5`$ stops the run.
> - **Guess first: a double swap there instead.** Use `cyc(5, [1, 2], [3, 4])`. The group is still the 60 of $`A_5`$ and every check passes, though Jordan's theorem no longer explains it: no 3-cycle was given.
> - **Guess first: break transitivity.** In `W`, change `cyc(6, [1, 2, 3])` to `cyc(6, [1, 2, 4])`. The group has 48 members and orbits {1, 2, 4, 5} and {3, 6}. Road one finds 1 block, road two 6 subgroups, and the first assert stops the run.

---

## The usual mistake

> [!warning]
> **Treating any tidy split of the points as a block system.** The split {1, 2}, {3, 4} of the square looks as neat as the diagonals, but the quarter turn sends {1, 2} to {2, 3}, which overlaps {1, 2} in one corner. A block must survive every move in the group, not the ones that happen to be checked. The square has exactly one nontrivial block system, the two diagonals.
>
> - **Transitive taken as primitive.** $`D_4`$ reaches every corner and still keeps the diagonals.
> - **Primitive taken as 2-transitive.** $`D_5`$ is primitive but never sends the neighbours (1, 2) to the non-neighbours (1, 3).
> - **Jordan without primitivity.** $`S_3 \wr S_2`$ holds (1 2 3) and has 72 members, not 360.
> - **The prime-cycle version on a long cycle.** $`D_5`$ holds a 5-cycle on 5 points, but $`5 > 5 - 3`$: 10 members, not 60.

---

## Where you meet it in real life

- **Galois groups of polynomials.** A polynomial of prime degree that cannot be factored has a transitive Galois group, so a primitive one. One swap then forces the full symmetric group. [Solvable by radicals](../05-Fields%20and%20Galois%20Theory/07-solvability-by-radicals-and-the-quintic.md) reaches the same $`S_5`$ for $`x^5 - x - 1`$ by a direct lemma on a 5-cycle and a swap; primitivity gives a second road.
- **Puzzle cubes.** The moves of the standard puzzle cube can carry any corner sticker to any other corner sticker. The stickers on one corner piece always travel together, so they form a block, and the action is imprimitive. The blocks split every position into two parts: where the corner pieces sit, and how each one is twisted.
- **Computer algebra.** Programs that compute with permutation groups test for blocks early. A block system lets them split one large problem into a shuffle of blocks and a shuffle within a block. [The Schreier-Sims algorithm](05-schreier-sims-algorithm.md) is the companion tool for the size of the group.
- **Random generation.** Two random shuffles of $`n`$ points almost always make $`A_n`$ or $`S_n`$. The first proof of this, from 1969, shows that the group they make is usually primitive and then applies Jordan-type theorems ([Commuting probability and random generation](09-commuting-probability-and-random-generation.md)).

> **Say it back**
> A block is a set of points that every move keeps whole: it lands on itself or completely elsewhere. A transitive group is primitive when its only blocks are single points and the whole set. The blocks through a point match the subgroups between that point's stabiliser and the group, so primitive means the stabiliser is maximal. Prime degree, or 2-transitivity, forces primitivity, and a normal subgroup of a primitive group is transitive. Jordan's theorem then says that one 3-cycle in a primitive group brings in every even shuffle, as for $`\langle (1\ 2\ 3\ 4\ 5), (1\ 2\ 3)\rangle = A_5`$.

---

## What this builds on

- [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): orbits, stabilisers and orbit-stabiliser, used to size every block.
- [Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md): cycle notation, $`S_n`$, and even and odd shuffles.
- [A_n is simple for n at least 5](../../03-Algebra/08-Groups/13-simplicity-of-alternating-groups.md): 3-cycles make every even shuffle, the last step of Jordan's proof.
- [The isomorphism theorems](../../03-Algebra/08-Groups/09-isomorphism-theorems-and-correspondence.md): normal subgroups and a correspondence between subgroups, the model for the match between blocks and subgroups.

## Where this goes next

- [The Schreier-Sims algorithm](05-schreier-sims-algorithm.md): the next card. It computes a permutation group's size from its generators through a chain of stabilisers, without listing all its members.
- [Finite simple groups in outline](06-finite-simple-groups-in-outline.md): Iwasawa's criterion proves groups simple from a primitive action, and O'Nan–Scott leads primitive groups back to simple ones.
- [Coxeter groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/11-coxeter-groups.md): groups made by reflections, among them $`S_n`$ itself, whose actions on cosets give further primitive and imprimitive examples.

Jordan's theorem says when a primitive group must be huge. The question this card leaves is how large a primitive group can be when it does not contain $`A_n`$; later bounds answer it, and Dixon and Mortimer survey them in chapter 5.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Dixon, John D., and Brian Mortimer. *Permutation Groups*. Graduate Texts in Mathematics 163, Springer, 1996. [doi:10.1007/978-1-4612-0731-3](https://doi.org/10.1007/978-1-4612-0731-3). Blocks and primitivity (chapter 1), Jordan's theorems (chapter 3), the structure of a primitive group (chapter 4), and bounds on the orders of primitive groups (chapter 5).
- Robinson, Derek J. S. *A Course in the Theory of Groups*, 2nd ed. Graduate Texts in Mathematics 80, Springer, 1996. [doi:10.1007/978-1-4419-8594-1](https://doi.org/10.1007/978-1-4419-8594-1). Chapter 7, finite permutation groups: transitivity, primitivity and multiple transitivity.
- Cameron, Peter J. *Permutation Groups*. London Mathematical Society Student Texts 45, Cambridge University Press, 1999. [doi:10.1017/CBO9780511623677](https://doi.org/10.1017/CBO9780511623677). Chapter 4 states and discusses the O'Nan–Scott theorem.
