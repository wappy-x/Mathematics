# Morita equivalence: a ring and its n by n matrix ring have the same modules, and every such equivalence comes from a finitely generated projective generator

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Morita equivalence

---

## General Overview

Take $`V = \mathbb{Q}^3`$, the 3-dimensional space of triples of rational numbers ($`\mathbb{Q}`$, the fractions). Stack two copies of it as a column: each member of $`V^2`$ is a pair $`(v_1, v_2)`$ of vectors from $`V`$. That is 6 numbers in all. A 2 by 2 rational matrix acts on the column the usual way: the top entry becomes $`a_{11} v_1 + a_{12} v_2`$, the bottom $`a_{21} v_1 + a_{22} v_2`$.

So $`V^2`$ is a module over the matrix ring $`M_2(\mathbb{Q})`$: a set the ring's members act on, with the action adding and composing as matrices do ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)).

The surprise is the converse. Every $`M_2(\mathbb{Q})`$-module arises this way, from one vector space that is unique up to isomorphism, and the maps match too. A 6-dimensional $`M_2(\mathbb{Q})`$-module is a 3-dimensional vector space in disguise. To undo the disguise, apply the matrix $`e = E_{11}`$ (1 in the top-left corner, 0 elsewhere): it keeps the top entry and kills the bottom, and the top entries are $`V`$.

Two rings whose modules correspond like this, maps and all, are **Morita equivalent**. The rings themselves can look nothing alike. $`\mathbb{Q}`$ is commutative, $`M_2(\mathbb{Q})`$ is not, and still their modules are the same. This card proves that, finds the general reason, and lists what such an equivalence keeps.

**A ring and its n by n matrix ring have the same modules; in general, maps out of a finitely generated projective generator P match the ring's modules with modules over P's self-maps, and every equivalence of module categories arises this way.**

**What kind of fact this is:** a definition (Morita equivalence, progenerator) and theorems. The matrix case and the progenerator theorem are proved on this card in Why it works. Morita's converse is stated with its key steps and a named source. The code checks each claim's instance on $`\mathbb{Q}`$, $`M_2(\mathbb{Q})`$ and the shelf's triangular ring $`T`$ by exact rational linear algebra.

### The picture: two module categories, one dictionary

```mermaid
flowchart LR
    Q["Q-modules: vector spaces<br/>Q (dim 1), V = Q^3 (dim 3)"] -->|"V ↦ V², column vectors"| M["M_2(Q)-modules<br/>Q² (dim 2), V² (dim 6)"]
    M -->|"N ↦ eN, keep the top entry<br/>e = E11"| Q
```

Going round the loop returns every space and every module up to an isomorphism that respects maps. Dimensions double one way and halve the other: dimension is not part of the dictionary.

---

## The formula

Notation in use, each in one line.

- A **ring** here has a 1 but need not be commutative: $`ab`$ and $`ba`$ may differ.
- $`R\text{-}\mathrm{Mod}`$ is the **category** of left $`R`$-modules: the modules as objects, the $`R`$-linear maps as arrows.
- An **equivalence** of categories is a pair of functors each undoing the other up to an isomorphism that commutes with every arrow ([Serre quotients](../10-Derived%20Functors%20and%20Derived%20Categories/04-serre-subcategories-and-quotient-categories.md)).
- $`\mathrm{Hom}_R(P, M)`$ is the set of $`R`$-linear maps from $`P`$ to $`M`$.
- A module is **projective** when it is a direct summand of a free module ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)).

New on this card: **generator**, **progenerator**, **Morita equivalence**, **full idempotent**, the **corner ring** $`eRe`$ and the **Picard group**.

- A module $`P`$ is a **generator** when every module is a quotient of a direct sum of copies of $`P`$. Equivalently, $`R`$ itself is a summand of some $`P^k`$.
- A **progenerator** is a finitely generated projective generator.
- Two rings $`R`$ and $`S`$ are **Morita equivalent**, written $`R \sim S`$ (and $`R \not\sim S`$ when they are not), when $`R\text{-}\mathrm{Mod}`$ and $`S\text{-}\mathrm{Mod}`$ are equivalent categories.

For a progenerator $`P`$, let $`S = \mathrm{End}_R(P)`$, its $`R`$-linear self-maps, written on the right of their argument so that $`st`$ means "first $`s`$, then $`t`$". Then:

```math
F = \mathrm{Hom}_R(P, -)\colon\ R\text{-}\mathrm{Mod} \;\longrightarrow\; S\text{-}\mathrm{Mod} \ \text{ is an equivalence, with inverse } \ G = P \otimes_S - , \qquad S = \mathrm{End}_R(P)
```

**Read it aloud:** sending each module to its maps out of a progenerator matches the modules over the ring with the modules over the progenerator's self-maps, and tensoring with the progenerator goes back.

Two special cases carry the card:

```math
P = R^n:\ \ S = M_n(R),\ \ F(M) = M^n; \qquad P = Re \ \text{with}\ ReR = R:\ \ S = eRe,\ \ F(M) = eM
```

**Read it aloud:** a ring matches its n by n matrix ring, with a module going to its columns; and a ring matches its corner $`eRe`$ whenever the idempotent $`e`$ is full, with a module going to $`eM`$.

In the example, $`R = \mathbb{Q}`$, $`P = \mathbb{Q}^2`$, $`S = M_2(\mathbb{Q})`$ and $`F(V) = V^2`$. Read backwards, $`R = M_2(\mathbb{Q})`$, $`P`$ is its first column, $`S = E_{11} M_2(\mathbb{Q}) E_{11} = \mathbb{Q}`$ and $`F(N) = E_{11} N`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`S`$, $`\sim`$ | rings with 1, possibly noncommutative; Morita equivalent | $`\mathbb{Q}`$ and $`M_2(\mathbb{Q})`$; $`\mathbb{Q} \sim M_2(\mathbb{Q})`$ | — |
| $`R\text{-}\mathrm{Mod}`$ | the category of left $`R`$-modules and their maps | vector spaces over $`\mathbb{Q}`$ | — |
| $`M`$, $`N`$, $`V`$ | modules | $`V = \mathbb{Q}^3`$, $`N = V^2`$ | bigger $`V`$, bigger $`V^2`$ |
| $`M_n(R)`$, $`E_{ij}`$ | n by n matrices over $`R`$; the matrix with 1 in row i, column j | $`M_2(\mathbb{Q})`$, $`E_{11}`$ | larger n, same modules |
| $`M^n`$ | columns of n entries from $`M`$ | $`V^2`$, dimension 6 | dimension n times $`\dim M`$ |
| $`P`$ | a progenerator: finitely generated, projective, a generator | $`\mathbb{Q}^2`$ over $`\mathbb{Q}`$ | — |
| $`\mathrm{End}_R(P)`$ | the $`R`$-linear self-maps of $`P`$, written on the right | $`M_2(\mathbb{Q})`$ | — |
| $`F`$, $`G`$, $`\varepsilon`$, $`\eta`$ | $`\mathrm{Hom}_R(P, -)`$, $`P \otimes_S -`$, and the two comparison maps back to the start | $`V \mapsto V^2`$, $`N \mapsto E_{11} N`$ | — |
| $`e`$, $`eRe`$, $`ReR`$ | an idempotent ($`e^2 = e`$); its corner ring; the two-sided ideal it makes | $`E_{11}`$; $`\mathbb{Q}`$; all of $`M_2(\mathbb{Q})`$ | — |
| $`Z(R)`$ | the centre: members that commute with everything | the scalar matrices | — |
| $`T`$, $`J`$ | upper triangular 2 by 2 rational matrices; its radical, the strictly upper part | $`\dim T = 3`$, $`J^2 = 0`$ | — |
| $`\mathrm{Pic}(R)`$, $`\mathfrak{p}_2`$ | for commutative $`R`$, the invertible modules under $`\otimes_R`$; the ideal $`(2, 1 + \sqrt{-5})`$ | $`\mathbb{Z}/2`$ for $`\mathbb{Z}[\sqrt{-5}]`$ | — |

### When it holds

- **P is projective.** Then $`F`$ keeps exact sequences. Without it, $`F`$ loses the right end: over $`\mathbb{Z}`$, $`\mathrm{Hom}(\mathbb{Z}/2, -)`$ sends the onto map $`\mathbb{Z} \to \mathbb{Z}/2`$ to a map out of 0, not onto.
- **P is a generator.** Then no nonzero module is sent to 0. Without it, in $`\mathbb{Q} \times \mathbb{Q}`$ with $`e = (1, 0)`$, the module $`0 \times \mathbb{Q}`$ goes to $`e(0 \times \mathbb{Q}) = 0`$, and $`ReR`$ has dimension 1 of 2.
- **P is finitely generated.** Then $`F`$ keeps infinite direct sums. Without it, take $`P = R^{(\mathbb{N})}`$, countably many copies of $`R`$: the identity of $`P`$ is a map into the sum $`\bigoplus R`$ with infinitely many nonzero components, so it is not in $`\bigoplus \mathrm{Hom}_R(P, R)`$, and $`\mathrm{Hom}_R(P, -)`$ fails to turn this sum into a sum.
- **The ring acts on one side.** Left modules over $`R`$ match left modules over $`\mathrm{End}_R(P)`$ only with maps written on the right. Writing them on the left gives the opposite ring, which for $`M_n(\mathbb{Q})`$ the transpose makes harmless, but which in general is a different ring.

---

## Why it works

### Step 0: a module over matrices is a column of copies of one module

The matrix units $`E_{11}`$ and $`E_{22}`$ add to 1 and multiply to 0. So in any $`M_2(R)`$-module $`N`$ they cut $`N`$ into two pieces, $`E_{11} N`$ and $`E_{22} N`$. The swaps $`E_{21}`$ and $`E_{12}`$ carry one piece onto the other and back. So both pieces are copies of one $`R`$-module, $`E_{11} N`$, and $`N`$ is a column of two of them.

That is the whole matrix case. The general theorem asks only for an object that plays the part of the column $`R^n`$.

### Step 1: the matrix case, both ways round

Send an $`R`$-module $`M`$ to $`M^n`$, columns of n entries, with matrices acting by matrix multiplication. Send an $`M_n(R)`$-module $`N`$ to $`E_{11} N`$, which is an $`R`$-module because $`E_{11} M_n(R) E_{11}`$ is a copy of $`R`$.

- **There and back.** $`E_{11}(M^n)`$ is the columns with only a top entry: a copy of $`M`$.
- **Back and there.** $`N = E_{11} N \oplus \dots \oplus E_{nn} N`$, and $`E_{i1}`$ carries $`E_{11} N`$ onto $`E_{ii} N`$ with inverse $`E_{1i}`$. So $`N \cong (E_{11} N)^n`$.
- **Maps.** A matrix-linear map $`(\mathbb{Q}^a)^2 \to (\mathbb{Q}^b)^2`$ must commute with $`E_{11}`$, $`E_{12}`$ and $`E_{21}`$. That forces it to act as one $`b \times a`$ block twice. So the maps are exactly the $`\mathbb{Q}`$-linear maps $`\mathbb{Q}^a \to \mathbb{Q}^b`$, a space of dimension $`ab`$.

The checks solve those commuting equations for $`a, b = 1, 2, 3`$ and get dimensions 1, 2, 3, 2, 4, 6, 3, 6, 9: exactly $`a \times b`$. For $`V = \mathbb{Q}^3`$, $`E_{11}`$ keeps rank 3 of the 6-dimensional $`V^2`$, so $`E_{11} V^2 = V`$.

### Step 2: what each property of P buys

The functor $`F = \mathrm{Hom}_R(P, -)`$ has three jobs, and each property of $`P`$ does one.

| Property of P | What it gives F | Why |
| --- | --- | --- |
| projective | exact: keeps short exact sequences | maps out of $`P`$ lift along onto maps |
| finitely generated | keeps arbitrary direct sums | a map from $`P`$ lands in finitely many summands |
| generator | kills no nonzero module | some map $`P \to M`$ is nonzero whenever $`M \neq 0`$ |

$`G = P \otimes_S -`$ always keeps cokernels and direct sums, because it is a left adjoint ([Exact functors](../10-Derived%20Functors%20and%20Derived%20Categories/02-exact-functors-limits-and-the-embedding-theorem.md)): its partner on the right is $`F`$.

### Step 3: the progenerator theorem

Two comparison maps measure how far $`G`$ undoes $`F`$.

- $`\varepsilon_M\colon P \otimes_S \mathrm{Hom}_R(P, M) \to M`$ sends $`p \otimes f`$ to $`f(p)`$.
- $`\eta_N\colon N \to \mathrm{Hom}_R(P, P \otimes_S N)`$ sends $`n`$ to the map $`p \mapsto p \otimes n`$.

Each is an isomorphism on the simplest input: $`\varepsilon_P`$ is $`P \otimes_S S = P`$, and $`\eta_S`$ is $`S = \mathrm{Hom}_R(P, P)`$. Both sides keep direct sums, so both are isomorphisms on sums of copies. Every module has a presentation by such sums, and both sides keep cokernels. So both are isomorphisms everywhere.

<details>
<summary>Detailed proof: both comparison maps are isomorphisms</summary>

**The counit.** Because $`P`$ is a generator, every $`M`$ is a quotient of a sum of copies of $`P`$, and so is the kernel of that quotient map. That gives an exact row

$`\displaystyle P^{(J)} \longrightarrow P^{(I)} \longrightarrow M \longrightarrow 0.`$

$`F`$ is exact (P projective) and keeps sums (P finitely generated). $`G`$ is right exact and keeps sums. So $`GF`$ is right exact and keeps sums, and applying it gives a second exact row over the first, joined by $`\varepsilon`$. On a sum of copies of $`P`$, $`\varepsilon`$ is a sum of copies of $`\varepsilon_P`$, the identity of $`P`$. Two isomorphisms on the left of two exact rows force an isomorphism on the cokernels, so $`\varepsilon_M`$ is an isomorphism.

**The unit.** Every $`S`$-module $`N`$ has a free presentation

$`\displaystyle S^{(J)} \longrightarrow S^{(I)} \longrightarrow N \longrightarrow 0.`$

$`FG`$ is right exact ($`G`$ right exact, $`F`$ exact) and keeps sums ($`P`$ finitely generated). On $`S`$, $`\eta_S`$ sends $`s`$ to right multiplication by $`s`$ on $`P`$: that is the identification $`S = \mathrm{End}_R(P)`$ itself. So $`\eta`$ is an isomorphism on free modules, and the same cokernel argument makes $`\eta_N`$ an isomorphism.

**Naturality.** Both maps are defined by formulas that commute with every module map, so $`F`$ and $`G`$ form an equivalence. Where each hypothesis was used: projective, to make $`F`$ exact; finitely generated, to make $`F`$ keep the infinite sums in the presentations; generator, to have the presentation of $`M`$ at all.

</details>

The checks run the counit on the example. Take $`P = Re`$, the first column of $`M_2(\mathbb{Q})`$, and $`M = V^2`$. Then $`P \otimes_{\mathbb{Q}} eM`$ has dimension $`2 \times 3 = 6`$, and the 6 products $`p \cdot m`$ have rank 6. So $`\varepsilon`$ is onto the 6-dimensional $`M`$, and hence an isomorphism.

### Step 4: full idempotents

An idempotent $`e`$ in $`R`$ is **full** when the two-sided ideal $`ReR`$ is all of $`R`$. Then $`P = Re`$ is a progenerator:

- it is a summand of $`R`$, since $`R = Re \oplus R(1 - e)`$, so projective and finitely generated;
- $`1 \in ReR`$ means $`1 = \sum a_i e b_i`$, and the maps $`Re \to R`$, $`x \mapsto x b_i`$, together reach 1, so $`R`$ is a quotient of a sum of copies of $`Re`$.

Its self-maps are right multiplications by members of $`eRe`$, so $`\mathrm{End}_R(Re) = eRe`$. Step 3 gives $`R \sim eRe`$, with $`M \mapsto eM`$.

In $`M_2(\mathbb{Q})`$, $`e = E_{11}`$ is full: $`E_{21} E_{11} E_{12} = E_{22}`$, so $`E_{11} + E_{22} = 1`$ lies in $`ReR`$. The checks find $`\dim ReR = 4`$ of 4 and $`\dim eRe = 1`$: the corner is $`\mathbb{Q}`$.

In the triangular ring $`T`$, neither $`E_{11}`$ nor $`E_{22}`$ is full: $`T E_{11} T`$ and $`T E_{22} T`$ each have dimension 2 of 3. Their corners are both $`\mathbb{Q}`$, but $`T`$ is not Morita equivalent to $`\mathbb{Q}`$ (Step 6). The functor $`M \mapsto eM`$ is an equivalence only when the idempotent is full.

### Step 5: Morita's theorem, the converse

Every equivalence $`R\text{-}\mathrm{Mod} \to S\text{-}\mathrm{Mod}`$ is of the form in Step 3. Key steps (Morita 1958; Lam, section 18):

1. Let $`G`$ be the inverse equivalence and $`P = G(S)`$.
2. Projective, finitely generated and generator can each be said with arrows alone: lifting along onto maps, maps out commuting with directed unions, every object covered by copies. An equivalence keeps anything said with arrows. $`S`$ has all three over itself, so $`P`$ has them over $`R`$.
3. $`\mathrm{End}_R(P) \cong \mathrm{End}_S(S) = S`$, maps written on the right.
4. $`\mathrm{Hom}_R(P, M) = \mathrm{Hom}_R(G S, M) \cong \mathrm{Hom}_S(S, F M) = F(M)`$, so $`F`$ is $`\mathrm{Hom}_R(P, -)`$.

So $`R`$ and $`S`$ are Morita equivalent exactly when $`S \cong \mathrm{End}_R(P)`$ for some progenerator $`P`$. Taking $`P = R^n`$ or $`P = Re`$ gives all of them up to isomorphism: $`S \cong e M_n(R) e`$ for some full idempotent $`e`$ of some $`M_n(R)`$.

### Step 6: what Morita equivalence keeps, and what it does not

Anything defined with modules and maps alone transfers. The standard list (Lam, section 18):

| Property | Why it transfers | $`\mathbb{Q}`$ against $`M_2(\mathbb{Q})`$ |
| --- | --- | --- |
| the centre | $`Z(R)`$ is the self-maps of the identity functor | dimension 1 and 1 |
| two-sided ideals, as a lattice | each ideal I gives the subfunctor $`M \mapsto IM`$ of the identity; for matrices $`I \mapsto M_n(I)`$ | only 0 and all, on both sides |
| simple: no ideals but 0 and all | the ideal lattice transfers | yes and yes |
| semisimple: every module projective | "projective" is said with arrows | yes and yes |
| number of simple modules | a simple module has no proper submodules, said with arrows | 1 and 1 |
| commutativity | not said with arrows | yes, then no |

The checks solve $`XB = BX`$ for $`M_2(\mathbb{Q})`$ and find a centre of dimension 1: the scalars. They make the two-sided ideal of each of $`E_{11}`$, $`E_{12}`$, $`E_{21}`$, $`E_{22}`$ and get dimension 4 every time: $`M_2(\mathbb{Q})`$ is simple, as [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md) proves in general.

**Commutative rings.** If $`R`$ and $`S`$ are commutative and Morita equivalent, then $`R = Z(R) \cong Z(S) = S`$. So for commutative rings, Morita equivalent means isomorphic. $`\mathbb{Q}`$ and $`\mathbb{Q} \times \mathbb{Q}`$ are both semisimple, yet their centres have dimensions 1 and 2: not equivalent.

**The house ring.** $`T`$ has centre of dimension 1, like $`\mathbb{Q}`$, but two simple modules where $`\mathbb{Q}`$ has one. $`T`$ acts on columns of two rationals. The columns with bottom entry 0 form one simple module, on which a matrix acts through its top-left entry; the quotient by them is the other, on which it acts through its bottom-right entry. $`E_{11}`$ kills the second but not the first, so they differ. There are no others: the simple $`T`$-modules are those of $`T/J = \mathbb{Q} \times \mathbb{Q}`$, whose centre has dimension 2 ([The Jacobson radical](07-jacobson-radical.md)). Equal centres do not make rings equivalent.

### Step 7: invertible bimodules and the Picard group

An equivalence from $`R\text{-}\mathrm{Mod}`$ to itself is tensoring with an $`R`$-$`R`$-bimodule $`B`$ that has an inverse: $`B \otimes_R B' \cong R`$. These **invertible bimodules**, up to isomorphism, form a group under $`\otimes_R`$. For a commutative ring, the ones whose left and right actions agree form the **Picard group** $`\mathrm{Pic}(R)`$; the others add the ring's automorphisms.

For a Dedekind domain such as $`\mathbb{Z}[\sqrt{-5}]`$, an invertible module is a nonzero ideal up to rescaling, so $`\mathrm{Pic}`$ is the class group ([Class groups](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/05-class-groups-and-the-minkowski-bound.md)).

The ideal $`\mathfrak{p}_2 = (2, 1 + \sqrt{-5})`$ is projective but not free, since no number $`a + b\sqrt{-5}`$ has norm $`a^2 + 5b^2 = 2`$. And $`\mathfrak{p}_2 \otimes \mathfrak{p}_2 \cong \mathfrak{p}_2^2 = (2) \cong R`$.

The checks multiply the generators and find the lattice basis `[[2, 0], [0, 2]]`, which is $`2\mathbb{Z}[\sqrt{-5}]`$. So $`\mathfrak{p}_2`$ has order 2 in $`\mathrm{Pic} = \mathbb{Z}/2`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the module | $`V = \mathbb{Q}^3`$ stacked twice | $`\dim V^2 = 2 \times 3 = 6`$ |
| back to V | $`E_{11}`$ keeps the top block | rank **3** |
| the column module | $`E_{11}`$ on $`\mathbb{Q}^2`$ | rank 1: it comes from $`\mathbb{Q}`$ |
| the counit | $`Re \otimes eM`$: 2 columns times 3 | 6 products, rank 6: onto |
| maps $`(\mathbb{Q}^3)^2 \to (\mathbb{Q}^2)^2`$ | solve the commuting equations | 6 = $`3 \times 2`$ |
| full idempotent | $`E_{21} E_{11} E_{12} = E_{22}`$ | $`\dim ReR`$ = 4 of 4 |
| the corner | $`E_{11} M_2(\mathbb{Q}) E_{11}`$ | dimension 1: $`\mathbb{Q}`$ |
| the centres | solve $`XB = BX`$ | 1 and 1 |
| commutativity | $`E_{12} E_{21} - E_{21} E_{12}`$ | `[[1, 0], [0, -1]]`, not 0 |
| the dictionary | $`V \mapsto V^2`$, $`N \mapsto E_{11} N`$ | **6-dimensional module = 3-dimensional space; centres 1 and 1** |

So $`\mathbb{Q}`$ and $`M_2(\mathbb{Q})`$ are Morita equivalent with the same centre, though only one of them is commutative: a question about $`M_2(\mathbb{Q})`$-modules is a question about vector spaces, asked in a different coordinate system.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Carry commutativity across | $`\mathbb{Q}`$ commutes; $`M_2(\mathbb{Q})`$ has commutator `[[1, 0], [0, -1]]` | commutativity is not said with modules and maps |
| Carry dimension across | the 6-dimensional module comes from dimension 3, not 6 | the dictionary halves dimension |
| Use a corner that is not full | $`E_{11} T E_{11} = \mathbb{Q}`$ (dimension 1), but $`T E_{11} T`$ is 2 of 3 | $`Re`$ is not a generator, so $`T \not\sim \mathbb{Q}`$ |
| Take equal centres as enough | $`T`$ and $`\mathbb{Q}`$ both have centre dimension 1; $`T/J`$ has centre dimension 2 | $`T`$ has 2 simple modules, $`\mathbb{Q}`$ has 1 |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. Each ring is the span of a few integer matrices, and every dimension is a rank found by exact integer row reduction, so no rounding enters. The equivalence is reached by three independent roads: solving the commuting equations for module maps against the count $`a \times b`$; rebuilding $`V`$ from its corner $`E_{11} V^2`$ and checking the counit is onto, against the dimension $`2 \times 3`$; and solving for centres and two-sided ideals directly. A last block multiplies $`\mathfrak{p}_2`$ by itself as a lattice.

### Python

```python
# Morita equivalence -- the check behind the card.  Nothing is imported.  Rings are
# spans of small integer matrices over Q; every dimension is a rank, found by exact
# integer row reduction.  Roads: solve for module maps against the count a x b; rebuild
# a module from its corner against its dimension; centres and ideals by solving.
def gcd(a, b):
    while b:
        a, b = b, a % b
    return abs(a)

def rank(rows):                                  # exact rank over Q, integer arithmetic only
    rows, r = [list(x) for x in rows if any(x)], 0
    for c in range(len(rows[0]) if rows else 0):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                a, b = rows[r][c], rows[i][c]
                rows[i] = [a * x - b * y for x, y in zip(rows[i], rows[r])]
                g = 0
                for x in rows[i]:
                    g = gcd(g, x)
                if g:
                    rows[i] = [x // g for x in rows[i]]
        r += 1
    return r

def E(i, j, n=2):
    return [[1 if (r, c) == (i, j) else 0 for c in range(n)] for r in range(n)]

def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def sub(A, B):
    return [[x - y for x, y in zip(r, s)] for r, s in zip(A, B)]

def flat(A):
    return [x for r in A for x in r]

def kron(A, d):                                  # A acting on V^n, V = Q^d: column vectors of V
    n = len(A)
    return [[A[i // d][j // d] if i % d == j % d else 0 for j in range(n * d)] for i in range(n * d)]

def act(A, x):
    return [sum(a * y for a, y in zip(row, x)) for row in kron(A, len(x) // len(A))]

def span_dim(mats):
    return rank([flat(m) for m in mats])

def ideal_dim(alg, x):                           # dimension of the two-sided ideal R x R
    return span_dim([mul(mul(a, x), b) for a in alg for b in alg])

def centre_dim(alg):                             # solve X B = B X for X in the span, every B
    cols = [sum((flat(sub(mul(Bi, Bj), mul(Bj, Bi))) for Bj in alg), []) for Bi in alg]
    return len(alg) - rank(cols)

def hom_dim(a, b):                               # M_2(Q)-maps (Q^a)^2 -> (Q^b)^2, by solving
    cols = []
    for r in range(2 * b):
        for c in range(2 * a):
            U = [[1 if (i, j) == (r, c) else 0 for j in range(2 * a)] for i in range(2 * b)]
            cols.append(sum((flat(sub(mul(kron(A, b), U), mul(U, kron(A, a)))) for A in M2), []))
    return 4 * a * b - rank(cols)

def hnf2(rows):                                  # basis of a lattice in Z^2, Euclid on columns
    rows = [list(r) for r in rows]
    while sum(1 for r in rows if r[0]) > 1:
        rows.sort(key=lambda r: (r[0] == 0, abs(r[0])))
        q = rows[1][0] // rows[0][0]
        rows[1] = [x - q * y for x, y in zip(rows[1], rows[0])]
    top = next(r for r in rows if r[0])
    g = 0
    for r in rows:
        if not r[0]:
            g = gcd(g, r[1])
    if top[0] < 0:
        top = [-top[0], -top[1]]
    return [[top[0], top[1] % g], [0, g]]

def yn(c):
    return "yes" if c else "no"

M2 = [E(0, 0), E(0, 1), E(1, 0), E(1, 1)]
T = [E(0, 0), E(0, 1), E(1, 1)]
QQ = [E(0, 0), E(1, 1)]
e, I2 = E(0, 0), [[1, 0], [0, 1]]
A, B, x = [[1, 2], [3, 4]], [[0, 1], [-1, 2]], [1, -2, 3, 4, 0, 5]
mod_ok = act(mul(A, B), x) == act(A, act(B, x)) and act(I2, x) == x
rank_e6, rank_e2 = rank(kron(e, 3)), rank(kron(e, 1))
counit = rank([act(p, [1 if k == s else 0 for k in range(6)]) for p in (E(0, 0), E(1, 0)) for s in range(3)])
homs = [hom_dim(a, b) for a in (1, 2, 3) for b in (1, 2, 3)]
prods = [a * b for a in (1, 2, 3) for b in (1, 2, 3)]
full, corner = ideal_dim(M2, e), span_dim([mul(mul(e, a), e) for a in M2])
comm = sub(mul(E(0, 1), E(1, 0)), mul(E(1, 0), E(0, 1)))
ideals = [ideal_dim(M2, b) for b in M2]
TeT = [ideal_dim(T, f) for f in (E(0, 0), E(1, 1), I2)]
eTe = [span_dim([mul(mul(f, a), f) for a in T]) for f in (E(0, 0), E(1, 1))]
J2 = mul(E(0, 1), E(0, 1))
p2sq = hnf2([[4, 0], [2, 2], [-4, 2]])           # (2, 1 + r)^2 with r^2 = -5, as a + b r
norm2 = [(a, b) for a in range(-2, 3) for b in range(-2, 3) if a * a + 5 * b * b == 2]

print("V = Q^3 as column vectors V^2: (AB)x = A(Bx) and 1x = x on a test vector:", yn(mod_ok))
print(f"dim V^2 = {len(x)} = 2 x 3; e = E11 keeps rank {rank_e6} of it, so eV^2 = V")
print(f"column module Q^2: e keeps rank {rank_e2}, so it comes from V = Q")
print(f"counit Re (x) eM -> M for M = V^2: 2 x 3 = {2 * 3} products of rank {counit}")
print(f"Hom over M_2(Q) from (Q^a)^2 to (Q^b)^2, a, b = 1..3, by solving: {homs}")
print(f"Hom over Q from Q^a to Q^b, the count a x b:                   {prods}")
print(f"full idempotent: dim M_2(Q) e M_2(Q) = {full} of 4; corner e M_2(Q) e: dim {corner}")
print(f"centre of M_2(Q) by solving: dim {centre_dim(M2)} (the scalars); centre of Q: dim {centre_dim([[[1]]])}")
print(f"E12 E21 - E21 E12 = {comm}: M_2(Q) is not commutative")
print(f"two-sided ideal made by each of E11, E12, E21, E22: dims {ideals}: M_2(Q) is simple")
print(f"house ring T: dim {span_dim(T)}; J = span E12 has J^2 = {J2}; centre dim {centre_dim(T)}")
print(f"T e T for e = E11, E22, 1: dims {TeT} of 3; corners e T e: dims {eTe}")
print(f"Q x Q with e = (1, 0): R e R dim {ideal_dim(QQ, e)} of 2; e times (0, 1) = {mul(e, E(1, 1))}")
print(f"centre of Q x Q: dim {centre_dim(QQ)}, against {centre_dim([[[1]]])} for Q")
print(f"p2 = (2, 1 + sqrt-5): p2^2 has lattice basis {p2sq} = 2 Z[sqrt-5]; a^2 + 5b^2 = 2: {norm2}")
print("mistake 1, commutativity carried across: Q is commutative, the commutator above is not 0")
print(f"mistake 2, dimension carried across: the 6-dim module comes from dim {rank_e6}, not 6")
print(f"mistake 3, a corner that is not full: E11 T E11 = Q (dim {eTe[0]}), but T e T is {TeT[0]} of 3")
print(f"mistake 4, same centre taken as enough: T, Q both centre dim 1; T/J = Q x Q has centre dim {centre_dim(QQ)}: 2 simples")
assert homs == prods                                       # solved Hom dims against a x b
assert rank_e6 == 3 and counit == 6 and rank_e2 == 1       # corner rebuilds V; counit onto
assert full == 4 and corner == 1 and ideals == [4, 4, 4, 4]
assert centre_dim(M2) == 1 and centre_dim(QQ) == 2 and centre_dim(T) == 1
assert TeT == [2, 2, 3] and eTe == [1, 1] and ideal_dim(QQ, e) == 1
assert p2sq == [[2, 0], [0, 2]] and norm2 == [] and mod_ok and comm != [[0, 0], [0, 0]]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
V = Q^3 as column vectors V^2: (AB)x = A(Bx) and 1x = x on a test vector: yes
dim V^2 = 6 = 2 x 3; e = E11 keeps rank 3 of it, so eV^2 = V
column module Q^2: e keeps rank 1, so it comes from V = Q
counit Re (x) eM -> M for M = V^2: 2 x 3 = 6 products of rank 6
Hom over M_2(Q) from (Q^a)^2 to (Q^b)^2, a, b = 1..3, by solving: [1, 2, 3, 2, 4, 6, 3, 6, 9]
Hom over Q from Q^a to Q^b, the count a x b:                   [1, 2, 3, 2, 4, 6, 3, 6, 9]
full idempotent: dim M_2(Q) e M_2(Q) = 4 of 4; corner e M_2(Q) e: dim 1
centre of M_2(Q) by solving: dim 1 (the scalars); centre of Q: dim 1
E12 E21 - E21 E12 = [[1, 0], [0, -1]]: M_2(Q) is not commutative
two-sided ideal made by each of E11, E12, E21, E22: dims [4, 4, 4, 4]: M_2(Q) is simple
house ring T: dim 3; J = span E12 has J^2 = [[0, 0], [0, 0]]; centre dim 1
T e T for e = E11, E22, 1: dims [2, 2, 3] of 3; corners e T e: dims [1, 1]
Q x Q with e = (1, 0): R e R dim 1 of 2; e times (0, 1) = [[0, 0], [0, 0]]
centre of Q x Q: dim 2, against 1 for Q
p2 = (2, 1 + sqrt-5): p2^2 has lattice basis [[2, 0], [0, 2]] = 2 Z[sqrt-5]; a^2 + 5b^2 = 2: []
mistake 1, commutativity carried across: Q is commutative, the commutator above is not 0
mistake 2, dimension carried across: the 6-dim module comes from dim 3, not 6
mistake 3, a corner that is not full: E11 T E11 = Q (dim 1), but T e T is 2 of 3
mistake 4, same centre taken as enough: T, Q both centre dim 1; T/J = Q x Q has centre dim 2: 2 simples
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Morita equivalence -- the same check as the Python, in Rust.  No crates.  Rings are
// spans of small integer matrices over Q; every dimension is a rank, found by exact
// integer row reduction in i128 with checked_mul, so an overflow stops the run.
type M = Vec<Vec<i64>>;

fn gcd(mut a: i128, mut b: i128) -> i128 {
    while b != 0 { (a, b) = (b, a % b) }
    a.abs()
}

fn rank(input: &[Vec<i64>]) -> usize {          // exact rank over Q, integer arithmetic only
    let mut rows: Vec<Vec<i128>> = input.iter().filter(|x| x.iter().any(|&v| v != 0))
        .map(|x| x.iter().map(|&v| v as i128).collect()).collect();
    let mut r = 0;
    let ncols = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..ncols {
        let piv = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, piv);
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let (a, b) = (rows[r][c], rows[i][c]);
                let new: Vec<i128> = rows[i].iter().zip(&rows[r])
                    .map(|(&x, &y)| a.checked_mul(x).unwrap() - b.checked_mul(y).unwrap()).collect();
                let g = new.iter().fold(0, |g, &x| gcd(g, x));
                rows[i] = if g != 0 { new.iter().map(|&x| x / g).collect() } else { new };
            }
        }
        r += 1;
    }
    r
}

fn e(i: usize, j: usize) -> M { (0..2).map(|r| (0..2).map(|c| if (r, c) == (i, j) { 1 } else { 0 }).collect()).collect() }

fn mul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect()
}

fn sub(a: &M, b: &M) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x - y).collect()).collect() }

fn flat(a: &M) -> Vec<i64> { a.iter().flatten().copied().collect() }

fn kron(a: &M, d: usize) -> M {                  // A acting on V^n, V = Q^d: column vectors of V
    let n = a.len() * d;
    (0..n).map(|i| (0..n).map(|j| if i % d == j % d { a[i / d][j / d] } else { 0 }).collect()).collect()
}

fn act(a: &M, x: &[i64]) -> Vec<i64> {
    kron(a, x.len() / a.len()).iter().map(|row| row.iter().zip(x).map(|(p, q)| p * q).sum()).collect()
}

fn span_dim(mats: &[M]) -> usize { rank(&mats.iter().map(flat).collect::<Vec<_>>()) }

fn ideal_dim(alg: &[M], x: &M) -> usize {        // dimension of the two-sided ideal R x R
    let mut all = Vec::new();
    for a in alg { for b in alg { all.push(mul(&mul(a, x), b)) } }
    span_dim(&all)
}

fn centre_dim(alg: &[M]) -> usize {              // solve X B = B X for X in the span, every B
    let cols: Vec<Vec<i64>> = alg.iter().map(|bi| alg.iter()
        .flat_map(|bj| flat(&sub(&mul(bi, bj), &mul(bj, bi)))).collect()).collect();
    alg.len() - rank(&cols)
}

fn hom_dim(m2: &[M], a: usize, b: usize) -> usize {  // M_2(Q)-maps (Q^a)^2 -> (Q^b)^2, by solving
    let mut cols = Vec::new();
    for r in 0..2 * b {
        for c in 0..2 * a {
            let u: M = (0..2 * b).map(|i| (0..2 * a).map(|j| if (i, j) == (r, c) { 1 } else { 0 }).collect()).collect();
            cols.push(m2.iter().flat_map(|m| flat(&sub(&mul(&kron(m, b), &u), &mul(&u, &kron(m, a))))).collect());
        }
    }
    4 * a * b - rank(&cols)
}

fn floor_div(b: i64, a: i64) -> i64 {
    let q = b / a;
    if b % a != 0 && ((b < 0) != (a < 0)) { q - 1 } else { q }
}

fn hnf2(input: &[[i64; 2]]) -> M {               // basis of a lattice in Z^2, Euclid on columns
    let mut rows: Vec<[i64; 2]> = input.to_vec();
    while rows.iter().filter(|r| r[0] != 0).count() > 1 {
        rows.sort_by_key(|r| (r[0] == 0, r[0].abs()));
        let q = floor_div(rows[1][0], rows[0][0]);
        rows[1] = [rows[1][0] - q * rows[0][0], rows[1][1] - q * rows[0][1]];
    }
    let mut top = *rows.iter().find(|r| r[0] != 0).unwrap();
    let g = rows.iter().filter(|r| r[0] == 0).fold(0, |g, r| gcd(g, r[1] as i128)) as i64;
    if top[0] < 0 { top = [-top[0], -top[1]] }
    vec![vec![top[0], top[1].rem_euclid(g)], vec![0, g]]
}

fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn main() {
    let m2 = vec![e(0, 0), e(0, 1), e(1, 0), e(1, 1)];
    let t = vec![e(0, 0), e(0, 1), e(1, 1)];
    let qq = vec![e(0, 0), e(1, 1)];
    let q1: Vec<M> = vec![vec![vec![1]]];
    let (ee, i2): (M, M) = (e(0, 0), vec![vec![1, 0], vec![0, 1]]);
    let (a, b): (M, M) = (vec![vec![1, 2], vec![3, 4]], vec![vec![0, 1], vec![-1, 2]]);
    let x = vec![1, -2, 3, 4, 0, 5];
    let mod_ok = act(&mul(&a, &b), &x) == act(&a, &act(&b, &x)) && act(&i2, &x) == x;
    let (rank_e6, rank_e2) = (rank(&kron(&ee, 3)), rank(&kron(&ee, 1)));
    let mut prods_cols = Vec::new();
    for p in [e(0, 0), e(1, 0)] {
        for s in 0..3 { prods_cols.push(act(&p, &(0..6).map(|k| if k == s { 1 } else { 0 }).collect::<Vec<i64>>())) }
    }
    let counit = rank(&prods_cols);
    let mut homs = Vec::new();
    let mut prods = Vec::new();
    for p in 1..4 { for q in 1..4 { homs.push(hom_dim(&m2, p, q)); prods.push(p * q) } }
    let full = ideal_dim(&m2, &ee);
    let corner = span_dim(&m2.iter().map(|m| mul(&mul(&ee, m), &ee)).collect::<Vec<_>>());
    let comm = sub(&mul(&e(0, 1), &e(1, 0)), &mul(&e(1, 0), &e(0, 1)));
    let ideals: Vec<usize> = m2.iter().map(|m| ideal_dim(&m2, m)).collect();
    let tet: Vec<usize> = [e(0, 0), e(1, 1), i2.clone()].iter().map(|f| ideal_dim(&t, f)).collect();
    let ete: Vec<usize> = [e(0, 0), e(1, 1)].iter()
        .map(|f| span_dim(&t.iter().map(|m| mul(&mul(f, m), f)).collect::<Vec<_>>())).collect();
    let j2 = mul(&e(0, 1), &e(0, 1));
    let p2sq = hnf2(&[[4, 0], [2, 2], [-4, 2]]);  // (2, 1 + r)^2 with r^2 = -5, as a + b r
    let mut norm2: Vec<(i64, i64)> = Vec::new();
    for p in -2..3i64 { for q in -2..3i64 { if p * p + 5 * q * q == 2 { norm2.push((p, q)) } } }
    let (cm2, cq, cqq, ct) = (centre_dim(&m2), centre_dim(&q1), centre_dim(&qq), centre_dim(&t));

    println!("V = Q^3 as column vectors V^2: (AB)x = A(Bx) and 1x = x on a test vector: {}", yn(mod_ok));
    println!("dim V^2 = {} = 2 x 3; e = E11 keeps rank {} of it, so eV^2 = V", x.len(), rank_e6);
    println!("column module Q^2: e keeps rank {}, so it comes from V = Q", rank_e2);
    println!("counit Re (x) eM -> M for M = V^2: 2 x 3 = {} products of rank {}", 2 * 3, counit);
    println!("Hom over M_2(Q) from (Q^a)^2 to (Q^b)^2, a, b = 1..3, by solving: {:?}", homs);
    println!("Hom over Q from Q^a to Q^b, the count a x b:                   {:?}", prods);
    println!("full idempotent: dim M_2(Q) e M_2(Q) = {} of 4; corner e M_2(Q) e: dim {}", full, corner);
    println!("centre of M_2(Q) by solving: dim {} (the scalars); centre of Q: dim {}", cm2, cq);
    println!("E12 E21 - E21 E12 = {:?}: M_2(Q) is not commutative", comm);
    println!("two-sided ideal made by each of E11, E12, E21, E22: dims {:?}: M_2(Q) is simple", ideals);
    println!("house ring T: dim {}; J = span E12 has J^2 = {:?}; centre dim {}", span_dim(&t), j2, ct);
    println!("T e T for e = E11, E22, 1: dims {:?} of 3; corners e T e: dims {:?}", tet, ete);
    println!("Q x Q with e = (1, 0): R e R dim {} of 2; e times (0, 1) = {:?}", ideal_dim(&qq, &ee), mul(&ee, &e(1, 1)));
    println!("centre of Q x Q: dim {}, against {} for Q", cqq, cq);
    println!("p2 = (2, 1 + sqrt-5): p2^2 has lattice basis {:?} = 2 Z[sqrt-5]; a^2 + 5b^2 = 2: {:?}", p2sq, norm2);
    println!("mistake 1, commutativity carried across: Q is commutative, the commutator above is not 0");
    println!("mistake 2, dimension carried across: the 6-dim module comes from dim {}, not 6", rank_e6);
    println!("mistake 3, a corner that is not full: E11 T E11 = Q (dim {}), but T e T is {} of 3", ete[0], tet[0]);
    println!("mistake 4, same centre taken as enough: T, Q both centre dim 1; T/J = Q x Q has centre dim {}: 2 simples", cqq);
    assert!(homs == prods);                                       // solved Hom dims against a x b
    assert!(rank_e6 == 3 && counit == 6 && rank_e2 == 1);         // corner rebuilds V; counit onto
    assert!(full == 4 && corner == 1 && ideals == vec![4, 4, 4, 4]);
    assert!(cm2 == 1 && cqq == 2 && ct == 1);
    assert!(tet == vec![2, 2, 3] && ete == vec![1, 1] && ideal_dim(&qq, &ee) == 1);
    assert!(p2sq == vec![vec![2, 0], vec![0, 2]] && norm2.is_empty() && mod_ok && comm != vec![vec![0, 0], vec![0, 0]]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
V = Q^3 as column vectors V^2: (AB)x = A(Bx) and 1x = x on a test vector: yes
dim V^2 = 6 = 2 x 3; e = E11 keeps rank 3 of it, so eV^2 = V
column module Q^2: e keeps rank 1, so it comes from V = Q
counit Re (x) eM -> M for M = V^2: 2 x 3 = 6 products of rank 6
Hom over M_2(Q) from (Q^a)^2 to (Q^b)^2, a, b = 1..3, by solving: [1, 2, 3, 2, 4, 6, 3, 6, 9]
Hom over Q from Q^a to Q^b, the count a x b:                   [1, 2, 3, 2, 4, 6, 3, 6, 9]
full idempotent: dim M_2(Q) e M_2(Q) = 4 of 4; corner e M_2(Q) e: dim 1
centre of M_2(Q) by solving: dim 1 (the scalars); centre of Q: dim 1
E12 E21 - E21 E12 = [[1, 0], [0, -1]]: M_2(Q) is not commutative
two-sided ideal made by each of E11, E12, E21, E22: dims [4, 4, 4, 4]: M_2(Q) is simple
house ring T: dim 3; J = span E12 has J^2 = [[0, 0], [0, 0]]; centre dim 1
T e T for e = E11, E22, 1: dims [2, 2, 3] of 3; corners e T e: dims [1, 1]
Q x Q with e = (1, 0): R e R dim 1 of 2; e times (0, 1) = [[0, 0], [0, 0]]
centre of Q x Q: dim 2, against 1 for Q
p2 = (2, 1 + sqrt-5): p2^2 has lattice basis [[2, 0], [0, 2]] = 2 Z[sqrt-5]; a^2 + 5b^2 = 2: []
mistake 1, commutativity carried across: Q is commutative, the commutator above is not 0
mistake 2, dimension carried across: the 6-dim module comes from dim 3, not 6
mistake 3, a corner that is not full: E11 T E11 = Q (dim 1), but T e T is 2 of 3
mistake 4, same centre taken as enough: T, Q both centre dim 1; T/J = Q x Q has centre dim 2: 2 simples
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the progenerator theorem, the matrix case for every $`n \ge 1`$, and Morita's converse, for every ring.

- Take a progenerator P over a ring R. Then $`\mathrm{Hom}_R(P, -)`$ is an equivalence from R-modules to modules over $`\mathrm{End}_R(P)`$, maps written on the right.
- Take any ring R and any $`n \ge 1`$. Then sending M to the columns $`M^n`$ is an equivalence from R-modules to $`M_n(R)`$-modules.
- Take any equivalence F from R-modules to S-modules. Then some progenerator P over R has $`S \cong \mathrm{End}_R(P)`$, maps written on the right. Under that match, F is $`\mathrm{Hom}_R(P, -)`$.
- Take $`M_2(\mathbb{Q})`$. Then $`E_{12} E_{21} - E_{21} E_{12}`$ = `[[1, 0], [0, -1]]`, so it is not commutative.
- Take $`M_2(\mathbb{Q})`$. Then $`E_{21} E_{11} E_{12} = E_{22}`$ and $`E_{11} + E_{22} = 1`$, so $`e = E_{11}`$ is full.
- Take whole numbers a and b from −2 to 2. Then $`a^2 + 5b^2 \ne 2`$.
- In $`\mathbb{Z}[\sqrt{-5}]`$, $`(1 + \sqrt{-5})^2 = -4 + 2\sqrt{-5}`$. Also $`(2 + 2\sqrt{-5}) - (-4 + 2\sqrt{-5}) - 4 = 2`$.

The Python and Rust checks keep the dimension counts, the counit, the centres, the ring T and the lattice basis of $`\mathfrak{p}_2^2`$.

```lean
-- Morita equivalence: maps out of a finitely generated projective generator P match R-modules with modules over P's self-maps, a ring has the same modules as its n by n matrix ring, and every equivalence of module categories comes from a progenerator.
import Mathlib.RingTheory.Morita.Matrix
import Mathlib.CategoryTheory.Preadditive.Yoneda.Basic
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Module.Projective
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Int.Interval
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.ModuleEmbedding.GabrielPopescu
import Mathlib.Algebra.Category.ModuleCat.AB
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Category.ModuleCat.Subobject
import Mathlib.CategoryTheory.Abelian.Projective.Basic
import Mathlib.CategoryTheory.Generator.Preadditive
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.Order.Bounds.OrderIso

universe u

open CategoryTheory

theorem isSeparator_of_gen {R : Type u} [Ring R] (P : Type u) [AddCommGroup P] [Module R P]
    (hgen : ∀ (M : Type u) [AddCommGroup M] [Module R M],
      ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f) :
    IsSeparator (ModuleCat.of R P) := by
  rw [Preadditive.isSeparator_iff]
  intro X Y f hf
  obtain ⟨ι, g, hg⟩ := hgen X
  ext x
  obtain ⟨c, rfl⟩ := hg x
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp_all
  | single i p =>
    have := congrArg (fun h => h.hom p) (hf (ModuleCat.ofHom (g ∘ₗ Finsupp.lsingle i)))
    simpa using this

theorem progen_free_apply {R : Type u} [Ring R] (P : Type u) [AddCommGroup P] [Module R P]
    (I : Type u) (c : I →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) (p : P) (j : I) :
    ((Finsupp.linearCombination (End (ModuleCat.of R P))ᵐᵒᵖ
      (fun i => (ModuleCat.ofHom (Finsupp.lsingle i : P →ₗ[R] I →₀ P) :
        ModuleCat.of R P ⟶ ModuleCat.of R (I →₀ P))) c).hom p) j = (c j).unop.asHom.hom p := by
  classical
  simp [Finsupp.linearCombination_apply, Finsupp.sum, End.smul_left, Finsupp.single_apply]
  intro h
  rw [h]
  rfl

theorem progen_free_iso {R : Type u} [Ring R] (P : Type u) [AddCommGroup P] [Module R P]
    (hfin : Module.Finite R P) (I : Type u) :
    Nonempty ((preadditiveCoyonedaObj (ModuleCat.of R P)).obj (ModuleCat.of R (I →₀ P)) ≅
      ModuleCat.of (End (ModuleCat.of R P))ᵐᵒᵖ (I →₀ (End (ModuleCat.of R P))ᵐᵒᵖ)) := by
  classical
  let Φ := Finsupp.linearCombination (End (ModuleCat.of R P))ᵐᵒᵖ
      (fun i => (ModuleCat.ofHom (Finsupp.lsingle i : P →ₗ[R] I →₀ P) :
        ModuleCat.of R P ⟶ ModuleCat.of R (I →₀ P)))
  have hΦ : Function.Bijective Φ := by
    constructor
    · rw [injective_iff_map_eq_zero]
      intro c hc
      ext j : 1
      apply MulOpposite.unop_injective
      ext p : 3
      have := progen_free_apply P I c p j
      rw [hc] at this
      simpa using this.symm
    · intro f
      obtain ⟨s, hs⟩ := hfin.fg_top
      let T := s.biUnion (fun x => (f.hom x).support)
      have hT : ∀ j ∉ T, ∀ p, f.hom p j = 0 := by
        intro j hj p
        have hp : p ∈ Submodule.span R (s : Set P) := hs ▸ Submodule.mem_top
        induction hp using Submodule.span_induction with
        | mem x hx =>
          by_contra h
          exact hj (Finset.mem_biUnion.2 ⟨x, hx, Finsupp.mem_support_iff.2 h⟩)
        | zero => simp
        | add x y _ _ hx hy => simp [hx, hy]
        | smul r x _ hx => simp [hx]
      refine ⟨Finsupp.onFinset T
        (fun i => MulOpposite.op (End.of (f ≫ ModuleCat.ofHom (Finsupp.lapply i)))) ?_, ?_⟩
      · intro i hi
        by_contra h
        apply hi
        rw [show f ≫ ModuleCat.ofHom (Finsupp.lapply i) = 0 by
          ext p; simp [hT i h p]]
        rfl
      · ext p j
        rw [progen_free_apply]
        simp [Finsupp.onFinset_apply]
  exact ⟨(LinearEquiv.ofBijective Φ hΦ).toModuleIso.symm⟩

theorem isSeparator_self (S : Type u) [Ring S] : IsSeparator (ModuleCat.of S S) := by
  rw [Preadditive.isSeparator_iff]
  intro X Y f hf
  ext x
  have := congrArg (fun h => h.hom 1)
    (hf (ModuleCat.ofHom (LinearMap.toSpanSingleton S X x)))
  simpa using this

theorem gen_of_isSeparator {R : Type u} [Ring R] (P : ModuleCat.{u} R) (h : IsSeparator P)
    (M : Type u) [AddCommGroup M] [Module R M] :
    ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f := by
  let f : ((P ⟶ ModuleCat.of R M) →₀ P) →ₗ[R] M := Finsupp.lsum ℕ (fun g => g.hom)
  refine ⟨_, f, ?_⟩
  rw [← LinearMap.range_eq_top, eq_top_iff]
  intro m _
  have h0 := (Preadditive.isSeparator_iff P).1 h
    (ModuleCat.ofHom (LinearMap.range f).mkQ : ModuleCat.of R M ⟶ _) (fun g => by
      ext p
      simpa [f] using (⟨Finsupp.single g p, by simp [f]⟩ : g.hom p ∈ LinearMap.range f))
  have := congrArg (fun k => k.hom m) h0
  simpa [Submodule.Quotient.mk_eq_zero] using this

theorem isCompactElement_orderIso {α β : Type*} [CompleteLattice α] [CompleteLattice β]
    (e : α ≃o β) {a : α} (h : IsCompactElement a) : IsCompactElement (e a) := by
  intro s u hne hdir hlub hle
  obtain ⟨x, ⟨y, hy, rfl⟩, hax⟩ := h (e.symm '' s) (e.symm u) (hne.image _)
    (by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, h1, h2⟩ := hdir x hx y hy
      exact ⟨e.symm z, ⟨z, hz, rfl⟩, e.symm.monotone h1, e.symm.monotone h2⟩)
    ((OrderIso.isLUB_image' e.symm).2 hlub) (by rwa [e.le_symm_apply])
  exact ⟨y, hy, by rwa [e.le_symm_apply] at hax⟩

theorem finite_of_equivalence {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S) :
    Module.Finite R (F.inverse.obj (ModuleCat.of S S)) := by
  let e : Submodule R (F.inverse.obj (ModuleCat.of S S)) ≃o Submodule S (ModuleCat.of S S) :=
    (ModuleCat.subobjectModule _).symm.trans
      (((Subobject.lowerEquivalence (MonoOver.congr _ F)).toOrderIso).trans
        ((Subobject.mapIsoToOrderIso (F.counitIso.app (ModuleCat.of S S))).trans
          (ModuleCat.subobjectModule _)))
  have h1 : IsCompactElement (⊤ : Submodule S (ModuleCat.of S S)) :=
    (Submodule.fg_iff_compact _).1 (Module.Finite.fg_top (R := S) (M := S))
  have h2 := isCompactElement_orderIso e.symm h1
  rw [OrderIso.map_top] at h2
  exact ⟨(Submodule.fg_iff_compact _).2 h2⟩

theorem ofHom_toSpanSingleton_hom_one {S : Type u} [Ring S] {N : ModuleCat.{u} S}
    (g : ModuleCat.of S S ⟶ N) :
    ModuleCat.ofHom (LinearMap.toSpanSingleton S N (g.hom 1)) = g := by
  ext
  simp only [ModuleCat.hom_ofHom, LinearMap.toSpanSingleton_apply]
  rw [← map_smul, smul_eq_mul, mul_one]

theorem exists_ringEquiv_of_equivalence {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S) :
    ∃ φ : S ≃+* (End (F.inverse.obj (ModuleCat.of S S)))ᵐᵒᵖ, ∀ s, φ s =
      MulOpposite.op (End.of (F.inverse.map (ModuleCat.ofHom (LinearMap.toSpanSingleton S S s)))) := by
  have : F.inverse.Additive := F.inverse.additive_of_preserves_binary_products
  let ψ : S →+* (End (F.inverse.obj (ModuleCat.of S S)))ᵐᵒᵖ :=
    { toFun := fun s => MulOpposite.op
        (End.of (F.inverse.map (ModuleCat.ofHom (LinearMap.toSpanSingleton S S s))))
      map_one' := by
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S S 1) = 𝟙 _ by ext; simp,
          F.inverse.map_id]
        rfl
      map_mul' := fun s t => by
        apply MulOpposite.unop_injective
        ext1
        simp only [MulOpposite.unop_op, MulOpposite.unop_mul, End.mul_asHom]
        rw [← F.inverse.map_comp]
        congr 1
        ext
        simp
      map_zero' := by
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S S 0) = 0 by ext; simp,
          F.inverse.map_zero]
        rfl
      map_add' := fun s t => by
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S S (s + t)) =
          ModuleCat.ofHom (LinearMap.toSpanSingleton S S s) +
            ModuleCat.ofHom (LinearMap.toSpanSingleton S S t) by ext; simp,
          F.inverse.map_add]
        rfl }
  refine ⟨RingEquiv.ofBijective ψ ⟨?_, ?_⟩, fun s => rfl⟩
  · intro s t hst
    have h1 := congrArg (fun e => e.unop.asHom) hst
    have h2 := F.inverse.map_injective h1
    have := congrArg (fun k => k.hom 1) h2
    simpa [ψ] using this
  · intro e
    obtain ⟨a, ha⟩ := F.inverse.map_surjective e.unop.asHom
    refine ⟨a.hom 1, ?_⟩
    apply MulOpposite.unop_injective
    ext1
    simp only [ψ, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, MulOpposite.unop_op]
    exact (congrArg F.inverse.map (ofHom_toSpanSingleton_hom_one a)).trans ha

theorem natIso_of_equivalence {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S)
    (φ : S ≃+* (End (F.inverse.obj (ModuleCat.of S S)))ᵐᵒᵖ)
    (hφ : ∀ s, φ s = MulOpposite.op
      (End.of (F.inverse.map (ModuleCat.ofHom (LinearMap.toSpanSingleton S S s))))) :
    Nonempty (F.functor ≅ preadditiveCoyonedaObj (F.inverse.obj (ModuleCat.of S S)) ⋙
      ModuleCat.restrictScalars φ.toRingHom) := by
  have : F.symm.functor.Additive := F.symm.functor.additive_of_preserves_binary_products
  let adj := F.symm.toAdjunction
  let α : ∀ M : ModuleCat.{u} R, F.functor.obj M ≃ₗ[S]
      ((ModuleCat.restrictScalars φ.toRingHom).obj
        ((preadditiveCoyonedaObj (F.inverse.obj (ModuleCat.of S S))).obj M)) := fun M =>
    { toFun := fun y => (adj.homEquiv _ _).symm (ModuleCat.ofHom (LinearMap.toSpanSingleton S _ y))
      invFun := fun f => (adj.homEquiv _ _ f).hom 1
      left_inv := fun y => by simp
      right_inv := fun f => by
        dsimp only
        rw [ofHom_toSpanSingleton_hom_one]
        exact (adj.homEquiv _ _).symm_apply_apply f
      map_add' := fun y z => by
        change (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) (y + z))) =
          (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) y)) +
          (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) z))
        rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S _ (y + z)) =
          ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) y) +
            ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) z) by ext; simp]
        simp only [Adjunction.homEquiv_counit, Functor.map_add, Preadditive.add_comp]
      map_smul' := fun s y => by
        change (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) (s • y))) =
          (φ s).unop.asHom ≫ (adj.homEquiv _ _).symm (ModuleCat.ofHom
            (LinearMap.toSpanSingleton S (F.functor.obj M) y))
        rw [hφ, show ModuleCat.ofHom (LinearMap.toSpanSingleton S _ (s • y)) =
          ModuleCat.ofHom (LinearMap.toSpanSingleton S S s) ≫
            ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) y) by
              ext; simp]
        rw [Adjunction.homEquiv_naturality_left_symm]
        rfl }
  refine ⟨NatIso.ofComponents (fun M => (α M).toModuleIso) (fun {M M'} h => ?_)⟩
  ext y
  change (adj.homEquiv _ _).symm (ModuleCat.ofHom
      (LinearMap.toSpanSingleton S (F.functor.obj M') ((F.functor.map h).hom y))) =
    (adj.homEquiv _ _).symm (ModuleCat.ofHom
      (LinearMap.toSpanSingleton S (F.functor.obj M) y)) ≫ h
  rw [show ModuleCat.ofHom (LinearMap.toSpanSingleton S _ ((F.functor.map h).hom y)) =
    ModuleCat.ofHom (LinearMap.toSpanSingleton S (F.functor.obj M) y) ≫ F.symm.inverse.map h by
      ext; simp]
  rw [Adjunction.homEquiv_naturality_right_symm]

/-- The progenerator theorem: if `P` is a finitely generated projective generator over a ring `R`
(every `R`-module is a quotient of a direct sum of copies of `P`), then sending each module `M` to
`Hom_R(P, M)` is an equivalence from `R`-modules to modules over `S = End_R(P)`, with self-maps
written on the right (`st` means first `s`, then `t`), which is the opposite ring `(End P)ᵐᵒᵖ`. -/
theorem hom_out_of_progenerator_is_equivalence {R : Type u} [Ring R]
    (P : Type u) [AddCommGroup P] [Module R P]
    (hfin : Module.Finite R P) (hproj : Module.Projective R P)
    (hgen : ∀ (M : Type u) [AddCommGroup M] [Module R M],
      ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f) :
    (preadditiveCoyonedaObj (ModuleCat.of R P)).IsEquivalence := by
  classical
  have hsep := isSeparator_of_gen P hgen
  have : Projective (ModuleCat.of R P) := (IsProjective.iff_projective P).1 hproj
  have : (preadditiveCoyonedaObj (ModuleCat.of R P)).Faithful :=
    (isSeparator_iff_faithful_preadditiveCoyonedaObj _).1 hsep
  have : (preadditiveCoyonedaObj (ModuleCat.of R P)).Full :=
    IsGrothendieckAbelian.GabrielPopescu.full _ hsep
  have : (preadditiveCoyonedaObj (ModuleCat.of R P)).EssSurj := ⟨fun N => by
    let π : (N →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) →ₗ[(End (ModuleCat.of R P))ᵐᵒᵖ] N :=
      Finsupp.linearCombination _ id
    have hπ : Function.Surjective π := fun n => ⟨Finsupp.single n 1, by simp [π]⟩
    let g : (LinearMap.ker π →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) →ₗ[(End (ModuleCat.of R P))ᵐᵒᵖ]
        (N →₀ (End (ModuleCat.of R P))ᵐᵒᵖ) := Finsupp.linearCombination _ Subtype.val
    have hg : LinearMap.range g = LinearMap.ker π := by
      simp only [g, Finsupp.range_linearCombination, Subtype.range_coe_subtype]
      exact Submodule.span_eq (LinearMap.ker π)
    obtain ⟨e1⟩ := progen_free_iso P hfin (LinearMap.ker π)
    obtain ⟨e2⟩ := progen_free_iso P hfin N
    let f := (preadditiveCoyonedaObj (ModuleCat.of R P)).preimage
      (e1.hom ≫ ModuleCat.ofHom g ≫ e2.inv)
    have hf : (preadditiveCoyonedaObj (ModuleCat.of R P)).map f =
        e1.hom ≫ ModuleCat.ofHom g ≫ e2.inv := Functor.map_preimage _ _
    exact ⟨Limits.cokernel f, ⟨Limits.PreservesCokernel.iso _ f ≪≫ Limits.cokernelIsoOfEq hf ≪≫
      Limits.cokernelEpiComp _ _ ≪≫ Limits.cokernelCompIsIso _ _ ≪≫
      ModuleCat.cokernelIsoRangeQuotient _ ≪≫
      ((Submodule.quotEquivOfEq _ _ hg).trans (π.quotKerEquivOfSurjective hπ)).toModuleIso⟩⟩⟩
  exact {}

/-- The matrix case: for every ring `R` and every `n ≥ 1`, sending an `R`-module `M` to the column
vectors `Mⁿ`, with matrices acting by matrix multiplication, is an equivalence from `R`-modules to
`Mₙ(R)`-modules. -/
theorem column_vectors_equivalence (R : Type u) [Ring R] (n : ℕ) (hn : 0 < n) :
    (ModuleCat.toMatrixModCat R (Fin n)).IsEquivalence := by
  exact (ModuleCat.matrixEquivalence R (⟨0, hn⟩ : Fin n)).isEquivalence_functor

/-- Morita's theorem, the converse: every equivalence `F` from `R`-modules to `S`-modules is of the
progenerator form. There is a finitely generated projective generator `P` over `R` and a ring
isomorphism `S ≅ End_R(P)` (maps written on the right) under which `F` is `Hom_R(P, -)`. -/
theorem every_module_equivalence_comes_from_progenerator {R S : Type u} [Ring R] [Ring S]
    (F : ModuleCat.{u} R ≌ ModuleCat.{u} S) :
    ∃ (P : ModuleCat.{u} R) (φ : S ≃+* (End P)ᵐᵒᵖ),
      Module.Finite R P ∧ Module.Projective R P ∧
      (∀ (M : Type u) [AddCommGroup M] [Module R M],
        ∃ (ι : Type u) (f : (ι →₀ P) →ₗ[R] M), Function.Surjective f) ∧
      Nonempty (F.functor ≅
        preadditiveCoyonedaObj P ⋙ ModuleCat.restrictScalars φ.toRingHom) := by
  obtain ⟨φ, hφ⟩ := exists_ringEquiv_of_equivalence F
  have hsep : IsSeparator (F.inverse.obj (ModuleCat.of S S)) :=
    (isSeparator_self S).of_equivalence F.symm
  have hproj : Projective (F.inverse.obj (ModuleCat.of S S)) :=
    (F.symm.map_projective_iff _).2 ((IsProjective.iff_projective S).1 inferInstance)
  exact ⟨F.inverse.obj (ModuleCat.of S S), φ, finite_of_equivalence F,
    ModuleCat.projective_of_module_projective _, fun M _ _ => gen_of_isSeparator _ hsep M,
    natIso_of_equivalence F φ hφ⟩

-- M_2(Q) is not commutative: E12 E21 - E21 E12 = [[1, 0], [0, -1]].
example : !![(0 : ℚ), 1; 0, 0] * !![0, 0; 1, 0] - !![0, 0; 1, 0] * !![0, 1; 0, 0]
    = !![1, 0; 0, -1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- e = E11 is full: E21 E11 E12 = E22, and E11 + E22 = 1, so M_2(Q) e M_2(Q) = M_2(Q).
example : !![(0 : ℚ), 0; 1, 0] * !![1, 0; 0, 0] * !![0, 1; 0, 0] = !![0, 0; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

example : !![(1 : ℚ), 0; 0, 0] + !![0, 0; 0, 1] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

-- p2 = (2, 1 + sqrt-5): no a + b sqrt-5 has norm a^2 + 5b^2 = 2 (|a|, |b| ≤ 2 covers every case).
example : ∀ a ∈ Finset.Icc (-2 : ℤ) 2, ∀ b ∈ Finset.Icc (-2 : ℤ) 2, a ^ 2 + 5 * b ^ 2 ≠ 2 := by
  decide

-- p2^2 = (2): (1 + sqrt-5)^2 = -4 + 2 sqrt-5, and 2 = (2 + 2 sqrt-5) - (-4 + 2 sqrt-5) - 4.
example : ((1 : ℤ√(-5)) + ⟨0, 1⟩) ^ 2 = ⟨-4, 2⟩ := by
  ext <;> simp [sq]

example : (⟨2, 2⟩ : ℤ√(-5)) - ⟨-4, 2⟩ - 4 = 2 := by
  ext <;> simp

#print axioms isSeparator_of_gen
#print axioms progen_free_apply
#print axioms progen_free_iso
#print axioms isSeparator_self
#print axioms gen_of_isSeparator
#print axioms isCompactElement_orderIso
#print axioms finite_of_equivalence
#print axioms ofHom_toSpanSingleton_hom_one
#print axioms exists_ringEquiv_of_equivalence
#print axioms natIso_of_equivalence
#print axioms hom_out_of_progenerator_is_equivalence
#print axioms column_vectors_equivalence
#print axioms every_module_equivalence_comes_from_progenerator
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'isSeparator_of_gen' depends on axioms: [propext, Classical.choice, Quot.sound]
'progen_free_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'progen_free_iso' depends on axioms: [propext, Classical.choice, Quot.sound]
'isSeparator_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'gen_of_isSeparator' depends on axioms: [propext, Classical.choice, Quot.sound]
'isCompactElement_orderIso' depends on axioms: [propext, Quot.sound]
'finite_of_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'ofHom_toSpanSingleton_hom_one' depends on axioms: [propext, Quot.sound]
'exists_ringEquiv_of_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'natIso_of_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'hom_out_of_progenerator_is_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'column_vectors_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'every_module_equivalence_comes_from_progenerator' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Fewer equations.** Guess first: does a map commuting with $`E_{11}`$ alone have to be matrix-linear? In `hom_dim`, change `for A in M2` to `for A in M2[:1]`. The dimensions double to 2, 4, 6, 4, 8, 12, 6, 12, 18, and the first assert stops the run.
> - **Two generators are enough.** Guess first: what about $`E_{11}`$ and $`E_{12}`$ only? Change it to `M2[:2]`. The list stays 1, 2, 3, 2, 4, 6, 3, 6, 9, because $`E_{11}`$ and $`E_{12}`$ already force the block form.
> - **Fill in T.** Guess first: what happens to the corners of $`T`$ once it gains $`E_{21}`$? Change `T = [E(0, 0), E(0, 1), E(1, 1)]` to `T = M2`. The ideals $`T e T`$ become 4, 4, 4, every corner is full, and the assert pinned to 2, 2, 3 stops the run.
> - **A bigger space.** Guess first: what rank does $`E_{11}`$ keep on $`V^2`$ when $`V = \mathbb{Q}^4`$? Change `kron(e, 3)` to `kron(e, 4)`. It is 4, and the assert pinned to 3 stops the run.

---

## The usual mistake

> [!warning]
> **Treating Morita equivalent rings as nearly isomorphic.** The equivalence matches modules, not members of the ring. $`\mathbb{Q}`$ is commutative and $`M_2(\mathbb{Q})`$ has $`E_{12} E_{21} - E_{21} E_{12}`$ = `[[1, 0], [0, -1]]`; only properties said with modules and maps cross over.
>
> - **Carrying dimension across.** The 6-dimensional $`M_2(\mathbb{Q})`$-module corresponds to a 3-dimensional space, not a 6-dimensional one.
> - **Any idempotent will do.** $`E_{11} T E_{11} = \mathbb{Q}`$, but $`T E_{11} T`$ has dimension 2 of 3, so $`T`$ is not Morita equivalent to $`\mathbb{Q}`$.
> - **Equal centres are enough.** $`T`$ and $`\mathbb{Q}`$ share a centre of dimension 1, yet $`T/J = \mathbb{Q} \times \mathbb{Q}`$ gives $`T`$ two simple modules.
> - **Forgetting the generator.** In $`\mathbb{Q} \times \mathbb{Q}`$, $`e = (1, 0)`$ gives a projective $`Re`$ with $`ReR`$ of dimension 1 of 2, and the module $`0 \times \mathbb{Q}`$ is sent to 0.

---

## Where you meet it in real life

- **Representations of finite-dimensional algebras.** Every finite-dimensional algebra is Morita equivalent to a basic one, where each simple module appears once in $`R/J`$. Software and classification work with the basic algebra, which is often far smaller ([Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md)).
- **The Brauer group.** Central simple algebras are sorted up to Morita equivalence, so $`M_n(D)`$ and $`D`$ count once. Over the real numbers the classes are $`\mathbb{R}`$ and the quaternions ([Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md)).
- **Number theory.** The self-equivalences of a Dedekind domain's modules given by bimodules whose left and right actions agree (the ones linear over the ring) form its class group: for $`\mathbb{Z}[\sqrt{-5}]`$, the group $`\mathbb{Z}/2`$ generated by $`\mathfrak{p}_2`$.
- **Noncommutative geometry.** Operator algebras in mathematical physics are compared up to a Morita equivalence of the same shape, so that a matrix algebra over a space counts as the space itself.

> **Say it back**
> A module over n by n matrices is a column of n copies of one module over the ring, recovered by the corner idempotent $`E_{11}`$. In general, maps out of a finitely generated projective generator P turn R-modules into modules over the self-maps of P, and tensoring with P turns them back. Morita's theorem says every equivalence of module categories is of this kind. It keeps the centre, the two-sided ideals, simplicity and semisimplicity, but not commutativity or dimension. For $`\mathbb{Q}`$ and $`M_2(\mathbb{Q})`$: a 3-dimensional space is a 6-dimensional module, and both centres are $`\mathbb{Q}`$.

---

## What this builds on

- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): every semisimple ring is a product of matrix rings over division rings, which this card reads as "Morita equivalent to a product of division rings".
- [Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md): left modules, bimodules and the tensor product $`P \otimes_S N`$.
- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): projective as a summand of a free module, and $`\mathrm{Hom}(P, -)`$ keeping exactness.
- [Serre quotients](../10-Derived%20Functors%20and%20Derived%20Categories/04-serre-subcategories-and-quotient-categories.md): the definition of an equivalence of categories, used here.
- [Exact functors](../10-Derived%20Functors%20and%20Derived%20Categories/02-exact-functors-limits-and-the-embedding-theorem.md): adjoints, and why the tensor side keeps cokernels.
- [Class groups](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/05-class-groups-and-the-minkowski-bound.md): the group that the Picard group becomes for a Dedekind domain.

## Where this goes next

- [Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md): the next card; central simple algebras up to Morita equivalence form a group under tensor product.
- [The Jacobson radical](07-jacobson-radical.md): the radical $`J`$ of the house ring, and why $`T/J`$ counts its simple modules.
- [Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md): basic rings, the smallest member of each Morita class.
- [Equivalence of categories](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/10-equivalence-of-categories.md): the general notion of "the same category" used here.
- [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): the pair $`P \otimes_S -`$ and $`\mathrm{Hom}_R(P, -)`$ as an adjunction.
- [2-categories](../../24-Computability%20and%20complexity/08-Categories%20in%20Depth/09-two-categories-and-bicategories.md): rings, bimodules and bimodule maps form a bicategory, and Morita equivalence is equivalence inside it.
- [Global dimension](../13-Ring%20Constructions/08-global-dimension-of-rings.md): the longest projective resolution a module over a ring needs, 0 exactly for semisimple rings, 1 for hereditary rings such as Z, n for polynomials in n variables over a field, and infinite for Z/4.
- [Bound quiver algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): every basic finite-dimensional algebra over an algebraically closed field is a path algebra divided by relations, with one arrow from i to j for each independent extension between the simple modules.
- [Tilting in outline](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/06-tilting-modules-and-derived-equivalences-in-outline.md): a tilting module T over a finite-dimensional algebra A gives a new algebra End(T) with the same derived category, and turning one arrow of a quiver around is the simplest case.

The card matches module categories exactly; it leaves open what survives under the weaker derived equivalence, where only complexes of modules are matched, as in [Derived categories](../10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md).

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page or, for Morita 1958, the university repository that hosts the journal.

- Lam, T. Y. *Lectures on Modules and Rings*. Graduate Texts in Mathematics 189, Springer, 1999. [doi:10.1007/978-1-4612-0525-8](https://doi.org/10.1007/978-1-4612-0525-8). Chapter 7: matrix rings and module categories (section 17), Morita theory and the list of Morita invariants (section 18).
- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Graduate Texts in Mathematics 13, Springer, 1992. [doi:10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). Sections 21 and 22: equivalent rings, progenerators and the Morita characterisations.
- Morita, Kiiti. "Duality for modules and its applications to the theory of rings with minimum condition." *Science Reports of the Tokyo Kyoiku Daigaku, Section A* 6 (1958): 83–142. [University of Tsukuba repository](https://tsukuba.repo.nii.ac.jp/records/20226). The original paper behind the theorem.
