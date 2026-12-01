# Enriched categories: arrows replaced by objects of a monoidal category, so that a metric space is a category

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Enriched categories

---

## General Overview

Three towns sit on a small road map. A direct road joins A and B, 5 km long. Another joins B and C, 3 km. A winding road joins A and C directly, 10 km.

The quickest way from A to C is not the direct road. Going through B costs 5 + 3 = 8 km. So the true distance from A to C is 8 km, and any honest distance table must obey one rule: going through a third town never beats going direct. That rule is the triangle inequality, $`d(A, C) \le d(A, B) + d(B, C)`$, where $`d`$ means distance.

In an ordinary category ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)), two objects have a set of arrows between them, and arrows that meet end to end compose. An **enriched category** replaces each set of arrows with an object of another category, called the base. The base must be monoidal: it has a way to combine two of its objects into one. With distances as the base, "from A to B" is one number, 5 km, and composing becomes the triangle inequality.

So a metric space is a category over a different base, and so are orders. The shortest-route table is the **free** enriched category on the roads: the one the roads generate. It comes out of one matrix product, with min in place of sum and + in place of times.

**An enriched category keeps the shape of a category but replaces each set of arrows with an object of a monoidal base V: over truth values it is an order, over distances under + it is a metric space in Lawvere's wider sense, and the free one on a road map is its shortest-route table, found by min-plus matrix powers.**

**What kind of fact this is:** "enriched category" is a definition. Four theorems are proved on this card in Why it works: preorders, Lawvere metric spaces and Ab-enriched categories are the enriched categories over three bases (a Lawvere metric space need not be symmetric and may have distance 0 between different points or distance $`\infty`$; every ordinary metric space is one); and the shortest-route table is the free enriched category on the roads, reached by the square of the road table. The enriched Yoneda lemma is stated with a source and checked on the three towns, not proved.

### The picture: three towns, three roads

```mermaid
flowchart LR
    A(("A")) ---|"5 km"| B(("B"))
    B ---|"3 km"| C(("C"))
    A ---|"10 km, winding"| C
```

Schematic: the drawing is not to scale. No flat map has straight roads of 5, 3 and 10 km on a triangle, because 5 + 3 is less than 10.

---

## The formula

Notation first, in words. A **monoidal category** $`\mathcal{V}`$ is a category with a way to put two objects side by side, $`\otimes`$ ("tensor"), and a unit object $`I`$ that changes nothing ([Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md)). This card introduces the **hom-object** $`\mathcal{C}(a, b)`$: the object of $`\mathcal{V}`$ that stands where the set of arrows from $`a`$ to $`b`$ used to be.

A category $`\mathcal{C}`$ **enriched over** $`\mathcal{V}`$, or a $`\mathcal{V}`$-category, has:

1. **Objects** $`a, b, c, \dots`$, as before.
2. **A hom-object** $`\mathcal{C}(a, b)`$ in $`\mathcal{V}`$ for every pair.
3. **A composition arrow** in $`\mathcal{V}`$ for every triple, the one formula of this card:

```math
\circ_{a,b,c} : \mathcal{C}(b, c) \otimes \mathcal{C}(a, b) \longrightarrow \mathcal{C}(a, c)
```

4. **An identity arrow** $`j_a : I \to \mathcal{C}(a, a)`$ for every object.
5. **Two laws**: composing three in either bracketing agrees, and composing with an identity changes nothing. They are drawn as commuting diagrams in $`\mathcal{V}`$, the old associativity and identity laws.

**Read it aloud:** "from b to c" beside "from a to b" leads, inside the base, to "from a to c".

In the towns the base is $`[0, \infty]`$: the distances from 0 up to and including infinity. There is an arrow $`s \to t`$ in this base exactly when $`s \ge t`$, so an arrow is a fact, not a thing. The tensor is $`+`$ and the unit is $`0`$. Then the composition arrow exists exactly when

```math
d(b, c) + d(a, b) \ge d(a, c)
```

**Read it aloud:** the route through b is never shorter than the distance straight from a to c. With $`a, b, c`$ = A, B, C it reads $`3 + 5 \ge 8`$. The identity arrow $`0 \to d(a, a)`$ says $`0 \ge d(a, a)`$: every town is 0 km from itself.

To build the table from the roads, write the road lengths as a matrix $`W`$, with $`w(a, b)`$ the direct road, $`\infty`$ where there is none, and 0 on the diagonal for staying put. Compose two tables by the **min-plus product**:

```math
(X \odot Y)(a, c) = \min_{b} \big( X(a, b) + Y(b, c) \big)
```

**Read it aloud:** to go from a to c in two hops, try every stopover b, add the two legs, keep the smallest. For the towns, $`(W \odot W)(A, C) = \min(0 + 10,\ 5 + 3,\ 10 + 0) = 8`$.

This product is the composition formula above, written for whole tables. "Try every b" is the join of $`\mathcal{V}`$ (its way of combining alternatives) and "add the legs" is its tensor. A table $`X`$ with zeros on the diagonal obeys composition exactly when $`X \odot X = X`$: the stopover $`b = a`$ gives $`X(a, c)`$ itself, so the product never exceeds $`X`$, and the triangle inequality says it never falls below.

| Base $`\mathcal{V}`$ | Hom-object | Tensor $`\otimes`$, unit $`I`$ | Join of alternatives | A $`\mathcal{V}`$-category is |
| --- | --- | --- | --- | --- |
| sets | a set of arrows | pairs, a one-point set | disjoint union | an ordinary category |
| truth values $`\{\mathrm{false}, \mathrm{true}\}`$ | "is a before b?" | and ($`\wedge`$), true | or | a preorder |
| $`[0, \infty]`$, arrow when $`s \ge t`$ | a distance | $`+`$, 0 | min | a metric space, in Lawvere's sense |
| abelian groups, $`\mathbf{Ab}`$ | a group of arrows | tensor product, $`\mathbb{Z}`$ | sum | a category whose arrows add |
| categories, $`\mathbf{Cat}`$ | a category of arrows | product, the one-arrow category | — | a 2-category |

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{V}`$, $`\otimes`$, $`I`$ | the base monoidal category, its tensor and unit | $`[0, \infty]`$, $`+`$, $`0`$ | — |
| $`\mathcal{C}`$, $`\mathcal{D}`$; $`a, b, c`$; $`x`$, $`x_i`$ | enriched categories and their objects; any town, the towns along a route | the three towns A, B, C | — |
| $`\mathcal{C}(a, b)`$ | hom-object: what stands between $`a`$ and $`b`$ | $`\mathcal{C}(A, C) = 8`$ km | — |
| $`\circ_{a,b,c}`$; $`j_a`$ | the composition arrow and the identity arrow $`I \to \mathcal{C}(a, a)`$, both inside $`\mathcal{V}`$ | $`3 + 5 \ge 8`$; $`0 \ge d(A, A)`$ | — |
| $`d(a, b)`$; $`D`$; $`E`$ | distance from $`a`$ to $`b`$, one way; the shortest-route table; any table compatible with the roads | $`d(A, B) = 5`$; row A of $`D`$ is 0, 5, 8; 7,648 integer $`E`$ | a longer leg can lengthen routes through it |
| $`w(a, b)`$, $`W`$; $`n`$ | the direct road and the road table, $`\infty`$ where no road; the number of towns | $`w(A, C) = 10`$; $`n = 3`$ | pushing $`w(A, C)`$ above 8 changes nothing; below 8 it wins |
| $`s \ge t`$; $`s \mathbin{\dot-} t`$ | an arrow $`s \to t`$ in the base $`[0, \infty]`$; subtraction cut at 0, $`\max(s - t, 0)`$ | $`8 \ge 8`$; $`8 \mathbin{\dot-} 10 = 0`$ | — |
| $`\odot`$, $`\min`$; $`X`$, $`Y`$ | min-plus product: best stopover, legs added; any two tables | $`(W \odot W)(A, C) = 8`$ | — |
| $`W^{\odot k}`$; $`k`$ | $`k`$-th min-plus power: shortest routes of at most $`k`$ roads | $`W^{\odot 2} = W^{\odot 3}`$ | more roads per route, never longer |
| $`\wedge`$, true, false | "and", and the two truth values | 2 divides 4, and 4 divides 12 | — |
| $`F`$; $`f`$, $`g`$, $`h`$ | a $`\mathcal{V}`$-functor; arrows that can be added | "distance from A"; 2 × 2 matrices over $`\mathbb{F}_2`$ | — |
| $`\mathbf{Ab}`$, $`\mathbf{Cat}`$; $`\mathbb{Z}`$, $`\mathbb{F}_2`$ | the bases of abelian groups and of categories; the integers, the two-element field | 16 matrices, 4,096 triples | — |

### When it holds

- **The base must be monoidal.** Composition needs $`\otimes`$ to put two hom-objects side by side.
- **The road table needs zeros on the diagonal.** The zeros are the identities: "stay put, cost 0". Without them $`(W \odot W)(A, B)`$ is 13, by A–C–B, not 5.
- **Distances must not go below 0.** The base is $`[0, \infty]`$. A road of −3 km makes the loop B–C–B pay, and the powers never settle: the negative loop of [Bellman-Ford](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/06-bellman-ford-and-arbitrage.md).
- **Arrows must add in a way composition respects.** Over $`\mathbf{Ab}`$ composition must be bilinear; an addition bolted onto functions on $`\{0, 1\}`$ fails on 32 of 64 triples.
- **Symmetry is not required.** Lawvere's metric spaces allow $`d(a, b) \ne d(b, a)`$, as on a hill, and $`d(a, b) = 0`$ for $`a \ne b`$: wider than [Metric space](../../17-Topology/01-Metric%20Spaces/01-metric-spaces.md).

---

## Why it works

### Step 0: when the base is an order, the laws are free

The key idea: in an ordered base such as truth values or $`[0, \infty]`$, there is at most one arrow between two objects. So every diagram commutes and the two laws hold automatically. An enriched category over an order is just a table of values obeying two inequalities, composition and identity.

### Step 1: over truth values, an enriched category is a preorder

Take $`\mathcal{V}`$ = $`\{\mathrm{false}, \mathrm{true}\}`$, with one arrow false → true, tensor "and", unit true. Write $`\mathcal{C}(a, b) = \mathrm{true}`$ as "a comes before b".

- Composition $`\mathcal{C}(b, c) \wedge \mathcal{C}(a, b) \to \mathcal{C}(a, c)`$ exists exactly when "b before c and a before b" forces "a before c". That is transitivity.
- Identity $`\mathrm{true} \to \mathcal{C}(a, a)`$ says every $`a`$ comes before itself. That is reflexivity.

Reflexive and transitive is a preorder; add antisymmetry and it is an order of [Orders](../../01-Foundations/08-Relations%20and%20Functions/07-partial-and-total-orders.md). The code checks "divides" on the six divisors of 12: 0 transitivity failures out of 216 triples.

The free one works here too. Start from the 7 Hasse-diagram edges plus the diagonal, 13 true entries. Powers with "or" for min and "and" for $`+`$ give 17 entries, then 18, which is exactly "divides". This is the reflexive-transitive closure, the same table Warshall's algorithm builds.

### Step 2: over distances, an enriched category is a Lawvere metric space

Over $`[0, \infty]`$, composition gives $`d(a, c) \le d(a, b) + d(b, c)`$, the triangle inequality, and identity gives $`d(a, a) = 0`$, only half of the rule that distance 0 means the same point. Lawvere (1973) kept only these two. He dropped symmetry, allowed $`d(a, b) = 0`$ for $`a \ne b`$, and allowed $`\infty`$. So every ordinary metric space is a $`[0, \infty]`$-category, but not the other way round. The shortest-route table $`D`$ passes both on all 27 triples. The raw road table $`W`$ fails on 2: A, B, C gives $`10 > 5 + 3`$, and C, B, A gives the same reversed. So $`W`$ is not an enriched category.

### Step 3: the shortest-route table is the free enriched category on the roads

Call a table $`E`$ **compatible** with the roads when it is a $`\mathcal{V}`$-category with $`E(a, b) \le w(a, b)`$ for every road. Each road gives an arrow $`w(a, b) \to E(a, b)`$ in the base, so the roads map into $`E`$. **Free** means: the largest compatible table, the one every other compatible table lies below. The shortest-route table $`D`$ is that table.

- $`D`$ is compatible. A road is a route, so $`D \le W`$. Joining a shortest route from $`a`$ to $`b`$ with one from $`b`$ to $`c`$ gives a route from $`a`$ to $`c`$, so $`D`$ obeys the triangle inequality.
- Every compatible $`E`$ lies below $`D`$. Along any route $`a = x_0, x_1, \dots, x_k = c`$, the triangle inequality and $`E \le W`$ give $`E(a, c) \le \sum E(x_i, x_{i+1}) \le \sum w(x_i, x_{i+1})`$. Take the shortest route.

The code searches every integer table with zero diagonal and $`0 \le E \le W`$: 7,648 are compatible, all lie below $`D`$, and $`D`$ is one of them.

<details>
<summary>Detailed proof: the min-plus power holds the shortest routes</summary>

Claim: $`W^{\odot k}(a, c)`$ is the length of the shortest route from $`a`$ to $`c`$ using at most $`k`$ roads.

For $`k = 1`$, $`W(a, c)`$ is the direct road, or 0 when $`a = c`$ (the empty route). Suppose the claim holds for $`k`$. Then

$`\displaystyle W^{\odot (k+1)}(a, c) = \min_b \big( W^{\odot k}(a, b) + W(b, c) \big)`$

A route of at most $`k + 1`$ roads is a route of at most $`k`$ roads to some last stop $`b`$, then one road or a stay-put step from $`b`$ to $`c`$. The zero diagonal covers the stay-put case, $`b = c`$. So the minimum on the right ranges over exactly these routes.

With no negative roads, a shortest route never visits a town twice: cutting out a loop cannot lengthen it. So it uses at most $`n - 1`$ roads, and $`W^{\odot (n-1)} = D`$. Every later power equals $`D`$, because longer routes only add loops.

</details>

### Step 4: squaring the road table finds every distance

For three towns, $`n - 1 = 2`$, so the square is the answer and a further power changes nothing. The method is repeated squaring: $`W, W^{\odot 2}, W^{\odot 4}, \dots`$ until the power reaches $`n - 1`$: about $`\log_2 n`$ products of $`n^3`$ steps each.

Two other roads agree. Listing every route from A to C gives A–C, 10, and A–B–C, 8. [Bellman-Ford](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/06-bellman-ford-and-arbitrage.md) from A, with $`n - 1 = 2`$ rounds of relaxing every road, gives 0, 5, 8. Bellman-Ford's relax step, $`d(v) \leftarrow \min(d(v), d(u) + w(u, v))`$, is one row of the min-plus product.

### Step 5: over abelian groups, arrows add and composition is bilinear

Take $`\mathcal{V} = \mathbf{Ab}`$, abelian groups with the tensor product. A map out of a tensor product of groups is exactly a map that is additive in each slot separately, called **bilinear**. So the composition arrow says:

```math
h \circ (f + g) = h \circ f + h \circ g, \qquad (f + g) \circ h = f \circ h + g \circ h
```

**Read it aloud:** composing distributes over adding arrows, on either side.

The identity $`\mathbb{Z} \to \mathcal{C}(a, a)`$ picks out $`\mathrm{id}_a`$. An $`\mathbf{Ab}`$-category is also called preadditive. Add a zero object and direct sums and it is the additive category of [Abelian categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/01-abelian-categories.md).

The shelf's house example is one. Vector spaces over $`\mathbb{F}_2`$, the two-element field where 1 + 1 = 0, have arrows that are matrices, and matrices add entry by entry. On the 16 matrices of size 2 × 2, composition is bilinear on all 4,096 triples. Matrix product has the same shape as the min-plus product, with the + and × of $`\mathbb{F}_2`$ in place of min and +.

### Step 6: functors and Yoneda carry over

A $`\mathcal{V}`$-**functor** $`F : \mathcal{C} \to \mathcal{D}`$ sends objects to objects with an arrow $`\mathcal{C}(a, b) \to \mathcal{D}(Fa, Fb)`$ in $`\mathcal{V}`$, respecting composition and identities. Between metric spaces this says $`d(Fa, Fb) \le d(a, b)`$: the map never stretches a distance.

The base $`[0, \infty]`$ is a $`\mathcal{V}`$-category itself, with distance $`t \mathbin{\dot-} s`$ from $`s`$ to $`t`$. "Distance from A", the map $`b \mapsto d(A, b)`$, is a $`\mathcal{V}`$-functor into it. The condition $`d(A, c) \mathbin{\dot-} d(A, b) \le d(b, c)`$ is the triangle inequality, and it holds on all 9 pairs.

The **enriched Yoneda lemma** (Kelly, chapters 1 and 2), stated and not proved here, says an object is known by its hom-objects. Write $`\mathcal{C}(a, -)`$ for the functor $`x \mapsto \mathcal{C}(a, x)`$, the dash marking the empty slot. The lemma says the $`\mathcal{V}`$-natural transformations from $`\mathcal{C}(a, -)`$ to any $`\mathcal{V}`$-functor $`F`$ form an object of $`\mathcal{V}`$ isomorphic to $`F(a)`$ ([Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md) proves the set version). For metric spaces, with $`F = \mathcal{C}(b, -)`$, it gives a formula:

```math
d(b, a) = \max_{x} \big( d(b, x) \mathbin{\dot-} d(a, x) \big)
```

**Read it aloud:** the distance from b to a is the most by which b is farther than a from some town. Taking $`x = a`$ gives at least $`d(b, a)`$; the triangle inequality caps every other term. On the three towns it holds on all 9 pairs.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| road table $`W`$, row A | stay, to B, to C | 0, 5, 10 |
| $`(W \odot W)(A, B)`$ | $`\min(0 + 5,\ 5 + 0,\ 10 + 3)`$ | 5 |
| $`(W \odot W)(B, C)`$ | $`\min(5 + 10,\ 0 + 3,\ 3 + 0)`$ | 3 |
| $`(W \odot W)(A, C)`$ | $`\min(0 + 10,\ 5 + 3,\ 10 + 0)`$ | 8 |
| square, all rows | A: 0, 5, 8; B: 5, 0, 3; C: 8, 3, 0 | $`D`$ |
| cube, $`(A, C)`$ | $`\min(0 + 10,\ 5 + 3,\ 8 + 0)`$ | 8, unchanged |
| triangle check on $`D`$ | $`8 \le 5 + 3`$, and so on over all 27 triples | 0 failures |
| **distance from A to C** | the free enriched category on the roads | **8 km** |

The 10 km road is still on the map, but it no longer counts: in the enriched category the answer is 8 km, and every other distance table that respects the roads and the triangle rule gives at most 8.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Stop at the road table $`W`$ | $`d(A, C) = 10`$, not 8 | $`W`$ fails the triangle inequality on 2 triples, so it is not an enriched category |
| Ordinary matrix product, sum of products | $`(A, C)`$ = 15 | the join and tensor of numbers under $`+`$ and $`\times`$, not of distances |
| No stay-put zeros on the diagonal | $`(A, B)`$ = 13, $`(A, A)`$ = 10 | no identities, so only routes of exactly two roads count |
| A B–C road of −3 | $`(A, C)`$ at powers 2 to 5: 2, 2, −4, −4 | outside $`[0, \infty]`$; the loop B–C–B pays, so no power is final |
| Functions on $`\{0, 1\}`$, added mod 2 | 32 of 64 triples fail bilinearity | composing after a non-linear function does not respect the addition |

The code prints all five, and a sixth, max in place of min, used under The usual mistake.

---

## Code, from first principles, and it actually runs

The code writes one composition function, "join over b of X(a, b) tensor Y(b, c)", and feeds it two bases, min and + for distances and or and and for truth values, then the sum and times mod 2 of $`\mathbb{F}_2`$ for its matrices. It takes three roads to the distance 8: the min-plus square, a list of every route, and Bellman-Ford. It checks the laws, searches every integer table below the roads to confirm "free", and checks Yoneda on all 9 pairs. Then come the divisors of 12, the 16 matrices and the broken versions. The Rust is the same program in the same order.

### Python

```python
# Enriched categories -- the check behind the card.  Nothing is imported.
# Three towns: roads A-B 5 km, B-C 3 km, A-C 10 km.  Enriched over distances
# with + as the tensor, composition is the triangle inequality, and the free
# enriched category on the roads is the shortest-route table.  Road one squares
# the road table in the min-plus sense, road two lists every route, road three
# runs Bellman-Ford; a search over every integer table then checks "free".
INF = 10 ** 9
T = "ABC"
W = [[0, 5, 10], [5, 0, 3], [10, 3, 0]]       # road lengths; 0 = stay put
n = len(W)

def compose(X, Y, join, tensor):     # (X then Y)(a, c) = join over b of X(a, b) tensor Y(b, c)
    out = []
    for a in range(len(X)):
        row = []
        for c in range(len(Y[0])):
            acc = tensor(X[a][0], Y[0][c])
            for b in range(1, len(Y)):
                acc = join(acc, tensor(X[a][b], Y[b][c]))
            row.append(acc)
        out.append(row)
    return out

def mp(X, Y): return compose(X, Y, min, lambda x, y: INF if INF in (x, y) else x + y)
def show(M): return "; ".join(f"{T[i]} {M[i]}" for i in range(len(M)))

print("roads: A-B 5 km, B-C 3 km, A-C 10 km")
print(f"W, the road table: {show(W)}")
D = mp(W, W)
print(f"road 1, min-plus square W.W: {show(D)}")
print(f"(A, C) entry: min({W[0][0]} + {W[0][2]}, {W[0][1]} + {W[1][2]}, {W[0][2]} + {W[2][2]}) = {D[0][2]}")
cube = mp(D, W)
print(f"min-plus cube equals the square: {'yes' if cube == D else 'no'}")

def routes(a, c, seen):              # every route from a to c that repeats no town
    if a == c: return [[c]]
    return [[a] + r for b in range(n) if b not in seen and W[a][b] < INF and b != a
            for r in routes(b, c, seen + [b])]
rs = routes(0, 2, [0])
lens = [sum(W[r[i]][r[i + 1]] for i in range(len(r) - 1)) for r in rs]
print("road 2, every route A to C: " + ", ".join(f"{'-'.join(T[t] for t in r)} {l}" for r, l in zip(rs, lens))
      + f"; shortest {min(lens)}")
bf = [0] + [INF] * (n - 1)
for _ in range(n - 1):               # Bellman-Ford: relax every road, n - 1 rounds
    for u in range(n):
        for v in range(n):
            if u != v and bf[u] + W[u][v] < bf[v]: bf[v] = bf[u] + W[u][v]
print(f"road 3, Bellman-Ford from A, {n - 1} rounds: {bf}")

def bad(M): return [(a, b, c) for a in range(n) for b in range(n) for c in range(n) if M[a][c] > M[a][b] + M[b][c]]
print(f"triangle failures: in W.W {len(bad(D))} of {n ** 3}; in W {len(bad(W))}: "
      + ", ".join(f"{T[a]}{T[b]}{T[c]} {W[a][c]} > {W[a][b]} + {W[b][c]}" for a, b, c in bad(W)))
print(f"identities: d(a, a) = 0 for every town: {'yes' if all(D[i][i] == 0 for i in range(n)) else 'no'}")
off = [(a, b) for a in range(n) for b in range(n) if a != b]
tables, below, found = 0, True, False
def search(k, M):                    # every integer table with 0 <= d <= w, d(a, a) = 0
    global tables, below, found
    if k == len(off):
        if not bad(M):
            tables += 1
            below = below and all(M[a][b] <= D[a][b] for a, b in off)
            found = found or M == D
        return
    a, b = off[k]
    for v in range(W[a][b] + 1):
        M[a][b] = v
        search(k + 1, M)
search(0, [[0] * n for _ in range(n)])
print(f"free: integer tables with d <= w, zero diagonal and the triangle inequality: {tables}; "
      f"all below W.W: {'yes' if below else 'no'}; W.W among them: {'yes' if found else 'no'}")
yon = sum(D[b][a] == max(max(D[b][x] - D[a][x], 0) for x in range(n)) for a in range(n) for b in range(n))
print(f"Yoneda: d(b, a) = max over x of (d(b, x) - d(a, x), cut at 0) on {yon} of {n * n} pairs")
fun = sum(max(D[0][c] - D[0][b], 0) <= D[b][c] for b in range(n) for c in range(n))
print(f"V-functor d(A, -): d(A, c) - d(A, b), cut at 0, <= d(b, c) on {fun} of {n * n} pairs")

dv = [1, 2, 3, 4, 6, 12]
hasse = [(1, 2), (1, 3), (2, 4), (2, 6), (3, 6), (4, 12), (6, 12)]
H = [[x == y or (x, y) in hasse for y in dv] for x in dv]
counts, P = [], H
for _ in range(3):
    counts.append(sum(map(sum, P)))
    P = compose(P, P, lambda x, y: x or y, lambda x, y: x and y)
div = [[y % x == 0 for y in dv] for x in dv]
trans = sum(div[a][b] and div[b][c] and not div[a][c] for a in range(6) for b in range(6) for c in range(6))
print(f"truth values: Hasse edges {len(hasse)}; true entries at powers 1, 2, 4: {counts}; "
      f"power 4 equals 'divides': {'yes' if P == div else 'no'}; transitivity failures {trans} of 216")

F2 = [[[a, b], [c, d]] for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)]
def mm(X, Y): return compose(X, Y, lambda x, y: (x + y) % 2, lambda x, y: x * y)
def add(X, Y): return [[(X[i][j] + Y[i][j]) % 2 for j in (0, 1)] for i in (0, 1)]
bil = sum(mm(add(f, g), h) != add(mm(f, h), mm(g, h)) or mm(h, add(f, g)) != add(mm(h, f), mm(h, g))
          for f in F2 for g in F2 for h in F2)
print(f"Ab-enriched: 2 x 2 matrices over F2: {len(F2)}; composition bilinear, failures {bil} of {len(F2) ** 3}")

print(f"mistake 1, stop at W: d(A, C) = {W[0][2]}, not {D[0][2]}")
ordinary = compose(W, W, lambda x, y: x + y, lambda x, y: x * y)
print(f"mistake 2, ordinary matrix product: (A, C) entry {ordinary[0][2]}")
N = [[INF if i == j else W[i][j] for j in range(n)] for i in range(n)]
N2 = mp(N, N)
print(f"mistake 3, no stay-put arrows: W.W gives (A, B) = {N2[0][1]}, (A, A) = {N2[0][0]}")
G = [[0, 5, 10], [5, 0, -3], [10, -3, 0]]
pw, neg = G, []
for _ in range(4):
    pw = mp(pw, G)
    neg.append(pw[0][2])
print(f"mistake 4, B-C road of -3: (A, C) at powers 2, 3, 4, 5: {neg}")
mx, grow = W, []
for _ in range(4):
    mx = compose(mx, W, max, lambda x, y: x + y)
    grow.append(mx[0][2])
print(f"mistake 5, max in place of min: (A, C) at powers 2, 3, 4, 5: {grow}")
fs = [(0, 0), (0, 1), (1, 0), (1, 1)]          # every function {0, 1} -> {0, 1}, as its table
def fc(f, g): return (g[f[0]], g[f[1]])        # f, then g
def fx(f, g): return ((f[0] + g[0]) % 2, (f[1] + g[1]) % 2)
fail = sum(fc(fx(f, g), h) != fx(fc(f, h), fc(g, h)) for f in fs for g in fs for h in fs)
print(f"mistake 6, functions on {{0, 1}} added pointwise mod 2: bilinearity failures {fail} of {len(fs) ** 3}")

assert D[0][2] == 8 and D == [[0, 5, 8], [5, 0, 3], [8, 3, 0]]     # by hand
assert min(lens) == D[0][2] == bf[2] and bf == D[0] and cube == D
assert bad(D) == [] and len(bad(W)) == 2 and below and found
assert yon == n * n and fun == n * n and P == div and trans == 0 and bil == 0
assert N2[0][1] == 13 and ordinary[0][2] == 15 and neg[-1] < neg[0] and grow[-1] > grow[0] and fail > 0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
roads: A-B 5 km, B-C 3 km, A-C 10 km
W, the road table: A [0, 5, 10]; B [5, 0, 3]; C [10, 3, 0]
road 1, min-plus square W.W: A [0, 5, 8]; B [5, 0, 3]; C [8, 3, 0]
(A, C) entry: min(0 + 10, 5 + 3, 10 + 0) = 8
min-plus cube equals the square: yes
road 2, every route A to C: A-B-C 8, A-C 10; shortest 8
road 3, Bellman-Ford from A, 2 rounds: [0, 5, 8]
triangle failures: in W.W 0 of 27; in W 2: ABC 10 > 5 + 3, CBA 10 > 3 + 5
identities: d(a, a) = 0 for every town: yes
free: integer tables with d <= w, zero diagonal and the triangle inequality: 7648; all below W.W: yes; W.W among them: yes
Yoneda: d(b, a) = max over x of (d(b, x) - d(a, x), cut at 0) on 9 of 9 pairs
V-functor d(A, -): d(A, c) - d(A, b), cut at 0, <= d(b, c) on 9 of 9 pairs
truth values: Hasse edges 7; true entries at powers 1, 2, 4: [13, 17, 18]; power 4 equals 'divides': yes; transitivity failures 0 of 216
Ab-enriched: 2 x 2 matrices over F2: 16; composition bilinear, failures 0 of 4096
mistake 1, stop at W: d(A, C) = 10, not 8
mistake 2, ordinary matrix product: (A, C) entry 15
mistake 3, no stay-put arrows: W.W gives (A, B) = 13, (A, A) = 10
mistake 4, B-C road of -3: (A, C) at powers 2, 3, 4, 5: [2, 2, -4, -4]
mistake 5, max in place of min: (A, C) at powers 2, 3, 4, 5: [10, 30, 30, 50]
mistake 6, functions on {0, 1} added pointwise mod 2: bilinearity failures 32 of 64
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Enriched categories -- the same check as the Python, in Rust.  No crates.
// Three towns: roads A-B 5 km, B-C 3 km, A-C 10 km.  Enriched over distances
// with + as the tensor, composition is the triangle inequality, and the free
// enriched category on the roads is the shortest-route table.  Road one squares
// the road table in the min-plus sense, road two lists every route, road three
// runs Bellman-Ford; a search over every integer table then checks "free".
const INF: i64 = 1_000_000_000;
const T: [&str; 3] = ["A", "B", "C"];
type M = Vec<Vec<i64>>;

// (X then Y)(a, c) = join over b of X(a, b) tensor Y(b, c)
fn compose(x: &M, y: &M, join: &dyn Fn(i64, i64) -> i64, tensor: &dyn Fn(i64, i64) -> i64) -> M {
    (0..x.len()).map(|a| (0..y[0].len()).map(|c| {
        let mut acc = tensor(x[a][0], y[0][c]);
        for b in 1..y.len() { acc = join(acc, tensor(x[a][b], y[b][c])) }
        acc
    }).collect()).collect()
}
fn mp(x: &M, y: &M) -> M { compose(x, y, &|p, q| p.min(q), &|p, q| if p == INF || q == INF { INF } else { p + q }) }
fn show(m: &M) -> String { (0..m.len()).map(|i| format!("{} {:?}", T[i], m[i])).collect::<Vec<_>>().join("; ") }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn bad(m: &M) -> Vec<(usize, usize, usize)> {
    let n = m.len();
    let mut v = Vec::new();
    for a in 0..n { for b in 0..n { for c in 0..n { if m[a][c] > m[a][b] + m[b][c] { v.push((a, b, c)) } } } }
    v
}
fn routes(w: &M, a: usize, c: usize, seen: &Vec<usize>) -> Vec<Vec<usize>> {
    if a == c { return vec![vec![c]] }
    let mut out = Vec::new();
    for b in 0..w.len() {
        if !seen.contains(&b) && w[a][b] < INF && b != a {
            let mut s2 = seen.clone(); s2.push(b);
            for r in routes(w, b, c, &s2) { let mut p = vec![a]; p.extend(r); out.push(p) }
        }
    }
    out
}
fn search(k: usize, m: &mut M, off: &Vec<(usize, usize)>, w: &M, d: &M, st: &mut (i64, bool, bool)) {
    if k == off.len() {
        if bad(m).is_empty() {
            st.0 += 1;
            st.1 = st.1 && off.iter().all(|&(a, b)| m[a][b] <= d[a][b]);
            st.2 = st.2 || m == d;
        }
        return;
    }
    let (a, b) = off[k];
    for v in 0..=w[a][b] { m[a][b] = v; search(k + 1, m, off, w, d, st) }
}

fn main() {
    let w: M = vec![vec![0, 5, 10], vec![5, 0, 3], vec![10, 3, 0]];   // road lengths; 0 = stay put
    let n = w.len();
    println!("roads: A-B 5 km, B-C 3 km, A-C 10 km");
    println!("W, the road table: {}", show(&w));
    let d = mp(&w, &w);
    println!("road 1, min-plus square W.W: {}", show(&d));
    println!("(A, C) entry: min({} + {}, {} + {}, {} + {}) = {}", w[0][0], w[0][2], w[0][1], w[1][2], w[0][2], w[2][2], d[0][2]);
    let cube = mp(&d, &w);
    println!("min-plus cube equals the square: {}", yn(cube == d));
    let rs = routes(&w, 0, 2, &vec![0]);
    let lens: Vec<i64> = rs.iter().map(|r| (0..r.len() - 1).map(|i| w[r[i]][r[i + 1]]).sum()).collect();
    let parts: Vec<String> = rs.iter().zip(&lens).map(|(r, l)| format!("{} {}", r.iter().map(|&t| T[t]).collect::<Vec<_>>().join("-"), l)).collect();
    let shortest = *lens.iter().min().unwrap();
    println!("road 2, every route A to C: {}; shortest {}", parts.join(", "), shortest);
    let mut bf = vec![0, INF, INF];
    for _ in 0..n - 1 {                                  // Bellman-Ford: relax every road, n - 1 rounds
        for u in 0..n { for v in 0..n { if u != v && bf[u] + w[u][v] < bf[v] { bf[v] = bf[u] + w[u][v] } } }
    }
    println!("road 3, Bellman-Ford from A, {} rounds: {:?}", n - 1, bf);
    let bw = bad(&w);
    let bs: Vec<String> = bw.iter().map(|&(a, b, c)| format!("{}{}{} {} > {} + {}", T[a], T[b], T[c], w[a][c], w[a][b], w[b][c])).collect();
    println!("triangle failures: in W.W {} of {}; in W {}: {}", bad(&d).len(), n * n * n, bw.len(), bs.join(", "));
    println!("identities: d(a, a) = 0 for every town: {}", yn((0..n).all(|i| d[i][i] == 0)));
    let off: Vec<(usize, usize)> = (0..n).flat_map(|a| (0..n).map(move |b| (a, b))).filter(|&(a, b)| a != b).collect();
    let mut st = (0i64, true, false);                    // every integer table with 0 <= d <= w, d(a, a) = 0
    search(0, &mut vec![vec![0; n]; n], &off, &w, &d, &mut st);
    println!("free: integer tables with d <= w, zero diagonal and the triangle inequality: {}; all below W.W: {}; W.W among them: {}",
             st.0, yn(st.1), yn(st.2));
    let mut yon = 0;
    let mut fun = 0;
    for a in 0..n { for b in 0..n {
        if d[b][a] == (0..n).map(|x| (d[b][x] - d[a][x]).max(0)).max().unwrap() { yon += 1 }
        if (d[0][b] - d[0][a]).max(0) <= d[a][b] { fun += 1 }
    } }
    println!("Yoneda: d(b, a) = max over x of (d(b, x) - d(a, x), cut at 0) on {} of {} pairs", yon, n * n);
    println!("V-functor d(A, -): d(A, c) - d(A, b), cut at 0, <= d(b, c) on {} of {} pairs", fun, n * n);

    let dv = [1i64, 2, 3, 4, 6, 12];
    let hasse = [(1, 2), (1, 3), (2, 4), (2, 6), (3, 6), (4, 12), (6, 12)];
    let h: M = dv.iter().map(|&x| dv.iter().map(|&y| (x == y || hasse.contains(&(x, y))) as i64).collect()).collect();
    let (mut counts, mut p) = (Vec::new(), h);
    for _ in 0..3 {
        counts.push(p.iter().flatten().sum::<i64>());
        p = compose(&p, &p, &|x, y| x | y, &|x, y| x & y);
    }
    let div: M = dv.iter().map(|&x| dv.iter().map(|&y| (y % x == 0) as i64).collect()).collect();
    let mut trans = 0;
    for a in 0..6 { for b in 0..6 { for c in 0..6 { if div[a][b] == 1 && div[b][c] == 1 && div[a][c] == 0 { trans += 1 } } } }
    println!("truth values: Hasse edges {}; true entries at powers 1, 2, 4: {:?}; power 4 equals 'divides': {}; transitivity failures {} of 216",
             hasse.len(), counts, yn(p == div), trans);

    let mut f2: Vec<M> = Vec::new();
    for a in 0..2 { for b in 0..2 { for c in 0..2 { for e in 0..2 { f2.push(vec![vec![a, b], vec![c, e]]) } } } }
    let mm = |x: &M, y: &M| compose(x, y, &|p, q| (p + q) % 2, &|p, q| p * q);
    let add = |x: &M, y: &M| -> M { (0..2).map(|i| (0..2).map(|j| (x[i][j] + y[i][j]) % 2).collect()).collect() };
    let mut bil = 0;
    for f in &f2 { for g in &f2 { for k in &f2 {
        if mm(&add(f, g), k) != add(&mm(f, k), &mm(g, k)) || mm(k, &add(f, g)) != add(&mm(k, f), &mm(k, g)) { bil += 1 }
    } } }
    println!("Ab-enriched: 2 x 2 matrices over F2: {}; composition bilinear, failures {} of {}", f2.len(), bil, f2.len().pow(3));

    println!("mistake 1, stop at W: d(A, C) = {}, not {}", w[0][2], d[0][2]);
    let ordinary = compose(&w, &w, &|x, y| x + y, &|x, y| x * y);
    println!("mistake 2, ordinary matrix product: (A, C) entry {}", ordinary[0][2]);
    let nn: M = (0..n).map(|i| (0..n).map(|j| if i == j { INF } else { w[i][j] }).collect()).collect();
    let n2 = mp(&nn, &nn);
    println!("mistake 3, no stay-put arrows: W.W gives (A, B) = {}, (A, A) = {}", n2[0][1], n2[0][0]);
    let g: M = vec![vec![0, 5, 10], vec![5, 0, -3], vec![10, -3, 0]];
    let (mut pw, mut neg) = (g.clone(), Vec::new());
    for _ in 0..4 { pw = mp(&pw, &g); neg.push(pw[0][2]) }
    println!("mistake 4, B-C road of -3: (A, C) at powers 2, 3, 4, 5: {:?}", neg);
    let (mut mx, mut grow) = (w.clone(), Vec::new());
    for _ in 0..4 { mx = compose(&mx, &w, &|x, y| x.max(y), &|x, y| x + y); grow.push(mx[0][2]) }
    println!("mistake 5, max in place of min: (A, C) at powers 2, 3, 4, 5: {:?}", grow);
    let fs = [[0usize, 0], [0, 1], [1, 0], [1, 1]];      // every function {0, 1} -> {0, 1}, as its table
    let fc = |f: [usize; 2], g: [usize; 2]| [g[f[0]], g[f[1]]];          // f, then g
    let fx = |f: [usize; 2], g: [usize; 2]| [(f[0] + g[0]) % 2, (f[1] + g[1]) % 2];
    let mut fail = 0;
    for &f in &fs { for &g in &fs { for &k in &fs { if fc(fx(f, g), k) != fx(fc(f, k), fc(g, k)) { fail += 1 } } } }
    println!("mistake 6, functions on {{0, 1}} added pointwise mod 2: bilinearity failures {} of {}", fail, fs.len().pow(3));

    assert!(d[0][2] == 8 && d == vec![vec![0, 5, 8], vec![5, 0, 3], vec![8, 3, 0]]);   // by hand
    assert!(shortest == d[0][2] && bf[2] == d[0][2] && bf == d[0] && cube == d);
    assert!(bad(&d).is_empty() && bw.len() == 2 && st.1 && st.2);
    assert!(yon == n * n && fun == n * n && p == div && trans == 0 && bil == 0);
    assert!(n2[0][1] == 13 && ordinary[0][2] == 15 && neg[3] < neg[0] && grow[3] > grow[0] && fail > 0);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
roads: A-B 5 km, B-C 3 km, A-C 10 km
W, the road table: A [0, 5, 10]; B [5, 0, 3]; C [10, 3, 0]
road 1, min-plus square W.W: A [0, 5, 8]; B [5, 0, 3]; C [8, 3, 0]
(A, C) entry: min(0 + 10, 5 + 3, 10 + 0) = 8
min-plus cube equals the square: yes
road 2, every route A to C: A-B-C 8, A-C 10; shortest 8
road 3, Bellman-Ford from A, 2 rounds: [0, 5, 8]
triangle failures: in W.W 0 of 27; in W 2: ABC 10 > 5 + 3, CBA 10 > 3 + 5
identities: d(a, a) = 0 for every town: yes
free: integer tables with d <= w, zero diagonal and the triangle inequality: 7648; all below W.W: yes; W.W among them: yes
Yoneda: d(b, a) = max over x of (d(b, x) - d(a, x), cut at 0) on 9 of 9 pairs
V-functor d(A, -): d(A, c) - d(A, b), cut at 0, <= d(b, c) on 9 of 9 pairs
truth values: Hasse edges 7; true entries at powers 1, 2, 4: [13, 17, 18]; power 4 equals 'divides': yes; transitivity failures 0 of 216
Ab-enriched: 2 x 2 matrices over F2: 16; composition bilinear, failures 0 of 4096
mistake 1, stop at W: d(A, C) = 10, not 8
mistake 2, ordinary matrix product: (A, C) entry 15
mistake 3, no stay-put arrows: W.W gives (A, B) = 13, (A, A) = 10
mistake 4, B-C road of -3: (A, C) at powers 2, 3, 4, 5: [2, 2, -4, -4]
mistake 5, max in place of min: (A, C) at powers 2, 3, 4, 5: [10, 30, 30, 50]
mistake 6, functions on {0, 1} added pointwise mod 2: bilinearity failures 32 of 64
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the free-category, preorder and Yoneda distance claims in general, and checks the three towns' tables and four mistakes.

- Take $`n`$ towns, a road table $`W`$ in $`[0, \infty]`$ with zeros on the diagonal, and $`D = W^{\odot (n-1)}`$. Then $`D`$ has zeros on the diagonal and obeys the triangle inequality.
- Take the same $`W`$ and $`D`$. Then $`D \le W`$, so $`D`$ is compatible with the roads.
- Take any compatible table $`E`$. Then $`E \le D`$ in every entry, so $`D`$ is the largest compatible table.
- Take any $`k \ge n - 1`$. Then $`W^{\odot k} = W^{\odot (n-1)}`$: a further power changes nothing.
- Take any relation "a comes before b" on any objects. Then it gives an enriched category over truth values exactly when it is a preorder.
- Take any Lawvere metric space, with $`\infty`$ allowed and no symmetry. Then $`d(b, a)`$ is the largest $`d(b, x) \mathbin{\dot-} d(a, x)`$ over all points $`x`$.
- For the three towns, the min-plus square has rows 0, 5, 8; 5, 0, 3; 8, 3, 0. The cube equals the square.
- The road table fails the triangle inequality, since $`5 + 3 < 10`$.
- The ordinary matrix product gives 15 for $`(A, C)`$.
- Suppose the diagonal holds $`\infty`$. Then the min-plus square gives 13 for $`(A, B)`$ and 10 for $`(A, A)`$.
- Suppose the B–C road is −3. Then $`(A, C)`$ at powers 2 to 5 is 2, 2, −4, −4.

Route listing, Bellman-Ford, the table search, the functor check, the divisors of 12, $`\mathbf{Ab}`$ and the max mistake stay with Python and Rust.

```lean
-- Enriched categories: the shortest-route table, a min-plus power of the road table, is the free enriched category over distances on the roads, enriched categories over truth values are exactly preorders, and Yoneda recovers a distance from distance functions.
import Mathlib.Algebra.Tropical.Basic
import Mathlib.Algebra.Tropical.BigOperators
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Basic.ENNReal.Operations
import Mathlib.CategoryTheory.Enriched.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.InfSemilattice

open MinTropical ENNReal CategoryTheory CategoryTheory.SemilatticeInf

/-- One entry of a min-plus product is at most the route through any chosen middle town. -/
lemma mp_untrop_mul_le {n : ℕ} (A B : Matrix (Fin n) (Fin n) (MinTropical ℝ≥0∞)) (a b c : Fin n) :
    untrop ((A * B) a c) ≤ untrop (A a b) + untrop (B b c) := by
  rw [Matrix.mul_apply, Finset.untrop_sum']
  exact (Finset.inf_le (Finset.mem_univ b)).trans (le_of_eq (untrop_mul _ _))

/-- Some middle town attains each entry of a min-plus product. -/
lemma mp_exists_untrop_mul_eq {n : ℕ} (A B : Matrix (Fin n) (Fin n) (MinTropical ℝ≥0∞))
    (a c : Fin n) : ∃ b, untrop ((A * B) a c) = untrop (A a b) + untrop (B b c) := by
  rw [Matrix.mul_apply, Finset.untrop_sum']
  obtain ⟨b, -, hb⟩ := Finset.exists_mem_eq_inf (Finset.univ : Finset (Fin n))
    ⟨a, Finset.mem_univ a⟩ (untrop ∘ fun j => A a j * B j c)
  exact ⟨b, by rw [hb]; exact untrop_mul _ _⟩

/-- The zeroth min-plus power: 0 on the diagonal, ∞ elsewhere. -/
lemma mp_pow_zero {n : ℕ} (A : Matrix (Fin n) (Fin n) (MinTropical ℝ≥0∞)) (a c : Fin n) :
    untrop ((A ^ 0) a c) = if a = c then 0 else ⊤ := by
  rw [pow_zero, Matrix.one_apply]
  split_ifs <;> simp

/-- With zeros on the diagonal, min-plus powers can only go down. -/
lemma mp_pow_antitone {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (hW : ∀ a, W a a = 0)
    {j k : ℕ} (h : j ≤ k) (a c : Fin n) :
    untrop ((W.map trop ^ k) a c) ≤ untrop ((W.map trop ^ j) a c) := by
  induction k, h using Nat.le_induction with
  | base => exact le_rfl
  | succ k _ ih =>
    refine le_trans ?_ ih
    rw [pow_succ']
    have := mp_untrop_mul_le (W.map trop) (W.map trop ^ k) a a c
    rwa [Matrix.map_apply, untrop_trop, hW, zero_add] at this

/-- Cost of a walk that starts at `a` and then visits the towns of `l` in order. -/
def mpCost {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) : Fin n → List (Fin n) → ℝ≥0∞
  | _, [] => 0
  | a, b :: l => W a b + mpCost W b l

/-- Last town of the walk that starts at `a` and then visits the towns of `l`. -/
def mpEnd {n : ℕ} : Fin n → List (Fin n) → Fin n
  | a, [] => a
  | _, b :: l => mpEnd b l

/-- A min-plus power entry is at most the cost of every walk with that many steps. -/
lemma mp_pow_le_cost {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (l : List (Fin n)) (a : Fin n) :
    untrop ((W.map trop ^ l.length) a (mpEnd a l)) ≤ mpCost W a l := by
  induction l generalizing a with
  | nil => simp [mpEnd, mpCost]
  | cons b l ih =>
    rw [List.length_cons, pow_succ']
    refine (mp_untrop_mul_le _ _ a b _).trans ?_
    simp only [mpEnd, mpCost, Matrix.map_apply, untrop_trop]
    gcongr
    exact ih b

/-- A finite min-plus power entry is attained by a walk with that many steps. -/
lemma mp_exists_walk {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (m : ℕ) (a c : Fin n)
    (h : untrop ((W.map trop ^ m) a c) < ⊤) :
    ∃ l : List (Fin n), l.length = m ∧ mpEnd a l = c ∧
      mpCost W a l ≤ untrop ((W.map trop ^ m) a c) := by
  induction m generalizing a with
  | zero =>
    rw [mp_pow_zero] at h ⊢
    split_ifs at h ⊢ with hac
    · exact ⟨[], rfl, hac, by simp [mpCost]⟩
    · exact absurd h (lt_irrefl _)
  | succ m ih =>
    rw [pow_succ'] at h ⊢
    obtain ⟨b, hb⟩ := mp_exists_untrop_mul_eq (W.map trop) (W.map trop ^ m) a c
    rw [hb] at h ⊢
    obtain ⟨l, hl, he, hc⟩ := ih b (ENNReal.add_lt_top.1 h).2
    refine ⟨b :: l, by simp [hl], he, ?_⟩
    simp only [mpCost, Matrix.map_apply, untrop_trop]
    gcongr

/-- A walk through a town `a` can restart from `a`: a shorter walk with the same end, no dearer. -/
lemma mp_suffix {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (l : List (Fin n)) (x a : Fin n)
    (h : a ∈ l) : ∃ l₂ : List (Fin n), l₂.length < l.length ∧ mpEnd a l₂ = mpEnd x l ∧
      mpCost W a l₂ ≤ mpCost W x l := by
  induction l generalizing x with
  | nil => simp at h
  | cons b t ih =>
    rcases List.mem_cons.1 h with rfl | ht
    · exact ⟨t, by simp, rfl, by simp only [mpCost]; exact le_add_self⟩
    · obtain ⟨l₂, h1, h2, h3⟩ := ih b ht
      exact ⟨l₂, by simp; omega, h2, h3.trans (by simp only [mpCost]; exact le_add_self)⟩

/-- A walk that repeats a town can be shortened without raising its cost. -/
lemma mp_shortcut {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (l : List (Fin n)) (a : Fin n)
    (h : ¬ (a :: l).Nodup) : ∃ l' : List (Fin n), l'.length < l.length ∧
      mpEnd a l' = mpEnd a l ∧ mpCost W a l' ≤ mpCost W a l := by
  induction l generalizing a with
  | nil => simp at h
  | cons b t ih =>
    rw [List.nodup_cons] at h
    by_cases ha : a ∈ b :: t
    · exact mp_suffix W (b :: t) a a ha
    · have hbt : ¬ (b :: t).Nodup := fun hn => h ⟨ha, hn⟩
      obtain ⟨t', h1, h2, h3⟩ := ih b hbt
      refine ⟨b :: t', by simp [h1], h2, ?_⟩
      simp only [mpCost]
      gcongr

/-- With `n` towns, the `n`-th min-plus power equals the `(n - 1)`-th. -/
lemma mp_pow_stable {n : ℕ} (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (hW : ∀ a, W a a = 0) :
    W.map trop ^ n = W.map trop ^ (n - 1) := by
  ext a c
  apply untrop_injective
  refine le_antisymm (mp_pow_antitone W hW (Nat.sub_le n 1) a c) ?_
  by_cases htop : untrop ((W.map trop ^ n) a c) < ⊤
  · obtain ⟨l, hl, he, hc⟩ := mp_exists_walk W n a c htop
    have hnd : ¬ (a :: l).Nodup := by
      intro hn
      have := hn.length_le_card
      simp [hl] at this
    obtain ⟨l', h1, h2, h3⟩ := mp_shortcut W l a hnd
    have key := mp_pow_le_cost W l' a
    rw [h2, he] at key
    calc untrop ((W.map trop ^ (n - 1)) a c)
        ≤ untrop ((W.map trop ^ l'.length) a c) := mp_pow_antitone W hW (by omega) a c
      _ ≤ mpCost W a l' := key
      _ ≤ mpCost W a l := h3
      _ ≤ _ := hc
  · rw [not_lt, top_le_iff] at htop
    rw [htop]
    exact le_top

/-- The free enriched category on a road map is its shortest-route table, found by min-plus
matrix powers. Take `n` towns and a road table `W` with distances in `[0, ∞]` (`∞` where there is
no road) and zeros on the diagonal ("stay put, cost 0"); symmetry is not assumed. Let `D` be the
`(n - 1)`-th min-plus power of `W` (Mathlib's matrix power over the min-tropical numbers, where
adding is `min` and multiplying is `+`). Then `D` is a category enriched over `[0, ∞]` with `+`
(zero diagonal and the triangle inequality `D a c ≤ D a b + D b c`), it is compatible with the
roads (`D ≤ W`), every compatible table `E` lies below it, and every later power equals it. -/
theorem shortest_route_table_is_free_enriched_category {n : ℕ}
    (W : Matrix (Fin n) (Fin n) ℝ≥0∞) (hW : ∀ a, W a a = 0) :
    let D : Fin n → Fin n → ℝ≥0∞ := fun a c => untrop ((W.map trop ^ (n - 1)) a c)
    (∀ a, D a a = 0) ∧
    (∀ a b c, D a c ≤ D a b + D b c) ∧
    (∀ a b, D a b ≤ W a b) ∧
    (∀ E : Fin n → Fin n → ℝ≥0∞, (∀ a, E a a = 0) → (∀ a b c, E a c ≤ E a b + E b c) →
      (∀ a b, E a b ≤ W a b) → ∀ a b, E a b ≤ D a b) ∧
    (∀ k, n - 1 ≤ k → W.map trop ^ k = W.map trop ^ (n - 1)) := by
  intro D
  have stab : ∀ k, n - 1 ≤ k → W.map trop ^ k = W.map trop ^ (n - 1) := by
    intro k hk
    rcases Nat.eq_zero_or_pos n with hn | hn
    · subst hn
      ext a
      exact a.elim0
    · induction k, hk using Nat.le_induction with
      | base => rfl
      | succ k hk ih =>
        rw [pow_succ, ih, ← pow_succ, Nat.sub_add_cancel hn, mp_pow_stable W hW]
  have hdiag : ∀ a, D a a = 0 := by
    intro a
    refine le_antisymm ?_ bot_le
    have := mp_pow_antitone W hW (Nat.zero_le (n - 1)) a a
    rw [mp_pow_zero] at this
    simpa using this
  refine ⟨hdiag, ?_, ?_, ?_, stab⟩
  · intro a b c
    have h := mp_untrop_mul_le (W.map trop ^ (n - 1)) (W.map trop ^ (n - 1)) a b c
    rwa [← pow_add, stab _ (Nat.le_add_right _ _)] at h
  · intro a b
    by_cases hab : a = b
    · subst hab
      rw [hdiag, hW]
    · have h1 : 1 ≤ n - 1 := by
        have := a.2
        have := b.2
        have := Fin.val_ne_of_ne hab
        omega
      have := mp_pow_antitone W hW h1 a b
      rwa [pow_one, Matrix.map_apply, untrop_trop] at this
  · intro E hE0 hEt hEW
    suffices h : ∀ k a b, E a b ≤ untrop ((W.map trop ^ k) a b) from fun a b => h _ a b
    intro k
    induction k with
    | zero =>
      intro a b
      rw [mp_pow_zero]
      split_ifs with h
      · subst h
        rw [hE0]
      · exact le_top
    | succ k ih =>
      intro a c
      rw [pow_succ]
      obtain ⟨b, hb⟩ := mp_exists_untrop_mul_eq (W.map trop ^ k) (W.map trop) a c
      rw [hb, Matrix.map_apply, untrop_trop]
      exact (hEt a b c).trans (add_le_add (ih a b) (hEW b c))

/-- Over the truth values (`Prop`, with one arrow false → true, "and" as the tensor and true
as the unit), an enriched category whose hom-objects are the relation `r` exists exactly when
`r` is reflexive and transitive, that is, when `r` is a preorder. -/
theorem enriched_over_truth_values_iff_preorder {C : Type*} (r : C → C → Prop) :
    (∃ inst : EnrichedCategory Prop C, ∀ a b, @EnrichedCategory.Hom Prop _ _ C inst a b = r a b) ↔
      (∀ a, r a a) ∧ (∀ a b c, r a b → r b c → r a c) := by
  constructor
  · rintro ⟨inst, hinst⟩
    refine ⟨fun a => ?_, fun a b c hab hbc => ?_⟩
    · have h := leOfHom (eId Prop a)
      rw [hinst] at h
      exact h trivial
    · have h := leOfHom (eComp Prop a b c)
      rw [hinst, hinst, hinst] at h
      exact h ⟨hab, hbc⟩
  · rintro ⟨hrefl, htrans⟩
    exact ⟨{ Hom := r
             id := fun X => homOfLE (fun _ => hrefl X)
             comp := fun X Y Z => homOfLE (fun h => htrans X Y Z h.1 h.2)
             id_comp := fun _ _ => Subsingleton.elim _ _
             comp_id := fun _ _ => Subsingleton.elim _ _
             assoc := fun _ _ _ _ => Subsingleton.elim _ _ }, fun _ _ => rfl⟩

/-- Yoneda for Lawvere metric spaces: if `d` has zeros on the diagonal and obeys the triangle
inequality (no symmetry assumed, `∞` allowed), then the distance from `b` to `a` is the most by
which `b` is farther than `a` from some point `x`, with subtraction cut at 0. -/
theorem lawvere_metric_yoneda {X : Type*} (d : X → X → ℝ≥0∞) (h0 : ∀ a, d a a = 0)
    (htri : ∀ a b c, d a c ≤ d a b + d b c) (a b : X) :
    d b a = ⨆ x, (d b x - d a x) := by
  apply le_antisymm
  · refine le_trans ?_ (le_iSup (fun x => d b x - d a x) a)
    rw [h0, tsub_zero]
  · refine iSup_le fun x => ?_
    rw [tsub_le_iff_right]
    exact htri b a x

/-- The three towns A, B, C: roads A-B 5 km, B-C 3 km, A-C 10 km. -/
example : ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2 =
    (!![0, 5, 8; 5, 0, 3; 8, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop := by
  ext i j
  apply untrop_injective
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_succ, untrop_add] <;> norm_num

-- A further power changes nothing: the min-plus cube equals the square.
example : ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 3 =
    ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2 := by
  ext i j
  apply untrop_injective
  fin_cases i <;> fin_cases j <;> simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_succ, untrop_add] <;> norm_num

-- The road table breaks the triangle inequality: 10 > 5 + 3.
example : (5 : ℝ≥0∞) + 3 < 10 := by
  norm_num

-- Mistake: the ordinary matrix product gives 15 for (A, C).
example : ((!![0, 5, 10; 5, 0, 3; 10, 3, 0] * !![0, 5, 10; 5, 0, 3; 10, 3, 0] :
    Matrix (Fin 3) (Fin 3) ℕ)) 0 2 = 15 := by
  decide

-- Mistake: with ∞ on the diagonal, the min-plus square gives (A, B) = 13 and (A, A) = 10.
example : (((!![⊤, 5, 10; 5, ⊤, 3; 10, 3, ⊤] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2) 0 1 =
      trop 13 ∧
    (((!![⊤, 5, 10; 5, ⊤, 3; 10, 3, ⊤] : Matrix (Fin 3) (Fin 3) ℝ≥0∞).map trop) ^ 2) 0 0 =
      trop 10 := by
  constructor <;> apply untrop_injective <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_succ, untrop_add] <;> norm_num

-- Mistake: a B-C road of -3 km; (A, C) at powers 2, 3, 4, 5 is 2, 2, -4, -4, never settling.
example : (List.range 4).map (fun k =>
      ((((!![0, 5, 10; 5, 0, -3; 10, -3, 0] : Matrix (Fin 3) (Fin 3) (WithTop ℤ)).map trop) ^
        (k + 2)) 0 2)) = [trop 2, trop 2, trop (-4), trop (-4)] := by
  decide

#print axioms mp_untrop_mul_le
#print axioms mp_exists_untrop_mul_eq
#print axioms mp_pow_zero
#print axioms mp_pow_antitone
#print axioms mp_pow_le_cost
#print axioms mp_exists_walk
#print axioms mp_suffix
#print axioms mp_shortcut
#print axioms mp_pow_stable
#print axioms shortest_route_table_is_free_enriched_category
#print axioms enriched_over_truth_values_iff_preorder
#print axioms lawvere_metric_yoneda
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'mp_untrop_mul_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_exists_untrop_mul_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_pow_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_pow_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_pow_le_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_exists_walk' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_suffix' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_shortcut' depends on axioms: [propext, Classical.choice, Quot.sound]
'mp_pow_stable' depends on axioms: [propext, Classical.choice, Quot.sound]
'shortest_route_table_is_free_enriched_category' depends on axioms: [propext, Classical.choice, Quot.sound]
'enriched_over_truth_values_iff_preorder' depends on axioms: [propext, Classical.choice, Quot.sound]
'lawvere_metric_yoneda' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The first assert holds the hand-worked table, so changing a road stops the program after the printout.
> - **A shorter direct road.** Set the A–C road to 7 in `W`. Guess: the square equals $`W`$, with $`d(A, C) = 7`$ and 0 triangle failures in $`W`$ itself.
> - **A hill.** Set `W[2][1]`, C to B, to 6 and leave B to C at 3. Guess: $`d(A, C) = 8`$ but $`d(C, A) = 10`$. The table is not symmetric, yet still an enriched category, and Yoneda still holds on 9 of 9 pairs.
> - **A longer B–C road.** Set B–C to 4 both ways. Guess: $`d(A, C) = 9`$, still below the 10 km road.
> - **A missing Hasse edge.** Delete `(4, 12)` from `hasse`. Guess: true entries 12, 16, 17, and power 4 no longer equals "divides", because 4 → 12 is now unreachable.

---

## The usual mistake

> [!warning]
> **Taking the road table for the enriched category.** The road table $`W`$ says A to C is 10 km, but it breaks the composition rule: $`10 > 5 + 3`$. A $`\mathcal{V}`$-category must already be closed under composition, so the roads are only its generators. The category they generate is the shortest-route table, with $`d(A, C) = 8`$, reached by the min-plus square.
>
> - **Using the ordinary matrix product.** Sum of products gives 15 for $`(A, C)`$, a number with no meaning as a distance.
> - **Forgetting the identities.** With $`\infty`$ on the diagonal, $`(A, B)`$ comes out at 13 and $`(A, A)`$ at 10.
> - **Using max in place of min.** That is the longest walk, and it grows without end: 10, 30, 30, 50 at powers 2 to 5.
> - **Expecting arrows inside a hom-object.** In the metric case $`\mathcal{C}(A, C)`$ is the number 8, not a set of routes. Composition is an inequality between numbers, not a function on arrows.

---

## Where you meet it in real life

- **Road atlases.** The mileage chart at the back of an atlas is a $`[0, \infty]`$-category: a table of shortest distances, already closed under composition.
- **Network routing.** Repeated min-plus squaring gives all shortest paths of a dense network at once. With max in place of min, the same algebra finds critical paths in project plans.
- **Build systems and reachability.** "Does module a depend on module c?" is the truth-value closure of the direct dependencies, computed as in Step 1.
- **Homological algebra.** Modules, chain complexes and sheaves form $`\mathbf{Ab}`$-enriched categories, so maps can be subtracted.
- **Metric geometry.** A non-expanding map is a functor, and Yoneda sends each point to its distance function.

> **Say it back**
> An enriched category keeps objects and composition but replaces each set of arrows with an object of a monoidal base. Over truth values it is a preorder; over distances with + it is a metric space in Lawvere's wider sense, whose composition is the triangle inequality; over abelian groups its arrows add and composition is bilinear. The free one on a road map is the shortest-route table. It comes from min-plus matrix powers, the composition formula for whole tables. For roads of 5, 3 and 10 km the square gives 8 km from A to C, and a further power changes nothing.

---

## What this builds on

- [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md): the base $`\mathcal{V}`$, its tensor $`\otimes`$ and unit $`I`$, which put two hom-objects side by side for composition.
- [Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): objects, arrows, composition and identities, the shape that enrichment keeps.
- [Orders](../../01-Foundations/08-Relations%20and%20Functions/07-partial-and-total-orders.md): reflexive, transitive relations and the Hasse diagram of the divisors of 12, here the categories enriched over truth values.
- [Metric space](../../17-Topology/01-Metric%20Spaces/01-metric-spaces.md): the three rules of a distance; here composition is the triangle inequality, and identity is half of the rule that distance 0 means the same point.
- [Bellman-Ford](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/06-bellman-ford-and-arbitrage.md): relaxing roads to a shortest-route table, the min-plus closure seen before, with the negative loop that breaks it.
- [Abelian categories](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/01-abelian-categories.md): additive categories, which are $`\mathbf{Ab}`$-enriched ones with a zero object and direct sums.

## Where this goes next

- [2-categories](09-two-categories-and-bicategories.md): the next card. It enriches over $`\mathbf{Cat}`$, so each hom-object is a whole category, with arrows between arrows.

The question this card leaves open: when the hom-objects are categories, should composition hold exactly, or only up to a chosen isomorphism?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Kelly, G. M. *Basic Concepts of Enriched Category Theory*. London Mathematical Society Lecture Note Series 64, Cambridge University Press, 1982; reprinted in *Reprints in Theory and Applications of Categories* 10 (2005). [TAC reprint](http://www.tac.mta.ca/tac/reprints/articles/10/tr10abs.html). The standard account: $`\mathcal{V}`$-categories, $`\mathcal{V}`$-functors and the enriched Yoneda lemma.
- Lawvere, F. William. "Metric spaces, generalized logic, and closed categories." *Rendiconti del Seminario Matematico e Fisico di Milano* 43 (1973): 135–166. [doi:10.1007/BF02924844](https://doi.org/10.1007/BF02924844). The observation that a metric space is a category enriched over $`[0, \infty]`$ with $`+`$.
- Borceux, Francis. *Handbook of Categorical Algebra 2: Categories and Structures*. Cambridge University Press, 1994. [doi:10.1017/CBO9780511525865](https://doi.org/10.1017/CBO9780511525865). Chapter 6, enriched category theory, with preadditive categories as the $`\mathbf{Ab}`$-enriched case.
- Fong, Brendan, and David I. Spivak. *An Invitation to Applied Category Theory: Seven Sketches in Compositionality*. Cambridge University Press, 2019. [doi:10.1017/9781108668804](https://doi.org/10.1017/9781108668804). Chapter 2: enrichment over monoidal preorders, Lawvere metric spaces, and shortest paths by matrix multiplication.
