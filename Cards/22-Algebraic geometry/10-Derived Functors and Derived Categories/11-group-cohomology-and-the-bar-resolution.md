# Group cohomology: Ext over the group ring, computed by the bar resolution, and periodic for a finite cyclic group

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Group cohomology

---

## General Overview

A garden fence has posts one unit apart, at every whole number along a line. Its symmetries are slides by whole units and mirror flips. A flip can turn the fence about a post, or about the gap midway between two posts. Slide, flip, then slide back: the result is again a flip, and always of the same kind. So there are exactly 2 kinds of flip.

A trail of footprints in snow is different. Left and right prints alternate along the line. Its basic symmetry is a **glide**: step forward half a stride and swap left for right. Two glides make one full stride. No symmetry of the trail swaps the sides and, done twice, leaves every print where it was.

Both patterns have two layers. Underneath sit the slides, a copy of the integers $`\mathbb{Z}`$. On top sits the two-member group $`\mathbb{Z}/2 = \{1, s\}`$: keep the orientation (1) or swap it (s). Group cohomology answers "how many kinds of flip?" (degree 1) and "can a swap have order 2?" (degree 2).

The answers: for the fence, $`H^1 = \mathbb{Z}/2`$, two kinds of flip. For the footprints, $`H^2 = \mathbb{Z}/2`$, and the glide is its nonzero member. The difference between the two is how a swap acts on a slide. On the fence, a flip reverses a slide's direction. Along the trail, swapping sides leaves a slide's direction alone.

**Group cohomology $`H^n(G, M)`$, for a group $`G`$ acting on an abelian group $`M`$, measures what is lost when one takes the members of $`M`$ that $`G`$ leaves fixed; it is Ext over the group ring from $`\mathbb{Z}`$ to $`M`$, computed by one universal resolution (the bar resolution) for any group, and by a short two-step repeating resolution for a finite cyclic group.**

**What kind of fact this is:** $`H^n(G, M)`$ is a definition. That the bar resolution computes it, the degree 0 and 1 descriptions and the 2-periodic pattern for a cyclic group are theorems, proved on this card in Why it works. The checks compute these groups by up to three independent roads.

### The picture: one definition, two ways to compute it

```mermaid
flowchart TB
    A["G acts on M<br/>fence: s turns slide k into slide -k<br/>footprints: s leaves slide k alone"]
    A --> B["H^n(G, M) = Ext^n over Z[G] from Z to M"]
    B --> C["bar resolution: any group<br/>cochains are functions G^n -> M"]
    B --> D["periodic resolution: G = Z/m cyclic<br/>maps t - 1 and N, repeating"]
    C --> E["degree 0: fixed members<br/>degree 1: crossed homomorphisms<br/>degree 2: factor sets"]
    D --> F["Z/2 on Z, trivial: Z, 0, Z/2, 0, Z/2, ...<br/>Z/2 on Z, by -1: 0, Z/2, 0, Z/2, 0, ..."]
```

The left road works for every group but grows fast. The right road is short, but only a cyclic group has it. Both give the same groups.

---

## The formula

Carried over, each in one line:

- A **group action** of $`G`$ on a set is a rule $`g \cdot x`$ with $`1 \cdot x = x`$ and $`(gh) \cdot x = g \cdot (h \cdot x)`$ ([Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md)).
- $`\mathrm{Ext}^n_R(A, M)`$ is built in three moves: resolve $`A`$ by projective $`R`$-modules, apply $`\mathrm{Hom}_R(-, M)`$ (the $`R`$-linear maps into $`M`$), and measure the gaps, kernel over image ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).
- A **derived functor** extends a rule that keeps exactness on the left only into a long sequence of rules that measures the failure on the right ([Derived functors](06-derived-functors-and-delta-functors.md)). A **functor** is a rule that sends modules to modules and maps to maps, keeping composition.

New here. A **$`G`$-module** $`M`$ is an abelian group on which $`G`$ acts by additive maps: $`g \cdot (x + y) = g \cdot x + g \cdot y`$. The **group ring** $`\mathbb{Z}[G]`$ holds the integer combinations of members of $`G`$, multiplied by $`G`$'s own product. For $`G = \mathbb{Z}/2`$ its members are $`a + b\,s`$, with $`s^2 = 1`$. A $`G`$-module is the same thing as a $`\mathbb{Z}[G]`$-module.

The integers $`\mathbb{Z}`$ with every $`g`$ acting as the identity are the **trivial module**. The members of $`M`$ that every $`g`$ fixes are the **invariants** $`M^G`$. The definition:

```math
H^n(G, M) = \mathrm{Ext}^n_{\mathbb{Z}[G]}(\mathbb{Z}, M), \qquad H^0(G, M) = \mathrm{Hom}_{\mathbb{Z}[G]}(\mathbb{Z}, M) = M^G
```

**Read it aloud:** the n-th cohomology of G with coefficients in M is Ext n over the group ring, from the integers with nothing moving to M; in degree 0 it is the fixed members of M.

The **bar resolution** turns this into functions. An **n-cochain** is any function $`f : G^n \to M`$ of n members of $`G`$. Its **coboundary** $`\delta f`$ is the (n + 1)-cochain

```math
(\delta f)(g_1, \ldots, g_{n+1}) = g_1 \cdot f(g_2, \ldots, g_{n+1}) + \sum_{i=1}^{n} (-1)^i f(g_1, \ldots, g_i g_{i+1}, \ldots, g_{n+1}) + (-1)^{n+1} f(g_1, \ldots, g_n)
```

**Read it aloud:** act by the first member on the rest, then merge each neighbouring pair with alternating signs, then drop the last member.

Then $`H^n`$ is the cochains with $`\delta f = 0`$ (the **cocycles**), with those of the form $`\delta c`$ (the **coboundaries**) counted as zero. Step 3 reads degrees 0 and 1 off this formula.

For a cyclic group $`G = \mathbb{Z}/m`$ with generator $`t`$, write $`N = 1 + t + t^2 + \cdots + t^{m-1}`$, the **norm**. Then:

```math
H^0 = M^G, \qquad H^{\text{odd}} = \frac{\{x \in M : Nx = 0\}}{(t - 1)M}, \qquad H^{\text{even} \ge 2} = \frac{M^G}{NM}
```

**Read it aloud:** in odd degrees, the members the norm kills, modulo the differences t x minus x; in even degrees from 2 on, the fixed members modulo the norms.

With trivial action on $`\mathbb{Z}`$, $`t - 1`$ is 0 and $`N`$ is multiplication by m, so $`H^n(\mathbb{Z}/m, \mathbb{Z}) = \mathbb{Z}/m`$ for every even $`n \ge 2`$ and 0 for every odd n.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`g`$, $`h`$ | the group and two of its members | $`\mathbb{Z}/2 = \{1, s\}`$: keep or swap | a bigger group, bigger cochain tables |
| $`M`$ | a $`G`$-module: an abelian group that $`G`$ moves additively | the slides $`\mathbb{Z}`$; $`s`$ acts by −1 (fence) or by 1 (footprints) | — |
| $`\mathbb{Z}[G]`$ | the group ring: integer combinations of members of $`G`$ | $`a + b\,s`$ with $`s^2 = 1`$ | — |
| $`\mathbb{Z}`$, $`\varepsilon`$ | the trivial module; the map $`\mathbb{Z}[G] \to \mathbb{Z}`$ adding the coefficients | $`\varepsilon(a + b\,s) = a + b`$ | — |
| $`M^G`$, $`\varphi`$ | the invariants: members every $`g`$ fixes; a $`\mathbb{Z}[G]`$-linear map $`\mathbb{Z} \to M`$, set by the invariant $`\varphi(1)`$ | 0 on the fence; all of $`\mathbb{Z}`$ on the trail | — |
| $`H^n(G, M)`$ | the n-th cohomology group | fence: $`H^1 = \mathbb{Z}/2`$; trail: $`H^2 = \mathbb{Z}/2`$ | — |
| $`f`$, $`c`$, $`\delta`$ | a cochain (function $`G^n \to M`$), a cochain one degree lower, the coboundary | $`f(s) = a`$; $`f(s, s) = 1`$ | — |
| $`B_n`$, $`[g_1 \mid \cdots \mid g_n]`$, $`d`$, $`\theta`$ | the bar resolution's n-th free module, its basis symbols, its map down one degree, and the contracting homotopy one degree up | $`B_1`$ is free on $`[1]`$ and $`[s]`$ | n up, $`\lvert G \rvert^n`$ symbols |
| $`m`$, $`t`$ | the order of a cyclic group and its generator | $`m = 2`$, $`t = s`$ | $`H^{\text{even}}(\mathbb{Z}/m, \mathbb{Z}) = \mathbb{Z}/m`$ grows |
| $`N`$ | the norm $`1 + t + \cdots + t^{m-1}`$ | on the trail, 2; on the fence, 0 | — |
| $`a`$, $`k`$ | the flip $`x \mapsto a - x`$, centred at $`a/2`$; a slide $`x \mapsto x + k`$ | a even: on a post; a odd: between posts | — |
| $`\mathbb{F}_2`$; $`\sigma`$, $`\beta`$ | the integers mod 2; in Hilbert 90, the generating field symmetry and a nonzero field element | $`H^n(\mathbb{Z}/2, \mathbb{F}_2) = \mathbb{F}_2`$ for every n | — |

### When it holds

- **$`G`$ acts by additive maps, compatibly with its product.** If $`(gh) \cdot x \ne g \cdot (h \cdot x)`$, then $`\delta\delta f`$ need not be 0 and nothing is defined.
- **Ext is taken over $`\mathbb{Z}[G]`$, not over $`\mathbb{Z}`$.** Over $`\mathbb{Z}`$ the integers resolve themselves, and $`\mathrm{Ext}^n_{\mathbb{Z}}(\mathbb{Z}, \mathbb{Z})`$ reads Z, 0, 0: the $`\mathbb{Z}/2`$ in degree 2 is lost.
- **The first slot is the trivial module $`\mathbb{Z}`$.** That is what makes degree 0 the invariants. Ext from the free module $`\mathbb{Z}[G]`$ is zero above degree 0.
- **The 2-periodic formula needs a finite cyclic group.** The Klein four group $`\mathbb{Z}/2 \times \mathbb{Z}/2`$ is not cyclic: on $`\mathbb{Z}`$ its $`H^2`$ is $`\mathbb{Z}/2 + \mathbb{Z}/2`$ and its $`H^3`$ is $`\mathbb{Z}/2`$, not 0.

---

## Why it works

### Step 0: fixed members are a lossy measurement

Taking invariants, $`M \mapsto M^G`$, keeps exactness on the left but not on the right. One short exact sequence shows the loss.

Map $`\mathbb{Z}[G] \to \mathbb{Z}`$ by $`\varepsilon(a + b\,s) = a + b`$, for $`G = \mathbb{Z}/2`$. Its kernel is the multiples of $`1 - s`$, and $`s`$ sends $`1 - s`$ to $`s - 1`$, its negative. So the kernel is $`\mathbb{Z}`$ with $`s`$ acting by −1: the fence's module. That gives the exact sequence

```math
0 \to \mathbb{Z}_{\text{fence}} \to \mathbb{Z}[G] \xrightarrow{\;\varepsilon\;} \mathbb{Z} \to 0
```

Now take invariants. The fence module has none: only 0 is its own negative. In $`\mathbb{Z}[G]`$ the invariants are the multiples of $`N = 1 + s`$, and $`\varepsilon(1 + s) = 2`$. So on invariants the last map hits only the even numbers. The odd numbers are lost.

That loss, $`\mathbb{Z}/2`$, is $`H^1(G, \mathbb{Z}_{\text{fence}})`$: the fence's two kinds of flip. Group cohomology is the right derived functor of invariants. It records every loss of this kind, degree by degree.

### Step 1: invariants are Hom from the trivial module

A $`\mathbb{Z}[G]`$-linear map $`\varphi : \mathbb{Z} \to M`$ is fixed by $`\varphi(1)`$. Linearity forces $`g \cdot \varphi(1) = \varphi(g \cdot 1) = \varphi(1)`$. So $`\varphi(1)`$ is an invariant, and every invariant gives such a map. Hence $`M^G = \mathrm{Hom}_{\mathbb{Z}[G]}(\mathbb{Z}, M)`$.

The derived functors of $`\mathrm{Hom}(\mathbb{Z}, -)`$ are $`\mathrm{Ext}^n(\mathbb{Z}, -)`$ ([Derived functors](06-derived-functors-and-delta-functors.md)). That is the definition. Any projective resolution of $`\mathbb{Z}`$ over $`\mathbb{Z}[G]`$ computes it, and two resolutions give the same groups by the comparison theorem ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md), Step 3). The rest of the card builds two resolutions.

### Step 2: the bar resolution, one for every group

Let $`B_n`$ be the free $`\mathbb{Z}[G]`$-module on symbols $`[g_1 \mid \cdots \mid g_n]`$, one for each list of n members. $`B_0`$ is free on the empty symbol $`[\,]`$ and maps onto $`\mathbb{Z}`$ by $`\varepsilon`$. The map $`d : B_n \to B_{n-1}`$ is

```math
d[g_1 \mid \cdots \mid g_n] = g_1 [g_2 \mid \cdots \mid g_n] + \sum_{i=1}^{n-1} (-1)^i [g_1 \mid \cdots \mid g_i g_{i+1} \mid \cdots \mid g_n] + (-1)^n [g_1 \mid \cdots \mid g_{n-1}]
```

**Read it aloud:** peel the first member off as a coefficient, merge each neighbouring pair with alternating signs, then drop the last member.

Two facts make it a resolution. First, $`dd = 0`$: each term of $`dd`$ appears twice with opposite signs. Second, it is exact. Over $`\mathbb{Z}`$ alone (forgetting the action), there is a map one step up, $`\theta(g_0 [g_1 \mid \cdots \mid g_n]) = [g_0 \mid g_1 \mid \cdots \mid g_n]`$, with $`d\theta + \theta d = 1`$. A map like that, a **contracting homotopy**, forces every cycle to be a boundary.

A $`\mathbb{Z}[G]`$-linear map out of a free module is fixed by its values on the basis. So $`\mathrm{Hom}_{\mathbb{Z}[G]}(B_n, M)`$ is the set of all functions $`f : G^n \to M`$. Running $`d`$ backwards gives the coboundary $`\delta`$ in The formula. This is why group cohomology can be computed with tables of numbers.

<details>
<summary>Detailed proof: the contracting homotopy and dd = 0</summary>

Work over $`\mathbb{Z}`$, where $`B_n`$ is free on the symbols $`g_0 [g_1 \mid \cdots \mid g_n]`$. Write such a symbol as the list $`(g_0, g_1, \ldots, g_n)`$. In this notation $`d`$ merges neighbours: for i = 1 to n, one term merges $`g_{i-1}`$ and $`g_i`$, with sign $`(-1)^{i-1}`$, and a last term drops $`g_n`$, with sign $`(-1)^n`$.

Define $`\theta(g_0, \ldots, g_n) = (1, g_0, \ldots, g_n)`$ and $`\theta`$ on $`\mathbb{Z}`$ by $`\theta(1) = [\,]`$. Then $`d \theta(g_0, \ldots, g_n)`$ begins with the term that merges the new 1 into $`g_0`$, which is $`(g_0, \ldots, g_n)`$ itself. Every later term of $`d\theta`$ is $`\theta`$ applied to a term of $`d`$, with the opposite sign. So

$`\displaystyle d \theta + \theta d = 1.`$

If $`dz = 0`$, then $`z = d(\theta z) + \theta(dz) = d(\theta z)`$, a boundary. So the complex is exact over $`\mathbb{Z}`$, and exactness does not depend on the ring.

That $`dd = 0`$ is a sign count: each double merge appears twice, with opposite signs (Brown, Chapter I, Section 5).

</details>

### Step 3: degrees 0 and 1, read off the fence

**Degree 0.** A 0-cochain is one member $`c`$ of $`M`$, and $`(\delta c)(g) = g \cdot c - c`$. Its kernel is the invariants. On the fence, $`s \cdot c - c = -2c`$, which is 0 only for $`c = 0`$. So $`H^0 = 0`$.

**Degree 1.** A 1-cochain is a function $`f`$ on $`G`$. The formula gives $`(\delta f)(g, h) = g \cdot f(h) - f(gh) + f(g)`$. So $`\delta f = 0`$ says $`f(gh) = f(g) + g \cdot f(h)`$: a **crossed homomorphism**. The image of $`\delta`$ from degree 0 is the **principal** ones, $`f(g) = g \cdot c - c`$.

On the fence, a crossed homomorphism has $`f(1) = 0`$ and $`f(s) = a`$ for any whole number a. The condition at $`(s, s)`$ reads $`0 = a + (-a)`$, always true. The principal ones have $`f(s) = -2c`$, the even numbers. So

```math
H^1(\mathbb{Z}/2, \mathbb{Z}_{\text{fence}}) = \mathbb{Z} / 2\mathbb{Z} = \mathbb{Z}/2
```

Here is the geometry. The crossed homomorphism with $`f(s) = a`$ is the flip $`x \mapsto a - x`$. Slide by k, flip, slide back by k, and the result is $`x \mapsto (a + 2k) - x`$. So sliding changes a by an even number, exactly the principal crossed homomorphisms. a even means a flip about a post. a odd means a flip about a gap. The check composes these maps directly and finds 2 classes.

On the trail, $`s`$ acts as the identity, and a crossed homomorphism is an ordinary homomorphism $`\mathbb{Z}/2 \to \mathbb{Z}`$. The only one is 0, since $`2 f(s) = f(1) = 0`$. So $`H^1(\mathbb{Z}/2, \mathbb{Z}) = 0`$.

### Step 4: degree 2, read off the footprints

A 2-cochain is a table $`f(g, h)`$. A 2-cocycle is a **factor set**: it records what composing two lifted symmetries leaves over in $`M`$. On the trail, lift $`s`$ to the glide. Two glides make one stride, so $`f(s, s) = 1`$ and every other entry is 0.

Is $`f`$ a coboundary? For a 1-cochain $`c`$, the formula gives $`(\delta c)(1, 1) = c(1)`$, so matching $`f(1, 1) = 0`$ forces $`c(1) = 0`$. Then $`(\delta c)(s, s) = 2\,c(s)`$, always even. It can never be 1. So $`f`$ is a nonzero class in $`H^2(\mathbb{Z}/2, \mathbb{Z}) = \mathbb{Z}/2`$, and the trail's symmetry group does not split.

The general dictionary, $`H^2`$ as the extensions of $`G`$ by $`M`$, is the subject of Group extensions, a later card on this shelf. The fence's $`H^2`$ is 0, so its group splits: a flip about a post has order 2.

### Step 5: for a cyclic group, a resolution that repeats

The bar resolution grows like $`\lvert G \rvert^n`$. A finite cyclic group $`G = \mathbb{Z}/m`$, with generator $`t`$, has a resolution with one copy of $`\mathbb{Z}[G]`$ in every degree:

```math
\cdots \xrightarrow{\;t - 1\;} \mathbb{Z}[G] \xrightarrow{\;N\;} \mathbb{Z}[G] \xrightarrow{\;t - 1\;} \mathbb{Z}[G] \xrightarrow{\;\varepsilon\;} \mathbb{Z} \to 0
```

**Read it aloud:** multiplication by t minus 1, then by the norm, then by t minus 1 again, alternating forever, ending in the coefficient sum.

It is exact because of two facts about $`\mathbb{Z}[G]`$, proved in the fold:

- $`(t - 1)x = 0`$ exactly when $`x`$ is a multiple of $`N`$: all coefficients equal.
- $`Nx = 0`$ exactly when $`x`$ is a multiple of $`t - 1`$: coefficients adding to 0.

And $`(t - 1)N = t^m - 1 = 0`$, so each map kills the image of the one before.

Apply $`\mathrm{Hom}_{\mathbb{Z}[G]}(-, M)`$. Since $`\mathrm{Hom}(\mathbb{Z}[G], M) = M`$ (a map is fixed by where 1 goes), the complex becomes

```math
M \xrightarrow{\;t - 1\;} M \xrightarrow{\;N\;} M \xrightarrow{\;t - 1\;} M \xrightarrow{\;N\;} \cdots
```

Reading kernels over images gives the three formulas in The formula. Degree 0 has nothing arriving, so it is the kernel of $`t - 1`$, the invariants. From then on the pattern repeats with period 2.

<details>
<summary>Detailed proof: the two kernels in Z[G]</summary>

Write $`x = \sum_{i=0}^{m-1} x_i t^i`$. Multiplying by $`t`$ shifts the coefficients round by one place. So $`(t - 1)x = 0`$ means $`x_{i-1} = x_i`$ for every i, with indices read modulo m. All coefficients are equal, and $`x = x_0 N`$.

Next, $`N t^i = N`$ for every i, so

$`\displaystyle N x = \Big(\sum_{i} x_i\Big) N.`$

This is 0 exactly when the coefficients add to 0. Such an $`x`$ is a multiple of $`t - 1`$: write $`y_j = -(x_0 + x_1 + \cdots + x_j)`$, then $`(t - 1)\sum_j y_j t^j`$ has i-th coefficient $`y_{i-1} - y_i = x_i`$, where $`y_{-1} = y_{m-1} = 0`$ because the sum is 0.

Finally, $`\varepsilon`$ is onto, and its kernel is the coefficients adding to 0, which is the image of $`t - 1`$. So the sequence is exact at every place.

</details>

### Step 6: three neighbours, read through the formula

- **The house example.** With coefficients $`\mathbb{F}_2`$ (the integers mod 2), $`t - 1`$ and $`N = 2`$ both act as 0, so every $`H^n(\mathbb{Z}/2, \mathbb{F}_2)`$ is $`\mathbb{F}_2`$. In $`\mathbb{F}_2[\mathbb{Z}/2]`$, $`(t - 1)^2 = t^2 - 2t + 1 = 2 - 2t = 0`$. So with $`x = t - 1`$ the group ring is $`\mathbb{F}_2[x]/(x^2)`$, the shelf's house ring, and this is its "Ext is $`\mathbb{F}_2`$ in every degree". The Yoneda product that makes it a polynomial ring is on [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md).
- **Maschke's theorem.** In even degrees $`N`$ acts on $`M^G`$ as m, and in general $`\lvert G \rvert`$ times any class of degree at least 1 is 0 (Brown, Chapter III, Section 10). If $`\lvert G \rvert`$ is invertible in $`M`$, everything above degree 0 vanishes: $`\mathbb{Z}/2`$ on $`\mathbb{Z}/3`$ gives 0, 0. For two representations over a field whose characteristic does not divide $`\lvert G \rvert`$, Ext¹ between them over the group ring is an $`H^1`$ of this kind, so it vanishes. Then every kept subspace has a kept partner. That is [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)'s averaging proof, seen as a vanishing.
- **Hilbert's Theorem 90.** For a cyclic field extension with group generated by $`\sigma`$, take $`M`$ to be the nonzero elements under multiplication. The odd-degree formula reads: norm 1 modulo the ratios $`\sigma(\beta)/\beta`$. Hilbert 90 says this is trivial, $`H^1 = 0`$. It is proved on [Kummer and Artin-Schreier](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/11-kummer-theory-and-hilbert-90.md).

---

## Worked numbers, by hand

$`G = \mathbb{Z}/2 = \{1, s\}`$, $`M = \mathbb{Z}`$, by the periodic resolution. Here $`\ker`$ is the kernel (what a map sends to 0) and $`\mathrm{im}`$ the image (what it hits).

| Step | Arithmetic | Value |
| --- | --- | --- |
| trail: $`t - 1`$ on $`\mathbb{Z}`$ | $`s \cdot x - x = x - x`$ | 0 |
| trail: $`N`$ on $`\mathbb{Z}`$ | $`x + s \cdot x = 2x`$ | 2 |
| trail: $`H^0`$ | $`\ker 0`$ | $`\mathbb{Z}`$ |
| trail: $`H^1`$, $`H^3`$, … | $`\ker 2 \,/\, \mathrm{im}\, 0 = 0 / 0`$ | 0 |
| trail: $`H^2`$, $`H^4`$, … | $`\ker 0 \,/\, \mathrm{im}\, 2 = \mathbb{Z}/2\mathbb{Z}`$ | **$`\mathbb{Z}/2`$** |
| fence: $`t - 1`$ on $`\mathbb{Z}`$ | $`-x - x`$ | −2 |
| fence: $`N`$ on $`\mathbb{Z}`$ | $`x + (-x)`$ | 0 |
| fence: $`H^0`$ | $`\ker(-2)`$ | 0 |
| fence: $`H^1`$, $`H^3`$, … | $`\ker 0 \,/\, \mathrm{im}(-2) = \mathbb{Z}/2\mathbb{Z}`$ | **$`\mathbb{Z}/2`$** |
| fence: $`H^2`$, $`H^4`$, … | $`\ker(-2) \,/\, \mathrm{im}\, 0 = 0 / 0`$ | 0 |
| fence, by crossed homomorphisms | $`f(s) = a`$ in $`-4, \ldots, 4`$: 9 of them; principal: −4, −2, 0, 2, 4 | 2 classes |
| trail, by the factor set | $`(\delta c)(s, s) = 2c(s)`$: 0, 2, 4, 6 for $`c(s)`$ = 0 to 3 | never 1 |

The fence has two kinds of flip, and the trail's glide cannot be made into a swap of order 2. Both answers are a $`\mathbb{Z}/2`$: in degree 1 for the fence, in degree 2 for the trail.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Ignore the −1 twist on the fence | $`H^1 = 0`$: one kind of flip, not 2 | trivial action makes a crossed homomorphism an ordinary one, and $`\mathbb{Z}/2 \to \mathbb{Z}`$ has only 0 |
| Take Ext over $`\mathbb{Z}`$, not $`\mathbb{Z}[G]`$ | $`\mathrm{Ext}^n_{\mathbb{Z}}(\mathbb{Z}, \mathbb{Z})`$ = Z, 0, 0: $`H^2`$ reads 0, truth $`\mathbb{Z}/2`$ | the group never enters; $`\mathbb{Z}`$ is free over $`\mathbb{Z}`$ |
| Read $`\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2, \mathbb{Z}) = \mathbb{Z}/2`$ as $`H^1(\mathbb{Z}/2, \mathbb{Z})`$ | $`\mathbb{Z}/2`$ in degree 1; truth 0 in degree 1, $`\mathbb{Z}/2`$ in degree 2 | the group sits in the ring, not in the first slot |
| Stop the periodic resolution after $`t - 1`$ (drop $`N`$) | $`H^1(\mathbb{Z}/2, \mathbb{Z}) = \mathbb{Z}`$, truth 0 | $`\mathbb{Z}[G] \xrightarrow{t-1} \mathbb{Z}[G]`$ has kernel $`N\mathbb{Z}[G]`$, so it is not a resolution |
| Use the 2-periodic pattern for the Klein four group | $`H^3 = 0`$; truth $`\mathbb{Z}/2`$, and $`H^2 = \mathbb{Z}/2 + \mathbb{Z}/2`$ | it is not cyclic; the bar road finds the true groups |

The code prints all five.

---

## Code, from first principles, and it actually runs

The code computes $`H^n(G, M)`$ by three roads that share no step. The periodic road reads kernels over images of $`t - 1`$ and $`N`$. The bar road builds every coboundary matrix as a table of integers and reduces it to Smith normal form ([Smith normal form](../06-Schemes%20and%20Modern%20Language/06-smith-normal-form-and-canonical-forms.md)): a diagonal form whose entries give the ranks of kernels and the finite cyclic parts of the quotients. The brute-force road lists every cochain with values in a finite clock group such as $`\mathbb{Z}/3`$ and divides the number of cocycles by the number of coboundaries. One case, $`\mathbb{Z}/2`$ acting on $`\mathbb{Z}/8`$ by 3, gives a different answer from the trivial action, so this road tests the action too. The asserts make road 2 and road 3 agree with road 1, then read the fence and the footprints directly as maps of the line.

### Python

```python
# Group cohomology and the bar resolution -- the check behind the card.  Nothing is imported.
# H^n(G, M) = Ext^n over Z[G] from Z to M, by three roads that share no step: the 2-periodic
# resolution of a cyclic group (maps t - 1 and N), the bar resolution with every cochain
# matrix reduced to Smith form over the integers, and a brute-force count of cocycles and
# coboundaries with finite coefficients.  Then the fence and footprint friezes, and what breaks.

def gcd(a, b):
    while b:
        a, b = b, a % b
    return abs(a)

def name(free, tors):                     # an abelian group Z^free + Z/d1 + Z/d2 + ...
    parts = ["Z"] * free + ["Z/%d" % d for d in tors]
    return " + ".join(parts) if parts else "0"

def zq(kill, hit):                        # ker(times kill) / im(times hit), inside M = Z
    return "0" if kill else name(int(hit == 0), [abs(hit)] if abs(hit) > 1 else [])

def periodic(m, e, k, n):                 # Z/m, generator t acting by e on M = Z (k = 0) or Z/k
    a, b = e - 1, sum(e ** i for i in range(m))          # the maps t - 1 and N = 1 + t + ... + t^(m-1)
    kill, hit = (a, b if n else 0) if n % 2 == 0 else (b, a)   # nothing arrives in degree 0
    if k == 0:
        return zq(kill, hit)
    ker = [v for v in range(k) if kill * v % k == 0]
    size = len(ker) // len({hit * v % k for v in range(k)})
    return name(0, [size] if size > 1 else [])

def smith(A):                             # diagonal of the Smith form, as invariant factors
    A, out = [r[:] for r in A], []
    while A and A[0] and any(any(r) for r in A):
        _, i, j = min((abs(x), i, j) for i, r in enumerate(A) for j, x in enumerate(r) if x)
        A[0], A[i] = A[i], A[0]
        for r in A:
            r[0], r[j] = r[j], r[0]
        p = A[0][0]
        for i in range(1, len(A)):                       # clear column 0 with row moves
            q = A[i][0] // p
            A[i] = [x - q * y for x, y in zip(A[i], A[0])]
        for j in range(1, len(A[0])):                    # clear row 0 with column moves
            q = A[0][j] // p
            for r in A:
                r[j] -= q * r[0]
        if any(r[0] for r in A[1:]) or any(A[0][1:]):
            continue                                     # a remainder smaller than p is left: pivot on it
        out.append(abs(p))
        A = [r[1:] for r in A[1:]]
    for i in range(len(out)):
        for j in range(i + 1, len(out)):
            g = gcd(out[i], out[j])
            out[i], out[j] = g, out[i] * out[j] // g
    return out

def tuples(q, n):
    return [tuple(x // q ** i % q for i in range(n)) for x in range(q ** n)]

def bar_delta(mul, act, q, n):            # coboundary C^n -> C^(n+1); cochains are functions G^n -> M
    col = {t: c for c, t in enumerate(tuples(q, n))}
    rows = []
    for g in tuples(q, n + 1):
        r = [0] * len(col)
        r[col[g[1:]]] += act(g[0])                       # g1 . f(g2, ..., g_{n+1})
        for i in range(n):                               # (-1)^(i+1) f(..., g_i g_{i+1}, ...)
            r[col[g[:i] + (mul(g[i], g[i + 1]),) + g[i + 2:]]] += (-1) ** (i + 1)
        r[col[g[:n]]] += (-1) ** (n + 1)                 # (-1)^(n+1) f(g1, ..., gn)
        rows.append(r)
    return rows

def bar(mul, act, q, top):                # H^0 .. H^top over M = Z from the bar complex
    d = [smith(bar_delta(mul, act, q, n)) for n in range(top + 1)]
    before = lambda n: d[n - 1] if n else []
    return [name(q ** n - len(d[n]) - len(before(n)), [x for x in before(n) if x > 1]) for n in range(top + 1)]

def brute(m, e, k, n):                    # |H^n(Z/m, Z/k)|, n = 1 or 2, by listing every cochain
    def delta(f, p):                                     # f: dict on G^p -> Z/k
        return {g: (e ** g[0] * f[g[1:]] + sum((-1) ** (i + 1) * f[g[:i] + ((g[i] + g[i + 1]) % m,) + g[i + 2:]]
                for i in range(p)) + (-1) ** (p + 1) * f[g[:p]]) % k for g in tuples(m, p + 1)}
    def all_f(p):
        T = tuples(m, p)
        return [dict(zip(T, tuple(x // k ** i % k for i in range(len(T))))) for x in range(k ** len(T))]
    cocycles = sum(1 for f in all_f(n) if not any(delta(f, n).values()))
    bounds = {tuple(sorted(delta(f, n - 1).items())) for f in all_f(n - 1)}
    return cocycles // len(bounds)

cyc = lambda m: (lambda a, b: (a + b) % m)
print("1. Periodic road: H^0 .. H^6 of Z/m acting on M (t = generator, N = 1 + t + ... + t^(m-1))")
per = {}
for m, e, k, label in [(2, 1, 0, "Z/2 on Z, trivial"), (2, -1, 0, "Z/2 on Z, by -1"),
                       (3, 1, 0, "Z/3 on Z, trivial"), (2, 1, 2, "Z/2 on F2, trivial")]:
    per[label] = [periodic(m, e, k, n) for n in range(7)]
    print("%-18s t - 1 = %2d, N = %d: %s" % (label, e - 1, sum(e ** i for i in range(m)), ", ".join(per[label])))
even = [(periodic(m, 1, 0, 2), periodic(m, 1, 0, 4)) for m in range(2, 7)]
print("H^2 and H^4 of Z/m on Z, m = 2..6:", even)
assert even == [("Z/%d" % m, "Z/%d" % m) for m in range(2, 7)]
print("2. Bar road: Smith form of every coboundary matrix, cochains on G^n with values in Z")
bars = {"Z/2 on Z, trivial": bar(cyc(2), lambda g: 1, 2, 4), "Z/2 on Z, by -1": bar(cyc(2), lambda g: (-1) ** g, 2, 4),
        "Z/3 on Z, trivial": bar(cyc(3), lambda g: 1, 3, 3)}
for label, hs in bars.items():
    print("%-18s %s" % (label, ", ".join(hs)))
    assert hs == per[label][:len(hs)], label                       # road 2 against road 1
z4 = bar(cyc(4), lambda g: 1, 4, 2)
sizes = [(len(D), len(D[0])) for D in (bar_delta(cyc(4), lambda g: 1, 4, n) for n in (1, 2))]   # rows x columns
print("Z/4 on Z, trivial  " + ", ".join(z4) + "   matrix sizes: delta^1 %d x %d, delta^2 %d x %d" % (*sizes[0], *sizes[1]))
assert z4 == [periodic(4, 1, 0, n) for n in range(3)]
print("3. Brute force: every cochain with values in Z/k, |cocycles| / |coboundaries|")
for m, e, k in [(2, 1, 2), (2, -1, 4), (3, 1, 3), (2, 1, 3), (3, 1, 2), (2, 3, 8)]:
    b = [brute(m, e, k, n) for n in (1, 2)]
    p = [periodic(m, e, k, n) for n in (1, 2)]
    print("Z/%d on Z/%d, t acts by %2d: |H^1| = %d, |H^2| = %d; periodic road: %s, %s" % (m, k, e, b[0], b[1], p[0], p[1]))
    assert [name(0, [x] if x > 1 else []) for x in b] == p          # road 3 against road 1
print("F2[Z/2]: (t - 1)^2 = t^2 - 2t + 1 = %d - 2t, which is 0 mod 2" % (1 + 1))
print("4. Degree 1 and 2 read in the friezes")
crossed = [a for a in range(-4, 5) if all([0, a][(g + h) % 2] == [0, a][g] + (-1) ** g * [0, a][h] for g in (0, 1) for h in (0, 1))]
principal = sorted({(-1) * c - c for c in range(-4, 5)} & set(range(-4, 5)))
print("fence: crossed homs f(s) = a, a in -4..4:", len(crossed), "; principal f(s) = s.c - c = -2c:", principal)
comp = lambda f, g: (f[0] * g[0], f[0] * g[1] + f[1])          # affine maps x -> sign * x + shift
orbit = lambda a: frozenset(comp(comp((1, k), (-1, a)), (1, -k))[1] for k in range(-9, 10))
classes = {orbit(a) & set(range(-4, 5)) for a in range(-4, 5)}
print("fence: reflections x -> a - x, a in -4..4, conjugated by translations: %d classes" % len(classes))
assert len(classes) == 2 == len({a % 2 for a in crossed}) and per["Z/2 on Z, by -1"][1] == "Z/2"
D1 = bar_delta(cyc(2), lambda g: 1, 2, 1)                       # rows (1,1), (s,1), (1,s), (s,s)
hits = [c for c in tuples(11, 2) if [sum(x * (y - 5) for x, y in zip(r, c)) for r in D1] == [0, 0, 0, 1]]
print("footprints: f = 1 at (s, s), 0 elsewhere; coboundaries of c with -5 <= c <= 5 equal to f:", len(hits))
print("footprints: delta c at (s, s) for c(1) = 0, c(s) = 0..3:", [sum(x * y for x, y in zip(D1[3], (0, cs))) for cs in range(4)])
assert not hits and per["Z/2 on Z, trivial"][2] == "Z/2"
print("5. What breaks")
print("ignore the -1 twist on the fence: H^1 =", per["Z/2 on Z, trivial"][1], "(truth", per["Z/2 on Z, by -1"][1] + ")")
overZ = bar(cyc(1), lambda g: 1, 1, 2)                          # the trivial group: Z[G] = Z, so Ext over Z itself
print("Ext over Z, not Z[G]: Ext^0..2_Z(Z, Z) =", ", ".join(overZ), "; truth H^2 =", per["Z/2 on Z, trivial"][2])
print("Ext^1_Z(Z/2, Z) = Z/%d sits in degree 1; H^1(Z/2, Z) = %s" % (smith([[2]])[0], per["Z/2 on Z, trivial"][1]))
print("stop after t - 1 (drop N): H^1 =", zq(0, 0), "(nothing kills, t - 1 = 0 hits), truth", per["Z/2 on Z, trivial"][1])
v4 = bar(lambda a, b: a ^ b, lambda g: 1, 4, 3)
print("Klein four group Z/2 x Z/2 on Z, bar road:", ", ".join(v4))
assert v4[2] == "Z/2 + Z/2" and v4[3] == "Z/2" and overZ == [periodic(1, 1, 0, n) for n in range(3)] != per["Z/2 on Z, trivial"][:3]
print("try: H^2(Z/12, Z) = %s; Z/5 bar road %s, delta^2 with %d rows;" % (periodic(12, 1, 0, 2), ", ".join(bar(cyc(5), lambda g: 1, 5, 2)),
      len(bar_delta(cyc(5), lambda g: 1, 5, 2))), "Z/4 on F2, brute |H^1|, |H^2| = %d, %d" % (brute(4, 1, 2, 1), brute(4, 1, 2, 2)))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
1. Periodic road: H^0 .. H^6 of Z/m acting on M (t = generator, N = 1 + t + ... + t^(m-1))
Z/2 on Z, trivial  t - 1 =  0, N = 2: Z, 0, Z/2, 0, Z/2, 0, Z/2
Z/2 on Z, by -1    t - 1 = -2, N = 0: 0, Z/2, 0, Z/2, 0, Z/2, 0
Z/3 on Z, trivial  t - 1 =  0, N = 3: Z, 0, Z/3, 0, Z/3, 0, Z/3
Z/2 on F2, trivial t - 1 =  0, N = 2: Z/2, Z/2, Z/2, Z/2, Z/2, Z/2, Z/2
H^2 and H^4 of Z/m on Z, m = 2..6: [('Z/2', 'Z/2'), ('Z/3', 'Z/3'), ('Z/4', 'Z/4'), ('Z/5', 'Z/5'), ('Z/6', 'Z/6')]
2. Bar road: Smith form of every coboundary matrix, cochains on G^n with values in Z
Z/2 on Z, trivial  Z, 0, Z/2, 0, Z/2
Z/2 on Z, by -1    0, Z/2, 0, Z/2, 0
Z/3 on Z, trivial  Z, 0, Z/3, 0
Z/4 on Z, trivial  Z, 0, Z/4   matrix sizes: delta^1 16 x 4, delta^2 64 x 16
3. Brute force: every cochain with values in Z/k, |cocycles| / |coboundaries|
Z/2 on Z/2, t acts by  1: |H^1| = 2, |H^2| = 2; periodic road: Z/2, Z/2
Z/2 on Z/4, t acts by -1: |H^1| = 2, |H^2| = 2; periodic road: Z/2, Z/2
Z/3 on Z/3, t acts by  1: |H^1| = 3, |H^2| = 3; periodic road: Z/3, Z/3
Z/2 on Z/3, t acts by  1: |H^1| = 1, |H^2| = 1; periodic road: 0, 0
Z/3 on Z/2, t acts by  1: |H^1| = 1, |H^2| = 1; periodic road: 0, 0
Z/2 on Z/8, t acts by  3: |H^1| = 1, |H^2| = 1; periodic road: 0, 0
F2[Z/2]: (t - 1)^2 = t^2 - 2t + 1 = 2 - 2t, which is 0 mod 2
4. Degree 1 and 2 read in the friezes
fence: crossed homs f(s) = a, a in -4..4: 9 ; principal f(s) = s.c - c = -2c: [-4, -2, 0, 2, 4]
fence: reflections x -> a - x, a in -4..4, conjugated by translations: 2 classes
footprints: f = 1 at (s, s), 0 elsewhere; coboundaries of c with -5 <= c <= 5 equal to f: 0
footprints: delta c at (s, s) for c(1) = 0, c(s) = 0..3: [0, 2, 4, 6]
5. What breaks
ignore the -1 twist on the fence: H^1 = 0 (truth Z/2)
Ext over Z, not Z[G]: Ext^0..2_Z(Z, Z) = Z, 0, 0 ; truth H^2 = Z/2
Ext^1_Z(Z/2, Z) = Z/2 sits in degree 1; H^1(Z/2, Z) = 0
stop after t - 1 (drop N): H^1 = Z (nothing kills, t - 1 = 0 hits), truth 0
Klein four group Z/2 x Z/2 on Z, bar road: Z, 0, Z/2 + Z/2, Z/2
try: H^2(Z/12, Z) = Z/12; Z/5 bar road Z, 0, Z/5, delta^2 with 125 rows; Z/4 on F2, brute |H^1|, |H^2| = 2, 2
ALL CHECKS PASS
```

### Rust

```rust
// Group cohomology and the bar resolution -- the check behind the card.  std only.
// H^n(G, M) = Ext^n over Z[G] from Z to M, by three roads that share no step: the 2-periodic
// resolution of a cyclic group (maps t - 1 and N), the bar resolution with every cochain
// matrix reduced to Smith form over the integers, and a brute-force count of cocycles and
// coboundaries with finite coefficients.  Then the fence and footprint friezes, and what breaks.
use std::collections::{BTreeSet, HashSet};

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fdiv(a: i64, b: i64) -> i64 { let q = a / b; if a % b != 0 && ((a < 0) != (b < 0)) { q - 1 } else { q } }

fn name(free: usize, tors: Vec<i64>) -> String { // an abelian group Z^free + Z/d1 + Z/d2 + ...
    let parts: Vec<String> = vec!["Z".to_string(); free].into_iter().chain(tors.iter().map(|d| format!("Z/{}", d))).collect();
    if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
}

fn zq(kill: i64, hit: i64) -> String { // ker(times kill) / im(times hit), inside M = Z
    if kill != 0 { "0".to_string() } else { name((hit == 0) as usize, if hit.abs() > 1 { vec![hit.abs()] } else { vec![] }) }
}

fn periodic(m: u32, e: i64, k: i64, n: usize) -> String { // Z/m, t acting by e on M = Z (k = 0) or Z/k
    let (a, b) = (e - 1, (0..m).map(|i| e.pow(i)).sum::<i64>()); // the maps t - 1 and N
    let (kill, hit) = if n % 2 == 0 { (a, if n > 0 { b } else { 0 }) } else { (b, a) };
    if k == 0 { return zq(kill, hit); }
    let ker = (0..k).filter(|v| (kill * v).rem_euclid(k) == 0).count();
    let im: HashSet<i64> = (0..k).map(|v| (hit * v).rem_euclid(k)).collect();
    let size = (ker / im.len()) as i64; name(0, if size > 1 { vec![size] } else { vec![] })
}

fn smith(mut a: Vec<Vec<i64>>) -> Vec<i64> { // diagonal of the Smith form, as invariant factors
    let mut out = vec![];
    while !a.is_empty() && !a[0].is_empty() && a.iter().any(|r| r.iter().any(|&x| x != 0)) {
        let (_, i, j) = a.iter().enumerate().flat_map(|(i, r)| r.iter().enumerate().filter(|p| *p.1 != 0)
            .map(move |(j, &x)| (x.abs(), i, j))).min().unwrap();
        a.swap(0, i);
        for r in a.iter_mut() { r.swap(0, j); }
        let p = a[0][0];
        for i in 1..a.len() { // clear column 0 with row moves
            let q = fdiv(a[i][0], p);
            let top = a[0].clone();
            for (x, y) in a[i].iter_mut().zip(top) { *x = x.checked_sub(q.checked_mul(y).unwrap()).unwrap(); }
        }
        for j in 1..a[0].len() { // clear row 0 with column moves
            let q = fdiv(a[0][j], p);
            for r in a.iter_mut() { r[j] = r[j].checked_sub(q.checked_mul(r[0]).unwrap()).unwrap(); }
        }
        if a[1..].iter().any(|r| r[0] != 0) || a[0][1..].iter().any(|&x| x != 0) { continue; }
        out.push(p.abs());
        a = a[1..].iter().map(|r| r[1..].to_vec()).collect();
    }
    for i in 0..out.len() { for j in i + 1..out.len() { let g = gcd(out[i], out[j]); (out[i], out[j]) = (g, out[i] * out[j] / g); } }
    out
}

fn tuples(q: usize, n: usize) -> Vec<Vec<usize>> {
    (0..q.pow(n as u32)).map(|x| (0..n).map(|i| x / q.pow(i as u32) % q).collect()).collect()
}
fn index(t: &[usize], q: usize) -> usize { t.iter().rev().fold(0, |acc, &g| acc * q + g) }

fn bar_delta(mul: &dyn Fn(usize, usize) -> usize, act: &dyn Fn(usize) -> i64, q: usize, n: usize) -> Vec<Vec<i64>> {
    tuples(q, n + 1).iter().map(|g| { // coboundary C^n -> C^(n+1); cochains are functions G^n -> M
        let mut r = vec![0i64; q.pow(n as u32)];
        r[index(&g[1..], q)] += act(g[0]); // g1 . f(g2, ..., g_{n+1})
        for i in 0..n { // (-1)^(i+1) f(..., g_i g_{i+1}, ...)
            let t: Vec<usize> = [&g[..i], &[mul(g[i], g[i + 1])], &g[i + 2..]].concat();
            r[index(&t, q)] += if i % 2 == 0 { -1 } else { 1 };
        }
        r[index(&g[..n], q)] += if n % 2 == 0 { -1 } else { 1 }; // (-1)^(n+1) f(g1, ..., gn)
        r
    }).collect()
}

fn bar(mul: &dyn Fn(usize, usize) -> usize, act: &dyn Fn(usize) -> i64, q: usize, top: usize) -> Vec<String> {
    let d: Vec<Vec<i64>> = (0..=top).map(|n| smith(bar_delta(mul, act, q, n))).collect();
    (0..=top).map(|n| {
        let before: Vec<i64> = if n > 0 { d[n - 1].clone() } else { vec![] };
        let tors: Vec<i64> = before.iter().cloned().filter(|&x| x > 1).collect();
        name(q.pow(n as u32) - d[n].len() - before.len(), tors)
    }).collect()
}

fn brute(m: usize, e: i64, k: i64, n: usize) -> usize { // |H^n(Z/m, Z/k)|, by listing every cochain
    let delta = |f: &[i64], p: usize| -> Vec<i64> {
        tuples(m, p + 1).iter().map(|g| {
            let mut v = e.pow(g[0] as u32) * f[index(&g[1..], m)];
            for i in 0..p {
                let t: Vec<usize> = [&g[..i], &[(g[i] + g[i + 1]) % m], &g[i + 2..]].concat();
                v += if i % 2 == 0 { -f[index(&t, m)] } else { f[index(&t, m)] };
            }
            v += if p % 2 == 0 { -f[index(&g[..p], m)] } else { f[index(&g[..p], m)] };
            v.rem_euclid(k)
        }).collect()
    };
    let all_f = |p: usize| -> Vec<Vec<i64>> {
        let len = m.pow(p as u32) as u32;
        (0..k.pow(len)).map(|x| (0..len).map(|i| x / k.pow(i) % k).collect()).collect()
    };
    let cocycles = all_f(n).iter().filter(|f| delta(f, n).iter().all(|&x| x == 0)).count();
    let bounds: HashSet<Vec<i64>> = all_f(n - 1).iter().map(|f| delta(f, n - 1)).collect();
    cocycles / bounds.len()
}

fn main() {
    let (c2, c3, c4) = (|a: usize, b: usize| (a + b) % 2, |a: usize, b: usize| (a + b) % 3, |a: usize, b: usize| (a + b) % 4);
    let (triv, flip) = (|_g: usize| 1i64, |g: usize| if g % 2 == 0 { 1i64 } else { -1 });
    println!("1. Periodic road: H^0 .. H^6 of Z/m acting on M (t = generator, N = 1 + t + ... + t^(m-1))");
    let cases = [(2u32, 1i64, 0i64, "Z/2 on Z, trivial"), (2, -1, 0, "Z/2 on Z, by -1"), (3, 1, 0, "Z/3 on Z, trivial"), (2, 1, 2, "Z/2 on F2, trivial")];
    let mut per: Vec<Vec<String>> = vec![];
    for &(m, e, k, label) in cases.iter() {
        let hs: Vec<String> = (0..7).map(|n| periodic(m, e, k, n)).collect();
        println!("{:<18} t - 1 = {:>2}, N = {}: {}", label, e - 1, (0..m).map(|i| e.pow(i)).sum::<i64>(), hs.join(", "));
        per.push(hs);
    }
    let even: Vec<(String, String)> = (2..7).map(|m| (periodic(m, 1, 0, 2), periodic(m, 1, 0, 4))).collect();
    println!("H^2 and H^4 of Z/m on Z, m = 2..6: [{}]", even.iter().map(|(a, b)| format!("('{}', '{}')", a, b)).collect::<Vec<_>>().join(", "));
    assert!(even.iter().zip(2..7).all(|((a, b), m)| *a == format!("Z/{}", m) && *b == format!("Z/{}", m)));
    println!("2. Bar road: Smith form of every coboundary matrix, cochains on G^n with values in Z");
    let bars = [bar(&c2, &triv, 2, 4), bar(&c2, &flip, 2, 4), bar(&c3, &triv, 3, 3)];
    for (i, hs) in bars.iter().enumerate() {
        println!("{:<18} {}", cases[i].3, hs.join(", "));
        assert!(hs[..] == per[i][..hs.len()], "{}", cases[i].3); // road 2 against road 1
    }
    let z4 = bar(&c4, &triv, 4, 2);
    let sz: Vec<(usize, usize)> = [1, 2].iter().map(|&n| { let d = bar_delta(&c4, &triv, 4, n); (d.len(), d[0].len()) }).collect();
    println!("Z/4 on Z, trivial  {}   matrix sizes: delta^1 {} x {}, delta^2 {} x {}", z4.join(", "), sz[0].0, sz[0].1, sz[1].0, sz[1].1);
    assert!(z4 == (0..3).map(|n| periodic(4, 1, 0, n)).collect::<Vec<_>>());
    println!("3. Brute force: every cochain with values in Z/k, |cocycles| / |coboundaries|");
    for &(m, e, k) in [(2usize, 1i64, 2i64), (2, -1, 4), (3, 1, 3), (2, 1, 3), (3, 1, 2), (2, 3, 8)].iter() {
        let b: Vec<usize> = [1, 2].iter().map(|&n| brute(m, e, k, n)).collect();
        let p: Vec<String> = [1, 2].iter().map(|&n| periodic(m as u32, e, k, n)).collect();
        println!("Z/{} on Z/{}, t acts by {:>2}: |H^1| = {}, |H^2| = {}; periodic road: {}, {}", m, k, e, b[0], b[1], p[0], p[1]);
        let named: Vec<String> = b.iter().map(|&x| name(0, if x > 1 { vec![x as i64] } else { vec![] })).collect();
        assert!(named == p); // road 3 against road 1
    }
    println!("F2[Z/2]: (t - 1)^2 = t^2 - 2t + 1 = {} - 2t, which is 0 mod 2", 1 + 1);
    println!("4. Degree 1 and 2 read in the friezes");
    let crossed: Vec<i64> = (-4..5).filter(|&a| {
        let f = [0, a];
        (0..2).all(|g| (0..2).all(|h| f[(g + h) % 2] == f[g] + if g == 0 { 1 } else { -1 } * f[h]))
    }).collect();
    let principal: BTreeSet<i64> = (-4..5).map(|c: i64| -c - c).filter(|p| (-4..5).contains(p)).collect();
    println!("fence: crossed homs f(s) = a, a in -4..4: {} ; principal f(s) = s.c - c = -2c: [{}]", crossed.len(), principal.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "));
    let comp = |f: (i64, i64), g: (i64, i64)| (f.0 * g.0, f.0 * g.1 + f.1); // affine maps x -> sign * x + shift
    let classes: BTreeSet<BTreeSet<i64>> = (-4..5).map(|a| {
        (-9..10).map(|k| comp(comp((1, k), (-1, a)), (1, -k)).1).filter(|x| (-4..5).contains(x)).collect()
    }).collect();
    println!("fence: reflections x -> a - x, a in -4..4, conjugated by translations: {} classes", classes.len());
    let parities: BTreeSet<i64> = crossed.iter().map(|a| a.rem_euclid(2)).collect();
    assert!(classes.len() == 2 && parities.len() == 2 && per[1][1] == "Z/2");
    let d1 = bar_delta(&c2, &triv, 2, 1); // rows (1,1), (s,1), (1,s), (s,s)
    let hits = tuples(11, 2).iter().filter(|c| {
        d1.iter().map(|r| r.iter().zip(c.iter()).map(|(x, &y)| x * (y as i64 - 5)).sum::<i64>()).collect::<Vec<_>>() == vec![0, 0, 0, 1]
    }).count();
    println!("footprints: f = 1 at (s, s), 0 elsewhere; coboundaries of c with -5 <= c <= 5 equal to f: {}", hits);
    let ds: Vec<String> = (0..4).map(|cs: i64| (d1[3][1] * cs).to_string()).collect();
    println!("footprints: delta c at (s, s) for c(1) = 0, c(s) = 0..3: [{}]", ds.join(", "));
    assert!(hits == 0 && per[0][2] == "Z/2");
    println!("5. What breaks");
    println!("ignore the -1 twist on the fence: H^1 = {} (truth {})", per[0][1], per[1][1]);
    let over_z = bar(&|_a: usize, _b: usize| 0, &triv, 1, 2); // the trivial group: Z[G] = Z, so Ext over Z itself
    println!("Ext over Z, not Z[G]: Ext^0..2_Z(Z, Z) = {} ; truth H^2 = {}", over_z.join(", "), per[0][2]);
    println!("Ext^1_Z(Z/2, Z) = Z/{} sits in degree 1; H^1(Z/2, Z) = {}", smith(vec![vec![2]])[0], per[0][1]);
    println!("stop after t - 1 (drop N): H^1 = {} (nothing kills, t - 1 = 0 hits), truth {}", zq(0, 0), per[0][1]);
    let v4 = bar(&|a: usize, b: usize| a ^ b, &triv, 4, 3);
    println!("Klein four group Z/2 x Z/2 on Z, bar road: {}", v4.join(", "));
    assert!(v4[2] == "Z/2 + Z/2" && v4[3] == "Z/2" && over_z == (0..3).map(|n| periodic(1, 1, 0, n)).collect::<Vec<_>>() && over_z[..] != per[0][..3]);
    println!("try: H^2(Z/12, Z) = {}; Z/5 bar road {}, delta^2 with {} rows; Z/4 on F2, brute |H^1|, |H^2| = {}, {}", periodic(12, 1, 0, 2),
        bar(&|a: usize, b: usize| (a + b) % 5, &triv, 5, 2).join(", "), bar_delta(&|a: usize, b: usize| (a + b) % 5, &triv, 5, 2).len(), brute(4, 1, 2, 1), brute(4, 1, 2, 2));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
1. Periodic road: H^0 .. H^6 of Z/m acting on M (t = generator, N = 1 + t + ... + t^(m-1))
Z/2 on Z, trivial  t - 1 =  0, N = 2: Z, 0, Z/2, 0, Z/2, 0, Z/2
Z/2 on Z, by -1    t - 1 = -2, N = 0: 0, Z/2, 0, Z/2, 0, Z/2, 0
Z/3 on Z, trivial  t - 1 =  0, N = 3: Z, 0, Z/3, 0, Z/3, 0, Z/3
Z/2 on F2, trivial t - 1 =  0, N = 2: Z/2, Z/2, Z/2, Z/2, Z/2, Z/2, Z/2
H^2 and H^4 of Z/m on Z, m = 2..6: [('Z/2', 'Z/2'), ('Z/3', 'Z/3'), ('Z/4', 'Z/4'), ('Z/5', 'Z/5'), ('Z/6', 'Z/6')]
2. Bar road: Smith form of every coboundary matrix, cochains on G^n with values in Z
Z/2 on Z, trivial  Z, 0, Z/2, 0, Z/2
Z/2 on Z, by -1    0, Z/2, 0, Z/2, 0
Z/3 on Z, trivial  Z, 0, Z/3, 0
Z/4 on Z, trivial  Z, 0, Z/4   matrix sizes: delta^1 16 x 4, delta^2 64 x 16
3. Brute force: every cochain with values in Z/k, |cocycles| / |coboundaries|
Z/2 on Z/2, t acts by  1: |H^1| = 2, |H^2| = 2; periodic road: Z/2, Z/2
Z/2 on Z/4, t acts by -1: |H^1| = 2, |H^2| = 2; periodic road: Z/2, Z/2
Z/3 on Z/3, t acts by  1: |H^1| = 3, |H^2| = 3; periodic road: Z/3, Z/3
Z/2 on Z/3, t acts by  1: |H^1| = 1, |H^2| = 1; periodic road: 0, 0
Z/3 on Z/2, t acts by  1: |H^1| = 1, |H^2| = 1; periodic road: 0, 0
Z/2 on Z/8, t acts by  3: |H^1| = 1, |H^2| = 1; periodic road: 0, 0
F2[Z/2]: (t - 1)^2 = t^2 - 2t + 1 = 2 - 2t, which is 0 mod 2
4. Degree 1 and 2 read in the friezes
fence: crossed homs f(s) = a, a in -4..4: 9 ; principal f(s) = s.c - c = -2c: [-4, -2, 0, 2, 4]
fence: reflections x -> a - x, a in -4..4, conjugated by translations: 2 classes
footprints: f = 1 at (s, s), 0 elsewhere; coboundaries of c with -5 <= c <= 5 equal to f: 0
footprints: delta c at (s, s) for c(1) = 0, c(s) = 0..3: [0, 2, 4, 6]
5. What breaks
ignore the -1 twist on the fence: H^1 = 0 (truth Z/2)
Ext over Z, not Z[G]: Ext^0..2_Z(Z, Z) = Z, 0, 0 ; truth H^2 = Z/2
Ext^1_Z(Z/2, Z) = Z/2 sits in degree 1; H^1(Z/2, Z) = 0
stop after t - 1 (drop N): H^1 = Z (nothing kills, t - 1 = 0 hits), truth 0
Klein four group Z/2 x Z/2 on Z, bar road: Z, 0, Z/2 + Z/2, Z/2
try: H^2(Z/12, Z) = Z/12; Z/5 bar road Z, 0, Z/5, delta^2 with 125 rows; Z/4 on F2, brute |H^1|, |H^2| = 2, 2
ALL CHECKS PASS
```

### Lean

Lean proves the general results for any group and any finite cyclic group, and the fence and trail numbers.

- Take any group $`G`$ acting on $`M`$. Then the bar resolution's $`H^n(G, M)`$ equals $`\mathrm{Ext}^n_{\mathbb{Z}[G]}(\mathbb{Z}, M)`$ for every n.
- Degree 0 is the invariants $`M^G`$.
- Take a function $`f`$ from $`G`$ to $`M`$. Then $`f`$ is a 1-cocycle exactly when $`f(gh) = f(g) + g \cdot f(h)`$.
- Keep the same $`f`$. Then $`f`$ is a coboundary exactly when $`f(g) = g \cdot c - c`$ for some $`c`$ in $`M`$.
- Degree 1 is the crossed homomorphisms modulo the principal ones.
- Take a finite cyclic group with generator $`t`$ and norm $`N`$, acting on $`M`$. Then every odd $`H^n`$ is $`\{x : Nx = 0\}`$ modulo $`(t - 1)M`$.
- Keep the same group and $`M`$. Then every even $`H^n`$ with $`n \ge 2`$ is $`M^G`$ modulo $`NM`$.
- Take $`\mathbb{Z}/m`$ acting trivially on $`\mathbb{Z}`$, with $`m \ge 1`$. Then $`H^n = \mathbb{Z}/m`$ for every even $`n \ge 2`$, and 0 for every odd n.
- On the trail, $`H^0 = \mathbb{Z}`$, $`H^1 = 0`$, and $`H^2 = H^4 = \mathbb{Z}/2`$.
- On the fence, where the swap acts by −1, $`H^0 = 0`$, $`H^1 = \mathbb{Z}/2`$, and $`H^2 = 0`$.
- The Try changing guess holds: $`H^2(\mathbb{Z}/12, \mathbb{Z}) = \mathbb{Z}/12`$.

The Klein four group, finite coefficients such as $`\mathbb{F}_2`$, and the friezes read as maps of the line are left to the Python and Rust checks.

```lean
-- Group cohomology: H^n(G, M) is Ext over Z[G] from the trivial module Z to M, its degree 0 and 1 parts are the invariants and the crossed homomorphisms modulo the principal ones, and for a finite cyclic group it is 2-periodic, read off from t - 1 and the norm N.
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import Mathlib.CategoryTheory.Abelian.Ext
import Mathlib.Data.ZMod.Basic

open CategoryTheory groupCohomology

lemma gc_quotEquiv {A H : Type} [AddCommGroup A] [AddCommGroup H] (K B : AddSubgroup A)
    (φ : K →+ H) (hs : Function.Surjective φ) (hk : ∀ x : K, φ x = 0 ↔ (x : A) ∈ B) :
    Nonempty ((K ⧸ B.addSubgroupOf K) ≃+ H) := by
  have h : B.addSubgroupOf K = φ.ker := by
    ext x; simp [AddMonoidHom.mem_ker, AddSubgroup.mem_addSubgroupOf, hk]
  exact ⟨(QuotientAddGroup.quotientAddEquivOfEq h).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective φ hs)⟩

#print axioms gc_quotEquiv

lemma gc_quotEquiv' {A : Type} [AddCommGroup A] (K B : AddSubgroup A)
    {X Y : ModuleCat.{0} ℤ} (π : X ⟶ Y) [Epi π] (f : K ≃+ X)
    (hk : ∀ x : K, π (f x) = 0 ↔ (x : A) ∈ B) :
    Nonempty (Y ≃+ (K ⧸ B.addSubgroupOf K)) := by
  have hs : Function.Surjective π := (ModuleCat.epi_iff_surjective π).1 inferInstance
  obtain ⟨e⟩ := gc_quotEquiv K B (π.hom.toAddMonoidHom.comp f.toAddMonoidHom)
    (hs.comp f.surjective) hk
  exact ⟨e.symm⟩

#print axioms gc_quotEquiv'

/-- An isomorphism of `ℤ`-modules, read as an isomorphism of abelian groups. -/
def gc_addEquiv {X Y : ModuleCat ℤ} (e : X ≅ Y) : X ≃+ Y := e.toLinearEquiv.toAddEquiv

#print axioms gc_addEquiv

lemma gc_ker_sub {G : Type} [CommGroup G] (M : Rep ℤ G) (t : G) :
    LinearMap.ker (Rep.applyAsHom M t - 𝟙 M).hom.toLinearMap =
      LinearMap.ker (M.ρ t - LinearMap.id) := by
  ext x; simp [Rep.sub_hom, Rep.applyAsHom]

#print axioms gc_ker_sub

lemma gc_range_sub {G : Type} [CommGroup G] (M : Rep ℤ G) (t : G) :
    LinearMap.range (Rep.applyAsHom M t - 𝟙 M).hom.toLinearMap =
      LinearMap.range (M.ρ t - LinearMap.id) := by
  ext x; simp [Rep.sub_hom, Rep.applyAsHom]

#print axioms gc_range_sub

lemma gc_ker_norm {G : Type} [Group G] [Fintype G] (M : Rep ℤ G) :
    LinearMap.ker M.norm.asHom.hom.toLinearMap = LinearMap.ker M.ρ.norm := by
  ext x; simp [Rep.norm]

#print axioms gc_ker_norm

lemma gc_range_norm {G : Type} [Group G] [Fintype G] (M : Rep ℤ G) :
    LinearMap.range M.norm.asHom.hom.toLinearMap = LinearMap.range M.ρ.norm := by
  ext x; simp [Rep.norm]

#print axioms gc_range_norm

/-- The two `ℤ`-linear structures on `Rep ℤ G` (its own, and the one every preadditive
category has) agree, since a `ℤ`-module structure is unique. -/
lemma gc_linear_eq {G : Type} [Group G] :
    (Rep.instLinear : Linear ℤ (Rep ℤ G)) =
      (Linear.preadditiveIntLinear : Linear ℤ (Rep ℤ G)) := by
  cases h1 : (Rep.instLinear : Linear ℤ (Rep ℤ G))
  cases h2 : (Linear.preadditiveIntLinear : Linear ℤ (Rep ℤ G))
  congr
  funext X Y
  exact Subsingleton.elim _ _

#print axioms gc_linear_eq

lemma gc_subsingleton_quot {A H : Type} [AddCommGroup A] [AddCommGroup H] (K B : AddSubgroup A)
    (e : H ≃+ (K ⧸ B.addSubgroupOf K)) (h : ∀ x ∈ K, x = 0) : Subsingleton H := by
  have : Subsingleton K := ⟨fun a b => Subtype.ext ((h a a.2).trans (h b b.2).symm)⟩
  have : Subsingleton (K ⧸ B.addSubgroupOf K) := (QuotientAddGroup.mk_surjective).subsingleton
  exact e.toEquiv.subsingleton

#print axioms gc_subsingleton_quot

lemma gc_zmod_gen (m : ℕ) [NeZero m] :
    ∀ x : Multiplicative (ZMod m), x ∈ Subgroup.zpowers (Multiplicative.ofAdd (1 : ZMod m)) := by
  intro x
  refine Subgroup.mem_zpowers_iff.mpr ⟨((Multiplicative.toAdd x).val : ℤ), ?_⟩
  rw [zpow_natCast, ← ofAdd_nsmul, nsmul_one, ZMod.natCast_zmod_val]; rfl

#print axioms gc_zmod_gen

lemma gc_trivial_norm (m : ℕ) [NeZero m] (x : ℤ) :
    (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ).ρ.norm x = m * x := by
  simp [Representation.norm]

#print axioms gc_trivial_norm

lemma gc_units_gen : ∀ x : ℤˣ, x ∈ Subgroup.zpowers (-1 : ℤˣ) := by
  intro x
  rcases Int.units_eq_one_or x with rfl | rfl
  · exact Subgroup.one_mem _
  · exact Subgroup.mem_zpowers _

#print axioms gc_units_gen

lemma gc_sign_sub (x : ℤ) :
    ((Representation.ofDistribMulAction ℤ ℤˣ ℤ (-1) - LinearMap.id : ℤ →ₗ[ℤ] ℤ)) x = -x - x := by
  simp

#print axioms gc_sign_sub

lemma gc_sign_ker (x : ℤ)
    (hx : x ∈ LinearMap.ker ((Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ (-1) -
      LinearMap.id)) : x = 0 := by
  rw [LinearMap.mem_ker] at hx
  have := gc_sign_sub x
  simp only at hx
  omega

#print axioms gc_sign_ker

/-- For a finite cyclic group `G` with generator `t`, acting on an abelian group `M`
(a `G`-module, here a `ℤ`-linear representation of `G`), write `N = 1 + t + ⋯ + t^(m-1)`
(the sum of the action over all of `G`). Then `H⁰(G, M)` is the fixed part `ker (t - 1)`,
every odd `Hⁿ(G, M)` is `ker N / (t - 1)M`, and every even `Hⁿ(G, M)` with `n ≥ 2` is
`ker (t - 1) / N M`. (A cyclic group is commutative, so `G` is taken as a `CommGroup`.) -/
theorem cyclic_group_cohomology_two_periodic {G : Type} [CommGroup G] [Fintype G]
    (t : G) (ht : ∀ x, x ∈ Subgroup.zpowers t) (M : Rep ℤ G) :
    Nonempty (groupCohomology M 0 ≃+ LinearMap.ker (M.ρ t - LinearMap.id)) ∧
    (∀ n : ℕ, Odd n →
      Nonempty (groupCohomology M n ≃+
        ((LinearMap.ker M.ρ.norm).toAddSubgroup ⧸
          (LinearMap.range (M.ρ t - LinearMap.id)).toAddSubgroup.addSubgroupOf
            (LinearMap.ker M.ρ.norm).toAddSubgroup))) ∧
    (∀ n : ℕ, Even n → n ≠ 0 →
      Nonempty (groupCohomology M n ≃+
        ((LinearMap.ker (M.ρ t - LinearMap.id)).toAddSubgroup ⧸
          (LinearMap.range M.ρ.norm).toAddSubgroup.addSubgroupOf
            (LinearMap.ker (M.ρ t - LinearMap.id)).toAddSubgroup))) := by
  refine ⟨?_, ?_, ?_⟩
  · have e1 := gc_addEquiv (Rep.FiniteCyclicGroup.groupCohomologyIso₀ M t ht)
    exact ⟨e1.trans
      (AddEquiv.addSubgroupCongr (congrArg Submodule.toAddSubgroup (gc_ker_sub M t)))⟩
  · intro n hn
    have : Epi (Rep.FiniteCyclicGroup.groupCohomologyπOdd M t ht n hn) := by
      unfold Rep.FiniteCyclicGroup.groupCohomologyπOdd
      have h1 : Epi (Rep.FiniteCyclicGroup.subCompNormHom M t).moduleCatCyclesIso.inv :=
        @IsIso.epi_of_iso _ _ _ _ _ (Iso.isIso_inv _)
      have h2 : Epi (Rep.FiniteCyclicGroup.subCompNormHom M t).homologyπ := inferInstance
      have h3 : Epi (Rep.FiniteCyclicGroup.groupCohomologyIsoOdd M t ht n hn).inv := inferInstance
      exact epi_comp' h1 (epi_comp' h2 h3)
    exact gc_quotEquiv' _ _ (Rep.FiniteCyclicGroup.groupCohomologyπOdd M t ht n hn)
      (AddEquiv.addSubgroupCongr (congrArg Submodule.toAddSubgroup (gc_ker_norm M).symm))
      (fun x => by
        rw [Rep.FiniteCyclicGroup.groupCohomologyπOdd_eq_zero_iff, gc_range_sub]; rfl)
  · intro n hn hn0
    have : NeZero n := ⟨hn0⟩
    have : Epi (Rep.FiniteCyclicGroup.groupCohomologyπEven M t ht n hn) := by
      unfold Rep.FiniteCyclicGroup.groupCohomologyπEven
      have h1 : Epi (Rep.FiniteCyclicGroup.normHomCompSub M t).moduleCatCyclesIso.inv :=
        @IsIso.epi_of_iso _ _ _ _ _ (Iso.isIso_inv _)
      have h2 : Epi (Rep.FiniteCyclicGroup.normHomCompSub M t).homologyπ := inferInstance
      have h3 : Epi (Rep.FiniteCyclicGroup.groupCohomologyIsoEven M t ht n hn).inv := inferInstance
      exact epi_comp' h1 (epi_comp' h2 h3)
    exact gc_quotEquiv' _ _ (Rep.FiniteCyclicGroup.groupCohomologyπEven M t ht n hn)
      (AddEquiv.addSubgroupCongr (congrArg Submodule.toAddSubgroup (gc_ker_sub M t).symm))
      (fun x => by
        rw [Rep.FiniteCyclicGroup.groupCohomologyπEven_eq_zero_iff, gc_range_norm]; rfl)

/-- For any group `G` acting on an abelian group `M`, the bar-resolution cohomology
`Hⁿ(G, M)` is `Extⁿ` from the trivial module `ℤ` to `M` over the group ring (taken in the
category of `G`-modules, which are the `ℤ[G]`-modules); degree 0 is the invariants `M^G`;
and degree 1 is the crossed homomorphisms `f(gh) = f(g) + g • f(h)` modulo the principal
ones `f(g) = g • c - c`. -/
theorem group_cohomology_is_ext_with_low_degrees {G : Type} [Group G] (M : Rep ℤ G) :
    (∀ n : ℕ, Nonempty (groupCohomology M n ≅
      ((Ext ℤ (Rep ℤ G) n).obj (Opposite.op (Rep.trivial ℤ G ℤ))).obj M)) ∧
    Nonempty (groupCohomology M 0 ≃+ M.ρ.invariants) ∧
    (∀ f : G → M, f ∈ cocycles₁ M ↔ ∀ g h : G, f (g * h) = f g + M.ρ g (f h)) ∧
    (∀ f : G → M, f ∈ coboundaries₁ M ↔ ∃ c : M, ∀ g : G, f g = M.ρ g c - c) ∧
    Nonempty (groupCohomology M 1 ≃+
      ((cocycles₁ M).toAddSubgroup ⧸
        (coboundaries₁ M).toAddSubgroup.addSubgroupOf (cocycles₁ M).toAddSubgroup)) := by
  refine ⟨fun n => ?_, ⟨gc_addEquiv (H0Iso M)⟩, ?_, ?_, ?_⟩
  · have e := groupCohomologyIsoExt M n
    convert Nonempty.intro e using 6
    exact (gc_linear_eq (G := G)).symm
  · intro f
    rw [mem_cocycles₁_iff]
    exact forall_congr' fun g => forall_congr' fun h => by rw [add_comm (M.ρ g (f h))]
  · intro f
    simp only [coboundaries₁, LinearMap.mem_range, funext_iff]
    exact exists_congr fun c => forall_congr' fun g => eq_comm
  · exact gc_quotEquiv' _ _ (H1π M) (AddEquiv.refl _) (fun x => H1π_eq_zero_iff x)

/-- With `ℤ/m` acting trivially on `ℤ`, `Hⁿ(ℤ/m, ℤ) = ℤ/m` for every even `n ≥ 2`,
and `Hⁿ(ℤ/m, ℤ) = 0` for every odd `n`. -/
theorem cohomology_of_cyclic_group_with_integer_coefficients (m : ℕ) [NeZero m] (n : ℕ) :
    (Even n → n ≠ 0 →
      Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ) n ≃+ ZMod m)) ∧
    (Odd n → Subsingleton (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ) n)) := by
  obtain ⟨-, hodd, heven⟩ := cyclic_group_cohomology_two_periodic _ (gc_zmod_gen m)
    (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ)
  refine ⟨fun he hn0 => ?_, fun ho => ?_⟩
  · obtain ⟨e⟩ := heven n he hn0
    obtain ⟨f⟩ := gc_quotEquiv (A := ℤ)
      (LinearMap.ker ((Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ).ρ (Multiplicative.ofAdd 1) -
        LinearMap.id)).toAddSubgroup
      (LinearMap.range (Rep.trivial ℤ (Multiplicative (ZMod m)) ℤ).ρ.norm).toAddSubgroup
      ((Int.castAddHom (ZMod m)).comp (AddSubgroup.subtype _))
      (fun y => ⟨⟨(y.val : ℤ), by simp⟩, by simp⟩)
      (fun x => by
        simp only [AddMonoidHom.coe_comp, Function.comp_apply, AddSubgroup.coe_subtype,
          Int.coe_castAddHom, ZMod.intCast_zmod_eq_zero_iff_dvd, Submodule.mem_toAddSubgroup,
          LinearMap.mem_range]
        constructor
        · rintro ⟨y, hy⟩; exact ⟨y, by rw [gc_trivial_norm]; exact hy.symm⟩
        · rintro ⟨y, hy⟩; rw [gc_trivial_norm] at hy; exact ⟨y, hy.symm⟩)
    exact ⟨e.trans f⟩
  · obtain ⟨e⟩ := hodd n ho
    refine gc_subsingleton_quot _ _ e (fun x hx => ?_)
    simp only [Submodule.mem_toAddSubgroup, LinearMap.mem_ker] at hx
    rw [gc_trivial_norm] at hx
    have : (m : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne m
    exact (mul_eq_zero.mp hx).resolve_left this

/-- The footprint trail: `ℤ/2` acting trivially on `ℤ` gives `H⁰ = ℤ`, `H¹ = 0`, `H² = ℤ/2`. -/
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 0 ≃+ ℤ) := by
  exact ⟨gc_addEquiv (H0IsoOfIsTrivial _)⟩
example : Subsingleton (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 1) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 2 1).2 odd_one
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 2 ≃+ ZMod 2) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 2 2).1 even_two two_ne_zero
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 2)) ℤ) 4 ≃+ ZMod 2) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 2 4).1 ⟨2, rfl⟩ (by norm_num)

/-- The fence: the two-member group `ℤˣ = {1, -1}` acting on `ℤ` by `±1` gives
`H⁰ = 0`, `H¹ = ℤ/2`, `H² = 0`. -/
example : Subsingleton (groupCohomology (Rep.ofDistribMulAction ℤ ℤˣ ℤ) 0) := by
  unfold Rep.ofDistribMulAction
  obtain ⟨⟨e⟩, -, -⟩ := cyclic_group_cohomology_two_periodic _ gc_units_gen
    (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ))
  have : Subsingleton (LinearMap.ker
      ((Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ (-1) - LinearMap.id)) :=
    ⟨fun a b => Subtype.ext ((gc_sign_ker a a.2).trans (gc_sign_ker b b.2).symm)⟩
  exact e.toEquiv.subsingleton
example : Nonempty (groupCohomology (Rep.ofDistribMulAction ℤ ℤˣ ℤ) 1 ≃+ ZMod 2) := by
  unfold Rep.ofDistribMulAction
  obtain ⟨-, hodd, -⟩ := cyclic_group_cohomology_two_periodic _ gc_units_gen
    (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ))
  obtain ⟨e⟩ := hodd 1 odd_one
  obtain ⟨f⟩ := gc_quotEquiv (A := ℤ)
    (LinearMap.ker (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ.norm).toAddSubgroup
    (LinearMap.range ((Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ)).ρ (-1) -
      LinearMap.id)).toAddSubgroup
    ((Int.castAddHom (ZMod 2)).comp (AddSubgroup.subtype _))
    (fun y => ⟨⟨(y.val : ℤ), by simp⟩, by simp⟩)
    (fun x => by
      simp only [AddMonoidHom.coe_comp, Function.comp_apply, AddSubgroup.coe_subtype,
        Int.coe_castAddHom, ZMod.intCast_zmod_eq_zero_iff_dvd, Submodule.mem_toAddSubgroup,
        LinearMap.mem_range, gc_sign_sub]
      constructor
      · rintro ⟨y, hy⟩; exact ⟨-y, by push_cast at hy; omega⟩
      · rintro ⟨y, hy⟩; exact ⟨-y, by push_cast; omega⟩)
  exact ⟨e.trans f⟩
example : Subsingleton (groupCohomology (Rep.ofDistribMulAction ℤ ℤˣ ℤ) 2) := by
  unfold Rep.ofDistribMulAction
  obtain ⟨-, -, heven⟩ := cyclic_group_cohomology_two_periodic _ gc_units_gen
    (Rep.of (Representation.ofDistribMulAction ℤ ℤˣ ℤ))
  obtain ⟨e⟩ := heven 2 even_two two_ne_zero
  exact gc_subsingleton_quot _ _ e (fun x hx => gc_sign_ker x hx)

/-- The card's "try it": `H²(ℤ/12, ℤ) = ℤ/12`. -/
example : Nonempty (groupCohomology (Rep.trivial ℤ (Multiplicative (ZMod 12)) ℤ) 2 ≃+ ZMod 12) := by
  exact (cohomology_of_cyclic_group_with_integer_coefficients 12 2).1 even_two two_ne_zero

#print axioms cyclic_group_cohomology_two_periodic
#print axioms group_cohomology_is_ext_with_low_degrees
#print axioms cohomology_of_cyclic_group_with_integer_coefficients
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'gc_quotEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_quotEquiv'' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_addEquiv' depends on axioms: [propext, Quot.sound]
'gc_ker_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_range_sub' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_ker_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_range_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_linear_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_subsingleton_quot' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_zmod_gen' depends on axioms: [propext, Quot.sound]
'gc_trivial_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'gc_units_gen' depends on axioms: [propext, Classical.choice]
'gc_sign_sub' depends on axioms: [propext, Quot.sound]
'gc_sign_ker' depends on axioms: [propext, Quot.sound]
'cyclic_group_cohomology_two_periodic' depends on axioms: [propext, Classical.choice, Quot.sound]
'group_cohomology_is_ext_with_low_degrees' depends on axioms: [propext, Classical.choice, Quot.sound]
'cohomology_of_cyclic_group_with_integer_coefficients' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: give the fence's bar road the trivial action (`lambda g: 1` in place of `(-1) ** g`). Its line becomes Z, 0, Z/2, 0, Z/2, the trail's pattern, and the assert against the fence's periodic road fails.
> - Guess first: what is $`H^2(\mathbb{Z}/12, \mathbb{Z})`$? `periodic(12, 1, 0, 2)` prints Z/12.
> - Guess first: run `bar(cyc(5), lambda g: 1, 5, 2)`. The coboundary matrix out of degree 2 has 125 rows, and the answer is Z, 0, Z/5.
> - Guess first: `brute(4, 1, 2, 1)` and `brute(4, 1, 2, 2)`, the group $`\mathbb{Z}/4`$ on $`\mathbb{F}_2`$. Both print 2: with coefficients mod 2, $`t - 1`$ and $`N = 4`$ both act as 0.

---

## The usual mistake

> [!warning]
> **Forgetting how the group acts on the coefficients.** $`H^n(G, M)`$ depends on the action, not only on the abelian group $`M`$. The fence and the trail both have $`M = \mathbb{Z}`$ and $`G = \mathbb{Z}/2`$. With the fence's −1 action, $`H^1 = \mathbb{Z}/2`$ and $`H^2 = 0`$. With the trail's trivial action, $`H^1 = 0`$ and $`H^2 = \mathbb{Z}/2`$. Write the action down before computing anything.
>
> - **Taking Ext over the integers.** Over $`\mathbb{Z}`$, $`H^2(\mathbb{Z}/2, \mathbb{Z})`$ would read 0, not $`\mathbb{Z}/2`$.
> - **Shifting the degree.** $`\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2, \mathbb{Z})`$ and $`H^2(\mathbb{Z}/2, \mathbb{Z})`$ are both $`\mathbb{Z}/2`$, one degree apart. $`H^1(\mathbb{Z}/2, \mathbb{Z})`$ is 0.
> - **A truncated resolution.** Stopping after $`t - 1`$ gives $`H^1(\mathbb{Z}/2, \mathbb{Z}) = \mathbb{Z}`$; the norm map is what makes it 0.
> - **Periodicity for every finite group.** The Klein four group has $`H^3 = \mathbb{Z}/2`$ on $`\mathbb{Z}`$, where the cyclic pattern would put 0.

---

## Where you meet it in real life

- **Ornament and crystals.** Friezes, wallpaper and crystal groups are extensions of a point group (the symmetries fixing one point) by a lattice of slides. A glide or screw that cannot be removed by moving the origin is a nonzero class in $`H^2`$, as on the footprint trail. Crystallographers call such groups non-symmorphic.
- **Number theory.** Hilbert 90 is $`H^1 = 0`$. Local class field theory is built on the cohomology of Galois groups, with this card's cyclic formulas as a main tool (Serre, Local Fields, Parts Three and Four).
- **Topology.** $`H^n(G, \mathbb{Z})`$ is the cohomology of a space whose loops form $`G`$ and which has no other shape. For $`\mathbb{Z}/2`$ it is infinite real projective space, with the trail's pattern Z, 0, Z/2, 0, Z/2.
- **Quantum physics.** A symmetry that acts only up to a phase gives a 2-cocycle of phases, and the kinds are counted by an $`H^2`$. The sign a spin one-half particle picks up under a full turn is the standard case.

> **Say it back**
> Group cohomology $`H^n(G, M)`$ is Ext over the group ring $`\mathbb{Z}[G]`$ from the trivial module $`\mathbb{Z}`$ to $`M`$: the derived functors of taking fixed members. The bar resolution computes it for any group, with cochains as functions of n members. Degree 0 is the invariants, degree 1 the crossed homomorphisms modulo the principal ones, degree 2 the factor sets of extensions. For a finite cyclic group a resolution built from $`t - 1`$ and the norm repeats with period 2, so $`H^n(\mathbb{Z}/m, \mathbb{Z}) = \mathbb{Z}/m`$ in every even degree from 2 on. The fence's two kinds of flip and the footprint trail's glide are the same $`\mathbb{Z}/2`$, moved one degree by the −1 twist.

---

## What this builds on

- [Derived functors](06-derived-functors-and-delta-functors.md): right derived functors of a left exact functor, here the invariants.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): Ext from a projective resolution and its independence of the resolution, used here over the ring $`\mathbb{Z}[G]`$.
- [Group actions](../../03-Algebra/08-Groups/08-group-actions-and-counting.md): a group moving a set, the rule that a $`G`$-module adds additivity to.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): Maschke's averaging, which this card reads as a vanishing of $`H^1`$.
- [Kummer and Artin-Schreier](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/11-kummer-theory-and-hilbert-90.md): Hilbert's Theorem 90, which is a statement that $`H^1 = 0`$ for a cyclic Galois group.
- [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md): the product on Ext that turns $`H^*(\mathbb{Z}/2, \mathbb{F}_2)`$ into a polynomial ring.

## Where this goes next

- [Group extensions](12-group-extensions-and-second-cohomology.md): $`H^2(G, M)`$ classifies the extensions of $`G`$ by $`M`$, with a glide of the wallpaper group pg as a nonzero class.
- [Group homology and the Schur multiplier](13-group-homology-and-the-schur-multiplier.md): Tor over $`\mathbb{Z}[G]`$ in place of Ext, and $`H_2(G, \mathbb{Z})`$, which governs projective representations.
- [The Grothendieck spectral sequence](14-grothendieck-spectral-sequence-and-lyndon-hochschild-serre.md): the cohomology of a group from that of a normal subgroup and its quotient.
- [Categories and functors](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): the general language of categories and functors, in which derived functors live.
- [Lie algebra cohomology](../../23-Differential%20geometry%20and%20Lie%20groups/09-Lie%20and%20Nonassociative%20Algebras/04-lie-algebra-cohomology-and-whitehead-lemmas.md): H^1 counts derivations that are not brackets, H^2 counts central extensions, and over the complex numbers both vanish for a semisimple algebra.
- [Central simple algebras and the Brauer group](../12-Noncommutative%20Rings/06-central-simple-algebras-and-the-brauer-group.md): algebras that become matrix rings over a larger field, multiplied by tensor product, with Br(R) = Z/2 and Br(F_q) = 0.
- [Hochschild cohomology](../13-Ring%20Constructions/09-hochschild-cohomology.md): Ext over A tensor A^op measures an algebra against itself, with HH^0 the centre, HH^1 the outer derivations and HH^2 the first-order deformations.

Left open: the Klein four group's cohomology is not 2-periodic; which finite groups have periodic cohomology, and with what period?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Brown, Kenneth S. *Cohomology of Groups*. Springer, 1982 (Graduate Texts in Mathematics 87). [doi:10.1007/978-1-4684-9327-6](https://doi.org/10.1007/978-1-4684-9327-6). Chapters I to IV: the group ring, the bar resolution, the periodic resolution of a cyclic group, low-degree descriptions and the fact that the order of G kills cohomology.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 6: group cohomology as a derived functor of invariants, crossed homomorphisms, the bar resolution and cyclic groups.
- Serre, Jean-Pierre. *Local Fields*. Springer, 1979 (Graduate Texts in Mathematics 67). [doi:10.1007/978-1-4757-5673-9](https://doi.org/10.1007/978-1-4757-5673-9). Chapters VII, VIII and X: the cohomology of groups, finite and cyclic groups, and Galois cohomology with Hilbert 90.
