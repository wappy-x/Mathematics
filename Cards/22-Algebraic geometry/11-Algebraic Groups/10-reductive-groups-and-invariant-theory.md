# Reductive groups and invariant theory: in characteristic 0 every representation of a reductive group splits, so its invariant rings are finitely generated and its closed orbits are told apart by invariants

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Reductive groups and invariant theory

---

## General Overview

A steel rod is 2 m long and weighs 3 kg per metre. Write it as the point $`(x, y) = (2, 3)`$. Change the length unit to centimetres and the rod becomes $`(200,\ 3/100)`$: one number grows 100 times, the other shrinks 100 times. Its mass, $`xy = 6`$ kg, does not change.

A change of units is the nonzero number $`t`$ acting by $`t \cdot (x, y) = (tx,\ y/t)`$. That is the multiplicative group $`\mathrm{G}_m`$ (the nonzero numbers under multiplication) acting on the plane. A polynomial that gives the same answer in every unit is an **invariant**. For this action the invariants are exactly the polynomials in $`xy`$.

This card proves three facts for a whole class of groups:

- **There is a projection onto the invariant part.** Keep only the terms of a polynomial that no unit change moves. The polynomial $`x^2y^2 + x^3 + y`$ goes to $`x^2y^2`$.
- **Finitely many invariants generate all of them.** Here one is enough: $`xy`$.
- **Invariants tell the closed orbits apart.** The hyperbolas $`xy = c`$ with $`c \ne 0`$ are separated by the value of $`xy`$. A rod of zero density, $`(2, 0)`$, is different: shrinking $`t`$ slides it into the origin, and no invariant can tell it from the origin.

The groups for which all three hold are the **reductive** groups in characteristic 0: tori, $`\mathrm{GL}_n`$, $`\mathrm{SL}_n`$, and their relatives. The field is $`\mathbb{C}`$ unless a line names another one.

**Over a field of characteristic 0 every representation of a reductive group splits into irreducible pieces, so a projection onto the invariants exists; with it the invariant ring of an affine variety is finitely generated, disjoint closed invariant sets are separated by an invariant, and the quotient has exactly one point for each closed orbit.**

**What kind of fact this is:** theorems. Proved in Why it works: the splitting for $`\mathrm{G}_m`$, the projection's properties, Hilbert's finiteness theorem, separation, one point per closed orbit, and the $`\mathrm{SL}_2`$ invariants of binary quadratics. Stated with sources: Weyl's unitary trick (reductive groups in characteristic 0 have representations that split), the Hilbert–Mumford criterion, Nagata's counterexample and Haboush's theorem.

### The picture: from splitting to the quotient

```mermaid
flowchart LR
    S["Every representation splits<br/>(linearly reductive)"] --> R["Reynolds operator R:<br/>projection onto invariants"]
    R --> H["Hilbert: finitely many<br/>invariants generate"]
    R --> P["Disjoint closed invariant sets<br/>get different invariant values"]
    H --> Q["Quotient X//G<br/>is an affine variety"]
    P --> Q
    Q --> C["One point per closed orbit;<br/>the Hilbert–Mumford test finds the nullcone"]
```

Each arrow is one step of Why it works.

---

## The formula

Notation from earlier cards: the field is $`k`$. An affine variety $`X`$ has coordinate ring $`k[X]`$, its polynomial functions ([Affine varieties](../02-Affine%20and%20Projective%20Varieties/01-affine-varieties-and-coordinate-rings.md)). A **representation** of $`G`$ is a finite-dimensional space $`V`$ on which each member of $`G`$ acts by an invertible matrix, with entries polynomial in the group's coordinates ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)). A **kept subspace** is one that every member sends into itself. $`k[X]^G`$ is the ring of invariants, and $`X /\!\!/ G`$ is the quotient whose functions are those invariants ([Quotients by group actions](../06-Schemes%20and%20Modern%20Language/14-geometric-invariant-theory-in-outline.md)).

This card introduces two words, in plain terms first:

- $`G`$ is **linearly reductive** when every kept subspace of every representation has a kept complement. Then every representation is a direct sum of irreducible pieces (pieces with no smaller kept subspace).
- $`G`$ is **reductive** when it has no connected normal subgroup made of unipotent matrices (whose only eigenvalue is 1), such as `[[1, t], [0, 1]]`, other than the identity ([Root data](09-root-data-and-reductive-groups.md)).

In a representation, let $`V^G`$ be the invariant vectors and $`V_+`$ the sum of all irreducible kept subspaces on which $`G`$ acts nontrivially. The **Reynolds operator** is the projection onto the invariants:

```math
V = V^G \oplus V_+, \qquad R : V \to V^G \ \text{ keeps the } V^G \text{ part and drops the } V_+ \text{ part}
```

**Read it aloud:** every vector splits into an invariant part and a part made of moving pieces; the Reynolds operator keeps the invariant part.

For $`\mathrm{G}_m`$ on the plane, the monomial $`x^a y^b`$ becomes $`t^{a-b} x^a y^b`$. Its **weight** is $`a - b`$. The invariant part is the weight-0 part:

```math
R\Big(\sum_{a,b} c_{ab}\, x^a y^b\Big) = \sum_{a} c_{aa}\, x^a y^a, \qquad R(x^2y^2 + x^3 + y) = x^2y^2
```

**Read it aloud:** the Reynolds operator of the unit change keeps the terms where the powers of x and y are equal and drops the rest.

The theorems the operator yields, for a linearly reductive group $`G`$ acting on an affine variety $`X`$:

```math
k[X]^G = k[f_1, \dots, f_s], \qquad Z_1 \cap Z_2 = \varnothing \ \Rightarrow\ \exists\, f \in k[X]^G:\ f|_{Z_1} = 0,\ f|_{Z_2} = 1
```

**Read it aloud:** finitely many invariants generate all invariants; and if two closed sets kept by the group do not meet, some invariant is 0 on the first and 1 on the second.

Hence the points of $`X /\!\!/ G`$ match the closed orbits one to one. A **cocharacter** $`\lambda`$ is a homomorphism from $`\mathrm{G}_m`$ into $`G`$ ([Tori](06-tori-characters-and-cocharacters.md)). The Hilbert–Mumford criterion, for $`G`$ reductive acting on a representation $`V`$:

```math
0 \in \overline{G \cdot v} \iff \lim_{t \to 0} \lambda(t) \cdot v = 0 \ \text{ for some cocharacter } \lambda
```

**Read it aloud:** the origin lies in the closure of a vector's orbit exactly when some one-parameter subgroup of the group pushes the vector into the origin.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field | $`\mathbb{C}`$; counts over $`\mathbb{F}_7`$ and $`\mathbb{F}_3`$ | characteristic $`p`$ breaks the splitting for $`\mathrm{SL}_2`$, not for tori |
| $`G`$, $`t`$, $`\rho(t)`$ | the group, a member, the matrix it acts by | $`\mathrm{G}_m`$, $`t = 100`$ for metres to centimetres | — |
| $`X`$, $`k[X]`$ | the variety acted on, its polynomial functions | the plane; polynomials in $`x, y`$ | — |
| $`V`$, $`V^G`$, $`V_+`$ | a representation, its invariant vectors, its moving part | polynomials; weight 0; weights other than 0 | — |
| $`a - b`$; $`V_n`$, $`A_n`$ | the weight of $`x^a y^b`$; the weight-$`n`$ space and the projection onto it | 0, 3, −1 for the three terms of $`f`$ | — |
| $`R`$; $`f`$ | Reynolds operator, projection onto invariants; a test polynomial | $`R(f) = x^2y^2`$; $`R(f)(2, 3) = 36`$ | — |
| $`k[X]^G`$; $`f_1, \dots, f_s`$; $`J`$ | the ring of invariants; its generators; the ideal of positive-degree invariants | $`k[xy]`$; for $`\mathrm{SL}_2`$, $`k[b^2 - 4ac]`$ | a bigger group leaves fewer |
| $`X /\!\!/ G`$, $`\pi`$, $`\mathfrak{m}`$ | the quotient, the map onto it, a point of it as a maximal ideal | the line with coordinate $`xy`$ | — |
| $`Z_1`$, $`Z_2`$; $`I(Z)`$ | disjoint closed sets the group keeps; the functions vanishing on $`Z`$ | $`xy = 1`$ and $`xy = 4`$ | — |
| $`\lambda`$; $`K`$, $`\zeta`$ | a cocharacter, a copy of $`\mathrm{G}_m`$ in $`G`$; a compact subgroup, a member of it | $`t \mapsto \mathrm{diag}(t, 1/t)`$; the unit circle, an 8th root of unity | — |
| $`a, b, c`$; $`q`$; $`\delta = b^2 - 4ac`$ | coefficients of the form $`q = ax^2 + bxy + cy^2`$; its discriminant | 1, 5, 6; discriminant 1 | 0 means a double root |
| $`\mathrm{G}_a`$; $`U`$, $`L`$ | the line under addition, as `[[1, t], [0, 1]]`; the upper and lower shears of $`\mathrm{SL}_2`$ | the shear $`(x, y) \mapsto (x + ty,\ y)`$; $`x \mapsto x + y`$, $`y \mapsto x + y`$ | not reductive |

### When it holds

- **The representations must split.** $`\mathrm{G}_a`$ acting by `[[1, t], [0, 1]]` keeps the line through $`(1, 0)`$ and no other: over $`\mathbb{F}_7`$, 1 of the 8 lines through the origin is kept. With no kept complement there is no Reynolds operator, and the invariant $`y`$ lumps 7 closed orbits into one point.
- **For $`\mathrm{SL}_2`$ the characteristic must be 0; tori split in every characteristic (Step 1).** In characteristic 2, $`\mathrm{SL}_2`$ keeps the span of $`x^2`$ and $`y^2`$ among binary quadratics, since $`(\alpha x + \beta y)^2 = \alpha^2 x^2 + \beta^2 y^2`$ there, and that span has no kept complement. Haboush proved in 1975 that reductive groups still satisfy a weaker property, geometric reductivity, which Nagata had shown is enough for finite generation.
- **Points are closed orbits, not orbits.** Over $`\mathbb{F}_7`$ the plane has 9 orbits of $`\mathrm{G}_m`$ and $`xy`$ takes 7 values. The two punctured axes are glued to the origin.
- **The space must be affine.** On a projective space the invariant functions are constants. The projective quotient uses semi-invariants instead ([Quotients by group actions](../06-Schemes%20and%20Modern%20Language/14-geometric-invariant-theory-in-outline.md)).
- **Without reductivity, finite generation can fail.** Nagata in 1959 answered Hilbert's fourteenth problem with a non-reductive group, built from copies of $`\mathrm{G}_a`$, whose invariant ring on a vector space is not finitely generated.

---

## Why it works

### Step 0: a projection that commutes with invariants is all Hilbert's argument needs

For a finite group, averaging over the group carries Hilbert's proof ([Invariants of a finite group](../01-Polynomial%20Systems/10-invariant-theory-and-molien-series.md)). The proof uses two facts only: the average is a projection onto the invariants, and invariant factors pass through it. An infinite group cannot be averaged term by term. But when every representation splits, the split itself is the projection.

### Step 1: every representation of $`\mathrm{G}_m`$ splits into weights

A representation of $`\mathrm{G}_m`$ has matrix entries that are polynomials in $`t`$ and $`1/t`$. Group the matrix by powers of $`t`$; [Tori](06-tori-characters-and-cocharacters.md), Step 3, proves the coefficients are projections:

```math
\rho(t) = \sum_{n} A_n\, t^n, \qquad A_m A_n = \begin{cases} A_n & m = n \\ 0 & m \ne n \end{cases}, \qquad \sum_n A_n = I
```

**Read it aloud:** the representation is a finite sum of fixed matrices times powers of t; each fixed matrix is a projection, two different ones multiply to zero, and together they add up to the identity.

So the space is a direct sum of **weight spaces** $`V_n`$, the images of the $`A_n`$, and $`t`$ acts on $`V_n`$ as multiplication by $`t^n`$. Any line inside a weight space is kept. A kept subspace is the sum of its parts in each weight space, so a complement can be chosen weight space by weight space. The Reynolds operator is $`A_0`$.

<details>
<summary>Detailed proof: kept subspaces respect weights</summary>

For a kept subspace $`W`$, let the weights run from $`-N`$ to $`D - N`$, so $`t^N \rho(t)`$ has only the powers $`t^0, \dots, t^D`$. Pick $`D + 1`$ distinct nonzero numbers $`t_0, \dots, t_D`$. Their Vandermonde matrix of powers $`t_j^m`$, $`0 \le m \le D`$, is invertible, so each $`A_n`$ is a combination of $`\rho(t_0), \dots, \rho(t_D)`$. Each of those keeps $`W`$, so each $`A_n`$ does. Hence $`W`$ is the sum of the pieces $`A_n W = W \cap V_n`$.

The same proof works for a torus, a product of copies of $`\mathrm{G}_m`$, with one power of each coordinate.

</details>

On the rod, the polynomial $`f = x^2y^2 + x^3 + y`$ has terms of weights 0, 3 and −1. Only the first survives: $`R(f) = x^2y^2`$. At the rod $`(2, 3)`$, $`f = 47`$ and $`R(f) = 36`$, the square of the mass 6.

### Step 2: Weyl's unitary trick (stated)

Over $`\mathbb{C}`$ the splitting comes from a compact subgroup $`K`$: the unit circle $`|t| = 1`$ in $`\mathrm{G}_m`$, or $`\mathrm{SU}(2)`$ in $`\mathrm{SL}_2`$. For a connected reductive group:

1. Averaging any inner product over $`K`$ gives an inner product that $`K`$ keeps.
2. The perpendicular complement of a kept subspace is then kept by $`K`$.
3. $`K`$ is dense in $`G`$ for the Zariski topology, so whatever $`K`$ keeps, $`G`$ keeps.

So reductive groups over $`\mathbb{C}`$ are linearly reductive (Weyl; Dolgachev, chapter 3). The average over $`K`$ is an integral from a later wing.

On the circle the average is concrete. Averaging $`f(\zeta x,\ y/\zeta)`$ over the eighth roots of unity $`\zeta`$ at the rod gives 36.000000, the value of $`R(f)`$. An average over $`n`$-th roots keeps every weight divisible by $`n`$, so 3 points keep $`x^3`$ too and give 44.000000.

### Step 3: the Reynolds operator, for any linearly reductive group

Every function in $`k[X]`$ lies in a finite-dimensional kept subspace, spanned by its translates ([Linear algebraic groups](01-linear-algebraic-groups.md), Step 5, proves this on $`k[G]`$; grouping the terms of $`f(g \cdot x)`$ by their part in $`x`$ proves it on $`k[X]`$). Splitting each such subspace as $`V^G \oplus V_+`$ gives one operator $`R`$ on all of $`k[X]`$, with four properties:

1. **$`R(f)`$ is invariant**, and **$`R(f) = f`$ when $`f`$ is invariant.** It is a projection onto $`k[X]^G`$.
2. **$`R`$ commutes with maps that respect the action.** Such a map sends invariant vectors to invariant vectors, and sends a nontrivial irreducible piece to 0 or to a copy of itself.
3. **$`R(hf) = h\,R(f)`$ when $`h`$ is invariant.** Multiplying by $`h`$ is a map that respects the action, so property 2 applies.
4. **$`R`$ maps a kept subspace into itself**, such as an ideal the group keeps. The kept subspace splits the same way, and its two parts lie in $`V^G`$ and $`V_+`$.

### Step 4: Hilbert's finiteness theorem

Take first $`X = V`$, a representation. Each degree is a kept subspace, so $`R`$ keeps degrees. Hilbert's argument then runs as on [Invariants of a finite group](../01-Polynomial%20Systems/10-invariant-theory-and-molien-series.md), Step 2, with $`R`$ in place of the average:

1. The invariants of positive degree generate an ideal $`J`$. By [Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md), finitely many of them, $`f_1, \dots, f_s`$, generate $`J`$.
2. An invariant $`f`$ of degree $`d > 0`$ lies in $`J`$: $`f = \sum h_i f_i`$.
3. Apply $`R`$, using property 3: $`f = \sum R(h_i)\, f_i`$. Each $`R(h_i)`$ is an invariant of degree below $`d`$.
4. By induction on degree, each $`R(h_i)`$ is a polynomial in the $`f_i`$, so $`f`$ is too.

For a general affine $`X`$, place it in a representation $`V`$ as a closed kept set. An invariant $`\bar f`$ on $`X`$ lifts to some $`f`$ on $`V`$, and by property 2, $`R(f)`$ is an invariant that restricts to $`\bar f`$. So generators for $`V`$ restrict to generators for $`X`$.

**The rod.** $`J`$ is generated by $`xy`$, and the invariants are $`k[xy]`$: in degrees 0 to 8 there are 1, 0, 1, 0, 1, 0, 1, 0, 1.

**Binary quadratics.** $`\mathrm{SL}_2`$ acts on $`q = ax^2 + bxy + cy^2`$ by substituting for $`x`$ and $`y`$. Here $`a, b, c`$ are coefficients, not a weight's exponents or the hyperbola value $`c`$. The shear $`x \mapsto x + y`$ sends $`(a, b, c)`$ to $`(a,\ b + 2a,\ a + b + c)`$, and the discriminant $`b^2 - 4ac`$ does not move. On $`x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y)`$ the discriminant is 1. After $`x \mapsto x + 2y`$ the form is $`(1, 9, 20)`$, and $`81 - 80 = 1`$.

The invariants are exactly $`k[b^2 - 4ac]`$ (fold). A polynomial in $`a, b, c`$ is invariant exactly when the two shears $`U: x \mapsto x + y`$ and $`L: y \mapsto x + y`$ fix it. The code finds 1, 0, 1, 0, 1, 0, 1 such polynomials in degrees 0 to 6: one per power of the discriminant.

<details>
<summary>Detailed proof: the two shears suffice, and the invariants are polynomials in the discriminant</summary>

**Two shears.** If $`f`$ is fixed by $`U`$, it is fixed by $`x \mapsto x + my`$ for every whole number $`m`$. So $`f(q \text{ sheared by } s) - f(q)`$, a polynomial in $`s`$, has infinitely many roots and is 0: $`f`$ is fixed by every upper shear. Likewise for $`L`$ and every lower shear. Upper and lower shears generate $`\mathrm{SL}_2`$ over any field.

**The discriminant.** A form with discriminant $`\delta \ne 0`$ has two distinct roots, and a matrix of determinant 1 moves it to $`\sqrt{\delta}\, xy`$. So an invariant $`f`$ satisfies $`f(q) = g(\sqrt{\delta})`$, where $`g(s) = f(s\, xy)`$ is a polynomial. The substitution $`(x, y) \mapsto (iy, ix)`$ has determinant 1 and sends $`xy`$ to $`-xy`$, so $`g`$ is even: $`g(s) = h(s^2)`$. Then $`f = h(b^2 - 4ac)`$ wherever the discriminant is nonzero, which is a dense set, so everywhere.

</details>

### Step 5: disjoint closed invariant sets are separated, so the quotient's points are closed orbits

Let $`Z_1`$ and $`Z_2`$ be closed sets the group keeps, with no common point. Their ideals $`I(Z_1)`$ and $`I(Z_2)`$ have no common zero, so by [The Nullstellensatz](../01-Polynomial%20Systems/09-nullstellensatz.md) they add up to the whole ring, and 1 splits into pieces $`f_1, f_2`$ (new names, not Step 4's generators):

```math
1 = f_1 + f_2,\ \ f_i \in I(Z_i) \quad \xrightarrow{\ R\ } \quad 1 = R(f_1) + R(f_2),\ \ R(f_i) \in I(Z_i)^G
```

**Read it aloud:** write 1 as a function vanishing on the first set plus one vanishing on the second; apply the Reynolds operator, and each piece stays in its ideal and becomes invariant.

So $`R(f_1)`$ is an invariant that is 0 on $`Z_1`$ and 1 on $`Z_2`$ (property 4 keeps it in its ideal).

**The rod.** Take $`Z_1 : xy = 1`$ and $`Z_2 : xy = 4`$. One choice is

```math
f_1 = \tfrac13 (xy - 1) + x(xy - 1)(xy - 4) = x^3y^2 - 5x^2y + \tfrac13 xy + 4x - \tfrac13
```

**Read it aloud:** a third of xy minus 1, plus x times both hyperbolas' equations.

It vanishes on $`Z_1`$, and $`1 - f_1`$ vanishes on $`Z_2`$. But it is not invariant: on the orbit through $`(1, 2)`$ and $`(2, 1)`$ it takes −5/3 and −11/3. The Reynolds operator drops the weight-1 terms and leaves $`R(f_1) = \tfrac13 (xy - 1)`$, which is 1/3 at both.

**One closed orbit per point.** Three facts finish the picture of $`\pi : X \to X /\!\!/ G`$:

1. **$`\pi`$ is onto.** A point of the quotient is a maximal ideal $`\mathfrak{m}`$ of $`k[X]^G`$. If $`\mathfrak{m}`$ generated all of $`k[X]`$, then $`1 = \sum a_i h_i`$ with $`h_i \in \mathfrak{m}`$, and applying $`R`$ gives $`1 = \sum R(a_i) h_i \in \mathfrak{m}`$, which is impossible.
2. **Each fibre holds a closed orbit.** An orbit of smallest dimension in a closed kept set is closed (the closed orbit lemma; Mumford, Fogarty and Kirwan, chapter 1).
3. **Each fibre holds only one.** Two closed orbits in one fibre would be separated by an invariant, but invariants are constant on fibres.

For the rod, the fibre over $`c \ne 0`$ is the hyperbola $`xy = c`$, one closed orbit. The fibre over 0 holds the punctured $`x`$-axis, the punctured $`y`$-axis and the origin; only the origin is closed. Over $`\mathbb{F}_7`$ these three orbits have sizes 1, 6 and 6, and the plane's 9 orbits sit over 7 values of $`xy`$.

### Step 6: the Hilbert–Mumford criterion (stated)

The vectors with the origin in their orbit closure form the **nullcone**: by Step 5, the vectors where every invariant of positive degree vanishes. The criterion says one direction of the group is enough to reach the origin. Split the vector by the weights of $`\lambda`$: the limit is 0 exactly when every weight present is positive.

Hilbert found the criterion in 1893; Mumford proved it for every reductive group (Mumford, Fogarty and Kirwan, chapter 2). The proof writes $`G`$ as compact part, torus, compact part, a decomposition this card does not build.

- **The rod.** For $`\lambda(t) = t`$, the zero-density rod $`(2, 0)`$ goes to $`(2t, 0)`$, which tends to the origin. It is in the nullcone, and $`xy = 0`$ there.
- **Binary quadratics.** Let $`\lambda(t) = \mathrm{diag}(t, 1/t)`$ substitute $`(tx,\ y/t)`$; then $`x^2`$, $`xy`$, $`y^2`$ have weights 2, 0, −2. The form $`xy`$ never moves and has discriminant 1. The form $`(x + y)^2`$ shows all three weights, but after $`x \mapsto x - y`$ it is $`x^2`$, weight 2 alone, so a conjugate cocharacter pushes it to 0. The nullcone is the forms with a double root, discriminant 0.
- **The house example: $`\mathrm{GL}_2`$ conjugating 2 × 2 matrices.** The invariants are the trace and the determinant. Conjugating by $`\lambda(t) = \mathrm{diag}(t, 1)`$ turns `[[1, 1], [0, 1]]` into `[[1, t], [0, 1]]`, which is `[[1, 1/10], [0, 1]]` at $`t = 1/10`$. The limit is the identity: a closed orbit with the same trace 2 and determinant 1. The nilpotent `[[0, 1], [0, 0]]` tends to 0. Over $`\mathbb{F}_3`$ the 48 members of $`\mathrm{GL}_2`$ split the 81 matrices into 12 orbits, while (trace, det) takes 9 values; the 3 extra orbits are those of `[[a, 1], [0, a]]`.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| rod in centimetres | $`(2 \cdot 100,\ 3/100)`$ | $`(200,\ 3/100)`$, mass $`xy = 6`$ both ways |
| weights of $`x^2y^2,\ x^3,\ y`$ | $`a - b`$ | 0, 3, −1 |
| $`R(f)`$ at the rod | $`2^2 \cdot 3^2`$ | 36, against $`f(2, 3) = 47`$ |
| circle average, 8 points | weights 3 and −1 cancel | 36.000000 |
| separating $`xy = 1`$ from $`xy = 4`$ | drop weight-1 terms of $`f_1`$ | $`R(f_1) = \tfrac13 (xy - 1)`$ |
| $`f_1`$, then $`R(f_1)`$, at $`(1, 2)`$ and $`(2, 1)`$ | $`\tfrac13 - 2`$, $`\tfrac13 - 4`$; then $`\tfrac13 (2 - 1)`$ | −5/3, −11/3; then **1/3, 1/3** |
| discriminant of $`x^2 + 5xy + 6y^2`$ | $`25 - 24`$ | 1 |
| after $`x \mapsto x + 2y`$ | $`(1, 9, 20)`$: $`81 - 80`$ | **1** |
| $`\mathrm{SL}_2`$ invariants, degrees 0 to 6 | kernel of $`U - 1`$, $`L - 1`$ | 1, 0, 1, 0, 1, 0, 1 |
| orbits over $`\mathbb{F}_7`$ | 6 hyperbolas + 2 punctured axes + origin | **9 orbits over 7 points** |

So the quotient is the line of values of $`xy`$, with the zero-density rods glued to the origin.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Using $`\mathrm{G}_a`$, which is not reductive | 1 kept line of 8 over $`\mathbb{F}_7`$; 7 closed orbits share $`y = 0`$ | No kept complement, so no Reynolds operator and no separation |
| Counting every orbit as a point | 9 orbits against 7 quotient points | Orbits that are not closed are glued to the closed orbit in their closure |
| Averaging over only 3 roots of unity | 44.000000 instead of 36.000000 | The weight-3 term $`x^3`$ survives an average over 3 points |
| Testing one cocharacter only | $`(x + y)^2`$ shows weights 2, 0, −2, yet its discriminant is 0 | The criterion asks for some cocharacter, including conjugates of the diagonal one |

The code prints all four.

---

## Code, from first principles, and it actually runs

Exact fractions serve every polynomial, rank and orbit; floats serve only the circle average. Four independent roads: the Reynolds operator as "keep weight 0" against an average over roots of unity on the circle; the discriminant's invariance by substitution against a kernel computation that counts all $`\mathrm{SL}_2`$ invariants degree by degree; the separating invariant built by the Reynolds operator, checked by evaluating on both hyperbolas and along an orbit; and orbit counts over $`\mathbb{F}_7`$ and $`\mathbb{F}_3`$ by enumeration against the closed formulas $`(p - 1) + 3`$, $`(p - 1) + p`$ and $`3 \cdot 3 + 3`$.

### Python

```python
# Reductive groups and invariant theory -- the check behind the card.  Standard library only.
# Exact fractions for polynomials, ranks and orbits; floats only for the circle average.
from fractions import Fraction as F
import math

def padd(p, q, s=1):                         # p + s*q; a polynomial is {exponents: coefficient}
    r = dict(p)
    for m, c in q.items():
        r[m] = r.get(m, 0) + s * c
    return {m: c for m, c in r.items() if c != 0}
def pmul(p, q):
    r = {}
    for m, c in p.items():
        for n, d in q.items():
            k = tuple(a + b for a, b in zip(m, n))
            r[k] = r.get(k, 0) + c * d
    return {m: c for m, c in r.items() if c != 0}
def ev(p, pt):
    return sum(c * math.prod(v ** e for v, e in zip(pt, m)) for m, c in p.items())
def show(p, names="xy"):                     # leading term first: higher degree, then lex
    out = ""
    for m in sorted(p, key=lambda m: (-sum(m), [-e for e in m])):
        c, a, mono = p[m], abs(p[m]), "".join(v + (f"^{e}" if e > 1 else "") for v, e in zip(names, m) if e)
        term = mono if a == 1 and mono else (f"{a} {mono}" if a.denominator > 1 else f"{a}{mono}").strip()
        out += (" - " if c < 0 else " + ") + term if out else ("-" if c < 0 else "") + term
    return out or "0"
def fl(v):                                   # a list or matrix as text, fractions as 1/3
    return "[" + ", ".join(fl(x) if isinstance(x, (list, tuple)) else str(x) for x in v) + "]"
def R(p):                                    # G_m Reynolds operator: keep the weight-0 terms
    return {m: c for m, c in p.items() if m[0] == m[1]}
def circle_avg(p, n, pt):                    # average f(z x, y / z) over the n-th roots of unity
    zs = [complex(math.cos(2 * math.pi * j / n), math.sin(2 * math.pi * j / n)) for j in range(n)]
    return sum(ev({m: float(c) for m, c in p.items()}, (z * pt[0], pt[1] / z)) for z in zs) / n
def rank(cols):                              # exact row reduction over Q
    rows, rk = [list(r) for r in zip(*cols)], 0
    for c in range(len(cols)):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c] != 0), None)
        if piv is None:
            continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        for i in range(len(rows)):
            if i != rk and rows[i][c] != 0:
                f = rows[i][c] / rows[rk][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk
def subst(p, imgs):                          # replace variable i by the polynomial imgs[i]
    out = {}
    for m, c in p.items():
        t = {(0,) * len(m): F(c)}
        for img, e in zip(imgs, m):
            for _ in range(e):
                t = pmul(t, img)
        out = padd(out, t)
    return out

f = {(2, 2): F(1), (3, 0): F(1), (0, 1): F(1)}
print(f"G_m on the plane, t.(x, y) = (tx, y/t); f = {show(f)}")
print(f"rod of 2 m at 3 kg per m, units changed by t = 100: {fl([2 * 100, F(3, 100)])}; xy = {2 * 3} and {200 * F(3, 100)}")
print(f"weights a - b of the terms: {[m[0] - m[1] for m in sorted(f, key=lambda m: -sum(m))]}")
print(f"Reynolds R(f) = {show(R(f))}; R(f)(2, 3) = {ev(R(f), (2, 3))}; f(2, 3) = {ev(f, (2, 3))}")
a8, a3 = circle_avg(f, 8, (2, 3)), circle_avg(f, 3, (2, 3))
print(f"circle average over 8 points at (2, 3): {a8.real:.6f}; over 3 points: {a3.real:.6f}")
gmi, pxy = [sum(1 for a in range(d + 1) if a == d - a) for d in range(9)], [1 - d % 2 for d in range(9)]
print(f"G_m invariants of degree 0..8: {gmi}; powers of xy: {pxy}")
assert abs(a8 - ev(R(f), (2, 3))) < 1e-9 and abs(a3 - 44) < 1e-9 and gmi == pxy   # weight-0 monomials are powers of xy
xy, one = {(1, 1): F(1)}, {(0, 0): F(1)}
g1, g2 = padd(xy, one, -1), padd(xy, {(0, 0): F(4)}, -1)
f1 = padd({m: c / 3 for m, c in g1.items()}, pmul({(1, 0): F(1)}, pmul(g1, g2)))
f2 = padd(one, f1, -1)
W1, W2 = [(1, 1), (2, F(1, 2)), (F(1, 3), 3)], [(1, 4), (2, 2), (4, 1), (8, F(1, 2))]
print(f"separate xy = 1 from xy = 4: f1 = {show(f1)}")
print(f"f1 on xy = 1: {fl([ev(f1, q) for q in W1])}; f2 = 1 - f1 on xy = 4: {fl([ev(f2, q) for q in W2])}")
print(f"f1 at (1, 2) and (2, 1), one orbit: {ev(f1, (1, 2))}, {ev(f1, (2, 1))}")
print(f"R(f1) = {show(R(f1))}: at (1, 2) and (2, 1) {ev(R(f1), (1, 2))}, {ev(R(f1), (2, 1))}; "
      f"R(f1) + R(f2) = {show(padd(R(f1), R(f2)))}")
assert all(ev(f1, q) == 0 for q in W1) and all(ev(f2, q) == 0 for q in W2)
assert R(f1) == {m: c / 3 for m, c in g1.items()} and padd(R(f1), R(f2)) == one
A, B, C = {(1, 0, 0): F(1)}, {(0, 1, 0): F(1)}, {(0, 0, 1): F(1)}
U = [A, padd(B, A, 2), padd(padd(A, B), C)]  # x -> x + y:  (a, b, c) -> (a, b + 2a, a + b + c)
L = [padd(padd(A, B), C), padd(B, C, 2), C]  # y -> x + y:  (a, b, c) -> (a + b + c, b + 2c, c)
disc = padd(pmul(B, B), pmul(A, C), -4)
print(f"SL_2 on ax^2 + bxy + cy^2: disc = {show(disc, 'abc')}; fixed by U and L: "
      f"{'yes' if subst(disc, U) == disc == subst(disc, L) else 'no'}")
q0 = [F(1), F(5), F(6)]
q2 = [ev(subst(subst(X, U), U), q0) for X in (A, B, C)]
print(f"x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y): disc {ev(disc, q0)}; after x -> x + 2y: {fl(q2)}, disc {ev(disc, q2)}")
dims = []
for d in range(7):
    mons = [(i, j, d - i - j) for i in range(d + 1) for j in range(d + 1 - i)]
    cols = []
    for m in mons:
        du, dl = padd(subst({m: F(1)}, U), {m: F(1)}, -1), padd(subst({m: F(1)}, L), {m: F(1)}, -1)
        cols.append([du.get(n, 0) for n in mons] + [dl.get(n, 0) for n in mons])
    dims.append(len(mons) - rank(cols))
print(f"SL_2 invariants of degree 0..6 (kernel of U - 1 and L - 1): {dims}")
assert dims == [1 - d % 2 for d in range(7)] and subst(disc, U) == disc == subst(disc, L)
p = 7
pts = [(x, y) for x in range(p) for y in range(p)]
def orbits(act, ts):
    seen, out = set(), []
    for q in pts:
        if q not in seen:
            o = {act(q, t) for t in ts}
            seen |= o
            out.append(o)
    return out
gm = orbits(lambda q, t: (q[0] * t % p, q[1] * pow(t, -1, p) % p), range(1, p))
ga = orbits(lambda q, t: ((q[0] + t * q[1]) % p, q[1]), range(p))
fib0 = sorted(len(o) for o in gm if min(o)[0] * min(o)[1] % p == 0)
print(f"F_7, G_m: {len(gm)} orbits; xy takes {len({x * y % p for x, y in pts})} values; "
      f"fibre over 0 has orbits of sizes {fib0}")
lines = [(1, 0)] + [(u, 1) for u in range(p)]
kept = [v for v in lines if any(((v[0] + v[1]) % p, v[1]) == (s * v[0] % p, s * v[1] % p) for s in range(1, p))]
print(f"F_7, G_a: {len(ga)} orbits; y takes {len({y for x, y in pts})} values; "
      f"orbits over y = 0: {sum(1 for o in ga if min(o)[1] == 0)}, each of size 1")
print(f"F_7, G_a: lines through 0: {len(lines)}; kept by [[1, 1], [0, 1]]: {len(kept)} {fl(kept)}")
assert len(gm) == (p - 1) + 3 and fib0 == [1, 6, 6] and len(ga) == (p - 1) + p and kept == [(1, 0)]
assert all(len({x * y % p for x, y in o}) == 1 for o in gm)  # xy is constant on every G_m orbit
mats = [((a, b), (c, d)) for a in range(3) for b in range(3) for c in range(3) for d in range(3)]
mm = lambda x, y: tuple(tuple(sum(x[i][k] * y[k][j] for k in range(2)) % 3 for j in range(2)) for i in range(2))
gl = [m for m in mats if (m[0][0] * m[1][1] - m[0][1] * m[1][0]) % 3]
inv3 = {g: next(h for h in gl if mm(g, h) == ((1, 0), (0, 1))) for g in gl}
cls = {frozenset(mm(mm(g, m), inv3[g]) for g in gl) for m in mats}
td = {((m[0][0] + m[1][1]) % 3, (m[0][0] * m[1][1] - m[0][1] * m[1][0]) % 3) for m in mats}
print(f"GL_2(F_3), {len(gl)} members, conjugating 81 matrices: {len(cls)} orbits; (trace, det) takes {len(td)} values")
assert len(gl) == 48 and len(cls) == 3 * 3 + 3 and len(td) == 9
lam = lambda m, t=F(1, 10): ((m[0][0], t * m[0][1]), (m[1][0] / t, m[1][1]))  # diag(t, 1) m diag(1/t, 1)
print(f"lambda(t) = diag(t, 1), t = 1/10: [[1, 1], [0, 1]] -> {fl(lam(((1, 1), (0, 1))))}; "
      f"[[0, 1], [0, 0]] -> {fl(lam(((0, 1), (0, 0))))}")
wts = lambda q: sorted({2 - 2 * i for i in range(3) if q[i] != 0}, reverse=True)
sq = [ev(subst(X, [A, padd(B, A, -2), padd(padd(A, B, -1), C)]), [F(1), F(2), F(1)]) for X in (A, B, C)]
print(f"diag(t, 1/t) on forms: (x + y)^2 weights {wts([1, 2, 1])}; after x -> x - y it is {fl(sq)}, "
      f"weights {wts(sq)}; xy weights {wts([0, 1, 0])}, disc {ev(disc, [0, 1, 0])}")
assert sq == [1, 0, 0] and ev(disc, [1, 2, 1]) == 0
print(f"mistake 1, G_a: lines kept {len(kept)} of {len(lines)}, no kept complement; 7 closed orbits share y = 0")
print(f"mistake 2, every orbit a point: {len(gm)} orbits against {p} quotient points over F_7")
print(f"mistake 3, averaging over 3 points: {a3.real:.6f} instead of {a8.real:.6f}; x^3 survives")
print(f"mistake 4, one cocharacter only: (x + y)^2 shows weights {wts([1, 2, 1])}, yet disc = 0 and it is unstable")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
G_m on the plane, t.(x, y) = (tx, y/t); f = x^2y^2 + x^3 + y
rod of 2 m at 3 kg per m, units changed by t = 100: [200, 3/100]; xy = 6 and 6
weights a - b of the terms: [0, 3, -1]
Reynolds R(f) = x^2y^2; R(f)(2, 3) = 36; f(2, 3) = 47
circle average over 8 points at (2, 3): 36.000000; over 3 points: 44.000000
G_m invariants of degree 0..8: [1, 0, 1, 0, 1, 0, 1, 0, 1]; powers of xy: [1, 0, 1, 0, 1, 0, 1, 0, 1]
separate xy = 1 from xy = 4: f1 = x^3y^2 - 5x^2y + 1/3 xy + 4x - 1/3
f1 on xy = 1: [0, 0, 0]; f2 = 1 - f1 on xy = 4: [0, 0, 0, 0]
f1 at (1, 2) and (2, 1), one orbit: -5/3, -11/3
R(f1) = 1/3 xy - 1/3: at (1, 2) and (2, 1) 1/3, 1/3; R(f1) + R(f2) = 1
SL_2 on ax^2 + bxy + cy^2: disc = -4ac + b^2; fixed by U and L: yes
x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y): disc 1; after x -> x + 2y: [1, 9, 20], disc 1
SL_2 invariants of degree 0..6 (kernel of U - 1 and L - 1): [1, 0, 1, 0, 1, 0, 1]
F_7, G_m: 9 orbits; xy takes 7 values; fibre over 0 has orbits of sizes [1, 6, 6]
F_7, G_a: 13 orbits; y takes 7 values; orbits over y = 0: 7, each of size 1
F_7, G_a: lines through 0: 8; kept by [[1, 1], [0, 1]]: 1 [[1, 0]]
GL_2(F_3), 48 members, conjugating 81 matrices: 12 orbits; (trace, det) takes 9 values
lambda(t) = diag(t, 1), t = 1/10: [[1, 1], [0, 1]] -> [[1, 1/10], [0, 1]]; [[0, 1], [0, 0]] -> [[0, 1/10], [0, 0]]
diag(t, 1/t) on forms: (x + y)^2 weights [2, 0, -2]; after x -> x - y it is [1, 0, 0], weights [2]; xy weights [0], disc 1
mistake 1, G_a: lines kept 1 of 8, no kept complement; 7 closed orbits share y = 0
mistake 2, every orbit a point: 9 orbits against 7 quotient points over F_7
mistake 3, averaging over 3 points: 44.000000 instead of 36.000000; x^3 survives
mistake 4, one cocharacter only: (x + y)^2 shows weights [2, 0, -2], yet disc = 0 and it is unstable
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Reductive groups and invariant theory -- the same check as the Python, in Rust.  No crates.
// Exact i128 fractions (overflow stops the run); floats only for the circle average.
use std::collections::{BTreeMap, BTreeSet};
#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn z(n: i128) -> Q { q(n, 1) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn fl(v: &[Q]) -> String { format!("[{}]", v.iter().map(|&a| fs(a)).collect::<Vec<_>>().join(", ")) }
fn fm(m: [[Q; 2]; 2]) -> String { format!("[{}, {}]", fl(&m[0]), fl(&m[1])) }
type P = BTreeMap<Vec<u32>, Q>;              // a polynomial: {exponents: coefficient}
fn padd(p: &P, r: &P, s: i128) -> P {
    let mut o = p.clone();
    for (m, &c) in r { let e = o.entry(m.clone()).or_insert(z(0)); *e = add(*e, mul(z(s), c)); }
    o.retain(|_, c| c.n != 0); o
}
fn pmul(p: &P, r: &P) -> P {
    let mut o = P::new();
    for (m, &c) in p { for (n, &d) in r {
        let e = o.entry(m.iter().zip(n).map(|(a, b)| a + b).collect()).or_insert(z(0)); *e = add(*e, mul(c, d)); } }
    o.retain(|_, c| c.n != 0); o
}
fn mono(m: &[u32], c: Q) -> P { let mut o = P::new(); o.insert(m.to_vec(), c); o }
fn scale(p: &P, c: Q) -> P { p.iter().map(|(m, &a)| (m.clone(), mul(a, c))).collect() }
fn ev(p: &P, pt: &[Q]) -> Q {
    p.iter().fold(z(0), |s, (m, &c)| add(s, pt.iter().zip(m).fold(c, |t, (v, &e)| (0..e).fold(t, |t, _| mul(t, *v)))))
}
fn show(p: &P, names: &[&str]) -> String {           // leading term first: higher degree, then lex
    let (mut keys, mut out): (Vec<&Vec<u32>>, String) = (p.keys().collect(), String::new());
    keys.sort_by(|a, b| b.iter().sum::<u32>().cmp(&a.iter().sum::<u32>()).then(b.cmp(a)));
    for m in keys {
        let (c, a) = (p[m], Q { n: p[m].n.abs(), d: p[m].d });
        let mo: String = names.iter().zip(m).filter(|(_, &e)| e > 0)
            .map(|(v, &e)| if e > 1 { format!("{}^{}", v, e) } else { v.to_string() }).collect();
        let term = if a == z(1) && !mo.is_empty() { mo } else if a.d > 1 { format!("{} {}", fs(a), mo).trim().to_string() } else { format!("{}{}", fs(a), mo) };
        out = if out.is_empty() { format!("{}{}", if c.n < 0 { "-" } else { "" }, term) } else { format!("{}{}{}", out, if c.n < 0 { " - " } else { " + " }, term) };
    }
    if out.is_empty() { "0".to_string() } else { out }
}
fn rr(p: &P) -> P { p.iter().filter(|(m, _)| m[0] == m[1]).map(|(m, &c)| (m.clone(), c)).collect() }
fn cm(a: (f64, f64), b: (f64, f64)) -> (f64, f64) { (a.0 * b.0 - a.1 * b.1, a.0 * b.1 + a.1 * b.0) }
fn circle_avg(p: &P, n: usize, pt: (f64, f64)) -> (f64, f64) {   // average f(z x, y / z) over n-th roots of unity
    let mut s = (0.0, 0.0);
    for j in 0..n {
        let th = 2.0 * std::f64::consts::PI * j as f64 / n as f64;
        let (x, y) = ((th.cos() * pt.0, th.sin() * pt.0), (th.cos() * pt.1, -th.sin() * pt.1));
        for (m, &c) in p {
            let t = (0..m[1]).fold((0..m[0]).fold((c.n as f64 / c.d as f64, 0.0), |t, _| cm(t, x)), |t, _| cm(t, y));
            s = (s.0 + t.0, s.1 + t.1);
        }
    }
    (s.0 / n as f64, s.1 / n as f64)
}
fn rank(cols: &[Vec<Q>]) -> usize {                  // exact row reduction over Q
    let (mut rows, mut rk): (Vec<Vec<Q>>, usize) = ((0..cols[0].len()).map(|i| cols.iter().map(|c| c[i]).collect()).collect(), 0);
    for c in 0..cols.len() {
        let piv = match (rk..rows.len()).find(|&i| rows[i][c].n != 0) { Some(i) => i, None => continue };
        rows.swap(rk, piv);
        for i in 0..rows.len() {
            if i != rk && rows[i][c].n != 0 {
                let (f, pr) = (div(rows[i][c], rows[rk][c]), rows[rk].clone());
                for (a, &b) in rows[i].iter_mut().zip(pr.iter()) { *a = add(*a, mul(z(-1), mul(f, b))) }
            }
        }
        rk += 1;
    } rk
}
fn subst(p: &P, imgs: &[P]) -> P {                   // replace variable i by the polynomial imgs[i]
    let mut out = P::new();
    for (m, &c) in p {
        let mut t = mono(&vec![0; m.len()], c);
        for (img, &e) in imgs.iter().zip(m) { for _ in 0..e { t = pmul(&t, img) } }
        out = padd(&out, &t, 1);
    } out
}
fn wts(v: &[i128]) -> Vec<i64> { (0..3).filter(|&i| v[i] != 0).map(|i| 2 - 2 * i as i64).collect() }
fn main() {
    let xy_n = ["x", "y"];
    let mut f = mono(&[2, 2], z(1)); f.insert(vec![3, 0], z(1)); f.insert(vec![0, 1], z(1));
    println!("G_m on the plane, t.(x, y) = (tx, y/t); f = {}", show(&f, &xy_n));
    println!("rod of 2 m at 3 kg per m, units changed by t = 100: {}; xy = {} and {}", fl(&[z(200), q(3, 100)]), 2 * 3, fs(mul(z(200), q(3, 100))));
    let mut ks: Vec<&Vec<u32>> = f.keys().collect(); ks.sort_by_key(|m| std::cmp::Reverse(m[0] + m[1]));
    println!("weights a - b of the terms: {:?}", ks.iter().map(|m| m[0] as i64 - m[1] as i64).collect::<Vec<i64>>());
    let p23 = [z(2), z(3)];
    println!("Reynolds R(f) = {}; R(f)(2, 3) = {}; f(2, 3) = {}", show(&rr(&f), &xy_n), fs(ev(&rr(&f), &p23)), fs(ev(&f, &p23)));
    let (a8, a3) = (circle_avg(&f, 8, (2.0, 3.0)), circle_avg(&f, 3, (2.0, 3.0)));
    println!("circle average over 8 points at (2, 3): {:.6}; over 3 points: {:.6}", a8.0, a3.0);
    let (gmi, pxy): (Vec<usize>, Vec<usize>) = ((0..9).map(|d: usize| (0..=d).filter(|&a| a == d - a).count()).collect(), (0..9).map(|d| 1 - d % 2).collect());
    println!("G_m invariants of degree 0..8: {:?}; powers of xy: {:?}", gmi, pxy);
    assert!((a8.0 - 36.0).abs() < 1e-9 && a8.1.abs() < 1e-9 && (a3.0 - 44.0).abs() < 1e-9 && a3.1.abs() < 1e-9 && gmi == pxy);
    let (xy, one) = (mono(&[1, 1], z(1)), mono(&[0, 0], z(1))); let (g1, g2) = (padd(&xy, &one, -1), padd(&xy, &mono(&[0, 0], z(4)), -1));
    let f1 = padd(&scale(&g1, q(1, 3)), &pmul(&mono(&[1, 0], z(1)), &pmul(&g1, &g2)), 1); let f2 = padd(&one, &f1, -1);
    let (w1, w2) = ([[z(1), z(1)], [z(2), q(1, 2)], [q(1, 3), z(3)]], [[z(1), z(4)], [z(2), z(2)], [z(4), z(1)], [z(8), q(1, 2)]]);
    let (e1, e2): (Vec<Q>, Vec<Q>) = (w1.iter().map(|t| ev(&f1, t)).collect(), w2.iter().map(|t| ev(&f2, t)).collect());
    println!("separate xy = 1 from xy = 4: f1 = {}", show(&f1, &xy_n));
    println!("f1 on xy = 1: {}; f2 = 1 - f1 on xy = 4: {}", fl(&e1), fl(&e2));
    let (p12, p21) = ([z(1), z(2)], [z(2), z(1)]); println!("f1 at (1, 2) and (2, 1), one orbit: {}, {}", fs(ev(&f1, &p12)), fs(ev(&f1, &p21)));
    println!("R(f1) = {}: at (1, 2) and (2, 1) {}, {}; R(f1) + R(f2) = {}", show(&rr(&f1), &xy_n),
             fs(ev(&rr(&f1), &p12)), fs(ev(&rr(&f1), &p21)), show(&padd(&rr(&f1), &rr(&f2), 1), &xy_n));
    assert!(e1.iter().all(|a| a.n == 0) && e2.iter().all(|a| a.n == 0));
    assert!(rr(&f1) == scale(&g1, q(1, 3)) && padd(&rr(&f1), &rr(&f2), 1) == one);
    let (a, b, c) = (mono(&[1, 0, 0], z(1)), mono(&[0, 1, 0], z(1)), mono(&[0, 0, 1], z(1)));
    let u = vec![a.clone(), padd(&b, &a, 2), padd(&padd(&a, &b, 1), &c, 1)];   // x -> x + y
    let l = vec![padd(&padd(&a, &b, 1), &c, 1), padd(&b, &c, 2), c.clone()];   // y -> x + y
    let disc = padd(&pmul(&b, &b), &pmul(&a, &c), -4);
    println!("SL_2 on ax^2 + bxy + cy^2: disc = {}; fixed by U and L: {}", show(&disc, &["a", "b", "c"]),
             if subst(&disc, &u) == disc && subst(&disc, &l) == disc { "yes" } else { "no" });
    let (q0, mut dims) = ([z(1), z(5), z(6)], Vec::new());
    let q2: Vec<Q> = [&a, &b, &c].iter().map(|x| ev(&subst(&subst(x, &u), &u), &q0)).collect();
    println!("x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y): disc {}; after x -> x + 2y: {}, disc {}", fs(ev(&disc, &q0)), fl(&q2), fs(ev(&disc, &q2)));
    for d in 0..7u32 {
        let mons: Vec<Vec<u32>> = (0..=d).flat_map(|i| (0..=d - i).map(move |j| vec![i, j, d - i - j])).collect();
        let cols: Vec<Vec<Q>> = mons.iter().map(|m| {
            let (du, dl) = (padd(&subst(&mono(m, z(1)), &u), &mono(m, z(1)), -1), padd(&subst(&mono(m, z(1)), &l), &mono(m, z(1)), -1));
            mons.iter().map(|n| *du.get(n).unwrap_or(&z(0))).chain(mons.iter().map(|n| *dl.get(n).unwrap_or(&z(0)))).collect()
        }).collect();
        dims.push(mons.len() - rank(&cols));
    }
    println!("SL_2 invariants of degree 0..6 (kernel of U - 1 and L - 1): {:?}", dims);
    assert!(dims == (0..7).map(|d| 1 - d % 2).collect::<Vec<usize>>() && subst(&disc, &u) == disc && subst(&disc, &l) == disc);
    let p: i64 = 7; let pts: Vec<(i64, i64)> = (0..p).flat_map(|x| (0..p).map(move |y| (x, y))).collect();
    let orbits = |act: &dyn Fn((i64, i64), i64) -> (i64, i64), ts: Vec<i64>| {
        let (mut seen, mut out) = (BTreeSet::new(), Vec::<BTreeSet<(i64, i64)>>::new());
        for &pt in &pts { if !seen.contains(&pt) {
            let o: BTreeSet<(i64, i64)> = ts.iter().map(|&t| act(pt, t)).collect(); seen.extend(o.iter().copied()); out.push(o); } }
        out
    };
    let inv7 = |t: i64| (1..p).find(|&s| s * t % p == 1).unwrap();
    let gm = orbits(&|pt, t| (pt.0 * t % p, pt.1 * inv7(t) % p), (1..p).collect());
    let ga = orbits(&|pt, t| ((pt.0 + t * pt.1) % p, pt.1), (0..p).collect());
    let mut fib0: Vec<usize> = gm.iter().filter(|o| { let m = o.iter().next().unwrap(); m.0 * m.1 % p == 0 }).map(|o| o.len()).collect(); fib0.sort();
    let vxy: BTreeSet<i64> = pts.iter().map(|&(x, y)| x * y % p).collect();
    println!("F_7, G_m: {} orbits; xy takes {} values; fibre over 0 has orbits of sizes {:?}", gm.len(), vxy.len(), fib0);
    let lines: Vec<(i64, i64)> = std::iter::once((1, 0)).chain((0..p).map(|u| (u, 1))).collect();
    let kept: Vec<(i64, i64)> = lines.iter().copied().filter(|v| (1..p).any(|s| ((v.0 + v.1) % p, v.1) == (s * v.0 % p, s * v.1 % p))).collect();
    let (over0, vy) = (ga.iter().filter(|o| o.iter().next().unwrap().1 == 0).count(), pts.iter().map(|&(_, y)| y).collect::<BTreeSet<i64>>());
    println!("F_7, G_a: {} orbits; y takes {} values; orbits over y = 0: {}, each of size 1", ga.len(), vy.len(), over0);
    println!("F_7, G_a: lines through 0: {}; kept by [[1, 1], [0, 1]]: {} [{}]", lines.len(), kept.len(),
             kept.iter().map(|v| format!("[{}, {}]", v.0, v.1)).collect::<Vec<_>>().join(", "));
    assert!(gm.len() as i64 == (p - 1) + 3 && fib0 == vec![1, 6, 6] && ga.len() as i64 == (p - 1) + p && kept == vec![(1, 0)]
            && gm.iter().all(|o| o.iter().map(|&(x, y)| x * y % p).collect::<BTreeSet<i64>>().len() == 1));
    type M = [[i64; 2]; 2];
    let mm = |x: M, y: M| -> M { let mut r = [[0; 2]; 2]; for i in 0..2 { for j in 0..2 { r[i][j] = (x[i][0] * y[0][j] + x[i][1] * y[1][j]) % 3 } } r };
    let mats: Vec<M> = (0..81).map(|k| [[k / 27, k / 9 % 3], [k / 3 % 3, k % 3]]).collect();
    let det = |m: M| (m[0][0] * m[1][1] - m[0][1] * m[1][0]).rem_euclid(3);
    let gl: Vec<M> = mats.iter().copied().filter(|&m| det(m) != 0).collect();
    let inv3 = |g: M| *gl.iter().find(|&&h| mm(g, h) == [[1, 0], [0, 1]]).unwrap();
    let cls: BTreeSet<BTreeSet<M>> = mats.iter().map(|&m| gl.iter().map(|&g| mm(mm(g, m), inv3(g))).collect()).collect();
    let td: BTreeSet<(i64, i64)> = mats.iter().map(|&m| ((m[0][0] + m[1][1]) % 3, det(m))).collect();
    println!("GL_2(F_3), {} members, conjugating 81 matrices: {} orbits; (trace, det) takes {} values", gl.len(), cls.len(), td.len());
    assert!(gl.len() == 48 && cls.len() == 3 * 3 + 3 && td.len() == 9);
    let t = q(1, 10);
    let lam = |m: [[Q; 2]; 2]| [[m[0][0], mul(t, m[0][1])], [div(m[1][0], t), m[1][1]]];   // diag(t, 1) m diag(1/t, 1)
    println!("lambda(t) = diag(t, 1), t = 1/10: [[1, 1], [0, 1]] -> {}; [[0, 1], [0, 0]] -> {}",
             fm(lam([[z(1), z(1)], [z(0), z(1)]])), fm(lam([[z(0), z(1)], [z(0), z(0)]])));
    let sub = vec![a.clone(), padd(&b, &a, -2), padd(&padd(&a, &b, -1), &c, 1)];   // x -> x - y
    let sq: Vec<Q> = [&a, &b, &c].iter().map(|x| ev(&subst(x, &sub), &[z(1), z(2), z(1)])).collect();
    println!("diag(t, 1/t) on forms: (x + y)^2 weights {:?}; after x -> x - y it is {}, weights {:?}; xy weights {:?}, disc {}",
             wts(&[1, 2, 1]), fl(&sq), wts(&sq.iter().map(|v| v.n).collect::<Vec<i128>>()), wts(&[0, 1, 0]), fs(ev(&disc, &[z(0), z(1), z(0)])));
    assert!(sq == vec![z(1), z(0), z(0)] && ev(&disc, &[z(1), z(2), z(1)]) == z(0));
    println!("mistake 1, G_a: lines kept {} of {}, no kept complement; 7 closed orbits share y = 0", kept.len(), lines.len());
    println!("mistake 2, every orbit a point: {} orbits against {} quotient points over F_7", gm.len(), p);
    println!("mistake 3, averaging over 3 points: {:.6} instead of {:.6}; x^3 survives", a3.0, a8.0);
    println!("mistake 4, one cocharacter only: (x + y)^2 shows weights {:?}, yet disc = 0 and it is unstable", wts(&[1, 2, 1]));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
G_m on the plane, t.(x, y) = (tx, y/t); f = x^2y^2 + x^3 + y
rod of 2 m at 3 kg per m, units changed by t = 100: [200, 3/100]; xy = 6 and 6
weights a - b of the terms: [0, 3, -1]
Reynolds R(f) = x^2y^2; R(f)(2, 3) = 36; f(2, 3) = 47
circle average over 8 points at (2, 3): 36.000000; over 3 points: 44.000000
G_m invariants of degree 0..8: [1, 0, 1, 0, 1, 0, 1, 0, 1]; powers of xy: [1, 0, 1, 0, 1, 0, 1, 0, 1]
separate xy = 1 from xy = 4: f1 = x^3y^2 - 5x^2y + 1/3 xy + 4x - 1/3
f1 on xy = 1: [0, 0, 0]; f2 = 1 - f1 on xy = 4: [0, 0, 0, 0]
f1 at (1, 2) and (2, 1), one orbit: -5/3, -11/3
R(f1) = 1/3 xy - 1/3: at (1, 2) and (2, 1) 1/3, 1/3; R(f1) + R(f2) = 1
SL_2 on ax^2 + bxy + cy^2: disc = -4ac + b^2; fixed by U and L: yes
x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y): disc 1; after x -> x + 2y: [1, 9, 20], disc 1
SL_2 invariants of degree 0..6 (kernel of U - 1 and L - 1): [1, 0, 1, 0, 1, 0, 1]
F_7, G_m: 9 orbits; xy takes 7 values; fibre over 0 has orbits of sizes [1, 6, 6]
F_7, G_a: 13 orbits; y takes 7 values; orbits over y = 0: 7, each of size 1
F_7, G_a: lines through 0: 8; kept by [[1, 1], [0, 1]]: 1 [[1, 0]]
GL_2(F_3), 48 members, conjugating 81 matrices: 12 orbits; (trace, det) takes 9 values
lambda(t) = diag(t, 1), t = 1/10: [[1, 1], [0, 1]] -> [[1, 1/10], [0, 1]]; [[0, 1], [0, 0]] -> [[0, 1/10], [0, 0]]
diag(t, 1/t) on forms: (x + y)^2 weights [2, 0, -2]; after x -> x - y it is [1, 0, 0], weights [2]; xy weights [0], disc 1
mistake 1, G_a: lines kept 1 of 8, no kept complement; 7 closed orbits share y = 0
mistake 2, every orbit a point: 9 orbits against 7 quotient points over F_7
mistake 3, averaging over 3 points: 44.000000 instead of 36.000000; x^3 survives
mistake 4, one cocharacter only: (x + y)^2 shows weights [2, 0, -2], yet disc = 0 and it is unstable
ALL CHECKS PASS
```

### Lean

Lean proves Steps 4 and 5 for a representation whose degrees split, and finds the invariants of the unit change.

- Suppose a group acts on a representation $`V`$, and each degree of $`k[V]`$ splits: every kept subspace has a kept complement. Then finitely many invariants generate all of $`k[V]^G`$.
- Take the same splitting over $`\mathbb{C}`$, and two closed sets with no common point, cut out by ideals the group keeps. Then some invariant is 0 on the first and 1 on the second.
- Take the unit change $`t \cdot (x, y) = (tx,\ y/t)`$ over $`\mathbb{C}`$. Then a polynomial is invariant exactly when it is a polynomial in $`xy`$.
- At the rod, the mass is 6 in both units, $`f`$ is 47 and $`R(f)`$ is 36; a 3-point average gives 44.
- The weights of $`x^2y^2`$, $`x^3`$ and $`y`$ are 0, 3 and −1. Weight-0 monomials in degrees 0 to 8 number 1, 0, 1, 0, 1, 0, 1, 0, 1.
- The separating function $`f_1`$ of Step 5 expands as printed. At $`(1, 2)`$ and $`(2, 1)`$ it takes −5/3 and −11/3, while $`R(f_1)`$ takes 1/3 at both.
- Both shears $`U`$ and $`L`$ fix the discriminant $`b^2 - 4ac`$. The form $`x^2 + 5xy + 6y^2`$ has discriminant 1, before and after $`x \mapsto x + 2y`$. The form $`(x + y)^2`$ has discriminant 0.
- Over $`\mathbb{F}_7`$, $`xy`$ takes 7 values, and 13 points lie over 0. Under $`\mathrm{G}_a`$, exactly 6 nonzero vectors stay on their own line, those of the kept line through $`(1, 0)`$.
- In the house example, $`\mathrm{GL}_2(\mathbb{F}_3)`$ has 48 members, and (trace, det) takes all 9 values on the 81 matrices.
- Conjugating by $`\lambda(t) = \mathrm{diag}(t, 1)`$ at $`t = 1/10`$ turns `[[1, 1], [0, 1]]` into `[[1, 1/10], [0, 1]]`.

The Reynolds operator on polynomials, circle averages, the $`\mathrm{SL}_2`$ invariant count and orbit counts are left to the Python and Rust checks.

```lean
-- Reductive groups and invariant theory: when every representation inside the polynomial ring of a representation splits, the invariant ring is finitely generated and disjoint closed invariant sets are separated by an invariant; the invariants of the unit change t.(x, y) = (tx, y/t) are the polynomials in xy.
import Mathlib.Algebra.Algebra.Subalgebra.Operations
import Mathlib.RingTheory.Adjoin.FG
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Nullstellensatz
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Mul

open MvPolynomial


section RGGeneric

variable {k V G : Type*} [Field k] [AddCommGroup V] [Module k V] [Group G]
  [DistribMulAction G V] [SMulCommClass G k V]

variable (G) in
/-- A subspace that every `g` keeps. -/
def RGStab (W : Submodule k V) : Prop := ∀ g : G, ∀ f ∈ W, g • f ∈ W

variable (G) in
/-- Every kept subspace of `M` has a kept complement inside `M`. -/
def RGCR (M : Submodule k V) : Prop :=
  ∀ U ≤ M, RGStab G U → ∃ C ≤ M, RGStab G C ∧ U ⊓ C = ⊥ ∧ U ⊔ C = M

variable (G) in
/-- The span of the differences `g • x - x` with `x ∈ M`. -/
def RGNsp (M : Submodule k V) : Submodule k V :=
  Submodule.span k {y | ∃ g : G, ∃ x ∈ M, y = g • x - x}

omit [SMulCommClass G k V] in
lemma rg_stab_sup {A B : Submodule k V} (hA : RGStab G A) (hB : RGStab G B) : RGStab G (A ⊔ B) := by
  intro g f hf
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hf
  rw [smul_add]; exact Submodule.add_mem_sup (hA g a ha) (hB g b hb)

omit [SMulCommClass G k V] in
lemma rg_stab_inf {A B : Submodule k V} (hA : RGStab G A) (hB : RGStab G B) : RGStab G (A ⊓ B) :=
  fun g f hf => ⟨hA g f hf.1, hB g f hf.2⟩

omit [SMulCommClass G k V] in
lemma rg_cr_bot : RGCR G (⊥ : Submodule k V) := by
  intro U hU _
  refine ⟨⊥, le_rfl, fun g f hf => ?_, inf_bot_eq U, ?_⟩
  · rw [Submodule.mem_bot] at hf ⊢; rw [hf, smul_zero]
  · rw [sup_bot_eq]; exact le_antisymm hU bot_le

omit [SMulCommClass G k V] in
lemma rg_cr_sup {m1 m2 : Submodule k V} (h1 : RGStab G m1) (h2 : RGStab G m2) (c1 : RGCR G m1)
    (c2 : RGCR G m2) : RGCR G (m1 ⊔ m2) := by
  intro u hu hus
  obtain ⟨C2, hC2le, hC2s, hpC2, hpC2'⟩ :=
    c2 ((u ⊔ m1) ⊓ m2) inf_le_right (rg_stab_inf (rg_stab_sup hus h1) h2)
  obtain ⟨C1, hC1le, hC1s, hqC1, hqC1'⟩ := c1 (u ⊓ m1) inf_le_right (rg_stab_inf hus h1)
  refine ⟨C1 ⊔ C2, sup_le_sup hC1le hC2le, rg_stab_sup hC1s hC2s, ?_, ?_⟩
  · rw [eq_bot_iff]
    intro x hx
    obtain ⟨hxu, hxc⟩ := hx
    obtain ⟨y1, hy1, y2, hy2, rfl⟩ := Submodule.mem_sup.1 hxc
    have hy2' : y2 ∈ (u ⊔ m1) ⊓ m2 ⊓ C2 := by
      refine ⟨⟨?_, hC2le hy2⟩, hy2⟩
      have : y2 = (y1 + y2) + (-y1) := by abel
      rw [this]
      exact Submodule.add_mem_sup hxu (Submodule.neg_mem _ (hC1le hy1))
    rw [hpC2, Submodule.mem_bot] at hy2'
    subst hy2'
    rw [add_zero] at hxu ⊢
    have : y1 ∈ u ⊓ m1 ⊓ C1 := ⟨⟨hxu, hC1le hy1⟩, hy1⟩
    rwa [hqC1] at this
  · have h1' : m1 ≤ u ⊔ (C1 ⊔ C2) := by
      rw [← hqC1']
      exact sup_le (inf_le_left.trans le_sup_left) (le_sup_left.trans le_sup_right)
    refine le_antisymm (sup_le hu (sup_le_sup hC1le hC2le)) (sup_le h1' ?_)
    rw [← hpC2']
    exact sup_le (inf_le_left.trans (sup_le le_sup_left h1')) (le_sup_right.trans le_sup_right)

omit [SMulCommClass G k V] in
lemma rg_cr_mono {M U : Submodule k V} (hM : RGCR G M) (hUM : U ≤ M) (hU : RGStab G U) : RGCR G U := by
  intro u hu hus
  obtain ⟨C, hCM, hCs, hi, hs⟩ := hM u (hu.trans hUM) hus
  refine ⟨C ⊓ U, inf_le_right, rg_stab_inf hCs hU, ?_, ?_⟩
  · rw [← inf_assoc, hi, bot_inf_eq]
  · rw [← sup_inf_assoc_of_le C hu, hs, inf_eq_right.2 hUM]

omit [SMulCommClass G k V] in
lemma rg_nsp_le {M : Submodule k V} (hM : RGStab G M) : RGNsp G M ≤ M := by
  rw [RGNsp, Submodule.span_le]
  rintro y ⟨g, x, hx, rfl⟩
  exact Submodule.sub_mem _ (hM g x hx) hx

omit [SMulCommClass G k V] in
lemma rg_nsp_mono {M N : Submodule k V} (h : M ≤ N) : RGNsp G M ≤ RGNsp G N := by
  apply Submodule.span_mono
  rintro y ⟨g, x, hx, rfl⟩
  exact ⟨g, x, h hx, rfl⟩

lemma rg_stab_nsp (M : Submodule k V) : RGStab G (RGNsp G M) := by
  intro g y hy
  induction hy using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨h, x, hx, rfl⟩ := hy
    have : g • (h • x - x) = ((g * h) • x - x) - (g • x - x) := by
      rw [smul_sub, mul_smul]; abel
    rw [this]
    exact Submodule.sub_mem _ (Submodule.subset_span ⟨g * h, x, hx, rfl⟩)
      (Submodule.subset_span ⟨g, x, hx, rfl⟩)
  | zero => rw [smul_zero]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [smul_add]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [smul_comm]; exact Submodule.smul_mem _ c ha

lemma rg_exists_inv_sub_mem_nsp {M : Submodule k V} (hC : RGCR G M) (hM : RGStab G M) {x : V}
    (hx : x ∈ M) : ∃ a ∈ M, (∀ g : G, g • a = a) ∧ x - a ∈ RGNsp G M := by
  obtain ⟨C, hCM, hCs, hi, hs⟩ := hC (RGNsp G M) (rg_nsp_le hM) (rg_stab_nsp M)
  rw [← hs] at hx
  obtain ⟨y, hy, c, hc, rfl⟩ := Submodule.mem_sup.1 hx
  refine ⟨c, hCM hc, fun g => ?_, by rwa [add_sub_cancel_right]⟩
  have hmem : g • c - c ∈ RGNsp G M ⊓ C :=
    ⟨Submodule.subset_span ⟨g, c, hCM hc, rfl⟩, Submodule.sub_mem _ (hCs g c hc) hc⟩
  rw [hi, Submodule.mem_bot, sub_eq_zero] at hmem
  exact hmem

variable (G) in
/-- The vectors of `M` that every `g` fixes. -/
def RGInvSub (M : Submodule k V) : Submodule k V where
  carrier := {x | x ∈ M ∧ ∀ g : G, g • x = x}
  add_mem' ha hb := ⟨Submodule.add_mem _ ha.1 hb.1, fun g => by rw [smul_add, ha.2 g, hb.2 g]⟩
  zero_mem' := ⟨Submodule.zero_mem _, fun g => smul_zero g⟩
  smul_mem' c x hx := ⟨Submodule.smul_mem _ c hx.1, fun g => by rw [smul_comm, hx.2 g]⟩

lemma rg_eq_zero_of_mem_nsp {M : Submodule k V} (hC : RGCR G M) (hM : RGStab G M) {x : V}
    (hx : x ∈ RGNsp G M) (hxg : ∀ g : G, g • x = x) : x = 0 := by
  have hIs : RGStab G (RGInvSub G M) := fun g y hy => by rw [hy.2 g]; exact hy
  obtain ⟨C, hCM, hCs, hi, hs⟩ := hC (RGInvSub G M) (fun y hy => hy.1) hIs
  have hNC : RGNsp G M ≤ C := by
    rw [RGNsp, Submodule.span_le]
    rintro y ⟨g, z, hz, rfl⟩
    rw [← hs] at hz
    obtain ⟨a, ha, c, hc, rfl⟩ := Submodule.mem_sup.1 hz
    have : g • (a + c) - (a + c) = g • c - c := by rw [smul_add, ha.2 g]; abel
    rw [SetLike.mem_coe, this]
    exact Submodule.sub_mem _ (hCs g c hc) hc
  have : x ∈ RGInvSub G M ⊓ C := ⟨⟨rg_nsp_le hM hx, hxg⟩, hNC hx⟩
  rwa [hi, Submodule.mem_bot] at this

end RGGeneric

section RGPoly

variable {k : Type*} [Field k] {n : ℕ} {G : Type*} [Group G]
  [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)]

lemma rg_smul_mem_homog
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    (g : G) {d : ℕ} {p : MvPolynomial (Fin n) k} (hp : p ∈ homogeneousSubmodule (Fin n) k d) :
    g • p ∈ homogeneousSubmodule (Fin n) k d := by
  have hφ : MulSemiringAction.toAlgHom k (MvPolynomial (Fin n) k) g = aeval (fun i => g • X i) :=
    MvPolynomial.algHom_ext fun i => by simp
  have h2 : g • p = aeval (fun i => g • X i) p := by
    rw [← hφ]; rfl
  rw [h2, mem_homogeneousSubmodule]
  simpa using (show p.IsHomogeneous d from hp).aeval _ (hlin g)

lemma rg_stab_homog
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1) (d : ℕ) :
    RGStab G (homogeneousSubmodule (Fin n) k d) :=
  fun g _ hp => rg_smul_mem_homog hlin g hp

omit [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_cr_homog
    (hsplit : ∀ (d : ℕ) (W : Submodule k (MvPolynomial (Fin n) k)),
      W ≤ homogeneousSubmodule (Fin n) k d → (∀ g : G, ∀ f ∈ W, g • f ∈ W) →
      ∃ W' : Submodule k (MvPolynomial (Fin n) k), W' ≤ homogeneousSubmodule (Fin n) k d ∧
        (∀ g : G, ∀ f ∈ W', g • f ∈ W') ∧ W ⊓ W' = ⊥ ∧
        W ⊔ W' = homogeneousSubmodule (Fin n) k d) (d : ℕ) :
    RGCR G (homogeneousSubmodule (Fin n) k d) :=
  fun U hU hUs => hsplit d U hU hUs

lemma rg_comp_inv
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    {f : MvPolynomial (Fin n) k} (hf : ∀ g : G, g • f = f) (d : ℕ) (g : G) :
    g • homogeneousComponent d f = homogeneousComponent d f := by
  classical
  have hgc : ∀ j, g • homogeneousComponent j f ∈ homogeneousSubmodule (Fin n) k j :=
    fun j => rg_smul_mem_homog hlin g (homogeneousComponent_isHomogeneous j f)
  conv_rhs => rw [← hf g, ← sum_homogeneousComponent f, Finset.smul_sum, map_sum]
  rw [Finset.sum_congr rfl (fun j _ => homogeneousComponent_of_mem (hgc j)), Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [Finset.mem_range, not_lt] at h
    rw [homogeneousComponent_eq_zero (φ := f) (n := d) (by omega), smul_zero]

variable (k n) in
/-- The polynomials of degree below `D`. -/
noncomputable def RGTot (D : ℕ) : Submodule k (MvPolynomial (Fin n) k) :=
  (Finset.range D).sup fun d => homogeneousSubmodule (Fin n) k d

omit [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_tot_succ (D : ℕ) :
    RGTot k n (D + 1) = homogeneousSubmodule (Fin n) k D ⊔ RGTot k n D := by
  rw [RGTot, RGTot, Finset.range_add_one, Finset.sup_insert]

omit [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_tot_zero : RGTot k n 0 = ⊥ := by
  rw [RGTot, Finset.range_zero, Finset.sup_empty]

lemma rg_stab_tot
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1) (D : ℕ) :
    RGStab G (RGTot k n D) := by
  induction D with
  | zero =>
    rw [rg_tot_zero]
    intro g f hf
    rw [Submodule.mem_bot] at hf ⊢; rw [hf, smul_zero]
  | succ D ih => rw [rg_tot_succ]; exact rg_stab_sup (rg_stab_homog hlin D) ih

lemma rg_cr_tot
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    (hcr : ∀ d, RGCR G (homogeneousSubmodule (Fin n) k d)) (D : ℕ) :
    RGCR G (RGTot k n D) := by
  induction D with
  | zero => rw [rg_tot_zero]; exact rg_cr_bot
  | succ D ih =>
    rw [rg_tot_succ]
    exact rg_cr_sup (rg_stab_homog hlin D) (rg_stab_tot hlin D) (hcr D) ih

omit [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_mem_tot {p : MvPolynomial (Fin n) k} {D : ℕ} (h : p.totalDegree < D) :
    p ∈ RGTot k n D := by
  rw [← sum_homogeneousComponent p]
  refine Submodule.sum_mem _ fun j hj => ?_
  rw [Finset.mem_range] at hj
  exact (Finset.le_sup (f := fun d => homogeneousSubmodule (Fin n) k d)
    (Finset.mem_range.2 (by omega))) (homogeneousComponent_isHomogeneous j p)

omit [SMulCommClass G k (MvPolynomial (Fin n) k)] in
lemma rg_mul_mem_nsp {j e : ℕ} {x t : MvPolynomial (Fin n) k}
    (hx : x ∈ RGNsp G (homogeneousSubmodule (Fin n) k j))
    (ht : t ∈ homogeneousSubmodule (Fin n) k e) (htg : ∀ g : G, g • t = t) :
    x * t ∈ RGNsp G (homogeneousSubmodule (Fin n) k (j + e)) := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨g, z, hz, rfl⟩ := hy
    apply Submodule.subset_span
    refine ⟨g, z * t, (show z.IsHomogeneous j from hz).mul ht, ?_⟩
    rw [smul_mul', htg, sub_mul]
  | zero => rw [zero_mul]; exact Submodule.zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c ha

end RGPoly

lemma rg_coeff_scale (s0 s1 : ℂ) (f : MvPolynomial (Fin 2) ℂ) (m : Fin 2 →₀ ℕ) :
    (aeval (![C s0 * X 0, C s1 * X 1] : Fin 2 → MvPolynomial (Fin 2) ℂ) f).coeff m = s0 ^ m 0 * s1 ^ m 1 * f.coeff m := by
  classical
  induction f using MvPolynomial.induction_on' with
  | monomial u a =>
    have h : aeval (![C s0 * X 0, C s1 * X 1] : Fin 2 → MvPolynomial (Fin 2) ℂ) (monomial u a) =
        monomial u (s0 ^ u 0 * s1 ^ u 1 * a) := by
      rw [monomial_eq, monomial_eq, Finsupp.prod_fintype _ _ (by simp), Fin.prod_univ_two]
      simp only [map_mul, map_pow, aeval_C, aeval_X, algebraMap_eq, Matrix.cons_val_zero,
        Matrix.cons_val_one]
      ring
    rw [h, coeff_monomial, coeff_monomial]
    split_ifs with hu
    · subst hu; ring
    · ring
  | add p q hp hq => rw [map_add]; simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply] at *; rw [hp, hq]; ring

#print axioms rg_stab_sup
#print axioms rg_stab_inf
#print axioms rg_cr_bot
#print axioms rg_cr_sup
#print axioms rg_cr_mono
#print axioms rg_nsp_le
#print axioms rg_nsp_mono
#print axioms rg_stab_nsp
#print axioms rg_exists_inv_sub_mem_nsp
#print axioms rg_eq_zero_of_mem_nsp
#print axioms rg_smul_mem_homog
#print axioms rg_stab_homog
#print axioms rg_cr_homog
#print axioms rg_comp_inv
#print axioms rg_tot_succ
#print axioms rg_tot_zero
#print axioms rg_stab_tot
#print axioms rg_cr_tot
#print axioms rg_mem_tot
#print axioms rg_mul_mem_nsp
#print axioms rg_coeff_scale

/-- Hilbert's finiteness theorem for a linearly reductive group. A group `G` acts linearly on a
representation `V = k^n`, that is, by `k`-algebra automorphisms of the polynomial ring `k[V]` that
send each coordinate function to a linear form. If the representations split (every subspace of
a homogeneous component `k[V]_d` that `G` keeps has a complement that `G` also keeps), then the
ring of invariants `k[V]^G` is finitely generated: `k[V]^G = k[f_1, ..., f_s]`. -/
theorem invariant_ring_finitely_generated_of_representations_split
    {k : Type*} [Field k] {n : ℕ} {G : Type*} [Group G]
    [MulSemiringAction G (MvPolynomial (Fin n) k)] [SMulCommClass G k (MvPolynomial (Fin n) k)]
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) k).IsHomogeneous 1)
    (hsplit : ∀ (d : ℕ) (W : Submodule k (MvPolynomial (Fin n) k)),
      W ≤ homogeneousSubmodule (Fin n) k d → (∀ g : G, ∀ f ∈ W, g • f ∈ W) →
      ∃ W' : Submodule k (MvPolynomial (Fin n) k), W' ≤ homogeneousSubmodule (Fin n) k d ∧
        (∀ g : G, ∀ f ∈ W', g • f ∈ W') ∧ W ⊓ W' = ⊥ ∧
        W ⊔ W' = homogeneousSubmodule (Fin n) k d) :
    (FixedPoints.subalgebra k (MvPolynomial (Fin n) k) G).FG := by
  classical
  have hcr := rg_cr_homog hsplit
  have hst := rg_stab_homog hlin
  let S : Set (MvPolynomial (Fin n) k) := {p | (∀ g : G, g • p = p) ∧
    ∃ e, 0 < e ∧ p ∈ homogeneousSubmodule (Fin n) k e}
  obtain ⟨T, hTS, hspan⟩ := (Submodule.fg_span_iff_fg_span_finset_subset S).1
    (IsNoetherian.noetherian (Submodule.span (MvPolynomial (Fin n) k) S))
  refine ⟨T, le_antisymm ?_ ?_⟩
  · rw [Algebra.adjoin_le_iff]
    intro t ht
    exact FixedPoints.mem_subalgebra.2 (hTS ht).1
  have key : ∀ d, ∀ h ∈ homogeneousSubmodule (Fin n) k d, (∀ g : G, g • h = h) →
      h ∈ Algebra.adjoin k (T : Set (MvPolynomial (Fin n) k)) := by
    intro d
    induction d using Nat.strong_induction_on with
    | _ d ih =>
    intro h hd hg
    rcases Nat.eq_zero_or_pos d with rfl | hdpos
    · have hC : h = C (h.coeff 0) := by
        rw [← homogeneousComponent_zero, homogeneousComponent_eq_self hd]
      rw [hC, ← algebraMap_eq]
      exact Subalgebra.algebraMap_mem _ _
    have hhS : h ∈ Submodule.span (MvPolynomial (Fin n) k) (T : Set (MvPolynomial (Fin n) k)) :=
      hspan ▸ Submodule.subset_span ⟨hg, d, hdpos, hd⟩
    obtain ⟨c, -, hc⟩ := Submodule.mem_span_finset.1 hhS
    let good : MvPolynomial (Fin n) k → Prop := fun y =>
      ∃ b ∈ Algebra.adjoin k (T : Set (MvPolynomial (Fin n) k)), (∀ g : G, g • b = b) ∧
        y - b ∈ RGNsp G (homogeneousSubmodule (Fin n) k d)
    have hadd : ∀ y z, good y → good z → good (y + z) := by
      rintro y z ⟨b, hb, hbg, hbn⟩ ⟨b', hb', hb'g, hb'n⟩
      refine ⟨b + b', Subalgebra.add_mem _ hb hb', fun g => by rw [smul_add, hbg, hb'g], ?_⟩
      have : y + z - (b + b') = (y - b) + (z - b') := by abel
      rw [this]
      exact Submodule.add_mem _ hbn hb'n
    have hzero : good 0 := ⟨0, Subalgebra.zero_mem _, fun g => smul_zero g, by
      rw [sub_zero]; exact Submodule.zero_mem _⟩
    have hsum : h = ∑ t ∈ T, ∑ j ∈ Finset.range ((c t).totalDegree + 1),
        homogeneousComponent d (homogeneousComponent j (c t) * t) := by
      conv_lhs => rw [← homogeneousComponent_eq_self hd, ← hc]
      rw [map_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [smul_eq_mul]
      conv_lhs => rw [← sum_homogeneousComponent (c t)]
      rw [Finset.sum_mul, map_sum]
    have hgood : good h := by
      rw [hsum]
      refine Finset.sum_induction _ good hadd hzero fun t ht => ?_
      obtain ⟨htg, e, hepos, he⟩ := hTS ht
      refine Finset.sum_induction _ good hadd hzero fun j _ => ?_
      have hmem : homogeneousComponent j (c t) * t ∈ homogeneousSubmodule (Fin n) k (j + e) :=
        (homogeneousComponent_isHomogeneous j (c t)).mul he
      rw [homogeneousComponent_of_mem hmem]
      split_ifs with hje
      · obtain ⟨a, ha, hag, han⟩ := rg_exists_inv_sub_mem_nsp (hcr j) (hst j)
          (homogeneousComponent_isHomogeneous j (c t))
        refine ⟨a * t, Subalgebra.mul_mem _ (ih j (by omega) a ha hag)
          (Algebra.subset_adjoin ht), fun g => by rw [smul_mul', hag, htg], ?_⟩
        rw [← sub_mul, hje]
        exact rg_mul_mem_nsp han he htg
      · exact hzero
    obtain ⟨b, hb, hbg, hbn⟩ := hgood
    have h0 := rg_eq_zero_of_mem_nsp (hcr d) (hst d) hbn (fun g => by rw [smul_sub, hg, hbg])
    rw [sub_eq_zero] at h0
    rw [h0]; exact hb
  intro f hf
  rw [← sum_homogeneousComponent f]
  exact Subalgebra.sum_mem _ fun d _ => key d _ (homogeneousComponent_isHomogeneous d f)
    (rg_comp_inv hlin (FixedPoints.mem_subalgebra.1 hf) d)

/-- Invariants separate disjoint closed invariant sets. Over an algebraically closed field `K`,
let `G` act linearly on `V = K^n` with every representation in `K[V]` splitting, as above. If
`Z₁` and `Z₂` are closed sets cut out by ideals that `G` keeps, and `Z₁` and `Z₂` do not meet, then
some invariant polynomial is `0` at every point of `Z₁` and `1` at every point of `Z₂`. -/
theorem invariant_separates_disjoint_closed_invariant_sets
    {K : Type*} [Field K] [IsAlgClosed K] {n : ℕ} {G : Type*} [Group G]
    [MulSemiringAction G (MvPolynomial (Fin n) K)] [SMulCommClass G K (MvPolynomial (Fin n) K)]
    (hlin : ∀ (g : G) (i : Fin n), (g • X i : MvPolynomial (Fin n) K).IsHomogeneous 1)
    (hsplit : ∀ (d : ℕ) (W : Submodule K (MvPolynomial (Fin n) K)),
      W ≤ homogeneousSubmodule (Fin n) K d → (∀ g : G, ∀ f ∈ W, g • f ∈ W) →
      ∃ W' : Submodule K (MvPolynomial (Fin n) K), W' ≤ homogeneousSubmodule (Fin n) K d ∧
        (∀ g : G, ∀ f ∈ W', g • f ∈ W') ∧ W ⊓ W' = ⊥ ∧
        W ⊔ W' = homogeneousSubmodule (Fin n) K d)
    (I₁ I₂ : Ideal (MvPolynomial (Fin n) K))
    (hI₁ : ∀ g : G, ∀ f ∈ I₁, g • f ∈ I₁) (hI₂ : ∀ g : G, ∀ f ∈ I₂, g • f ∈ I₂)
    (hdisj : Disjoint (zeroLocus K I₁) (zeroLocus K I₂)) :
    ∃ f ∈ FixedPoints.subalgebra K (MvPolynomial (Fin n) K) G,
      (∀ x ∈ zeroLocus K I₁, eval x f = 0) ∧ (∀ x ∈ zeroLocus K I₂, eval x f = 1) := by
  classical
  have hcr := rg_cr_homog hsplit
  have htop : I₁ ⊔ I₂ = ⊤ := by
    have h0 : zeroLocus K (I₁ ⊔ I₂) = ∅ := by
      apply Set.eq_empty_of_forall_notMem
      intro x hx
      exact Set.disjoint_left.1 hdisj (zeroLocus_anti_mono le_sup_left hx)
        (zeroLocus_anti_mono le_sup_right hx)
    rw [← Ideal.radical_eq_top, ← vanishingIdeal_zeroLocus_eq_radical (K := K), h0,
      vanishingIdeal_empty]
  have h1 : (1 : MvPolynomial (Fin n) K) ∈ I₁ ⊔ I₂ := htop ▸ Submodule.mem_top
  obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 h1
  have hMs := rg_stab_tot hlin (a.totalDegree + b.totalDegree + 1)
  have hMc := rg_cr_tot hlin hcr (a.totalDegree + b.totalDegree + 1)
  have hU₁s : RGStab G (I₁.restrictScalars K ⊓ RGTot K n (a.totalDegree + b.totalDegree + 1)) :=
    rg_stab_inf hI₁ hMs
  have hU₂s : RGStab G (I₂.restrictScalars K ⊓ RGTot K n (a.totalDegree + b.totalDegree + 1)) :=
    rg_stab_inf hI₂ hMs
  obtain ⟨a', ha'U, ha'g, ha'n⟩ := rg_exists_inv_sub_mem_nsp (rg_cr_mono hMc inf_le_right hU₁s)
    hU₁s (x := a) ⟨ha, rg_mem_tot (by omega)⟩
  obtain ⟨b', hb'U, hb'g, hb'n⟩ := rg_exists_inv_sub_mem_nsp (rg_cr_mono hMc inf_le_right hU₂s)
    hU₂s (x := b) ⟨hb, rg_mem_tot (by omega)⟩
  have hz : 1 - a' - b' = 0 := by
    refine rg_eq_zero_of_mem_nsp hMc hMs ?_ (fun g => by rw [smul_sub, smul_sub, smul_one,
      ha'g, hb'g])
    have : 1 - a' - b' = (a - a') + (b - b') := by linear_combination -hab
    rw [this]
    exact Submodule.add_mem _ (rg_nsp_mono inf_le_right ha'n) (rg_nsp_mono inf_le_right hb'n)
  refine ⟨a', FixedPoints.mem_subalgebra.2 ha'g, fun x hx => ?_, fun x hx => ?_⟩
  · exact (mem_zeroLocus_iff.1 hx) a' ha'U.1
  · have ha'eq : a' = 1 - b' := by linear_combination -hz
    have hb0 : eval x b' = 0 := (mem_zeroLocus_iff.1 hx) b' hb'U.1
    rw [ha'eq, map_sub, map_one, hb0, sub_zero]

/-- The unit change: the nonzero number `t` acts on the plane by `t.(x, y) = (tx, y/t)`. A
polynomial in `x, y` over `ℂ` gives the same answer after every unit change exactly when it is a
polynomial in `xy`: the invariant ring is `ℂ[xy]`. -/
theorem unit_change_invariants_are_polynomials_in_xy (f : MvPolynomial (Fin 2) ℂ) :
    (∀ t : ℂˣ, aeval ![C (t : ℂ) * X 0, C ((t⁻¹ : ℂˣ) : ℂ) * X 1] f = f) ↔
      f ∈ Algebra.adjoin ℂ {(X 0 * X 1 : MvPolynomial (Fin 2) ℂ)} := by
  classical
  constructor
  · intro hf
    have hm : ∀ m ∈ f.support, m 0 = m 1 := by
      intro m hm
      have h2 : (aeval (![C ((Units.mk0 (2 : ℂ) two_ne_zero : ℂˣ) : ℂ) * X 0,
          C (((Units.mk0 (2 : ℂ) two_ne_zero)⁻¹ : ℂˣ) : ℂ) * X 1] : Fin 2 → MvPolynomial (Fin 2) ℂ)
          f).coeff m = f.coeff m := by
        rw [hf]
      rw [rg_coeff_scale] at h2
      have hc : f.coeff m ≠ 0 := mem_support_iff.1 hm
      have h3 : ((Units.mk0 (2 : ℂ) two_ne_zero : ℂˣ) : ℂ) ^ m 0 *
          (((Units.mk0 (2 : ℂ) two_ne_zero)⁻¹ : ℂˣ) : ℂ) ^ m 1 = 1 :=
        mul_right_cancel₀ hc (h2.trans (one_mul _).symm)
      simp only [Units.val_inv_eq_inv_val, Units.val_mk0, inv_pow] at h3
      have h4 : (2 : ℂ) ^ m 0 = 2 ^ m 1 := by
        have h5 : (2 : ℂ) ^ m 1 ≠ 0 := pow_ne_zero _ two_ne_zero
        field_simp at h3
        exact h3
      have h5 : (2 : ℕ) ^ m 0 = 2 ^ m 1 := by exact_mod_cast h4
      exact Nat.pow_right_injective le_rfl h5
    rw [f.as_sum]
    refine Subalgebra.sum_mem _ fun m hmem => ?_
    have hmon : monomial m (f.coeff m) = C (f.coeff m) * (X 0 * X 1) ^ (m 0) := by
      rw [monomial_eq, Finsupp.prod_fintype _ _ (by simp), Fin.prod_univ_two, ← hm m hmem,
        mul_pow]
    rw [hmon, ← algebraMap_eq]
    exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _)
      (Subalgebra.pow_mem _ (Algebra.subset_adjoin rfl) _)
  · intro hf t
    have hle : Algebra.adjoin ℂ {(X 0 * X 1 : MvPolynomial (Fin 2) ℂ)} ≤
        AlgHom.equalizer (aeval ![C (t : ℂ) * X 0, C ((t⁻¹ : ℂˣ) : ℂ) * X 1])
          (AlgHom.id ℂ (MvPolynomial (Fin 2) ℂ)) := by
      rw [Algebra.adjoin_le_iff, Set.singleton_subset_iff]
      rw [SetLike.mem_coe, AlgHom.mem_equalizer, AlgHom.id_apply, map_mul, aeval_X, aeval_X]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [show C (t : ℂ) * X 0 * (C ((t⁻¹ : ℂˣ) : ℂ) * X 1) =
          C ((t : ℂ) * ((t⁻¹ : ℂˣ) : ℂ)) * (X 0 * X 1 : MvPolynomial (Fin 2) ℂ) by
            rw [map_mul]; ring, Units.mul_inv, map_one, one_mul]
    exact hle hf

-- The rod: 2 m at 3 kg per m becomes (200, 3/100) in centimetres; its mass xy = 6 both ways.
example : (2 : ℚ) * 100 = 200 ∧ (200 : ℚ) * (3 / 100) = 6 ∧ (2 : ℚ) * 3 = 6 := by norm_num
-- f = x^2y^2 + x^3 + y at the rod (2, 3) is 47; its weight-0 part R(f) = x^2y^2 is 36;
-- an average over 3 roots of unity also keeps x^3 and gives 36 + 8 = 44.
example : (2 : ℤ) ^ 2 * 3 ^ 2 + 2 ^ 3 + 3 = 47 ∧ (2 : ℤ) ^ 2 * 3 ^ 2 = 36 ∧
    (2 : ℤ) ^ 2 * 3 ^ 2 + 2 ^ 3 = 44 := by norm_num
-- Weights a - b of x^2y^2, x^3, y are 0, 3, -1.
example : ((2 : ℤ) - 2, (3 : ℤ) - 0, (0 : ℤ) - 1) = (0, 3, -1) := by norm_num
-- Weight-0 monomials x^a y^b of degree d = 0..8 number 1, 0, 1, 0, 1, 0, 1, 0, 1: the powers of xy.
example : (List.range 9).map (fun d => ((Finset.range (d + 1)).filter (fun a => 2 * a = d)).card) =
    [1, 0, 1, 0, 1, 0, 1, 0, 1] := by decide
-- The separating function: (1/3)(xy - 1) + x(xy - 1)(xy - 4) = x^3y^2 - 5x^2y + (1/3)xy + 4x - 1/3.
example (x y : ℚ) : (1 / 3) * (x * y - 1) + x * (x * y - 1) * (x * y - 4) =
    x ^ 3 * y ^ 2 - 5 * x ^ 2 * y + (1 / 3) * x * y + 4 * x - 1 / 3 := by ring
-- f1 at (1, 2) and (2, 1) is -5/3 and -11/3; R(f1) = (1/3)(xy - 1) is 1/3 at both.
example : (1 / 3 : ℚ) * (1 * 2 - 1) + 1 * (1 * 2 - 1) * (1 * 2 - 4) = -5 / 3 ∧
    (1 / 3 : ℚ) * (2 * 1 - 1) + 2 * (2 * 1 - 1) * (2 * 1 - 4) = -11 / 3 ∧
    (1 / 3 : ℚ) * (1 * 2 - 1) = 1 / 3 ∧ (1 / 3 : ℚ) * (2 * 1 - 1) = 1 / 3 := by norm_num
-- The shears x -> x + y and y -> x + y fix the discriminant b^2 - 4ac of ax^2 + bxy + cy^2.
example (a b c : ℚ) : (b + 2 * a) ^ 2 - 4 * a * (a + b + c) = b ^ 2 - 4 * a * c := by ring
example (a b c : ℚ) : (b + 2 * c) ^ 2 - 4 * (a + b + c) * c = b ^ 2 - 4 * a * c := by ring
-- x^2 + 5xy + 6y^2 = (x + 2y)(x + 3y) has discriminant 25 - 24 = 1; after x -> x + 2y it is
-- (1, 9, 20), discriminant 81 - 80 = 1; (x + y)^2 has discriminant 0.
example (x y : ℚ) : x ^ 2 + 5 * x * y + 6 * y ^ 2 = (x + 2 * y) * (x + 3 * y) := by ring
example (x y : ℚ) : (x + 2 * y) ^ 2 + 5 * (x + 2 * y) * y + 6 * y ^ 2 =
    x ^ 2 + 9 * x * y + 20 * y ^ 2 := by ring
example : (5 : ℤ) ^ 2 - 4 * 1 * 6 = 1 ∧ (9 : ℤ) ^ 2 - 4 * 1 * 20 = 1 ∧
    (2 : ℤ) ^ 2 - 4 * 1 * 1 = 0 := by norm_num
-- Over F_7, xy takes 7 values, and the fibre over 0 has 13 = 1 + 6 + 6 points.
example : (Finset.univ.image (fun p : ZMod 7 × ZMod 7 => p.1 * p.2)).card = 7 := by decide
example : (Finset.univ.filter (fun p : ZMod 7 × ZMod 7 => p.1 * p.2 = 0)).card = 13 := by decide
-- G_a over F_7: the nonzero vectors that [[1, 1], [0, 1]] keeps on their line are the 6 nonzero
-- points of the line through (1, 0): 1 kept line of 8.
example : (Finset.univ.filter (fun v : ZMod 7 × ZMod 7 =>
    v ≠ 0 ∧ ∃ s : ZMod 7, (v.1 + v.2, v.2) = (s * v.1, s * v.2))).card = 6 := by decide
-- House example over F_3: |GL_2(F_3)| = 48, and (trace, det) takes all 9 values on the 81 matrices.
example : (Finset.univ.filter (fun g : Fin 2 → Fin 2 → ZMod 3 =>
    g 0 0 * g 1 1 - g 0 1 * g 1 0 ≠ 0)).card = 48 := by decide
example : ∀ t d : ZMod 3, ∃ g : Fin 2 → Fin 2 → ZMod 3,
    g 0 0 + g 1 1 = t ∧ g 0 0 * g 1 1 - g 0 1 * g 1 0 = d := by decide
-- Conjugating by diag(1/10, 1) turns [[1, 1], [0, 1]] into [[1, 1/10], [0, 1]].
example : !![(1 / 10 : ℚ), 0; 0, 1] * !![1, 1; 0, 1] * !![10, 0; 0, 1] = !![1, 1 / 10; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

#print axioms invariant_ring_finitely_generated_of_representations_split
#print axioms invariant_separates_disjoint_closed_invariant_sets
#print axioms unit_change_invariants_are_polynomials_in_xy
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'rg_stab_sup' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_stab_inf' depends on axioms: [propext, Quot.sound]
'rg_cr_bot' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_cr_sup' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_cr_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_nsp_le' depends on axioms: [propext, Quot.sound]
'rg_nsp_mono' depends on axioms: [propext, Quot.sound]
'rg_stab_nsp' depends on axioms: [propext, Quot.sound]
'rg_exists_inv_sub_mem_nsp' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_eq_zero_of_mem_nsp' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_smul_mem_homog' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_stab_homog' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_cr_homog' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_comp_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_tot_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_tot_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_stab_tot' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_cr_tot' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_mem_tot' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_mul_mem_nsp' depends on axioms: [propext, Classical.choice, Quot.sound]
'rg_coeff_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'invariant_ring_finitely_generated_of_representations_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'invariant_separates_disjoint_closed_invariant_sets' depends on axioms: [propext, Classical.choice, Quot.sound]
'unit_change_invariants_are_polynomials_in_xy' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what does the Reynolds operator keep if the mixed term $`xy`$ is added to $`f`$? Add `(1, 1): F(1)` to `f`. The lines print $`R(f) = x^2y^2 + xy`$, value 42 at the rod, and circle averages 42.000000 over 8 points and 50.000000 over 3. The assert pinned to 44 then stops the run.
> - Guess first: do the $`\mathrm{SL}_2`$ invariants stay one per even degree? Change `range(7)` to `range(9)` in the degree loop. The line prints `[1, 0, 1, 0, 1, 0, 1, 0, 1]`: $`(b^2 - 4ac)^4`$ arrives in degree 8. The assert pinned to degrees 0 to 6 then stops the run.
> - Guess first: how many orbits over $`\mathbb{F}_{11}`$? Set `p = 11`. The lines print 13 orbits of $`\mathrm{G}_m`$ over 11 values of $`xy`$, fibre sizes 1, 10, 10, and 21 orbits of $`\mathrm{G}_a`$ with 11 closed ones over $`y = 0`$; 1 of 12 lines is kept. The assert pinned to sizes 1, 6, 6 stops the run.

---

## The usual mistake

> [!warning]
> **Reading the quotient as the set of all orbits.** The quotient has one point per closed orbit. For the unit change over $`\mathbb{F}_7`$ there are 9 orbits but 7 points: the punctured axes have the origin in their closure, so every invariant agrees on all three. A zero-density rod and the origin are the same point of the quotient.
>
> - **Averaging over too few group members.** An average over 3 roots of unity keeps the weight-3 term and gives 44.000000 at the rod instead of 36.000000.
> - **Forgetting the group must be reductive.** For $`\mathrm{G}_a`$, 1 of 8 lines over $`\mathbb{F}_7`$ is kept and has no kept complement, and 7 closed orbits share the value $`y = 0`$.
> - **Testing the diagonal cocharacter alone.** The form $`(x + y)^2`$ shows weights 2, 0, −2 under $`\mathrm{diag}(t, 1/t)`$, yet its discriminant is 0 and it is in the nullcone; after $`x \mapsto x - y`$ it is $`x^2`$.
> - **Carrying the Reynolds operator into characteristic $`p`$.** In characteristic 2 the span of $`x^2`$ and $`y^2`$ is kept by $`\mathrm{SL}_2`$ with no kept complement, so no projection exists; finite generation needs Haboush's theorem instead.

---

## Where you meet it in real life

- **Units and dimensional analysis.** Changing units is a torus acting on measured quantities, and dimensional analysis looks for what it leaves alone. A change of length unit leaves the rod's mass $`xy = 6`$ kg alone: the same in metres and in centimetres.
- **Quantum information.** Three qubits are a vector in an 8-dimensional space, and local operations act on it through three copies of $`\mathrm{SL}_2`$. Invariants of that reductive group, such as Cayley's hyperdeterminant, sort entangled states into classes.
- **Algorithms.** For $`\mathrm{SL}_n \times \mathrm{SL}_n`$ acting on tuples of matrices, operator scaling decides nullcone membership in polynomial time.
- **Moduli spaces.** Mumford built spaces whose points are curves as quotients by reductive groups. Finite generation makes them varieties, and the closed-orbit rule says which curves become one point.

> **Say it back**
> A group is linearly reductive when every kept subspace of every representation has a kept complement; in characteristic 0 the reductive groups, such as tori and $`\mathrm{GL}_n`$, are exactly these. The split gives the Reynolds operator, a projection onto invariants that lets invariant factors pass through; for the unit change it keeps the weight-0 terms. With it, Hilbert's argument shows finitely many invariants generate all invariants, as $`xy`$ does for the rod and $`b^2 - 4ac`$ does for binary quadratics. The same operator separates disjoint closed invariant sets, so the quotient has exactly one point per closed orbit. The Hilbert–Mumford criterion finds the vectors with the origin in their orbit closure by testing one-parameter subgroups.

---

## What this builds on

- [Root data](09-root-data-and-reductive-groups.md): the definition and classification of reductive groups, whose representations this card splits.
- [Tori](06-tori-characters-and-cocharacters.md): characters and cocharacters; the weights of Step 1 are characters, and the Hilbert–Mumford test runs over cocharacters.
- [Quotients by group actions](../06-Schemes%20and%20Modern%20Language/14-geometric-invariant-theory-in-outline.md): the quotient as the spectrum of the invariants, whose finite generation and one-point-per-closed-orbit rule are stated there and proved here.
- [Invariants of a finite group](../01-Polynomial%20Systems/10-invariant-theory-and-molien-series.md): the averaging Reynolds operator and Hilbert's argument, which Step 4 reuses with a projection instead of an average.
- [Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md): the finite generating list of an ideal, the first move of Step 4.
- [Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md): Maschke's splitting for finite groups, which linear reductivity extends to algebraic groups.
- [Linear algebraic groups](01-linear-algebraic-groups.md): the translates of a function span a finite-dimensional kept space, so the Reynolds operator is defined on all of $`k[X]`$.
- [The Nullstellensatz](../01-Polynomial%20Systems/09-nullstellensatz.md): two ideals with no common zero add up to the whole ring, the start of Step 5.

## Where this goes next

- [Representations of sl(2)](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/01-representations-of-sl2.md): binary forms of each degree as ladders of weights; the weights 2, 0, −2 of Step 6 are the ladder for degree 2.
- [Lie group](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/01-lie-groups-and-matrix-groups.md): compact groups such as the circle and $`\mathrm{SU}(2)`$, where Weyl's averaging of Step 2 takes place.
- [Cartan and Iwasawa decompositions](../../23-Differential%20geometry%20and%20Lie%20groups/10-Lie%20and%20Topological%20Groups%20in%20Depth/06-cartan-and-iwasawa-decompositions.md): the compact-torus-compact splitting that the proof of the Hilbert–Mumford criterion rests on.
- [Moment maps](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/12-moment-maps-and-symplectic-reduction.md): reduction by a symmetry in mechanics; for a compact group acting on a projective variety it builds the same space as the quotient here.

Hilbert's argument proves that generators exist but does not find them; how to compute the generators of an invariant ring, and how large their degrees must be, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Hilbert, David. "Ueber die vollen Invariantensysteme." *Mathematische Annalen* 42 (1893): 313–373. [doi:10.1007/BF01444162](https://doi.org/10.1007/BF01444162). The nullcone, and the test by one-parameter subgroups that became the Hilbert–Mumford criterion.
- Mumford, David, John Fogarty, and Frances Kirwan. *Geometric Invariant Theory*, 3rd ed. Springer, 1994 (Ergebnisse der Mathematik 34). [doi:10.1007/978-3-642-57916-5](https://doi.org/10.1007/978-3-642-57916-5). Chapter 1: affine quotients by reductive groups and their closed orbits; chapter 2: the Hilbert–Mumford criterion.
- Dolgachev, Igor. *Lectures on Invariant Theory*. Cambridge University Press, 2003 (LMS Lecture Note Series 296). [doi:10.1017/CBO9780511615436](https://doi.org/10.1017/CBO9780511615436). Chapter 3, "Reductive algebraic groups": linear reductivity, the Reynolds operator and Hilbert's finiteness theorem; chapter 4, "Hilbert's fourteenth problem".
- Nagata, Masayoshi. "On the 14-th Problem of Hilbert." *American Journal of Mathematics* 81, no. 3 (1959). [doi:10.2307/2372927](https://doi.org/10.2307/2372927). A linear action of a non-reductive group whose invariant ring is not finitely generated.
- Haboush, W. J. "Reductive Groups are Geometrically Reductive." *Annals of Mathematics* 102, no. 1 (1975). [doi:10.2307/1970974](https://doi.org/10.2307/1970974). Geometric reductivity in characteristic $`p`$, which restores finite generation there.
