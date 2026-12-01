# Action groupoids: counting things up to symmetry, where each thing counts as 1 over its number of symmetries

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Action groupoids

---

## General Overview

Draw every graph on three labelled corners, 0, 1 and 2: each of the three possible edges is in or out, so there are 8 drawings. Up to relabelling there are only 4 shapes: no edge, one edge, a path of two edges, and the triangle. The 6 relabellings of the corners carry drawings to drawings.

Counting shapes gives 4. Dividing drawings by relabellings gives 8 / 6 = 4/3, which is not a whole number, and not a mistake. It counts each shape once, but discounts it by its symmetries: the empty graph and the triangle each have 6, so each counts 1/6; the one-edge graph and the path each have 2, so each counts 1/2. Then 1/6 + 1/2 + 1/2 + 1/6 = 4/3.

Category theory makes this precise. A group moving a set builds a **groupoid** (a category in which every arrow can be undone, from [Groupoids](01-groupoids-and-the-fundamental-groupoid.md)): the members are its objects, and each move is an arrow. Its **groupoid cardinality** adds 1 over the number of symmetries for each shape. The answer is always the plain quotient: drawings divided by relabellings.

**The action groupoid keeps every member of the set and every move between them; adding 1 over the symmetry count of each component gives exactly the set's size divided by the group's size, and equivalent groupoids give the same total.**

**What kind of fact this is:** action groupoid and groupoid cardinality are definitions. The formula |X| / |G| and the invariance under equivalence are theorems, proved on this card in Why it works. The value e for finite sets is the series for e from an earlier card.

### The picture: two points swapped, one point held

The smallest example: the group of order 2, $`\mathbb{Z}/2 = \{e, s\}`$, acts on three points a, b, c. The move s swaps a and b and leaves c where it is; e moves nothing.

```mermaid
flowchart LR
    a(("a")) -->|"s"| b(("b"))
    b -->|"s"| a
    c(("c")) -->|"s"| c
```

Schematic. Each point also carries an arrow e to itself, not drawn. Two components: a with b, and c alone. Point a has 1 symmetry (only e); point c has 2 (e and s). The cardinality is 1/1 + 1/2 = 3/2, which is 3 points over a group of order 2.

---

## The formula

Notation first, in words. As on [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): $`G`$ is a finite group, $`X`$ a set it moves, and $`g \cdot x`$ is the member $`x`$ after the move $`g`$. Bars count members: $`\lvert X\rvert`$ is the size of $`X`$. $`\mathrm{Orb}(x)`$ is everything $`x`$ can be moved to; $`\mathrm{Stab}(x)`$ is the moves that leave $`x`$ alone.

The **action groupoid** $`X /\!/ G`$ (read "X double-slash G", also called the weak quotient) has:

- one object for each member $`x`$ of $`X`$;
- one arrow $`g : x \to g \cdot x`$ for each pair of a move $`g`$ and a member $`x`$;
- chaining by combining moves: arrow $`g`$ followed by arrow $`h`$ is the arrow $`h * g`$, the single move "do $`g`$, then $`h`$".

In a groupoid, two objects are **isomorphic** when an arrow joins them. An **isomorphism class** $`[x]`$ is everything isomorphic to $`x`$: one component. $`\mathrm{Aut}(x)`$, the **vertex group** at $`x`$, is the set of arrows from $`x`$ back to itself; [Groupoids](01-groupoids-and-the-fundamental-groupoid.md) writes it $`G(x)`$, but here $`G`$ is the group of moves. The **groupoid cardinality** of a groupoid $`\mathcal{G}`$ whose sum below is finite is

```math
\lvert \mathcal{G}\rvert = \sum_{\text{classes } [x]} \frac{1}{\lvert \mathrm{Aut}(x)\rvert}, \qquad \lvert X /\!/ G\rvert = \frac{\lvert X\rvert}{\lvert G\rvert}
```

**Read it aloud:** pick one object from each class, count the arrows from it back to itself, and add up 1 over each count; for an action groupoid the total is the set's size over the group's size.

The bars on $`\mathcal{G}`$ mean this weighted count, not the number of objects. Compare $`X / G`$, the **orbit set**: one point per orbit, symmetries thrown away. For the example, $`X / G`$ has 2 points while $`\lvert X /\!/ G\rvert`$ is 3/2.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`\mathbb{Z}/m`$ | the finite group of moves; $`\mathbb{Z}/m`$ is $`m`$ turns of a wheel | $`\mathbb{Z}/2 = \{e, s\}`$, order 2 | a bigger group divides by more |
| $`X`$ | the set being moved | a, b, c | each extra point adds 1 over the group's order |
| $`g \cdot x`$ | member $`x`$ after move $`g`$ | $`s \cdot a = b`$ | — |
| $`\mathrm{Orb}(x)`$, $`\mathrm{Stab}(x)`$ | where $`x`$ can go; the moves holding it | a, b and $`\{e\}`$ at a | a wider orbit, a smaller stabiliser |
| $`X /\!/ G`$ | the action groupoid: members as objects, moves as arrows | 3 objects, 6 arrows | — |
| $`[x]`$, $`X / G`$ | the class of $`x`$ (here its orbit); the set of classes | a with b, c alone; 2 points | — |
| $`\mathrm{Aut}(x)`$ | arrows from $`x`$ to itself (here its stabiliser) | 1 at a, 2 at c | more symmetry, smaller weight |
| $`\lvert \mathcal{G}\rvert`$ | groupoid cardinality: the sum of $`1/\lvert \mathrm{Aut}(x)\rvert`$ over classes | 3/2 | — |
| $`n!`$, $`S_n`$ | $`n \times (n-1) \times \dots \times 1`$; the group of the $`n!`$ shuffles of $`n`$ items | 3! = 6 relabellings of 3 corners | a smaller weight $`1/n!`$ |
| $`e`$ | the number $`2.718281828459\ldots`$, also the name of the do-nothing move | finite sets | — |
| $`f_n`$, $`k`$ | structures on an $`n`$-member set; a subset's size | $`f_n = 2^n`$ subsets | more structures, a bigger total |
| $`\mathbb{F}_2`$, $`\mathrm{GL}(n, \mathbb{F}_2)`$ | the field with two members, 0 and 1; its invertible $`n`$ by $`n`$ matrices | 168 at $`n`$ = 3 | — |

The letter e names two things on this card: the move that does nothing, and the number 2.718…. The context always says which.

### When it holds

- **A finite group.** The formula divides by $`\lvert G\rvert`$. With infinitely many moves, a fixed point's weight would be 1 over infinity, and the formula says nothing.
- **A finite set, or a convergent sum.** For an action, a finite $`X`$ is needed for $`\lvert X\rvert`$ to be a number. For a general groupoid, the sum over classes must converge. Finite sets with a chosen order have one class per size, each with 1 symmetry: the sum reaches 6 by size 5 and keeps growing, so there is no cardinality.
- **Sum over classes, not over objects.** Adding $`1/\lvert \mathrm{Aut}(x)\rvert`$ over all three objects gives 5/2. The skeleton (one object per class) gives 3/2. A count that changes under equivalence is not a count of the groupoid.

---

## Why it works

### Step 0: share the weight out evenly, then add by orbit

The idea: give every member of $`X`$ a weight of $`1/\lvert G\rvert`$, so the whole set weighs $`\lvert X\rvert / \lvert G\rvert`$. Then add up the weights one orbit at a time.

An orbit of size $`k`$ weighs $`k/\lvert G\rvert`$. Orbit-stabiliser says $`k`$ times the stabiliser's size is $`\lvert G\rvert`$, so the orbit weighs exactly 1 over its stabiliser's size. The swapped pair weighs 2/2 = 1. The fixed point weighs 1/2.

### Step 1: the action groupoid really is a groupoid

Each arrow $`g : x \to g \cdot x`$ has a source and a target. Chaining $`g`$ then $`h`$ lands at $`h \cdot (g \cdot x) = (h * g) \cdot x`$, so the chain is the arrow $`h * g`$ from $`x`$. The arrow $`e`$ at each $`x`$ is the identity. The arrow $`g^{-1}`$ from $`g \cdot x`$ undoes $`g`$. The category laws follow from the group laws.

There are $`\lvert G\rvert \times \lvert X\rvert`$ arrows in all: 2 × 3 = 6 in the example. The code lists them.

### Step 2: components are orbits, vertex groups are stabilisers

Two objects are joined by an arrow exactly when some move carries one to the other. So the isomorphism classes of $`X /\!/ G`$ are the orbits.

An arrow from $`x`$ to itself is a move $`g`$ with $`g \cdot x = x`$. So $`\mathrm{Aut}(x)`$ is the stabiliser $`\mathrm{Stab}(x)`$.

The orbit set $`X / G`$ keeps only the first fact. The action groupoid keeps both: c is held by two moves, a by one.

### Step 3: the sum is |X| over |G|

Orbit-stabiliser ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md)) does the rest. The fold writes it out.

<details>
<summary>Detailed proof: the cardinality of X//G is |X|/|G|</summary>

Pick one member $`x`$ from each orbit. Orbit-stabiliser says $`\lvert \mathrm{Orb}(x)\rvert \times \lvert \mathrm{Stab}(x)\rvert = \lvert G\rvert`$, so

$`\displaystyle \frac{1}{\lvert \mathrm{Stab}(x)\rvert} = \frac{\lvert \mathrm{Orb}(x)\rvert}{\lvert G\rvert}.`$

By Step 2 the classes of $`X /\!/ G`$ are the orbits and $`\mathrm{Aut}(x) = \mathrm{Stab}(x)`$. Add over orbits:

$`\displaystyle \lvert X /\!/ G\rvert = \sum_{\text{orbits}} \frac{1}{\lvert \mathrm{Stab}(x)\rvert} = \frac{1}{\lvert G\rvert} \sum_{\text{orbits}} \lvert \mathrm{Orb}(x)\rvert = \frac{\lvert X\rvert}{\lvert G\rvert}.`$

The last step uses that the orbits cut $`X`$ into blocks that never overlap, so their sizes add to $`\lvert X\rvert`$. The choice of $`x`$ in each orbit does not matter: members of one orbit have stabilisers of the same size, since the orbit size is fixed.

</details>

The code checks this on every action of $`\mathbb{Z}/m`$, for $`m`$ from 1 to 6, on sets of 1 to 5 points: 284 actions. It also checks the 6 relabellings of 3-corner graphs and the 24 relabellings of 4-corner graphs.

### Step 4: equivalent groupoids have the same cardinality

An **equivalence** of categories is a functor that is full and faithful (a one-for-one match on arrows between any two objects) and essentially surjective (every object is isomorphic to one it reaches) ([Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md)).

Such a functor matches isomorphism classes one for one. Every class is reached, since every object is isomorphic to one the functor reaches. No two classes merge: an arrow joining the images of x and y is the image of some arrow from x to y, because the functor is full, and that arrow can be undone, so x and y were already in one class. On arrows from an object to itself it is a one-for-one match, so it keeps each $`\lvert \mathrm{Aut}(x)\rvert`$. Both ingredients of the sum survive, so the sum does.

In the example, keep only a and c and every arrow between them. This **skeleton** has 2 objects and 3 arrows (e at a; e and s at c). It is equivalent to $`X /\!/ G`$, and its cardinality is again 1/1 + 1/2 = 3/2.

So cardinality depends on the groupoid up to equivalence, not on how many copies of each object it stores.

### Step 5: finite sets give e

Take the groupoid of all finite sets with their bijections (one-to-one matchings). Every set of size $`n`$ is isomorphic to $`\{1, \dots, n\}`$, so there is one class per size. Its arrows to itself are the $`n!`$ shuffles. So

```math
\lvert \text{finite sets}\rvert = \sum_{n=0}^{\infty} \frac{1}{n!} = 1 + 1 + \frac{1}{2} + \frac{1}{6} + \dots = e
```

The series is the one for e on [The binomial series and the number e](../../06-Calculus%20and%20analysis/06-Series/06-binomial-series-and-e.md). Each size $`n`$ is equivalent to the action groupoid of the shuffles $`S_n`$ on a single point, with cardinality 1/n!.

The same reading holds for any kind of structure on finite sets. If $`f_n`$ structures sit on an $`n`$-member set, the groupoid of such structured sets has cardinality $`\sum f_n / n!`$: the [Exponential generating functions](../../04-Combinatorics%20and%20graphs/07-Generating%20Functions/04-exponential-generating-functions.md) series evaluated at 1. Sets with a chosen subset have $`f_n = 2^n`$, so the cardinality is $`e^2`$, about 7.389. The code reaches it by adding $`1/(k! \, (n-k)!)`$ over classes (size $`n`$, subset size $`k`$) and compares it with e × e.

---

## Worked numbers, by hand

On $`\mathbb{Z}/2`$ swapping a and b and holding c:

| Step | Arithmetic | Value |
| --- | --- | --- |
| objects of $`X /\!/ G`$ | the points a, b, c | 3 |
| arrows | 3 points × 2 moves | 6 |
| components | a with b; c alone | 2 |
| vertex group at a | only e leaves a put | 1 |
| vertex group at c | e and s both leave c put | 2 |
| groupoid cardinality | 1/1 + 1/2 | **3/2** |
| closed form | 3 / 2 | **3/2** |
| finite sets, sizes 0 to 4 | 1 + 1 + 1/2 + 1/6 + 1/24 | 2.708333 |
| finite sets, sizes 0 to 20 | the same series, 21 terms | **2.718281828459** |

The answer 3/2 is one free pair, worth 1, plus one point held by the whole group, worth 1/2.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Counting orbits, $`X / G`$ | 2 | Symmetry thrown away: c should weigh 1/2 |
| Adding $`1/\lvert \mathrm{Aut}\rvert`$ over every object | 5/2 | a and b counted twice; the skeleton gives 3/2 |
| Weighting by $`\lvert \mathrm{Aut}\rvert`$, not its inverse | 3 | More symmetry must mean less weight |
| Finite sets with a chosen order, sizes 0 to 5 | 6 | One class per size, 1 symmetry each: the sum grows without bound |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds action groupoids literally: a list of arrows (move, source, target). It finds components by following arrows, and counts the arrows from each object to itself. It keeps fractions exact. Two roads reach every cardinality: the class-by-class sum on the arrows, and the closed form |X| / |G|. The first example adds a third road, the same sum on a skeleton. For e, the series is checked against an independent road: 15! divided by the number of shuffles of 15 that move every item (derangements), from their own recurrence. For vector spaces over the two-element field $`\mathbb{F}_2`$, the symmetry counts are found by listing every matrix and by a product formula.

### Python

```python
# Action groupoids -- the check behind the card.  Nothing is imported.  A group G
# acting on a set X gives the action groupoid X//G: one object per member of X and
# one arrow g: x -> g.x for every pair (g, x).  Road one builds the arrows, finds
# the components and counts the arrows from each object to itself; road two is the
# closed form |X| / |G|.  Fractions stay exact as (numerator, denominator) pairs.
def gcd(a, b):
    while b: a, b = b, a % b
    return a
def frac(n, d): g = gcd(n, d); return (n // g, d // g)
def add(p, q): return frac(p[0] * q[1] + q[0] * p[1], p[1] * q[1])
def show(p): return f"{p[0]}/{p[1]}" if p[1] > 1 else str(p[0])
def total(ws):
    s = (0, 1)
    for w in ws: s = add(s, w)
    return s
def perms(items):                  # every ordering of a list, in dictionary order
    if not items: return [[]]
    return [[x] + p for x in items for p in perms([y for y in items if y != x])]
def action(n, group):              # the arrows of X//G, written (g, source, target)
    return [(g, x, p[x]) for g, p in enumerate(group) for x in range(n)]
def groupoid(objs, arrows):        # components by search; loops at each object
    comp, comps = {}, []
    for s in objs:
        if s in comp: continue
        comp[s], members, todo = len(comps), [s], [s]
        while todo:
            x = todo.pop()
            for _, a, b in arrows:
                if a == x and b not in comp:
                    comp[b] = comp[s]; members.append(b); todo.append(b)
        comps.append(sorted(members))
    aut = {x: sum(1 for _, a, b in arrows if a == x and b == x) for x in objs}
    return comps, aut
def card(objs, arrows):            # one weight 1/|Aut| per component
    comps, aut = groupoid(objs, arrows)
    return total(frac(1, aut[c[0]]) for c in comps)
def graphs(n):                     # S_n relabelling the graphs on n vertices
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    def move(p, g):
        return sum(1 << pairs.index(tuple(sorted((p[i], p[j]))))
                   for k, (i, j) in enumerate(pairs) if g >> k & 1)
    return 1 << len(pairs), [[move(p, g) for g in range(1 << len(pairs))]
                             for p in perms(list(range(n)))]

N = "abc"
Z2 = [[0, 1, 2], [1, 0, 2]]        # e leaves every point; s swaps a and b, fixes c
arr = action(3, Z2)
comps, aut = groupoid(range(3), arr)
print(f"Z/2 on a, b, c: objects 3, arrows {len(arr)} = 3 x 2")
print("arrows: " + " ".join(f"{'es'[g]}:{N[a]}->{N[b]}" for g, a, b in arr))
for c in comps:
    print(f"component {', '.join(N[x] for x in c)}: vertex group at {N[c[0]]} of order "
          f"{aut[c[0]]}, weight 1/{aut[c[0]]}")
k = card(range(3), arr)
print(f"cardinality {' + '.join('1/' + str(aut[c[0]]) for c in comps)} = {show(k)}; "
      f"|X| / |G| = 3 / 2 = {show(frac(3, 2))}")
fix = [sum(1 for x in range(3) if p[x] == x) for p in Z2]
print(f"orbit count X/G: {len(comps)} by listing, Burnside ({fix[0]} + {fix[1]}) / 2 = "
      f"{sum(fix) // 2}")
sk = [x for x in range(3) if x != 1]          # keep a and c, drop b
sarr = [t for t in arr if t[1] in sk and t[2] in sk]
print(f"skeleton on a, c: objects 2, arrows {len(sarr)}, cardinality {show(card(sk, sarr))}")
for nm, gp in (("Z/3 turning a, b, c", [[0, 1, 2], [1, 2, 0], [2, 0, 1]]),
               ("Z/2 moving nothing", [[0, 1, 2], [0, 1, 2]])):
    print(f"{nm}: {len(groupoid(range(3), action(3, gp))[0])} class(es), cardinality {show(card(range(3), action(3, gp)))}")
def orders(n):                    # S_n relabelling the n! linear orders of n points
    ps = perms(list(range(n)))
    return action(len(ps), [[ps.index([s[x] for x in q]) for q in ps] for s in ps])
lin = total(card(range(len(perms(list(range(n))))), orders(n)) for n in range(6))
bad = [show(total(frac(1, aut[x]) for x in range(3))),
       show(total(frac(aut[c[0]], 1) for c in comps)), str(len(comps)), show(lin)]
print(f"mistakes: every object {bad[0]}, |Aut| not 1/|Aut| {bad[1]}, orbits {bad[2]}, "
      f"linear orders, sizes 0 to 5, {bad[3]}")
for n in (3, 4):
    m, grp = graphs(n)
    garr = action(m, grp)
    gc, ga = groupoid(range(m), garr)
    gk = card(range(m), garr)
    print(f"graphs on {n} vertices: {m} labelled, {len(grp)} relabellings, {len(gc)} classes")
    print("  class sizes " + " ".join(str(len(c)) for c in gc))
    print("  symmetries  " + " ".join(str(ga[c[0]]) for c in gc))
    print(f"  cardinality {show(gk)}; {m} / {len(grp)} = {show(frac(m, len(grp)))}")
    assert gk == frac(m, len(grp)) and all(len(c) * ga[c[0]] == len(grp) for c in gc)
count = 0
for n in range(1, 6):              # every action of Z/m on a set of n points
    for p in perms(list(range(n))):
        for m in range(1, 7):
            pw = [list(range(n))]
            for _ in range(m - 1): pw.append([p[x] for x in pw[-1]])
            if [p[x] for x in pw[-1]] != list(range(n)): continue
            assert card(range(n), action(n, pw)) == frac(n, m)
            count += 1
print(f"every action of Z/m, m = 1 to 6, on 1 to 5 points: {count} actions, "
      f"cardinality |X|/m in each")
lst = [len(perms(list(range(n)))) for n in range(9)]   # n! by listing bijections
der = [sum(1 for p in perms(list(range(n))) if all(p[i] != i for i in range(n)))
       for n in range(9)]
print("bijections of an n-set, n = 0 to 8: " + " ".join(map(str, lst)))
fl, e, part = [1.0], 0.0, []
for n in range(21):
    if n: fl.append(fl[-1] * n)
    e += 1.0 / fl[n]; part.append(e)
print("cardinality summed to n = 0 .. 6: " + " ".join(f"{x:.6f}" for x in part[:7]))
D, f = [1, 0], 1
for n in range(2, 16): D.append((n - 1) * (D[-1] + D[-2]))
for n in range(1, 16): f *= n
print(f"to n = 20: {e:.12f}; derangement road 15! / D(15) = {f} / {D[15]} = {f / D[15]:.12f}")
sub = 0.0                          # a plain running sum, as in the Rust
for n in range(21):
    for j in range(n + 1): sub += 1.0 / (fl[j] * fl[n - j])
print(f"finite sets with a chosen subset: {sub:.12f}; e x e = {e * e:.12f}")
def rank2(rows, n):                # rank of a matrix over F2, rows as bit masks
    rows, r = rows[:], 0
    for c in range(n):
        piv = [i for i in range(r, n) if rows[i] >> c & 1]
        if not piv: continue
        rows[r], rows[piv[0]] = rows[piv[0]], rows[r]
        for i in range(n):
            if i != r and rows[i] >> c & 1: rows[i] ^= rows[r]
        r += 1
    return r
gl = [1]
for n in range(1, 7):
    g = 1
    for i in range(n): g *= 2 ** n - 2 ** i
    gl.append(g)
gll = [sum(1 for v in range(1 << n * n)
           if rank2([v >> (n * i) & ((1 << n) - 1) for i in range(n)], n) == n)
       for n in range(1, 4)]
print("|GL(n, F2)| by listing, n = 1 to 3: " + " ".join(map(str, gll)) +
      "; by formula, n = 0 to 6: " + " ".join(map(str, gl)))
fv = 0.0
for g in gl: fv += 1.0 / g
print(f"F2 vector spaces, cardinality to n = 6: {fv:.12f}")
assert k == frac(3, 2) and card(sk, sarr) == k and sum(fix) // 2 == len(comps)
assert lst == [int(x) for x in fl[:9]] and der[2:] == D[2:9]
assert abs(e - f / D[15]) < 1e-11 and abs(sub - e * e) < 1e-10
assert gll == gl[1:4]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z/2 on a, b, c: objects 3, arrows 6 = 3 x 2
arrows: e:a->a e:b->b e:c->c s:a->b s:b->a s:c->c
component a, b: vertex group at a of order 1, weight 1/1
component c: vertex group at c of order 2, weight 1/2
cardinality 1/1 + 1/2 = 3/2; |X| / |G| = 3 / 2 = 3/2
orbit count X/G: 2 by listing, Burnside (3 + 1) / 2 = 2
skeleton on a, c: objects 2, arrows 3, cardinality 3/2
Z/3 turning a, b, c: 1 class(es), cardinality 1
Z/2 moving nothing: 3 class(es), cardinality 3/2
mistakes: every object 5/2, |Aut| not 1/|Aut| 3, orbits 2, linear orders, sizes 0 to 5, 6
graphs on 3 vertices: 8 labelled, 6 relabellings, 4 classes
  class sizes 1 3 3 1
  symmetries  6 2 2 6
  cardinality 4/3; 8 / 6 = 4/3
graphs on 4 vertices: 64 labelled, 24 relabellings, 11 classes
  class sizes 1 6 12 4 4 3 12 12 3 6 1
  symmetries  24 4 2 6 6 8 2 2 8 4 24
  cardinality 8/3; 64 / 24 = 8/3
every action of Z/m, m = 1 to 6, on 1 to 5 points: 284 actions, cardinality |X|/m in each
bijections of an n-set, n = 0 to 8: 1 1 2 6 24 120 720 5040 40320
cardinality summed to n = 0 .. 6: 1.000000 2.000000 2.500000 2.666667 2.708333 2.716667 2.718056
to n = 20: 2.718281828459; derangement road 15! / D(15) = 1307674368000 / 481066515734 = 2.718281828459
finite sets with a chosen subset: 7.389056098931; e x e = 7.389056098931
|GL(n, F2)| by listing, n = 1 to 3: 1 6 168; by formula, n = 0 to 6: 1 1 6 168 20160 9999360 20158709760
F2 vector spaces, cardinality to n = 6: 2.172668750850
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Action groupoids -- the same check as the Python, in Rust.  No crates.  A group G
// acting on a set X gives X//G: one object per member of X and one arrow g: x -> g.x
// for every pair (g, x).  Road one builds the arrows, finds components and counts
// the arrows from each object to itself; road two is the closed form |X| / |G|.
type Fr = (i64, i64);                       // an exact fraction (numerator, denominator)
type Arrow = (usize, usize, usize);         // (g, source, target)
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a } else { gcd(b, a % b) } }
fn frac(n: i64, d: i64) -> Fr { let g = gcd(n, d); (n / g, d / g) }
fn add(p: Fr, q: Fr) -> Fr { frac(p.0 * q.1 + q.0 * p.1, p.1 * q.1) }
fn show(p: Fr) -> String { if p.1 > 1 { format!("{}/{}", p.0, p.1) } else { p.0.to_string() } }
fn total(ws: impl Iterator<Item = Fr>) -> Fr { let mut s = (0, 1); for w in ws { s = add(s, w); } s }
fn join<T: ToString>(v: &[T], sep: &str) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(sep) }
fn perms(items: &[usize]) -> Vec<Vec<usize>> {   // every ordering, in dictionary order
    if items.is_empty() { return vec![vec![]]; }
    let mut out = vec![];
    for &x in items {
        let rest: Vec<usize> = items.iter().cloned().filter(|&y| y != x).collect();
        for p in perms(&rest) { let mut q = vec![x]; q.extend(p); out.push(q); }
    }
    out
}
fn upto(n: usize) -> Vec<usize> { (0..n).collect() }
fn action(n: usize, group: &[Vec<usize>]) -> Vec<Arrow> {
    group.iter().enumerate().flat_map(|(g, p)| (0..n).map(move |x| (g, x, p[x]))).collect()
}
fn groupoid(objs: &[usize], arrows: &[Arrow]) -> (Vec<Vec<usize>>, Vec<usize>) {
    let top = objs.iter().max().unwrap() + 1;
    let (mut seen, mut comps) = (vec![false; top], vec![]);
    for &s in objs {
        if seen[s] { continue; }
        seen[s] = true;
        let (mut members, mut todo) = (vec![s], vec![s]);
        while let Some(x) = todo.pop() {
            for &(_, a, b) in arrows {
                if a == x && !seen[b] { seen[b] = true; members.push(b); todo.push(b); }
            }
        }
        members.sort();
        comps.push(members);
    }
    let mut aut = vec![0; top];
    for &(_, a, b) in arrows { if a == b { aut[a] += 1; } }
    (comps, aut)
}
fn card(objs: &[usize], arrows: &[Arrow]) -> Fr {
    let (comps, aut) = groupoid(objs, arrows);
    total(comps.iter().map(|c| frac(1, aut[c[0]] as i64)))
}
fn graphs(n: usize) -> (usize, Vec<Vec<usize>>) {   // S_n relabelling graphs on n vertices
    let mut pairs = vec![];
    for i in 0..n { for j in i + 1..n { pairs.push((i, j)); } }
    let m = 1usize << pairs.len();
    let mv = |p: &Vec<usize>, g: usize| -> usize {
        let mut out = 0;
        for (k, &(i, j)) in pairs.iter().enumerate() {
            if g >> k & 1 == 1 {
                let e = (p[i].min(p[j]), p[i].max(p[j]));
                out += 1 << pairs.iter().position(|&q| q == e).unwrap();
            }
        }
        out
    };
    (m, perms(&upto(n)).iter().map(|p| (0..m).map(|g| mv(p, g)).collect()).collect())
}
fn orders(n: usize) -> Vec<Arrow> {   // S_n relabelling the n! linear orders
    let ps = perms(&upto(n));
    let grp: Vec<Vec<usize>> = ps.iter().map(|s| ps.iter().map(|q| {
        let r: Vec<usize> = q.iter().map(|&x| s[x]).collect();
        ps.iter().position(|t| *t == r).unwrap() }).collect()).collect();
    action(ps.len(), &grp)
}
fn rank2(rows: &[usize], n: usize) -> usize {   // rank over F2, rows as bit masks
    let (mut rows, mut r) = (rows.to_vec(), 0);
    for c in 0..n {
        let piv = match (r..n).find(|&i| rows[i] >> c & 1 == 1) { Some(i) => i, None => continue };
        rows.swap(r, piv);
        for i in 0..n { if i != r && rows[i] >> c & 1 == 1 { rows[i] ^= rows[r]; } }
        r += 1;
    }
    r
}
fn main() {
    let nm = ['a', 'b', 'c'];
    let z2 = vec![vec![0, 1, 2], vec![1, 0, 2]];   // e leaves all; s swaps a and b
    let arr = action(3, &z2);
    let (comps, aut) = groupoid(&upto(3), &arr);
    println!("Z/2 on a, b, c: objects 3, arrows {} = 3 x 2", arr.len());
    let ws: Vec<String> = arr.iter().map(|&(g, a, b)| format!("{}:{}->{}", ['e', 's'][g], nm[a], nm[b])).collect();
    println!("arrows: {}", ws.join(" "));
    for c in &comps {
        let names: Vec<char> = c.iter().map(|&x| nm[x]).collect();
        println!("component {}: vertex group at {} of order {}, weight 1/{}", join(&names, ", "), nm[c[0]], aut[c[0]], aut[c[0]]);
    }
    let k = card(&upto(3), &arr);
    let terms: Vec<String> = comps.iter().map(|c| format!("1/{}", aut[c[0]])).collect();
    println!("cardinality {} = {}; |X| / |G| = 3 / 2 = {}", terms.join(" + "), show(k), show(frac(3, 2)));
    let fix: Vec<usize> = z2.iter().map(|p| (0..3).filter(|&x| p[x] == x).count()).collect();
    println!("orbit count X/G: {} by listing, Burnside ({} + {}) / 2 = {}", comps.len(), fix[0], fix[1], (fix[0] + fix[1]) / 2);
    let sk = vec![0, 2];
    let sarr: Vec<Arrow> = arr.iter().cloned().filter(|t| sk.contains(&t.1) && sk.contains(&t.2)).collect();
    println!("skeleton on a, c: objects 2, arrows {}, cardinality {}", sarr.len(), show(card(&sk, &sarr)));
    for (name, gp) in [("Z/3 turning a, b, c", vec![vec![0, 1, 2], vec![1, 2, 0], vec![2, 0, 1]]),
                       ("Z/2 moving nothing", vec![vec![0, 1, 2], vec![0, 1, 2]])] {
        println!("{}: {} class(es), cardinality {}", name, groupoid(&upto(3), &action(3, &gp)).0.len(), show(card(&upto(3), &action(3, &gp))));
    }
    let lin = total((0..6).map(|n| card(&upto(perms(&upto(n)).len()), &orders(n))));
    println!("mistakes: every object {}, |Aut| not 1/|Aut| {}, orbits {}, linear orders, sizes 0 to 5, {}",
        show(total((0..3).map(|x| frac(1, aut[x] as i64)))),
        show(total(comps.iter().map(|c| frac(aut[c[0]] as i64, 1)))), comps.len(), show(lin));
    for n in [3, 4] {
        let (m, grp) = graphs(n);
        let garr = action(m, &grp);
        let (gc, ga) = groupoid(&upto(m), &garr);
        let gk = card(&upto(m), &garr);
        println!("graphs on {} vertices: {} labelled, {} relabellings, {} classes", n, m, grp.len(), gc.len());
        println!("  class sizes {}", join(&gc.iter().map(|c| c.len()).collect::<Vec<_>>(), " "));
        println!("  symmetries  {}", join(&gc.iter().map(|c| ga[c[0]]).collect::<Vec<_>>(), " "));
        println!("  cardinality {}; {} / {} = {}", show(gk), m, grp.len(), show(frac(m as i64, grp.len() as i64)));
        assert!(gk == frac(m as i64, grp.len() as i64) && gc.iter().all(|c| c.len() * ga[c[0]] == grp.len()));
    }
    let mut count = 0;
    for n in 1..6usize {   // every action of Z/m on a set of n points
        for p in perms(&upto(n)) {
            for m in 1..7i64 {
                let mut pw = vec![upto(n)];
                for _ in 0..m - 1 { let nx: Vec<usize> = pw.last().unwrap().iter().map(|&x| p[x]).collect(); pw.push(nx); }
                let back: Vec<usize> = pw.last().unwrap().iter().map(|&x| p[x]).collect();
                if back != upto(n) { continue; }
                assert!(card(&upto(n), &action(n, &pw)) == frac(n as i64, m));
                count += 1;
            }
        }
    }
    println!("every action of Z/m, m = 1 to 6, on 1 to 5 points: {} actions, cardinality |X|/m in each", count);
    let lst: Vec<usize> = (0..9).map(|n| perms(&upto(n)).len()).collect();   // n! by listing
    let der: Vec<i64> = (0..9).map(|n| perms(&upto(n)).iter().filter(|p| (0..n).all(|i| p[i] != i)).count() as i64).collect();
    println!("bijections of an n-set, n = 0 to 8: {}", join(&lst, " "));
    let (mut fl, mut e, mut part) = (vec![1.0f64], 0.0f64, vec![]);
    for n in 0..21 {
        if n > 0 { let x = fl[n - 1] * n as f64; fl.push(x); }
        e += 1.0 / fl[n]; part.push(e);
    }
    println!("cardinality summed to n = 0 .. 6: {}", join(&part[..7].iter().map(|x| format!("{:.6}", x)).collect::<Vec<_>>(), " "));
    let (mut d, mut f) = (vec![1i64, 0], 1i64);
    for n in 2..16 { let x = (n as i64 - 1) * (d[n - 1] + d[n - 2]); d.push(x); }
    for n in 1..16 { f *= n; }
    println!("to n = 20: {:.12}; derangement road 15! / D(15) = {} / {} = {:.12}", e, f, d[15], f as f64 / d[15] as f64);
    let mut sub = 0.0f64;
    for n in 0..21 { for k in 0..n + 1 { sub += 1.0 / (fl[k] * fl[n - k]); } }
    println!("finite sets with a chosen subset: {:.12}; e x e = {:.12}", sub, e * e);
    let mut gl = vec![1i64];
    for n in 1..7u32 { let mut g = 1i64; for i in 0..n { g *= 2i64.pow(n) - 2i64.pow(i); } gl.push(g); }
    let gll: Vec<i64> = (1..4usize).map(|n| (0..1usize << (n * n))
        .filter(|&v| rank2(&(0..n).map(|i| v >> (n * i) & ((1 << n) - 1)).collect::<Vec<_>>(), n) == n).count() as i64).collect();
    println!("|GL(n, F2)| by listing, n = 1 to 3: {}; by formula, n = 0 to 6: {}", join(&gll, " "), join(&gl, " "));
    println!("F2 vector spaces, cardinality to n = 6: {:.12}", gl.iter().map(|&g| 1.0 / g as f64).sum::<f64>());
    assert!(k == frac(3, 2) && card(&sk, &sarr) == k && (fix[0] + fix[1]) / 2 == comps.len());
    assert!((0..9).all(|n| lst[n] as f64 == fl[n]) && der[2..] == d[2..9]);
    assert!((e - f as f64 / d[15] as f64).abs() < 1e-11 && (sub - e * e).abs() < 1e-10);
    assert!(gll[..] == gl[1..4]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z/2 on a, b, c: objects 3, arrows 6 = 3 x 2
arrows: e:a->a e:b->b e:c->c s:a->b s:b->a s:c->c
component a, b: vertex group at a of order 1, weight 1/1
component c: vertex group at c of order 2, weight 1/2
cardinality 1/1 + 1/2 = 3/2; |X| / |G| = 3 / 2 = 3/2
orbit count X/G: 2 by listing, Burnside (3 + 1) / 2 = 2
skeleton on a, c: objects 2, arrows 3, cardinality 3/2
Z/3 turning a, b, c: 1 class(es), cardinality 1
Z/2 moving nothing: 3 class(es), cardinality 3/2
mistakes: every object 5/2, |Aut| not 1/|Aut| 3, orbits 2, linear orders, sizes 0 to 5, 6
graphs on 3 vertices: 8 labelled, 6 relabellings, 4 classes
  class sizes 1 3 3 1
  symmetries  6 2 2 6
  cardinality 4/3; 8 / 6 = 4/3
graphs on 4 vertices: 64 labelled, 24 relabellings, 11 classes
  class sizes 1 6 12 4 4 3 12 12 3 6 1
  symmetries  24 4 2 6 6 8 2 2 8 4 24
  cardinality 8/3; 64 / 24 = 8/3
every action of Z/m, m = 1 to 6, on 1 to 5 points: 284 actions, cardinality |X|/m in each
bijections of an n-set, n = 0 to 8: 1 1 2 6 24 120 720 5040 40320
cardinality summed to n = 0 .. 6: 1.000000 2.000000 2.500000 2.666667 2.708333 2.716667 2.718056
to n = 20: 2.718281828459; derangement road 15! / D(15) = 1307674368000 / 481066515734 = 2.718281828459
finite sets with a chosen subset: 7.389056098931; e x e = 7.389056098931
|GL(n, F2)| by listing, n = 1 to 3: 1 6 168; by formula, n = 0 to 6: 1 1 6 168 20160 9999360 20158709760
F2 vector spaces, cardinality to n = 6: 2.172668750850
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three general facts in every case, and checks the numbers worked by hand.

- Take a finite group $`G`$ moving a finite set $`X`$. Then the action groupoid $`X /\!/ G`$ has groupoid cardinality $`\lvert X\rvert / \lvert G\rvert`$.
- Take two groupoids joined by an equivalence. Then they have the same groupoid cardinality.
- Take the groupoid of finite sets with their bijections. Then its groupoid cardinality is the number e, about 2.718.
- Take $`\mathbb{Z}/2`$ swapping a and b and holding c. Then a is held by 1 move, c by 2, and the cardinality is 1/1 + 1/2 = 3/2.
- Take the same example. Then the mistakes give 5/2 over every object, 3 with the weight upside down, and 2 by Burnside's count.
- Take graphs on 3 corners. Then the weights add to 1/6 + 1/2 + 1/2 + 1/6 = 4/3, which is 8 / 6.
- Take graphs on 4 corners. Then the 11 weights add to 8/3, which is 64 / 24.
- Take any class of 3-corner or 4-corner graphs. Then its size times its symmetry count is 6 or 24, the number of relabellings.
- Take finite sets of sizes 0 to 4. Then their weights add to 65/24, about 2.708333.
- Take vector spaces of dimension 3 over $`\mathbb{F}_2`$. Then their symmetry count is (8 − 1)(8 − 2)(8 − 4) = 168.

Listing arrows, the 284 actions, the series to 20 terms and the $`\mathbb{F}_2`$ total are left to the Python and Rust checks.

```lean
-- Action groupoids: the action groupoid of a finite group acting on a finite set has groupoid cardinality |X| / |G|, equivalent groupoids have equal cardinality, and finite sets with bijections have cardinality e.
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Core
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.IsomorphismClasses
import Mathlib.CategoryTheory.Equivalence
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Data.Finite.Perm

open CategoryTheory

universe u v u₁ v₁ u₂ v₂

/-- Groupoid cardinality: pick one object `x` from each isomorphism class and add up
`1 / |Aut(x)|`, where `Aut(x)` is the set of arrows from `x` back to itself. -/
noncomputable def groupoidCard (C : Type u) [Groupoid.{v} C] : ℝ :=
  ∑' c : Quotient (isIsomorphicSetoid C), (1 : ℝ) / Nat.card (c.out ⟶ c.out)

lemma gc_card_hom_self_eq_of_iso {C : Type u} [Groupoid.{v} C] {x y : C} (e : x ≅ y) :
    Nat.card (x ⟶ x) = Nat.card (y ⟶ y) :=
  Nat.card_congr
    { toFun := fun f => e.inv ≫ f ≫ e.hom
      invFun := fun g => e.hom ≫ g ≫ e.inv
      left_inv := fun f => by simp
      right_inv := fun g => by simp }

lemma gc_card_out_eq {C : Type u} [Groupoid.{v} C] (x : C) :
    Nat.card ((⟦x⟧ : Quotient (isIsomorphicSetoid C)).out ⟶
      (⟦x⟧ : Quotient (isIsomorphicSetoid C)).out) = Nat.card (x ⟶ x) := by
  obtain ⟨e⟩ : IsIsomorphic (⟦x⟧ : Quotient (isIsomorphicSetoid C)).out x :=
    Quotient.mk_out (s := isIsomorphicSetoid C) x
  exact gc_card_hom_self_eq_of_iso e

lemma gc_card_eq_sum {C : Type u} [Groupoid.{v} C] [Finite C] (N : ℕ) (hN : N ≠ 0)
    (h : ∀ x : C, Nat.card {y : C // IsIsomorphic y x} * Nat.card (x ⟶ x) = N) :
    groupoidCard C = (Nat.card C : ℝ) / N := by
  classical
  have : Fintype C := Fintype.ofFinite C
  unfold groupoidCard
  rw [tsum_fintype]
  have key : ∀ c : Quotient (isIsomorphicSetoid C),
      (1 : ℝ) / Nat.card (c.out ⟶ c.out) =
        ∑ y ∈ Finset.univ.filter (fun y : C => (⟦y⟧ : Quotient (isIsomorphicSetoid C)) = c),
          (1 : ℝ) / N := by
    intro c
    have hc := h c.out
    rw [Finset.sum_const, nsmul_eq_mul]
    have hcard : (Finset.univ.filter
        (fun y : C => (⟦y⟧ : Quotient (isIsomorphicSetoid C)) = c)).card =
        Nat.card {y : C // IsIsomorphic y c.out} := by
      rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
      congr 1
      ext y
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · intro hy
        exact Quotient.exact (hy.trans (Quotient.out_eq c).symm)
      · intro hy
        exact (Quotient.sound hy).trans (Quotient.out_eq c)
    rw [hcard]
    have hpos : (Nat.card (c.out ⟶ c.out) : ℝ) ≠ 0 := by
      intro h0
      rw [Nat.cast_eq_zero] at h0
      rw [h0, mul_zero] at hc
      exact hN hc.symm
    have hpos2 : (Nat.card {y : C // IsIsomorphic y c.out} : ℝ) ≠ 0 := by
      intro h0
      rw [Nat.cast_eq_zero] at h0
      rw [h0, zero_mul] at hc
      exact hN hc.symm
    rw [← hc]
    push_cast
    field_simp
  rw [Finset.sum_congr rfl (fun c _ => key c), Finset.sum_fiberwise, Finset.sum_const,
    nsmul_eq_mul, Finset.card_univ, Nat.card_eq_fintype_card]
  ring

lemma gc_core_card_hom (x : Core FintypeCat.{u}) :
    Nat.card (x ⟶ x) = (Nat.card x.of).factorial := by
  rw [← Nat.card_perm]
  exact Nat.card_congr
    { toFun := fun f => FintypeCat.equivEquivIso.symm f.iso
      invFun := fun σ => ⟨FintypeCat.equivEquivIso σ⟩
      left_inv := fun f => by
        apply CoreHom.ext
        simp
      right_inv := fun σ => by simp }

lemma gc_core_isIsomorphic_iff (x y : Core FintypeCat.{u}) :
    IsIsomorphic x y ↔ Nat.card x.of = Nat.card y.of := by
  constructor
  · rintro ⟨e⟩
    exact Nat.card_congr (FintypeCat.equivEquivIso.symm e.hom.iso)
  · intro h
    obtain ⟨σ⟩ := (Finite.card_eq).mp h
    exact ⟨Core.isoMk (FintypeCat.equivEquivIso σ)⟩

/-- For a finite group `G` acting on a finite set `X`, the action groupoid `X // G`
(one object per member of `X`, one arrow `g : x ⟶ g • x` per move) has groupoid
cardinality `|X| / |G|`. -/
theorem groupoidCard_actionCategory (G : Type u₁) (X : Type u₂) [Group G] [MulAction G X]
    [Finite G] [Finite X] :
    groupoidCard (ActionCategory G X) = (Nat.card X : ℝ) / Nat.card G := by
  have : Finite (ActionCategory G X) := Finite.of_equiv _ (ActionCategory.objEquiv G X)
  rw [gc_card_eq_sum (Nat.card G) Nat.card_pos.ne',
    Nat.card_congr (ActionCategory.objEquiv G X).symm]
  intro x
  have h1 : Nat.card {y : ActionCategory G X // IsIsomorphic y x} =
      Nat.card (MulAction.orbit G x.back) := by
    refine Nat.card_congr ((ActionCategory.objEquiv G X).symm.subtypeEquiv ?_)
    intro y
    rw [Groupoid.isIsomorphic_iff_nonempty_hom]
    change _ ↔ y.back ∈ MulAction.orbit G x.back
    rw [MulAction.mem_orbit_iff]
    constructor
    · rintro ⟨f⟩
      refine ⟨(f.hom : G)⁻¹, ?_⟩
      have hf : (f.hom : G) • y.back = x.back := f.map_val
      rw [← hf, inv_smul_smul]
    · rintro ⟨g, hg⟩
      exact ⟨Functor.Elements.homMk (show G from g⁻¹)
        (show g⁻¹ • y.back = x.back by rw [← hg, inv_smul_smul])⟩
  have h2 : Nat.card (x ⟶ x) = Nat.card (MulAction.stabilizer G x.back) := by
    refine Nat.card_congr
      { toFun := fun f => ⟨f.hom, f.map_val⟩
        invFun := fun g => Functor.Elements.homMk (show G from g.1) g.2
        left_inv := fun f => rfl
        right_inv := fun g => rfl }
  rw [h1, h2, mul_comm, Nat.card_coe_set_eq, ← MulAction.index_stabilizer,
    Subgroup.card_mul_index]

/-- Equivalent groupoids have the same groupoid cardinality. -/
theorem groupoidCard_eq_of_equivalence (C : Type u₁) [Groupoid.{v₁} C]
    (D : Type u₂) [Groupoid.{v₂} D] (e : C ≌ D) :
    groupoidCard C = groupoidCard D := by
  let φ : Quotient (isIsomorphicSetoid C) ≃ Quotient (isIsomorphicSetoid D) :=
    { toFun := Quotient.map e.functor.obj (fun _ _ ⟨i⟩ => ⟨e.functor.mapIso i⟩)
      invFun := Quotient.map e.inverse.obj (fun _ _ ⟨i⟩ => ⟨e.inverse.mapIso i⟩)
      left_inv := fun c => by
        induction c using Quotient.inductionOn with
        | h x => exact Quotient.sound ⟨(e.unitIso.app x).symm⟩
      right_inv := fun d => by
        induction d using Quotient.inductionOn with
        | h y => exact Quotient.sound ⟨e.counitIso.app y⟩ }
  unfold groupoidCard
  rw [← φ.tsum_eq]
  congr 1
  funext c
  have hφ : φ c = ⟦e.functor.obj c.out⟧ := by
    conv_lhs => rw [← Quotient.out_eq c]
    rfl
  rw [hφ, gc_card_out_eq, ← Nat.card_congr (e.fullyFaithfulFunctor.homEquiv (X := c.out) (Y := c.out))]

/-- The groupoid of finite sets and bijections (one class per size `n`, with `n!` symmetries)
has groupoid cardinality `e = 1 + 1 + 1/2 + 1/6 + ...`. -/
theorem groupoidCard_finite_sets : groupoidCard (Core FintypeCat.{u}) = Real.exp 1 := by
  let φ : Quotient (isIsomorphicSetoid (Core FintypeCat.{u})) → ℕ :=
    Quotient.lift (fun x => Nat.card x.of) (fun a b h => (gc_core_isIsomorphic_iff a b).mp h)
  have hφ : Function.Bijective φ := by
    constructor
    · intro c d hcd
      induction c using Quotient.inductionOn with
      | h x =>
      induction d using Quotient.inductionOn with
      | h y => exact Quotient.sound ((gc_core_isIsomorphic_iff x y).mpr hcd)
    · intro n
      refine ⟨⟦⟨FintypeCat.of (ULift.{u} (Fin n))⟩⟧, ?_⟩
      change Nat.card (ULift.{u} (Fin n)) = n
      simp
  let e := Equiv.ofBijective φ hφ
  have hterm : ∀ c : Quotient (isIsomorphicSetoid (Core FintypeCat.{u})),
      (1 : ℝ) / Nat.card (c.out ⟶ c.out) = (fun n : ℕ => (1 : ℝ) / n.factorial) (e c) := by
    intro c
    have : e c = Nat.card c.out.of := by
      change φ c = _
      conv_lhs => rw [← Quotient.out_eq c]
      rfl
    rw [this, gc_core_card_hom]
  unfold groupoidCard
  rw [tsum_congr hterm]
  refine (e.tsum_eq (fun n : ℕ => (1 : ℝ) / n.factorial)).trans ?_
  have hs := NormedSpace.expSeries_div_hasSum_exp (1 : ℝ)
  simp only [one_pow] at hs
  rw [hs.tsum_eq, Real.exp_eq_exp_ℝ]


-- Z/2 swapping a = 0 and b = 1 and holding c = 2: point a is held by 1 move, point c by 2.
example : (({1, Equiv.swap 0 1} : Finset (Equiv.Perm (Fin 3))).filter (fun g => g 0 = 0)).card = 1 := by
  decide
example : (({1, Equiv.swap 0 1} : Finset (Equiv.Perm (Fin 3))).filter (fun g => g 2 = 2)).card = 2 := by
  decide
-- Its cardinality: 1/1 + 1/2 = 3/2, which is 3 points over a group of order 2.
example : (1 : ℚ) / 1 + 1 / 2 = 3 / 2 := by norm_num
-- The mistakes: over every object 5/2, weighting by |Aut| 3, Burnside's orbit count 2.
example : (1 : ℚ) / 1 + 1 / 1 + 1 / 2 = 5 / 2 := by norm_num
example : (1 : ℚ) + 2 = 3 := by norm_num
example : (3 + 1) / 2 = 2 := by norm_num
-- Graphs on 3 labelled corners: 2^3 = 8 drawings, 3! = 6 relabellings, 1/6 + 1/2 + 1/2 + 1/6 = 8/6 = 4/3.
example : 2 ^ 3 = 8 ∧ Nat.factorial 3 = 6 := by decide
example : (1 : ℚ) / 6 + 1 / 2 + 1 / 2 + 1 / 6 = 8 / 6 ∧ (8 : ℚ) / 6 = 4 / 3 := by norm_num
-- Graphs on 4 corners: 64 drawings over 24 relabellings, summed over the 11 classes, gives 8/3.
example : (1 : ℚ) / 24 + 1 / 4 + 1 / 2 + 1 / 6 + 1 / 6 + 1 / 8 + 1 / 2 + 1 / 2 + 1 / 8 + 1 / 4
    + 1 / 24 = 64 / 24 ∧ (64 : ℚ) / 24 = 8 / 3 := by norm_num
-- Each class size times its symmetry count is the group order (orbit-stabiliser).
example : [1 * 6, 3 * 2, 3 * 2, 1 * 6] = [6, 6, 6, 6] := by decide
example : [1 * 24, 6 * 4, 12 * 2, 4 * 6, 4 * 6, 3 * 8, 12 * 2, 12 * 2, 3 * 8, 6 * 4, 1 * 24]
    = List.replicate 11 24 := by decide
-- Finite sets, sizes 0 to 4: 1 + 1 + 1/2 + 1/6 + 1/24.
example : ((Finset.range 5).sum fun n => (1 : ℚ) / Nat.factorial n) = 65 / 24 := by
  simp [Finset.sum_range_succ, Nat.factorial]; norm_num
-- |GL(3, F2)| = (8 - 1)(8 - 2)(8 - 4) = 168.
example : (2 ^ 3 - 1) * (2 ^ 3 - 2) * (2 ^ 3 - 4) = 168 := by norm_num

#print axioms gc_card_hom_self_eq_of_iso
#print axioms gc_card_out_eq
#print axioms gc_card_eq_sum
#print axioms gc_core_card_hom
#print axioms gc_core_isIsomorphic_iff
#print axioms groupoidCard_actionCategory
#print axioms groupoidCard_eq_of_equivalence
#print axioms groupoidCard_finite_sets
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'gc_card_hom_self_eq_of_iso' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_card_out_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_card_eq_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_core_card_hom' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_core_isIsomorphic_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'groupoidCard_actionCategory' depends on axioms: [propext, Classical.choice, Quot.sound]
'groupoidCard_eq_of_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'groupoidCard_finite_sets' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: let all six shuffles $`S_3`$ move a, b, c. In the loop that prints `Z/3 turning a, b, c`, add the entry `("S3 shuffling a, b, c", perms([0, 1, 2]))`. One class, each point held by 2 of the 6 shuffles: cardinality 1/2, which is 3 / 6.
> - Guess first: let $`\mathbb{Z}/2`$ move nothing, `[[0, 1, 2], [0, 1, 2]]`. Three classes, each held by both moves: 1/2 + 1/2 + 1/2 = 3/2. The same total as the swap, from a different groupoid, so cardinality alone cannot tell groupoids apart.
> - Guess first: graphs on 5 corners. Change `(3, 4)` in the graphs loop to `(3, 4, 5)`. There are 1,024 drawings, 120 relabellings and 34 shapes, and the weights add to 128/15 = 1,024 / 120, not 34. The run takes a few seconds longer.
> - Guess first: let $`\mathbb{Z}/4`$ act through the swap, its odd turns swapping a and b and its even turns moving nothing. Add `("Z/4, odd turns swapping a and b", [[0, 1, 2], [1, 0, 2], [0, 1, 2], [1, 0, 2]])` to the same loop as the first change. Two classes: the pair is held by 2 of the 4 turns and c by all 4, so 1/2 + 1/4 = 3/4, which is 3 / 4. Moves that act alike still count separately.

---

## The usual mistake

> [!warning]
> **Counting orbits instead of the groupoid.** The orbit set $`X / G`$ has 2 points, Burnside's average (3 + 1) / 2 = 2 ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md)). That answers "how many shapes". Only the groupoid cardinality, 3/2, answers "how many, discounted by symmetry", and only it equals $`\lvert X\rvert / \lvert G\rvert`$.
>
> - **Adding over objects, not classes.** 1 + 1 + 1/2 = 5/2. The skeleton, an equivalent groupoid, gives 3/2, so the count is not a property of the groupoid.
> - **Turning the weight upside down.** 1 + 2 = 3. A point held by more moves stands for less of the set, so its weight shrinks.
> - **Assuming every sum converges.** Finite sets with a chosen order reach 6 by size 5 and grow by 1 per size: no cardinality exists.
> - **Expecting a whole number.** 4/3 for 3-corner graphs is correct. Groupoid cardinalities are non-negative numbers, often fractions, sometimes irrational, like e.

---

## Where you meet it in real life

- **Counting graphs.** Chemists and network scientists count shapes up to relabelling. Labelled drawings over $`n!`$ gives the symmetry-weighted count, not the number of shapes: 64 / 24 = 8/3 for 4 corners, against 11 shapes.
- **Feynman diagrams.** In quantum field theory each diagram enters a sum with a factor 1 over its number of symmetries. Baez and Dolan read those sums as groupoid cardinalities of finite sets with structure.
- **Exponential generating functions.** Every such series at 1 is the cardinality of a groupoid of structured finite sets. Finite sets give e; sets with a chosen subset give $`e^2`$.
- **Vector spaces over $`\mathbb{F}_2`$.** One class per dimension $`n`$, with $`\lvert \mathrm{GL}(n, \mathbb{F}_2)\rvert`$ symmetries (the invertible $`n`$ by $`n`$ matrices over the two-element field): 1, 1, 6, 168, 20,160, …. The cardinality is about 2.172668750850.

> **Say it back**
> A group moving a set gives the action groupoid: the members are objects and each move is an arrow. Its components are the orbits and its arrows from a point to itself are that point's stabiliser. Groupoid cardinality adds 1 over the symmetry count of each component. Orbit-stabiliser makes that sum equal to the set's size over the group's size, 3/2 for two points swapped and one held. Equivalent groupoids give equal sums, and finite sets with bijections give e.

---

## What this builds on

- [Groupoids](01-groupoids-and-the-fundamental-groupoid.md): categories whose arrows can all be undone, with components and vertex groups.
- [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): orbits, stabilisers, orbit-stabiliser and Burnside's count.
- [Exponential generating functions](../../04-Combinatorics%20and%20graphs/07-Generating%20Functions/04-exponential-generating-functions.md): series that divide each count by $`n!`$, here read as groupoid cardinalities.
- [The binomial series and the number e](../../06-Calculus%20and%20analysis/06-Series/06-binomial-series-and-e.md): e as the sum of 1 over every factorial, and derangements.
- [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): full, faithful, essentially surjective functors and skeletons.

## Where this goes next

- [Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md): the next card, which describes kinds of structure on a set, such as a group or a vector space, by one monad.
- [Lawvere theories](04-lawvere-theories.md): vector spaces over $`\mathbb{F}_2`$, whose groupoid is counted above, as the models of one theory with $`2^n`$ operations of $`n`$ inputs.
- [Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md): vector spaces over $`\mathbb{F}_2`$ again, now with the swap of two of them as extra structure.
- [Descent and stacks](../09-Toposes%20and%20Higher%20Categories/06-descent-and-stacks.md): belts glued from two strips, whose re-choices at the splices make an action groupoid, counted by the formula on this card.

Objects glued from local pieces, such as line bundles, also form groupoids, with symmetries on every piece; whether their count survives cutting the space into finer pieces is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- John C. Baez and James Dolan, "From finite sets to Feynman diagrams", in Mathematics Unlimited: 2001 and Beyond, Springer, 2001, pages 29–50, [doi:10.1007/978-3-642-56478-9_3](https://doi.org/10.1007/978-3-642-56478-9_3). Defines groupoid cardinality, shows finite sets give e, and reads generating functions and Feynman diagrams this way.
- John C. Baez, Alexander E. Hoffnung and Christopher D. Walker, "Higher dimensional algebra VII: groupoidification", Theory and Applications of Categories 24 (2010), [journal page](http://www.tac.mta.ca/tac/volumes/24/18/24-18abs.html). The action groupoid, the formula |X//G| = |X|/|G|, and invariance under equivalence.
