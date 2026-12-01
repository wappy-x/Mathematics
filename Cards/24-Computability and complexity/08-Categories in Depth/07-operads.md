# Operads: operations with many inputs, plugged into one another, and the algebras they describe

[Syllabus](../../../SYLLABUS.md) → [Computability and complexity](../README.md) → [Categories in Depth](../README.md#s08) → Operads

---

## General Overview

A text editor joins three pieces of a word: "un", "lock" and "ed". Joining is one operation with three inputs. The order of the inputs matters: the 6 orders give 6 different strings, from "unlocked" to "edlockun". The brackets do not: (un lock) ed and un (lock ed) both give "unlocked".

Adding 2, 3 and 5 is also an operation with three inputs. Here neither order nor brackets matter: all 6 orders and both bracketings give 10. There is only 1 way to add three numbers.

A computer adding 0.1, 0.2, 0.3 and 0.4 in parallel splits the job into a tree of pairwise sums. Four inputs allow 5 trees. Four of them give 1.0, but 0.1 + (0.2 + (0.3 + 0.4)) gives 0.9999999999999999, because computer arithmetic rounds at each step.

An **operad** is the bookkeeping behind all three cases. For each n it lists the operations with n inputs, how to plug one into another, and what renaming the inputs does. An algebra is a set where those operations act.

**An operad lists the operations of every arity with rules for plugging and renaming, an algebra is a set where they act, and counting the operations counts what the algebra can say: n! for associative joining, 1 for commutative adding, and Catalan many bracketings when nothing is associative.**

**What kind of fact this is:** a definition, with counting theorems proved in Why it works. Stasheff's loop-space theorem (1963), May's recognition theorem (1972) and the link from little discs to braidings are stated with key steps, not proved.

### The picture: plugging one operation into another

```mermaid
flowchart BT
    x1["x1 = un"] --> j1["join, 2 inputs"]
    x2["x2 = lock"] --> j1
    j1 -->|"plugged into input 1"| j2["join, 2 inputs"]
    x3["x3 = ed"] --> j2
    j2 --> out["unlocked: one operation with 3 inputs"]
```

Two operations with 2 inputs, plugged together, make one operation with 3 inputs. The inner join runs first.

---

## The formula

The **arity** of an operation is its number of inputs. This card introduces $`P(n)`$, the set of operations of arity $`n`$ in an operad $`P`$. The symmetric group $`S_n`$ is the set of the $`n!`$ orders of $`n`$ things, with a member written $`\sigma`$ ([Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md)).

An **operad of sets** has four pieces:

1. **Operations:** a set $`P(n)`$ for each arity $`n = 1, 2, 3, \dots`$, and optionally $`P(0)`$ for constants such as a unit.
2. **A do-nothing operation** $`1 \in P(1)`$, which passes its input through.
3. **Plugging**, written $`\gamma`$ (gamma): feed $`k`$ operations into the $`k`$ inputs of one operation.
4. **Renaming:** an order $`\sigma`$ in $`S_n`$ turns $`p`$ in $`P(n)`$ into $`p \cdot \sigma`$, the same operation taking its inputs in the order $`\sigma`$.

```math
\gamma : P(k) \times P(n_1) \times \cdots \times P(n_k) \to P(n_1 + n_2 + \cdots + n_k)
```

**Read it aloud:** an operation with k inputs, with k operations plugged into them, is one operation whose arity is the total of theirs.

Three laws tie the pieces together. Plugging in stages equals plugging at once. Plugging in the do-nothing operation changes nothing. Renaming then plugging equals plugging then renaming the matching blocks of inputs.

The model is the **endomorphism operad** of a set $`X`$: $`\mathrm{End}_X(n)`$ is every function from $`X^n`$ (lists of $`n`$ members of $`X`$) to $`X`$, and plugging is substitution. For $`X = \{0, 1\}`$, $`\mathrm{End}_X(2)`$ has 16 members, the truth tables of two inputs.

An **algebra** over $`P`$ is a set $`X`$ with a map from $`P`$ to $`\mathrm{End}_X`$ that keeps plugging, the do-nothing operation and renaming. Each abstract operation becomes a real function on $`X`$.

The counts for three operads:

```math
\lvert \mathrm{Assoc}(n) \rvert = n!, \qquad \lvert \mathrm{Comm}(n) \rvert = 1, \qquad \lvert \mathrm{Mag}(n) \rvert = n! \times \mathrm{Cat}(n-1), \qquad \mathrm{Cat}(m) = \frac{C(2m,\, m)}{m+1}
```

**Read it aloud:** the associative operad has one operation per order of the inputs, the commutative operad has one in each arity, and with no law each order comes with Catalan of n minus 1 bracketings.

| Operad | Arity-n operations | Its algebras | Arity 3 | Arity 4 |
| --- | --- | --- | ---: | ---: |
| $`\mathrm{Assoc}`$ | the orders of $`x_1, \dots, x_n`$ | sets with an associative product; with $`P(0)`$, monoids | 6 | 24 |
| $`\mathrm{Comm}`$ | one point | sets with an associative, commutative product | 1 | 1 |
| $`\mathrm{Mag}`$ | orders with brackets | sets with any product, called magmas | 12 | 120 |
| $`A_\infty`$ | $`n!`$ copies of a shape $`K_n`$, one per order | products associative up to chosen paths | 6 intervals | 24 pentagons |

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`n`$, $`k`$ | arities: numbers of inputs | 3 for un, lock, ed | orders grow: 6, 24, 120 |
| $`x_1, \dots, x_n`$; $`L`$, $`M`$, $`R`$; $`e`$ | the inputs, in named slots; subtrees of a bracketing; a group's identity | un, lock, ed | — |
| $`P(n)`$, $`p`$, $`1`$ | the operations of arity $`n`$; one of them; the do-nothing one | $`\mathrm{Assoc}(3)`$: 6 orders | — |
| $`\gamma`$ | plugging | join into join: arity 2 + 1 = 3 | arities add |
| $`S_n`$, $`\sigma`$ | the $`n!`$ orders of $`n`$ things; one order | $`S_3`$: 6 orders | — |
| $`X`$, $`\mathrm{End}_X(n)`$, $`\mathbb{F}_2`$ | an algebra's set; all functions from $`X^n`$ to $`X`$; the field $`\{0, 1\}`$ with $`1 + 1 = 0`$ | $`\{0, 1\}`$: 16 binary operations | — |
| $`\mathrm{Assoc}`$, $`\mathrm{Comm}`$, $`\mathrm{Mag}`$ | the associative, commutative and free operads | 6, 1 and 12 operations of arity 3 | — |
| $`\mathrm{Cat}(m)`$, $`C(a, b)`$, $`B(n)`$ | the Catalan numbers; the choose-count; bracketings of $`n`$ inputs | $`B(4) = \mathrm{Cat}(3) = 5`$ | 14 for 5 inputs |
| $`K_n`$, $`A_\infty`$ | the associahedron, whose corners are bracketings; the operad with $`n!`$ copies of $`K_n`$ in arity $`n`$ | $`K_4`$ is a pentagon | $`K_5`$: 14 corners |
| $`E_1`$, $`E_2`$, $`E_n`$; $`a`$, $`b`$, $`c`$, $`d`$; $`t_1, t_2, t_3`$ | the little intervals, discs and $`n`$-cubes operads; loops, named like the inputs of a bracketing; switch times | switch times in eighths: 1, 2, 4 for ((ab)c)d | — |
| $`T_P`$, $`\coprod`$, $`\alpha`$ | the monad of free expressions built from $`P`$; disjoint union; evaluation | lists, bags | — |

Catalan numbers are written $`\mathrm{Cat}(m)`$, as on [Catalan numbers](../../04-Combinatorics%20and%20graphs/06-Lattice%20Paths%20and%20Catalan%20Numbers/03-catalan-numbers.md), because $`C(a, b)`$ is the choose-count. Many books write $`C_m`$.

### When it holds

- **Each input is used exactly once.** An operad cannot copy or delete inputs. In the house example, vector spaces over the two-member field $`\mathbb{F}_2`$, [Lawvere theories](04-lawvere-theories.md) counts 4 operations of arity 2: $`0`$, $`x_2`$, $`x_1`$ and $`x_1 + x_2`$. Only $`x_1 + x_2`$ uses each input once, and the law $`x_1 + x_1 = 0`$ copies an input.
- **Each operation has one output.** Copying needs several outputs, which a larger structure called a PROP allows.
- **Each law equates two operations on the same inputs.** Associativity qualifies. The group law $`x \cdot x^{-1} = e`$ (a member times its inverse gives the identity $`e`$) uses $`x`$ twice, so groups need a Lawvere theory.
- **Equal means exactly equal.** Float addition is not associative, so a parallel sum depends on its tree. A law that holds only up to a path calls for $`A_\infty`$ (Step 5).

---

## Why it works

### Step 0: an operation is a tree, and a law glues trees together

Build operations from one binary product by plugging. Each result is a binary tree whose leaves carry $`x_1, \dots, x_n`$ in some order. With no laws, different trees are different operations: that is $`\mathrm{Mag}`$. A law says two trees are one operation, so counting operations means counting trees after the laws glue some together.

### Step 1: bracketings are counted by Catalan numbers

Let $`B(n)`$ count the bracketings of $`n`$ inputs in a fixed order. The root splits the inputs into a left block of $`k`$ and a right block of $`n - k`$, each bracketed on its own:

```math
B(1) = 1, \qquad B(n) = \sum_{k=1}^{n-1} B(k)\, B(n-k)
```

**Read it aloud:** to bracket n inputs, choose where the last product splits them, then bracket each side.

This is the Catalan recurrence shifted by one, so $`B(n) = \mathrm{Cat}(n-1)`$. For 4 inputs, splits 1 + 3, 2 + 2 and 3 + 1 give 2 + 1 + 2 = 5: ((ab)c)d, (a(bc))d, (ab)(cd), a((bc)d) and a(b(cd)). Each bracketing takes any of the $`n!`$ orders, so $`\mathrm{Mag}(4)`$ has 24 × 5 = 120 operations.

### Step 2: associativity leaves one operation per order

A **re-bracketing** replaces $`(LM)R`$ by $`L(MR)`$ inside a tree, where $`L`$, $`M`$, $`R`$ are subtrees. It is one use of associativity. Every tree reaches the right comb $`x_1(x_2(x_3 \cdots))`$ by re-bracketings, so in $`\mathrm{Assoc}`$ all trees with the same leaf order are one operation.

Different orders stay different: joining strings is associative, and the 6 orders of un, lock and ed give 6 different words. So $`\lvert \mathrm{Assoc}(n) \rvert = n!`$, one operation per member of $`S_n`$.

<details>
<summary>Detailed proof: every bracketing reaches the right comb</summary>

Call the number of leaves left of the root the left size. If it is 1, the tree is $`x \cdot R`$; bring $`R`$ to the right comb by the same argument on fewer leaves.

If the left size is more than 1, the tree is $`(LM)R`$. One re-bracketing makes it $`L(MR)`$, whose left size is that of $`L`$, strictly smaller. The left size cannot fall below 1, so the process ends.

So any two trees with the same leaf order are joined through the right comb. Trees with different leaf orders give different strings on distinct letters, and the string algebra respects every re-bracketing, so those operations differ.

</details>

### Step 3: commutativity leaves one operation in each arity

Add the law $`x_1 x_2 = x_2 x_1`$. Swapping neighbouring inputs now changes nothing. Such swaps reach every order ([Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md)), so $`\lvert \mathrm{Comm}(n) \rvert = 1`$. Adding 2, 3 and 5 over 6 orders and 2 bracketings gives the single total 10.

### Step 4: algebras, and the monad behind them

An $`\mathrm{Assoc}`$-algebra is a set with one associative product: each order of $`n`$ inputs becomes their product in that order. With $`\mathrm{Assoc}(0)`$ as the empty product, it is a monoid ([Monoids and monads](../07-Category%20Theory%20in%20Outline/07-monoids-and-monads-for-programmers.md)). A $`\mathrm{Comm}`$-algebra adds commutativity.

On $`X = \{0, 1\}`$, 8 of the 16 binary operations are associative, and 6 of those are commutative. Exclusive or (xor) is one of the 6: it is addition in $`\mathbb{F}_2`$, so the house example is a $`\mathrm{Comm}`$-algebra under $`+`$.

Every operad $`P`$ gives a monad $`T_P`$ of free expressions ([Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md)). An expression is an operation with a list of inputs from $`X`$. Renaming the operation's inputs and reordering the list the same way give the same expression:

```math
T_P(X) = \coprod_{n} \left( P(n) \times X^n \right) / S_n
```

**Read it aloud:** a free expression is an operation of some arity n with n inputs from X, where a renaming matched by the same reordering counts once.

Here $`\coprod`$ is a disjoint union over arities. For $`\mathrm{Assoc}`$ the expressions are lists; for $`\mathrm{Comm}`$, bags. With $`X = \{a, b\}`$ at arity 3, $`\mathrm{Assoc}`$ gives 6 × 8 = 48 pairs in 8 classes, the $`2^3`$ lists. $`\mathrm{Comm}`$ gives 8 pairs in 4 bags: $`aaa`$, $`aab`$, $`abb`$, $`bbb`$.

<details>
<summary>Detailed proof: algebras over P are algebras for the monad T_P</summary>

A $`T_P`$-algebra is a map $`\alpha : T_P(X) \to X`$ that evaluates expressions, sends the do-nothing expression $`(1;\, x)`$ to $`x`$, and agrees whether a nested expression is flattened first or evaluated in stages.

Given a $`P`$-algebra, let $`\alpha(p;\, x_1, \dots, x_n)`$ apply the function of $`p`$. Matched renaming and reordering leave the value unchanged, by the renaming law, so $`\alpha`$ is well defined on classes. Flattening is plugging with $`\gamma`$, so the plugging law gives the monad law.

Conversely, given $`\alpha`$, let $`p`$ act by $`(x_1, \dots, x_n) \mapsto \alpha(p;\, x_1, \dots, x_n)`$. The monad laws become the unit, plugging and renaming laws, and the two passages undo each other.

</details>

### Step 5: when a law holds only up to a path, the pentagon appears

A **loop** in a space (a shape whose points can move continuously, such as a surface) is a path that returns to its start, run in unit time, as on [Groupoids](01-groupoids-and-the-fundamental-groupoid.md). Running loop $`a`$ then loop $`b`$, each at double speed, gives a loop $`ab`$. Then $`(ab)c`$ runs $`a`$ in the first quarter of the time, and $`a(bc)`$ in the first half. They differ, but sliding the switch times turns one into the other: they agree **up to deformation** (one slides continuously into the other).

For 4 loops, the switch times in eighths of the run are: ((ab)c)d at 1, 2, 4; (a(bc))d at 2, 3, 4; (ab)(cd) at 2, 4, 6; a((bc)d) at 4, 5, 6; a(b(cd)) at 4, 6, 7. All five lie in one region, $`0 < t_1 < t_2 < t_3 < 1`$, so sliding joins each pair.

The **$`A_\infty`$ operad** records these paths. For one fixed order of the inputs, its arity-$`n`$ operations form the **associahedron** $`K_n`$: corners are the $`\mathrm{Cat}(n-1)`$ bracketings, and edges are single re-bracketings. That one-order version is the plain, non-symmetric operad, with no renaming. With renaming, as on this card, $`A_\infty(n)`$ is $`n!`$ copies of $`K_n`$, one per order, matching $`E_1(n)`$ in Step 6. $`K_3`$ is an interval. $`K_4`$ is the pentagon of [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md), filled in:

<p align="center"><img src="../figures/operads.svg" alt="Schematic pentagon whose five corners are the bracketings ((ab)c)d, (a(bc))d, a((bc)d), a(b(cd)) and (ab)(cd), in that order round the pentagon; each edge is one re-bracketing." width="420"></p>

Schematic: only which bracketings share an edge matters.

$`K_5`$ is a solid with 14 corners. The code finds its 21 edges by trying every re-bracketing. Its 9 faces are the 9 ways to bracket 2, 3 or 4 neighbouring inputs out of 5. The code collects each face's corners, the bracketings that keep its bracket: 5 for a bracket round 2 or 4 inputs, 4 for a bracket round 3, so 6 pentagons and 3 squares. Cross-checks: the faces have (6 × 5 + 3 × 4) / 2 = 21 edges, and 14 − 21 + 9 = 2 is Euler's count for a solid without holes.

Stasheff (1963) proved that a connected space (one in a single piece) of reasonable shape carries an $`A_\infty`$ structure exactly when, up to deformation, it is a space of loops. The cells $`K_n`$ are what it takes to rebuild the space the loops run in.

### Step 6: little intervals and little discs, in outline

In the **little intervals operad** $`E_1`$, an arity-$`n`$ operation is $`n`$ labelled, non-overlapping subintervals of $`[0, 1]`$, and plugging shrinks a configuration into one subinterval. Sliding cannot pass one interval over another, so $`E_1(n)`$ falls into $`n!`$ pieces, one per order: $`\mathrm{Assoc}`$ with paths built in.

The **little discs operad** $`E_2`$ uses discs in a disc. Discs can slide round each other, so all orders join into one piece, as in $`\mathrm{Comm}`$. But taking disc 1 round disc 2 is a loop that cannot shrink away: a braid. In categories, $`E_2`$-algebras are braided monoidal categories ([Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md)). That is stated here without proof; its key step is the theorem of Joyal and Street (1993, cited on that card) that braids form the free braided monoidal category on one object, since paths of discs round each other are braids. The house example's braiding is the plain swap, which undoes itself.

May (1972) proved the recognition theorem. The little $`n`$-cubes operad $`E_n`$ uses non-overlapping boxes inside an $`n`$-dimensional cube; for $`n`$ = 1 and 2 it agrees with $`E_1`$ and $`E_2`$ up to deformation. A connected space that is an algebra over $`E_n`$ is, up to deformation, an $`n`$-fold loop space: loops of loops, $`n`$ deep.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| orders of un, lock, ed | 3 × 2 × 1 | 6 strings, all different |
| ways to add 2, 3, 5 | 6 orders × 2 bracketings, every total 10 | 1 operation |
| bracketings of 4 inputs | splits 1 + 3, 2 + 2, 3 + 1: 2 + 1 + 2 | 5 |
| bracketings of 5 inputs | splits 1 + 4, 2 + 3, 3 + 2, 4 + 1: 5 + 2 + 2 + 5 | 14 |
| free operations of arity 4 | 24 orders × 5 bracketings | 120 |
| edges of $`K_5`$, from its faces | (6 × 5 + 3 × 4) / 2 | 21 |
| the answer | $`3!`$; 1; $`\mathrm{Cat}(3)`$; $`\mathrm{Cat}(4)`$ | **6, 1, 5 and 14** |

Joining three pieces has 6 different results and adding three numbers has 1; without associativity, four inputs have 5 bracketings, the pentagon's corners, and five inputs have 14.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Treat joining strings as commutative | 1 operation, yet "unlocked" and "edlockun" differ | joining is in $`\mathrm{Assoc}`$: 6 operations of arity 3 |
| Re-bracket a float sum freely | 0.9999999999999999 from a(b(cd)), 1.0 from the rest | float addition is not associative |
| Count $`\mathbb{F}_2`$'s Lawvere operations as operad operations | 4 of arity 2, 8 of arity 3 | only 1 in each uses every input once |
| Shift the Catalan index | $`\mathrm{Cat}(4) = 14`$ for 4 inputs | 4 inputs give $`\mathrm{Cat}(3) = 5`$ |

The code prints all four.

---

## Code, from first principles, and it actually runs

The code builds operations as trees and orders, importing only `math` for the figure's corners. It takes three roads. Road one enumerates every tree in every order and evaluates it in an algebra (strings, bags, bracketed words), counting distinct results. Road two is the closed form from factorials. Road three checks the operad laws for $`\mathrm{Assoc}`$ on every small case. The edges of $`K_5`$ come from re-bracketings and its faces from the bracketings that keep each bracket; the two are checked against each other, and the faces against Catalan products. The monad's classes are checked against $`2^3`$ lists and 4 bags.

### Python

```python
# Operads -- the check behind the card.  Only math is imported, for the
# figure's sines and cosines.  An operation of arity n takes n inputs; the
# associative operad's operations are the n! orders of the inputs, the
# commutative operad has one, and bracketings are binary trees, counted by
# Catalan numbers.  Road one enumerates trees and orders and evaluates them in
# an algebra (strings, bags, bracketed words); road two is the closed form;
# road three checks the operad laws on every small case.
import math
def perms(n):                                   # every order of 0..n-1, in dictionary order
    if n == 0: return [[]]
    return [[i] + [j + (j >= i) for j in p] for i in range(n) for p in perms(n - 1)]
def yn(c): return "yes" if c else "no"
def fact(n): return 1 if n == 0 else n * fact(n - 1)
def cat(m): return fact(2 * m) // (fact(m) * fact(m + 1))      # Cat(m) = C(2m, m) / (m + 1)
def trees(lo, hi):                              # planar binary trees on leaves lo..hi-1
    if hi - lo == 1: return [lo]
    return [(l, r) for k in range(hi - 1, lo, -1) for l in trees(lo, k) for r in trees(k, hi)]
def ev(t, x, op): return x[t] if type(t) is int else op(ev(t[0], x, op), ev(t[1], x, op))
def show(t): return "abcde"[t] if type(t) is int else "(" + show(t[0]) + show(t[1]) + ")"
def name(t): return show(t)[1:-1]
def rotations(t):                               # every tree one re-bracketing away
    if type(t) is int: return []
    l, r = t
    out = [(x, r) for x in rotations(l)] + [(l, y) for y in rotations(r)]
    if type(l) is not int: out.append((l[0], (l[1], r)))         # ((L M) R) -> (L (M R))
    if type(r) is not int: out.append(((l, r[0]), r[1]))         # (L (M R)) -> ((L M) R)
    return out
def edges(ts): return sum(len(rotations(t)) for t in ts) // 2
def spans(t):                                   # (first leaf, last leaf + 1) under each node, the node's own last
    if type(t) is int: return [(t, t + 1)]
    l, r = spans(t[0]), spans(t[1])
    return l + r + [(l[-1][0], r[-1][1])]

words = ["un", "lock", "ed"]
orders = ["".join(words[i] for i in p) for p in perms(3)]
print(f"associative operad, arity 3, inputs un lock ed: {len(set(orders))} orders: {' '.join(orders)}")
cc = lambda a, b: a + b
print(f"brackets: (un lock) ed = {cc(cc('un', 'lock'), 'ed')}; un (lock ed) = {cc('un', cc('lock', 'ed'))}")
tot = sorted({ev(t, [[2, 3, 5][i] for i in p], cc) for t in trees(0, 3) for p in perms(3)})
print(f"commutative operad, arity 3: 2 + 3 + 5 over 6 orders and 2 bracketings, distinct totals: {tot}")
rows = []
for n in range(1, 6):
    ts, ps = trees(0, n), perms(n)
    a = {ev(t, ["abcde"[i] for i in p], cc) for t in ts for p in ps}               # strings
    c = {tuple(sorted(ev(t, [[i] for i in p], cc))) for t in ts for p in ps}       # bags
    m = {ev(t, ["abcde"[i] for i in p], lambda u, v: "(" + u + v + ")") for t in ts for p in ps}
    rows.append((len(ts), len(a), len(c), len(m)))
    print(f"arity {n}: trees {len(ts)} (Cat({n - 1}) = {cat(n - 1)}); Assoc {len(a)} (n! = {fact(n)}); "
          f"Comm {len(c)}; Mag {len(m)} (n! x Cat({n - 1}) = {fact(n) * cat(n - 1)})")
t4, t5 = trees(0, 4), trees(0, 5)
print(f"4 leaves, the {len(t4)} bracketings: {' '.join(name(t) for t in t4)}")
cyc = [t4[i] for i in (0, 1, 3, 4, 2)]
ok = all(cyc[(i + 1) % 5] in rotations(cyc[i]) for i in range(5))
print(f"pentagon K4: {len(t4)} corners, {edges(t4)} edges; round the cycle {' -> '.join(name(t) for t in cyc)}, each step one move: {yn(ok)}")
faces = [sum((s, s + j) in spans(t) for t in t5) for j in (2, 3, 4) for s in range(6 - j)]   # corners keeping a bracket
cf = [cat(5 - j) * cat(j - 1) for j in (2, 3, 4) for s in range(6 - j)]                 # round leaves s..s+j-1
pent, sq = faces.count(5), faces.count(4)
print(f"K5 faces, one per bracket round 2, 3 or 4 neighbouring leaves: corners {faces}; Cat(5 - j) x Cat(j - 1) = {cf}")
print(f"K5: {len(t5)} corners, {edges(t5)} edges by one re-bracketing; faces by bracket count {pent + sq} = "
      f"{pent} pentagons + {sq} squares; edges from faces ({pent} x 5 + {sq} x 4) / 2 = {(pent * 5 + sq * 4) // 2}; "
      f"Euler {len(t5)} - {edges(t5)} + {pent + sq} = {len(t5) - edges(t5) + pent + sq}")

def gamma(w, vs):                               # plug operation vs[j] into input j of w
    off = [sum(len(v) for v in vs[:j]) for j in range(len(vs))]
    return [off[j] + i for j in w for i in vs[j]]
def run(w, xs): return "".join(xs[i] for i in w)
def blocks(xs, vs):
    out, s = [], 0
    for v in vs: out, s = out + [xs[s:s + len(v)]], s + len(v)
    return out
def choices(ks): return [[]] if not ks else [[v] + r for v in perms(ks[0]) for r in choices(ks[1:])]
def arities(k): return [[]] if k == 0 else [[a] + r for a in (1, 2, 3) for r in arities(k - 1)]
law = asc = unit = sym = 0; nlaw = nasc = nunit = nsym = 0
for k in (1, 2, 3):
    for w in perms(k):
        nunit += 1; unit += gamma([0], [w]) != w or gamma(w, [[0]] * k) != w
        for ks in arities(k):
            for vs in choices(ks):
                xs = "abcdefghi"[:sum(ks)]
                nlaw += 1; law += run(gamma(w, vs), xs) != run(w, [run(v, b) for v, b in zip(vs, blocks(xs, vs))])
                for s in perms(k):                      # rename inputs, then plug = plug, then rename blocks
                    bl = blocks(xs, vs)
                    nsym += 1; sym += run(gamma([s[i] for i in w], vs), xs) != run(gamma(w, [vs[i] for i in s]), "".join(bl[i] for i in s))
                if k == 2 and max(ks) <= 2:
                    for us in choices([2] * sum(ks)):
                        inner = [gamma(v, ub) for v, ub in zip(vs, blocks(us, vs))]
                        nasc += 1; asc += gamma(gamma(w, vs), us) != gamma(w, inner)
print(f"operad laws in Assoc: plugging then running = running the pieces: {nlaw} cases, {law} failures")
print(f"  composition associative {nasc} cases, {asc} failures; unit {nunit} cases, {unit} failures; "
      f"rename then plug = plug then rename blocks {nsym} cases, {sym} failures")

ops = [(a, b, c, d) for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)]
f = lambda t, x, y: t[2 * x + y]
A = [t for t in ops if all(f(t, f(t, x, y), z) == f(t, x, f(t, y, z)) for x in (0, 1) for y in (0, 1) for z in (0, 1))]
C = [t for t in A if t[1] == t[2]]
print(f"algebras on X = {{0, 1}}: {len(ops)} binary operations; Assoc-algebras {len(A)}; Comm-algebras {len(C)}; xor among them: {yn((0, 1, 1, 0) in C)}")
pairs = [(w, x) for w in perms(3) for x in [[a, b, c] for a in "ab" for b in "ab" for c in "ab"]]
inv = lambda s: [s.index(i) for i in range(3)]
orb = {min((str([inv(s)[i] for i in w]), str([x[s[i]] for i in range(3)])) for s in perms(3)) for w, x in pairs}
bags = {min(str([x[s[i]] for i in range(3)]) for s in perms(3)) for _, x in pairs}
print(f"operad to monad, X = {{a, b}}, arity 3: Assoc pairs {len(pairs)}, orbits {len(orb)} = 2^3 lists; Comm pairs {len(pairs) // 6}, orbits {len(bags)} bags")
def lin(c): return "+".join(f"x{i + 1}" for i, a in enumerate(c) if a) or "0"     # c1 x1 + c2 x2 + ...
lin2 = [(a, b) for a in (0, 1) for b in (0, 1)]
once2 = [lin(c) for c in lin2 if c == (1, 1)]
lin3 = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
print(f"F2 house example: arity 2 Lawvere operations {len(lin2)}: {', '.join(lin(c) for c in lin2)}; "
      f"each input used once: {len(once2)} ({once2[0]}); arity 3: {len(lin3)} against {sum(c == (1, 1, 1) for c in lin3)}")
print(f"copying an input: x1 + x1 = {(1 + 1) % 2} for x1 = 1; an operad has no way to copy")
iv = {}
for t in t4:
    def lens(t, w): return [w] if type(t) is int else lens(t[0], w // 2) + lens(t[1], w // 2)
    L = lens(t, 8)
    iv[name(t)] = [sum(L[:i + 1]) for i in range(3)]
print("little intervals for 4 loops, breakpoints in eighths: " + "; ".join(f"{k} {' '.join(map(str, v))}" for k, v in iv.items()))
fl = [ev(t, [0.1, 0.2, 0.3, 0.4], cc) for t in t4]
print("parallel float sum of 0.1, 0.2, 0.3, 0.4 by tree: " + "; ".join(f"{name(t)} {repr(s)}" for t, s in zip(t4, fl)))
ws = ["ab", "ab", "c"]
sub = sorted({ev(t, [[2, 3, 5][i] for i in p], lambda u, v: u - v) for t in trees(0, 3) for p in perms(3)})
print(f"try words ab, ab, c: {len(perms(3))} orders, {len({run(p, ws) for p in perms(3)})} distinct strings; "
      f"subtraction on 2, 3, 5: {len(sub)} results {sub}")
hf = [ev(t, [1e16, 1.0, 1.0, -1e16], cc) for t in t4]
print("try 1e16, 1.0, 1.0, -1e16 by tree: " + "; ".join(f"{name(t)} {repr(x)}" for t, x in zip(t4, hf)))
print(f"mistake, Catalan index: Cat(4) = {cat(4)} counts 5 leaves; 4 leaves give Cat(3) = {cat(3)}")
pts = [(260 + round(130 * math.cos(math.radians(72 * k - 90))), 190 + round(130 * math.sin(math.radians(72 * k - 90))))
       for k in range(5)]                       # corner k of the drawn pentagon, clockwise from the top
print(f"figure, schematic pentagon corners (x, y): {' '.join(f'({x}, {y})' for x, y in pts)}")
assert rows == [(cat(n - 1), fact(n), 1, fact(n) * cat(n - 1)) for n in range(1, 6)]   # enumeration against formulas
assert len(set(orders)) == 6 and tot == [10] and ok and edges(t4) == 5
assert edges(t5) == (pent * 5 + sq * 4) // 2 and len(t5) - edges(t5) + pent + sq == 2    # rotations against faces
assert faces == cf and pent + sq == len(faces) == 9                                     # enumeration against Catalan
assert law == asc == unit == sym == 0 and nasc > 0
assert len(orb) == 2 ** 3 and len(bags) == 3 + 1 and (len(A), len(C)) == (8, 6)
assert fl[0] != fl[-1] and len({tuple(v) for v in iv.values()}) == 5
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
associative operad, arity 3, inputs un lock ed: 6 orders: unlocked unedlock lockuned lockedun edunlock edlockun
brackets: (un lock) ed = unlocked; un (lock ed) = unlocked
commutative operad, arity 3: 2 + 3 + 5 over 6 orders and 2 bracketings, distinct totals: [10]
arity 1: trees 1 (Cat(0) = 1); Assoc 1 (n! = 1); Comm 1; Mag 1 (n! x Cat(0) = 1)
arity 2: trees 1 (Cat(1) = 1); Assoc 2 (n! = 2); Comm 1; Mag 2 (n! x Cat(1) = 2)
arity 3: trees 2 (Cat(2) = 2); Assoc 6 (n! = 6); Comm 1; Mag 12 (n! x Cat(2) = 12)
arity 4: trees 5 (Cat(3) = 5); Assoc 24 (n! = 24); Comm 1; Mag 120 (n! x Cat(3) = 120)
arity 5: trees 14 (Cat(4) = 14); Assoc 120 (n! = 120); Comm 1; Mag 1680 (n! x Cat(4) = 1680)
4 leaves, the 5 bracketings: ((ab)c)d (a(bc))d (ab)(cd) a((bc)d) a(b(cd))
pentagon K4: 5 corners, 5 edges; round the cycle ((ab)c)d -> (a(bc))d -> a((bc)d) -> a(b(cd)) -> (ab)(cd), each step one move: yes
K5 faces, one per bracket round 2, 3 or 4 neighbouring leaves: corners [5, 5, 5, 5, 4, 4, 4, 5, 5]; Cat(5 - j) x Cat(j - 1) = [5, 5, 5, 5, 4, 4, 4, 5, 5]
K5: 14 corners, 21 edges by one re-bracketing; faces by bracket count 9 = 6 pentagons + 3 squares; edges from faces (6 x 5 + 3 x 4) / 2 = 21; Euler 14 - 21 + 9 = 2
operad laws in Assoc: plugging then running = running the pieces: 4545 cases, 0 failures
  composition associative 200 cases, 0 failures; unit 9 cases, 0 failures; rename then plug = plug then rename blocks 26577 cases, 0 failures
algebras on X = {0, 1}: 16 binary operations; Assoc-algebras 8; Comm-algebras 6; xor among them: yes
operad to monad, X = {a, b}, arity 3: Assoc pairs 48, orbits 8 = 2^3 lists; Comm pairs 8, orbits 4 bags
F2 house example: arity 2 Lawvere operations 4: 0, x2, x1, x1+x2; each input used once: 1 (x1+x2); arity 3: 8 against 1
copying an input: x1 + x1 = 0 for x1 = 1; an operad has no way to copy
little intervals for 4 loops, breakpoints in eighths: ((ab)c)d 1 2 4; (a(bc))d 2 3 4; (ab)(cd) 2 4 6; a((bc)d) 4 5 6; a(b(cd)) 4 6 7
parallel float sum of 0.1, 0.2, 0.3, 0.4 by tree: ((ab)c)d 1.0; (a(bc))d 1.0; (ab)(cd) 1.0; a((bc)d) 1.0; a(b(cd)) 0.9999999999999999
try words ab, ab, c: 6 orders, 3 distinct strings; subtraction on 2, 3, 5: 5 results [-6, -4, 0, 4, 6]
try 1e16, 1.0, 1.0, -1e16 by tree: ((ab)c)d 0.0; (a(bc))d 2.0; (ab)(cd) 0.0; a((bc)d) 2.0; a(b(cd)) 0.0
mistake, Catalan index: Cat(4) = 14 counts 5 leaves; 4 leaves give Cat(3) = 5
figure, schematic pentagon corners (x, y): (260, 60) (384, 150) (336, 295) (184, 295) (136, 150)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`. Trees are an enum of boxed subtrees.

```rust
// Operads -- the same check as the Python, in Rust.  No crates.  Road one enumerates
// trees and orders and evaluates them in an algebra (strings, bags, bracketed words);
// road two is the closed form, n! and Catalan numbers; road three checks the operad laws.
use std::collections::BTreeSet;
type P = Vec<usize>;
#[derive(Clone, PartialEq)]
enum T { L(usize), N(Box<T>, Box<T>) }
use T::{L, N};
fn perms(n: usize) -> Vec<P> {                          // every order of 0..n-1, in dictionary order
    if n == 0 { return vec![vec![]] }
    (0..n).flat_map(|i| perms(n - 1).into_iter().map(move |p| [vec![i], p.iter().map(|&j| j + (j >= i) as usize).collect()].concat())).collect()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn fact(n: u64) -> u64 { if n == 0 { 1 } else { n * fact(n - 1) } }
fn cat(m: u64) -> u64 { fact(2 * m) / (fact(m) * fact(m + 1)) }   // Cat(m) = C(2m, m) / (m + 1)
fn trees(lo: usize, hi: usize) -> Vec<T> {              // planar binary trees on leaves lo..hi-1
    if hi - lo == 1 { return vec![L(lo)] }
    (lo + 1..hi).rev().flat_map(|k| trees(lo, k).into_iter().flat_map(move |l| trees(k, hi).into_iter().map(move |r| N(Box::new(l.clone()), Box::new(r))))).collect()
}
fn ev<V: Clone>(t: &T, x: &[V], op: &dyn Fn(V, V) -> V) -> V {
    match t { L(i) => x[*i].clone(), N(l, r) => op(ev(l, x, op), ev(r, x, op)) }
}
fn show(t: &T) -> String { match t { L(i) => "abcde"[*i..*i + 1].to_string(), N(l, r) => format!("({}{})", show(l), show(r)) } }
fn name(t: &T) -> String { let s = show(t); s[1..s.len() - 1].to_string() }
fn rotations(t: &T) -> Vec<T> {                         // every tree one re-bracketing away
    let (l, r) = match t { L(_) => return vec![], N(l, r) => (l, r) };
    let mut out: Vec<T> = rotations(l).into_iter().map(|x| N(Box::new(x), r.clone())).collect();
    out.extend(rotations(r).into_iter().map(|y| N(l.clone(), Box::new(y))));
    if let N(a, b) = &**l { out.push(N(a.clone(), Box::new(N(b.clone(), r.clone())))) }   // ((L M) R) -> (L (M R))
    if let N(a, b) = &**r { out.push(N(Box::new(N(l.clone(), a.clone())), b.clone())) }   // (L (M R)) -> ((L M) R)
    out
}
fn edges(ts: &[T]) -> usize { ts.iter().map(|t| rotations(t).len()).sum::<usize>() / 2 }
fn spans(t: &T) -> Vec<(usize, usize)> {                // (first leaf, last leaf + 1) under each node, the node's own last
    match t { L(i) => vec![(*i, i + 1)], N(l, r) => { let (a, b) = (spans(l), spans(r)); let me = (a[a.len() - 1].0, b[b.len() - 1].1); [a, b, vec![me]].concat() } }
}
fn gamma(w: &[usize], vs: &[P]) -> P {                  // plug operation vs[j] into input j of w
    let off: Vec<usize> = (0..vs.len()).map(|j| vs[..j].iter().map(|v| v.len()).sum()).collect();
    let mut out = vec![];
    for &j in w { for &i in &vs[j] { out.push(off[j] + i) } }
    out
}
fn run(w: &[usize], xs: &[String]) -> String { w.iter().map(|&i| xs[i].clone()).collect() }
fn blocks<V: Clone>(xs: &[V], vs: &[P]) -> Vec<Vec<V>> {
    let mut s = 0;
    vs.iter().map(|v| { s += v.len(); xs[s - v.len()..s].to_vec() }).collect()
}
fn choices(ks: &[usize]) -> Vec<Vec<P>> {
    if ks.is_empty() { return vec![vec![]] }
    perms(ks[0]).into_iter().flat_map(|v| choices(&ks[1..]).into_iter().map(move |r| [vec![v.clone()], r].concat())).collect()
}
fn arities(k: usize) -> Vec<P> {
    if k == 0 { return vec![vec![]] }
    (1..4).flat_map(|a| arities(k - 1).into_iter().map(move |r| [vec![a], r].concat())).collect()
}
fn letters(s: &str) -> Vec<String> { s.chars().map(|c| c.to_string()).collect() }
fn lin(c: &[u8]) -> String {                            // c1 x1 + c2 x2 + ...
    let s: Vec<String> = c.iter().enumerate().filter(|(_, &a)| a == 1).map(|(i, _)| format!("x{}", i + 1)).collect();
    if s.is_empty() { "0".to_string() } else { s.join("+") } }
fn lens(t: &T, w: usize) -> Vec<usize> { match t { L(_) => vec![w], N(l, r) => { let mut a = lens(l, w / 2); a.extend(lens(r, w / 2)); a } } }

fn main() {
    let cc = |a: String, b: String| a + &b;
    let words = ["un", "lock", "ed"].iter().map(|w| w.to_string()).collect::<Vec<_>>();
    let orders: Vec<String> = perms(3).iter().map(|p| run(p, &words)).collect();
    let distinct: BTreeSet<&String> = orders.iter().collect();
    println!("associative operad, arity 3, inputs un lock ed: {} orders: {}", distinct.len(), orders.join(" "));
    println!("brackets: (un lock) ed = {}; un (lock ed) = {}", cc(cc("un".into(), "lock".into()), "ed".into()), cc("un".into(), cc("lock".into(), "ed".into())));
    let tot: BTreeSet<i64> = trees(0, 3).iter().flat_map(|t| perms(3).into_iter().map(move |p| ev(t, &p.iter().map(|&i| [2, 3, 5][i]).collect::<Vec<i64>>(), &|a, b| a + b))).collect();
    println!("commutative operad, arity 3: 2 + 3 + 5 over 6 orders and 2 bracketings, distinct totals: {:?}", tot.iter().collect::<Vec<_>>());
    let mut rows = vec![];
    for n in 1..6usize {
        let (ts, ps) = (trees(0, n), perms(n));
        let (mut a, mut c, mut m) = (BTreeSet::new(), BTreeSet::new(), BTreeSet::new());
        for t in &ts { for p in &ps {
            let xs: Vec<String> = p.iter().map(|&i| "abcde"[i..i + 1].to_string()).collect();
            a.insert(ev(t, &xs, &cc));                                                     // strings
            let mut bag = ev(t, &p.iter().map(|&i| vec![i]).collect::<Vec<P>>(), &|u: P, v: P| [u, v].concat());
            bag.sort(); c.insert(bag);                                                     // bags
            m.insert(ev(t, &xs, &|u: String, v: String| format!("({}{})", u, v)));
        } }
        rows.push((ts.len() as u64, a.len() as u64, c.len() as u64, m.len() as u64));
        let n6 = n as u64;
        println!("arity {}: trees {} (Cat({}) = {}); Assoc {} (n! = {}); Comm {}; Mag {} (n! x Cat({}) = {})",
                 n, ts.len(), n - 1, cat(n6 - 1), a.len(), fact(n6), c.len(), m.len(), n - 1, fact(n6) * cat(n6 - 1));
    }
    let (t4, t5) = (trees(0, 4), trees(0, 5));
    println!("4 leaves, the {} bracketings: {}", t4.len(), t4.iter().map(name).collect::<Vec<_>>().join(" "));
    let cyc: Vec<T> = [0, 1, 3, 4, 2].iter().map(|&i| t4[i].clone()).collect();
    let ok = (0..5).all(|i| rotations(&cyc[i]).contains(&cyc[(i + 1) % 5]));
    println!("pentagon K4: {} corners, {} edges; round the cycle {}, each step one move: {}", t4.len(), edges(&t4),
             cyc.iter().map(name).collect::<Vec<_>>().join(" -> "), yn(ok));
    let faces: Vec<usize> = [2usize, 3, 4].iter().flat_map(|&j| (0..6 - j).map(move |s| (s, s + j)))   // corners keeping a bracket
        .map(|blk| t5.iter().filter(|t| spans(t).contains(&blk)).count()).collect();                     // round leaves s..s+j-1
    let cf: Vec<usize> = [2usize, 3, 4].iter().flat_map(|&j| (0..6 - j).map(move |_| (cat(5 - j as u64) * cat(j as u64 - 1)) as usize)).collect();
    let (pent, sq) = (faces.iter().filter(|&&c| c == 5).count(), faces.iter().filter(|&&c| c == 4).count());
    println!("K5 faces, one per bracket round 2, 3 or 4 neighbouring leaves: corners {:?}; Cat(5 - j) x Cat(j - 1) = {:?}", faces, cf);
    let e5 = edges(&t5);
    println!("K5: {} corners, {} edges by one re-bracketing; faces by bracket count {} = {} pentagons + {} squares; edges from faces ({} x 5 + {} x 4) / 2 = {}; Euler {} - {} + {} = {}",
             t5.len(), e5, pent + sq, pent, sq, pent, sq, (pent * 5 + sq * 4) / 2, t5.len(), e5, pent + sq, t5.len() + pent + sq - e5);

    let (mut law, mut asc, mut unit, mut sym, mut nlaw, mut nasc, mut nunit, mut nsym) = (0, 0, 0, 0, 0, 0, 0, 0);
    for k in 1..4usize { for w in perms(k) {
        nunit += 1;
        if gamma(&[0], &[w.clone()]) != w || gamma(&w, &vec![vec![0]; k]) != w { unit += 1 }
        for ks in arities(k) { for vs in choices(&ks) {
            let xs = letters(&"abcdefghi"[..ks.iter().sum::<usize>()]);
            let pieces: Vec<String> = vs.iter().zip(blocks(&xs, &vs)).map(|(v, b)| run(v, &b)).collect();
            nlaw += 1;
            if run(&gamma(&w, &vs), &xs) != run(&w, &pieces) { law += 1 }
            for s in perms(k) {                         // rename inputs, then plug = plug, then rename blocks
                let (ws, bl): (P, _) = (w.iter().map(|&i| s[i]).collect(), blocks(&xs, &vs));
                let (vs2, xs2): (Vec<P>, Vec<String>) = (s.iter().map(|&i| vs[i].clone()).collect(), s.iter().flat_map(|&i| bl[i].clone()).collect());
                nsym += 1;
                if run(&gamma(&ws, &vs), &xs) != run(&gamma(&w, &vs2), &xs2) { sym += 1 }
            }
            if k == 2 && ks.iter().all(|&a| a <= 2) {
                for us in choices(&vec![2; ks.iter().sum::<usize>()]) {
                    let inner: Vec<P> = vs.iter().zip(blocks(&us, &vs)).map(|(v, ub)| gamma(v, &ub)).collect();
                    nasc += 1;
                    if gamma(&gamma(&w, &vs), &us) != gamma(&w, &inner) { asc += 1 }
                }
            }
        } }
    } }
    println!("operad laws in Assoc: plugging then running = running the pieces: {} cases, {} failures", nlaw, law);
    println!("  composition associative {} cases, {} failures; unit {} cases, {} failures; rename then plug = plug then rename blocks {} cases, {} failures",
             nasc, asc, nunit, unit, nsym, sym);

    let ops: Vec<[usize; 4]> = (0..16).map(|b| [b >> 3 & 1, b >> 2 & 1, b >> 1 & 1, b & 1]).collect();
    let f = |t: &[usize; 4], x: usize, y: usize| t[2 * x + y];
    let a: Vec<&[usize; 4]> = ops.iter().filter(|t| (0..8).all(|b| { let (x, y, z) = (b >> 2, b >> 1 & 1, b & 1); f(t, f(t, x, y), z) == f(t, x, f(t, y, z)) })).collect();
    let c: Vec<&&[usize; 4]> = a.iter().filter(|t| t[1] == t[2]).collect();
    println!("algebras on X = {{0, 1}}: {} binary operations; Assoc-algebras {}; Comm-algebras {}; xor among them: {}",
             ops.len(), a.len(), c.len(), yn(c.iter().any(|t| ***t == [0, 1, 1, 0])));
    let xs3: Vec<Vec<char>> = (0..8).map(|b| (0..3).map(|i| if b >> (2 - i) & 1 == 1 { 'b' } else { 'a' }).collect()).collect();
    let pairs: Vec<(P, Vec<char>)> = perms(3).into_iter().flat_map(|w| xs3.iter().map(move |x| (w.clone(), x.clone()))).collect();
    let inv = |s: &P| (0..3).map(|i| s.iter().position(|&v| v == i).unwrap()).collect::<P>();
    let orb: BTreeSet<(P, Vec<char>)> = pairs.iter().map(|(w, x)| perms(3).iter()
        .map(|s| (w.iter().map(|&i| inv(s)[i]).collect::<P>(), (0..3).map(|i| x[s[i]]).collect::<Vec<char>>())).min().unwrap()).collect();
    let bags: BTreeSet<Vec<char>> = pairs.iter().map(|(_, x)| perms(3).iter().map(|s| (0..3).map(|i| x[s[i]]).collect::<Vec<char>>()).min().unwrap()).collect();
    println!("operad to monad, X = {{a, b}}, arity 3: Assoc pairs {}, orbits {} = 2^3 lists; Comm pairs {}, orbits {} bags", pairs.len(), orb.len(), pairs.len() / 6, bags.len());
    let lin2: Vec<[u8; 2]> = vec![[0, 0], [0, 1], [1, 0], [1, 1]];
    let once2: Vec<String> = lin2.iter().filter(|c| **c == [1, 1]).map(|c| lin(c)).collect();
    let lin3: Vec<[u8; 3]> = (0..8).map(|b| [(b >> 2 & 1) as u8, (b >> 1 & 1) as u8, (b & 1) as u8]).collect();
    println!("F2 house example: arity 2 Lawvere operations {}: {}; each input used once: {} ({}); arity 3: {} against {}",
             lin2.len(), lin2.iter().map(|c| lin(c)).collect::<Vec<_>>().join(", "), once2.len(), once2[0], lin3.len(), lin3.iter().filter(|c| **c == [1, 1, 1]).count());
    println!("copying an input: x1 + x1 = {} for x1 = 1; an operad has no way to copy", (1 + 1) % 2);
    let iv: Vec<(String, P)> = t4.iter().map(|t| { let l = lens(t, 8); (name(t), (0..3).map(|i| l[..i + 1].iter().sum()).collect()) }).collect();
    println!("little intervals for 4 loops, breakpoints in eighths: {}", iv.iter().map(|(k, v)| format!("{} {}", k, v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(" "))).collect::<Vec<_>>().join("; "));
    let fl: Vec<f64> = t4.iter().map(|t| ev(t, &[0.1, 0.2, 0.3, 0.4], &|a: f64, b: f64| a + b)).collect();
    println!("parallel float sum of 0.1, 0.2, 0.3, 0.4 by tree: {}", t4.iter().zip(&fl).map(|(t, s)| format!("{} {:?}", name(t), s)).collect::<Vec<_>>().join("; "));
    let sub: BTreeSet<i64> = trees(0, 3).iter().flat_map(|t| perms(3).into_iter().map(move |p| ev(t, &p.iter().map(|&i| [2, 3, 5][i]).collect::<Vec<i64>>(), &|a, b| a - b))).collect();
    println!("try words ab, ab, c: {} orders, {} distinct strings; subtraction on 2, 3, 5: {} results {:?}", perms(3).len(),
             perms(3).iter().map(|p| run(p, &["ab", "ab", "c"].map(String::from))).collect::<BTreeSet<_>>().len(), sub.len(), sub.iter().collect::<Vec<_>>());
    let hf: Vec<f64> = t4.iter().map(|t| ev(t, &[1e16, 1.0, 1.0, -1e16], &|a: f64, b: f64| a + b)).collect();
    println!("try 1e16, 1.0, 1.0, -1e16 by tree: {}", t4.iter().zip(&hf).map(|(t, s)| format!("{} {:?}", name(t), s)).collect::<Vec<_>>().join("; "));
    println!("mistake, Catalan index: Cat(4) = {} counts 5 leaves; 4 leaves give Cat(3) = {}", cat(4), cat(3));
    let pts: Vec<String> = (0..5).map(|k| { let th = ((72 * k - 90) as f64).to_radians();      // corner k, clockwise from the top
        format!("({}, {})", 260 + (130.0 * th.cos()).round() as i64, 190 + (130.0 * th.sin()).round() as i64) }).collect();
    println!("figure, schematic pentagon corners (x, y): {}", pts.join(" "));
    assert!(rows == (1..6u64).map(|n| (cat(n - 1), fact(n), 1, fact(n) * cat(n - 1))).collect::<Vec<_>>());   // enumeration against formulas
    assert!(distinct.len() == 6 && tot.len() == 1 && tot.contains(&10) && ok && edges(&t4) == 5);
    assert!(e5 == (pent * 5 + sq * 4) / 2 && t5.len() + pent + sq - e5 == 2);              // rotations against faces
    assert!(faces == cf && pent + sq == faces.len() && faces.len() == 9);                    // enumeration against Catalan
    assert!(law == 0 && asc == 0 && unit == 0 && sym == 0 && nasc > 0);
    assert!(orb.len() == 1 << 3 && bags.len() == 3 + 1 && a.len() == 8 && c.len() == 6);
    assert!(fl[0] != fl[4] && iv.iter().map(|(_, v)| v.clone()).collect::<BTreeSet<P>>().len() == 5);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
associative operad, arity 3, inputs un lock ed: 6 orders: unlocked unedlock lockuned lockedun edunlock edlockun
brackets: (un lock) ed = unlocked; un (lock ed) = unlocked
commutative operad, arity 3: 2 + 3 + 5 over 6 orders and 2 bracketings, distinct totals: [10]
arity 1: trees 1 (Cat(0) = 1); Assoc 1 (n! = 1); Comm 1; Mag 1 (n! x Cat(0) = 1)
arity 2: trees 1 (Cat(1) = 1); Assoc 2 (n! = 2); Comm 1; Mag 2 (n! x Cat(1) = 2)
arity 3: trees 2 (Cat(2) = 2); Assoc 6 (n! = 6); Comm 1; Mag 12 (n! x Cat(2) = 12)
arity 4: trees 5 (Cat(3) = 5); Assoc 24 (n! = 24); Comm 1; Mag 120 (n! x Cat(3) = 120)
arity 5: trees 14 (Cat(4) = 14); Assoc 120 (n! = 120); Comm 1; Mag 1680 (n! x Cat(4) = 1680)
4 leaves, the 5 bracketings: ((ab)c)d (a(bc))d (ab)(cd) a((bc)d) a(b(cd))
pentagon K4: 5 corners, 5 edges; round the cycle ((ab)c)d -> (a(bc))d -> a((bc)d) -> a(b(cd)) -> (ab)(cd), each step one move: yes
K5 faces, one per bracket round 2, 3 or 4 neighbouring leaves: corners [5, 5, 5, 5, 4, 4, 4, 5, 5]; Cat(5 - j) x Cat(j - 1) = [5, 5, 5, 5, 4, 4, 4, 5, 5]
K5: 14 corners, 21 edges by one re-bracketing; faces by bracket count 9 = 6 pentagons + 3 squares; edges from faces (6 x 5 + 3 x 4) / 2 = 21; Euler 14 - 21 + 9 = 2
operad laws in Assoc: plugging then running = running the pieces: 4545 cases, 0 failures
  composition associative 200 cases, 0 failures; unit 9 cases, 0 failures; rename then plug = plug then rename blocks 26577 cases, 0 failures
algebras on X = {0, 1}: 16 binary operations; Assoc-algebras 8; Comm-algebras 6; xor among them: yes
operad to monad, X = {a, b}, arity 3: Assoc pairs 48, orbits 8 = 2^3 lists; Comm pairs 8, orbits 4 bags
F2 house example: arity 2 Lawvere operations 4: 0, x2, x1, x1+x2; each input used once: 1 (x1+x2); arity 3: 8 against 1
copying an input: x1 + x1 = 0 for x1 = 1; an operad has no way to copy
little intervals for 4 loops, breakpoints in eighths: ((ab)c)d 1 2 4; (a(bc))d 2 3 4; (ab)(cd) 2 4 6; a((bc)d) 4 5 6; a(b(cd)) 4 6 7
parallel float sum of 0.1, 0.2, 0.3, 0.4 by tree: ((ab)c)d 1.0; (a(bc))d 1.0; (ab)(cd) 1.0; a((bc)d) 1.0; a(b(cd)) 0.9999999999999999
try words ab, ab, c: 6 orders, 3 distinct strings; subtraction on 2, 3, 5: 5 results [-6, -4, 0, 4, 6]
try 1e16, 1.0, 1.0, -1e16 by tree: ((ab)c)d 0.0; (a(bc))d 2.0; (ab)(cd) 0.0; a((bc)d) 2.0; a(b(cd)) 0.0
mistake, Catalan index: Cat(4) = 14 counts 5 leaves; 4 leaves give Cat(3) = 5
figure, schematic pentagon corners (x, y): (260, 60) (384, 150) (336, 295) (184, 295) (136, 150)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the three counts of The formula for every arity $`n`$ from 1 up, building operations from one binary product.

- Take the operations with no law that use each of $`x_1, \dots, x_n`$ exactly once. Then $`\lvert \mathrm{Mag}(n) \rvert = n! \times \mathrm{Cat}(n-1)`$.
- Suppose the associative law glues together the operations it makes equal. Then $`\lvert \mathrm{Assoc}(n) \rvert = n!`$, one operation per order of the inputs.
- Suppose the commutative law glues them as well. Then $`\lvert \mathrm{Comm}(n) \rvert = 1`$.
- It also checks the worked numbers: 6 and 24 orders, 5 and 14 bracketings, and 12, 120 and 1,680 free operations.

The operad laws, $`K_5`$, the algebras on $`\{0, 1\}`$ and the float sums are left to the Python and Rust checks.

```lean
-- Operads: the associative operad has n! operations of arity n, the commutative operad has 1, and the free (magma) operad has n! times Catalan(n - 1).
import Mathlib.Algebra.Free
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Data.List.Permutation
import Mathlib.Data.Multiset.AddSub
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Set.Card

/-- The inputs of a bracketed product, read left to right (the leaves of its tree). -/
def Operad.leaves {n : ℕ} (t : FreeMagma (Fin n)) : List (Fin n) :=
  (FreeMagma.toFreeSemigroup t).head :: (FreeMagma.toFreeSemigroup t).tail

/-- `Mag n`: the operations of arity `n` built from one binary product with no law,
using each input `x₁, …, xₙ` exactly once (an operad cannot copy or delete inputs).
These are the elements of the free magma on `n` letters whose leaves are a reordering
of the `n` inputs. -/
def Operad.Mag (n : ℕ) : Set (FreeMagma (Fin n)) :=
  {t | (Operad.leaves t).Perm (List.finRange n)}

/-- `Assoc n`: the same operations once the associative law glues bracketings together,
i.e. their images in the free semigroup. -/
def Operad.Assoc (n : ℕ) : Set (FreeSemigroup (Fin n)) :=
  FreeMagma.toFreeSemigroup '' Operad.Mag n

/-- `Comm n`: the same operations once the associative and commutative laws glue them,
i.e. their images in the free commutative monoid (multisets of inputs). -/
def Operad.Comm (n : ℕ) : Set (Multiplicative (Multiset (Fin n))) :=
  FreeMagma.lift (fun i => Multiplicative.ofAdd ({i} : Multiset (Fin n))) '' Operad.Mag n

namespace Operad

/-- The shape of a bracketed product: its binary tree with the labels forgotten. -/
def shape {α : Type*} : FreeMagma α → BinaryTree Unit
  | FreeMagma.of _ => BinaryTree.nil
  | FreeMagma.mul a b => BinaryTree.node () (shape a) (shape b)

/-- The leaves of a bracketed product, defined by recursion. -/
def lv {α : Type*} : FreeMagma α → List α
  | FreeMagma.of x => [x]
  | FreeMagma.mul a b => lv a ++ lv b

theorem lv_eq_semigroup {α : Type*} (t : FreeMagma α) :
    lv t = (FreeMagma.toFreeSemigroup t).head :: (FreeMagma.toFreeSemigroup t).tail := by
  induction t with
  | ih1 x => rfl
  | ih2 a b iha ihb =>
    change lv a ++ lv b = (FreeMagma.toFreeSemigroup a * FreeMagma.toFreeSemigroup b).head ::
      (FreeMagma.toFreeSemigroup a * FreeMagma.toFreeSemigroup b).tail
    rw [iha, ihb, FreeSemigroup.head_mul, FreeSemigroup.tail_mul]
    rfl

theorem leaves_eq_lv {n : ℕ} (t : FreeMagma (Fin n)) : leaves t = lv t :=
  (lv_eq_semigroup t).symm

theorem length_lv {α : Type*} (t : FreeMagma α) : (lv t).length = (shape t).numLeaves := by
  induction t with
  | ih1 x => rfl
  | ih2 a b iha ihb =>
    change (lv a ++ lv b).length = (shape a).numLeaves + (shape b).numLeaves
    rw [List.length_append, iha, ihb]

theorem lv_shape_injective {α : Type*} :
    Function.Injective (fun t : FreeMagma α => (lv t, shape t)) := by
  intro t
  induction t with
  | ih1 x =>
    intro u h
    cases u with
    | of y =>
      simp only [Prod.mk.injEq] at h
      change [x] = [y] ∧ _ at h
      rw [List.singleton_inj.mp h.1]
    | mul c d =>
      simp only [Prod.mk.injEq] at h
      change _ ∧ BinaryTree.nil = BinaryTree.node () (shape c) (shape d) at h
      exact absurd h.2 (by simp)
  | ih2 a b iha ihb =>
    intro u h
    cases u with
    | of y =>
      simp only [Prod.mk.injEq] at h
      change _ ∧ BinaryTree.node () (shape a) (shape b) = BinaryTree.nil at h
      exact absurd h.2 (by simp)
    | mul c d =>
      simp only [Prod.mk.injEq] at h
      change lv a ++ lv b = lv c ++ lv d ∧
        BinaryTree.node () (shape a) (shape b) = BinaryTree.node () (shape c) (shape d) at h
      obtain ⟨h1, h2⟩ := h
      simp only [BinaryTree.node.injEq, true_and] at h2
      have hlen : (lv a).length = (lv c).length := by rw [length_lv, length_lv, h2.1]
      obtain ⟨e1, e2⟩ := List.append_inj h1 hlen
      have ea : a = c := iha (by simp [e1, h2.1])
      have eb : b = d := ihb (by simp [e2, h2.2])
      rw [ea, eb]
      rfl

theorem exists_of_shape {α : Type*} (s : BinaryTree Unit) :
    ∀ l : List α, l.length = s.numLeaves → ∃ t : FreeMagma α, lv t = l ∧ shape t = s := by
  induction s with
  | nil =>
    intro l hl
    match l, hl with
    | [x], _ => exact ⟨FreeMagma.of x, rfl, rfl⟩
  | node v a b iha ihb =>
    intro l hl
    simp only [BinaryTree.numLeaves] at hl
    obtain ⟨ta, ha1, ha2⟩ := iha (l.take a.numLeaves) (by simp [hl])
    obtain ⟨tb, hb1, hb2⟩ := ihb (l.drop a.numLeaves) (by simp [hl])
    refine ⟨FreeMagma.mul ta tb, ?_, ?_⟩
    · change lv ta ++ lv tb = l
      rw [ha1, hb1, List.take_append_drop]
    · change BinaryTree.node () (shape ta) (shape tb) = _
      rw [ha2, hb2]

theorem exists_lv {α : Type*} (l : List α) (hl : l ≠ []) : ∃ t : FreeMagma α, lv t = l := by
  induction l with
  | nil => exact absurd rfl hl
  | cons x xs ih =>
    rcases xs with _ | ⟨y, ys⟩
    · exact ⟨FreeMagma.of x, rfl⟩
    · obtain ⟨t, ht⟩ := ih (by simp)
      exact ⟨FreeMagma.mul (FreeMagma.of x) t, by rw [← ht]; rfl⟩

theorem lv_lift_multiset {n : ℕ} (t : FreeMagma (Fin n)) :
    FreeMagma.lift (fun i => Multiplicative.ofAdd ({i} : Multiset (Fin n))) t =
      Multiplicative.ofAdd ((lv t : List (Fin n)) : Multiset (Fin n)) := by
  induction t with
  | ih1 x => rfl
  | ih2 a b iha ihb =>
    rw [map_mul, iha, ihb]
    change Multiplicative.ofAdd _ = Multiplicative.ofAdd (((lv a ++ lv b : List (Fin n))) : Multiset (Fin n))
    rw [← Multiset.coe_add]
    rfl

#print axioms lv_eq_semigroup
#print axioms leaves_eq_lv
#print axioms length_lv
#print axioms lv_shape_injective
#print axioms exists_of_shape
#print axioms exists_lv
#print axioms lv_lift_multiset

end Operad

/-- The associative operad has exactly `n!` operations of arity `n`: associativity
leaves one operation per order of the inputs. -/
theorem card_assoc_operations (n : ℕ) (hn : 1 ≤ n) :
    (Operad.Assoc n).ncard = n.factorial := by
  have hinj : Function.Injective
      (fun x : FreeSemigroup (Fin n) => (x.head :: x.tail : List (Fin n))) := by
    intro x y h
    simp only [List.cons.injEq] at h
    exact FreeSemigroup.ext h.1 h.2
  rw [← Set.ncard_image_of_injective _ hinj]
  have himg : (fun x : FreeSemigroup (Fin n) => (x.head :: x.tail : List (Fin n))) ''
      Operad.Assoc n = ↑((List.finRange n).permutations.toFinset) := by
    ext l
    simp only [Set.mem_image, Finset.mem_coe, List.mem_toFinset, List.mem_permutations]
    constructor
    · rintro ⟨x, ⟨t, ht, rfl⟩, rfl⟩
      exact ht
    · intro hl
      have hne : l ≠ [] := by
        intro h
        rw [h] at hl
        have := hl.length_eq
        simp at this
        omega
      obtain ⟨t, ht⟩ := Operad.exists_lv l hne
      refine ⟨FreeMagma.toFreeSemigroup t, ⟨t, ?_, rfl⟩, ?_⟩
      · change (Operad.leaves t).Perm _
        rw [Operad.leaves_eq_lv, ht]
        exact hl
      · rw [← Operad.lv_eq_semigroup, ht]
  rw [himg, Set.ncard_coe_finset,
    List.toFinset_card_of_nodup (List.nodup_permutations _ (List.nodup_finRange n)),
    List.length_permutations, List.length_finRange]

/-- The commutative operad has exactly one operation of each arity `n`. -/
theorem card_comm_operations (n : ℕ) (hn : 1 ≤ n) :
    (Operad.Comm n).ncard = 1 := by
  rw [Set.ncard_eq_one]
  refine ⟨Multiplicative.ofAdd ((List.finRange n : List (Fin n)) : Multiset (Fin n)), ?_⟩
  ext m
  simp only [Operad.Comm, Set.mem_image, Set.mem_singleton_iff]
  constructor
  · rintro ⟨t, ht, rfl⟩
    rw [Operad.lv_lift_multiset]
    change (Operad.leaves t).Perm _ at ht
    rw [Operad.leaves_eq_lv] at ht
    congr 1
    exact Multiset.coe_eq_coe.mpr ht
  · rintro rfl
    have hne : List.finRange n ≠ [] := by
      intro h
      have := congrArg List.length h
      simp at this
      omega
    obtain ⟨t, ht⟩ := Operad.exists_lv _ hne
    refine ⟨t, ?_, ?_⟩
    · change (Operad.leaves t).Perm _
      rw [Operad.leaves_eq_lv, ht]
    · rw [Operad.lv_lift_multiset, ht]

/-- With no law at all, the operations of arity `n` are the `n!` orders of the inputs,
each with `Cat(n - 1)` bracketings: `|Mag(n)| = n! × Cat(n - 1)`. -/
theorem card_magma_operations (n : ℕ) (hn : 1 ≤ n) :
    (Operad.Mag n).ncard = n.factorial * catalan (n - 1) := by
  rw [← Set.ncard_image_of_injective _ Operad.lv_shape_injective]
  have himg : (fun t : FreeMagma (Fin n) => (Operad.lv t, Operad.shape t)) '' Operad.Mag n =
      ↑((List.finRange n).permutations.toFinset ×ˢ BinaryTree.treesOfNumNodesEq (n - 1)) := by
    ext ⟨l, s⟩
    simp only [Set.mem_image, Finset.coe_product, Set.mem_prod, Finset.mem_coe,
      List.mem_toFinset, List.mem_permutations, BinaryTree.mem_treesOfNumNodesEq, Prod.mk.injEq]
    constructor
    · rintro ⟨t, ht, rfl, rfl⟩
      change (Operad.leaves t).Perm _ at ht
      rw [Operad.leaves_eq_lv] at ht
      refine ⟨ht, ?_⟩
      have h1 := ht.length_eq
      rw [Operad.length_lv, BinaryTree.numLeaves_eq_numNodes_succ, List.length_finRange] at h1
      omega
    · rintro ⟨hl, hs⟩
      have hlen : l.length = s.numLeaves := by
        rw [hl.length_eq, BinaryTree.numLeaves_eq_numNodes_succ, List.length_finRange]
        omega
      obtain ⟨t, ht1, ht2⟩ := Operad.exists_of_shape s l hlen
      refine ⟨t, ?_, ht1, ht2⟩
      change (Operad.leaves t).Perm _
      rw [Operad.leaves_eq_lv, ht1]
      exact hl
  rw [himg, Set.ncard_coe_finset, Finset.card_product,
    List.toFinset_card_of_nodup (List.nodup_permutations _ (List.nodup_finRange n)),
    List.length_permutations, List.length_finRange, BinaryTree.treesOfNumNodesEq_card_eq_catalan]

-- The associative operad has 3! = 6 operations of arity 3 and 4! = 24 of arity 4.
example : Nat.factorial 3 = 6 := by decide
example : Nat.factorial 4 = 24 := by decide
-- Four inputs have Cat(3) = 5 bracketings, five inputs have Cat(4) = 14.
example : catalan 3 = 5 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
example : catalan 4 = 14 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
-- The free operad has 3! × Cat(2) = 12 operations of arity 3, 4! × Cat(3) = 120 of arity 4,
-- and 5! × Cat(4) = 1680 of arity 5.
example : Nat.factorial 3 * catalan 2 = 12 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
example : Nat.factorial 4 * catalan 3 = 120 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]
example : Nat.factorial 5 * catalan 4 = 1680 := by
  norm_num [catalan_eq_centralBinom_div, Nat.centralBinom, Nat.choose, Nat.factorial]

#print axioms card_assoc_operations
#print axioms card_comm_operations
#print axioms card_magma_operations
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'Operad.lv_eq_semigroup' depends on axioms: [propext, Quot.sound]
'Operad.leaves_eq_lv' depends on axioms: [propext, Quot.sound]
'Operad.length_lv' depends on axioms: [propext]
'Operad.lv_shape_injective' depends on axioms: [propext]
'Operad.exists_of_shape' depends on axioms: [propext, Classical.choice, Quot.sound]
'Operad.exists_lv' depends on axioms: [propext]
'Operad.lv_lift_multiset' depends on axioms: [propext, Quot.sound]
'card_assoc_operations' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_comm_operations' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_magma_operations' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts hold the card's numbers, so each change stops the program after the printout. The `try` lines of the output print each answer.
> - **Repeated inputs.** Set `words` to `["ab", "ab", "c"]`. There are still 6 operations, but only 3 different strings come out, because two inputs are equal. Operations are counted on distinct inputs.
> - **A law that fails.** Replace `cc` by subtraction, `lambda u, v: u - v`, in the line that builds `tot`. The 6 orders and 2 bracketings of 2, 3 and 5 now give 5 different results, −6, −4, 0, 4 and 6: subtraction is in neither $`\mathrm{Comm}`$ nor $`\mathrm{Assoc}`$.
> - **A harsher float sum.** Change `[0.1, 0.2, 0.3, 0.4]` to `[1e16, 1.0, 1.0, -1e16]`. The true total is 2. Two trees give 2.0 and three give 0.0, because $`10^{16} + 1`$ rounds back to $`10^{16}`$.

---

## The usual mistake

> [!warning]
> **Expecting an operad to express every law.** An operad's operations use each input exactly once, so it cannot copy or delete. In the house example, $`\mathbb{F}_2`$ has 4 linear operations of arity 2, but only $`x_1 + x_2`$ uses each input once. The law $`x_1 + x_1 = 0`$ (for $`x_1 = 1`$, $`1 + 1 = 0`$) copies $`x_1`$. Such laws need [Lawvere theories](04-lawvere-theories.md).
>
> - **Shifting the Catalan index.** Four inputs have $`\mathrm{Cat}(3) = 5`$ bracketings, not $`\mathrm{Cat}(4) = 14`$; the 14 belongs to five inputs.
> - **Treating an associative product as commutative.** Joining has 6 operations of arity 3, not 1: "unlocked" is not "edlockun".
> - **Re-bracketing floats.** One tree sums 0.1, 0.2, 0.3 and 0.4 to 0.9999999999999999.
> - **Forgetting the renaming in the monad.** Over $`\{a, b\}`$ at arity 3 there are 48 pairs but only 8 lists.

---

## Where you meet it in real life

- **Parallel reductions.** A parallel sum splits a list into a tree chosen by the scheduler. Any tree is safe only for an operation in $`\mathrm{Assoc}`$, and any order only for one in $`\mathrm{Comm}`$. Float addition commutes but does not associate, so floats are an algebra for neither operad, and 0.1 + 0.2 + 0.3 + 0.4 can give 0.9999999999999999.
- **Compilers.** A compiler re-brackets integer sums freely but, by default, not float sums. GCC's `-ffast-math` option permits it and accepts the changed results.
- **Joining in code.** Joining strings or multiplying matrices is in $`\mathrm{Assoc}`$: a program may group the work freely but must keep the order.
- **Loop spaces in topology.** Stasheff's $`A_\infty`$ structures and May's little cubes recognise a space of loops from its multiplication alone. May coined the word operad in that 1972 work.

> **Say it back**
> An operad lists the operations with each number of inputs, with rules for plugging and renaming. An algebra over it is a set where each operation becomes a real function. The associative operad has $`n!`$ operations of arity $`n`$, one per order, and its algebras are monoids; the commutative operad has 1. Without associativity, bracketings are Catalan many: 5 for four inputs, the pentagon's corners, and 14 for five. When associativity holds only up to a path, they become the corners of the $`A_\infty`$ operad's shapes.

---

## What this builds on

- [Monoidal categories](../07-Category%20Theory%20in%20Outline/09-monoidal-categories-and-string-diagrams.md): the pentagon of re-bracketings, which here becomes the arity-4 shape of $`A_\infty`$ for one order of the inputs.
- [Braided monoidal categories](05-braided-monoidal-categories-and-yang-baxter.md): crossings that do not undo themselves, which the little discs operad $`E_2`$ produces.
- [Algebras for a monad](03-algebras-for-a-monad-and-monadicity.md): the monad's algebras, which match an operad's algebras through $`T_P`$.
- [Catalan numbers](../../04-Combinatorics%20and%20graphs/06-Lattice%20Paths%20and%20Catalan%20Numbers/03-catalan-numbers.md): the recurrence and closed form that count bracketings.
- [Permutations](../../03-Algebra/08-Groups/03-permutations-and-the-symmetric-group.md): the symmetric group $`S_n`$, its $`n!`$ members, and swaps that generate it.

Also used: [Monoids and monads](../07-Category%20Theory%20in%20Outline/07-monoids-and-monads-for-programmers.md), for monoids and the list monad, and [Lawvere theories](04-lawvere-theories.md), for theories that may copy and delete inputs.

## Where this goes next

- [Enriched categories](08-enriched-categories.md): the next card on this shelf. Operads such as $`A_\infty`$ and $`E_2`$ have spaces of operations, not sets; enrichment is the general setting for structures whose pieces carry extra structure.
- [2-categories](09-two-categories-and-bicategories.md): laws that hold up to a chosen arrow, the 2-dimensional cousin of the paths in $`A_\infty`$.
- [Stable infinity-categories in outline](../09-Toposes%20and%20Higher%20Categories/12-stable-infinity-categories-in-outline.md): higher algebra, where $`E_n`$-algebras are the standard way to say "commutative up to coherent paths".

The question this card leaves open: when a law holds only up to a path and paths between paths, how much of algebra survives, and which spaces are recognised by the operads they carry?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- May, J. Peter. *The Geometry of Iterated Loop Spaces*. Springer, Lecture Notes in Mathematics 271, 1972. [doi:10.1007/BFb0067491](https://doi.org/10.1007/BFb0067491). Defines operads, the little cubes operads, and proves the recognition theorem for iterated loop spaces.
- Stasheff, James D. "Homotopy associativity of H-spaces. I." *Transactions of the American Mathematical Society* 108, no. 2 (1963): 275–292. [doi:10.2307/1993608](https://doi.org/10.2307/1993608). The associahedra $`K_n`$ and $`A_\infty`$ structures on loop spaces.
- Loday, Jean-Louis, and Bruno Vallette. *Algebraic Operads*. Springer, Grundlehren der mathematischen Wissenschaften 346, 2012. [doi:10.1007/978-3-642-30362-3](https://doi.org/10.1007/978-3-642-30362-3). Operads of sets and vector spaces, the operads $`\mathrm{Assoc}`$, $`\mathrm{Comm}`$ and $`\mathrm{Mag}`$, trees and the associahedra.
- Markl, Martin, Steve Shnider, and Jim Stasheff. *Operads in Algebra, Topology and Physics*. American Mathematical Society, Mathematical Surveys and Monographs 96, 2002. [doi:10.1090/surv/096](https://doi.org/10.1090/surv/096). A survey of operads, their algebras, the little discs and $`A_\infty`$, with history.
- Leinster, Tom. *Higher Operads, Higher Categories*. Cambridge University Press, 2004. [doi:10.1017/CBO9780511525896](https://doi.org/10.1017/CBO9780511525896). Operads as multicategories, their link to monads, and plain and symmetric operads.
