# Hochschild cohomology: Ext over A tensor A^op measures an algebra against itself, with HH^0 the centre, HH^1 the outer derivations and HH^2 the first-order deformations

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Hochschild cohomology

---

## General Overview

The **dual numbers** are the pairs $`a + bx`$ with rational $`a`$ and $`b`$, multiplied by the one rule $`x^2 = 0`$. Software for derivatives runs on them: put $`a + x`$ into a polynomial $`p`$ and out comes $`p(a) + p'(a)\,x`$, the value and the slope together. As a ring they are $`A = \mathbb{Q}[x]/(x^2)`$, a 2-dimensional algebra over the field $`\mathbb{Q}`$.

Ask three questions of this algebra about itself.

- **Which elements commute with everything?** All of them, since $`A`$ is commutative. That is 2 dimensions.
- **How can the algebra slide along itself?** A **derivation** is a linear map $`D`$ with the product rule $`D(ab) = a\,D(b) + D(a)\,b`$. Here every derivation sends $`x`$ to a rational multiple of $`x`$, and none is an **inner** derivation $`a \mapsto am - ma`$, since those are all 0 when $`A`$ is commutative. That is 1 dimension.
- **How can the multiplication bend?** Replace $`x^2 = 0`$ by $`x^2 = t`$ for a small parameter $`t`$. This bend cannot be undone by a change of variable. That is 1 dimension. The three answers are degrees 0, 1 and 2 of the theory below, and every higher degree again gives 1.

Now ask the same of the 2 by 2 rational matrices $`M_2(\mathbb{Q})`$. Only the multiples of the identity commute with everything. Every derivation is a commutator $`X \mapsto PX - XP`$. No bend survives. The matrices are **rigid**: their multiplication cannot be deformed.

**Hochschild cohomology $`HH^n(A, M)`$ is Ext (the groups read off a projective resolution) over the ring $`A \otimes A^{\mathrm{op}}`$, where $`A^{\mathrm{op}}`$ is $`A`$ with its products reversed, from $`A`$ to a two-sided module $`M`$; with $`M = A`$, degree 0 is the centre, degree 1 is the derivations modulo the commutators, and degree 2 is the first-order deformations of the multiplication, so for the dual numbers the dimensions are 2, 1, 1, 1, … while matrix rings, and every separable algebra (one whose multiplication map splits, Step 5), have nothing above degree 0.**

**What kind of fact this is:** $`HH^n`$ is a definition. The readings of degrees 0, 1 and 2, the vanishing for separable algebras and the dual-number answer are theorems, proved on this card in Why it works. The group-algebra formula is sketched. The Weyl algebra's answer, the Wedderburn principal theorem and the HKR theorem are stated with sources. The field is $`\mathbb{Q}`$ unless said otherwise.

### The picture: one definition, three readings

```mermaid
flowchart TB
    A["an algebra A over a field k<br/>a two-sided module M"] --> B["HH^n(A, M) = Ext^n over A^e of A and M<br/>A^e = A tensor A^op"]
    B --> C["bar resolution: any algebra<br/>cochains are linear maps A^n -> M"]
    B --> D["short resolution: special algebras<br/>dual numbers: maps x⊗1 - 1⊗x and x⊗1 + 1⊗x, repeating"]
    C --> E["HH^0: the centre<br/>HH^1: derivations mod inner<br/>HH^2: first-order deformations"]
    D --> F["Q[x]/(x^2): 2, 1, 1, 1, ...<br/>M_2(Q): 1, 0, 0"]
```

The left road works for every algebra and grows fast. The right road is short but needs a resolution built by hand. The code takes both and gets the same numbers.

---

## The formula

Carried over, each in one line:

- An **(A, A)-bimodule** $`M`$ is an abelian group with $`A`$ acting on both sides, and $`(am)b = a(mb)`$ ([Modules over a noncommutative ring](../12-Noncommutative%20Rings/01-bimodules-and-tensor-products-over-noncommutative-rings.md)). $`A`$ itself is one.
- The **opposite ring** $`A^{\mathrm{op}}`$ has the same elements as $`A`$, with products in reverse order.
- $`\mathrm{Ext}^n_R(X, M)`$: resolve $`X`$ by projective $`R`$-modules, apply $`\mathrm{Hom}_R(-, M)`$ (the $`R`$-linear maps into $`M`$), and take kernel over image in each degree ([Yoneda Ext](../10-Derived%20Functors%20and%20Derived%20Categories/07-yoneda-ext-and-the-yoneda-product.md)).
- [Group cohomology](../10-Derived%20Functors%20and%20Derived%20Categories/11-group-cohomology-and-the-bar-resolution.md) is $`\mathrm{Ext}`$ over the group ring, computed by the bar resolution. This card does the same for an algebra.

New here. The **enveloping algebra** is $`A^e = A \otimes_k A^{\mathrm{op}}`$, where $`k`$ is the field. A bimodule is the same thing as a left $`A^e`$-module, by the rule $`(a \otimes b) \cdot m = a\,m\,b`$. The definition:

```math
HH^n(A, M) = \mathrm{Ext}^n_{A^e}(A, M), \qquad HH^n(A) = HH^n(A, A)
```

**Read it aloud:** the n-th Hochschild cohomology of A with coefficients in M is Ext n over the enveloping algebra, from A to M; with no M named, M is A itself.

The bar resolution turns this into linear algebra. An **n-cochain** is a $`k`$-linear map $`f : A^{\otimes n} \to M`$: a rule taking n elements of $`A`$, linear in each. A 0-cochain is one element $`m`$ of $`M`$. Its **coboundary** $`\delta f`$ is the (n + 1)-cochain

```math
(\delta f)(a_1, \ldots, a_{n+1}) = a_1 f(a_2, \ldots, a_{n+1}) + \sum_{i=1}^{n} (-1)^i f(a_1, \ldots, a_i a_{i+1}, \ldots, a_{n+1}) + (-1)^{n+1} f(a_1, \ldots, a_n)\, a_{n+1}
```

**Read it aloud:** act by the first element on the left, merge each neighbouring pair with alternating signs, then act by the last element on the right.

$`HH^n`$ is the cochains with $`\delta f = 0`$ (**cocycles**), with the coboundaries $`\delta g`$ counted as zero. In the three low degrees:

```math
HH^0(A, M) = \{ m : am = ma \}, \qquad HH^1(A, M) = \frac{\mathrm{Der}(A, M)}{\{ a \mapsto am - ma \}}, \qquad HH^2(A, A) = \frac{\{\text{first-order deformations}\}}{\{\text{changes of basis}\}}
```

**Read it aloud:** degree 0 is the members of M that commute with A; degree 1 is the derivations, with the commutator derivations counted as zero; degree 2 is the ways to bend the product to first order, with those undone by a change of basis counted as zero.

For $`M = A`$, $`HH^0(A)`$ is the **centre** $`Z(A)`$. A derivation $`a \mapsto am - ma`$ is **inner**; the others are **outer**. For the dual numbers:

```math
HH^0 = A, \qquad HH^n \cong \mathbb{Q} \text{ for every } n \ge 1, \qquad HH^1 \ni (x \mapsto x), \qquad HH^2 \ni (x^2 = t)
```

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field of coefficients | $`\mathbb{Q}`$; $`\mathbb{F}_2`$ as a warning | in characteristic 2 the dual numbers give 2 in every degree |
| $`A`$, $`a`$, $`b`$ | the algebra; its elements (but rational numbers in $`a + bx`$ and $`D(x) = bx`$) | $`\mathbb{Q}[x]/(x^2)`$, basis 1, x; $`M_2(\mathbb{Q})`$ | a bigger A, longer cochain lists |
| $`M`$, $`m`$, $`M_{\mathrm{c}}`$ | a bimodule and an element of it; for a group algebra, M with the group acting by conjugation | $`A`$ itself | — |
| $`A^{\mathrm{op}}`$, $`A^e`$ | the opposite ring; the enveloping algebra $`A \otimes A^{\mathrm{op}}`$ | $`A^e`$ of the dual numbers has dimension 4 | $`\dim A^e = (\dim A)^2`$ |
| $`HH^n(A, M)`$, $`HH^n(A)`$, $`\mathrm{Ext}^n_R`$, $`HH_n`$, $`\Omega^n_A`$ | the n-th Hochschild cohomology; with $`M = A`$; Ext over a ring R; Hochschild homology; Kähler n-forms | 2, 1, 1, 1, 1 for n = 0 to 4 | — |
| $`f`$, $`g`$, $`\delta`$ | an n-cochain, an (n − 1)-cochain, the coboundary | $`f(x, x) = 1`$; $`g(x) = 1`$ | — |
| $`C^n`$, $`r_n`$, $`B_n`$, $`\partial`$, $`h`$ | the space of n-cochains; the rank of $`\delta`$ on it; the bar resolution's n-th term, its map down, its contracting homotopy | $`\dim C^n = 2^{n+1}`$: 2, 4, 8, 16, 32; $`r_n`$ = 0, 3, 4, 11, 20 | $`HH^n = \dim C^n - r_n - r_{n-1}`$ |
| $`D`$, $`\mathrm{Der}(A, M)`$, $`Z(A)`$, $`J`$ | a derivation; all of them; the centre; the Jacobson radical | $`D(x) = bx`$; centre of $`M_2(\mathbb{Q})`$: the scalars | — |
| $`t`$, $`\hbar`$ | a deformation parameter with $`t^2 = 0`$; the scalar that bends $`\mathbb{Q}[x, y]`$ to the Weyl algebra | $`x^2 = t`$; $`yx - xy = \hbar`$ | — |
| $`\mu`$, $`e`$, $`u`$, $`v`$ | multiplication $`a \otimes b \mapsto ab`$; a separability idempotent; the two maps of the short resolution | $`e = E_{11} \otimes E_{11} + E_{21} \otimes E_{12}`$ for $`M_2`$; $`u = x \otimes 1 - 1 \otimes x`$, $`v = x \otimes 1 + 1 \otimes x`$ | — |
| $`G`$, $`s`$, $`H^n(G, -)`$ | a group; the generator of $`\mathbb{Z}/2`$; group cohomology | $`G = \mathbb{Z}/2 = \{1, s\}`$ | over $`\mathbb{F}_2`$, 2 in every degree |
| $`E_{ij}`$, $`P`$, $`X`$ | the matrix with a single 1 at row i, column j; fixed and variable matrices | $`X \mapsto PX - XP`$ | — |

### When it holds

- **Ext over $`A^e`$, not over $`A`$.** Over $`A`$ itself, $`A`$ is free, so $`\mathrm{Ext}^1_A(A, A) = 0`$. The outer derivation $`x \mapsto x`$ of the dual numbers is lost.
- **A field underneath.** The bar resolution is free over $`A^e`$ because $`A`$ is free over $`k`$. Over $`\mathbb{Z}`$, with torsion in $`A`$, the cochains compute a different theory.
- **The characteristic matters.** Over $`\mathbb{F}_2`$ the map $`a \mapsto xa + ax = 2xa`$ is zero. The dual numbers then give 2, 2, 2, 2, 2, not 2, 1, 1, 1, 1.
- **Separable, not just semisimple.** Vanishing above degree 0 needs the separability idempotent of Step 5. Over $`\mathbb{Q}`$ every semisimple algebra is separable. Over a field such as $`\mathbb{F}_2(w)`$, the field $`\mathbb{F}_2(\sqrt{w})`$ is semisimple yet has the outer derivation $`d/d\sqrt{w}`$.
- **HH^2 sees only the first order.** A class in $`HH^2`$ bends the product to first order in $`t`$. Extending it to all orders can be blocked by a class in $`HH^3`$.

---

## Why it works

### Step 0: a two-sided module is a one-sided module over A^e

Acting on the left by $`a`$ and on the right by $`b`$ is one action by the pair $`a \otimes b`$. Do two such actions in a row: $`(a \otimes b)\cdot\big((a' \otimes b') \cdot m\big) = a a'\, m\, b' b`$. The right-hand factors multiply in reverse order. That is why the second factor is $`A^{\mathrm{op}}`$.

So bimodules, $`A`$ among them, are modules over the one ring $`A^e`$, and Ext over $`A^e`$ is defined as for any ring.

### Step 1: the bar resolution gives the cochain formula

Hochschild's bar resolution is the algebra version of the group bar resolution. Its n-th term is $`B_n = A \otimes A^{\otimes n} \otimes A`$. The map $`\partial`$ down one degree merges neighbours with alternating signs:

```math
\partial(a_0 \otimes a_1 \otimes \cdots \otimes a_{n+1}) = \sum_{i=0}^{n} (-1)^i\, a_0 \otimes \cdots \otimes a_i a_{i+1} \otimes \cdots \otimes a_{n+1}
```

**Read it aloud:** multiply each pair of neighbours in turn, with alternating signs, and add.

Three facts finish the step.

- **Each $`B_n`$ is free over $`A^e`$.** It is $`A^e`$ tensored with the vector space $`A^{\otimes n}`$.
- **The sequence is exact.** The map $`h(a_0 \otimes \cdots) = 1 \otimes a_0 \otimes \cdots`$ satisfies $`\partial h + h \partial = 1`$. It is only $`k`$-linear, but exactness needs no more.
- **Hom gives cochains.** An $`A^e`$-linear map out of $`A^e \otimes A^{\otimes n}`$ is fixed by its values on $`1 \otimes a_1 \otimes \cdots \otimes a_n \otimes 1`$. That is a $`k`$-linear map $`A^{\otimes n} \to M`$. Composing with $`\partial`$ gives the coboundary formula: the end terms act on M from the left and right.

<details>
<summary>Detailed proof: the bar complex is exact</summary>

Write $`h(a_0 \otimes \cdots \otimes a_{n+1}) = 1 \otimes a_0 \otimes \cdots \otimes a_{n+1}`$. In $`\partial h`$, the $`i = 0`$ term merges $`1 \cdot a_0`$ and gives back the input. Every other term of $`\partial h`$ is a term of $`h \partial`$ with the opposite sign, because $`h`$ shifts each position up by one.

$`\displaystyle \partial h + h \partial = \mathrm{id}`$

So any element $`z`$ killed by $`\partial`$ equals $`\partial(h(z))`$, which is in the image of $`\partial`$. In degree 0, $`\partial = \mu : A \otimes A \to A`$ is onto, since $`\mu(a \otimes 1) = a`$. That is exactness at every spot. The same homotopy proves the group version, with $`A = k[G]`$.

</details>

### Step 2: degrees 0 and 1 by hand

A 0-cochain is one element $`m`$, and $`(\delta m)(a) = am - ma`$. So the 0-cocycles are the $`m`$ that commute with all of $`A`$. With $`M = A`$, that is the centre.

A 1-cochain is a linear map $`f`$, and

```math
(\delta f)(a, b) = a f(b) - f(ab) + f(a) b
```

This is zero exactly when $`f`$ obeys the product rule: the 1-cocycles are the derivations. The 1-coboundaries are $`\delta m : a \mapsto am - ma`$, the inner derivations. So $`HH^1`$ is derivations modulo inner ones.

For the dual numbers, $`D(1) = 0`$ for any derivation, since $`D(1) = D(1 \cdot 1) = 2D(1)`$. Write $`D(x) = c + bx`$. The product rule on $`x^2 = 0`$ gives $`0 = D(x^2) = 2x\,D(x) = 2cx`$, so $`c = 0`$. Every derivation is $`x \mapsto bx`$, and the inner ones are 0 because $`A`$ is commutative. So $`HH^1 = \mathbb{Q}`$.

For $`M_2(\mathbb{Q})`$, the code solves the product rule on all 16 pairs of basis matrices. It finds 3 dimensions of derivations, and the commutators $`X \mapsto PX - XP`$ already fill 3 dimensions: 4 choices of $`P`$, less the scalars, which commute with everything. So $`HH^1 = 0`$.

### Step 3: degree 2 is the deformations

A **first-order deformation** keeps the vector space $`A`$ and bends the product: $`a * b = ab + t f(a, b)`$, where $`t^2 = 0`$. Compute both groupings of three elements. The terms without $`t`$ agree, since $`A`$ is associative. The terms with $`t`$ agree exactly when

```math
a f(b, c) - f(ab, c) + f(a, bc) - f(a, b) c = 0
```

That is $`\delta f = 0`$: associative bends are 2-cocycles. A change of basis $`a \mapsto a + t g(a)`$ turns the old product into a new one. The new bend is $`f + \delta g`$. So bends that differ by a coboundary give the same algebra, and $`HH^2(A)`$ is the set of first-order deformations, up to change of basis. Gerstenhaber set out this reading in 1964.

The dual numbers show both kinds.

- **$`x^2 = t`$ is a real deformation.** The bend is $`f(x, x) = 1`$, and $`\delta f = 0`$. Every coboundary has $`(\delta g)(x, x) = 2x\,g(x)`$, a multiple of $`x`$. The constant 1 is not one, so the class is nonzero. Taken at $`t = 1`$ the bend gives $`\mathbb{Q}[x]/(x^2 - 1)`$, which is $`\mathbb{Q} \times \mathbb{Q}`$: a different algebra, with no nonzero element squaring to 0.
- **$`x^2 = tx`$ is a fake.** The bend $`f(x, x) = x`$ is $`\delta g`$ for $`g(x) = 1/2`$. The new variable $`x' = x - t/2`$ has $`x'^2 = 0`$ to first order. Nothing changed.

The **Gerstenhaber bracket** $`[f, g]`$ inserts the output of one cochain into each slot of the other, with signs. A first-order bend $`f`$ extends to second order exactly when the class of $`[f, f]`$ in $`HH^3`$ is zero. For the dual numbers nothing blocks it: $`\mathbb{Q}[x]/(x^2 - t)`$ is associative for every $`t`$.

### Step 4: the dual numbers by a short resolution

The bar complex grows like $`2^{n+1}`$. A hand-built resolution of $`A`$ over $`A^e`$ has one copy of $`A^e`$ in each degree:

```math
\cdots \xrightarrow{\;v\;} A^e \xrightarrow{\;u\;} A^e \xrightarrow{\;v\;} A^e \xrightarrow{\;u\;} A^e \xrightarrow{\;\mu\;} A \to 0, \qquad u = x \otimes 1 - 1 \otimes x, \quad v = x \otimes 1 + 1 \otimes x
```

**Read it aloud:** multiply by u and by v in turn, forever, and finish with the multiplication map onto A.

Each map multiplies by $`u`$ or $`v`$. It is exact because $`uv = x^2 \otimes 1 - 1 \otimes x^2 = 0`$ and $`\mu(u) = x - x = 0`$, and each of $`u`$, $`v`$, $`\mu`$ has rank 2 on the 4-dimensional $`A^e`$. Rank 2 for each means each kernel is exactly the next image.

Apply $`\mathrm{Hom}_{A^e}(A^e, A) = A`$. Multiplication by $`u`$ becomes $`a \mapsto xa - ax = 0`$. Multiplication by $`v`$ becomes $`a \mapsto xa + ax = 2xa`$. The cochain complex is

```math
A \xrightarrow{\;0\;} A \xrightarrow{\;2x\;} A \xrightarrow{\;0\;} A \xrightarrow{\;2x\;} \cdots
```

So $`HH^0 = A`$, of dimension 2. In odd degrees $`HH^n`$ is the kernel of $`2x`$, spanned by $`x`$: the derivation $`x \mapsto x`$ in degree 1. In even degrees from 2 on, $`HH^n`$ is $`A / 2xA`$, spanned by the class of 1: the bend $`x^2 = t`$ in degree 2. Over $`\mathbb{F}_2`$ the map $`2x`$ is zero and every degree has dimension 2.

### Step 5: separable algebras have nothing above degree 0

$`A`$ is **separable** when it is projective as an $`A^e`$-module. Then $`0 \to A \to A \to 0`$ is already a projective resolution, and $`HH^n(A, M) = 0`$ for every $`n \ge 1`$ and every bimodule $`M`$.

Projective means the onto map $`\mu : A^e \to A`$ splits. A splitting sends 1 to an element $`e`$ of $`A \otimes A`$, a **separability idempotent**, with

```math
\mu(e) = 1, \qquad a\,e = e\,a \text{ for every } a
```

For $`M_n(k)`$, take $`e = \sum_{i} E_{i1} \otimes E_{1i}`$. Then $`\mu(e) = \sum_i E_{ii} = 1`$, and matching entries shows $`E_{pq}\,e = E_{p1} \otimes E_{1q} = e\,E_{pq}`$. For $`\mathbb{Q}[x]/(x^2 - 1)`$, $`e = \tfrac12(1 \otimes 1 + x \otimes x)`$ works.

The dual numbers have no such $`e`$. The code writes $`e`$ with 4 unknown coefficients and shows the equations have no solution. Their nonzero $`HH^n`$ in every degree is the cost.

**Stated, not proved here: the Wedderburn principal theorem.** If $`A`$ is finite-dimensional and $`A/J`$ is separable, with $`J`$ the Jacobson radical, then a copy of $`A/J`$ sits inside $`A`$ as a subalgebra complementing $`J`$. Each lifting step's obstruction lies in an $`HH^2`$ of $`A/J`$, which is zero (Weibel, section 9.3).

### Step 6: group algebras give group cohomology

For a group algebra $`A = k[G]`$, the enveloping algebra is $`k[G \times G]`$. Over it, $`A`$ is induced from the diagonal copy of $`G`$. Shapiro's lemma (Ext over a group, from a module induced up from a subgroup, equals Ext over that subgroup) moves Ext from $`G \times G`$ down to $`G`$, and gives

```math
HH^n(k[G], M) = H^n(G, M_{\mathrm{c}}), \qquad g \cdot m = g\,m\,g^{-1} \text{ on } M_{\mathrm{c}}
```

**Read it aloud:** Hochschild cohomology of a group algebra is group cohomology of the same bimodule, with the group acting by conjugation.

The code checks it for $`G = \mathbb{Z}/2 = \{1, s\}`$ and $`M = k[G]`$, where conjugation is trivial. Over $`\mathbb{F}_2`$, $`y = 1 + s`$ has $`y^2 = 0`$, so $`\mathbb{F}_2[G]`$ is the dual numbers over $`\mathbb{F}_2`$. Both sides give 2 in every degree. Over $`\mathbb{Q}`$, both give 2, 0, 0, 0, 0, since 2 is invertible and $`\mathbb{Q}[G] = \mathbb{Q} \times \mathbb{Q}`$ is separable.

### Step 7: the Weyl algebra, dimension, and the commutative case

**The Weyl algebra is rigid.** The house example $`A_1 = \mathbb{Q}\langle x, d \rangle / (dx - xd - 1)`$ ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)) has $`HH^0 = \mathbb{Q}`$, its centre, and $`HH^n = 0`$ for every $`n \ge 1`$ in characteristic 0 (Sridharan, 1961). The code checks the centre among the words $`x^i d^j`$ with $`i, j \le 3`$. Over $`\mathbb{Q}`$ only the scalars commute with $`x`$ and $`d`$. Over $`\mathbb{F}_3`$ the words $`1, x^3, d^3, x^3 d^3`$ all do: 4 dimensions.

**Hochschild dimension.** It is the length of the shortest projective resolution of $`A`$ over $`A^e`$: the largest n with some $`HH^n(A, M) \ne 0`$. It is 0 for $`M_2(\mathbb{Q})`$, 2 for $`A_1`$, and infinite for the dual numbers. It bounds the global dimension: $`\mathrm{gldim}\, A \le`$ the Hochschild dimension ([Global dimension](08-global-dimension-of-rings.md)).

**Hochschild homology and HKR.** Tensor in place of Hom gives **Hochschild homology** $`HH_n(A) = \mathrm{Tor}_n^{A^e}(A, A)`$. For a smooth commutative algebra such as $`\mathbb{Q}[x, y]`$, the Hochschild-Kostant-Rosenberg theorem gives $`HH_n(A) = \Omega^n_A`$, the Kähler n-forms ([Kahler differentials](../08-Sheaf%20Cohomology%20and%20Differentials/01-kahler-differentials.md)). Dually, $`HH^n(A)`$ is the n-fold wedge of the derivations. For $`\mathbb{Q}[x, y]`$, $`HH^2`$ holds $`\partial_y \wedge \partial_x`$: the Poisson bracket $`\{y, x\} = 1`$. Bend $`\mathbb{Q}[x, y]`$ in that direction and the result is $`yx - xy = \hbar`$, with $`\hbar`$ a nonzero scalar: the Weyl algebra again, with $`y`$ playing $`d`$ once $`\hbar = 1`$. The dual numbers are not smooth, which is why their $`HH`$ never stops.

---

## Worked numbers, by hand

The bar complex of the dual numbers, degree by degree. $`HH^n = \dim C^n - r_n - r_{n-1}`$: cocycles are the kernel of $`\delta`$ on $`C^n`$, minus the image from $`C^{n-1}`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| cochain dimensions | $`2^{n+1}`$ for n = 0 to 4 | 2, 4, 8, 16, 32 |
| ranks of $`\delta`$ | exact elimination | 0, 3, 4, 11, 20 |
| $`HH^0`$ | 2 − 0 | **2**: the whole algebra, its centre |
| $`HH^1`$ | 4 − 3 − 0 | **1**: the derivation $`x \mapsto x`$ |
| $`HH^2`$ | 8 − 4 − 3 | **1**: the bend $`x^2 = t`$ |
| $`HH^3`$, $`HH^4`$ | 16 − 11 − 4, 32 − 20 − 11 | **1**, **1** |
| short resolution | maps 0, $`2x`$, 0, $`2x`$ on $`A`$ | 2, 1, 1, 1, 1 |
| $`M_2(\mathbb{Q})`$ | dimensions 4, 16, 64; ranks 3, 13, 51 | **1, 0, 0** |

The dual numbers can always be bent once more, in every degree; the 2 by 2 matrices only have their scalars, and cannot be bent at all.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Counting every derivation of $`M_2(\mathbb{Q})`$ as $`HH^1`$ | 3, not 0 | The 3 inner derivations $`X \mapsto PX - XP`$ are coboundaries |
| Working over $`\mathbb{F}_2`$ with the same rule | 2, 2, 2, 2, 2, not 2, 1, 1, 1, 1 | $`2x = 0`$, so the map $`a \mapsto 2xa`$ vanishes |
| Taking $`x^2 = tx`$ as a new deformation | a second class in $`HH^2`$ beside $`x^2 = t`$ | $`g(x) = 1`$ gives $`(\delta g)(x, x) = 2x`$, twice the bend, so it is a coboundary: the variable change $`x - t/2`$ undoes it |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code stores an algebra as its table of basis products and builds everything else from it. Three independent roads reach the same dimensions:

- **Road one, the bar complex.** Each coboundary map is written out as a matrix, and its rank is found by exact integer elimination, or mod a prime for $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$.
- **Road two, the short resolution** of the dual numbers. The code checks it is exact on $`A^e`$, then reads $`HH^n`$ off two 2 by 2 matrices.
- **Road three, separability.** The code solves for a separability idempotent and finds one exactly where the bar complex gives zero above degree 0.

The group-cohomology side uses the cyclic formula of the group cohomology card, and the Weyl centre uses the reordering rule of the Weyl algebra card. In the code, `D` is the table of the dual numbers, not a derivation, and `(x)` in a comment is the tensor sign ⊗.

### Python

```python
# Hochschild cohomology -- the check behind the card.  Nothing imported knows
# the answer.  An algebra is a table tab[i][j] = coordinates of b_i b_j; the bar
# complex, its exact ranks, the periodic resolution and separability are built here.
from itertools import product
from math import comb, factorial, gcd

def rank(vecs, p=0):                     # exact rank: over Q by integer elimination, or mod a prime p
    basis = []
    for v in vecs:
        v = [x % p for x in v] if p else list(v)
        for c, b in basis:
            if v[c]:
                v = [b[c] * x - v[c] * y for x, y in zip(v, b)]
                g = p or gcd(*v) or 1
                v = [x % p for x in v] if p else [x // g for x in v]
        c = next((i for i, x in enumerate(v) if x), None)
        if c is not None:
            basis.append((c, v))
    return len(basis)

def unit(m, k):
    return [int(i == k) for i in range(m)]

def act(tab, e, a):                      # e = sum of b_i (x) b_j acting on a: b_i a b_j
    m, out = len(tab), [0] * len(tab)
    for i, j, k, s, t in product(range(m), repeat=5):
        out[t] += e[m * i + j] * a[k] * tab[i][k][s] * tab[s][j][t]
    return out

def mul(tab, u, w):
    m = len(tab)
    return [sum(u[i] * w[j] * tab[i][j][k] for i in range(m) for j in range(m)) for k in range(m)]

def delta(tab, f, n):                    # the Hochschild coboundary of an n-cochain f
    m, out = len(tab), {}
    for I in product(range(m), repeat=n + 1):
        v = mul(tab, unit(m, I[0]), f[I[1:]])
        for i in range(1, n + 1):
            for c, coef in enumerate(tab[I[i - 1]][I[i]]):
                if coef:
                    v = [a + (-1) ** i * coef * b for a, b in zip(v, f[I[:i - 1] + (c,) + I[i + 1:]])]
        w = mul(tab, f[I[:n]], unit(m, I[n]))
        out[I] = [a + (-1) ** (n + 1) * b for a, b in zip(v, w)]
    return out

flat = lambda f, m, n: [x for t in product(range(m), repeat=n) for x in f[t]]
cochain = lambda m, n, vals: {t: vals.get(t, [0] * m) for t in product(range(m), repeat=n)}

def dmat(tab, n):                        # columns: coboundaries of the unit n-cochains
    m = len(tab)
    return [flat(delta(tab, cochain(m, n, {J: unit(m, k)}), n), m, n + 1)
            for J in product(range(m), repeat=n) for k in range(m)]

def hh(tab, top, p=0):                   # road one: dim HH^n from the bar complex
    m = len(tab)
    r = [rank(dmat(tab, n), p) for n in range(top + 1)]
    return [m ** (n + 1) - r[n] - (r[n - 1] if n else 0) for n in range(top + 1)], r

x2 = lambda t: [[[1, 0], [0, 1]], [[0, 1], [t, 0]]]   # k[x]/(x^2 - t), basis 1, x
D = x2(0)
M2 = [[unit(4, 2 * (r // 2) + s % 2) if r % 2 == s // 2 else [0] * 4 for s in range(4)]
      for r in range(4)]                 # basis E11, E12, E21, E22: E_ij E_kl = [j = k] E_il
ONE2 = [1, 0, 0, 1]

def separable(tab, one, p=0):            # road three: some e in A (x) A with a e = e a, mu(e) = 1?
    m, cols = len(tab), []
    for i, j in product(range(m), repeat=2):
        cols.append([tab[k][i][a] * (b == j) - (a == i) * tab[j][k][b]
                     for k in range(m) for a, b in product(range(m), repeat=2)] + tab[i][j])
    return rank(cols, p) == rank(cols + [[0] * m ** 3 + one], p)

def tmul(e, f):                          # product in D^e = D (x) D, index 2 i + j
    out = [0] * 4
    for (i, j), (k, l) in product(product(range(2), repeat=2), repeat=2):
        if i + k < 2 and j + l < 2:
            out[2 * (i + k) + j + l] += e[2 * i + j] * f[2 * k + l]
    return out

def periodic(p=0):                       # road two: the 2-periodic resolution of D over D^e
    u, v = [0, -1, 1, 0], [0, 1, 1, 0]   # x(x)1 - 1(x)x and x(x)1 + 1(x)x
    Lu, Lv = ([tmul(e, unit(4, b)) for b in range(4)] for e in (u, v))
    mu = lambda e: [sum(e[2 * i + j] * D[i][j][a] for i in range(2) for j in range(2)) for a in range(2)]
    exact = (tmul(u, v) == [0] * 4 and rank(Lu) == rank(Lv) == rank([mu(unit(4, b)) for b in range(4)]) == 2
             and all(mu(c) == [0, 0] for c in Lu))
    ru, rv = (rank([act(D, e, unit(2, k)) for k in range(2)], p) for e in (u, v))  # a -> x a -+ a x
    return exact, [2 - ru] + [(2 - rv) - ru if n % 2 else (2 - ru) - rv for n in range(1, 5)]

def wmul(a, b):                          # Weyl words x^i d^j: d^j x^k = sum t! C(k,t) C(j,t) x^(k-t) d^(j-t)
    (i, j), (k, l) = a, b
    return {(i + k - t, j + l - t): factorial(t) * comb(k, t) * comb(j, t) for t in range(min(j, k) + 1)}

def weyl_centre(N, p=0):                 # words with i, j <= N commuting with x and with d
    keys, cols = list(product(range(N + 2), repeat=2)), []
    for w in product(range(N + 1), repeat=2):
        cols.append([wmul(g, w).get(k, 0) - wmul(w, g).get(k, 0) for g in ((1, 0), (0, 1)) for k in keys])
    return (N + 1) ** 2 - rank(cols, p)

def group(p):                           # H^n(Z/2, k[G]) with s acting by a -> s a s
    T = [act(x2(1), [0, 0, 0, 1], unit(2, k)) for k in range(2)]
    rt = rank([[a - (i == k) for i, a in enumerate(c)] for k, c in enumerate(T)], p)   # t - 1
    rn = rank([[a + (i == k) for i, a in enumerate(c)] for k, c in enumerate(T)], p)   # N = 1 + t
    return [2 - rt] + [(2 - rn) - rt if n % 2 else (2 - rt) - rn for n in range(1, 5)]

dq, rq = hh(D, 4)
d2, r2 = hh(x2(1), 4, 2)
ok, pq = periodic()
ok2, p2 = periodic(2)
print(f"A = Q[x]/(x^2): cochain dimensions {[2 ** (n + 1) for n in range(5)]}; ranks of delta_0..delta_4: {rq}")
print(f"dim HH^0..HH^4, bar resolution: {dq}")
print(f"periodic resolution exact: {'yes' if ok else 'no'}; dim HH^0..HH^4: {pq}")
f1 = cochain(2, 2, {(1, 1): [1, 0]})     # deformation x^2 = t
f2 = cochain(2, 2, {(1, 1): [0, 1]})     # x^2 = t x
g = cochain(2, 1, {(1,): [1, 0]})
B1 = dmat(D, 1)
print(f"f(x, x) = 1: delta f = 0: {'yes' if set(map(tuple, delta(D, f1, 2).values())) == {(0, 0)} else 'no'}; "
      f"a coboundary: {'yes' if rank(B1 + [flat(f1, 2, 2)]) == rank(B1) else 'no'}")
dg = delta(D, g, 1)
print(f"f(x, x) = x: a coboundary: {'yes' if rank(B1 + [flat(f2, 2, 2)]) == rank(B1) else 'no'}; "
      f"g(x) = 1 gives delta g(x, x) = {dg[(1, 1)]}, twice f")
print(f"separable: Q[x]/(x^2): {'yes' if separable(D, [1, 0]) else 'no'}; Q[x]/(x^2 - 1): "
      f"{'yes' if separable(x2(1), [1, 0]) else 'no'}; M_2(Q): {'yes' if separable(M2, ONE2) else 'no'}")
dt, _ = hh(x2(1), 2)
dm, rm = hh(M2, 2)
print(f"Q[x]/(x^2 - 1) = Q[Z/2], dim HH^0..HH^2: {dt}")
print(f"M_2(Q): cochain dimensions {[4 ** (n + 1) for n in range(3)]}; ranks of delta_0..delta_2: {rm}; dim HH^0..HH^2: {dm}")
print(f"M_2(Q): all derivations {16 - rm[1]}, inner derivations {rm[0]}")
print(f"F_2[Z/2] = F_2[y]/(y^2), y = 1 + s: dim HH^0..HH^4, bar: {d2}; periodic: {p2}")
hg, hq = group(2), group(0)
print(f"H^n(Z/2, k[G] by conjugation), cyclic formula, n = 0..4: over F_2 {hg}; over Q {hq}")
wq, w3 = weyl_centre(3), weyl_centre(3, 3)
print(f"Weyl algebra, words x^i d^j with i, j <= 3: centre over Q {wq}, over F_3 {w3}")
assert dq == pq == [2, 1, 1, 1, 1] and ok and ok2          # bar against periodic resolution
assert d2 == p2 == hg == [2] * 5                            # char 2: Hochschild against group cohomology
assert dm == [1, 0, 0] and separable(M2, ONE2) and not separable(D, [1, 0])
assert dt == [2, 0, 0] and hq == [2, 0, 0, 0, 0] and separable(x2(1), [1, 0])         # bar against separability
assert dg[(1, 1)] == [0, 2] and rank(B1 + [flat(f1, 2, 2)]) == rank(B1) + 1
assert wq == 1 and w3 == 4
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
A = Q[x]/(x^2): cochain dimensions [2, 4, 8, 16, 32]; ranks of delta_0..delta_4: [0, 3, 4, 11, 20]
dim HH^0..HH^4, bar resolution: [2, 1, 1, 1, 1]
periodic resolution exact: yes; dim HH^0..HH^4: [2, 1, 1, 1, 1]
f(x, x) = 1: delta f = 0: yes; a coboundary: no
f(x, x) = x: a coboundary: yes; g(x) = 1 gives delta g(x, x) = [0, 2], twice f
separable: Q[x]/(x^2): no; Q[x]/(x^2 - 1): yes; M_2(Q): yes
Q[x]/(x^2 - 1) = Q[Z/2], dim HH^0..HH^2: [2, 0, 0]
M_2(Q): cochain dimensions [4, 16, 64]; ranks of delta_0..delta_2: [3, 13, 51]; dim HH^0..HH^2: [1, 0, 0]
M_2(Q): all derivations 3, inner derivations 3
F_2[Z/2] = F_2[y]/(y^2), y = 1 + s: dim HH^0..HH^4, bar: [2, 2, 2, 2, 2]; periodic: [2, 2, 2, 2, 2]
H^n(Z/2, k[G] by conjugation), cyclic formula, n = 0..4: over F_2 [2, 2, 2, 2, 2]; over Q [2, 0, 0, 0, 0]
Weyl algebra, words x^i d^j with i, j <= 3: centre over Q 1, over F_3 4
ALL CHECKS PASS
```

### Rust

```rust
// Hochschild cohomology -- the check behind the card.  std only.  An algebra is a
// table tab[i][j] = coordinates of b_i b_j; the bar complex, its exact ranks, the
// periodic resolution and separability are built here, as in the Python check.
type Tab = Vec<Vec<Vec<i128>>>;

fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn rank(vecs: &[Vec<i128>], p: i128) -> usize { // over Q by integer elimination, or mod p
    let md = |x: i128| if p > 0 { x.rem_euclid(p) } else { x };
    let mut basis: Vec<(usize, Vec<i128>)> = vec![];
    for v0 in vecs {
        let mut v: Vec<i128> = v0.iter().map(|&x| md(x)).collect();
        for (c, b) in &basis {
            if v[*c] != 0 {
                let (bc, vc) = (b[*c], v[*c]);
                v = v.iter().zip(b).map(|(&x, &y)| md(bc.checked_mul(x).unwrap() - vc.checked_mul(y).unwrap())).collect();
                if p == 0 {
                    let g = v.iter().fold(0, |g, &x| gcd(g, x));
                    if g > 1 { v = v.iter().map(|&x| x / g).collect(); } } } }
        if let Some(c) = v.iter().position(|&x| x != 0) { basis.push((c, v)); } }
    basis.len()
}

fn unit(m: usize, k: usize) -> Vec<i128> { (0..m).map(|i| (i == k) as i128).collect() }
fn act(tab: &Tab, e: &[i128], a: &[i128]) -> Vec<i128> { // e = sum b_i (x) b_j acting: b_i a b_j
    let m = tab.len();
    let mut out = vec![0; m];
    for i in 0..m { for j in 0..m { for k in 0..m { for s in 0..m { for t in 0..m {
        out[t] += e[m * i + j] * a[k] * tab[i][k][s] * tab[s][j][t]; } } } } }
    out
}
fn mul(tab: &Tab, u: &[i128], w: &[i128]) -> Vec<i128> {
    let m = tab.len();
    (0..m).map(|k| (0..m).flat_map(|i| (0..m).map(move |j| (i, j))).map(|(i, j)| u[i] * w[j] * tab[i][j][k]).sum()).collect()
}

fn tuples(m: usize, n: usize) -> Vec<Vec<usize>> { // all n-tuples in the order of itertools.product
    let mut out = vec![vec![]];
    for _ in 0..n { out = out.iter().flat_map(|t| (0..m).map(move |c| { let mut s = t.clone(); s.push(c); s })).collect(); }
    out
}

fn idx(m: usize, t: &[usize]) -> usize { t.iter().fold(0, |a, &c| a * m + c) }
fn delta(tab: &Tab, f: &[i128], n: usize) -> Vec<i128> { // f flat: f(tuple) at m * idx(tuple)
    let m = tab.len();
    let get = |t: &[usize]| f[m * idx(m, t)..m * idx(m, t) + m].to_vec();
    let mut out = vec![];
    for t in tuples(m, n + 1) {
        let mut v = mul(tab, &unit(m, t[0]), &get(&t[1..]));
        for i in 1..=n {
            for c in 0..m {
                let coef = tab[t[i - 1]][t[i]][c];
                if coef != 0 {
                    let mut s = t[..i - 1].to_vec(); s.push(c); s.extend_from_slice(&t[i + 1..]);
                    let sg = if i % 2 == 1 { -1 } else { 1 };
                    v = v.iter().zip(get(&s)).map(|(a, b)| a + sg * coef * b).collect(); } } }
        let w = mul(tab, &get(&t[..n]), &unit(m, t[n]));
        let sg = if (n + 1) % 2 == 1 { -1 } else { 1 };
        out.extend(v.iter().zip(w).map(|(a, b)| a + sg * b));
    }
    out
}

fn dmat(tab: &Tab, n: usize) -> Vec<Vec<i128>> {
    let m = tab.len();
    (0..m.pow(n as u32 + 1)).map(|k| delta(tab, &unit(m.pow(n as u32 + 1), k), n)).collect()
}

fn hh(tab: &Tab, top: usize, p: i128) -> (Vec<i128>, Vec<i128>) {
    let m = tab.len() as i128;
    let r: Vec<i128> = (0..=top).map(|n| rank(&dmat(tab, n), p) as i128).collect();
    ((0..=top).map(|n| m.pow(n as u32 + 1) - r[n] - if n > 0 { r[n - 1] } else { 0 }).collect(), r)
}

fn x2(t: i128) -> Tab { vec![vec![vec![1, 0], vec![0, 1]], vec![vec![0, 1], vec![t, 0]]] }
fn separable(tab: &Tab, one: &[i128], p: i128) -> bool {
    let m = tab.len();
    let mut cols = vec![];
    for i in 0..m { for j in 0..m {
        let mut v = vec![];
        for k in 0..m { for a in 0..m { for b in 0..m {
            v.push(tab[k][i][a] * (b == j) as i128 - (a == i) as i128 * tab[j][k][b]); } } }
        v.extend_from_slice(&tab[i][j]);
        cols.push(v); } }
    let mut rhs = vec![0; m * m * m]; rhs.extend_from_slice(one);
    let r = rank(&cols, p); cols.push(rhs); r == rank(&cols, p)
}

fn tmul(e: &[i128], f: &[i128]) -> Vec<i128> { // product in D^e = D (x) D, index 2 i + j
    let mut out = vec![0; 4];
    for a in 0..4 { for b in 0..4 {
        let (i, j, k, l) = (a / 2, a % 2, b / 2, b % 2);
        if i + k < 2 && j + l < 2 { out[2 * (i + k) + j + l] += e[a] * f[b]; } } }
    out
}

fn periodic(d: &Tab, p: i128) -> (bool, Vec<i128>) {
    let (u, v) = (vec![0, -1, 1, 0], vec![0, 1, 1, 0]);
    let lu: Vec<Vec<i128>> = (0..4).map(|b| tmul(&u, &unit(4, b))).collect();
    let lv: Vec<Vec<i128>> = (0..4).map(|b| tmul(&v, &unit(4, b))).collect();
    let mu = |e: &[i128]| -> Vec<i128> { (0..2).map(|a| (0..4).map(|q| e[q] * d[q / 2][q % 2][a]).sum()).collect() };
    let mus: Vec<Vec<i128>> = (0..4).map(|b| mu(&unit(4, b))).collect();
    let exact = tmul(&u, &v) == vec![0; 4] && rank(&lu, 0) == 2 && rank(&lv, 0) == 2 && rank(&mus, 0) == 2
        && lu.iter().all(|c| mu(c) == vec![0, 0]);
    let ru = rank(&(0..2).map(|k| act(d, &u, &unit(2, k))).collect::<Vec<_>>(), p) as i128;
    let rv = rank(&(0..2).map(|k| act(d, &v, &unit(2, k))).collect::<Vec<_>>(), p) as i128;
    (exact, (0..5).map(|n| if n == 0 { 2 - ru } else if n % 2 == 1 { (2 - rv) - ru } else { (2 - ru) - rv }).collect())
}

fn wmul(a: (i128, i128), b: (i128, i128)) -> Vec<((i128, i128), i128)> { // Weyl words x^i d^j
    let (choose, fact) = (|n: i128, k: i128| (0..k).fold(1, |c, r| c * (n - r) / (r + 1)), |t: i128| (1..=t).product::<i128>());
    (0..=a.1.min(b.0)).map(|t| ((a.0 + b.0 - t, a.1 + b.1 - t), fact(t) * choose(b.0, t) * choose(a.1, t))).collect()
}

fn weyl_centre(n: i128, p: i128) -> i128 {
    let get = |l: &Vec<((i128, i128), i128)>, k: (i128, i128)| l.iter().filter(|e| e.0 == k).map(|e| e.1).sum::<i128>();
    let mut cols = vec![];
    for i in 0..=n { for j in 0..=n {
        let mut v = vec![];
        for g in [(1, 0), (0, 1)] { for a in 0..=n + 1 { for b in 0..=n + 1 {
            v.push(get(&wmul(g, (i, j)), (a, b)) - get(&wmul((i, j), g), (a, b))); } } }
        cols.push(v); } }
    (n + 1) * (n + 1) - rank(&cols, p) as i128
}

fn group(p: i128) -> Vec<i128> { // H^n(Z/2, k[G]) with s acting by a -> s a s
    let t: Vec<Vec<i128>> = (0..2).map(|k| act(&x2(1), &[0, 0, 0, 1], &unit(2, k))).collect();
    let shift = |s: i128| -> Vec<Vec<i128>> { (0..2).map(|k| (0..2).map(|i| t[k][i] + s * (i == k) as i128).collect()).collect() };
    let (rt, rn) = (rank(&shift(-1), p) as i128, rank(&shift(1), p) as i128);
    (0..5).map(|n| if n == 0 { 2 - rt } else if n % 2 == 1 { (2 - rn) - rt } else { (2 - rt) - rn }).collect()
}

fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn main() {
    let d = x2(0);
    let m2: Tab = (0..4).map(|r| (0..4).map(|s| if r % 2 == s / 2 { unit(4, 2 * (r / 2) + s % 2) } else { vec![0; 4] }).collect()).collect();
    let one2 = vec![1, 0, 0, 1];
    let (dq, rq) = hh(&d, 4, 0);
    let (d2, _) = hh(&x2(1), 4, 2);
    let ((ok, pq), (ok2, p2)) = (periodic(&d, 0), periodic(&d, 2));
    println!("A = Q[x]/(x^2): cochain dimensions {:?}; ranks of delta_0..delta_4: {:?}", (1..6).map(|n| 2i128.pow(n)).collect::<Vec<_>>(), rq);
    println!("dim HH^0..HH^4, bar resolution: {:?}", dq);
    println!("periodic resolution exact: {}; dim HH^0..HH^4: {:?}", yn(ok), pq);
    let (mut f1, mut f2, mut g) = (vec![0; 8], vec![0; 8], vec![0; 4]);
    f1[6] = 1; f2[7] = 1; g[2] = 1;      // f(x, x) = 1; f(x, x) = x; g(x) = 1
    let b1 = dmat(&d, 1);
    let with = |f: &Vec<i128>| { let mut c = b1.clone(); c.push(f.clone()); rank(&c, 0) };
    let dg = delta(&d, &g, 1);
    println!("f(x, x) = 1: delta f = 0: {}; a coboundary: {}", yn(delta(&d, &f1, 2).iter().all(|&x| x == 0)), yn(with(&f1) == rank(&b1, 0)));
    println!("f(x, x) = x: a coboundary: {}; g(x) = 1 gives delta g(x, x) = {:?}, twice f", yn(with(&f2) == rank(&b1, 0)), &dg[6..8]);
    println!("separable: Q[x]/(x^2): {}; Q[x]/(x^2 - 1): {}; M_2(Q): {}", yn(separable(&d, &[1, 0], 0)),
             yn(separable(&x2(1), &[1, 0], 0)), yn(separable(&m2, &one2, 0)));
    let (dt, _) = hh(&x2(1), 2, 0);
    let (dm, rm) = hh(&m2, 2, 0);
    println!("Q[x]/(x^2 - 1) = Q[Z/2], dim HH^0..HH^2: {:?}", dt);
    println!("M_2(Q): cochain dimensions {:?}; ranks of delta_0..delta_2: {:?}; dim HH^0..HH^2: {:?}", [4, 16, 64], rm, dm);
    println!("M_2(Q): all derivations {}, inner derivations {}", 16 - rm[1], rm[0]);
    println!("F_2[Z/2] = F_2[y]/(y^2), y = 1 + s: dim HH^0..HH^4, bar: {:?}; periodic: {:?}", d2, p2);
    let (hg, hq) = (group(2), group(0));
    println!("H^n(Z/2, k[G] by conjugation), cyclic formula, n = 0..4: over F_2 {:?}; over Q {:?}", hg, hq);
    let (wq, w3) = (weyl_centre(3, 0), weyl_centre(3, 3));
    println!("Weyl algebra, words x^i d^j with i, j <= 3: centre over Q {}, over F_3 {}", wq, w3);
    assert!(dq == pq && pq == vec![2, 1, 1, 1, 1] && ok && ok2);
    assert!(d2 == p2 && p2 == hg && hg == vec![2; 5]);
    assert!(dm == vec![1, 0, 0] && separable(&m2, &one2, 0) && !separable(&d, &[1, 0], 0));
    assert!(dt == vec![2, 0, 0] && hq == vec![2, 0, 0, 0, 0] && separable(&x2(1), &[1, 0], 0));
    assert!(dg[6..8] == [0, 2] && with(&f1) == rank(&b1, 0) + 1);
    assert!(wq == 1 && w3 == 4);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
A = Q[x]/(x^2): cochain dimensions [2, 4, 8, 16, 32]; ranks of delta_0..delta_4: [0, 3, 4, 11, 20]
dim HH^0..HH^4, bar resolution: [2, 1, 1, 1, 1]
periodic resolution exact: yes; dim HH^0..HH^4: [2, 1, 1, 1, 1]
f(x, x) = 1: delta f = 0: yes; a coboundary: no
f(x, x) = x: a coboundary: yes; g(x) = 1 gives delta g(x, x) = [0, 2], twice f
separable: Q[x]/(x^2): no; Q[x]/(x^2 - 1): yes; M_2(Q): yes
Q[x]/(x^2 - 1) = Q[Z/2], dim HH^0..HH^2: [2, 0, 0]
M_2(Q): cochain dimensions [4, 16, 64]; ranks of delta_0..delta_2: [3, 13, 51]; dim HH^0..HH^2: [1, 0, 0]
M_2(Q): all derivations 3, inner derivations 3
F_2[Z/2] = F_2[y]/(y^2), y = 1 + s: dim HH^0..HH^4, bar: [2, 2, 2, 2, 2]; periodic: [2, 2, 2, 2, 2]
H^n(Z/2, k[G] by conjugation), cyclic formula, n = 0..4: over F_2 [2, 2, 2, 2, 2]; over Q [2, 0, 0, 0, 0]
Weyl algebra, words x^i d^j with i, j <= 3: centre over Q 1, over F_3 4
ALL CHECKS PASS
```

### Lean

Lean proves the degree 1 answers for matrix rings and the dual numbers, and that the dual numbers are not separable.

- Take any field k, any size n, and any bimodule M over $`M_n(k)`$. Then every derivation into M is inner, so $`HH^1(M_n(k), M) = 0`$.
- Take the dual numbers over any field where 2 ≠ 0. Then their derivations form a space of dimension 1, spanned by $`x \mapsto x`$.
- Take the dual numbers over any field. Then no e in $`A \otimes A`$ has $`\mu(e) = 1`$ and $`a\,e = e\,a`$ for every a, so no separability idempotent exists.
- Take the ranks the code prints. Then the subtractions give 2, 1, 1, 1, 1 for the dual numbers, and 1, 0, 0 for $`M_2(\mathbb{Q})`$.

The ranks, the short resolution, degrees 2 and up, group algebras and the Weyl centre are left to the Python and Rust checks.

```lean
-- Hochschild cohomology: every derivation of a matrix ring into any bimodule is inner, the derivations of the dual numbers form a 1-dimensional space when 2 is not 0, and the dual numbers have no separability idempotent.
import Mathlib.Algebra.DualNumber
import Mathlib.Data.Matrix.Basis
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.TensorProduct.Maps
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

open DualNumber TensorProduct

/-- The derivation `x ↦ snd x • ε` of the dual numbers. -/
def dualNumberDer (k : Type*) [Field k] : Derivation k k[ε] k[ε] where
  toFun x := TrivSqZeroExt.inr x.snd
  map_add' x y := by ext <;> simp
  map_smul' c x := by ext <;> simp
  map_one_eq_zero' := by ext <;> simp
  leibniz' x y := by
    ext
    · simp
    · simp [mul_comm]

#print axioms dualNumberDer

/-- `HH^1(M_n(k), M) = 0` for every bimodule `M`: over a field `k`, every `k`-linear
derivation `D` of the matrix ring `M_n(k)` into a two-sided module `M` (left action by
matrices, right action through the opposite ring, the two actions commuting and both
compatible with `k`) is inner, that is `D X = X m - m X` for one fixed `m` in `M`. -/
theorem matrix_derivation_is_inner (k : Type*) [Field k] (n : Type*) [Fintype n]
    [DecidableEq n] (M : Type*) [AddCommGroup M] [Module k M]
    [Module (Matrix n n k) M] [Module (Matrix n n k)ᵐᵒᵖ M]
    [SMulCommClass (Matrix n n k) (Matrix n n k)ᵐᵒᵖ M]
    [IsScalarTower k (Matrix n n k) M] [IsScalarTower k (Matrix n n k)ᵐᵒᵖ M]
    (D : Matrix n n k →ₗ[k] M)
    (hD : ∀ X Y : Matrix n n k, D (X * Y) = X • D Y + MulOpposite.op Y • D X) :
    ∃ m : M, ∀ X : Matrix n n k, D X = X • m - MulOpposite.op X • m := by
  rcases isEmpty_or_nonempty n with hn | ⟨⟨i0⟩⟩
  · have : Subsingleton M := ⟨fun x y => by
      rw [← one_smul (Matrix n n k) x, ← one_smul (Matrix n n k) y,
        Subsingleton.elim (1 : Matrix n n k) 0, zero_smul, zero_smul]⟩
    exact ⟨0, fun X => Subsingleton.elim _ _⟩
  set E : n → n → Matrix n n k := fun i j => Matrix.single i j (1 : k) with hE
  have hEE : ∀ i j p q, E i j * E p q = if j = p then E i q else 0 := by
    intro i j p q
    split_ifs with h
    · subst h; simp [hE]
    · simp [hE, h]
  have hsum : ∑ j, E j i0 * E i0 j = 1 := by
    simp only [hEE, ite_true]
    simp [hE, Matrix.sum_single_one]
  refine ⟨∑ j, E j i0 • D (E i0 j), ?_⟩
  have hbasis : ∀ p q, D (E p q) = E p q • (∑ j, E j i0 • D (E i0 j)) -
      MulOpposite.op (E p q) • (∑ j, E j i0 • D (E i0 j)) := by
    intro p q
    have hL : E p q • (∑ j, E j i0 • D (E i0 j)) = E p i0 • D (E i0 q) := by
      simp only [Finset.smul_sum, smul_smul, hEE, ite_smul, zero_smul, Finset.sum_ite_eq,
        Finset.mem_univ, ite_true]
    have hR : MulOpposite.op (E p q) • (∑ j, E j i0 • D (E i0 j)) =
        E p i0 • D (E i0 q) - D (E p q) := by
      have h1 : ∀ j, MulOpposite.op (E p q) • D (E i0 j) =
          D (E i0 j * E p q) - E i0 j • D (E p q) := fun j => by
        rw [hD]; abel
      simp only [Finset.smul_sum]
      have h2 : ∀ j, MulOpposite.op (E p q) • E j i0 • D (E i0 j) =
          E j i0 • D (E i0 j * E p q) - (E j i0 * E i0 j) • D (E p q) := fun j => by
        rw [← smul_comm (E j i0) (MulOpposite.op (E p q)) (D (E i0 j)), h1, smul_sub, mul_smul]
      rw [Finset.sum_congr rfl (fun j _ => h2 j), Finset.sum_sub_distrib, ← Finset.sum_smul, hsum,
        one_smul]
      simp only [hEE]
      simp only [apply_ite D, map_zero, smul_ite, smul_zero, Finset.sum_ite_eq',
        Finset.mem_univ, ite_true]
    rw [hL, hR]; abel
  intro X
  induction X using Matrix.induction_on' with
  | h_zero => simp
  | h_add X Y hX hY =>
    rw [map_add, hX, hY, add_smul, MulOpposite.op_add, add_smul]; abel
  | h_std_basis p q c =>
    have hc : Matrix.single p q c = c • E p q := by simp [hE, Matrix.smul_single]
    rw [hc, map_smul, hbasis, MulOpposite.op_smul, smul_assoc, smul_assoc, smul_sub]

/-- `HH^1` of the dual numbers `k[x]/(x^2)` is 1-dimensional: when `2 ≠ 0` in the field
`k`, the `k`-derivations of `k[ε]` into itself form a space of dimension 1 (each is
`x ↦ b x`, and the inner derivations are 0 because `k[ε]` is commutative). -/
theorem finrank_derivation_dualNumber (k : Type*) [Field k] (h2 : (2 : k) ≠ 0) :
    Module.finrank k (Derivation k k[ε] k[ε]) = 1 := by
  have hne : dualNumberDer k ≠ 0 := by
    intro h
    have := congrArg (fun D : Derivation k k[ε] k[ε] => (D ε).snd) h
    simp [dualNumberDer] at this
  refine (finrank_eq_one_iff_of_ne_zero' (dualNumberDer k) hne).mpr ?_
  intro D
  have hsq : D (ε * ε) = 0 := by rw [eps_mul_eps, map_zero]
  rw [Derivation.leibniz] at hsq
  have hfst : (D ε).fst = 0 := by
    have := congrArg TrivSqZeroExt.snd hsq
    simp only [TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_zero, smul_eq_mul, snd_mul, fst_eps,
      snd_eps, zero_mul, one_mul, zero_add] at this
    have h2' : (2 : k) * (D ε).fst = 0 := by rw [two_mul]; exact this
    exact (mul_eq_zero.mp h2').resolve_left h2
  refine ⟨(D ε).snd, ?_⟩
  refine Derivation.ext fun x => ?_
  have hx : x = TrivSqZeroExt.inl x.fst + x.snd • ε := by
    ext <;> simp
  have hD : D x = x.snd • D ε := by
    conv_lhs => rw [hx]
    rw [map_add, Derivation.map_smul]
    have : (TrivSqZeroExt.inl x.fst : k[ε]) = algebraMap k k[ε] x.fst := rfl
    rw [this, Derivation.map_algebraMap, zero_add]
  rw [hD]
  ext
  · simp [dualNumberDer, hfst]
  · simp [dualNumberDer, mul_comm]

/-- The dual numbers are not separable: there is no element `e` of `k[ε] ⊗ k[ε]` with
`μ(e) = 1` and `a e = e a` for every `a`, so `k[ε]` is not projective over its
enveloping algebra. -/
theorem dualNumber_no_separability_idempotent (k : Type*) [Field k] :
    ¬ ∃ e : k[ε] ⊗[k] k[ε], Algebra.TensorProduct.lmul' k e = 1 ∧
      ∀ a : k[ε], (a ⊗ₜ[k] (1 : k[ε])) * e = e * ((1 : k[ε]) ⊗ₜ[k] a) := by
  rintro ⟨e, h1, hc⟩
  let ψ : k[ε] ⊗[k] k[ε] →ₗ[k] k := TensorProduct.lift
    (LinearMap.mk₂ k (fun x y : k[ε] => x.snd * y.fst)
      (fun _ _ _ => by simp [add_mul]) (fun _ _ _ => by simp [mul_assoc])
      (fun _ _ _ => by simp [mul_add]) (fun _ _ _ => by simp [mul_left_comm]))
  have key : ∀ e : k[ε] ⊗[k] k[ε], ψ ((ε ⊗ₜ[k] (1 : k[ε])) * e) =
      (Algebra.TensorProduct.lmul' k e).fst ∧ ψ (e * ((1 : k[ε]) ⊗ₜ[k] ε)) = 0 := by
    intro e
    induction e using TensorProduct.inductionOn with
    | tmul x y => simp [ψ]
    | add x y hx hy => simp [mul_add, add_mul, hx.1, hy.1, hx.2, hy.2]
  have := (key e).1
  rw [hc, (key e).2, h1] at this
  simp at this

-- The bar complex of Q[x]/(x^2): cochain dimensions 2^(n+1) for n = 0 to 4.
example : (List.range 5).map (fun n => 2 ^ (n + 1)) = [2, 4, 8, 16, 32] := by decide

-- dim HH^n = dim C^n - r_n - r_(n-1) with ranks 0, 3, 4, 11, 20 gives 2, 1, 1, 1, 1.
example : ((2 : ℤ) - 0, (4 : ℤ) - 3 - 0, (8 : ℤ) - 4 - 3, (16 : ℤ) - 11 - 4, (32 : ℤ) - 20 - 11)
    = (2, 1, 1, 1, 1) := by norm_num

-- M_2(Q): dimensions 4, 16, 64 and ranks 3, 13, 51 give HH^0..HH^2 = 1, 0, 0.
example : ((4 : ℤ) - 3, (16 : ℤ) - 13 - 3, (64 : ℤ) - 51 - 13) = (1, 0, 0) := by norm_num

-- M_2(Q): 16 - 13 = 3 derivations, and 4 - 1 = 3 inner ones (4 choices of P less the scalars).
example : (16 : ℤ) - 13 = 3 ∧ (4 : ℤ) - 1 = 3 := by norm_num

#print axioms matrix_derivation_is_inner
#print axioms finrank_derivation_dualNumber
#print axioms dualNumber_no_separability_idempotent
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'dualNumberDer' depends on axioms: [propext, Quot.sound]
'matrix_derivation_is_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
'finrank_derivation_dualNumber' depends on axioms: [propext, Classical.choice, Quot.sound]
'dualNumber_no_separability_idempotent' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: what happens to the dual numbers if $`x^2 = -1`$?** Change `D = x2(0)` to `D = x2(-1)`. The algebra becomes the field $`\mathbb{Q}(i)`$, which is separable. The bar complex prints 2, 0, 0, 0, 0, and the first assert stops the run.
> - **Guess first: is $`M_2(\mathbb{Q})`$ rigid in degree 3 as well?** Change `hh(M2, 2)` to `hh(M2, 3)`. It prints 1, 0, 0, 0, as Step 5 promises, and the assert expecting three entries stops the run.
> - **Guess first: does characteristic 3 change the dual numbers?** Change `hh(D, 4)` to `hh(D, 4, 3)`. The answer stays 2, 1, 1, 1, 1, because 2 is invertible mod 3.
> - **Guess first: how big is the Weyl centre over $`\mathbb{F}_5`$?** Change `weyl_centre(3, 3)` to `weyl_centre(3, 5)`. Only 1: the central words $`x^5`$ and $`d^5`$ lie outside the box, and the last assert stops the run. With `weyl_centre(5, 5)` the count is 4.

---

## The usual mistake

> [!warning]
> **Computing Ext over $`A`$ instead of over $`A^e`$.** $`A`$ is free over itself, so $`\mathrm{Ext}^n_A(A, M)`$ is zero above degree 0 for every algebra. That answer forgets that the outer derivation and the bend of the dual numbers use both sides at once. The left and right actions must be tracked together, which is what $`A^e`$ does.
>
> Smaller traps:
> - **Forgetting the opposite ring.** With the plain product on $`A \otimes A`$, the pair $`(a \otimes b)(a' \otimes b')`$ would act as $`a a'\, m\, b b'`$, but acting twice gives $`a a'\, m\, b' b`$. For $`M_2(\mathbb{Q})`$ the two differ, so the rule is not a module action.
> - **Reading $`HH^2`$ as "all bends".** The bend $`x^2 = tx`$ of the dual numbers is a coboundary: $`g(x) = 1`$ gives $`(\delta g)(x, x) = 2x`$, twice the bend, so $`g(x) = 1/2`$ gives it exactly.
> - **Expecting $`HH^0`$ to be the whole algebra.** It is the centre: for $`M_2(\mathbb{Q})`$, 1 dimension out of 4.
> - **Trusting the answer in characteristic 2.** Over $`\mathbb{F}_2`$ the dual numbers give 2 in every degree, and $`\mathbb{F}_2[\mathbb{Z}/2]`$ is not separable.

---

## Where you meet it in real life

- **Deformation quantisation.** Classical mechanics multiplies observables commutatively. Quantum mechanics bends that product, as the Weyl algebra bends $`\mathbb{Q}[x, y]`$ by $`yx - xy = \hbar`$. $`HH^2`$ lists the possible first bends and $`HH^3`$ the obstructions to continuing.
- **Rigidity of matrix algebras.** Every finite-dimensional semisimple algebra over $`\mathbb{Q}`$ or $`\mathbb{C}`$ is separable, so it cannot be deformed. A small change to the structure constants of $`M_n(\mathbb{C})`$ that keeps the product associative gives an algebra isomorphic to $`M_n(\mathbb{C})`$ again.
- **Automatic differentiation.** The dual numbers carry first derivatives. $`HH^2 = \mathbb{Q}`$ says the only real way to perturb their rule is $`x^2 = t`$. For a nonzero rational $`t`$ that gives $`\mathbb{Q} \times \mathbb{Q}`$ (t a square) or the field $`\mathbb{Q}(\sqrt{t})`$: no element squares to 0, so the perturbed numbers no longer carry derivatives.
- **Representation theory.** The finite-dimensional algebras of [Bound quiver algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md) have their deformations listed by $`HH^2`$. Hochschild cohomology is also an invariant of derived equivalence, the topic of [Tilting in outline](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/06-tilting-modules-and-derived-equivalences-in-outline.md).

> **Say it back**
> A two-sided module over an algebra A is a one-sided module over A tensor A^op, and Hochschild cohomology is Ext over that ring from A to the module. The bar resolution turns it into cochains: linear maps of n arguments, with a coboundary that merges neighbours. With coefficients in A, degree 0 is the centre, degree 1 is the derivations modulo the commutators, and degree 2 is the ways to bend the multiplication to first order. Separable algebras, such as matrix rings, have nothing above degree 0 and cannot be bent. The dual numbers have one class in every degree above 0, and the class in degree 2 is the bend x^2 = t.

---

## What this builds on

- [Global dimension](08-global-dimension-of-rings.md): the largest projective dimension of any module, meaning how long its shortest projective resolution must be; the Hochschild dimension of Step 7 bounds it.
- [Modules over a noncommutative ring](../12-Noncommutative%20Rings/01-bimodules-and-tensor-products-over-noncommutative-rings.md): bimodules, opposite rings and tensor products over a ring, the raw materials of $`A^e`$.
- [Group cohomology](../10-Derived%20Functors%20and%20Derived%20Categories/11-group-cohomology-and-the-bar-resolution.md): the bar resolution for a group, which Step 1 copies for an algebra, and the target of Step 6.
- [Yoneda Ext](../10-Derived%20Functors%20and%20Derived%20Categories/07-yoneda-ext-and-the-yoneda-product.md): Ext as long exact sequences, and the ring $`\mathrm{Ext}^*`$ of the dual numbers over $`\mathbb{F}_2`$, met there from the other side.
- [The Weyl algebra](02-weyl-algebras-and-differential-operators.md): the house example, its reordering rule used in the code, and its trivial centre.
- [Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md): products of matrix rings, which Step 5 shows are separable over $`\mathbb{Q}`$.
- [Skew group rings and crossed products](03-skew-group-rings-and-crossed-products.md): rings built from a group action, which are standard test cases for deformations.

## Where this goes next

- [Quaternion algebras over Q](10-quaternion-algebras-over-the-rationals.md): central simple algebras of dimension 4, separable, so rigid by Step 5.
- [Orders in quaternion algebras](11-quaternion-orders-and-the-hurwitz-integers.md): the integer versions; maximal orders are separable over the integers localised at every prime except the few where the algebra ramifies.
- [Bound quiver algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): finite-dimensional algebras by generators and relations, whose deformations $`HH^2`$ organises.
- Deformation quantisation (planned): Kontsevich's theorem that every Poisson bracket on a smooth space comes from a deformation, built on the HKR theorem of Step 7.
- [The quantum group U_q(sl_2)](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/11-quantum-group-uq-sl2.md): the algebra $`U_q(\mathfrak{sl}_2)`$, a deformation of the enveloping algebra of $`\mathfrak{sl}_2`$ in a parameter $`q`$.

The question this card leaves open: $`HH^2 = 0`$ makes an algebra rigid, and separable algebras have it; which algebras that are not separable still have $`HH^2 = 0`$, and what do they look like?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Hochschild, G. "On the Cohomology Groups of an Associative Algebra." *Annals of Mathematics* 46, no. 1 (1945): 58–67. [doi:10.2307/1969145](https://doi.org/10.2307/1969145). The definition, the cochain formula and the vanishing for separable algebras.
- Gerstenhaber, Murray. "On the Deformation of Rings and Algebras." *Annals of Mathematics* 79, no. 1 (1964): 59–103. [doi:10.2307/1970484](https://doi.org/10.2307/1970484). $`HH^2`$ as first-order deformations, $`HH^3`$ as obstructions, and the bracket.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge Studies in Advanced Mathematics 38, Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 9: the bar resolution, separable algebras, the Wedderburn principal theorem, group algebras and the HKR theorem.
- Witherspoon, Sarah J. *Hochschild Cohomology for Algebras*. Graduate Studies in Mathematics 204, American Mathematical Society, 2019. [doi:10.1090/gsm/204](https://doi.org/10.1090/gsm/204). The low degrees, short resolutions for truncated polynomial rings, the Gerstenhaber bracket and deformations.
- Sridharan, R. "Filtered Algebras and Representations of Lie Algebras." *Transactions of the American Mathematical Society* 100, no. 3 (1961): 530–550. [doi:10.1090/S0002-9947-1961-0130900-1](https://doi.org/10.1090/S0002-9947-1961-0130900-1). The Hochschild cohomology of the Weyl algebra: the centre in degree 0 and nothing above.
