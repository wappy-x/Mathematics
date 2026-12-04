# Growth of groups: count the elements of word length at most n; polynomial for Z^d and the Heisenberg group, exponential for free groups, and Gromov's theorem that polynomial growth means virtually nilpotent (stated)

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Geometric Group Theory](../README.md#s11) → Growth of groups

---

## General Overview

Stand at a crossroads in a city laid out as a perfect grid. Walk at most 5 blocks, turning wherever you like. You can reach exactly 61 crossroads. At 10 blocks you reach 221. Twice the walk gives nearly four times the places: the count grows like the square of the distance.

Now walk on a tree in which every junction has four branches and no path ever loops back. Within 10 steps you can reach 118,097 junctions. Each extra step roughly triples the count. That is exponential growth, the pattern of a chain letter.

Both pictures are groups seen as maps. The grid is the group $`\mathbb{Z}^2`$ of whole-number pairs, moved by four unit steps. The tree is the free group $`F_2`$ on two letters. Counting how many group elements a walk of at most n steps reaches, as n grows, is the **growth** of the group.

Growth turns an algebraic object into a geometric one, and its type does not depend on which steps you allow. It sorts groups into three kinds:

- **Polynomial:** the count grows like a power of n. The grid has degree 2. The discrete Heisenberg group, a group of 3 by 3 integer matrices, has degree 4, not 3.
- **Exponential:** the count grows like a fixed number to the power n. Free groups, and the modular group $`\mathrm{SL}(2, \mathbb{Z})`$ of this shelf, grow this way.
- **Intermediate:** faster than every power, slower than every exponential. Rostislav Grigorchuk found the first such group in 1984.

Gromov's theorem of 1981 says which groups grow polynomially: exactly those that are nilpotent (built from layers that each commute with the whole group, defined in The formula), up to a finite index. This card proves the counts and states that theorem.

**The growth of a group counts the elements reachable in at most n steps; its type, polynomial of some degree, exponential or in between, does not depend on the chosen steps, and polynomial growth happens exactly for groups that are nilpotent up to finite index.**

**What kind of fact this is:** a definition (growth and its type) and theorems. Proved on this card in Why it works: the type does not depend on the generators, the ball counts for $`\mathbb{Z}^2`$ and $`F_2`$, degree 4 for the Heisenberg group, and that slower-than-exponential growth makes a group amenable. Stated with a named source and not proved: the Bass–Guivarc'h formula in general, the Milnor–Wolf theorem, Gromov's polynomial growth theorem, Grigorchuk's group of intermediate growth, and Milnor's curvature theorem. All are global statements about the whole infinite group.

### The picture: ball sizes on a log scale

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Elements within n steps, log10 scale"
    x-axis "Radius n (steps)" [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
    y-axis "log10 of ball size" 0 --> 6.5
    line [0.00, 0.70, 1.11, 1.40, 1.61, 1.79, 1.93, 2.05, 2.16, 2.26, 2.34, 2.42, 2.50]
    line [0.00, 0.70, 1.23, 1.72, 2.13, 2.48, 2.77, 3.03, 3.25, 3.45, 3.63, 3.80, 3.95]
    line [0.00, 0.70, 1.23, 1.72, 2.21, 2.69, 3.16, 3.64, 4.12, 4.60, 5.07, 5.55, 6.03]
```

Orange (bottom) is the grid $`\mathbb{Z}^2`$, green (middle) the Heisenberg group, dark blue (top) the free group $`F_2`$. On a log scale exponential growth is a straight line: $`F_2`$ climbs by about 0.48 per step (5.55 to 6.03 at the end), which is $`\log_{10} 3`$. The two polynomial curves bend over. The Heisenberg group follows $`F_2`$ for three steps, then falls behind.

---

## The formula

Notation first, in words.

- A group $`G`$ is **finitely generated** when a finite set $`S`$ of its elements, the **generators**, builds every element by products. We always put each generator's inverse in $`S`$ too.
- The **word length** $`\lvert g\rvert_S`$ is the fewest generators whose product is $`g`$. It is the distance from the identity $`e`$ to $`g`$ in the **Cayley graph**: one point per element, with $`g`$ joined to $`gs`$ for each generator $`s`$ ([Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md)).
- The **ball** $`B_S(n)`$ is every element of word length at most $`n`$, and the **growth function** $`\beta_S(n)`$ is how many elements it holds.

```math
\beta_S(n) = \#\{\, g \in G : \lvert g\rvert_S \le n \,\}
```

**Read it aloud:** beta of n counts the group elements that some product of at most n generators reaches.

Two growth functions are compared up to stretching the radius. Write $`\beta \preceq \beta'`$ when some fixed whole number $`C`$ gives

```math
\beta(n) \le \beta'(Cn) \quad \text{for every } n
```

**Read it aloud:** beta is at most beta-prime once beta-prime's radius is stretched by a fixed factor C. When the comparison runs both ways the two have the same **growth type**.

The three types, and the degree formula for nilpotent groups:

```math
\beta(n) \approx n^d \ \ (\text{polynomial, degree } d), \qquad \omega = \lim_{n \to \infty} \beta(n)^{1/n} > 1 \ \ (\text{exponential}), \qquad d = \sum_{k \ge 1} k \, r_k
```

**Read it aloud:** polynomial growth means the count is a fixed power of n up to constant factors; exponential growth means the n-th root of the count tends to a number above 1; and for a nilpotent group the degree adds k times the rank of the k-th layer.

The layers are the **lower central series** $`G_1 = G`$, $`G_{k+1} = [G, G_k]`$, where $`[g, h] = g h g^{-1} h^{-1}`$ is the **commutator**. A group is **nilpotent** when some $`G_k`$ is just $`\{e\}`$ ([Conjugacy and the class equation](../../03-Algebra/08-Groups/10-conjugacy-and-the-class-equation.md) builds the same idea from the centre). The rank $`r_k`$ counts the independent infinite directions in the layer $`G_k / G_{k+1}`$. A group is **virtually** nilpotent when a subgroup of finite index is nilpotent.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`S`$, $`e`$ | the group, its generators with their inverses, its identity | $`\mathbb{Z}^2`$ with the 4 unit steps | more generators: bigger balls, same type |
| $`\lvert g\rvert_S`$ | word length: fewest generators whose product is $`g`$ | $`(3, -2)`$ in the grid: 5 | — |
| $`n`$ | the radius: most generators allowed | 10 for the grid, 12 for Heisenberg | the ball grows |
| $`B_S(n)`$, $`\beta_S(n)`$ | the ball, and how many elements it holds | $`\beta(10) = 221`$ in the grid | — |
| $`C`$ | the radius stretch between two generating sets | 2 for the grid's two sets | — |
| $`d`$ | the degree of polynomial growth | 2 for $`\mathbb{Z}^2`$, 4 for Heisenberg | faster growth |
| $`\omega`$ | the exponential rate: limit of $`\beta(n)^{1/n}`$ | 3 for $`F_2`$ with a and b; 1.618034 for $`\mathrm{SL}(2, \mathbb{Z})`$ with S and T | faster growth; 1 means not exponential |
| $`\mathbb{Z}^d`$, $`F_2`$ | whole-number points in d dimensions; the free group on a and b | the grid; the 4-branch tree | — |
| $`x, y, z`$; $`(a, b, c)`$ | Heisenberg generators and their commutator; a matrix's three entries | $`z = [x, y] = (0, 0, 1)`$ | — |
| $`G_k`$, $`r_k`$ | the k-th layer of the lower central series and its rank | Heisenberg: $`r_1 = 2`$, $`r_2 = 1`$ | each layer adds k per rank |
| $`s(n)`$, $`m`$, $`\varepsilon`$; $`q`$, $`t`$; $`\lambda`$ | in the proofs: the sphere, elements of length exactly n; a box's half-width; a small fixed positive number; a quotient and remainder; a root of a characteristic equation | $`s(14) = 3948`$ in $`\mathrm{SL}(2, \mathbb{Z})`$; λ = 3 for $`F_2`$ | — |

### When it holds

- **Finitely generated.** The rationals under addition need infinitely many generators, so no finite ball structure exists and growth is undefined.
- **"Virtually" cannot be dropped from Gromov's theorem.** The infinite dihedral group, the reflections and shifts of the integer line, has balls of $`2n + 1`$ elements, so linear growth. It is not nilpotent: its commutator chain never reaches $`e`$. It has the integers as a subgroup of index 2.
- **Type, not rate.** The type survives a change of generators; the rate $`\omega`$ does not. $`F_2`$ grows at rate 3 with generators a and b, and at rate 4 once ab is added.
- **Polynomial up to constants.** "Degree 4" means $`\beta(n)`$ sits between two constant multiples of $`n^4`$. At small radius the counts mislead: the Heisenberg ball looks like degree 3 at $`n = 4`$.

---

## Why it works

### Step 0: growth sees the group from far away

A different set of generators changes each word length, but only by a bounded factor. Each new generator is a product of at most $`C`$ old ones. So a ball of radius n in the new set sits inside a ball of radius Cn in the old set.

Stretching the radius by a fixed factor cannot turn $`n^2`$ into $`n^3`$, or $`3^n`$ into a power of n. So the **type** of growth is a property of the group, not of the chosen steps. It is the coarse, far-away shape that [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md) studies.

### Step 1: changing generators only stretches the radius

Take the grid with the four unit steps, and a second set that adds the diagonal steps $`\pm(1, 1)`$. Every old step is a new step, so old balls sit inside new balls of the same radius. Each new diagonal step is two old steps, so new balls sit inside old balls of twice the radius.

The counts obey this: at $`n = 6`$, $`85 \le 127 \le 313`$. The new set's balls are $`3n^2 + 3n + 1`$, still degree 2.

<details>
<summary>Detailed proof: the growth type does not depend on the generators</summary>

Let $`S`$ and $`T`$ be two finite generating sets. Let $`C`$ be the largest $`S`$-length of a member of $`T`$. A product of at most n members of $`T`$ is then a product of at most Cn members of $`S`$, so

$`\displaystyle B_T(n) \subseteq B_S(Cn), \qquad \beta_T(n) \le \beta_S(Cn).`$

Swap the roles with $`C'`$, the largest $`T`$-length of a member of $`S`$, to get $`\beta_S(n) \le \beta_T(C'n)`$. Both comparisons hold, so the types agree.

If $`\beta_S(n) \approx n^d`$, then $`\beta_T(n) \le \beta_S(Cn) \approx C^d n^d`$: the same degree. If $`\beta_S`$ grows at rate $`\omega_S > 1`$, then $`\omega_S \le \omega_T^{C'}`$, so $`\omega_T > 1`$ as well. The rate itself can change.

</details>

### Step 2: the grid grows like $`n^2`$

In the grid, the word length of $`(x, y)`$ is $`\lvert x\rvert + \lvert y\rvert`$: each step changes one coordinate by 1. The ball is a diamond.

Count it by distance. The origin is one point. At distance $`k \ge 1`$ there are $`4k`$ points. So

```math
\beta(n) = 1 + 4(1 + 2 + \dots + n) = 2n^2 + 2n + 1
```

**Read it aloud:** one point, plus four times the sum of the first n whole numbers. At $`n = 10`$ it is 221.

In $`\mathbb{Z}^d`$ the ball sits inside the cube with every coordinate between $`-n`$ and $`n`$, and holds the cube with every coordinate between $`-n/d`$ and $`n/d`$. Both cubes hold a constant times $`n^d`$ points, so $`\mathbb{Z}^d`$ has degree $`d`$.

### Step 3: the free group grows like $`3^n`$

An element of $`F_2`$ is a **reduced word**: letters a, b and their inverses A, B, with no letter beside its own inverse. The first letter has 4 choices. Every later letter has 3, since it may not undo the one before. So $`s(n) = 4 \cdot 3^{n-1}`$ words have length exactly n, and

```math
\beta(n) = 1 + 4(1 + 3 + \dots + 3^{n-1}) = 2 \cdot 3^n - 1
```

**Read it aloud:** one empty word plus four times a geometric sum, which totals two times three to the n, minus one. At $`n = 10`$ it is 118,097.

The counts obey $`\beta(n) = 4\beta(n-1) - 3\beta(n-2)`$. Its characteristic equation $`\lambda^2 = 4\lambda - 3`$ has roots 3 and 1 ([The characteristic equation](../../04-Combinatorics%20and%20graphs/05-Recurrences/04-characteristic-equation-and-binet.md), which calls a root r; here r is kept for the ranks of Step 4). The root 3 is the rate $`\omega`$; the root 1 is the constant $`-1`$.

The code does not trust the word picture. It counts distinct 2 by 2 integer matrices built from $`a`$ = `[[1, 2], [0, 1]]` and $`b`$ = `[[1, 0], [2, 1]]`. These two generate a free group, by the ping-pong argument of [Van Kampen's theorem](../../17-Topology/04-Homotopy/06-van-kampens-theorem.md). The matrix count agrees with $`2 \cdot 3^n - 1`$ at every radius up to 12.

For any group, $`\beta(m + n) \le \beta(m)\beta(n)`$: a word of length $`m + n`$ splits into one of length m and one of length n. This makes $`\log \beta`$ subadditive, so the limit $`\omega`$ in The formula always exists (Fekete's lemma). The group has exponential growth exactly when $`\omega > 1`$.

### Step 4: the Heisenberg group grows like $`n^4`$

The **discrete Heisenberg group** is the set of integer matrices `[[1, a, c], [0, 1, b], [0, 0, 1]]`. Write one as $`(a, b, c)`$. From here on a, b, c are entries, not the free generators of Step 3. Multiplying two of them gives

```math
(a, b, c)\,(a', b', c') = (a + a',\ b + b',\ c + c' + a b')
```

**Read it aloud:** the a's add, the b's add, and the corner adds plus a times b-prime. The same group, mod 3, is the clock-and-shift group of [The Heisenberg group and Stone-von Neumann](../10-Lie%20and%20Topological%20Groups%20in%20Depth/11-heisenberg-group-and-stone-von-neumann.md).

Take generators $`x = (1, 0, 0)`$ and $`y = (0, 1, 0)`$, no longer the grid coordinates of Step 2. Their commutator is $`z = [x, y] = (0, 0, 1)`$, and $`z`$ commutes with everything. Three coordinates suggest degree 3. The corner $`c`$ breaks that guess, because it grows quadratically.

**Upper box.** Right-multiplying by $`x^{\pm 1}`$ changes a by 1. Right-multiplying by $`y^{\pm 1}`$ changes b by 1 and c by the current a. A word with k x-letters and $`n - k`$ y-letters gives $`\lvert c\rvert \le k(n - k) \le n^2/4`$. So the ball of radius n lies in the box $`\lvert a\rvert, \lvert b\rvert \le n`$, $`\lvert c\rvert \le n^2/4`$. The full box with $`\lvert c\rvert \le n^2`$ holds $`(2n + 1)^2 (2n^2 + 1)`$ matrices, about $`8n^4`$.

**Lower box.** The commutator of $`x^k`$ and $`y^k`$ is $`z^{k^2}`$, a word of only $`4k`$ letters. So $`z^9`$ needs 12 letters, not 9 copies of the 4-letter $`z`$. Cheap corners fill a box of the same shape a fixed factor smaller. The code finds the exact factor: every matrix with $`\lvert a\rvert, \lvert b\rvert \le m`$ and $`\lvert c\rvert \le m^2`$, where $`m = \lfloor n/4 \rfloor`$, lies in the ball of radius n.

At $`n = 12`$ the sandwich reads $`931 \le 8871 \le 180625`$. Both boxes hold a constant times $`n^4`$ matrices, so the ball does too.

<details>
<summary>Detailed proof: a box of half-width m lies in the ball of radius 10m</summary>

Take $`m \ge 1`$ and $`(a, b, c)`$ with $`\lvert a\rvert, \lvert b\rvert \le m`$ and $`\lvert c\rvert \le m^2`$. First $`x^a y^b = (a, b, ab)`$, at most 2m letters. It remains to reach $`z^{c'}`$ with $`c' = c - ab`$, so $`\lvert c'\rvert \le 2m^2`$; take $`c' \ge 0`$, the other sign being alike.

Divide: $`c' = qm + t`$ with $`0 \le q \le 2m`$ and $`0 \le t < m`$. Since $`z`$ is central, $`[x^q, y^m] = z^{qm}`$, a word of $`2q + 2m \le 6m`$ letters, and $`[x^t, y] = z^t`$, a word of $`2t + 2 \le 2m`$ letters. In total

$`\displaystyle \lvert (a, b, c)\rvert \le 2m + 6m + 2m = 10m.`$

So $`\beta(10m) \ge (2m + 1)^2 (2m^2 + 1)`$, a constant times $`m^4`$. With the upper box, $`\beta(n)`$ lies between two constant multiples of $`n^4`$. The search finds that a quarter of the radius is enough for every n up to 12.

</details>

**The Bass–Guivarc'h count.** The lower central series reads the degree off the algebra. The first layer $`G/G_2`$ is the pairs $`(a, b)`$: rank $`r_1 = 2`$. The second layer $`G_2`$ is the powers of $`z`$: rank $`r_2 = 1`$. Then $`G_3 = \{e\}`$, since $`z`$ is central. The code finds the same ranks, 2, 1 and 0, from the commutators of the 17 elements within 2 steps. So

```math
d = 1 \times 2 + 2 \times 1 = 4
```

**Read it aloud:** two directions of weight one, plus one direction of weight two, make degree four. A layer-k direction counts k times because its elements of size N cost only about $`N^{1/k}`$ letters, as $`z^{k^2}`$ cost 4k.

This is the group version of the Heisenberg algebra in [Engel's and Lie's theorems](../09-Lie%20and%20Nonassociative%20Algebras/01-engel-and-lie-theorems.md), whose bracket chain has dimensions 3, 1, 0: two directions in the first layer, one in the second. A third road agrees: the doubling exponent $`\log_2(\beta(12)/\beta(6)) = 3.902993`$, heading to 4.

### Step 5: the theorems that classify growth

These are stated with their sources, not proved here.

- **Bass–Guivarc'h (1972–73).** Every finitely generated nilpotent group has polynomial growth of degree $`d = \sum_k k\,r_k`$ (Bass 1972; Yves Guivarc'h proved it independently).
- **Milnor–Wolf (1968).** A finitely generated solvable group either is virtually nilpotent, with polynomial growth, or has exponential growth (Milnor; Wolf). The Baumslag–Solitar group BS(1, 2) of [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md) is solvable and grows exponentially.
- **Gromov (1981).** A finitely generated group has polynomial growth exactly when it is virtually nilpotent. The hard direction builds a limit space by rescaling the Cayley graph, and finds a Lie group acting on it.
- **Grigorchuk (1984).** A group of intermediate growth exists. Grigorchuk's 1984 bounds put its ball sizes between $`e^{\sqrt{n}}`$ and $`e^{n^{0.990839}}`$, the upper exponent being $`\log 31 / \log 32`$. In 2020 Anna Erschler and Tianyi Zheng proved that the true exponent is 0.767429, to six places. It acts on the infinite binary tree. Whether some group grows faster than every power but slower than $`e^{\sqrt{n}}`$ is open as of 2026-11-30.
- **Milnor's curvature theorem (1968).** If a compact Riemannian manifold has every sectional curvature negative, its fundamental group (the loops in it, as a group) has exponential growth. The reason: the group acts on the universal cover, where balls grow like those of the hyperbolic plane, of area $`2\pi(\cosh r - 1)`$ ([Sphere, plane and hyperbolic space](../05-Riemannian%20Geometry/05-model-spaces-of-constant-curvature.md)). With Ricci curvature at least 0 instead, [Bishop-Gromov](../05-Riemannian%20Geometry/14-bishop-gromov-volume-comparison.md) caps ball volume by $`r^n`$, so every finitely generated subgroup has polynomial growth of degree at most the dimension.

### Step 6: slower than exponential growth makes a group amenable

A group is **amenable** when it has an invariant average, equivalently finite **Følner sets**: sets whose edge is tiny next to their size ([Amenable groups](../10-Lie%20and%20Topological%20Groups%20in%20Depth/09-amenable-groups-folner-sets-and-kesten.md)). The edge of a ball is its outer sphere, of size $`\beta(n+1) - \beta(n)`$.

Suppose the ratio $`\beta(n+1)/\beta(n)`$ stayed above $`1 + \varepsilon`$ for every large n, with $`\varepsilon`$ a fixed positive number. Then $`\beta(n)`$ would grow at least like $`(1 + \varepsilon)^n`$: exponential. So a group that is not exponential has radii where the sphere is a vanishing fraction of the ball. Those balls are Følner sets, and the group is amenable.

At radius 12 the sphere $`s(12)`$ is 0.153355 of the ball $`\beta(12)`$ in the grid and 0.291963 in the Heisenberg group, both falling like a constant over n. In $`F_2`$ it is 0.666667 and stays there.

### Step 7: with generators S and T, the modular group grows at the golden ratio

The shelf's house group $`\mathrm{SL}(2, \mathbb{Z})`$ is the 2 by 2 integer matrices of determinant 1. It is generated by the matrices S = `[[0, -1], [1, 0]]` and T = `[[1, 1], [0, 1]]`; here S names one matrix, not a generating set. The code counts its balls by multiplying matrices.

The sphere sizes run 4, 11, 20, 32, 52, 84, 136, … From radius 5 on, each is the sum of the two before: the Fibonacci rule. Its characteristic equation $`\lambda^2 = \lambda + 1`$ gives the rate $`\omega = 1.618034`$, the golden ratio. The code finds $`s(14)/s(13) = 3948/2440 = 1.618033`$. That rate belongs to S and T: [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md) counts the same group's normal-form letters and finds a different rate. The rate changes; the exponential type does not.

Exponential growth was forced. The free matrices a and b of Step 3 generate a subgroup of index 12 in $`\mathrm{SL}(2, \mathbb{Z})`$, and a subgroup of finite index has the same growth type. So $`\mathrm{SL}(2, \mathbb{Z})`$ is not virtually nilpotent. It is not amenable either, but for a different reason: it contains $`F_2`$. Exponential growth alone does not rule out amenability, as the solvable, hence amenable, group BS(1, 2) shows.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| grid ball, radius 10 | 2 × 100 + 2 × 10 + 1 | 221 |
| grid, second generators, radius 6 | 85 ≤ 3 × 36 + 18 + 1 ≤ 313 | 127 |
| free group ball, radius 10 | 2 × 59,049 − 1 | 118,097 |
| free group with ab added, radius 8 | $`2^{17} - 1`$, ratio to radius 7 | 131,071; rate 4 |
| Heisenberg upper box, radius 12 | 25 × 25 × 289; largest corner 144/4 | 180,625; 36 |
| Heisenberg lower box, m = 3 | 7 × 7 × 19 | 931 |
| Heisenberg ball, radius 12, by search | between the boxes | 8,871 |
| doubling exponent | $`\log_2(8871/593)`$ | 3.902993 |
| Bass–Guivarc'h | 1 × 2 + 2 × 1 | **degree 4** |
| $`\mathrm{SL}(2, \mathbb{Z})`$ sphere ratio | 3,948 / 2,440 | **1.618033, rate 1.618034** |

Doubling the radius multiplies the Heisenberg ball by nearly $`2^4 = 16`$. At radius 12 it holds 8,871 elements: far more than the grid's 313, far fewer than the free group's 1,062,881.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Counting words, not elements, in the grid | 1,398,101 words of length ≤ 10, for 221 elements | Many words name one element; words always grow exponentially |
| Degree read off the number of generators | Heisenberg: 2 generators, degree 4 | The commutator layer counts twice |
| Degree read off a small radius | Heisenberg $`\log_2(\beta(4)/\beta(2)) = 2.989353`$ | Lower-order terms dominate early; 3.902993 at radius 12 |
| Gromov without "virtually" | infinite dihedral group: balls $`2n + 1`$, commutators shift by −2, 4, −8, 16 | Polynomial growth but not nilpotent; its index-2 subgroup is |

The code prints all four.

---

## Code, from first principles, and it actually runs

Every ball is counted by breadth-first search: start at the identity, multiply by one generator at a time, and keep each element the first time it appears. Elements are stored as integer pairs, matrices or triples, never as words, so the search cannot mistake two names for two elements. Three roads meet each count: the search, a closed formula or lattice count, and a recurrence or a box sandwich. The Heisenberg degree is reached three ways: the boxes, the doubling exponent and the Bass–Guivarc'h layers, whose ranks come from commutators in the ball of radius 2.

### Python

```python
# Growth of groups -- the check behind the card.  Standard library only.
# Every ball is counted by breadth-first search on the Cayley graph: start at the
# identity, multiply on one generator at a time, keep each element the first time
# it appears.  The counts are then met by formulas, boxes and recurrences.
import math

def balls(gens, mul, e, N):              # sizes of the balls of radius 0..N, and word lengths
    length, front, sizes = {e: 0}, [e], [1]
    for n in range(1, N + 1):
        new = []
        for g in front:
            for s in gens:
                h = mul(g, s)
                if h not in length:
                    length[h] = n
                    new.append(h)
        front = new
        sizes.append(sizes[-1] + len(new))
    return sizes, length

def add(p, q): return (p[0] + q[0], p[1] + q[1])
def mat(p, q):                           # 2-by-2 integer matrices, stored row by row
    return (p[0] * q[0] + p[1] * q[2], p[0] * q[1] + p[1] * q[3],
            p[2] * q[0] + p[3] * q[2], p[2] * q[1] + p[3] * q[3])
def heis(p, q):                          # [[1,a,c],[0,1,b],[0,0,1]] stored as (a, b, c)
    return (p[0] + q[0], p[1] + q[1], p[2] + q[2] + p[0] * q[1])
def hinv(p): return (-p[0], -p[1], -p[2] + p[0] * p[1])
def comm(g, h, mul, inv): return mul(mul(g, h), mul(inv(g), inv(h)))
def dih(p, q): return (p[0] * q[0], p[0] * q[1] + p[1])   # x -> sign*x + shift
def dinv(p): return (p[0], -p[0] * p[1])
def show(v): return ", ".join(str(x) for x in v)
def yn(c): return "yes" if c else "no"
def rank(vs):                            # rank of integer vectors (a, b, c), by exact elimination
    rows, r = [list(v) for v in vs if any(v)], 0
    for j in range(3):
        piv = next((i for i in range(r, len(rows)) if rows[i][j]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        rows = rows[:r + 1] + [[x * rows[r][j] - y * row[j] for x, y in zip(row, rows[r])] for row in rows[r + 1:]]
        r += 1
    return r

I2 = (1, 0, 0, 1)
z2, _ = balls([(1, 0), (-1, 0), (0, 1), (0, -1)], add, (0, 0), 12)
hexa, _ = balls([(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)], add, (0, 0), 12)
diamond = [sum(1 for x in range(-n, n + 1) for y in range(-n, n + 1) if abs(x) + abs(y) <= n)
           for n in range(13)]
f2, _ = balls([(1, 2, 0, 1), (1, -2, 0, 1), (1, 0, 2, 1), (1, 0, -2, 1)], mat, I2, 12)
ab = mat((1, 2, 0, 1), (1, 0, 2, 1))
f2x, _ = balls([(1, 2, 0, 1), (1, -2, 0, 1), (1, 0, 2, 1), (1, 0, -2, 1), ab, (ab[3], -ab[1], -ab[2], ab[0])],
               mat, I2, 8)
hz, hlen = balls([(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)], heis, (0, 0, 0), 12)
sl, _ = balls([(0, -1, 1, 0), (0, 1, -1, 0), (1, 1, 0, 1), (1, -1, 0, 1)], mat, I2, 14)
dinf, _ = balls([(-1, 0), (-1, 1)], dih, (1, 0), 12)

print("Z2, steps (+-1,0),(0,+-1), balls n = 0..12: " + show(z2))
print(f"  formula 2n^2+2n+1: {yn(z2 == [2*n*n + 2*n + 1 for n in range(13)])}; "
      f"points with |x|+|y| <= n: {yn(z2 == diamond)}")
print("Z2, add the steps +-(1,1), balls n = 0..12: " + show(hexa))
sand = all(z2[n] <= hexa[n] and (n > 6 or hexa[n] <= z2[2 * n]) for n in range(13))
print(f"  formula 3n^2+3n+1: {yn(hexa == [3*n*n + 3*n + 1 for n in range(13)])}; "
      f"old(n) <= new(n) <= old(2n): {yn(sand)}, at n = 6: {z2[6]} <= {hexa[6]} <= {z2[12]}")
print("F2 as the matrices [[1,2],[0,1]], [[1,0],[2,1]], balls n = 0..12: " + show(f2))
print(f"  formula 2*3^n-1: {yn(f2 == [2 * 3**n - 1 for n in range(13)])}; "
      f"recurrence b(n) = 4b(n-1) - 3b(n-2), roots 3 and 1: "
      f"{yn(all(f2[n] == 4 * f2[n-1] - 3 * f2[n-2] for n in range(2, 13)))}")
print("F2, add the letter ab, balls n = 0..8: " + show(f2x))
print(f"  ratio b(8)/b(7) {f2x[8] / f2x[7]:.6f} (rate 4, was 3); formula 2^(2n+1)-1: "
      f"{yn(f2x == [2 ** (2*n + 1) - 1 for n in range(9)])}")
print("Heisenberg group, generators x, y, balls n = 0..12: " + show(hz))
inbox = lambda p, m, cmax: abs(p[0]) <= m and abs(p[1]) <= m and abs(p[2]) <= cmax
upper = all(inbox(p, l, l * l // 4) for p, l in hlen.items())
lower = all(hlen.get((a, b, c), 99) <= n for n in range(13) for m in [n // 4]
            for a in range(-m, m + 1) for b in range(-m, m + 1) for c in range(-m * m, m * m + 1))
box = lambda m: (2 * m + 1) ** 2 * (2 * m * m + 1)
print(f"  ball n inside the box |a|,|b| <= n, |c| <= n^2/4: {yn(upper)}; "
      f"box m = floor(n/4), |c| <= m^2, inside ball n: {yn(lower)}")
print(f"  n = 12: box(3) {box(3)} <= ball {hz[12]} <= box(12) {box(12)}; "
      f"largest |c| in the ball {max(abs(p[2]) for p in hlen)}")
print("  word length of z^1, z^4, z^9 (z = [x, y]): " + show(hlen[(0, 0, k)] for k in [1, 4, 9]))
x, y = (1, 0, 0), (0, 1, 0)
z = comm(x, y, heis, hinv)
ball2 = [p for p, l in hlen.items() if l <= 2]                    # the layers, from commutators in the ball
lay2 = {comm(g, h, heis, hinv) for g in ball2 for h in ball2}       # generators of G_2 = [G, G]
lay3 = {comm(g, h, heis, hinv) for g in ball2 for h in lay2}        # generators of G_3 = [G, G_2]
r2, r3 = rank(lay2), rank(lay3)
r1 = rank(list(lay2) + ball2) - r2                                  # rank of G / G_2
deg = 1 * r1 + 2 * r2
print(f"  [x, y] = {z}; [x, z] = {comm(x, z, heis, hinv)}; [y, z] = {comm(y, z, heis, hinv)}")
print(f"  layer ranks from commutators in the ball of radius 2: r1 = {r1}, r2 = {r2}, r3 = {r3}")
print(f"  Bass-Guivarc'h: 1 x {r1} + 2 x {r2} = {deg}")
print("doubling exponent log2(b(n)/b(n/2)):   n = 4     n = 8    n = 12")
for name, b in [("Z2", z2), ("Heisenberg", hz), ("F2", f2)]:
    print(f"  {name:<12}" + "".join(f"{math.log2(b[n] / b[n // 2]):10.6f}" for n in [4, 8, 12]))
sph = [sl[n] - sl[n - 1] for n in range(1, 15)]
print("SL(2,Z), generators S, T and inverses, balls n = 0..14: " + show(sl))
print("  spheres n = 1..14: " + show(sph))
fib = all(sph[k] == sph[k - 1] + sph[k - 2] for k in range(4, 14))
print(f"  each sphere from n = 5 is the sum of the two before: {yn(fib)}; "
      f"s(14)/s(13) = {sph[13] / sph[12]:.6f}, golden ratio {(1 + 5 ** 0.5) / 2:.6f}")
print("sphere over ball at the last radius, a Folner test: "
      f"Z2 {(z2[12] - z2[11]) / z2[12]:.6f}, Heisenberg {(hz[12] - hz[11]) / hz[12]:.6f}, "
      f"F2 {(f2[12] - f2[11]) / f2[12]:.6f}")
print("chart, log10 of ball size n = 0..12")
for name, b in [("Z2", z2), ("Heisenberg", hz), ("F2", f2)]:
    print(f"  {name:<12}" + ", ".join(f"{math.log10(v):.2f}" for v in b))
s, t = (-1, 0), (-1, 1)                  # two reflections of the line: x -> -x, x -> 1 - x
chain, g = [], t
for _ in range(4):
    g = comm(s, g, dih, dinv)
    chain.append(g[1])
print("infinite dihedral group, balls n = 0..12: " + show(dinf))
print(f"  formula 2n+1: {yn(dinf == [2*n + 1 for n in range(13)])}; [s,t], [s,[s,t]], ... "
      f"shift by {show(chain)}: never the identity")
print(f"mistake: words of length <= 10 in Z2 {(4 ** 11 - 1) // 3}, elements {z2[10]}")
print(f"mistake: generators of the Heisenberg group {r1}, its degree {deg}")
lo, hi = 2.0, 3.0                        # X0: the root of X^3 - X^2 - 2X - 4 between 2 and 3, by bisection
for _ in range(60):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if mid * mid * mid - mid * mid - 2 * mid - 4 < 0 else (lo, mid)
alpha = math.log(2) / math.log(lo)
print(f"Grigorchuk's upper exponent log 31 / log 32 = {math.log(31) / math.log(32):.6f}; "
      f"exponent proved in 2020, log 2 / log X0 with X0^3 - X0^2 - 2 X0 - 4 = 0: {alpha:.6f}")
assert z2 == diamond and z2 == [2*n*n + 2*n + 1 for n in range(13)]  # search = lattice count
assert sand and hexa == [3*n*n + 3*n + 1 for n in range(13)]          # change of generators
assert f2 == [2 * 3**n - 1 for n in range(13)]                       # matrices = reduced words
assert upper and lower and hz[12] > box(3) and hz[12] < box(12)       # the box sandwich
assert z == (0, 0, 1) and comm(x, z, heis, hinv) == comm(y, z, heis, hinv) == (0, 0, 0)
assert (r1, r2, r3) == (2, 1, 0)                                     # two layers, ranks 2 and 1
assert abs(math.log2(hz[12] / hz[6]) - deg) < 0.15                   # degree 4, two ways
assert fib and abs(sph[13] / sph[12] - (1 + 5 ** 0.5) / 2) < 1e-5    # SL(2,Z) grows like phi^n
assert dinf == [2*n + 1 for n in range(13)] and all(c != 0 for c in chain)
assert abs(alpha - 0.7674) < 1e-4                                    # the value stated in the 2020 paper
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z2, steps (+-1,0),(0,+-1), balls n = 0..12: 1, 5, 13, 25, 41, 61, 85, 113, 145, 181, 221, 265, 313
  formula 2n^2+2n+1: yes; points with |x|+|y| <= n: yes
Z2, add the steps +-(1,1), balls n = 0..12: 1, 7, 19, 37, 61, 91, 127, 169, 217, 271, 331, 397, 469
  formula 3n^2+3n+1: yes; old(n) <= new(n) <= old(2n): yes, at n = 6: 85 <= 127 <= 313
F2 as the matrices [[1,2],[0,1]], [[1,0],[2,1]], balls n = 0..12: 1, 5, 17, 53, 161, 485, 1457, 4373, 13121, 39365, 118097, 354293, 1062881
  formula 2*3^n-1: yes; recurrence b(n) = 4b(n-1) - 3b(n-2), roots 3 and 1: yes
F2, add the letter ab, balls n = 0..8: 1, 7, 31, 127, 511, 2047, 8191, 32767, 131071
  ratio b(8)/b(7) 4.000092 (rate 4, was 3); formula 2^(2n+1)-1: yes
Heisenberg group, generators x, y, balls n = 0..12: 1, 5, 17, 53, 135, 299, 593, 1069, 1793, 2845, 4309, 6281, 8871
  ball n inside the box |a|,|b| <= n, |c| <= n^2/4: yes; box m = floor(n/4), |c| <= m^2, inside ball n: yes
  n = 12: box(3) 931 <= ball 8871 <= box(12) 180625; largest |c| in the ball 36
  word length of z^1, z^4, z^9 (z = [x, y]): 4, 8, 12
  [x, y] = (0, 0, 1); [x, z] = (0, 0, 0); [y, z] = (0, 0, 0)
  layer ranks from commutators in the ball of radius 2: r1 = 2, r2 = 1, r3 = 0
  Bass-Guivarc'h: 1 x 2 + 2 x 1 = 4
doubling exponent log2(b(n)/b(n/2)):   n = 4     n = 8    n = 12
  Z2            1.657112  1.822357  1.880628
  Heisenberg    2.989353  3.731344  3.902993
  F2            3.243454  6.348673  9.510763
SL(2,Z), generators S, T and inverses, balls n = 0..14: 1, 5, 16, 36, 68, 120, 204, 340, 560, 916, 1492, 2424, 3932, 6372, 10320
  spheres n = 1..14: 4, 11, 20, 32, 52, 84, 136, 220, 356, 576, 932, 1508, 2440, 3948
  each sphere from n = 5 is the sum of the two before: yes; s(14)/s(13) = 1.618033, golden ratio 1.618034
sphere over ball at the last radius, a Folner test: Z2 0.153355, Heisenberg 0.291963, F2 0.666667
chart, log10 of ball size n = 0..12
  Z2          0.00, 0.70, 1.11, 1.40, 1.61, 1.79, 1.93, 2.05, 2.16, 2.26, 2.34, 2.42, 2.50
  Heisenberg  0.00, 0.70, 1.23, 1.72, 2.13, 2.48, 2.77, 3.03, 3.25, 3.45, 3.63, 3.80, 3.95
  F2          0.00, 0.70, 1.23, 1.72, 2.21, 2.69, 3.16, 3.64, 4.12, 4.60, 5.07, 5.55, 6.03
infinite dihedral group, balls n = 0..12: 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25
  formula 2n+1: yes; [s,t], [s,[s,t]], ... shift by -2, 4, -8, 16: never the identity
mistake: words of length <= 10 in Z2 1398101, elements 221
mistake: generators of the Heisenberg group 2, its degree 4
Grigorchuk's upper exponent log 31 / log 32 = 0.990839; exponent proved in 2020, log 2 / log X0 with X0^3 - X0^2 - 2 X0 - 4 = 0: 0.767429
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Growth of groups -- the same check as the Python, in Rust.  No crates.
// Every ball is counted by breadth-first search on the Cayley graph: start at the
// identity, multiply on one generator at a time, keep each element the first time
// it appears.  The counts are then met by formulas, boxes and recurrences.
use std::collections::HashMap;
use std::hash::Hash;

fn balls<T: Copy + Eq + Hash>(gens: &[T], mul: fn(T, T) -> T, e: T, big_n: usize)
    -> (Vec<i64>, HashMap<T, usize>) {   // sizes of the balls of radius 0..N, and word lengths
    let mut length: HashMap<T, usize> = HashMap::new();
    length.insert(e, 0);
    let (mut front, mut sizes) = (vec![e], vec![1i64]);
    for n in 1..=big_n {
        let mut new = Vec::new();
        for &g in &front {
            for &s in gens {
                let h = mul(g, s);
                if !length.contains_key(&h) { length.insert(h, n); new.push(h); }
            }
        }
        sizes.push(sizes[n - 1] + new.len() as i64);
        front = new;
    }
    (sizes, length)
}

type M2 = (i64, i64, i64, i64);           // 2-by-2 integer matrices, stored row by row
type H3 = (i64, i64, i64);                // [[1,a,c],[0,1,b],[0,0,1]] stored as (a, b, c)
fn add(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 + q.0, p.1 + q.1) }
fn mat(p: M2, q: M2) -> M2 {
    (p.0 * q.0 + p.1 * q.2, p.0 * q.1 + p.1 * q.3, p.2 * q.0 + p.3 * q.2, p.2 * q.1 + p.3 * q.3)
}
fn heis(p: H3, q: H3) -> H3 { (p.0 + q.0, p.1 + q.1, p.2 + q.2 + p.0 * q.1) }
fn hinv(p: H3) -> H3 { (-p.0, -p.1, -p.2 + p.0 * p.1) }
fn hcomm(g: H3, h: H3) -> H3 { heis(heis(g, h), heis(hinv(g), hinv(h))) }
fn dih(p: (i64, i64), q: (i64, i64)) -> (i64, i64) { (p.0 * q.0, p.0 * q.1 + p.1) } // x -> sign*x + shift
fn dinv(p: (i64, i64)) -> (i64, i64) { (p.0, -p.0 * p.1) }
fn dcomm(g: (i64, i64), h: (i64, i64)) -> (i64, i64) { dih(dih(g, h), dih(dinv(g), dinv(h))) }
fn show<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn boxsize(m: i64) -> i64 { (2 * m + 1) * (2 * m + 1) * (2 * m * m + 1) }
fn rank(vs: &[H3]) -> usize {            // rank of integer vectors (a, b, c), by exact elimination
    let mut rows: Vec<[i64; 3]> = vs.iter().map(|v| [v.0, v.1, v.2]).filter(|v| v.iter().any(|&x| x != 0)).collect();
    let mut r = 0;
    for j in 0..3 {
        if let Some(p) = (r..rows.len()).find(|&i| rows[i][j] != 0) {
            rows.swap(r, p);
            let piv = rows[r];
            for i in r + 1..rows.len() { let f = rows[i][j]; for k in 0..3 { rows[i][k] = rows[i][k] * piv[j] - piv[k] * f; } }
            r += 1;
        }
    }
    r
}

fn main() {
    let i2: M2 = (1, 0, 0, 1);
    let (z2, _) = balls(&[(1, 0), (-1, 0), (0, 1), (0, -1)], add, (0, 0), 12);
    let (hexa, _) = balls(&[(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)], add, (0, 0), 12);
    let diamond: Vec<i64> = (0..13i64).map(|n| (-n..=n).map(|x: i64| (-n..=n)
        .filter(|y: &i64| x.abs() + y.abs() <= n).count() as i64).sum()).collect();
    let fg: [M2; 4] = [(1, 2, 0, 1), (1, -2, 0, 1), (1, 0, 2, 1), (1, 0, -2, 1)];
    let (f2, _) = balls(&fg, mat, i2, 12);
    let ab = mat(fg[0], fg[2]);
    let (f2x, _) = balls(&[fg[0], fg[1], fg[2], fg[3], ab, (ab.3, -ab.1, -ab.2, ab.0)], mat, i2, 8);
    let (hz, hlen) = balls(&[(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)], heis, (0, 0, 0), 12);
    let (sl, _) = balls(&[(0, -1, 1, 0), (0, 1, -1, 0), (1, 1, 0, 1), (1, -1, 0, 1)], mat, i2, 14);
    let (dinf, _) = balls(&[(-1, 0), (-1, 1)], dih, (1, 0), 12);
    let form = |f: &dyn Fn(i64) -> i64, k: i64| (0..k).map(|n| f(n)).collect::<Vec<i64>>();

    println!("Z2, steps (+-1,0),(0,+-1), balls n = 0..12: {}", show(&z2));
    let z2f = form(&|n| 2 * n * n + 2 * n + 1, 13);
    println!("  formula 2n^2+2n+1: {}; points with |x|+|y| <= n: {}", yn(z2 == z2f), yn(z2 == diamond));
    println!("Z2, add the steps +-(1,1), balls n = 0..12: {}", show(&hexa));
    let sand = (0..13).all(|n| z2[n] <= hexa[n] && (n > 6 || hexa[n] <= z2[2 * n]));
    let hexf = form(&|n| 3 * n * n + 3 * n + 1, 13);
    println!("  formula 3n^2+3n+1: {}; old(n) <= new(n) <= old(2n): {}, at n = 6: {} <= {} <= {}",
             yn(hexa == hexf), yn(sand), z2[6], hexa[6], z2[12]);
    println!("F2 as the matrices [[1,2],[0,1]], [[1,0],[2,1]], balls n = 0..12: {}", show(&f2));
    let f2f = form(&|n| 2 * 3i64.pow(n as u32) - 1, 13);
    let rec = (2..13).all(|n| f2[n] == 4 * f2[n - 1] - 3 * f2[n - 2]);
    println!("  formula 2*3^n-1: {}; recurrence b(n) = 4b(n-1) - 3b(n-2), roots 3 and 1: {}", yn(f2 == f2f), yn(rec));
    println!("F2, add the letter ab, balls n = 0..8: {}", show(&f2x));
    let f2xf = form(&|n| 2i64.pow(2 * n as u32 + 1) - 1, 9);
    println!("  ratio b(8)/b(7) {:.6} (rate 4, was 3); formula 2^(2n+1)-1: {}",
             f2x[8] as f64 / f2x[7] as f64, yn(f2x == f2xf));
    println!("Heisenberg group, generators x, y, balls n = 0..12: {}", show(&hz));
    let upper = hlen.iter().all(|(p, &l)| { let l = l as i64;
        p.0.abs() <= l && p.1.abs() <= l && p.2.abs() <= l * l / 4 });
    let mut lower = true;
    for n in 0..13usize {
        let m = (n / 4) as i64;
        for a in -m..=m { for b in -m..=m { for c in -m * m..=m * m {
            if *hlen.get(&(a, b, c)).unwrap_or(&99) > n { lower = false; }
        } } }
    }
    println!("  ball n inside the box |a|,|b| <= n, |c| <= n^2/4: {}; box m = floor(n/4), |c| <= m^2, inside ball n: {}",
             yn(upper), yn(lower));
    let cmax = hlen.keys().map(|p| p.2.abs()).max().unwrap();
    println!("  n = 12: box(3) {} <= ball {} <= box(12) {}; largest |c| in the ball {}", boxsize(3), hz[12], boxsize(12), cmax);
    let zl: Vec<usize> = [1, 4, 9].iter().map(|&k| hlen[&(0, 0, k)]).collect();
    println!("  word length of z^1, z^4, z^9 (z = [x, y]): {}", show(&zl));
    let (x, y): (H3, H3) = ((1, 0, 0), (0, 1, 0));
    let z = hcomm(x, y);
    let ball2: Vec<H3> = hlen.iter().filter(|(_, &l)| l <= 2).map(|(p, _)| *p).collect(); // the layers, from commutators in the ball
    let mut lay2: Vec<H3> = ball2.iter().flat_map(|&g| ball2.iter().map(move |&h| hcomm(g, h))).collect(); // generators of G_2 = [G, G]
    lay2.sort(); lay2.dedup();
    let lay3: Vec<H3> = ball2.iter().flat_map(|&g| lay2.iter().map(move |&h| hcomm(g, h))).collect(); // generators of G_3 = [G, G_2]
    let (r2, r3) = (rank(&lay2), rank(&lay3));
    let r1 = rank(&[lay2.clone(), ball2.clone()].concat()) - r2; // rank of G / G_2
    let deg = 1 * r1 + 2 * r2;
    println!("  [x, y] = {:?}; [x, z] = {:?}; [y, z] = {:?}", z, hcomm(x, z), hcomm(y, z));
    println!("  layer ranks from commutators in the ball of radius 2: r1 = {}, r2 = {}, r3 = {}", r1, r2, r3);
    println!("  Bass-Guivarc'h: 1 x {} + 2 x {} = {}", r1, r2, deg);
    println!("doubling exponent log2(b(n)/b(n/2)):   n = 4     n = 8    n = 12");
    for (name, b) in [("Z2", &z2), ("Heisenberg", &hz), ("F2", &f2)] {
        let row: String = [4, 8, 12].iter().map(|&n| format!("{:10.6}", (b[n] as f64 / b[n / 2] as f64).log2())).collect();
        println!("  {:<12}{}", name, row);
    }
    let sph: Vec<i64> = (1..15).map(|n| sl[n] - sl[n - 1]).collect();
    println!("SL(2,Z), generators S, T and inverses, balls n = 0..14: {}", show(&sl));
    println!("  spheres n = 1..14: {}", show(&sph));
    let fib = (4..14).all(|k| sph[k] == sph[k - 1] + sph[k - 2]);
    let (ratio, phi) = (sph[13] as f64 / sph[12] as f64, (1.0 + 5f64.sqrt()) / 2.0);
    println!("  each sphere from n = 5 is the sum of the two before: {}; s(14)/s(13) = {:.6}, golden ratio {:.6}",
             yn(fib), ratio, phi);
    let fol = |b: &Vec<i64>| (b[12] - b[11]) as f64 / b[12] as f64;
    println!("sphere over ball at the last radius, a Folner test: Z2 {:.6}, Heisenberg {:.6}, F2 {:.6}",
             fol(&z2), fol(&hz), fol(&f2));
    println!("chart, log10 of ball size n = 0..12");
    for (name, b) in [("Z2", &z2), ("Heisenberg", &hz), ("F2", &f2)] {
        let row: Vec<String> = b.iter().map(|&v| format!("{:.2}", (v as f64).log10())).collect();
        println!("  {:<12}{}", name, row.join(", "));
    }
    let (s, t) = ((-1i64, 0i64), (-1i64, 1i64)); // two reflections of the line: x -> -x, x -> 1 - x
    let (mut chain, mut g) = (Vec::new(), t);
    for _ in 0..4 { g = dcomm(s, g); chain.push(g.1); }
    println!("infinite dihedral group, balls n = 0..12: {}", show(&dinf));
    let dfm = form(&|n| 2 * n + 1, 13);
    println!("  formula 2n+1: {}; [s,t], [s,[s,t]], ... shift by {}: never the identity", yn(dinf == dfm), show(&chain));
    println!("mistake: words of length <= 10 in Z2 {}, elements {}", (4i64.pow(11) - 1) / 3, z2[10]);
    println!("mistake: generators of the Heisenberg group {}, its degree {}", r1, deg);
    let (mut lo, mut hi) = (2.0f64, 3.0f64); // X0: the root of X^3 - X^2 - 2X - 4 between 2 and 3, by bisection
    for _ in 0..60 {
        let mid = (lo + hi) / 2.0;
        if mid * mid * mid - mid * mid - 2.0 * mid - 4.0 < 0.0 { lo = mid; } else { hi = mid; }
    }
    let alpha = 2f64.ln() / lo.ln();
    println!("Grigorchuk's upper exponent log 31 / log 32 = {:.6}; exponent proved in 2020, log 2 / log X0 with X0^3 - X0^2 - 2 X0 - 4 = 0: {:.6}",
             31f64.ln() / 32f64.ln(), alpha);
    assert!(z2 == diamond && z2 == z2f);                              // search = lattice count
    assert!(sand && hexa == hexf);                                    // change of generators
    assert!(f2 == f2f);                                               // matrices = reduced words
    assert!(upper && lower && hz[12] > boxsize(3) && hz[12] < boxsize(12)); // the box sandwich
    assert!(z == (0, 0, 1) && hcomm(x, z) == (0, 0, 0) && hcomm(y, z) == (0, 0, 0));
    assert!((r1, r2, r3) == (2, 1, 0));                               // two layers, ranks 2 and 1
    assert!(((hz[12] as f64 / hz[6] as f64).log2() - deg as f64).abs() < 0.15); // degree 4, two ways
    assert!(fib && (ratio - phi).abs() < 1e-5);                       // SL(2,Z) grows like phi^n
    assert!(dinf == dfm && chain.iter().all(|&c| c != 0));
    assert!((alpha - 0.7674).abs() < 1e-4);                           // the value stated in the 2020 paper
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z2, steps (+-1,0),(0,+-1), balls n = 0..12: 1, 5, 13, 25, 41, 61, 85, 113, 145, 181, 221, 265, 313
  formula 2n^2+2n+1: yes; points with |x|+|y| <= n: yes
Z2, add the steps +-(1,1), balls n = 0..12: 1, 7, 19, 37, 61, 91, 127, 169, 217, 271, 331, 397, 469
  formula 3n^2+3n+1: yes; old(n) <= new(n) <= old(2n): yes, at n = 6: 85 <= 127 <= 313
F2 as the matrices [[1,2],[0,1]], [[1,0],[2,1]], balls n = 0..12: 1, 5, 17, 53, 161, 485, 1457, 4373, 13121, 39365, 118097, 354293, 1062881
  formula 2*3^n-1: yes; recurrence b(n) = 4b(n-1) - 3b(n-2), roots 3 and 1: yes
F2, add the letter ab, balls n = 0..8: 1, 7, 31, 127, 511, 2047, 8191, 32767, 131071
  ratio b(8)/b(7) 4.000092 (rate 4, was 3); formula 2^(2n+1)-1: yes
Heisenberg group, generators x, y, balls n = 0..12: 1, 5, 17, 53, 135, 299, 593, 1069, 1793, 2845, 4309, 6281, 8871
  ball n inside the box |a|,|b| <= n, |c| <= n^2/4: yes; box m = floor(n/4), |c| <= m^2, inside ball n: yes
  n = 12: box(3) 931 <= ball 8871 <= box(12) 180625; largest |c| in the ball 36
  word length of z^1, z^4, z^9 (z = [x, y]): 4, 8, 12
  [x, y] = (0, 0, 1); [x, z] = (0, 0, 0); [y, z] = (0, 0, 0)
  layer ranks from commutators in the ball of radius 2: r1 = 2, r2 = 1, r3 = 0
  Bass-Guivarc'h: 1 x 2 + 2 x 1 = 4
doubling exponent log2(b(n)/b(n/2)):   n = 4     n = 8    n = 12
  Z2            1.657112  1.822357  1.880628
  Heisenberg    2.989353  3.731344  3.902993
  F2            3.243454  6.348673  9.510763
SL(2,Z), generators S, T and inverses, balls n = 0..14: 1, 5, 16, 36, 68, 120, 204, 340, 560, 916, 1492, 2424, 3932, 6372, 10320
  spheres n = 1..14: 4, 11, 20, 32, 52, 84, 136, 220, 356, 576, 932, 1508, 2440, 3948
  each sphere from n = 5 is the sum of the two before: yes; s(14)/s(13) = 1.618033, golden ratio 1.618034
sphere over ball at the last radius, a Folner test: Z2 0.153355, Heisenberg 0.291963, F2 0.666667
chart, log10 of ball size n = 0..12
  Z2          0.00, 0.70, 1.11, 1.40, 1.61, 1.79, 1.93, 2.05, 2.16, 2.26, 2.34, 2.42, 2.50
  Heisenberg  0.00, 0.70, 1.23, 1.72, 2.13, 2.48, 2.77, 3.03, 3.25, 3.45, 3.63, 3.80, 3.95
  F2          0.00, 0.70, 1.23, 1.72, 2.21, 2.69, 3.16, 3.64, 4.12, 4.60, 5.07, 5.55, 6.03
infinite dihedral group, balls n = 0..12: 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25
  formula 2n+1: yes; [s,t], [s,[s,t]], ... shift by -2, 4, -8, 16: never the identity
mistake: words of length <= 10 in Z2 1398101, elements 221
mistake: generators of the Heisenberg group 2, its degree 4
Grigorchuk's upper exponent log 31 / log 32 = 0.990839; exponent proved in 2020, log 2 / log X0 with X0^3 - X0^2 - 2 X0 - 4 = 0: 0.767429
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Steps 1 to 3, for every finitely generated group and for every radius n.

- Take two finite generating sets $`S`$ and $`T`$ of a group, each holding its members' inverses. Then some $`C`$ gives $`\beta_T(n) \le \beta_S(Cn)`$ and $`\beta_S(n) \le \beta_T(Cn)`$ for all $`n`$.
- Take the grid $`\mathbb{Z}^2`$ with its four unit steps. Then the ball of radius $`n`$ holds exactly $`2n^2 + 2n + 1`$ points.
- Take the free group $`F_2`$ with generators a, b and their inverses. Then the ball of radius $`n`$ holds exactly $`2 \cdot 3^n - 1`$ elements.
- Lean also counts the balls themselves at small radius: 61 and 221 in the grid, and 485 in $`F_2`$ at radius 5.
- Lean also redoes the hand arithmetic for the second generators, the Heisenberg boxes, Bass–Guivarc'h and the modular group's sphere sums.

The Heisenberg degree, the modular group's rate, the Følner ratios and the What breaks cases are left to the Python and Rust checks.

```lean
-- Growth of groups: changing a finite symmetric generating set only stretches the ball radius by a fixed factor, so the growth type belongs to the group; the grid ℤ² with its four unit steps has 2n² + 2n + 1 elements within n steps and the free group on two letters has 2 · 3ⁿ - 1.
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Tactic.NormNum
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped Pointwise

/-- The ball `B_S(n)`: every element that is a product of at most `n` members of `S`
(the empty product being the identity), i.e. `({1} ∪ S)ⁿ`. Its size is `β_S(n)`. -/
def wordBall {G : Type*} [Group G] [DecidableEq G] (S : Finset G) (n : ℕ) : Finset G :=
  (insert 1 S) ^ n

theorem wordBall_inv_mem {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hSinv : S⁻¹ = S) (k : ℕ) {x : G} (hx : x ∈ (insert 1 S) ^ k) :
    x⁻¹ ∈ (insert 1 S) ^ k := by
  have hA : (insert (1 : G) S)⁻¹ = insert 1 S := by
    rw [Finset.inv_insert, inv_one, hSinv]
  have : x⁻¹ ∈ ((insert (1 : G) S) ^ k)⁻¹ := Finset.inv_mem_inv hx
  rwa [← inv_pow, hA] at this

theorem exists_pow_of_mem_closure {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hSinv : S⁻¹ = S) {x : G} (hx : x ∈ Subgroup.closure (S : Set G)) :
    ∃ k : ℕ, x ∈ (insert 1 S) ^ k := by
  induction hx using Subgroup.closure_induction with
  | mem y hy => exact ⟨1, by simpa using Finset.mem_insert_of_mem hy⟩
  | one => exact ⟨0, by simp⟩
  | mul y z _ _ hy hz =>
    obtain ⟨a, ha⟩ := hy
    obtain ⟨b, hb⟩ := hz
    exact ⟨a + b, by rw [pow_add]; exact Finset.mul_mem_mul ha hb⟩
  | inv y _ hy =>
    obtain ⟨a, ha⟩ := hy
    exact ⟨a, wordBall_inv_mem S hSinv a ha⟩

theorem exists_subset_pow {G : Type*} [Group G] [DecidableEq G] (S T : Finset G)
    (hSinv : S⁻¹ = S) (hS : Subgroup.closure (S : Set G) = ⊤) :
    ∃ C : ℕ, insert 1 T ⊆ (insert 1 S) ^ C := by
  classical
  choose f hf using fun x : G => exists_pow_of_mem_closure S hSinv (x := x) (by rw [hS]; trivial)
  refine ⟨T.sup f, ?_⟩
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact Finset.one_mem_pow (Finset.mem_insert_self 1 S)
  · exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 S) (Finset.le_sup hx) (hf x)

/-- **The growth type does not depend on the generators.** Let `S` and `T` be two finite
generating sets of a group `G`, each containing the inverses of its members. Then some fixed
whole number `C` gives `β_T(n) ≤ β_S(Cn)` and `β_S(n) ≤ β_T(Cn)` for every `n`: changing the
generators only stretches the radius, so the two growth functions have the same type. -/
theorem growth_type_independent_of_generators {G : Type*} [Group G] [DecidableEq G]
    (S T : Finset G) (hSinv : S⁻¹ = S) (hTinv : T⁻¹ = T)
    (hS : Subgroup.closure (S : Set G) = ⊤) (hT : Subgroup.closure (T : Set G) = ⊤) :
    ∃ C : ℕ, ∀ n : ℕ,
      (wordBall T n).card ≤ (wordBall S (C * n)).card ∧
      (wordBall S n).card ≤ (wordBall T (C * n)).card := by
  obtain ⟨C₁, h₁⟩ := exists_subset_pow S T hSinv hS
  obtain ⟨C₂, h₂⟩ := exists_subset_pow T S hTinv hT
  refine ⟨max C₁ C₂, fun n => ⟨Finset.card_le_card ?_, Finset.card_le_card ?_⟩⟩
  · unfold wordBall
    rw [pow_mul]
    refine (Finset.pow_subset_pow_left h₁).trans (Finset.pow_subset_pow_left ?_)
    exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 S) (le_max_left _ _)
  · unfold wordBall
    rw [pow_mul]
    refine (Finset.pow_subset_pow_left h₂).trans (Finset.pow_subset_pow_left ?_)
    exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 T) (le_max_right _ _)

/-- The four unit steps `(±1, 0)`, `(0, ±1)` of the grid `ℤ²`. -/
def gridSteps : Finset (ℤ × ℤ) := {(1, 0), (-1, 0), (0, 1), (0, -1)}

theorem grid_mem_nsmul_iff (n : ℕ) (z : ℤ × ℤ) :
    z ∈ n • insert (0 : ℤ × ℤ) gridSteps ↔
      -(n : ℤ) ≤ z.1 + z.2 ∧ z.1 + z.2 ≤ n ∧ -(n : ℤ) ≤ z.1 - z.2 ∧ z.1 - z.2 ≤ n := by
  induction n generalizing z with
  | zero =>
    obtain ⟨a, b⟩ := z
    simp only [zero_nsmul, Finset.mem_zero, Prod.ext_iff, Prod.fst_zero, Prod.snd_zero,
      Nat.cast_zero]
    omega
  | succ n ih =>
    obtain ⟨a, b⟩ := z
    rw [succ_nsmul, Finset.mem_add]
    constructor
    · rintro ⟨⟨x1, x2⟩, hx, ⟨y1, y2⟩, hy, hxy⟩
      rw [ih] at hx
      simp only [Prod.mk_add_mk, Prod.ext_iff] at hxy
      simp only [gridSteps, Finset.mem_insert, Finset.mem_singleton, Prod.ext_iff,
        Prod.fst_zero, Prod.snd_zero] at hy
      simp only [Nat.cast_succ]
      omega
    · intro h
      simp only [Nat.cast_succ] at h
      by_cases h0 : -(n : ℤ) ≤ a + b ∧ a + b ≤ n ∧ -(n : ℤ) ≤ a - b ∧ a - b ≤ n
      · exact ⟨(a, b), (ih _).2 h0, 0, by simp, by simp⟩
      by_cases h1 : a + b = n + 1
      · by_cases h2 : 0 < a
        · refine ⟨(a - 1, b), (ih _).2 (by simp only; omega), (1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b - 1), (ih _).2 (by simp only; omega), (0, 1), by simp [gridSteps], by simp⟩
      by_cases h3 : a + b = -(n + 1)
      · by_cases h2 : a < 0
        · refine ⟨(a + 1, b), (ih _).2 (by simp only; omega), (-1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b + 1), (ih _).2 (by simp only; omega), (0, -1), by simp [gridSteps], by simp⟩
      by_cases h4 : a - b = n + 1
      · by_cases h2 : 0 < a
        · refine ⟨(a - 1, b), (ih _).2 (by simp only; omega), (1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b + 1), (ih _).2 (by simp only; omega), (0, -1), by simp [gridSteps], by simp⟩
      · by_cases h2 : a < 0
        · refine ⟨(a + 1, b), (ih _).2 (by simp only; omega), (-1, 0), by simp [gridSteps], by simp⟩
        · refine ⟨(a, b - 1), (ih _).2 (by simp only; omega), (0, 1), by simp [gridSteps], by simp⟩

/-- Rotated coordinates for the grid count. -/
def gridRot (m : ℤ) (p : ℤ × ℤ) : ℤ × ℤ := (p.1 + p.2 - m, p.1 - p.2)

theorem gridRot_injective (m : ℤ) : Function.Injective (gridRot m) := by
  rintro ⟨u, v⟩ ⟨u', v'⟩ h
  simp only [gridRot, Prod.ext_iff] at h ⊢
  omega

theorem grid_nsmul_eq (n : ℕ) :
    n • insert (0 : ℤ × ℤ) gridSteps =
      (Finset.Icc (0 : ℤ) n ×ˢ Finset.Icc (0 : ℤ) n).image (gridRot n) ∪
      (Finset.Icc (0 : ℤ) (n - 1) ×ˢ Finset.Icc (0 : ℤ) (n - 1)).image (gridRot (n - 1)) := by
  ext ⟨a, b⟩
  rw [grid_mem_nsmul_iff, Finset.mem_union, Finset.mem_image, Finset.mem_image]
  simp only [Finset.mem_product, Finset.mem_Icc, gridRot, Prod.exists, Prod.ext_iff]
  constructor
  · intro h
    by_cases hp : (a + b + n) % 2 = 0
    · left
      exact ⟨(a + b + n) / 2, (a - b + n) / 2, by omega, by omega⟩
    · right
      exact ⟨(a + b + n - 1) / 2, (a - b + n - 1) / 2, by omega, by omega⟩
  · rintro (⟨u, v, h1, h2, h3⟩ | ⟨u, v, h1, h2, h3⟩) <;> omega

/-- **The grid grows like `n²`.** In `ℤ²` with the four unit steps, the ball of radius `n`
(every sum of at most `n` unit steps) has exactly `2n² + 2n + 1` elements. -/
theorem grid_ball_card (n : ℕ) :
    (n • insert (0 : ℤ × ℤ) gridSteps).card = 2 * n ^ 2 + 2 * n + 1 := by
  rw [grid_nsmul_eq, Finset.card_union_of_disjoint, Finset.card_image_of_injective _
    (gridRot_injective _), Finset.card_image_of_injective _ (gridRot_injective _),
    Finset.card_product, Finset.card_product, Int.card_Icc, Int.card_Icc]
  · have h1 : ((n : ℤ) + 1 - 0).toNat = n + 1 := by omega
    have h2 : ((n : ℤ) - 1 + 1 - 0).toNat = n := by omega
    rw [h1, h2]
    ring
  · rw [Finset.disjoint_left]
    rintro ⟨a, b⟩ h h'
    simp only [Finset.mem_image, Finset.mem_product, Finset.mem_Icc, gridRot, Prod.exists,
      Prod.ext_iff] at h h'
    omega

/-- The generators `a`, `a⁻¹`, `b`, `b⁻¹` of the free group `F₂` on two letters `a`, `b`. -/
def freeSteps : Finset (FreeGroup (Fin 2)) :=
  {FreeGroup.of 0, (FreeGroup.of 0)⁻¹, FreeGroup.of 1, (FreeGroup.of 1)⁻¹}

/-- A letter `x` may be put in front of the word `w` without cancelling its first letter. -/
def freeAllowed (x : Fin 2 × Bool) : List (Fin 2 × Bool) → Bool
  | [] => true
  | y :: _ => decide (x.1 = y.1 → x.2 = y.2)

theorem isReduced_cons_iff (x : Fin 2 × Bool) (w : List (Fin 2 × Bool)) :
    FreeGroup.IsReduced (x :: w) ↔ freeAllowed x w = true ∧ FreeGroup.IsReduced w := by
  cases w with
  | nil => simp [freeAllowed]
  | cons y t =>
    simp only [freeAllowed, FreeGroup.isReduced_cons_cons, decide_eq_true_eq]

/-- The reduced words of length exactly `k`, built by adding one allowed letter at a time. -/
def freeWords : ℕ → Finset (List (Fin 2 × Bool))
  | 0 => {[]}
  | k + 1 => (freeWords k).biUnion
      (fun w => (Finset.univ.filter (fun x => freeAllowed x w = true)).image (· :: w))

theorem mem_freeWords (k : ℕ) (w : List (Fin 2 × Bool)) :
    w ∈ freeWords k ↔ FreeGroup.IsReduced w ∧ w.length = k := by
  induction k generalizing w with
  | zero =>
    simp only [freeWords, Finset.mem_singleton, List.length_eq_zero_iff]
    constructor
    · rintro rfl; exact ⟨FreeGroup.IsReduced.nil, rfl⟩
    · exact fun h => h.2
  | succ k ih =>
    simp only [freeWords, Finset.mem_biUnion, Finset.mem_image, Finset.mem_filter,
      Finset.mem_univ, true_and]
    cases w with
    | nil => simp
    | cons x v =>
      rw [isReduced_cons_iff]
      simp only [List.cons.injEq, List.length_cons, Nat.add_right_cancel_iff]
      constructor
      · rintro ⟨u, hu, y, hy, rfl, rfl⟩
        exact ⟨⟨hy, ((ih _).1 hu).1⟩, ((ih _).1 hu).2⟩
      · rintro ⟨⟨hx, hv⟩, hl⟩
        exact ⟨v, (ih _).2 ⟨hv, hl⟩, x, hx, rfl, rfl⟩

theorem card_allowed_cons (y : Fin 2 × Bool) (t : List (Fin 2 × Bool)) :
    (Finset.univ.filter (fun x => freeAllowed x (y :: t) = true)).card = 3 := by
  have key : ∀ y : Fin 2 × Bool,
      (Finset.univ.filter (fun x : Fin 2 × Bool => freeAllowed x [y] = true)).card = 3 := by
    decide
  exact key y

theorem card_freeWords_succ (k : ℕ) : (freeWords (k + 1)).card = 4 * 3 ^ k := by
  have hcard : ∀ k, (freeWords (k + 1)).card = ∑ w ∈ freeWords k,
      (Finset.univ.filter (fun x => freeAllowed x w = true)).card := by
    intro k
    rw [freeWords, Finset.card_biUnion]
    · refine Finset.sum_congr rfl fun w _ => ?_
      exact Finset.card_image_of_injective _ (fun a b h => (List.cons.inj h).1)
    · intro u _ v _ huv
      refine Finset.disjoint_left.2 ?_
      intro z hz hz'
      simp only [Finset.mem_image] at hz hz'
      obtain ⟨a, _, rfl⟩ := hz
      obtain ⟨b, _, h⟩ := hz'
      exact huv (List.cons.inj h).2.symm
  induction k with
  | zero => rw [hcard]; simp [freeWords, freeAllowed]
  | succ k ih =>
    rw [hcard, pow_succ]
    have : ∀ w ∈ freeWords (k + 1),
        (Finset.univ.filter (fun x => freeAllowed x w = true)).card = 3 := by
      intro w hw
      rw [mem_freeWords] at hw
      cases w with
      | nil => simp at hw
      | cons y t => exact card_allowed_cons y t
    rw [Finset.sum_congr rfl this, Finset.sum_const, ih, smul_eq_mul]
    ring

theorem mk_mem_freeSteps (a : Fin 2 × Bool) : FreeGroup.mk [a] ∈ insert 1 freeSteps := by
  revert a
  decide

theorem mk_mem_pow (L : List (Fin 2 × Bool)) :
    FreeGroup.mk L ∈ (insert 1 freeSteps) ^ L.length := by
  induction L with
  | nil => show (1 : FreeGroup (Fin 2)) ∈ _; simp
  | cons a L ih =>
    rw [List.length_cons, pow_succ']
    have : FreeGroup.mk (a :: L) = FreeGroup.mk [a] * FreeGroup.mk L := by
      rw [FreeGroup.mul_mk]; rfl
    rw [this]
    exact Finset.mul_mem_mul (mk_mem_freeSteps a) ih

theorem mem_freeBall_iff (n : ℕ) (x : FreeGroup (Fin 2)) :
    x ∈ (insert 1 freeSteps) ^ n ↔ x.norm ≤ n := by
  constructor
  · intro hx
    induction n generalizing x with
    | zero => simp at hx; simp [hx, FreeGroup.norm_one]
    | succ n ih =>
      rw [pow_succ, Finset.mem_mul] at hx
      obtain ⟨y, hy, a, ha, rfl⟩ := hx
      have ha' : a.norm ≤ 1 := by
        simp only [freeSteps, Finset.mem_insert, Finset.mem_singleton] at ha
        rcases ha with rfl | rfl | rfl | rfl | rfl <;>
          simp [FreeGroup.norm_one, FreeGroup.norm_of, FreeGroup.norm_inv_eq]
      exact (FreeGroup.norm_mul_le y a).trans (by have := ih y hy; omega)
  · intro hx
    have h := mk_mem_pow x.toWord
    rw [FreeGroup.mk_toWord] at h
    exact Finset.pow_subset_pow_right (Finset.mem_insert_self 1 freeSteps) hx h

/-- **The free group grows like `3ⁿ`.** In the free group on two letters `a`, `b`, with
generators `a`, `b` and their inverses, the ball of radius `n` has exactly `2 · 3ⁿ - 1`
elements. -/
theorem free_group_ball_card (n : ℕ) :
    (wordBall freeSteps n).card = 2 * 3 ^ n - 1 := by
  have himage : (wordBall freeSteps n).image FreeGroup.toWord =
      (Finset.range (n + 1)).biUnion freeWords := by
    ext w
    simp only [wordBall, Finset.mem_image, mem_freeBall_iff, Finset.mem_biUnion,
      Finset.mem_range, mem_freeWords]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.toWord.length, by unfold FreeGroup.norm at hx; omega,
        FreeGroup.isReduced_toWord, rfl⟩
    · rintro ⟨k, hk, hw, rfl⟩
      refine ⟨FreeGroup.mk w, ?_, ?_⟩
      · exact (FreeGroup.norm_mk_le).trans (by omega)
      · rw [FreeGroup.toWord_mk, hw.reduce_eq]
  rw [← Finset.card_image_of_injective _ FreeGroup.toWord_injective, himage,
    Finset.card_biUnion]
  · clear himage
    induction n with
    | zero => simp [freeWords]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih, card_freeWords_succ, pow_succ]
      have : 1 ≤ 3 ^ n := Nat.one_le_pow _ _ (by norm_num)
      omega
  · intro i _ j _ hij
    refine Finset.disjoint_left.2 ?_
    intro w hi hj
    exact hij (((mem_freeWords i w).1 hi).2.symm.trans ((mem_freeWords j w).1 hj).2)

-- The grid: 61 crossroads within 5 blocks and 221 within 10, counted from the ball itself.
example : (5 • insert (0 : ℤ × ℤ) gridSteps).card = 61 := by decide +kernel
example : (10 • insert (0 : ℤ × ℤ) gridSteps).card = 221 := by decide +kernel
example : 2 * 10 ^ 2 + 2 * 10 + 1 = 221 := by norm_num
-- The free group: 485 elements within 5 steps, counted from the ball itself; 118,097 within 10.
example : (wordBall freeSteps 5).card = 485 := by decide +kernel
example : 2 * 3 ^ 10 - 1 = 118097 := by norm_num
-- Second generators for the grid at radius 6: 85 ≤ 3 · 36 + 18 + 1 = 127 ≤ 313.
example : 85 ≤ 3 * 6 ^ 2 + 3 * 6 + 1 ∧ 3 * 6 ^ 2 + 3 * 6 + 1 = 127 ∧ 127 ≤ 313 := by norm_num
-- The free group with ab added, radius 8: 2¹⁷ - 1.
example : 2 ^ 17 - 1 = 131071 := by norm_num
-- Heisenberg boxes: upper box at radius 12, its largest corner, lower box at m = 3, sandwich.
example : (2 * 12 + 1) ^ 2 * (2 * 12 ^ 2 + 1) = 180625 ∧ 12 ^ 2 / 4 = 36 := by norm_num
example : (2 * 3 + 1) ^ 2 * (2 * 3 ^ 2 + 1) = 931 ∧ 931 ≤ 8871 ∧ 8871 ≤ 180625 := by norm_num
-- Bass–Guivarc'h for the Heisenberg group: 1 × 2 + 2 × 1 = 4.
example : 1 * 2 + 2 * 1 = 4 := by norm_num
-- Words, not elements: (4¹¹ - 1) / 3 words of length at most 10 in the grid.
example : (4 ^ 11 - 1) / 3 = 1398101 := by norm_num
-- SL(2, ℤ) spheres follow the Fibonacci rule: 52 + 84 = 136, ..., 1508 + 2440 = 3948.
example : 52 + 84 = 136 ∧ 84 + 136 = 220 ∧ 932 + 1508 = 2440 ∧ 1508 + 2440 = 3948 := by norm_num

#print axioms wordBall_inv_mem
#print axioms exists_pow_of_mem_closure
#print axioms exists_subset_pow
#print axioms grid_mem_nsmul_iff
#print axioms gridRot_injective
#print axioms grid_nsmul_eq
#print axioms isReduced_cons_iff
#print axioms mem_freeWords
#print axioms card_allowed_cons
#print axioms card_freeWords_succ
#print axioms mk_mem_freeSteps
#print axioms mk_mem_pow
#print axioms mem_freeBall_iff
#print axioms growth_type_independent_of_generators
#print axioms grid_ball_card
#print axioms free_group_ball_card
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'wordBall_inv_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_pow_of_mem_closure' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_subset_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'grid_mem_nsmul_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'gridRot_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'grid_nsmul_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'isReduced_cons_iff' depends on axioms: [propext]
'mem_freeWords' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_allowed_cons' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_freeWords_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'mk_mem_freeSteps' depends on axioms: [propext, Classical.choice, Quot.sound]
'mk_mem_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'mem_freeBall_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'growth_type_independent_of_generators' depends on axioms: [propext, Classical.choice, Quot.sound]
'grid_ball_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'free_group_ball_card' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the Python. Each change makes one assert stop the program, which is the point.
> - **Tighten the lower box.** Change `[n // 4]` to `[n // 3]`. Guess: does a box a third the radius wide still fit? Answer: no. At radius 3 the box with m = 1 is not inside the ball, and the box-sandwich assert stops it.
> - **Add the corner as a generator.** Put `(0, 0, 1), (0, 0, -1)` into the Heisenberg generators. Guess: does the degree change? Answer: no, but the numbers do. The radius-12 ball grows to 9,173, the doubling exponent at 12 drops to 3.718163, and the upper box fails, since z now moves c by 1 in one step.
> - **Let the grid walker move like a chess king.** In the line that builds `z2`, add the four diagonal steps `(1, 1), (-1, -1), (1, -1), (-1, 1)`. Guess: what shape is the ball? Answer: a square, $`(2n + 1)^2`$ points, 625 at radius 12; still degree 2, and the formula assert stops it.

---

## The usual mistake

> [!warning]
> **Treating the growth rate as a property of the group.** The type is fixed; the rate is not. $`F_2`$ has rate 3 with generators a and b and rate 4 with a, b and ab: 131,071 elements within 8 steps instead of 13,121. Only "exponential" survives the change of generators.
>
> - **Counting words instead of elements.** In the grid 1,398,101 words have length at most 10, but they name only 221 points.
> - **Degree equals the number of coordinates.** The Heisenberg group has 3 coordinates and 2 generators, yet degree 4: the corner $`c`$ reaches $`n^2/4`$, 36 at radius 12.
> - **Reading the degree at small radius.** The Heisenberg doubling exponent is 2.989353 at radius 4; it reaches 3.902993 only at radius 12.
> - **Dropping "virtually".** The infinite dihedral group grows linearly, $`2n + 1`$, yet its commutators never reach the identity; only its index-2 subgroup is nilpotent.

---

## Where you meet it in real life

- **Crystal lattices.** The atoms an electron can hop to in n jumps through a crystal grow like $`n^3`$, the growth of $`\mathbb{Z}^3`$. This counting fixes how a random walk on the lattice spreads, and why it returns home in dimension 2 but not 3.
- **Hyperbolic geometry and networks.** Trees and hyperbolic tilings grow exponentially. Network scientists use this to embed tree-like data such as internet routing maps or word hierarchies in the hyperbolic plane, where room grows as fast as the data.
- **Manifolds read from their loops.** By Milnor's theorem, a closed surface of genus 2, which carries a metric of negative curvature, has a fundamental group of exponential growth, while the torus's group $`\mathbb{Z}^2`$ grows like $`n^2`$. Growth tells the two apart without any metric.
- **Random walks and amenability.** Polynomial growth gives Følner balls, so averages over big balls settle down: the basis of ergodic theorems on groups used in statistical mechanics on lattices.

> **Say it back**
> The growth of a group counts the elements reachable by at most n generators. Changing the generators stretches the radius by a fixed factor, so the type of growth belongs to the group. The grid grows like $`n^2`$, the free group like $`3^n`$, and the Heisenberg group like $`n^4`$, because its commutator corner is cheap to reach. Gromov's theorem says polynomial growth happens exactly for groups that are nilpotent up to finite index. Anything slower than exponential is amenable, and with generators S and T, $`\mathrm{SL}(2, \mathbb{Z})`$ grows at the golden ratio.

---

## What this builds on

- [Cayley graphs and quasi-isometry](04-cayley-graphs-and-quasi-isometry.md): the graph whose balls are counted here, and why changing generators only distorts distance by a bounded factor.
- [Engel's and Lie's theorems](../09-Lie%20and%20Nonassociative%20Algebras/01-engel-and-lie-theorems.md): the nilpotent Heisenberg algebra, whose bracket chain 3, 1, 0 gives the layer ranks 2 and 1.
- [Amenable groups](../10-Lie%20and%20Topological%20Groups%20in%20Depth/09-amenable-groups-folner-sets-and-kesten.md): Følner sets, which balls of a slowly growing group provide.
- [The characteristic equation](../../04-Combinatorics%20and%20graphs/05-Recurrences/04-characteristic-equation-and-binet.md): turning the ball recurrences of $`F_2`$ with a, b and $`\mathrm{SL}(2, \mathbb{Z})`$ with S, T into the rates 3 and 1.618034.

## Where this goes next

- [Amalgamated free products](08-amalgamated-free-products-and-sl2z.md): the next card, which builds $`\mathrm{SL}(2, \mathbb{Z})`$ from pieces of size 4 and 6 and explains its free subgroups.
- [HNN extensions](09-hnn-extensions-and-baumslag-solitar-groups.md): the Baumslag–Solitar groups, solvable but exponentially growing, as Milnor–Wolf allows.
- [Coxeter groups](11-coxeter-groups.md): reflection groups whose growth series are rational functions, polynomial for Euclidean tilings and exponential for hyperbolic ones.
- [Fuchsian groups](13-fuchsian-groups-and-the-area-formula.md): discrete groups of hyperbolic motions, whose exponential growth matches the hyperbolic plane's area.
- [Arithmetic groups](15-arithmetic-groups-and-congruence-subgroups.md): $`\mathrm{SL}(2, \mathbb{Z})`$ and its finite-index subgroups, all of the same growth type.

The open question this card leaves: is there a group whose growth is faster than every polynomial but slower than $`e^{\sqrt{n}}`$, the gap conjecture still open as of 2026-11-30?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Milnor, John. "A note on curvature and fundamental group." *Journal of Differential Geometry* 2, no. 1 (1968): 1–7. [doi:10.4310/jdg/1214501132](https://doi.org/10.4310/jdg/1214501132). Brings growth of groups into geometry; negative curvature forces exponential growth, nonnegative Ricci curvature polynomial growth.
- Bass, Hyman. "The degree of polynomial growth of finitely generated nilpotent groups." *Proceedings of the London Mathematical Society* s3-25, no. 4 (1972): 603–614. [doi:10.1112/plms/s3-25.4.603](https://doi.org/10.1112/plms/s3-25.4.603). The degree formula $`d = \sum_k k\,r_k`$.
- Gromov, Mikhail. "Groups of polynomial growth and expanding maps." *Publications Mathématiques de l'IHÉS* 53 (1981): 53–73. [doi:10.1007/BF02698687](https://doi.org/10.1007/BF02698687). Polynomial growth exactly when virtually nilpotent.
- Grigorchuk, R. I. "Degrees of growth of finitely generated groups, and the theory of invariant means." *Mathematics of the USSR-Izvestiya* 25, no. 2 (1985): 259–300. [doi:10.1070/IM1985v025n02ABEH001281](https://doi.org/10.1070/IM1985v025n02ABEH001281). The first group of intermediate growth, with its bounds.
- Löh, Clara. *Geometric Group Theory: An Introduction*. Universitext, Springer, 2017. [doi:10.1007/978-3-319-72254-2](https://doi.org/10.1007/978-3-319-72254-2). Textbook treatment of growth, its independence of generators, the Heisenberg example and the Milnor–Wolf theorem.
