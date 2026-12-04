# Serre quotients: declare a class of objects to be zero, and graded modules become sheaves on projective space

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Serre quotients

---

## General Overview

Take the polynomials in two letters, $`S = k[x, y]`$, over a field $`k`$ such as the fractions $`\mathbb{Q}`$. Sort them by degree. Degree 0 holds the constants (1 dimension), degree 1 holds $`x`$ and $`y`$ (2 dimensions), degree 2 holds $`x^2, xy, y^2`$ (3 dimensions), and so on. [Proj](../06-Schemes%20and%20Modern%20Language/10-proj-of-a-graded-ring.md) turns this graded ring into the projective line $`\mathbb{P}^1`$.

Any graded module over $`S`$ gives a sheaf on that line ([Quasi-coherent sheaves](../06-Schemes%20and%20Modern%20Language/11-quasi-coherent-and-coherent-sheaves.md)). But the passage loses information, and the loss is easy to see in numbers:

- The module $`S/(x, y)^3`$ has 1, 2 and 3 dimensions in degrees 0, 1 and 2, then nothing. It is 6-dimensional, yet its sheaf is zero.
- The ring $`S`$ and its part $`(x, y)^2`$ (everything of degree 2 and up) differ only in degrees 0 and 1: $`1 + 2 = 3`$ dimensions. They give the same sheaf, the sheaf of functions $`\mathcal{O}`$.

So a module and its sheaf are not the same thing. Finite pieces sitting in low degrees are invisible to the sheaf. This card builds the tool that makes "invisible" exact. Pick a class of objects, declare every one of them to be zero, and build the category that results. That is a **Serre quotient**. Done with the modules that vanish in high degree, it gives exactly the coherent sheaves on projective space.

**A Serre subcategory is a class of objects closed under subobjects, quotients and extensions; the quotient category keeps every object but adds inverse arrows, and makes some arrows equal, until each object of the class is zero, so a map becomes an isomorphism exactly when its kernel and cokernel lie in the class; and Serre's theorem says that finitely generated graded modules over k[x_0, ..., x_r], modulo those that vanish in high degree, are the coherent sheaves on projective space.**

**What kind of fact this is:** definitions (Serre subcategory, quotient category, torsion module) and theorems. Proved on this card in Why it works: the torsion modules form a Serre subcategory, a map becomes an isomorphism in the quotient exactly when its kernel and cokernel are in the class, the sheaf of a torsion module is zero, and the Hilbert polynomial does not change under isomorphism in the quotient. Stated with key steps and sources: that the quotient is abelian with a universal exact functor (Gabriel, 1962), and Serre's theorem itself (Serre, 1955). The code checks all of it on Hilbert functions.

### The picture: three Hilbert functions, two sheaves

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Dimension in each degree of three graded modules over k[x, y]"
    x-axis "degree d" [0, 1, 2, 3, 4, 5, 6, 7]
    y-axis "dimension of the degree-d piece" 0 --> 9
    line [1, 2, 3, 4, 5, 6, 7, 8]
    line [0, 0, 3, 4, 5, 6, 7, 8]
    line [1, 2, 3, 0, 0, 0, 0, 0]
```

Orange is $`S`$, green is $`(x, y)^2`$, dark blue is $`S/(x, y)^3`$. Orange and green meet at degree 2 and never part: one sheaf, $`\mathcal{O}`$. Dark blue drops to 0 at degree 3 and stays there: the zero sheaf. The sheaf sees only where each line ends up.

---

## The formula

Notation in use, each in one line.

- A **category** is a collection of objects with arrows (morphisms) between them that compose. A **functor** sends objects to objects and arrows to arrows, keeping composition. Nothing more about categories is needed here.
- An **abelian category** $`\mathcal{A}`$ is one where arrows can be added and every arrow has a kernel and a cokernel that behave as for modules ([Abelian categories](01-abelian-categories.md)). A **short exact sequence** $`0 \to A' \to A \to A'' \to 0`$ says $`A'`$ sits inside $`A`$ with quotient $`A''`$.
- An **exact functor** sends short exact sequences to short exact sequences ([Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md)).
- $`\mathfrak{m} = (x, y)`$ is the ideal of everything of positive degree, the "irrelevant ideal" of [Proj](../06-Schemes%20and%20Modern%20Language/10-proj-of-a-graded-ring.md). $`\mathfrak{m}^k`$ is its $`k`$-th power: all polynomials of degree $`k`$ and up.
- $`\mathrm{HF}_M(d) = \dim_k M_d`$ is the **Hilbert function** of a graded module $`M`$, and $`\mathrm{HP}_M`$ the polynomial it agrees with in high degree ([Degree](../02-Affine%20and%20Projective%20Varieties/09-degree-and-the-hilbert-polynomial.md)).
- $`\widetilde{M}`$ is the sheaf of a graded module, $`\mathcal{O}(n)`$ the twisting sheaves, $`\Gamma`$ the global sections ([Quasi-coherent sheaves](../06-Schemes%20and%20Modern%20Language/11-quasi-coherent-and-coherent-sheaves.md)).

New on this card: Serre subcategory, quotient category, torsion module, $`\mathrm{qgr}\, S`$ and $`\Gamma_*`$.

A full subcategory $`\mathcal{C}`$ of $`\mathcal{A}`$ (some of the objects, with all the arrows between them) is a **Serre subcategory** when, for every short exact sequence in $`\mathcal{A}`$,

```math
A \in \mathcal{C} \quad \Longleftrightarrow \quad A' \in \mathcal{C} \ \text{ and } \ A'' \in \mathcal{C}, \qquad \text{for every } 0 \to A' \to A \to A'' \to 0
```

**Read it aloud:** the middle object is in the class exactly when both ends are; so the class is closed under subobjects, under quotients and under extensions (gluing two members together).

The **quotient category** $`\mathcal{A}/\mathcal{C}`$ has the same objects as $`\mathcal{A}`$. Its arrows are more generous:

```math
\mathrm{Hom}_{\mathcal{A}/\mathcal{C}}(M, N) = \varinjlim_{M', N'} \mathrm{Hom}_{\mathcal{A}}\big(M',\ N/N'\big), \qquad M' \subseteq M \text{ with } M/M' \in \mathcal{C}, \quad N' \subseteq N \text{ with } N' \in \mathcal{C}
```

**Read it aloud:** an arrow from M to N in the quotient is an ordinary arrow from a big part of M to N with a small part cut away, where "big" and "small" mean "differs by an object of the class"; two such arrows count as equal when they agree after shrinking further.

The symbol $`\varinjlim`$ (a **direct limit**) means exactly that: take all choices of $`M'`$ and $`N'`$, and identify arrows that agree on a smaller $`M'`$ modulo a larger $`N'`$. The functor $`T : \mathcal{A} \to \mathcal{A}/\mathcal{C}`$ sends each object to itself and each arrow to itself.

Now the algebraic geometry. Let $`\mathrm{grmod}\, S`$ be the finitely generated graded modules over $`S = k[x_0, \dots, x_r]`$, with arrows that keep degree. Call $`M`$ **torsion** when $`M_d = 0`$ for all large $`d`$, and write $`\mathrm{tors}`$ for the class of torsion modules. **Serre's theorem**:

```math
\mathrm{qgr}\, S := \mathrm{grmod}\, S \,/\, \mathrm{tors} \ \simeq\ \mathrm{coh}\, \mathbb{P}^r, \qquad M \mapsto \widetilde{M}, \qquad \mathcal{F} \mapsto \Gamma_*(\mathcal{F}) = \bigoplus_{n \geq 0} \Gamma\big(\mathbb{P}^r, \mathcal{F}(n)\big)
```

**Read it aloud:** finitely generated graded modules, with the torsion ones declared zero, form a category equivalent to the coherent sheaves on projective r-space; the sheaf of a module goes one way, and the sum of the global sections of the twists comes back. The sum stops at n ≥ 0 to keep it finitely generated, a change only by torsion.

An **equivalence** of categories is a pair of functors each undoing the other up to natural isomorphism: going there and back returns each object up to an isomorphism that is compatible with every arrow. The check on numbers is the Hilbert polynomial:

```math
\dim_k \Gamma\big(\mathbb{P}^r, \widetilde{M}(n)\big) = \mathrm{HP}_M(n) \quad \text{for all large } n
```

**Read it aloud:** in high degree the sheaf has as many sections as the module has dimensions, so modules that are isomorphic in the quotient share one Hilbert polynomial.

For the overview's modules on $`\mathbb{P}^1`$: $`\mathrm{HP} = n + 1`$ for $`S`$ and for $`\mathfrak{m}^2`$, and $`\mathrm{HP} = 0`$ for $`S/\mathfrak{m}^3`$.

```mermaid
flowchart LR
    G["grmod S<br/>graded modules"] -->|"T: declare torsion zero"| Q["qgr S<br/>same objects, new arrows"]
    G -->|"M to M~"| C["coh P^r<br/>coherent sheaves"]
    Q <-->|"equivalence (Serre)"| C
```

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`\mathcal{A}`$, $`\mathcal{C}`$ | an abelian category; a Serre subcategory of it | $`\mathrm{grmod}\, S`$; $`\mathrm{tors}`$ | a bigger class kills more: fewer distinct objects survive |
| $`A'`$, $`A`$, $`A''`$ | the three terms of a short exact sequence | $`\mathfrak{m}^2 \to S \to S/\mathfrak{m}^2`$ | — |
| $`\mathcal{A}/\mathcal{C}`$, $`T`$; $`f`$; $`G`$, $`H`$, $`\mathcal{B}`$ | the quotient category; the functor into it; an arrow of $`\mathcal{A}`$; an exact functor to another abelian category $`\mathcal{B}`$, and its factor through the quotient | $`\mathrm{qgr}\, S`$; $`f`$ the inclusion $`\mathfrak{m}^2 \subset S`$; $`G = (M \mapsto \widetilde{M})`$ | — |
| $`M`$, $`N`$; $`M'`$, $`N'`$ | objects; a part of $`M`$ with quotient in the class; a part of $`N`$ in the class | $`M = S`$, $`M' = \mathfrak{m}^2`$ | — |
| $`\mathrm{Hom}`$, $`\varinjlim`$ | the arrows between two objects; the direct limit | $`\mathrm{Hom}(S, \mathfrak{m}^2)`$: 0 in $`\mathcal{A}`$, 1-dimensional in the quotient | — |
| $`S`$, $`k`$, $`x`$, $`y`$, $`x_0, \dots, x_r`$ | the polynomial ring over a field; its letters | $`k[x, y]`$, $`r = 1`$ | — |
| $`S_d`$, $`M_d`$, $`d`$ | the degree-$`d`$ piece; the degree | $`\dim S_d = d + 1`$ | — |
| $`\mathfrak{m}`$, $`\mathfrak{m}^k`$, $`\mathfrak{m}^a`$ | the irrelevant ideal and its powers | $`\mathfrak{m}^2 = (x^2, xy, y^2)`$ | $`S/\mathfrak{m}^k`$ has $`k(k+1)/2`$ dimensions, still torsion |
| $`\mathrm{HF}_M(d)`$, $`\mathrm{HP}_M(n)`$ | dimension in degree $`d`$; the polynomial it reaches | $`\mathfrak{m}^2`$: 0, 0, 3, 4, …; $`n + 1`$ | — |
| $`\mathrm{grmod}\, S`$, $`\mathrm{tors}`$, $`\mathrm{qgr}\, S`$ | graded modules; those zero in high degree; the quotient | $`S/\mathfrak{m}^3 \in \mathrm{tors}`$ | — |
| $`\mathbb{P}^r`$, $`\mathrm{coh}`$, $`\widetilde{M}`$, $`\mathcal{O}`$, $`\mathcal{O}(n)`$, $`\mathcal{F}`$ | projective space; coherent sheaves; the sheaf of $`M`$; functions; twists; a sheaf (charts $`D_+(x)`$, $`D_+(y)`$: where $`x \neq 0`$, where $`y \neq 0`$) | $`\widetilde{S} = \widetilde{\mathfrak{m}^2} = \mathcal{O}`$ | — |
| $`\Gamma`$, $`\Gamma_*`$; $`t`$, $`s`$ | global sections; the module read back from a sheaf; chart coordinates $`y/x`$ and $`x/y`$ | $`\Gamma_*(\widetilde{\mathfrak{m}^2}) = S`$ | — |

### When it holds

- **The class must be closed under extensions.** Take instead "modules of total dimension at most 2". Then $`\mathfrak{m}^2 \subset \mathfrak{m}`$ and $`\mathfrak{m} \subset S`$ both have cokernels in the class (2 and 1 dimensions), but their composite $`\mathfrak{m}^2 \subset S`$ has a 3-dimensional cokernel. The composite of two maps the rule calls invertible is one it calls not invertible.
- **Torsion means killed by a power of $`\mathfrak{m}`$, not by one element.** $`y`$ kills $`S/(y)`$, yet that module is not torsion: its Hilbert function is 1 in every degree, and its sheaf is the point $`(1 : 0)`$.
- **"Zero in high degree" needs finite generation.** The module with one copy of $`k`$ in each degree, every $`x`$ and $`y`$ acting as 0, has every element killed by $`\mathfrak{m}`$, yet it is nonzero in every degree. For modules that are not finitely generated the class is "every element is killed by a power of $`\mathfrak{m}`$" (written Tors), and quasi-coherent sheaves replace coherent ones.
- **The grading is what lets low degrees be thrown away.** Forget it, and $`S`$ and $`\mathfrak{m}^2`$ give different sheaves on the plane $`\mathrm{Spec}\, S`$: the cokernel $`S/\mathfrak{m}^2`$ is not zero at the origin. Serre's theorem is about Proj, which leaves the origin out.

---

## Why it works

### Step 0: to make a class zero, you must make some maps invertible

If every object of a class is declared zero, then every map whose kernel and cokernel lie in the class must become an isomorphism. Inclusion $`\mathfrak{m}^2 \subset S`$ has kernel 0 and cokernel $`S/\mathfrak{m}^2`$. Once $`S/\mathfrak{m}^2`$ is zero, nothing distinguishes $`\mathfrak{m}^2`$ from $`S`$.

The three closure rules are what make this consistent. Closure under subobjects and quotients lets kernels and cokernels of composites stay in the class. Closure under extensions lets two invertible maps compose to an invertible map: for one-to-one maps, the cokernel of a composite is an extension of the two cokernels.

A warm-up outside geometry. In abelian groups, declare the finite groups zero. Then $`\mathbb{Z}/6`$ becomes 0, the inclusion $`2\mathbb{Z} \subset \mathbb{Z}`$ (cokernel $`\mathbb{Z}/2`$) becomes an isomorphism, and only the rank survives. The quotient category of finitely generated abelian groups by finite ones is equivalent to the finite-dimensional vector spaces over $`\mathbb{Q}`$, by $`A \mapsto A \otimes \mathbb{Q}`$. Rank plays the part the Hilbert polynomial plays below.

### Step 1: the torsion modules form a Serre subcategory

Arrows in $`\mathrm{grmod}\, S`$ keep degree, so a short exact sequence is short exact in each degree separately. In each degree, dimension adds:

```math
\mathrm{HF}_{A}(d) = \mathrm{HF}_{A'}(d) + \mathrm{HF}_{A''}(d) \quad \text{for every } d
```

**Read it aloud:** the middle module has, in each degree, as many dimensions as the two ends together.

So $`A_d = 0`$ for all large $`d`$ exactly when $`A'_d = 0`$ and $`A''_d = 0`$ for all large $`d`$. That is the Serre condition for $`\mathrm{tors}`$. For the overview's modules: $`\mathrm{HF}(S) = \mathrm{HF}(\mathfrak{m}^2) + \mathrm{HF}(S/\mathfrak{m}^2)`$ reads $`1 = 0 + 1`$, $`2 = 0 + 2`$, $`3 = 3 + 0`$ and so on.

### Step 2: the quotient has new arrows

In $`\mathrm{grmod}\, S`$ there is no nonzero map $`S \to \mathfrak{m}^2`$ keeping degree. Such a map is fixed by the image of 1, which must lie in degree 0 of $`\mathfrak{m}^2`$, and that piece is 0.

In the quotient, take $`M' = \mathfrak{m}^2 \subseteq S`$ (allowed, since $`S/\mathfrak{m}^2`$ is torsion) and $`N' = 0`$. The identity of $`\mathfrak{m}^2`$ is then an arrow $`S \to \mathfrak{m}^2`$, and it is the inverse of the inclusion.

The code finds the whole limit. Since $`\mathfrak{m}^2`$ has no torsion, the limit runs over $`M' = \mathfrak{m}^a`$ with $`N' = 0`$. The degree-keeping maps $`\mathfrak{m}^a \to \mathfrak{m}^2`$ form spaces of dimension 0, 0, 1, 1 for $`a = 0, 1, 2, 3`$. The limit is 1-dimensional: the scalars. Into $`S`$ the same spaces have dimension 1, 1, 1, 1.

<details>
<summary>How the code counts maps out of a power of m</summary>

The module $`\mathfrak{m}^a`$ is generated by $`g_i = x^{a-i} y^i`$ for $`i = 0, \dots, a`$, all of degree $`a`$. The only relations it needs are $`y\, g_i = x\, g_{i+1}`$ for $`i = 0, \dots, a - 1`$, since its syzygy module is free on these $`a`$ relations (Hilbert–Burch).

A degree-keeping map to $`N`$ picks an image $`\varphi(g_i) \in N_a`$ for each generator, subject to

$`\displaystyle y\, \varphi(g_i) - x\, \varphi(g_{i+1}) = 0 \in N_{a+1}, \qquad i = 0, \dots, a - 1.`$

That is $`(a + 1) \dim N_a`$ unknowns and $`a (a + 2)`$ linear equations, one per relation and monomial of degree $`a + 1`$. The code builds the integer matrix and finds its rank by exact row reduction. For $`a = 2`$ and $`N = \mathfrak{m}^2`$: 9 unknowns, rank 8, so a 1-dimensional space of maps, the scalars.

</details>

Composition and addition of these arrows are well defined, and $`\mathcal{A}/\mathcal{C}`$ is abelian with $`T`$ exact. The proof checks that the maps with kernel and cokernel in $`\mathcal{C}`$ can be cancelled on either side, like fractions (Gabriel, chapter III; Stacks Project, Lemma 02MS). Stated here, not proved.

### Step 3: an arrow becomes invertible exactly when its kernel and cokernel are in the class

Two facts from Step 2 carry the proof. $`T`$ is exact, and $`T(X) \cong 0`$ exactly when $`X \in \mathcal{C}`$ (Stacks Project, Lemma 02MS).

Take $`f : M \to N`$ in $`\mathcal{A}`$. An arrow in an abelian category is an isomorphism exactly when its kernel and cokernel are 0. Exactness gives $`\ker T(f) = T(\ker f)`$ and $`\mathrm{coker}\, T(f) = T(\mathrm{coker}\, f)`$. So

```math
T(f) \text{ is an isomorphism} \iff T(\ker f) \cong 0 \text{ and } T(\mathrm{coker}\, f) \cong 0 \iff \ker f \in \mathcal{C} \text{ and } \mathrm{coker}\, f \in \mathcal{C}
```

**Read it aloud:** a map becomes invertible in the quotient exactly when what it loses and what it misses both lie in the class.

The inclusion $`\mathfrak{m}^2 \subset S`$ has kernel 0 and cokernel with Hilbert function 1, 2, 0, 0, …, total 3. Both are torsion, so $`S \cong \mathfrak{m}^2`$ in $`\mathrm{qgr}\, S`$.

### Step 4: any exact functor that kills the class passes through the quotient

The **universal property** of the quotient: if $`G : \mathcal{A} \to \mathcal{B}`$ is exact and sends every object of $`\mathcal{C}`$ to 0, there is exactly one exact $`H`$ with $`G = H \circ T`$. A universal property describes an object by the arrows out of it rather than by its contents. The quotient is the most economical way to kill $`\mathcal{C}`$.

The sheaf functor $`M \mapsto \widetilde{M}`$ is exact, because forming fractions is exact. It kills torsion. On the chart $`D_+(x)`$ a section is a fraction $`m/x^j`$ with $`m`$ of degree $`j`$. If $`M_d = 0`$ for $`d \geq d_0`$, then $`x^{d_0} m = 0`$, so

```math
\frac{m}{x^j} = \frac{x^{d_0} m}{x^{j + d_0}} = 0
```

**Read it aloud:** multiply top and bottom by a high power of x; the top lands in a degree where the module is zero.

The same holds on every chart, so $`\widetilde{M} = 0`$. For $`S/\mathfrak{m}^3`$, already $`x^3`$ and $`y^3`$ lie in $`\mathfrak{m}^3`$. By the universal property, $`M \mapsto \widetilde{M}`$ factors through $`\mathrm{qgr}\, S`$.

### Step 5: Serre's theorem, stated

The factored functor $`\mathrm{qgr}\, S \to \mathrm{coh}\, \mathbb{P}^r`$ is an equivalence (Serre 1955, chapter III; Hartshorne, Exercise II.5.9). The key steps:

1. Every quasi-coherent sheaf $`\mathcal{F}`$ is the sheaf of $`\Gamma_*(\mathcal{F})`$ (Hartshorne, Proposition II.5.15). For coherent $`\mathcal{F}`$ a finitely generated part of $`\Gamma_*(\mathcal{F})`$ already does (Hartshorne, Exercise II.5.9). So every coherent sheaf is hit.
2. For a module $`M`$, the natural map $`M \to \Gamma_*(\widetilde{M})`$ has torsion kernel and cokernel. By Step 3 it is an isomorphism in $`\mathrm{qgr}\, S`$.
3. Arrows match: an arrow of sheaves $`\widetilde{M} \to \widetilde{N}`$ is the same as an arrow $`M_{\geq a} \to N`$ for some large $`a`$, which is the limit formula of the quotient.

Key step 2 picks out a best representative for each sheaf. The code reads $`\Gamma_*`$ off $`\widetilde{\mathfrak{m}^2}`$ by gluing the two charts, and gets dimensions 1 and 2 in degrees 0 and 1. That is $`S`$, not $`\mathfrak{m}^2`$: the sheaf fills the holes back in. In computer algebra this is called **saturation**.

### Step 6: the Hilbert polynomial is the shadow of the equivalence

If $`T(f)`$ is an isomorphism for $`f : M \to N`$, Step 1's additivity along $`0 \to \ker f \to M \to N \to \mathrm{coker}\, f \to 0`$ gives

```math
\mathrm{HF}_N(d) - \mathrm{HF}_M(d) = \mathrm{HF}_{\mathrm{coker}\, f}(d) - \mathrm{HF}_{\ker f}(d) = 0 \quad \text{for large } d
```

**Read it aloud:** the two Hilbert functions differ by what the map misses minus what it loses, and both vanish in high degree.

So isomorphic objects of $`\mathrm{qgr}\, S`$ have one Hilbert polynomial, and so do the sheaves. On the sheaf side the same number counts sections, $`\dim \Gamma(\widetilde{M}(n)) = \mathrm{HP}_M(n)`$ for large $`n`$ (Hartshorne, Section III.5). On $`\mathbb{P}^1`$ the code glues sections from the two charts: $`\widetilde{S}(n)`$ and $`\widetilde{\mathfrak{m}^2}(n)`$ have 1, 2, 3, 4, 5 sections for $`n = 0`$ to 4, which is $`n + 1`$, and $`\widetilde{S/\mathfrak{m}^3}(n)`$ has none.

A last module shows the quotient removing a hidden piece. $`S/(xy, y^2)`$ has Hilbert function 1, 2, 1, 1, 1, …. The class of $`y`$ is killed by both $`x`$ and $`y`$: a 1-dimensional torsion submodule in degree 1. Remove it and what is left is $`S/(y)`$, Hilbert function 1, 1, 1, …. Both give one point, $`(1 : 0)`$, with $`\mathrm{HP} = 1`$. Geometers call the removed piece an **embedded point** at the cone's tip, which Proj never sees.

Every graded module comes apart this way, into its largest torsion submodule and a **torsion-free** rest, where no nonzero element is killed by a power of $`\mathfrak{m}`$. The two classes form a **torsion pair**; Tors, closed under sums too, makes the quotient a **localisation**, with the right adjoint $`\Gamma_*`$ of Where this goes next.

---

## Worked numbers, by hand

Over $`S = k[x, y]`$, show that $`S`$ and $`\mathfrak{m}^2`$ become isomorphic and that $`S/\mathfrak{m}^3`$ becomes zero.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`\dim S_d`$, $`d = 0, \dots, 4`$ | monomials $`x^a y^b`$ with $`a + b = d`$ | 1, 2, 3, 4, 5 |
| $`\dim (\mathfrak{m}^2)_d`$ | all of $`S_d`$ once $`d \geq 2`$, else nothing | 0, 0, 3, 4, 5 |
| cokernel of $`\mathfrak{m}^2 \subset S`$ | $`1 - 0`$, $`2 - 0`$, then $`d + 1 - (d + 1)`$ | 1, 2, 0, 0, 0; total 3 |
| kernel of $`\mathfrak{m}^2 \subset S`$ | an inclusion loses nothing | 0 |
| is the cokernel torsion? | zero from degree 2 on | yes, so $`S \cong \mathfrak{m}^2`$ in $`\mathrm{qgr}\, S`$ |
| maps $`S \to \mathfrak{m}^2`$ keeping degree | image of 1 lies in $`(\mathfrak{m}^2)_0 = 0`$ | 0 |
| maps $`\mathfrak{m}^2 \to \mathfrak{m}^2`$ keeping degree | 9 unknowns, rank 8 | 1, the inverse arrow |
| $`\mathrm{HF}(S/\mathfrak{m}^3)`$ | $`d + 1`$ below 3, then 0 | 1, 2, 3, 0, 0; total 6 |
| does $`x^3`$ kill $`S/\mathfrak{m}^3`$? | $`x^3 \in \mathfrak{m}^3`$, and $`y^3`$ too | yes, so its sheaf is 0 |
| $`\mathrm{HP}`$ of $`S`$, $`\mathfrak{m}^2`$, $`S/\mathfrak{m}^3`$ | from degrees 6 and 7: $`8 - 7 = 1`$, $`8 - 7 \cdot 1 = 1`$ | $`n + 1`$, $`n + 1`$, 0 |
| sections of $`\widetilde{\mathfrak{m}^2}(n)`$, $`n = 0, \dots, 4`$ | glue $`x^n t^i`$ with $`y^n s^{n-i}`$: $`0 \leq i \leq n`$ | **1, 2, 3, 4, 5 = n + 1** |

**$`S`$ and $`\mathfrak{m}^2`$ are one object of the quotient, both the sheaf $`\mathcal{O}`$ with $`n + 1`$ sections in twist $`n`$, while the 6-dimensional module $`S/\mathfrak{m}^3`$ is zero there.** The 3 dimensions by which $`S`$ and $`\mathfrak{m}^2`$ differ, and all 6 of $`S/\mathfrak{m}^3`$, live in low degrees that the projective line never sees.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Compare Hilbert functions, not polynomials | $`S`$ and $`\mathfrak{m}^2`$ differ by 1 and 2 in degrees 0 and 1, so they look different | the quotient forgets every low degree; only $`\mathrm{HP} = n + 1`$ is invariant |
| Kill a class not closed under extensions (total dimension at most 2) | cokernels of 1 and 2 dimensions compose to one of 3 | two "isomorphisms" compose to a non-isomorphism |
| Look for the inverse arrow among module maps | 0 maps $`S \to \mathfrak{m}^2`$ in degree 0 | the inverse lives only in the quotient, where there is 1 |
| Read $`S/(xy, y^2)`$ as more than a point | HF 1, 2, 1, 1, … against 1, 1, 1, 1, … | its 1-dimensional torsion piece in degree 1 is zero in the quotient |

---

## Code, from first principles, and it actually runs

Python imports only a greatest-common-divisor routine and Rust only a set type. Every ideal on the card is generated by monomials, so every dimension is a count of monomials and holds over every field $`k`$. The code takes four roads. It finds each Hilbert function twice, by testing monomials against the generators and by multiplying the generators out. It decides torsion twice, by the Hilbert function and by powers of $`x`$ and $`y`$ killing the module. It finds arrows in the quotient as a limit of graded Hom spaces, by exact row reduction. And it glues sections of the sheaves from the two charts, against the Hilbert polynomial fitted from the module.

### Python

```python
# Serre quotients -- the check behind the card.  Standard library only.
# S = k[x, y] over any field k.  Every ideal here is generated by monomials, so
# every dimension is a count of monomials x^a y^b and is the same over every k.
# Roads: Hilbert functions by testing monomials against the generators, and by
# multiplying the generators out; torsion by the Hilbert function, and by powers
# of x and y killing the module (the two charts of the projective line); Hom in
# the quotient as the limit of graded Hom spaces, found by exact row reduction;
# sections of the sheaf glued from the two charts, against the Hilbert polynomial.
from math import gcd

D = 8  # degrees 0..7 are listed


def mons(d):  # the monomials x^a y^b of degree d, as (a, b)
    return [(d - b, b) for b in range(d + 1)] if d >= 0 else []


def divides(g, m):
    return g[0] <= m[0] and g[1] <= m[1]


def inside(gens, m):  # is the monomial m in the ideal generated by gens?
    return any(divides(g, m) for g in gens)


def hf_quot(gens, d):  # road 1: dim (S/I)_d, the monomials no generator divides
    return sum(1 for m in mons(d) if not inside(gens, m))


def hf_ideal(gens, d):  # road 2: dim I_d, by multiplying every generator out
    return len({(g[0] + m[0], g[1] + m[1]) for g in gens for m in mons(d - sum(g))})


def row(v):
    return " ".join(str(t) for t in v)


def rank(rows):  # exact rank of an integer matrix, fraction-free elimination
    rows, r = [list(x) for x in rows], 0
    for c in range(len(rows[0]) if rows else 0):
        p = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                a, b = rows[r][c], rows[i][c]
                rows[i] = [a * u - b * v for u, v in zip(rows[i], rows[r])]
                g = 0
                for t in rows[i]:
                    g = gcd(g, t)
                if g > 1:
                    rows[i] = [t // g for t in rows[i]]
        r += 1
    return r


def hom0(a, b):  # (unknowns, rank) for degree-0 maps from (x, y)^a to (x, y)^b
    gens, tgt = mons(a), [m for m in mons(a) if inside(mons(b), m)]
    cols = [(i, t) for i in range(len(gens)) for t in tgt]
    rows = []  # relations y * g_i = x * g_(i+1) among the generators of (x, y)^a
    for i in range(a):
        for mm in mons(a + 1):
            rows.append([(1 if (j == i and (t[0], t[1] + 1) == mm) else 0)
                         - (1 if (j == i + 1 and (t[0] + 1, t[1]) == mm) else 0) for j, t in cols])
    return len(cols), rank(rows)


m2, m3 = mons(2), mons(3)
mods = [("S", lambda d: d + 1), ("m^2", lambda d: hf_ideal(m2, d)),
        ("S/m^3", lambda d: hf_quot(m3, d)), ("S/(xy,y^2)", lambda d: hf_quot([(1, 1), (0, 2)], d)),
        ("S/(y)", lambda d: hf_quot([(0, 1)], d))]
print("Hilbert functions, degrees d = 0..7")
hf = {}
for name, f in mods:
    hf[name] = [f(d) for d in range(D)]
    print(f"HF {name:<11}: {row(hf[name])}")
for gens in ([], m2, m3, [(1, 1), (0, 2)], [(0, 1)]):  # road 1 against road 2
    assert all(hf_quot(gens, d) + hf_ideal(gens, d) == d + 1 for d in range(D))
print("two roads agree: dim (S/I)_d + dim I_d = d + 1 for all five ideals")
assert hf["S"] == [hf_quot([], d) for d in range(D)]
x3, y3 = inside(m3, (3, 0)), inside(m3, (0, 3))
print(f"S/m^3: x^3 and y^3 kill it: {x3 and y3}; HF zero from d = 3: {hf['S/m^3'][3:] == [0] * 5}")
assert x3 and y3 and hf["S/m^3"][3:] == [0] * 5 and sum(hf["S/m^3"]) == 6
xy = inside([(0, 1)], (D, 0))
print(f"S/(y): x^{D} kills it: {xy}; HF never zero: {0 not in hf['S/(y)']}")
assert not xy and 0 not in hf["S/(y)"]
cok = [hf["S"][d] - hf["m^2"][d] for d in range(D)]
print(f"inclusion m^2 -> S: kernel 0; cokernel S/m^2 has HF {row(cok)}, total {sum(cok)}")
assert cok == [hf_quot(m2, d) for d in range(D)] and sum(cok) == 3
I = [(1, 1), (0, 2)]
tp = [sum(1 for m in mons(d) if not inside(I, m) and inside(I, (m[0] + D, m[1]))
          and inside(I, (m[0], m[1] + D))) for d in range(D)]
print(f"torsion part of S/(xy,y^2): {row(tp)}; what is left: {row(h - t for h, t in zip(hf['S/(xy,y^2)'], tp))}")
assert [h - t for h, t in zip(hf["S/(xy,y^2)"], tp)] == hf["S/(y)"] and sum(tp) == 1
hs = [u - r for u, r in (hom0(a, 0) for a in range(4))]
hm = [u - r for u, r in (hom0(a, 2) for a in range(4))]
print("maps m^2 -> m^2: %d unknowns, rank %d" % hom0(2, 2))
print(f"dim Hom_0(m^a, S)   for a = 0..3: {row(hs)}")
print(f"dim Hom_0(m^a, m^2) for a = 0..3: {row(hm)}")
print(f"S -> m^2: maps in graded modules {hm[0]}, maps in the quotient {hm[-1]}")
assert hs == [1, 1, 1, 1] and hm == [0, 0, 1, 1] and hm[0] == hf["m^2"][0]
print("Hilbert polynomials, read off degrees 6 and 7, and the degree they start to hold")
hp = {}
for name, _ in mods:
    h = hf[name]
    s = h[D - 1] - h[D - 2]
    c = h[D - 1] - s * (D - 1)
    start = min(d for d in range(D) if all(h[e] == s * e + c for e in range(d, D)))
    hp[name] = (s, c)
    print(f"HP {name:<11}: {s} n + {c}, equal to HF from d = {start}")
assert hp["S"] == hp["m^2"] == (1, 1) and hp["S/m^3"] == (0, 0) and hp["S/(xy,y^2)"] == hp["S/(y)"] == (0, 1)


def sections(alive_x, alive_y, n, K=6):  # glue x^n t^i (x-chart) with y^n s^(n-i) (y-chart)
    tx = {m[1] for k in range(K) for m in mons(n + k) if alive_x(m)}
    sy = {m[0] for k in range(K) for m in mons(n + k) if alive_y(m)}
    return sum(1 for i in range(-K, K + 1) if i in tx and n - i in sy)


ns = list(range(-2, 5))
inI = lambda gens: (lambda m: inside(gens, m))
lives = lambda gens, v: (lambda m: not inside(gens, m) and not inside(gens, (m[0] + v[0] * D, m[1] + v[1] * D)))
sec = {"S": [sections(lambda m: True, lambda m: True, n) for n in ns],
       "m^2": [sections(inI(m2), inI(m2), n) for n in ns],
       "S/m^3": [sections(lives(m3, (1, 0)), lives(m3, (0, 1)), n) for n in ns]}
for name in sec:
    print(f"sections of {name}~(n), n = -2..4 : {row(sec[name])}")
    s, c = hp[name]
    assert all(sec[name][j] == s * n + c for j, n in enumerate(ns) if n >= 0)
assert sec["m^2"] == sec["S"] == [0, 0, 1, 2, 3, 4, 5] and sec["S/m^3"] == [0] * 7
print(f"m^2 read back from its sheaf, degrees 0 and 1: {sec['m^2'][2]} {sec['m^2'][3]} (S has {hf['S'][0]} {hf['S'][1]})")
q = [hf_quot(mons(1), d) for d in range(D)]
print(f"class 'total dimension <= 2': S/m = {sum(q)}, m/m^2 = {sum(cok) - sum(q)}, S/m^2 = {sum(cok)}")
assert sum(q) <= 2 and sum(cok) - sum(q) <= 2 and sum(cok) > 2
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Hilbert functions, degrees d = 0..7
HF S          : 1 2 3 4 5 6 7 8
HF m^2        : 0 0 3 4 5 6 7 8
HF S/m^3      : 1 2 3 0 0 0 0 0
HF S/(xy,y^2) : 1 2 1 1 1 1 1 1
HF S/(y)      : 1 1 1 1 1 1 1 1
two roads agree: dim (S/I)_d + dim I_d = d + 1 for all five ideals
S/m^3: x^3 and y^3 kill it: True; HF zero from d = 3: True
S/(y): x^8 kills it: False; HF never zero: True
inclusion m^2 -> S: kernel 0; cokernel S/m^2 has HF 1 2 0 0 0 0 0 0, total 3
torsion part of S/(xy,y^2): 0 1 0 0 0 0 0 0; what is left: 1 1 1 1 1 1 1 1
maps m^2 -> m^2: 9 unknowns, rank 8
dim Hom_0(m^a, S)   for a = 0..3: 1 1 1 1
dim Hom_0(m^a, m^2) for a = 0..3: 0 0 1 1
S -> m^2: maps in graded modules 0, maps in the quotient 1
Hilbert polynomials, read off degrees 6 and 7, and the degree they start to hold
HP S          : 1 n + 1, equal to HF from d = 0
HP m^2        : 1 n + 1, equal to HF from d = 2
HP S/m^3      : 0 n + 0, equal to HF from d = 3
HP S/(xy,y^2) : 0 n + 1, equal to HF from d = 2
HP S/(y)      : 0 n + 1, equal to HF from d = 0
sections of S~(n), n = -2..4 : 0 0 1 2 3 4 5
sections of m^2~(n), n = -2..4 : 0 0 1 2 3 4 5
sections of S/m^3~(n), n = -2..4 : 0 0 0 0 0 0 0
m^2 read back from its sheaf, degrees 0 and 1: 1 2 (S has 1 2)
class 'total dimension <= 2': S/m = 1, m/m^2 = 2, S/m^2 = 3
ALL CHECKS PASS
```

### Rust

```rust
// Serre quotients -- the check behind the card.  Rust std only, no crates.
// S = k[x, y] over any field k.  Every ideal here is generated by monomials, so
// every dimension is a count of monomials x^a y^b and is the same over every k.
// Roads: Hilbert functions by testing monomials against the generators, and by
// multiplying the generators out; torsion by the Hilbert function, and by powers
// of x and y killing the module (the two charts of the projective line); Hom in
// the quotient as the limit of graded Hom spaces, found by exact row reduction;
// sections of the sheaf glued from the two charts, against the Hilbert polynomial.
use std::collections::BTreeSet;

const D: i64 = 8; // degrees 0..7 are listed
type M = (i64, i64);

fn mons(d: i64) -> Vec<M> {
    if d < 0 { return vec![]; }
    (0..=d).map(|b| (d - b, b)).collect()
}
fn divides(g: M, m: M) -> bool { g.0 <= m.0 && g.1 <= m.1 }
fn inside(gens: &[M], m: M) -> bool { gens.iter().any(|&g| divides(g, m)) }
// road 1: dim (S/I)_d, the monomials no generator divides
fn hf_quot(gens: &[M], d: i64) -> i64 { mons(d).into_iter().filter(|&m| !inside(gens, m)).count() as i64 }
// road 2: dim I_d, by multiplying every generator out
fn hf_ideal(gens: &[M], d: i64) -> i64 {
    let mut s = BTreeSet::new();
    for g in gens { for m in mons(d - g.0 - g.1) { s.insert((g.0 + m.0, g.1 + m.1)); } }
    s.len() as i64
}
fn row(v: &[i64]) -> String { v.iter().map(|t| t.to_string()).collect::<Vec<_>>().join(" ") }
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }

fn rank(mut rows: Vec<Vec<i64>>) -> usize { // exact rank, fraction-free elimination
    let mut r = 0;
    let nc = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..nc {
        let p = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, p);
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let (a, b) = (rows[r][c], rows[i][c]);
                let nr: Vec<i64> = rows[i].iter().zip(rows[r].iter()).map(|(u, v)| a.checked_mul(*u).unwrap() - b.checked_mul(*v).unwrap()).collect();
                let g = nr.iter().fold(0, |g, &t| gcd(g, t));
                rows[i] = if g > 1 { nr.iter().map(|t| t / g).collect() } else { nr };
            }
        }
        r += 1;
    }
    r
}

fn hom0(a: i64, b: i64) -> (i64, i64) { // (unknowns, rank) for degree-0 maps from (x, y)^a to (x, y)^b
    let gens = mons(a);
    let tgt: Vec<M> = mons(a).into_iter().filter(|&m| inside(&mons(b), m)).collect();
    let mut cols = vec![];
    for i in 0..gens.len() as i64 { for &t in &tgt { cols.push((i, t)); } }
    let mut rows = vec![]; // relations y * g_i = x * g_(i+1) among the generators of (x, y)^a
    for i in 0..a {
        for mm in mons(a + 1) {
            rows.push(cols.iter().map(|&(j, t)| (if j == i && (t.0, t.1 + 1) == mm { 1 } else { 0 })
                - (if j == i + 1 && (t.0 + 1, t.1) == mm { 1 } else { 0 })).collect());
        }
    }
    (cols.len() as i64, rank(rows) as i64)
}

// glue x^n t^i (x-chart) with y^n s^(n-i) (y-chart)
fn sections(ax: &dyn Fn(M) -> bool, ay: &dyn Fn(M) -> bool, n: i64) -> i64 {
    let k = 6;
    let mut tx = BTreeSet::new();
    let mut sy = BTreeSet::new();
    for j in 0..k { for m in mons(n + j) { if ax(m) { tx.insert(m.1); } if ay(m) { sy.insert(m.0); } } }
    (-k..=k).filter(|i| tx.contains(i) && sy.contains(&(n - i))).count() as i64
}

fn main() {
    let (m2, m3) = (mons(2), mons(3));
    let ixy: Vec<M> = vec![(1, 1), (0, 2)];
    let iy: Vec<M> = vec![(0, 1)];
    let names = ["S", "m^2", "S/m^3", "S/(xy,y^2)", "S/(y)"];
    let fs: Vec<Box<dyn Fn(i64) -> i64>> = vec![Box::new(|d| d + 1), Box::new(|d| hf_ideal(&m2, d)),
        Box::new(|d| hf_quot(&m3, d)), Box::new(|d| hf_quot(&ixy, d)), Box::new(|d| hf_quot(&iy, d))];
    println!("Hilbert functions, degrees d = 0..7");
    let hf: Vec<Vec<i64>> = fs.iter().map(|f| (0..D).map(|d| f(d)).collect()).collect();
    for (n, h) in names.iter().zip(hf.iter()) { println!("HF {:<11}: {}", n, row(h)); }
    for gens in [vec![], m2.clone(), m3.clone(), ixy.clone(), iy.clone()] { // road 1 against road 2
        assert!((0..D).all(|d| hf_quot(&gens, d) + hf_ideal(&gens, d) == d + 1));
    }
    println!("two roads agree: dim (S/I)_d + dim I_d = d + 1 for all five ideals");
    assert!(hf[0] == (0..D).map(|d| hf_quot(&[], d)).collect::<Vec<_>>());
    let (x3, y3) = (inside(&m3, (3, 0)), inside(&m3, (0, 3)));
    let z3 = hf[2][3..].iter().all(|&t| t == 0);
    println!("S/m^3: x^3 and y^3 kill it: {}; HF zero from d = 3: {}", cap(x3 && y3), cap(z3));
    assert!(x3 && y3 && z3 && hf[2].iter().sum::<i64>() == 6);
    let xy = inside(&iy, (D, 0));
    let nz = !hf[4].contains(&0);
    println!("S/(y): x^{} kills it: {}; HF never zero: {}", D, cap(xy), cap(nz));
    assert!(!xy && nz);
    let cok: Vec<i64> = (0..D as usize).map(|d| hf[0][d] - hf[1][d]).collect();
    let tc: i64 = cok.iter().sum();
    println!("inclusion m^2 -> S: kernel 0; cokernel S/m^2 has HF {}, total {}", row(&cok), tc);
    assert!(cok == (0..D).map(|d| hf_quot(&m2, d)).collect::<Vec<_>>() && tc == 3);
    let tp: Vec<i64> = (0..D).map(|d| mons(d).into_iter().filter(|&m| !inside(&ixy, m)
        && inside(&ixy, (m.0 + D, m.1)) && inside(&ixy, (m.0, m.1 + D))).count() as i64).collect();
    let left: Vec<i64> = (0..D as usize).map(|d| hf[3][d] - tp[d]).collect();
    println!("torsion part of S/(xy,y^2): {}; what is left: {}", row(&tp), row(&left));
    assert!(left == hf[4] && tp.iter().sum::<i64>() == 1);
    let hs: Vec<i64> = (0..4).map(|a| { let (u, r) = hom0(a, 0); u - r }).collect();
    let hm: Vec<i64> = (0..4).map(|a| { let (u, r) = hom0(a, 2); u - r }).collect();
    let (u2, r2) = hom0(2, 2);
    println!("maps m^2 -> m^2: {} unknowns, rank {}", u2, r2);
    println!("dim Hom_0(m^a, S)   for a = 0..3: {}", row(&hs));
    println!("dim Hom_0(m^a, m^2) for a = 0..3: {}", row(&hm));
    println!("S -> m^2: maps in graded modules {}, maps in the quotient {}", hm[0], hm[3]);
    assert!(hs == vec![1, 1, 1, 1] && hm == vec![0, 0, 1, 1] && hm[0] == hf[1][0]);
    println!("Hilbert polynomials, read off degrees 6 and 7, and the degree they start to hold");
    let mut hp = vec![];
    for (n, h) in names.iter().zip(hf.iter()) {
        let du = D as usize;
        let s = h[du - 1] - h[du - 2];
        let c = h[du - 1] - s * (D - 1);
        let start = (0..D).find(|&d| (d..D).all(|e| h[e as usize] == s * e + c)).unwrap();
        hp.push((s, c));
        println!("HP {:<11}: {} n + {}, equal to HF from d = {}", n, s, c, start);
    }
    assert!(hp[0] == (1, 1) && hp[1] == (1, 1) && hp[2] == (0, 0) && hp[3] == (0, 1) && hp[4] == (0, 1));
    let ns: Vec<i64> = (-2..5).collect();
    let lx = |m: M| !inside(&m3, m) && !inside(&m3, (m.0 + D, m.1));
    let ly = |m: M| !inside(&m3, m) && !inside(&m3, (m.0, m.1 + D));
    let in2 = |m: M| inside(&m2, m);
    let all = |_m: M| true;
    let sec: Vec<Vec<i64>> = vec![ns.iter().map(|&n| sections(&all, &all, n)).collect(),
        ns.iter().map(|&n| sections(&in2, &in2, n)).collect(), ns.iter().map(|&n| sections(&lx, &ly, n)).collect()];
    for j in 0..3 {
        println!("sections of {}~(n), n = -2..4 : {}", names[j], row(&sec[j]));
        let (s, c) = hp[j];
        assert!(ns.iter().enumerate().all(|(i, &n)| n < 0 || sec[j][i] == s * n + c));
    }
    assert!(sec[1] == sec[0] && sec[0] == vec![0, 0, 1, 2, 3, 4, 5] && sec[2] == vec![0; 7]);
    println!("m^2 read back from its sheaf, degrees 0 and 1: {} {} (S has {} {})", sec[1][2], sec[1][3], hf[0][0], hf[0][1]);
    let q: i64 = (0..D).map(|d| hf_quot(&mons(1), d)).sum();
    println!("class 'total dimension <= 2': S/m = {}, m/m^2 = {}, S/m^2 = {}", q, tc - q, tc);
    assert!(q <= 2 && tc - q <= 2 && tc > 2);
    println!("ALL CHECKS PASS");
}
fn cap(b: bool) -> &'static str { if b { "True" } else { "False" } }
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Hilbert functions, degrees d = 0..7
HF S          : 1 2 3 4 5 6 7 8
HF m^2        : 0 0 3 4 5 6 7 8
HF S/m^3      : 1 2 3 0 0 0 0 0
HF S/(xy,y^2) : 1 2 1 1 1 1 1 1
HF S/(y)      : 1 1 1 1 1 1 1 1
two roads agree: dim (S/I)_d + dim I_d = d + 1 for all five ideals
S/m^3: x^3 and y^3 kill it: True; HF zero from d = 3: True
S/(y): x^8 kills it: False; HF never zero: True
inclusion m^2 -> S: kernel 0; cokernel S/m^2 has HF 1 2 0 0 0 0 0 0, total 3
torsion part of S/(xy,y^2): 0 1 0 0 0 0 0 0; what is left: 1 1 1 1 1 1 1 1
maps m^2 -> m^2: 9 unknowns, rank 8
dim Hom_0(m^a, S)   for a = 0..3: 1 1 1 1
dim Hom_0(m^a, m^2) for a = 0..3: 0 0 1 1
S -> m^2: maps in graded modules 0, maps in the quotient 1
Hilbert polynomials, read off degrees 6 and 7, and the degree they start to hold
HP S          : 1 n + 1, equal to HF from d = 0
HP m^2        : 1 n + 1, equal to HF from d = 2
HP S/m^3      : 0 n + 0, equal to HF from d = 3
HP S/(xy,y^2) : 0 n + 1, equal to HF from d = 2
HP S/(y)      : 0 n + 1, equal to HF from d = 0
sections of S~(n), n = -2..4 : 0 0 1 2 3 4 5
sections of m^2~(n), n = -2..4 : 0 0 1 2 3 4 5
sections of S/m^3~(n), n = -2..4 : 0 0 0 0 0 0 0
m^2 read back from its sheaf, degrees 0 and 1: 1 2 (S has 1 2)
class 'total dimension <= 2': S/m = 1, m/m^2 = 2, S/m^2 = 3
ALL CHECKS PASS
```

### Lean

Lean proves Steps 3 and 4 for every Serre subcategory of every abelian category, and checks the Hilbert functions in the worked numbers.

- Take an arrow $`f`$ of $`\mathcal{A}`$ and a Serre subcategory $`\mathcal{C}`$. Then $`T(f)`$ is an isomorphism exactly when $`\ker f`$ and $`\mathrm{coker}\, f`$ lie in $`\mathcal{C}`$.
- Take an object $`X`$ of $`\mathcal{A}`$. Then $`T(X) \cong 0`$ exactly when $`X \in \mathcal{C}`$.
- Take an exact functor $`G : \mathcal{A} \to \mathcal{B}`$ that sends every object of $`\mathcal{C}`$ to 0, with $`\mathcal{B}`$ abelian. Then some exact $`H`$ has $`H \circ T \cong G`$, and every other such $`H`$ is isomorphic to it.
- Count monomials degree by degree, from 0 to 7. Then $`S`$ has 1, 2, …, 8 and $`\mathfrak{m}^2`$ has 0, 0, 3, 4, …, 8.
- Take $`S/\mathfrak{m}^2`$ and $`S/\mathfrak{m}^3`$. Then their Hilbert functions read 1, 2, then 0, and 1, 2, 3, then 0: totals 3 and 6, both torsion.
- Take $`S/(xy, y^2)`$ and $`S/(y)`$. Then their Hilbert functions read 1, 2, 1, 1, … and 1, 1, 1, ….
- Take $`a = 2`$. Then maps $`\mathfrak{m}^a \to \mathfrak{m}^2`$ have 9 unknowns and 8 equations.

Serre's theorem is not in Mathlib, so it, the rank 8 and the glued sections are left to the Python and Rust checks.

```lean
-- Serre quotients: in the quotient of an abelian category by a Serre subcategory, an arrow becomes invertible exactly when its kernel and cokernel lie in the class, an object becomes zero exactly when it lies in the class, and every exact functor that kills the class passes through the quotient in one way only.
import Mathlib.CategoryTheory.Abelian.SerreClass.Localization

open CategoryTheory Limits

universe v u v' u'


variable {C : Type u} [Category.{v} C] [Abelian C]

/-- In the quotient category `C / P` of an abelian category by a Serre subcategory `P`
(Mathlib's localization `P.isoModSerre.Localization` with quotient functor
`T = P.isoModSerre.Q`), the image `T(f)` of an arrow `f` is an isomorphism exactly when
the kernel of `f` and the cokernel of `f` both lie in the class. -/
theorem quotient_map_isIso_iff_kernel_and_cokernel_in_class
    (P : ObjectProperty C) [P.IsSerreClass] {X Y : C} (f : X ⟶ Y) :
    IsIso (P.isoModSerre.Q.map f) ↔ P (kernel f) ∧ P (cokernel f) := by
  rw [ObjectProperty.SerreClassLocalization.isIso_map_iff P.isoModSerre.Q P]
  rfl

/-- In the quotient category `C / P` by a Serre subcategory `P`, an object becomes zero
exactly when it lies in the class: `T(X) ≅ 0` if and only if `X ∈ P`. -/
theorem quotient_obj_isZero_iff_in_class
    (P : ObjectProperty C) [P.IsSerreClass] (X : C) :
    IsZero (P.isoModSerre.Q.obj X) ↔ P X := by
  exact ObjectProperty.SerreClassLocalization.isZero_obj_iff P.isoModSerre.Q P X

/-- Universal property of the Serre quotient: if `G : C ⥤ E` is an exact functor to an
abelian category that sends every object of the Serre subcategory `P` to zero, then there
is an exact functor `H` out of the quotient with `G ≅ H ∘ T`, and any other exact functor
`H'` with `G ≅ H' ∘ T` is isomorphic to `H`. -/
theorem exact_functor_killing_class_factors_uniquely_through_quotient
    (P : ObjectProperty C) [P.IsSerreClass]
    {E : Type u'} [Category.{v'} E] [Abelian E] (G : C ⥤ E)
    [PreservesFiniteLimits G] [PreservesFiniteColimits G]
    (hG : ∀ X : C, P X → IsZero (G.obj X)) :
    ∃ H : P.isoModSerre.Localization ⥤ E,
      PreservesFiniteLimits H ∧ PreservesFiniteColimits H ∧
      Nonempty (P.isoModSerre.Q ⋙ H ≅ G) ∧
      ∀ H' : P.isoModSerre.Localization ⥤ E,
        PreservesFiniteLimits H' → PreservesFiniteColimits H' →
        Nonempty (P.isoModSerre.Q ⋙ H' ≅ G) → Nonempty (H' ≅ H) := by
  let L := P.isoModSerre.Q
  have hinv : P.isoModSerre.IsInvertedBy G :=
    (P.isoModSerre_isInvertedBy_iff G).2 (fun X hX => hG X hX)
  let H := Localization.lift G hinv L
  have e : L ⋙ H ≅ G := Localization.fac G hinv L
  have h1 : PreservesFiniteLimits (L ⋙ H) := preservesFiniteLimits_of_natIso e.symm
  have h2 : PreservesFiniteColimits (L ⋙ H) := preservesFiniteColimits_of_natIso e.symm
  refine ⟨H, (ObjectProperty.SerreClassLocalization.preservesFiniteLimits_comp_iff L P H).1 h1,
    (ObjectProperty.SerreClassLocalization.preservesFiniteColimits_comp_iff L P H).1 h2,
    ⟨e⟩, ?_⟩
  intro H' _ _ ⟨e'⟩
  exact ⟨((Localization.fullyFaithfulWhiskeringLeft L P.isoModSerre E).preimageIso (e' ≪≫ e.symm))⟩


/-! Worked numbers over `S = k[x, y]`, monomial by monomial.  A monomial `x^a y^b` is the
pair `(a, b)`; every ideal on the card is generated by monomials, so each dimension is a
count of monomials. -/

-- `dim S_d = d + 1` for `d = 0, …, 7`: the line 1, 2, 3, …, 8 of the card's chart.
example : (List.range 8).map (fun d => ((List.range (d + 1)).map (fun b => (d - b, b))).length) =
    [1, 2, 3, 4, 5, 6, 7, 8] := by decide

-- `HF(m^2)`: monomials of degree `d` divisible by one of `x^2, xy, y^2`: 0, 0, 3, 4, 5, ….
example : (List.range 8).map (fun d => (((List.range (d + 1)).map (fun b => (d - b, b))).filter
    (fun m => ([(2, 0), (1, 1), (0, 2)] : List (ℕ × ℕ)).any (fun g => g.1 ≤ m.1 && g.2 ≤ m.2))).length) =
    [0, 0, 3, 4, 5, 6, 7, 8] := by decide

-- `HF(S/m^3)`: monomials of degree `d` divisible by none of `x^3, x^2y, xy^2, y^3`:
-- 1, 2, 3, then 0 from degree 3 on, total 6, so `S/m^3` is torsion.
example : (List.range 8).map (fun d => (((List.range (d + 1)).map (fun b => (d - b, b))).filter
    (fun m => !([(3, 0), (2, 1), (1, 2), (0, 3)] : List (ℕ × ℕ)).any (fun g => g.1 ≤ m.1 && g.2 ≤ m.2))).length) =
    [1, 2, 3, 0, 0, 0, 0, 0] := by decide

-- The cokernel `S/m^2` of `m^2 ⊂ S` has HF 1, 2, 0, 0, …, total `1 + 2 = 3`.
example : (List.range 8).map (fun d => (((List.range (d + 1)).map (fun b => (d - b, b))).filter
    (fun m => !([(2, 0), (1, 1), (0, 2)] : List (ℕ × ℕ)).any (fun g => g.1 ≤ m.1 && g.2 ≤ m.2))).length) =
    [1, 2, 0, 0, 0, 0, 0, 0] := by decide

-- `HF(S/(xy, y^2))` is 1, 2, 1, 1, …; `HF(S/(y))` is 1, 1, 1, ….
example : (List.range 8).map (fun d => (((List.range (d + 1)).map (fun b => (d - b, b))).filter
    (fun m => !([(1, 1), (0, 2)] : List (ℕ × ℕ)).any (fun g => g.1 ≤ m.1 && g.2 ≤ m.2))).length) =
    [1, 2, 1, 1, 1, 1, 1, 1] := by decide

example : (List.range 8).map (fun d => (((List.range (d + 1)).map (fun b => (d - b, b))).filter
    (fun m => !([(0, 1)] : List (ℕ × ℕ)).any (fun g => g.1 ≤ m.1 && g.2 ≤ m.2))).length) =
    [1, 1, 1, 1, 1, 1, 1, 1] := by decide

-- Totals: `S/m^2` has `1 + 2 = 3` dimensions, `S/m^3` has `1 + 2 + 3 = 6`, and
-- `S/m^k` has `k(k+1)/2`.
example : 1 + 2 = 3 ∧ 1 + 2 + 3 = 6 ∧ 2 * 3 / 2 = 3 ∧ 3 * 4 / 2 = 6 := by decide

-- Maps `m^a → m^2` for `a = 2`: `(a + 1) · dim (m^2)_2 = 9` unknowns, `a (a + 2) = 8` equations.
example : (2 + 1) * 3 = 9 ∧ 2 * (2 + 2) = 8 := by decide

#print axioms quotient_map_isIso_iff_kernel_and_cokernel_in_class
#print axioms quotient_obj_isZero_iff_in_class
#print axioms exact_functor_killing_class_factors_uniquely_through_quotient
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'quotient_map_isIso_iff_kernel_and_cokernel_in_class' depends on axioms: [propext, Classical.choice, Quot.sound]
'quotient_obj_isZero_iff_in_class' depends on axioms: [propext, Classical.choice, Quot.sound]
'exact_functor_killing_class_factors_uniquely_through_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many dimensions separate $`S`$ from $`\mathfrak{m}^3`$, and from which $`a`$ do maps $`\mathfrak{m}^a \to \mathfrak{m}^3`$ appear? Change `hom0(a, 2)` to `hom0(a, 3)` with `range(5)`. Answer: 6 dimensions ($`1 + 2 + 3`$), and the dimensions read 0, 0, 0, 1, 1 (the label still says m^2). Still one object of the quotient. Then an assert stops the run.
> - Guess first: what Hilbert polynomial does a double point have? Replace the generator `(0, 1)` of $`(y)`$ by `(0, 2)`, giving $`S/(y^2)`$. Answer: the line for S/(y) reads 1, 2, 2, 2, …, so $`\mathrm{HP} = 2`$: a point counted twice. Then an assert stops the run.
> - Guess first: does raising the bound to "total dimension at most 5" make that class a Serre subcategory? Answer: no. $`\mathfrak{m}^2/\mathfrak{m}^3`$ and $`S/\mathfrak{m}^2`$ each have 3 dimensions, but their extension $`S/\mathfrak{m}^3`$ has 6. No bound on total dimension survives extensions.

---

## The usual mistake

> [!warning]
> **Treating an isomorphism in the quotient as an isomorphism of modules.** In $`\mathrm{qgr}\, S`$, $`S \cong \mathfrak{m}^2`$, yet there is no nonzero module map $`S \to \mathfrak{m}^2`$ at all: the degree-0 space of such maps has dimension 0. The inverse exists only as a new arrow of the quotient, built from the part $`\mathfrak{m}^2 \subseteq S`$. The quotient keeps every object, adds inverses for maps whose kernel and cokernel lie in the class, and makes some arrows equal: the projection $`S \to S/\mathfrak{m}^3`$ becomes 0.
>
> - **Reading geometry off low degrees.** $`S/\mathfrak{m}^3`$ has 6 dimensions and gives the zero sheaf. $`S/(xy, y^2)`$ has Hilbert function 1, 2, 1, 1, … and gives one point, like $`S/(y)`$.
> - **Calling a module torsion because one element kills it.** $`y`$ kills $`S/(y)`$, but its Hilbert polynomial is 1 and its sheaf is a point, not 0.
> - **Expecting $`\Gamma_*`$ to give back the module you started with.** From $`\widetilde{\mathfrak{m}^2}`$ it gives dimensions 1 and 2 in degrees 0 and 1: the module $`S`$, not $`\mathfrak{m}^2`$.

---

## Where you meet it in real life

- **Computer algebra.** Systems such as Macaulay2 and Singular store a projective scheme as a homogeneous ideal. To compare two of them they saturate first: the ideal $`\mathfrak{m}^2`$ saturates to the whole ring, exactly the $`\Gamma_*`$ of Step 5.
- **Noncommutative geometry.** Artin and Zhang (1994) define the "projective scheme" of a noncommutative graded ring as $`\mathrm{qgr}`$ of its graded modules, with no space underneath. Quantum planes, where $`yx = qxy`$, are studied this way ([The quantum plane](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/10-quantum-plane-and-q-binomial-coefficients.md)).
- **Rebuilding a space from its sheaves.** Gabriel (1962) proved that a Noetherian scheme can be rebuilt from its abelian category of quasi-coherent sheaves. Serre quotients are how open subsets appear: removing a closed set is a quotient by the sheaves supported on it.
- **Homotopy groups of spheres.** Serre (1953) computed homotopy groups "modulo a class" of abelian groups, such as the finite ones. Working modulo finite groups showed that $`\pi_i(S^n)`$ is finite except for $`i = n`$, and $`i = 2n - 1`$ with $`n`$ even.

> **Say it back**
> A Serre subcategory is a class of objects closed under subobjects, quotients and extensions. The quotient category keeps every object, adds arrows and makes some arrows equal, so each object of the class becomes zero. A map becomes invertible there exactly when its kernel and cokernel lie in the class. Over $`k[x, y]`$, killing the modules that vanish in high degree makes $`S`$ and $`\mathfrak{m}^2`$ one object and $`S/\mathfrak{m}^3`$ zero. Serre's theorem says the result is the coherent sheaves on the projective line, and the Hilbert polynomial, $`n + 1`$ for $`\mathcal{O}`$, is what survives.

---

## What this builds on

- [Abelian categories](01-abelian-categories.md): kernels, cokernels and short exact sequences in a category, which the Serre condition and the quotient are made of.
- [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md): functors that keep short exact sequences, the kind $`T`$ and $`M \mapsto \widetilde{M}`$ are, and direct limits, used for the arrows of the quotient.
- [Proj](../06-Schemes%20and%20Modern%20Language/10-proj-of-a-graded-ring.md): the projective line as Proj of $`k[x, y]`$, its charts $`D_+(x)`$ and $`D_+(y)`$, and the irrelevant ideal $`\mathfrak{m}`$ it leaves out.
- [Quasi-coherent sheaves](../06-Schemes%20and%20Modern%20Language/11-quasi-coherent-and-coherent-sheaves.md): the sheaf $`\widetilde{M}`$ of a graded module, coherent sheaves and the twists $`\mathcal{O}(n)`$, which this card shows forget exactly the torsion modules.
- [Degree](../02-Affine%20and%20Projective%20Varieties/09-degree-and-the-hilbert-polynomial.md): the Hilbert function and Hilbert polynomial, here the invariant that survives the quotient.

## Where this goes next

- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): the next card; chains of objects and maps in any abelian category, including $`\mathrm{qgr}\, S`$.
- [Derived categories](09-derived-categories.md): the same move one level up. The Verdier quotient declares the acyclic complexes zero, so that maps inducing isomorphisms on cohomology become invertible.
- [Triangulated categories](10-triangulated-categories.md): the setting where Verdier quotients live, with thick subcategories in the role of Serre subcategories.
- [Equivalence of categories](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): the precise meaning of "the same category" used in Serre's theorem.
- [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): for all graded modules, not only finitely generated ones, $`\Gamma_*`$ summed over every twist $`n \in \mathbb{Z}`$ is the right adjoint of $`T`$ (arrows from $`T(M)`$ to a sheaf $`\mathcal{F}`$ match module maps from M to $`\Gamma_*(\mathcal{F})`$ one for one), which is why each sheaf has a best module behind it.
- [Universal properties](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): the general form of Step 4, an object fixed by the arrows out of it.
- [Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md): a ring and its n by n matrix ring have the same modules, and every such equivalence comes from a finitely generated projective generator.

Serre's theorem matches sheaves with modules up to torsion; which homological questions about sheaves, such as their cohomology, can then be asked and answered on the module side?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Gabriel, Pierre. "Des catégories abéliennes." *Bulletin de la Société Mathématique de France* 90 (1962): 323–448. [doi:10.24033/bsmf.1583](https://doi.org/10.24033/bsmf.1583). Chapter III builds the quotient of an abelian category by a Serre subcategory and its universal property; Chapter VI, section 3, rebuilds a Noetherian scheme from its quasi-coherent sheaves.
- Serre, Jean-Pierre. "Faisceaux algébriques cohérents." *Annals of Mathematics* 61, no. 2 (1955): 197–278. [doi:10.2307/1969915](https://doi.org/10.2307/1969915). Chapter III matches coherent sheaves on projective space with graded modules, modules being identified when they agree in high degree.
- Artin, Michael, and James J. Zhang. "Noncommutative projective schemes." *Advances in Mathematics* 109 (1994): 228–287. [doi:10.1006/aima.1994.1087](https://doi.org/10.1006/aima.1994.1087). States Serre's theorem as an equivalence with the quotient of graded modules by torsion modules, and uses it to define noncommutative projective schemes.
- Hartshorne, Robin. *Algebraic Geometry*. Springer, Graduate Texts in Mathematics 52, 1977. [doi:10.1007/978-1-4757-3849-0](https://doi.org/10.1007/978-1-4757-3849-0). Section II.5: the sheaf $`\Gamma_*`$ reads back, Proposition II.5.15, and Exercise II.5.9, the graded-module form of Serre's theorem; Section III.5 for sections in high twists.
- The Stacks Project Authors. *The Stacks Project*, Lemma 12.10.6. [Tag 02MS](https://stacks.math.columbia.edu/tag/02MS). Proves that the quotient by a Serre subcategory exists, is abelian, has an exact quotient functor whose kernel is the subcategory, and has the universal property of Step 4.
