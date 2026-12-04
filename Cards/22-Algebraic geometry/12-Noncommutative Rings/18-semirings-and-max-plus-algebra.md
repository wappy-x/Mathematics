# Semirings: rings without subtraction, from the natural numbers and true/false logic to max-plus arithmetic, where a square matrix's eigenvalue is its heaviest average cycle

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Semirings

---

## General Overview

A shuttle line runs between station 1 and station 2. The trip from 1 to 2 takes 2 hours, and the trip from 2 to 1 takes 3 hours. A train may leave station 1 only once the previous train from station 1 has cleared the platform, which takes 1 hour. Station 2 has no such delay. When does each round of departures leave, and how often does the line run in the long term?

Each departure waits for the latest of the things it needs. If $`x_1`$ and $`x_2`$ are the departure times of one round, the next round leaves station 1 at $`\max(1 + x_1,\ 3 + x_2)`$ and station 2 at $`\max(2 + x_1,\ 0 + x_2)`$. Read "max" as a kind of adding and "+" as a kind of multiplying, and these are the rows of a matrix times a vector. The matrix is A = `[[1, 3], [2, 0]]`, in hours.

In this arithmetic an **eigenvalue** of A is a number $`\lambda`$ with a timetable $`v`$ that A shifts by exactly $`\lambda`$ hours: every station's next departure comes $`\lambda`$ hours after its last one. The line's long-run rhythm is that number, 5/2: one round every 2 hours 30 minutes.

The slowest loop sets it: the round trip 1 → 2 → 1 takes 2 + 3 = 5 hours over two rounds. A timetable with station 2 leaving 30 minutes before station 1 then repeats exactly.

"Max as adding, plus as multiplying" breaks one rule of ordinary arithmetic: nothing undoes a max. A structure with adding and multiplying but no subtraction is a **semiring**. The natural numbers form one, true/false logic forms another, and the max-plus numbers form a third. On one graph, the three semirings answer three questions: how many routes, whether any route, and how heavy the heaviest route is.

**A semiring is a ring without subtraction: matrices over it still multiply and still add up routes through a graph, and over max-plus a square matrix whose graph lets every node reach every other has exactly one eigenvalue, the largest average arrow weight of a cycle.**

**What kind of fact this is:** definitions (semiring, homomorphism, congruence, Kleene star) and theorems proved in Why it works: the ring of differences, the path meaning of matrix powers, and the max-plus eigenvalue theorem (Cuninghame-Green). Karp's formula and the cyclicity theorem are stated with sources and checked on the example. All numbers are exact rationals.

### The picture: the shuttle as a weighted graph

```mermaid
flowchart LR
    S1(("station 1")) -->|"2 h trip"| S2(("station 2"))
    S2 -->|"3 h trip"| S1
    S1 -->|"1 h platform"| S1
    S2 -->|"0 h"| S2
```

Each arrow carries the hours a departure must wait after the departure at the arrow's tail. The entry $`a_{ij}`$ of A is the weight on the arrow from j to i. The loop 1 → 2 → 1 weighs 5 over 2 arrows, the heaviest average of the three loops.

---

## The formula

Notation first, in words. A **semiring** $`S`$ is a set with an adding $`+`$ and a multiplying $`\cdot`$ such that:

- adding is associative and commutative, with a zero $`0`$;
- multiplying is associative, with a one $`1`$; it need not be commutative;
- multiplying spreads over adding from both sides: $`a(b + c) = ab + ac`$ and $`(b + c)a = ba + ca`$;
- zero absorbs: $`0 \cdot a = a \cdot 0 = 0`$.

That is the list for a ring ([Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)) with the negatives removed. In a ring the last rule follows from subtraction; here it has to be assumed.

Three semirings carry this card:

| Name | Set | Adding | Multiplying | Zero | One |
| --- | --- | --- | --- | --- | --- |
| $`\mathbb{N}`$ | 0, 1, 2, … | $`+`$ | $`\times`$ | 0 | 1 |
| $`\mathbb{B}`$, Boolean | {0, 1} | or (the larger) | and (the smaller) | 0 | 1 |
| $`\mathbb{R}_{\max}`$, max-plus | real numbers and $`-\infty`$ | $`a \oplus b = \max(a, b)`$ | $`a \otimes b = a + b`$ | $`-\infty`$ | 0 |

The max-plus zero is $`-\infty`$ because $`\max(a, -\infty) = a`$, and its one is 0 because $`a + 0 = a`$. The [Tropical geometry and computation](../06-Schemes%20and%20Modern%20Language/09-tropical-and-computational-geometry-in-outline.md) card fixed $`\oplus`$ as min. This card uses max. The map $`a \mapsto -a`$ turns one into the other, so every result here holds for min-plus with the signs flipped.

A square matrix $`A`$ over $`S`$ multiplies as usual, with the semiring's operations. Over max-plus that reads

```math
(A \otimes B)_{ij} = \max_k \,(a_{ik} + b_{kj}), \qquad A \otimes v = \lambda \otimes v \iff \max_j \,(a_{ij} + v_j) = \lambda + v_i \ \text{for every } i
```

A number $`\lambda`$ with such a vector $`v`$, not all $`-\infty`$, is a **max-plus eigenvalue**. The theorem of this card names it. Read $`a_{ij}`$ as the weight of the arrow from j to i. A **cycle** $`\sigma`$ is a closed route through distinct nodes, with weight $`w(\sigma)`$, the sum of its arrows, and length $`\ell(\sigma)`$, its number of arrows. $`A`$ is **irreducible** when its graph is strongly connected: every node reaches every other along arrows. For an irreducible $`A`$:

```math
\lambda(A) \;=\; \max_{\text{cycles } \sigma} \frac{w(\sigma)}{\ell(\sigma)}
```

**Read it aloud:** the one max-plus eigenvalue of an irreducible matrix is the largest average arrow weight over all cycles of its graph.

For the shuttle the cycles average 1, 0 and $`(2 + 3)/2 = 5/2`$, so $`\lambda = 5/2`$.

The **Kleene star** of $`A`$ is the sum of all its powers, with $`I`$ the identity matrix (the semiring's one on the diagonal, its zero elsewhere):

```math
A^* = I \oplus A \oplus A^{\otimes 2} \oplus A^{\otimes 3} \oplus \cdots
```

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`S`$, $`\mathbb{R}_{\max}`$; $`0`$, $`1`$ | a semiring; the max-plus semiring; its zero and one | $`\mathbb{R}_{\max}`$; $`-\infty`$ and 0 | — |
| $`\oplus`$, $`\otimes`$ | max-plus adding (max) and multiplying (+) | $`(1 \otimes 1) \oplus (3 \otimes 2) = 5`$ | — |
| $`\mathbb{N}`$, $`\mathbb{B}`$, $`\mathbb{Z}`$; $`f`$, $`h`$ | natural numbers; true/false with or and and; integers; a homomorphism, and the one sending n to 1 when n > 0 | route counts; reachability; $`h(2) = 1`$ | — |
| $`A`$, $`a_{ij}`$; $`n`$ | the matrix; the weight of the arrow from j to i, in hours; the number of nodes | `[[1, 3], [2, 0]]`; 2 | a heavier arrow can raise $`\lambda`$ |
| $`A^{\otimes k}`$; $`D_k`$ | the k-th max-plus power: heaviest walks of k arrows; those walks ending at each node | $`A^{\otimes 2}`$ = `[[5, 4], [3, 5]]` | grows by $`\lambda`$ per step |
| $`x(k)`$ | departure times of round k, in hours | $`x(1) = (3, 2)`$ from $`x(0) = (0, 0)`$ | — |
| $`\lambda`$ | the max-plus eigenvalue: hours per round | 5/2 | — |
| $`v`$, $`u`$; $`p(i)`$ | an eigenvector, a self-repeating timetable; a column of the star that is an eigenvector; the node whose term wins row i | $`(0, -1/2)`$; — | — |
| $`\sigma`$, $`w(\sigma)`$, $`\ell(\sigma)`$ | a cycle, its weight, its number of arrows | 1 → 2 → 1, 5, 2 | — |
| $`I`$, $`A^*`$; $`B`$, $`B^+`$ | identity; the Kleene star, best walks of any length; $`A - \lambda`$; walks of at least one arrow in it | $`B^*`$ = `[[0, 1/2], [-1/2, 0]]` | the star is infinite once a cycle weighs above 0 |
| $`c`$, $`K`$ | the cyclicity, the period of the long-run pattern; the power where it starts | 2, 2 | — |
| $`(a, b)`$, $`\sim`$; $`t`$ | a pair standing for a minus b, and "same class"; the extra term that repairs the relation | (2, 5) stands for −3 | — |

### When it holds

- **Irreducible matrix.** If some node cannot reach another, there can be several eigenvalues. The matrix `[[2, -inf], [0, 1]]` has eigenvalue 2 with $`v = (0, -2)`$ and eigenvalue 1 with $`v = (-\infty, 0)`$.
- **At least one cycle.** A graph with no cycle has no finite eigenvalue; the $`1 \times 1`$ matrix $`(-\infty)`$ is the extreme case.
- **Max-plus, not ordinary arithmetic.** The ordinary eigenvalues of `[[1, 3], [2, 0]]` are 3 and −2. Neither is the timetable's rhythm.
- **The star needs no cycle of positive weight.** For the shuttle's A itself, the corner entry of $`A^{\otimes k}`$ runs 5, 10, 15, 20 at k = 2, 4, 6, 8, and the star is infinite. Subtracting $`\lambda`$ from every entry first makes the heaviest cycle weigh exactly 0.
- **Cancellation for the ring of differences.** $`\mathbb{N}`$ completes to $`\mathbb{Z}`$. The Boolean semiring, where 1 + 1 = 1 + 0, completes only to the zero ring.

---

## Why it works

### Step 0: no subtraction, so reason with inequalities that are reached

In max-plus, $`x \oplus 3 = 3`$ holds for every $`x \le 3`$. So $`\oplus`$ cannot be undone, and nothing like Gaussian elimination is available. What survives is order. Each max is at least each of its terms, and equals at least one of them. Every proof below adds up "at least" inequalities around a loop, then follows the terms where the max is reached.

### Step 1: three kinds of semiring, and the maps between them

Two properties separate semirings from rings:

- **Zero-sum-free:** $`a + b = 0`$ forces $`a = b = 0`$. All three semirings above are, and a ring other than the zero ring never is, since $`1 + (-1) = 0`$.
- **Idempotent adding:** $`a + a = a`$. Here $`\mathbb{B}`$ and $`\mathbb{R}_{\max}`$ are, since $`\max(a, a) = a`$. In a ring, $`a + a = a`$ forces $`a = 0`$. This "idempotent" is about adding; the idempotents $`e^2 = e`$ of [Units and idempotents](16-units-idempotents-and-dedekind-finite-rings.md) are a different idea.

A **semiring homomorphism** $`f`$ keeps both operations and both constants: $`f(a + b) = f(a) + f(b)`$, $`f(ab) = f(a)f(b)`$, $`f(0) = 0`$, $`f(1) = 1`$. In a ring, $`f(0) = 0`$ follows from the others by subtraction; here it must be required. Two homomorphisms carry this card:

- $`h : \mathbb{N} \to \mathbb{B}`$, $`h(n) = 1`$ when $`n > 0`$. A sum of naturals is positive when either term is, and a product when both are. So $`h`$ turns $`+`$ into or and $`\times`$ into and.
- $`\mathbb{R}_{\max} \to \mathbb{B}`$, sending $`-\infty`$ to 0 and every real number to 1. A max is finite when either term is, and a sum when both are.

### Step 2: ideals no longer determine quotients; congruences do

In a ring, the quotient a homomorphism makes is fixed by its **kernel**, the set sent to 0. The reason is subtraction: $`f(a) = f(b)`$ exactly when $`a - b`$ lies in the kernel. A kernel of $`\{0\}`$ means one-to-one.

The map $`h`$ above has kernel $`\{0\}`$, since only 0 goes to 0. Yet $`h(1) = h(2) = 1`$, so it is far from one-to-one. Without $`a - b`$, the set sent to zero cannot see which nonzero members are merged.

So a semiring quotient is described by a **congruence**: an equivalence relation $`\sim`$ (reflexive, symmetric, transitive) that respects both operations. That is, $`a \sim b`$ gives $`a + c \sim b + c`$, $`ac \sim bc`$ and $`ca \sim cb`$. The classes then add and multiply, and form the quotient semiring. For $`h`$ the congruence is "both zero or both nonzero": two classes, with quotient $`\mathbb{B}`$. Plain equality on $`\mathbb{N}`$ is also a congruence with zero class $`\{0\}`$, with quotient $`\mathbb{N}`$ itself. One zero class, two different quotients.

An **ideal** (a set closed under adding and under multiplying by anything) still gives a congruence: $`a \sim b`$ when $`a + i = b + j`$ for some $`i`$, $`j`$ in it. But not every congruence arises this way. The congruence of $`h`$ does not: an ideal holding any $`m > 0`$ gives $`0 + m = m + 0`$, so $`0 \sim m`$, and the ideal $`\{0\}`$ gives plain equality.

### Step 3: a cancellative semiring completes to a ring of differences

The integers are built from the naturals as differences. The pair $`(a, b)`$ stands for "a minus b", and two pairs name the same integer when

```math
(a, b) \sim (c, d) \iff a + d = b + c
```

So (2, 5) and (0, 3) both stand for −3. Pairs add entrywise, and multiply by the rule $`(a, b)(c, d) = (ac + bd,\ ad + bc)`$, read off from $`(a - b)(c - d)`$. Then $`(0, 3)(0, 2) = (6, 0)`$, standing for 6, as $`(-3)(-2) = 6`$. The class of $`(a, 0)`$ copies $`\mathbb{N}`$ inside, and $`(b, a)`$ is the negative of $`(a, b)`$. This is the **ring of differences**, or Grothendieck construction.

It works for any commutative semiring that is **cancellative**: $`a + c = b + c`$ forces $`a = b`$. Cancellation is what makes $`\sim`$ transitive. From $`a + d = b + c`$ and $`c + f = d + e`$, add the two and cancel $`c + d`$ to get $`a + f = b + e`$.

Without cancellation the relation fails to be transitive. In $`\mathbb{B}`$, where adding is or: (0, 0) ~ (1, 1) ~ (0, 1), but (0, 0) is not ~ (0, 1). The repaired relation, $`a + d + t = b + c + t`$ for some $`t`$, puts every pair in one class: the zero ring. Any idempotent semiring collapses the same way, since $`a + a = a`$ forces $`a = 0`$ in a ring. Max-plus has to be studied as a semiring.

### Step 4: matrix powers add up walks, in any semiring

The proof in [The adjacency matrix](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/07-adjacency-matrix-and-walk-counting.md) uses only the semiring rules. Expanding $`(A^k)_{ij}`$ by the product rule gives a sum, over all walks of k arrows from j to i, of the product of the arrow entries along the walk. The distributive law does the expanding; associativity lets the products regroup. So:

- over $`\mathbb{N}`$, with 1 for an arrow, $`(A^k)_{ij}`$ counts walks;
- over $`\mathbb{B}`$ it says whether any walk exists;
- over max-plus, "product along the walk" is the walk's total weight, and "sum over walks" is the max. So $`(A^{\otimes k})_{ij}`$ is the heaviest walk of k arrows.

For the shuttle, $`(A^{\otimes 2})_{11} = \max(1 + 1,\ 3 + 2) = 5`$: two arrows from 1 back to 1 weigh at most 5, by way of station 2.

The $`n \times n`$ matrices over any semiring form a semiring themselves, and it is noncommutative for $`n \ge 2`$. The vectors that a matrix acts on form a **semimodule**: a module ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)) whose scalars form a semiring, so it has no negatives. The max-plus eigenvectors of one $`\lambda`$ form a semimodule: a max of eigenvectors, or one shifted by a constant, is again an eigenvector.

### Step 5: the Kleene star finds best paths

The star $`A^*`$ sums the walks of every length. Over max-plus it is the heaviest walk of any length, which exists only when no cycle has positive weight. Then a walk of n or more arrows repeats a node, and cutting out the loop between the repeats loses nothing. So the star stops early:

```math
A^* = I \oplus A \oplus \cdots \oplus A^{\otimes (n-1)}
```

The same star comes out of Floyd-Warshall, which [Bellman-Ford](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/06-bellman-ford-and-arbitrage.md) runs with min and plus: for each node $`s`$ in turn, improve every entry $`(i, j)`$ by the route through $`s`$.

A project shows all three semirings on one graph. Design (3 days) comes first. Order parts (2 days) follows it, Build (5 days) waits for both, and Test (1 day) waits for Build and the parts. An arrow from task j to task i carries j's duration. The star's column under Design reads:

| Task | Routes from Design, over $`\mathbb{N}`$ | Reachable, over $`\mathbb{B}`$ | Heaviest route, over max-plus |
| --- | --- | --- | --- |
| Design | 1 | 1 | 0 |
| Order parts | 1 | 1 | 3 |
| Build | 2 | 1 | 5 |
| Test | 3 | 1 | 10 |

The heaviest route to Test, 3 + 2 + 5 = 10 days, runs Design → Order → Build → Test, so the project ends on day 11: the critical path of [Scheduling](../../14-Applied%20and%20computational/05-Operations%20Research/04-scheduling-and-the-critical-path.md). Applied entry by entry, the homomorphisms of Step 1 send the first and third columns to the second.

### Step 6: every eigenvalue is the heaviest cycle mean

Let $`A \otimes v = \lambda \otimes v`$ with $`A`$ irreducible and $`v`$ not all $`-\infty`$. First, every entry of $`v`$ is finite. If $`v_j`$ is finite and there is an arrow from j to i, then $`\lambda + v_i \ge a_{ij} + v_j > -\infty`$, so $`v_i`$ is finite. Strong connection carries this to every node.

**$`\lambda`$ is at least every cycle mean.** The max is at least each term, so $`a_{ij} + v_j \le \lambda + v_i`$ for every arrow. Add these inequalities around a cycle $`\sigma`$ of length $`\ell`$. Each $`v`$ appears once on each side and cancels, as these are real numbers. What is left is $`w(\sigma) \le \ell \lambda`$.

**$`\lambda`$ equals some cycle mean.** Each row's max is reached by some term. So every node i has a node $`p(i)`$ with $`a_{i\,p(i)} + v_{p(i)} = \lambda + v_i`$. Start anywhere and step $`i \to p(i) \to p(p(i)) \to \cdots`$. With n nodes, some node repeats within n steps, and the stretch between the repeats is a cycle, run backwards along the arrows. Adding the equalities around it gives $`w(\sigma) = \ell \lambda`$.

Together: $`\lambda`$ is the largest cycle mean, so there is at most one eigenvalue. For the shuttle, the inequalities say $`1 \le \lambda`$, $`0 \le \lambda`$ and $`5 \le 2\lambda`$. The equalities are reached on the cycle 1 → 2 → 1, so $`\lambda = 5/2`$.

### Step 7: the eigenvector is a column of a star

Now existence. Let $`\lambda`$ be the largest cycle mean, and subtract it from every entry: $`B = (-\lambda) \otimes A`$. Every cycle mean drops by $`\lambda`$, so the heaviest cycles of $`B`$ weigh exactly 0, and none weighs more. By Step 5 the star $`B^*`$ exists.

Write $`B^+ = B \oplus B^{\otimes 2} \oplus \cdots`$, the walks of at least one arrow. Then $`B \otimes B^* = B^+`$ and $`B^* = I \oplus B^+`$. Take a **critical node** i, one on a cycle of weight 0. Its closed walks weigh at most 0 and one weighs exactly 0, so $`(B^+)_{ii} = 0 = I_{ii}`$. Off the diagonal $`I`$ is $`-\infty`$ and adds nothing. So column i of $`B^+`$ equals column i of $`B^*`$, which says $`B \otimes u = u`$ for that column $`u`$. Adding $`\lambda`$ back gives $`A \otimes u = \lambda \otimes u`$.

For the shuttle, $`B`$ = `[[-3/2, 1/2], [-1/2, -5/2]]` and $`B^* = I \oplus B`$ = `[[0, 1/2], [-1/2, 0]]`. Both nodes are critical. Column 1 is $`v = (0, -1/2)`$; column 2 is $`(1/2, 0)`$, the same timetable shifted by half an hour. With Step 6 this proves the theorem: exactly one eigenvalue, and the star supplies its eigenvector.

### Step 8: two results stated with their sources

- **Karp's formula** reaches the heaviest cycle mean without listing cycles. Let $`D_k = A^{\otimes k} \otimes (0, \dots, 0)`$, the heaviest walk of k arrows ending at each node. Then $`\lambda = \max_i \min_{0 \le k < n} (D_n(i) - D_k(i))/(n - k)`$. Karp proved the min-plus version in 1978; the code uses it as a second road. For the shuttle it gives 5/2.
- **The cyclicity theorem.** For irreducible $`A`$ there are numbers c and K with $`A^{\otimes (k + c)} = c\lambda \otimes A^{\otimes k}`$ for every $`k \ge K`$. The period c comes from the cycles of weight 0 in $`B`$, the **critical graph**: the greatest common divisor of their lengths in each strongly connected piece, then the least common multiple over the pieces. The shuttle's one critical cycle has length 2, so c = 2, and the code finds K = 2: $`A^{\otimes 4} = 5 + A^{\otimes 2}`$, but $`A^{\otimes 3} \ne 5 + A^{\otimes 1}`$.

So any starting timetable settles into a pattern that repeats every c rounds, at the average rate $`\lambda`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| Cycle 1 → 1 | 1 / 1 | 1 |
| Cycle 2 → 2 | 0 / 1 | 0 |
| Cycle 1 → 2 → 1 | (2 + 3) / 2 | 5/2 |
| Eigenvalue | max(1, 0, 5/2) | 5/2 |
| Normalise | $`B = A - 5/2`$ | `[[-3/2, 1/2], [-1/2, -5/2]]` |
| Star | $`I \oplus B`$, diagonal max(0, −3/2), max(0, −5/2) | `[[0, 1/2], [-1/2, 0]]` |
| Eigenvector | column 1 of the star | $`v = (0, -1/2)`$ |
| Row 1 of $`A \otimes v`$ | max(1 + 0, 3 − 1/2) | 5/2 |
| Row 2 of $`A \otimes v`$ | max(2 + 0, 0 − 1/2) | 2 |
| Compare | $`5/2 + v = (5/2, 2)`$ | **equal: $`\lambda = 5/2`$** |

Station 1 departs at 0, 2.5, 5, … hours and station 2 half an hour before each, and the timetable never slips: the line runs one round every 2 hours 30 minutes.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Take the largest entry, or the largest diagonal entry, as the eigenvalue | 3, or 1 | the rhythm is an average over a whole cycle, not one arrow |
| Use ordinary eigenvalues of `[[1, 3], [2, 0]]` | 3 and −2 | ordinary arithmetic answers another question; neither is 5/2 |
| Take the star of A without subtracting $`\lambda`$ | corner of $`A^{\otimes k}`$: 5, 10, 15, 20 at k = 2, 4, 6, 8 | the cycle 1 → 2 → 1 weighs 5 > 0, so walks grow without bound |
| Drop irreducibility: `[[2, -inf], [0, 1]]` | eigenvalues 2 and 1 | node 2 cannot reach node 1, so each piece keeps its own rhythm |
| Form differences in $`\mathbb{B}`$ by $`a + d = b + c`$ | (0, 0) ~ (1, 1) ~ (0, 1) but not (0, 0) ~ (0, 1); repaired, 1 class | 1 + 1 = 1 + 0 breaks cancellation |

---

## How the timetable moves

Start both stations at hour 0 and run $`x(k + 1) = A \otimes x(k)`$. Station 1 leaves at 0, 3, 5, 8, 10, … and station 2 at 0, 2, 5, 7, 10, …. The gaps alternate 3 and 2: a pattern of period c = 2 that gains 5 hours each time, hugging the line of slope 5/2. Starting from the eigenvector $`(0, -1/2)`$ removes the wobble.

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Shuttle departures from x(0) = (0, 0)"
    x-axis "round k" [0, 1, 2, 3, 4, 5, 6, 7, 8]
    y-axis "departure time (hours)" 0 --> 21
    line [0.0, 3.0, 5.0, 8.0, 10.0, 13.0, 15.0, 18.0, 20.0]
    line [0.0, 2.0, 5.0, 7.0, 10.0, 12.0, 15.0, 17.0, 20.0]
    line [0.0, 2.5, 5.0, 7.5, 10.0, 12.5, 15.0, 17.5, 20.0]
```

Orange: station 1. Green: station 2. Dark blue: the line $`5k/2`$. Both checks print every point.

---

## Code, from first principles, and it actually runs

Both programs define a semiring as a zero, a one, an adding and a multiplying, and write one matrix product, one star and one Floyd-Warshall loop that work in any of them. Max-plus numbers are exact fractions, with $`-\infty`$ as a missing value. The eigenvalue comes by **three independent roads**: the mean of every cycle, Karp's formula, and the long-run pattern of $`x(k)`$. The eigenvector is a star column put back into $`A \otimes v`$. The stars come by two roads, the power sum against Floyd-Warshall, and the three semirings are matched against each other through the homomorphisms of Step 1. The ring of differences is checked against integer subtraction on all pairs up to 6.

### Python

```python
# Semirings and max-plus algebra -- the check behind the card.  Standard library only.
# A semiring is (zero, one, add, mul).  Max-plus: add = max, mul = +, zero = None (minus
# infinity), one = 0.  Entry A[i][j] is the arrow from j to i.  Roads to the eigenvalue:
# every cycle's mean, Karp's formula, the periodic regime of x(k+1) = A x(k).  Roads to the
# eigenvector and best paths: the star as I + A + ... + A^(n-1) against Floyd-Warshall,
# and the three semirings against each other through homomorphisms.
from fractions import Fraction as Q
from itertools import permutations

def mx(a, b): return b if a is None else a if b is None else max(a, b)
def pl(a, b): return None if a is None or b is None else a + b
NAT, BOOL, MAXP = (0, 1, lambda a, b: a + b, lambda a, b: a * b), (0, 1, max, min), (None, Q(0), mx, pl)
def s(x): return "-inf" if x is None else str(x)
def row(r): return "[" + ", ".join(s(x) for x in r) + "]"

def mul(S, A, B):
    z, _, add, m = S
    return [[_sum(S, [m(A[i][k], B[k][j]) for k in range(len(B))]) for j in range(len(B[0]))] for i in range(len(A))]
def _sum(S, xs):
    t = S[0]
    for x in xs: t = S[2](t, x)
    return t
def eye(S, n): return [[S[1] if i == j else S[0] for j in range(n)] for i in range(n)]
def madd(S, A, B): return [[S[2](a, b) for a, b in zip(r, t)] for r, t in zip(A, B)]
def star_sum(S, A):                    # I + A + A^2 + ... + A^(n-1)
    P = T = eye(S, len(A))
    for _ in range(len(A) - 1):
        P = mul(S, P, A); T = madd(S, T, P)
    return T
def star_fw(S, A):                     # Floyd-Warshall, then add I (no cycle may help)
    T, n = [r[:] for r in A], len(A)
    for k in range(n):
        T = [[S[2](T[i][j], S[3](T[i][k], T[k][j])) for j in range(n)] for i in range(n)]
    return madd(S, eye(S, n), T)

print("== the shuttle: A = [[1, 3], [2, 0]] over max-plus ==")
A, n = [[Q(1), Q(3)], [Q(2), Q(0)]], 2
means = []
for L in range(1, n + 1):
    for c in permutations(range(n), L):
        if c[0] == min(c):
            w = sum(A[c[(t + 1) % L]][c[t]] for t in range(L))
            means.append(w / L)
            print("cycle " + " -> ".join(str(v + 1) for v in c + (c[0],)) + f": weight {w}, mean {w / L}")
lam = max(means)
D = [[Q(0)] * n]                                   # Karp: D_k = A^k applied to (0, ..., 0)
for k in range(n):
    D.append([mx(*[pl(A[i][j], D[-1][j]) for j in range(n)]) for i in range(n)])
karp = max(min((D[n][i] - D[k][i]) / (n - k) for k in range(n)) for i in range(n))
x = [[Q(0), Q(0)]]
for k in range(8):
    x.append([mx(*[pl(A[i][j], x[-1][j]) for j in range(n)]) for i in range(n)])
for k in range(9):
    print(f"chart,{k},{float(x[k][0]):.1f},{float(x[k][1]):.1f},{float(lam * k):.1f}")
per = [(x[k + 2][0] - x[k][0]) / 2 for k in range(1, 7) if x[k + 2][0] - x[k][0] == x[k + 2][1] - x[k][1]]
print(f"eigenvalue: largest cycle mean {lam}, Karp {karp}, periodic regime {per[0]} per step")
assert lam == karp == per[0] == Q(5, 2) and len(per) == 6
B = [[a - lam for a in r] for r in A]
print("A - 5/2 = " + ", ".join(row(r) for r in B))
Bs, Bf = star_sum(MAXP, B), star_fw(MAXP, B)
print("star of A - 5/2: " + ", ".join(row(r) for r in Bs))
v = [r[0] for r in Bs]
Av = [mx(*[pl(A[i][j], v[j]) for j in range(n)]) for i in range(n)]
print(f"v = {row(v)}, A v = {row(Av)}, 5/2 + v = {row([lam + a for a in v])}")
assert Bs == Bf and Av == [lam + a for a in v] and [r[1] for r in Bs] == [Q(1, 2) + a for a in v]
P, K = [eye(MAXP, n)], None
for k in range(1, 9): P.append(mul(MAXP, P[-1], A))
for k in range(1, 7):
    if K is None and P[k + 2] == [[5 + a for a in r] for r in P[k]]: K = k
for k in (1, 2, 3, 4): print(f"A^{k} = " + ", ".join(row(r) for r in P[k]))
print(f"cyclicity: A^(k+2) = 5 + A^k from k = {K} on")
assert K == 2 and P[3] != [[5 + a for a in r] for r in P[1]]

print("== the project: Design 3, Order 2, Build 5, Test 1 days ==")
dur, arrows = [3, 2, 5, 1], [(0, 1), (0, 2), (1, 2), (2, 3), (1, 3)]
names = ("Design", "Order", "Build", "Test")
M = {S: [[S[0]] * 4 for _ in range(4)] for S in (NAT, BOOL)}
MP = [[None] * 4 for _ in range(4)]
for j, i in arrows:
    M[NAT][i][j], M[BOOL][i][j], MP[i][j] = 1, 1, Q(dur[j])
stars = {"routes (N)": (star_sum(NAT, M[NAT]), star_fw(NAT, M[NAT])),
         "reach (B)": (star_sum(BOOL, M[BOOL]), star_fw(BOOL, M[BOOL])),
         "heaviest (max-plus)": (star_sum(MAXP, MP), star_fw(MAXP, MP))}
for name, (T1, T2) in stars.items():
    assert T1 == T2
    print(f"{name}: " + ", ".join(names[i] + row(r) for i, r in enumerate(T1)))
Sn, Sb, Sm = (stars[k][0] for k in stars)
assert Sb == [[int(a > 0) for a in r] for r in Sn] == [[int(a is not None) for a in r] for r in Sm]
start = [Sm[i][0] for i in range(4)]
print(f"start days {row(start)}, finish day {start[3] + dur[3]}, routes D to T {Sn[3][0]}")
assert start == [0, 3, 5, 10] and Sn[3][0] == 3

print("== homomorphisms, congruences and differences ==")
h = lambda m: int(m > 0)
assert all(h(a + b) == max(h(a), h(b)) and h(a * b) == min(h(a), h(b)) for a in range(30) for b in range(30))
print(f"n -> [n > 0] from N to B: zero class {[m for m in range(30) if h(m) == 0]}, h(1) = h(2) = {h(1)}")
Z = [(a, b) for a in range(7) for b in range(7)]
eq = lambda p, q: p[0] + q[1] == p[1] + q[0]
pm = lambda p, q: (p[0] * q[0] + p[1] * q[1], p[0] * q[1] + p[1] * q[0])
assert all(eq((a + c, b + d), (e + c, f + d)) and eq(pm((a, b), (c, d)), pm((e, f), (c, d)))
           for (a, b) in Z for (c, d) in Z[::5] for (e, f) in Z if eq((a, b), (e, f)))
assert all(eq(p, q) == (p[0] - p[1] == q[0] - q[1]) for p in Z for q in Z)
pr = pm((0, 3), (0, 2))
print(f"N to Z: (2, 5) and (0, 3) both stand for {2 - 5}; (0, 3)(0, 2) = {pr}, standing for {pr[0] - pr[1]}")
assert eq((2, 5), (0, 3)) and pr[0] - pr[1] == (-3) * (-2)
P2 = [(a, b) for a in (0, 1) for b in (0, 1)]
beq = lambda p, q: max(p[0], q[1]) == max(p[1], q[0])
bad = [(p, q, r) for p in P2 for q in P2 for r in P2 if beq(p, q) and beq(q, r) and not beq(p, r)]
print(f"B with a + d = b + c: {bad[0][0]} ~ {bad[0][1]} ~ {bad[0][2]} but not {bad[0][0]} ~ {bad[0][2]}")
cls = {min(q for q in P2 if any(max(p[0], q[1], t) == max(p[1], q[0], t) for t in (0, 1))) for p in P2}
print(f"B with a + d + t = b + c + t: {len(cls)} class, the zero ring")
assert bad and len(cls) == 1

print("== what breaks ==")
tr, det = A[0][0] + A[1][1], A[0][0] * A[1][1] - A[0][1] * A[1][0]
root = int((tr * tr - 4 * det) ** 0.5)
ev = [(tr + root) / 2, (tr - root) / 2]
print(f"largest entry {max(max(r) for r in A)}, largest diagonal {max(A[0][0], A[1][1])}, "
      f"ordinary eigenvalues {ev[0]} and {ev[1]}, max-plus {lam}")
assert all(e * e - tr * e + det == 0 for e in ev) and lam not in ev
print("star of A itself: (A^k)[1][1] at k = 2, 4, 6, 8: " + ", ".join(str(P[k][0][0]) for k in (2, 4, 6, 8)))
R = [[Q(2), None], [Q(0), Q(1)]]
for lm, w in ((Q(2), [Q(0), Q(-2)]), (Q(1), [None, Q(0)])):
    Rw = [mx(*[pl(R[i][j], w[j]) for j in range(2)]) for i in range(2)]
    assert Rw == [pl(lm, a) for a in w]
    print(f"reducible [[2, -inf], [0, 1]]: eigenvalue {lm} with v = {row(w)}")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
== the shuttle: A = [[1, 3], [2, 0]] over max-plus ==
cycle 1 -> 1: weight 1, mean 1
cycle 2 -> 2: weight 0, mean 0
cycle 1 -> 2 -> 1: weight 5, mean 5/2
chart,0,0.0,0.0,0.0
chart,1,3.0,2.0,2.5
chart,2,5.0,5.0,5.0
chart,3,8.0,7.0,7.5
chart,4,10.0,10.0,10.0
chart,5,13.0,12.0,12.5
chart,6,15.0,15.0,15.0
chart,7,18.0,17.0,17.5
chart,8,20.0,20.0,20.0
eigenvalue: largest cycle mean 5/2, Karp 5/2, periodic regime 5/2 per step
A - 5/2 = [-3/2, 1/2], [-1/2, -5/2]
star of A - 5/2: [0, 1/2], [-1/2, 0]
v = [0, -1/2], A v = [5/2, 2], 5/2 + v = [5/2, 2]
A^1 = [1, 3], [2, 0]
A^2 = [5, 4], [3, 5]
A^3 = [6, 8], [7, 6]
A^4 = [10, 9], [8, 10]
cyclicity: A^(k+2) = 5 + A^k from k = 2 on
== the project: Design 3, Order 2, Build 5, Test 1 days ==
routes (N): Design[1, 0, 0, 0], Order[1, 1, 0, 0], Build[2, 1, 1, 0], Test[3, 2, 1, 1]
reach (B): Design[1, 0, 0, 0], Order[1, 1, 0, 0], Build[1, 1, 1, 0], Test[1, 1, 1, 1]
heaviest (max-plus): Design[0, -inf, -inf, -inf], Order[3, 0, -inf, -inf], Build[5, 2, 0, -inf], Test[10, 7, 5, 0]
start days [0, 3, 5, 10], finish day 11, routes D to T 3
== homomorphisms, congruences and differences ==
n -> [n > 0] from N to B: zero class [0], h(1) = h(2) = 1
N to Z: (2, 5) and (0, 3) both stand for -3; (0, 3)(0, 2) = (6, 0), standing for 6
B with a + d = b + c: (0, 0) ~ (1, 1) ~ (0, 1) but not (0, 0) ~ (0, 1)
B with a + d + t = b + c + t: 1 class, the zero ring
== what breaks ==
largest entry 3, largest diagonal 1, ordinary eigenvalues 3 and -2, max-plus 5/2
star of A itself: (A^k)[1][1] at k = 2, 4, 6, 8: 5, 10, 15, 20
reducible [[2, -inf], [0, 1]]: eigenvalue 2 with v = [0, -2]
reducible [[2, -inf], [0, 1]]: eigenvalue 1 with v = [-inf, 0]
ALL CHECKS PASS
```

### Rust

```rust
// Semirings and max-plus algebra -- the check behind the card.  std only, no crates.
// A semiring is a type with zero, one, add and mul.  Max-plus: add = max, mul = +, zero = None
// (minus infinity), one = 0.  Entry A[i][j] is the arrow from j to i.  Roads to the eigenvalue:
// every cycle's mean, Karp's formula, the periodic regime of x(k+1) = A x(k).  Roads to the
// eigenvector and best paths: the star as I + A + ... + A^(n-1) against Floyd-Warshall,
// and the three semirings against each other through homomorphisms.
use std::cmp::Ordering;
use std::collections::BTreeSet;

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Q(i128, i128); // exact fraction, denominator positive, lowest terms
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q(n / g, d / g) }
impl Q {
    fn add(self, o: Q) -> Q {
        q(self.0.checked_mul(o.1).unwrap() + o.0.checked_mul(self.1).unwrap(), self.1.checked_mul(o.1).unwrap())
    }
    fn sub(self, o: Q) -> Q { self.add(Q(-o.0, o.1)) }
    fn div(self, k: i128) -> Q { q(self.0, self.1.checked_mul(k).unwrap()) }
    fn f(self) -> f64 { self.0 as f64 / self.1 as f64 }
    fn s(self) -> String { if self.1 == 1 { self.0.to_string() } else { format!("{}/{}", self.0, self.1) } }
}
impl PartialOrd for Q { fn partial_cmp(&self, o: &Q) -> Option<Ordering> { Some(self.cmp(o)) } }
impl Ord for Q { fn cmp(&self, o: &Q) -> Ordering { self.0.checked_mul(o.1).unwrap().cmp(&o.0.checked_mul(self.1).unwrap()) } }

trait Semiring: Copy + PartialEq {
    fn zero() -> Self; fn one() -> Self; fn add(self, o: Self) -> Self; fn mul(self, o: Self) -> Self; fn s(self) -> String;
}
impl Semiring for u64 {
    fn zero() -> u64 { 0 } fn one() -> u64 { 1 } fn add(self, o: u64) -> u64 { self + o }
    fn mul(self, o: u64) -> u64 { self * o } fn s(self) -> String { self.to_string() }
}
#[derive(Clone, Copy, PartialEq)] struct Bo(u8);
impl Semiring for Bo {
    fn zero() -> Bo { Bo(0) } fn one() -> Bo { Bo(1) } fn add(self, o: Bo) -> Bo { Bo(self.0.max(o.0)) }
    fn mul(self, o: Bo) -> Bo { Bo(self.0.min(o.0)) } fn s(self) -> String { self.0.to_string() }
}
#[derive(Clone, Copy, PartialEq, Debug)] struct Mp(Option<Q>);
impl Semiring for Mp {
    fn zero() -> Mp { Mp(None) } fn one() -> Mp { Mp(Some(q(0, 1))) }
    fn add(self, o: Mp) -> Mp { match (self.0, o.0) { (None, _) => o, (_, None) => self, (Some(a), Some(b)) => Mp(Some(a.max(b))) } }
    fn mul(self, o: Mp) -> Mp { match (self.0, o.0) { (Some(a), Some(b)) => Mp(Some(a.add(b))), _ => Mp(None) } }
    fn s(self) -> String { match self.0 { None => "-inf".to_string(), Some(a) => a.s() } }
}
type M<T> = Vec<Vec<T>>;
fn mm<T: Semiring>(a: &M<T>, b: &M<T>) -> M<T> {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(T::zero(), |t, k| t.add(a[i][k].mul(b[k][j])))).collect()).collect()
}
fn eye<T: Semiring>(n: usize) -> M<T> { (0..n).map(|i| (0..n).map(|j| if i == j { T::one() } else { T::zero() }).collect()).collect() }
fn madd<T: Semiring>(a: &M<T>, b: &M<T>) -> M<T> { a.iter().zip(b).map(|(r, t)| r.iter().zip(t).map(|(x, y)| x.add(*y)).collect()).collect() }
fn star_sum<T: Semiring>(a: &M<T>) -> M<T> {
    let (mut p, mut t) = (eye(a.len()), eye(a.len()));
    for _ in 1..a.len() { p = mm(&p, a); t = madd(&t, &p); }
    t
}
fn star_fw<T: Semiring>(a: &M<T>) -> M<T> {
    let (mut t, n) = (a.clone(), a.len());
    for k in 0..n { t = (0..n).map(|i| (0..n).map(|j| t[i][j].add(t[i][k].mul(t[k][j]))).collect()).collect(); }
    madd(&eye(n), &t)
}
fn row<T: Semiring>(r: &[T]) -> String { format!("[{}]", r.iter().map(|x| x.s()).collect::<Vec<_>>().join(", ")) }
fn rows<T: Semiring>(m: &M<T>) -> String { m.iter().map(|r| row(r)).collect::<Vec<_>>().join(", ") }
fn mp(x: i64) -> Mp { Mp(Some(q(x as i128, 1))) }
fn apply(a: &M<Mp>, x: &[Mp]) -> Vec<Mp> { a.iter().map(|r| r.iter().zip(x).fold(Mp(None), |t, (p, y)| t.add(p.mul(*y)))).collect() }
fn plus(c: Q, m: &M<Mp>) -> M<Mp> { m.iter().map(|r| r.iter().map(|x| Mp(Some(c)).mul(*x)).collect()).collect() }
fn cycles(n: usize, path: &mut Vec<usize>, out: &mut Vec<Vec<usize>>) {
    if !path.is_empty() { out.push(path.clone()); }
    for v in 0..n { if !path.contains(&v) && path.first().map_or(true, |&f| v > f) { path.push(v); cycles(n, path, out); path.pop(); } }
}

fn main() {
    println!("== the shuttle: A = [[1, 3], [2, 0]] over max-plus ==");
    let n = 2;
    let a: M<Mp> = vec![vec![mp(1), mp(3)], vec![mp(2), mp(0)]];
    let w = |i: usize, j: usize| a[i][j].0.unwrap();
    let mut cs = Vec::new();
    cycles(n, &mut Vec::new(), &mut cs);
    cs.sort_by_key(|c| c.len());
    let mut lam = q(-1000, 1);
    for c in &cs {
        let l = c.len();
        let wt = (0..l).fold(q(0, 1), |t, k| t.add(w(c[(k + 1) % l], c[k])));
        lam = lam.max(wt.div(l as i128));
        let names: Vec<String> = c.iter().chain([c[0]].iter()).map(|v| (v + 1).to_string()).collect();
        println!("cycle {}: weight {}, mean {}", names.join(" -> "), wt.s(), wt.div(l as i128).s());
    }
    let mut d: Vec<Vec<Q>> = vec![vec![q(0, 1); n]];
    for k in 0..n { let nx: Vec<Q> = apply(&a, &d[k].iter().map(|x| Mp(Some(*x))).collect::<Vec<_>>()).iter().map(|x| x.0.unwrap()).collect(); d.push(nx); }
    let karp = (0..n).map(|i| (0..n).map(|k| d[n][i].sub(d[k][i]).div((n - k) as i128)).min().unwrap()).max().unwrap();
    let mut x: Vec<Vec<Mp>> = vec![vec![mp(0), mp(0)]];
    for _ in 0..8 { let nx = apply(&a, &x[x.len() - 1]); x.push(nx); }
    let g = |k: usize, i: usize| x[k][i].0.unwrap();
    for k in 0..9 { println!("chart,{},{:.1},{:.1},{:.1}", k, g(k, 0).f(), g(k, 1).f(), lam.f() * k as f64); }
    let per: Vec<Q> = (1..7).filter(|&k| g(k + 2, 0).sub(g(k, 0)) == g(k + 2, 1).sub(g(k, 1))).map(|k| g(k + 2, 0).sub(g(k, 0)).div(2)).collect();
    println!("eigenvalue: largest cycle mean {}, Karp {}, periodic regime {} per step", lam.s(), karp.s(), per[0].s());
    assert!(lam == karp && karp == per[0] && lam == q(5, 2) && per.len() == 6);
    let b: M<Mp> = a.iter().map(|r| r.iter().map(|y| Mp(Some(y.0.unwrap().sub(lam)))).collect()).collect();
    println!("A - 5/2 = {}", rows(&b));
    let (bs, bf) = (star_sum(&b), star_fw(&b));
    println!("star of A - 5/2: {}", rows(&bs));
    let v: Vec<Mp> = bs.iter().map(|r| r[0]).collect();
    let av = apply(&a, &v);
    let lv: Vec<Mp> = v.iter().map(|y| Mp(Some(lam)).mul(*y)).collect();
    println!("v = {}, A v = {}, 5/2 + v = {}", row(&v), row(&av), row(&lv));
    assert!(bs == bf && av == lv && bs.iter().map(|r| r[1]).collect::<Vec<_>>() == v.iter().map(|y| Mp(Some(q(1, 2))).mul(*y)).collect::<Vec<_>>());
    let mut p = vec![eye::<Mp>(n)];
    for k in 1..9 { let nx = mm(&p[k - 1], &a); p.push(nx); }
    let kk = (1..7).find(|&k| p[k + 2] == plus(q(5, 1), &p[k])).unwrap();
    for k in 1..5 { println!("A^{} = {}", k, rows(&p[k])); }
    println!("cyclicity: A^(k+2) = 5 + A^k from k = {} on", kk);
    assert!(kk == 2 && p[3] != plus(q(5, 1), &p[1]));

    println!("== the project: Design 3, Order 2, Build 5, Test 1 days ==");
    let (dur, arrows, names) = ([3i64, 2, 5, 1], [(0, 1), (0, 2), (1, 2), (2, 3), (1, 3)], ["Design", "Order", "Build", "Test"]);
    let (mut mn, mut mb, mut mx) = (vec![vec![0u64; 4]; 4], vec![vec![Bo(0); 4]; 4], vec![vec![Mp(None); 4]; 4]);
    for &(j, i) in &arrows { mn[i][j] = 1; mb[i][j] = Bo(1); mx[i][j] = mp(dur[j]); }
    let (sn, sb, sm) = (star_sum(&mn), star_sum(&mb), star_sum(&mx));
    assert!(sn == star_fw(&mn) && sb == star_fw(&mb) && sm == star_fw(&mx));
    let lab = |m: Vec<String>| m.iter().enumerate().map(|(i, r)| format!("{}{}", names[i], r)).collect::<Vec<_>>().join(", ");
    println!("routes (N): {}", lab(sn.iter().map(|r| row(r)).collect()));
    println!("reach (B): {}", lab(sb.iter().map(|r| row(r)).collect()));
    println!("heaviest (max-plus): {}", lab(sm.iter().map(|r| row(r)).collect()));
    let hb: M<Bo> = sn.iter().map(|r| r.iter().map(|&y| Bo((y > 0) as u8)).collect()).collect();
    let hm: M<Bo> = sm.iter().map(|r| r.iter().map(|y| Bo(y.0.is_some() as u8)).collect()).collect();
    assert!(sb == hb && sb == hm);
    let start: Vec<Mp> = (0..4).map(|i| sm[i][0]).collect();
    println!("start days {}, finish day {}, routes D to T {}", row(&start), start[3].mul(mp(dur[3])).s(), sn[3][0]);
    assert!(start == vec![mp(0), mp(3), mp(5), mp(10)] && sn[3][0] == 3);

    println!("== homomorphisms, congruences and differences ==");
    let h = |m: u64| (m > 0) as u64;
    for a1 in 0..30u64 { for b1 in 0..30u64 { assert!(h(a1 + b1) == h(a1).max(h(b1)) && h(a1 * b1) == h(a1).min(h(b1))); } }
    let zc: Vec<String> = (0..30u64).filter(|&m| h(m) == 0).map(|m| m.to_string()).collect();
    println!("n -> [n > 0] from N to B: zero class [{}], h(1) = h(2) = {}", zc.join(", "), h(1));
    let z: Vec<(i64, i64)> = (0..7).flat_map(|a1| (0..7).map(move |b1| (a1, b1))).collect();
    let eq = |p: (i64, i64), r: (i64, i64)| p.0 + r.1 == p.1 + r.0;
    let pm = |p: (i64, i64), r: (i64, i64)| (p.0 * r.0 + p.1 * r.1, p.0 * r.1 + p.1 * r.0);
    for &(a1, b1) in &z { for &(c, d1) in z.iter().step_by(5) { for &(e, f) in &z { if eq((a1, b1), (e, f)) {
        assert!(eq((a1 + c, b1 + d1), (e + c, f + d1)) && eq(pm((a1, b1), (c, d1)), pm((e, f), (c, d1)))); } } } }
    for &p1 in &z { for &r in &z { assert!(eq(p1, r) == (p1.0 - p1.1 == r.0 - r.1)); } }
    let pr = pm((0, 3), (0, 2));
    println!("N to Z: (2, 5) and (0, 3) both stand for {}; (0, 3)(0, 2) = {:?}, standing for {}", 2 - 5, pr, pr.0 - pr.1);
    assert!(eq((2, 5), (0, 3)) && pr.0 - pr.1 == (-3) * (-2));
    let p2 = [(0u8, 0u8), (0, 1), (1, 0), (1, 1)];
    let beq = |p: (u8, u8), r: (u8, u8)| p.0.max(r.1) == p.1.max(r.0);
    let mut bad = Vec::new();
    for &p1 in &p2 { for &r in &p2 { for &t in &p2 { if beq(p1, r) && beq(r, t) && !beq(p1, t) { bad.push((p1, r, t)); } } } }
    println!("B with a + d = b + c: {:?} ~ {:?} ~ {:?} but not {:?} ~ {:?}", bad[0].0, bad[0].1, bad[0].2, bad[0].0, bad[0].2);
    let cls: BTreeSet<(u8, u8)> = p2.iter().map(|&p1| *p2.iter().filter(|&&r| [0u8, 1].iter().any(|&t| p1.0.max(r.1).max(t) == p1.1.max(r.0).max(t))).min().unwrap()).collect();
    println!("B with a + d + t = b + c + t: {} class, the zero ring", cls.len());
    assert!(!bad.is_empty() && cls.len() == 1);

    println!("== what breaks ==");
    let (tr, det) = (w(0, 0).add(w(1, 1)), w(0, 0).0 * w(1, 1).0 - w(0, 1).0 * w(1, 0).0);
    let root = ((tr.0 * tr.0 - 4 * det) as f64).sqrt() as i128;
    let ev = [q(tr.0 + root, 2), q(tr.0 - root, 2)];
    let big = (0..2).flat_map(|i| (0..2).map(move |j| (i, j))).map(|(i, j)| w(i, j)).max().unwrap();
    println!("largest entry {}, largest diagonal {}, ordinary eigenvalues {} and {}, max-plus {}", big.s(), w(0, 0).max(w(1, 1)).s(), ev[0].s(), ev[1].s(), lam.s());
    assert!(ev.iter().all(|e| e.0 * e.0 - tr.0 * e.0 + det == 0 && e.1 == 1) && !ev.contains(&lam));
    println!("star of A itself: (A^k)[1][1] at k = 2, 4, 6, 8: {}", [2, 4, 6, 8].iter().map(|&k| p[k][0][0].s()).collect::<Vec<_>>().join(", "));
    let r: M<Mp> = vec![vec![mp(2), Mp(None)], vec![mp(0), mp(1)]];
    for (lm, wv) in [(q(2, 1), vec![mp(0), mp(-2)]), (q(1, 1), vec![Mp(None), mp(0)])] {
        assert!(apply(&r, &wv) == wv.iter().map(|y| Mp(Some(lm)).mul(*y)).collect::<Vec<_>>());
        println!("reducible [[2, -inf], [0, 1]]: eigenvalue {} with v = {}", lm.s(), row(&wv));
    }
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
== the shuttle: A = [[1, 3], [2, 0]] over max-plus ==
cycle 1 -> 1: weight 1, mean 1
cycle 2 -> 2: weight 0, mean 0
cycle 1 -> 2 -> 1: weight 5, mean 5/2
chart,0,0.0,0.0,0.0
chart,1,3.0,2.0,2.5
chart,2,5.0,5.0,5.0
chart,3,8.0,7.0,7.5
chart,4,10.0,10.0,10.0
chart,5,13.0,12.0,12.5
chart,6,15.0,15.0,15.0
chart,7,18.0,17.0,17.5
chart,8,20.0,20.0,20.0
eigenvalue: largest cycle mean 5/2, Karp 5/2, periodic regime 5/2 per step
A - 5/2 = [-3/2, 1/2], [-1/2, -5/2]
star of A - 5/2: [0, 1/2], [-1/2, 0]
v = [0, -1/2], A v = [5/2, 2], 5/2 + v = [5/2, 2]
A^1 = [1, 3], [2, 0]
A^2 = [5, 4], [3, 5]
A^3 = [6, 8], [7, 6]
A^4 = [10, 9], [8, 10]
cyclicity: A^(k+2) = 5 + A^k from k = 2 on
== the project: Design 3, Order 2, Build 5, Test 1 days ==
routes (N): Design[1, 0, 0, 0], Order[1, 1, 0, 0], Build[2, 1, 1, 0], Test[3, 2, 1, 1]
reach (B): Design[1, 0, 0, 0], Order[1, 1, 0, 0], Build[1, 1, 1, 0], Test[1, 1, 1, 1]
heaviest (max-plus): Design[0, -inf, -inf, -inf], Order[3, 0, -inf, -inf], Build[5, 2, 0, -inf], Test[10, 7, 5, 0]
start days [0, 3, 5, 10], finish day 11, routes D to T 3
== homomorphisms, congruences and differences ==
n -> [n > 0] from N to B: zero class [0], h(1) = h(2) = 1
N to Z: (2, 5) and (0, 3) both stand for -3; (0, 3)(0, 2) = (6, 0), standing for 6
B with a + d = b + c: (0, 0) ~ (1, 1) ~ (0, 1) but not (0, 0) ~ (0, 1)
B with a + d + t = b + c + t: 1 class, the zero ring
== what breaks ==
largest entry 3, largest diagonal 1, ordinary eigenvalues 3 and -2, max-plus 5/2
star of A itself: (A^k)[1][1] at k = 2, 4, 6, 8: 5, 10, 15, 20
reducible [[2, -inf], [0, 1]]: eigenvalue 2 with v = [0, -2]
reducible [[2, -inf], [0, 1]]: eigenvalue 1 with v = [-inf, 0]
ALL CHECKS PASS
```

### Lean

Lean proves the card's three theorems for every size of matrix and every semiring they cover, and checks the worked numbers.

- Take an irreducible max-plus matrix whose graph has at least one cycle. Then the cycle means have a largest value, and that value is its one and only max-plus eigenvalue.
- Take any semiring, a square matrix $`A`$ over it and a whole number $`k`$. Then $`(A^k)_{ij}`$ adds up, over walks of $`k`$ arrows from j to i, each walk's product of entries in order.
- Take a commutative semiring that is cancellative. Then a one-to-one homomorphism $`f`$ places it inside a commutative ring, as $`\mathbb{N}`$ sits inside $`\mathbb{Z}`$. Every element of that ring is $`f(a) - f(b)`$ for some $`a`$ and $`b`$.
- Take the shuttle and $`v = (0, -1/2)`$. Then $`A \otimes v = (5/2, 2)`$, which is $`5/2 + v`$.
- Take the shuttle and the project. Then Lean computes $`A^{\otimes 2}`$, the first two rounds of departures and the route counts from Design.
- The sums behind the cycle means, the critical path, the pairs of Step 3 and the Boolean pairs that break transitivity also check.

Karp's formula, the cyclicity theorem, the stars and Floyd-Warshall, and the homomorphisms and congruences are left to the Python and Rust checks.

```lean
-- Semirings: an irreducible max-plus matrix with a cycle has exactly one max-plus eigenvalue, the largest mean weight of a cycle in its graph.
import Mathlib.Algebra.Order.Monoid.Unbundled.WithTop
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Matrix.Mul
import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Relation
import Mathlib.Order.Bounds.Defs
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Data.ZMod.Defs
import Mathlib.Order.ConditionallyCompleteLattice.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! Max-plus numbers are `WithBot ℝ`: the real numbers with `⊥` playing minus infinity.
Max-plus adding is `⊔` (max) and max-plus multiplying is `+`. Entry `A i j` is the weight of
the arrow from node `j` to node `i`; `A i j = ⊥` means there is no such arrow. -/

universe u

namespace MaxPlus

variable {n : ℕ}

/-- The max-plus product `A ⊗ v`: row `i` is `max_j (a_ij + v_j)`. -/
def mulVec (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) (v : Fin n → WithBot ℝ) :
    Fin n → WithBot ℝ :=
  fun i => Finset.univ.sup fun j => A i j + v j

/-- `μ` is a max-plus eigenvalue of `A`: some `v`, not all minus infinity, has
`A ⊗ v = μ ⊗ v`, that is `max_j (a_ij + v_j) = μ + v_i` for every `i`. -/
def IsEigenvalue (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) (μ : ℝ) : Prop :=
  ∃ v : Fin n → WithBot ℝ, (∃ i, v i ≠ ⊥) ∧ ∀ i, mulVec A v i = (μ : WithBot ℝ) + v i

/-- `A` is irreducible: its graph is strongly connected, every node reaching every other
along arrows (an arrow from `j` to `i` exists when `a_ij ≠ ⊥`). -/
def IsIrreducible (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) : Prop :=
  ∀ i j : Fin n, Relation.ReflTransGen (fun a b => A b a ≠ ⊥) j i

/-- A cycle of `A`'s graph: distinct nodes `node 0, …, node len`, with an arrow from each to the
next and from `node len` back to `node 0`. It has `len + 1` arrows. -/
structure SimpleCycle (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) where
  len : ℕ
  node : Fin (len + 1) → Fin n
  distinct : Function.Injective node
  arrow : ∀ t, A (node (t + 1)) (node t) ≠ ⊥

/-- The weight of a cycle, the sum of its arrows (each is a real number). -/
def SimpleCycle.weight {A : Matrix (Fin n) (Fin n) (WithBot ℝ)} (σ : SimpleCycle A) : ℝ :=
  ∑ t, (A (σ.node (t + 1)) (σ.node t)).unbot (σ.arrow t)

/-- The mean weight of a cycle: its weight over its number of arrows. -/
noncomputable def SimpleCycle.mean {A : Matrix (Fin n) (Fin n) (WithBot ℝ)}
    (σ : SimpleCycle A) : ℝ :=
  σ.weight / (σ.len + 1)

end MaxPlus

open MaxPlus

namespace MaxPlusProof

open Finset Fin.NatCast

variable {n : ℕ} (A : Matrix (Fin n) (Fin n) (WithBot ℝ))

/-- The real weight of an arrow, `0` when there is no arrow. -/
noncomputable def wt (i j : Fin n) : ℝ := (A i j).unbotD 0

lemma coe_wt {i j : Fin n} (h : A i j ≠ ⊥) : ((wt A i j : ℝ) : WithBot ℝ) = A i j := by
  obtain ⟨x, hx⟩ := WithBot.ne_bot_iff_exists.mp h
  rw [wt, ← hx, WithBot.unbotD_coe]

lemma unbot_eq_wt {i j : Fin n} (h : A i j ≠ ⊥) : (A i j).unbot h = wt A i j := by
  apply WithBot.coe_injective
  rw [WithBot.coe_unbot, coe_wt A h]

/-- `p 0 → p 1 → ⋯ → p L` is a walk along arrows. -/
def Valid (p : ℕ → Fin n) (L : ℕ) : Prop := ∀ t < L, A (p (t + 1)) (p t) ≠ ⊥

/-- The weight of the walk `p 0 → ⋯ → p L` minus `μ` per arrow. -/
noncomputable def S (μ : ℝ) (p : ℕ → Fin n) (L : ℕ) : ℝ :=
  ∑ t ∈ range L, (wt A (p (t + 1)) (p t) - μ)

/-- Cut the closed piece `p i → ⋯ → p (i + d)` out of a walk. -/
def splice (p : ℕ → Fin n) (i d : ℕ) : ℕ → Fin n := fun t => if t < i then p t else p (t + d)

lemma splice_le {p : ℕ → Fin n} {i d : ℕ} (h : p i = p (i + d)) {t : ℕ} (ht : t ≤ i) :
    splice p i d t = p t := by
  unfold splice
  split_ifs with h1
  · rfl
  · have : t = i := by omega
    subst this
    exact h.symm

lemma splice_ge {p : ℕ → Fin n} {i d t : ℕ} (ht : i ≤ t) : splice p i d t = p (t + d) := by
  unfold splice
  rw [if_neg (by omega)]

variable {A}

lemma splice_valid {p : ℕ → Fin n} {i d e : ℕ} (hv : Valid A p (i + d + e))
    (h : p i = p (i + d)) : Valid A (splice p i d) (i + e) := by
  intro t ht
  by_cases h1 : t < i
  · rw [splice_le h (by omega), splice_le h (by omega)]
    exact hv t (by omega)
  · rw [splice_ge (by omega), splice_ge (by omega), show t + 1 + d = t + d + 1 by omega]
    exact hv (t + d) (by omega)

lemma shift_valid {p : ℕ → Fin n} {i d e : ℕ} (hv : Valid A p (i + d + e)) :
    Valid A (fun s => p (i + s)) d := by
  intro s hs
  show A (p (i + (s + 1))) (p (i + s)) ≠ ⊥
  rw [← add_assoc]
  exact hv (i + s) (by omega)

lemma splice_S (μ : ℝ) {p : ℕ → Fin n} {i d e : ℕ} (h : p i = p (i + d)) :
    S A μ p (i + d + e) = S A μ (splice p i d) (i + e) + S A μ (fun s => p (i + s)) d := by
  unfold S
  rw [sum_range_add, sum_range_add, sum_range_add]
  have h1 : ∑ t ∈ range i, (wt A (splice p i d (t + 1)) (splice p i d t) - μ) =
      ∑ t ∈ range i, (wt A (p (t + 1)) (p t) - μ) := by
    refine sum_congr rfl fun t ht => ?_
    rw [mem_range] at ht
    rw [splice_le h (by omega), splice_le h (by omega)]
  have h2 : ∑ s ∈ range e, (wt A (splice p i d (i + s + 1)) (splice p i d (i + s)) - μ) =
      ∑ s ∈ range e, (wt A (p (i + d + s + 1)) (p (i + d + s)) - μ) := by
    refine sum_congr rfl fun s _ => ?_
    rw [splice_ge (by omega), splice_ge (by omega), show i + s + 1 + d = i + d + s + 1 by omega,
      show i + s + d = i + d + s by omega]
  rw [h1, h2]
  simp only [add_assoc]
  ring

/-- Add one arrow `p L → k` at the end of a walk. -/
def extend (p : ℕ → Fin n) (L : ℕ) (k : Fin n) : ℕ → Fin n := fun t => if t ≤ L then p t else k

lemma extend_valid {p : ℕ → Fin n} {L : ℕ} {k : Fin n} (hv : Valid A p L) (hk : A k (p L) ≠ ⊥) :
    Valid A (extend p L k) (L + 1) := by
  intro t ht
  unfold extend
  by_cases h : t + 1 ≤ L
  · rw [if_pos h, if_pos (by omega)]
    exact hv t (by omega)
  · have : t = L := by omega
    subst this
    rw [if_neg h, if_pos le_rfl]
    exact hk

lemma extend_S (μ : ℝ) (p : ℕ → Fin n) (L : ℕ) (k : Fin n) :
    S A μ (extend p L k) (L + 1) = S A μ p L + (wt A k (p L) - μ) := by
  unfold S
  rw [sum_range_succ]
  congr 1
  · refine sum_congr rfl fun t ht => ?_
    rw [mem_range] at ht
    unfold extend
    rw [if_pos (by omega), if_pos (by omega)]
  · unfold extend
    rw [if_neg (by omega), if_pos le_rfl]

lemma S_succ (μ : ℝ) (p : ℕ → Fin n) (L : ℕ) :
    S A μ p (L + 1) = S A μ p L + (wt A (p (L + 1)) (p L) - μ) := by
  unfold S
  rw [sum_range_succ]

lemma exists_walk {i j : Fin n} (h : Relation.ReflTransGen (fun a b => A b a ≠ ⊥) j i) :
    ∃ (p : ℕ → Fin n) (L : ℕ), Valid A p L ∧ p 0 = j ∧ p L = i := by
  induction h with
  | refl => exact ⟨fun _ => j, 0, fun t ht => absurd ht (Nat.not_lt_zero _), rfl, rfl⟩
  | @tail b c _ hbc ih =>
    obtain ⟨p, L, hv, h0, hL⟩ := ih
    refine ⟨extend p L c, L + 1, extend_valid hv (by rw [hL]; exact hbc), ?_, ?_⟩
    · unfold extend
      rw [if_pos (Nat.zero_le _), h0]
    · unfold extend
      rw [if_neg (by omega)]

/-- A cycle read as a walk that goes round and round. -/
lemma cyc_valid (σ : SimpleCycle A) (L : ℕ) :
    Valid A (fun t => σ.node (t : Fin (σ.len + 1))) L := by
  intro t _
  simp only [Nat.cast_succ]
  exact σ.arrow _

lemma cyc_S (σ : SimpleCycle A) (μ : ℝ) :
    S A μ (fun t => σ.node (t : Fin (σ.len + 1))) (σ.len + 1) = σ.weight - (σ.len + 1) * μ := by
  unfold S SimpleCycle.weight
  rw [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul,
    ← Fin.sum_univ_eq_sum_range (fun t => wt A (σ.node ((t + 1 : ℕ) : Fin (σ.len + 1)))
      (σ.node (t : Fin (σ.len + 1))))]
  congr 1
  · refine Fintype.sum_congr _ _ fun t => ?_
    rw [unbot_eq_wt]
    simp [Nat.cast_succ, Fin.cast_val_eq_self]
  · push_cast
    ring

lemma cycle_bound {μ : ℝ} (hμ : ∀ σ : SimpleCycle A, σ.mean ≤ μ) :
    ∀ m (p : ℕ → Fin n), Valid A p (m + 1) → p (m + 1) = p 0 → S A μ p (m + 1) ≤ 0 := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro p hv hcl
  by_cases hinj : ∀ x ≤ m, ∀ y ≤ m, p x = p y → x = y
  · have hnode : ∀ t : Fin (m + 1), p ((t + 1 : Fin (m + 1)) : ℕ) = p ((t : ℕ) + 1) := by
      intro t
      rw [Fin.val_add_one]
      split_ifs with ht
      · rw [ht, Fin.val_last, hcl]
      · rfl
    let σ : SimpleCycle A :=
      { len := m
        node := fun t => p t
        distinct := fun x y hxy => Fin.ext (hinj x (by omega) y (by omega) hxy)
        arrow := fun t => by
          rw [hnode]
          exact hv t (by omega) }
    have hw : σ.weight = ∑ t ∈ range (m + 1), wt A (p (t + 1)) (p t) := by
      unfold SimpleCycle.weight
      rw [← Fin.sum_univ_eq_sum_range (fun t => wt A (p (t + 1)) (p t))]
      refine Fintype.sum_congr _ _ fun t => ?_
      rw [unbot_eq_wt]
      simp only [σ]
      rw [hnode]
    have hmean := hμ σ
    simp only [SimpleCycle.mean, hw] at hmean
    have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    rw [div_le_iff₀ (by simpa [σ] using hpos)] at hmean
    unfold S
    rw [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul]
    simp only [σ] at hmean
    push_cast
    linarith
  · push_neg at hinj
    obtain ⟨x, hx, y, hy, hxy, hne⟩ := hinj
    have key : ∀ x y, x < y → y ≤ m → p x = p y → S A μ p (m + 1) ≤ 0 := by
      intro x y hlt hy hxy
      obtain ⟨d', rfl⟩ : ∃ d', y = x + (d' + 1) := ⟨y - x - 1, by omega⟩
      obtain ⟨e', he⟩ : ∃ e', m + 1 = x + (d' + 1) + (e' + 1) := ⟨m - x - d' - 1, by omega⟩
      rw [he] at hv hcl ⊢
      rw [splice_S μ hxy]
      have h1 : S A μ (fun s => p (x + s)) (d' + 1) ≤ 0 :=
        ih d' (by omega) _ (shift_valid hv) (by simp only [Nat.add_zero]; exact hxy.symm)
      have h2 : S A μ (splice p x (d' + 1)) (x + (e' + 1)) ≤ 0 := by
        have hv' := splice_valid hv hxy
        have := ih (x + e') (by omega) (splice p x (d' + 1))
          (by rw [show x + e' + 1 = x + (e' + 1) by omega]; exact hv')
          (by rw [show x + e' + 1 = x + (e' + 1) by omega, splice_ge (by omega),
                splice_le hxy (Nat.zero_le _), ← hcl]; congr 1; omega)
        rwa [show x + e' + 1 = x + (e' + 1) by omega] at this
      linarith
    rcases lt_or_gt_of_ne hne with h | h
    · exact key x y h hy hxy
    · exact key y x h hx hxy.symm

lemma walk_bound {μ : ℝ} (hμ : ∀ σ : SimpleCycle A, σ.mean ≤ μ) :
    ∃ K : ℝ, ∀ L (p : ℕ → Fin n), Valid A p L → S A μ p L ≤ K := by
  set M := ∑ i, ∑ j, |wt A i j - μ| with hM
  have hM0 : 0 ≤ M := sum_nonneg fun i _ => sum_nonneg fun j _ => abs_nonneg _
  have hterm : ∀ i j, wt A i j - μ ≤ M := fun i j =>
    (le_abs_self _).trans <| (single_le_sum (f := fun j => |wt A i j - μ|)
      (fun j _ => abs_nonneg _) (mem_univ j)).trans
      (single_le_sum (f := fun i => ∑ j, |wt A i j - μ|)
        (fun i _ => sum_nonneg fun j _ => abs_nonneg _) (mem_univ i))
  refine ⟨n * M, fun L => ?_⟩
  induction L using Nat.strong_induction_on with
  | _ L ih =>
  intro p hv
  by_cases hL : L ≤ n
  · unfold S
    calc ∑ t ∈ range L, (wt A (p (t + 1)) (p t) - μ) ≤ ∑ _t ∈ range L, M :=
          sum_le_sum fun t _ => hterm _ _
      _ = L * M := by simp
      _ ≤ n * M := mul_le_mul_of_nonneg_right (by exact_mod_cast hL) hM0
  · push_neg at hL
    obtain ⟨x, y, hne, hxy⟩ :=
      Fintype.exists_ne_map_eq_of_card_lt (fun t : Fin (n + 1) => p t) (by simp)
    have key : ∀ x y : ℕ, x < y → y ≤ L → p x = p y → S A μ p L ≤ n * M := by
      intro x y hlt hy hxy
      obtain ⟨d', rfl⟩ : ∃ d', y = x + (d' + 1) := ⟨y - x - 1, by omega⟩
      obtain ⟨e, rfl⟩ : ∃ e, L = x + (d' + 1) + e := ⟨L - x - (d' + 1), by omega⟩
      rw [splice_S μ hxy]
      have h1 := cycle_bound hμ d' (fun s => p (x + s)) (shift_valid hv)
        (by simp only [Nat.add_zero]; exact hxy.symm)
      have h2 := ih (x + e) (by omega) _ (splice_valid hv hxy)
      linarith
    have hx := x.isLt
    have hy := y.isLt
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with h | h
    · exact key _ _ h (by omega) hxy
    · exact key _ _ h (by omega) hxy.symm

lemma exists_max_mean (hc : Nonempty (SimpleCycle A)) :
    ∃ σ : SimpleCycle A, ∀ τ : SimpleCycle A, τ.mean ≤ σ.mean := by
  have hfin : (Set.range (SimpleCycle.mean (A := A))).Finite := by
    let F : (Σ l : Fin n, Fin (l.val + 1) → Fin n) → ℝ :=
      fun x => (∑ t, wt A (x.2 (t + 1)) (x.2 t)) / (x.1.val + 1)
    apply (Set.finite_range F).subset
    rintro _ ⟨τ, rfl⟩
    have hlen : τ.len < n := by
      have := Fintype.card_le_of_injective _ τ.distinct
      simp at this
      omega
    refine ⟨⟨⟨τ.len, hlen⟩, τ.node⟩, ?_⟩
    simp only [F, SimpleCycle.mean, SimpleCycle.weight]
    congr 1
    refine Fintype.sum_congr _ _ fun t => ?_
    rw [unbot_eq_wt]
  obtain ⟨σ0⟩ := hc
  obtain ⟨_, ⟨σ, rfl⟩, hmax⟩ := Set.exists_max_image _ id hfin ⟨_, σ0, rfl⟩
  exact ⟨σ, fun τ => hmax _ ⟨τ, rfl⟩⟩

lemma eigen_exists (hA : IsIrreducible A) (σ : SimpleCycle A)
    (hσ : ∀ τ : SimpleCycle A, τ.mean ≤ σ.mean) : IsEigenvalue A σ.mean := by
  set μ := σ.mean with hμdef
  obtain ⟨K, hK⟩ := walk_bound hσ
  set c := σ.node 0 with hc
  let W : Fin n → Set ℝ := fun i =>
    {x | ∃ (p : ℕ → Fin n) (L : ℕ), Valid A p L ∧ p 0 = c ∧ p L = i ∧ x = S A μ p L}
  have hne : ∀ i, (W i).Nonempty := fun i => by
    obtain ⟨p, L, hv, h0, hL⟩ := exists_walk (hA i c)
    exact ⟨_, p, L, hv, h0, hL, rfl⟩
  have hbdd : ∀ i, BddAbove (W i) := fun i =>
    ⟨K, by rintro _ ⟨p, L, hv, -, -, rfl⟩; exact hK L p hv⟩
  let u : Fin n → ℝ := fun i => sSup (W i)
  have hext : ∀ i j, A i j ≠ ⊥ → ∀ x ∈ W j, x + (wt A i j - μ) ∈ W i := by
    rintro i j hij _ ⟨p, L, hv, h0, hL, rfl⟩
    refine ⟨extend p L i, L + 1, extend_valid hv (by rw [hL]; exact hij), ?_, ?_, ?_⟩
    · unfold extend
      rw [if_pos (Nat.zero_le _), h0]
    · unfold extend
      rw [if_neg (by omega)]
    · rw [extend_S, hL]
  have hle : ∀ i j, A i j ≠ ⊥ → wt A i j + u j ≤ μ + u i := by
    intro i j hij
    have : u j ≤ u i - (wt A i j - μ) := csSup_le (hne j) fun x hx => by
      have := le_csSup (hbdd i) (hext i j hij x hx)
      linarith
    linarith
  set m := σ.len with hm
  let q : ℕ → Fin n := fun t => σ.node (t : Fin (m + 1))
  have hq0 : q 0 = c := by simp [q, c]
  have hqlast : q (m + 1) = c := by
    simp only [q, c]
    congr 1
    simp
  have hqv : ∀ L, Valid A q L := cyc_valid σ
  have hqS : S A μ q (m + 1) = σ.weight - (m + 1) * μ := cyc_S σ μ
  have hw0 : σ.weight - (m + 1) * μ = 0 := by
    have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have : σ.weight / (m + 1) = μ := rfl
    field_simp at this
    linarith
  have hcA : A c (q m) ≠ ⊥ := by
    have := hqv (m + 1) m (by omega)
    rwa [hqlast] at this
  have hcrit : μ ≤ wt A c (q m) + u (q m) := by
    have hmem : S A μ q m ∈ W (q m) := ⟨q, m, hqv m, hq0, rfl, rfl⟩
    have h1 := le_csSup (hbdd _) hmem
    have h2 := S_succ (A := A) μ q m
    rw [hqlast] at h2
    linarith
  refine ⟨fun i => (u i : WithBot ℝ), ⟨c, WithBot.coe_ne_bot⟩, fun i => ?_⟩
  show Finset.univ.sup (fun j => A i j + (u j : WithBot ℝ)) = (μ : WithBot ℝ) + (u i : WithBot ℝ)
  apply le_antisymm
  · apply Finset.sup_le
    intro j _
    by_cases hij : A i j = ⊥
    · rw [hij, WithBot.bot_add]
      exact bot_le
    · rw [← coe_wt A hij, ← WithBot.coe_add, ← WithBot.coe_add, WithBot.coe_le_coe]
      exact hle i j hij
  · have hT : ∀ x ∈ W i, ((μ + x : ℝ) : WithBot ℝ) ≤
        Finset.univ.sup (fun j => A i j + (u j : WithBot ℝ)) := by
      rintro _ ⟨p, L, hv, h0, hL, rfl⟩
      cases L with
      | zero =>
        have hi : i = c := hL.symm.trans h0
        subst hi
        calc ((μ + S A μ p 0 : ℝ) : WithBot ℝ) = ((μ : ℝ) : WithBot ℝ) := by simp [S]
          _ ≤ ((wt A (σ.node 0) (q m) + u (q m) : ℝ) : WithBot ℝ) := WithBot.coe_le_coe.mpr hcrit
          _ = A (σ.node 0) (q m) + (u (q m) : WithBot ℝ) := by rw [WithBot.coe_add, coe_wt A hcA]
          _ ≤ _ := Finset.le_sup (f := fun j => A (σ.node 0) j + (u j : WithBot ℝ)) (mem_univ _)
      | succ L =>
        have hij := hv L (by omega)
        rw [hL] at hij
        have hmem : S A μ p L ∈ W (p L) := ⟨p, L, fun t ht => hv t (by omega), h0, rfl, rfl⟩
        have h1 := le_csSup (hbdd _) hmem
        have h2 := S_succ (A := A) μ p L
        rw [hL] at h2
        calc ((μ + S A μ p (L + 1) : ℝ) : WithBot ℝ) ≤ ((wt A i (p L) + u (p L) : ℝ) : WithBot ℝ) :=
              WithBot.coe_le_coe.mpr (by rw [h2]; linarith)
          _ = A i (p L) + (u (p L) : WithBot ℝ) := by rw [WithBot.coe_add, coe_wt A hij]
          _ ≤ _ := Finset.le_sup (f := fun j => A i j + (u j : WithBot ℝ)) (mem_univ _)
    obtain ⟨x0, hx0⟩ := hne i
    have hTne : Finset.univ.sup (fun j => A i j + (u j : WithBot ℝ)) ≠ ⊥ :=
      ne_bot_of_le_ne_bot WithBot.coe_ne_bot (hT x0 hx0)
    obtain ⟨t, ht⟩ := WithBot.ne_bot_iff_exists.mp hTne
    rw [← ht] at hT ⊢
    have : u i ≤ t - μ := csSup_le (hne i) fun x hx => by
      have := WithBot.coe_le_coe.mp (hT x hx)
      linarith
    rw [← WithBot.coe_add, WithBot.coe_le_coe]
    linarith

lemma eigen_unique (hA : IsIrreducible A) {μ : ℝ} (hμ : ∀ τ : SimpleCycle A, τ.mean ≤ μ)
    (σ : SimpleCycle A) (hσ : σ.mean = μ) {μ' : ℝ} (h : IsEigenvalue A μ') : μ' = μ := by
  obtain ⟨v, ⟨i0, hi0⟩, hev⟩ := h
  have hfin : ∀ i, v i ≠ ⊥ := by
    intro i
    induction hA i i0 with
    | refl => exact hi0
    | @tail b c _ hbc ih =>
      intro hc
      have h1 : A c b + v b ≤ mulVec A v c :=
        Finset.le_sup (f := fun j => A c j + v j) (mem_univ b)
      rw [hev c, hc, WithBot.add_bot] at h1
      exact (WithBot.add_ne_bot.mpr ⟨hbc, ih⟩) (le_bot_iff.mp h1)
  let w : Fin n → ℝ := fun i => (v i).unbot (hfin i)
  have hvw : ∀ i, v i = (w i : WithBot ℝ) := fun i => (WithBot.coe_unbot _ _).symm
  have hle : ∀ i j, A i j ≠ ⊥ → wt A i j + w j ≤ μ' + w i := by
    intro i j hij
    have h1 : A i j + v j ≤ mulVec A v i :=
      Finset.le_sup (f := fun j => A i j + v j) (mem_univ j)
    rw [hev i, hvw, hvw, ← coe_wt A hij, ← WithBot.coe_add, ← WithBot.coe_add,
      WithBot.coe_le_coe] at h1
    exact h1
  have hex : ∀ i, ∃ j, A i j ≠ ⊥ ∧ wt A i j + w j = μ' + w i := by
    intro i
    have : Nonempty (Fin n) := ⟨i⟩
    obtain ⟨j, -, hj⟩ :=
      Finset.exists_mem_eq_sup Finset.univ Finset.univ_nonempty (fun j => A i j + v j)
    have hj' : A i j + v j = (μ' : WithBot ℝ) + v i := by
      rw [← hev i]
      exact hj.symm
    have hij : A i j ≠ ⊥ := by
      intro hb
      rw [hb, WithBot.bot_add, hvw, ← WithBot.coe_add] at hj'
      exact WithBot.bot_ne_coe hj'
    refine ⟨j, hij, ?_⟩
    rw [hvw, hvw, ← coe_wt A hij, ← WithBot.coe_add, ← WithBot.coe_add] at hj'
    exact WithBot.coe_injective hj'
  apply le_antisymm
  · choose π hπ hπeq using hex
    let q : ℕ → Fin n := fun t => π^[t] i0
    have hqs : ∀ t, q (t + 1) = π (q t) := fun t => Function.iterate_succ_apply' π t i0
    obtain ⟨x, y, hne, hxy⟩ :=
      Fintype.exists_ne_map_eq_of_card_lt (fun t : Fin (n + 1) => q t) (by simp)
    have key : ∀ x y : ℕ, x < y → q x = q y → μ' ≤ μ := by
      intro x y hlt hxy
      obtain ⟨d', rfl⟩ : ∃ d', y = x + (d' + 1) := ⟨y - x - 1, by omega⟩
      let p : ℕ → Fin n := fun s => q (x + (d' + 1) - s)
      have hv : Valid A p (d' + 1) := by
        intro s hs
        simp only [p]
        rw [show x + (d' + 1) - s = (x + (d' + 1) - (s + 1)) + 1 by omega, hqs]
        exact hπ _
      have hcl : p (d' + 1) = p 0 := by
        simp only [p]
        rw [show x + (d' + 1) - (d' + 1) = x by omega, Nat.sub_zero]
        exact hxy
      have hS := cycle_bound hμ d' p hv hcl
      have hcomp : S A μ p (d' + 1) = (d' + 1) * (μ' - μ) := by
        unfold S
        rw [← sum_range_reflect]
        have hterm : ∀ k ∈ range (d' + 1),
            wt A (p (d' + 1 - 1 - k + 1)) (p (d' + 1 - 1 - k)) - μ =
              (μ' - μ) + (w (q (x + k)) - w (q (x + (k + 1)))) := by
          intro k hk
          rw [mem_range] at hk
          simp only [p]
          rw [show x + (d' + 1) - (d' + 1 - 1 - k + 1) = x + k by omega,
            show x + (d' + 1) - (d' + 1 - 1 - k) = x + (k + 1) by omega, ← add_assoc, hqs]
          linarith [hπeq (q (x + k))]
        refine (sum_congr rfl hterm).trans ?_
        rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul,
          sum_range_sub' (fun k => w (q (x + k)))]
        simp only [Nat.add_zero]
        rw [hxy]
        push_cast
        ring
      have hpos : (0 : ℝ) < d' + 1 := by positivity
      by_contra hc
      push_neg at hc
      have := mul_pos hpos (sub_pos.mpr hc)
      linarith
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with h | h
    · exact key _ _ h hxy
    · exact key _ _ h hxy.symm
  · rw [← hσ]
    unfold SimpleCycle.mean
    rw [div_le_iff₀ (by positivity)]
    unfold SimpleCycle.weight
    have hterm : ∀ t, (A (σ.node (t + 1)) (σ.node t)).unbot (σ.arrow t) ≤
        μ' + w (σ.node (t + 1)) - w (σ.node t) := by
      intro t
      rw [unbot_eq_wt]
      linarith [hle _ _ (σ.arrow t)]
    have hshift : ∑ t, w (σ.node (t + 1)) = ∑ t, w (σ.node t) :=
      Fintype.sum_equiv (Equiv.addRight (1 : Fin (σ.len + 1))) _ _ (fun t => rfl)
    calc ∑ t, (A (σ.node (t + 1)) (σ.node t)).unbot (σ.arrow t)
        ≤ ∑ t : Fin (σ.len + 1), (μ' + w (σ.node (t + 1)) - w (σ.node t)) :=
          sum_le_sum fun t _ => hterm t
      _ = μ' * (σ.len + 1) := by
          rw [sum_sub_distrib, sum_add_distrib, hshift]
          simp
          ring

#print axioms coe_wt
#print axioms unbot_eq_wt
#print axioms splice_le
#print axioms splice_ge
#print axioms splice_valid
#print axioms shift_valid
#print axioms splice_S
#print axioms extend_valid
#print axioms extend_S
#print axioms S_succ
#print axioms exists_walk
#print axioms cyc_valid
#print axioms cyc_S
#print axioms cycle_bound
#print axioms walk_bound
#print axioms exists_max_mean
#print axioms eigen_exists
#print axioms eigen_unique

end MaxPlusProof

namespace RingOfDiff

variable (R : Type u) [CommSemiring R] [IsCancelAdd R]

def setoid : Setoid (R × R) where
  r p q := p.1 + q.2 = p.2 + q.1
  iseqv := by
    refine ⟨fun p => add_comm _ _, fun h => by rw [add_comm, ← h, add_comm], ?_⟩
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩ h1 h2
    simp only at h1 h2 ⊢
    apply add_right_cancel (b := c + d)
    calc a + f + (c + d) = (a + d) + (c + f) := by ac_rfl
      _ = (b + c) + (d + e) := by rw [h1, h2]
      _ = b + e + (c + d) := by ac_rfl

def T : Type u := Quotient (setoid R)

variable {R}

def mk (a b : R) : T R := Quotient.mk (setoid R) (a, b)

theorem mk_eq_mk {a b c d : R} : mk a b = mk c d ↔ a + d = b + c :=
  Quotient.eq (r := setoid R)

theorem ind {P : T R → Prop} (h : ∀ a b, P (mk a b)) (x : T R) : P x :=
  Quotient.ind (fun p => h p.1 p.2) x

instance : Zero (T R) := ⟨mk 0 0⟩
instance : One (T R) := ⟨mk 1 0⟩

instance : Add (T R) :=
  ⟨Quotient.map₂ (fun p q => (p.1 + q.1, p.2 + q.2)) (by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h ⟨c, d⟩ ⟨c', d'⟩ h'
    change a + b' = b + a' at h
    change c + d' = d + c' at h'
    change a + c + (b' + d') = b + d + (a' + c')
    calc a + c + (b' + d') = (a + b') + (c + d') := by ac_rfl
      _ = (b + a') + (d + c') := by rw [h, h']
      _ = b + d + (a' + c') := by ac_rfl)⟩

instance : Neg (T R) :=
  ⟨Quotient.map (fun p => (p.2, p.1)) (by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h
    change a + b' = b + a' at h
    change b + a' = a + b'
    rw [h])⟩

theorem mul_wd {a b a' b' c d : R} (h : a + b' = b + a') :
    a * c + b * d + (a' * d + b' * c) = a * d + b * c + (a' * c + b' * d) := by
  apply add_right_cancel (b := b' * c + b' * d)
  calc a * c + b * d + (a' * d + b' * c) + (b' * c + b' * d)
        = (a + b') * c + (b + a') * d + (b' * c + b' * d) := by ring
      _ = (b + a') * c + (a + b') * d + (b' * c + b' * d) := by rw [h]
      _ = a * d + b * c + (a' * c + b' * d) + (b' * c + b' * d) := by ring

instance : Mul (T R) :=
  ⟨Quotient.map₂ (fun p q => (p.1 * q.1 + p.2 * q.2, p.1 * q.2 + p.2 * q.1)) (by
    rintro ⟨a, b⟩ ⟨a', b'⟩ h ⟨c, d⟩ ⟨c', d'⟩ h'
    change a + b' = b + a' at h
    change c + d' = d + c' at h'
    have h1 : (setoid R).r (a * c + b * d, a * d + b * c) (a' * c + b' * d, a' * d + b' * c) :=
      mul_wd h
    have h2 : (setoid R).r (a' * c + b' * d, a' * d + b' * c) (a' * c' + b' * d', a' * d' + b' * c') := by
      have := mul_wd (a := c) (b := d) (a' := c') (b' := d') (c := a') (d := b') h'
      change _ = _
      calc a' * c + b' * d + (a' * d' + b' * c') = c * a' + d * b' + (c' * b' + d' * a') := by ring
        _ = c * b' + d * a' + (c' * a' + d' * b') := this
        _ = _ := by ring
    exact (setoid R).trans h1 h2)⟩

theorem mk_add (a b c d : R) : mk a b + mk c d = mk (a + c) (b + d) := rfl
theorem mk_mul (a b c d : R) : mk a b * mk c d = mk (a * c + b * d) (a * d + b * c) := rfl
theorem mk_neg (a b : R) : -mk a b = mk b a := rfl
theorem zero_def : (0 : T R) = mk 0 0 := rfl
theorem one_def : (1 : T R) = mk 1 0 := rfl

instance : CommRing (T R) where
  add_assoc := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_add, add_assoc]
  zero_add := by intro x; induction x using ind; simp only [zero_def, mk_add, zero_add]
  add_zero := by intro x; induction x using ind; simp only [zero_def, mk_add, add_zero]
  add_comm := by
    intro x y; induction x using ind; induction y using ind; simp only [mk_add, add_comm]
  neg_add_cancel := by
    intro x; induction x using ind; rw [mk_neg, mk_add, zero_def, mk_eq_mk]; simp [add_comm]
  mul_assoc := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_mul]; congr 1 <;> ring
  one_mul := by intro x; induction x using ind; simp only [one_def, mk_mul]; congr 1 <;> ring
  mul_one := by intro x; induction x using ind; simp only [one_def, mk_mul]; congr 1 <;> ring
  zero_mul := by intro x; induction x using ind; simp only [zero_def, mk_mul]; congr 1 <;> ring
  mul_zero := by intro x; induction x using ind; simp only [zero_def, mk_mul]; congr 1 <;> ring
  left_distrib := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_mul, mk_add]; congr 1 <;> ring
  right_distrib := by
    intro x y z; induction x using ind; induction y using ind; induction z using ind
    simp only [mk_mul, mk_add]; congr 1 <;> ring
  mul_comm := by
    intro x y; induction x using ind; induction y using ind
    simp only [mk_mul]; congr 1 <;> ring
  nsmul := nsmulRec
  zsmul := zsmulRec

def emb : R →+* T R where
  toFun a := mk a 0
  map_one' := rfl
  map_mul' a b := by
    change mk (a * b) 0 = mk (a * b + 0 * 0) (a * 0 + 0 * b); simp
  map_zero' := rfl
  map_add' a b := by change mk (a + b) 0 = mk (a + b) (0 + 0); simp

theorem emb_injective : Function.Injective (emb : R →+* T R) := by
  intro a b h
  change mk a 0 = mk b 0 at h
  rw [mk_eq_mk] at h
  simpa using h

theorem eq_sub (t : T R) : ∃ a b : R, t = emb a - emb b := by
  induction t using ind with
  | h a b =>
    refine ⟨a, b, ?_⟩
    rw [sub_eq_add_neg]
    change mk a b = mk a 0 + mk 0 b
    rw [mk_add]; simp

#print axioms mk_eq_mk
#print axioms ind
#print axioms mul_wd
#print axioms mk_add
#print axioms mk_mul
#print axioms mk_neg
#print axioms zero_def
#print axioms one_def
#print axioms emb_injective
#print axioms eq_sub

end RingOfDiff

/-- The max-plus eigenvalue theorem (Cuninghame-Green): if the graph of a square max-plus
matrix `A` is strongly connected and has at least one cycle, then the cycle means have a
largest value `μ`, and `μ` is the one and only max-plus eigenvalue of `A`. -/
theorem maxPlus_eigenvalue_unique_eq_max_cycle_mean {n : ℕ}
    (A : Matrix (Fin n) (Fin n) (WithBot ℝ)) (hA : IsIrreducible A) (hcyc : Nonempty (SimpleCycle A)) :
    ∃ μ : ℝ, IsGreatest (Set.range (SimpleCycle.mean (A := A))) μ ∧
      ∀ μ' : ℝ, IsEigenvalue A μ' ↔ μ' = μ := by
  obtain ⟨σ, hσ⟩ := MaxPlusProof.exists_max_mean hcyc
  refine ⟨σ.mean, ⟨⟨σ, rfl⟩, by rintro _ ⟨τ, rfl⟩; exact hσ τ⟩, fun μ' => ⟨fun h => ?_, fun h => ?_⟩⟩
  · exact MaxPlusProof.eigen_unique hA hσ σ rfl h
  · subst h
    exact MaxPlusProof.eigen_exists hA σ hσ

/-- Matrix powers add up walks, over any semiring: `(A^k)_ij` is the sum, over all walks
`i = p 0 ← p 1 ← ⋯ ← p k = j` of `k` arrows from `j` to `i`, of the product of the entries
along the walk, taken in order. -/
theorem matrix_pow_apply_eq_sum_walks {S : Type*} [Semiring S] {n : ℕ}
    (A : Matrix (Fin n) (Fin n) S) (k : ℕ) (i j : Fin n) :
    (A ^ k) i j = ∑ p ∈ Finset.univ.filter
        (fun p : Fin (k + 1) → Fin n => p 0 = i ∧ p (Fin.last k) = j),
      (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod := by
  induction k generalizing i with
  | zero =>
    rw [Finset.sum_filter, ← (Equiv.funUnique (Fin 1) (Fin n)).symm.sum_comp]
    simp only [Equiv.funUnique_symm_apply, Fin.isValue,
      Fin.last_zero, List.ofFn_zero, List.prod_nil, Finset.sum_boole]
    rcases eq_or_ne i j with rfl | h
    · simp [Finset.filter_eq']
    · simp only [pow_zero, Matrix.one_apply, h, ite_false]
      convert (Nat.cast_zero (R := S)).symm
      rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      rintro x - ⟨h1, h2⟩
      exact h (h1.symm.trans h2)
  | succ k ih =>
    rw [pow_succ', Matrix.mul_apply]
    simp only [ih]
    have key : ∀ p : Fin (k + 1) → Fin n,
        (List.ofFn fun t : Fin (k + 1) =>
          A ((Fin.cons i p : Fin (k + 2) → Fin n) t.castSucc) ((Fin.cons i p : Fin (k + 2) → Fin n) t.succ)).prod
          = A i (p 0) * (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod := by
      intro p
      rw [List.ofFn_succ, List.prod_cons]
      congr 2
    calc ∑ x, A i x * ∑ p ∈ Finset.univ.filter (fun p : Fin (k + 1) → Fin n => p 0 = x ∧ p (Fin.last k) = j),
          (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod
        = ∑ p : Fin (k + 1) → Fin n, if p (Fin.last k) = j then
            A i (p 0) * (List.ofFn fun t : Fin k => A (p t.castSucc) (p t.succ)).prod else 0 := by
          simp only [Finset.mul_sum, Finset.sum_filter, mul_ite, mul_zero]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun p _ => ?_
          simp only [ite_and]
          rw [Finset.sum_ite_eq]
          simp
      _ = _ := by
          symm
          rw [Finset.sum_filter, ← (Fin.consEquiv (n := k + 1) fun _ => Fin n).sum_comp,
            Fintype.sum_prod_type]
          simp only [Fin.consEquiv_apply, Fin.cons_zero]
          rw [Fintype.sum_eq_single i (fun l hl => Finset.sum_eq_zero fun p _ => by simp [hl])]
          refine Finset.sum_congr rfl fun p _ => ?_
          simp only [true_and]
          rw [← Fin.succ_last, Fin.cons_succ, key]

/-- The ring of differences: a commutative semiring in which adding is cancellative
(`a + c = b + c` forces `a = b`) sits one-to-one inside a commutative ring, every element of
which is a difference of two elements from the semiring, as `ℕ` sits inside `ℤ`. -/
theorem cancellative_semiring_embeds_in_ring_of_differences (R : Type u) [CommSemiring R]
    [IsCancelAdd R] :
    ∃ (T : Type u) (_ : CommRing T) (f : R →+* T),
      Function.Injective f ∧ ∀ t : T, ∃ a b : R, t = f a - f b := by
  exact ⟨RingOfDiff.T R, inferInstance, RingOfDiff.emb, RingOfDiff.emb_injective, RingOfDiff.eq_sub⟩

/-! The card's whole-number examples. -/

-- The shuttle `A = [[1, 3], [2, 0]]`: the cycles 1 → 1, 2 → 2, 1 → 2 → 1 weigh 1, 0 and 5;
-- the eigenvalue 5/2 satisfies 1 ≤ λ, 0 ≤ λ and 5 = 2λ.
example : (1 : ℚ) ≤ 5 / 2 ∧ (0 : ℚ) ≤ 5 / 2 ∧ (2 + 3 : ℚ) = 2 * (5 / 2) := by norm_num

-- The shuttle's eigenvector: A ⊗ (0, -1/2) = (5/2, 2) = 5/2 + (0, -1/2).
example :
    MaxPlus.mulVec !![(1 : WithBot ℝ), 3; 2, 0] ![(0 : WithBot ℝ), ((-1 / 2 : ℝ) : WithBot ℝ)] =
      ![((5 / 2 : ℝ) : WithBot ℝ), (2 : WithBot ℝ)] := by
  funext i
  fin_cases i <;>
    simp [MaxPlus.mulVec, Fin.univ_succ, ← WithBot.coe_add, ← WithBot.coe_one, ← WithBot.coe_ofNat,
      ← WithBot.coe_zero] <;> norm_num

-- `A ⊗ A = [[5, 4], [3, 5]]`, entry by entry as max of sums.
example : max (1 + 1) (3 + 2) = (5 : ℤ) ∧ max (1 + 3) (3 + 0) = (4 : ℤ) ∧
    max (2 + 1) (0 + 2) = (3 : ℤ) ∧ max (2 + 3) (0 + 0) = (5 : ℤ) := by decide

-- Departures from `x(0) = (0, 0)`: x(1) = (3, 2), x(2) = (5, 5).
example : max (1 + 0) (3 + 0) = (3 : ℤ) ∧ max (2 + 0) (0 + 0) = (2 : ℤ) ∧
    max (1 + 3) (3 + 2) = (5 : ℤ) ∧ max (2 + 3) (0 + 2) = (5 : ℤ) := by decide

-- The project: routes from Design over ℕ, the column of `I + M + M^2 + M^3`, are 1, 1, 2, 3.
example :
    let M : Matrix (Fin 4) (Fin 4) ℕ := !![0, 0, 0, 0; 1, 0, 0, 0; 1, 1, 0, 0; 0, 1, 1, 0]
    (fun i => (1 + M + M ^ 2 + M ^ 3 : Matrix (Fin 4) (Fin 4) ℕ) i 0) = ![1, 1, 2, 3] := by
  decide

-- Heaviest route Design → Order → Build → Test weighs 3 + 2 + 5 = 10, so Test ends on day 11.
example : (3 + 2 + 5 : ℕ) = 10 ∧ 10 + 1 = 11 := by decide

-- Ring of differences: (2, 5) and (0, 3) both stand for −3, and (0, 3)(0, 2) = (6, 0).
example : (2 + 3 : ℕ) = 5 + 0 ∧ (0 * 0 + 3 * 2, 0 * 2 + 3 * 0) = ((6 : ℕ), (0 : ℕ)) := by decide

-- In the Boolean semiring (adding is or) the relation a + d = b + c is not transitive:
-- (0, 0) ~ (1, 1) ~ (0, 1), but not (0, 0) ~ (0, 1).
example :
    let rel : Bool × Bool → Bool × Bool → Prop := fun p q => (p.1 || q.2) = (p.2 || q.1)
    rel (false, false) (true, true) ∧ rel (true, true) (false, true) ∧
      ¬ rel (false, false) (false, true) := by decide

#print axioms maxPlus_eigenvalue_unique_eq_max_cycle_mean
#print axioms matrix_pow_apply_eq_sum_walks
#print axioms cancellative_semiring_embeds_in_ring_of_differences
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'MaxPlusProof.coe_wt' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.unbot_eq_wt' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.splice_le' depends on axioms: [propext, Quot.sound]
'MaxPlusProof.splice_ge' depends on axioms: [propext, Quot.sound]
'MaxPlusProof.splice_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.shift_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.splice_S' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.extend_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.extend_S' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.S_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.exists_walk' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.cyc_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.cyc_S' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.cycle_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.walk_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.exists_max_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.eigen_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxPlusProof.eigen_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'RingOfDiff.mk_eq_mk' depends on axioms: [propext, Quot.sound]
'RingOfDiff.ind' depends on axioms: [propext]
'RingOfDiff.mul_wd' depends on axioms: [propext]
'RingOfDiff.mk_add' depends on axioms: [propext, Quot.sound]
'RingOfDiff.mk_mul' depends on axioms: [propext, Quot.sound]
'RingOfDiff.mk_neg' depends on axioms: [propext, Quot.sound]
'RingOfDiff.zero_def' depends on axioms: [propext]
'RingOfDiff.one_def' depends on axioms: [propext]
'RingOfDiff.emb_injective' depends on axioms: [propext, Quot.sound]
'RingOfDiff.eq_sub' depends on axioms: [propext, Quot.sound]
'maxPlus_eigenvalue_unique_eq_max_cycle_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'matrix_pow_apply_eq_sum_walks' depends on axioms: [propext, Classical.choice, Quot.sound]
'cancellative_semiring_embeds_in_ring_of_differences' depends on axioms: [propext, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: lengthen the trip from 2 to 1 from 3 hours to 5. Set `A[0][1]` to 5. The loop 1 → 2 → 1 now weighs 7 over 2 arrows, so $`\lambda = 7/2`$, and the asserts that expect 5/2 fail at once.
> - Guess first: make station 1's platform delay 4 hours instead of 1. Set `A[0][0]` to 4. The self-loop now averages 4, above the round trip's 5/2, so $`\lambda = 4`$ by all three roads and the critical cycle is the platform. By the cyclicity theorem the cyclicity drops to 1, that loop's length; the eigenvalue assert stops the run before the cyclicity line prints.
> - Guess first: Build takes 8 days, not 5. Set `dur[2]` to 8. Test's start becomes 3 + 2 + 8 = 13 and the finish 14; the route count stays 3 and the reachability table does not change.
> - Guess first: add an arrow from node 2 back to node 1 in the reducible example, so `R[0][1]` is 0 instead of minus infinity. The graph is now strongly connected, and the only eigenvalue is 2: the assert for eigenvalue 1 fails.

---

## The usual mistake

> [!warning]
> **Treating max as if it could be undone.** In max-plus, $`x \oplus 3 = 3`$ for every $`x \le 3`$, so there is no subtraction to solve with. Inverting A, eliminating rows, or reading off a quotient from the set sent to zero all fail. The kernel of $`h : \mathbb{N} \to \mathbb{B}`$ is $`\{0\}`$, yet $`h(1) = h(2)`$. Quotients come from congruences, and eigenvalues come from cycles.
>
> Smaller traps:
> - **Reading the eigenvalue off the entries.** The largest entry of A is 3 and the largest diagonal entry is 1; the rhythm is 5/2.
> - **Using ordinary eigenvalues.** They are 3 and −2, answers to a question about sums of products.
> - **Mixing conventions.** Read in min-plus, the same matrix gives the lightest cycle mean, 0, not 5/2.
> - **Starring a matrix with a heavy cycle.** The corner of $`A^{\otimes k}`$ grows 5, 10, 15, 20; subtract $`\lambda`$ first.

---

## Where you meet it in real life

- **Railway timetables.** The Dutch intercity network has been modelled as $`x(k + 1) = A \otimes x(k)`$. The eigenvalue is the shortest cycle time the network can keep, and the critical cycle names the bottleneck.
- **Project planning.** The critical path method is the max-plus star of the task graph ([Scheduling](../../14-Applied%20and%20computational/05-Operations%20Research/04-scheduling-and-the-critical-path.md)).
- **Production lines.** When each machine waits for its parts and its previous job, throughput is one over the eigenvalue. Speeding up a machine off the critical cycle changes nothing.
- **Dynamic programming.** Floyd-Warshall is a min-plus star. The Viterbi algorithm, which finds the most likely hidden sequence in speech recognition and gene finding, is a max-plus product of log-probabilities.
- **Regular expressions.** The star in a pattern such as `a*b` is the Kleene star in the semiring of sets of strings, where adding is union and multiplying joins strings end to end.

> **Say it back**
> A semiring has every ring rule except subtraction: the natural numbers, true/false logic and max-plus are the main examples. Without subtraction, congruences replace ideals, and only cancellative semirings complete to rings, as $`\mathbb{N}`$ completes to $`\mathbb{Z}`$. Matrix powers still add up walks: over $`\mathbb{N}`$ they count routes, over true/false they decide reachability, over max-plus they find the heaviest route, and the Kleene star covers every length at once. Over max-plus an irreducible matrix has exactly one eigenvalue, its heaviest average cycle, with a column of the star of $`A - \lambda`$ as eigenvector. For the shuttle that is 5/2 hours per round, timetable $`(0, -1/2)`$.

---

## What this builds on

- [Tropical geometry and computation](../06-Schemes%20and%20Modern%20Language/09-tropical-and-computational-geometry-in-outline.md): min-plus arithmetic and its sign convention, which this card flips to max-plus.
- [Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md): modules over a noncommutative ring, which become semimodules once the negatives go.
- [Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md): the axiom list that a semiring keeps, minus subtraction.
- [Boolean algebra](../../03-Algebra/10-For%20the%20Curious/05-boolean-algebra-and-lattices.md): true/false with or and and, the semiring $`\mathbb{B}`$ of reachability.
- [The adjacency matrix](../../04-Combinatorics%20and%20graphs/09-Graphs%20-%20Dots%20and%20Lines/07-adjacency-matrix-and-walk-counting.md): powers of a 0/1 matrix count walks, the $`\mathbb{N}`$ case of Step 4.
- [Bellman-Ford](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/06-bellman-ford-and-arbitrage.md): cheapest routes and Floyd-Warshall, the min-plus star.
- [Scheduling](../../14-Applied%20and%20computational/05-Operations%20Research/04-scheduling-and-the-critical-path.md): the critical path, which Step 5 computes as a max-plus star.

## Where this goes next

- [Near-rings](19-near-rings-and-near-fields.md): the next card drops a different ring axiom, the distributive law on one side, and keeps subtraction.
- [Enriched categories](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/08-enriched-categories.md): a min-plus matrix product becomes composition in a category whose arrows carry distances.

The question this card leaves open: for a reducible matrix, which of its several eigenvalues does a given starting timetable follow, and how long is the wait before the periodic pattern starts?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Golan, Jonathan S. *Semirings and their Applications*. Kluwer Academic Publishers (now Springer), 1999. [doi:10.1007/978-94-015-9333-5](https://doi.org/10.1007/978-94-015-9333-5). Semiring axioms, homomorphisms, congruences against ideals, and the ring of differences.
- Butkovič, Peter. *Max-linear Systems: Theory and Algorithms*. Springer Monographs in Mathematics, Springer, 2010. [doi:10.1007/978-1-84996-299-5](https://doi.org/10.1007/978-1-84996-299-5). The eigenvalue theorem, the star, Karp's formula and cyclicity, with proofs.
- Cuninghame-Green, Raymond. *Minimax Algebra*. Lecture Notes in Economics and Mathematical Systems 166, Springer, 1979. [doi:10.1007/978-3-642-48708-8](https://doi.org/10.1007/978-3-642-48708-8). The first systematic account of max-plus linear algebra.
- Heidergott, Bernd, Geert Jan Olsder and Jacob van der Woude. *Max Plus at Work: Modeling and Analysis of Synchronized Systems*. Princeton University Press, 2006. [doi:10.1515/9781400865239](https://doi.org/10.1515/9781400865239). Timetables as max-plus systems and the Dutch railway case study.
- Karp, Richard M. "A characterization of the minimum cycle mean in a digraph." *Discrete Mathematics* 23, no. 3 (1978): 309–311. [doi:10.1016/0012-365X(78)90011-0](https://doi.org/10.1016/0012-365X(78)90011-0). Karp's formula, the code's second road to the eigenvalue.
