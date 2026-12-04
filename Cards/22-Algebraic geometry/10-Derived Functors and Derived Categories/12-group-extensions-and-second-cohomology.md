# Group extensions: when the normal subgroup is abelian, the ways to build a group from it and a quotient are counted by H^2

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Group extensions

---

## General Overview

A 4-hour clock has the hours 0, 1, 2, 3, added with wrap-round. Inside it sits a 2-clock: the hours 0 and 2. Treat 0 and 2 as the same, and 1 and 3 as the same, and what is left is a second 2-clock: "even" and "odd".

So the 4-clock is built from two 2-clocks, one inside and one on top. The group $`\mathbb{Z}/2 \times \mathbb{Z}/2`$ (pairs of bits added separately) is built from the same two pieces. The two builds differ in one rule. On the 4-clock, odd plus odd carries a 2 into the inner clock: 1 + 1 = 2. In the pairs, nothing ever carries.

That carry is the whole difference. Both groups have a copy of the 2-clock inside and the 2-clock on top. But $`\mathbb{Z}/2 \times \mathbb{Z}/2`$ also holds a copy of the top that meets the inside only at 0, called a **complement**, and the 4-clock holds none. Its only member of order 2 is 2, which is already inside.

To see the carry, pick one member to stand for each member of the top: 0 for "even" and 1 for "odd". That pick is a **lift**. The lift of odd added to itself lands inside, on 2 or on 0, and that landing spot is the carry.

This card counts such builds. The carry rule is a table, the **2-cocycle**. Tables that differ by a relabelling count as one build. The count of builds is a group called $`H^2`$, and for two 2-clocks it has exactly two members: no carry, and carry.

**When a group E has an abelian normal subgroup A with quotient G, the carries between lifts of G form a 2-cocycle, and the second cohomology group $`H^2(G, A)`$ lists the possible E one-for-one, up to relabelling that fixes A and G.**

**What kind of fact this is:** a theorem, proved on this card in Why it works. So is the matching of complements with $`H^1`$. The Schur–Zassenhaus theorem is proved here when A is abelian; the general case is stated with a source.

### The picture: one build with a carry, one without

```mermaid
flowchart LR
    A["inside: A = Z/2<br/>{0, 2} in the 4-clock"] -->|"include"| E["middle: E<br/>Z/4 or Z/2 x Z/2"]
    E -->|"read off parity"| G["top: G = Z/2<br/>even, odd"]
    G -.->|"section s: pick 1 for odd"| E
    E -->|"s(1) + s(1) = 2: carry f(1,1) = 1"| Z4["Z/4: no copy of G inside"]
    E -->|"s(1) + s(1) = 0: no carry"| V["Z/2 x Z/2: G sits inside"]
```

The dashed arrow is a choice. Choosing 3 instead of 1 for "odd" still gives a carry: 3 + 3 wraps round to 2 on the 4-clock.

---

## The formula

Carried over, each in one line:

- A **normal subgroup** A of E is one that conjugation keeps in place, so the cosets of A form the **quotient group** $`E/A`$ ([Normal subgroups and quotient groups](../../03-Algebra/08-Groups/06-normal-subgroups-and-quotient-groups.md)).
- A **semidirect product** $`A \rtimes G`$ is pairs with the rule $`(a, g)(b, h) = (a + g \cdot b,\, gh)`$ ([Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md)).
- The **cochains** $`C^n(G, A)`$ are all functions from n-tuples of G to A. The **coboundary** $`\delta`$ turns n-cochains into (n+1)-cochains, and $`H^n = \ker \delta / \mathrm{im}\, \delta`$ ([Group cohomology](11-group-cohomology-and-the-bar-resolution.md)).

New here. An **extension of G by A** is a group E with A as a normal subgroup and a map $`p : E \to G`$ onto G that sends exactly A to the identity. It is written as a short exact sequence:

```math
1 \to A \to E \xrightarrow{\;p\;} G \to 1
```

A is abelian and written with $`+`$; E and G are written as products. Two extensions $`E`$ and $`E'`$ are **equivalent** when an isomorphism $`E \to E'`$ is the identity on A and on G.

A **section** $`s : G \to E`$ picks one lift of each member: $`p(s(g)) = g`$. The lifts of g and h multiply to some lift of $`gh`$, and the error lies in A:

```math
s(g)\, s(h) = f(g, h)\; s(gh), \qquad g \cdot a = s(g)\, a\, s(g)^{-1}
```

**Read it aloud:** two chosen lifts multiply to the chosen lift of the product, times a carry $`f(g, h)`$ from A; and g acts on A by conjugating with its lift.

The carry table is a **2-cocycle**: it satisfies

```math
g \cdot f(h, k) - f(gh, k) + f(g, hk) - f(g, h) = 0 \quad \text{for all } g, h, k
```

**Read it aloud:** the carries collected by multiplying three lifts left-first equal those collected right-first.

The theorem:

```math
H^2(G, A) = \frac{Z^2(G, A)}{B^2(G, A)} \;\longleftrightarrow\; \{\, 1 \to A \to E \to G \to 1 \text{ with this action} \,\} / \text{equivalence}, \qquad 0 \;\longleftrightarrow\; A \rtimes G
```

**Read it aloud:** classes of carry tables match the extensions one for one, and the zero class is the semidirect product, the build with a copy of G inside.

A **complement** is a subgroup K of E that meets A only in the identity and maps onto G. When E splits, complements correspond to the **1-cocycles** (crossed homomorphisms) $`c(gh) = c(g) + g \cdot c(h)`$, and complements conjugate by a member of A correspond to the same class in $`H^1(G, A) = Z^1 / B^1`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`e`$ | the quotient: the group on top; its identity | $`\mathbb{Z}/2`$ = {even, odd}, e = even; later $`V = \mathbb{Z}/2 \times \mathbb{Z}/2`$ = {0, a, b, a + b}; for a crystal, the point group P | more pairs (g, h), more room for carries |
| $`A`$ | the abelian normal subgroup inside | $`\mathbb{Z}/2`$: the hours {0, 2}, written as the bits 0 and 1; for a crystal, the lattice L, and u a shift's first coordinate | a larger A gives more possible carries |
| $`E`$ | the middle group being classified | $`\mathbb{Z}/4`$ or $`\mathbb{Z}/2 \times \mathbb{Z}/2`$; over V also $`(\mathbb{Z}/2)^3`$, $`\mathbb{Z}/4 \times \mathbb{Z}/2`$, D4 (the square tile's 8 symmetries) and Q8 (the quaternions) | — |
| $`p`$ | the map from E onto G, killing A | parity on the 4-clock | — |
| $`g \cdot a`$ | the action: conjugating a by a lift of g | trivial on the clocks; the flip negates on the tile | a different action, different groups |
| $`s`$, $`s'`$ | a section: one chosen lift of each g; another section | even lifts to 0, odd to 1; $`s'`$ lifts odd to 3 | another choice changes f by a coboundary |
| $`f(g, h)`$ | the carry: the 2-cocycle | $`f(1, 1) = 1`$, the bit for the hour 2, since 1 + 1 = 2 | — |
| $`c`$, $`\delta c`$ | a 1-cochain; its coboundary $`c(g) + g \cdot c(h) - c(gh)`$ (d in the code) | $`\delta c(1,1) = 2c(1) - c(0) = 0`$ in A | — |
| $`Z^2`$, $`B^2`$, $`H^2`$; $`x`$, $`t`$ | carry tables; tables from relabelling; their quotient; in Step 6, the house ring's variable $`x = g - 1`$ and the degree-1 generator t of its Ext | 4, 2, 2; for V: 32, 4, 8; $`t^2`$ is the 4-clock's class | — |
| $`Z^1`$, $`B^1`$, $`H^1`$ | crossed homomorphisms; those $`g \cdot a - a`$; their quotient | the tile: 4, 2, 2 | — |
| $`E_f`$, $`\varphi`$, $`K`$ | the group built from a cocycle f on pairs (a, g); an equivalence between two such groups; a complement | $`E_f = \mathbb{Z}/4`$ when $`f(1,1) = 1`$; 4 maps $`\varphi`$ from each class to itself; the tile's 4 complements | — |
| $`\lvert G\rvert`$, $`F(g)`$, $`C`$; $`N`$ | the order of G; the sum of $`f(g, k)`$ over all k; the sum of $`c(h)`$ over all h; in Schur–Zassenhaus, any normal subgroup, with quotient $`E/N`$ | 2 or 4; in S3, N is the 3-clock and $`E/N`$ the 2-clock | — |

### When it holds

- **A is abelian.** Then conjugating by any lift of g gives the same map on A, so G acts on A. If A is not abelian, two lifts act differently, and there is no single action to fix. Classifying those extensions needs more than $`H^2`$.
- **A is normal and E maps onto G with kernel exactly A.** Otherwise there is no quotient G and no extension to classify.
- **The action is fixed in advance.** $`H^2`$ counts extensions with one given action. The 4-clock under a 2-clock gives $`\mathbb{Z}/4 \times \mathbb{Z}/2`$ and $`\mathbb{Z}/8`$ with no action, but D4 (the square tile's 8 symmetries) and Q8 (the quaternions) when the top flips the sign.
- **Equivalence, not isomorphism.** The 8 classes for V build only 4 different groups. Equivalence must fix A and G pointwise, so one group can appear in several classes.
- **Schur–Zassenhaus needs coprime orders.** With $`\lvert A\rvert = \lvert G\rvert = 2`$, the 4-clock has 0 complements.

---

## Why it works

### Step 0: a carry table records how lifts fail to multiply

Every member of E is $`a\, s(g)`$ for exactly one a in A and one g in G. So E is the set of pairs $`(a, g)`$, and only the product rule is unknown. Multiply two pairs and move the second $`a`$ past $`s(g)`$, using the action:

```math
a\,s(g)\cdot b\,s(h) = \big(a + g \cdot b + f(g, h)\big)\, s(gh)
```

The rule is the semidirect product's rule plus a carry. The carry table f holds all the information E has beyond A, G and the action.

### Step 1: associativity forces the cocycle condition

Multiply three lifts in two orders.

- Left first: $`(s(g)s(h))s(k) = f(g,h) + f(gh,k)`$, then $`s(ghk)`$.
- Right first: $`s(g)(s(h)s(k)) = g \cdot f(h,k) + f(g,hk)`$, then $`s(ghk)`$.

E is a group, so these agree: that is the cocycle condition. Conversely, start from any table f that satisfies it. Define $`E_f`$ on pairs by the rule of Step 0. The same two lines show $`E_f`$ is associative. Its identity is $`(-f(e,e), e)`$, where e is the identity of G; every pair has an inverse. So every cocycle builds an extension.

The code tests this on V. Each of the 8 class tables builds a group with 0 non-associative triples. A table that fails the condition breaks 80 of the 512 triples.

### Step 2: changing the section adds a coboundary

Choose another section $`s'(g) = c(g)\, s(g)`$, with $`c(g)`$ in A. Then

```math
s'(g)\, s'(h) = \big(f(g,h) + c(g) + g \cdot c(h) - c(gh)\big)\, s'(gh)
```

So the new table is $`f + \delta c`$. The same group gives a whole coset $`f + B^2`$ of tables, one per section. A cocycle class, not a table, belongs to E.

On the 4-clock, moving the lift of "odd" from 1 to 3 adds the hour 2: $`c(1) = 1`$, the nonzero member of A, and $`c(0) = 0`$. Then $`\delta c(1,1) = 2c(1) - c(0) = 0`$ in A, so the carry stays. A section that also moves the lift of "even" can clear $`f(1,1)`$, but only by making $`f(0,0)`$ nonzero. No section removes the class.

### Step 3: equivalent extensions have the same class, and only those

Suppose $`\varphi : E_f \to E_{f'}`$ is an equivalence. It fixes A and covers G, so it has the form $`(a, g) \mapsto (a + c(g), g)`$ for some cochain c. It respects products exactly when $`f' = f + \delta c`$.

So two extensions are equivalent exactly when their tables differ by a coboundary. With Step 1, which builds every class, this gives the one-for-one match with $`H^2`$.

<details>
<summary>Detailed proof: the equivalence condition is a coboundary</summary>

Write $`\varphi(a, g) = (a + c(g), g)`$. Apply $`\varphi`$ after the product in $`E_f`$:

$`\displaystyle \varphi\big((a,g)(b,h)\big) = \big(a + g \cdot b + f(g,h) + c(gh),\; gh\big)`$

Take the product of the images in $`E_{f'}`$:

$`\displaystyle \varphi(a,g)\,\varphi(b,h) = \big(a + c(g) + g \cdot b + g \cdot c(h) + f'(g,h),\; gh\big)`$

They agree for all a and b exactly when $`f(g,h) + c(gh) = c(g) + g \cdot c(h) + f'(g,h)`$, that is $`f - f' = \delta c`$. Each $`\varphi`$ of this form is a bijection, since $`(a, g) \mapsto (a - c(g), g)`$ undoes it.

</details>

The code counts these maps directly from the group tables. Between any two of the 8 classes for V there are 0. Within each class there are 4, one per member of $`Z^1`$.

### Step 4: the zero class splits, and its complements are counted by H^1

The class 0 contains $`f = 0`$. The rule is then the semidirect product's, so E is $`A \rtimes G`$. The pairs $`(0, g)`$ form a copy of G inside E: a complement. Conversely, a complement gives a section that multiplies with no carry, so f = 0.

When E is split, any complement K holds exactly one pair $`(c(g), g)`$ over each g. K is closed under products exactly when

```math
c(gh) = c(g) + g \cdot c(h)
```

That is the 1-cocycle condition. Conjugating K by $`(a, e)`$ in A gives $`(c(g) + a - g \cdot a,\, g)`$, so c changes by a member of $`B^1`$. Complements up to conjugation by A therefore match $`H^1 = Z^1 / B^1`$.

| Split extension | $`Z^1`$ | $`B^1`$ | $`H^1`$ | complements | classes under A |
| --- | --- | --- | --- | --- | --- |
| the tile D4: 4 turns, a flip that negates | 4 | 2 | 2 | 4 | 2 |
| S3: 3 turns of a triangle, a flip that negates | 3 | 3 | 1 | 3 | 1 |
| $`\mathbb{Z}/2 \times \mathbb{Z}/2`$, no action | 2 | 1 | 2 | 2 | 2 |

The tile's 4 flips fall into 2 classes: flips across a diagonal, and flips across a midline. A quarter turn moves one diagonal flip to the other, and never to a midline flip.

### Step 5: coprime orders force a split (Schur–Zassenhaus)

Sum the cocycle condition over all k in G. Write $`F(g) = \sum_k f(g, k)`$. As k runs over G, so does hk, so the sum of $`f(g, hk)`$ is $`F(g)`$. The result:

```math
\lvert G\rvert \, f(g, h) = F(g) + g \cdot F(h) - F(gh) = \delta F(g, h)
```

**Read it aloud:** the order of G times any carry table is a coboundary.

So $`\lvert G\rvert`$ times any class is 0. If $`\lvert A\rvert`$ and $`\lvert G\rvert`$ share no factor, multiplying by $`\lvert G\rvert`$ can be undone in A. Then $`f = \delta(F / \lvert G\rvert)`$ itself is a coboundary, so $`H^2 = 0`$ and every extension splits.

The same sum over h in the 1-cocycle condition gives $`\lvert G\rvert\, c(g) = C - g \cdot C`$, with $`C = \sum_h c(h)`$. So $`H^1 = 0`$ too, and all complements are conjugate.

**Schur–Zassenhaus theorem.** If a finite group E has a normal subgroup N whose order shares no factor with the order of $`E/N`$, then E has a complement to N, and all complements are conjugate.

The averaging above proves it when N is abelian. The general case reduces to the abelian one by induction on the order, using Sylow subgroups. For conjugacy it also needs N or $`E/N`$ to be solvable, which is always true. One of the two orders is odd, and the Feit–Thompson theorem says every group of odd order is solvable. Robinson's chapter 9 gives the full proof (Sources).

S3 shows it at work: A is the 3-clock, G is the 2-clock, and 2 and 3 share no factor. The code finds 3 cocycles, all coboundaries, so $`H^2 = 0`$, and the 3 flips form one class.

### Step 6: the house example, and Ext

[Group cohomology](11-group-cohomology-and-the-bar-resolution.md) computes $`H^n(G, A)`$ as Ext over the group ring. For $`G = \mathbb{Z}/2`$ and $`A = \mathbb{F}_2`$, the group ring $`\mathbb{F}_2[G]`$ is the shelf's house ring $`\mathbb{F}_2[x]/(x^2)`$, with $`x = g - 1`$, since $`(g-1)^2 = g^2 - 2g + 1 = 0`$ there.

The house example has $`\mathrm{Ext}`$ equal to $`\mathbb{F}_2[t]`$. Its degree-2 piece is spanned by $`t^2`$. So $`H^2(\mathbb{Z}/2, \mathbb{Z}/2)`$ has 2 members, and $`t^2`$ is the class of the 4-clock: the gluing that does not split.

When G is cyclic and acts trivially, every extension is abelian, and [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md) gives the same count: $`\mathrm{Ext}^1(\mathbb{Z}/2, \mathbb{Z}/2) = \mathbb{Z}/2`$.

---

## Worked numbers, by hand

First the two 2-clocks, then the eight central extensions of $`V = \mathbb{Z}/2 \times \mathbb{Z}/2`$ by $`\mathbb{Z}/2`$. **Central** means G acts trivially, so A commutes with everything.

| Step | Arithmetic | Value |
| --- | --- | --- |
| tables on $`\mathbb{Z}/2`$ | one bit for each of 4 pairs (g, h): $`2^4`$ | 16 cochains |
| tables passing the cocycle condition | checked pair by pair | 4 |
| tables from relabelling, $`\delta c`$ | 4 cochains c, but $`Z^1`$ has 2 members: 4 / 2 | 2 |
| classes | 4 / 2 | **2** |
| same count by rank over $`\mathbb{F}_2`$ | 4 − rank of $`\delta`$ on 2-cochains (2) − rank on 1-cochains (1) | dimension 1, so 2 |
| class $`f(1,1) = 1`$ | the pair (a, g) read as 2a + g adds like the 4-clock | **Z/4, 0 complements** |
| tables on V | $`2^{16}`$ | 65536 cochains |
| cocycles, coboundaries | listed in full | 32 and 4 |
| classes | 32 / 4 | **8** |
| same count by rank | 16 − 11 − 2 | dimension 3, so 8 |
| sorted by the groups they build | squares of the lifts of a, b, a + b | **1, 3, 3, 1** |

The type of each group follows from which lifts square to the nonzero member of A:

| Squares of lifts of a, b, a + b | Group built | Classes |
| --- | --- | --- |
| none | $`(\mathbb{Z}/2)^3`$, 7 members of order 2 | 1 |
| exactly two | $`\mathbb{Z}/4 \times \mathbb{Z}/2`$, 3 members of order 2 | 3 |
| exactly one | D4, the tile, 5 members of order 2 | 3 |
| all three | Q8, the quaternions, 1 member of order 2 | 1 |

```
classes of central extensions of V by Z/2, by the group built
(Z/2)^3    | #              1
Z/4 x Z/2  | ###            3
D4         | ###            3
Q8         | #              1
```

Two clocks can be glued in 2 ways and V under a bit in 8. Those 8 classes give only 4 different groups, since the 3 classes of D4 differ only in which of a, b, a + b has a lift of order 4.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| a table that is not a cocycle: f = 1 at (a, b) only | 80 of 512 triples non-associative | the carries must agree both ways round |
| counting cocycles, not classes | 32, not 8 | a coboundary only re-chooses the section |
| counting groups, not classes | 4, not 8 | equivalence fixes A and G pointwise |
| Schur–Zassenhaus with orders 2 and 2 | the 4-clock has 0 complements | the orders must share no factor |
| ignoring the action: the 4-clock under a 2-clock | $`\mathbb{Z}/4 \times \mathbb{Z}/2`$ and $`\mathbb{Z}/8`$, not D4 and Q8 | the action is part of the data |

The code prints all five.

---

## Code, from first principles, and it actually runs

Nothing is imported that knows the answer; `itertools.product` only lists the tables. The code lists every cochain and counts classes by brute force. It counts them again by rank over a prime field. Then it builds each class's group from its table and names it twice, by its members of order 2 and by the squares of its lifts. It also counts complements by searching all subsets, against $`H^1`$. That makes three independent roads to the eight classes and two to the complements.

### Python

```python
# Group extensions and second cohomology -- the check behind the card.  Standard library only.
# G is a multiplication table on 0..n-1 (0 is the identity), A is the clock Z/m, g acts on A by u[g].
# Classes are counted by listing every cochain, again by rank mod p, and their groups named by products.
from itertools import product

Z2 = [[0, 1], [1, 0]]                                     # the 2-clock
V = [[g ^ h for h in range(4)] for g in range(4)]         # Z/2 x Z/2: 0, a = 1, b = 2, a+b = 3
yn = lambda c: "yes" if c else "no"

def d1(G, m, u, c):                                       # (dc)(g, h) = c(g) + g.c(h) - c(gh)
    n = len(G)
    return tuple((c[g] + u[g] * c[h] - c[G[g][h]]) % m for g in range(n) for h in range(n))

def d2(G, m, u, f):                                       # (df)(g, h, k): zero for a 2-cocycle
    n = len(G)
    return [(u[g] * f[h * n + k] - f[G[g][h] * n + k] + f[g * n + G[h][k]] - f[g * n + h]) % m
            for g in range(n) for h in range(n) for k in range(n)]

def cohomology(G, m, u):                                  # road one: list every cochain
    n = len(G)
    C1 = list(product(range(m), repeat=n))
    B2 = sorted(set(d1(G, m, u, c) for c in C1))
    Zf = [f for f in product(range(m), repeat=n * n) if not any(d2(G, m, u, f))]
    classes = sorted({min(tuple((x + y) % m for x, y in zip(f, b)) for b in B2) for f in Zf})
    Z1 = [c for c in C1 if not any(d1(G, m, u, c))]
    B1 = {tuple((u[g] * a - a) % m for g in range(n)) for a in range(m)}
    return Zf, B2, classes, Z1, B1

def rank(rows, p):                                        # Gaussian elimination mod a prime p
    rows, r = [list(x) for x in rows], 0
    for col in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][col]), None)
        if piv is not None:
            rows[r], rows[piv] = rows[piv], rows[r]
            inv = pow(rows[r][col], p - 2, p)
            rows[r] = [x * inv % p for x in rows[r]]
            for i in range(len(rows)):
                t = rows[i][col]
                if i != r and t:
                    rows[i] = [(x - t * y) % p for x, y in zip(rows[i], rows[r])]
            r += 1
    return r

def dim_h2(G, p, u):                                      # road two: dim C2 - rank d2 - rank d1
    n = len(G)
    unit = lambda k, i: tuple(int(j == i) for j in range(k))
    r1 = rank([d1(G, p, u, unit(n, i)) for i in range(n)], p)
    r2 = rank([d2(G, p, u, unit(n * n, i)) for i in range(n * n)], p)
    return n * n - r2 - r1, r2, r1

def ext(G, m, u, f):                                      # E_f: the pair (a, g) stored as a*n + g
    n = len(G)
    return [[((x // n + u[x % n] * (y // n) + f[(x % n) * n + y % n]) % m) * n + G[x % n][y % n]
             for y in range(m * n)] for x in range(m * n)]

def ident(E):
    return next(x for x in range(len(E)) if all(E[x][y] == y for y in range(len(E))))

def broken(E):                                            # triples where (xy)z differs from x(yz)
    R = range(len(E))
    return sum(E[E[x][y]][z] != E[x][E[y][z]] for x in R for y in R for z in R)

NAMES = {(4, 1, 1): "Z/4", (4, 1, 3): "Z/2 x Z/2", (6, 0, 3): "S3", (8, 1, 7): "(Z/2)^3",
         (8, 1, 3): "Z/4 x Z/2", (8, 1, 1): "Z/8", (8, 0, 5): "D4", (8, 0, 1): "Q8"}

def name(E):                                              # by size, commuting, involution count
    R, e = range(len(E)), ident(E)
    ab = all(E[x][y] == E[y][x] for x in R for y in R)
    return NAMES[(len(E), int(ab), sum(x != e and E[x][x] == e for x in R))]

def complements(E, n):                                    # subgroups of size n meeting A in e only
    N, e = len(E), ident(E)
    inv = [next(y for y in range(N) if E[x][y] == e) for x in range(N)]
    subs = [[x for x in range(N) if mk >> x & 1] for mk in range(1 << N)]
    found = [S for S in subs if len(S) == n and e in S and sum(x % n == 0 for x in S) == 1
             and all(E[x][y] in S for x in S for y in S)]
    orbits = {min(tuple(sorted(E[E[t][x]][inv[t]] for x in S)) for t in range(0, N, n)) for S in found}
    return len(found), len(orbits)

def equivalences(E1, E2, n, m):                           # maps (a, g) -> (a + c(g), g) that respect products
    phi = lambda c, x: ((x // n + c[x % n]) % m) * n + x % n
    return sum(all(phi(c, E1[x][y]) == E2[phi(c, x)][phi(c, y)] for x in range(m * n) for y in range(m * n))
               for c in product(range(m), repeat=n))

Zf, B2, cl, _, _ = cohomology(Z2, 2, [1, 1])              # 1. the 2-clock under the 4-clock
dim, r2, r1 = dim_h2(Z2, 2, [1, 1])
print(f"Z/2 by Z/2: cochains 16, cocycles {len(Zf)}, coboundaries {len(B2)}, classes {len(cl)}")
print(f"by rank over F2: 4 - rank d2 {r2} - rank d1 {r1} = dimension {dim}, so {2 ** dim} classes")
for f in cl:
    E = ext(Z2, 2, [1, 1], f)
    print(f"class f(1,1) = {f[3]}: group {name(E)}, complements {complements(E, 2)[0]}")
E4 = ext(Z2, 2, [1, 1], cl[1]); carry = all(E4[x][y] == (x + y) % 4 for x in range(4) for y in range(4))
print(f"the f(1,1) = 1 group is the 4-clock, (a, g) read as 2a + g: {yn(carry)}; lifts of odd: 1 + 1 = {E4[1][1]}, 3 + 3 = {E4[3][3]}")
Zv, Bv, cv, _, _ = cohomology(V, 2, [1] * 4)              # 2. central extensions of V by Z/2
dv = dim_h2(V, 2, [1] * 4)
print(f"V by Z/2: cochains 65536, cocycles {len(Zv)}, coboundaries {len(Bv)}, classes {len(cv)}")
print(f"by rank over F2: 16 - rank d2 {dv[1]} - rank d1 {dv[2]} = dimension {dv[0]}, so {2 ** dv[0]} classes")
rows, Ev = [], [ext(V, 2, [1] * 4, f) for f in cv]
for E in Ev:
    q = tuple((E[g][g] // 4 - ident(E) // 4) % 2 for g in (1, 2, 3))
    guess = ("(Z/2)^3" if sum(q) == 0 else "Z/4 x Z/2" if q[2] == (q[0] + q[1]) % 2
             else "D4" if sum(q) == 1 else "Q8")
    rows.append((q, name(E), guess, broken(E), sum(E[x][x] == ident(E) for x in range(8)) - 1))
for q, nm, guess, br, iv in sorted(rows):
    print(f"squares of lifts of a, b, a+b = {q}: {nm}, {iv} of order 2; read from the squares {guess}; broken triples {br}")
tally = {k: sum(r[1] == k for r in rows) for k in ("(Z/2)^3", "Z/4 x Z/2", "D4", "Q8")}
print("by type: " + ", ".join(f"{k} {v}" for k, v in tally.items()))
eqv = [[equivalences(E1, E2, 4, 2) for E2 in Ev] for E1 in Ev]
off = sum(eqv[i][j] for i in range(8) for j in range(8) if i != j)
print(f"equivalences within a class: {sorted({eqv[i][i] for i in range(8)})}, between classes: {off}")
sumF = lambda f, n: tuple(sum(f[x * n + k] for k in range(n)) for x in range(n))
killed = all(tuple(4 * x % 2 for x in f) == d1(V, 2, [1] * 4, sumF(f, 4)) for f in Zv)
print(f"V: dF = |G| f = 0 mod 2, so F(g) = sum of f(g, k) over k is a 1-cocycle, for all {len(Zv)} cocycles: {yn(killed)}")
split = {}                                                # 3. complements and H^1, split extensions
for label, m, u in (("tile D4, Z/4 by Z/2, flip negates", 4, [1, 3]), ("S3, Z/3 by Z/2, flip negates", 3, [1, 2]),
                    ("Z/2 x Z/2, no action", 2, [1, 1])):
    _, _, _, Z1, B1 = cohomology(Z2, m, u)
    split[m] = (len(Z1), len(B1), len(Z1) // len(B1), *complements(ext(Z2, m, u, [0] * 4), 2))
    print(f"{label}: Z1 {split[m][0]}, B1 {split[m][1]}, H1 {split[m][2]}; complements {split[m][3]}, "
          f"classes under A {split[m][4]}")
Zs, Bs, cs, _, _ = cohomology(Z2, 3, [1, 2])              # 4. Schur-Zassenhaus: orders 2 and 3
two = all(tuple(2 * x % 3 for x in f) == d1(Z2, 3, [1, 2], sumF(f, 2)) for f in Zs)
print(f"Z/3 by Z/2, flip negates: cocycles {len(Zs)}, coboundaries {len(Bs)}, classes {len(cs)}, "
      f"rank dimension {dim_h2(Z2, 3, [1, 2])[0]}; 2f = dF for all: {yn(two)}")
act = {u[1]: [name(ext(Z2, 4, u, f)) for f in cohomology(Z2, 4, u)[2]] for u in ([1, 1], [1, 3])}
print(f"Z/4 by Z/2, no action: {' and '.join(act[1])}; flip negates: {' and '.join(act[3])}")
sq = lambda t, p: (p[0] + 1 + 2 * t[0], -p[1] + 2 * t[1])  # 5. pg, half-units: glide (x + 1/2, -y) moved by t
pg = sorted({sq(t, sq(t, (0, 0))) for t in product(range(-3, 4), repeat=2)})
print(f"pg: every lift of the glide, moved by a lattice shift, squares to a shift (x, 0) with x in {[x // 2 for x, _ in pg]}")
bad = [0] * 6 + [1] + [0] * 9                             # 6. what breaks: f = 1 at (a, b) only
print(f"mistake, f = 1 only at (a, b), not a cocycle: broken triples {broken(ext(V, 2, [1] * 4, bad))} of 512")
print(f"mistake, counting cocycles {len(Zv)} or groups {len(tally)} instead of classes {len(cv)}")
print(f"mistake, Schur-Zassenhaus with orders 2 and 2: the 4-clock has {complements(ext(Z2, 2, [1, 1], cl[1]), 2)[0]} complements")
assert len(cl) == 2 ** dim == 2 and len(cv) == 2 ** dv[0] == 8      # brute force against rank
assert carry and [name(ext(Z2, 2, [1, 1], f)) for f in cl] == ["Z/2 x Z/2", "Z/4"]
assert all(nm == guess and br == 0 for _, nm, guess, br, _ in rows)    # squares against involutions
assert list(tally.values()) == [1, 3, 3, 1] and off == 0 and killed and two
assert [split[m][2] == split[m][4] for m in (4, 3, 2)] == [True] * 3 and len(cs) == 1
assert act == {1: ["Z/4 x Z/2", "Z/8"], 3: ["D4", "Q8"]}
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z/2 by Z/2: cochains 16, cocycles 4, coboundaries 2, classes 2
by rank over F2: 4 - rank d2 2 - rank d1 1 = dimension 1, so 2 classes
class f(1,1) = 0: group Z/2 x Z/2, complements 2
class f(1,1) = 1: group Z/4, complements 0
the f(1,1) = 1 group is the 4-clock, (a, g) read as 2a + g: yes; lifts of odd: 1 + 1 = 2, 3 + 3 = 2
V by Z/2: cochains 65536, cocycles 32, coboundaries 4, classes 8
by rank over F2: 16 - rank d2 11 - rank d1 2 = dimension 3, so 8 classes
squares of lifts of a, b, a+b = (0, 0, 0): (Z/2)^3, 7 of order 2; read from the squares (Z/2)^3; broken triples 0
squares of lifts of a, b, a+b = (0, 0, 1): D4, 5 of order 2; read from the squares D4; broken triples 0
squares of lifts of a, b, a+b = (0, 1, 0): D4, 5 of order 2; read from the squares D4; broken triples 0
squares of lifts of a, b, a+b = (0, 1, 1): Z/4 x Z/2, 3 of order 2; read from the squares Z/4 x Z/2; broken triples 0
squares of lifts of a, b, a+b = (1, 0, 0): D4, 5 of order 2; read from the squares D4; broken triples 0
squares of lifts of a, b, a+b = (1, 0, 1): Z/4 x Z/2, 3 of order 2; read from the squares Z/4 x Z/2; broken triples 0
squares of lifts of a, b, a+b = (1, 1, 0): Z/4 x Z/2, 3 of order 2; read from the squares Z/4 x Z/2; broken triples 0
squares of lifts of a, b, a+b = (1, 1, 1): Q8, 1 of order 2; read from the squares Q8; broken triples 0
by type: (Z/2)^3 1, Z/4 x Z/2 3, D4 3, Q8 1
equivalences within a class: [4], between classes: 0
V: dF = |G| f = 0 mod 2, so F(g) = sum of f(g, k) over k is a 1-cocycle, for all 32 cocycles: yes
tile D4, Z/4 by Z/2, flip negates: Z1 4, B1 2, H1 2; complements 4, classes under A 2
S3, Z/3 by Z/2, flip negates: Z1 3, B1 3, H1 1; complements 3, classes under A 1
Z/2 x Z/2, no action: Z1 2, B1 1, H1 2; complements 2, classes under A 2
Z/3 by Z/2, flip negates: cocycles 3, coboundaries 3, classes 1, rank dimension 0; 2f = dF for all: yes
Z/4 by Z/2, no action: Z/4 x Z/2 and Z/8; flip negates: D4 and Q8
pg: every lift of the glide, moved by a lattice shift, squares to a shift (x, 0) with x in [-5, -3, -1, 1, 3, 5, 7]
mistake, f = 1 only at (a, b), not a cocycle: broken triples 80 of 512
mistake, counting cocycles 32 or groups 4 instead of classes 8
mistake, Schur-Zassenhaus with orders 2 and 2: the 4-clock has 0 complements
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Group extensions and second cohomology -- the same check as the Python, in Rust.  No crates.
// G is a multiplication table on 0..n-1 (0 is the identity), A is the clock Z/m, g acts on A by u[g].
// Classes are counted by listing every cochain, again by rank mod p, and their groups named by products.
type T = Vec<Vec<usize>>;

fn tuples(m: i64, len: usize) -> Vec<Vec<i64>> {          // all words of length len over 0..m, in order
    (0..len).fold(vec![vec![]], |out: Vec<Vec<i64>>, _| out.iter()
        .flat_map(|w| (0..m).map(move |x| [w.clone(), vec![x]].concat())).collect())
}

fn d1(g: &T, m: i64, u: &[i64], c: &[i64]) -> Vec<i64> {   // (dc)(g, h) = c(g) + g.c(h) - c(gh)
    let n = g.len();
    (0..n * n).map(|i| { let (a, b) = (i / n, i % n); (c[a] + u[a] * c[b] - c[g[a][b]]).rem_euclid(m) }).collect()
}

fn d2(g: &T, m: i64, u: &[i64], f: &[i64]) -> Vec<i64> {   // (df)(g, h, k): zero for a 2-cocycle
    let n = g.len();
    (0..n * n * n).map(|i| { let (a, b, k) = (i / (n * n), i / n % n, i % n);
        (u[a] * f[b * n + k] - f[g[a][b] * n + k] + f[a * n + g[b][k]] - f[a * n + b]).rem_euclid(m) }).collect()
}
fn uniq<X: Ord>(mut v: Vec<X>) -> Vec<X> { v.sort(); v.dedup(); v }
struct Coh { zf: Vec<Vec<i64>>, b2: Vec<Vec<i64>>, classes: Vec<Vec<i64>>, z1: usize, b1: usize }
fn cohomology(g: &T, m: i64, u: &[i64]) -> Coh {           // road one: list every cochain
    let n = g.len();
    let c1 = tuples(m, n);
    let b2 = uniq(c1.iter().map(|c| d1(g, m, u, c)).collect());
    let zf: Vec<Vec<i64>> = tuples(m, n * n).into_iter().filter(|f| d2(g, m, u, f).iter().all(|&x| x == 0)).collect();
    let classes = uniq(zf.iter().map(|f| b2.iter()
        .map(|b| f.iter().zip(b).map(|(x, y)| (x + y) % m).collect::<Vec<i64>>()).min().unwrap()).collect());
    let z1 = c1.iter().filter(|c| d1(g, m, u, c).iter().all(|&x| x == 0)).count();
    let b1 = uniq((0..m).map(|a| (0..n).map(|x| (u[x] * a - a).rem_euclid(m)).collect::<Vec<i64>>()).collect());
    Coh { zf, b2, classes, z1, b1: b1.len() }
}
fn modpow(b: i64, e: i64, p: i64) -> i64 { (0..e).fold(1, |acc, _| acc * b % p) }
fn rank(mut rows: Vec<Vec<i64>>, p: i64) -> usize {       // Gaussian elimination mod a prime p
    let mut r = 0;
    for col in 0..rows[0].len() {
        if let Some(piv) = (r..rows.len()).find(|&i| rows[i][col] != 0) {
            rows.swap(r, piv);
            let inv = modpow(rows[r][col], p - 2, p);
            rows[r] = rows[r].iter().map(|x| x * inv % p).collect();
            for i in (0..rows.len()).filter(|&i| i != r) {
                let t = rows[i][col];
                rows[i] = rows[i].iter().zip(&rows[r]).map(|(x, y)| (x - t * y).rem_euclid(p)).collect();
            }
            r += 1;
        }
    }
    r
}

fn dim_h2(g: &T, p: i64, u: &[i64]) -> (usize, usize, usize) {   // road two: dim C2 - rank d2 - rank d1
    let n = g.len();
    let unit = |k: usize, i: usize| (0..k).map(|j| (j == i) as i64).collect::<Vec<i64>>();
    let r1 = rank((0..n).map(|i| d1(g, p, u, &unit(n, i))).collect(), p);
    let r2 = rank((0..n * n).map(|i| d2(g, p, u, &unit(n * n, i))).collect(), p);
    (n * n - r2 - r1, r2, r1)
}

fn ext(g: &T, m: i64, u: &[i64], f: &[i64]) -> T {        // E_f: the pair (a, g) stored as a*n + g
    let (n, mu) = (g.len(), m as usize);
    (0..mu * n).map(|x| (0..mu * n).map(|y| (((x / n) as i64 + u[x % n] * (y / n) as i64 + f[(x % n) * n + y % n])
        .rem_euclid(m) as usize) * n + g[x % n][y % n]).collect()).collect()
}
fn ident(e: &T) -> usize { (0..e.len()).find(|&x| (0..e.len()).all(|y| e[x][y] == y)).unwrap() }
fn broken(e: &T) -> usize {                                // triples where (xy)z differs from x(yz)
    let r = e.len();
    (0..r * r * r).filter(|i| { let (x, y, z) = (i / (r * r), i / r % r, i % r); e[e[x][y]][z] != e[x][e[y][z]] }).count()
}

fn name(e: &T) -> &'static str {                           // by size, commuting, involution count
    let (r, id) = (e.len(), ident(e));
    let ab = (0..r).all(|x| (0..r).all(|y| e[x][y] == e[y][x]));
    let inv = (0..r).filter(|&x| x != id && e[x][x] == id).count();
    match (r, ab, inv) {
        (4, true, 1) => "Z/4", (4, true, 3) => "Z/2 x Z/2", (6, false, 3) => "S3", (8, true, 7) => "(Z/2)^3",
        (8, true, 3) => "Z/4 x Z/2", (8, true, 1) => "Z/8", (8, false, 5) => "D4", (8, false, 1) => "Q8",
        _ => panic!("unnamed group"),
    }
}

fn complements(e: &T, n: usize) -> (usize, usize) {        // subgroups of size n meeting A in e only
    let (big, id) = (e.len(), ident(e));
    let inv: Vec<usize> = (0..big).map(|x| (0..big).find(|&y| e[x][y] == id).unwrap()).collect();
    let found: Vec<Vec<usize>> = (0..1usize << big).map(|mk| (0..big).filter(|x| mk >> x & 1 == 1).collect::<Vec<usize>>())
        .filter(|s| s.len() == n && s.contains(&id) && s.iter().filter(|&&x| x % n == 0).count() == 1
            && s.iter().all(|&x| s.iter().all(|&y| s.contains(&e[x][y])))).collect();
    let orbits = uniq(found.iter().map(|s| (0..big).step_by(n)
        .map(|t| uniq(s.iter().map(|&x| e[e[t][x]][inv[t]]).collect())).min().unwrap()).collect());
    (found.len(), orbits.len())
}

fn equivalences(e1: &T, e2: &T, n: usize, m: i64) -> usize {   // maps (a, g) -> (a + c(g), g) that respect products
    let phi = |c: &[i64], x: usize| (((x / n) as i64 + c[x % n]) % m) as usize * n + x % n;
    let sz = e1.len();
    tuples(m, n).iter().filter(|c| (0..sz).all(|x| (0..sz).all(|y| phi(c, e1[x][y]) == e2[phi(c, x)][phi(c, y)]))).count()
}
fn sum_f(f: &[i64], n: usize) -> Vec<i64> { (0..n).map(|x| (0..n).map(|k| f[x * n + k]).sum()).collect() }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let z2: T = vec![vec![0, 1], vec![1, 0]];               // the 2-clock
    let v: T = (0..4).map(|g| (0..4).map(|h| g ^ h).collect()).collect();   // Z/2 x Z/2: 0, a, b, a+b
    let (t1, t4) = (vec![1i64, 1], vec![1i64; 4]);
    let h = cohomology(&z2, 2, &t1);                         // 1. the 2-clock under the 4-clock
    let (dim, r2, r1) = dim_h2(&z2, 2, &t1);
    println!("Z/2 by Z/2: cochains 16, cocycles {}, coboundaries {}, classes {}", h.zf.len(), h.b2.len(), h.classes.len());
    println!("by rank over F2: 4 - rank d2 {} - rank d1 {} = dimension {}, so {} classes", r2, r1, dim, 1 << dim);
    for f in &h.classes {
        let e = ext(&z2, 2, &t1, f);
        println!("class f(1,1) = {}: group {}, complements {}", f[3], name(&e), complements(&e, 2).0);
    }
    let e4 = ext(&z2, 2, &t1, &h.classes[1]);
    let carry = (0..4).all(|x| (0..4).all(|y| e4[x][y] == (x + y) % 4));
    println!("the f(1,1) = 1 group is the 4-clock, (a, g) read as 2a + g: {}; lifts of odd: 1 + 1 = {}, 3 + 3 = {}", yn(carry), e4[1][1], e4[3][3]);
    let hv = cohomology(&v, 2, &t4);                         // 2. central extensions of V by Z/2
    let dv = dim_h2(&v, 2, &t4);
    println!("V by Z/2: cochains 65536, cocycles {}, coboundaries {}, classes {}", hv.zf.len(), hv.b2.len(), hv.classes.len());
    println!("by rank over F2: 16 - rank d2 {} - rank d1 {} = dimension {}, so {} classes", dv.1, dv.2, dv.0, 1 << dv.0);
    let ev: Vec<T> = hv.classes.iter().map(|f| ext(&v, 2, &t4, f)).collect();
    let mut rows: Vec<((usize, usize, usize), &str, &str, usize, usize)> = vec![];
    for e in &ev {
        let q: Vec<usize> = [1, 2, 3].iter().map(|&g| (e[g][g] / 4 + 2 - ident(e) / 4) % 2).collect();
        let s = q[0] + q[1] + q[2];
        let guess = if s == 0 { "(Z/2)^3" } else if q[2] == (q[0] + q[1]) % 2 { "Z/4 x Z/2" } else if s == 1 { "D4" } else { "Q8" };
        rows.push(((q[0], q[1], q[2]), name(e), guess, broken(e), (0..8).filter(|&x| e[x][x] == ident(e)).count() - 1));
    }
    rows.sort();
    for (q, nm, guess, br, iv) in &rows { println!("squares of lifts of a, b, a+b = ({}, {}, {}): {}, {} of order 2; read from the squares {}; broken triples {}", q.0, q.1, q.2, nm, iv, guess, br) }
    let kinds = ["(Z/2)^3", "Z/4 x Z/2", "D4", "Q8"];
    let tally: Vec<usize> = kinds.iter().map(|k| rows.iter().filter(|r| r.1 == *k).count()).collect();
    println!("by type: {}", kinds.iter().zip(&tally).map(|(k, c)| format!("{} {}", k, c)).collect::<Vec<_>>().join(", "));
    let eqv: Vec<Vec<usize>> = ev.iter().map(|e1| ev.iter().map(|e2| equivalences(e1, e2, 4, 2)).collect()).collect();
    let off: usize = (0..8).map(|i| (0..8).filter(|&j| j != i).map(|j| eqv[i][j]).sum::<usize>()).sum();
    let diag = uniq((0..8).map(|i| eqv[i][i]).collect());
    println!("equivalences within a class: {:?}, between classes: {}", diag, off);
    let killed = hv.zf.iter().all(|f| f.iter().map(|x| 4 * x % 2).collect::<Vec<i64>>() == d1(&v, 2, &t4, &sum_f(f, 4)));
    println!("V: dF = |G| f = 0 mod 2, so F(g) = sum of f(g, k) over k is a 1-cocycle, for all {} cocycles: {}", hv.zf.len(), yn(killed));
    let mut split = vec![];                                  // 3. complements and H^1, split extensions
    for (label, m, u) in [("tile D4, Z/4 by Z/2, flip negates", 4i64, vec![1i64, 3]),
                          ("S3, Z/3 by Z/2, flip negates", 3, vec![1, 2]), ("Z/2 x Z/2, no action", 2, vec![1, 1])] {
        let hc = cohomology(&z2, m, &u);
        let (cn, co) = complements(&ext(&z2, m, &u, &[0; 4]), 2);
        println!("{}: Z1 {}, B1 {}, H1 {}; complements {}, classes under A {}", label, hc.z1, hc.b1, hc.z1 / hc.b1, cn, co);
        split.push((hc.z1 / hc.b1, co));
    }
    let hs = cohomology(&z2, 3, &[1, 2]);                    // 4. Schur-Zassenhaus: orders 2 and 3
    let two = hs.zf.iter().all(|f| f.iter().map(|x| 2 * x % 3).collect::<Vec<i64>>() == d1(&z2, 3, &[1, 2], &sum_f(f, 2)));
    println!("Z/3 by Z/2, flip negates: cocycles {}, coboundaries {}, classes {}, rank dimension {}; 2f = dF for all: {}",
             hs.zf.len(), hs.b2.len(), hs.classes.len(), dim_h2(&z2, 3, &[1, 2]).0, yn(two));
    let act = |u: [i64; 2]| cohomology(&z2, 4, &u).classes.iter().map(|f| name(&ext(&z2, 4, &u, f))).collect::<Vec<_>>();
    let (a1, a3) = (act([1, 1]), act([1, 3]));
    println!("Z/4 by Z/2, no action: {}; flip negates: {}", a1.join(" and "), a3.join(" and "));
    let sq = |t: (i64, i64), p: (i64, i64)| (p.0 + 1 + 2 * t.0, -p.1 + 2 * t.1);   // 5. pg, half-units: glide (x + 1/2, -y) moved by t
    let pg = uniq((-3..4i64).flat_map(|a| (-3..4i64).map(move |b| (a, b))).map(|t| sq(t, sq(t, (0, 0)))).collect());
    println!("pg: every lift of the glide, moved by a lattice shift, squares to a shift (x, 0) with x in {:?}", pg.iter().map(|p| p.0 / 2).collect::<Vec<i64>>());
    let bad: Vec<i64> = (0..16).map(|i| (i == 6) as i64).collect();   // 6. what breaks: f = 1 at (a, b) only
    println!("mistake, f = 1 only at (a, b), not a cocycle: broken triples {} of 512", broken(&ext(&v, 2, &t4, &bad)));
    println!("mistake, counting cocycles {} or groups {} instead of classes {}", hv.zf.len(), kinds.len(), hv.classes.len());
    println!("mistake, Schur-Zassenhaus with orders 2 and 2: the 4-clock has {} complements", complements(&e4, 2).0);
    assert!(h.classes.len() == 1 << dim && dim == 1 && hv.classes.len() == 1 << dv.0 && dv.0 == 3);   // brute force against rank
    assert!(carry && h.classes.iter().map(|f| name(&ext(&z2, 2, &t1, f))).collect::<Vec<_>>() == ["Z/2 x Z/2", "Z/4"]);
    assert!(rows.iter().all(|r| r.1 == r.2 && r.3 == 0));    // squares against involutions
    assert!(tally == [1, 3, 3, 1] && off == 0 && killed && two);
    assert!(split.iter().all(|(h1, co)| h1 == co) && hs.classes.len() == 1);
    assert!(a1 == ["Z/4 x Z/2", "Z/8"] && a3 == ["D4", "Q8"]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z/2 by Z/2: cochains 16, cocycles 4, coboundaries 2, classes 2
by rank over F2: 4 - rank d2 2 - rank d1 1 = dimension 1, so 2 classes
class f(1,1) = 0: group Z/2 x Z/2, complements 2
class f(1,1) = 1: group Z/4, complements 0
the f(1,1) = 1 group is the 4-clock, (a, g) read as 2a + g: yes; lifts of odd: 1 + 1 = 2, 3 + 3 = 2
V by Z/2: cochains 65536, cocycles 32, coboundaries 4, classes 8
by rank over F2: 16 - rank d2 11 - rank d1 2 = dimension 3, so 8 classes
squares of lifts of a, b, a+b = (0, 0, 0): (Z/2)^3, 7 of order 2; read from the squares (Z/2)^3; broken triples 0
squares of lifts of a, b, a+b = (0, 0, 1): D4, 5 of order 2; read from the squares D4; broken triples 0
squares of lifts of a, b, a+b = (0, 1, 0): D4, 5 of order 2; read from the squares D4; broken triples 0
squares of lifts of a, b, a+b = (0, 1, 1): Z/4 x Z/2, 3 of order 2; read from the squares Z/4 x Z/2; broken triples 0
squares of lifts of a, b, a+b = (1, 0, 0): D4, 5 of order 2; read from the squares D4; broken triples 0
squares of lifts of a, b, a+b = (1, 0, 1): Z/4 x Z/2, 3 of order 2; read from the squares Z/4 x Z/2; broken triples 0
squares of lifts of a, b, a+b = (1, 1, 0): Z/4 x Z/2, 3 of order 2; read from the squares Z/4 x Z/2; broken triples 0
squares of lifts of a, b, a+b = (1, 1, 1): Q8, 1 of order 2; read from the squares Q8; broken triples 0
by type: (Z/2)^3 1, Z/4 x Z/2 3, D4 3, Q8 1
equivalences within a class: [4], between classes: 0
V: dF = |G| f = 0 mod 2, so F(g) = sum of f(g, k) over k is a 1-cocycle, for all 32 cocycles: yes
tile D4, Z/4 by Z/2, flip negates: Z1 4, B1 2, H1 2; complements 4, classes under A 2
S3, Z/3 by Z/2, flip negates: Z1 3, B1 3, H1 1; complements 3, classes under A 1
Z/2 x Z/2, no action: Z1 2, B1 1, H1 2; complements 2, classes under A 2
Z/3 by Z/2, flip negates: cocycles 3, coboundaries 3, classes 1, rank dimension 0; 2f = dF for all: yes
Z/4 by Z/2, no action: Z/4 x Z/2 and Z/8; flip negates: D4 and Q8
pg: every lift of the glide, moved by a lattice shift, squares to a shift (x, 0) with x in [-5, -3, -1, 1, 3, 5, 7]
mistake, f = 1 only at (a, b), not a cocycle: broken triples 80 of 512
mistake, counting cocycles 32 or groups 4 instead of classes 8
mistake, Schur-Zassenhaus with orders 2 and 2: the 4-clock has 0 complements
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the three theorems for any group G acting on an abelian group A, and checks the small counts by listing.

- Take an extension of G by A with the given action, and any section. Then its carry table is a 2-cocycle.
- Extensions up to equivalence match the members of $`H^2(G, A)`$ one for one. Each goes to the class of its carry table.
- An extension goes to the zero class exactly when it splits, that is, when some section multiplies with no carry.
- Take a split extension. Then its complements, up to conjugation by A, match the members of $`H^1(G, A)`$ one for one.
- Take a complement K that holds the pair $`(c(g), g)`$ over each g. Then c is a 1-cocycle, and K goes to its class.
- Take a finite group E and a normal subgroup N whose order shares no factor with the order of $`E/N`$. Then E has a complement to N.
- Suppose N is also abelian. Then any two complements to N are conjugate by a member of N.
- On the two 2-clocks, 4 of the 16 carry tables are cocycles and 2 come from relabelling, so there are 2 classes.
- Take the carry $`f(1,1) = 1`$. Then the pairs (a, g), read as 2a + g, add like the 4-clock.
- The 4-clock's only member of order 2 is 2, already inside, so it has no complement.
- The groups $`(\mathbb{Z}/2)^3`$, $`\mathbb{Z}/4 \times \mathbb{Z}/2`$, D4 and Q8 have 7, 3, 5 and 1 members of order 2.
- For the tile, $`Z^1`$ has 4 members and $`B^1`$ has 2. For S3, both have 3, so $`H^1`$ has 1.

The 8 classes over V, the groups they build, pg and the broken triples are left to the Python and Rust checks.

```lean
-- Group extensions: when A is abelian, equivalence classes of extensions of G by A with a given action match H^2(G, A) one for one, the zero class being the split ones, complements of a split extension up to conjugation by A match H^1(G, A), and Schur-Zassenhaus gives a complement for coprime orders.
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.GroupExtension.Basic
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.SpecificGroups.Quaternion

open groupCohomology Multiplicative

/-- An extension `1 → A → E → G → 1` of `G` by the abelian group `A` (written with `+`, so it
enters `GroupExtension` as `Multiplicative A`) whose conjugation action on `A` is the given action:
conjugating `a` by any `e` in `E` gives `p(e) • a`. -/
structure ExtensionWithAction (G A : Type) [Group G] [AddCommGroup A] [DistribMulAction G A] where
  /-- The middle group. -/
  E : Type
  [grp : Group E]
  /-- The short exact sequence `1 → A → E → G → 1`. -/
  S : GroupExtension (Multiplicative A) E G
  /-- `g • a = s(g) a s(g)⁻¹` for every lift `s(g)` of `g`. -/
  conj_eq : ∀ (e : E) (a : A), S.inl (ofAdd (S.rightHom e • a)) = e * S.inl (ofAdd a) * e⁻¹

attribute [instance] ExtensionWithAction.grp

variable {G A : Type} [Group G] [AddCommGroup A] [DistribMulAction G A]

/-- Equivalence of extensions: an isomorphism `E → E'` that is the identity on `A` and on `G`. -/
def ExtensionWithAction.equivalent (X Y : ExtensionWithAction G A) : Prop :=
  Nonempty (X.S.Equiv Y.S)

/-! Helpers: the carry table of a section, change of section, the twisted product `A × G`, and
the cocycle of a complement. -/

namespace ExtensionWithAction

section Basic

variable (X : ExtensionWithAction G A)

theorem inl_add (a b : A) :
    X.S.inl (ofAdd (a + b)) = X.S.inl (ofAdd a) * X.S.inl (ofAdd b) := by
  rw [ofAdd_add, map_mul]

theorem inl_neg (a : A) : X.S.inl (ofAdd (-a)) = (X.S.inl (ofAdd a))⁻¹ := by
  rw [ofAdd_neg, map_inv]

theorem inl_zero : X.S.inl (ofAdd (0 : A)) = 1 := by
  rw [ofAdd_zero, map_one]

theorem inl_sub (a b : A) :
    X.S.inl (ofAdd (a - b)) = X.S.inl (ofAdd a) * (X.S.inl (ofAdd b))⁻¹ := by
  rw [sub_eq_add_neg, inl_add, inl_neg]

theorem inl_inj {a b : A} : X.S.inl (ofAdd a) = X.S.inl (ofAdd b) ↔ a = b :=
  X.S.inl_injective.eq_iff.trans ofAdd.injective.eq_iff

theorem exists_inl {e : X.E} (h : X.S.rightHom e = 1) : ∃ a : A, X.S.inl (ofAdd a) = e := by
  have : e ∈ X.S.rightHom.ker := h
  rw [← X.S.range_inl_eq_ker_rightHom] at this
  obtain ⟨a, ha⟩ := this
  exact ⟨toAdd a, ha⟩

theorem exists_decomp (s : X.S.Section) (e : X.E) :
    ∃ a : A, X.S.inl (ofAdd a) * s (X.S.rightHom e) = e := by
  obtain ⟨a, ha⟩ := X.exists_inl (e := e * (s (X.S.rightHom e))⁻¹) (by simp)
  exact ⟨a, by rw [ha, inv_mul_cancel_right]⟩

theorem inl_smul_section (s : X.S.Section) (g : G) (b : A) :
    X.S.inl (ofAdd (g • b)) = s g * X.S.inl (ofAdd b) * (s g)⁻¹ := by
  rw [← X.conj_eq, GroupExtension.Section.rightHom_section]

/-- `f` is the carry table of the section `s`. -/
def IsCarry (s : X.S.Section) (f : G × G → A) : Prop :=
  ∀ g h : G, X.S.inl (ofAdd (f (g, h))) = s g * s h * (s (g * h))⁻¹

theorem isCocycle_of_isCarry {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) :
    IsCocycle₂ f := by
  unfold IsCarry at hf
  intro g h j
  rw [add_comm (f (g * h, j)), ← X.inl_inj, X.inl_add, X.inl_add, X.inl_smul_section s]
  simp only [hf]
  rw [mul_assoc g h j]
  group

theorem section_one {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) :
    s 1 = X.S.inl (ofAdd (f (1, 1))) := by
  rw [hf 1 1, mul_one (1 : G), mul_inv_cancel_right]

theorem mul_formula {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) (a b : A) (g h : G) :
    X.S.inl (ofAdd a) * s g * (X.S.inl (ofAdd b) * s h) =
      X.S.inl (ofAdd (a + g • b + f (g, h))) * s (g * h) := by
  rw [X.inl_add, X.inl_add, X.inl_smul_section s, hf]
  group

/-- The carry table of a section, read off through `inl`. -/
noncomputable def carry (s : X.S.Section) (p : G × G) : A :=
  Classical.choose (X.exists_inl (e := s p.1 * s p.2 * (s (p.1 * p.2))⁻¹) (by simp))

theorem isCarry_carry (s : X.S.Section) : X.IsCarry s (X.carry s) := fun g h =>
  Classical.choose_spec (X.exists_inl (e := s g * s h * (s (g * h))⁻¹) (by simp))

/-- The section `g ↦ c(g) s(g)`. -/
def shiftSection (s : X.S.Section) (c : G → A) : X.S.Section :=
  ⟨fun g => X.S.inl (ofAdd (c g)) * s g, fun g => by simp⟩

theorem shiftSection_apply (s : X.S.Section) (c : G → A) (g : G) :
    X.shiftSection s c g = X.S.inl (ofAdd (c g)) * s g := rfl

theorem isCarry_shift {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) (c : G → A) :
    X.IsCarry (X.shiftSection s c) (fun p => f p + (p.1 • c p.2 - c (p.1 * p.2) + c p.1)) := by
  intro g h
  have e : f (g, h) + (g • c h - c (g * h) + c g) = c g + g • c h + f (g, h) - c (g * h) := by
    abel
  try dsimp only
  rw [e, X.inl_sub, X.inl_add, X.inl_add, X.inl_smul_section s, hf, X.shiftSection_apply,
    X.shiftSection_apply, X.shiftSection_apply]
  group

theorem exists_shift (s s' : X.S.Section) :
    ∃ c : G → A, ∀ g, s' g = X.S.inl (ofAdd (c g)) * s g := by
  choose c hc using fun g => X.exists_inl (e := s' g * (s g)⁻¹) (by simp)
  exact ⟨c, fun g => by rw [hc, inv_mul_cancel_right]⟩

theorem carry_diff {s s' : X.S.Section} {f f' : G × G → A} (hf : X.IsCarry s f)
    (hf' : X.IsCarry s' f') :
    ∃ c : G → A, ∀ g h, f' (g, h) = f (g, h) + (g • c h - c (g * h) + c g) := by
  obtain ⟨c, hc⟩ := X.exists_shift s s'
  have hs : s' = X.shiftSection s c := DFunLike.coe_injective (funext hc)
  subst hs
  exact ⟨c, fun g h => X.inl_inj.mp ((hf' g h).trans (X.isCarry_shift hf c g h).symm)⟩

theorem H2π_eq_of_isCarry {s s' : X.S.Section} {f f' : G × G → A} (hf : X.IsCarry s f)
    (hf' : X.IsCarry s' f') :
    H2π (Rep.ofDistribMulAction ℤ G A) (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry hf)) =
      H2π (Rep.ofDistribMulAction ℤ G A) (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry hf')) := by
  obtain ⟨c, hc⟩ := X.carry_diff hf hf'
  rw [H2π_eq_iff]
  have hb : IsCoboundary₂ (f - f') := ⟨-c, fun g h => by
    simp only [Pi.sub_apply, Pi.neg_apply, hc, smul_neg]
    abel⟩
  exact (coboundariesOfIsCoboundary₂ (k := ℤ) hb).2

/-- The class in `H²(G, A)` of an extension, from an arbitrary section. -/
noncomputable def cls : H2 (Rep.ofDistribMulAction ℤ G A) :=
  H2π _ (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry (X.isCarry_carry X.S.surjInvRightHom)))

theorem cls_eq {s : X.S.Section} {f : G × G → A} (hf : X.IsCarry s f) :
    X.cls = H2π _ (cocyclesOfIsCocycle₂ (X.isCocycle_of_isCarry hf)) :=
  X.H2π_eq_of_isCarry (X.isCarry_carry _) hf

/-- The coordinate `a` of `e = a s(g)`. -/
noncomputable def coord (s : X.S.Section) (e : X.E) : A :=
  Classical.choose (X.exists_decomp s e)

theorem coord_spec (s : X.S.Section) (e : X.E) :
    X.S.inl (ofAdd (X.coord s e)) * s (X.S.rightHom e) = e :=
  Classical.choose_spec (X.exists_decomp s e)

theorem coord_eq {s : X.S.Section} {e : X.E} {a : A} {g : G}
    (h : X.S.inl (ofAdd a) * s g = e) : X.coord s e = a ∧ X.S.rightHom e = g := by
  have hg : X.S.rightHom e = g := by rw [← h]; simp
  refine ⟨X.inl_inj.mp (mul_right_cancel (b := s g) ?_), hg⟩
  rw [h, ← hg, X.coord_spec]

#print axioms inl_add
#print axioms inl_neg
#print axioms inl_zero
#print axioms inl_sub
#print axioms inl_inj
#print axioms exists_inl
#print axioms exists_decomp
#print axioms inl_smul_section
#print axioms isCocycle_of_isCarry
#print axioms section_one
#print axioms mul_formula
#print axioms isCarry_carry
#print axioms shiftSection_apply
#print axioms isCarry_shift
#print axioms exists_shift
#print axioms carry_diff
#print axioms H2π_eq_of_isCarry
#print axioms cls_eq
#print axioms coord_spec
#print axioms coord_eq

end Basic

theorem isCarry_equiv {X Y : ExtensionWithAction G A} (φ : X.S.Equiv Y.S) {s : X.S.Section}
    {f : G × G → A} (hf : X.IsCarry s f) :
    Y.IsCarry ⟨fun g => φ (s g), fun g => by simp⟩ f := by
  intro g h
  change Y.S.inl (ofAdd (f (g, h))) = φ (s g) * φ (s h) * (φ (s (g * h)))⁻¹
  rw [← map_mul, ← map_inv, ← map_mul, ← hf, GroupExtension.Equiv.map_inl]

theorem cls_resp {X Y : ExtensionWithAction G A} (h : X.equivalent Y) : X.cls = Y.cls := by
  obtain ⟨φ⟩ := h
  rw [Y.cls_eq (isCarry_equiv φ (X.isCarry_carry X.S.surjInvRightHom))]
  rfl

theorem equivalent_of_isCarry {X Y : ExtensionWithAction G A} {s : X.S.Section}
    {t : Y.S.Section} {f : G × G → A} (hs : X.IsCarry s f) (ht : Y.IsCarry t f) :
    X.equivalent Y := by
  let φ : X.E →* Y.E :=
    MonoidHom.mk' (fun e => Y.S.inl (ofAdd (X.coord s e)) * t (X.S.rightHom e)) (by
      intro e₁ e₂
      have h := X.mul_formula hs (X.coord s e₁) (X.coord s e₂) (X.S.rightHom e₁)
        (X.S.rightHom e₂)
      rw [X.coord_spec, X.coord_spec] at h
      obtain ⟨h1, h2⟩ := X.coord_eq h.symm
      rw [h1, h2, Y.mul_formula ht])
  refine ⟨GroupExtension.Equiv.ofMonoidHom φ ?_ ?_⟩
  · refine MonoidHom.ext fun x => ?_
    have hx : X.S.inl (ofAdd (toAdd x - f (1, 1))) * s 1 = X.S.inl x := by
      rw [X.section_one hs, ← X.inl_add, sub_add_cancel]
      rfl
    obtain ⟨h1, h2⟩ := X.coord_eq hx
    simp only [MonoidHom.comp_apply, φ, MonoidHom.mk'_apply]
    rw [h1, h2, Y.section_one ht, ← Y.inl_add, sub_add_cancel]
    rfl
  · refine MonoidHom.ext fun e => ?_
    simp [φ]

theorem equivalent_of_cls_eq {X Y : ExtensionWithAction G A} (h : X.cls = Y.cls) :
    X.equivalent Y := by
  rw [cls, cls, H2π_eq_iff] at h
  obtain ⟨x, hx⟩ := isCoboundary₂_of_mem_coboundaries₂ _ h
  have hY' := Y.isCarry_shift (Y.isCarry_carry Y.S.surjInvRightHom) x
  have hfun : (fun p : G × G => Y.carry Y.S.surjInvRightHom p +
      (p.1 • x p.2 - x (p.1 * p.2) + x p.1)) = X.carry X.S.surjInvRightHom := by
    funext ⟨g, k⟩
    have := hx g k
    change _ = X.carry X.S.surjInvRightHom (g, k) - Y.carry Y.S.surjInvRightHom (g, k) at this
    dsimp only
    rw [this]
    abel
  rw [hfun] at hY'
  exact equivalent_of_isCarry (X.isCarry_carry X.S.surjInvRightHom) hY'

theorem cls_eq_zero_of_splitting (X : ExtensionWithAction G A) (σ : X.S.Splitting) :
    X.cls = 0 := by
  have hσ : X.IsCarry σ.toSection 0 := by
    intro g h
    change X.S.inl (ofAdd 0) = σ g * σ h * (σ (g * h))⁻¹
    rw [X.inl_zero, map_mul, mul_inv_cancel]
  rw [X.cls_eq hσ, H2π_eq_zero_iff]
  exact (coboundaries₂ _).zero_mem

theorem splitting_of_cls_eq_zero (X : ExtensionWithAction G A) (h : X.cls = 0) :
    Nonempty X.S.Splitting := by
  rw [cls, H2π_eq_zero_iff] at h
  obtain ⟨x, hx⟩ := isCoboundary₂_of_mem_coboundaries₂ _ h
  have h' := X.isCarry_shift (X.isCarry_carry X.S.surjInvRightHom) (fun g => -x g)
  have hmul : ∀ g k, X.shiftSection X.S.surjInvRightHom (fun g => -x g) (g * k) =
      X.shiftSection X.S.surjInvRightHom (fun g => -x g) g *
        X.shiftSection X.S.surjInvRightHom (fun g => -x g) k := by
    intro g k
    have e := h' g k
    have h0 : X.carry X.S.surjInvRightHom (g, k) + (g • -x k - -x (g * k) + -x g) = 0 := by
      have := hx g k
      change _ = X.carry X.S.surjInvRightHom (g, k) at this
      rw [← this, smul_neg]
      abel
    dsimp only at e
    rw [h0, X.inl_zero] at e
    exact (mul_inv_eq_one.mp e.symm).symm
  exact ⟨⟨MonoidHom.mk' _ hmul,
    (X.shiftSection X.S.surjInvRightHom (fun g => -x g)).rightInverse_rightHom⟩⟩

#print axioms isCarry_equiv
#print axioms cls_resp
#print axioms equivalent_of_isCarry
#print axioms equivalent_of_cls_eq
#print axioms cls_eq_zero_of_splitting
#print axioms splitting_of_cls_eq_zero

end ExtensionWithAction

/-- The group `A × G` with multiplication twisted by a 2-cocycle `f`. -/
@[ext]
structure Tw (f : G × G → A) (hf : IsCocycle₂ f) : Type where
  /-- The `A` coordinate. -/
  a : A
  /-- The `G` coordinate. -/
  g : G

namespace Tw

variable {f : G × G → A} {hf : IsCocycle₂ f}

instance : Mul (Tw f hf) := ⟨fun x y => ⟨x.a + x.g • y.a + f (x.g, y.g), x.g * y.g⟩⟩
instance : One (Tw f hf) := ⟨⟨-f (1, 1), 1⟩⟩
instance : Inv (Tw f hf) := ⟨fun x => ⟨-f (1, 1) - x.g⁻¹ • x.a - f (x.g⁻¹, x.g), x.g⁻¹⟩⟩

theorem mul_a (x y : Tw f hf) : (x * y).a = x.a + x.g • y.a + f (x.g, y.g) := rfl
theorem mul_g (x y : Tw f hf) : (x * y).g = x.g * y.g := rfl
theorem one_a : (1 : Tw f hf).a = -f (1, 1) := rfl
theorem one_g : (1 : Tw f hf).g = 1 := rfl
theorem inv_a (x : Tw f hf) : x⁻¹.a = -f (1, 1) - x.g⁻¹ • x.a - f (x.g⁻¹, x.g) := rfl
theorem inv_g (x : Tw f hf) : x⁻¹.g = x.g⁻¹ := rfl

instance : Group (Tw f hf) := Group.ofLeftAxioms
  (fun x y z => by
    ext
    · simp only [mul_a, mul_g, smul_add, mul_smul]
      have := hf x.g y.g z.g
      calc _ = x.a + x.g • y.a + x.g • y.g • z.a + (f (x.g * y.g, z.g) + f (x.g, y.g)) := by abel
        _ = _ := by rw [this]; abel
    · simp only [mul_g, mul_assoc])
  (fun x => by
    ext
    · simp only [mul_a, one_a, one_g, one_smul, map_one_fst_of_isCocycle₂ hf]
      abel
    · simp only [mul_g, one_g, one_mul])
  (fun x => by
    ext
    · simp only [mul_a, inv_a, inv_g, one_a]
      abel
    · simp only [mul_g, inv_g, one_g, inv_mul_cancel])

/-- `A` inside the twisted product. -/
def inlHom : Multiplicative A →* Tw f hf where
  toFun x := ⟨toAdd x - f (1, 1), 1⟩
  map_one' := by
    ext
    · simp only [toAdd_one, zero_sub]; rfl
    · rfl
  map_mul' x y := by
    ext
    · simp only [toAdd_mul, mul_a, one_smul]
      rw [map_one_fst_of_isCocycle₂ hf]
      abel
    · simp only [mul_g, mul_one]

/-- The projection of the twisted product to `G`. -/
def rightHom : Tw f hf →* G where
  toFun x := x.g
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The twisted product as an extension. -/
def extension : GroupExtension (Multiplicative A) (Tw f hf) G where
  inl := inlHom
  rightHom := rightHom
  inl_injective x y h := by
    have := congrArg Tw.a h
    simp only [inlHom, MonoidHom.coe_mk, OneHom.coe_mk, sub_left_inj] at this
    exact toAdd.injective this
  range_inl_eq_ker_rightHom := by
    ext x
    simp only [MonoidHom.mem_range, MonoidHom.mem_ker]
    constructor
    · rintro ⟨y, rfl⟩
      rfl
    · intro hx
      refine ⟨ofAdd (x.a + f (1, 1)), ?_⟩
      ext
      · simp [inlHom]
      · exact hx.symm
  rightHom_surjective g := ⟨⟨0, g⟩, rfl⟩

#print axioms mul_a
#print axioms mul_g
#print axioms one_a
#print axioms one_g
#print axioms inv_a
#print axioms inv_g

end Tw

/-- The extension built from a 2-cocycle. -/
def ExtensionWithAction.ofCocycle {f : G × G → A} (hf : IsCocycle₂ f) :
    ExtensionWithAction G A where
  E := Tw f hf
  S := Tw.extension
  conj_eq e a := by
    rw [eq_mul_inv_iff_mul_eq]
    ext
    · change e.g • a - f (1, 1) + (1 : G) • e.a + f (1, e.g) = e.a + e.g • (a - f (1, 1)) + f (e.g, 1)
      rw [map_one_fst_of_isCocycle₂ hf e.g, map_one_snd_of_isCocycle₂ hf e.g, one_smul, smul_sub]
      abel
    · change (1 : G) * e.g = e.g * 1
      rw [one_mul, mul_one]

theorem ExtensionWithAction.isCarry_ofCocycle {f : G × G → A} (hf : IsCocycle₂ f) :
    (ExtensionWithAction.ofCocycle hf).IsCarry ⟨fun g => (⟨0, g⟩ : Tw f hf), fun _ => rfl⟩ f := by
  intro g h
  rw [eq_mul_inv_iff_mul_eq]
  apply Tw.ext
  · change f (g, h) - f (1, 1) + (1 : G) • (0 : A) + f (1, g * h) = 0 + g • (0 : A) + f (g, h)
    rw [map_one_fst_of_isCocycle₂ hf (g * h), smul_zero, smul_zero]
    abel
  · change (1 : G) * (g * h) = g * h
    rw [one_mul]

namespace ExtensionWithAction

section Complements

variable {X : ExtensionWithAction G A} (σ : X.S.Splitting)

theorem inl_smul_splitting (g : G) (b : A) :
    X.S.inl (ofAdd (g • b)) = σ g * X.S.inl (ofAdd b) * (σ g)⁻¹ := by
  rw [← X.conj_eq, GroupExtension.Splitting.rightHom_splitting]

theorem exists_decomp_splitting (e : X.E) :
    ∃ a : A, X.S.inl (ofAdd a) * σ (X.S.rightHom e) = e :=
  X.exists_decomp σ.toSection e

theorem compl_exists {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K) (g : G) :
    ∃ a : A, X.S.inl (ofAdd a) * σ g ∈ K := by
  obtain ⟨⟨⟨n, hn⟩, ⟨k, hk⟩⟩, h⟩ := hK.2 (σ g)
  rw [SetLike.mem_coe, MonoidHom.mem_range] at hn
  obtain ⟨b, rfl⟩ := hn
  dsimp only at h
  refine ⟨-toAdd b, ?_⟩
  rw [X.inl_neg, ofAdd_toAdd, ← h, inv_mul_cancel_left]
  exact hk

theorem compl_unique {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K) {g : G}
    {a b : A} (ha : X.S.inl (ofAdd a) * σ g ∈ K) (hb : X.S.inl (ofAdd b) * σ g ∈ K) : a = b := by
  have h1 : X.S.inl (ofAdd (a - b)) ∈ K := by
    have := K.mul_mem ha (K.inv_mem hb)
    rwa [mul_inv_rev, mul_assoc, mul_inv_cancel_left, ← X.inl_sub] at this
  have h2 : X.S.inl (ofAdd (a - b)) ∈ X.S.inl.range := ⟨_, rfl⟩
  have := Subgroup.disjoint_def.mp hK.disjoint h2 h1
  rwa [← X.inl_zero, X.inl_inj, sub_eq_zero] at this

/-- The cocycle of a complement: `c(g) σ(g)` is its member over `g`. -/
noncomputable def compCocycle {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K)
    (g : G) : A :=
  Classical.choose (compl_exists σ hK g)

theorem compCocycle_spec {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K)
    (g : G) : X.S.inl (ofAdd (compCocycle σ hK g)) * σ g ∈ K :=
  Classical.choose_spec (compl_exists σ hK g)

theorem compCocycle_eq {K : Subgroup X.E} (hK : Subgroup.IsComplement' X.S.inl.range K) {g : G}
    {a : A} (h : X.S.inl (ofAdd a) * σ g ∈ K) : compCocycle σ hK g = a :=
  compl_unique σ hK (compCocycle_spec σ hK g) h

theorem splitting_mul_formula (a b : A) (g h : G) :
    X.S.inl (ofAdd a) * σ g * (X.S.inl (ofAdd b) * σ h) =
      X.S.inl (ofAdd (a + g • b)) * σ (g * h) := by
  rw [X.inl_add, inl_smul_splitting σ, map_mul]
  group

theorem isCocycle_compCocycle {K : Subgroup X.E}
    (hK : Subgroup.IsComplement' X.S.inl.range K) : IsCocycle₁ (compCocycle σ hK) := by
  intro g h
  have := K.mul_mem (compCocycle_spec σ hK g) (compCocycle_spec σ hK h)
  rw [splitting_mul_formula] at this
  rw [compCocycle_eq σ hK this, add_comm]

theorem conj_elem (a c : A) (g : G) :
    (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom (X.S.inl (ofAdd c) * σ g) =
      X.S.inl (ofAdd (a + c - g • a)) * σ g := by
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  rw [X.inl_sub, X.inl_add, inl_smul_splitting σ]
  group

/-- The class in `H¹(G, A)` of a complement. -/
noncomputable def h1cls (K : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}) :
    H1 (Rep.ofDistribMulAction ℤ G A) :=
  H1π _ (cocyclesOfIsCocycle₁ (isCocycle_compCocycle σ K.2))

theorem compCocycle_map {K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}}
    (a : A) (h : K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom) (g : G) :
    compCocycle σ K'.2 g = a + compCocycle σ K.2 g - g • a := by
  apply compCocycle_eq
  rw [h, ← conj_elem]
  exact Subgroup.mem_map_of_mem _ (compCocycle_spec σ K.2 g)

theorem h1cls_resp {K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}}
    (h : ∃ a : A, K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom) :
    h1cls σ K = h1cls σ K' := by
  obtain ⟨a, ha⟩ := h
  rw [h1cls, h1cls, H1π_eq_iff]
  have hb : IsCoboundary₁ (compCocycle σ K.2 - compCocycle σ K'.2) := ⟨a, fun g => by
    rw [Pi.sub_apply, compCocycle_map σ a ha]
    abel⟩
  exact (coboundariesOfIsCoboundary₁ (k := ℤ) hb).2

theorem rel_of_h1cls_eq {K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}}
    (h : h1cls σ K = h1cls σ K') :
    ∃ a : A, K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom := by
  rw [h1cls, h1cls, H1π_eq_iff] at h
  obtain ⟨x, hx⟩ := isCoboundary₁_of_mem_coboundaries₁ _ h
  have hc : ∀ g, compCocycle σ K'.2 g = x + compCocycle σ K.2 g - g • x := by
    intro g
    have := hx g
    change _ = compCocycle σ K.2 g - compCocycle σ K'.2 g at this
    rw [show compCocycle σ K'.2 g = compCocycle σ K.2 g - (g • x - x) by rw [this]; abel]
    abel
  refine ⟨x, ?_⟩
  ext e
  rw [Subgroup.mem_map]
  constructor
  · intro he
    obtain ⟨b, hb⟩ := exists_decomp_splitting σ e
    have he' : X.S.inl (ofAdd b) * σ (X.S.rightHom e) ∈ K'.1 := by rw [hb]; exact he
    have hb' : compCocycle σ K'.2 (X.S.rightHom e) = b := compCocycle_eq σ K'.2 he'
    refine ⟨X.S.inl (ofAdd (compCocycle σ K.2 (X.S.rightHom e))) * σ (X.S.rightHom e),
      compCocycle_spec σ K.2 _, ?_⟩
    rw [conj_elem, ← hc, hb', hb]
  · rintro ⟨k, hk, rfl⟩
    obtain ⟨b, hb⟩ := exists_decomp_splitting σ k
    have hk' : X.S.inl (ofAdd b) * σ (X.S.rightHom k) ∈ K.1 := by rw [hb]; exact hk
    have hb' : compCocycle σ K.2 (X.S.rightHom k) = b := compCocycle_eq σ K.2 hk'
    rw [← hb, conj_elem, ← hb', ← hc]
    exact compCocycle_spec σ K'.2 _

/-- The complement `{c(g) σ(g)}` of a 1-cocycle `c`, as the range of a homomorphism. -/
def compOf {c : G → A} (hc : IsCocycle₁ c) : G →* X.E :=
  MonoidHom.mk' (fun g => X.S.inl (ofAdd (c g)) * σ g) (by
    intro g h
    rw [splitting_mul_formula, hc, add_comm])

theorem isComplement_compOf {c : G → A} (hc : IsCocycle₁ c) :
    Subgroup.IsComplement' X.S.inl.range (compOf σ hc).range := by
  refine Subgroup.isComplement'_of_disjoint_and_mul_eq_univ ?_ ?_
  · rw [Subgroup.disjoint_def]
    rintro e ⟨b, rfl⟩ ⟨g, hg⟩
    have h1 : g = 1 := by
      have := congrArg X.S.rightHom hg
      simpa [compOf] using this
    subst h1
    rw [← hg, map_one]
  · refine Set.eq_univ_of_forall fun e => ?_
    rw [Set.mem_mul]
    refine ⟨e * (compOf σ hc (X.S.rightHom e))⁻¹, ?_, compOf σ hc (X.S.rightHom e), ⟨_, rfl⟩,
      inv_mul_cancel_right _ _⟩
    rw [SetLike.mem_coe, X.S.range_inl_eq_ker_rightHom, MonoidHom.mem_ker]
    simp [compOf]

#print axioms ExtensionWithAction.isCarry_ofCocycle
#print axioms inl_smul_splitting
#print axioms exists_decomp_splitting
#print axioms compl_exists
#print axioms compl_unique
#print axioms compCocycle_spec
#print axioms compCocycle_eq
#print axioms splitting_mul_formula
#print axioms isCocycle_compCocycle
#print axioms conj_elem
#print axioms compCocycle_map
#print axioms h1cls_resp
#print axioms rel_of_h1cls_eq
#print axioms isComplement_compOf

end Complements

end ExtensionWithAction

/-- A complement of `N`, read as a class of transversals. -/
noncomputable def complClass {E : Type} [Group E] {N : Subgroup E} [IsMulCommutative N]
    [N.FiniteIndex] (L : Subgroup E) (hL : N.IsComplement' L) : N.QuotientDiff :=
  Quotient.mk'' ⟨(L : Set E), Subgroup.isComplement'_def.mp hL.symm⟩

theorem complClass_eq_stabilizer {E : Type} [Group E] [Finite E] {N : Subgroup E} [N.Normal]
    [IsMulCommutative N] (hN : Nat.Coprime (Nat.card N) N.index) (L : Subgroup E)
    (hL : N.IsComplement' L) : L = MulAction.stabilizer E (complClass L hL) := by
  have hle : L ≤ MulAction.stabilizer E (complClass L hL) := by
    intro k hk
    rw [MulAction.mem_stabilizer_iff]
    change Quotient.mk'' (MulOpposite.op k⁻¹ • _) = _
    congr 1
    apply Subtype.ext
    exact op_smul_coe_set (L.inv_mem hk)
  have hS := Subgroup.isComplement'_stabilizer_of_coprime (α := complClass L hL) hN
  apply Subgroup.eq_of_le_of_card_ge hle
  have h1 := hL.card_mul_card
  have h2 := hS.card_mul_card
  exact (Nat.eq_of_mul_eq_mul_left Nat.card_pos (h2.trans h1.symm)).le

#print axioms complClass_eq_stabilizer

/-- **H² classifies extensions.** Let `A` be abelian, with `G` acting on it. For an extension
`1 → A → E → G → 1` inducing that action, any section `s` gives a carry table `f` with
`s(g) s(h) = f(g, h) s(gh)`; that table is a 2-cocycle, and its class in `H²(G, A)` depends only on
the equivalence class of the extension. This gives a one-for-one match between equivalence classes
of extensions with this action and `H²(G, A)`, and the zero class is exactly the extensions that
split (the semidirect product `A ⋊ G`). -/
theorem h2_classifies_extensions :
    ∃ Φ : Quot (ExtensionWithAction.equivalent (G := G) (A := A)) ≃
        H2 (Rep.ofDistribMulAction ℤ G A),
      (∀ (X : ExtensionWithAction G A) (s : X.S.Section) (f : G × G → A),
        (∀ g h : G, X.S.inl (ofAdd (f (g, h))) = s g * s h * (s (g * h))⁻¹) →
          ∃ hf : IsCocycle₂ f, Φ (Quot.mk _ X) = H2π _ (cocyclesOfIsCocycle₂ hf)) ∧
      (∀ X : ExtensionWithAction G A, Φ (Quot.mk _ X) = 0 ↔ Nonempty X.S.Splitting) := by
  refine ⟨Equiv.ofBijective (Quot.lift ExtensionWithAction.cls
      (fun X Y h => ExtensionWithAction.cls_resp h)) ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨X⟩ ⟨Y⟩ h
    exact Quot.sound (ExtensionWithAction.equivalent_of_cls_eq h)
  · intro y
    induction y using H2_induction_on with
    | h x =>
      have hx := isCocycle₂_of_mem_cocycles₂ (k := ℤ) (A := A) x.1 x.2
      refine ⟨Quot.mk _ (ExtensionWithAction.ofCocycle hx), ?_⟩
      change (ExtensionWithAction.ofCocycle hx).cls = _
      rw [ExtensionWithAction.cls_eq _ (ExtensionWithAction.isCarry_ofCocycle hx)]
      rfl
  · intro X s f hf
    exact ⟨X.isCocycle_of_isCarry hf, X.cls_eq hf⟩
  · intro X
    change X.cls = 0 ↔ _
    exact ⟨X.splitting_of_cls_eq_zero, fun ⟨σ⟩ => X.cls_eq_zero_of_splitting σ⟩

/-- **H¹ classifies complements in a split extension.** If the extension splits with splitting
`σ`, every complement `K` of `A` holds exactly one element `c(g) σ(g)` over each `g`; that `c` is a
1-cocycle (`c(gh) = c(g) + g • c(h)`), and its class in `H¹(G, A)` matches the complements up to
conjugation by members of `A`, one for one. -/
theorem h1_classifies_complements (X : ExtensionWithAction G A) (σ : X.S.Splitting) :
    ∃ Ψ : Quot (fun K K' : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K} =>
          ∃ a : A, K'.1 = K.1.map (MulAut.conj (X.S.inl (ofAdd a))).toMonoidHom) ≃
        H1 (Rep.ofDistribMulAction ℤ G A),
      ∀ (K : {K : Subgroup X.E // Subgroup.IsComplement' X.S.inl.range K}) (c : G → A),
        (∀ g : G, X.S.inl (ofAdd (c g)) * σ g ∈ K.1) →
          ∃ hc : IsCocycle₁ c, Ψ (Quot.mk _ K) = H1π _ (cocyclesOfIsCocycle₁ hc) := by
  refine ⟨Equiv.ofBijective (Quot.lift (ExtensionWithAction.h1cls σ)
      (fun K K' h => ExtensionWithAction.h1cls_resp σ h)) ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨K⟩ ⟨K'⟩ h
    exact Quot.sound (ExtensionWithAction.rel_of_h1cls_eq σ h)
  · intro y
    induction y using H1_induction_on with
    | h x =>
      have hx := isCocycle₁_of_mem_cocycles₁ (k := ℤ) (A := A) x.1 x.2
      refine ⟨Quot.mk _ ⟨_, ExtensionWithAction.isComplement_compOf σ hx⟩, ?_⟩
      change ExtensionWithAction.h1cls σ ⟨_, ExtensionWithAction.isComplement_compOf σ hx⟩ = _
      have hc : ExtensionWithAction.compCocycle σ
          (ExtensionWithAction.isComplement_compOf σ hx) = x.1 :=
        funext fun g => ExtensionWithAction.compCocycle_eq σ _ ⟨g, rfl⟩
      rw [ExtensionWithAction.h1cls]
      congr 1
      ext g
      exact congrFun hc g
  · intro K c hc
    have : c = ExtensionWithAction.compCocycle σ K.2 :=
      funext fun g => (ExtensionWithAction.compCocycle_eq σ K.2 (hc g)).symm
    subst this
    exact ⟨ExtensionWithAction.isCocycle_compCocycle σ K.2, rfl⟩

/-- **Schur–Zassenhaus.** If a finite group `E` has a normal subgroup `N` whose order shares no
factor with the order of `E/N`, then `N` has a complement. When `N` is abelian (the case the card
proves by averaging), all complements are conjugate by members of `N`. -/
theorem schur_zassenhaus {E : Type} [Group E] [Finite E] (N : Subgroup E) [N.Normal]
    (hN : Nat.Coprime (Nat.card N) N.index) :
    (∃ K : Subgroup E, N.IsComplement' K) ∧
      (IsMulCommutative N → ∀ K K' : Subgroup E, N.IsComplement' K → N.IsComplement' K' →
        ∃ n ∈ N, K' = K.map (MulAut.conj n).toMonoidHom) := by
  refine ⟨Subgroup.exists_right_complement'_of_coprime hN, ?_⟩
  intro hcomm K K' hK hK'
  obtain ⟨n, hn⟩ := Subgroup.exists_smul_eq hN (complClass K hK) (complClass K' hK')
  refine ⟨n, n.2, ?_⟩
  rw [complClass_eq_stabilizer hN K' hK', complClass_eq_stabilizer hN K hK, ← hn]
  exact MulAction.stabilizer_smul_eq_stabilizer_map_conj (n : E) _

/-! Worked numbers from the card. -/

-- Z/2 by Z/2, trivial action: of the 16 carry tables, 4 are 2-cocycles ...
example : (Finset.univ.filter (fun f : ZMod 2 × ZMod 2 → ZMod 2 =>
    ∀ g h k : ZMod 2, f (h, k) - f (g + h, k) + f (g, h + k) - f (g, h) = 0)).card = 4 := by
  decide

-- ... and 2 are coboundaries δc, so H^2 has 4 / 2 = 2 classes.
example : (Finset.univ.image (fun c : ZMod 2 → ZMod 2 =>
    fun p : ZMod 2 × ZMod 2 => c p.1 + c p.2 - c (p.1 + p.2))).card = 2 := by
  decide

-- The carry f(1,1) = 1 builds the 4-clock: the pair (a, g) read as 2a + g multiplies like Z/4.
example : ∀ a g b h : ZMod 2,
    ((2 * (a + b + (if g = 1 ∧ h = 1 then 1 else 0)).val + (g + h).val : ℕ) : ZMod 4) =
      ((2 * a.val + g.val : ℕ) : ZMod 4) + ((2 * b.val + h.val : ℕ) : ZMod 4) := by
  decide

-- On the 4-clock both lifts of odd carry: 1 + 1 = 2 and 3 + 3 = 2; the only member of order 2
-- is 2, already inside, so there is no complement.
example : (1 + 1 : ZMod 4) = 2 ∧ (3 + 3 : ZMod 4) = 2 := by decide
example : ∀ x : ZMod 4, x ≠ 0 → x + x = 0 → x = 2 := by decide

-- The four groups built over V: members of order 2 are 7, 3, 5 and 1.
example : (Finset.univ.filter (fun x : ZMod 2 × ZMod 2 × ZMod 2 => x ≠ 0 ∧ x + x = 0)).card = 7 := by
  decide
example : (Finset.univ.filter (fun x : ZMod 4 × ZMod 2 => x ≠ 0 ∧ x + x = 0)).card = 3 := by
  decide
example : (Finset.univ.filter (fun x : DihedralGroup 4 => x ≠ 1 ∧ x * x = 1)).card = 5 := by
  decide
example : (Finset.univ.filter (fun x : QuaternionGroup 2 => x ≠ 1 ∧ x * x = 1)).card = 1 := by
  decide

-- The tile D4 = Z/4 ⋊ Z/2, flip negates: Z^1 has 4 members, B^1 has 2, so H^1 has 2.
example : (Finset.univ.filter (fun c : ZMod 2 → ZMod 4 =>
    ∀ g h : ZMod 2, c (g + h) = c g + (if g = 1 then -c h else c h))).card = 4 := by
  decide
example : (Finset.univ.image (fun a : ZMod 4 =>
    fun g : ZMod 2 => (if g = 1 then -a else a) - a)).card = 2 := by
  decide

-- S3 = Z/3 ⋊ Z/2, flip negates: Z^1 and B^1 both have 3 members, so H^1 = 0.
example : (Finset.univ.filter (fun c : ZMod 2 → ZMod 3 =>
    ∀ g h : ZMod 2, c (g + h) = c g + (if g = 1 then -c h else c h))).card = 3 := by
  decide
example : (Finset.univ.image (fun a : ZMod 3 =>
    fun g : ZMod 2 => (if g = 1 then -a else a) - a)).card = 3 := by
  decide

#print axioms h2_classifies_extensions
#print axioms h1_classifies_complements
#print axioms schur_zassenhaus
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'ExtensionWithAction.inl_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.inl_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.inl_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.inl_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.inl_inj' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.exists_inl' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.exists_decomp' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.inl_smul_section' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.isCocycle_of_isCarry' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.section_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.mul_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.isCarry_carry' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.shiftSection_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.isCarry_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.exists_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.carry_diff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.H2π_eq_of_isCarry' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.cls_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.coord_spec' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.coord_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.isCarry_equiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.cls_resp' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.equivalent_of_isCarry' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.equivalent_of_cls_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.cls_eq_zero_of_splitting' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.splitting_of_cls_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Tw.mul_a' does not depend on any axioms
'Tw.mul_g' does not depend on any axioms
'Tw.one_a' depends on axioms: [propext]
'Tw.one_g' depends on axioms: [propext]
'Tw.inv_a' depends on axioms: [propext]
'Tw.inv_g' depends on axioms: [propext]
'ExtensionWithAction.isCarry_ofCocycle' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.inl_smul_splitting' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.exists_decomp_splitting' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.compl_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.compl_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.compCocycle_spec' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.compCocycle_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.splitting_mul_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.isCocycle_compCocycle' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.conj_elem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.compCocycle_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.h1cls_resp' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.rel_of_h1cls_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'ExtensionWithAction.isComplement_compOf' depends on axioms: [propext, Classical.choice, Quot.sound]
'complClass_eq_stabilizer' depends on axioms: [propext, Classical.choice, Quot.sound]
'h2_classifies_extensions' depends on axioms: [propext, Classical.choice, Quot.sound]
'h1_classifies_complements' depends on axioms: [propext, Classical.choice, Quot.sound]
'schur_zassenhaus' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. None of these stops an assert; read the changed line of output.
> - **Guess first: is a carry at (a, b) and (b, a) a cocycle?** In section 6, change the `bad` line to `bad = [0] * 6 + [1, 0, 0] + [1] + [0] * 6`. No: 96 of 512 triples break, more than the 80 of the single carry.
> - **Guess first: is "the a-bit of g times the b-bit of h" a cocycle?** Change the `bad` line to `bad = [0] * 6 + [1, 1] + [0] * 6 + [1, 1]`, which puts 1 at (a, b), (a, a+b), (a+b, b) and (a+b, a+b). Yes: 0 broken triples. Only the lift of a + b squares to the nonzero member, so by the table in Worked numbers the group is D4.
> - **Guess first: how many complements does the 6-clock have?** In section 3, change the S3 line's action `[1, 2]` to `[1, 1]`. The extension is now the 6-clock: $`Z^1`$, $`B^1`$ and $`H^1`$ each have 1 member, and there is exactly 1 complement, $`\{0, 3\}`$.

---

## The usual mistake

> [!warning]
> **Counting groups instead of extension classes.** $`H^2`$ counts extensions up to equivalence, which fixes A and G member by member. The 8 central extensions of V by $`\mathbb{Z}/2`$ build only 4 different groups: D4 appears 3 times and $`\mathbb{Z}/4 \times \mathbb{Z}/2`$ appears 3 times. To count groups, merge classes that a relabelling of A or G carries to each other.
>
> - **Counting carry tables.** V has 32 cocycles but 8 classes: each class holds 4 tables, one per change of section.
> - **Forgetting the action.** The 4-clock under a 2-clock gives $`\mathbb{Z}/4 \times \mathbb{Z}/2`$ and $`\mathbb{Z}/8`$ with no action, D4 and Q8 when the top negates.
> - **Expecting a split whenever the pieces are small.** The 4-clock has 0 complements to $`\{0, 2\}`$. Schur–Zassenhaus needs orders with no common factor, and 2 and 2 share one.
> - **Counting all complements as $`H^1`$.** The tile has 4 complements but $`H^1`$ has 2 members: $`H^1`$ counts complements up to conjugation by A.

---

## Where you meet it in real life

- **Crystals.** The symmetries of a crystal contain its lattice of translations L, an abelian normal subgroup. The quotient is the **point group** P: the turns and mirrors left when translations are ignored. So the crystal's symmetry group is an extension of P by L, with P turning the lattice vectors. The split ones are the symmorphic groups; a nonzero class forces screw axes or glide reflections. The wallpaper group pg is the plane example, the two-dimensional version of the footprint trail on [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): a glide reflection, done twice, is a shift by (1, 0). Moving the glide by any lattice shift gives another lift, and its square is a shift by $`(1 + 2u, 0)`$, with u the shift's first coordinate. That is always odd, never 0, so no lift is a plain mirror and the class is not zero; the code prints the square for every shift with coordinates from −3 to 3 ([Symmetry](../../05-Geometry%20and%20trig/06-Beyond%20Euclid/04-symmetry-and-tilings.md)).
- **Carries in arithmetic.** Adding numbers in binary, the carry bit is the cocycle $`f(1,1) = 1`$. The 4-clock is two binary digits with the carry kept, and longer binary counters stack the same carry one digit at a time.
- **Spin in quantum mechanics.** The half-turns about three perpendicular axes form V. Lifted to the turns that act on electron spin, each squares to −1, the nonzero member of A. That is the Q8 class: the quaternions $`\pm 1, \pm i, \pm j, \pm k`$.
- **Sorting finite groups.** [Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md) breaks a group into simple pieces, but $`\mathbb{Z}/8`$, the tile and Q8 all share the pieces 2, 2, 2. Rebuilding a group from its pieces is one extension at a time, and $`H^2`$ counts each step's choices when the piece below is abelian.

> **Say it back**
> An extension builds a group E from an abelian normal subgroup A and the quotient G. Choose one lift of each member of G; the lifts multiply up to a carry in A, and associativity makes that carry table a 2-cocycle. Changing the lifts adds a coboundary, so each extension has one class in $`H^2(G, A)`$, every class builds an extension, and the zero class is the semidirect product. In the split case, complements up to conjugation by A are counted by $`H^1`$. When the orders of A and G share no factor, both groups vanish, so every extension splits and all complements are conjugate: the Schur–Zassenhaus theorem.

---

## What this builds on

- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): cochains, the coboundary and $`H^n(G, A)`$ from the bar resolution, which this card reads in degrees 1 and 2.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): $`\mathrm{Ext}^1`$ classifying module extensions, the abelian case of this card's count.
- [Semidirect products](../../03-Algebra/08-Groups/12-semidirect-products.md): the split extension, whose rule is this card's rule with no carry; it left open the 2-clock inside the 4-clock.
- [Normal subgroups and quotient groups](../../03-Algebra/08-Groups/06-normal-subgroups-and-quotient-groups.md): the subgroup A and the quotient $`G = E/A`$.
- [Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md): the simple pieces that extensions glue back together.

## Where this goes next

- [Group homology and the Schur multiplier](13-group-homology-and-the-schur-multiplier.md): the next card; the largest central extension of a group, and $`H^2`$ with coefficients in the circle, which governs projective representations such as spin.
- [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): the cohomology of E computed from that of A and G, with the extension class appearing as a differential.
- [Rotation group](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/04-rotations-so3-and-quaternions.md): the turns of space and the quaternions, where the Q8 class lives inside a continuous group.
- [Lie's theorems](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/11-lies-theorems-and-covering-groups.md): covering groups, the continuous version of central extensions.
- [Hall subgroups and Schur-Zassenhaus](../../21-Algebraic%20and%20analytic%20number%20theory/10-Finite%20and%20Abelian%20Groups%20in%20Depth/02-hall-subgroups-and-schur-zassenhaus.md): Schur–Zassenhaus in full, including the case where the normal subgroup is not abelian.
- [Lie algebra cohomology](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/04-lie-algebra-cohomology-and-whitehead-lemmas.md): H^1 counts derivations that are not brackets, H^2 counts central extensions, and over the complex numbers both vanish for a semisimple algebra.
- [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md): algebras that become matrix rings over a larger field, multiplied by tensor product, with Br(R) = Z/2 and Br(F_q) = 0.
- [Skew group rings and crossed products](../13-Ring%20Constructions/03-skew-group-rings-and-crossed-products.md): let a group act on a ring and multiply g r = g(r) g, so that a Galois extension L/K with group G gives the full matrix ring M_n(K).

Open: when A is not abelian, there is no single action and no $`H^2`$ to count with. How are those extensions classified?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Brown, Kenneth S. *Cohomology of Groups*. Graduate Texts in Mathematics 87, Springer, 1982. [doi:10.1007/978-1-4684-9327-6](https://doi.org/10.1007/978-1-4684-9327-6). Chapter IV, "Low-Dimensional Cohomology and Group Extensions": the cocycle of an extension and the classification by $`H^2`$.
- Robinson, Derek J. S. *A Course in the Theory of Groups*, 2nd ed. Graduate Texts in Mathematics 80, Springer, 1996. [doi:10.1007/978-1-4419-8594-1](https://doi.org/10.1007/978-1-4419-8594-1). Chapter 11, "The Theory of Group Extensions", and chapter 9, which proves the Schur–Zassenhaus theorem.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge Studies in Advanced Mathematics 38, Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 6, "Group Homology and Cohomology": crossed homomorphisms and $`H^1`$, factor sets and $`H^2`$, as Ext over the group ring.
