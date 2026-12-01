# Sheaves on a site: the gluing rule for any notion of cover, and sheafification, the best sheaf a presheaf can become

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Toposes and Higher Categories](../README.md#s09) → Sheaves on a site

---

## General Overview

Take a space with two points, a and b, that do not touch. Its open sets are the empty set, {a}, {b} and {a, b}. Hang one bit on it: a value in $`\mathbb{Z}/2`$, the integers mod 2, which is the set {0, 1}.

The simplest way to do that is the **constant presheaf** P. It gives every open set the same two values, 0 and 1, and cutting down to a smaller open set changes nothing. So P has 2 sections (pieces of data) over {a, b}.

That is wrong for a space in two pieces. A bit on {a} and a bit on {b} share no point, so nothing forces them to agree. They should glue into one section over {a, b}: 2 × 2 = 4 of them. P also has 2 sections over the empty set, where there is nothing to describe. A sheaf has exactly 1 there.

**Sheafification** repairs both faults by one recipe, run twice. Each pass replaces the sections over an open set by the families of local sections that agree on overlaps. The first pass sets the empty set to 1 section. The second then sees the 4 families on {a}, {b} and turns them into 4 sections. The result is the locally constant functions: 4 sections over {a, b}, 2 over each point, and 1 over the empty set.

The recipe needs only a notion of cover, so it works on any site ([Sites](03-sites-and-grothendieck-topologies.md)). Its answer is the best possible: every map from P into a sheaf passes through it in exactly one way.

**A presheaf is a sheaf when every family of local sections that agree on a cover glues to exactly one section; the plus construction, done twice, turns any presheaf into a sheaf, and the result is the closest sheaf to it: maps out of it into any sheaf match maps out of the presheaf one for one.**

**What kind of fact this is:** definitions (matching family, separated presheaf, sheaf on a site, the plus construction), and theorems. Three are proved on this card in Why it works, with the details in folds: the plus construction makes any presheaf separated, it makes a separated presheaf a sheaf, and sheafification is left adjoint to forgetting the sheaf condition. That sheafification keeps finite limits is stated with its key steps, from Mac Lane and Moerdijk (Chapter III).

### The picture: two passes, then one map to every sheaf

```mermaid
flowchart LR
    P["P, the constant presheaf<br/>empty 2, {a} 2, {b} 2, {a,b} 2"]
    P1["P+, separated<br/>empty 1, {a} 2, {b} 2, {a,b} 2"]
    P2["aP = P++, a sheaf<br/>empty 1, {a} 2, {b} 2, {a,b} 4"]
    F["any sheaf F"]
    P -->|"plus: the empty set gets 1 section"| P1
    P1 -->|"plus again: {a} and {b} glue"| P2
    P -->|"any map"| F
    P2 -.->|"exactly one map"| F
```

Schematic. Each box lists the sections over each open set. The dashed arrow is the adjunction: a map from P to a sheaf extends to aP in exactly one way.

---

## The formula

Reminders first, one line each.

- **Presheaf.** A presheaf P on a category $`\mathcal{C}`$ gives a set $`P(U)`$ for each object U and a restriction $`x \mapsto x \cdot f`$ for each arrow $`f : V \to U`$, compatible with composition ([Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md)). On a space, the objects are the open sets, the arrows are the inclusions $`V \subseteq U`$, and $`x \cdot f`$ is the cut-down section $`x\vert_V`$ ([Sheaves](../../22-Algebraic%20geometry/05-Cohomology%20and%20the%20Hodge%20Conjecture/01-sheaves-in-outline.md)).
- **Sieve.** A sieve S on U is a set of arrows into U, closed under composing on the right: if f is in S, so is $`f \circ g`$. On a space it is a set of open subsets of U, closed under shrinking.
- **Site.** A site $`(\mathcal{C}, J)`$ is a category with a Grothendieck topology J: for each object U, a set $`J(U)`$ of **covering sieves**, obeying three rules ([Sites](03-sites-and-grothendieck-topologies.md)). On a space, S covers U when its open sets make up U. So the empty sieve covers the empty set.

Now the new notions. Fix a covering sieve S on U. A **matching family** for S picks one section for each arrow in S, consistently:

```math
x_f \in P(V) \text{ for each } f : V \to U \text{ in } S, \qquad x_f \cdot g = x_{f \circ g} \text{ for every } g : W \to V
```

**Read it aloud:** a matching family is one local section on each piece of the cover, such that cutting a piece's section down to a smaller piece gives that smaller piece's section.

Write $`\mathrm{Match}(S, P)`$ for the set of matching families. A section $`x \in P(U)`$ gives one, $`(x \cdot f)_{f \in S}`$, and is then an **amalgamation** of it. P is a **sheaf** for J when every matching family has exactly one amalgamation:

```math
P(U) \longrightarrow \mathrm{Match}(S, P), \quad x \mapsto (x \cdot f)_{f \in S}, \quad \text{is one-for-one and onto for every } U \text{ and every } S \in J(U)
```

**Read it aloud:** on every covering sieve, sections over the whole are the same thing as families of local sections that match.

P is **separated** when this map is only one-for-one: at most one amalgamation, perhaps none.

The **plus construction** builds a new presheaf $`P^{+}`$ from matching families:

```math
P^{+}(U) = \mathrm{colim}_{S \in J(U)} \mathrm{Match}(S, P)
```

**Read it aloud:** a section of P-plus over U is a matching family on some covering sieve of U, where two families count as one when they agree on some smaller covering sieve.

The colimit ([Universal properties](../07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md)) runs over covering sieves, from larger to smaller, cutting each family down. **Sheafification** is the plus construction done twice:

```math
aP = P^{++} = (P^{+})^{+}
```

Write $`\mathbf{PSh}`$ for presheaves on $`\mathcal{C}`$, $`\mathbf{Sh}`$ for sheaves, and $`i : \mathbf{Sh} \to \mathbf{PSh}`$ for the inclusion, which forgets the sheaf condition. The adjunction says aP is the best sheaf P can become:

```math
\mathrm{Hom}_{\mathbf{Sh}}(aP,\ F) \;\cong\; \mathrm{Hom}_{\mathbf{PSh}}(P,\ iF) \qquad \text{for every presheaf } P \text{ and sheaf } F
```

**Read it aloud:** maps from the sheafification of P into a sheaf F match one for one with maps from P itself into F, and the match ignores relabelling on either side.

In the notation of [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md), $`a \dashv i`$. The match composes with the unit $`\eta : P \to iaP`$, which sends a section x to its family $`(x \cdot f)`$ on the sieve of all arrows into U, twice.

Sheafification also keeps finite limits, such as products and the one-point presheaf 1:

```math
a(P \times Q) \cong aP \times aQ, \qquad a(1) \cong 1
```

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{C}`$, $`U`$, $`V`$, $`W`$ | the category; its objects | the four open sets of {a, b} | more points, more open sets |
| $`f`$, $`g`$, $`x \cdot f`$, $`x\vert_V`$ | arrows; a section cut down along f, or to V | inclusions; cutting changes nothing in P | — |
| $`S`$, $`J`$, $`J(U)`$ | a sieve; the topology; the covering sieves on U | {empty, {a}, {b}} covers {a, b}; the empty sieve covers the empty set | changes the answer: see What breaks |
| $`P`$, $`P(U)`$, $`\mathbb{Z}/2`$ | a presheaf; its sections over U; the integers mod 2 | the constant presheaf: 2, 2, 2, 2 | k values give k sections everywhere |
| $`x_f`$, $`\mathrm{Match}(S, P)`$ | a matching family; the set of them | 2 for P on {a}, {b}; 4 for $`P^{+}`$ | — |
| $`P^{+}`$, $`\mathrm{colim}`$ | the plus construction; the colimit over covering sieves | 1, 2, 2, 2 | — |
| $`aP = P^{++}`$ | sheafification: plus twice | 1, 2, 2, 4 | 3 points give 8; 3 values give 9 |
| $`F`$, $`\mathbf{Sh}`$, $`\mathbf{PSh}`$, $`i`$ | a sheaf; sheaves; presheaves; the inclusion | the test sheaf F: 2 values at a, 3 at b | more values in F, more maps |
| $`\mathrm{Hom}`$, $`\cong`$, $`a \dashv i`$, $`\eta`$ | maps between them; a one-for-one match; a left adjoint to i; the unit | 36 maps on each side | — |
| $`1`$, $`\times`$, $`Q`$ | the one-point presheaf; the product; a second presheaf | Q constant on 3 values; 36 = 4 × 9 | — |
| $`\varphi`$, $`\varphi^{+}`$, $`\psi`$, $`\alpha`$, $`\beta`$ | a map $`P \to F`$; its extension to $`P^{+}`$; a map $`aP \to F`$; relabelling maps on each side | the 36 maps | — |
| $`R`$, $`T`$, $`M`$, $`R_f`$, $`S_f`$, $`s`$, $`t`$, $`y`$, $`z`$, $`h`$, $`\varnothing`$, $`k`$ | $`R`$, $`T`$, $`M`$, $`R_f`$, $`S_f`$: covering sieves in the proofs; $`s`$, $`t`$: sections of $`P^{+}`$; $`y`$, $`z`$: matching families; $`h`$: an arrow; $`\varnothing`$: the empty set; $`k`$: a number of values | $`M`$: the cover joined from smaller covers in Steps 2 and 3; $`k = 2`$ for $`\mathbb{Z}/2`$ | — |

### When it holds

- **Covers must obey the topology's rules.** The proofs use that covers restrict to covers, and that covers of the pieces of a cover make a cover. Without these, "agree on some smaller cover" need not be an equivalence relation.
- **The empty sieve must cover the empty set.** Ban it, by asking every cover to have at least one piece, and P's 2 sections over the empty set survive. Then {a} and {b} must still agree there, and aP keeps 2 sections over {a, b}, not 4.
- **One pass is enough only for a separated presheaf.** P is not separated: its 2 sections over the empty set both amalgamate the one empty family. One pass leaves 2 sections over {a, b}, against 4 matching families on {a}, {b}.
- **Which sieves cover is a choice, and it changes the answer.** If every sieve covers, the empty sieve covers {a, b}, and every sheaf has 1 section everywhere. If only the whole of U covers U, every presheaf is already a sheaf and aP = P.
- **Algebra comes along.** A presheaf of groups sheafifies to a sheaf of groups, because a keeps finite products and a group law is a map from a product.

---

## Why it works

### Step 0: make sections out of matching families, then make the overlaps right

A sheaf's sections over U are exactly its matching families on any cover. So declare matching families to be sections, and count two as one when they agree on a finer cover.

One pass is not always enough, because matching is checked against P's own overlaps. If those hold junk, such as 2 sections over the empty set, the wrong families match. The first pass cleans the overlaps; the second glues against the clean ones.

### Step 1: the plus construction is a presheaf, with a map from P

To cut a family on S down to V, keep the arrows that land in V. The topology's rules say this sieve still covers V, and agreement survives the cut. So $`P^{+}`$ is a presheaf, and $`\eta`$ sends x to its family on the sieve of all arrows into U.

In the example, both sieves on the empty set cover: the largest, which carries P's 2 sections, and the empty sieve. Any two families agree on the empty sieve, since it has no pieces to compare, so they all count as one: $`P^{+}(\varnothing)`$ has 1 section. Over {a, b} the smallest covering sieve is {empty, {a}, {b}}. A family there needs both bits to equal the bit on the empty set, so there are 2. Hence $`P^{+}`$ has 1, 2, 2, 2.

### Step 2: after one pass, the presheaf is separated

Take two sections of $`P^{+}(U)`$ that agree on every piece of a covering sieve R. On each piece, the agreement holds on some cover of that piece. Those small covers together make one cover of U, on which the two families agree. So they were the same section.

<details>
<summary>Detailed proof: the plus construction is separated</summary>

Let $`s, t \in P^{+}(U)`$ be represented by matching families $`x \in \mathrm{Match}(S, P)`$ and $`y \in \mathrm{Match}(T, P)`$. Suppose $`s \cdot f = t \cdot f`$ for every $`f : V \to U`$ in a covering sieve R.

For each such f, equality in $`P^{+}(V)`$ means there is a covering sieve $`R_f`$ on V on which the cut-down families agree, with $`R_f`$ inside the pullbacks of S and T to V.

Form the sieve

$`\displaystyle M = \{ f \circ g \;:\; f \in R,\ g \in R_f \}.`$

Transitivity, one of the three rules of a topology, says M covers U. M lies inside $`S \cap T`$, and for every $`f \circ g`$ in M,

$`\displaystyle x_{f \circ g} = (x \cdot f)_g = (y \cdot f)_g = y_{f \circ g}.`$

So x and y agree on the covering sieve M, which is what equality in the colimit means: s = t.

</details>

### Step 3: a second pass turns a separated presheaf into a sheaf

Let P be separated, and take a matching family of $`P^{+}`$ on a cover R of U. Each member is a family of P on a cover of its own piece. Stitch them into one family of P on a finer cover of U. It matches, because P separated turns "agree on a finer cover" into "agree". The stitched family amalgamates the given one, and Step 2 makes it the only one.

In the example, $`P^{+}`$ has 1 section over the empty set. So a bit on {a} and a bit on {b} always agree on their overlap, and the cover {a}, {b} carries 2 × 2 = 4 matching families. Each becomes a section: $`P^{++}`$ has 4 sections over {a, b}.

<details>
<summary>Detailed proof: plus of a separated presheaf is a sheaf</summary>

Let $`(s_f)_{f \in R}`$ be a matching family of $`P^{+}`$ on a covering sieve R of U. Choose, for each $`f : V \to U`$ in R, a matching family $`x^{f} \in \mathrm{Match}(S_f, P)`$ representing $`s_f`$, where $`S_f`$ covers V.

Form $`M = \{ f \circ g : f \in R,\ g \in S_f \}`$, a covering sieve by transitivity. Define a family on M by

$`\displaystyle z_{f \circ g} = x^{f}_{g}.`$

It is well defined and matching. Suppose $`f \circ g = f' \circ g'`$, an arrow $`h : W \to U`$. Because $`(s_f)`$ matches, $`s_f \cdot g = s_{f'} \cdot g'`$ in $`P^{+}(W)`$, so $`x^{f}_{g}`$ and $`x^{f'}_{g'}`$ agree on some covering sieve of W. P is separated, so two sections that agree on a cover are equal: $`x^{f}_{g} = x^{f'}_{g'}`$.

Let z also name the section of $`P^{+}(U)`$ that this family represents. Cut down to $`f \in R`$, it is represented by $`(x^{f}_{g})_{g \in S_f}`$, which is $`s_f`$. So z is an amalgamation. By Step 2, $`P^{+}`$ is separated, so it is the only one.

Apply this to $`P^{+}`$, which Step 2 makes separated: $`P^{++}`$ is a sheaf for every presheaf P.

</details>

### Step 4: sheafification is left adjoint to forgetting

Take a map $`\varphi : P \to F`$ into a sheaf F. It sends each matching family of P to one of F, which F glues to exactly one section. That defines $`\varphi^{+} : P^{+} \to F`$ with $`\varphi^{+} \circ \eta = \varphi`$. Do it twice for $`aP \to F`$.

Only one map can do this. Every section of aP is, on some cover, made of pieces that come through $`\eta`$. Two maps that agree on P agree on those pieces, and F is separated, so they agree.

In the example, take the test sheaf F with 2 values over {a}, 3 over {b} and their 6 pairs over {a, b}. A map $`P \to F`$ is fixed by where the 2 bits over {a, b} go: $`6^2 = 36`$ ways. A map $`aP \to F`$ is fixed by its two points: $`2^2 \times 3^2 = 36`$ ways. The code counts both by brute force and checks that composing with $`\eta`$ matches them one for one.

<details>
<summary>Detailed proof: the match is natural, so a is left adjoint to i</summary>

The match sends $`\psi : aP \to F`$ to $`\psi \circ \eta`$. By the argument above, each $`\varphi : P \to F`$ comes from exactly one $`\psi`$, namely $`(\varphi^{+})^{+}`$.

For presheaf maps $`\alpha : P' \to P`$ and sheaf maps $`\beta : F \to F'`$, naturality of $`\eta`$ gives

$`\displaystyle \beta \circ \psi \circ a\alpha \circ \eta_{P'} = \beta \circ \psi \circ \eta_{P} \circ \alpha,`$

so the match ignores relabelling on both sides. The counit $`a\,iF \to F`$ is an isomorphism: a sheaf is its own sheafification.

</details>

### Step 5: sheafification keeps finite limits

Finite limits of presheaves (products, the one-point object, equalisers) are computed open set by open set, and $`\mathrm{Match}(S, -)`$ keeps them. The colimit over covering sieves is **filtered**: any two covering sieves contain a common one, their intersection. In sets, filtered colimits commute with finite limits. So each pass keeps finite limits. This is stated with its key steps, from Mac Lane and Moerdijk (Chapter III, Section 5).

In the example, P × Q is constant on the 6 pairs of a bit and a value mod 3. Its sheafification has 36 sections over {a, b}, and aP × aQ has 4 × 9 = 36.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| P over each open set | constant on {0, 1} | 2, 2, 2, 2 |
| $`P^{+}`$ over the empty set | one empty family on the empty sieve | 1 |
| $`P^{+}`$ over {a, b} | both bits equal the bit on the empty set | 2 |
| matching families of $`P^{+}`$ on {a}, {b} | overlap has 1 section, so 2 × 2 | 4 |
| aP over empty, {a}, {b}, {a, b} | plus twice | **1, 2, 2, 4** |
| maps $`aP \to F`$ | $`2^2 \times 3^2`$ | 36 |
| maps $`P \to F`$ | 2 bits, 6 places each: $`6^2`$ | **36** |
| a(P × Q) over {a, b} | 6 values on each point: $`6^2`$, against 4 × 9 | 36 |

The sheafified bit is a free choice at each of the two points, 4 in all, and a map out of it into any sheaf is exactly a map out of the constant presheaf.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Stop after one pass | 2 sections over {a, b}, not 4 | $`P^{+}`$ is only separated; the cover {a}, {b} has 4 matching families |
| Ban the empty cover | 2 over {a, b} and 2 over the empty set | the junk overlap survives, so the two points must agree |
| Let every sieve cover | 1 section over {a, b} | the empty sieve covers everything, and every sheaf collapses to one point |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code stores a space as a list of open sets (bitmasks of points) and a presheaf as section counts with restriction tables. It takes three roads. Road 1 builds $`P^{+}`$ and $`P^{++}`$ literally from matching families on every covering sieve. Road 2 counts locally constant functions directly. Road 3 counts maps on both sides of the adjunction by brute force and checks that the unit matches them one for one. A sheaf checker tests every covering sieve.

### Python

```python
# Sheaves on a site -- the check behind the card.  Standard library only.  A space is a list
# of open sets, each a bitmask of points.  A presheaf is (n, res): n[u] sections over open u,
# numbered 0..n[u]-1, and res[(u, v)][x], the section x cut down to v.  Road 1: the plus
# construction twice.  Road 2: locally constant functions counted directly.  Road 3: maps.
from itertools import product

TWO = [0b00, 0b01, 0b10, 0b11]             # discrete {a, b}: empty, {a}, {b}, X
SIER, THREE = [0b00, 0b01, 0b11], list(range(8))   # Sierpinski: empty, {a}, {a,b}; discrete {a,b,c}
NAME = {0b00: "empty", 0b01: "{a}", 0b10: "{b}", 0b11: "{a,b}", 7: "{a,b,c}"}

def sub(v, u): return v & u == v
def down(sp, u): return [i for i, v in enumerate(sp) if sub(v, u)]

def sieves(sp, u):                         # opens inside u, closed under shrinking
    d = down(sp, u)
    for bits in range(1 << len(d)):
        s = [d[j] for j in range(len(d)) if bits >> j & 1]
        if all(k in s for i in s for k in down(sp, sp[i])):
            yield tuple(s)

def covers(sp, u, s, rule):
    union = 0
    for i in s: union |= sp[i]
    if rule == "all": return True                           # every sieve covers
    if rule == "chaotic": return sp.index(u) in s           # only u itself covers
    if rule == "nonempty" and not s: return False           # the empty cover banned
    return union == u                                       # the usual open covers

def const(sp, k):
    return [k] * len(sp), {(i, j): list(range(k)) for i in range(len(sp)) for j in down(sp, sp[i])}

def times(P, Q):                           # the product presheaf: pairs, cut down side by side
    return ([a * b for a, b in zip(P[0], Q[0])], {k: [P[1][k][x // Q[0][k[0]]] * Q[0][k[1]] +
            Q[1][k][x % Q[0][k[0]]] for x in range(P[0][k[0]] * Q[0][k[0]])] for k in P[1]})

def matching(sp, P, s):                    # families that agree when cut down
    for fam in product(*[range(P[0][i]) for i in s]):
        x = dict(zip(s, fam))
        if all(P[1][(i, j)][x[i]] == x[j] for i in s for j in s if sub(sp[j], sp[i])):
            yield x

def plus(sp, P, rule):                     # colimit of matching families over covers
    (n, res), cls, reps = P, {}, {}
    for i, u in enumerate(sp):
        cs = [s for s in sieves(sp, u) if covers(sp, u, s, rule)]
        reps[i] = []
        for s in cs:
            for x in matching(sp, P, s):
                key = (s, tuple(sorted(x.items())))
                for c, (s2, x2) in enumerate(reps[i]):   # same germ: agree on a cover
                    if any(set(t) <= set(s) & set(s2) and all(x[j] == x2[j] for j in t)
                           for t in cs):
                        cls[(i, key)] = c
                        break
                else:
                    cls[(i, key)] = len(reps[i])
                    reps[i].append((s, x))
    n2, res2 = [len(reps[i]) for i in range(len(sp))], {}
    for i, u in enumerate(sp):
        for j in down(sp, u):
            row = []
            for s, x in reps[i]:
                t = tuple(k for k in s if sub(sp[k], sp[j]))
                row.append(cls[(j, (t, tuple((k, x[k]) for k in t)))])
            res2[(i, j)] = row
    unit = {(i, a): cls[(i, (tuple(down(sp, u)), tuple((k, res[(i, k)][a])
            for k in down(sp, u))))] for i, u in enumerate(sp) for a in range(n[i])}
    return (n2, res2), unit

def sheafify(sp, P, rule):                 # returns P+, P++ and the unit P -> P++
    P1, e1 = plus(sp, P, rule)
    P2, e2 = plus(sp, P1, rule)
    return P1, P2, {k: e2[(k[0], e1[k])] for k in e1}

def is_sheaf(sp, P, rule, separated_only=False):
    for i, u in enumerate(sp):
        for s in sieves(sp, u):
            if covers(sp, u, s, rule):
                amal = {}
                for a in range(P[0][i]):
                    amal.setdefault(tuple(P[1][(i, j)][a] for j in s), []).append(a)
                if any(len(v) > 1 for v in amal.values()): return False
                if not separated_only and len(amal) != len(list(matching(sp, P, s))): return False
    return True

def locally_constant(sp, u, k):            # road 2: functions constant near each point
    pts = [p for p in range(3) if u >> p & 1]
    near = {p: min((v for v in sp if v >> p & 1), key=lambda v: bin(v).count("1")) for p in pts}
    return sum(all(f[pts.index(p)] == f[pts.index(q)] for p in pts for q in pts if near[p] >> q & 1)
               for f in product(range(k), repeat=len(pts)))

def nat(sp, P, Q):                          # every natural map P -> Q, by brute force
    for comps in product(*[list(product(range(Q[0][i]), repeat=P[0][i])) for i in range(len(sp))]):
        if all(comps[j][P[1][(i, j)][a]] == Q[1][(i, j)][comps[i][a]]
               for i in range(len(sp)) for j in down(sp, sp[i]) for a in range(P[0][i])):
            yield comps

print("presheaf P: constant, value set Z/2 = {0, 1}, on discrete {a, b}")
P = const(TWO, 2)
P1, P2, eta = sheafify(TWO, P, "open")
for i, u in enumerate(TWO):
    lc = locally_constant(TWO, u, 2)
    print(f"over {NAME[u]}: P {P[0][i]}, P+ {P1[0][i]}, P++ {P2[0][i]}, locally constant {lc}")
    assert P2[0][i] == lc                  # road 1 (plus twice) against road 2 (direct)
fams = [len(list(matching(TWO, Q, (0, 1, 2)))) for Q in (P, P1)]
print("matching families on the cover {a},{b}: for P", fams[0], "| for P+", fams[1])
flags = [(is_sheaf(TWO, Q, "open", True), is_sheaf(TWO, Q, "open")) for Q in (P, P1, P2)]
yn = lambda f: ", ".join("yes" if b else "no" for b in f)
print("separated, sheaf: P", yn(flags[0]), "| P+", yn(flags[1]), "| P++", yn(flags[2]))
assert flags == [(False, False), (True, False), (True, True)]
assert fams[1] == P2[0][1] * P2[0][2]      # a sheaf's sections over X are free pairs

F = ([1, 2, 3, 6], {(0, 0): [0], (1, 1): [0, 1], (2, 2): [0, 1, 2], (3, 3): list(range(6)),
     (1, 0): [0, 0], (2, 0): [0, 0, 0], (3, 0): [0] * 6, (3, 1): [x // 3 for x in range(6)],
     (3, 2): [x % 3 for x in range(6)]})          # 2 values at a, 3 at b, pairs over X
print("test sheaf F: sections over each open", *F[0])
assert is_sheaf(TWO, F, "open")
left, right = list(nat(TWO, P2, F)), list(nat(TWO, P, F))
pulled = {tuple(tuple(th[i][eta[(i, a)]] for a in range(P[0][i])) for i in range(4)) for th in left}
print("maps aP -> F", len(left), "| maps P -> F", len(right), "| distinct after the unit", len(pulled))
assert len(left) == len(pulled) and pulled == set(right)   # composing with the unit: a bijection
Q3 = sheafify(TWO, const(TWO, 3), "open")[1]
PQ = sheafify(TWO, times(P, const(TWO, 3)), "open")[1]
print("product: a(P x Q) over X", PQ[0][3], "| aP x aQ over X", P2[0][3] * Q3[0][3])
assert PQ[0] == [a * b for a, b in zip(P2[0], Q3[0])]
A1 = sheafify(TWO, const(TWO, 1), "open")[1][0]
print("terminal: a(1) over each open", *A1)
print("what breaks: one plus only, over X", P1[0][3])
broke = {rule: sheafify(TWO, P, rule)[1][0] for rule in ("nonempty", "all", "chaotic")}
for rule, n in broke.items():
    print(f"what breaks: coverage {rule}, over X {n[3]}, over empty {n[0]}")
assert A1 == [1, 1, 1, 1] and P1[0] == [1, 2, 2, 2]           # by hand: a(1) = 1, and Step 1
assert [(n[3], n[0]) for n in broke.values()] == [(2, 2), (1, 1), (2, 2)]   # by hand: What breaks
T3 = sheafify(THREE, const(THREE, 2), "open")[1][0][7], locally_constant(THREE, 7, 2)
print("try: three points, over {a,b,c}", T3[0], "| direct", T3[1])
print("try: values Z/3, over {a,b}", Q3[0][3])
S2, lc = sheafify(SIER, const(SIER, 2), "open")[1], [locally_constant(SIER, u, 2) for u in SIER]
print("try: Sierpinski, over empty, {a}, {a,b}:", *S2[0], "| direct", *lc)
assert S2[0] == lc and T3[0] == T3[1] and Q3[0] == [locally_constant(TWO, u, 3) for u in TWO]  # road 1 = road 2
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
presheaf P: constant, value set Z/2 = {0, 1}, on discrete {a, b}
over empty: P 2, P+ 1, P++ 1, locally constant 1
over {a}: P 2, P+ 2, P++ 2, locally constant 2
over {b}: P 2, P+ 2, P++ 2, locally constant 2
over {a,b}: P 2, P+ 2, P++ 4, locally constant 4
matching families on the cover {a},{b}: for P 2 | for P+ 4
separated, sheaf: P no, no | P+ yes, no | P++ yes, yes
test sheaf F: sections over each open 1 2 3 6
maps aP -> F 36 | maps P -> F 36 | distinct after the unit 36
product: a(P x Q) over X 36 | aP x aQ over X 36
terminal: a(1) over each open 1 1 1 1
what breaks: one plus only, over X 2
what breaks: coverage nonempty, over X 2, over empty 2
what breaks: coverage all, over X 1, over empty 1
what breaks: coverage chaotic, over X 2, over empty 2
try: three points, over {a,b,c} 8 | direct 8
try: values Z/3, over {a,b} 9
try: Sierpinski, over empty, {a}, {a,b}: 1 2 2 | direct 1 2 2
ALL CHECKS PASS
```

### Rust

```rust
// Sheaves on a site -- the check behind the card.  Rust std only, no crates.  A space is a list
// of open sets, each a bitmask of points.  A presheaf is (n, res): n[u] sections over open u,
// numbered 0..n[u]-1, and res[(u, v)][x], the section x cut down to v.  Road 1: the plus
// construction twice.  Road 2: locally constant functions counted directly.  Road 3: maps.
use std::collections::{HashMap, HashSet};

#[derive(Clone)]
struct Pre { n: Vec<usize>, res: HashMap<(usize, usize), Vec<usize>> }
type Key = (usize, Vec<usize>, Vec<usize>);
fn sub(v: u32, u: u32) -> bool { v & u == v }
fn down(sp: &[u32], u: u32) -> Vec<usize> { (0..sp.len()).filter(|&i| sub(sp[i], u)).collect() }
fn sieves(sp: &[u32], u: u32) -> Vec<Vec<usize>> { // opens inside u, closed under shrinking
    let d = down(sp, u);
    (0..1usize << d.len()).map(|bits| (0..d.len()).filter(|j| bits >> j & 1 == 1).map(|j| d[j]).collect::<Vec<_>>())
        .filter(|s| s.iter().all(|&i| down(sp, sp[i]).iter().all(|k| s.contains(k)))).collect()
}
fn covers(sp: &[u32], u: u32, s: &[usize], rule: &str) -> bool {
    match rule {
        "all" => true,                                         // every sieve covers
        "chaotic" => s.contains(&sp.iter().position(|&v| v == u).unwrap()), // only u covers
        "nonempty" if s.is_empty() => false,                   // the empty cover banned
        _ => s.iter().fold(0, |a, &i| a | sp[i]) == u,         // the usual open covers
    }
}
fn konst(sp: &[u32], k: usize) -> Pre {
    let mut res = HashMap::new();
    for i in 0..sp.len() { for j in down(sp, sp[i]) { res.insert((i, j), (0..k).collect()); } }
    Pre { n: vec![k; sp.len()], res }
}
fn times(p: &Pre, q: &Pre) -> Pre { // the product presheaf: pairs, cut down side by side
    let mut res = HashMap::new();
    for (&(i, j), r) in &p.res {
        let row = (0..p.n[i] * q.n[i]).map(|x| r[x / q.n[i]] * q.n[j] + q.res[&(i, j)][x % q.n[i]]);
        res.insert((i, j), row.collect());
    }
    Pre { n: p.n.iter().zip(&q.n).map(|(a, b)| a * b).collect(), res }
}
fn odometer(sizes: &[usize]) -> Vec<Vec<usize>> { // every tuple, last place fastest
    let mut out = vec![vec![]];
    for &m in sizes {
        out = out.iter().flat_map(|t| (0..m).map(move |v| { let mut t = t.clone(); t.push(v); t })).collect();
    }
    out
}
fn matching(sp: &[u32], p: &Pre, s: &[usize]) -> Vec<Vec<usize>> { // agree when cut down
    let sizes: Vec<usize> = s.iter().map(|&i| p.n[i]).collect();
    odometer(&sizes).into_iter().filter(|x| {
        (0..s.len()).all(|a| (0..s.len()).all(|b| !sub(sp[s[b]], sp[s[a]]) || p.res[&(s[a], s[b])][x[a]] == x[b]))
    }).collect()
}
fn at(s: &[usize], x: &[usize], j: usize) -> usize { x[s.iter().position(|&k| k == j).unwrap()] }
fn plus(sp: &[u32], p: &Pre, rule: &str) -> (Pre, HashMap<(usize, usize), usize>) {
    let mut cls: HashMap<Key, usize> = HashMap::new();
    let mut reps: Vec<Vec<(Vec<usize>, Vec<usize>)>> = vec![];
    for (i, &u) in sp.iter().enumerate() {
        let cs: Vec<Vec<usize>> = sieves(sp, u).into_iter().filter(|s| covers(sp, u, s, rule)).collect();
        let mut r: Vec<(Vec<usize>, Vec<usize>)> = vec![];
        for s in &cs {
            for x in matching(sp, p, s) {
                let found = r.iter().position(|(s2, x2)| cs.iter().any(|t| { // same germ
                    t.iter().all(|j| s.contains(j) && s2.contains(j)) && t.iter().all(|&j| at(s, &x, j) == at(s2, x2, j))
                }));
                let c = found.unwrap_or_else(|| { r.push((s.clone(), x.clone())); r.len() - 1 });
                cls.insert((i, s.clone(), x), c);
            }
        }
        reps.push(r);
    }
    let mut res = HashMap::new();
    for (i, &u) in sp.iter().enumerate() {
        for j in down(sp, u) {
            let row = reps[i].iter().map(|(s, x)| {
                let t: Vec<usize> = s.iter().cloned().filter(|&k| sub(sp[k], sp[j])).collect();
                let y: Vec<usize> = t.iter().map(|&k| at(s, x, k)).collect();
                cls[&(j, t, y)]
            });
            res.insert((i, j), row.collect());
        }
    }
    let mut unit = HashMap::new();
    for (i, &u) in sp.iter().enumerate() {
        for a in 0..p.n[i] {
            let d = down(sp, u);
            unit.insert((i, a), cls[&(i, d.clone(), d.iter().map(|&k| p.res[&(i, k)][a]).collect())]);
        }
    }
    (Pre { n: reps.iter().map(|r| r.len()).collect(), res }, unit)
}
fn sheafify(sp: &[u32], p: &Pre, rule: &str) -> (Pre, Pre, HashMap<(usize, usize), usize>) {
    let (p1, e1) = plus(sp, p, rule);
    let (p2, e2) = plus(sp, &p1, rule);
    (p1, p2, e1.iter().map(|(&k, &v)| (k, e2[&(k.0, v)])).collect()) // the unit P -> P++
}
fn is_sheaf(sp: &[u32], p: &Pre, rule: &str, separated_only: bool) -> bool {
    for (i, &u) in sp.iter().enumerate() {
        for s in sieves(sp, u).iter().filter(|s| covers(sp, u, s, rule)) {
            let mut amal: HashMap<Vec<usize>, usize> = HashMap::new();
            for a in 0..p.n[i] { *amal.entry(s.iter().map(|&j| p.res[&(i, j)][a]).collect()).or_insert(0) += 1; }
            if amal.values().any(|&c| c > 1) { return false; }
            if !separated_only && amal.len() != matching(sp, p, s).len() { return false; }
        }
    }
    true
}
fn locally_constant(sp: &[u32], u: u32, k: usize) -> usize { // road 2: constant near each point
    let pts: Vec<usize> = (0..3).filter(|p| u >> p & 1 == 1).collect();
    let near: Vec<u32> = pts.iter().map(|&p| *sp.iter().filter(|&&v| v >> p & 1 == 1).min_by_key(|v| v.count_ones()).unwrap()).collect();
    odometer(&vec![k; pts.len()]).iter().filter(|f| {
        (0..pts.len()).all(|a| (0..pts.len()).all(|b| near[a] >> pts[b] & 1 == 0 || f[a] == f[b]))
    }).count()
}
fn nat(sp: &[u32], p: &Pre, q: &Pre) -> Vec<Vec<Vec<usize>>> { // every natural map, brute force
    let fns: Vec<Vec<Vec<usize>>> = (0..sp.len()).map(|i| odometer(&vec![q.n[i]; p.n[i]])).collect();
    let sizes: Vec<usize> = fns.iter().map(|f| f.len()).collect();
    odometer(&sizes).into_iter().map(|c| (0..sp.len()).map(|i| fns[i][c[i]].clone()).collect::<Vec<_>>())
        .filter(|comps: &Vec<Vec<usize>>| (0..sp.len()).all(|i| down(sp, sp[i]).iter().all(|&j| {
            (0..p.n[i]).all(|a| comps[j][p.res[&(i, j)][a]] == q.res[&(i, j)][comps[i][a]])
        }))).collect()
}
fn main() {
    let (two, sier, three): ([u32; 4], [u32; 3], Vec<u32>) = ([0b00, 0b01, 0b10, 0b11], [0b00, 0b01, 0b11], (0..8).collect());
    let name = |u: u32| match u { 0 => "empty", 1 => "{a}", 2 => "{b}", 3 => "{a,b}", _ => "{a,b,c}" };
    println!("presheaf P: constant, value set Z/2 = {{0, 1}}, on discrete {{a, b}}");
    let p = konst(&two, 2);
    let (p1, p2, eta) = sheafify(&two, &p, "open");
    for (i, &u) in two.iter().enumerate() {
        let lc = locally_constant(&two, u, 2);
        println!("over {}: P {}, P+ {}, P++ {}, locally constant {}", name(u), p.n[i], p1.n[i], p2.n[i], lc);
        assert_eq!(p2.n[i], lc); // road 1 (plus twice) against road 2 (direct)
    }
    let fams: Vec<usize> = [&p, &p1].iter().map(|q| matching(&two, q, &[0, 1, 2]).len()).collect();
    println!("matching families on the cover {{a}},{{b}}: for P {} | for P+ {}", fams[0], fams[1]);
    let flags: Vec<(bool, bool)> = [&p, &p1, &p2].iter().map(|q| (is_sheaf(&two, q, "open", true), is_sheaf(&two, q, "open", false))).collect();
    let yn = |f: (bool, bool)| format!("{}, {}", if f.0 { "yes" } else { "no" }, if f.1 { "yes" } else { "no" });
    println!("separated, sheaf: P {} | P+ {} | P++ {}", yn(flags[0]), yn(flags[1]), yn(flags[2]));
    assert_eq!(flags, vec![(false, false), (true, false), (true, true)]);
    assert_eq!(fams[1], p2.n[1] * p2.n[2]); // a sheaf's sections over X are free pairs
    let f = Pre { n: vec![1, 2, 3, 6], res: HashMap::from([ // 2 values at a, 3 at b, pairs over X
        ((0, 0), vec![0]), ((1, 1), vec![0, 1]), ((2, 2), vec![0, 1, 2]), ((3, 3), (0..6).collect()),
        ((1, 0), vec![0, 0]), ((2, 0), vec![0, 0, 0]), ((3, 0), vec![0; 6]),
        ((3, 1), (0..6).map(|x| x / 3).collect()), ((3, 2), (0..6).map(|x| x % 3).collect())]) };
    println!("test sheaf F: sections over each open {} {} {} {}", f.n[0], f.n[1], f.n[2], f.n[3]);
    assert!(is_sheaf(&two, &f, "open", false));
    let (left, right) = (nat(&two, &p2, &f), nat(&two, &p, &f));
    let pulled: HashSet<Vec<Vec<usize>>> = left.iter()
        .map(|th| (0..4).map(|i| (0..p.n[i]).map(|a| th[i][eta[&(i, a)]]).collect()).collect()).collect();
    println!("maps aP -> F {} | maps P -> F {} | distinct after the unit {}", left.len(), right.len(), pulled.len());
    assert!(left.len() == pulled.len() && pulled == right.into_iter().collect()); // a bijection
    let q3 = sheafify(&two, &konst(&two, 3), "open").1;
    let pq = sheafify(&two, &times(&p, &konst(&two, 3)), "open").1;
    println!("product: a(P x Q) over X {} | aP x aQ over X {}", pq.n[3], p2.n[3] * q3.n[3]);
    assert_eq!(pq.n, p2.n.iter().zip(&q3.n).map(|(a, b)| a * b).collect::<Vec<_>>());
    let t1 = sheafify(&two, &konst(&two, 1), "open").1.n;
    println!("terminal: a(1) over each open {} {} {} {}", t1[0], t1[1], t1[2], t1[3]);
    println!("what breaks: one plus only, over X {}", p1.n[3]);
    let mut broke = vec![];
    for rule in ["nonempty", "all", "chaotic"] {
        let pb = sheafify(&two, &p, rule).1;
        println!("what breaks: coverage {}, over X {}, over empty {}", rule, pb.n[3], pb.n[0]);
        broke.push((pb.n[3], pb.n[0]));
    }
    assert!(t1 == vec![1; 4] && p1.n == vec![1, 2, 2, 2] && broke == vec![(2, 2), (1, 1), (2, 2)]); // by hand
    let t3 = (sheafify(&three, &konst(&three, 2), "open").1.n[7], locally_constant(&three, 7, 2));
    println!("try: three points, over {{a,b,c}} {} | direct {}", t3.0, t3.1);
    println!("try: values Z/3, over {{a,b}} {}", q3.n[3]);
    let (s2, lc): (Vec<usize>, Vec<usize>) = (sheafify(&sier, &konst(&sier, 2), "open").1.n, sier.iter().map(|&u| locally_constant(&sier, u, 2)).collect());
    println!("try: Sierpinski, over empty, {{a}}, {{a,b}}: {} {} {} | direct {} {} {}", s2[0], s2[1], s2[2], lc[0], lc[1], lc[2]);
    assert!(s2 == lc && t3.0 == t3.1 && q3.n == two.iter().map(|&u| locally_constant(&two, u, 3)).collect::<Vec<_>>()); // road 1 = road 2
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
presheaf P: constant, value set Z/2 = {0, 1}, on discrete {a, b}
over empty: P 2, P+ 1, P++ 1, locally constant 1
over {a}: P 2, P+ 2, P++ 2, locally constant 2
over {b}: P 2, P+ 2, P++ 2, locally constant 2
over {a,b}: P 2, P+ 2, P++ 4, locally constant 4
matching families on the cover {a},{b}: for P 2 | for P+ 4
separated, sheaf: P no, no | P+ yes, no | P++ yes, yes
test sheaf F: sections over each open 1 2 3 6
maps aP -> F 36 | maps P -> F 36 | distinct after the unit 36
product: a(P x Q) over X 36 | aP x aQ over X 36
terminal: a(1) over each open 1 1 1 1
what breaks: one plus only, over X 2
what breaks: coverage nonempty, over X 2, over empty 2
what breaks: coverage all, over X 1, over empty 1
what breaks: coverage chaotic, over X 2, over empty 2
try: three points, over {a,b,c} 8 | direct 8
try: values Z/3, over {a,b} 9
try: Sierpinski, over empty, {a}, {a,b}: 1 2 2 | direct 1 2 2
ALL CHECKS PASS
```

### Lean

Lean proves the card's three theorems for presheaves of sets on any site, and checks the worked counts on {a, b}.

- One pass of the plus construction makes any presheaf separated.
- Suppose P is separated. Then $`P^{+}`$ is a sheaf.
- Take any presheaf P. Then $`aP = P^{++}`$ is a sheaf: every matching family on every cover glues to exactly one section.
- Sheafification is left adjoint to forgetting the sheaf condition.
- Take a sheaf F and a map $`\psi : aP \to F`$. Then the match sends $`\psi`$ to $`\psi \circ \eta`$.
- The worked counts hold: 4 sections over {a, b}, 36 maps on each side, and 36 = 4 × 9 for products.
- Three points give 8 sections, and three values on two points give 9.

That sheafification keeps finite limits, and the three What breaks cases, are left to the Python and Rust checks.

```lean
-- Sheaves on a site: on any site, the plus construction makes every presheaf of sets separated, makes a separated presheaf a sheaf, and done twice gives a sheaf that is left adjoint to forgetting the sheaf condition.
import Mathlib.CategoryTheory.Sites.ConcreteSheafification
import Mathlib.CategoryTheory.Sites.SheafOfTypes
import Mathlib.Data.Fintype.Pi

open CategoryTheory

universe u

variable {C : Type u} [SmallCategory C] (J : GrothendieckTopology C)

/-- Sheafification on a site `(C, J)`, for presheaves of sets: applying the plus construction
twice to any presheaf `P` gives a sheaf, meaning every matching family on every covering sieve
has exactly one amalgamation; and sending `P` to this sheaf is left adjoint to forgetting the
sheaf condition, the one-for-one, natural match `Hom(aP, F) ≅ Hom(P, iF)` being composition
with the unit `η : P → P⁺⁺`. -/
theorem plus_twice_is_sheaf_and_left_adjoint_to_forgetting :
    (∀ P : Cᵒᵖ ⥤ Type u, Presieve.IsSheaf J (J.plusObj (J.plusObj P))) ∧
      ∃ adj : plusPlusSheaf J (Type u) ⊣ sheafToPresheaf J (Type u),
        ∀ (P : Cᵒᵖ ⥤ Type u) (F : Sheaf J (Type u))
          (ψ : (plusPlusSheaf J (Type u)).obj P ⟶ F),
          adj.homEquiv P F ψ = J.toSheafify P ≫ ψ.hom := by
  refine ⟨fun P => (isSheaf_iff_isSheaf_of_type J _).mp (GrothendieckTopology.Plus.isSheaf_plus_plus J P),
    plusPlusAdjunction J (Type u), fun P F ψ => rfl⟩

/-- After one pass of the plus construction, every presheaf of sets is separated: on every
covering sieve, a matching family has at most one amalgamation. -/
theorem plus_is_separated (P : Cᵒᵖ ⥤ Type u) :
    Presieve.IsSeparated J (J.plusObj P) := by
  intro X S hS x t₁ t₂ h₁ h₂
  refine GrothendieckTopology.Plus.sep (J := J) P ⟨S, hS⟩ t₁ t₂ (fun I => ?_)
  exact (h₁ I.f I.hf).trans (h₂ I.f I.hf).symm

/-- A second pass turns a separated presheaf into a sheaf: if `P` is separated for `J`, then
`P⁺` is a sheaf for `J`. -/
theorem plus_of_separated_is_sheaf (P : Cᵒᵖ ⥤ Type u) (hP : Presieve.IsSeparated J P) :
    Presieve.IsSheaf J (J.plusObj P) := by
  rw [← isSheaf_iff_isSheaf_of_type]
  refine GrothendieckTopology.Plus.isSheaf_of_sep (J := J) P (fun X S x y h => ?_)
  exact (hP S.1 S.2).ext (fun Y f hf => h ⟨Y, f, hf⟩)

-- The card's whole-number worked examples on the discrete space {a, b}.
-- A free bit at each of two points: 2 × 2 = 4 sections of aP over {a, b}.
example : Fintype.card (Fin 2 → Fin 2) = 4 := by decide
-- Maps P → F: 2 bits, 6 places each; maps aP → F: 2^2 × 3^2; both are 36.
example : Fintype.card (Fin 2 → Fin 6) = 36 := by decide
example : (6 : ℕ) ^ 2 = 2 ^ 2 * 3 ^ 2 := by decide
-- Products: a(P × Q) over {a, b} has 6^2 = 36 sections, and aP × aQ has 4 × 9 = 36.
example : (6 : ℕ) ^ 2 = 4 * 9 := by decide
-- Try it: three points give 2^3 = 8; values Z/3 on two points give 3^2 = 9.
example : Fintype.card (Fin 3 → Fin 2) = 8 := by decide
example : Fintype.card (Fin 2 → Fin 3) = 9 := by decide

#print axioms plus_twice_is_sheaf_and_left_adjoint_to_forgetting
#print axioms plus_is_separated
#print axioms plus_of_separated_is_sheaf
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'plus_twice_is_sheaf_and_left_adjoint_to_forgetting' depends on axioms: [propext, Classical.choice, Quot.sound]
'plus_is_separated' depends on axioms: [propext, Classical.choice, Quot.sound]
'plus_of_separated_is_sheaf' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Three values on three points.** In the `T3 =` line, which sheafifies the constant bit on the discrete space {a, b, c}, change both 2s to 3. Guess first: sections over {a, b, c}? 27, which is $`3^3`$: one free value per point, by both roads.
> - **Three values on a connected space.** `SIER` is the Sierpiński space, with opens empty, {a} and {a, b}. In the `S2, lc =` line, change both 2s to 3. Guess first: sections over {a, b}? 3, not 9: the space is in one piece, so the counts are 1, 3, 3 by both roads.
> - **The chaotic topology.** Change `"open"` to `"chaotic"` in the line `P1, P2, eta = sheafify(TWO, P, "open")`. Guess first: does P change? No: when only U itself covers U, every presheaf is a sheaf, so P keeps 2 sections over the empty set. The road-2 assert then stops the program.

---

## The usual mistake

> [!warning]
> **Stopping after one pass.** The plus construction fixes the overlaps first and glues second. On the two-point space one pass gives 2 sections over {a, b}, the same as the presheaf, though the sheaf condition demands 4. One pass suffices only when the presheaf is already separated.
>
> Smaller traps:
> - **Two sections over the empty set.** A sheaf has exactly 1, because the empty family on the empty sieve must glue uniquely. Keeping 2 forces {a} and {b} to agree, and leaves 2 sections over {a, b}.
> - **Reading sheafification as adding sections.** It can add and remove. Over {a, b} the count goes from 2 to 4; over the empty set it goes from 2 to 1. The unit $`\eta`$ need not be one-for-one or onto.
> - **Checking one cover.** A sheaf must glue on every covering sieve of every open set. P glues on the cover {a}, {b}, with 2 families and 2 sections, yet it fails on the empty cover.
> - **Taking quotients section by section.** A quotient of sheaves computed open set by open set is only a presheaf. It must be sheafified, and its global sections can change.

---

## Where you meet it in real life

- **Counting the pieces of a space.** The sheafified constant presheaf has one free value per connected piece. Its global sections count the pieces: 4 = $`2^2`$ for two points, 2 for the Sierpiński space. This is the first step of sheaf cohomology.
- **Logarithms on the punctured plane.** On the complex plane without 0, the function z has a logarithm near each point but none on the whole plane. So "non-zero functions modulo exponentials" is non-zero as a presheaf and zero after sheafification: the exponential sequence of complex geometry.
- **Algebraic geometry.** Tensor products and quotients of [Quasi-coherent sheaves](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/11-quasi-coherent-and-coherent-sheaves.md) are sheafified presheaves. On the étale site the covers are étale maps, not open subsets; its sheaves carry the cohomology of Deligne's 1974 proof of the Weil conjectures.
- **Proof assistants.** Lean's Mathlib library defines sheaves on a site through matching families, which it calls compatible families. It contains the plus construction done twice and proves it left adjoint to forgetting the sheaf condition.

> **Say it back**
> A site says which families of arrows cover an object. A presheaf is a sheaf when each family of local sections that matches on a cover glues to exactly one section. The plus construction replaces sections by matching families, counting two as one when they agree on a finer cover; one pass makes a presheaf separated, and a second makes it a sheaf. On two separate points, the constant bit goes from 2, 2, 2, 2 to 1, 2, 2, 2 to 1, 2, 2, 4. Sheafification is left adjoint to forgetting, so a map from a presheaf into a sheaf is the same as a map from its sheafification, and it keeps finite limits.

---

## What this builds on

- [Sites](03-sites-and-grothendieck-topologies.md): sieves and Grothendieck topologies, the "notion of cover" that every definition on this card takes as input.
- [Presheaf categories](01-presheaf-toposes-and-the-subobject-classifier.md): presheaves as functors that reverse the arrows of $`\mathcal{C}`$, the category that sheafification starts from.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): the notation $`\dashv`$ for a left adjoint, units and counits, and the one-for-one match of arrows that Step 4 proves for $`a \dashv i`$.
- [Sheaves](../../22-Algebraic%20geometry/05-Cohomology%20and%20the%20Hodge%20Conjecture/01-sheaves-in-outline.md): sheaves on a space and the gluing rule on two charts, which this card states for any site.
- [Quasi-coherent sheaves](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/11-quasi-coherent-and-coherent-sheaves.md): the sheaves of modules whose quotients and tensor products this card's construction makes into sheaves.

## Where this goes next

- [Grothendieck toposes](05-grothendieck-toposes-and-geometric-morphisms.md): the category of sheaves on a site is a topos; sheafification, a left adjoint that keeps finite limits, makes the inclusion of sheaves into presheaves a geometric morphism.
- [Descent and stacks](06-descent-and-stacks.md): the gluing rule one level up, where the sections are themselves categories and agree only up to isomorphism.

The question this card leaves open: when the local data are objects such as vector bundles, which agree on overlaps only up to a chosen isomorphism, what does gluing them correctly require?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mac Lane, Saunders, and Ieke Moerdijk. *Sheaves in Geometry and Logic: A First Introduction to Topos Theory*. Springer Universitext, 1992. [doi:10.1007/978-1-4612-0927-0](https://doi.org/10.1007/978-1-4612-0927-0). Chapter III: matching families, the plus construction, the proofs of Steps 2 to 4, and left exactness (Section 5).
- Kashiwara, Masaki, and Pierre Schapira. *Categories and Sheaves*. Springer Grundlehren der mathematischen Wissenschaften 332, 2006. [doi:10.1007/3-540-27950-4](https://doi.org/10.1007/3-540-27950-4). Chapter 17: sheaves on Grothendieck topologies and the associated sheaf, in full generality.
- Grothendieck, Alexander, and Jean-Louis Verdier. *Théorie des Topos et Cohomologie Etale des Schémas* (SGA 4), tome 1, with Michael Artin. Lecture Notes in Mathematics, Springer, 1972. [doi:10.1007/BFb0081551](https://doi.org/10.1007/BFb0081551). Exposé II, "Topologies et faisceaux": the origin of sites, and of the associated sheaf built by applying the same construction twice.
