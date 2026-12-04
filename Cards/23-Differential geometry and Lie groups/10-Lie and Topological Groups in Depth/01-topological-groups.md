# Topological groups: a group whose multiplication and inverse are continuous, where every open subgroup is also closed and the identity's connected piece is a normal subgroup

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Topological groups

---

## General Overview

Take the 2 by 2 table $`g`$ = `[[2, 1], [1, 1]]`. Its determinant (the factor by which it scales area) is 1. Take the mirror $`m`$ = `[[0, 1], [1, 0]]`, which swaps the two axes; its determinant is −1. Both are invertible, so both live in GL(2, ℝ), the group of all invertible 2 by 2 tables.

Now slide $`g`$ towards $`m`$ in a straight line. At the fraction t = 0.292893 of the way, the determinant hits 0 and the table stops being invertible. Any route from $`g`$ to $`m`$ must do this, because the determinant moves continuously from +1 to −1. So GL(2, ℝ) falls into two pieces, split by the sign of the determinant. The piece holding the identity, GL⁺(2, ℝ), is itself a group.

That is a pattern, not a coincidence. When a group also has a sense of "near" (a topology) and its multiplication and inverse respect it, three facts follow for every such group:

- an **open** subgroup is automatically **closed**;
- the connected piece around the identity is a **closed normal subgroup** (normal: conjugating by any $`g`$, the map $`x \mapsto g x g^{-1}`$, sends it to itself);
- the space of cosets $`G/H`$ (the copies $`gH`$ of a subgroup $`H`$, one for each shift $`g`$) keeps points apart (is Hausdorff) exactly when $`H`$ is closed.

The card proves all three and tests them on three groups with real numbers: GL(2, ℝ); the 2-adic integers $`\mathbb{Z}_2`$, where small balls are subgroups; and the subgroup $`\mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ of the real line, which is not closed and gives a quotient where no two points can be told apart.

**A topological group is a group with a topology in which multiplication and inverse are continuous; then every translation is a homeomorphism (a continuous map with a continuous inverse), so the group looks the same near every point. That alone forces open subgroups to be closed; with $`(x, y) \mapsto x\,y^{-1}`$ continuous in both inputs together, it also makes the identity's component a closed normal subgroup, and $`G/H`$ Hausdorff exactly when $`H`$ is closed.**

**What kind of fact this is:** a definition, and three theorems proved on this card in Why it works. The statement that $`G/G_0`$ is totally disconnected is proved in a fold. The 2-adic counts are exact at 12 binary digits; the proofs cover all of $`\mathbb{Z}_2`$.

### The picture: sorting a group by its pieces

```mermaid
flowchart TB
    A["topological group G<br/>find G0, the connected piece holding e"] --> B{"G0 = G ?"}
    B -->|"yes"| C["connected<br/>ℝ, SO(2), SL(2, ℝ), GL⁺(2, ℝ)"]
    B -->|"no"| D{"G0 = {e} ?"}
    D -->|"no"| E["several fat pieces, each a coset of G0<br/>GL(2, ℝ): 2 pieces, split by sign of det"]
    D -->|"yes: totally disconnected"| F{"is {e} an open set?"}
    F -->|"yes"| G["discrete<br/>ℤ, any finite group"]
    F -->|"no"| H["totally disconnected, not discrete<br/>ℤ₂, ℚ, the profinite integers"]
```

Each diamond is one question about the identity's piece $`G_0`$. The last question separates groups made of isolated points from groups like $`\mathbb{Z}_2`$, which have no connected pieces bigger than a point yet whose points crowd together.

---

## The formula

Notation first, in words. $`G`$ is a group with identity $`e`$, and it carries a topology: a chosen family of open sets ([Subspace, product and quotient](../../17-Topology/02-Topological%20Spaces/04-subspace-product-and-quotient-topologies.md) recalls the rules). $`G \times G`$ has the product topology.

```math
G \text{ is a topological group} \iff (x, y) \mapsto x\,y^{-1} \text{ is continuous from } G \times G \text{ to } G
```

**Read it aloud:** a group with a topology is a topological group when "multiply the first by the inverse of the second" is continuous; this one test covers both multiplication and inverse.

Setting $`x = e`$ gives the inverse, and feeding in $`y^{-1}`$ gives the product, so the single map is equivalent to the two. The three theorems, for a subgroup $`H`$ of $`G`$:

```math
H \text{ open} \Rightarrow H \text{ closed}, \qquad G_0 \text{ is a closed normal subgroup}, \qquad G/H \text{ Hausdorff} \iff H \text{ closed}
```

**Read it aloud:** an open subgroup is closed; the identity's component is a closed subgroup that conjugation keeps in place; and the coset space keeps points apart exactly when the subgroup is closed.

On the 2-adic integers the first theorem has a count attached. The ball of 2-adic size at most $`2^{-k}`$ around 0 is the subgroup $`2^k\mathbb{Z}_2`$, and

```math
[\mathbb{Z}_2 : 2^k\mathbb{Z}_2] = 2^k
```

**Read it aloud:** the ball of radius 2 to the minus k is a subgroup with 2 to the k cosets, one for each remainder mod 2 to the k. For k = 3 that is 8 cosets.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`e`$, $`I`$ | a topological group, its identity, and the identity table | GL(2, ℝ) and $`I`$ | — |
| $`H`$ | a subgroup of $`G`$ | GL⁺(2, ℝ); $`2^3\mathbb{Z}_2`$; $`\mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ | a bigger open $`H`$ leaves fewer cosets |
| $`gH`$, $`[G:H]`$ | a coset, $`H`$ moved by $`g`$; the index, the number of cosets | $`[\mathrm{GL} : \mathrm{GL}^{+}] = 2`$ | — |
| $`G_0`$ | the identity component: the largest connected set holding $`e`$ | GL⁺(2, ℝ); $`\{0\}`$ in $`\mathbb{Z}_2`$ | bigger $`G_0`$, fewer pieces |
| $`G/H`$, $`\pi`$ | the set of cosets, and the map $`\pi(x) = xH`$ sending a point to its coset | ℝ/ℤ is a circle | — |
| $`\det`$ | determinant: the area factor, negative for a mirror | det g = 1, det m = −1 | — |
| $`g`$, $`m`$ | the two tables of the example | `[[2, 1], [1, 1]]` and `[[0, 1], [1, 0]]` | — |
| $`t`$ | the fraction of the way along a path | det hits 0 at t = 0.292893 | — |
| $`\mathbb{Z}_2`$, $`\lvert x\rvert_2`$ | the 2-adic integers, and 2-adic size: $`2^{-v}`$ when $`2^v`$ exactly divides $`x`$ | $`\lvert 2^{11}\rvert_2 = 0.000488`$ | more 2s, smaller size |
| $`2^k\mathbb{Z}_2`$, $`k`$ | the ball $`\lvert x\rvert_2 \le 2^{-k}`$, which is the multiples of $`2^k`$; k counts its 2s | 512 of 4096 points for k = 3 | larger k, smaller ball, more cosets |
| $`a`$, $`b`$ | whole numbers with $`a^2 - 2b^2 = \pm 1`$ (Pell pairs) | 577 and 408 | $`b\sqrt{2} - a`$ shrinks |
| $`E`$, $`\varepsilon`$ | a fixed direction in the table space, and a small nudge size along it | E = `[[1, -1], [2, 1]]`, ε from 1e-2 to 1e-6 | — |

The letter $`\pi`$ here is the quotient map, not 3.14159.

### When it holds

- **Both operations continuous.** The Sorgenfrey line (the reals, with half-open intervals $`[a, b)`$ as basic open sets) has continuous addition but not continuous negation: $`[0, 0.5)`$ pulls back to $`(-0.5, 0]`$, which is not open. Its translations are still homeomorphisms, since $`x \mapsto x + c`$ pulls $`[a, b)`$ back to $`[a - c, b - c)`$ for every c, negative or not. What fails is $`(x, y) \mapsto x - y`$ at (0, 0): every box $`[0, d) \times [0, d)`$ holds $`(0, d/2)`$, which goes to $`-d/2`$, outside $`[0, 0.5)`$. It is not a topological group.
- **The subgroup is open, for "open implies closed".** The converse fails: ℤ is a closed subgroup of ℝ that is not open. A closed subgroup of finite index is open; ℤ has infinitely many cosets.
- **The subgroup is closed, for a Hausdorff quotient.** Drop it and $`\mathbb{R}/(\mathbb{Z} + \sqrt{2}\,\mathbb{Z})`$ appears: the cosets of 0 and 1/2 come within 0.000000002 and no open sets keep them apart.
- **Local connectedness, for $`G_0`$ to be open.** In a Lie group $`G_0`$ is open, so $`G/G_0`$ is discrete. In $`\mathbb{Z}_2`$, $`G_0 = \{0\}`$ is not open, and $`G/G_0`$ is all of $`\mathbb{Z}_2`$, not discrete.
- **A subgroup, not just a piece.** Only the identity's piece is a subgroup. The det < 0 piece of GL(2, ℝ) is not: $`m \cdot m = I`$ lands back in GL⁺.

---

## Why it works

### Step 0: translations are homeomorphisms, so every point looks like the identity

Fix $`g`$ and look at left translation, $`x \mapsto gx`$. It is the continuous multiplication with one input frozen, so it is continuous. Translating by $`g^{-1}`$ undoes it, so it is a homeomorphism (a continuous map with a continuous inverse).

The same holds for right translation, for inversion and for conjugation $`x \mapsto g x g^{-1}`$. So an open set around $`e`$, moved by $`g`$, is an open set around $`g`$. Whatever the topology does near the identity, it does near every point. Step 1 uses only this. Steps 2 and 3 also need the single test $`(x, y) \mapsto x\,y^{-1}`$ to be continuous in both inputs together, not one input at a time; the Sorgenfrey line in When it holds has homeomorphic translations and fails exactly that.

A continuity check with numbers: $`g^{-1}`$ = `[[1, -1], [-1, 2]]`. Nudge $`g`$ by ε times E = `[[1, -1], [2, 1]]`. At ε = 1e-6 the inverse moves by 3.000000 times ε and the square $`g \cdot g`$ by 8.000004 times ε (the largest entry change). The derivative formulas, $`-g^{-1}Eg^{-1}`$ and $`gE + Eg`$, predict 3 and 8. A small nudge in, a small change out: that is continuity.

### Step 1: an open subgroup is closed

Let $`H`$ be an open subgroup. Its cosets $`gH`$ cut $`G`$ into blocks that do not overlap ([Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md)). Each coset is a translate of $`H`$, so by Step 0 each is open.

Everything outside $`H`$ is the union of the other cosets. A union of open sets is open. So the outside of $`H`$ is open, which says $`H`$ is closed. Run the same argument with "closed" in place of "open": a closed subgroup with finitely many cosets is open, because its outside is a finite union of closed cosets.

**GL⁺(2, ℝ).** The determinant is continuous, so GL⁺ = {det > 0} is open. By Step 1 it is also closed.

**The 2-adic balls.** The ball $`2^3\mathbb{Z}_2`$ is open by the definition of the 2-adic distance, and it is closed under subtraction. Kept to 12 binary digits, it holds 512 of the 4096 points, with 8 cosets. Each of the 3584 points outside has its own coset, a ball of the same size, missing $`2^3\mathbb{Z}_2`$ entirely. That is Step 1 seen point by point.

A corollary: in a **connected** group the only open subgroup is the whole group, since a subgroup that is open and closed and not empty must be everything. So ℝ has no open subgroup except ℝ.

### Step 2: the identity's component is a closed normal subgroup

The **component** of a point is its largest connected set ([Connected and path-connected](../../17-Topology/02-Topological%20Spaces/07-connectedness-and-path-connectedness.md)). Write $`G_0`$ for the component of $`e`$. Three facts about connected sets do all the work:

1. The closure of a connected set is connected.
2. A product of two connected sets is connected.
3. A continuous image of a connected set is connected.

<details>
<summary>Detailed proof: G0 is closed, a subgroup, and normal</summary>

**Closed.** The closure of $`G_0`$ is connected by fact 1 and holds $`e`$, so it lies inside the largest such set, $`G_0`$. A set equal to its closure is closed.

**A subgroup.** $`G_0 \times G_0`$ is connected by fact 2. Its image under the continuous map $`(x, y) \mapsto x y^{-1}`$ is connected by fact 3, and it holds $`e e^{-1} = e`$. So the image lies in $`G_0`$: for every $`x, y`$ in $`G_0`$, $`x y^{-1}`$ is in $`G_0`$. That is the one-line subgroup test.

**Normal.** Conjugation by $`g`$ is a homeomorphism (Step 0) that fixes $`e`$. It sends $`G_0`$ to a connected set holding $`e`$, so $`g G_0 g^{-1} \subseteq G_0`$ for every $`g`$.

**The other components.** Left translation by $`g`$ is a homeomorphism sending $`e`$ to $`g`$, so it sends the component of $`e`$ onto the component of $`g`$. The components of $`G`$ are exactly the cosets $`g G_0`$.

</details>

**GL(2, ℝ) has exactly two components.** Write $`g`$ = turn × triangle: a turn by 0.463648 rad times the upper triangular table `[[2.236068, 1.341641], [0, 0.447214]]`, whose diagonal is positive. Unwind the turn and slide the triangle's entries straight to those of $`I`$. Through 1001 points of this path the smallest determinant is 1.000000, so the path never leaves GL⁺. Any table with det > 0 joins $`I`$ this way, so GL⁺ is connected.

The straight line from $`g`$ to $`m`$ is different. Its determinant is $`2(1 - t)^2 - 1`$, which hits 0 at $`t = 1 - 1/\sqrt{2} = 0.292893`$. Bisection finds the same t. So $`G_0`$ = GL⁺(2, ℝ), and the two components are GL⁺ and $`m`$ GL⁺.

Divide each table on the path by the square root of its determinant, which stays positive, so the division is continuous. The rescaled path has determinant 1 by construction, so it stays inside SL(2, ℝ) (tables of determinant exactly 1) and still joins $`g`$ to $`I`$. Every table of determinant 1 joins $`I`$ this way, so SL(2, ℝ) is connected too. It holds the shelf's house example $`g`$, which stretches its geodesic (shortest path) in the hyperbolic plane by $`2\,\mathrm{arccosh}(3/2) = 1.924847`$ ([SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md)).

### Step 3: G/H is Hausdorff exactly when H is closed

$`G/H`$ gets the quotient topology: a set of cosets is open when the points of those cosets form an open set in $`G`$. The quotient map $`\pi`$ is **open** (it sends open sets to open sets): for open $`U`$, the cosets meeting $`U`$ are made of the points of $`UH`$, the union of the right translates $`Uh`$, which is open by Step 0.

Hausdorff means any two different points sit inside two open sets that do not overlap ([Hausdorff and its ladder](../../17-Topology/02-Topological%20Spaces/05-separation-axioms-and-hausdorff.md)).

<details>
<summary>Detailed proof: Hausdorff if and only if closed</summary>

**If $`G/H`$ is Hausdorff, $`H`$ is closed.** In a Hausdorff space each single point is a closed set. The point $`eH`$ is closed, so its pre-image under the continuous $`\pi`$ is closed. That pre-image is $`H`$.

**If $`H`$ is closed, $`G/H`$ is Hausdorff.** Let

$`\displaystyle R = \{(x, y) \in G \times G : x^{-1} y \in H\}`$

be the pairs that lie in the same coset. It is the pre-image of the closed $`H`$ under the continuous $`(x, y) \mapsto x^{-1} y`$, so $`R`$ is closed and its outside $`W`$ is open.

Take two different cosets $`xH \ne yH`$. Then $`(x, y)`$ is in $`W`$, so some product of open sets $`U \times V`$ holds $`(x, y)`$ and misses $`R`$. No point of $`U`$ shares a coset with a point of $`V`$. So $`\pi(U)`$ and $`\pi(V)`$ do not overlap. They are open because $`\pi`$ is open, and they hold $`xH`$ and $`yH`$.

</details>

**A closed subgroup: ℤ in ℝ.** The distance from 1/2 to ℤ is 0.500000. The intervals of radius 1/4 around 0 and 1/2 give two open sets of ℝ/ℤ, the circle, that keep the two cosets apart.

**A subgroup that is not closed: $`H = \mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$.** The Pell pairs (577, 408), and others, give tiny members of $`H`$. Because $`a^2 - 2b^2 = \pm 1`$, factoring gives

```math
\lvert b\sqrt{2} - a\rvert = \frac{1}{a + b\sqrt{2}}
```

**Read it aloud:** the gap between b times root 2 and the nearest whole number a is one over a plus b root 2. For (577, 408) it is 0.000867, and both roads in the code agree on every pair up to b = 408.

Once $`H`$ holds a positive member ε below any size, its multiples $`k\varepsilon`$ are spaced ε apart along the whole line. So $`H`$ is **dense**: its closure is all of ℝ, and it is not closed. Concretely, $`332929 - 235416\sqrt{2}`$ is a member of $`H`$ only 0.000000375 from 1/2. Every open set around the coset of 0 also catches the coset of 1/2, so $`\mathbb{R}/H`$ is not Hausdorff. In fact its only open sets are the empty set and the whole space.

### Step 4: sorting groups by their pieces

$`G_0`$ sorts every topological group into the flowchart's bins:

- **connected**: $`G_0 = G`$. Examples: ℝ, SL(2, ℝ), GL⁺(2, ℝ).
- **totally disconnected**: $`G_0 = \{e\}`$, so every component is one point.
- **discrete**: every single point is an open set. Discrete implies totally disconnected.

The converse fails, and $`\mathbb{Z}_2`$ shows why. It is totally disconnected: two different 2-adic integers $`x, y`$ differ by a number exactly divisible by $`2^v`$. The coset $`x + 2^{v+1}\mathbb{Z}_2`$ is an open subgroup's coset, so it is open and closed by Step 1. It holds $`x`$ and not $`y`$, which splits any set holding both. The code checks this for all 32640 pairs of points below 256.

Yet $`\mathbb{Z}_2`$ is not discrete. The powers of 2 close in on 0: $`\lvert 2^4\rvert_2 = 0.0625`$, $`\lvert 2^8\rvert_2 = 0.003906`$, $`\lvert 2^{11}\rvert_2 = 0.000488`$. No ball around 0 is the single point $`\{0\}`$.

Every group has a connected part and a totally disconnected part: $`G_0`$ is connected and $`G/G_0`$ is totally disconnected. For a Lie group, $`G/G_0`$ is discrete, and for GL(2, ℝ) it is the two-point group of determinant signs.

<details>
<summary>Detailed proof: G/G0 is totally disconnected</summary>

Let $`C`$ be a connected set of cosets in $`G/G_0`$, and let $`P`$ be the points of those cosets. Suppose $`P`$ splits into two non-empty, non-overlapping parts, each open in $`P`$. Each coset $`gG_0`$ is connected, so it lies wholly in one part. Both parts are then unions of whole cosets, and $`\pi`$ is open, so their images are two non-empty, non-overlapping open parts of $`C`$. That cannot happen, so $`P`$ is connected.

$`P`$ is connected and, if $`C`$ holds the coset $`G_0`$, it holds $`e`$. So $`P \subseteq G_0`$, and $`C`$ is the single point $`G_0`$. Translating, every component of $`G/G_0`$ is a single point.

</details>

[Locally compact groups](02-totally-disconnected-groups-and-hilberts-fifth-problem.md) takes the next step: a locally compact, totally disconnected group has a compact open subgroup around $`e`$, exactly as $`\mathbb{Z}_2`$ has its balls.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| det g, det m | 2 × 1 − 1 × 1; 0 × 0 − 1 × 1 | 1 and −1 |
| straight line g to m | $`2(1 - t)^2 - 1 = 0`$, so $`t = 1 - 1/\sqrt{2}`$ | 0.292893 |
| turn × triangle path | smallest det over 1001 points | 1.000000 |
| random tables, signs | 2000 pairs; $`a^{-1}b`$ in GL⁺ exactly when signs agree | 2000 of 2000 |
| index of GL⁺ | one coset per sign of det | **2** |
| ball $`2^3\mathbb{Z}_2`$ | 4096 / 8 points at 12 digits | 512 |
| its cosets | one per remainder mod 8 | **8** |
| points outside | 4096 − 512, each with its own coset missing the ball | 3584 |
| a Pell gap | $`408\sqrt{2} - 577 = -1/(577 + 408\sqrt{2})`$ | 0.000867 in size |
| near 1/2 in H | $`577 \times (577 - 408\sqrt{2})`$ = $`332929 - 235416\sqrt{2}`$ | off by **0.000000375** |

GL(2, ℝ) has two components with GL⁺ of index 2; the 2-adic ball of radius 1/8 has 8 cosets and is closed; $`\mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ gets as close to 1/2 as any distance asked, so it is not closed and its quotient cannot keep points apart.

The other balls follow the same rule: $`2^1, 2^2, 2^3, 2^4`$ give indices 2, 4, 8, 16, with 2048, 1024, 512 and 256 points in the ball.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Sorgenfrey line taken as a topological group | d/2 for d = 0.1, 0.01, 0.001 lies in $`[0, d)`$ but outside the pull-back $`(-0.5, 0]`$ | negation is not continuous, so neither is $`(x, y) \mapsto x - y`$ at (0, 0); translations stay homeomorphisms |
| ℝ/(ℤ + √2 ℤ) taken as a nice quotient | cosets of 0 and 1/2 within 0.000000002 | the subgroup is dense, not closed |
| $`\mathbb{Z}_2`$ read as discrete | the ball of size $`2^{-11}`$ still holds 2 points at 12 digits, infinitely many in $`\mathbb{Z}_2`$ | totally disconnected is weaker than discrete |
| det < 0 piece read as a subgroup | $`m \cdot m = I`$, det 1 | only the identity's piece is a subgroup |

The code prints all four.

---

## Code, from first principles, and it actually runs

The scripts test three groups. For GL(2, ℝ) they find where the straight line from $`g`$ to $`m`$ loses invertibility, by bisection against the formula $`1 - 1/\sqrt{2}`$, and walk a turn-and-triangle path that never does. Nudged inverses and squares are compared with their derivative formulas, which is continuity in numbers. For $`\mathbb{Z}_2`$ they count balls, cosets and outside points two ways: by 2-adic size and by remainders. For $`\mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ the Pell recurrence is checked against a brute-force search of every multiple of $`\sqrt{2}`$ up to 408, and each member printed near 1/2 is rebuilt from its own two whole numbers, so a wrong sign would stop the run. Random tables come from SplitMix64 with seed 2026, written out in both languages.

### Python

```python
# Topological groups -- the check behind the card.  Standard library only:
# math gives sqrt, atan2, cos, sin and acosh.  Three groups are tested: GL(2,R)
# (2 by 2 tables with nonzero determinant), the 2-adic integers Z_2 kept to 12
# binary digits, and the subgroup H = Z + sqrt2 Z of the real line.
import math

def det(a): return a[0][0] * a[1][1] - a[0][1] * a[1][0]
def mul(a, b): return [[a[i][0] * b[0][j] + a[i][1] * b[1][j] for j in range(2)] for i in range(2)]
def inv(a): d = det(a); return [[a[1][1] / d, -a[0][1] / d], [-a[1][0] / d, a[0][0] / d]]
def rot(t): return [[math.cos(t), -math.sin(t)], [math.sin(t), math.cos(t)]]
def big(a): return max(abs(a[i][j]) for i in range(2) for j in range(2))
def mix(a, b, s, t): return [[s * a[i][j] + t * b[i][j] for j in range(2)] for i in range(2)]
def f6(x): return f"{x:.6f}"

state, MASK = 2026, 2**64 - 1
def rand():                                   # SplitMix64, written out; uniform in [-1, 1)
    global state
    state = (state + 0x9E3779B97F4A7C15) & MASK
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & MASK
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
    return ((z ^ (z >> 31)) >> 11) / 2.0**53 * 2.0 - 1.0

print("part 1: GL(2,R), split by the sign of the determinant")
g, m, eye = [[2.0, 1.0], [1.0, 1.0]], [[0.0, 1.0], [1.0, 0.0]], [[1.0, 0.0], [0.0, 1.0]]
print(f"g = [[2, 1], [1, 1]]: det {det(g):.0f}, trace {g[0][0] + g[1][1]:.0f}; mirror m = [[0, 1], [1, 0]]: det {det(m):.0f}")
lo, hi = 0.0, 1.0                             # road one: bisection on the straight line g -> m
for _ in range(60):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if det(mix(g, m, 1 - mid, mid)) > 0 else (lo, mid)
print(f"straight line g -> m hits det 0 at t = {f6(lo)}; road two, 1 - 1/sqrt2 = {f6(1 - 1 / math.sqrt(2))}")
th = math.atan2(g[1][0], g[0][0])             # g = rot(th) * r, with r upper triangular
r = mul(rot(-th), g)
print(f"g = turn by {f6(th)} rad times [[{f6(r[0][0])}, {f6(r[0][1])}], [{f6(r[1][0] + 0.0)}, {f6(r[1][1])}]]")
low, sl = 9.0, 0.0
for s in range(1001):                         # unwind the turn, slide the triangle to I
    t = s / 1000
    p = mul(rot((1 - t) * th), [[(1 - t) * r[0][0] + t, (1 - t) * r[0][1]], [0.0, (1 - t) * r[1][1] + t]])
    low = min(low, det(p))
    sl = max(sl, abs(det(mix(p, p, 0.5 / math.sqrt(det(p)), 0.5 / math.sqrt(det(p)))) - 1))
print(f"path g -> I through 1001 points: smallest det {f6(low)}; rescaled to det 1, worst |det - 1| {f6(sl)}")
print(f"house example: g in SL(2,R) stretches its geodesic by 2 arccosh(3/2) = {f6(2 * math.acosh(1.5))}")
pos = agree = 0
for _ in range(2000):                         # cosets of GL+: same piece iff a^-1 b has det > 0
    a = [[rand(), rand()], [rand(), rand()]]
    b = [[rand(), rand()], [rand(), rand()]]
    pos += det(a) > 0
    agree += (det(mul(inv(a), b)) > 0) == ((det(a) > 0) == (det(b) > 0))
print(f"2000 random tables: {pos} with det > 0, {2000 - pos} with det < 0; a^-1 b in GL+ exactly when signs agree: {agree} of 2000, so 2 cosets")
e0, gi = [[1.0, -1.0], [2.0, 1.0]], inv(g)
d_inv, d_mul = big(mul(mul(gi, e0), gi)), big(mix(mul(g, e0), mul(e0, g), 1, 1))
print(f"g^-1 = [[{gi[0][0]:.0f}, {gi[0][1]:.0f}], [{gi[1][0]:.0f}, {gi[1][1]:.0f}]]; slopes from the derivative: inverse {f6(d_inv)}, square {f6(d_mul)}")
rates = []
for lab, eps in (("1e-2", 1e-2), ("1e-4", 1e-4), ("1e-6", 1e-6)):
    ge = mix(g, e0, 1, eps)
    ri, rm = big(mix(inv(ge), gi, 1, -1)) / eps, big(mix(mul(ge, ge), mul(g, g), 1, -1)) / eps
    rates.append((ri, rm))
    print(f"nudge g by {lab} * E: inverse moves {f6(ri)} * nudge, square moves {f6(rm)} * nudge")

print("part 2: the 2-adic integers Z_2, kept to 12 binary digits (4096 points)")
N, M = 12, 4096
def val(x):                                   # how many 2s divide x; 0 counts as 12
    x %= M
    if x == 0: return N
    v = 0
    while x % 2 == 0: x, v = x // 2, v + 1
    return v
counts = []
for k in (1, 2, 3, 4):
    ball = [x for x in range(M) if val(x) >= k]                # the ball |x|_2 <= 2^-k
    counts.append((M // len(ball), len({x % 2**k for x in range(M)}), 2**k))
    print(f"ball 2^{k} Z_2: {len(ball)} points, index {counts[-1][0]}; reduction mod 2^{k} takes {counts[-1][1]} values")
ball = [x for x in range(M) if val(x) >= 3]
cosets = {tuple(sorted((y + b) % M for b in ball)) for y in range(M)}
sub = all(val(a - b) >= 3 for a in ball for b in ball)
outside = [y for y in range(M) if val(y) < 3]
apart = sum(all(val(y + b) < 3 for b in ball) for y in outside)
print(f"2^3 Z_2 closed under subtraction: {'yes' if sub else 'no'}; distinct cosets {len(cosets)}")
print(f"points outside 2^3 Z_2: {len(outside)}; each one's own coset misses the ball: {apart} of {len(outside)}")
split = sum(1 for x in range(256) for y in range(x + 1, 256)    # y in x + 2^v Z_2, not in x + 2^(v+1) Z_2
            if (y - x) % 2**val(y - x) == 0 and (y - x) % 2**(val(y - x) + 1) != 0)
print(f"pairs below 256 split by the clopen ball x + 2^(v+1) Z_2, v = 2s dividing y - x: {split} of {256 * 255 // 2}")
print(f"sizes |2^j|_2 for j = 4, 8, 11: {f6(2.0**-4)}, {f6(2.0**-8)}, {f6(2.0**-11)}; smallest ball kept, 2^11 Z_2, still has {M >> 11} points")

print("part 3: the subgroup H = Z + sqrt2 Z of the real line")
s2, pell, p, q = math.sqrt(2), [], 1, 1
while q < 20000:                              # road one: Pell steps (a, b) -> (a + 2b, a + b)
    pell.append((p, q))
    p, q = p + 2 * q, p + q
shown = [(p, q) for p, q in pell if q <= 408]
print("b:             " + " ".join(f"{q:>8}" for _, q in shown))
print("|b sqrt2 - a|: " + " ".join(f"{abs(q * s2 - p):.6f}" for p, q in shown))
print("1/(a + b s2):  " + " ".join(f"{1 / (p + q * s2):.6f}" for p, q in shown))
best, records = 1.0, []                       # road two: every n up to 408, keep the records
for n in range(1, 409):
    d = abs(n * s2 - round(n * s2))
    if d < best: best, records = d, records + [n]
print(f"brute force over n = 1..408: record holders {records}, smallest gap {f6(best)}")
near = []
for rad in (0.01, 0.001, 0.0001):
    p, q = next((p, q) for p, q in pell if 1 / (p + q * s2) < rad)
    d = (1 if p * p - 2 * q * q < 0 else -1) / (p + q * s2)    # b sqrt2 - a, from Pell
    k = round(0.5 / d)
    A, B = -k * p, k * q                                       # the member A + B sqrt2 that is printed
    near.append(abs((A * A - 2 * B * B) / (A - B * s2) - 0.5))  # A + B sqrt2 rebuilt from A and B alone
    print(f"within {rad} of 1/2: {A} + ({B}) sqrt2, off by {near[-1]:.9f}")
print(f"for contrast, the closed subgroup Z: distance from 1/2 to Z = {f6(min(abs(0.5 - z) for z in range(-3, 4)))}")

print("what breaks")
print(f"Sorgenfrey line: negation pulls [0, 0.5) back to (-0.5, 0]; d/2 in [0, d) but outside it for d = 0.1, 0.01, 0.001: "
      + ", ".join("yes" if not (-0.5 < e / 2 <= 0) else "no" for e in (0.1, 0.01, 0.001)))
print(f"R/H: the cosets of 0 and 1/2 come within {near[-1]:.9f}, so no two open sets part them")
print(f"Z_2 read as discrete: the ball around 0 of size 2^-11 still holds {M >> 11} points; true Z_2 holds infinitely many")
print(f"det < 0 piece read as a subgroup: m * m = I has det {det(mul(m, m)):.0f}, back in GL+")
assert abs(lo - (1 - 1 / math.sqrt(2))) < 1e-12                       # bisection against the formula
assert abs(low - det(g)) < 1e-12           # det on the path is concave in t, so its least value is at the ends
assert abs(2 * math.acosh(1.5) - 2 * math.log((3 + math.sqrt(5)) / 2)) < 1e-12   # stretch = 2 log(top eigenvalue)
assert agree == 2000 and 900 < pos < 1100
assert abs(rates[-1][0] - d_inv) < 1e-4 and abs(rates[-1][1] - d_mul) < 1e-4  # nudges against derivatives
assert len(cosets) == M // len(ball) == 8 and sub and apart == len(outside)
assert all(i == r == t for i, r, t in counts) and split == 256 * 255 // 2   # 2-adic size against remainders
assert records == [q for _, q in shown]                                # brute force against Pell
assert all(abs(abs(q * s2 - p) - 1 / (p + q * s2)) < 1e-9 for p, q in shown)
assert all(x < rad for x, rad in zip(near, (0.01, 0.001, 0.0001)))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
part 1: GL(2,R), split by the sign of the determinant
g = [[2, 1], [1, 1]]: det 1, trace 3; mirror m = [[0, 1], [1, 0]]: det -1
straight line g -> m hits det 0 at t = 0.292893; road two, 1 - 1/sqrt2 = 0.292893
g = turn by 0.463648 rad times [[2.236068, 1.341641], [0.000000, 0.447214]]
path g -> I through 1001 points: smallest det 1.000000; rescaled to det 1, worst |det - 1| 0.000000
house example: g in SL(2,R) stretches its geodesic by 2 arccosh(3/2) = 1.924847
2000 random tables: 1009 with det > 0, 991 with det < 0; a^-1 b in GL+ exactly when signs agree: 2000 of 2000, so 2 cosets
g^-1 = [[1, -1], [-1, 2]]; slopes from the derivative: inverse 3.000000, square 8.000000
nudge g by 1e-2 * E: inverse moves 2.999118 * nudge, square moves 8.040000 * nudge
nudge g by 1e-4 * E: inverse moves 3.000000 * nudge, square moves 8.000400 * nudge
nudge g by 1e-6 * E: inverse moves 3.000000 * nudge, square moves 8.000004 * nudge
part 2: the 2-adic integers Z_2, kept to 12 binary digits (4096 points)
ball 2^1 Z_2: 2048 points, index 2; reduction mod 2^1 takes 2 values
ball 2^2 Z_2: 1024 points, index 4; reduction mod 2^2 takes 4 values
ball 2^3 Z_2: 512 points, index 8; reduction mod 2^3 takes 8 values
ball 2^4 Z_2: 256 points, index 16; reduction mod 2^4 takes 16 values
2^3 Z_2 closed under subtraction: yes; distinct cosets 8
points outside 2^3 Z_2: 3584; each one's own coset misses the ball: 3584 of 3584
pairs below 256 split by the clopen ball x + 2^(v+1) Z_2, v = 2s dividing y - x: 32640 of 32640
sizes |2^j|_2 for j = 4, 8, 11: 0.062500, 0.003906, 0.000488; smallest ball kept, 2^11 Z_2, still has 2 points
part 3: the subgroup H = Z + sqrt2 Z of the real line
b:                    1        2        5       12       29       70      169      408
|b sqrt2 - a|: 0.414214 0.171573 0.071068 0.029437 0.012193 0.005051 0.002092 0.000867
1/(a + b s2):  0.414214 0.171573 0.071068 0.029437 0.012193 0.005051 0.002092 0.000867
brute force over n = 1..408: record holders [1, 2, 5, 12, 29, 70, 169, 408], smallest gap 0.000867
within 0.01 of 1/2: 9801 + (-6930) sqrt2, off by 0.000012754
within 0.001 of 1/2: 332929 + (-235416) sqrt2, off by 0.000000375
within 0.0001 of 1/2: -65918161 + (46611179) sqrt2, off by 0.000000002
for contrast, the closed subgroup Z: distance from 1/2 to Z = 0.500000
what breaks
Sorgenfrey line: negation pulls [0, 0.5) back to (-0.5, 0]; d/2 in [0, d) but outside it for d = 0.1, 0.01, 0.001: yes, yes, yes
R/H: the cosets of 0 and 1/2 come within 0.000000002, so no two open sets part them
Z_2 read as discrete: the ball around 0 of size 2^-11 still holds 2 points; true Z_2 holds infinitely many
det < 0 piece read as a subgroup: m * m = I has det 1, back in GL+
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Topological groups -- the same check as the Python, in Rust.  No crates.
// Three groups are tested: GL(2,R) (2 by 2 tables with nonzero determinant),
// the 2-adic integers Z_2 kept to 12 binary digits, and the subgroup
// H = Z + sqrt2 Z of the real line.
type Mat = [[f64; 2]; 2];

fn det(a: &Mat) -> f64 { a[0][0] * a[1][1] - a[0][1] * a[1][0] }
fn mul(a: &Mat, b: &Mat) -> Mat {
    let mut c = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j] } }
    c
}
fn inv(a: &Mat) -> Mat { let d = det(a); [[a[1][1] / d, -a[0][1] / d], [-a[1][0] / d, a[0][0] / d]] }
fn rot(t: f64) -> Mat { [[t.cos(), -t.sin()], [t.sin(), t.cos()]] }
fn big(a: &Mat) -> f64 { a.iter().flatten().fold(0.0, |m, x| m.max(x.abs())) }
fn mix(a: &Mat, b: &Mat, s: f64, t: f64) -> Mat {
    let mut c = [[0.0; 2]; 2];
    for i in 0..2 { for j in 0..2 { c[i][j] = s * a[i][j] + t * b[i][j] } }
    c
}
fn f6(x: f64) -> String { format!("{:.6}", x) }

struct SplitMix(u64);
impl SplitMix {                                // SplitMix64, written out; uniform in [-1, 1)
    fn rand(&mut self) -> f64 {
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15);
        let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) >> 11) as f64 / 2f64.powi(53) * 2.0 - 1.0
    }
}

const N: u32 = 12;
const M: i64 = 4096;
fn val(x: i64) -> u32 {                        // how many 2s divide x; 0 counts as 12
    let mut x = x.rem_euclid(M);
    if x == 0 { return N }
    let mut v = 0;
    while x % 2 == 0 { x /= 2; v += 1 }
    v
}

fn main() {
    println!("part 1: GL(2,R), split by the sign of the determinant");
    let (g, m): (Mat, Mat) = ([[2.0, 1.0], [1.0, 1.0]], [[0.0, 1.0], [1.0, 0.0]]);
    println!("g = [[2, 1], [1, 1]]: det {:.0}, trace {:.0}; mirror m = [[0, 1], [1, 0]]: det {:.0}", det(&g), g[0][0] + g[1][1], det(&m));
    let (mut lo, mut hi) = (0.0f64, 1.0f64);   // road one: bisection on the straight line g -> m
    for _ in 0..60 {
        let mid = (lo + hi) / 2.0;
        if det(&mix(&g, &m, 1.0 - mid, mid)) > 0.0 { lo = mid } else { hi = mid }
    }
    let root = 1.0 - 1.0 / 2f64.sqrt();
    println!("straight line g -> m hits det 0 at t = {}; road two, 1 - 1/sqrt2 = {}", f6(lo), f6(root));
    let th = g[1][0].atan2(g[0][0]);           // g = rot(th) * r, with r upper triangular
    let r = mul(&rot(-th), &g);
    println!("g = turn by {} rad times [[{}, {}], [{}, {}]]", f6(th), f6(r[0][0]), f6(r[0][1]), f6(r[1][0] + 0.0), f6(r[1][1]));
    let (mut low, mut sl) = (9.0f64, 0.0f64);
    for s in 0..1001 {                         // unwind the turn, slide the triangle to I
        let t = s as f64 / 1000.0;
        let p = mul(&rot((1.0 - t) * th), &[[(1.0 - t) * r[0][0] + t, (1.0 - t) * r[0][1]], [0.0, (1.0 - t) * r[1][1] + t]]);
        low = low.min(det(&p));
        let c = 0.5 / det(&p).sqrt();
        sl = sl.max((det(&mix(&p, &p, c, c)) - 1.0).abs());
    }
    println!("path g -> I through 1001 points: smallest det {}; rescaled to det 1, worst |det - 1| {}", f6(low), f6(sl));
    println!("house example: g in SL(2,R) stretches its geodesic by 2 arccosh(3/2) = {}", f6(2.0 * 1.5f64.acosh()));
    let (mut rng, mut pos, mut agree) = (SplitMix(2026), 0, 0);
    for _ in 0..2000 {                         // cosets of GL+: same piece iff a^-1 b has det > 0
        let a: Mat = [[rng.rand(), rng.rand()], [rng.rand(), rng.rand()]];
        let b: Mat = [[rng.rand(), rng.rand()], [rng.rand(), rng.rand()]];
        if det(&a) > 0.0 { pos += 1 }
        if (det(&mul(&inv(&a), &b)) > 0.0) == ((det(&a) > 0.0) == (det(&b) > 0.0)) { agree += 1 }
    }
    println!("2000 random tables: {} with det > 0, {} with det < 0; a^-1 b in GL+ exactly when signs agree: {} of 2000, so 2 cosets", pos, 2000 - pos, agree);
    let (e0, gi): (Mat, Mat) = ([[1.0, -1.0], [2.0, 1.0]], inv(&g));
    let (d_inv, d_mul) = (big(&mul(&mul(&gi, &e0), &gi)), big(&mix(&mul(&g, &e0), &mul(&e0, &g), 1.0, 1.0)));
    println!("g^-1 = [[{:.0}, {:.0}], [{:.0}, {:.0}]]; slopes from the derivative: inverse {}, square {}", gi[0][0], gi[0][1], gi[1][0], gi[1][1], f6(d_inv), f6(d_mul));
    let mut rates = vec![];
    for (lab, eps) in [("1e-2", 1e-2), ("1e-4", 1e-4), ("1e-6", 1e-6)] {
        let ge = mix(&g, &e0, 1.0, eps);
        let ri = big(&mix(&inv(&ge), &gi, 1.0, -1.0)) / eps;
        let rm = big(&mix(&mul(&ge, &ge), &mul(&g, &g), 1.0, -1.0)) / eps;
        rates.push((ri, rm));
        println!("nudge g by {} * E: inverse moves {} * nudge, square moves {} * nudge", lab, f6(ri), f6(rm));
    }

    println!("part 2: the 2-adic integers Z_2, kept to 12 binary digits (4096 points)");
    let mut counts = vec![];
    for k in 1..5u32 {
        let ball: Vec<i64> = (0..M).filter(|&x| val(x) >= k).collect();   // the ball |x|_2 <= 2^-k
        let mut res: Vec<i64> = (0..M).map(|x| x % (1 << k)).collect();
        res.sort();
        res.dedup();
        counts.push((M as usize / ball.len(), res.len(), 1usize << k));
        println!("ball 2^{} Z_2: {} points, index {}; reduction mod 2^{} takes {} values", k, ball.len(), M as usize / ball.len(), k, res.len());
    }
    let ball: Vec<i64> = (0..M).filter(|&x| val(x) >= 3).collect();
    let mut cosets: Vec<Vec<i64>> = (0..M).map(|y| {
        let mut c: Vec<i64> = ball.iter().map(|b| (y + b) % M).collect();
        c.sort();
        c
    }).collect();
    cosets.sort();
    cosets.dedup();
    let sub = ball.iter().all(|a| ball.iter().all(|b| val(a - b) >= 3));
    let outside: Vec<i64> = (0..M).filter(|&y| val(y) < 3).collect();
    let apart = outside.iter().filter(|&&y| ball.iter().all(|b| val(y + b) < 3)).count();
    println!("2^3 Z_2 closed under subtraction: {}; distinct cosets {}", if sub { "yes" } else { "no" }, cosets.len());
    println!("points outside 2^3 Z_2: {}; each one's own coset misses the ball: {} of {}", outside.len(), apart, outside.len());
    let mut split = 0;
    for x in 0..256i64 {
        for y in x + 1..256 {                  // y in x + 2^v Z_2, not in x + 2^(v+1) Z_2
            let (d, v) = (y - x, val(y - x));
            if d % (1 << v) == 0 && d % (1 << (v + 1)) != 0 { split += 1 }
        }
    }
    println!("pairs below 256 split by the clopen ball x + 2^(v+1) Z_2, v = 2s dividing y - x: {} of {}", split, 256 * 255 / 2);
    println!("sizes |2^j|_2 for j = 4, 8, 11: {}, {}, {}; smallest ball kept, 2^11 Z_2, still has {} points",
             f6(2f64.powi(-4)), f6(2f64.powi(-8)), f6(2f64.powi(-11)), M >> 11);

    println!("part 3: the subgroup H = Z + sqrt2 Z of the real line");
    let s2 = 2f64.sqrt();
    let (mut pell, mut p, mut q): (Vec<(i64, i64)>, i64, i64) = (vec![], 1, 1);
    while q < 20000 { pell.push((p, q)); (p, q) = (p + 2 * q, p + q) }   // road one: Pell steps
    let shown: Vec<(i64, i64)> = pell.iter().copied().filter(|&(_, q)| q <= 408).collect();
    let row = |f: &dyn Fn(f64, f64) -> String| shown.iter().map(|&(p, q)| f(p as f64, q as f64)).collect::<Vec<_>>().join(" ");
    println!("b:             {}", row(&|_, q| format!("{:>8}", q)));
    println!("|b sqrt2 - a|: {}", row(&|p, q| f6((q * s2 - p).abs())));
    println!("1/(a + b s2):  {}", row(&|p, q| f6(1.0 / (p + q * s2))));
    let (mut best, mut records) = (1.0f64, vec![]);   // road two: every n up to 408, keep the records
    for n in 1..409i64 {
        let d = (n as f64 * s2 - (n as f64 * s2).round()).abs();
        if d < best { best = d; records.push(n) }
    }
    println!("brute force over n = 1..408: record holders {:?}, smallest gap {}", records, f6(best));
    let mut near = vec![];
    for rad in [0.01f64, 0.001, 0.0001] {
        let &(p, q) = pell.iter().find(|&&(p, q)| 1.0 / (p as f64 + q as f64 * s2) < rad).unwrap();
        let d = (if p * p - 2 * q * q < 0 { 1.0 } else { -1.0 }) / (p as f64 + q as f64 * s2);
        let k = (0.5 / d).round() as i64;
        let (a, b) = (-k * p, k * q);           // the member a + b sqrt2 that is printed
        near.push(((a * a - 2 * b * b) as f64 / (a as f64 - b as f64 * s2) - 0.5).abs());   // rebuilt from a and b alone
        println!("within {} of 1/2: {} + ({}) sqrt2, off by {:.9}", rad, a, b, near[near.len() - 1]);
    }
    let dz = (-3..4).map(|z: i64| (0.5 - z as f64).abs()).fold(9.0f64, f64::min);
    println!("for contrast, the closed subgroup Z: distance from 1/2 to Z = {}", f6(dz));

    println!("what breaks");
    let yes: Vec<&str> = [0.1f64, 0.01, 0.001].iter().map(|e| if !(-0.5 < e / 2.0 && e / 2.0 <= 0.0) { "yes" } else { "no" }).collect();
    println!("Sorgenfrey line: negation pulls [0, 0.5) back to (-0.5, 0]; d/2 in [0, d) but outside it for d = 0.1, 0.01, 0.001: {}", yes.join(", "));
    println!("R/H: the cosets of 0 and 1/2 come within {:.9}, so no two open sets part them", near[2]);
    println!("Z_2 read as discrete: the ball around 0 of size 2^-11 still holds {} points; true Z_2 holds infinitely many", M >> 11);
    println!("det < 0 piece read as a subgroup: m * m = I has det {:.0}, back in GL+", det(&mul(&m, &m)));
    assert!((lo - root).abs() < 1e-12);                                   // bisection against the formula
    assert!((low - det(&g)).abs() < 1e-12);   // det on the path is concave in t, so its least value is at the ends
    assert!((2.0 * 1.5f64.acosh() - 2.0 * ((3.0 + 5f64.sqrt()) / 2.0).ln()).abs() < 1e-12); // stretch = 2 log(top eigenvalue)
    assert!(agree == 2000 && 900 < pos && pos < 1100);
    assert!((rates[2].0 - d_inv).abs() < 1e-4 && (rates[2].1 - d_mul).abs() < 1e-4);
    assert!(cosets.len() == M as usize / ball.len() && cosets.len() == 8 && sub && apart == outside.len());
    assert!(counts.iter().all(|&(i, r, t)| i == r && r == t) && split == 256 * 255 / 2); // 2-adic size against remainders
    assert!(records == shown.iter().map(|&(_, q)| q).collect::<Vec<i64>>()); // brute force against Pell
    assert!(shown.iter().all(|&(p, q)| ((q as f64 * s2 - p as f64).abs() - 1.0 / (p as f64 + q as f64 * s2)).abs() < 1e-9));
    assert!(near[0] < 0.01 && near[1] < 0.001 && near[2] < 0.0001);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
part 1: GL(2,R), split by the sign of the determinant
g = [[2, 1], [1, 1]]: det 1, trace 3; mirror m = [[0, 1], [1, 0]]: det -1
straight line g -> m hits det 0 at t = 0.292893; road two, 1 - 1/sqrt2 = 0.292893
g = turn by 0.463648 rad times [[2.236068, 1.341641], [0.000000, 0.447214]]
path g -> I through 1001 points: smallest det 1.000000; rescaled to det 1, worst |det - 1| 0.000000
house example: g in SL(2,R) stretches its geodesic by 2 arccosh(3/2) = 1.924847
2000 random tables: 1009 with det > 0, 991 with det < 0; a^-1 b in GL+ exactly when signs agree: 2000 of 2000, so 2 cosets
g^-1 = [[1, -1], [-1, 2]]; slopes from the derivative: inverse 3.000000, square 8.000000
nudge g by 1e-2 * E: inverse moves 2.999118 * nudge, square moves 8.040000 * nudge
nudge g by 1e-4 * E: inverse moves 3.000000 * nudge, square moves 8.000400 * nudge
nudge g by 1e-6 * E: inverse moves 3.000000 * nudge, square moves 8.000004 * nudge
part 2: the 2-adic integers Z_2, kept to 12 binary digits (4096 points)
ball 2^1 Z_2: 2048 points, index 2; reduction mod 2^1 takes 2 values
ball 2^2 Z_2: 1024 points, index 4; reduction mod 2^2 takes 4 values
ball 2^3 Z_2: 512 points, index 8; reduction mod 2^3 takes 8 values
ball 2^4 Z_2: 256 points, index 16; reduction mod 2^4 takes 16 values
2^3 Z_2 closed under subtraction: yes; distinct cosets 8
points outside 2^3 Z_2: 3584; each one's own coset misses the ball: 3584 of 3584
pairs below 256 split by the clopen ball x + 2^(v+1) Z_2, v = 2s dividing y - x: 32640 of 32640
sizes |2^j|_2 for j = 4, 8, 11: 0.062500, 0.003906, 0.000488; smallest ball kept, 2^11 Z_2, still has 2 points
part 3: the subgroup H = Z + sqrt2 Z of the real line
b:                    1        2        5       12       29       70      169      408
|b sqrt2 - a|: 0.414214 0.171573 0.071068 0.029437 0.012193 0.005051 0.002092 0.000867
1/(a + b s2):  0.414214 0.171573 0.071068 0.029437 0.012193 0.005051 0.002092 0.000867
brute force over n = 1..408: record holders [1, 2, 5, 12, 29, 70, 169, 408], smallest gap 0.000867
within 0.01 of 1/2: 9801 + (-6930) sqrt2, off by 0.000012754
within 0.001 of 1/2: 332929 + (-235416) sqrt2, off by 0.000000375
within 0.0001 of 1/2: -65918161 + (46611179) sqrt2, off by 0.000000002
for contrast, the closed subgroup Z: distance from 1/2 to Z = 0.500000
what breaks
Sorgenfrey line: negation pulls [0, 0.5) back to (-0.5, 0]; d/2 in [0, d) but outside it for d = 0.1, 0.01, 0.001: yes, yes, yes
R/H: the cosets of 0 and 1/2 come within 0.000000002, so no two open sets part them
Z_2 read as discrete: the ball around 0 of size 2^-11 still holds 2 points; true Z_2 holds infinitely many
det < 0 piece read as a subgroup: m * m = I has det 1, back in GL+
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the three theorems of Why it works for every topological group, and the 2-adic ball count for every k.

- Take any topological group $`G`$. Then every open subgroup of $`G`$ is also closed.
- Take any topological group $`G`$. Then its identity component $`G_0`$ is a closed normal subgroup.
- Take a subgroup $`H`$ of a topological group $`G`$. Then $`G/H`$, with the quotient topology, is Hausdorff exactly when $`H`$ is closed.
- Take any whole number $`k \ge 0`$. Then the ball $`2^k\mathbb{Z}_2`$ is open and closed in $`\mathbb{Z}_2`$, with exactly $`2^k`$ cosets.
- Take $`g`$ = `[[2, 1], [1, 1]]` and $`m`$ = `[[0, 1], [1, 0]]`. Then det g = 1, det m = −1 and $`m \cdot m = I`$.
- Kept to 12 binary digits, the ball $`2^3\mathbb{Z}_2`$ holds 512 of the 4096 points, with 8 cosets.
- Take the Pell pair a = 577, b = 408. Then $`a^2 - 2b^2 = 1`$.

Python and Rust check the rest: the two pieces of GL(2, ℝ), the subgroup ℤ + √2 ℤ, and the decimals.

```lean
-- Topological groups: in a topological group every open subgroup is closed, the identity component is a closed normal subgroup, a coset space G/H is Hausdorff exactly when H is closed, and in the 2-adic integers the multiples of 2^k form an open and closed subgroup of index 2^k.
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.GroupTheory.Index
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Algebra.ProperAction.Basic

open Topology

/-- In a topological group (multiplication and inverse both continuous), every open
subgroup is also closed, and the connected component of the identity is a closed
normal subgroup. -/
theorem open_subgroup_closed_and_identity_component_closed_normal
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] :
    (∀ H : Subgroup G, IsOpen (H : Set G) → IsClosed (H : Set G)) ∧
      ((Subgroup.connectedComponentOfOne G : Set G) = connectedComponent (1 : G) ∧
        IsClosed (Subgroup.connectedComponentOfOne G : Set G) ∧
        (Subgroup.connectedComponentOfOne G).Normal) := by
  refine ⟨fun H hH => H.isClosed_of_isOpen hH, rfl, isClosed_connectedComponent, ?_⟩
  refine ⟨fun n hn g => ?_⟩
  have hc : Continuous fun x : G => g * x * g⁻¹ := by fun_prop
  have := hc.image_connectedComponent_subset (1 : G)
  simp only [mul_one, mul_inv_cancel] at this
  exact this ⟨n, hn, rfl⟩

/-- In a topological group, the coset space `G ⧸ H` with the quotient topology is
Hausdorff exactly when the subgroup `H` is closed. -/
theorem quotient_hausdorff_iff_subgroup_closed
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] (H : Subgroup G) :
    T2Space (G ⧸ H) ↔ IsClosed (H : Set G) := by
  constructor
  · intro h
    exact QuotientGroup.t1Space_iff.mp inferInstance
  · intro h
    have : IsClosed (H : Set G) := h
    infer_instance

/-- In the 2-adic integers, the multiples of `2^k` (the ball of 2-adic size at most
`2^(-k)`) form an additive subgroup that is open, hence closed, and has exactly `2^k`
cosets. -/
theorem two_adic_ball_open_closed_index (k : ℕ) :
    IsOpen ((Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]) : Set ℤ_[2]) ∧
      IsClosed ((Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]) : Set ℤ_[2]) ∧
      (Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]).toAddSubgroup.index = 2 ^ k := by
  have hset : ((Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]) : Set ℤ_[2]) =
      Metric.closedBall (0 : ℤ_[2]) ((2 : ℝ) ^ (-k : ℤ)) := by
    ext x
    simp only [SetLike.mem_coe, Metric.mem_closedBall, dist_zero_right]
    have := PadicInt.norm_le_pow_iff_mem_span_pow (p := 2) x k
    push_cast at this
    exact this.symm
  refine ⟨?_, ?_, ?_⟩
  · rw [hset]
    exact IsUltrametricDist.isOpen_closedBall _ (zpow_ne_zero _ two_ne_zero)
  · rw [hset]
    exact Metric.isClosed_closedBall
  · have hker : (PadicInt.toZModPow (p := 2) k).toAddMonoidHom.ker =
        (Ideal.span {(2 : ℤ_[2]) ^ k} : Ideal ℤ_[2]).toAddSubgroup := by
      ext x
      have := PadicInt.ker_toZModPow (p := 2) k
      push_cast at this
      rw [← this]
      simp [RingHom.mem_ker]
    rw [← hker, AddSubgroup.index_ker]
    have hs : Function.Surjective (PadicInt.toZModPow (p := 2) k) :=
      ZMod.ringHom_surjective _
    rw [AddMonoidHom.range_eq_top.mpr hs]
    simp [Nat.card_eq_fintype_card, ZMod.card]

/-! Whole-number worked examples from the card. -/

-- g = [[2, 1], [1, 1]] has determinant 1 and trace 3; the mirror m = [[0, 1], [1, 0]] has determinant -1.
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  simp [Matrix.det_fin_two]
example : Matrix.trace (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  simp [Matrix.trace, Fin.sum_univ_two]
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ).det = -1 := by
  simp [Matrix.det_fin_two]
-- the det < 0 piece is not a subgroup: m * m = I lands back in GL⁺.
example : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![0, 1; 1, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- g⁻¹ = [[1, -1], [-1, 2]].
example : (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, -1; -1, 2] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
-- kept to 12 binary digits, the ball 2^3 Z_2 holds 512 of the 4096 points, with 8 cosets,
-- and 3584 points lie outside it.
example : ((Finset.range 4096).filter (fun x => 8 ∣ x)).card = 512 := by decide +kernel
example : 4096 / 512 = 8 := by norm_num
example : ((Finset.range 4096).filter (fun x => ¬ 8 ∣ x)).card = 3584 := by decide +kernel
-- 4096 / 2^11 = 2 points remain in the smallest ball kept.
example : 4096 / 2 ^ 11 = 2 := by norm_num
-- all 32640 pairs of points below 256.
example : 256 * 255 / 2 = 32640 := by norm_num
-- the Pell pair (577, 408): 577^2 - 2 * 408^2 = 1.
example : (577 : ℤ) ^ 2 - 2 * 408 ^ 2 = 1 := by norm_num

#print axioms open_subgroup_closed_and_identity_component_closed_normal
#print axioms quotient_hausdorff_iff_subgroup_closed
#print axioms two_adic_ball_open_closed_index
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'open_subgroup_closed_and_identity_component_closed_normal' depends on axioms: [propext, Classical.choice, Quot.sound]
'quotient_hausdorff_iff_subgroup_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'two_adic_ball_open_closed_index' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A finer 2-adic ball.** In the line `ball = [x for x in range(M) if val(x) >= 3]`, change `3` to `4`. Guess first: how many cosets? Answer: 16, and the assert pinned to 8 cosets stops the run.
> - **A rational instead of √2.** In part 3, replace `s2, pell, p, q = math.sqrt(2)` with `s2, pell, p, q = 1.5`. Guess first: is ℤ + 1.5 ℤ closed? Answer: yes, it is the multiples of 0.5. The brute-force gap drops to 0 at n = 2, the record holders are [1, 2], and the Pell assert stops the run.
> - **Aim at a mirror path.** Replace the triangle's `(1 - t) * r[1][1] + t` with `(1 - t) * r[1][1] - t`. Guess first: does the path still stay in GL⁺? Answer: no. It now ends at `[[1, 0], [0, -1]]`, det −1, so the determinant crosses 0 on the way, and Python stops at the square root with a ValueError.

---

## The usual mistake

> [!warning]
> **Taking any subgroup's quotient as a good space.** $`G/H`$ is a group with a topology, but it is Hausdorff only when $`H`$ is closed. $`\mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ is a perfectly good subgroup of ℝ, yet it is dense: $`332929 - 235416\sqrt{2}`$ sits 0.000000375 from 1/2, and the quotient cannot tell 0 from 1/2. Close the subgroup first, or expect a blur.
>
> - **Interpolating straight across components.** The straight line from $`g`$ to $`m`$ hits det 0 at t = 0.292893. Two tables of opposite determinant sign can never be joined inside GL(2, ℝ).
> - **"Totally disconnected" read as "discrete".** In $`\mathbb{Z}_2`$ every component is a point, but $`\lvert 2^{11}\rvert_2 = 0.000488`$: points still crowd onto 0.
> - **"Closed" read as "open".** ℤ is closed in ℝ, but every interval around 0 holds non-integers. Only finite index turns closed into open.
> - **Checking multiplication only.** The Sorgenfrey line adds continuously, but negation sends $`[0, 0.5)`$ to $`(-0.5, 0]`$, which is not open.

---

## Where you meet it in real life

- **Robot and camera alignment.** Fitting a rotation to matched points, by the Kabsch method, can return a table with det −1, a mirror. The method flips one sign to land back in the identity's component, because no continuous motion crosses between the two.
- **Physics symmetries.** The Lorentz group of special relativity is not connected. Laws built from continuous motions respect only the identity component; parity (mirror reflection) and time reversal live in other components and must be tested separately.
- **Number theory.** $`\mathbb{Z}_p`$ and the Galois groups of [Infinite Galois theory](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/12-infinite-galois-theory-and-the-krull-topology.md) are compact and totally disconnected. Their open subgroups, closed by Step 1, match finite field extensions.
- **Quasi-periodic motion.** A flow on a torus with slope √2 never closes up; its orbit is dense. The space of its orbits is the non-Hausdorff quotient $`\mathbb{R}/(\mathbb{Z} + \sqrt{2}\,\mathbb{Z})`$, and noncommutative geometry was built partly to study such spaces.

> **Say it back**
> A topological group is a group whose multiplication and inverse are continuous, so every translation is a homeomorphism and the group looks the same near every point. An open subgroup is closed, because its outside is a union of open cosets. The identity's component is a closed normal subgroup, and its cosets are the components: GL(2, ℝ) has two, split by the sign of the determinant. The coset space $`G/H`$ keeps points apart exactly when $`H`$ is closed, and the dense subgroup $`\mathbb{Z} + \sqrt{2}\,\mathbb{Z}`$ shows what happens otherwise. Totally disconnected groups like $`\mathbb{Z}_2`$ have one-point components but are not discrete.

---

## What this builds on

- [Lie group](../06-Lie%20Groups/01-lie-groups-and-matrix-groups.md): GL(n, ℝ) and its matrix subgroups, and O(3) splitting into two pieces by the determinant.
- [Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md): cosets cut a group into non-overlapping blocks, the fact behind Step 1.
- [Connected and path-connected](../../17-Topology/02-Topological%20Spaces/07-connectedness-and-path-connectedness.md): components, and the facts that closures, products and images of connected sets stay connected.
- [Subspace, product and quotient](../../17-Topology/02-Topological%20Spaces/04-subspace-product-and-quotient-topologies.md): the product topology on $`G \times G`$ and the quotient topology on $`G/H`$.
- [Hausdorff and its ladder](../../17-Topology/02-Topological%20Spaces/05-separation-axioms-and-hausdorff.md): what it means to keep two points apart, and why it makes limits unique.
- [The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md): the 2-adic size and the 2-adic integers used as the totally disconnected example.
- [Infinite Galois theory](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/12-infinite-galois-theory-and-the-krull-topology.md): the Krull topology, an earlier totally disconnected group whose open subgroups are closed.

## Where this goes next

- [Locally compact groups](02-totally-disconnected-groups-and-hilberts-fifth-problem.md): compact open subgroups in totally disconnected groups, and when a connected group is a Lie group.
- [Structure of locally compact abelian groups](03-structure-of-locally-compact-abelian-groups.md): how ℝ, ℤ, circles and compact pieces build every compactly generated locally compact abelian group, and why every one has an open subgroup of lines times a compact group.
- [Pontryagin duality as a dictionary](04-duality-for-locally-compact-abelian-groups-and-the-solenoid.md): characters of a group, with compact groups matched to discrete ones.
- [SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md): the connected group SL(2, ℝ) moving the upper half-plane, with $`g`$ stretching its geodesic by 1.924847.
- [Cartan and Iwasawa decompositions](06-cartan-and-iwasawa-decompositions.md): the turn-times-triangle split of this card's path, made into a theorem.
- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): continuous actions of a topological group on Hilbert spaces.
- [Amenable groups](09-amenable-groups-folner-sets-and-kesten.md): which topological groups admit invariant averages.

This card sorts groups by their pieces, but leaves open what a group looks like near the identity when it is locally compact: when is a connected one a Lie group, and how are totally disconnected ones built from compact open subgroups?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Bourbaki, Nicolas. *General Topology, Chapters 1–4*. Springer, 1995. [Chapter III, Topological Groups](https://doi.org/10.1007/978-3-642-61701-0_5). Open subgroups, the identity component, and quotients by closed subgroups.
- Hewitt, Edwin, and Kenneth A. Ross. *Abstract Harmonic Analysis I*, 2nd ed. Grundlehren der mathematischen Wissenschaften, Springer, 1979. [Publisher page](https://doi.org/10.1007/978-1-4419-8638-2). Chapter Two: topological groups, their subgroups, quotients and components.
- Arhangel'skii, Alexander, and Mikhail Tkachenko. *Topological Groups and Related Structures*. Atlantis Press, 2008. [Publisher page](https://doi.org/10.2991/978-94-91216-35-0). Totally disconnected groups, and paratopological groups such as the Sorgenfrey line, where multiplication is continuous and inverse is not.
- Hall, Brian C. *Lie Groups, Lie Algebras, and Representations: An Elementary Introduction*, 2nd ed. Springer, 2015. [Publisher page](https://doi.org/10.1007/978-3-319-13467-3). Chapter 1: compactness and connectedness of matrix groups.
