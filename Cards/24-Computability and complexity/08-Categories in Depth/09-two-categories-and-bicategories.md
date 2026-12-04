# 2-categories: arrows between arrows, with two ways to compose them that must agree

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → 2-categories

---

## General Overview

A small machine reads the letters a and b and remembers one fact: has a b appeared yet? State 1 means "no b so far". State 2 means "a b was seen". On one letter it has 4 moves: a keeps state 1 at 1, b takes 1 to 2, and a and b both keep state 2 at 2 ([Finite automata](../01-Models%20of%20Computation/01-finite-automata-and-regular-languages.md)).

Write the 4 moves as a table with a "from" column and a "to" column. A table like that is a **span**: a set of rows, called the apex, with two maps out of it, to the "from" states and to the "to" states. Count the rows for each (from, to) pair and the table becomes a grid of numbers, its **count matrix**, with rows (1, 1) and (0, 2).

Two-letter runs come from joining the table to itself where the middle state matches. That join is a pullback ([Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md)). It has 8 rows, and its count matrix, rows (1, 3) and (0, 4), is the square of the first one. Composing spans multiplies their matrices.

Three-letter runs can be joined as (first two) then third, or first then (last two). The rows come out nested differently: a run on abb is ((a, b), b) one way and (a, (b, b)) the other. The two tables have the same 16 runs and the same counts, yet as sets they share no row. They match only through a chosen reshuffle.

That reshuffle is an arrow between arrows: spans are arrows between state sets, and a map of tables keeping both columns is an arrow between spans. A **2-category** has objects, arrows and arrows between arrows, all composing exactly. A **bicategory** lets composition hold only up to chosen matches like the reshuffle. Spans form a bicategory.

Arrows between arrows compose in two directions: stacked, or side by side. The **interchange law** says a two-by-two grid of them gives one answer whichever direction goes first. Categories, functors and natural transformations form a 2-category, called Cat, and the check confirms the law on all 129,600 grids for one small group.

**A 2-category has arrows between arrows that compose both stacked and side by side, with the interchange law making a grid's answer independent of the order; a bicategory keeps all this but lets composing arrows be associative only up to a chosen invertible arrow between arrows, as spans are.**

**What kind of fact this is:** 2-category, bicategory and monad in a 2-category are definitions. The interchange law for natural transformations, the matrix rule for spans and the associator for spans are theorems, proved on this card in Why it works. The coherence theorem (every bicategory is biequivalent to a 2-category) is stated with its key idea, from Mac Lane and Paré (1985).

### The picture: one span, and its composite with itself

```mermaid
flowchart LR
    F["from-states<br/>1, 2"]
    S["STEP: 4 moves<br/>a at 1, b at 1, a at 2, b at 2"]
    T["to-states<br/>1, 2"]
    S -->|"from"| F
    S -->|"to"| T
    S2["STEP;STEP: 8 runs<br/>pairs of moves whose middle states match"]
    S2 -->|"first move, then its from-state"| F
    S2 -->|"second move, then its to-state"| T
```

Schematic. Each span is a set with two maps out of it. The composite has twice as many rows as the original, because 1 + 3 + 0 + 4 = 8.

---

## The formula

Notation first, in words. A **category** has objects and arrows that compose ([Categories and functors](../07-Category%20Theory%20in%20Outline/01-categories-and-functors.md)). A natural transformation $`\alpha: f \Rightarrow g`$ between functors $`f, g`$ is a family of arrows $`\alpha_x`$, one per object $`x`$, that commutes with every arrow ([Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md)).

In a **2-category** the objects are called 0-cells, the arrows 1-cells, and the arrows between arrows 2-cells. Two 2-cells compose in two ways:

- **Vertical**, $`\alpha' \cdot \alpha`$: from $`\alpha: f \Rightarrow g`$ and $`\alpha': g \Rightarrow g'`$, both between the same two objects, to $`f \Rightarrow g'`$. For natural transformations, compose the components: $`(\alpha' \cdot \alpha)_x = \alpha'_x \circ \alpha_x`$.
- **Horizontal**, $`\beta * \alpha`$: from $`\alpha: f \Rightarrow g`$ with $`f, g: A \to B`$ and $`\beta: h \Rightarrow h'`$ with $`h, h': B \to C`$, to $`h \circ f \Rightarrow h' \circ g`$.

For natural transformations, the horizontal composite has two formulas, and they agree:

```math
(\beta * \alpha)_x = \beta_{g(x)} \circ h(\alpha_x) = h'(\alpha_x) \circ \beta_{f(x)}
```

**Read it aloud:** to go from h-of-f to h-prime-of-g, either push alpha through h and then apply beta, or apply beta first and then push alpha through h-prime.

The pieces $`h(\alpha_x)`$ and $`\beta_{f(x)}`$ are called **whiskerings**: a 2-cell composed with a plain 1-cell. The law that ties the two directions together is the **interchange law**:

```math
(\beta' \cdot \beta) * (\alpha' \cdot \alpha) = (\beta' * \alpha') \cdot (\beta * \alpha)
```

**Read it aloud:** stack each column first and then join the columns, or join each row first and then stack the rows; the answer is the same.

Now spans. A **span** $`S`$ from a set $`X`$ to a set $`Y`$ is a set $`S`$, its apex, with two maps $`\sigma: S \to X`$ and $`\tau: S \to Y`$, its legs. Its count matrix $`M_S`$ has entry $`M_S(x, y)`$ = the number of apex points with $`\sigma = x`$ and $`\tau = y`$. Spans $`S`$ from $`X`$ to $`Y`$ and $`T`$ from $`Y`$ to $`Z`$ compose by pullback, written $`S;T`$ and read "S then T":

```math
S;T = \{\,(s, t) : \tau(s) = \sigma(t)\,\}, \qquad M_{S;T}(x, z) = \sum_{y \text{ in } Y} M_S(x, y)\, M_T(y, z)
```

**Read it aloud:** a point of the composite is a point of S and a point of T that meet in the middle, so the count from x to z adds, over every middle y, the ways in times the ways out.

The sum is matrix multiplication: $`M_{S;T} = M_S M_T`$. A 2-cell between spans with the same ends is a map of apexes that keeps both legs.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$; $`e`$, $`s`$, $`t`$, $`u`$, $`r`$, $`r2`$ | the group of 6 rearrangements of 3 slots: $`e`$ does nothing, $`s`$, $`t`$, $`u`$ swap slots 1-2, 2-3, 1-3, and $`r`$, $`r2`$ rotate | one group, seen as a category with one object | — |
| $`A`$, $`B`$, $`C`$ | objects (0-cells) | $`G`$ as a one-object category | — |
| $`f`$, $`g`$, $`g'`$, $`h`$, $`h'`$, $`h''`$ | 1-cells; in Cat, functors | the 10 homomorphisms $`G \to G`$, such as sign (swaps to $`s`$, the rest to $`e`$) | more 1-cells, more grids to check |
| $`\alpha`$, $`\alpha'`$, $`\beta`$, $`\beta'`$; $`\alpha_x`$; $`k`$ | 2-cells (in Cat, natural transformations); the component of $`\alpha`$ at object $`x`$; one arrow | 60 of them; $`\alpha = s`$, $`\beta = t`$; each component is one member of $`G`$ | — |
| $`\alpha' \cdot \alpha`$; $`\beta * \alpha`$ | vertical composite (stacked); horizontal composite (side by side) | $`t`$ after $`s`$ is $`r2`$; $`t`$ after sign of $`s`$ is $`r2`$ | — |
| $`X`$, $`Y`$, $`Z`$; $`x`$, $`y`$, $`z`$ | sets the spans run between, and their members ($`x`$ is also the object where a component is taken) | the states 1, 2 | bigger matrices |
| $`S`$, $`T`$, $`U`$, $`V`$; $`\sigma`$, $`\tau`$ | spans: an apex with two legs, "from" and "to" | STEP, the 4 moves | more rows |
| $`M_S`$ | count matrix: apex points over each pair of ends | rows (1, 1), (0, 2) | — |
| $`S;T`$ | composite by pullback: S then T | STEP;STEP, 8 runs | its count is the matrix product |
| $`\mathrm{assoc}`$, $`\mathrm{unitor}`$ | associator $`(S;T);U \Rightarrow S;(T;U)`$; unitor $`\mathrm{ID};S \Rightarrow S`$ | match of 16 runs; drop the "id" tag | — |
| $`\mathrm{ID}`$; $`1`$ | the identity span (apex $`X`$, both legs the identity); the identity 1-cell in any 2-category | apex 2, the identity matrix | — |
| $`m`$, $`\eta`$, $`\mu`$; $`L`$, $`R`$; $`F`$ | a monad: a 1-cell $`m`$ with unit $`\eta: 1 \Rightarrow m`$ and multiplication $`\mu: m;m \Rightarrow m`$; a left and right adjoint; a pseudofunctor | $`m`$ = STEP; the a-move; "was a b seen?"; pullback along a map | — |

### When it holds

- **Natural transformations, not arbitrary families.** The two horizontal formulas agree only because $`\beta`$ is natural. Use $`\beta \circ \alpha`$ without pushing $`\alpha`$ through $`h`$ and 1,620 of 3,600 pairs are not natural at all.
- **Pullback, not product.** Composing spans keeps only pairs that meet in the middle. All pairs gives 16 points, not 8.
- **Equality of sets is too strict for spans.** The two bracketings of a triple composite share no point. Ask for associativity up to a chosen invertible 2-cell, or spans form a category only after passing to isomorphism classes of apexes, which throws away the 2-cells.
- **The chosen matches must agree with each other.** The associators must satisfy the pentagon law (the 2-step and 3-step routes of associators from $`((S;T);U);V`$ to $`S;(T;(U;V))`$ agree), and the unitors a triangle law. Without them, two reshuffles of one composite could disagree.

---

## Why it works

### Step 0: two directions, one grid

Picture 2-cells as tiles. Tiles between the same two objects stack in a column; tiles on neighbouring pairs of objects sit side by side. A two-by-two grid can be read column first or row first, and the interchange law says both give one 2-cell. In Cat the law comes from naturality: a natural $`\beta`$ lets $`h(\alpha)`$ slide past it.

### Step 1: the two horizontal formulas agree

Naturality of $`\beta: h \Rightarrow h'`$ says that for every arrow $`k`$, $`h'(k) \circ \beta = \beta \circ h(k)`$ at the right objects. Take $`k = \alpha_x`$, an arrow from $`f(x)`$ to $`g(x)`$. Then

```math
h'(\alpha_x) \circ \beta_{f(x)} = \beta_{g(x)} \circ h(\alpha_x)
```

which is the claim. The check builds every natural transformation for the group $`G`$ seen as a one-object category and finds both formulas equal on all 3,600 pairs.

A group is a category with one object whose arrows all have undos ([Groupoids](01-groupoids-and-the-fundamental-groupoid.md)). Functors from $`G`$ to $`G`$ are homomorphisms, and the check finds 10. A natural transformation $`f \Rightarrow g`$ is one member $`k`$ with $`g(x) \circ k = k \circ f(x)`$ for every $`x`$; there are 60.

### Step 2: the interchange law

Expand both sides with the first formula and slide one factor across using Step 1. Both become the same product of four arrows.

<details>
<summary>Detailed proof: interchange for natural transformations</summary>

Take $`\alpha: f \Rightarrow g`$, $`\alpha': g \Rightarrow g'`$ between $`A`$ and $`B`$, and $`\beta: h \Rightarrow h'`$, $`\beta': h' \Rightarrow h''`$ between $`B`$ and $`C`$. At an object $`x`$ the left side is

$`\displaystyle \beta'_{g'(x)} \circ \beta_{g'(x)} \circ h(\alpha'_x) \circ h(\alpha_x),`$

using that $`h`$ keeps composition. The right side is

$`\displaystyle \beta'_{g'(x)} \circ h'(\alpha'_x) \circ \beta_{g(x)} \circ h(\alpha_x).`$

Step 1, applied to $`\alpha'`$ and $`\beta`$, says $`h'(\alpha'_x) \circ \beta_{g(x)} = \beta_{g'(x)} \circ h(\alpha'_x)`$. Substitute it into the right side and it becomes the left side.

</details>

The check runs every composable quadruple for the group $`G`$: $`(10 \times 6 \times 6)^2`$ = 129,600 grids, and all 129,600 agree. Categories, functors and natural transformations form a 2-category, called Cat. Composing functors is exactly associative, so Cat needs no reshuffles.

### Step 3: composing spans multiplies count matrices

A point of $`S;T`$ over the ends $`(x, z)`$ is a point of $`S`$ from $`x`$ to some $`y`$ paired with a point of $`T`$ from that $`y`$ to $`z`$. For a fixed $`y`$ there are $`M_S(x, y) \times M_T(y, z)`$ such pairs. Different $`y`$ give different pairs, so the counts add. This is the pullback card's sum of fibre products, one sum per pair of ends.

Three roads give the same matrix for two-letter runs: the pullback, counted row by row; the matrix square; and running the machine on all 4 two-letter words from each state. All three give rows (1, 3) and (0, 4). For three letters, all three give rows (1, 7) and (0, 8).

### Step 4: associative only up to a chosen match

The apex of $`(S;T);U`$ holds points $`((s, t), u)`$. The apex of $`S;(T;U)`$ holds points $`(s, (t, u))`$. These are different sets: for STEP they share 0 of 16 points.

The **associator** sends $`((s, t), u)`$ to $`(s, (t, u))`$. It keeps both legs, and it matches the 16 points one for one, so it is an invertible 2-cell. The identity span on $`X`$ has apex $`X`$ and both legs the identity; its count matrix is the identity matrix. $`\mathrm{ID};S`$ is not $`S`$ either, but dropping the "id" tag matches them: the **unitor**.

A **bicategory** is this structure in general:

- objects, 1-cells and 2-cells, with vertical and horizontal composition and the interchange law;
- composition of 1-cells associative and unital only up to invertible 2-cells, the associator and the unitors;
- those 2-cells natural, and satisfying the **pentagon** and **triangle** laws.

The pentagon compares the two routes of associators from $`((S;T);U);V`$ to $`S;(T;(U;V))`$, one in 2 steps and one in 3. On the 32 points of STEP four times, both routes give the same match.

### Step 5: coherence, stated

Every diagram built from associators and unitors commutes, once the pentagon and triangle hold. As a result, every bicategory is biequivalent to a 2-category, in which those 2-cells become identities. Biequivalent means equivalent up to invertible 2-cells, the bicategory version of [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md). This is the coherence theorem, stated here without proof: Mac Lane and Paré (1985) give it, and Johnson and Yau work it in full.

In practice, brackets in a composite of spans can be ignored: every route of reshuffles between two bracketings gives the same match.

The maps between bicategories are **pseudofunctors**. A pseudofunctor $`F`$ sends 0-cells, 1-cells and 2-cells to 0-cells, 1-cells and 2-cells, but keeps composition and identities only up to chosen invertible 2-cells, from $`F(g) \circ F(f)`$ to $`F(g \circ f)`$ and from $`1`$ to $`F(1)`$. These obey one associativity law, that the two ways of turning $`F(h) \circ F(g) \circ F(f)`$ into $`F(h \circ g \circ f)`$ agree, and two unit laws. Pullback is the standard example: send each set $`Y`$ to the category of sets over $`Y`$ (sets with a map to $`Y`$), and each map $`f: X \to Y`$ to pullback along $`f`$, which runs the other way. Pulling back in two steps gives nested pairs, and pulling back once along the composite gives flat pairs, so the two agree only up to a chosen isomorphism ([Fibrations](10-grothendieck-fibrations.md) works this example).

### Step 6: monads and adjunctions inside a 2-category

The ideas of the earlier shelf live in any 2-category or bicategory:

- A **monad** on an object $`A`$ is a 1-cell $`m: A \to A`$ with 2-cells $`\eta: 1 \Rightarrow m`$ and $`\mu: m;m \Rightarrow m`$, associative and unital. Here $`1`$ is the identity 1-cell on $`A`$, and $`m;m`$ is $`m`$ then $`m`$, the composite $`m \circ m`$. In Cat this is an ordinary monad ([Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md)).
- An **adjunction** is a pair of 1-cells $`L: A \to B`$, $`R: B \to A`$ with a unit $`1 \Rightarrow R \circ L`$ and a counit $`L \circ R \Rightarrow 1`$, whose two triangle identities are written with whiskerings. In Cat this is the ordinary adjunction ([Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md)).

Bénabou (1967) noticed that a monad in spans on a set $`X`$ is exactly a category whose objects are the members of $`X`$. STEP is one. Its unit picks the a-move at each state as the identity. Its multiplication sends a two-move run to the single move "a if no b was read, else b". That respects both legs on all 8 runs, is associative on all 16 three-move runs, and has the a-moves as units on all 4 moves.

So STEP is a category with objects 1 and 2. It has one arrow from 1 to 1, one from 1 to 2, two from 2 to 2, and none from 2 to 1. Each arrow records a start state and whether a b has been read yet.

---

## Worked numbers, by hand

The span: STEP, with rows (1, 1) and (0, 2). The group: $`e`$ does nothing, $`s`$ swaps slots 1 and 2, $`t`$ swaps slots 2 and 3, $`u`$ swaps slots 1 and 3, $`r`$ and $`r2`$ are the two rotations. "sign" sends the three swaps to $`s`$ and the rest to $`e`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| apex of STEP | 1 + 1 + 0 + 2 | 4 |
| square, row 1 | (1·1 + 1·0, 1·1 + 1·2) | (1, 3) |
| square, row 2 | (0·1 + 2·0, 0·1 + 2·2) | (0, 4) |
| apex of STEP;STEP | 1 + 3 + 0 + 4 | **8** |
| cube, the square times STEP | rows (1·1 + 3·0, 1·1 + 3·2), (0, 4·2) | (1, 7), (0, 8): 16 runs |
| one run on abb from state 1 | left nesting, right nesting | ((a, b), b) against (a, (b, b)) |
| points the bracketings share | different nestings | **0** |
| grid, left side | $`\beta'\beta = r t = s`$; $`\alpha'\alpha = t s = r2`$; sign of $`r2`$ = $`e`$ | $`s e = s`$ |
| grid, right side | $`h'(\alpha') = u`$; $`\beta' h'(\alpha') = r u = t`$; $`\beta h(\alpha) = t s = r2`$ | $`t\, r2 = s`$ |
| all grids for $`G`$ | 10 functors, 6 choices for each of two stacked cells, per column, squared | **129,600 of 129,600 agree** |

The composite of the machine with itself has 8 two-letter runs, the matrix square counts them, and the three-letter runs come out the same size both ways while sharing no point. In the group, both readings of the grid land on $`s`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Pair every move with every move | 16 points, not 8 | No matching in the middle: a product, not a pullback |
| Square the matrix entry by entry | 6 points, not 8 | Each entry needs a sum over middle states |
| Demand the bracketings be equal sets | 0 of 16 points shared | Associativity holds only up to the associator |
| Horizontal composite $`\beta \circ \alpha`$, skipping $`h`$ | 1,620 of 3,600 pairs not natural; interchange in 64,800 of 129,600 grids | $`\alpha`$ lives in the wrong place until pushed through $`h`$ |
| Multiplication "odd number of b" | 1 of 8 runs lands off STEP: (1, 2, (b, b)) | It asks for an a-move from 1 to 2, and none exists |

---

## Code, from first principles, and it actually runs

Nothing is imported. Part one builds spans as lists of apex points and composes them by pullback. It reaches each count matrix by three independent roads: the pullback counted row by row, the matrix product, and the machine run on every word. It then tests the associator, the unitor, the pentagon and the monad laws point by point. Part two builds the group of 6 rearrangements, finds its 10 homomorphisms by searching every function from the group to itself, and checks both horizontal formulas and the interchange law on every grid. A side check confirms that the 6 invertible 2-by-2 matrices over F2, the two-element field of the shelf's house example, are exactly these 6 rearrangements of the 3 nonzero vectors.

### Python

```python
# 2-categories and bicategories -- the check behind the card.  Nothing is imported.
# Part 1, spans of finite sets.  A span from X to Y is its list of apex points,
# each a tuple (left foot, right foot, label).  Composing two spans is their
# pullback: the pairs whose middle feet match.  The span here is the machine
# "has a b appeared?": state 1 = no b yet, state 2 = a b seen; letters a, b.
# Part 2, the 2-category of categories, on one-object categories (groups):
# functors are homomorphisms, natural transformations are conjugating members.
STEP = [(1, 1, "a"), (1, 2, "b"), (2, 2, "a"), (2, 2, "b")]
X = (1, 2)

def comp(S, T):                      # pullback: s then t, where s's right foot is t's left foot
    return [(s[0], t[1], (s[2], t[2])) for s in S for t in T if s[1] == t[0]]

def counts(S):                       # the count matrix: apex points over each pair of feet
    return [[sum(1 for p in S if p[:2] == (x, y)) for y in X] for x in X]

def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]

def runs(n):                         # third road: run the machine on every word of length n
    M = [[0, 0], [0, 0]]
    for x in X:
        for w in range(2 ** n):      # bit i of w set means letter i is b
            q = x
            for i in range(n):
                if (w >> i) & 1: q = 2
            M[x - 1][q - 1] += 1
    return M

M = counts(STEP)
S2 = comp(STEP, STEP)
print(f"span STEP: apex {len(STEP)}, count matrix {M}")
print(f"STEP;STEP by pullback: apex {len(S2)}, count matrix {counts(S2)}")
print(f"matrix square {mul(M, M)}; runs on 2-letter words {runs(2)}")
print(f"plain product, no matching: apex {len(STEP) ** 2}; "
      f"entrywise square: apex {sum(M[i][j] ** 2 for i in range(2) for j in range(2))}")
L, R = comp(S2, STEP), comp(STEP, S2)
print(f"(STEP;STEP);STEP apex {len(L)}, {counts(L)}; STEP;(STEP;STEP) apex {len(R)}, {counts(R)}")
print(f"matrix cube {mul(mul(M, M), M)}; runs on 3-letter words {runs(3)}")
print(f"one run on abb from state 1: left {L[3]}, right {R[3]}")
print(f"the two bracketings are equal sets: {'yes' if set(L) == set(R) else 'no'}; "
      f"points in common: {len(set(L) & set(R))}")

def assoc(p):                        # the associator: ((x, y), z) -> (x, (y, z)), feet kept
    (x, y), z = p[2]
    return (p[0], p[1], (x, (y, z)))
img = [assoc(p) for p in L]
ok_assoc = sorted(img, key=str) == sorted(R, key=str) and len(set(img)) == len(L)
print(f"associator matches the {len(L)} points one for one, feet kept: {'yes' if ok_assoc else 'no'}")
ID = [(x, x, "id") for x in X]
IS = comp(ID, STEP)
unitor = [(p[0], p[1], p[2][1]) for p in IS]
print(f"identity span apex {len(ID)}, {counts(ID)}; ID;STEP apex {len(IS)}, equal to STEP: "
      f"{'yes' if set(IS) == set(STEP) else 'no'}; after the unitor: {'yes' if sorted(unitor) == sorted(STEP) else 'no'}")

def on_left(f): return lambda p: (p[0], p[1], (f((0, 0, p[2][0]))[2], p[2][1]))
def on_right(f): return lambda p: (p[0], p[1], (p[2][0], f((0, 0, p[2][1]))[2]))
def brackets(n): return 1 if n == 1 else sum(brackets(i) * brackets(n - i) for i in range(1, n))
F4 = comp(L, STEP)                   # (((s t) u) v)
short = [assoc(assoc(p)) for p in F4]
long = [on_right(assoc)(assoc(on_left(assoc)(p))) for p in F4]
print(f"pentagon: {brackets(4)} bracketings of 4 spans; on {len(F4)} points the 2-step route equals the 3-step route: {'yes' if short == long else 'no'}")

def mu(p, rule): return (p[0], p[1], rule(p[2]))     # a candidate STEP;STEP => STEP
seen = lambda d: "b" if "b" in d else "a"
parity = lambda d: "b" if d.count("b") == 1 else "a"
for name, rule in [("seen a b", seen), ("odd number of b", parity)]:
    off = [p for p in S2 if mu(p, rule) not in STEP]
    print(f"mu = {name}: pairs landing off STEP {len(off)} of {len(S2)}" + (f", {off[0]}" if off else ""))
mu_ok = all(mu(p, seen) in STEP for p in S2)
first = [mu((p[0], p[1], (seen(p[2][0]), p[2][1])), seen) for p in L]
then = [mu((p[0], p[1], (p[2][0], seen(p[2][1]))), seen) for p in map(assoc, L)]
assoc_ok = sum(x == y for x, y in zip(first, then))
units = sum(mu((p[0], p[1], ("a", p[2])), seen) == p and mu((p[0], p[1], (p[2], "a")), seen) == p for p in STEP)
print(f"monad laws: associativity on {len(L)} triples {assoc_ok}; unit laws on {len(STEP)} points {units}")

# Part 2.  Six rearrangements of 3 slots; c(p, q) is p after q.
G = [(0, 1, 2), (1, 0, 2), (0, 2, 1), (2, 1, 0), (1, 2, 0), (2, 0, 1)]
NAME = dict(zip(G, ["e", "s", "t", "u", "r", "r2"]))
def c(p, q): return tuple(p[q[i]] for i in range(3))
V = [(1, 0), (0, 1), (1, 1)]          # the nonzero vectors of F2 x F2
gl = set()
for k in range(16):                  # every 2-by-2 matrix over F2, entries k's four bits
    m = [(k >> i) & 1 for i in range(4)]
    im = [((m[0] * v[0] + m[1] * v[1]) % 2, (m[2] * v[0] + m[3] * v[1]) % 2) for v in V]
    if len(set(im)) == 3 and (0, 0) not in im: gl.add(tuple(V.index(w) for w in im))
print(f"invertible 2-by-2 matrices over F2: {len(gl)}, each a rearrangement of the 3 nonzero vectors; "
      f"all 6 rearrangements appear: {'yes' if gl == set(G) else 'no'}")
homs = []
for k in range(6 ** 6):              # every function G -> G, kept if it respects composing
    h = {G[i]: G[(k // 6 ** i) % 6] for i in range(6)}
    if all(h[c(p, q)] == c(h[p], h[q]) for p in G for q in G): homs.append(h)
cells = [(f, g, k) for f in range(len(homs)) for g in range(len(homs)) for k in G
         if all(c(homs[g][x], k) == c(k, homs[f][x]) for x in G)]
print(f"functors G -> G (homomorphisms): {len(homs)}; natural transformations: {len(cells)}")
two = sum(1 for a in cells for b in cells if c(b[2], homs[b[0]][a[2]]) == c(homs[b[1]][a[2]], b[2]))
bad_h = sum(1 for a in cells for b in cells if not all(c(homs[b[1]][homs[a[1]][x]], c(b[2], a[2]))
            == c(c(b[2], a[2]), homs[b[0]][homs[a[0]][x]]) for x in G))
print(f"horizontal composite, two formulas agree: {two} of {len(cells) ** 2}; "
      f"beta alpha without pushing alpha along h, not natural: {bad_h}")
quads = good = good_bad = 0
for a in cells:
    for a2 in [z for z in cells if z[0] == a[1]]:
        for b in cells:
            for b2 in [z for z in cells if z[0] == b[1]]:
                h, h1 = homs[b[0]], homs[b[1]]
                lhs = c(c(b2[2], b[2]), h[c(a2[2], a[2])])
                rhs = c(c(b2[2], h1[a2[2]]), c(b[2], h[a[2]]))
                quads += 1; good += lhs == rhs
                good_bad += c(c(b2[2], b[2]), c(a2[2], a[2])) == c(c(b2[2], a2[2]), c(b[2], a[2]))
print(f"interchange: {good} of {quads} quadruples agree; with beta alpha instead: {good_bad} agree")
sign = {p: (G[1] if NAME[p] in "stu" else G[0]) for p in G}          # odd moves to s, even to e
h1 = {p: c(c(G[2], sign[p]), G[2]) for p in G}                       # sign, conjugated by t
s, t, r = G[1], G[2], G[4]
lhs, hta = c(c(r, t), sign[c(t, s)]), c(t, s)
rhs = c(c(r, h1[t]), c(t, sign[s]))
print(f"worked quadruple: alpha = s, alpha' = t, beta = t, beta' = r, h = sign: alpha'alpha = {NAME[hta]}, h(alpha'alpha) = "
      f"{NAME[sign[hta]]}, beta'beta = {NAME[c(r, t)]}, left = {NAME[lhs]}; h'(alpha') = {NAME[h1[t]]}, "
      f"beta'h'(alpha') = {NAME[c(r, h1[t])]}, beta h(alpha) = {NAME[c(t, sign[s])]}, right = {NAME[rhs]}")

assert counts(S2) == mul(M, M) == runs(2) and len(S2) == 8             # pullback, matrix, machine
assert counts(L) == counts(R) == mul(mul(M, M), M) == runs(3) and len(L) == 16
assert set(L) != set(R) and ok_assoc and short == long                  # iso, not equal; pentagon
assert mu_ok and assoc_ok == 16 and units == 4                          # STEP is a monad: a category
assert len(homs) == 10 and len(cells) == len(homs) * 6 and sign in homs and h1 in homs and gl == set(G)
assert " ".join(NAME[v] for v in (hta, sign[hta], c(r, t), lhs, h1[t], c(r, h1[t]), c(t, sign[s]), rhs)) == "r2 e s s u t r2 s"
assert two == len(cells) ** 2 and good == quads == (10 * 6 * 6) ** 2 and lhs == rhs
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
span STEP: apex 4, count matrix [[1, 1], [0, 2]]
STEP;STEP by pullback: apex 8, count matrix [[1, 3], [0, 4]]
matrix square [[1, 3], [0, 4]]; runs on 2-letter words [[1, 3], [0, 4]]
plain product, no matching: apex 16; entrywise square: apex 6
(STEP;STEP);STEP apex 16, [[1, 7], [0, 8]]; STEP;(STEP;STEP) apex 16, [[1, 7], [0, 8]]
matrix cube [[1, 7], [0, 8]]; runs on 3-letter words [[1, 7], [0, 8]]
one run on abb from state 1: left (1, 2, (('a', 'b'), 'b')), right (1, 2, ('a', ('b', 'b')))
the two bracketings are equal sets: no; points in common: 0
associator matches the 16 points one for one, feet kept: yes
identity span apex 2, [[1, 0], [0, 1]]; ID;STEP apex 4, equal to STEP: no; after the unitor: yes
pentagon: 5 bracketings of 4 spans; on 32 points the 2-step route equals the 3-step route: yes
mu = seen a b: pairs landing off STEP 0 of 8
mu = odd number of b: pairs landing off STEP 1 of 8, (1, 2, ('b', 'b'))
monad laws: associativity on 16 triples 16; unit laws on 4 points 4
invertible 2-by-2 matrices over F2: 6, each a rearrangement of the 3 nonzero vectors; all 6 rearrangements appear: yes
functors G -> G (homomorphisms): 10; natural transformations: 60
horizontal composite, two formulas agree: 3600 of 3600; beta alpha without pushing alpha along h, not natural: 1620
interchange: 129600 of 129600 quadruples agree; with beta alpha instead: 64800 agree
worked quadruple: alpha = s, alpha' = t, beta = t, beta' = r, h = sign: alpha'alpha = r2, h(alpha'alpha) = e, beta'beta = s, left = s; h'(alpha') = u, beta'h'(alpha') = t, beta h(alpha) = r2, right = s
ALL CHECKS PASS
```

### Rust

```rust
// 2-categories and bicategories -- the check behind the card.  std only.
// Part 1, spans of finite sets: a span is its list of apex points (left foot,
// right foot, label); composing is the pullback.  The span is the machine
// "has a b appeared?": state 1 = no b yet, state 2 = a b seen; letters a, b.
// Part 2, the 2-category of categories on one-object categories (groups).
#[derive(Clone, PartialEq, Debug)]
enum Lb { L(&'static str), P(Box<Lb>, Box<Lb>) }
type Pt = (usize, usize, Lb);
fn pair(x: &Lb, y: &Lb) -> Lb { Lb::P(Box::new(x.clone()), Box::new(y.clone())) }
fn sl(l: &Lb) -> String { match l { Lb::L(s) => format!("'{}'", s), Lb::P(x, y) => format!("({}, {})", sl(x), sl(y)) } }
fn sp(p: &Pt) -> String { format!("({}, {}, {})", p.0, p.1, sl(&p.2)) }
fn parts(l: &Lb) -> (Lb, Lb) { match l { Lb::P(x, y) => ((**x).clone(), (**y).clone()), _ => panic!() } }
fn comp(s: &[Pt], t: &[Pt]) -> Vec<Pt> { // pullback: s then t where s's right foot is t's left foot
    let mut out = vec![];
    for a in s { for b in t { if a.1 == b.0 { out.push((a.0, b.1, pair(&a.2, &b.2))); } } }
    out
}
type Mx = [[usize; 2]; 2];
fn counts(s: &[Pt]) -> Mx { let mut m = [[0; 2]; 2]; for p in s { m[p.0 - 1][p.1 - 1] += 1; } m }
fn mul(a: &Mx, b: &Mx) -> Mx {
    let mut m = [[0; 2]; 2];
    for i in 0..2 { for j in 0..2 { for k in 0..2 { m[i][j] += a[i][k] * b[k][j]; } } }
    m
}
fn sm(m: &Mx) -> String { format!("[[{}, {}], [{}, {}]]", m[0][0], m[0][1], m[1][0], m[1][1]) }
fn runs(n: u32) -> Mx { // third road: run the machine on every word of length n
    let mut m = [[0; 2]; 2];
    for x in 1..3 { for w in 0..(1usize << n) {
        let mut q = x;
        for i in 0..n { if (w >> i) & 1 == 1 { q = 2; } }
        m[x - 1][q - 1] += 1;
    } }
    m
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn has(s: &[Pt], p: &Pt) -> bool { s.iter().any(|q| q == p) }
fn same(a: &[Pt], b: &[Pt]) -> bool { a.len() == b.len() && a.iter().all(|p| has(b, p)) && b.iter().all(|p| has(a, p)) }
fn assoc(p: &Pt) -> Pt { let (xy, z) = parts(&p.2); let (x, y) = parts(&xy); (p.0, p.1, pair(&x, &pair(&y, &z))) }
fn lab(p: &Pt) -> Lb { p.2.clone() }
fn on_left(f: fn(&Pt) -> Pt, p: &Pt) -> Pt { let (x, y) = parts(&p.2); (p.0, p.1, pair(&lab(&f(&(0, 0, x))), &y)) }
fn on_right(f: fn(&Pt) -> Pt, p: &Pt) -> Pt { let (x, y) = parts(&p.2); (p.0, p.1, pair(&x, &lab(&f(&(0, 0, y))))) }
fn brackets(n: usize) -> usize { if n == 1 { 1 } else { (1..n).map(|i| brackets(i) * brackets(n - i)).sum() } }
fn nb(l: &Lb) -> usize { let (x, y) = parts(l); [x, y].iter().filter(|z| **z == Lb::L("b")).count() }
fn seen(l: &Lb) -> Lb { Lb::L(if nb(l) > 0 { "b" } else { "a" }) }
fn parity(l: &Lb) -> Lb { Lb::L(if nb(l) == 1 { "b" } else { "a" }) }
fn mu(p: &Pt, rule: fn(&Lb) -> Lb) -> Pt { (p.0, p.1, rule(&p.2)) }

const G: [[usize; 3]; 6] = [[0, 1, 2], [1, 0, 2], [0, 2, 1], [2, 1, 0], [1, 2, 0], [2, 0, 1]];
const NAME: [&str; 6] = ["e", "s", "t", "u", "r", "r2"];
fn c(p: usize, q: usize) -> usize { // p after q, as indices into G
    let t = [G[p][G[q][0]], G[p][G[q][1]], G[p][G[q][2]]];
    (0..6).find(|&i| G[i] == t).unwrap()
}

fn main() {
    let a = Lb::L("a"); let b = Lb::L("b");
    let step: Vec<Pt> = vec![(1, 1, a.clone()), (1, 2, b.clone()), (2, 2, a.clone()), (2, 2, b.clone())];
    let m = counts(&step);
    let s2 = comp(&step, &step);
    println!("span STEP: apex {}, count matrix {}", step.len(), sm(&m));
    println!("STEP;STEP by pullback: apex {}, count matrix {}", s2.len(), sm(&counts(&s2)));
    println!("matrix square {}; runs on 2-letter words {}", sm(&mul(&m, &m)), sm(&runs(2)));
    let ent: usize = m.iter().flatten().map(|x| x * x).sum();
    println!("plain product, no matching: apex {}; entrywise square: apex {}", step.len() * step.len(), ent);
    let (l, r) = (comp(&s2, &step), comp(&step, &s2));
    println!("(STEP;STEP);STEP apex {}, {}; STEP;(STEP;STEP) apex {}, {}", l.len(), sm(&counts(&l)), r.len(), sm(&counts(&r)));
    let cube = mul(&mul(&m, &m), &m);
    println!("matrix cube {}; runs on 3-letter words {}", sm(&cube), sm(&runs(3)));
    println!("one run on abb from state 1: left {}, right {}", sp(&l[3]), sp(&r[3]));
    let common = l.iter().filter(|p| has(&r, p)).count();
    println!("the two bracketings are equal sets: {}; points in common: {}", yn(same(&l, &r)), common);
    let img: Vec<Pt> = l.iter().map(assoc).collect();
    let distinct = (0..img.len()).all(|i| (0..i).all(|j| img[i] != img[j]));
    let ok_assoc = same(&img, &r) && distinct;
    println!("associator matches the {} points one for one, feet kept: {}", l.len(), yn(ok_assoc));
    let id: Vec<Pt> = vec![(1, 1, Lb::L("id")), (2, 2, Lb::L("id"))];
    let is = comp(&id, &step);
    let unitor: Vec<Pt> = is.iter().map(|p| (p.0, p.1, parts(&p.2).1)).collect();
    println!("identity span apex {}, {}; ID;STEP apex {}, equal to STEP: {}; after the unitor: {}",
        id.len(), sm(&counts(&id)), is.len(), yn(same(&is, &step)), yn(same(&unitor, &step)));
    let f4 = comp(&l, &step);
    let short: Vec<Pt> = f4.iter().map(|p| assoc(&assoc(p))).collect();
    let long: Vec<Pt> = f4.iter().map(|p| on_right(assoc, &assoc(&on_left(assoc, p)))).collect();
    println!("pentagon: {} bracketings of 4 spans; on {} points the 2-step route equals the 3-step route: {}",
        brackets(4), f4.len(), yn(short == long));
    let rules: [(&str, fn(&Lb) -> Lb); 2] = [("seen a b", seen), ("odd number of b", parity)];
    for (name, rule) in rules {
        let off: Vec<&Pt> = s2.iter().filter(|p| !has(&step, &mu(p, rule))).collect();
        let tail = if off.is_empty() { String::new() } else { format!(", {}", sp(off[0])) };
        println!("mu = {}: pairs landing off STEP {} of {}{}", name, off.len(), s2.len(), tail);
    }
    let mu_ok = s2.iter().all(|p| has(&step, &mu(p, seen)));
    let mut assoc_ok = 0;
    for p in &l {
        let (xy, z) = parts(&p.2);
        let first = mu(&(p.0, p.1, pair(&seen(&xy), &z)), seen);
        let q = assoc(p); let (x, yz) = parts(&q.2);
        let then = mu(&(q.0, q.1, pair(&x, &seen(&yz))), seen);
        if first == then { assoc_ok += 1; }
    }
    let units = step.iter().filter(|p| mu(&(p.0, p.1, pair(&a, &p.2)), seen) == **p
        && mu(&(p.0, p.1, pair(&p.2, &a)), seen) == **p).count();
    println!("monad laws: associativity on {} triples {}; unit laws on {} points {}", l.len(), assoc_ok, step.len(), units);

    let v = [(1, 0), (0, 1), (1, 1)]; // the nonzero vectors of F2 x F2
    let mut gl: Vec<[usize; 3]> = vec![];
    for k in 0..16 { // every 2-by-2 matrix over F2, entries k's four bits
        let e: Vec<usize> = (0..4).map(|i| (k >> i) & 1).collect();
        let im: Vec<(usize, usize)> = v.iter().map(|w| ((e[0] * w.0 + e[1] * w.1) % 2, (e[2] * w.0 + e[3] * w.1) % 2)).collect();
        let ok = !im.contains(&(0, 0)) && im[0] != im[1] && im[0] != im[2] && im[1] != im[2];
        if ok { gl.push([0, 1, 2].map(|i| v.iter().position(|w| *w == im[i]).unwrap())); }
    }
    let gl_all = gl.len() == 6 && G.iter().all(|g| gl.contains(g));
    println!("invertible 2-by-2 matrices over F2: {}, each a rearrangement of the 3 nonzero vectors; all 6 rearrangements appear: {}", gl.len(), yn(gl_all));
    let mut homs: Vec<[usize; 6]> = vec![];
    for k in 0..6usize.pow(6) { // every function G -> G, kept if it respects composing
        let h: [usize; 6] = [0, 1, 2, 3, 4, 5].map(|i| (k / 6usize.pow(i as u32)) % 6);
        if (0..6).all(|p| (0..6).all(|q| h[c(p, q)] == c(h[p], h[q]))) { homs.push(h); }
    }
    let mut cells: Vec<(usize, usize, usize)> = vec![];
    for f in 0..homs.len() { for g in 0..homs.len() { for k in 0..6 {
        if (0..6).all(|x| c(homs[g][x], k) == c(k, homs[f][x])) { cells.push((f, g, k)); }
    } } }
    println!("functors G -> G (homomorphisms): {}; natural transformations: {}", homs.len(), cells.len());
    let (mut two, mut bad_h) = (0, 0);
    for x in &cells { for y in &cells {
        if c(y.2, homs[y.0][x.2]) == c(homs[y.1][x.2], y.2) { two += 1; }
        let ya = c(y.2, x.2);
        if !(0..6).all(|z| c(homs[y.1][homs[x.1][z]], ya) == c(ya, homs[y.0][homs[x.0][z]])) { bad_h += 1; }
    } }
    println!("horizontal composite, two formulas agree: {} of {}; beta alpha without pushing alpha along h, not natural: {}", two, cells.len() * cells.len(), bad_h);
    let (mut quads, mut good, mut good_bad) = (0usize, 0usize, 0usize);
    for x in &cells { for x2 in cells.iter().filter(|z| z.0 == x.1) {
        for y in &cells { for y2 in cells.iter().filter(|z| z.0 == y.1) {
            let (h, h1) = (&homs[y.0], &homs[y.1]);
            let lhs = c(c(y2.2, y.2), h[c(x2.2, x.2)]);
            let rhs = c(c(y2.2, h1[x2.2]), c(y.2, h[x.2]));
            quads += 1; if lhs == rhs { good += 1; }
            if c(c(y2.2, y.2), c(x2.2, x.2)) == c(c(y2.2, x2.2), c(y.2, x.2)) { good_bad += 1; }
        } }
    } }
    println!("interchange: {} of {} quadruples agree; with beta alpha instead: {} agree", good, quads, good_bad);
    let sign: [usize; 6] = [0, 1, 1, 1, 0, 0]; // odd moves to s, even to e
    let h1: [usize; 6] = sign.map(|p| c(c(2, p), 2)); // sign, conjugated by t
    let (s, t, rr) = (1, 2, 4);
    let hta = c(t, s);
    let lhs = c(c(rr, t), sign[hta]);
    let rhs = c(c(rr, h1[t]), c(t, sign[s]));
    println!("worked quadruple: alpha = s, alpha' = t, beta = t, beta' = r, h = sign: alpha'alpha = {}, h(alpha'alpha) = {}, beta'beta = {}, left = {}; h'(alpha') = {}, beta'h'(alpha') = {}, beta h(alpha) = {}, right = {}",
        NAME[hta], NAME[sign[hta]], NAME[c(rr, t)], NAME[lhs], NAME[h1[t]], NAME[c(rr, h1[t])], NAME[c(t, sign[s])], NAME[rhs]);

    assert!(counts(&s2) == mul(&m, &m) && mul(&m, &m) == runs(2) && s2.len() == 8); // pullback, matrix, machine
    assert!(counts(&l) == counts(&r) && counts(&l) == cube && cube == runs(3) && l.len() == 16);
    assert!(!same(&l, &r) && ok_assoc && short == long); // iso, not equal; pentagon
    assert!(mu_ok && assoc_ok == 16 && units == 4); // STEP is a monad: a category
    assert!(homs.len() == 10 && cells.len() == homs.len() * 6 && homs.contains(&sign) && homs.contains(&h1) && gl_all);
    assert!([hta, sign[hta], c(rr, t), lhs, h1[t], c(rr, h1[t]), c(t, sign[s]), rhs].map(|v| NAME[v]) == ["r2", "e", "s", "s", "u", "t", "r2", "s"]); // by hand
    assert!(two == cells.len() * cells.len() && good == quads && quads == (10 * 6 * 6usize).pow(2) && lhs == rhs);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
span STEP: apex 4, count matrix [[1, 1], [0, 2]]
STEP;STEP by pullback: apex 8, count matrix [[1, 3], [0, 4]]
matrix square [[1, 3], [0, 4]]; runs on 2-letter words [[1, 3], [0, 4]]
plain product, no matching: apex 16; entrywise square: apex 6
(STEP;STEP);STEP apex 16, [[1, 7], [0, 8]]; STEP;(STEP;STEP) apex 16, [[1, 7], [0, 8]]
matrix cube [[1, 7], [0, 8]]; runs on 3-letter words [[1, 7], [0, 8]]
one run on abb from state 1: left (1, 2, (('a', 'b'), 'b')), right (1, 2, ('a', ('b', 'b')))
the two bracketings are equal sets: no; points in common: 0
associator matches the 16 points one for one, feet kept: yes
identity span apex 2, [[1, 0], [0, 1]]; ID;STEP apex 4, equal to STEP: no; after the unitor: yes
pentagon: 5 bracketings of 4 spans; on 32 points the 2-step route equals the 3-step route: yes
mu = seen a b: pairs landing off STEP 0 of 8
mu = odd number of b: pairs landing off STEP 1 of 8, (1, 2, ('b', 'b'))
monad laws: associativity on 16 triples 16; unit laws on 4 points 4
invertible 2-by-2 matrices over F2: 6, each a rearrangement of the 3 nonzero vectors; all 6 rearrangements appear: yes
functors G -> G (homomorphisms): 10; natural transformations: 60
horizontal composite, two formulas agree: 3600 of 3600; beta alpha without pushing alpha along h, not natural: 1620
interchange: 129600 of 129600 quadruples agree; with beta alpha instead: 64800 agree
worked quadruple: alpha = s, alpha' = t, beta = t, beta' = r, h = sign: alpha'alpha = r2, h(alpha'alpha) = e, beta'beta = s, left = s; h'(alpha') = u, beta'h'(alpha') = t, beta h(alpha) = r2, right = s
ALL CHECKS PASS
```

### Lean

Lean proves the interchange law for all natural transformations and the span facts for all spans, then checks STEP's numbers.

- Take stacked natural transformations $`\alpha`$, $`\alpha'`$ from $`A`$ to $`B`$ and $`\beta`$, $`\beta'`$ from $`B`$ to $`C`$. Then the interchange law holds.
- Take spans $`S`$ from $`X`$ to $`Y`$ and $`T`$ from $`Y`$ to $`Z`$, with finite apexes and finite $`Y`$. Then $`M_{S;T} = M_S M_T`$.
- Take spans $`S`$, $`T`$, $`U`$ that compose in a row. Then the associator sends $`((s, t), u)`$ to $`(s, (t, u))`$, matching the two apexes one for one and keeping both legs.
- STEP has count matrix rows (1, 1), (0, 2), and STEP;STEP has an apex of 8 points with rows (1, 3), (0, 4).
- The matrix square has rows (1, 3), (0, 4), and the cube has rows (1, 7), (0, 8).
- Pairing every move with every move, with no matching, gives 16 points, not 8.

The unitor, pentagon, monad laws, 0 shared points and 129,600 group grids are left to the Python and Rust checks.

```lean
-- 2-categories: natural transformations obey the interchange law, and spans of finite sets compose by pullback, multiplying their count matrices and associating up to a leg-preserving bijection.
import Mathlib.CategoryTheory.Functor.Category
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Fintype.Prod

open CategoryTheory

universe v₁ v₂ v₃ u₁ u₂ u₃

/-! ## The 2-category of categories: the interchange law

Card notation: `α' · α` (vertical, stacked) is Mathlib's `α ≫ α'`, and `β * α`
(horizontal, side by side, from `h ∘ f` to `h' ∘ g`) is Mathlib's `α ◫ β : f ⋙ h ⟶ g ⋙ h'`,
whose component at `x` is `h'(α_x) ∘ β_{f(x)}` (`NatTrans.hcomp_app`). -/

section Cat

variable {A : Type u₁} [Category.{v₁} A] {B : Type u₂} [Category.{v₂} B]
  {C : Type u₃} [Category.{v₃} C]

/-- Interchange law for natural transformations: for `α : f ⇒ g`, `α' : g ⇒ g'` between functors
`A → B`, and `β : h ⇒ h'`, `β' : h' ⇒ h''` between functors `B → C`, stacking each column first
and then joining the columns gives the same 2-cell as joining each row first and then stacking:
`(β' · β) * (α' · α) = (β' * α') · (β * α)`. -/
theorem interchange_law {f g g' : A ⥤ B} {h h' h'' : B ⥤ C}
    (α : f ⟶ g) (α' : g ⟶ g') (β : h ⟶ h') (β' : h' ⟶ h'') :
    (α ≫ α') ◫ (β ≫ β') = (α ◫ β) ≫ (α' ◫ β') := by
  ext x
  simp [NatTrans.hcomp_app]

end Cat

/-! ## Spans of finite sets

A span from `X` to `Y` is an apex `S` with legs `σ : S → X` and `τ : S → Y`. Its count matrix
has entry `M_S(x, y)` = the number of apex points with `σ = x` and `τ = y`. Spans `S : X → Y` and
`T : Y → Z` compose by pullback: the apex of `S;T` is `{(s, t) : τ(s) = σ(t)}`. -/

section Spans

/-- The count matrix of a span `X ← S → Y`: entry `(x, y)` counts apex points over `x` and `y`. -/
def countMatrix {S X Y : Type*} [Fintype S] [DecidableEq X] [DecidableEq Y]
    (σ : S → X) (τ : S → Y) : Matrix X Y ℕ :=
  fun x y => Fintype.card {s : S // σ s = x ∧ τ s = y}

/-- Composing spans of finite sets by pullback multiplies their count matrices:
`M_{S;T}(x, z) = ∑_y M_S(x, y) M_T(y, z)`, that is `M_{S;T} = M_S M_T`. -/
theorem span_composite_count_matrix {X Y Z S T : Type*} [Fintype S] [Fintype T] [Fintype Y]
    [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    (σ : S → X) (τ : S → Y) (σ' : T → Y) (τ' : T → Z) :
    countMatrix (fun p : {p : S × T // τ p.1 = σ' p.2} => σ p.1.1) (fun p => τ' p.1.2) =
      countMatrix σ τ * countMatrix σ' τ' := by
  ext x z
  simp only [countMatrix, Matrix.mul_apply]
  rw [show (∑ y, Fintype.card {s : S // σ s = x ∧ τ s = y} *
      Fintype.card {t : T // σ' t = y ∧ τ' t = z}) =
      Fintype.card (Σ y, {s : S // σ s = x ∧ τ s = y} × {t : T // σ' t = y ∧ τ' t = z}) by
    simp [Fintype.card_sigma, Fintype.card_prod]]
  exact Fintype.card_congr
    { toFun := fun q => ⟨τ q.1.1.1, ⟨q.1.1.1, q.2.1, rfl⟩, ⟨q.1.1.2, q.1.2.symm, q.2.2⟩⟩
      invFun := fun r => ⟨⟨(r.2.1.1, r.2.2.1), r.2.1.2.2.trans r.2.2.2.1.symm⟩,
        r.2.1.2.1, r.2.2.2.2⟩
      left_inv := by rintro ⟨⟨⟨s, t⟩, h⟩, hx, hz⟩; rfl
      right_inv := by rintro ⟨y, ⟨s, hs1, rfl⟩, ⟨t, ht1, ht2⟩⟩; rfl }

/-- Spans compose associatively up to a chosen invertible 2-cell: the apexes of `(S;T);U` and
`S;(T;U)` (points `((s, t), u)` and `(s, (t, u))`) are matched one for one by a bijection that
keeps both legs, the associator `((s, t), u) ↦ (s, (t, u))`. -/
theorem span_associator {X Y Z W S T U : Type*}
    (σ : S → X) (τ : S → Y) (σ' : T → Y) (τ' : T → Z) (σ'' : U → Z) (τ'' : U → W) :
    ∃ e : {q : {p : S × T // τ p.1 = σ' p.2} × U // τ' q.1.1.2 = σ'' q.2} ≃
        {q : S × {p : T × U // τ' p.1 = σ'' p.2} // τ q.1 = σ' q.2.1.1},
      ∀ q, (e q).1.1 = q.1.1.1.1 ∧ (e q).1.2.1.1 = q.1.1.1.2 ∧ (e q).1.2.1.2 = q.1.2 ∧
        σ (e q).1.1 = σ q.1.1.1.1 ∧ τ'' (e q).1.2.1.2 = τ'' q.1.2 := by
  refine ⟨
    { toFun := fun q => ⟨⟨q.1.1.1.1, ⟨⟨q.1.1.1.2, q.1.2⟩, q.2⟩⟩, q.1.1.2⟩
      invFun := fun q => ⟨⟨⟨⟨q.1.1, q.1.2.1.1⟩, q.2⟩, q.1.2.1.2⟩, q.1.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }, ?_⟩
  intro q
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end Spans

/-! ## The card's span STEP: the machine "has a b appeared?"

States 1, 2 are `0, 1 : Fin 2`. The 4 moves: a at 1 (1 → 1), b at 1 (1 → 2), a at 2 (2 → 2),
b at 2 (2 → 2). -/

/-- The "from" leg of STEP. -/
def stepFrom : Fin 4 → Fin 2 := ![0, 0, 1, 1]
/-- The "to" leg of STEP. -/
def stepTo : Fin 4 → Fin 2 := ![0, 1, 1, 1]

-- STEP has count matrix with rows (1, 1), (0, 2).
example : countMatrix stepFrom stepTo = !![1, 1; 0, 2] := by decide
-- STEP;STEP by pullback has an apex of 8 points ...
example : Fintype.card {p : Fin 4 × Fin 4 // stepTo p.1 = stepFrom p.2} = 8 := by decide
-- ... and count matrix with rows (1, 3), (0, 4).
example : countMatrix (fun p : {p : Fin 4 × Fin 4 // stepTo p.1 = stepFrom p.2} => stepFrom p.1.1)
    (fun p => stepTo p.1.2) = !![1, 3; 0, 4] := by decide
-- The matrix square and the matrix cube (16 three-move runs).
example : (!![1, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℕ) * !![1, 1; 0, 2] = !![1, 3; 0, 4] := by decide
example : (!![1, 3; 0, 4] : Matrix (Fin 2) (Fin 2) ℕ) * !![1, 1; 0, 2] = !![1, 7; 0, 8] := by decide
-- Plain product with no matching: 16 points, not 8.
example : Fintype.card (Fin 4 × Fin 4) = 16 := by decide

#print axioms interchange_law
#print axioms span_composite_count_matrix
#print axioms span_associator
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'interchange_law' depends on axioms: [propext, Classical.choice, Quot.sound]
'span_composite_count_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
'span_associator' depends on axioms: [Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: add a third letter c that acts like a, as the moves `(1, 1, "c")` and `(2, 2, "c")`. The apex grows to 6 with rows (2, 1), (0, 3); the composite has 18 points, rows (4, 5), (0, 9). The machine road still reads two letters and prints (1, 3), (0, 4), so the first assert stops the run.
> - Guess first: in the interchange loop, write `h1[` for `h[` in `lhs`. Only 77,760 of 129,600 grids agree, and the last assert fires.
> - Guess first: compute `rhs` with the other horizontal formula, `c(c(homs[b2[1]][a2[2]], b2[2]), c(h1[a[2]], b[2]))`. Step 1 says nothing changes: still 129,600 of 129,600.
> - Guess first: in the `mu_ok` line, write `parity` for `seen`. The 1 bad run, (1, 2, (b, b)), makes the fourth assert fire.

---

## The usual mistake

> [!warning]
> **Treating a bicategory as a 2-category.** Spans compose associatively only up to the associator. The two bracketings of a three-letter run on STEP share 0 of 16 points. Code that tests composites of spans, tables or tensor products for equality will report a failure where the structure is fine. Compare through the chosen match instead.
>
> - **Composing 2-cells side by side without whiskering.** Using $`\beta \circ \alpha`$ for the horizontal composite gives 1,620 non-natural pairs out of 3,600, and interchange then holds in only 64,800 of 129,600 grids.
> - **Composing spans by product.** Pairing all moves gives 16 points instead of 8; the extra pairs are ones whose middle states do not match.
> - **Multiplying count matrices entry by entry.** That gives 6 two-letter runs; the true count is 8.
> - **Calling any multiplication a monad.** "Odd number of b" is associative with a unit, yet sends the run (b, b) from 1 to 2 onto an a-move from 1 to 2, which does not exist.

---

## Where you meet it in real life

- **Counting runs and routes.** The count matrix of a machine or a network, raised to the n-th power, counts its n-step runs. Composing spans of finite sets is that rule with the runs kept, not only counted.
- **Databases.** A many-to-many link table is a span, and joining link tables is composing them. Query planners regroup joins freely because, as here, the bracketings differ only by a reshuffle of columns.
- **Generic code.** Reversing every inner list of a list of lists and reversing the outer list is a horizontal composite of natural transformations; its two formulas say the order does not matter.
- **Algebra.** A monoidal category, such as vector spaces over F2 with the tensor product, is a bicategory with one object ([Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md)). Its tensor is associative only up to the same kind of reshuffle.

> **Say it back**
> A 2-category has objects, arrows and arrows between arrows. Arrows between arrows compose stacked and side by side, and the interchange law makes a grid's answer independent of the order; for natural transformations it follows from naturality, and it holds on all 129,600 grids for a group of 6. Spans of finite sets compose by pullback, which multiplies their count matrices: the machine's (1, 1), (0, 2) squares to (1, 3), (0, 4), 8 runs. Two bracketings of a triple composite share no point but match through the associator, so spans form a bicategory. A monad in spans is a category, and the machine's moves are one.

---

## What this builds on

- [Natural transformations and Yoneda](../07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): the 2-cells of Cat and the naturality square that proves interchange.
- [Pullbacks and pushouts](../07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md): the composite of spans, and its sum of fibre products.
- [Adjunctions](../07-Category%20Theory%20in%20Outline/06-adjunctions.md): unit, counit and triangle identities, which this card moves into any 2-category.
- [Enriched categories](08-enriched-categories.md): categories whose hom-sets carry structure; a 2-category is a category enriched in categories.
- [Equivalence of categories](../07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): "the same up to isomorphism", the model for biequivalence, the sense in which a bicategory matches a 2-category.
- [Finite automata](../01-Models%20of%20Computation/01-finite-automata-and-regular-languages.md): the two-state machine whose moves form the span.
- [Groupoids](01-groupoids-and-the-fundamental-groupoid.md): a group as a category with one object.
- [Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md): the monads that Step 6 places inside a 2-category.

## Where this goes next

- [Fibrations](10-grothendieck-fibrations.md): the next card; a family of categories indexed by another category, glued into one, where the gluing holds only up to isomorphism, as composition does in a bicategory.
- [Kan extensions](../07-Category%20Theory%20in%20Outline/12-kan-extensions.md): met earlier in Cat; they are defined by a universal 2-cell, so with this card's 2-cells the same definition works inside any 2-category.
- [Morita equivalence](../../22-Algebraic%20geometry/12-Noncommutative%20Rings/05-morita-equivalence.md): rings, bimodules and their maps form a bicategory, and two rings are Morita equivalent when they are equivalent inside it.

This card composes arrows between arrows; it leaves open what happens one level up, where the pentagon itself holds only up to a further arrow, and how far that tower goes.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Bénabou, Jean. "Introduction to bicategories." In *Reports of the Midwest Category Seminar*, Lecture Notes in Mathematics 47, Springer, 1967, 1–77. [doi:10.1007/BFb0074299](https://doi.org/10.1007/BFb0074299). Defines bicategories, with spans as a main example and monads in spans as categories.
- Mac Lane, Saunders. *Categories for the Working Mathematician*. Graduate Texts in Mathematics 5. 2nd ed. Springer, 1998. [doi:10.1007/978-1-4757-4721-8](https://doi.org/10.1007/978-1-4757-4721-8). Chapter XII: 2-categories, horizontal composition, the interchange law and bicategories.
- Mac Lane, Saunders, and Robert Paré. "Coherence for bicategories and indexed categories." *Journal of Pure and Applied Algebra* 37 (1985): 59–80. [doi:10.1016/0022-4049(85)90087-8](https://doi.org/10.1016/0022-4049(85)90087-8). The coherence theorem: every bicategory is biequivalent to a 2-category.
- Johnson, Niles, and Donald Yau. *2-Dimensional Categories*. Oxford University Press, 2021. [doi:10.1093/oso/9780198871378.001.0001](https://doi.org/10.1093/oso/9780198871378.001.0001). A full modern treatment: bicategories, pasting, adjunctions and monads inside them, and coherence.
- Lack, Stephen. "A 2-Categories Companion." In *Towards Higher Categories*, IMA Volumes in Mathematics and its Applications 152, Springer, 2010, 105–191. [doi:10.1007/978-1-4419-1524-5_4](https://doi.org/10.1007/978-1-4419-1524-5_4). A short survey of 2-categories, with monads and adjunctions inside a 2-category.
