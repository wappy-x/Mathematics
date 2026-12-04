# Pre-Lie algebras: a product whose associator is symmetric in its first two slots, so its commutator is a Lie bracket, with rooted trees as the free example

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Nonassociative Algebras](../README.md#s09) → Pre-Lie algebras

---

## General Overview

Take two velocity fields on a line. The first, $`x^2\,d/dx`$, moves a point at $`x`$ with speed $`x^2`$. The second, $`x^3\,d/dx`$, moves it with speed $`x^3`$.

There is a natural way to "multiply" them: differentiate the second field's speed along the first. That gives $`x^2 \cdot (x^3)' = 3x^4`$. In the other order it gives $`x^3 \cdot (x^2)' = 2x^4`$. The difference, $`x^4`$, is exactly the [Lie bracket](../03-Manifolds/08-lie-brackets-and-frobenius-theorem.md) of the two fields: the leading gap left when the two flows are done in swapped order.

So a product that is not a bracket, and not even associative, produces a bracket by subtraction. The rule that makes this work is one symmetry, and that symmetry is the definition of a **pre-Lie algebra**.

The same rule governs rooted trees: hanging one tree onto each vertex of another, in turn, is a pre-Lie product. Rooted trees are the most general pre-Lie algebra built from one element. The same trees index the order conditions of every Runge–Kutta method, because differentiating one term of a solution along the law of motion is grafting (Step 4). There are 1, 1, 2, 4, 9 and 20 trees with 1 to 6 vertices, so 37 conditions for order 6.

**A product is pre-Lie when its associator, the failure of "(ab)c = a(bc)", is unchanged by swapping a and b; that one symmetry makes ab − ba a Lie bracket, it holds for differentiating vector fields along each other in flat coordinates, and grafting rooted trees is the freest example.**

**What kind of fact this is:** the pre-Lie identity is a definition. "The commutator is a Lie bracket", "derivative along a field is pre-Lie" and "grafting is pre-Lie" are theorems proved on this card in Why it works. "Rooted trees are the free pre-Lie algebra on one generator" is a theorem stated with its source (Chapoton and Livernet, 2001); the code checks the half of it that is a finite computation. The counts 1, 1, 2, 4, 9, 20 are exact, found by three methods.

### The picture: grafting one dot onto a two-dot tree

```mermaid
flowchart LR
    subgraph S["the chain [•]"]
        direction BT
        s1(("root")) --- s2(("•"))
    end
    subgraph A["onto the top vertex: [[•]]"]
        direction BT
        a1(("root")) --- a2(("•")) --- a3(("new"))
    end
    subgraph B["onto the root: [••]"]
        direction BT
        b1(("root")) --- b2(("•"))
        b1 --- b3(("new"))
    end
    S -->|"one term per vertex"| A
    S -->|"one term per vertex"| B
```

Schematic. The product $`\bullet \triangleright [\bullet]`$ grafts a new dot onto each vertex of the chain in turn and adds the results: $`[[\bullet]] + [\bullet\bullet]`$. Each tree is drawn with its root at the bottom.

---

## The formula

Notation first, in words. An **algebra** $`A`$ here is a vector space with a product $`a \triangleright b`$ that is bilinear: linear in $`a`$ for fixed $`b`$, and in $`b`$ for fixed $`a`$. Read $`a \triangleright b`$ as "a acts on b". Nothing says the product is associative or commutative.

The **associator** measures how far the product is from associative:

```math
(a, b, c) = (a \triangleright b) \triangleright c - a \triangleright (b \triangleright c)
```

**Read it aloud:** multiply a and b first, then by c; subtract a times the product of b and c.

The algebra is **left pre-Lie** (also called left-symmetric) when the associator does not change if its first two slots swap:

```math
(a, b, c) = (b, a, c) \quad \text{for all } a, b, c \text{ in } A
```

**Read it aloud:** the associator is symmetric in its first two slots.

The **commutator** of the product is then a Lie bracket: it is antisymmetric and satisfies the Jacobi identity.

```math
[a, b] = a \triangleright b - b \triangleright a, \qquad [[a, b], c] + [[b, c], a] + [[c, a], b] = 0
```

**Read it aloud:** the bracket is "a acts on b minus b acts on a", and its three cyclic double brackets cancel.

The two main examples:

```math
X \triangleright Y = \nabla_X Y = X^j\,\partial_j Y^i\,\partial_i \text{ on } \mathbb{R}^n, \qquad s \triangleright t = \sum_{v \text{ a vertex of } t} \big(t \text{ with } s \text{ grafted onto } v\big)
```

**Read it aloud:** for vector fields, differentiate each component of Y along X; for rooted trees, join the root of s by a new edge to each vertex of t in turn, and add the trees made.

The number of rooted trees with $`n`$ vertices, $`r_n`$, obeys Cayley's recurrence, with $`r_1 = 1`$:

```math
r_{n+1} = \frac{1}{n} \sum_{k=1}^{n} \Big( \sum_{d \mid k} d\, r_d \Big)\, r_{n-k+1}
```

**Read it aloud:** the next count is an average, over k, of a weighted sum of earlier counts; $`d \mid k`$ means "d divides k".

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A`$; $`a, b, c`$ | an algebra (a vector space with a bilinear product); its elements | fields on the line; rooted trees | — |
| $`a \triangleright b`$ | the product, "a acts on b"; the code writes it `>` | $`x^2 \triangleright x^3 = 3x^4`$ | — |
| $`(a, b, c)`$ | associator: how far the product is from associative | $`(f, g, h) = -12x^7`$ | — |
| $`[a, b]`$ | commutator $`a \triangleright b - b \triangleright a`$; the Lie bracket | $`[f, g] = x^4`$ | — |
| $`x`$; $`(x, y)`$; $`u`$; $`\varphi`$, $`\theta`$ | coordinate on the line; on the plane; a second chart $`u = x^2`$ on $`x > 0`$; polar angle from the North Pole and longitude on the globe | $`x = 1`$, $`u = 1`$; $`\varphi`$ = 0.671823 at London | — |
| $`f, g, h`$ | speeds of fields on the line, $`f\,d/dx`$ and so on; $`f`$ is also the right side of $`x' = f(x)`$ | $`x^2`$, $`x^3`$, $`1 + x^4`$ | higher powers, higher-degree products |
| $`X, Y, Z`$; $`X^i`$; $`\partial_i`$ | vector fields on $`\mathbb{R}^n`$; their components (upper index a label, not a power); coordinate directions | $`X = (y, x^2)`$ on the plane | — |
| $`\nabla_X Y`$; $`\mathrm{Rm}`$ | derivative of Y along X: in flat coordinates $`X^j\partial_j Y^i`$, summed over $`j`$, and on the globe the Levi-Civita connection; curvature, from the fold of Step 2 | $`x^2 \cdot 3x^2 = 3x^4`$; on the globe $`-\mathrm{Rm}(X, Y)Z = -0.387399\,\partial_\varphi`$ at London | — |
| $`\epsilon`$ | how long each flow runs before the swap is measured | $`\epsilon = 0.002`$, $`0.001`$ | swap gap grows like $`\epsilon^2`$ |
| $`\bullet`$; $`[t_1 \cdots t_k]`$; $`s, t, w`$; $`v`$ | one-vertex tree; a root with subtrees $`t_1, \dots, t_k`$ hung from it; trees; a vertex | $`[\bullet]`$ chain of two, $`[\bullet\bullet]`$ cherry | — |
| $`F(t)`$ | elementary differential: the field a tree stands for in $`x' = f(x)`$ | $`F([\bullet\bullet]) = f''f f = 2x^4`$ | — |
| $`r_n`$; $`n`$, $`k`$, $`d`$; $`T(z)`$ | rooted trees with $`n`$ vertices; counters in the recurrence; the counting series in powers of $`z`$, in the fold of Step 5 | $`r_6 = 20`$ | more than doubles with each vertex from 4 on |

The code prints $`\bullet`$ as `o`.

### When it holds

- **The associator is symmetric in its first two slots.** Drop that and the commutator can fail Jacobi: the product $`f\,g''`$ on the line gives a Jacobi sum of $`-24x`$ for $`1, x^2, x^3`$.
- **The slots are the first two, not the last two.** The mirror rule, $`(a, b, c) = (a, c, b)`$, is **right** pre-Lie. Grafting the right tree onto the left one is right pre-Lie, and it fails the left identity on 48 of 64 test triples. Either version gives a Lie bracket; the error is testing a product against the other version's identity.
- **For vector fields, a flat connection.** $`X^j\partial_j Y^i`$ in any one chart is pre-Lie because mixed partial derivatives commute: it is that chart's flat connection. Another chart gives another flat connection, so a different product that is still pre-Lie: in the chart $`u = x^2`$ it gives $`4`$ instead of $`3`$ at $`x = 1`$, and only the bracket, $`1`$, is the same in both. A curved connection fails: on the globe the Levi-Civita connection gives $`(X, Y, Z) - (Y, X, Z) = -0.387399\,\partial_\varphi`$ at London, not 0 (Step 2).
- **The tree count is for one generator.** With two or more generators the basis is trees whose vertices carry colours, and the counts grow faster.

---

## Why it works

### Step 0: the idea

Expand the Jacobi sum of the commutator. It has twelve products of three elements. They pair up into three differences of associators, each difference with the first two slots swapped.

So "associator symmetric in its first two slots" is exactly what makes every pair cancel. No associativity is needed.

### Step 1: the commutator is a Lie bracket

Antisymmetry is free: $`[b, a] = b \triangleright a - a \triangleright b = -[a, b]`$.

For Jacobi, the signed sum of all six associators equals the Jacobi sum, in any algebra at all:

```math
[[a,b],c] + [[b,c],a] + [[c,a],b] = \big((a,b,c) - (b,a,c)\big) + \big((b,c,a) - (c,b,a)\big) + \big((c,a,b) - (a,c,b)\big)
```

**Read it aloud:** the Jacobi sum is three differences of associators, each with its first two slots swapped.

In a pre-Lie algebra each bracket on the right is zero, so the Jacobi sum is zero. An algebra whose commutator is a Lie bracket is called **Lie-admissible**; pre-Lie algebras, which include the associative ones, are the main example. The code checks the identity itself on the product $`f\,g''`$, which is not pre-Lie: both sides come out at $`-24x`$.

<details>
<summary>Detailed proof: the twelve terms, matched</summary>

Write $`ab`$ for $`a \triangleright b`$. The first double bracket expands into four terms:

$`\displaystyle [[a,b],c] = (ab)c - (ba)c - c(ab) + c(ba)`$

The other two are the same with the letters moved round cyclically: $`a \to b \to c \to a`$.

$`\displaystyle [[b,c],a] = (bc)a - (cb)a - a(bc) + a(cb), \qquad [[c,a],b] = (ca)b - (ac)b - b(ca) + b(ac)`$

Now expand the right side, using the definition $`(a,b,c) = (ab)c - a(bc)`$ with the letters relabelled:

$`\displaystyle (a,b,c) - (b,a,c) = (ab)c - a(bc) - (ba)c + b(ac)`$

$`\displaystyle (b,c,a) - (c,b,a) = (bc)a - b(ca) - (cb)a + c(ba)`$

$`\displaystyle (c,a,b) - (a,c,b) = (ca)b - c(ab) - (ac)b + a(cb)`$

Each of the twelve terms appears once on each side with the same sign. So the identity holds in every algebra, and the pre-Lie identity sets the right side to zero.

</details>

### Step 2: differentiating along a field is pre-Lie

On $`\mathbb{R}^n`$ set $`X \triangleright Y = X^j\,\partial_j Y^i`$, the rate of change of $`Y`$'s components along $`X`$. In the language of the [Levi-Civita connection](../05-Riemannian%20Geometry/02-levi-civita-connection-and-christoffel-symbols.md) card this is $`\nabla_X Y`$ with every Christoffel symbol zero: the flat connection.

Apply the product rule to the associator. The first-derivative terms cancel, and one term is left:

```math
(X, Y, Z)^i = -X^j\,Y^k\,\partial_j \partial_k Z^i
```

**Read it aloud:** the associator is minus Z's second derivative, fed one direction from X and one from Y.

Mixed partial derivatives are equal, $`\partial_j\partial_k = \partial_k\partial_j`$, so swapping X and Y changes nothing. The product is pre-Lie.

Its commutator is $`X^j\partial_j Y^i - Y^j\partial_j X^i`$: the Lie bracket's component formula. So Step 1 gives a second proof that the Lie bracket of vector fields satisfies Jacobi.

<details>
<summary>Detailed proof: the associator, and why "flat" is the right word</summary>

Compute both halves of the associator:

$`\displaystyle \big((X \triangleright Y) \triangleright Z\big)^i = X^k(\partial_k Y^j)\,\partial_j Z^i`$

$`\displaystyle \big(X \triangleright (Y \triangleright Z)\big)^i = X^k\partial_k\big(Y^j\partial_j Z^i\big) = X^k(\partial_k Y^j)\,\partial_j Z^i + X^k Y^j\,\partial_k\partial_j Z^i`$

Subtract: the first terms cancel and $`-X^kY^j\partial_k\partial_jZ^i`$ is left, symmetric in X and Y.

A connection $`\nabla`$ has no torsion when $`\nabla_X Y - \nabla_Y X = [X, Y]`$. For such a connection, the difference of associators is minus the curvature:

$`\displaystyle (X,Y,Z) - (Y,X,Z) = \nabla_{[X,Y]}Z - \nabla_X\nabla_Y Z + \nabla_Y\nabla_X Z = -\mathrm{Rm}(X,Y)Z`$

So a torsion-free connection is pre-Lie exactly when its curvature $`\mathrm{Rm}`$ is zero ([Riemann curvature tensor](../05-Riemannian%20Geometry/06-riemann-curvature-tensor.md)). That is why the vector-field example is called the flat connection.

</details>

The product depends on the chart; the bracket does not. The same recipe in the chart $`u = x^2`$, read back in $`x`$, multiplies $`f`$ by $`g' + g/x`$ instead of $`g'`$. That is another flat connection, so it is pre-Lie too, but it is a different product: it gives $`4`$ and $`3`$ at $`x = 1`$, against $`3`$ and $`2`$ in $`x`$. The difference is $`1`$ both times.

A curved connection is not pre-Lie. On the globe, with polar angle $`\varphi`$ and longitude $`\theta`$ as on the Levi-Civita connection card, take $`X = \partial_\varphi`$ and $`Y = Z = \partial_\theta`$. Its Levi-Civita connection gives $`(X, Y, Z) - (Y, X, Z) = -\sin^2\varphi\,\partial_\varphi`$, which is $`-\mathrm{Rm}(X, Y)Z`$ for a sphere of any radius. At London, $`\varphi`$ = 0.671823, that is $`-0.387399\,\partial_\varphi`$. The code gets it twice: by differentiating with the connection, and from the curvature formula.

### Step 3: grafting trees is pre-Lie

A **rooted tree** has one vertex marked as the root ([Rooted trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/02-rooted-and-binary-trees.md)). Write $`\bullet`$ for the one-vertex tree and $`[t_1 \cdots t_k]`$ for a root with the trees $`t_1, \dots, t_k`$ hung from it. So $`[\bullet]`$ is a chain of two, $`[[\bullet]]`$ a chain of three, and $`[\bullet\bullet]`$ a root with two leaves, the **cherry**.

Take formal sums of trees with whole-number coefficients, and define $`s \triangleright t`$ by grafting, as in the formula. Now look at the associator $`(s, t, w)`$:

- $`(s \triangleright t) \triangleright w`$ grafts the combined tree, s already on t, onto each vertex of w.
- $`s \triangleright (t \triangleright w)`$ grafts s onto each vertex of every "t on w". Either s lands on a vertex of t, which repeats the first line, or it lands on a vertex of w.

Subtracting leaves minus a sum over pairs of vertices of w, the same vertex allowed twice: s grafted at one, t grafted at the other. That sum runs over all such placements, so it does not care which of s and t is named first. So grafting is pre-Lie.

On the smallest trees: $`\bullet \triangleright \bullet = [\bullet]`$, $`\bullet \triangleright [\bullet] = [[\bullet]] + [\bullet\bullet]`$ and $`[\bullet] \triangleright \bullet = [[\bullet]]`$. So $`(\bullet, \bullet, \bullet) = [[\bullet]] - [[\bullet]] - [\bullet\bullet] = -[\bullet\bullet]`$: grafting is not associative. The code checks the identity on all 64 triples of trees with up to 3 vertices.

### Step 4: trees stand for fields, and grafting becomes differentiation

The [Runge-Kutta](../../16-Numerical%20analysis/06-ODE%20Solvers/01-runge-kutta-and-butcher-tableaux.md) card turns each term of a solution's Taylor series into a tree. For the law $`x' = f(x)`$, the tree $`t`$ stands for its **elementary differential** $`F(t)`$:

```math
F(\bullet) = f, \qquad F([t_1 \cdots t_k]) = f^{(k)}\big(F(t_1), \dots, F(t_k)\big)
```

**Read it aloud:** a lone dot is f; a root with k subtrees is f's k-th derivative, fed the subtrees' fields.

The map $`F`$ turns grafting into the flat product: $`F(s \triangleright t) = F(s) \triangleright F(t)`$. The reason is the product rule. Differentiating $`F(t)`$ along $`F(s)`$ hits each factor $`f`$ in it once, that is each vertex once, and raises that vertex's derivative by one. That is grafting $`s`$ onto the vertex.

With $`f = x^2`$: $`F(\bullet) = x^2`$, $`F([\bullet]) = f'f = 2x^3`$, $`F([[\bullet]]) = f'f'f = 4x^4`$, $`F([\bullet\bullet]) = f''ff = 2x^4`$. Then $`F(\bullet) \triangleright F([\bullet]) = x^2 \cdot 6x^2 = 6x^4`$, which is $`F([[\bullet]]) + F([\bullet\bullet])`$, as grafting predicts. The code checks every pair of trees up to 3 vertices, for $`f = x^2`$ and $`f = 1 + x + x^3`$.

### Step 5: the free pre-Lie algebra on one generator

Start from one element, $`\bullet`$, and form every product. The **free pre-Lie algebra on one generator** is the largest algebra made this way: it obeys the pre-Lie identity, its consequences, and nothing else. Its degree-$`n`$ part is spanned by products of $`n`$ copies of $`\bullet`$.

Chapoton and Livernet (2001) proved that this free algebra is the tree algebra of Step 3. They use the right-handed convention; mirrored, it is the left-handed one here. Its degree-$`n`$ part has the rooted trees with $`n`$ vertices as a basis. So its dimensions are $`r_n`$: 1, 1, 2, 4, 9, 20 for $`n = 1, \dots, 6`$. Their proof is not repeated here.

Half of the theorem is a finite check, and the code does it. The 42 bracketings of six dots are sums of trees, and together they have rank 20, the number of trees. So the dots generate every tree. The other half, that grafting obeys no further relation, is Chapoton and Livernet's proof.

<details>
<summary>Where Cayley's recurrence comes from</summary>

A rooted tree is a root with a collection of subtrees, in no order and with repeats allowed. Cayley (1857) turned that into one equation for the counting series $`\displaystyle T(z) = \sum_{n \ge 1} r_n z^n`$:

$`\displaystyle T(z) = z \prod_{k \ge 1} (1 - z^k)^{-r_k}`$

The factor $`(1 - z^k)^{-r_k}`$ chooses how many copies of each $`k`$-vertex tree hang from the root. Take logarithms, differentiate, and compare the coefficients of $`z^{n+1}`$. The result is the recurrence in The formula. The code computes it with no trees at all, and it agrees with the enumeration.

</details>

---

## Worked numbers, by hand

The two fields of the overview, $`f = x^2`$ and $`g = x^3`$, with $`h = 1 + x^4`$ for the associator.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`f \triangleright g`$ | $`x^2 \cdot (x^3)' = x^2 \cdot 3x^2`$ | $`3x^4`$ |
| $`g \triangleright f`$ | $`x^3 \cdot (x^2)' = x^3 \cdot 2x`$ | $`2x^4`$ |
| commutator $`[f, g]`$ | $`3x^4 - 2x^4`$ | $`x^4`$ |
| swap of flows at $`x = 1`$, gap over $`\epsilon^2`$ | $`\epsilon = 0.002`$, $`0.001`$ | 1.0131, 1.0065 |
| extrapolated to $`\epsilon = 0`$ | $`2 \times 1.0065 - 1.0131`$ | 0.9999, the bracket's 1 |
| associator $`(f, g, h)`$ | $`-f\,g\,h'' = -x^2 \cdot x^3 \cdot 12x^2`$ | $`-12x^7`$ |
| associator $`(g, f, h)`$ | $`-g\,f\,h''`$ | $`-12x^7`$, the same |
| tree side: $`F(\bullet) \triangleright F([\bullet])`$ | $`x^2 \cdot (2x^3)' = 6x^4`$ | $`F([[\bullet]]) + F([\bullet\bullet]) = 4x^4 + 2x^4`$ |
| tree side: $`F([\bullet]) \triangleright F(\bullet)`$ | $`2x^3 \cdot 2x`$ | $`4x^4 = F([[\bullet]])`$ |
| **commutator from the trees** | $`6x^4 - 4x^4 = 2x^4 = F([\bullet\bullet])`$; halve it, since $`F([\bullet]) = 2x^3 = 2g`$ | **$`[f, g] = x^4`$, the same bracket** |

The bracket $`x^4\,d/dx`$ is what is left of "flow along $`x^2`$, then $`x^3`$" against the other order. It is also half the cherry's field, because $`x^3`$ is half of $`F([\bullet])`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Treat grafting as associative | $`(\bullet \triangleright \bullet) \triangleright \bullet = [[\bullet]]`$ but $`\bullet \triangleright (\bullet \triangleright \bullet) = [[\bullet]] + [\bullet\bullet]`$ | the associator is $`-[\bullet\bullet]`$, not zero; only its symmetry is guaranteed |
| Graft the right tree onto the left one, then test the left identity | 48 of 64 triples fail | that product is right pre-Lie; the symmetric slots are the last two |
| Use the second derivative, $`f\,g''`$, as the product | Jacobi sum $`-24x`$ for $`1, x^2, x^3`$ | its associator is not symmetric, so its commutator is not a Lie bracket |
| Expect the product to be the same in every chart | $`f \triangleright g = 4`$ at $`x = 1`$ in the chart $`u = x^2`$, against 3 in $`x`$ | each chart gives its own flat connection and its own pre-Lie product; only the bracket, 1 in both, is chart-free |
| Use a curved connection: the globe's Levi-Civita, $`X = \partial_\varphi`$, $`Y = Z = \partial_\theta`$ | $`(X, Y, Z) - (Y, X, Z) = -0.387399\,\partial_\varphi`$ at London, not 0 | the swap of associators is $`-\mathrm{Rm}(X, Y)Z`$, and the globe is curved |
| Count bracketed words of dots | 42 at $`n = 6`$ (right: 20) | different bracketings give the same sum of trees; the dimension is the rank |

---

## Code, from first principles, and it actually runs

The code writes polynomials as lists of coefficients and rooted trees as bracket strings, and builds every product by hand. The bracket $`x^4`$ is reached by **three roads**: the pre-Lie commutator, the gap between exact flows taken in swapped order, and the same recipe in a second chart. The pre-Lie identity and Jacobi are checked on the line, on three polynomial fields of the plane and on 64 triples of trees; on the globe the identity fails, and the failure is checked against the curvature formula. The tree counts are reached by **three roads**: building every tree by grafting, Cayley's recurrence, and the rank of all bracketed products of dots, found by row reduction modulo the prime 1,000,000,007. A rank modulo a prime can never exceed the rational rank, and the rational rank is at most the number of trees, so a match settles it.

### Python

```python
# Pre-Lie algebras and rooted trees -- the check behind the card.  Standard library only.
# Vector fields on the line are coefficient lists: [0, 0, 1] is x^2 d/dx.  A rooted tree is a
# canonical string: "[]" is one vertex, and a vertex with children is "[" + sorted children + "]".
from math import sqrt, sin, cos, pi
def deriv(p): return [i * c for i, c in enumerate(p)][1:] or [0]
def mul(p, q): return [sum(p[i] * q[k - i] for i in range(len(p)) if 0 <= k - i < len(q)) for k in range(len(p) + len(q) - 1)]
def add(p, q, s=1):
    n = max(len(p), len(q)); p, q = p + [0] * (n - len(p)), q + [0] * (n - len(q))
    r = [a + s * b for a, b in zip(p, q)]
    while len(r) > 1 and r[-1] == 0: r.pop()
    return r
def fmt(terms):                                     # signed sum of (coefficient, label) pairs
    out = ""
    for c, lab in terms:
        mag = str(abs(c)) if abs(c) != 1 or not lab else ""
        out += ("-" if c < 0 else "") + mag + lab if not out else (" - " if c < 0 else " + ") + mag + lab
    return out or "0"
def mono2(a, b): return "x" * (a > 0) + f"^{a}" * (a > 1) + "y" * (b > 0) + f"^{b}" * (b > 1)
def show(p): return fmt([(c, mono2(i, 0)) for i, c in enumerate(p) if c])
def pre(f, g): return mul(f, deriv(g))              # (f d/dx) acting on (g d/dx) = f g' d/dx
def com(f, g, prod=pre): return add(prod(f, g), prod(g, f), -1)
def ass(x, y, z, prod=pre): return add(prod(prod(x, y), z), prod(x, prod(y, z)), -1)
def jac(x, y, z, prod=pre):
    c = lambda a, b: com(a, b, prod)
    return add(add(c(c(x, y), z), c(c(y, z), x)), c(c(z, x), y))
f, g = [0, 0, 1], [0, 0, 0, 1]                      # x^2 d/dx and x^3 d/dx
fg, gf, br = pre(f, g), pre(g, f), com(f, g)
print(f"line: f > g = {show(fg)}, g > f = {show(gf)}, f > g - g > f = {show(br)}")
# road 2 for the bracket: swap the exact flows of the two fields, starting at x = 1
fa = lambda x, t: x / (1 - t * x)                   # flow of x^2 d/dx
fb = lambda x, t: x / sqrt(1 - 2 * t * x * x)       # flow of x^3 d/dx
gaps = [(fb(fa(1.0, t), t) - fa(fb(1.0, t), t)) / t ** 2 for t in (0.002, 0.001)]
print(f"flows: swap gap / eps^2 at x = 1, eps = 0.002 and 0.001: {gaps[0]:.4f}, {gaps[1]:.4f}; limit {2 * gaps[1] - gaps[0]:.4f}")
# road 3: a second chart u = x^2 on x > 0; the product changes, the bracket does not
def in_u(p, q, x, h=1e-5):                          # product in the u chart, read back in d/dx at x
    comp = lambda r, u: 2 * sqrt(u) * sum(c * sqrt(u) ** i for i, c in enumerate(r))
    u = x * x; dq = (comp(q, u + h) - comp(q, u - h)) / (2 * h)
    return comp(p, u) * dq / (2 * x)
val = lambda p, x: sum(c * x ** i for i, c in enumerate(p))
ufg, ugf = in_u(f, g, 1.0), in_u(g, f, 1.0)
print(f"chart u = x^2 at x = 1: f > g = {ufg:.4f}, g > f = {ugf:.4f}, difference {ufg - ugf:.4f}; chart x: {val(fg, 1)}, {val(gf, 1)}, {val(br, 1)}")
# the left pre-Lie identity and Jacobi, on the line and on three fields of the plane
h = [1, 0, 0, 0, 1]
print(f"line: (f,g,h) = {show(ass(f, g, h))}, (g,f,h) = {show(ass(g, f, h))}, Jacobi sum {show(jac(f, g, h))}")
def d2(P, k): return {(a - (k == 0), b - (k == 1)): c * (a if k == 0 else b) for (a, b), c in P.items() if (a if k == 0 else b)}
def lin(A, B, s=1): return {k: v for k in sorted(set(A) | set(B)) if (v := A.get(k, 0) + s * B.get(k, 0))}
def pmul(P, Q):
    R = {}
    for (a, b), c in P.items():
        for (e, k), d in Q.items(): R[(a + e, b + k)] = R.get((a + e, b + k), 0) + c * d
    return {m: c for m, c in R.items() if c}
def vpre(X, Y): return [lin(pmul(X[0], d2(Y[i], 0)), pmul(X[1], d2(Y[i], 1))) for i in range(2)]
def vadd(X, Y, s=1): return [lin(X[i], Y[i], s) for i in range(2)]
vass, vcom = lambda X, Y, Z: vadd(vpre(vpre(X, Y), Z), vpre(X, vpre(Y, Z)), -1), lambda X, Y: vadd(vpre(X, Y), vpre(Y, X), -1)
def pshow(P): return fmt([(c, mono2(*m)) for m, c in sorted(P.items())])
X, Y, Z = [{(0, 1): 1}, {(2, 0): 1}], [{(1, 1): 1}, {(0, 0): 1}], [{(3, 0): 1}, {(1, 2): 1}]
vJ = vadd(vadd(vcom(vcom(X, Y), Z), vcom(vcom(Y, Z), X)), vcom(vcom(Z, X), Y))
vA = vass(X, Y, Z); vD = vadd(vA, vass(Y, X, Z), -1)
print(f"plane: (X,Y,Z) = ({pshow(vA[0])}, {pshow(vA[1])}); (X,Y,Z) - (Y,X,Z) = ({pshow(vD[0])}, {pshow(vD[1])}); Jacobi sum ({pshow(vJ[0])}, {pshow(vJ[1])})")
# what breaks: the product f g'' is not pre-Lie, and its commutator fails Jacobi
two = lambda p, q: mul(p, deriv(deriv(q)))
one, sig = [1], lambda a, b, c: add(ass(a, b, c, two), ass(b, a, c, two), -1)
signed = add(add(sig(one, f, g), sig(f, g, one)), sig(g, one, f))
print(f"product f g'': Jacobi sum for 1, x^2, x^3 = {show(jac(one, f, g, two))}; signed associators = {show(signed)}")
# what breaks: a curved connection, the globe's Levi-Civita connection, on fields that depend on the polar angle p alone
Gam = lambda p: [[[0.0, 0.0], [0.0, -sin(p) * cos(p)]], [[0.0, cos(p) / sin(p)], [cos(p) / sin(p), 0.0]]]   # Gam[k][i][j]; 0 = p, 1 = longitude
nab = lambda A, B, p, e=1e-4: [A(p)[0] * (B(p + e)[k] - B(p - e)[k]) / (2 * e) + sum(Gam(p)[k][i][j] * A(p)[i] * B(p)[j] for i in (0, 1) for j in (0, 1)) for k in (0, 1)]
sass = lambda A, B, C, p: [u - v for u, v in zip(nab(lambda q: nab(A, B, q), C, p), nab(A, lambda q: nab(B, C, q), p))]
Dp, Dt, lon = lambda p: (1.0, 0.0), lambda p: (0.0, 1.0), (90 - 51.5074) * pi / 180   # d/dphi, d/dtheta; London
sd = [u - v for u, v in zip(sass(Dp, Dt, Dt, lon), sass(Dt, Dp, Dt, lon))]
print(f"globe at London, phi = {lon:.6f}: X = d/dphi, Y = Z = d/dtheta, (X,Y,Z) - (Y,X,Z) = ({sd[0]:.6f}, {sd[1]:.6f}); -Rm(X,Y)Z = (-sin^2 phi, 0) = ({-sin(lon) ** 2:.6f}, 0.000000)")
# rooted trees and grafting
def kids(t):
    out, depth, start = [], 0, 1
    for i, ch in enumerate(t[1:-1], 1):
        depth += 1 if ch == "[" else -1
        if depth == 0: out.append(t[start:i + 1]); start = i + 1
    return out
def node(cs): return "[" + "".join(sorted(cs)) + "]"
def graft(s, t):                                     # graft s onto each vertex of t, in turn
    cs = kids(t); res = [node(cs + [s])]
    for i, c in enumerate(cs): res += [node(cs[:i] + [r] + cs[i + 1:]) for r in graft(s, c)]
    return res
def gr(A, B, rule=graft):                            # bilinear: A > B on combinations of trees
    R = {}
    for s, a in A.items():
        for t, b in B.items():
            for r in rule(s, t): R[r] = R.get(r, 0) + a * b
    return {k: v for k, v in R.items() if v}
def tass(x, y, z, rule=graft): return lin(gr(gr(x, y, rule), z, rule), gr(x, gr(y, z, rule), rule), -1)
nm, tshow = lambda t: t.replace("[]", "o"), lambda A: fmt([(v, nm(k)) for k, v in sorted(A.items())])
dot, ch2 = {"[]": 1}, {"[[]]": 1}
print(f"trees: o > o = {tshow(gr(dot, dot))}; o > [o] = {tshow(gr(dot, ch2))}; [o] > o = {tshow(gr(ch2, dot))}")
print(f"trees: associator (o,o,o) = {tshow(tass(dot, dot, dot))}; [o, [o]] = {tshow(lin(gr(dot, ch2), gr(ch2, dot), -1))}")
trees = {1: ["[]"]}
for n in range(2, 7): trees[n] = sorted({r for t in trees[n - 1] for r in graft("[]", t)})
small = [{t: 1} for n in (1, 2, 3) for t in trees[n]]
bad = sum(1 for x in small for y in small for z in small if tass(x, y, z) != tass(y, x, z))
rgraft = lambda s, t: graft(t, s)                    # the other convention: graft the right tree onto the left
rbad = sum(1 for x in small for y in small for z in small if tass(x, y, z, rgraft) != tass(y, x, z, rgraft))
print(f"left pre-Lie identity on {len(small) ** 3} triples of trees up to 3 vertices: {bad} failures; grafting the other way: {rbad} failures")
# elementary differentials of y' = f(y), f = x^2: each tree becomes a field on the line
def F(t, fx):
    r, dk = [1], fx
    for c in kids(t): r, dk = mul(r, F(c, fx)), deriv(dk)
    return mul(r, dk)
print("F(tree), f = x^2: " + "; ".join(f"{nm(t)} -> {show(F(t, f))}" for n in (1, 2, 3) for t in trees[n]))
Fsum = lambda rs, fx: add(F(rs[0], fx), Fsum(rs[1:], fx)) if rs else [0]
mor = sum(1 for fx in (f, [1, 1, 0, 1]) for a in range(1, 4) for b in range(1, 4) for s in trees[a] for t in trees[b]
          if add(pre(F(s, fx), F(t, fx)), [0]) != Fsum(graft(s, t), fx))
print(f"F(o) > F([o]) = {show(pre(F('[]', f), F('[[]]', f)))}, F([o]) > F(o) = {show(pre(F('[[]]', f), F('[]', f)))}; F(s > t) = F(s) > F(t) for f = x^2 and f = 1 + x + x^3, all trees up to 3 vertices: {mor} failures")
# counting: by enumeration, by Cayley's recurrence, and by the rank of all products of o (mod a prime)
a = [0, 1]
for n in range(1, 6): a.append(sum(sum(d * a[d] for d in range(1, k + 1) if k % d == 0) * a[n - k + 1] for k in range(1, n + 1)) // n)
P = 1_000_000_007
def rank(rows, cols):
    M = [[r.get(c, 0) % P for c in cols] for r in rows]; rk = 0
    for j in range(len(cols)):
        piv = next((i for i in range(rk, len(M)) if M[i][j]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]; inv = pow(M[rk][j], P - 2, P)
        for i in range(len(M)):
            if i != rk and M[i][j]:
                m = M[i][j] * inv % P; M[i] = [(u - m * v) % P for u, v in zip(M[i], M[rk])]
        rk += 1
    return rk
mono, ranks = {1: [dot]}, [1]
for n in range(2, 7): mono[n] = [gr(x, y) for k in range(1, n) for x in mono[k] for y in mono[n - k]]; ranks.append(rank(mono[n], trees[n]))
cnt = [len(trees[n]) for n in range(1, 7)]
print(f"trees with 1..6 vertices: enumerated {cnt}; Cayley recurrence {a[1:]}; rank of products of o {ranks}")
print(f"products of o, one bracketing each: {[len(mono[n]) for n in range(1, 7)]}; Runge-Kutta conditions to order 1..6: {[sum(cnt[:k]) for k in range(1, 7)]}")
assert fg == [0, 0, 0, 0, 3] and gf == [0, 0, 0, 0, 2] and abs(gaps[1] - val(br, 1)) < 0.05    # flows agree
assert abs((2 * gaps[1] - gaps[0]) - val(br, 1)) < 1e-3 and abs((ufg - ugf) - val(br, 1)) < 1e-6
assert abs(ufg - 4) < 1e-6 and ass(f, g, h) == ass(g, f, h) and jac(f, g, h) == [0]
assert all(not c for c in vJ + vD) and vA[0] == {(2, 2): -6} and signed == jac(one, f, g, two) != [0]
assert abs(sd[0] + sin(lon) ** 2) < 1e-6 and abs(sd[1]) < 1e-9                 # curved: the swap is -Rm, not 0
assert bad == 0 and rbad > 0 and mor == 0 and cnt == a[1:] == ranks == [1, 1, 2, 4, 9, 20]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
line: f > g = 3x^4, g > f = 2x^4, f > g - g > f = x^4
flows: swap gap / eps^2 at x = 1, eps = 0.002 and 0.001: 1.0131, 1.0065; limit 0.9999
chart u = x^2 at x = 1: f > g = 4.0000, g > f = 3.0000, difference 1.0000; chart x: 3, 2, 1
line: (f,g,h) = -12x^7, (g,f,h) = -12x^7, Jacobi sum 0
plane: (X,Y,Z) = (-6x^2y^2, -2y^2 - 2x^3 - 2x^3y^2); (X,Y,Z) - (Y,X,Z) = (0, 0); Jacobi sum (0, 0)
product f g'': Jacobi sum for 1, x^2, x^3 = -24x; signed associators = -24x
globe at London, phi = 0.671823: X = d/dphi, Y = Z = d/dtheta, (X,Y,Z) - (Y,X,Z) = (-0.387399, 0.000000); -Rm(X,Y)Z = (-sin^2 phi, 0) = (-0.387399, 0.000000)
trees: o > o = [o]; o > [o] = [[o]] + [oo]; [o] > o = [[o]]
trees: associator (o,o,o) = -[oo]; [o, [o]] = [oo]
left pre-Lie identity on 64 triples of trees up to 3 vertices: 0 failures; grafting the other way: 48 failures
F(tree), f = x^2: o -> x^2; [o] -> 2x^3; [[o]] -> 4x^4; [oo] -> 2x^4
F(o) > F([o]) = 6x^4, F([o]) > F(o) = 4x^4; F(s > t) = F(s) > F(t) for f = x^2 and f = 1 + x + x^3, all trees up to 3 vertices: 0 failures
trees with 1..6 vertices: enumerated [1, 1, 2, 4, 9, 20]; Cayley recurrence [1, 1, 2, 4, 9, 20]; rank of products of o [1, 1, 2, 4, 9, 20]
products of o, one bracketing each: [1, 1, 2, 5, 14, 42]; Runge-Kutta conditions to order 1..6: [1, 2, 4, 8, 17, 37]
ALL CHECKS PASS
```

The plane's associator, $`(-6x^2y^2,\; -2y^2 - 2x^3 - 2x^3y^2)`$, is not zero, yet swapping X and Y leaves it unchanged. The three counts agree at every size.

### Rust

The same checks, with the same output. Polynomials in two variables and sums of trees are ordered maps, so both programs print terms in the same order.

```rust
// Pre-Lie algebras and rooted trees -- the same check as pre_lie_algebras_and_rooted_trees_check.py, in Rust.
// Standard library only, no crates.  Fields on the line are coefficient vectors: [0, 0, 1] is x^2 d/dx.
// A rooted tree is a canonical string: "[]" is one vertex, a vertex with children is "[" + sorted children + "]".
use std::collections::{BTreeMap, BTreeSet};
type P1 = Vec<i64>; type P2 = BTreeMap<(i64, i64), i64>; type T = BTreeMap<String, i64>; type V2 = [P2; 2];
fn deriv(p: &P1) -> P1 { let r: P1 = p.iter().enumerate().skip(1).map(|(i, c)| i as i64 * c).collect(); if r.is_empty() { vec![0] } else { r } }
fn mul(p: &P1, q: &P1) -> P1 { let mut r = vec![0; p.len() + q.len() - 1]; for (i, a) in p.iter().enumerate() { for (j, b) in q.iter().enumerate() { r[i + j] += a * b; } } r }
fn add(p: &P1, q: &P1, s: i64) -> P1 {
    let mut r: P1 = (0..p.len().max(q.len())).map(|i| p.get(i).copied().unwrap_or(0) + s * q.get(i).copied().unwrap_or(0)).collect();
    while r.len() > 1 && *r.last().unwrap() == 0 { r.pop(); } r
}
fn fmt(terms: &[(i64, String)]) -> String { // signed sum of (coefficient, label) pairs
    let mut out = String::new();
    for (c, lab) in terms {
        let mag = if c.abs() != 1 || lab.is_empty() { c.abs().to_string() } else { String::new() };
        let sign = match (out.is_empty(), *c < 0) { (true, true) => "-", (true, false) => "", (false, true) => " - ", _ => " + " };
        out += &format!("{}{}{}", sign, mag, lab);
    }
    if out.is_empty() { "0".to_string() } else { out }
}
fn e(v: &str, k: i64) -> String { if k == 0 { String::new() } else if k == 1 { v.to_string() } else { format!("{}^{}", v, k) } } fn mono2(a: i64, b: i64) -> String { e("x", a) + &e("y", b) }
fn show(p: &P1) -> String { fmt(&p.iter().enumerate().filter(|(_, c)| **c != 0).map(|(i, c)| (*c, mono2(i as i64, 0))).collect::<Vec<_>>()) }
type Prod = fn(&P1, &P1) -> P1; type Rule = fn(&str, &str) -> Vec<String>; type Fl<'a> = &'a dyn Fn(f64) -> [f64; 2];
fn pre(f: &P1, g: &P1) -> P1 { mul(f, &deriv(g)) } // (f d/dx) acting on (g d/dx) = f g' d/dx
fn two(f: &P1, g: &P1) -> P1 { mul(f, &deriv(&deriv(g))) }
fn com(f: &P1, g: &P1, pr: Prod) -> P1 { add(&pr(f, g), &pr(g, f), -1) }
fn ass(x: &P1, y: &P1, z: &P1, pr: Prod) -> P1 { add(&pr(&pr(x, y), z), &pr(x, &pr(y, z)), -1) }
fn jac(x: &P1, y: &P1, z: &P1, pr: Prod) -> P1 { let c = |a: &P1, b: &P1| com(a, b, pr); add(&add(&c(&c(x, y), z), &c(&c(y, z), x), 1), &c(&c(z, x), y), 1) }
fn val(p: &P1, x: i64) -> i64 { p.iter().enumerate().map(|(i, c)| c * x.pow(i as u32)).sum() }
fn comp(r: &P1, u: f64) -> f64 { 2.0 * u.sqrt() * r.iter().enumerate().map(|(i, c)| *c as f64 * u.sqrt().powi(i as i32)).sum::<f64>() }
fn in_u(p: &P1, q: &P1, x: f64) -> f64 { // product in the u = x^2 chart, read back in d/dx at x
    let (h, u) = (1e-5, x * x); comp(p, u) * ((comp(q, u + h) - comp(q, u - h)) / (2.0 * h)) / (2.0 * x)
}
fn lin<K: Ord + Clone>(a: &BTreeMap<K, i64>, b: &BTreeMap<K, i64>, s: i64) -> BTreeMap<K, i64> {
    let mut r = a.clone(); for (k, v) in b { *r.entry(k.clone()).or_insert(0) += s * v; }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn d2(p: &P2, k: usize) -> P2 {
    p.iter().filter(|((a, b), _)| if k == 0 { *a > 0 } else { *b > 0 })
        .map(|(&(a, b), c)| if k == 0 { ((a - 1, b), c * a) } else { ((a, b - 1), c * b) }).collect()
}
fn pmul(p: &P2, q: &P2) -> P2 {
    let mut r = P2::new(); for (&(a, b), c) in p { for (&(e, k), d) in q { *r.entry((a + e, b + k)).or_insert(0) += c * d; } }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn vpre(x: &V2, y: &V2) -> V2 { [0, 1].map(|i| lin(&pmul(&x[0], &d2(&y[i], 0)), &pmul(&x[1], &d2(&y[i], 1)), 1)) }
fn vadd(x: &V2, y: &V2, s: i64) -> V2 { [0, 1].map(|i| lin(&x[i], &y[i], s)) }
fn vass(x: &V2, y: &V2, z: &V2) -> V2 { vadd(&vpre(&vpre(x, y), z), &vpre(x, &vpre(y, z)), -1) }
fn vcom(x: &V2, y: &V2) -> V2 { vadd(&vpre(x, y), &vpre(y, x), -1) }
fn pshow(p: &P2) -> String { fmt(&p.iter().map(|(&(a, b), c)| (*c, mono2(a, b))).collect::<Vec<_>>()) }
fn p2(terms: &[((i64, i64), i64)]) -> P2 { terms.iter().cloned().collect() }
fn kids(t: &str) -> Vec<String> {
    let (mut out, mut depth, mut start) = (vec![], 0, 1);
    for (i, ch) in t[1..t.len() - 1].chars().enumerate() {
        depth += if ch == '[' { 1 } else { -1 };
        if depth == 0 { out.push(t[start..i + 2].to_string()); start = i + 2; }
    }
    out
}
fn node(mut cs: Vec<String>) -> String { cs.sort(); format!("[{}]", cs.concat()) }
fn graft(s: &str, t: &str) -> Vec<String> { // graft s onto each vertex of t, in turn
    let cs = kids(t);
    let mut res = vec![node([cs.clone(), vec![s.to_string()]].concat())];
    for i in 0..cs.len() { for r in graft(s, &cs[i]) { let mut c2 = cs.clone(); c2[i] = r; res.push(node(c2)); } }
    res
}
fn rgraft(s: &str, t: &str) -> Vec<String> { graft(t, s) } // the other convention
fn gr(a: &T, b: &T, rule: Rule) -> T { // bilinear: A > B on combinations of trees
    let mut r = T::new(); for (s, x) in a { for (t, y) in b { for g in rule(s, t) { *r.entry(g).or_insert(0) += x * y; } } }
    r.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn tass(x: &T, y: &T, z: &T, rule: Rule) -> T { lin(&gr(&gr(x, y, rule), z, rule), &gr(x, &gr(y, z, rule), rule), -1) }
fn nm(t: &str) -> String { t.replace("[]", "o") } fn tshow(a: &T) -> String { fmt(&a.iter().map(|(k, v)| (*v, nm(k))).collect::<Vec<_>>()) }
fn one_tree(s: &str) -> T { [(s.to_string(), 1)].into_iter().collect() }
fn ftree(t: &str, fx: &P1) -> P1 { // elementary differential of the tree t for y' = f(y)
    let (mut r, mut dk) = (vec![1], fx.clone()); for c in kids(t) { r = mul(&r, &ftree(&c, fx)); dk = deriv(&dk); } mul(&r, &dk)
}
const PR: i64 = 1_000_000_007; fn powm(mut b: i64, mut e: i64) -> i64 { let mut r = 1; b %= PR; while e > 0 { if e & 1 == 1 { r = r * b % PR; } b = b * b % PR; e >>= 1; } r }
fn rank(rows: &[T], cols: &[String]) -> usize {
    let mut m: Vec<Vec<i64>> = rows.iter().map(|r| cols.iter().map(|c| r.get(c).copied().unwrap_or(0).rem_euclid(PR)).collect()).collect();
    let mut rk = 0;
    for j in 0..cols.len() {
        let Some(piv) = (rk..m.len()).find(|&i| m[i][j] != 0) else { continue };
        m.swap(rk, piv);
        let inv = powm(m[rk][j], PR - 2);
        for i in 0..m.len() {
            if i != rk && m[i][j] != 0 {
                let (f, row) = (m[i][j] * inv % PR, m[rk].clone());
                for (u, v) in m[i].iter_mut().zip(row) { *u = (*u - f * v % PR).rem_euclid(PR); }
            }
        }
        rk += 1;
    }
    rk
}
fn gam(p: f64) -> [[[f64; 2]; 2]; 2] { [[[0.0, 0.0], [0.0, -p.sin() * p.cos()]], [[0.0, p.cos() / p.sin()], [p.cos() / p.sin(), 0.0]]] } // the globe's Christoffel symbols
fn nab(a: Fl, b: Fl, p: f64) -> [f64; 2] { let (e, g, ap, bp) = (1e-4, gam(p), a(p), b(p)); // Levi-Civita derivative of b along a; 0 = p, 1 = longitude
    [0, 1].map(|k| ap[0] * (b(p + e)[k] - b(p - e)[k]) / (2.0 * e) + [(0, 0), (0, 1), (1, 0), (1, 1)].iter().fold(0.0, |s, &(i, j)| s + g[k][i][j] * ap[i] * bp[j])) }
fn sass(a: Fl, b: Fl, c: Fl, p: f64) -> [f64; 2] { let (l, r) = (nab(&|q: f64| nab(a, b, q), c, p), nab(a, &|q: f64| nab(b, c, q), p)); [l[0] - r[0], l[1] - r[1]] }
fn main() {
    let (f, g): (P1, P1) = (vec![0, 0, 1], vec![0, 0, 0, 1]); // x^2 d/dx and x^3 d/dx
    let (fg, gf, br) = (pre(&f, &g), pre(&g, &f), com(&f, &g, pre));
    println!("line: f > g = {}, g > f = {}, f > g - g > f = {}", show(&fg), show(&gf), show(&br));
    let fa = |x: f64, t: f64| x / (1.0 - t * x); // flow of x^2 d/dx
    let fb = |x: f64, t: f64| x / (1.0 - 2.0 * t * x * x).sqrt(); // flow of x^3 d/dx
    let gaps: Vec<f64> = [0.002, 0.001].iter().map(|&t: &f64| (fb(fa(1.0, t), t) - fa(fb(1.0, t), t)) / t.powi(2)).collect();
    println!("flows: swap gap / eps^2 at x = 1, eps = 0.002 and 0.001: {:.4}, {:.4}; limit {:.4}", gaps[0], gaps[1], 2.0 * gaps[1] - gaps[0]);
    let (ufg, ugf) = (in_u(&f, &g, 1.0), in_u(&g, &f, 1.0));
    println!("chart u = x^2 at x = 1: f > g = {:.4}, g > f = {:.4}, difference {:.4}; chart x: {}, {}, {}", ufg, ugf, ufg - ugf, val(&fg, 1), val(&gf, 1), val(&br, 1));
    let h: P1 = vec![1, 0, 0, 0, 1];
    println!("line: (f,g,h) = {}, (g,f,h) = {}, Jacobi sum {}", show(&ass(&f, &g, &h, pre)), show(&ass(&g, &f, &h, pre)), show(&jac(&f, &g, &h, pre)));
    let (x, y, z): (V2, V2, V2) = ([p2(&[((0, 1), 1)]), p2(&[((2, 0), 1)])], [p2(&[((1, 1), 1)]), p2(&[((0, 0), 1)])], [p2(&[((3, 0), 1)]), p2(&[((1, 2), 1)])]);
    let vj = vadd(&vadd(&vcom(&vcom(&x, &y), &z), &vcom(&vcom(&y, &z), &x), 1), &vcom(&vcom(&z, &x), &y), 1);
    let va = vass(&x, &y, &z); let vd = vadd(&va, &vass(&y, &x, &z), -1);
    println!("plane: (X,Y,Z) = ({}, {}); (X,Y,Z) - (Y,X,Z) = ({}, {}); Jacobi sum ({}, {})", pshow(&va[0]), pshow(&va[1]), pshow(&vd[0]), pshow(&vd[1]), pshow(&vj[0]), pshow(&vj[1]));
    let one: P1 = vec![1];
    let sig = |a: &P1, b: &P1, c: &P1| add(&ass(a, b, c, two), &ass(b, a, c, two), -1);
    let signed = add(&add(&sig(&one, &f, &g), &sig(&f, &g, &one), 1), &sig(&g, &one, &f), 1);
    let j2 = jac(&one, &f, &g, two);
    println!("product f g'': Jacobi sum for 1, x^2, x^3 = {}; signed associators = {}", show(&j2), show(&signed));
    let (dp, dt, lon) = (|_: f64| [1.0, 0.0], |_: f64| [0.0, 1.0], (90.0 - 51.5074) * std::f64::consts::PI / 180.0); // d/dphi, d/dtheta; London
    let sd = { let (u, v) = (sass(&dp, &dt, &dt, lon), sass(&dt, &dp, &dt, lon)); [u[0] - v[0], u[1] - v[1]] };
    println!("globe at London, phi = {:.6}: X = d/dphi, Y = Z = d/dtheta, (X,Y,Z) - (Y,X,Z) = ({:.6}, {:.6}); -Rm(X,Y)Z = (-sin^2 phi, 0) = ({:.6}, 0.000000)", lon, sd[0], sd[1], -lon.sin().powi(2));
    let (dot, ch2) = (one_tree("[]"), one_tree("[[]]"));
    println!("trees: o > o = {}; o > [o] = {}; [o] > o = {}", tshow(&gr(&dot, &dot, graft)), tshow(&gr(&dot, &ch2, graft)), tshow(&gr(&ch2, &dot, graft)));
    println!("trees: associator (o,o,o) = {}; [o, [o]] = {}", tshow(&tass(&dot, &dot, &dot, graft)), tshow(&lin(&gr(&dot, &ch2, graft), &gr(&ch2, &dot, graft), -1)));
    let mut trees: Vec<Vec<String>> = vec![vec![], vec!["[]".to_string()]];
    for n in 2..7 { let s: BTreeSet<String> = trees[n - 1].iter().flat_map(|t| graft("[]", t)).collect(); trees.push(s.into_iter().collect()); }
    let small: Vec<T> = (1..4).flat_map(|n| trees[n].iter().map(|t| one_tree(t))).collect();
    let (mut bad, mut rbad) = (0, 0);
    for a in &small { for b in &small { for c in &small {
        if tass(a, b, c, graft) != tass(b, a, c, graft) { bad += 1; }
        if tass(a, b, c, rgraft) != tass(b, a, c, rgraft) { rbad += 1; }
    } } }
    println!("left pre-Lie identity on {} triples of trees up to 3 vertices: {} failures; grafting the other way: {} failures", small.len().pow(3), bad, rbad);
    let fl: Vec<String> = (1..4).flat_map(|n| trees[n].iter().map(|t| format!("{} -> {}", nm(t), show(&ftree(t, &f))))).collect();
    println!("F(tree), f = x^2: {}", fl.join("; "));
    let mut mor = 0;
    for fx in [f.clone(), vec![1, 1, 0, 1]] { for a in 1..4 { for b in 1..4 { for s in &trees[a] { for t in &trees[b] {
        let sum = graft(s, t).iter().fold(vec![0], |acc, r| add(&acc, &ftree(r, &fx), 1));
        if add(&pre(&ftree(s, &fx), &ftree(t, &fx)), &vec![0], 1) != sum { mor += 1; }
    } } } } }
    println!("F(o) > F([o]) = {}, F([o]) > F(o) = {}; F(s > t) = F(s) > F(t) for f = x^2 and f = 1 + x + x^3, all trees up to 3 vertices: {} failures",
        show(&pre(&ftree("[]", &f), &ftree("[[]]", &f))), show(&pre(&ftree("[[]]", &f), &ftree("[]", &f))), mor);
    let mut ca: Vec<i64> = vec![0, 1];
    for n in 1..6usize {
        let s: i64 = (1..=n).map(|k| (1..=k).filter(|d| k % d == 0).map(|d| d as i64 * ca[d]).sum::<i64>() * ca[n - k + 1]).sum();
        ca.push(s / n as i64);
    }
    let mut mono: Vec<Vec<T>> = vec![vec![], vec![dot.clone()]];
    let mut ranks = vec![1usize];
    for n in 2..7 {
        let mut row = vec![];
        for k in 1..n { for a in &mono[k] { for b in &mono[n - k] { row.push(gr(a, b, graft)); } } }
        ranks.push(rank(&row, &trees[n]));
        mono.push(row);
    }
    let cnt: Vec<usize> = (1..7).map(|n| trees[n].len()).collect();
    println!("trees with 1..6 vertices: enumerated {:?}; Cayley recurrence {:?}; rank of products of o {:?}", cnt, &ca[1..], ranks);
    let cum: Vec<usize> = (1..7).map(|k| cnt[..k].iter().sum()).collect();
    println!("products of o, one bracketing each: {:?}; Runge-Kutta conditions to order 1..6: {:?}", (1..7).map(|n| mono[n].len()).collect::<Vec<_>>(), cum);
    assert!(fg == vec![0, 0, 0, 0, 3] && gf == vec![0, 0, 0, 0, 2] && (gaps[1] - val(&br, 1) as f64).abs() < 0.05);
    assert!(((2.0 * gaps[1] - gaps[0]) - val(&br, 1) as f64).abs() < 1e-3 && ((ufg - ugf) - val(&br, 1) as f64).abs() < 1e-6);
    assert!((ufg - 4.0).abs() < 1e-6 && ass(&f, &g, &h, pre) == ass(&g, &f, &h, pre) && jac(&f, &g, &h, pre) == vec![0]);
    assert!(vj.iter().chain(vd.iter()).all(|c| c.is_empty()) && va[0] == p2(&[((2, 2), -6)]) && signed == j2 && j2 != vec![0]);
    assert!(bad == 0 && rbad > 0 && mor == 0 && cnt.iter().map(|&c| c as i64).collect::<Vec<_>>() == ca[1..].to_vec());
    assert!(ranks == cnt && cnt == vec![1, 1, 2, 4, 9, 20]);
    assert!((sd[0] + lon.sin().powi(2)).abs() < 1e-6 && sd[1].abs() < 1e-9); // curved: the swap is -Rm, not 0
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
line: f > g = 3x^4, g > f = 2x^4, f > g - g > f = x^4
flows: swap gap / eps^2 at x = 1, eps = 0.002 and 0.001: 1.0131, 1.0065; limit 0.9999
chart u = x^2 at x = 1: f > g = 4.0000, g > f = 3.0000, difference 1.0000; chart x: 3, 2, 1
line: (f,g,h) = -12x^7, (g,f,h) = -12x^7, Jacobi sum 0
plane: (X,Y,Z) = (-6x^2y^2, -2y^2 - 2x^3 - 2x^3y^2); (X,Y,Z) - (Y,X,Z) = (0, 0); Jacobi sum (0, 0)
product f g'': Jacobi sum for 1, x^2, x^3 = -24x; signed associators = -24x
globe at London, phi = 0.671823: X = d/dphi, Y = Z = d/dtheta, (X,Y,Z) - (Y,X,Z) = (-0.387399, 0.000000); -Rm(X,Y)Z = (-sin^2 phi, 0) = (-0.387399, 0.000000)
trees: o > o = [o]; o > [o] = [[o]] + [oo]; [o] > o = [[o]]
trees: associator (o,o,o) = -[oo]; [o, [o]] = [oo]
left pre-Lie identity on 64 triples of trees up to 3 vertices: 0 failures; grafting the other way: 48 failures
F(tree), f = x^2: o -> x^2; [o] -> 2x^3; [[o]] -> 4x^4; [oo] -> 2x^4
F(o) > F([o]) = 6x^4, F([o]) > F(o) = 4x^4; F(s > t) = F(s) > F(t) for f = x^2 and f = 1 + x + x^3, all trees up to 3 vertices: 0 failures
trees with 1..6 vertices: enumerated [1, 1, 2, 4, 9, 20]; Cayley recurrence [1, 1, 2, 4, 9, 20]; rank of products of o [1, 1, 2, 4, 9, 20]
products of o, one bracketing each: [1, 1, 2, 5, 14, 42]; Runge-Kutta conditions to order 1..6: [1, 2, 4, 8, 17, 37]
ALL CHECKS PASS
```

### Lean

Lean proves the bracket theorem for every left pre-Lie product, the flat product on $`\mathbb{R}^n`$ for every $`n`$, and the worked numbers.

- Take any algebra whose associator is symmetric in its first two slots. Then $`[b, a] = -[a, b]`$, and the Jacobi sum is 0.
- In any algebra at all, the Jacobi sum equals the three swapped differences of associators in Step 1.
- Take smooth vector fields $`X, Y, Z`$ on $`\mathbb{R}^n`$, with $`X \triangleright Y = X^j\,\partial_j Y^i`$. Then $`(X, Y, Z) = (Y, X, Z)`$.
- Take $`f = x^2`$, $`g = x^3`$ and $`h = 1 + x^4`$ on the line. Then $`f \triangleright g = 3x^4`$, $`g \triangleright f = 2x^4`$ and $`[f, g] = x^4`$.
- Take the same $`f`$, $`g`$ and $`h`$. Then $`(f, g, h)`$ and $`(g, f, h)`$ both equal $`-12x^7`$.
- Take the product $`f\,g''`$ instead. Then its commutator's Jacobi sum for $`1, x^2, x^3`$ is $`-24x`$.
- Take Cayley's recurrence with $`r_1 = 1`$. Then $`r_1, \dots, r_6`$ are 1, 1, 2, 4, 9, 20, and they add to 37.

Grafting, the tree counts by enumeration and rank, the second chart, the flows and the globe are left to the Python and Rust checks.

```lean
-- Pre-Lie algebras: the commutator of a left pre-Lie product is a Lie bracket, and differentiating smooth vector fields along each other on ℝ^n is such a product.
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.NumberTheory.Divisors

open Polynomial
open scoped ContDiff

/-- If the associator `(a, b, c) = (a * b) * c - a * (b * c)` of a product is symmetric in its
first two slots (a left pre-Lie product), then the commutator `[a, b] = a * b - b * a` is a Lie
bracket: it is antisymmetric, and its three cyclic double brackets add to zero (Jacobi). -/
theorem pre_lie_commutator_is_lie_bracket {A : Type*} [LeftPreLieRing A] :
    (∀ a b : A, b * a - a * b = -(a * b - b * a)) ∧
    ∀ a b c : A,
      ((a * b - b * a) * c - c * (a * b - b * a)) +
      ((b * c - c * b) * a - a * (b * c - c * b)) +
      ((c * a - a * c) * b - b * (c * a - a * c)) = 0 := by
  refine ⟨fun a b => by abel, fun a b c => ?_⟩
  have h1 := LeftPreLieRing.assoc_symm a b c
  have h2 := LeftPreLieRing.assoc_symm b c a
  have h3 := LeftPreLieRing.assoc_symm c a b
  simp only [associator_apply] at h1 h2 h3
  simp only [sub_mul, mul_sub]
  rw [← sub_eq_zero] at h1 h2 h3
  calc _ = ((a * b * c - a * (b * c)) - (b * a * c - b * (a * c))) +
        ((b * c * a - b * (c * a)) - (c * b * a - c * (b * a))) +
        ((c * a * b - c * (a * b)) - (a * c * b - a * (c * b))) := by abel
    _ = 0 := by rw [h1, h2, h3]; abel

/-- In any algebra at all (no associativity, no pre-Lie identity), the Jacobi sum of the
commutator equals three differences of associators, each with its first two slots swapped:
`[[a,b],c] + [[b,c],a] + [[c,a],b] = ((a,b,c) - (b,a,c)) + ((b,c,a) - (c,b,a)) + ((c,a,b) - (a,c,b))`. -/
theorem jacobi_sum_eq_swapped_associator_differences {A : Type*} [NonUnitalNonAssocRing A]
    (a b c : A) :
    ((a * b - b * a) * c - c * (a * b - b * a)) +
    ((b * c - c * b) * a - a * (b * c - c * b)) +
    ((c * a - a * c) * b - b * (c * a - a * c)) =
    (associator a b c - associator b a c) + (associator b c a - associator c b a) +
    (associator c a b - associator a c b) := by
  simp only [associator_apply, sub_mul, mul_sub]
  abel

/-- The flat product of vector fields on `ℝ^n`: `(X ▷ Y)(p) = DY_p (X p)`, that is
`X^j ∂_j Y^i`, the derivative of `Y` along `X` in the standard chart. -/
noncomputable def flatProd {n : ℕ} (X Y : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) :
    EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) :=
  fun p => fderiv ℝ Y p (X p)

/-- Differentiating smooth vector fields along each other on `ℝ^n` (the flat connection
`X ▷ Y = X^j ∂_j Y^i`) is left pre-Lie: the associator `(X ▷ Y) ▷ Z - X ▷ (Y ▷ Z)` is unchanged
when `X` and `Y` swap, because mixed partial derivatives commute. -/
theorem flat_connection_is_pre_lie {n : ℕ}
    (X Y Z : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hX : ContDiff ℝ ∞ X) (hY : ContDiff ℝ ∞ Y) (hZ : ContDiff ℝ ∞ Z) :
    flatProd (flatProd X Y) Z - flatProd X (flatProd Y Z) =
      flatProd (flatProd Y X) Z - flatProd Y (flatProd X Z) := by
  have key : ∀ U V : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n),
      ContDiff ℝ ∞ V → ∀ p,
      flatProd U (flatProd V Z) p =
        fderiv ℝ (fderiv ℝ Z) p (U p) (V p) + fderiv ℝ Z p (fderiv ℝ V p (U p)) := by
    intro U V hV p
    have hZd : DifferentiableAt ℝ (fderiv ℝ Z) p :=
      ((hZ.fderiv_right (m := 1) (by simp)).differentiable (by simp)) p
    have hVd : DifferentiableAt ℝ V p := (hV.differentiable (by simp)) p
    have : flatProd V Z = fun q => fderiv ℝ Z q (V q) := rfl
    simp only [flatProd] at this ⊢
    rw [this, fderiv_clm_apply hZd hVd]
    simp only [add_apply, ContinuousLinearMap.coe_comp,
      Function.comp_apply, ContinuousLinearMap.flip_apply]
    abel
  have hsymm : ∀ p, IsSymmSndFDerivAt ℝ Z p := fun p =>
    (hZ.contDiffAt).isSymmSndFDerivAt (by simp)
  funext p
  simp only [Pi.sub_apply]
  rw [key X Y hY p, key Y X hX p, hsymm p (X p) (Y p)]
  simp only [flatProd]
  abel

-- Worked numbers on the line, where (f d/dx) ▷ (g d/dx) = f g' d/dx.
-- f = x^2, g = x^3: f ▷ g = 3x^4.
example : (X ^ 2 : ℤ[X]) * derivative (X ^ 3) = 3 * X ^ 4 := by simp; ring
-- g ▷ f = 2x^4.
example : (X ^ 3 : ℤ[X]) * derivative (X ^ 2) = 2 * X ^ 4 := by simp; ring
-- The commutator [f, g] = x^4.
example : (X ^ 2 : ℤ[X]) * derivative (X ^ 3) - X ^ 3 * derivative (X ^ 2) = X ^ 4 := by simp; ring
-- With h = 1 + x^4: the associator (f, g, h) = -12x^7.
example : (X ^ 2 : ℤ[X]) * derivative (X ^ 3) * derivative (1 + X ^ 4)
    - X ^ 2 * derivative (X ^ 3 * derivative (1 + X ^ 4)) = -12 * X ^ 7 := by simp [derivative_mul]; ring
-- The associator (g, f, h) = -12x^7, the same.
example : (X ^ 3 : ℤ[X]) * derivative (X ^ 2) * derivative (1 + X ^ 4)
    - X ^ 3 * derivative (X ^ 2 * derivative (1 + X ^ 4)) = -12 * X ^ 7 := by simp [derivative_mul]; ring
-- What breaks: the product f g'' is not pre-Lie; its commutator's Jacobi sum for 1, x^2, x^3 is -24x.
example :
    let br : ℤ[X] → ℤ[X] → ℤ[X] := fun p q =>
      p * derivative (derivative q) - q * derivative (derivative p)
    br (br 1 (X ^ 2)) (X ^ 3) + br (br (X ^ 2) (X ^ 3)) 1 + br (br (X ^ 3) 1) (X ^ 2) = -24 * X := by
  intro br
  simp only [br]
  simp [derivative_mul]; ring

/-- Cayley's recurrence for the number `r_n` of rooted trees with `n` vertices, as on the card:
`r_1 = 1` and `r_(m+1) = (1/m) Σ_{k=1}^{m} (Σ_{d ∣ k} d r_d) r_(m-k+1)`.
`cayleyCounts N` is the list `[r_1, ..., r_N]`. -/
def cayleyCounts : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | (m + 2) =>
    let l := cayleyCounts (m + 1)
    let r : ℕ → ℕ := fun d => l.getD (d - 1) 0
    l ++ [(∑ k ∈ Finset.Icc 1 (m + 1), (∑ d ∈ k.divisors, d * r d) * r (m + 1 - k + 1)) / (m + 1)]

-- Cayley's recurrence gives 1, 1, 2, 4, 9, 20 for 1 to 6 vertices.
example : cayleyCounts 6 = [1, 1, 2, 4, 9, 20] := by decide
-- Their total, 37, is the number of Runge-Kutta order conditions for order 6.
example : (cayleyCounts 6).sum = 37 := by decide

#print axioms pre_lie_commutator_is_lie_bracket
#print axioms jacobi_sum_eq_swapped_associator_differences
#print axioms flat_connection_is_pre_lie
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'pre_lie_commutator_is_lie_bracket' depends on axioms: [propext]
'jacobi_sum_eq_swapped_associator_differences' depends on axioms: [propext]
'flat_connection_is_pre_lie' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what do the two associators on the line become if the third field is $`x + x^2`$? Set `h = [0, 1, 1]`. Both come out at $`-2x^5`$, still equal, and the Jacobi sum stays 0.
> - Guess first: what is the plane's associator if Z has no curvature at all? Set `Z = [{(1, 0): 2}, {(0, 1): 1}]`, the linear field $`(2x, y)`$. It prints `(0, 0)`: linear fields have no second derivatives. The assert that pins $`-6x^2y^2`$ then fails, as it should.
> - Guess first: how good is the flow road with larger steps? Set the steps to `(0.02, 0.01)`. The gaps over $`\epsilon^2`$ are 1.1433 and 1.0682, and the extrapolation gives 0.9931. The flow assert, which allows 0.05, then fails at 1.0682.
> - Guess first: how many trees have 7 vertices? Extend the tree, recurrence and bracketing loops to 7. All three roads give 48, from 132 bracketings, and the Runge–Kutta conditions for order 7 total 85. Extend the list `[1, 1, 2, 4, 9, 20]` in the asserts to match.

---

## The usual mistake

> [!warning]
> **Taking the pre-Lie product for a property of the space.** It is not. $`X^j\partial_j Y^i`$ depends on the chart: on the line it gives 3 at $`x = 1`$ in the chart $`x`$ and 4 in the chart $`u = x^2`$. It is a choice of flat structure. Only the commutator, the Lie bracket, is the same in every chart: 1 in both.
>
> Smaller traps:
> - **Assuming associativity.** Grafting a dot onto a dot, then onto a dot, misses the cherry: the two bracketings differ by $`[\bullet\bullet]`$.
> - **Mixing left and right conventions.** Many papers graft the right tree onto the left and use the right pre-Lie identity. Testing that product against the left identity fails 48 of 64 times.
> - **Expecting any product's commutator to be Lie.** The product $`f\,g''`$ gives a Jacobi sum of $`-24x`$ on $`1, x^2, x^3`$.
> - **Counting words instead of trees.** Six dots can be bracketed 42 ways, but they span only 20 dimensions.

---

## Where you meet it in real life

- **Numerical integrators.** The order conditions of a Runge–Kutta method are one equation per rooted tree: 1, 2, 4, 8, 17 and 37 conditions for orders 1 to 6. Series indexed by trees, called Butcher series, describe every such method.
- **Flat affine structures on Lie groups.** A flat, torsion-free connection on a Lie group, invariant under the group's own motions, is exactly a pre-Lie product on its [Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md) whose commutator is the bracket (Burde's survey, Sources).
- **Deforming an algebra.** Gerstenhaber (1963) found a pre-Lie product on the cochains that describe deformations of an associative algebra. Its commutator, the Gerstenhaber bracket, governs which deformations exist. [Lie algebra cohomology](04-lie-algebra-cohomology-and-whitehead-lemmas.md) is the Lie-algebra version of that cohomology.
- **Renormalisation in quantum field theory.** The Connes–Kreimer Hopf algebra organises the subtraction of infinities with rooted trees, the same trees as here.
- **Homogeneous convex cones.** Vinberg described these cones through left-symmetric algebras; the self-dual ones are the [Symmetric cones](10-euclidean-jordan-algebras-and-symmetric-cones.md).

> **Say it back**
> A pre-Lie algebra has a product whose associator does not change when its first two slots swap. The twelve terms of the commutator's Jacobi sum pair into three such swaps, so the commutator is a Lie bracket. Differentiating one vector field along another in flat coordinates is pre-Lie, because mixed partials commute: $`x^2 \triangleright x^3 = 3x^4`$, the reverse is $`2x^4`$, and the bracket is $`x^4`$. Grafting rooted trees is pre-Lie too, and trees are the free pre-Lie algebra on one generator: 1, 1, 2, 4, 9, 20 trees of 1 to 6 vertices. Elementary differentials turn grafting into differentiation, which is why trees count Runge–Kutta order conditions.

---

## What this builds on

- [Lie bracket](../03-Manifolds/08-lie-brackets-and-frobenius-theorem.md): the bracket of vector fields, its component formula and its meaning as the gap between swapped flows. This card recovers it as a commutator.
- [Engel's and Lie's theorems](01-engel-and-lie-theorems.md): the shelf's opening card, with the abstract Lie algebra (an antisymmetric bracket obeying Jacobi) that the commutator here produces.
- [Rooted trees](../../04-Combinatorics%20and%20graphs/10-Trees%20and%20Cheapest%20Routes/02-rooted-and-binary-trees.md): roots, parents and children, the objects grafting acts on.
- [Runge-Kutta](../../16-Numerical%20analysis/06-ODE%20Solvers/01-runge-kutta-and-butcher-tableaux.md): the trees behind each order condition and the elementary differentials of Step 4.

## Where this goes next

Every card below comes earlier in the library; read it as related reading, where one idea of this card is put to work.

- [Implicit Runge-Kutta](../../16-Numerical%20analysis/06-ODE%20Solvers/08-implicit-runge-kutta-methods.md): Gauss and Radau methods meet the same tree conditions to high order; the tree count of this card sizes those systems.
- [Symplectic steps](../../16-Numerical%20analysis/06-ODE%20Solvers/06-symplectic-integrators.md): which tree series preserve a mechanical system's structure, the setting where Butcher series and their composition are used most.
- [Lie algebra cohomology](04-lie-algebra-cohomology-and-whitehead-lemmas.md): cohomology that measures deformations of a Lie algebra; its associative counterpart carries Gerstenhaber's pre-Lie product.
- [Malcev algebras and G2](08-malcev-algebras-and-g2.md) and [Jordan algebras](09-jordan-algebras-and-the-albert-algebra.md): two other ways to drop associativity, each keeping a different identity.
- [Baker-Campbell-Hausdorff](../06-Lie%20Groups/03-baker-campbell-hausdorff-in-outline.md): composing two flows as a series in brackets; tree series do the same for numerical steps.

The question this card leaves open: grafting describes one small step's worth of change, so what structure on the same trees describes composing two whole Runge–Kutta steps?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Cayley, Arthur. "On the theory of the analytical forms called trees." *Philosophical Magazine* 13 (1857): 172–176. [doi:10.1080/14786445708642275](https://doi.org/10.1080/14786445708642275). Rooted trees introduced to count the terms of iterated derivatives, and the product formula behind the counts 1, 1, 2, 4, 9, 20.
- Gerstenhaber, Murray. "The cohomology structure of an associative ring." *Annals of Mathematics* 78 (1963): 267–288. [doi:10.2307/1970343](https://doi.org/10.2307/1970343). Pre-Lie products on cochains, and the proof that their commutator is a Lie bracket.
- Butcher, J. C. "Coefficients for the study of Runge-Kutta integration processes." *Journal of the Australian Mathematical Society* 3 (1963): 185–201. [doi:10.1017/S1446788700027932](https://doi.org/10.1017/S1446788700027932). Order conditions indexed by rooted trees and elementary differentials.
- Chapoton, Frédéric, and Muriel Livernet. "Pre-Lie algebras and the rooted trees operad." *International Mathematics Research Notices* 2001, no. 8: 395–408. [doi:10.1155/S1073792801000198](https://doi.org/10.1155/S1073792801000198). The theorem that grafting of rooted trees is the free pre-Lie algebra.
- Burde, Dietrich. "Left-symmetric algebras, or pre-Lie algebras in geometry and physics." *Central European Journal of Mathematics* 4 (2006): 323–357. [doi:10.2478/s11533-006-0014-9](https://doi.org/10.2478/s11533-006-0014-9). Survey: flat affine structures, convex cones, vector fields and renormalisation.
