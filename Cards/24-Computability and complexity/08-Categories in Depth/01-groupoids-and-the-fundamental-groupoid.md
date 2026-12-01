# Groupoids: categories where every arrow can be undone, and van Kampen for a circle whose two arcs overlap in two pieces

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Groupoids

---

## General Overview

A delivery robot drives on a circular test track 400 m round. Two cameras watch it. Camera 1 sees an arc U from −40 m to 240 m, the north side. Camera 2 sees an arc V from 160 m to 440 m (that is, back to 40 m), the south side. Their views overlap in two separate pieces: one around the depot a at 0 m, one around the gate b at 200 m.

Neither camera sees a whole lap. How many laps has the robot made, judged only from what the cameras saw? [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md) glues loop groups (loops at one base point, up to deformation), but it needs an overlap in one piece. Forced onto this overlap, it answers wrongly: no loops at all.

The fix keeps two base points, a and b, one per overlap piece, and records paths between them. Paths can be reversed and chained, so they form a **groupoid**: a category in which every arrow can be undone. Glued, the two cameras' groupoids give one basic loop, "out through U, back through V", and the integers as the circle's loop group.

**A groupoid is a category whose every arrow has an inverse; it splits into connected pieces, each equivalent to a single group, and gluing fundamental groupoids on one base point per piece of the overlap computes loop groups that the one-base-point van Kampen theorem cannot.**

**What kind of fact this is:** groupoid, vertex group and fundamental groupoid are definitions. The splitting into pieces equivalent to groups is a theorem proved on this card in Why it works. Van Kampen's theorem for groupoids is a theorem stated with its key steps and a named source (Brown, *Topology and Groupoids*, Chapter 6, and Brown's 1967 paper).

### The picture: one track, two cameras, an overlap in two pieces

<p align="center"><img src="../figures/groupoids-and-the-fundamental-groupoid.svg" alt="A grey circle, the 400 m track, with point a on the right and b on the left. A red arc U runs over the top from just below a to just below b; a dashed blue arc V runs under the bottom from just above b to just above a. Two thick black pieces on the track around a and around b mark where both cameras see." width="420"></p>

Drawn to scale: the track has radius 120 drawing units, centre (210, 170), with a at (330.0, 170.0) and b at (90.0, 170.0). Arc U, drawn at radius 138, runs from (321.6, 251.1) over the top to (98.4, 251.1). Arc V, drawn at radius 102, runs from (127.5, 110.0) under the bottom to (292.5, 110.0). The thick overlap pieces lie on the track itself, from (307.1, 240.5) to (307.1, 99.5) around a and from (112.9, 99.5) to (112.9, 240.5) around b.

---

## The formula

Notation first, in words. Here $`U`$ is an open set, not the universal machine of shelf 01. A **groupoid** is a category ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)) in which every arrow $`f : x \to y`$ has an inverse $`f^{-1} : y \to x`$, with $`f^{-1} \circ f = \mathrm{id}_x`$ and $`f \circ f^{-1} = \mathrm{id}_y`$. A group is a groupoid with one object.

At each object $`x`$, the arrows from $`x`$ back to $`x`$ form a group, the **vertex group** $`G(x) = \mathrm{Hom}(x, x)`$. Two objects lie in the same **connected piece** (a component) when some arrow joins them.

The **fundamental groupoid** $`\pi_1(X, A)`$ of a space $`X`$ on a set $`A`$ of base points has the points of $`A`$ as objects. Its arrows $`x \to y`$ are paths from $`x`$ to $`y`$, two paths counting as one when one deforms into the other with both ends held still. Chaining is "run one, then the other". With $`A`$ a single point $`x_0`$, it is the loop group $`\pi_1(X, x_0)`$ of [The fundamental group](../../17-Topology/04-Homotopy/03-the-fundamental-group.md).

Van Kampen's theorem for groupoids. Let open sets $`U`$ and $`V`$ cover $`X`$, and let $`A`$ meet every path-connected piece of $`U`$, of $`V`$ and of $`U \cap V`$. Then:

```math
\pi_1(X, A) \;\cong\; \pi_1(U, A) \;+_{\pi_1(U \cap V,\, A)}\; \pi_1(V, A)
```

**Read it aloud:** the paths of the whole space between base points are the two pieces' paths glued along the overlap's paths.

The gluing $`+_S`$ is a pushout ([Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md)): all chains of arrows from both pieces, with each overlap arrow's two readings set equal.

On the track, with $`A = \{a, b\}`$:

```math
\pi_1(U, A) = \{\, \mathrm{id}_a, \mathrm{id}_b, u, u^{-1} \,\}, \qquad \pi_1(V, A) = \{\, \mathrm{id}_a, \mathrm{id}_b, v, v^{-1} \,\}, \qquad \pi_1(U \cap V, A) = \{\, \mathrm{id}_a, \mathrm{id}_b \,\}, \qquad G(a) = \{\, (v^{-1} \circ u)^n : n \in \mathbb{Z} \,\} \cong \mathbb{Z}
```

**Read it aloud:** camera 1 has one path class from a to b, the north route u, plus its reverse and the two stay-puts; camera 2 has the same with the south route v; the overlap joins nothing; so the loops at a are "north out, south back" run n times, one per whole number n.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$; $`U`$, $`V`$ | the space; two open sets covering it | the track, 400 m round; camera 1's arc (−40 m, 240 m), camera 2's arc (160 m, 440 m) | widen both arcs: the overlap pieces grow but stay two |
| $`U \cap V`$ | the overlap | 2 pieces, around a and around b | one piece: the group form applies |
| $`A`$; $`a`$, $`b`$ | the base points, one per overlap piece; the two used here | depot at 0 m, gate at 200 m | more points: more objects, same vertex groups |
| $`\pi_1(X, A)`$ | the fundamental groupoid: paths between base points up to deformation | on $`\{a, b\}`$: infinitely many, a copy of $`\mathbb{Z}`$ between any two base points; for each arc alone 4, for the overlap 2 | — |
| $`f`$, $`f^{-1}`$, $`\mathrm{id}_x`$ | an arrow, its inverse, the do-nothing arrow at $`x`$ | u and $`u^{-1}`$ | — |
| $`G(x)`$ | the vertex group: arrows from $`x`$ back to $`x`$ | $`G(a) \cong \mathbb{Z}`$, the laps | — |
| $`u`$, $`v`$ | north route and south route, a to b; inverses written U and V in the code | one class each | — |
| $`n`$; $`\mathbb{Z}`$ | net laps, anticlockwise positive; the integers | the robot's route: 1 | — |
| $`+_S`$ | pushout: glue two pieces along a shared part $`S`$ | glued along identities only | more overlap arrows: more gluing |
| $`p`$; $`t_x`$; $`E`$ | a base object; a chosen arrow from $`p`$ to $`x`$; the squash of a piece onto $`G(p)`$ | the first plane; one arrow to each of the 7 planes | — |
| $`k`$; $`\lvert G\rvert`$ | objects in a connected piece; its vertex group's size | planes in $`\mathbb{F}_2^3`$: 7 and 6 | arrows grow as $`k^2 \lvert G\rvert`$ |
| $`\mathbb{F}_2^3`$, $`\mathrm{GL}`$ | lists of 3 bits added without carry; the invertible matrices | 16 subspaces, 512 arrows | — |

### When it holds

- **Every arrow invertible.** Drop it and the splitting fails: the category of finite sets with all functions has arrows from 3 points to 1 point and none back that undo them.
- **The pieces are open.** As in the group form, a path must cut into finitely many stretches, each inside one camera's view. With closed sets a path can cross between them infinitely often near a shared point, so the cutting step of the proof breaks. For tame closed sets, like these two arcs closed up, the answer survives by a longer proof; for wild ones the formula itself can fail.
- **A base point in every piece of the overlap.** With $`A = \{a\}`$ alone, the overlap piece around b has no base point. The north stretch from a cannot be tied back, and the formula answers "trivial group, 0 laps" for a robot that drove 1 lap.

---

## Why it works

### Step 0: keep every piece of the overlap, by keeping a point in each

The group form of van Kampen cuts a loop into stretches, each in one piece, and ties every cut point to one base point through the overlap. A cut point near b cannot reach a without leaving the overlap.

The groupoid form ties each cut point to the base point of its own overlap piece. The building blocks become paths between base points, which need a category with several objects.

### Step 1: a groupoid splits into connected pieces

"Some arrow joins x to y" is an equivalence relation. It is reflexive (the identity), symmetric (the inverse) and transitive (chaining). So the objects fall into connected pieces, and no arrow runs between pieces.

The house example shows it. Take every subspace of $`\mathbb{F}_2^3`$, the lists of 3 bits added without carry. Take as arrows the linear isomorphisms between subspaces (invertible maps that keep sums). The search finds 16 subspaces and 512 arrows. Every arrow has an inverse among them.

| Piece | Objects $`k`$ | Vertex group order | Arrows $`k^2 \lvert G\rvert`$ |
| --- | ---: | ---: | ---: |
| the zero space | 1 | 1 | 1 |
| lines | 7 | 1 | 49 |
| planes | 7 | 6 | 294 |
| the whole space | 1 | 168 | 168 |

The pieces are the dimensions 0 to 3, and the arrows total 1 + 49 + 294 + 168 = 512, as the search found.

### Step 2: vertex groups along an arrow are the same group

Take an arrow $`f : x \to y`$. Send each loop $`g`$ at $`x`$ to $`f \circ g \circ f^{-1}`$ at $`y`$: walk back along $`f`$, do $`g`$, walk forward again. This keeps chains, and sending a loop $`h`$ at $`y`$ to $`f^{-1} \circ h \circ f`$ undoes it. So $`G(x) \cong G(y)`$ throughout a connected piece. The code checks it on two planes: conjugating by one arrow keeps chains and carries the 6 symmetries of one onto the 6 of the other.

The isomorphism depends on the choice of $`f`$. That is why a groupoid is not just a list of groups: it remembers the many ways the pieces' points are identified.

### Step 3: each connected piece is equivalent to its vertex group

Fix a base object $`p`$ in a connected piece. For every object $`x`$ choose one arrow $`t_x : p \to x`$, with $`t_p`$ the identity. Send every arrow $`f : x \to y`$ to a loop at $`p`$:

```math
E(f) = t_y^{-1} \circ f \circ t_x
```

**Read it aloud:** go from the base object out to $`x`$, follow $`f`$, then come home from $`y`$.

$`E`$ is a functor from the piece to the one-object groupoid $`G(p)`$: the inner $`t_y \circ t_y^{-1}`$ cancels, so $`E(g \circ f) = E(g) \circ E(f)`$. It is one-for-one on each hom-set (the arrows from one object to another). It is faithful, because $`f = t_y \circ E(f) \circ t_x^{-1}`$ recovers $`f`$. It is full, because any loop $`g`$ at $`p`$ is $`E(t_y \circ g \circ t_x^{-1})`$. Its target has the single object $`p`$, which $`E`$ reaches, so it is essentially surjective at once. So by the test on [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md), full, faithful and essentially surjective, $`E`$ is an equivalence. The single object with its group is a skeleton of the piece.

On the planes: 7 objects, 294 arrows, and $`E`$ keeps every chain and matches each hom-set of 6 arrows one for one with the group of 6. A connected piece with $`k`$ objects therefore has $`k^2 \lvert G\rvert`$ arrows: $`\lvert G\rvert`$ for each ordered pair.

<details>
<summary>Detailed proof: any groupoid is equivalent to a disjoint union of groups</summary>

Pick one object $`p_i`$ in each connected piece $`i`$. Let $`\mathcal{S}`$ be the groupoid whose objects are the $`p_i`$ and whose arrows are the vertex groups $`G(p_i)`$, with no arrows between different $`p_i`$.

The inclusion of $`\mathcal{S}`$ is full, because there are no arrows between pieces to miss. It is faithful, as any inclusion is. It is essentially surjective, because each object $`x`$ in piece $`i`$ is joined to $`p_i`$ by an arrow, which is an isomorphism since it has an inverse.

So the inclusion is an equivalence, and the map $`E`$ above, built piece by piece, is an equivalence back. Choosing the arrows $`t_x`$ for all objects at once uses the axiom of choice when there are infinitely many. Higgins, *Categories and Groupoids*, treats it in full.

</details>

### Step 4: the fundamental groupoids of the pieces

Each camera's arc is an interval, so any two paths in it with the same ends deform into each other: slide each point straight along the arc. So $`\pi_1(U, \{a, b\})`$ has exactly one arrow between any two of a and b: 4 arrows, generated by the north route u. Likewise $`\pi_1(V, \{a, b\})`$ has 4, generated by the south route v.

The overlap is two short arcs, a in one and b in the other. No path in it joins a to b. Each arc is again an interval, so the only arrows are $`\mathrm{id}_a`$ and $`\mathrm{id}_b`$: 2 arrows.

### Step 5: van Kampen for groupoids

The proof follows the group form, with one change.

1. **Every path is spelled.** A path between base points is cut, by compactness, into stretches each inside U or inside V. Every cut point lies in the overlap. Tie it to the base point of its own overlap piece by a path inside that piece. The path becomes a chain of arrows of $`\pi_1(U, A)`$ and $`\pi_1(V, A)`$.
2. **The overlap rules hold.** An overlap arrow read in U and read in V is one path of X, so its two readings must be equal.
3. **No other rule appears.** A deformation between two paths is a map from a square. Cut the square into small squares, each inside U or V, and tie every grid point to its own base point. Crossing one small square changes the spelling only by a rule inside one piece or by an overlap rule.

Step 1 needs $`A`$ to meet every piece of the overlap, which is the whole point. Step 3's bookkeeping is long; it is written out in Brown, *Topology and Groupoids*, Chapter 6, and in Brown's 1967 paper. This card states it with these key steps.

### Step 6: the pushout is the free groupoid, and its loops are the integers

The overlap supplies only identities, so the gluing merges the two copies of a, and of b, and nothing else. The pushout is the **free groupoid** on two arrows $`u, v : a \to b`$: all chains of $`u`$, $`v`$, $`u^{-1}`$, $`v^{-1}`$ that fit end to end, with only "an arrow next to its own inverse cancels" as a rule.

```mermaid
flowchart LR
    O["overlap groupoid<br/>id at a, id at b"] --> GU["camera 1: u, a to b"]
    O --> GV["camera 2: v, a to b"]
    GU --> P["pushout: free groupoid on u and v"]
    GV --> P
    P --> L["loops at a: (v⁻¹ ∘ u)ⁿ, the integers"]
```

Schematic. The words below are written in running order, left to right, as in the code: "uV" means run u, then $`v^{-1}`$, which is the composite $`v^{-1} \circ u`$. Capital U and V in a word are the reversed routes $`u^{-1}`$ and $`v^{-1}`$, not the camera arcs; the names are chosen so that uV reads "out through U, back through V".

Read a reduced word from a. Its first letter is u or v, which lands at b. From b the next letter is U or V, but never the inverse of the letter before. So after u comes V, and after v comes U. A reduced word from a back to a is therefore $`(\mathrm{uV})^n`$ or $`(\mathrm{vU})^n`$, the inverse of $`(\mathrm{uV})^n`$. Up to 6 letters there are exactly 7 such words: the empty word and two of each length 2, 4 and 6.

They are all different loops. Send u to +1 half-lap, v to −1 half-lap, and the inverses to the opposite signs. Cancelling a pair removes +1 and −1 together, so reducing a word never changes its count. It sends $`(\mathrm{uV})^n`$ to $`2n`$ half-laps: n laps. Different n, different loops. So:

```math
\pi_1(\text{circle}, a) = G(a) \cong \mathbb{Z}, \qquad (v^{-1} \circ u)^n \mapsto n
```

**Read it aloud:** the circle's loop group is the integers, and a loop's integer is how many times it goes out through U and back through V.

This is the result of [The circle's fundamental group is the integers](../../17-Topology/04-Homotopy/04-fundamental-group-of-the-circle.md), reached here by gluing alone, with no unrolling.

---

## Worked numbers, by hand

The robot drives through the waypoints 0, 1000, 880, 1200 and 400 m, counted along the track with no wrap-round. Each time it enters an overlap piece different from the last one, the camera arc it crossed gives a letter. Returning to the same overlap piece gives no letter: that stretch stayed inside one arc, where every path is the identity.

| Step | Arithmetic | Value |
| --- | --- | --- |
| 0 to 1000 m | a, b, a, b, a, b: north, south, north, south, north | u V u V u |
| 1000 to 880 m and back | a detour inside camera 1 from b to b | no letter |
| on to 1200 m | b to a through the south | V |
| 1200 back to 400 m | a to b south, b to a north, twice | v U v U |
| the raw word | 10 letters | uVuVuVvUvU |
| cancel neighbours | V v, then u U, then V v, then u U | **uV** |
| read the loop | $`(\mathrm{uV})^1`$ | **1 lap anticlockwise** |
| check by distance | 400 m ÷ 400 m | 1 |
| check by half-laps | +1 for u and V, −1 for v and U: total 2 | 2 ÷ 2 = 1 |

The robot ends at the depot having made 1 net lap, and the two cameras' records alone prove it.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Base point a only | camera 1 has 1 arrow at a, camera 2 has 1: trivial group; the route read from a alone writes no letter, 0 laps; true 1 | the overlap piece around b has no base point, so van Kampen's hypothesis fails |
| Letters never cancelled | 10 ÷ 2 = 5 laps; true 1 | a stretch driven forward then back was counted twice |
| Plane piece counted as objects × group | 7 × 6 = 42 arrows; true 294 | every ordered pair of objects carries a full copy of the group |

The code prints every row.

---

## Code, from first principles, and it actually runs

Part 1 builds the groupoid of subspaces of $`\mathbb{F}_2^3`$ by searching all 512 bit matrices, finds its pieces, and checks the arrow count against $`k^2 \lvert \mathrm{GL}\rvert`$, a second road. It also checks that $`E`$ keeps chains on the planes. Part 2 drives the robot metre by metre and reads the laps three ways: by distance (the covering-space road), by the reduced word, and by half-laps. A fourth reading, with base point a alone, gives the first mistake's answer.

### Python

```python
# Groupoids and the fundamental groupoid -- the check behind the card.  Only math
# is imported, for GL's size and the figure.  Part 1 builds a finite groupoid by brute force:
# the subspaces of F2^3 with their linear isomorphisms.  Part 2 runs van Kampen
# for groupoids on a 400 m circular track watched by two overlapping cameras.
import math

# ---- part 1: a point of F2^3 is 3 bits, adding is XOR; a matrix is 3 columns ----
SUBS = [s for s in (frozenset(x for x in range(8) if m >> x & 1) for m in range(256))
        if 0 in s and all(x ^ y in s for x in s for y in s)]
SUBS.sort(key=lambda s: (len(s), sorted(s)))
MATS = [(i & 7, i >> 3 & 7, i >> 6) for i in range(512)]
def apply(m, x): return (m[0] if x & 1 else 0) ^ (m[1] if x & 2 else 0) ^ (m[2] if x & 4 else 0)
def comp(g, f): d = dict(g); return tuple((x, d[y]) for x, y in f)        # f first, then g
def yn(c): return 'yes' if c else 'no'
def inv(f): return tuple(sorted((y, x) for x, y in f))
n = len(SUBS)
hom = {}                                  # an arrow S -> T: a matrix restricted to S, onto T
for i in range(n):
    for j in range(n):
        maps = (tuple((x, apply(m, x)) for x in sorted(SUBS[i])) for m in MATS)
        hom[i, j] = sorted({f for f in maps if sorted(y for _, y in f) == sorted(SUBS[j])})
total = sum(len(h) for h in hom.values())
undo = all(inv(f) in hom[j, i] for (i, j), h in hom.items() for f in h)
comps, seen = [], set()                   # connected pieces, by following arrows
for i in range(n):
    if i not in seen:
        piece = [j for j in range(n) if hom[i, j]]
        seen |= set(piece); comps.append(piece)
def gl(d): return math.prod(2 ** d - 2 ** k for k in range(d))          # road two
sizes = [len(c) for c in comps]
vgroups = [len(hom[c[0], c[0]]) for c in comps]
formula = sum(len(c) ** 2 * gl(len(SUBS[c[0]]).bit_length() - 1) for c in comps)
print(f"subspaces of F2^3: {n}; arrows found by search: {total}; every arrow undone: {yn(undo)}")
print(f"connected pieces: {len(comps)}, sizes {sizes}, vertex groups of order {vgroups}")
print(f"k^2 x |GL| per piece: {[len(c) ** 2 * g for c, g in zip(comps, vgroups)]}, total {formula}")
planes = comps[2]; p0 = planes[0]
t = {x: hom[p0, x][0] for x in planes}    # one chosen arrow from the base plane to each plane
def E(f, x, y): return comp(inv(t[y]), comp(f, t[x]))                    # lands in Aut(p0)
laws = all(E(comp(g, f), x, z) == comp(E(g, y, z), E(f, x, y))
           for x in planes for y in planes for z in planes for f in hom[x, y] for g in hom[y, z])
onto = all(sorted(E(f, x, y) for f in hom[x, y]) == hom[p0, p0] for x in planes for y in planes)
f01 = hom[p0, planes[1]][0]
cj = lambda g: comp(f01, comp(g, inv(f01)))           # conjugate a symmetry of P0 along f01
conj = (sorted(map(cj, hom[p0, p0])) == hom[planes[1], planes[1]]
        and all(cj(comp(g, h)) == comp(cj(g), cj(h)) for g in hom[p0, p0] for h in hom[p0, p0]))
print(f"planes: {len(planes)} objects, {sum(len(hom[x, y]) for x in planes for y in planes)} arrows; "
      f"squash to Aut(P0) keeps chains: {yn(laws)}; one for one on every hom-set: {yn(onto)}")
print(f"conjugating by one arrow keeps chains and carries Aut(P0) onto Aut(P1): {yn(conj)}")

# ---- part 2: the track, positions s in metres anticlockwise from a; b at 200 ----
L, M = 400, 40                            # U covers (-40, 240), V covers (160, 440)
def zone(s):
    s %= L
    return 'A' if s < M or s > L - M else 'B' if L / 2 - M < s < L / 2 + M else 'N' if s < L / 2 else 'S'
pieces = lambda keep: sum(1 for s in range(L) if keep(s) and not keep((s - 1) % L))
inU = lambda s: zone(s) != 'S'; inV = lambda s: zone(s) != 'N'
cap = lambda s: zone(s) in 'AB'
print(f"track {L} m; U ({-M}, {L // 2 + M}); V ({L // 2 - M}, {L + M}); a at 0 m, b at {L // 2} m")
def joined(keep, p, q):                   # some arc from p to q stays inside the set
    return any(all(keep(s) for s in range(p, p + (q - p) % L + 1)) for p, q in ((p, q), (q, p)))
def arrows(keep, base): return sum(joined(keep, p, q) for p in base for q in base)
print(f"pieces: U {pieces(inU)}, V {pieces(inV)}, overlap {pieces(cap)}; arrows on {{a, b}}: "
      f"U {arrows(inU, [0, 200])}, V {arrows(inV, [0, 200])}, overlap {arrows(cap, [0, 200])}")
LETTER = {('A', 'B', 'N'): 'u', ('B', 'A', 'N'): 'U', ('A', 'B', 'S'): 'v', ('B', 'A', 'S'): 'V'}
route = [0, 1000, 880, 1200, 400]
def read(bases):                          # a letter each time the robot reaches a new base piece
    word, last, arc, x = [], 'A', None, route[0]
    for target in route[1:]:
        while x != target:
            x += 1 if target > x else -1
            z = zone(x)
            if z in 'NS': arc = z
            elif z != last and z in bases: word.append(LETTER[last, z, arc]); last = z
            # a return to the same overlap piece stays inside one arc: no letter
    return word, x
def cancel(word):                         # cancel each letter next to its own inverse
    red = []
    for c in word:
        if red and red[-1] == c.swapcase(): red.pop()
        else: red.append(c)
    return red
def laps(red): return len(red) // 2 * (1 if red[:1] == ['u'] else -1)
word, x = read('AB')                      # base points a and b, one per overlap piece
red = cancel(word); laps_groupoid = laps(red)
half = sum({'u': 1, 'V': 1, 'v': -1, 'U': -1}[c] for c in word)
print(f"route {route}: letters {''.join(word)} ({len(word)}), reduced {''.join(red)}")
print(f"laps: unwrapped {x} m / {L} = {x // L}; reduced word (uV)^n gives {laps_groupoid}; "
      f"half-laps {half} / 2 = {half // 2}")
loops = [''.join(w) for w in ([], ['u', 'V'], ['v', 'U'], ['u', 'V'] * 2, ['v', 'U'] * 2, ['u', 'V'] * 3, ['v', 'U'] * 3)]
words, todo = [], ['']
while todo:                               # every reduced word from a, up to 6 letters
    w = todo.pop(); end = 'a' if len(w) % 2 == 0 else 'b'
    if end == 'a': words.append(w)
    if len(w) < 6:
        todo += [w + c for c in ('uv' if end == 'a' else 'UV') if not w or w[-1] != c.swapcase()]
print(f"reduced words a to a, up to 6 letters: {len(words)}, all of form (uV)^n or (vU)^n: "
      f"{yn(sorted(words) == sorted(loops))}")
word_a = cancel(read('A')[0])             # base point a only: the piece around b is no base
print(f"mistake 1, base point a only: arrows at a: U {arrows(inU, [0])}, V {arrows(inV, [0])}, "
      f"so the group is trivial; the route read from a alone: {len(word_a)} letters, laps {laps(word_a)}, true {x // L}")
print(f"mistake 2, letters never cancelled: {len(word)} / 2 = {len(word) // 2} laps, true {laps_groupoid}")
print(f"mistake 3, plane piece counted as objects x group: {len(planes)} x {vgroups[2]} = {len(planes) * vgroups[2]}, true "
      f"{len(planes) ** 2 * vgroups[2]}")
pt = lambda r, deg: f"({210 + r * math.cos(math.radians(deg)):.1f}, {170 - r * math.sin(math.radians(deg)):.1f})"
print(f"figure, centre (210, 170), track r 120 a {pt(120, 0)} b {pt(120, 180)}; U r 138 {pt(138, -36)} to {pt(138, 216)}; "
      f"V r 102 {pt(102, 144)} to {pt(102, 396)}; overlap r 120 {pt(120, -36)} to {pt(120, 36)} and {pt(120, 144)} to {pt(120, 216)}")
assert total == formula == 512 and undo                      # search against k^2 |GL|
assert sizes == [1, 7, 7, 1] and vgroups == [1, 1, 6, 168] and laws and onto and conj
assert pieces(cap) == 2 and arrows(cap, [0, 200]) == 2 and arrows(inU, [0, 200]) == 4
assert red in (['u', 'V'] * len(red[::2]), ['v', 'U'] * len(red[::2])) and red == ['u', 'V']
assert x // L == laps_groupoid == half // 2 == 1             # three roads to the laps
assert sorted(words) == sorted(loops) and word_a == [] and laps(word_a) != laps_groupoid
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
subspaces of F2^3: 16; arrows found by search: 512; every arrow undone: yes
connected pieces: 4, sizes [1, 7, 7, 1], vertex groups of order [1, 1, 6, 168]
k^2 x |GL| per piece: [1, 49, 294, 168], total 512
planes: 7 objects, 294 arrows; squash to Aut(P0) keeps chains: yes; one for one on every hom-set: yes
conjugating by one arrow keeps chains and carries Aut(P0) onto Aut(P1): yes
track 400 m; U (-40, 240); V (160, 440); a at 0 m, b at 200 m
pieces: U 1, V 1, overlap 2; arrows on {a, b}: U 4, V 4, overlap 2
route [0, 1000, 880, 1200, 400]: letters uVuVuVvUvU (10), reduced uV
laps: unwrapped 400 m / 400 = 1; reduced word (uV)^n gives 1; half-laps 2 / 2 = 1
reduced words a to a, up to 6 letters: 7, all of form (uV)^n or (vU)^n: yes
mistake 1, base point a only: arrows at a: U 1, V 1, so the group is trivial; the route read from a alone: 0 letters, laps 0, true 1
mistake 2, letters never cancelled: 10 / 2 = 5 laps, true 1
mistake 3, plane piece counted as objects x group: 7 x 6 = 42, true 294
figure, centre (210, 170), track r 120 a (330.0, 170.0) b (90.0, 170.0); U r 138 (321.6, 251.1) to (98.4, 251.1); V r 102 (127.5, 110.0) to (292.5, 110.0); overlap r 120 (307.1, 240.5) to (307.1, 99.5) and (112.9, 99.5) to (112.9, 240.5)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Groupoids and the fundamental groupoid -- the same check as the Python, in Rust.
// No crates.  Part 1 builds a finite groupoid by brute force: the subspaces of
// F2^3 with their linear isomorphisms.  Part 2 runs van Kampen for groupoids on a
// 400 m circular track watched by two overlapping cameras.
type Map = Vec<(u32, u32)>;                     // an arrow: each point with its image
const L: i64 = 400;
const M: i64 = 40;                              // U covers (-40, 240), V covers (160, 440)

fn apply(m: [u32; 3], x: u32) -> u32 { (0..3).filter(|k| x >> k & 1 == 1).fold(0, |a, k| a ^ m[k]) }
fn comp(g: &Map, f: &Map) -> Map {              // f first, then g
    f.iter().map(|&(x, y)| (x, g.iter().find(|p| p.0 == y).unwrap().1)).collect()
}
fn inv(f: &Map) -> Map { let mut v: Map = f.iter().map(|&(x, y)| (y, x)).collect(); v.sort(); v }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fmt(v: &[usize]) -> String { format!("{:?}", v) }
fn zone(s: i64) -> char {
    let s = s.rem_euclid(L);
    if s < M || s > L - M { 'A' } else if L / 2 - M < s && s < L / 2 + M { 'B' } else if s < L / 2 { 'N' } else { 'S' }
}
fn pieces(keep: &dyn Fn(i64) -> bool) -> usize { (0..L).filter(|&s| keep(s) && !keep((s - 1).rem_euclid(L))).count() }
fn joined(keep: &dyn Fn(i64) -> bool, p: i64, q: i64) -> bool {   // some arc from p to q stays inside
    [(p, q), (q, p)].iter().any(|&(p, q)| (p..p + (q - p).rem_euclid(L) + 1).all(|s| keep(s)))
}
fn arrows(keep: &dyn Fn(i64) -> bool, base: &[i64]) -> usize {
    base.iter().map(|&p| base.iter().filter(|&&q| joined(keep, p, q)).count()).sum()
}
fn read(route: &[i64], bases: &str) -> (Vec<char>, i64) {   // a letter each time the robot reaches a new base piece
    let (mut word, mut last, mut arc, mut x) = (Vec::<char>::new(), 'A', ' ', route[0]);
    for &target in &route[1..] {
        while x != target {
            x += if target > x { 1 } else { -1 };
            let z = zone(x);
            if z == 'N' || z == 'S' { arc = z }
            else if z != last && bases.contains(z) {
                word.push(match (last, arc) { ('A', 'N') => 'u', ('B', 'N') => 'U', ('A', _) => 'v', _ => 'V' });
                last = z;
            }   // a return to the same overlap piece stays inside one arc: no letter
        }
    }
    (word, x)
}
fn swap(c: char) -> char { if c.is_lowercase() { c.to_ascii_uppercase() } else { c.to_ascii_lowercase() } }
fn cancel(word: &[char]) -> Vec<char> {         // cancel each letter next to its own inverse
    let mut red: Vec<char> = Vec::new();
    for &c in word { if red.last() == Some(&swap(c)) { red.pop(); } else { red.push(c) } }
    red
}
fn laps(red: &[char]) -> i64 { (red.len() / 2) as i64 * if red.first() == Some(&'u') { 1 } else { -1 } }
fn pt(r: f64, deg: f64) -> String {
    let a = deg.to_radians();
    format!("({:.1}, {:.1})", 210.0 + r * a.cos(), 170.0 - r * a.sin())
}

fn main() {
    // ---- part 1: a point of F2^3 is 3 bits, adding is XOR; a matrix is 3 columns ----
    let mut subs: Vec<Vec<u32>> = (0..256u32).map(|m| (0..8).filter(|x| m >> x & 1 == 1).collect::<Vec<u32>>())
        .filter(|s: &Vec<u32>| s.contains(&0) && s.iter().all(|x| s.iter().all(|y| s.contains(&(x ^ y))))).collect();
    subs.sort_by_key(|s| (s.len(), s.clone()));
    let n = subs.len();
    let mats: Vec<[u32; 3]> = (0..512u32).map(|i| [i & 7, i >> 3 & 7, i >> 6]).collect();
    let mut hom: Vec<Vec<Map>> = vec![Vec::new(); n * n];   // a matrix restricted to S, onto T
    for i in 0..n { for j in 0..n {
        let mut h: Vec<Map> = Vec::new();
        for &m in &mats {
            let f: Map = subs[i].iter().map(|&x| (x, apply(m, x))).collect();
            let mut img: Vec<u32> = f.iter().map(|p| p.1).collect(); img.sort();
            if img == subs[j] && !h.contains(&f) { h.push(f) }
        }
        h.sort(); hom[i * n + j] = h;
    } }
    let total: usize = hom.iter().map(|h| h.len()).sum();
    let undo = (0..n).all(|i| (0..n).all(|j| hom[i * n + j].iter().all(|f| hom[j * n + i].contains(&inv(f)))));
    let mut comps: Vec<Vec<usize>> = Vec::new();            // connected pieces, by following arrows
    let mut seen = vec![false; n];
    for i in 0..n { if !seen[i] {
        let piece: Vec<usize> = (0..n).filter(|&j| !hom[i * n + j].is_empty()).collect();
        for &j in &piece { seen[j] = true }
        comps.push(piece);
    } }
    let gl = |d: u32| (0..d).map(|k| 2usize.pow(d) - 2usize.pow(k)).product::<usize>();   // road two
    let sizes: Vec<usize> = comps.iter().map(|c| c.len()).collect();
    let vgroups: Vec<usize> = comps.iter().map(|c| hom[c[0] * n + c[0]].len()).collect();
    let formula: usize = comps.iter().map(|c| c.len() * c.len() * gl(subs[c[0]].len().trailing_zeros())).sum();
    println!("subspaces of F2^3: {}; arrows found by search: {}; every arrow undone: {}", n, total, yn(undo));
    println!("connected pieces: {}, sizes {}, vertex groups of order {}", comps.len(), fmt(&sizes), fmt(&vgroups));
    let per: Vec<usize> = sizes.iter().zip(&vgroups).map(|(k, g)| k * k * g).collect();
    println!("k^2 x |GL| per piece: {}, total {}", fmt(&per), formula);
    let planes = comps[2].clone();
    let p0 = planes[0];
    let t = |x: usize| hom[p0 * n + x][0].clone();          // one chosen arrow from the base plane
    let e = |f: &Map, x: usize, y: usize| comp(&inv(&t(y)), &comp(f, &t(x)));
    let mut laws = true;
    for &x in &planes { for &y in &planes { for &z in &planes {
        for f in &hom[x * n + y] { for g in &hom[y * n + z] {
            laws &= e(&comp(g, f), x, z) == comp(&e(g, y, z), &e(f, x, y));
        } }
    } } }
    let onto = planes.iter().all(|&x| planes.iter().all(|&y| {
        let mut v: Vec<Map> = hom[x * n + y].iter().map(|f| e(f, x, y)).collect(); v.sort(); v == hom[p0 * n + p0] }));
    let f01 = hom[p0 * n + planes[1]][0].clone();
    let cg = |g: &Map| comp(&f01, &comp(g, &inv(&f01)));   // conjugate a symmetry of P0 along f01
    let aut0 = &hom[p0 * n + p0];
    let mut cj: Vec<Map> = aut0.iter().map(|g| cg(g)).collect();
    cj.sort();
    let conj = cj == hom[planes[1] * n + planes[1]]
        && aut0.iter().all(|g| aut0.iter().all(|h| cg(&comp(g, h)) == comp(&cg(g), &cg(h))));
    let parrows: usize = planes.iter().map(|&x| planes.iter().map(|&y| hom[x * n + y].len()).sum::<usize>()).sum();
    println!("planes: {} objects, {} arrows; squash to Aut(P0) keeps chains: {}; one for one on every hom-set: {}",
             planes.len(), parrows, yn(laws), yn(onto));
    println!("conjugating by one arrow keeps chains and carries Aut(P0) onto Aut(P1): {}", yn(conj));

    // ---- part 2: the track, positions s in metres anticlockwise from a; b at 200 ----
    let in_u = |s: i64| zone(s) != 'S';
    let in_v = |s: i64| zone(s) != 'N';
    let cap = |s: i64| zone(s) == 'A' || zone(s) == 'B';
    println!("track {} m; U ({}, {}); V ({}, {}); a at 0 m, b at {} m", L, -M, L / 2 + M, L / 2 - M, L + M, L / 2);
    println!("pieces: U {}, V {}, overlap {}; arrows on {{a, b}}: U {}, V {}, overlap {}", pieces(&in_u), pieces(&in_v),
             pieces(&cap), arrows(&in_u, &[0, 200]), arrows(&in_v, &[0, 200]), arrows(&cap, &[0, 200]));
    let route: [i64; 5] = [0, 1000, 880, 1200, 400];
    let (word, x) = read(&route, "AB");           // base points a and b, one per overlap piece
    let red = cancel(&word);
    let laps_groupoid = laps(&red);
    let half: i64 = word.iter().map(|c| match c { 'u' | 'V' => 1, _ => -1 }).sum();
    let s = |w: &[char]| w.iter().collect::<String>();
    println!("route {:?}: letters {} ({}), reduced {}", route, s(&word), word.len(), s(&red));
    println!("laps: unwrapped {} m / {} = {}; reduced word (uV)^n gives {}; half-laps {} / 2 = {}",
             x, L, x / L, laps_groupoid, half, half / 2);
    let mut loops: Vec<String> = vec![String::new()];
    for k in 1..4 { loops.push("uV".repeat(k)); loops.push("vU".repeat(k)); }
    let (mut words, mut todo) = (Vec::<String>::new(), vec![String::new()]);
    while let Some(w) = todo.pop() {                   // every reduced word from a, up to 6 letters
        let at_a = w.len() % 2 == 0;
        if at_a { words.push(w.clone()) }
        if w.len() < 6 {
            for c in if at_a { ['u', 'v'] } else { ['U', 'V'] } {
                if w.chars().last() != Some(swap(c)) { todo.push(format!("{}{}", w, c)) }
            }
        }
    }
    words.sort(); loops.sort();
    println!("reduced words a to a, up to 6 letters: {}, all of form (uV)^n or (vU)^n: {}", words.len(), yn(words == loops));
    let word_a = cancel(&read(&route, "A").0);    // base point a only: the piece around b is no base
    println!("mistake 1, base point a only: arrows at a: U {}, V {}, so the group is trivial; the route read from a alone: {} letters, laps {}, true {}",
             arrows(&in_u, &[0]), arrows(&in_v, &[0]), word_a.len(), laps(&word_a), x / L);
    println!("mistake 2, letters never cancelled: {} / 2 = {} laps, true {}", word.len(), word.len() / 2, laps_groupoid);
    println!("mistake 3, plane piece counted as objects x group: {} x {} = {}, true {}", planes.len(), vgroups[2],
             planes.len() * vgroups[2], planes.len() * planes.len() * vgroups[2]);
    println!("figure, centre (210, 170), track r 120 a {} b {}; U r 138 {} to {}; V r 102 {} to {}; overlap r 120 {} to {} and {} to {}",
             pt(120.0, 0.0), pt(120.0, 180.0), pt(138.0, -36.0), pt(138.0, 216.0), pt(102.0, 144.0), pt(102.0, 396.0),
             pt(120.0, -36.0), pt(120.0, 36.0), pt(120.0, 144.0), pt(120.0, 216.0));
    assert!(total == formula && formula == 512 && undo);                 // search against k^2 |GL|
    assert!(sizes == vec![1, 7, 7, 1] && vgroups == vec![1, 1, 6, 168] && laws && onto && conj);
    assert!(pieces(&cap) == 2 && arrows(&cap, &[0, 200]) == 2 && arrows(&in_u, &[0, 200]) == 4);
    assert!(s(&red) == "uV");
    assert!(x / L == laps_groupoid && laps_groupoid == half / 2 && half / 2 == 1);   // three roads to the laps
    assert!(words == loops && word_a.is_empty() && laps(&word_a) != laps_groupoid);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
subspaces of F2^3: 16; arrows found by search: 512; every arrow undone: yes
connected pieces: 4, sizes [1, 7, 7, 1], vertex groups of order [1, 1, 6, 168]
k^2 x |GL| per piece: [1, 49, 294, 168], total 512
planes: 7 objects, 294 arrows; squash to Aut(P0) keeps chains: yes; one for one on every hom-set: yes
conjugating by one arrow keeps chains and carries Aut(P0) onto Aut(P1): yes
track 400 m; U (-40, 240); V (160, 440); a at 0 m, b at 200 m
pieces: U 1, V 1, overlap 2; arrows on {a, b}: U 4, V 4, overlap 2
route [0, 1000, 880, 1200, 400]: letters uVuVuVvUvU (10), reduced uV
laps: unwrapped 400 m / 400 = 1; reduced word (uV)^n gives 1; half-laps 2 / 2 = 1
reduced words a to a, up to 6 letters: 7, all of form (uV)^n or (vU)^n: yes
mistake 1, base point a only: arrows at a: U 1, V 1, so the group is trivial; the route read from a alone: 0 letters, laps 0, true 1
mistake 2, letters never cancelled: 10 / 2 = 5 laps, true 1
mistake 3, plane piece counted as objects x group: 7 x 6 = 42, true 294
figure, centre (210, 170), track r 120 a (330.0, 170.0) b (90.0, 170.0); U r 138 (321.6, 251.1) to (98.4, 251.1); V r 102 (127.5, 110.0) to (292.5, 110.0); overlap r 120 (307.1, 240.5) to (307.1, 99.5) and (112.9, 99.5) to (112.9, 240.5)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves two facts for every connected groupoid, computes the track's free groupoid, and checks the numbers worked by hand.

- Take a groupoid where any two objects are joined by an arrow, and any base object $`p`$. Then it is equivalent to the one-object groupoid $`G(p)`$.
- Take a finite connected piece with $`k`$ objects. Then it has $`k^2 \lvert G\rvert`$ arrows, one copy of the vertex group for each ordered pair.
- Take the free groupoid on two arrows $`u, v : a \to b`$. Then its vertex group $`G(a)`$ is $`\mathbb{Z}`$, with the loop $`v^{-1} \circ u`$ sent to 1.
- Take the four pieces of subspaces of $`\mathbb{F}_2^3`$. Then their arrows add to 1 + 49 + 294 + 168 = 512.
- Take the planes' piece. Then objects times group gives 7 × 6 = 42, but the arrows number 7² × 6 = 294.
- Take the raw word uVuVuVvUvU. Then cancelling neighbours leaves uV, and the half-laps give 2 ÷ 2 = 1 lap.
- Take the same route. Then never cancelling gives 10 ÷ 2 = 5 laps, and distance gives 400 m ÷ 400 m = 1.

The subspace search and the track run are left to the Python and Rust checks, and van Kampen's theorem to Brown's proof.

```lean
-- Groupoids: a connected groupoid is equivalent to its vertex group, a connected piece with k objects has k^2 |G| arrows, and the free groupoid on two arrows u, v : a → b has the integers as its vertex group at a.
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.Equivalence
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.SetTheory.Cardinal.Finite

open CategoryTheory

universe u v

/-- A connected piece of a groupoid is equivalent to a single group: if every arrow has an
inverse and any two objects are joined by some arrow, then for any base object `p` the
groupoid is equivalent to the one-object groupoid of its vertex group `G(p) = Hom(p, p)`. -/
theorem connected_groupoid_equivalent_to_vertex_group {C : Type u} [Groupoid.{v} C]
    (h : ∀ x y : C, Nonempty (x ⟶ y)) (p : C) :
    Nonempty (C ≌ SingleObj (p ⟶ p)) := by
  let F : SingleObj (p ⟶ p) ⥤ C :=
    { obj := fun _ => p
      map := fun f => Groupoid.inv (f : p ⟶ p)
      map_id := fun _ => by
        change Groupoid.inv (𝟙 p) = 𝟙 p
        simp
      map_comp := fun f g => by
        change Groupoid.inv (obj := C) (@CategoryStruct.comp C _ p p p g f) =
          Groupoid.inv (obj := C) f ≫ Groupoid.inv (obj := C) g
        simp [Groupoid.inv_eq_inv] }
  have : F.Full := ⟨fun {X Y} g => ⟨(Groupoid.inv g : p ⟶ p), by
    change Groupoid.inv (Groupoid.inv g) = g
    simp [Groupoid.inv_eq_inv]⟩⟩
  have : F.Faithful := ⟨fun {X Y} f g hfg => by
    change Groupoid.inv (f : p ⟶ p) = Groupoid.inv (g : p ⟶ p) at hfg
    have := congrArg Groupoid.inv hfg
    simpa [Groupoid.inv_eq_inv] using this⟩
  have : F.EssSurj := ⟨fun x => ⟨SingleObj.star _,
    ⟨Groupoid.isoEquivHom _ _ |>.symm (Classical.choice (h p x))⟩⟩⟩
  have : F.IsEquivalence := {}
  exact ⟨F.asEquivalence.symm⟩

/-- Taking a groupoid for a list of groups undercounts it: a finite connected groupoid with
`k` objects has `k^2 |G(p)|` arrows, a full copy of the vertex group for each ordered pair
of objects. -/
theorem connected_groupoid_arrow_count {C : Type u} [Groupoid.{v} C] [Finite C]
    [∀ x y : C, Finite (x ⟶ y)] (h : ∀ x y : C, Nonempty (x ⟶ y)) (p : C) :
    Nat.card (Σ x y : C, x ⟶ y) = Nat.card C ^ 2 * Nat.card (p ⟶ p) := by
  let γ : ∀ x : C, p ⟶ x := fun x => Classical.choice (h p x)
  let e : (Σ x y : C, x ⟶ y) ≃ C × C × (p ⟶ p) :=
    { toFun := fun f => (f.1, f.2.1, γ f.1 ≫ f.2.2 ≫ Groupoid.inv (γ f.2.1))
      invFun := fun g => ⟨g.1, g.2.1, Groupoid.inv (γ g.1) ≫ g.2.2 ≫ γ g.2.1⟩
      left_inv := by
        rintro ⟨x, y, f⟩
        simp [Groupoid.inv_eq_inv]
      right_inv := by
        rintro ⟨x, y, g⟩
        simp [Groupoid.inv_eq_inv] }
  rw [Nat.card_congr e, Nat.card_prod, Nat.card_prod]
  rw [pow_two, Nat.mul_assoc]

/-- The two base points of the track: the depot `a` and the gate `b`. -/
inductive TrackBase
  | a
  | b

/-- The two routes from `a` to `b`: north, through camera 1's arc U, and south, through
camera 2's arc V. -/
inductive TrackRoute
  | north
  | south

/-- The quiver glued from the two cameras: two arrows `u, v : a → b` and nothing else (the
overlap contributes only identities). -/
instance : Quiver TrackBase where
  Hom x y := match x, y with
    | .a, .b => TrackRoute
    | _, _ => Empty

/-- The pushout on the track: the free groupoid on the two routes `u, v : a → b`. -/
abbrev TrackGroupoid := Quiver.FreeGroupoid TrackBase

/-- The base point `a` in the free groupoid. -/
abbrev trackA : TrackGroupoid := (Quiver.FreeGroupoid.of TrackBase).obj TrackBase.a

/-- The base point `b` in the free groupoid. -/
abbrev trackB : TrackGroupoid := (Quiver.FreeGroupoid.of TrackBase).obj TrackBase.b

/-- The north route `u : a → b`. -/
abbrev routeU : trackA ⟶ trackB :=
  (Quiver.FreeGroupoid.of TrackBase).map (X := TrackBase.a) (Y := TrackBase.b) TrackRoute.north

/-- The south route `v : a → b`. -/
abbrev routeV : trackA ⟶ trackB :=
  (Quiver.FreeGroupoid.of TrackBase).map (X := TrackBase.a) (Y := TrackBase.b) TrackRoute.south

/-- Winding weight of a route: `u` counts `0`, `v` counts `-1`. -/
def trackWeight : TrackRoute → Multiplicative ℤ
  | .north => 1
  | .south => Multiplicative.ofAdd (-1)

/-- The weight prefunctor into the one-object groupoid of `ℤ`. -/
def trackWeightPre : TrackBase ⥤q SingleObj (Multiplicative ℤ) where
  obj _ := SingleObj.star _
  map {x y} f := by
    cases x <;> cases y
    · exact (f : Empty).elim
    · exact trackWeight f
    · exact (f : Empty).elim
    · exact (f : Empty).elim

/-- The weight functor on the free groupoid. -/
def trackWeightFun : TrackGroupoid ⥤ SingleObj (Multiplicative ℤ) :=
  Quiver.FreeGroupoid.lift trackWeightPre

/-- The loop `u ≫ inv v` at `a`. -/
abbrev trackLoop : trackA ⟶ trackA := routeU ≫ Groupoid.inv routeV

/-- A chosen arrow from each object to `a`. -/
def trackToA : ∀ x : TrackGroupoid, x ⟶ trackA
  | ⟨.a⟩ => 𝟙 _
  | ⟨.b⟩ => Groupoid.inv routeU

/-- The weight of an arrow, as an integer. -/
def trackW {x y : TrackGroupoid} (f : x ⟶ y) : ℤ :=
  Multiplicative.toAdd (trackWeightFun.map f : Multiplicative ℤ)

theorem trackW_comp {x y z : TrackGroupoid} (f : x ⟶ y) (g : y ⟶ z) :
    trackW (f ≫ g) = trackW g + trackW f := by
  unfold trackW
  rw [CategoryTheory.Functor.map_comp]
  rfl

theorem trackW_id (x : TrackGroupoid) : trackW (𝟙 x) = 0 := by
  unfold trackW
  rw [CategoryTheory.Functor.map_id]
  rfl

/-- Rebuild an arrow from its weight. -/
def trackRebuild : TrackGroupoid ⥤ TrackGroupoid where
  obj x := x
  map {x y} f := trackToA x ≫ (trackLoop ^ trackW f) ≫ Groupoid.inv (trackToA y)
  map_id x := by
    simp [trackW_id, Groupoid.inv_eq_inv]
  map_comp {x y z} f g := by
    rw [trackW_comp, add_comm, zpow_add]
    simp only [Groupoid.inv_eq_inv, IsIso.inv_hom_id_assoc, Groupoid.vertexGroup_mul,
      Category.assoc]

theorem trackW_routeU : trackW routeU = 0 := rfl

theorem trackW_routeV : trackW routeV = -1 := rfl

theorem trackRebuild_eq_id : trackRebuild = 𝟭 TrackGroupoid := by
  have h1 : trackRebuild = Quiver.FreeGroupoid.lift (Quiver.FreeGroupoid.of TrackBase) := by
    apply Quiver.FreeGroupoid.lift_unique
    fapply Prefunctor.ext
    · intro x; rfl
    · intro x y f
      cases x <;> cases y
      · exact (f : Empty).elim
      · change TrackRoute at f
        cases f
        · change 𝟙 _ ≫ (trackLoop ^ trackW routeU) ≫ Groupoid.inv (Groupoid.inv routeU) =
            routeU
          rw [trackW_routeU]
          simp [Groupoid.inv_eq_inv]
        · change 𝟙 _ ≫ (trackLoop ^ trackW routeV) ≫ Groupoid.inv (Groupoid.inv routeU) =
            routeV
          rw [trackW_routeV]
          simp [Groupoid.inv_eq_inv, trackLoop]
      · exact (f : Empty).elim
      · exact (f : Empty).elim
  have h2 : 𝟭 TrackGroupoid = Quiver.FreeGroupoid.lift (Quiver.FreeGroupoid.of TrackBase) := by
    apply Quiver.FreeGroupoid.lift_unique
    rfl
  rw [h1, h2]

theorem trackLoop_zpow_trackW (f : trackA ⟶ trackA) : trackLoop ^ trackW f = f := by
  have : trackRebuild.map f = f := eq_of_heq (Functor.hcongr_hom trackRebuild_eq_id f)
  change 𝟙 _ ≫ (trackLoop ^ trackW f) ≫ Groupoid.inv (𝟙 _) = f at this
  simpa [Groupoid.inv_eq_inv] using this

theorem trackW_trackLoop : trackW trackLoop = 1 := rfl

/-- The weight as a group homomorphism on the vertex group at `a`. -/
def trackWHom : (trackA ⟶ trackA) →* Multiplicative ℤ where
  toFun f := Multiplicative.ofAdd (trackW f)
  map_one' := trackW_id trackA
  map_mul' f g := by
    change Multiplicative.ofAdd (trackW (f ≫ g)) = _
    rw [trackW_comp, add_comm]
    rfl

theorem trackW_zpow (n : ℤ) : trackW (trackLoop ^ n) = n := by
  have h := map_zpow trackWHom trackLoop n
  change Multiplicative.ofAdd (trackW (trackLoop ^ n)) =
    (Multiplicative.ofAdd (trackW trackLoop)) ^ n at h
  rw [trackW_trackLoop] at h
  have h2 := congrArg Multiplicative.toAdd h
  simpa using h2

#print axioms trackWeight
#print axioms trackWeightPre
#print axioms trackWeightFun
#print axioms trackLoop
#print axioms trackToA
#print axioms trackW
#print axioms trackW_comp
#print axioms trackW_id
#print axioms trackRebuild
#print axioms trackW_routeU
#print axioms trackW_routeV
#print axioms trackRebuild_eq_id
#print axioms trackLoop_zpow_trackW
#print axioms trackW_trackLoop
#print axioms trackWHom
#print axioms trackW_zpow

/-- The circle's loop group by gluing: in the free groupoid on two arrows `u, v : a → b`,
the vertex group at `a` is the integers, with the loop "out through U, back through V",
`v⁻¹ ∘ u` (written `u ≫ inv v` in diagram order), sent to `1`. -/
theorem free_groupoid_two_routes_vertex_group_int :
    ∃ e : (trackA ⟶ trackA) ≃* Multiplicative ℤ,
      e (routeU ≫ Groupoid.inv routeV) = Multiplicative.ofAdd 1 := by
  refine ⟨{ toFun := fun f => Multiplicative.ofAdd (trackW f)
            invFun := fun n => trackLoop ^ Multiplicative.toAdd n
            left_inv := trackLoop_zpow_trackW
            right_inv := fun n => by
              change Multiplicative.ofAdd (trackW (trackLoop ^ Multiplicative.toAdd n)) = n
              rw [trackW_zpow]
              rfl
            map_mul' := trackWHom.map_mul }, ?_⟩
  change Multiplicative.ofAdd (trackW trackLoop) = _
  rw [trackW_trackLoop]

-- The house example: subspaces of F2^3 by dimension, k^2 |GL| arrows per piece, 512 in all.
example : 1 + 7 + 7 + 1 = 16 := by decide
example : (2 ^ 3 - 1) * (2 ^ 3 - 2) * (2 ^ 3 - 4) = 168 := by decide
example : (2 ^ 2 - 1) * (2 ^ 2 - 2) = 6 := by decide
example : 1 ^ 2 * 1 + 7 ^ 2 * 1 + 7 ^ 2 * 6 + 1 ^ 2 * 168 = 512 := by decide
example : 1 + 49 + 294 + 168 = 512 := by decide
-- Mistake 3: objects times group gives 42, the true count of the plane piece is 294.
example : 7 * 6 = 42 ∧ 7 ^ 2 * 6 = 294 := by decide

-- The robot's raw word uVuVuVvUvU cancels to uV (letters in running order; capital = inverse).
example : FreeGroup.reduce
    [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false),
     (1, true), (0, false), (1, true), (0, false)] = [((0 : Fin 2), true), (1, false)] := by
  decide
-- Half-laps: +1 for u and V, -1 for v and U, over the raw word: total 2, so 1 lap.
example : ([1, 1, 1, 1, 1, 1, -1, -1, -1, -1] : List ℤ).sum = 2 ∧ (2 : ℤ) / 2 = 1 := by decide
-- Mistake 2: letters never cancelled reads 10 / 2 = 5 laps.
example : 10 / 2 = 5 := by decide
-- Distance check: 400 m driven on a 400 m track is 1 lap.
example : 400 / 400 = 1 := by decide

#print axioms connected_groupoid_equivalent_to_vertex_group
#print axioms connected_groupoid_arrow_count
#print axioms free_groupoid_two_routes_vertex_group_int
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'trackWeight' depends on axioms: [propext, Quot.sound]
'trackWeightPre' depends on axioms: [propext, Quot.sound]
'trackWeightFun' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackLoop' depends on axioms: [propext, Quot.sound]
'trackToA' depends on axioms: [propext, Quot.sound]
'trackW' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackW_comp' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackW_id' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackRebuild' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackW_routeU' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackW_routeV' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackRebuild_eq_id' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackLoop_zpow_trackW' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackW_trackLoop' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackWHom' depends on axioms: [propext, Classical.choice, Quot.sound]
'trackW_zpow' depends on axioms: [propext, Classical.choice, Quot.sound]
'connected_groupoid_equivalent_to_vertex_group' depends on axioms: [propext, Classical.choice, Quot.sound]
'connected_groupoid_arrow_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'free_groupoid_two_routes_vertex_group_int' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A route with two laps.** Change the last waypoint from `400` to `800`. The raw word loses its last two letters and reduces to uVuV: 2 laps by all three roads. The assert pinned to 1 lap then stops the run.
> - **Narrow overlaps.** Set `M` to `10`, so each camera reaches only 10 m past a and b. The overlap is still 2 pieces, and the robot still makes 1 lap: the answer does not depend on the cameras' exact reach.
> - **No overlap.** Set `M` to `0`. The overlap shrinks to 0 pieces and no letter is ever written: the groupoid road reads 0 laps against 1 by distance, and an assert stops the run. Van Kampen needs open sets whose overlap holds the cut points.

---

## The usual mistake

> [!warning]
> **Forcing one base point onto an overlap in two pieces.** With only the depot a, the north route from a ends near b, in an overlap piece with no base point, so it cannot be closed into a loop of either camera. The one-base-point formula then glues two trivial groups and answers 0 laps. The robot drove 1. The cure is one base point per piece of the overlap.
>
> - **Not cancelling.** The raw word uVuVuVvUvU has 10 letters; reading it as 5 laps counts forward and back driving twice. Reduced, it is uV: 1 lap.
> - **Taking a groupoid for a list of groups.** The planes' piece is not 7 copies of a 6-element group, 42 arrows; it has 294, one group's worth for each of the 49 ordered pairs.
> - **Calling the isomorphism of vertex groups canonical.** $`G(x) \cong G(y)`$ depends on the arrow chosen from x to y; a different arrow changes it by a conjugation.

---

## Where you meet it in real life

- **Counting turns from local sensors.** A robot, a cable reel or a rotating shaft watched by overlapping sensors has its turns counted exactly as on this card: one reference point per overlap zone, and a word of crossings that cancels.
- **Symmetry that holds only locally.** A tiled floor with edges, or a crystal with defects, has few global symmetries but many local ones. Weinstein's survey describes these with groupoids, which record which tile matches which.
- **Proof assistants and type theory.** In homotopy type theory, a type's equality proofs behave like the paths of a fundamental groupoid; an early model of the theory interpreted every type as a groupoid.

> **Say it back**
> A groupoid is a category in which every arrow can be undone. Its objects fall into connected pieces, and each piece is equivalent to one group, its vertex group, through a chosen arrow from a base object to every other. The fundamental groupoid keeps paths between several base points, not only loops at one. Van Kampen's theorem for groupoids glues the pieces' groupoids along the overlap's, if every piece of the overlap holds a base point. For a circle cut into two arcs that overlap in two pieces, the glued groupoid is free on the north and south routes, and its loops at a are the integers.

---

## What this builds on

- [Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): objects, arrows that chain, and the maps between categories; a groupoid is a category with one extra demand.
- [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): the full, faithful and essentially surjective test, and skeletons, which turn a connected groupoid into its vertex group.
- [The fundamental group](../../17-Topology/04-Homotopy/03-the-fundamental-group.md): loops up to deformation, the one-object case of the fundamental groupoid.
- [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md): the group form, free products and the cutting argument, and the circle as the case it cannot do.
- [Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md): unrolling the track so a lap becomes 400 m of distance, the code's first road to the answer.

## Where this goes next

- [Action groupoids](02-action-groupoids-and-groupoid-cardinality.md): the groupoid of a group acting on a set, and counting objects up to symmetry by weighting each by one over its vertex group's size.
- [2-categories](09-two-categories-and-bicategories.md): categories with arrows between arrows, where groupoids of paths and deformations reappear one level up.
- [Fibrations](10-grothendieck-fibrations.md): families of categories over a base, the setting for gluing groupoids over many patches.
- [Descent and stacks](../09-Toposes%20and%20Higher%20Categories/06-descent-and-stacks.md): groupoids glued over every patch of a space at once.
- [Kan complexes](../09-Toposes%20and%20Higher%20Categories/08-kan-complexes-and-geometric-realisation.md): the nerve of a groupoid, its arrows stacked into triangles, is a Kan complex, the starting point of higher homotopy.

The question this card leaves open: the groupoid of paths remembers how points are joined but forgets how paths are deformed, so what structure records the deformations too?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page, except Brown's book page and the arXiv copy of Weinstein, which carry the author's own text.

- Brown, Ronald. "Groupoids and van Kampen's theorem." *Proceedings of the London Mathematical Society* s3-17, no. 3 (1967): 385–401. [doi:10.1112/plms/s3-17.3.385](https://doi.org/10.1112/plms/s3-17.3.385). The original van Kampen theorem for the fundamental groupoid on a set of base points.
- Brown, Ronald. *Topology and Groupoids*. Printed by CreateSpace, 2006. [Author's page for the book](https://groupoids.org.uk/topgpds.html). Chapter 6: the fundamental groupoid and the groupoid van Kampen theorem, used to deduce the circle's loop group.
- Higgins, Philip J. *Categories and Groupoids*. Van Nostrand Reinhold, 1971; reprinted in *Reprints in Theory and Applications of Categories* 7 (2005). [Publisher's page](https://tac.mta.ca/tac/reprints/articles/7/tr7abs.html). Free groupoids, connected pieces and vertex groups, and the equivalence of a groupoid with its vertex groups.
- Weinstein, Alan. "Groupoids: unifying internal and external symmetry." *Notices of the American Mathematical Society* 43 (1996): 744–752. [arXiv:math/9602220](https://arxiv.org/abs/math/9602220). Opens with a tiling of the plane by 2 × 1 rectangles to show why local symmetry needs groupoids.
