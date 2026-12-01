# Descent and stacks: gluing objects rather than functions, where the gluing data must agree on triple overlaps

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Descent and stacks

---

## General Overview

A workshop makes a drive belt 400 cm round from two lengths of belting. Strip U runs from −10 cm to 210 cm round the belt, and strip V from 190 cm to 410 cm, that is, back to 10 cm. They overlap at two splices: A, from −10 to 10 cm, and B, from 190 to 210 cm.

At each splice the fitter lays the strips face to face, written +1, or turns one over first, written −1. That gives 4 ways to splice. But turning a whole strip over flips both splices at once. So (+1, +1) and (−1, −1) make the same belt, a plain loop. The other two make a belt with a half twist, a **Möbius band**, which some conveyors use so both faces wear evenly.

So there are 4 recipes but only 2 belts. A plain loop has two edges, each 400 cm long. A Möbius band has one edge, 800 cm long. Every strip and splice looks the same in both; only the choices at the splices differ.

In mathematical terms each belt is a **line bundle** over its centre circle: a line across the belt over every point, called the **fibre**, looking like a plain strip over each short arc. Each fibre also carries a length, like a ruler laid across the belt. A matching of two fibres must keep lengths, so it either keeps the ruler as it is or turns it end for end: +1 or −1.

[Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md) glue *functions*: two local values agree on an overlap or they do not. Strips are *objects*, matched on a splice by a chosen **isomorphism** (a reversible matching, here keep or flip). That choice is extra data, and it must be consistent wherever three pieces meet. Objects with their isomorphisms form a **groupoid** (a category whose arrows can all be undone), and a groupoid-valued sheaf is a **stack**.

**To glue objects, record a chosen isomorphism on each overlap, demand that the choices agree on every triple overlap (the cocycle condition), and count two recipes as the same object when re-choosing each local piece turns one into the other; the result is a stack, here two belts with two symmetries each, and no sheaf of sets can hold it.**

**What kind of fact this is:** descent data, the cocycle condition, prestacks, stacks and the classifying stack BG are definitions. Proved on this card in Why it works: the cocycle condition makes gluing well defined; the belts form 2 classes with 2 automorphisms each; no sheaf of sets can replace this stack. That such bundles form a stack on any space is stated with its key steps and a source (Vistoli, Chapter 4).

### The picture: two strips, two splices

<p align="center"><img src="../figures/descent-and-stacks.svg" alt="A circle 400 cm round covered by two arcs, strip U on the right and strip V on the left, overlapping at splice A at the top and splice B at the bottom." width="420"></p>

To scale: the dashed circle is the belt's centre line, with 0 cm at the top and distances running clockwise. The outer arc is strip U, the inner arc strip V.

---

## The formula

Reminders: a **fibration** is a functor down to a base along which objects can be pulled back ([Fibrations](../08-Categories%20in%20Depth/10-grothendieck-fibrations.md)); a **cover** of an open set is a family of open sets whose union is that set ([Sites](03-sites-and-grothendieck-topologies.md)).

Let X be a space covered by open sets $`U_i`$, with double overlaps $`U_{ij} = U_i \cap U_j`$ and triple overlaps $`U_{ijk} = U_i \cap U_j \cap U_k`$.

- A **descent datum** is an object $`E_i`$ over each $`U_i`$, with an isomorphism $`\varphi_{ij}`$ from $`E_j`$ to $`E_i`$ over each $`U_{ij}`$.
- The **cocycle condition** says that these agree on every triple overlap:

```math
\varphi_{ij} \circ \varphi_{jk} = \varphi_{ik} \quad \text{on } U_{ijk}, \text{ for all } i, j, k
```

**Read it aloud:** matching k to j and then j to i is the same as matching k to i directly, wherever all three overlap.

A **trivialisation** is the chosen identification of a piece with a plain strip. A **re-trivialisation** changes each $`E_i`$ by an isomorphism $`g_i`$. It turns one descent datum into an isomorphic one:

```math
\varphi_{ij} \;\longmapsto\; g_i \circ \varphi_{ij} \circ g_j^{-1}
```

**Read it aloud:** re-choose each piece, and each matching changes by the choice at one end and the undone choice at the other.

A **stack** is a fibration in groupoids F over the open sets of X (F(U) is the groupoid of objects over U; restriction is the pull-back) such that, for every open set U and every cover $`\{U_i\}`$ of U, gluing is an equivalence of groupoids (a functor that matches objects up to isomorphism and matches arrows one to one). Descent data on a cover of U are defined as above, with U in place of X:

```math
F(U) \;\simeq\; \mathrm{Desc}(\{U_i \to U\})
```

**Read it aloud:** objects over U, with their isomorphisms, are the same as descent data on the cover of U, with theirs.

If only arrows are sure to glue, and some descent data may glue to nothing, F is a **prestack**. On the belt, with Z the set of descent data and C the group of re-trivialisations:

```math
\sum_{[E]} \frac{1}{\lvert \mathrm{Aut}(E) \rvert} \;=\; \frac{\lvert Z \rvert}{\lvert C \rvert} \;=\; \frac{4}{4} \;=\; 1
```

**Read it aloud:** add one over the symmetry count of each kind of belt; the total is recipes divided by re-choices.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`X`$ | the space being covered | the belt's centre line, a circle 400 cm round | — |
| $`U_i`$; $`U`$, $`V`$, $`W`$ | the open sets of a cover | strips from −10 to 210 cm and 190 to 410 cm; a patch from −5 to 5 cm | more sets, more data, same classes |
| $`U_{ij}`$, $`U_{ijk}`$ | double and triple overlaps | splices A and B; the patch, where U, V and W all meet | more pieces, more signs to choose |
| $`E_i`$ | an object over $`U_i`$ | a plain strip with a length on each crosswise line | — |
| $`\varphi_{ij}`$ | the matching on an overlap | +1 (face to face) or −1 (flipped), one per splice | — |
| $`g_i`$ | a re-trivialisation of piece i | turn strip i over (−1) or not (+1) | — |
| $`F`$, $`F(U)`$ | the stack; its groupoid over U | belts over U and their symmetries | — |
| $`\mathrm{Desc}(\{U_i \to U\})`$ | the groupoid of descent data on a cover of U | 4 recipes, matched by re-trivialisations | — |
| $`Z`$, $`C`$, $`\lvert\cdot\rvert`$ | descent data; re-trivialisations; number of members | 4 and 4 on two strips; 8 and 8 with the patch | — |
| $`[E]`$, $`\mathrm{Aut}(E)`$ | an isomorphism class; its symmetries | plain loop and Möbius band; +1 and −1 each | more symmetries, smaller share of 1 |
| $`H^1`$ | cocycles counted up to re-trivialisation (Čech) | 2 classes on the circle with signs ±1 | — |
| $`G`$, $`BG`$ | a finite group of matchings; the stack of G-bundles | {+1, −1}; double covers | S3 gives 3 classes |

### When it holds

- **Matchings are isomorphisms, not equalities.** Ask the strips to be equal on each splice and only (+1, +1) is allowed: the Möbius band disappears. Gluing objects as if they were functions loses every twisted object.
- **The cocycle condition holds on every triple overlap.** Flip a patch over splice A against U but not against V, with U and V face to face. The two faces over the patch become one: the fibre's two unit vectors (the length-1 marks, one towards each edge) are glued into 1.
- **Each fibre carries a length.** Then every matching is +1 or −1, and each belt has 2 symmetries. Without lengths there are the same 2 classes but infinitely many symmetries (scaling by any nowhere-zero function), and 1/2 + 1/2 has no meaning.
- **Each strip on its own is plain.** An arc carries only the plain strip, so only the signs vary. A cover by sets that are not arcs would need twisted $`E_i`$.

---

## Why it works

### Step 0: identifications are data

Gluing functions needs no choices: two values on an overlap are equal or not. Gluing objects needs a chosen matching on each overlap, and different choices can give different objects.

So the choices must fit where three pieces meet. Two recipes give the same object when re-choosing the pieces carries one to the other. An object's symmetries are the re-choices that fix its recipe. The objects form a groupoid, not a set.

### Step 1: the cocycle condition makes gluing well defined

Glue by taking every piece $`E_i`$ and declaring a point v of $`E_j`$ over x equal to the point $`\varphi_{ij}(v)`$ of $`E_i`$ over x. The result is a space only when "declared equal" is an equivalence relation: every point equals itself, the relation runs both ways, and two links make one.

Those three laws are the cocycle condition read three times:

- $`i = j = k`$ gives $`\varphi_{ii} = \mathrm{id}`$: every point equals itself.
- $`k = i`$ gives $`\varphi_{ij} \circ \varphi_{ji} = \mathrm{id}`$: the relation runs both ways.
- All i, j, k give transitivity: two links make one.

On two strips there are 6 sign slots (U with U, V with V, and two pieces each for U with V and V with U): 64 sets of signs, of which 4 pass. Each passing set is fixed by its signs on splices A and B.

A patch W from −5 to 5 cm creates real triple overlaps: 11 slots, 2,048 sets, 8 pass. Flip W against U but not against V, with U and V face to face, and the glued fibre over the patch has 1 point instead of 2.

<details>
<summary>Detailed proof: the glued object exists, and is unique up to isomorphism</summary>

Let $`\sim`$ identify $`(j, x, v)`$ with $`(i, x, \varphi_{ij}(v))`$ for x in $`U_{ij}`$. By the three cases above it is an equivalence relation. Let E be the set of classes, with the quotient topology.

The map from $`E_i`$ to E is one to one: two points of $`E_i`$ over x are identified only through $`\varphi_{ii}`$, the identity. So E restricted to $`U_i`$ is a copy of $`E_i`$, and the copies are matched on $`U_{ij}`$ by $`\varphi_{ij}`$ itself. That makes $`(E, \text{the copies})`$ a glued object for the datum.

Uniqueness: if E′ also restricts to the $`E_i`$ with the same matchings, define a map piece by piece as the identity of each $`E_i`$. The matchings agree on overlaps, so the pieces define one map, and its inverse is built the same way. That a length-preserving line bundle stays one after gluing is a local check, true on each piece. The point-set details for general spaces are in Vistoli, Chapter 4.

</details>

### Step 2: re-trivialising sorts the recipes into two classes

Turning strip U over multiplies both its matchings by −1: in signs, $`g_U \varphi_{UV} g_V`$ replaces $`\varphi_{UV}`$. The 4 re-trivialisations ($`g_U`$ and $`g_V`$ each ±1) sort the 4 recipes into orbits (groups of recipes that re-trivialising turns into one another):

- (+1, +1) and (−1, −1): the plain loop.
- (−1, +1) and (+1, −1): the Möbius band.

The product of the two splice signs never changes, since each $`g_i`$ appears in it twice. So there are exactly 2 classes.

A re-trivialisation that fixes a recipe is a symmetry. Here $`g_U = g_V`$ does, in both classes: "do nothing" (+1) and "flip every fibre" (−1). So each belt has 2 automorphisms.

The second road glues directly. Each fibre has 2 unit vectors, one pointing to each edge. Glue them by the signs and follow them round: the plain loop gives 2 edges of 400 cm, the Möbius band 1 edge of 800 cm. These unit vectors form a double cover of the circle ([Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md)); one edge of double length is the pen test of [Orientability](../../17-Topology/03-Surfaces%20and%20Manifolds/03-orientability-mobius-strip-and-klein-bottle.md).

The two classes are the Čech group $`H^1`$ of the circle with coefficients ±1, which counts cocycles up to re-trivialisation ([Cech cohomology](../../22-Algebraic%20geometry/08-Sheaf%20Cohomology%20and%20Differentials/04-cech-cohomology-of-projective-space.md)). Čech counts classes; the stack also keeps the symmetries.

### Step 3: the groupoid cardinality is 1

The re-trivialisations are a group C acting on the set Z of descent data. The groupoid it makes is an action groupoid, so its cardinality is $`\lvert Z\rvert / \lvert C\rvert`$ ([Action groupoids](../08-Categories%20in%20Depth/02-action-groupoids-and-groupoid-cardinality.md)). Here that is 4/4 = 1, and counting class by class gives 1/2 + 1/2 = 1.

With the patch W, there are 8 descent data and 8 re-trivialisations, still 2 classes with 2 automorphisms each: 8/8 = 1. A finer cover changes the recipes, not the groupoid, as "gluing is an equivalence" promises.

### Step 4: no sheaf of sets can replace it

Try keeping only the isomorphism classes. On U there is 1 class (every belt over an arc is plain); on V, 1; on the two splices together, 1. A sheaf glues a compatible family to exactly one global section, so a sheaf of classes would give 1 class on the whole belt. There are 2.

The lost information is the matching on each splice: a set records whether two things are equal, not how they are matched.

<details>
<summary>Detailed proof: no sheaf of sets is equivalent to this stack</summary>

Read a sheaf of sets S as a fibration in groupoids whose groupoids have only identity arrows. An equivalence of fibred groupoids from F to S would give, over the whole circle, an equivalence of groupoids from F(X) to S(X).

An equivalence of groupoids is fully faithful, so it maps the automorphism group of each object one to one onto the automorphism group of its image. The plain loop has 2 automorphisms. Every object of S(X) has 1. So no equivalence exists.

</details>

### Step 5: arrows glue too, and the classifying stack BG

Arrows glue too: a symmetry of a belt is a sign on U and one on V agreeing on both splices, so 2 per belt. That is the prestack condition; Step 1 completes the stack.

Replace the signs by any finite group G. A **G-bundle** over U is a space over U, acted on by G, that looks like U × G over each small region. These bundles form a stack, the **classifying stack BG**. For G = {+1, −1}, a G-bundle is a belt's pair of unit vectors, so BG over the circle holds our two belts.

On two strips a G-bundle is a pair (a, b), one member of G per splice, and re-trivialising by (g, h) gives $`(g a h^{-1}, g b h^{-1})`$. Classes match the conjugacy classes of G (c and $`g c g^{-1}`$ lie in one class), and automorphism groups are centralisers (the members commuting with a given one).

| Group G | Gluings | Classes | Automorphisms | Sum of 1 over automorphisms |
| --- | ---: | ---: | --- | --- |
| {+1, −1} | 4 | 2 | 2, 2 | 4/4 = 1 |
| rotations of 3 points | 9 | 3 | 3, 3, 3 | 9/9 = 1 |
| S3, all 6 shuffles of 3 points | 36 | 3 | 2, 3, 6 | 36/36 = 1 |

<details>
<summary>Detailed proof: classes are conjugacy classes, automorphisms are centralisers</summary>

Take $`h = g b`$. Then $`(g a h^{-1}, g b h^{-1}) = (g\, a b^{-1} g^{-1},\ e)`$, where e is G's member that changes nothing. So every class contains a pair $`(c, e)`$, with c conjugate to $`a b^{-1}`$.

Two pairs $`(c, e)`$ and $`(c', e)`$ lie in one class exactly when some (g, h) has $`g h^{-1} = e`$ and $`g c h^{-1} = c'`$, that is, g = h and $`g c g^{-1} = c'`$. So classes are conjugacy classes. The (g, h) fixing $`(c, e)`$ are those with g = h and $`g c = c g`$: the centraliser of c.

</details>

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| sign slots on two strips | 1 (U with U) + 1 (V with V) + 2 (U with V) + 2 (V with U) | 6 |
| sets of signs | 2 to the power 6 | 64 |
| pass the cocycle test | free choice only on splices A and B | 4 |
| re-trivialisations | 2 choices for U times 2 for V | 4 |
| classes | product of the splice signs, +1 or −1 | **2** |
| automorphisms of each | $`g_U = g_V`$, +1 or −1 | 2 |
| groupoid cardinality | 1/2 + 1/2, and 4/4 | **1** |
| edges after gluing | plain loop; Möbius band | 400 and 400 cm; 800 cm |
| with the patch W | 2,048 sets of signs, 8 pass, 8 re-trivialisations | 2 classes, 8/8 |

Four recipes make two belts, each with two symmetries, and the weighted count 1/2 + 1/2 equals the plain ratio 4/4.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop the cocycle test | 64 gluing sets, not 4 | The other 60 glue some point to its own mirror image |
| Break it on the triple overlap at the patch | 1 point in the fibre, not 2 | The two faces are declared equal: the line folds in half |
| Forget re-trivialisation | 4 belts, not 2 | Turning a whole strip over changes the recipe, not the belt |
| Keep only the classes, as a sheaf | 1 class on the belt, not 2 | A set cannot record how the splices were matched |

The code prints all four.

---

## Code, from first principles, and it actually runs

The belt is 80 sample points, 5 cm apart. Each open set is a set of points, and its pieces are found by walking to neighbours. The code takes three roads to the count of 2 belts with 2 symmetries each. Road 1 lists every set of signs, keeps those passing the cocycle test on every triple overlap, and sorts them into orbits under re-trivialisation. Road 2 glues the two unit vectors over every point with union-find (a structure that merges groups of points) and measures the edges. Road 3 counts the gluings of any finite group as pairs (a, b) and compares them with conjugacy classes and centralisers found by brute force. Only Python's `math` is imported, for the figure's coordinates.

### Python

```python
# Descent and stacks -- the check behind the card.  Only math is imported, for
# the figure.  A belt 400 cm round is sampled every 5 cm: 80 points.  Strip U
# runs from -10 cm to 210 cm, strip V from 190 cm to 410 cm, so they overlap
# in two splices: A round 0 cm and B round 200 cm.  A line bundle with a length
# on each fibre is glued from plain strips by a sign on each piece of each
# overlap: +1 keeps the face, -1 flips it.  Road 1 lists all gluing data, keeps
# those passing the cocycle test and sorts them into gauge orbits.  Road 2
# glues the two unit vectors over every point and measures the glued edges.
# Road 3 counts gluings for any finite group against its conjugacy classes.
import math
N, STEP = 80, 5

def arc(a, b): return frozenset((p // STEP) % N for p in range(a, b + 1, STEP))

def pieces(s):                         # connected pieces, each a set of points
    left, out = set(s), []
    while left:
        todo, comp = [min(left)], set()
        while todo:
            x = todo.pop()
            if x in left:
                left.discard(x); comp.add(x); todo += [(x + 1) % N, (x - 1) % N]
        out.append(frozenset(comp))
    return sorted(out, key=min)

def find(par, x):
    while par[x] != x: x = par[x]
    return x

def signs(m, k): return tuple(1 - 2 * ((m >> t) & 1) for t in range(k))

def val(d, slots, i, j, x):            # the sign d puts on U_i and U_j at x
    return next(s for s, (a, b, P) in zip(d, slots) if (a, b) == (i, j) and x in P)

def descent(cover):                    # road 1
    n, r = len(cover), range(len(cover))
    slots = [(i, j, P) for i in r for j in r for P in pieces(cover[i] & cover[j])]
    tri = [(i, j, k, min(P)) for i in r for j in r for k in r
           for P in pieces(cover[i] & cover[j] & cover[k])]
    gslots = [(i, P) for i in r for P in pieces(cover[i])]
    every = [signs(m, len(slots)) for m in range(2 ** len(slots))]
    good = [d for d in every if all(val(d, slots, i, j, x) * val(d, slots, j, k, x)
                                    == val(d, slots, i, k, x) for i, j, k, x in tri)]
    gauges = [signs(m, len(gslots)) for m in range(2 ** len(gslots))]
    def act(g, d):                     # phi_ij becomes g_i phi_ij g_j
        gv = lambda i, x: next(s for s, (a, P) in zip(g, gslots) if a == i and x in P)
        return tuple(gv(i, min(P)) * s * gv(j, min(P)) for s, (i, j, P) in zip(d, slots))
    seen, classes = set(), []
    for d in good:
        if d not in seen:
            orbit = {act(g, d) for g in gauges}
            seen |= orbit
            classes.append((d, len(orbit), sum(act(g, d) == d for g in gauges)))
    return slots, len(every), good, len(gauges), classes

def glue(cover, slots, d):             # road 2: fibre sizes and edge lengths
    nodes = [(i, x, s) for i in range(len(cover)) for x in sorted(cover[i]) for s in (1, -1)]
    idx = {v: t for t, v in enumerate(nodes)}
    same = list(range(len(nodes)))
    for i, x, s in nodes:
        for j in range(len(cover)):
            if x in cover[j]:
                a, b = find(same, idx[(j, x, s)]), find(same, idx[(i, x, val(d, slots, i, j, x) * s)])
                same[a] = b
    near = same[:]
    for i, x, s in nodes:
        if (x + 1) % N in cover[i]:
            a, b = find(near, idx[(i, x, s)]), find(near, idx[(i, (x + 1) % N, s)])
            near[a] = b
    fibre = [len({find(same, idx[v]) for v in nodes if v[1] == x}) for x in range(N)]
    roots = [find(near, p) for p in {find(same, t) for t in range(len(nodes))}]
    return min(fibre), max(fibre), sorted(STEP * roots.count(r) for r in set(roots))

def comp(p, q): return tuple(p[q[t]] for t in range(len(q)))
def inv(p): return tuple(sorted(range(len(p)), key=lambda t: p[t]))

def by_gluing(G):                      # road 3: data (a, b), gauge (g, h)
    act = lambda g, h, a: comp(comp(g, a), inv(h))
    seen, auts = set(), []
    for a in G:
        for b in G:
            if (a, b) not in seen:
                seen |= {(act(g, h, a), act(g, h, b)) for g in G for h in G}
                auts.append(sum((act(g, h, a), act(g, h, b)) == (a, b) for g in G for h in G))
    return sorted(auts)

def by_conjugacy(G):
    seen, cents = set(), []
    for a in G:
        if a not in seen:
            seen |= {comp(comp(g, a), inv(g)) for g in G}
            cents.append(sum(comp(g, a) == comp(a, g) for g in G))
    return sorted(cents)

sg = lambda s: "+1" if s > 0 else "-1"
SP = [(-10, 210), (190, 410), (-5, 5)]
U, V, W = (arc(a, b) for a, b in SP)
print("belt: %d points, %d cm apart, %d cm round; U from %d to %d cm, V from %d to %d cm" % (N, STEP, N * STEP, *SP[0], *SP[1]))
cm = lambda x: STEP * (x - N if x > 3 * N // 4 else x)
print("splices: " + ", ".join("%s at %s cm" % (n, " ".join(str(cm(x)) for x in sorted(P, key=cm))) for n, P in zip("AB", pieces(U & V))))
slots, total, good, ng, classes = descent([U, V])
print("cover U, V: %d sign slots, %d gluing sets, %d pass the cocycle test" % (len(slots), total, len(good)))
AB = lambda d: "(%s, %s)" % (sg(val(d, slots, 0, 1, 0)), sg(val(d, slots, 0, 1, 40)))
for d in good:
    lo, hi, edges = glue([U, V], slots, d)
    prod = val(d, slots, 0, 1, 0) * val(d, slots, 0, 1, 40)
    assert lo == hi == 2 and len(edges) == (2 if prod > 0 else 1)
    print("glue %s on (A, B): product %s, fibre 2 points, edges %s cm: %s"
          % (AB(d), sg(prod), " and ".join(map(str, edges)), {1: "cylinder", -1: "Mobius band"}[prod]))
print("re-trivialisations: %d" % ng)
for d, orb, aut in classes:
    print("class of %s: orbit %d, automorphisms %d" % (AB(d), orb, aut))
num = sum(ng // a for d, o, a in classes); assert num == len(good) == 4 and len(classes) == 2 and num % ng == 0
print("groupoid cardinality: %s = %d/%d = %d" % (" + ".join("1/%d" % a for d, o, a in classes), num, ng, num // ng))
slots3, total3, good3, ng3, classes3 = descent([U, V, W])
print("cover U, V, W (patch W, %d to %d cm): %d slots, %d gluing sets, %d pass" % (*SP[2], len(slots3), total3, len(good3)))
print("  re-trivialisations %d, classes %d, automorphisms %s, cardinality %d/%d"
      % (ng3, len(classes3), " ".join(str(a) for d, o, a in classes3), len(good3), ng3))
assert len(classes3) == 2 and [a for d, o, a in classes3] == [2, 2]
shadow = [len(descent([S])[4]) for S in (U, V, U & V)]
print("classes on U %d, on V %d, on the splices %d (automorphisms %d)" % (*shadow, descent([U & V])[4][0][2]))
print("a sheaf of classes predicts %d on the belt; the belt has %d" % (shadow[0] * shadow[1], len(classes)))
assert shadow == [1, 1, 1] and len(classes) == 2
for name, G in [("Z/2", [(0, 1), (1, 0)]), ("Z/3", [(0, 1, 2), (1, 2, 0), (2, 0, 1)]),
                ("S3", [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)])]:
    a, c, L = by_gluing(G), by_conjugacy(G), len(G) ** 2
    assert a == c and sum(L // t for t in a) == L
    print("group %s: %d gluings, %d classes, automorphisms %s, sum 1/|Aut| = %d/%d"
          % (name, L, len(a), " ".join(map(str, a)), sum(L // t for t in a), L))
    assert name != "Z/2" or a == [aut for d, o, aut in classes]
print("mistake 1, cocycle test dropped: %d gluing sets, not %d" % (total, len(good)))
bad = tuple(-1 if {i, j} == {0, 2} else 1 for i, j, P in slots3); assert bad not in good3
print("mistake 2, patch glued -1 to U, +1 to V: fibre over the patch has %d point, not 2"
      % glue([U, V, W], slots3, bad)[0])
print("mistake 3, re-trivialisation forgotten: %d bundles, not %d" % (len(good), len(classes)))
print("mistake 4, classes treated as a sheaf: %d class on the belt, not %d" % (shadow[0], len(classes)))
pt = lambda r, p: "(%.1f, %.1f)" % (210 + r * math.sin(math.pi * p / 200), 150 - r * math.cos(math.pi * p / 200))
print("figure, U r=110 from %s to %s; V r=90 from %s to %s"
      % (pt(110, -10), pt(110, 210), pt(90, 190), pt(90, 410)))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
belt: 80 points, 5 cm apart, 400 cm round; U from -10 to 210 cm, V from 190 to 410 cm
splices: A at -10 -5 0 5 10 cm, B at 190 195 200 205 210 cm
cover U, V: 6 sign slots, 64 gluing sets, 4 pass the cocycle test
glue (+1, +1) on (A, B): product +1, fibre 2 points, edges 400 and 400 cm: cylinder
glue (-1, +1) on (A, B): product -1, fibre 2 points, edges 800 cm: Mobius band
glue (+1, -1) on (A, B): product -1, fibre 2 points, edges 800 cm: Mobius band
glue (-1, -1) on (A, B): product +1, fibre 2 points, edges 400 and 400 cm: cylinder
re-trivialisations: 4
class of (+1, +1): orbit 2, automorphisms 2
class of (-1, +1): orbit 2, automorphisms 2
groupoid cardinality: 1/2 + 1/2 = 4/4 = 1
cover U, V, W (patch W, -5 to 5 cm): 11 slots, 2048 gluing sets, 8 pass
  re-trivialisations 8, classes 2, automorphisms 2 2, cardinality 8/8
classes on U 1, on V 1, on the splices 1 (automorphisms 4)
a sheaf of classes predicts 1 on the belt; the belt has 2
group Z/2: 4 gluings, 2 classes, automorphisms 2 2, sum 1/|Aut| = 4/4
group Z/3: 9 gluings, 3 classes, automorphisms 3 3 3, sum 1/|Aut| = 9/9
group S3: 36 gluings, 3 classes, automorphisms 2 3 6, sum 1/|Aut| = 36/36
mistake 1, cocycle test dropped: 64 gluing sets, not 4
mistake 2, patch glued -1 to U, +1 to V: fibre over the patch has 1 point, not 2
mistake 3, re-trivialisation forgotten: 4 bundles, not 2
mistake 4, classes treated as a sheaf: 1 class on the belt, not 2
figure, U r=110 from (192.8, 41.4) to (192.8, 258.6); V r=90 from (224.1, 238.9) to (224.1, 61.1)
ALL CHECKS PASS
```

### Rust

The same check in Rust, built with `rustc --edition 2021 -O`.

```rust
// Descent and stacks -- the same check as the Python, in Rust.  No crates.
// A belt 400 cm round is sampled every 5 cm: 80 points.  Strip U runs from
// -10 cm to 210 cm, strip V from 190 cm to 410 cm, so they overlap in two
// splices: A round 0 cm and B round 200 cm.  A line bundle with a length on
// each fibre is glued from plain strips by a sign on each piece of each
// overlap: +1 keeps the face, -1 flips it.  Road 1 lists all gluing data, keeps
// those passing the cocycle test and sorts them into gauge orbits.  Road 2
// glues the two unit vectors over every point and measures the glued edges.
// Road 3 counts gluings for any finite group against its conjugacy classes.
use std::collections::{HashMap, HashSet};
const N: usize = 80; const STEP: i64 = 5;
type Set = Vec<bool>;
type Slot = (usize, usize, Set); type Class = (Vec<i32>, usize, usize);

fn arc(a: i64, b: i64) -> Set {
    let (mut s, mut p) = (vec![false; N], a);
    while p <= b { s[p.div_euclid(STEP).rem_euclid(N as i64) as usize] = true; p += STEP; }
    s
}
fn and(a: &Set, b: &Set) -> Set { (0..N).map(|x| a[x] && b[x]).collect() }
fn first(s: &Set) -> usize { (0..N).find(|&x| s[x]).unwrap() }
fn pieces(s: &Set) -> Vec<Set> {
    let (mut left, mut out) = (s.clone(), vec![]);
    while left.iter().any(|&b| b) {
        let (mut todo, mut comp) = (vec![first(&left)], vec![false; N]);
        while let Some(x) = todo.pop() {
            if left[x] { left[x] = false; comp[x] = true; todo.push((x + 1) % N); todo.push((x + N - 1) % N); }
        }
        out.push(comp);
    }
    out
}
fn find(par: &Vec<usize>, mut x: usize) -> usize { while par[x] != x { x = par[x]; } x }
fn signs(m: usize, k: usize) -> Vec<i32> { (0..k).map(|t| 1 - 2 * ((m >> t) & 1) as i32).collect() }
fn val(d: &[i32], slots: &[Slot], i: usize, j: usize, x: usize) -> i32 {
    slots.iter().zip(d).find(|((a, b, p), _)| *a == i && *b == j && p[x]).unwrap().1.clone()
}
fn descent(cover: &[Set]) -> (Vec<Slot>, usize, Vec<Vec<i32>>, usize, Vec<Class>) {
    let n = cover.len();
    let (mut slots, mut tri, mut gslots) = (vec![], vec![], vec![]);
    for i in 0..n { for j in 0..n { for p in pieces(&and(&cover[i], &cover[j])) { slots.push((i, j, p)); } } }
    for i in 0..n { for j in 0..n { for k in 0..n {
        for p in pieces(&and(&and(&cover[i], &cover[j]), &cover[k])) { tri.push((i, j, k, first(&p))); }
    } } }
    for i in 0..n { for p in pieces(&cover[i]) { gslots.push((i, p)); } }
    let total = 1usize << slots.len();
    let good: Vec<Vec<i32>> = (0..total).map(|m| signs(m, slots.len())).filter(|d| tri.iter().all(|&(i, j, k, x)|
        val(d, &slots, i, j, x) * val(d, &slots, j, k, x) == val(d, &slots, i, k, x))).collect();
    let gauges: Vec<Vec<i32>> = (0..1usize << gslots.len()).map(|m| signs(m, gslots.len())).collect();
    let act = |g: &Vec<i32>, d: &Vec<i32>| -> Vec<i32> {
        let gv = |i: usize, x: usize| gslots.iter().zip(g).find(|((a, p), _)| *a == i && p[x]).unwrap().1.clone();
        slots.iter().zip(d).map(|((i, j, p), s)| gv(*i, first(p)) * s * gv(*j, first(p))).collect()
    };
    let (mut seen, mut classes) = (HashSet::new(), vec![]);
    for d in &good {
        if !seen.contains(d) {
            let orbit: HashSet<Vec<i32>> = gauges.iter().map(|g| act(g, d)).collect();
            let aut = gauges.iter().filter(|g| act(g, d) == *d).count();
            classes.push((d.clone(), orbit.len(), aut));
            seen.extend(orbit);
        }
    }
    (slots, total, good, gauges.len(), classes)
}
fn glue(cover: &[Set], slots: &[Slot], d: &[i32]) -> (usize, usize, Vec<i64>) {
    let mut nodes = vec![];
    for i in 0..cover.len() { for x in 0..N { if cover[i][x] { for s in [1, -1] { nodes.push((i, x, s)); } } } }
    let idx: HashMap<(usize, usize, i32), usize> = nodes.iter().enumerate().map(|(t, &v)| (v, t)).collect();
    let mut same: Vec<usize> = (0..nodes.len()).collect();
    for &(i, x, s) in &nodes {
        for j in 0..cover.len() {
            if cover[j][x] {
                let (a, b) = (find(&same, idx[&(j, x, s)]), find(&same, idx[&(i, x, val(d, slots, i, j, x) * s)]));
                same[a] = b;
            }
        }
    }
    let mut near = same.clone();
    for &(i, x, s) in &nodes {
        if cover[i][(x + 1) % N] {
            let (a, b) = (find(&near, idx[&(i, x, s)]), find(&near, idx[&(i, (x + 1) % N, s)]));
            near[a] = b;
        }
    }
    let fibre: Vec<usize> = (0..N).map(|x| nodes.iter().enumerate().filter(|(_, v)| v.1 == x)
        .map(|(t, _)| find(&same, t)).collect::<HashSet<_>>().len()).collect();
    let pts: HashSet<usize> = (0..nodes.len()).map(|t| find(&same, t)).collect();
    let mut edges: HashMap<usize, i64> = HashMap::new();
    for p in pts { *edges.entry(find(&near, p)).or_insert(0) += STEP; }
    let mut e: Vec<i64> = edges.into_values().collect(); e.sort();
    (*fibre.iter().min().unwrap(), *fibre.iter().max().unwrap(), e)
}
type P = Vec<usize>;
fn comp(p: &P, q: &P) -> P { q.iter().map(|&t| p[t]).collect() }
fn inv(p: &P) -> P { let mut r = vec![0; p.len()]; for t in 0..p.len() { r[p[t]] = t; } r }
fn by_gluing(g: &[P]) -> Vec<usize> {
    let act = |x: &P, y: &P, a: &P| comp(&comp(x, a), &inv(y));
    let (mut seen, mut auts) = (HashSet::new(), vec![]);
    for a in g { for b in g {
        if !seen.contains(&(a.clone(), b.clone())) {
            for x in g { for y in g { seen.insert((act(x, y, a), act(x, y, b))); } }
            auts.push(g.iter().map(|x| g.iter().filter(|y| act(x, y, a) == *a && act(x, y, b) == *b).count()).sum());
        }
    } }
    auts.sort(); auts
}
fn by_conjugacy(g: &[P]) -> Vec<usize> {
    let (mut seen, mut cents) = (HashSet::new(), vec![]);
    for a in g {
        if !seen.contains(a) {
            for x in g { seen.insert(comp(&comp(x, a), &inv(x))); }
            cents.push(g.iter().filter(|x| comp(x, a) == comp(a, x)).count());
        }
    }
    cents.sort(); cents
}
fn sg(s: i32) -> &'static str { if s > 0 { "+1" } else { "-1" } }
fn join<T: ToString>(v: &[T], sep: &str) -> String { v.iter().map(|t| t.to_string()).collect::<Vec<_>>().join(sep) }
fn main() {
    let sp = [(-10i64, 210i64), (190, 410), (-5, 5)];
    let (u, v, w) = (arc(sp[0].0, sp[0].1), arc(sp[1].0, sp[1].1), arc(sp[2].0, sp[2].1)); let uv = and(&u, &v);
    println!("belt: {} points, {} cm apart, {} cm round; U from {} to {} cm, V from {} to {} cm", N, STEP, N as i64 * STEP, sp[0].0, sp[0].1, sp[1].0, sp[1].1);
    let cm = |x: usize| STEP * if x > 3 * N / 4 { x as i64 - N as i64 } else { x as i64 };
    let spl: Vec<String> = pieces(&uv).iter().zip(["A", "B"]).map(|(p, n)| { let mut xs: Vec<i64> = (0..N).filter(|&x| p[x]).map(cm).collect(); xs.sort(); format!("{} at {} cm", n, join(&xs, " ")) }).collect();
    println!("splices: {}", spl.join(", "));
    let (c2, c3) = ([u.clone(), v.clone()], [u.clone(), v.clone(), w.clone()]);
    let (slots, total, good, ng, classes) = descent(&c2);
    println!("cover U, V: {} sign slots, {} gluing sets, {} pass the cocycle test", slots.len(), total, good.len());
    let ab = |d: &Vec<i32>| format!("({}, {})", sg(val(d, &slots, 0, 1, 0)), sg(val(d, &slots, 0, 1, 40)));
    for d in &good {
        let (lo, hi, edges) = glue(&c2, &slots, d);
        let prod = val(d, &slots, 0, 1, 0) * val(d, &slots, 0, 1, 40);
        assert!(lo == 2 && hi == 2 && edges.len() == if prod > 0 { 2 } else { 1 });
        println!("glue {} on (A, B): product {}, fibre 2 points, edges {} cm: {}", ab(d), sg(prod),
                 join(&edges, " and "), if prod > 0 { "cylinder" } else { "Mobius band" });
    }
    println!("re-trivialisations: {}", ng);
    for (d, o, a) in &classes { println!("class of {}: orbit {}, automorphisms {}", ab(d), o, a); }
    let num: usize = classes.iter().map(|c| ng / c.2).sum();
    assert!(num == good.len() && good.len() == 4 && classes.len() == 2 && num % ng == 0);
    println!("groupoid cardinality: {} = {}/{} = {}", join(&classes.iter().map(|c| format!("1/{}", c.2)).collect::<Vec<_>>(), " + "), num, ng, num / ng);
    let (slots3, total3, good3, ng3, classes3) = descent(&c3);
    println!("cover U, V, W (patch W, {} to {} cm): {} slots, {} gluing sets, {} pass", sp[2].0, sp[2].1, slots3.len(), total3, good3.len());
    let a3: Vec<usize> = classes3.iter().map(|c| c.2).collect();
    println!("  re-trivialisations {}, classes {}, automorphisms {}, cardinality {}/{}", ng3, classes3.len(), join(&a3, " "), good3.len(), ng3);
    assert!(classes3.len() == 2 && a3 == vec![2, 2]);
    let shadow: Vec<usize> = [&u, &v, &uv].iter().map(|s| descent(&[(*s).clone()]).4.len()).collect();
    println!("classes on U {}, on V {}, on the splices {} (automorphisms {})", shadow[0], shadow[1], shadow[2], descent(&[uv.clone()]).4[0].2);
    println!("a sheaf of classes predicts {} on the belt; the belt has {}", shadow[0] * shadow[1], classes.len());
    assert!(shadow == vec![1, 1, 1] && classes.len() == 2);
    let groups: Vec<(&str, Vec<P>)> = vec![("Z/2", vec![vec![0, 1], vec![1, 0]]),
        ("Z/3", vec![vec![0, 1, 2], vec![1, 2, 0], vec![2, 0, 1]]),
        ("S3", vec![vec![0, 1, 2], vec![0, 2, 1], vec![1, 0, 2], vec![1, 2, 0], vec![2, 0, 1], vec![2, 1, 0]])];
    for (name, g) in &groups {
        let (a, c, l) = (by_gluing(g), by_conjugacy(g), g.len() * g.len());
        let s: usize = a.iter().map(|t| l / t).sum();
        assert!(a == c && s == l);
        println!("group {}: {} gluings, {} classes, automorphisms {}, sum 1/|Aut| = {}/{}", name, l, a.len(), join(&a, " "), s, l);
        assert!(*name != "Z/2" || a == classes.iter().map(|c| c.2).collect::<Vec<_>>());
    }
    println!("mistake 1, cocycle test dropped: {} gluing sets, not {}", total, good.len());
    let bad: Vec<i32> = slots3.iter().map(|(i, j, _)| if (*i, *j) == (0, 2) || (*i, *j) == (2, 0) { -1 } else { 1 }).collect();
    assert!(!good3.contains(&bad));
    println!("mistake 2, patch glued -1 to U, +1 to V: fibre over the patch has {} point, not 2", glue(&c3, &slots3, &bad).0);
    println!("mistake 3, re-trivialisation forgotten: {} bundles, not {}", good.len(), classes.len());
    println!("mistake 4, classes treated as a sheaf: {} class on the belt, not {}", shadow[0], classes.len());
    let pt = |r: f64, p: f64| { let t = std::f64::consts::PI * p / 200.0; format!("({:.1}, {:.1})", 210.0 + r * t.sin(), 150.0 - r * t.cos()) };
    println!("figure, U r=110 from {} to {}; V r=90 from {} to {}", pt(110.0, -10.0), pt(110.0, 210.0), pt(90.0, 190.0), pt(90.0, 410.0));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
belt: 80 points, 5 cm apart, 400 cm round; U from -10 to 210 cm, V from 190 to 410 cm
splices: A at -10 -5 0 5 10 cm, B at 190 195 200 205 210 cm
cover U, V: 6 sign slots, 64 gluing sets, 4 pass the cocycle test
glue (+1, +1) on (A, B): product +1, fibre 2 points, edges 400 and 400 cm: cylinder
glue (-1, +1) on (A, B): product -1, fibre 2 points, edges 800 cm: Mobius band
glue (+1, -1) on (A, B): product -1, fibre 2 points, edges 800 cm: Mobius band
glue (-1, -1) on (A, B): product +1, fibre 2 points, edges 400 and 400 cm: cylinder
re-trivialisations: 4
class of (+1, +1): orbit 2, automorphisms 2
class of (-1, +1): orbit 2, automorphisms 2
groupoid cardinality: 1/2 + 1/2 = 4/4 = 1
cover U, V, W (patch W, -5 to 5 cm): 11 slots, 2048 gluing sets, 8 pass
  re-trivialisations 8, classes 2, automorphisms 2 2, cardinality 8/8
classes on U 1, on V 1, on the splices 1 (automorphisms 4)
a sheaf of classes predicts 1 on the belt; the belt has 2
group Z/2: 4 gluings, 2 classes, automorphisms 2 2, sum 1/|Aut| = 4/4
group Z/3: 9 gluings, 3 classes, automorphisms 3 3 3, sum 1/|Aut| = 9/9
group S3: 36 gluings, 3 classes, automorphisms 2 3 6, sum 1/|Aut| = 36/36
mistake 1, cocycle test dropped: 64 gluing sets, not 4
mistake 2, patch glued -1 to U, +1 to V: fibre over the patch has 1 point, not 2
mistake 3, re-trivialisation forgotten: 4 bundles, not 2
mistake 4, classes treated as a sheaf: 1 class on the belt, not 2
figure, U r=110 from (192.8, 41.4) to (192.8, 258.6); V r=90 from (224.1, 238.9) to (224.1, 61.1)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the belt's 2 classes with 2 automorphisms each, and the class and automorphism rules for every finite group.

- Take two recipes (a, b) and (a′, b′), one sign per splice. Then a re-trivialisation turns one into the other exactly when their splice-sign products agree.
- So the 4 recipes fall into exactly 2 classes, the plain loop and the Möbius band.
- Each recipe is fixed by exactly 2 re-trivialisations, so each belt has 2 automorphisms.
- Of the 64 sets of signs on two strips, exactly 4 pass the cocycle test.
- Take any finite group G and two gluings (a, b) and (a′, b′). Then they lie in one class exactly when $`a b^{-1}`$ and $`a' b'^{-1}`$ are conjugate.
- Take any finite group G and a gluing (a, b). Then sending each automorphism (g, h) to g matches its automorphisms one to one with the centraliser of $`a b^{-1}`$.
- The weighted count holds: 1/2 + 1/2 = 4/4 = 1.
- Rotations of 3 points give 3 classes. S3 gives 3 classes with 2, 3 and 6 automorphisms, and 36/2 + 36/3 + 36/6 = 36.

Edge lengths after gluing, the patch W with its 2,048 sets, and the sheaf of classes are left to the Python and Rust checks.

```lean
-- Descent and stacks: on a circle covered by two arcs meeting in two splices, sign gluings pass the cocycle test in 4 ways and fall into 2 classes (cylinder and Mobius band) with 2 automorphisms each, and for any finite group the classes are conjugacy classes with centralisers as automorphisms.
import Mathlib.Algebra.GroupWithZero.Units.Fintype
import Mathlib.Algebra.Group.ConjFinite
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.ZMod.Defs
import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Group

/-- Real line bundles with a length on each fibre, glued from plain strips on two arcs of a
circle whose overlap has two pieces (splices A and B), are recipes `(a, b)`: one sign `±1`
(a unit of `ℤ`) per splice. Re-trivialising the two strips by signs `(g, h)` turns `(a, b)`
into `(g a h⁻¹, g b h⁻¹)`. Two recipes give the same belt exactly when the products of their
splice signs agree; so there are exactly 2 belts (the cylinder and the Mobius band), and each
recipe is fixed by exactly 2 re-trivialisations, its 2 automorphisms. -/
theorem sign_gluings_on_two_arcs_give_two_belts_with_two_automorphisms :
    (∀ a b a' b' : ℤˣ,
        (∃ g h : ℤˣ, a' = g * a * h⁻¹ ∧ b' = g * b * h⁻¹) ↔ a * b = a' * b') ∧
    Nat.card (Quot fun p q : ℤˣ × ℤˣ =>
        ∃ g h : ℤˣ, q.1 = g * p.1 * h⁻¹ ∧ q.2 = g * p.2 * h⁻¹) = 2 ∧
    (∀ a b : ℤˣ,
        Nat.card {gh : ℤˣ × ℤˣ // gh.1 * a * gh.2⁻¹ = a ∧ gh.1 * b * gh.2⁻¹ = b} = 2) := by
  have key : ∀ a b a' b' : ℤˣ,
      (∃ g h : ℤˣ, a' = g * a * h⁻¹ ∧ b' = g * b * h⁻¹) ↔ a * b = a' * b' := by decide
  refine ⟨key, ?_, ?_⟩
  · let r : ℤˣ × ℤˣ → ℤˣ × ℤˣ → Prop := fun p q =>
        ∃ g h : ℤˣ, q.1 = g * p.1 * h⁻¹ ∧ q.2 = g * p.2 * h⁻¹
    let f : Quot r → ℤˣ := Quot.lift (fun p => p.1 * p.2) (fun p q hpq => (key _ _ _ _).1 hpq)
    have hf : Function.Bijective f := by
      constructor
      · intro x y hxy
        induction x using Quot.ind
        induction y using Quot.ind
        exact Quot.sound ((key _ _ _ _).2 hxy)
      · intro u
        exact ⟨Quot.mk r (u, 1), by simp [f]⟩
    rw [Nat.card_congr (Equiv.ofBijective f hf), Nat.card_eq_fintype_card]
    decide
  · intro a b
    rw [Nat.card_eq_fintype_card]
    revert a b
    decide

/-- For any finite group `G`, a gluing on the two-arc cover is a pair `(a, b)` of members of
`G`, one per splice, and re-trivialising by `(g, h)` gives `(g a h⁻¹, g b h⁻¹)`. Two gluings
are isomorphic exactly when `a b⁻¹` and `a' b'⁻¹` are conjugate: the classes are the
conjugacy classes of `G`. -/
theorem gluing_classes_are_conjugacy_classes {G : Type*} [Group G] [Finite G] (a b a' b' : G) :
    (∃ g h : G, a' = g * a * h⁻¹ ∧ b' = g * b * h⁻¹) ↔ IsConj (a * b⁻¹) (a' * b'⁻¹) := by
  constructor
  · rintro ⟨g, h, rfl, rfl⟩
    refine isConj_iff.2 ⟨g, ?_⟩
    group
  · intro hc
    obtain ⟨g, hg⟩ := isConj_iff.1 hc
    refine ⟨g, b'⁻¹ * g * b, ?_, by group⟩
    have : a' = g * (a * b⁻¹) * g⁻¹ * b' := by rw [hg]; group
    rw [this]
    group

/-- For any finite group `G`, the automorphisms of the gluing `(a, b)` (the re-trivialisations
`(g, h)` that fix it) correspond one to one, by `(g, h) ↦ g`, with the centraliser of `a b⁻¹`:
the members of `G` commuting with `a b⁻¹`. -/
theorem gluing_automorphisms_are_centraliser {G : Type*} [Group G] [Finite G] (a b : G) :
    Set.BijOn Prod.fst {gh : G × G | gh.1 * a * gh.2⁻¹ = a ∧ gh.1 * b * gh.2⁻¹ = b}
      (Subgroup.centralizer {a * b⁻¹} : Set G) := by
  have hh : ∀ g h : G, g * b * h⁻¹ = b → h = b⁻¹ * g * b := by
    intro g h e
    calc h = (g * b * h⁻¹)⁻¹ * g * b := by group
      _ = b⁻¹ * g * b := by rw [e]
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨g, h⟩ ⟨e1, e2⟩
    have := hh g h e2
    subst this
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff]
    intro x hx
    rw [Set.mem_singleton_iff] at hx
    subst hx
    calc a * b⁻¹ * g = (g * a * (b⁻¹ * g * b)⁻¹) * b⁻¹ * g := by rw [e1]
      _ = g * (a * b⁻¹) := by group
  · rintro ⟨g, h⟩ ⟨_, e2⟩ ⟨g', h'⟩ ⟨_, e2'⟩ e
    simp only at e
    subst e
    rw [hh g h e2, hh g h' e2']
  · intro g hg
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff] at hg
    have hc := hg (a * b⁻¹) rfl
    refine ⟨(g, b⁻¹ * g * b), ⟨?_, by group⟩, rfl⟩
    calc g * a * (b⁻¹ * g * b)⁻¹ = (g * (a * b⁻¹)) * g⁻¹ * b := by group
      _ = a := by rw [← hc]; group

/-- Six sign slots on two strips (U with U, V with V, and U with V and V with U on each of the
two splices): 64 sets of signs, of which exactly 4 pass the cocycle test on every triple. -/
example : Fintype.card ((Fin 2 → ℤˣ) × (Fin 2 → ℤˣ) × (Fin 2 → ℤˣ)) = 64 := by decide

example : Fintype.card {d : (Fin 2 → ℤˣ) × (Fin 2 → ℤˣ) × (Fin 2 → ℤˣ) //
    ∀ i j k p : Fin 2,
      (if i = j then d.1 i else if i = 0 then d.2.1 p else d.2.2 p) *
        (if j = k then d.1 j else if j = 0 then d.2.1 p else d.2.2 p) =
      (if i = k then d.1 i else if i = 0 then d.2.1 p else d.2.2 p)} = 4 := by decide

/-- Groupoid cardinality on the belt: 1/2 + 1/2 = 4/4 = 1. -/
example : (1 : ℚ) / 2 + 1 / 2 = 4 / 4 ∧ (4 : ℚ) / 4 = 1 := by norm_num

/-- The table for other groups: rotations of 3 points give 3 classes, and the 6 shuffles of
3 points give 3 classes with 2, 3 and 6 automorphisms, 36/2 + 36/3 + 36/6 = 36. -/
example :
    (letI : DecidableRel (IsConj : Multiplicative (ZMod 3) → Multiplicative (ZMod 3) → Prop) :=
        fun a b => decidable_of_iff (a = b) isConj_iff_eq.symm;
      Fintype.card (ConjClasses (Multiplicative (ZMod 3)))) = 3 := by decide

example : Fintype.card (ConjClasses (Equiv.Perm (Fin 3))) = 3 := by decide

example :
    Fintype.card {g : Equiv.Perm (Fin 3) // g * Equiv.swap 0 1 = Equiv.swap 0 1 * g} = 2 ∧
    Fintype.card {g : Equiv.Perm (Fin 3) //
      g * (Equiv.swap 0 1 * Equiv.swap 1 2) = (Equiv.swap 0 1 * Equiv.swap 1 2) * g} = 3 ∧
    Fintype.card {g : Equiv.Perm (Fin 3) // g * 1 = 1 * g} = 6 := by decide

example : 36 / 2 + 36 / 3 + 36 / 6 = 36 := by norm_num

#print axioms sign_gluings_on_two_arcs_give_two_belts_with_two_automorphisms
#print axioms gluing_classes_are_conjugacy_classes
#print axioms gluing_automorphisms_are_centraliser
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'sign_gluings_on_two_arcs_give_two_belts_with_two_automorphisms' depends on axioms: [propext, Classical.choice, Quot.sound]
'gluing_classes_are_conjugacy_classes' depends on axioms: [propext]
'gluing_automorphisms_are_centraliser' depends on axioms: [propext, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: move the patch to splice B.** In the Python, change `(-5, 5)` in `SP` to `(195, 205)`. Still 2,048 gluing sets, 8 pass, 2 classes and 8/8: the patch can sit on either splice.
> - **Guess first: make the splices wider.** Change the strips to `(-30, 230)` and `(170, 430)`. Each splice now has 13 sample points, yet there are still 4 recipes and 2 belts: only the number of pieces of the overlap matters, not their length.
> - **Guess first: add the rotations of 4 points.** Add `("Z/4", [(0, 1, 2, 3), (1, 2, 3, 0), (2, 3, 0, 1), (3, 0, 1, 2)])` to the list of groups. It prints 16 gluings, 4 classes with 4 automorphisms each, and 16/16: in a group where every pair commutes, every member is its own class.

---

## The usual mistake

> [!warning]
> **The biggest trap is thinking that local pieces which all look alike determine the global object.** Every strip and both splices look the same in the plain loop and in the Möbius band: 1 class on U, 1 on V, 1 on the splices. A sheaf would then allow 1 belt; there are 2. The difference is in the matchings, which are data, not facts.
>
> - **Counting recipes as objects.** 4 recipes, but turning a strip over pairs them up: 2 belts.
> - **Checking matchings only in pairs.** Over the patch, a failed triple folds the fibre to 1 point.
> - **Counting each class as 1.** That gives 2; only the weighted count 1/2 + 1/2 = 1 equals 4/4.
> - **Forgetting the lengths on the fibres.** Without them each belt has infinitely many symmetries.

---

## Where you meet it in real life

- **Conveyor and drive belts.** A belt spliced with a half twist is a Möbius band: one edge, twice the belt's length, and both faces wear evenly.
- **Physics: the magnetic monopole.** Near a monopole, a charged particle's wave function is described on two overlapping hemispheres. Phases match the two descriptions on the overlap, like the signs here, and the quantised charge is the class of that gluing.
- **Manifolds.** A curved surface is glued from flat maps (charts) whose change-of-map rules obey the same triple condition.
- **Moduli of curves.** Every elliptic curve has the symmetry "negate each point", so curves form a stack, not a sheaf of sets. This is why algebraic stacks were introduced (Deligne and Mumford, 1969).

> **Say it back**
>
> Gluing objects needs a chosen isomorphism on every overlap. The choices must agree on every triple overlap: the cocycle condition, which makes gluing well defined. Re-choosing each piece changes the recipe, not the object, so classes are orbits, and symmetries are the re-choices that leave a recipe unchanged. On a belt of two strips, 4 recipes give 2 belts, the plain loop and the Möbius band, with 2 symmetries each: 1/2 + 1/2 = 4/4 = 1. A sheaf of sets sees 1 belt; the stack sees both.

---

## What this builds on

- [Fibrations](../08-Categories%20in%20Depth/10-grothendieck-fibrations.md): a stack is a fibration in groupoids over the open sets, and restriction is its pull-back.
- [Sheaves on a site](04-sheaves-on-a-site-and-sheafification.md): the gluing axiom for sets, which a stack repeats one level up.
- [Action groupoids](../08-Categories%20in%20Depth/02-action-groupoids-and-groupoid-cardinality.md): the count $`\lvert Z\rvert / \lvert C\rvert`$ and the weighting 1 over the symmetries.
- [Groupoids](../08-Categories%20in%20Depth/01-groupoids-and-the-fundamental-groupoid.md): categories whose arrows all undo, the values a stack takes, and a circle covered by two arcs with a two-piece overlap.
- [Covering spaces](../../17-Topology/04-Homotopy/05-covering-spaces.md): the double cover formed by the unit vectors, connected for the Möbius band.
- [Orientability](../../17-Topology/03-Surfaces%20and%20Manifolds/03-orientability-mobius-strip-and-klein-bottle.md): the Möbius strip and its single edge of double length.
- [Cech cohomology](../../22-Algebraic%20geometry/08-Sheaf%20Cohomology%20and%20Differentials/04-cech-cohomology-of-projective-space.md): cocycles modulo coboundaries, which count the 2 classes as $`H^1`$ of the circle.

---

## Where this goes next

- [Simplicial sets](07-simplicial-sets-and-nerves.md): the next card builds spaces from simplices, the language in which groupoids become the first step of a ladder of higher groupoids.
- [Kan complexes](08-kan-complexes-and-geometric-realisation.md): higher groupoids, where symmetries have symmetries of their own, the values of higher stacks.
- [Quasi-categories](11-quasi-categories.md): the setting in which higher stacks are defined and glued.
- Moduli of curves (planned, wing 22): curves with their symmetries form a stack, the main example in algebraic geometry.

This card leaves open what replaces the cocycle condition when the matchings on triple overlaps agree only up to a further choice, which is where higher stacks begin.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Vistoli, Angelo. "Notes on Grothendieck topologies, fibered categories and descent theory." [arXiv:math/0412512](https://arxiv.org/abs/math/0412512); published in Fantechi et al., *Fundamental Algebraic Geometry: Grothendieck's FGA Explained*, American Mathematical Society, 2005, [doi:10.1090/surv/123](https://doi.org/10.1090/surv/123). Chapter 4, "Stacks", defines descent data and the cocycle condition, and stacks as fibered categories satisfying descent.
- The Stacks Project Authors. *The Stacks Project*, Chapter 8, "Stacks", [Definition 8.3.1 (tag 026B)](https://stacks.math.columbia.edu/tag/026B). Defines descent data in a fibred category; the same chapter goes on to prestacks and stacks in full generality.
- Grothendieck, Alexander, and Michèle Raynaud. *Revêtements Étales et Groupe Fondamental (SGA 1)*. Springer, Lecture Notes in Mathematics 224, 1971. [doi:10.1007/BFb0058656](https://doi.org/10.1007/BFb0058656). The origin of descent theory for fibred categories.
- Milnor, John W., and James D. Stasheff. *Characteristic Classes*. Princeton University Press, Annals of Mathematics Studies 76, 1974. [doi:10.1515/9781400881826](https://doi.org/10.1515/9781400881826). Line bundles, the Möbius band as the twisted line bundle on the circle, and Euclidean metrics on bundles.
- Baez, John C., and James Dolan. "From Finite Sets to Feynman Diagrams." In *Mathematics Unlimited: 2001 and Beyond*, Springer, 2001. [doi:10.1007/978-3-642-56478-9_3](https://doi.org/10.1007/978-3-642-56478-9_3). Groupoid cardinality, summing 1 over the symmetries of each object.
