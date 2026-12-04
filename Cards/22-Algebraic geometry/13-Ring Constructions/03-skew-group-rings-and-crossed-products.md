# Skew group rings and crossed products: let a group act on a ring and multiply g r = g(r) g, so that a Galois extension L/K with group G gives the full matrix ring M_n(K)

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Skew group rings and crossed products

---

## General Overview

A complex number $`z = x + yi`$ is a point of the plane: two real numbers. Two kinds of move change one point into another and respect real scaling.

- **Multiply by a complex number** $`a`$. Multiplying by $`i`$ turns the plane a quarter turn.
- **Reflect** in the real axis: $`z \mapsto \bar z`$, complex conjugation. Call this move $`c`$.

The two kinds do not commute. Multiply by $`i`$ and then reflect: $`z \mapsto \overline{iz} = -i \bar z`$. So "reflect after $`i`$" equals "$`-i`$ after reflect". As a rule for symbols, $`c\, i = -i\, c`$, and in general $`c\, a = \bar a\, c`$.

Write every combination as $`a + b\,c`$ with $`a`$ and $`b`$ complex, and multiply by the rules $`c\, a = \bar a\, c`$ and $`c\, c = 1`$. The result is the **skew group ring** $`\mathbb{C} \ast G`$, where $`G = \{1, c\}`$ is the two-member group of symmetries of $`\mathbb{C}`$ over the reals $`\mathbb{R}`$. It has 4 real dimensions, with basis $`1, i, c, ic`$.

The real 2 by 2 matrices $`M_2(\mathbb{R})`$ also have 4 dimensions, and they are exactly the real-linear moves of the plane. The card proves the two rings are the same: $`i`$ goes to the quarter turn `[[0, -1], [1, 0]]` and $`c`$ to the reflection `[[1, 0], [0, -1]]`. Every real matrix is $`z \mapsto a z + b \bar z`$ for one pair $`a, b`$.

Change one rule, $`c\, c = -1`$ instead of $`+1`$, and the same four symbols give Hamilton's quaternions $`\mathbb{H}`$, with $`c`$ playing $`j`$. Now no product of two nonzero elements is 0. The two rules are the two classes of the Brauer group of the reals.

**A skew group ring lets a group G act on a ring R and multiplies by the rule g r = g(r) g; for a Galois extension L/K with group G of order n it is the full matrix ring End_K(L) = M_n(K), twisting the rule g h = gh by a 2-cocycle gives the crossed products, and when n is invertible in R, averaging over G splits modules just as Maschke's theorem does for groups.**

**What kind of fact this is:** skew group ring, crossed product and group-graded ring are definitions. The isomorphism $`L \ast G \cong \mathrm{End}_K(L)`$ and Maschke's theorem for skew group rings are theorems, proved on this card in Why it works. The Morita relation with the fixed ring and Dade's criterion for strongly graded rings are stated, with sources (Montgomery; Dade).

### The picture: one action, two multiplication rules

```mermaid
flowchart LR
    A["C with conjugation c<br/>group G = {1, c}<br/>rule c z = conj(z) c"] -->|"c c = +1"| B["skew group ring C * G<br/>basis 1, i, c, ic"]
    A -->|"c c = -1"| H["crossed product<br/>Hamilton's quaternions H"]
    B --> M["M_2(R): every real 2 by 2 matrix<br/>(1 + c)(1 - c) = 0"]
    H --> D["division algebra<br/>no zero products"]
    M --> Br["the two classes of Br(R) = Z/2"]
    D --> Br
```

The left arrow keeps the action and changes only the square of $`c`$. Signs are the only choice that matters: Step 5 shows any other real square rescales to $`+1`$ or $`-1`$.

---

## The formula

Carried over, each in one line:

- A **Galois extension** $`L/K`$ of degree $`n`$ has exactly $`n`$ symmetries over $`K`$, forming its group $`G`$, and the elements every symmetry fixes are exactly $`K`$ ([The Galois correspondence](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/05-galois-groups-and-the-fundamental-theorem.md)).
- $`\mathrm{End}_K(L)`$ is the ring of all $`K`$-linear maps from $`L`$ to itself; choosing a basis makes it $`M_n(K)`$, the $`n`$ by $`n`$ matrices over $`K`$.
- A **2-cocycle** is a carry table $`\alpha(g, h)`$ obeying the associativity rule below ([Group extensions](../10-Derived%20Functors%20and%20Derived%20Categories/12-group-extensions-and-second-cohomology.md)).

New on this card. A group $`G`$ **acts** on a ring $`R`$ when each $`g`$ in $`G`$ is a ring automorphism $`r \mapsto g(r)`$ (it respects sums and products) and $`(gh)(r) = g(h(r))`$. The **skew group ring** $`R \ast G`$ is the set of finite sums $`\sum_g r_g\, g`$, one coefficient from $`R`$ per group member, multiplied by

```math
(r\, g)(s\, h) = r\, g(s)\, gh, \qquad \text{that is,} \qquad g\, s = g(s)\, g
```

**Read it aloud:** to move a ring element leftward past a group member, apply that member to it.

For a commutative ring $`R`$ and a carry table $`\alpha`$ with values among the units (invertible elements) of $`R`$, the **crossed product** $`R \ast_\alpha G`$ has the same sums and the product

```math
(r\, g)(s\, h) = r\, g(s)\, \alpha(g, h)\, gh, \qquad g(\alpha(h, k))\, \alpha(g, hk) = \alpha(g, h)\, \alpha(gh, k)
```

**Read it aloud:** multiply as in the skew group ring, then pay the carry $`\alpha(g, h)`$; the right-hand rule says paying carries in either grouping of three members gives the same total.

The card's two theorems:

```math
L \ast G \;\cong\; \mathrm{End}_K(L) \;\cong\; M_n(K) \quad (L/K \text{ Galois with group } G, \ \lvert G\rvert = n), \qquad \frac{1}{\lvert G\rvert} \in R \;\Rightarrow\; p' = \frac{1}{\lvert G\rvert} \sum_{g \in G} g\, p\, g^{-1} \text{ splits off every summand}
```

The first map sends $`\sum a_g\, g`$ to the function $`x \mapsto \sum a_g\, g(x)`$ on $`L`$. In the second, $`p`$ is any $`R`$-linear projection onto an $`R \ast G`$-submodule, and the average $`p'`$ is an $`R \ast G`$-linear one.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`G`$, $`g(r)`$ | a ring; a group acting on it; $`g`$ applied to $`r`$ | $`\mathbb{C}`$; $`\{1, c\}`$; $`c(z) = \bar z`$ | a bigger group adds one copy of $`R`$ per member |
| $`R \ast G`$ | the skew group ring: sums $`\sum r_g\, g`$ with $`g\, s = g(s)\, g`$ | $`\mathbb{C} \ast G`$, basis $`1, i, c, ic`$ | dimension $`\lvert G\rvert \cdot \dim R`$ |
| $`L`$, $`K`$, $`n`$ | a Galois extension, its base field, its degree $`\lvert G\rvert`$ | $`\mathbb{C}`$, $`\mathbb{R}`$, 2 | $`L \ast G`$ grows as $`n^2`$ |
| $`\mathrm{End}_K(L)`$, $`M_n(K)`$, $`\varphi`$ | $`K`$-linear maps of $`L`$; their matrices; the map from $`L \ast G`$ | $`M_2(\mathbb{R})`$; $`\varphi(c)`$ = `[[1, 0], [0, -1]]` | — |
| $`\alpha(g, h)`$ | the 2-cocycle: the carry paid when $`g`$ meets $`h`$ | $`\alpha(c, c) = c\,c = -1`$ gives $`\mathbb{H}`$ | only its sign matters over $`\mathbb{R}`$ |
| $`R \ast_\alpha G`$ | the crossed product twisted by $`\alpha`$ | $`\mathbb{H}`$ | $`\alpha = 1`$ gives back $`R \ast G`$ |
| $`\lambda`$ | a unit rescaling $`g`$ to $`\lambda\, g`$ | $`1 + i`$ turns $`c\,c = -1`$ into $`-2`$ | changes $`\alpha`$ by a coboundary |
| $`p`$, $`p'`$ | a projection; its average over $`G`$ | $`p(a + bc) = b + bc`$; $`p'`$ = $`\tfrac12(a + b)(1 + c)`$ | $`p'`$ needs $`1/\lvert G\rvert`$ |
| $`e`$, $`R^G`$ | the averaging element $`\tfrac{1}{\lvert G\rvert}\sum g`$; the fixed ring | $`e = \tfrac12(1 + c)`$; $`\mathbb{C}^G = \mathbb{R}`$ | $`e (R \ast G) e \cong R^G`$ |
| $`A = \bigoplus A_g`$ | a $`G`$-graded ring: pieces with $`A_g A_h \subseteq A_{gh}`$; $`A_1`$ is the piece of the identity | $`A_1 = \mathbb{C}`$, $`A_c = \mathbb{C}\,c`$ | equality everywhere: strongly graded |
| $`M`$, $`N`$; $`t`$ | a module over $`R \ast G`$; a submodule of it; in the $`\mathbb{F}_2`$ counterexample, the non-identity member of $`G`$ | $`M = \mathbb{C} \ast G`$, $`N = \mathbb{C}(1 + c)`$ | Maschke splits $`M = N \oplus \ker p'`$ |
| $`\mathbb{F}_q`$, $`\sigma`$ | the field with $`q`$ elements; its Frobenius symmetry $`x \mapsto x^2`$ | $`\mathbb{F}_8`$ over $`\mathbb{F}_2`$, $`\sigma`$ of order 3 | $`\mathbb{F}_{2^n} \ast G`$ is $`M_n(\mathbb{F}_2)`$ |

Here $`R`$ is a general ring and $`\mathbb{R}`$ the real numbers; the code prints the reals as R, as in "M_2(R)".

### When it holds

- **Each $`g`$ respects products.** The rule $`g\, s = g(s)\, g`$ is only consistent if $`g(rs) = g(r)\, g(s)`$; a map that is not a ring automorphism breaks associativity.
- **The carries obey the cocycle rule.** With $`c\,c = i`$ over $`\mathbb{C}`$, the rule fails: $`(c\,c)\,c = i\,c`$ but $`c\,(c\,c) = c\, i = -i\, c`$. The code prints both.
- **The whole Galois group, acting faithfully.** Use only a subgroup $`H`$ and $`L \ast H`$ is $`\mathrm{End}_{L^H}(L)`$, of dimension $`\lvert H\rvert n`$ over $`K`$, short of $`n^2`$. Let $`G`$ act trivially and $`L \ast G`$ is the group ring $`L[G]`$ (commutative when $`G`$ is abelian), never a matrix ring.
- **$`\lvert G\rvert`$ invertible, for Maschke.** Over the two-element field $`\mathbb{F}_2`$ with $`G`$ of order 2 acting trivially, the submodule spanned by $`1 + t`$, where $`t`$ is the non-identity member of $`G`$, has two complements and neither is kept by $`G`$. The condition is sufficient, not necessary: $`\mathbb{F}_4 \ast G \cong M_2(\mathbb{F}_2)`$ splits everything although 2 = 0 there.

---

## Why it works

### Step 0: the skew rule is composition of moves

Think of $`r`$ as "multiply by $`r`$" and $`g`$ as "apply the symmetry $`g`$", both acting on $`R`$. Applying $`s`$ and then $`g`$ sends $`x`$ to $`g(sx) = g(s)\, g(x)`$: the same as applying $`g`$, then multiplying by $`g(s)`$. That is the rule $`g\, s = g(s)\, g`$, read as composition, with the move applied last written first.

So $`R \ast G`$ is the bookkeeping for "multiplications and symmetries, combined". For a Galois extension the theorem says these combined moves are all the $`K`$-linear moves there are.

### Step 1: the rule gives an associative ring

Expanding $`(r g)(s h)(t k)`$ either way gives $`r\, g(s)\, gh(t)\, ghk`$. The two groupings agree because $`g(s\, h(t)) = g(s)\, g(h(t))`$ and $`g(h(t)) = (gh)(t)`$: exactly the two conditions for an action.

With carries, the left grouping pays $`\alpha(g, h)\, \alpha(gh, k)`$ and the right pays $`g(\alpha(h, k))\, \alpha(g, hk)`$. Associativity is the cocycle rule. It is the carry table of [Group extensions](../10-Derived%20Functors%20and%20Derived%20Categories/12-group-extensions-and-second-cohomology.md), now with values in the units of $`R`$, which $`G`$ moves.

<details>
<summary>Detailed check: the carries in both groupings</summary>

Left grouping:

$`\displaystyle \big((r g)(s h)\big)(t k) = r\, g(s)\, \alpha(g, h)\, (gh)(t)\, \alpha(gh, k)\, ghk`$

Right grouping, using $`g`$ on the inner product:

$`\displaystyle (r g)\big((s h)(t k)\big) = r\, g(s)\, g(h(t))\, g(\alpha(h, k))\, \alpha(g, hk)\, ghk`$

Since $`R`$ is commutative and $`g(h(t)) = (gh)(t)`$, the two agree for every $`r, s, t`$ exactly when $`\alpha(g, h)\, \alpha(gh, k) = g(\alpha(h, k))\, \alpha(g, hk)`$. A noncommutative $`R`$ needs a twisted action as well; Passman, ch. 1, treats that case.

</details>

### Step 2: the map to $`\mathrm{End}_K(L)`$ respects products

Send $`u = \sum a_g\, g`$ in $`L \ast G`$ to $`\varphi(u) : x \mapsto \sum a_g\, g(x)`$. Each $`g`$ fixes $`K`$, so $`\varphi(u)`$ is $`K`$-linear.

Products go to composites by Step 0: $`\varphi(a g)\big(\varphi(b h)(x)\big) = a\, g(b\, h(x)) = a\, g(b)\, (gh)(x)`$, which is $`\varphi\big(a\, g(b)\, gh\big)(x)`$. For $`\mathbb{C}/\mathbb{R}`$:

- $`\varphi(i)`$ is $`z \mapsto iz`$, the quarter turn `[[0, -1], [1, 0]]` on coordinates $`(x, y)`$;
- $`\varphi(c)`$ is $`z \mapsto \bar z`$, the reflection `[[1, 0], [0, -1]]`;
- $`\varphi(ic)`$ is $`z \mapsto i \bar z`$, the swap `[[0, 1], [1, 0]]`.

The code checks $`\varphi(uv) = \varphi(u)\varphi(v)`$ on all 6400 pairs of nonzero elements with coordinates in $`\{-1, 0, 1\}`$ (call this set the box).

### Step 3: Dedekind's independence makes the map injective

**Dedekind's lemma.** Distinct field automorphisms $`g_1, \dots, g_n`$ of $`L`$ are independent over $`L`$: if $`\sum a_k\, g_k(x) = 0`$ for every $`x`$, every $`a_k`$ is 0.

So $`\varphi(u) = 0`$ forces $`u = 0`$. The proof takes a shortest nonzero relation and uses one product to make a shorter one.

<details>
<summary>Detailed proof: Dedekind's lemma</summary>

Take a relation $`\sum_{k=1}^m a_k\, g_k(x) = 0`$ for all $`x`$, with all $`a_k \ne 0`$ and $`m`$ as small as possible. A single $`g_1`$ sends 1 to 1, so $`m \ge 2`$. As $`g_1 \ne g_2`$, pick $`y`$ with $`g_1(y) \ne g_2(y)`$.

Replace $`x`$ by $`yx`$: $`\sum a_k\, g_k(y)\, g_k(x) = 0`$. Subtract $`g_1(y)`$ times the first relation:

$`\displaystyle \sum_{k=2}^m a_k\, \big(g_k(y) - g_1(y)\big)\, g_k(x) = 0 \quad \text{for all } x`$

This is shorter, and its $`k = 2`$ coefficient is not 0. That contradicts the choice of $`m`$.

</details>

### Step 4: equal dimensions finish the proof

Over $`K`$, $`L \ast G`$ has dimension $`n \cdot n`$: $`n`$ group members, each with a coefficient from $`L`$, which has dimension $`n`$. And $`\mathrm{End}_K(L)`$ is $`M_n(K)`$, also of dimension $`n^2`$. An injective linear map between spaces of equal finite dimension is onto, so $`\varphi`$ is an isomorphism.

For $`\mathbb{C}/\mathbb{R}`$, the four images $`1, \varphi(i), \varphi(c), \varphi(ic)`$, flattened to rows of four, have determinant $`-4`$, not 0. So every real 2 by 2 matrix is $`z \mapsto a z + b \bar z`$. The corner matrix `[[1, 0], [0, 0]]` is $`\varphi(\tfrac12(1 + c))`$, and $`(1 + c)(1 - c) = 1 - c\,c = 0`$: a matrix ring has zero products, and so does $`\mathbb{C} \ast G`$.

A second road, by counting, for finite fields. Take $`L = \mathbb{F}_8`$ (eight elements, $`\mathbb{F}_2[t]/(t^3 + t + 1)`$) over $`K = \mathbb{F}_2`$, with $`G`$ generated by $`\sigma(x) = x^2`$, of order 3. The code lists all $`8^3 = 512`$ elements of $`L \ast G`$ and finds 512 different maps of $`L`$. All are $`\mathbb{F}_2`$-linear, and $`\mathbb{F}_2`$-linear maps of $`\mathbb{F}_8`$ number $`2^9 = 512`$. So every 3 by 3 matrix over $`\mathbb{F}_2`$ is hit exactly once. The same count for $`\mathbb{F}_4`$ gives 16 of 16.

### Step 5: twisting by a cocycle, and why only the sign survives

Keep the action of $`c`$ on $`\mathbb{C}`$ and set $`c\,c = a`$ for a nonzero complex $`a`$. Associativity compares $`(c\,c)\,c = a\, c`$ with $`c\,(c\,c) = c\, a = \bar a\, c`$, so $`\bar a = a`$: the carry $`a`$ must be real. With $`a = i`$ the code finds $`(c\,c)\,c \ne c\,(c\,c)`$.

Rescale $`c`$ to $`\lambda c`$. Then $`(\lambda c)(\lambda c) = \lambda \bar\lambda\, c\,c = \lvert\lambda\rvert^2 a`$. Rescaling multiplies $`a`$ by a positive number: $`1 + i`$ gives the factor 2, $`1 + 2i`$ the factor 5. It never changes the sign. So there are exactly two crossed products of $`\mathbb{C}`$ by $`G`$:

- $`c\,c = 1`$: the skew group ring, $`M_2(\mathbb{R})`$;
- $`c\,c = -1`$: put $`j = c`$ and $`k = ic`$; then $`i^2 = j^2 = -1`$ and $`ij = -ji = k`$, Hamilton's quaternions $`\mathbb{H}`$.

The code multiplies all 6400 box pairs both ways, by the twisted rule and by Hamilton's table, and they agree. Among those pairs, $`\mathbb{C} \ast G`$ has 256 zero products and $`\mathbb{H}`$ has none.

The general statement, that crossed products of $`L`$ by $`G`$ up to rescaling are $`H^2(G, L^\times)`$ and are the classes of the Brauer group split by $`L`$, is proved on [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md). This card supplies the ring each class is built from.

### Step 6: Maschke's theorem by averaging

**Theorem.** Let $`G`$ be finite, acting on $`R`$, with $`\lvert G\rvert`$ invertible in $`R`$. Let $`N`$ be an $`R \ast G`$-submodule of $`M`$ that has a complement as an $`R`$-module. Then it has a complement as an $`R \ast G`$-module. If $`R`$ is a field, or any **semisimple** ring (every module splits into simple pieces), then $`R \ast G`$ is semisimple.

The proof is the averaging of [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md), with one new check. Let $`p`$ project $`M`$ onto $`N`$, $`R`$-linearly, and average: $`p' = \tfrac{1}{\lvert G\rvert} \sum g\, p\, g^{-1}`$.

- **$`p'`$ commutes with each $`h`$**: $`h\, p'\, h^{-1}`$ runs over the same sum.
- **$`p'`$ commutes with each $`r`$**: $`g\, p\, g^{-1}(r\, m) = g\big(g^{-1}(r)\, p(g^{-1} m)\big) = r\, g\, p\, g^{-1}(m)`$, using the skew rule twice.
- **$`p'`$ is a projection onto $`N`$**: each $`g\, p\, g^{-1}`$ fixes $`N`$ and lands in it.

So the kernel of $`p'`$ is an $`R \ast G`$-complement.

**On the example.** Let $`M = \mathbb{C} \ast G`$ act on itself and $`N = \mathbb{C}(1 + c)`$. As a $`\mathbb{C}`$-module, $`N`$ has the complement $`\mathbb{C} \cdot 1`$, with projection $`p(a + bc) = b + bc`$. But $`c \cdot 1 = c`$ leaves $`\mathbb{C} \cdot 1`$, and $`p`$ does not commute with $`c`$. The average is $`p'(a + bc) = \tfrac12(a + b)(1 + c)`$. Its kernel is $`\mathbb{C}(1 - c)`$, which $`i`$ and $`c`$ both keep. So

```math
\mathbb{C} \ast G = \mathbb{C}(1 + c) \oplus \mathbb{C}(1 - c)
```

These are the two columns of $`M_2(\mathbb{R})`$, each a copy of the plane $`\mathbb{R}^2`$, as [Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md) predicts.

### Step 7: the fixed ring, stated

The **fixed ring** $`R^G`$ is the elements every $`g`$ fixes. When $`\lvert G\rvert`$ is invertible, $`e = \tfrac{1}{\lvert G\rvert}\sum_g g`$ satisfies $`e\,e = e`$, and a short computation gives $`e\, r\, e = \big(\tfrac{1}{\lvert G\rvert}\sum_g g(r)\big)\, e`$. So $`e\,(R \ast G)\,e \cong R^G`$. On the example, $`(1 + c)\, z\, (1 + c)`$ is $`2(1 + c)`$ for $`z = 1`$ and 0 for $`z = i`$: $`e\,(\mathbb{C} \ast G)\,e = \mathbb{R}\, e`$, a copy of $`\mathbb{C}^G = \mathbb{R}`$.

**Stated (Montgomery, ch. 2):** if $`\lvert G\rvert`$ is invertible in $`R`$ and $`R \ast G`$ is simple, then $`R^G`$ and $`R \ast G`$ are **Morita equivalent**: they have the same modules ([Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md)).

$`R \ast G`$ is simple when $`R`$ is simple and no $`g \ne 1`$ acts as a conjugation $`r \mapsto u r u^{-1}`$ (the action is **outer**). Here $`\mathbb{R}`$ and $`M_2(\mathbb{R})`$ fit. With the trivial action, $`\mathbb{C}[G] \cong \mathbb{C} \times \mathbb{C}`$ has two kinds of simple module while $`\mathbb{C}^G = \mathbb{C}`$ has one, so the condition matters.

The shelf's Weyl algebra is simple, and $`x \mapsto -x`$, $`d \mapsto -d`$ is an outer action of order 2, so the theorem applies to it too ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)).

### Step 8: graded rings, and where crossed products sit among them

A ring $`A`$ is **$`G`$-graded** when it is a direct sum of pieces $`A_g`$, one per group member, with $`A_g A_h \subseteq A_{gh}`$. Its piece of the identity is $`A_1`$, which here is not the Weyl algebra. It is **strongly graded** when $`A_g A_h = A_{gh}`$ for all $`g, h`$.

- A crossed product is graded with $`A_g = R\, g`$, and strongly graded, since each $`A_g`$ holds a unit: $`c\,c = \pm1`$.
- $`\mathbb{Q}[x]/(x^2)`$, graded by the two-member group $`\{1, g\}`$ with $`A_1 = \mathbb{Q}`$ and $`A_g = \mathbb{Q}x`$, is graded but not strongly: $`A_g A_g = \mathbb{Q}x^2 = 0`$, not $`A_1`$.

**Stated (Dade, 1980):** $`A`$ is strongly graded exactly when $`M \mapsto M_1`$ is an equivalence from graded $`A`$-modules to $`A_1`$-modules. In a strongly graded ring each $`A_g`$ is an invertible $`A_1`$-bimodule, a piece that can be multiplied away. That is why strongly graded rings are called **generalised crossed products**; a crossed product is the case where each $`A_g`$ is free on one unit.

**A pointer, no claims.** Let $`G = \mathbb{Z}/2`$ act on $`k[x, y]`$, over a field $`k`$ in which $`2 \ne 0`$, by $`x \mapsto -x`$, $`y \mapsto -y`$. The fixed ring is generated by $`x^2, xy, y^2`$, which satisfy $`(x^2)(y^2) = (xy)^2`$: the coordinate ring of a cone. The skew group ring $`k[x, y] \ast G`$ is where the McKay correspondence begins, matching such singularities with the group's representations ([Graded and filtered rings](04-graded-and-filtered-rings.md) carries the grading further).

---

## Worked numbers, by hand

The example is $`\mathbb{C} \ast G`$ with $`G = \{1, c\}`$, then its twist.

| Step | Arithmetic | Value |
| --- | --- | --- |
| the skew rule | $`c\, i = \bar i\, c = -i\, c`$; $`c\,c = 1`$ | basis $`1, i, c, ic`$ |
| image of $`i`$ | $`z \mapsto iz`$: $`(x, y) \mapsto (-y, x)`$ | `[[0, -1], [1, 0]]` |
| image of $`c`$ | $`(x, y) \mapsto (x, -y)`$ | `[[1, 0], [0, -1]]` |
| image of $`ic`$ | product of the two above | `[[0, 1], [1, 0]]` |
| rule kept | `[[1, 0], [0, -1]]` times `[[0, -1], [1, 0]]` is `[[0, -1], [-1, 0]]`, minus the image of $`ic`$ | $`c\, i = -i\, c`$ holds |
| independence | determinant of the four flattened images | $`-4 \ne 0`$ |
| a zero product | $`(1 + c)(1 - c) = 1 - c\,c`$ | 0, so not a division ring |
| twist $`c\,c = -1`$ | $`(1 + i + c + ic)(1 - i - c - ic)`$ = $`1 + 1 + 1 + 1`$ | 4, an inverse exists |
| rescaling | $`\lvert 1 + i\rvert^2 = 2`$, $`\lvert 1 + 2i\rvert^2 = 5`$ | $`-1 \to -2, -5`$: sign kept |
| Maschke | $`2p'(1) = 1 + c`$, $`2p'(i) = i + ic`$ | kernel $`\mathbb{C}(1 - c)`$ |
| fixed ring | $`(1 + c)\, i\, (1 + c) = i - i\,c\,c`$ | 0; only $`\mathbb{R}`$ survives |
| result | dimension 4 = 4 and injective | **$`\mathbb{C} \ast G \cong M_2(\mathbb{R})`$, and the twist is $`\mathbb{H}`$** |

The reflection and the multiplications together build every real-linear move of the plane; flipping one sign in the multiplication table builds the quaternions instead.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| twist by the non-real carry $`c\,c = i`$ | $`(c\,c)\,c = ic`$ but $`c\,(c\,c) = -ic`$ | the cocycle rule fails, so the product is not associative |
| project without averaging | $`p`$ fails to commute with $`c`$ | $`\mathbb{C} \cdot 1`$ is a $`\mathbb{C}`$-complement but $`c`$ moves it |
| Maschke with $`\lvert G\rvert = 2 = 0`$, trivial action on $`\mathbb{F}_2`$ | 2 complements of $`1 + t`$, 0 kept by $`G`$ | $`\tfrac12`$ does not exist, and no complement does either |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code stores $`a + bc`$ as four integers and multiplies by the skew rule alone. Three independent roads check it: real 2 by 2 matrix products, Hamilton's quaternion table for the twist, and a count of every element of $`L \ast G`$ against every $`\mathbb{F}_2`$-linear map for $`\mathbb{F}_4`$ and $`\mathbb{F}_8`$. The averaging, the fixed ring and the three failures are exact integer computations.

### Python

```python
# Skew group rings and crossed products -- the check behind the card.  Nothing
# is imported.  C * G, for G = {1, c} acting on C by conjugation, is stored as
# four integers (x0, x1, x2, x3) = x0 + x1 i + x2 c + x3 ic.  The skew rule
# c z = conj(z) c and the twist c c = s give every product.

def gmul(p, q):                          # Gaussian integers as pairs
    return (p[0] * q[0] - p[1] * q[1], p[0] * q[1] + p[1] * q[0])

def gadd(p, q):
    return (p[0] + q[0], p[1] + q[1])

def conj(p):
    return (p[0], -p[1])

def skew(u, v, s=(1, 0)):                # road one: (a + b c)(a2 + b2 c), with c c = s
    a, b, a2, b2 = u[:2], u[2:], v[:2], v[2:]
    return gadd(gmul(a, a2), gmul(gmul(b, conj(b2)), s)) + gadd(gmul(a, b2), gmul(b, conj(a2)))

def image(u):                            # road two: the real 2 by 2 matrix of u acting on C
    x0, x1, x2, x3 = u                   # z -> (x0 + x1 i) z + (x2 + x3 i) conj(z)
    return ((x0 + x2, -x1 + x3), (x1 + x3, x0 - x2))

def mat(m, n):
    return tuple(tuple(sum(m[r][k] * n[k][c] for k in range(2)) for c in range(2)) for r in range(2))

def hamilton(p, q):                      # road two for the twist: Hamilton's table
    a0, a1, a2, a3 = p
    b0, b1, b2, b3 = q
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3, a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1, a0*b3 + a1*b2 - a2*b1 + a3*b0)

def det(m):                              # exact determinant by cofactor expansion
    if len(m) == 1:
        return m[0][0]
    return sum((-1) ** j * m[0][j] * det([r[:j] + r[j + 1:] for r in m[1:]]) for j in range(len(m)))

def yn(claim):
    return "yes" if claim else "no"

ONE, I, C, IC, E2 = (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1), (1, 0, 1, 0)
basis, names, Z = [ONE, I, C, IC], ["1", "i", "c", "ic"], (0, 0, 0, 0)
R3 = (-1, 0, 1)
box = [(a, b, c, d) for a in R3 for b in R3 for c in R3 for d in R3 if (a, b, c, d) != Z]
print("C * G over R, basis 1, i, c, ic; rule c z = conj(z) c, c c = 1")
print(f"c i = {skew(C, I)}, -i c = {tuple(-x for x in skew(I, C))}, c c = {skew(C, C)}")
for u, n in zip(basis, names):
    print(f"phi({n}) = {[list(r) for r in image(u)]}")
hom = all(image(skew(u, v)) == mat(image(u), image(v)) for u in box for v in box)
d = det([[x for r in image(u) for x in r] for u in basis])
print(f"phi(u v) = phi(u) phi(v) for all {len(box) ** 2} pairs from the box: {yn(hom)}")
print(f"det of the 4 images as rows: {d}, so C * G = M_2(R)")
print(f"phi(1 + c) = {[list(r) for r in image(E2)]}; (1 + c)(1 - c) = {skew(E2, (1, 0, -1, 0))}")
zs = sum(1 for u in box for v in box if skew(u, v) == Z)
print(f"zero products among nonzero box pairs, C * G: {zs}")
S = (-1, 0)                              # the twist: c c = -1
tw = all(skew(u, v, S) == hamilton(u, v) for u in box for v in box)
zt = sum(1 for u in box for v in box if skew(u, v, S) == Z)
print(f"twisted by c c = -1: agrees with Hamilton's table on {len(box) ** 2} pairs: {yn(tw)}")
print(f"twisted: zero products among nonzero box pairs: {zt}; "
      f"(1 + i + c + ic)(1 - i - c - ic) = {skew((1, 1, 1, 1), (1, -1, -1, -1), S)}")
for s in (1, -1):
    sq = [skew((0, 0) + lam, (0, 0) + lam, (s, 0))[:2] for lam in [(1, 1), (2, 0), (1, 2)]]
    print(f"c c = {s}: rescaling c by 1 + i, 2, 1 + 2i gives squares {sq}")
B = (0, 1)                               # a cocycle that is not real: c c = i
lhs, rhs = skew(skew(C, C, B), C, B), skew(C, skew(C, C, B), B)
print(f"c c = i: (c c) c = {lhs}, c (c c) = {rhs}")
p = lambda u: (u[2], u[3], u[2], u[3])   # project a + b c onto C(1 + c) along C
p2 = lambda u: tuple(x + y for x, y in zip(p(u), skew(C, p(skew(C, u)))))   # 2 p'
print(f"2p' on the basis 1, i, c, ic: {[p2(u) for u in basis]}")
idem = all(p2(p2(u)) == tuple(2 * x for x in p2(u)) for u in box)
comm = all(p2(skew(g, u)) == skew(g, p2(u)) for g in (I, C) for u in box)
pcomm = all(p(skew(C, u)) == skew(C, p(u)) for u in box)
print(f"p' p' = p': {yn(idem)}; p' commutes with i and c: {yn(comm)}; p alone commutes with c: {yn(pcomm)}")
kern = [u for u in box if p2(u) == Z]
print(f"kernel of p' in the box: {len(kern)} elements, all a - a c: {yn(all(u[2:] == (-u[0], -u[1]) for u in kern))}")
print(f"(1 + c) z (1 + c) for z = 1, i, c, ic: {[skew(skew(E2, z), E2) for z in basis]}")

def ff(n, mod):                          # L = F_(2^n) = F_2[t]/(mod); sigma(x) = x^2
    def mul(a, b):
        r = 0
        for k in range(n):
            if b >> k & 1:
                r ^= a << k
        for k in range(2 * n - 2, n - 1, -1):
            if r >> k & 1:
                r ^= mod << (k - n)
        return r
    def frob(x, g):
        for _ in range(g):
            x = mul(x, x)
        return x
    q = 1 << n
    def act(co):                         # sum of a_g sigma^g, as its table of values on L
        out = []
        for x in range(q):
            y = 0
            for g, a in enumerate(co):
                y ^= mul(a, frob(x, g))
            out.append(y)
        return tuple(out)
    elems = [[]]
    for _ in range(n):
        elems = [e + [a] for e in elems for a in range(q)]
    tables = {act(e) for e in elems}
    lin = all(t[x ^ y] == t[x] ^ t[y] for t in tables for x in range(q) for y in range(q))
    mono = [(a, g) for g in range(n) for a in range(1, q)]     # a sigma^g
    def table(a, g):
        return act([a if k == g else 0 for k in range(n)])
    hom = all(table(mul(a, frob(b, g)), (g + h) % n) == tuple(table(a, g)[table(b, h)[x]] for x in range(q))
              for a, g in mono for b, h in mono)
    return len(elems), len(tables), 2 ** (n * n), lin, hom

fields = [ff(n, m) for n, m in [(2, 0b111), (3, 0b1011)]]
for n, (total, distinct, maps, lin, hom) in zip((2, 3), fields):
    print(f"F_{1 << n} * G, G cyclic of order {n}: {total} elements, {distinct} distinct maps, "
          f"{maps} F_2-linear maps; all linear: {yn(lin)}; product = composition: {yn(hom)}")
T2, N2 = ((0, 1), (1, 0)), (1, 1)        # t on F_2[G] in the basis 1, t; N = span(1 + t)
lines = [(a, b) for a in (0, 1) for b in (0, 1) if (a, b) != (0, 0)]   # over F_2 a line is one vector
comps = [v for v in lines if (v[0] * N2[1] - v[1] * N2[0]) % 2]        # independent of 1 + t
stable = [v for v in comps if tuple(sum(T2[r][k] * v[k] for k in range(2)) % 2 for r in range(2)) == v]
print(f"F_2[G], G of order 2 acting trivially: complements of span(1 + t): {len(comps)}, G-stable: {len(stable)}")
assert hom and d == -4 and zs > 0                                 # C * G = M_2(R), not a division ring
assert tw and zt == 0                                             # the twist is H, a division ring
assert lhs != rhs                                                 # a non-real cocycle breaks associativity
assert idem and comm and not pcomm and len(kern) == 8             # Maschke's averaging
assert all(f[1] == f[2] and f[3] and f[4] for f in fields)        # L * G = End_K(L), by counting
assert stable == [] and len(comps) == 2                           # Maschke fails when |G| = 0
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
C * G over R, basis 1, i, c, ic; rule c z = conj(z) c, c c = 1
c i = (0, 0, 0, -1), -i c = (0, 0, 0, -1), c c = (1, 0, 0, 0)
phi(1) = [[1, 0], [0, 1]]
phi(i) = [[0, -1], [1, 0]]
phi(c) = [[1, 0], [0, -1]]
phi(ic) = [[0, 1], [1, 0]]
phi(u v) = phi(u) phi(v) for all 6400 pairs from the box: yes
det of the 4 images as rows: -4, so C * G = M_2(R)
phi(1 + c) = [[2, 0], [0, 0]]; (1 + c)(1 - c) = (0, 0, 0, 0)
zero products among nonzero box pairs, C * G: 256
twisted by c c = -1: agrees with Hamilton's table on 6400 pairs: yes
twisted: zero products among nonzero box pairs: 0; (1 + i + c + ic)(1 - i - c - ic) = (4, 0, 0, 0)
c c = 1: rescaling c by 1 + i, 2, 1 + 2i gives squares [(2, 0), (4, 0), (5, 0)]
c c = -1: rescaling c by 1 + i, 2, 1 + 2i gives squares [(-2, 0), (-4, 0), (-5, 0)]
c c = i: (c c) c = (0, 0, 0, 1), c (c c) = (0, 0, 0, -1)
2p' on the basis 1, i, c, ic: [(1, 0, 1, 0), (0, 1, 0, 1), (1, 0, 1, 0), (0, 1, 0, 1)]
p' p' = p': yes; p' commutes with i and c: yes; p alone commutes with c: no
kernel of p' in the box: 8 elements, all a - a c: yes
(1 + c) z (1 + c) for z = 1, i, c, ic: [(2, 0, 2, 0), (0, 0, 0, 0), (2, 0, 2, 0), (0, 0, 0, 0)]
F_4 * G, G cyclic of order 2: 16 elements, 16 distinct maps, 16 F_2-linear maps; all linear: yes; product = composition: yes
F_8 * G, G cyclic of order 3: 512 elements, 512 distinct maps, 512 F_2-linear maps; all linear: yes; product = composition: yes
F_2[G], G of order 2 acting trivially: complements of span(1 + t): 2, G-stable: 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Skew group rings and crossed products -- the same check as the Python, in
// Rust.  No crates.  C * G, for G = {1, c} acting on C by conjugation, is
// stored as four integers (x0, x1, x2, x3) = x0 + x1 i + x2 c + x3 ic.  The
// skew rule c z = conj(z) c and the twist c c = s give every product.
use std::collections::HashSet;
type Q = (i64, i64, i64, i64);
type G2 = (i64, i64);
const Z: Q = (0, 0, 0, 0);

fn gmul(p: G2, q: G2) -> G2 { (p.0 * q.0 - p.1 * q.1, p.0 * q.1 + p.1 * q.0) }
fn gadd(p: G2, q: G2) -> G2 { (p.0 + q.0, p.1 + q.1) }
fn conj(p: G2) -> G2 { (p.0, -p.1) }

fn skew(u: Q, v: Q, s: G2) -> Q {         // road one: (a + b c)(a2 + b2 c), with c c = s
    let (a, b, a2, b2) = ((u.0, u.1), (u.2, u.3), (v.0, v.1), (v.2, v.3));
    let x = gadd(gmul(a, a2), gmul(gmul(b, conj(b2)), s));
    let y = gadd(gmul(a, b2), gmul(b, conj(a2)));
    (x.0, x.1, y.0, y.1)
}
fn sk(u: Q, v: Q) -> Q { skew(u, v, (1, 0)) }

fn image(u: Q) -> [[i64; 2]; 2] {         // road two: the real 2 by 2 matrix of u acting on C
    [[u.0 + u.2, -u.1 + u.3], [u.1 + u.3, u.0 - u.2]]
}
fn mat(m: [[i64; 2]; 2], n: [[i64; 2]; 2]) -> [[i64; 2]; 2] {
    let mut o = [[0; 2]; 2];
    for r in 0..2 { for c in 0..2 { o[r][c] = (0..2).map(|k| m[r][k] * n[k][c]).sum() } }
    o
}
fn hamilton(a: Q, b: Q) -> Q {            // road two for the twist: Hamilton's table
    (a.0*b.0 - a.1*b.1 - a.2*b.2 - a.3*b.3, a.0*b.1 + a.1*b.0 + a.2*b.3 - a.3*b.2,
     a.0*b.2 - a.1*b.3 + a.2*b.0 + a.3*b.1, a.0*b.3 + a.1*b.2 - a.2*b.1 + a.3*b.0)
}
fn det(m: &Vec<Vec<i64>>) -> i64 {        // exact determinant by cofactor expansion
    if m.len() == 1 { return m[0][0] }
    (0..m.len()).map(|j| {
        let minor: Vec<Vec<i64>> = m[1..].iter()
            .map(|r| r.iter().enumerate().filter(|&(k, _)| k != j).map(|(_, &x)| x).collect()).collect();
        (if j % 2 == 0 { 1 } else { -1 }) * m[0][j] * det(&minor)
    }).sum()
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn ff(n: usize, m: usize) -> (usize, usize, usize, bool, bool) {   // L = F_(2^n); sigma(x) = x^2
    let mul = |a: usize, b: usize| -> usize {
        let mut r = 0;
        for k in 0..n { if b >> k & 1 == 1 { r ^= a << k } }
        for k in (n..=2 * n - 2).rev() { if r >> k & 1 == 1 { r ^= m << (k - n) } }
        r
    };
    let frob = |mut x: usize, g: usize| { for _ in 0..g { x = mul(x, x) } x };
    let q = 1usize << n;
    let act = |co: &Vec<usize>| -> Vec<usize> {   // sum of a_g sigma^g, as its table on L
        (0..q).map(|x| co.iter().enumerate().fold(0, |y, (g, &a)| y ^ mul(a, frob(x, g)))).collect()
    };
    let mut elems: Vec<Vec<usize>> = vec![vec![]];
    for _ in 0..n {
        elems = elems.iter().flat_map(|e| (0..q).map(move |a| { let mut f = e.clone(); f.push(a); f })).collect();
    }
    let tables: HashSet<Vec<usize>> = elems.iter().map(|e| act(e)).collect();
    let lin = tables.iter().all(|t| (0..q).all(|x| (0..q).all(|y| t[x ^ y] == t[x] ^ t[y])));
    let table = |a: usize, g: usize| act(&(0..n).map(|k| if k == g { a } else { 0 }).collect());
    let mut hom = true;
    for g in 0..n { for a in 1..q { for h in 0..n { for b in 1..q {
        let (ta, tb) = (table(a, g), table(b, h));
        let comp: Vec<usize> = (0..q).map(|x| ta[tb[x]]).collect();
        hom &= table(mul(a, frob(b, g)), (g + h) % n) == comp;
    } } } }
    (elems.len(), tables.len(), 1 << (n * n), lin, hom)
}

fn main() {
    let (one, i, c, ic, e2): (Q, Q, Q, Q, Q) = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1), (1, 0, 1, 0));
    let (basis, names) = ([one, i, c, ic], ["1", "i", "c", "ic"]);
    let mut bx: Vec<Q> = vec![];
    for a in -1..=1 { for b in -1..=1 { for x in -1..=1 { for y in -1..=1 {
        if (a, b, x, y) != Z { bx.push((a, b, x, y)) } } } } }
    let pairs = bx.len() * bx.len();
    println!("C * G over R, basis 1, i, c, ic; rule c z = conj(z) c, c c = 1");
    let m = sk(i, c);
    println!("c i = {:?}, -i c = {:?}, c c = {:?}", sk(c, i), (-m.0, -m.1, -m.2, -m.3), sk(c, c));
    for k in 0..4 { println!("phi({}) = {:?}", names[k], image(basis[k])) }
    let hom = bx.iter().all(|&u| bx.iter().all(|&v| image(sk(u, v)) == mat(image(u), image(v))));
    let d = det(&basis.iter().map(|&u| image(u).iter().flatten().copied().collect()).collect());
    println!("phi(u v) = phi(u) phi(v) for all {} pairs from the box: {}", pairs, yn(hom));
    println!("det of the 4 images as rows: {}, so C * G = M_2(R)", d);
    println!("phi(1 + c) = {:?}; (1 + c)(1 - c) = {:?}", image(e2), sk(e2, (1, 0, -1, 0)));
    let zs = bx.iter().map(|&u| bx.iter().filter(|&&v| sk(u, v) == Z).count()).sum::<usize>();
    println!("zero products among nonzero box pairs, C * G: {}", zs);
    let s: G2 = (-1, 0);                   // the twist: c c = -1
    let tw = bx.iter().all(|&u| bx.iter().all(|&v| skew(u, v, s) == hamilton(u, v)));
    let zt = bx.iter().map(|&u| bx.iter().filter(|&&v| skew(u, v, s) == Z).count()).sum::<usize>();
    println!("twisted by c c = -1: agrees with Hamilton's table on {} pairs: {}", pairs, yn(tw));
    println!("twisted: zero products among nonzero box pairs: {}; (1 + i + c + ic)(1 - i - c - ic) = {:?}",
             zt, skew((1, 1, 1, 1), (1, -1, -1, -1), s));
    for sg in [1i64, -1] {
        let sq: Vec<G2> = [(1, 1), (2, 0), (1, 2)].iter()
            .map(|l: &G2| { let u = (0, 0, l.0, l.1); let w = skew(u, u, (sg, 0)); (w.0, w.1) }).collect();
        println!("c c = {}: rescaling c by 1 + i, 2, 1 + 2i gives squares {:?}", sg, sq);
    }
    let bad: G2 = (0, 1);                  // a cocycle that is not real: c c = i
    let (lhs, rhs) = (skew(skew(c, c, bad), c, bad), skew(c, skew(c, c, bad), bad));
    println!("c c = i: (c c) c = {:?}, c (c c) = {:?}", lhs, rhs);
    let p = |u: Q| -> Q { (u.2, u.3, u.2, u.3) };   // project a + b c onto C(1 + c) along C
    let p2 = |u: Q| -> Q { let (x, y) = (p(u), sk(c, p(sk(c, u)))); (x.0 + y.0, x.1 + y.1, x.2 + y.2, x.3 + y.3) };
    println!("2p' on the basis 1, i, c, ic: {:?}", basis.iter().map(|&u| p2(u)).collect::<Vec<Q>>());
    let idem = bx.iter().all(|&u| { let w = p2(u); p2(w) == (2 * w.0, 2 * w.1, 2 * w.2, 2 * w.3) });
    let comm = [i, c].iter().all(|&g| bx.iter().all(|&u| p2(sk(g, u)) == sk(g, p2(u))));
    let pcomm = bx.iter().all(|&u| p(sk(c, u)) == sk(c, p(u)));
    println!("p' p' = p': {}; p' commutes with i and c: {}; p alone commutes with c: {}", yn(idem), yn(comm), yn(pcomm));
    let kern: Vec<Q> = bx.iter().copied().filter(|&u| p2(u) == Z).collect();
    println!("kernel of p' in the box: {} elements, all a - a c: {}", kern.len(),
             yn(kern.iter().all(|u| u.2 == -u.0 && u.3 == -u.1)));
    println!("(1 + c) z (1 + c) for z = 1, i, c, ic: {:?}", basis.iter().map(|&z| sk(sk(e2, z), e2)).collect::<Vec<Q>>());
    let fields = [ff(2, 0b111), ff(3, 0b1011)];
    for (n, f) in [2usize, 3].iter().zip(fields.iter()) {
        println!("F_{} * G, G cyclic of order {}: {} elements, {} distinct maps, {} F_2-linear maps; all linear: {}; product = composition: {}",
                 1 << n, n, f.0, f.1, f.2, yn(f.3), yn(f.4));
    }
    let (t2, n2): ([[i64; 2]; 2], G2) = ([[0, 1], [1, 0]], (1, 1));   // t on F_2[G] in the basis 1, t; N = span(1 + t)
    let lines: Vec<G2> = (0..4).map(|k| (k / 2, k % 2)).filter(|&v| v != (0, 0)).collect();   // over F_2 a line is one vector
    let comps: Vec<G2> = lines.iter().copied().filter(|v| (v.0 * n2.1 - v.1 * n2.0).rem_euclid(2) != 0).collect();
    let stable: Vec<G2> = comps.iter().copied()
        .filter(|v| ((t2[0][0] * v.0 + t2[0][1] * v.1) % 2, (t2[1][0] * v.0 + t2[1][1] * v.1) % 2) == *v).collect();
    println!("F_2[G], G of order 2 acting trivially: complements of span(1 + t): {}, G-stable: {}", comps.len(), stable.len());
    assert!(hom && d == -4 && zs > 0);                           // C * G = M_2(R), not a division ring
    assert!(tw && zt == 0);                                      // the twist is H, a division ring
    assert!(lhs != rhs);                                         // a non-real cocycle breaks associativity
    assert!(idem && comm && !pcomm && kern.len() == 8);          // Maschke's averaging
    assert!(fields.iter().all(|f| f.1 == f.2 && f.3 && f.4));    // L * G = End_K(L), by counting
    assert!(stable.is_empty() && comps.len() == 2);              // Maschke fails when |G| = 0
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
C * G over R, basis 1, i, c, ic; rule c z = conj(z) c, c c = 1
c i = (0, 0, 0, -1), -i c = (0, 0, 0, -1), c c = (1, 0, 0, 0)
phi(1) = [[1, 0], [0, 1]]
phi(i) = [[0, -1], [1, 0]]
phi(c) = [[1, 0], [0, -1]]
phi(ic) = [[0, 1], [1, 0]]
phi(u v) = phi(u) phi(v) for all 6400 pairs from the box: yes
det of the 4 images as rows: -4, so C * G = M_2(R)
phi(1 + c) = [[2, 0], [0, 0]]; (1 + c)(1 - c) = (0, 0, 0, 0)
zero products among nonzero box pairs, C * G: 256
twisted by c c = -1: agrees with Hamilton's table on 6400 pairs: yes
twisted: zero products among nonzero box pairs: 0; (1 + i + c + ic)(1 - i - c - ic) = (4, 0, 0, 0)
c c = 1: rescaling c by 1 + i, 2, 1 + 2i gives squares [(2, 0), (4, 0), (5, 0)]
c c = -1: rescaling c by 1 + i, 2, 1 + 2i gives squares [(-2, 0), (-4, 0), (-5, 0)]
c c = i: (c c) c = (0, 0, 0, 1), c (c c) = (0, 0, 0, -1)
2p' on the basis 1, i, c, ic: [(1, 0, 1, 0), (0, 1, 0, 1), (1, 0, 1, 0), (0, 1, 0, 1)]
p' p' = p': yes; p' commutes with i and c: yes; p alone commutes with c: no
kernel of p' in the box: 8 elements, all a - a c: yes
(1 + c) z (1 + c) for z = 1, i, c, ic: [(2, 0, 2, 0), (0, 0, 0, 0), (2, 0, 2, 0), (0, 0, 0, 0)]
F_4 * G, G cyclic of order 2: 16 elements, 16 distinct maps, 16 F_2-linear maps; all linear: yes; product = composition: yes
F_8 * G, G cyclic of order 3: 512 elements, 512 distinct maps, 512 F_2-linear maps; all linear: yes; product = composition: yes
F_2[G], G of order 2 acting trivially: complements of span(1 + t): 2, G-stable: 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's two theorems for every finite Galois extension and every finite group, and checks the worked numbers.

- Take a finite Galois extension $`L/K`$ with group $`G`$. Then $`L \ast G \cong \mathrm{End}_K(L)`$ as rings, sending $`a\, g`$ to $`x \mapsto a\, g(x)`$.
- Take the same extension, with $`n = \lvert G\rvert`$. Then $`L \ast G`$ is the matrix ring $`M_n(K)`$.
- Suppose $`G`$ is finite, acts on a ring $`R`$, and $`\lvert G\rvert`$ is invertible in $`R`$. Then every $`R \ast G`$-submodule with an $`R`$-complement has an $`R \ast G`$-complement.
- Take the images of $`i`$ and $`c`$ in $`M_2(\mathbb{R})`$. Then their product is the image of $`ic`$, and $`c\, i = -i\, c`$ holds.
- Take the four images, flattened to rows of four. Then their determinant is $`-4`$.
- Take the images of $`1 + c`$ and $`1 - c`$. Then their product is 0.
- Take the twist $`c\,c = -1`$, Hamilton's quaternions. Then $`(1 + i + c + ic)(1 - i - c - ic) = 4`$.
- Take $`\lambda = 1 + i`$ or $`1 + 2i`$. Then $`\lvert\lambda\rvert^2`$ is 2 or 5.
- Take $`\mathbb{F}_8 \ast G`$ with $`G`$ of order 3. Then the two counts of Step 4 agree: $`8^3 = 2^9`$.
- Take $`\mathbb{F}_2`$ with $`G`$ of order 2 acting trivially. Then the line through $`1 + t`$ has 2 complement lines, and $`G`$ keeps neither.

The box products, the cocycle failure, the averaging example and the element counts are left to the Python and Rust checks.

```lean
-- Skew group rings and crossed products: for a finite Galois extension L/K with group G of order n, the skew group ring L * G is the ring End_K(L) of all K-linear maps of L, hence the matrix ring M_n(K), and when |G| is invertible in R every R * G-submodule with an R-complement has an R * G-complement (Maschke).
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.FieldTheory.Galois.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

open SkewMonoidAlgebra Quaternion

/-- For a finite Galois extension `L/K` with group `G = Gal(L/K)`, the skew group ring `L * G`
(sums `∑ a_g g` multiplied by the rule `g a = g(a) g`) is isomorphic as a ring to `End_K(L)`,
the ring of all `K`-linear maps of `L`, by the map sending `∑ a_g g` to `x ↦ ∑ a_g g(x)`. -/
theorem skewGroupRing_of_galois_equiv_end (K L : Type*) [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] :
    ∃ e : SkewMonoidAlgebra L (L ≃ₐ[K] L) ≃+* Module.End K L,
      ∀ (g : L ≃ₐ[K] L) (a x : L), e (single g a) x = a * g x := by
  classical
  let φ : SkewMonoidAlgebra L (L ≃ₐ[K] L) →+* Module.End K L :=
    liftNCRingHom (Algebra.lmul K L).toRingHom (AlgEquiv.toLinearMapHom K L) (by
      intro x y; ext z; simp [AlgEquiv.smul_def])
  have hφ : ∀ (g : L ≃ₐ[K] L) (a x : L), φ (single g a) x = a * g x := by
    intro g a x; simp [φ, liftNCRingHom]
  let v : (L ≃ₐ[K] L) → (L →ₗ[K] L) := fun g => (g : L →ₐ[K] L).toLinearMap
  have hv : LinearIndependent L v :=
    (linearIndependent_toLinearMap K L L).comp (fun g : L ≃ₐ[K] L => (g : L →ₐ[K] L))
      (fun g h hgh => AlgEquiv.coe_toAlgHom_injective hgh)
  have hlc : ∀ y, φ y = Finsupp.linearCombination L v y.coeff := by
    intro y
    induction y using SkewMonoidAlgebra.induction_on with
    | zero => simp
    | single g a => ext x; simp [hφ, v]
    | add f g hf hg => simp [hf, hg]
  let Φ : SkewMonoidAlgebra L (L ≃ₐ[K] L) →ₗ[L] Module.End K L :=
    { toFun := φ
      map_add' := φ.map_add
      map_smul' := fun c y => by
        simp only [hlc, coeff_smul, map_smul, RingHom.id_apply] }
  have inj : Function.Injective φ := by
    rw [injective_iff_map_eq_zero]
    intro y hy
    rw [hlc] at hy
    have := linearIndependent_iff.mp hv y.coeff hy
    simpa using this
  have hdim : Module.finrank L (SkewMonoidAlgebra L (L ≃ₐ[K] L)) =
      Module.finrank L (Module.End K L) := by
    rw [Module.finrank_eq_card_basis basisSingleOne, Module.finrank_linearMap_self,
      ← IsGalois.card_aut_eq_finrank, Nat.card_eq_fintype_card]
  have : Module.Finite L (SkewMonoidAlgebra L (L ≃ₐ[K] L)) := Module.Finite.of_basis basisSingleOne
  have surj : Function.Surjective φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim (f := Φ)).mp inj
  exact ⟨RingEquiv.ofBijective φ ⟨inj, surj⟩, hφ⟩

/-- The same skew group ring `L * G` is the full matrix ring `M_n(K)`, where `n = |G|`
is the order of the Galois group. -/
theorem skewGroupRing_of_galois_equiv_matrix (K L : Type*) [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] :
    Nonempty (SkewMonoidAlgebra L (L ≃ₐ[K] L) ≃+*
      Matrix (Fin (Nat.card (L ≃ₐ[K] L))) (Fin (Nat.card (L ≃ₐ[K] L))) K) := by
  obtain ⟨e, -⟩ := skewGroupRing_of_galois_equiv_end K L
  let b := Module.finBasisOfFinrankEq K L (IsGalois.card_aut_eq_finrank K L).symm
  exact ⟨e.trans (LinearMap.toMatrixAlgEquiv b).toRingEquiv⟩

/-- Maschke's theorem for skew group rings: let a finite group `G` act on a ring `R` with `|G|`
invertible in `R`, and let `M` be an `R * G`-module. If an `R * G`-submodule `N` of `M` has a
complement as an `R`-module, then it has a complement as an `R * G`-module. -/
theorem maschke_skewGroupRing {R G M : Type*} [Ring R] [Group G] [Finite G]
    [MulSemiringAction G R] (hG : IsUnit (Nat.card G : R))
    [AddCommGroup M] [Module (SkewMonoidAlgebra R G) M] [Module R M]
    [IsScalarTower R (SkewMonoidAlgebra R G) M]
    (N : Submodule (SkewMonoidAlgebra R G) M)
    (hN : ∃ P : Submodule R M, IsCompl (N.restrictScalars R) P) :
    ∃ P : Submodule (SkewMonoidAlgebra R G) M, IsCompl N P := by
  classical
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨P, hP⟩ := hN
  have hc : ∀ (r : R) (m : M), (single (1 : G) r : SkewMonoidAlgebra R G) • m = r • m := by
    intro r m
    rw [← smul_one_smul (SkewMonoidAlgebra R G) r m]
    congr 1
    rw [one_def, smul_single, smul_eq_mul, mul_one]
  let p : M →ₗ[R] M := (N.restrictScalars R).subtype ∘ₗ Submodule.projectionOnto _ P hP
  have hpN : ∀ m, p m ∈ N := fun m => (Submodule.projectionOnto _ P hP m).2
  have hpid : ∀ m ∈ N, p m = m := fun m hm => by
    simp [p, Submodule.projectionOnto_apply_of_mem_left hP
      (show m ∈ N.restrictScalars R from hm)]
  set v : R := ↑hG.unit⁻¹ with hv
  have hv1 : v * (Nat.card G : R) = 1 := hG.val_inv_mul
  have hvcomm : ∀ r : R, v * r = r * v := fun r =>
    (Commute.units_inv_left (u := hG.unit) (Nat.cast_commute _ r))
  have hgn : ∀ g : G, g • (Nat.card G : R) = Nat.card G := fun g => by
    have := map_natCast (MulSemiringAction.toRingHom G R g) (Nat.card G)
    rwa [MulSemiringAction.toRingHom_apply] at this
  have hgv : ∀ g : G, g • v = v := fun g => by
    calc g • v = (v * (Nat.card G : R)) * g • v := by rw [hv1, one_mul]
      _ = v * (g • ((Nat.card G : R) * v)) := by rw [smul_mul', hgn, mul_assoc]
      _ = v := by rw [hG.mul_val_inv, smul_one, mul_one]
  let T : G → M → M := fun g m => (single g (1 : R) : SkewMonoidAlgebra R G) • m
  have hT : ∀ (g : G) (r : R) (m : M), T g (r • m) = (g • r) • T g m := by
    intro g r m
    simp only [T]
    rw [← hc, ← hc, ← mul_smul, ← mul_smul, single_mul_single, single_mul_single]
    simp
  have hTT : ∀ (g h : G) (m : M), T g (T h m) = T (g * h) m := by
    intro g h m
    simp only [T]
    rw [← mul_smul, single_mul_single]
    simp
  have hT1 : ∀ m, T 1 m = m := fun m => by simp [T]
  let q0 : M → M := fun m => v • ∑ g : G, T g (p (T g⁻¹ m))
  have hq0r : ∀ (r : R) (m : M), q0 (r • m) = r • q0 m := by
    intro r m
    simp only [q0, hT, map_smul, Finset.smul_sum, smul_smul, mul_inv_cancel,
      one_smul, hvcomm]
  have hq0T : ∀ (h : G) (m : M), q0 (T h m) = T h (q0 m) := by
    intro h m
    simp only [q0, hTT]
    rw [← Equiv.sum_comp (Equiv.mulLeft h)]
    simp only [Equiv.coe_mulLeft, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
    simp only [← hTT h, hT, hgv]
    simp only [T, Finset.smul_sum]
  have hq0add : ∀ x y, q0 (x + y) = q0 x + q0 y := fun x y => by
    simp [q0, T, smul_add, map_add, Finset.sum_add_distrib]
  let q : M →ₗ[SkewMonoidAlgebra R G] M :=
    { toFun := q0
      map_add' := hq0add
      map_smul' := fun a m => by
        induction a using SkewMonoidAlgebra.induction_on with
        | zero => simp [q0, T]
        | single g r =>
          have hs : (single g r : SkewMonoidAlgebra R G) = single 1 r * single g 1 := by simp
          rw [hs, RingHom.id_apply, mul_smul, mul_smul, hc, hc, hq0r]
          exact congrArg _ (hq0T g m)
        | add a b ha hb =>
          simp only [RingHom.id_apply] at ha hb ⊢
          rw [add_smul, hq0add, ha, hb, add_smul] }
  have hqN : ∀ m, q m ∈ N := by
    intro m
    show v • _ ∈ N
    rw [← hc]
    exact N.smul_mem _ (N.sum_mem fun g _ => N.smul_mem _ (hpN _))
  have hqid : ∀ m ∈ N, q m = m := by
    intro m hm
    show v • _ = m
    have : ∀ g : G, T g (p (T g⁻¹ m)) = m := fun g => by
      rw [hpid _ (N.smul_mem _ hm), hTT, mul_inv_cancel, hT1]
    simp only [this, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card,
      ← Nat.cast_smul_eq_nsmul R, smul_smul, hv1, one_smul]
  let f : M →ₗ[SkewMonoidAlgebra R G] N := q.codRestrict N hqN
  exact ⟨LinearMap.ker f, LinearMap.isCompl_of_proj (f := f) fun x => Subtype.ext (hqid x x.2)⟩

/-! Worked numbers for `C * G = M_2(R)`, `G = {1, c}`: the images of `1, i, c, ic` are the
real matrices `[[1,0],[0,1]]`, `[[0,-1],[1,0]]`, `[[1,0],[0,-1]]`, `[[0,1],[1,0]]`. -/

-- image of i times image of c is the image of ic
example : !![(0 : ℤ), -1; 1, 0] * !![1, 0; 0, -1] = !![0, 1; 1, 0] := by decide

-- the skew rule c i = -i c, read in matrices
example : !![(1 : ℤ), 0; 0, -1] * !![0, -1; 1, 0] = -!![0, 1; 1, 0] := by decide

-- the four images, flattened to rows, have determinant -4
example : !![(1 : ℤ), 0, 0, 1; 0, -1, 1, 0; 1, 0, 0, -1; 0, 1, 1, 0].det = -4 := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

-- (1 + c)(1 - c) = 0: images [[2,0],[0,0]] and [[0,0],[0,2]]
example : !![(2 : ℤ), 0; 0, 0] * !![0, 0; 0, 2] = 0 := by decide

-- the twist c c = -1 is Hamilton's quaternions: (1 + i + j + k)(1 - i - j - k) = 4
example : (⟨1, 1, 1, 1⟩ : ℍ[ℤ]) * ⟨1, -1, -1, -1⟩ = ⟨4, 0, 0, 0⟩ := by
  ext <;> simp

-- rescaling c by 1 + i or 1 + 2i multiplies the carry by |λ|^2 = 2 or 5
example : Zsqrtd.norm (⟨1, 1⟩ : GaussianInt) = 2 ∧ Zsqrtd.norm (⟨1, 2⟩ : GaussianInt) = 5 := by
  decide

-- F_8 * G with G of order 3: 8^3 = 512 elements, and 2^(3*3) = 512 F_2-linear maps of F_8
example : (8 : ℕ) ^ 3 = 2 ^ (3 * 3) := by norm_num

-- Maschke fails over F_2 for G of order 2 acting trivially: span(1 + t) has 2 complement
-- lines, and none is fixed by t (which swaps the coordinates)
example :
    ((Finset.univ : Finset (ZMod 2 × ZMod 2)).filter
      (fun v => v.1 * 1 - v.2 * 1 ≠ 0)).card = 2 ∧
    ((Finset.univ : Finset (ZMod 2 × ZMod 2)).filter
      (fun v => v.1 * 1 - v.2 * 1 ≠ 0 ∧ (v.2, v.1) = v)).card = 0 := by
  decide

#print axioms skewGroupRing_of_galois_equiv_end
#print axioms skewGroupRing_of_galois_equiv_matrix
#print axioms maschke_skewGroupRing
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'skewGroupRing_of_galois_equiv_end' depends on axioms: [propext, Classical.choice, Quot.sound]
'skewGroupRing_of_galois_equiv_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
'maschke_skewGroupRing' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: what does $`c\,c = -1`$ do to the matrix road?** Change the default `s=(1, 0)` in `skew` to `s=(-1, 0)`. The matrix road no longer matches, and the first assert stops the run: the quaternions have no zero products, while the matrices have 256 in the box.
> - **Guess first: does a carry of 2 work?** Set `B = (2, 0)`. A real carry obeys the cocycle rule, so both groupings print `(0, 0, 2, 0)` and the associativity assert stops the run.
> - **Guess first: is Frobenius needed?** In `frob`, replace `mul(x, x)` by `x`, so every $`\sigma^g`$ is the identity. The 512 elements give only 8 distinct maps, and the counting assert stops the run.
> - **Guess first: does averaging over half the group work?** In `p2`, replace `skew(C, p(skew(C, u)))` by `p(u)`, so `p2` is twice the unaveraged `p`. It is still a projection, but it no longer commutes with $`c`$, and the Maschke assert stops the run.

---

## The usual mistake

> [!warning]
> **Writing $`g\, s = s\, g`$.** In $`R \ast G`$ a group member does not commute with ring elements: it changes them on the way past. Forget that, and $`\mathbb{C} \ast G`$ becomes the commutative group ring $`\mathbb{C}[G] \cong \mathbb{C} \times \mathbb{C}`$, which is commutative and so cannot be $`M_2(\mathbb{R})`$. The skew rule $`c\, i = -i\, c`$ is the whole point.
>
> Smaller traps:
> - **A carry that the group moves.** Over $`\mathbb{C}`$, $`c\,c = i`$ looks harmless, but $`c`$ moves $`i`$ to $`-i`$: the two groupings give $`ic`$ and $`-ic`$.
> - **Treating every carry as a new ring.** $`c\,c = -2`$ and $`c\,c = -5`$ are $`\mathbb{H}`$ again, after rescaling $`c`$ by $`1 + i`$ or $`1 + 2i`$.
> - **Reading Maschke's condition as necessary.** $`\mathbb{F}_4 \ast G`$ is $`M_2(\mathbb{F}_2)`$, semisimple, though 2 = 0 there; the trivial action on $`\mathbb{F}_2`$ is what fails.

---

## Where you meet it in real life

- **Time reversal in quantum mechanics.** The time-reversal operator $`T`$ is antilinear: $`T\, i = -i\, T`$, the rule of $`c`$. A system with $`T^2 = 1`$ is a module over $`\mathbb{C} \ast G = M_2(\mathbb{R})`$ and has a real structure. One with $`T^2 = -1`$, an electron's spin, is a module over $`\mathbb{H}`$, so its energy levels come in pairs: Kramers degeneracy.
- **Galois descent.** A $`K`$-vector space is the same as an $`L`$-vector space with a compatible $`G`$-action, because $`L \ast G = M_n(K)`$ is Morita equivalent to $`K`$. Number theorists use this to build objects over $`\mathbb{Q}`$ from objects over a larger field.
- **Quotient singularities.** The cone $`k[x^2, xy, y^2]`$ of Step 8 is the quotient of the plane by $`x \mapsto -x`$, $`y \mapsto -y`$. Algebraic geometers study it through $`k[x, y] \ast G`$, where the McKay correspondence begins.

> **Say it back**
> A group acting on a ring gives the skew group ring, where moving a ring element past a group member applies that member to it. For a Galois extension L/K with group G of order n, these sums act on L and give every K-linear map, so L * G is M_n(K); Dedekind's lemma gives injectivity and a dimension count does the rest. Over C with conjugation, the skew group ring is M_2(R) and twisting by c c = -1 gives the quaternions. When |G| is invertible, averaging a projection over G proves Maschke's theorem for skew group rings. Crossed products are the strongly graded rings whose pieces each hold a unit.

---

## What this builds on

- [Ore extensions](01-ore-extensions-and-skew-polynomial-rings.md): the first skew rule, $`x\, r = \sigma(r)\, x`$, with one automorphism and powers of $`x`$; here a finite group replaces the powers.
- [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md): crossed products as cocycles in $`H^2(G, L^\times)`$, and $`\mathrm{Br}(\mathbb{R}) = \mathbb{Z}/2`$.
- [Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md): a semisimple ring is a product of matrix rings, which Step 6 sees as two columns.
- [Group extensions](../10-Derived%20Functors%20and%20Derived%20Categories/12-group-extensions-and-second-cohomology.md): the carry table and its cocycle rule, which a crossed product reuses.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): Maschke's averaging proof for group algebras, extended here.
- [The Galois correspondence](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/05-galois-groups-and-the-fundamental-theorem.md): Galois extensions, their groups, and the fixed field $`L^G = K`$.

## Where this goes next

- [Graded and filtered rings](04-graded-and-filtered-rings.md): the next card; gradings by $`\mathbb{Z}`$ and filtrations, met here only as $`G`$-graded rings.
- [Hochschild cohomology](09-hochschild-cohomology.md): the deformations of a ring, where skew group rings such as $`k[x, y] \ast G`$ are standard test cases.
- [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md): the crossed products of $`\mathbb{Q}(\sqrt a)`$ by its group of order 2, one rule $`j^2 = b`$ at a time.
- [Hopf algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/07-hopf-algebras-from-groups.md): the smash product, which replaces the group by a Hopf algebra acting on a ring and contains $`R \ast G`$ as a special case.

The question this card leaves open: when $`\lvert G\rvert`$ is not invertible, which actions still make $`R \ast G`$ semisimple, as Frobenius does for $`\mathbb{F}_4`$?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Passman, Donald S. *Infinite Crossed Products*. Pure and Applied Mathematics 135, Academic Press, 1989. [Publisher page](https://shop.elsevier.com/books/infinite-crossed-products/passman/978-0-12-546390-4). Chapter 1: skew group rings, crossed products with twisted actions, and the cocycle rule.
- Montgomery, Susan. *Fixed Rings of Finite Automorphism Groups of Associative Rings*. Lecture Notes in Mathematics 818, Springer, 1980. [doi:10.1007/BFb0091561](https://doi.org/10.1007/BFb0091561). Maschke for skew group rings, the fixed ring and its Morita relation with $`R \ast G`$.
- Pierce, Richard S. *Associative Algebras*. Graduate Texts in Mathematics 88, Springer, 1982. [doi:10.1007/978-1-4757-0163-0](https://doi.org/10.1007/978-1-4757-0163-0). Crossed product algebras over a Galois extension and their link to the Brauer group.
- Dade, Everett C. "Group-graded rings and modules." *Mathematische Zeitschrift* 174 (1980): 241–262. [doi:10.1007/BF01161413](https://doi.org/10.1007/BF01161413). The criterion for strongly graded rings by graded modules.
- Năstăsescu, Constantin, and Freddy Van Oystaeyen. *Methods of Graded Rings*. Lecture Notes in Mathematics 1836, Springer, 2004. [doi:10.1007/b94904](https://doi.org/10.1007/b94904). Chapter 1: group-graded rings, strongly graded rings and crossed products as their special case.
