# Jordan decomposition in an algebraic group: every element is a commuting product of a semisimple and a unipotent element, and Kolchin's theorem puts a unipotent group in upper unitriangular form

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Jordan decomposition in an algebraic group

---

## General Overview

One observer stands on a station platform. A second rides a trolley backwards along it at 0.5 m/s, and measures in half-metres and half-seconds, so her numbers are doubled. An event at $`x`$ metres and $`t`$ seconds on the platform is, in her notes, at position $`2x + t`$ and time $`2t`$.

Acting on the column $`(x, t)`$, her change of frame is the matrix `g = [[2, 1], [0, 2]]`. It mixes a **zoom**, every number doubled, with a **boost** (a change to a moving frame), $`x \mapsto x + t/2`$.

The split is exact: `g = [[2, 0], [0, 2]] · [[1, 1/2], [0, 1]]`, a zoom times a boost, and the two commute. Apply it ten times and the zooms multiply while the speeds add: a zoom of 1024 and a boost at 5 m/s.

The zoom is **semisimple**: diagonalisable. The boost is **unipotent**: every eigenvalue is 1. Every invertible matrix splits this way, in one way only, and every homomorphism of algebraic groups (a product-keeping map given by polynomials) keeps the split.

All boosts fix the column $`(1, 0)`$: a length of 1 metre measured at one instant is the same in every frame. Kolchin's theorem says a group made only of unipotent matrices always fixes some nonzero vector.

**Every element of a linear algebraic group over an algebraically closed field is, in exactly one way, a semisimple element times a unipotent element that commute; polynomial homomorphisms keep the two factors; and a group of unipotent matrices fixes a nonzero vector, so one change of basis makes all its members upper unitriangular.**

**What kind of fact this is:** semisimple and unipotent are definitions, and three theorems follow. Existence and uniqueness for one matrix are proved in Why it works. Preservation by polynomial homomorphisms is proved for linear maps and sketched for groups, with a source. Kolchin's theorem is proved from Burnside's theorem, which is stated with its key step and a source.

### The picture: one matrix, two commuting factors

```mermaid
flowchart LR
    G["g = [[2, 1], [0, 2]]<br/>change of frame"] -->|"semisimple part"| S["g_s = [[2, 0], [0, 2]]<br/>zoom: every number doubles"]
    G -->|"unipotent part"| U["g_u = [[1, 1/2], [0, 1]]<br/>boost: 0.5 m/s"]
    S -->|"powers multiply"| S10["g_s^10: zoom 1024"]
    U -->|"powers add speeds"| U10["g_u^10 = [[1, 5], [0, 1]]: 5 m/s"]
```

Zooms multiply like nonzero numbers, the multiplicative group $`\mathrm{G}_m`$. Boosts add their speeds, like the additive group $`\mathrm{G}_a`$ of all numbers.

---

## The formula

A **linear algebraic group** $`G`$ is a group of invertible matrices cut out by polynomial equations ([Linear algebraic groups](01-linear-algebraic-groups.md)). The field $`k`$ is **algebraically closed**: every polynomial over $`k`$ has a root in $`k`$, as over $`\mathbb{C}`$. New on this card:

- A matrix is **semisimple** when some basis makes it diagonal.
- A matrix is **nilpotent** when some power of it is zero.
- A matrix is **unipotent** when it is $`I`$ plus a nilpotent matrix: all its eigenvalues are 1.
- $`g_s`$ and $`g_u`$ are the semisimple and unipotent parts of $`g`$; $`G_s`$ and $`G_u`$ are the sets of semisimple and of unipotent members of $`G`$.
- $`U_n`$ is the group of upper unitriangular $`n \times n`$ matrices: upper triangular, with 1 on every diagonal entry.

Jordan form already gives the **additive** split $`g = g_s + g_n`$: $`g_s`$ semisimple, $`g_n`$ nilpotent, the two commuting. For invertible $`g`$, divide by the semisimple part:

```math
g = g_s\, g_u = g_u\, g_s, \qquad g_u = I + g_s^{-1} g_n, \qquad g_s = f(g) \text{ for a polynomial } f
```

**Read it aloud:** g is its semisimple part times its unipotent part, in either order; the unipotent part is the identity plus the nilpotent part divided by the semisimple part; and the semisimple part is a polynomial in g.

For any homomorphism $`\varphi`$ of algebraic groups, and for any group $`G`$ of unipotent matrices:

```math
\varphi(g)_s = \varphi(g_s), \quad \varphi(g)_u = \varphi(g_u); \qquad \text{all } u \in G \text{ unipotent} \ \Rightarrow\ \exists\, v \neq 0:\ u v = v \text{ for all } u \in G \ \Rightarrow\ P^{-1} G P \subseteq U_n
```

**Read it aloud:** a homomorphism sends each part to the matching part; and a group of unipotent matrices fixes a nonzero vector, so some change of basis P puts the whole group inside the upper unitriangular matrices.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`p`$, $`\mathbb{F}_p`$ | the field, algebraically closed; its characteristic; the whole numbers mod $`p`$ | $`\mathbb{C}`$ (entries in $`\mathbb{Q}`$); $`p`$ = 2, 3, 5, 7 | in characteristic $`p`$, unipotent orders become powers of $`p`$ |
| $`g`$, $`I`$, $`x`$, $`t`$ | the element being split; the identity matrix; position (m) and time (s); later $`t`$ is also a polynomial's variable | `[[2, 1], [0, 2]]` | a bigger corner entry: a faster boost |
| $`g_s`$ | semisimple part: the stretch | `[[2, 0], [0, 2]]`, the zoom | larger eigenvalues: faster growth of powers |
| $`g_u`$ | unipotent part: the shear | `[[1, 1/2], [0, 1]]`, the boost | its powers grow like $`n`$, not like $`2^n`$ |
| $`g_n`$, $`\lambda`$, $`\lambda_i`$, $`m_i`$, $`N`$ | nilpotent part of the additive split, $`g - g_s`$; an eigenvalue; each eigenvalue in turn and the size of its piece; a nilpotent matrix | `[[0, 1], [0, 0]]`; $`\lambda = 2`$, $`m_1 = 2`$ | — |
| $`f(t)`$, $`q(t)`$ | a polynomial with $`f(g) = g_s`$; the characteristic polynomial with repeated factors removed | $`f(t) = 2 + (t - 2)^2/2`$ and $`q(t) = t^2 - 6t + 8`$ for $`\rho(g)`$ | — |
| $`\varphi`$, $`\rho`$, $`C`$, $`\tau_g`$, $`L`$ | a polynomial homomorphism; a 3-dimensional representation $`\rho(g) = C\,(g \oplus \det g)\,C^{-1}`$; its basis change; right translation by $`g`$ on functions; Step 3's linear map | $`C`$ = `[[1, 0, 1], [0, 1, 1], [0, 0, 1]]`; also $`\mathrm{Sym}^2`$ and $`\det`$ | — |
| $`G`$, $`G_s`$, $`G_u`$, $`A`$, $`R`$, $`S`$ | an algebraic group; its semisimple and unipotent members; Burnside's fold: the span of all products, and two members of it | $`\mathrm{GL}_2(\mathbb{F}_3)`$: 48, 32 and 9 members | — |
| $`U_n`$, $`E_{ij}`$, $`e_j`$ | upper unitriangular group; the matrix with a single 1 in row $`i`$, column $`j`$; the $`j`$-th basis vector | $`U_3(\mathbb{F}_2)`$, 8 members, all fixing $`e_1`$ | $`n`$ up: longer chains of commutators |
| $`\mathrm{G}_m`$, $`\mathrm{G}_a`$, $`B`$, $`T`$ | nonzero numbers under multiplication; numbers under addition; the upper triangular and the diagonal members of $`\mathrm{GL}_2`$ | zooms; boosts; $`B(\mathbb{F}_3)`$ has 12 members, 3 unipotent | — |
| $`V`$, $`n`$, $`W`$, $`y`$, $`z`$, $`v`$, $`P`$ | the space $`k^n`$ the matrices act on, and its dimension; a second space, or a subspace kept by $`G`$; Step 3's matrices on $`V`$ and $`W`$; a common fixed vector; the change of basis Kolchin gives | $`n = 3`$; $`v_1`$ = (0, 1, 1) over $`\mathbb{F}_2`$ | — |
| $`h`$, $`d`$, $`s'`$, $`u'`$, $`a`$, $`b`$ | the counterexamples in What breaks | `[[1, 1], [0, 2]]`, diag(1, 2); `[[1, 1], [-2, 2]]`, `[[1, 0], [1, 1]]`; `[[1, 1], [0, 1]]`, `[[1, 0], [1, 1]]` | — |

### When it holds

- **The two factors commute.** Drop it and the split is no longer unique: $`s'u' = g`$ too, but $`s'`$ has trace (sum of diagonal entries) 3, so it lacks $`g`$'s eigenvalues 2 and 2.
- **Semisimple means diagonalisable over the algebraic closure.** Over $`\mathbb{R}`$, the quarter-turn `[[0, -1], [1, 0]]` has no real eigenvector, yet it is semisimple: over $`\mathbb{C}`$ it is diagonal with entries $`i`$ and $`-i`$.
- **Every member of the group is unipotent, for Kolchin.** The unipotent $`a`$ and $`b`$ generate a group containing $`ab`$, of trace 3, and they share no fixed vector.
- **The field's characteristic changes orders, not the theorem.** In characteristic $`p`$ the split still exists and is unique. A unipotent element then has order a power of $`p`$, and a semisimple one has order prime to $`p`$.

---

## Why it works

### Step 0: stretch and shear separate because they commute

On each eigenvalue's piece of space, $`g`$ is a stretch $`\lambda I`$ plus a shear. The stretch is invertible, so the sum becomes a product: $`g = g_s (I + g_s^{-1} g_n)`$. Commuting makes the split unique, because only zero is both diagonalisable and nilpotent.

### Step 1: existence and uniqueness for one matrix

Existence. Take the additive split $`g = g_s + g_n`$ from [Jordan form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/10-jordan-canonical-form.md). Since $`g`$ is invertible, no eigenvalue is 0, so $`g_s`$ is invertible. Set $`g_u = I + g_s^{-1} g_n`$. Then $`g_s g_u = g_s + g_n = g`$.

$`g_s^{-1}`$ commutes with $`g_n`$, so $`(g_s^{-1} g_n)^m = g_s^{-m} g_n^m`$, which is 0 once $`g_n^m = 0`$. So $`g_u`$ is unipotent, and it commutes with $`g_s`$.

Uniqueness. Suppose $`g = s u = u s`$ with $`s`$ semisimple and $`u`$ unipotent. Then $`g = s + s(u - I)`$, and $`s(u - I)`$ is nilpotent and commutes with $`s`$. That is an additive split, and the additive split is unique.

<details>
<summary>Detailed proof: the additive split is unique</summary>

Step 2 shows $`g_s = f(g)`$ for a polynomial $`f`$. Let $`g = s + n`$ be any second split with $`s`$ semisimple, $`n`$ nilpotent and $`sn = ns`$.

Then $`s`$ commutes with $`g = s + n`$, so it commutes with every polynomial in $`g`$, in particular with $`g_s`$ and with $`g_n = g - g_s`$.

Two commuting diagonalisable matrices can be diagonalised in one basis, so $`g_s - s`$ is diagonalisable. Two commuting nilpotent matrices have a nilpotent difference: in $`(n - g_n)^m`$, expanded by the binomial theorem, every term has a high power of one of them once $`m`$ is large. So $`g_s - s = n - g_n`$ is both diagonalisable and nilpotent. Its eigenvalues are all 0 and it is diagonal in some basis, so it is 0.

</details>

### Step 2: the semisimple part is a polynomial in g

Let $`g`$'s eigenvalues be $`\lambda_i`$, with $`m_i`$ the size of $`\lambda_i`$'s piece. The Chinese remainder theorem for polynomials gives one $`f`$ with $`f(t) \equiv \lambda_i`$ modulo $`(t - \lambda_i)^{m_i}`$ for every $`i`$. On $`\lambda_i`$'s piece, $`(g - \lambda_i I)^{m_i} = 0`$ ([Generalised eigenvectors](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/09-generalised-eigenvectors.md)), so $`f(g)`$ acts there as $`\lambda_i`$. That is $`g_s`$.

For the 2 × 2 frame change $`g`$, the only eigenvalue is 2, so $`f(t) = 2`$ and $`g_s = 2I`$. A richer case is the 3 × 3 representation (a polynomial homomorphism into invertible matrices) $`\rho(g) = C\,(g \oplus \det g)\,C^{-1}`$, where $`g \oplus \det g`$ is the block matrix with $`g`$ in the top corner and $`\det g = 4`$ below it:

- $`\rho(g)`$ = `[[2, 1, 1], [0, 2, 2], [0, 0, 4]]`, with characteristic polynomial $`t^3 - 8t^2 + 20t - 16 = (t - 2)^2 (t - 4)`$.
- The conditions are $`f \equiv 2`$ modulo $`(t - 2)^2`$ and $`f(4) = 4`$. Try $`f(t) = 2 + c\,(t - 2)^2`$: then $`f(4) = 2 + 4c = 4`$, so $`c = 1/2`$.
- $`f(\rho(g))`$ = `[[2, 0, 2], [0, 2, 2], [0, 0, 4]]`.

A machine finds $`g_s`$ without eigenvalues. Let $`q(t)`$ be the characteristic polynomial with repeated factors removed, here $`t^2 - 6t + 8`$. Newton's iteration $`s \leftarrow s - q(s)\, q'(s)^{-1}`$, started at $`s = \rho(g)`$, reaches $`q(s) = 0`$ in one step, at the same matrix. The checks use this road.

### Step 3: linear maps that respect g respect both parts

**Lemma.** Let $`y`$ act on a space $`V`$ and $`z`$ on a space $`W`$, and let $`L : V \to W`$ be linear with $`L y = z L`$. Then $`L y_s = z_s L`$ and $`L y_u = z_u L`$.

Proof. The block matrix $`y \oplus z`$ acts on pairs $`(v, w)`$. Its parts are $`y_s \oplus z_s`$ and $`y_u \oplus z_u`$, by uniqueness, since those are commuting, semisimple and unipotent. The graph $`\{(v, Lv)\}`$ is mapped into itself by $`y \oplus z`$, because $`(yv, zLv) = (yv, L yv)`$. So does every polynomial in $`y \oplus z`$, including $`y_s \oplus z_s`$ (Step 2). So $`(y_s v, z_s L v)`$ is on the graph: $`z_s L v = L y_s v`$.

Consequences, each by the lemma or by uniqueness:

- The parts keep every subspace that $`y`$ keeps, and act on quotients as the parts of the quotient action.
- For direct sums, tensor products and duals, the parts are the sums, tensor products and duals of the parts.
- On the example: $`\mathrm{Sym}^2(g)`$, the action on $`e_1^2, e_1 e_2, e_2^2`$, is `[[4, 2, 1], [0, 4, 4], [0, 0, 4]]`. Its split is $`4I`$ times `[[1, 1/2, 1/4], [0, 1, 1], [0, 0, 1]]`, which is exactly $`\mathrm{Sym}^2(g_s)`$ times $`\mathrm{Sym}^2(g_u)`$. And $`\det g = 4 = \det g_s \cdot \det g_u = 4 \times 1`$.

### Step 4: the split lives inside the group, and ignores the embedding (sketched)

If $`G`$ is a closed subgroup of $`\mathrm{GL}_n`$ and $`g \in G`$, then $`g_s`$ and $`g_u`$ are in $`G`$. And for any polynomial homomorphism $`\varphi : G \to H`$, $`\varphi(g)_s = \varphi(g_s)`$.

The key is the **regular representation**: $`G`$ acting on its own coordinate ring $`k[G]`$ by right translation $`\tau_g\, F(x) = F(xg)`$. Every function lies in a finite-dimensional subspace that the translations keep ([Linear algebraic groups](01-linear-algebraic-groups.md), Step 5), so $`\tau_g`$ has parts $`(\tau_g)_s`$ and $`(\tau_g)_u`$ by Step 3.

<details>
<summary>Sketch: why the parts of translation are translations</summary>

Start in $`\mathrm{GL}_n`$. Its coordinate ring is built from the matrix entries and $`1/\det`$: direct sums, tensor products and subquotients of the standard action and its dual. By Step 3, the parts of $`\tau_g`$ are then $`\tau_{g_s}`$ and $`\tau_{g_u}`$.

$`G`$ is exactly the set of $`x`$ in $`\mathrm{GL}_n`$ whose right translation keeps the ideal of polynomials vanishing on $`G`$. Right translation by $`g`$ keeps that ideal, so by Step 3 its semisimple part $`\tau_{g_s}`$ keeps it too, and $`g_s \in G`$. The same holds for $`g_u`$.

A homomorphism $`\varphi`$ pulls functions on $`H`$ back to $`G`$ by a linear map that turns translation by $`\varphi(g)`$ into translation by $`g`$, so Step 3 applies, and every faithful representation gives the same parts. Humphreys (section 15.3) and Springer (section 2.4) give the full proof.

</details>

The representation $`\rho`$ above is faithful (one to one). Its parts are $`\rho(g_s)`$, Step 2's $`f(\rho(g))`$, and $`\rho(g_u)`$ = `[[1, 1/2, -1/2], [0, 1, 0], [0, 0, 1]]`, exactly what Newton's iteration finds from $`\rho(g)`$ alone.

So $`G_s`$ and $`G_u`$ are well defined in every linear algebraic group. $`G_u`$ is closed; $`G_s`$ need not be a subgroup. For a commutative $`G`$, both are closed subgroups and $`G = G_s \times G_u`$. For example, the matrices `[[a, b], [0, a]]` with $`a \neq 0`$ form $`\mathrm{G}_m \times \mathrm{G}_a`$: zoom times boost.

### Step 5: in characteristic p the split is the split of the order

Let the characteristic be a prime $`p`$. For a nilpotent $`N`$ and $`I`$, which commute, the binomial theorem gives $`(I + N)^{p^m} = I + N^{p^m}`$, since every middle binomial coefficient is a multiple of $`p`$. Once $`p^m \ge n`$ that is $`I`$. So a unipotent element has order a power of $`p`$:

- `[[1, 1], [0, 1]]` has order 2, 3, 5 and 7 over $`\mathbb{F}_2`$, $`\mathbb{F}_3`$, $`\mathbb{F}_5`$, $`\mathbb{F}_7`$.
- A semisimple element of finite order $`m`$ has order prime to $`p`$. If $`p`$ divided $`m`$, then $`g^{m/p}`$ would be semisimple with every eigenvalue a root of $`t^p - 1 = (t - 1)^p`$, so equal to $`I`$, and the order would be smaller than $`m`$.

In a finite group, the two parts are then powers of $`g`$ itself. Over $`\mathbb{F}_3`$ our $`g`$ has order 6 = 2 × 3. The power $`g^3`$ kills the 3-part and keeps the 2-part, and $`g^4`$ does the opposite:

- $`g^3`$ = `[[2, 0], [0, 2]]` = $`g_s`$.
- $`g^4`$ = `[[1, 2], [0, 1]]` = $`g_u`$, since 1/2 is 2 modulo 3.

Enumeration confirms it on the house example. $`\mathrm{GL}_2(\mathbb{F}_3)`$ has 48 members: 32 semisimple, 9 unipotent ($`I`$ is both) and 8 neither. Every one of the 48 has exactly one commuting split. The upper triangular group $`B`$ has 3 unipotent members out of 12.

### Step 6: Kolchin's theorem

**Theorem.** Let $`k`$ be algebraically closed, $`V = k^n`$ with $`n \ge 1`$, and $`G`$ a group of $`n \times n`$ matrices, every one unipotent. Then some $`v \neq 0`$ has $`uv = v`$ for every $`u \in G`$.

Proof, by induction on $`n`$. For $`n = 1`$ the only unipotent matrix is $`(1)`$. For larger $`n`$, two cases.

1. **Some subspace $`W`$, neither 0 nor $`V`$, is mapped into itself by every member of $`G`$.** On $`W`$ every member is still unipotent: its eigenvalues there are among those on $`V`$. By induction some nonzero $`v`$ in $`W`$ is fixed.
2. **No such subspace exists.** Then Burnside's theorem (below) says the members of $`G`$ span all $`n \times n`$ matrices. For any $`u`$ and $`h`$ in $`G`$, both $`h`$ and $`uh`$ are unipotent, so both have trace $`n`$. So $`\mathrm{tr}((u - I) h) = 0`$ for every $`h \in G`$. The trace is linear in $`h`$, so this holds for every matrix $`X`$. Taking $`X = E_{ji}`$ reads off entry $`(i, j)`$ of $`u - I`$ as 0. So $`u = I`$ for every member. But then every line is mapped into itself, so case 2 forces $`n = 1`$, done above.

<details>
<summary>Burnside's theorem: statement and key step</summary>

**Statement.** Over an algebraically closed field, if a set of $`n \times n`$ matrices maps no subspace other than 0 and $`k^n`$ into itself, then the products of its members span all $`n \times n`$ matrices.

Key step. In the span $`A`$ of all products, a nonzero member $`R`$ of least rank must have rank 1: otherwise, for some $`S`$ in $`A`$, an eigenvalue $`\lambda`$ of $`RS`$ (it exists because $`k`$ is algebraically closed) makes $`RSR - \lambda R`$ nonzero of smaller rank. Multiplying that rank-1 matrix on both sides by members of $`A`$ then reaches every rank-1 matrix, and those span all matrices.

Radjavi and Rosenthal, chapter 1, give the full proof.

</details>

**The flag** (a chain of subspaces, each inside the next). Let $`v_1`$ be the fixed vector. Every member of $`G`$ acts on the quotient $`V / k v_1`$, still unipotently, so induction fixes some $`v_2 + k v_1`$ there. Continue. In the basis $`v_1, \dots, v_n`$, each member sends $`v_j`$ to $`v_j`$ plus earlier vectors. With these vectors as the columns of $`P`$, every $`P^{-1} u P`$ is upper unitriangular.

The conclusion holds over any field: the fixed vectors solve linear equations with entries in $`k`$, so a nonzero solution over the algebraic closure gives one over $`k`$. Every upper unitriangular matrix has first column $`e_1`$ = (1, 0, 0), so $`U_3`$ fixes $`e_1`$. The checks hide $`U_3(\mathbb{F}_2)`$ by a change of basis that sends $`e_1`$ to (0, 1, 1), then search blind. Exactly one nonzero vector is fixed, $`v_1`$ = (0, 1, 1). Two more, (1, 0, 1) and (1, 1, 0), are fixed up to adding $`v_1`$. In the basis $`v_1`$, $`v_2`$ = (1, 0, 1), $`v_3`$ = (0, 0, 1), all 8 members are upper unitriangular.

```mermaid
flowchart LR
    Z["0"] --> L1["line through v1 = (0, 1, 1)<br/>fixed by every member"]
    L1 --> L2["plane of v1 and v2 = (1, 0, 1)<br/>each member adds a multiple of v1"]
    L2 --> V["all of F_2^3"]
```

Each member maps every step of this flag into itself and acts as the identity on each gap between steps.

### Step 7: unipotent groups are nilpotent groups

In $`U_n`$ a **commutator** $`aba^{-1}b^{-1}`$ pushes entries one diagonal further from the main one. So after $`n - 1`$ rounds of commutators everything is $`I`$: $`U_n`$ is a **nilpotent group**, meaning that commutators with the whole group, taken again and again, end at the identity. By Kolchin, every unipotent group is conjugate into some $`U_n`$, so every unipotent group is nilpotent.

$`U_3(\mathbb{F}_2)`$ shows this in full:

- It has 8 members, with orders 1, 2, 2, 2, 2, 2, 4, 4.
- The commutator of $`I + E_{12}`$ and $`I + E_{23}`$ is $`I + E_{13}`$ = `[[1, 0, 1], [0, 1, 0], [0, 0, 1]]`, which commutes with everything.
- Its centre (the members commuting with all others) has 2 members, so it is not commutative. Of the two non-commutative groups of order 8, the quaternion group has one element of order 2, so five make this the **dihedral group of order 8**: the symmetries of a square.

### Step 8: in characteristic 0, log and exp match unipotent and nilpotent (stated)

For a unipotent $`u`$ the series $`\log u = (u - I) - (u - I)^2/2 + (u - I)^3/3 - \cdots`$ stops, because $`u - I`$ is nilpotent. The exponential series also stops on nilpotent matrices. In characteristic 0, $`\exp`$ and $`\log`$ are inverse polynomial maps between nilpotent and unipotent matrices.

They match a unipotent group with its Lie algebra, its tangent space at $`I`$, made of nilpotent matrices ([The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md)). For $`g_u`$, $`(g_u - I)^2 = 0`$, so $`\log g_u = g_u - I`$ and the boosts $`\exp(t (g_u - I))`$ form a copy of $`\mathrm{G}_a`$. In $`U_3`$, $`\log`$ `[[1, 1, 0], [0, 1, 1], [0, 0, 1]]` = `[[0, 1, -1/2], [0, 0, 1], [0, 0, 0]]`, and $`\exp`$ of it gives the matrix back. In characteristic $`p`$ the division by $`p`$ fails, and the match breaks.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| 1. Characteristic polynomial | $`(t - 2)^2 = t^2 - 4t + 4`$ | one eigenvalue, 2 |
| 2. Semisimple part | the stretch on 2's piece | $`g_s`$ = `[[2, 0], [0, 2]]` |
| 3. Nilpotent part | $`g - g_s`$ | $`g_n`$ = `[[0, 1], [0, 0]]` |
| 4. Unipotent part | $`I + g_s^{-1} g_n`$: divide the corner 1 by 2 | $`g_u`$ = `[[1, 1/2], [0, 1]]` |
| 5. Check the product, both orders | $`g_s g_u`$ and $`g_u g_s`$ | `[[2, 1], [0, 2]]` both times |
| 6. Ten frame changes | $`g_s^{10}\, g_u^{10} = 1024 \times`$ `[[1, 5], [0, 1]]` | **$`g^{10}`$ = `[[1024, 5120], [0, 1024]]`** |

Ten changes of frame give a zoom of 1024, which sets the growth, and a boost at 10 × 0.5 = 5 m/s, a drift that grows only in step with the count.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Taking the diagonal entries of $`h`$ = `[[1, 1], [0, 2]]` as its semisimple part | $`d`$ = diag(1, 2), $`u`$ = `[[1, 1], [0, 1]]`: $`du`$ = `[[1, 1], [0, 2]]` but $`ud`$ = `[[1, 2], [0, 2]]` | the factors do not commute; $`h`$ has two different eigenvalues, so $`h_s = h`$ and $`h_u = I`$ |
| Dropping "commute" | $`s'u' = g`$ with trace of $`s'`$ = 3; $`u's'`$ = `[[1, 1], [-1, 3]]` | a second split exists, and its "semisimple part" does not even have $`g`$'s eigenvalues |
| Applying Kolchin to a group only generated by unipotents | $`ab`$ = `[[2, 1], [1, 1]]`, trace 3; common fixed space of dimension 0 | $`ab`$ is not unipotent, so the group is not a unipotent group |
| Taking "unipotent" to mean "order $`p`$" | two members of order 4 in $`U_3(\mathbb{F}_2)`$ | the order is a power of $`p`$; every nonidentity unipotent element has order exactly $`p`$ only when $`p \ge n`$ |


---

## Code, from first principles, and it actually runs

The scripts use exact fractions over $`\mathbb{Q}`$ and whole numbers mod $`p`$. They take four independent roads: Newton's iteration, with no eigenvalues given; the hand polynomial $`f`$; the 2 × 2 parts pushed through $`\rho`$ and $`\mathrm{Sym}^2`$; and brute force over all 48 members of $`\mathrm{GL}_2(\mathbb{F}_3)`$. Kolchin's theorem runs as an algorithm on a hidden copy of $`U_3(\mathbb{F}_2)`$.

### Python

```python
# Jordan decomposition and unipotent groups -- the check behind the card.
# Standard library only.  Exact fractions over Q, whole numbers mod p over F_p.
# The split g = g_s g_u is found by Newton's iteration on the squarefree part of
# the characteristic polynomial: no eigenvalues are looked up or guessed.
from fractions import Fraction as F
from itertools import product

def mat(m): return "[" + ", ".join("[" + ", ".join(str(x) for x in r) + "]" for r in m) + "]"
def eye(n): return [[F(int(i == j)) for j in range(n)] for i in range(n)]
def mul(a, b, p=0):
    m = [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
    return [[x % p for x in r] for r in m] if p else m
def lin(a, b, c=1): return [[x + c * y for x, y in zip(r, s)] for r, s in zip(a, b)]   # a + c b
def mpow(a, k, p=0):
    r = eye(len(a))
    for _ in range(k): r = mul(r, a, p)
    return r
def inv(a):                                   # Gauss-Jordan over Q
    n = len(a); m = [list(r) + e for r, e in zip(a, eye(n))]
    for c in range(n):
        piv = next(i for i in range(c, n) if m[i][c] != 0)
        m[c], m[piv] = m[piv], m[c]
        m[c] = [x / m[c][c] for x in m[c]]
        for i in range(n):
            if i != c: m[i] = [x - m[i][c] * y for x, y in zip(m[i], m[c])]
    return [r[n:] for r in m]
def charpoly(a):                              # Faddeev-LeVerrier; coefficients, top first
    n, c, m = len(a), [F(1)], [[F(0)] * len(a) for _ in a]
    for k in range(1, n + 1):
        m = lin(mul(a, m), eye(n), c[-1])
        c.append(-sum(mul(a, m)[i][i] for i in range(n)) / k)
    return c
def pdivmod(a, b):                            # quotient and remainder, leading zeros dropped
    a, q = list(a), []
    while len(a) >= len(b):
        f = a[0] / b[0]; q.append(f); a = [x - f * y for x, y in zip(a, b + [0] * (len(a) - len(b)))][1:]
    while a and a[0] == 0: a = a[1:]
    return q, a
def pgcd(a, b):                               # monic greatest common divisor
    while b: a, b = b, pdivmod(a, b)[1]
    return [x / a[0] for x in a]
def deriv(a): return [x * (len(a) - 1 - i) for i, x in enumerate(a[:-1])]
def peval(c, a):                              # Horner, with a square matrix for t
    r = [[F(0)] * len(a) for _ in a]
    for x in c: r = lin(mul(r, a), eye(len(a)), x)
    return r
def ptxt(c):                                  # t^2 - 4t + 4, leading term first
    out = ""
    for i, x in enumerate(c):
        e = len(c) - 1 - i; a = abs(x)
        if x == 0: continue
        body = ("" if a == 1 and e else str(a)) + ("t" if e else "") + (f"^{e}" if e > 1 else "")
        out += ("-" if x < 0 else "") + body if not out else (" - " if x < 0 else " + ") + body
    return out
def yn(c): return "yes" if c else "no"
def split(a):                                 # Newton: s <- s - p(s) p'(s)^-1
    chi = charpoly(a); p = pdivmod(chi, pgcd(chi, deriv(chi)))[0]; s, steps = a, 0
    while any(any(r) for r in peval(p, s)):
        s = lin(s, mul(peval(p, s), inv(peval(deriv(p), s))), -1); steps += 1; assert steps <= 12, "no convergence"
    return s, mul(inv(s), a), chi, p, steps
def unip(u): return not any(any(r) for r in mpow(lin(u, eye(len(u)), -1), len(u)))
def M(rows): return [[F(x) for x in r] for r in rows]
def order(m, p): return next(k for k in range(1, 50) if mpow(m, k, p) == eye(len(m)))

g = M([[2, 1], [0, 2]]); I2 = eye(2)
gs, gu, chi, p, st = split(g)
print(f"g = {mat(g)}; characteristic polynomial {ptxt(chi)}; squarefree part {ptxt(p)}")
print(f"g_s = {mat(gs)}, g_u = {mat(gu)}, g_n = g - g_s = {mat(lin(g, gs, -1))}")
print(f"g_s g_u = {mat(mul(gs, gu))}, g_u g_s = {mat(mul(gu, gs))}; g_u unipotent: {yn(unip(gu))}")
assert gs == M([[2, 0], [0, 2]]) and gu == M([[1, F(1, 2)], [0, 1]]) and mul(gs, gu) == mul(gu, gs) == g
print(f"g^10 = {mat(mpow(g, 10))} = 1024 x {mat(mpow(gu, 10))}")
assert mpow(g, 10) == [[1024 * x for x in r] for r in M([[1, 5], [0, 1]])]
def rep(a):                                   # a faithful 3-dim representation: P (a + det a) P^-1
    P = M([[1, 0, 1], [0, 1, 1], [0, 0, 1]]); d = a[0][0] * a[1][1] - a[0][1] * a[1][0]
    return mul(mul(P, [a[0] + [0], a[1] + [0], [0, 0, d]]), inv(P))
def sym2(a):                                  # the action on x^2, xy, y^2
    (x, y), (z, w) = a
    return [[x * x, x * y, y * y], [2 * x * z, x * w + y * z, 2 * y * w], [z * z, z * w, w * w]]
R = rep(g); Rs, Ru, chiR, pR, stR = split(R)
fR = peval([F(1, 2), -2, 4], R)              # f(t) = 2 + (t - 2)^2 / 2, by hand
print(f"rep(g) = {mat(R)}; characteristic polynomial {ptxt(chiR)}; squarefree part {ptxt(pR)}")
print(f"Newton steps: {stR}; rep(g)_s = {mat(Rs)}; rep(g)_u = {mat(Ru)}")
print(f"f(rep(g)) = rep(g)_s: {yn(fR == Rs)}; rep(g_s) = rep(g)_s: {yn(rep(gs) == Rs)}; rep(g_u) = rep(g)_u: {yn(rep(gu) == Ru)}")
assert fR == Rs == rep(gs) and Ru == rep(gu) and unip(Ru) and mul(Rs, Ru) == mul(Ru, Rs) and stR == 1
S = sym2(g); Ss, Su = split(S)[:2]
print(f"Sym2(g) = {mat(S)}; its split: {mat(Ss)} times {mat(Su)}")
print(f"Sym2(g_s) = its g_s: {yn(sym2(gs) == Ss)}; Sym2(g_u) = its g_u: {yn(sym2(gu) == Su)}; det g = {g[0][0] * g[1][1]} = 4 x 1")
assert sym2(gs) == Ss and sym2(gu) == Su and sym2(mul(g, M([[1, 0], [1, 1]]))) == mul(S, sym2(M([[1, 0], [1, 1]])))
h = M([[1, 1], [0, 2]]); hs, hu = split(h)[:2]; d = M([[1, 0], [0, 2]]); du = mul(inv(d), h)
print(f"h = {mat(h)}: h_s = {mat(hs)}, h_u = {mat(hu)}; diagonal guess d u = {mat(mul(d, du))}, u d = {mat(mul(du, d))}")
assert hs == h and hu == I2 and mul(d, du) != mul(du, d)
s2, u2 = M([[1, 1], [-2, 2]]), M([[1, 0], [1, 1]])
print(f"non-commuting split s' u' = {mat(mul(s2, u2))}: trace s' = {s2[0][0] + s2[1][1]}, u' s' = {mat(mul(u2, s2))}")
assert mul(s2, u2) == g and unip(u2) and split(s2)[0] == s2 and mul(u2, s2) != g
a, b = M([[1, 1], [0, 1]]), M([[1, 0], [1, 1]]); ab = mul(a, b)
st = lin(a, I2, -1) + lin(b, I2, -1)         # stack a - I over b - I; its rank by 2 x 2 minors
rk = 2 if any(r[0] * t[1] - r[1] * t[0] for r in st for t in st) else (1 if any(any(r) for r in st) else 0)
print(f"a b = {mat(ab)}, trace {ab[0][0] + ab[1][1]}; unipotent: {yn(unip(ab))}; common fixed space dimension {2 - rk}")
assert not unip(ab) and rk == 2
ordp = [order([[1, 1], [0, 1]], q) for q in (2, 3, 5, 7)]
print(f"over F_2, F_3, F_5, F_7: [[1, 1], [0, 1]] has order {ordp[0]}, {ordp[1]}, {ordp[2]}, {ordp[3]}")
assert ordp == [2, 3, 5, 7]
g3 = [[2, 1], [0, 2]]; o = order(g3, 3)
print(f"over F_3: g has order {o}; g^3 = {mat(mpow(g3, 3, 3))}, g^4 = {mat(mpow(g3, 4, 3))}")
assert o == 6 and mpow(g3, 3, 3) == [[2, 0], [0, 2]] and mpow(g3, 4, 3) == [[1, 2], [0, 1]]
GL = [[[x, y], [z, w]] for x, y, z, w in product(range(3), repeat=4) if (x * w - y * z) % 3]
ss = [m for m in GL if (m[0][1] == m[1][0] == 0 and m[0][0] == m[1][1]) or ((m[0][0] + m[1][1]) ** 2 - 4 * (m[0][0] * m[1][1] - m[0][1] * m[1][0])) % 3]
uu = [m for m in GL if mpow(lin(m, eye(2), -1), 2, 3) == [[0, 0], [0, 0]]]
pairs = [sum(1 for s in ss for u in uu if mul(s, u, 3) == mul(u, s, 3) == m) for m in GL]
print(f"GL_2(F_3): {len(GL)} elements, {len(ss)} semisimple, {len(uu)} unipotent, {len([m for m in GL if m not in ss and m not in uu])} neither")
oks = all((order(m, 3) % 3 != 0) == (m in ss) for m in GL); oku = all((order(m, 3) in (1, 3, 9)) == (m in uu) for m in GL)
nB = (sum(1 for m in uu if m[1][0] == 0), sum(1 for m in GL if m[1][0] == 0)); print(f"exactly one split for each element: {yn(set(pairs) == {1})}; semisimple = order prime to 3: {yn(oks)}")
print(f"unipotent = order a power of 3: {yn(oku)}; unipotent members of B: {nB[0]} of {nB[1]}")
assert len(GL) == 48 and len(ss) == 32 and len(uu) == 9 and set(pairs) == {1} and oks and oku and nB == (3, 12)
U = [[[1, x, y], [0, 1, z], [0, 0, 1]] for x, y, z in product(range(2), repeat=3)]
ords = sorted(order(m, 2) for m in U)
cent = [m for m in U if all(mul(m, n, 2) == mul(n, m, 2) for n in U)]
A, B = U[4], U[1]                            # I + E12 and I + E23
comm = mul(mul(A, B, 2), mul(A, B, 2), 2)    # over F_2, A and B are their own inverses
print(f"U_3(F_2): {len(U)} elements, orders {ords}, centre {len(cent)}, commutator of I + E12 and I + E23 = {mat(comm)}")
assert ords == [1, 2, 2, 2, 2, 2, 4, 4] and len(cent) == 2 and comm == [[1, 0, 1], [0, 1, 0], [0, 0, 1]]
Qm = [[0, 1, 1], [1, 0, 1], [1, 1, 1]]
vecs = [list(v) for v in product(range(2), repeat=3) if any(v)]
def col(v): return [[x] for x in v]
def inv2(a): return next(m for m in ([list(c[0:3]), list(c[3:6]), list(c[6:9])] for c in product(range(2), repeat=9)) if mul(m, a, 2) == eye(3))
G2 = [mul(mul(Qm, m, 2), inv2(Qm), 2) for m in U]       # U_3(F_2) in a hidden basis
v1 = [v for v in vecs if all(mul(m, col(v), 2) == col(v) for m in G2)]
v2 = [v for v in vecs if v != v1[0] and all(mul(m, col(v), 2) in (col(v), col([(x + y) % 2 for x, y in zip(v, v1[0])])) for m in G2)]
v3 = next(v for v in vecs if v not in v1 + v2 and v != [(x + y) % 2 for x, y in zip(v1[0], v2[0])])
P3 = [list(r) for r in zip(v1[0], v2[0], v3)]
P3i = inv2(P3)
tri = all(t[1][0] == t[2][0] == t[2][1] == 0 and t[0][0] == t[1][1] == t[2][2] == 1 for t in (mul(mul(P3i, m, 2), P3, 2) for m in G2))
print(f"conjugated group: fixed vectors {v1}, second flag vectors {v2}; basis v1, v2, v3 = {v1[0]}, {v2[0]}, {v3}")
print(f"in that basis every member is upper unitriangular: {yn(tri)}")
assert len(v1) == 1 and tri and v1[0] == [0, 1, 1] == [r[0] for r in Qm]   # the fixed vector is where Qm sends e1
L = M([[0, 1, F(-1, 2)], [0, 0, 1], [0, 0, 0]]); X = lin(M(U[5]), eye(3), -1)
logu = lin(X, mul(X, X), F(-1, 2))           # log(I + X) = X - X^2/2 when X^3 = 0
print(f"log {mat(U[5])} = {mat(logu)}; exp of it gives the matrix back: {yn(lin(lin(eye(3), logu), mul(logu, logu), F(1, 2)) == U[5])}")
assert logu == L and lin(lin(eye(3), L), mul(L, L), F(1, 2)) == M(U[5])
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
g = [[2, 1], [0, 2]]; characteristic polynomial t^2 - 4t + 4; squarefree part t - 2
g_s = [[2, 0], [0, 2]], g_u = [[1, 1/2], [0, 1]], g_n = g - g_s = [[0, 1], [0, 0]]
g_s g_u = [[2, 1], [0, 2]], g_u g_s = [[2, 1], [0, 2]]; g_u unipotent: yes
g^10 = [[1024, 5120], [0, 1024]] = 1024 x [[1, 5], [0, 1]]
rep(g) = [[2, 1, 1], [0, 2, 2], [0, 0, 4]]; characteristic polynomial t^3 - 8t^2 + 20t - 16; squarefree part t^2 - 6t + 8
Newton steps: 1; rep(g)_s = [[2, 0, 2], [0, 2, 2], [0, 0, 4]]; rep(g)_u = [[1, 1/2, -1/2], [0, 1, 0], [0, 0, 1]]
f(rep(g)) = rep(g)_s: yes; rep(g_s) = rep(g)_s: yes; rep(g_u) = rep(g)_u: yes
Sym2(g) = [[4, 2, 1], [0, 4, 4], [0, 0, 4]]; its split: [[4, 0, 0], [0, 4, 0], [0, 0, 4]] times [[1, 1/2, 1/4], [0, 1, 1], [0, 0, 1]]
Sym2(g_s) = its g_s: yes; Sym2(g_u) = its g_u: yes; det g = 4 = 4 x 1
h = [[1, 1], [0, 2]]: h_s = [[1, 1], [0, 2]], h_u = [[1, 0], [0, 1]]; diagonal guess d u = [[1, 1], [0, 2]], u d = [[1, 2], [0, 2]]
non-commuting split s' u' = [[2, 1], [0, 2]]: trace s' = 3, u' s' = [[1, 1], [-1, 3]]
a b = [[2, 1], [1, 1]], trace 3; unipotent: no; common fixed space dimension 0
over F_2, F_3, F_5, F_7: [[1, 1], [0, 1]] has order 2, 3, 5, 7
over F_3: g has order 6; g^3 = [[2, 0], [0, 2]], g^4 = [[1, 2], [0, 1]]
GL_2(F_3): 48 elements, 32 semisimple, 9 unipotent, 8 neither
exactly one split for each element: yes; semisimple = order prime to 3: yes
unipotent = order a power of 3: yes; unipotent members of B: 3 of 12
U_3(F_2): 8 elements, orders [1, 2, 2, 2, 2, 2, 4, 4], centre 2, commutator of I + E12 and I + E23 = [[1, 0, 1], [0, 1, 0], [0, 0, 1]]
conjugated group: fixed vectors [[0, 1, 1]], second flag vectors [[1, 0, 1], [1, 1, 0]]; basis v1, v2, v3 = [0, 1, 1], [1, 0, 1], [0, 0, 1]
in that basis every member is upper unitriangular: yes
log [[1, 1, 0], [0, 1, 1], [0, 0, 1]] = [[0, 1, -1/2], [0, 0, 1], [0, 0, 0]]; exp of it gives the matrix back: yes
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Jordan decomposition and unipotent groups -- the same check as the Python, in Rust.
// No crates.  Exact i128 fractions over Q (overflow stops the run), whole numbers mod p over
// F_p.  The split g = g_s g_u comes from Newton's iteration on the squarefree part of the
// characteristic polynomial: no eigenvalues are looked up or guessed.
#[derive(Clone, Copy, PartialEq)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mulq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn divq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }
fn z(n: i128) -> Q { q(n, 1) }
type M = Vec<Vec<Q>>;
type I = Vec<Vec<i64>>;
fn mat(m: &M) -> String { format!("[{}]", m.iter().map(|r| format!("[{}]", r.iter().map(|x| fs(*x)).collect::<Vec<_>>().join(", "))).collect::<Vec<_>>().join(", ")) }
fn row(r: &[i64]) -> String { format!("[{}]", r.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }
fn mati(m: &I) -> String { format!("[{}]", m.iter().map(|r| row(r)).collect::<Vec<_>>().join(", ")) }
fn mm(rows: &[&[i128]]) -> M { rows.iter().map(|r| r.iter().map(|&x| z(x)).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| z((i == j) as i128)).collect()).collect() }
fn eyei(n: usize) -> I { (0..n).map(|i| (0..n).map(|j| (i == j) as i64).collect()).collect() }
fn mul(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(z(0), |s, k| add(s, mulq(a[i][k], b[k][j])))).collect()).collect() }
fn muli(a: &I, b: &I, p: i64) -> I { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum::<i64>().rem_euclid(p)).collect()).collect() }
fn lin(a: &M, b: &M, c: Q) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| add(*x, mulq(c, *y))).collect()).collect() }
fn mpow(a: &M, k: usize) -> M { let mut r = eye(a.len()); for _ in 0..k { r = mul(&r, a) } r }
fn mpowi(a: &I, k: usize, p: i64) -> I { let mut r = eyei(a.len()); for _ in 0..k { r = muli(&r, a, p) } r }
fn order(a: &I, p: i64) -> usize { (1..50).find(|&k| mpowi(a, k, p) == eyei(a.len())).unwrap() }
fn zero(m: &M) -> bool { m.iter().all(|r| r.iter().all(|x| x.n == 0)) }
fn inv(a: &M) -> M {                                   // Gauss-Jordan over Q
    let n = a.len();
    let mut m: M = a.iter().zip(eye(n)).map(|(r, e)| r.iter().cloned().chain(e).collect()).collect();
    for c in 0..n {
        let piv = (c..n).find(|&i| m[i][c].n != 0).unwrap();
        m.swap(c, piv);
        let pv = m[c][c]; m[c] = m[c].iter().map(|x| divq(*x, pv)).collect();
        for i in 0..n { if i != c { let f = m[i][c]; let rc = m[c].clone(); m[i] = m[i].iter().zip(rc).map(|(x, y)| add(*x, mulq(z(-1), mulq(f, y)))).collect() } }
    }
    m.iter().map(|r| r[n..].to_vec()).collect()
}
fn charpoly(a: &M) -> Vec<Q> {                         // Faddeev-LeVerrier; coefficients, top first
    let (n, mut c) = (a.len(), vec![z(1)]);
    let mut m = vec![vec![z(0); n]; n];
    for k in 1..=n { m = lin(&mul(a, &m), &eye(n), c[c.len() - 1]); let am = mul(a, &m); c.push(divq((0..n).fold(z(0), |s, i| add(s, am[i][i])), z(-(k as i128)))); }
    c
}
fn pdivmod(a: &[Q], b: &[Q]) -> (Vec<Q>, Vec<Q>) {      // quotient and remainder, leading zeros dropped
    let (mut a, mut qt) = (a.to_vec(), vec![]);
    while a.len() >= b.len() {
        let f = divq(a[0], b[0]); qt.push(f); a = (1..a.len()).map(|i| add(a[i], mulq(z(-1), mulq(f, if i < b.len() { b[i] } else { z(0) })))).collect();
    }
    while !a.is_empty() && a[0].n == 0 { a.remove(0); }
    (qt, a)
}
fn pgcd(a: &[Q], b: &[Q]) -> Vec<Q> {                   // monic greatest common divisor
    let (mut a, mut b) = (a.to_vec(), b.to_vec());
    while !b.is_empty() { let r = pdivmod(&a, &b).1; a = b; b = r; }
    a.iter().map(|x| divq(*x, a[0])).collect()
}
fn deriv(a: &[Q]) -> Vec<Q> { (0..a.len() - 1).map(|i| mulq(a[i], z((a.len() - 1 - i) as i128))).collect() }
fn peval(c: &[Q], a: &M) -> M {                         // Horner, with a square matrix for t
    c.iter().fold(vec![vec![z(0); a.len()]; a.len()], |r, x| lin(&mul(&r, a), &eye(a.len()), *x))
}
fn ptxt(c: &[Q]) -> String {                            // t^2 - 4t + 4, leading term first
    let mut out = String::new();
    for (i, x) in c.iter().enumerate() {
        let (e, a) = (c.len() - 1 - i, Q { n: x.n.abs(), d: x.d });
        if x.n == 0 { continue }
        let body = format!("{}{}{}", if a.n == 1 && a.d == 1 && e > 0 { String::new() } else { fs(a) }, if e > 0 { "t" } else { "" }, if e > 1 { format!("^{}", e) } else { String::new() });
        out += &if out.is_empty() { format!("{}{}", if x.n < 0 { "-" } else { "" }, body) } else { format!("{}{}", if x.n < 0 { " - " } else { " + " }, body) };
    }
    out
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn split(a: &M) -> (M, M, Vec<Q>, Vec<Q>, usize) {     // Newton: s <- s - p(s) p'(s)^-1
    let chi = charpoly(a);
    let p = pdivmod(&chi, &pgcd(&chi, &deriv(&chi))).0;
    let (mut s, mut steps) = (a.clone(), 0);
    while !zero(&peval(&p, &s)) { s = lin(&s, &mul(&peval(&p, &s), &inv(&peval(&deriv(&p), &s))), z(-1)); steps += 1; assert!(steps <= 12, "no convergence"); }
    (s.clone(), mul(&inv(&s), a), chi, p, steps)
}
fn unip(u: &M) -> bool { zero(&mpow(&lin(u, &eye(u.len()), z(-1)), u.len())) }
fn rep(a: &M) -> M {                                    // a faithful 3-dim representation: P (a + det a) P^-1
    let (pm, d) = (mm(&[&[1, 0, 1], &[0, 1, 1], &[0, 0, 1]]), add(mulq(a[0][0], a[1][1]), mulq(z(-1), mulq(a[0][1], a[1][0]))));
    let b = vec![vec![a[0][0], a[0][1], z(0)], vec![a[1][0], a[1][1], z(0)], vec![z(0), z(0), d]];
    mul(&mul(&pm, &b), &inv(&pm))
}
fn sym2(a: &M) -> M {                                   // the action on x^2, xy, y^2
    let (x, y, zz, w) = (a[0][0], a[0][1], a[1][0], a[1][1]);
    vec![vec![mulq(x, x), mulq(x, y), mulq(y, y)], vec![mulq(z(2), mulq(x, zz)), add(mulq(x, w), mulq(y, zz)), mulq(z(2), mulq(y, w))], vec![mulq(zz, zz), mulq(zz, w), mulq(w, w)]]
}
fn inv2(a: &I) -> I {                                   // inverse over F_2, by search
    (0..512).map(|c: i64| (0..3).map(|i| (0..3).map(|j| (c >> (8 - 3 * i - j)) & 1).collect()).collect::<I>()).find(|m| muli(m, a, 2) == eyei(3)).unwrap()
}
fn main() {
    let g = mm(&[&[2, 1], &[0, 2]]);
    let (gs, gu, chi, p, _) = split(&g);
    println!("g = {}; characteristic polynomial {}; squarefree part {}", mat(&g), ptxt(&chi), ptxt(&p));
    println!("g_s = {}, g_u = {}, g_n = g - g_s = {}", mat(&gs), mat(&gu), mat(&lin(&g, &gs, z(-1))));
    println!("g_s g_u = {}, g_u g_s = {}; g_u unipotent: {}", mat(&mul(&gs, &gu)), mat(&mul(&gu, &gs)), yn(unip(&gu)));
    assert!(gs == mm(&[&[2, 0], &[0, 2]]) && gu == vec![vec![z(1), q(1, 2)], vec![z(0), z(1)]] && mul(&gs, &gu) == g && mul(&gu, &gs) == g);
    println!("g^10 = {} = 1024 x {}", mat(&mpow(&g, 10)), mat(&mpow(&gu, 10)));
    assert!(mpow(&g, 10) == mm(&[&[1024, 5120], &[0, 1024]]));
    let r = rep(&g); let (rs, ru, chir, pr, str_) = split(&r);
    let fr = peval(&[q(1, 2), z(-2), z(4)], &r);         // f(t) = 2 + (t - 2)^2 / 2, by hand
    println!("rep(g) = {}; characteristic polynomial {}; squarefree part {}", mat(&r), ptxt(&chir), ptxt(&pr));
    println!("Newton steps: {}; rep(g)_s = {}; rep(g)_u = {}", str_, mat(&rs), mat(&ru));
    println!("f(rep(g)) = rep(g)_s: {}; rep(g_s) = rep(g)_s: {}; rep(g_u) = rep(g)_u: {}", yn(fr == rs), yn(rep(&gs) == rs), yn(rep(&gu) == ru));
    assert!(fr == rs && rep(&gs) == rs && rep(&gu) == ru && unip(&ru) && mul(&rs, &ru) == mul(&ru, &rs) && str_ == 1);
    let s = sym2(&g); let (ss, su, _, _, _) = split(&s);
    println!("Sym2(g) = {}; its split: {} times {}", mat(&s), mat(&ss), mat(&su));
    println!("Sym2(g_s) = its g_s: {}; Sym2(g_u) = its g_u: {}; det g = {} = 4 x 1", yn(sym2(&gs) == ss), yn(sym2(&gu) == su), fs(mulq(g[0][0], g[1][1])));
    let lo = mm(&[&[1, 0], &[1, 1]]); assert!(sym2(&gs) == ss && sym2(&gu) == su && sym2(&mul(&g, &lo)) == mul(&s, &sym2(&lo)));
    let (h, d) = (mm(&[&[1, 1], &[0, 2]]), mm(&[&[1, 0], &[0, 2]]));
    let (hs, hu, _, _, _) = split(&h); let du = mul(&inv(&d), &h);
    println!("h = {}: h_s = {}, h_u = {}; diagonal guess d u = {}, u d = {}", mat(&h), mat(&hs), mat(&hu), mat(&mul(&d, &du)), mat(&mul(&du, &d)));
    assert!(hs == h && hu == eye(2) && mul(&d, &du) != mul(&du, &d));
    let (s2, u2) = (mm(&[&[1, 1], &[-2, 2]]), mm(&[&[1, 0], &[1, 1]]));
    println!("non-commuting split s' u' = {}: trace s' = {}, u' s' = {}", mat(&mul(&s2, &u2)), fs(add(s2[0][0], s2[1][1])), mat(&mul(&u2, &s2)));
    assert!(mul(&s2, &u2) == g && unip(&u2) && split(&s2).0 == s2 && mul(&u2, &s2) != g);
    let (a, b) = (mm(&[&[1, 1], &[0, 1]]), mm(&[&[1, 0], &[1, 1]])); let ab = mul(&a, &b);
    let st: M = lin(&a, &eye(2), z(-1)).into_iter().chain(lin(&b, &eye(2), z(-1))).collect();   // a - I over b - I
    let rk = if st.iter().any(|r| st.iter().any(|t| add(mulq(r[0], t[1]), mulq(z(-1), mulq(r[1], t[0]))).n != 0)) { 2 } else if zero(&st) { 0 } else { 1 };
    println!("a b = {}, trace {}; unipotent: {}; common fixed space dimension {}", mat(&ab), fs(add(ab[0][0], ab[1][1])), yn(unip(&ab)), 2 - rk);
    assert!(!unip(&ab) && rk == 2);
    let ordp: Vec<usize> = [2, 3, 5, 7].iter().map(|&p| order(&vec![vec![1, 1], vec![0, 1]], p)).collect();
    println!("over F_2, F_3, F_5, F_7: [[1, 1], [0, 1]] has order {}, {}, {}, {}", ordp[0], ordp[1], ordp[2], ordp[3]);
    assert!(ordp == vec![2, 3, 5, 7]);
    let g3: I = vec![vec![2, 1], vec![0, 2]]; let o = order(&g3, 3);
    println!("over F_3: g has order {}; g^3 = {}, g^4 = {}", o, mati(&mpowi(&g3, 3, 3)), mati(&mpowi(&g3, 4, 3)));
    assert!(o == 6 && mpowi(&g3, 3, 3) == vec![vec![2, 0], vec![0, 2]] && mpowi(&g3, 4, 3) == vec![vec![1, 2], vec![0, 1]]);
    let all: Vec<I> = (0..81).map(|c: i64| vec![vec![c / 27, c / 9 % 3], vec![c / 3 % 3, c % 3]]).collect();
    let gl: Vec<I> = all.into_iter().filter(|m| (m[0][0] * m[1][1] - m[0][1] * m[1][0]).rem_euclid(3) != 0).collect();
    let ss3: Vec<&I> = gl.iter().filter(|m| (m[0][1] == 0 && m[1][0] == 0 && m[0][0] == m[1][1]) || ((m[0][0] + m[1][1]).pow(2) - 4 * (m[0][0] * m[1][1] - m[0][1] * m[1][0])).rem_euclid(3) != 0).collect();
    let uu: Vec<&I> = gl.iter().filter(|m| { let n: I = vec![vec![m[0][0] - 1, m[0][1]], vec![m[1][0], m[1][1] - 1]]; muli(&n, &n, 3) == vec![vec![0, 0], vec![0, 0]] }).collect();
    let pairs: Vec<usize> = gl.iter().map(|m| ss3.iter().map(|s| uu.iter().filter(|u| muli(s, u, 3) == *m && muli(u, s, 3) == *m).count()).sum()).collect();
    let neither = gl.iter().filter(|m| !ss3.contains(m) && !uu.contains(m)).count();
    println!("GL_2(F_3): {} elements, {} semisimple, {} unipotent, {} neither", gl.len(), ss3.len(), uu.len(), neither);
    let (oks, oku) = (gl.iter().all(|m| (order(m, 3) % 3 != 0) == ss3.contains(&m)), gl.iter().all(|m| [1, 3, 9].contains(&order(m, 3)) == uu.contains(&m)));
    println!("exactly one split for each element: {}; semisimple = order prime to 3: {}", yn(pairs.iter().all(|&c| c == 1)), yn(oks));
    let nb = (uu.iter().filter(|m| m[1][0] == 0).count(), gl.iter().filter(|m| m[1][0] == 0).count()); println!("unipotent = order a power of 3: {}; unipotent members of B: {} of {}", yn(oku), nb.0, nb.1);
    assert!(gl.len() == 48 && ss3.len() == 32 && uu.len() == 9 && pairs.iter().all(|&c| c == 1) && oks && oku && nb == (3, 12));
    let un: Vec<I> = (0..8).map(|c: i64| vec![vec![1, c >> 2 & 1, c >> 1 & 1], vec![0, 1, c & 1], vec![0, 0, 1]]).collect();
    let mut ords: Vec<usize> = un.iter().map(|m| order(m, 2)).collect(); ords.sort();
    let cent = un.iter().filter(|m| un.iter().all(|n| muli(m, n, 2) == muli(n, m, 2))).count();
    let ab2 = muli(&un[4], &un[1], 2); let comm = muli(&ab2, &ab2, 2);   // I + E12, I + E23: own inverses
    println!("U_3(F_2): {} elements, orders [{}], centre {}, commutator of I + E12 and I + E23 = {}", un.len(), ords.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "), cent, mati(&comm));
    assert!(ords == vec![1, 2, 2, 2, 2, 2, 4, 4] && cent == 2 && comm == vec![vec![1, 0, 1], vec![0, 1, 0], vec![0, 0, 1]]);
    let qm: I = vec![vec![0, 1, 1], vec![1, 0, 1], vec![1, 1, 1]];
    let vecs: Vec<Vec<i64>> = (1..8).map(|c: i64| vec![c >> 2 & 1, c >> 1 & 1, c & 1]).collect();
    let col = |v: &Vec<i64>| -> I { v.iter().map(|&x| vec![x]).collect() };
    let g2: Vec<I> = un.iter().map(|m| muli(&muli(&qm, m, 2), &inv2(&qm), 2)).collect();   // U_3(F_2) in a hidden basis
    let v1: Vec<Vec<i64>> = vecs.iter().filter(|v| g2.iter().all(|m| muli(m, &col(v), 2) == col(v))).cloned().collect();
    let plus = |v: &Vec<i64>, w: &Vec<i64>| -> Vec<i64> { v.iter().zip(w).map(|(x, y)| (x + y) % 2).collect() };
    let v2: Vec<Vec<i64>> = vecs.iter().filter(|v| **v != v1[0] && g2.iter().all(|m| { let gv = muli(m, &col(v), 2); gv == col(v) || gv == col(&plus(v, &v1[0])) })).cloned().collect();
    let v3 = vecs.iter().find(|v| !v1.contains(v) && !v2.contains(v) && **v != plus(&v1[0], &v2[0])).unwrap().clone();
    let p3: I = (0..3).map(|i| vec![v1[0][i], v2[0][i], v3[i]]).collect();
    let p3i = inv2(&p3);
    let tri = g2.iter().all(|m| { let t = muli(&muli(&p3i, m, 2), &p3, 2); t[1][0] == 0 && t[2][0] == 0 && t[2][1] == 0 && t[0][0] == 1 && t[1][1] == 1 && t[2][2] == 1 });
    println!("conjugated group: fixed vectors [{}], second flag vectors [{}]; basis v1, v2, v3 = {}, {}, {}", v1.iter().map(|v| row(v)).collect::<Vec<_>>().join(", "), v2.iter().map(|v| row(v)).collect::<Vec<_>>().join(", "), row(&v1[0]), row(&v2[0]), row(&v3));
    println!("in that basis every member is upper unitriangular: {}", yn(tri));
    assert!(v1.len() == 1 && tri && v1[0] == vec![0, 1, 1] && v1[0] == qm.iter().map(|r| r[0]).collect::<Vec<i64>>());   // where qm sends e1
    let u5 = mm(&[&[1, 1, 0], &[0, 1, 1], &[0, 0, 1]]); let x = lin(&u5, &eye(3), z(-1));
    let logu = lin(&x, &mul(&x, &x), q(-1, 2));          // log(I + X) = X - X^2/2 when X^3 = 0
    let l = vec![vec![z(0), z(1), q(-1, 2)], vec![z(0), z(0), z(1)], vec![z(0), z(0), z(0)]];
    let back = lin(&lin(&eye(3), &logu, z(1)), &mul(&logu, &logu), q(1, 2));
    println!("log {} = {}; exp of it gives the matrix back: {}", mat(&u5), mat(&logu), yn(back == u5));
    assert!(logu == l && lin(&lin(&eye(3), &l, z(1)), &mul(&l, &l), q(1, 2)) == u5);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
g = [[2, 1], [0, 2]]; characteristic polynomial t^2 - 4t + 4; squarefree part t - 2
g_s = [[2, 0], [0, 2]], g_u = [[1, 1/2], [0, 1]], g_n = g - g_s = [[0, 1], [0, 0]]
g_s g_u = [[2, 1], [0, 2]], g_u g_s = [[2, 1], [0, 2]]; g_u unipotent: yes
g^10 = [[1024, 5120], [0, 1024]] = 1024 x [[1, 5], [0, 1]]
rep(g) = [[2, 1, 1], [0, 2, 2], [0, 0, 4]]; characteristic polynomial t^3 - 8t^2 + 20t - 16; squarefree part t^2 - 6t + 8
Newton steps: 1; rep(g)_s = [[2, 0, 2], [0, 2, 2], [0, 0, 4]]; rep(g)_u = [[1, 1/2, -1/2], [0, 1, 0], [0, 0, 1]]
f(rep(g)) = rep(g)_s: yes; rep(g_s) = rep(g)_s: yes; rep(g_u) = rep(g)_u: yes
Sym2(g) = [[4, 2, 1], [0, 4, 4], [0, 0, 4]]; its split: [[4, 0, 0], [0, 4, 0], [0, 0, 4]] times [[1, 1/2, 1/4], [0, 1, 1], [0, 0, 1]]
Sym2(g_s) = its g_s: yes; Sym2(g_u) = its g_u: yes; det g = 4 = 4 x 1
h = [[1, 1], [0, 2]]: h_s = [[1, 1], [0, 2]], h_u = [[1, 0], [0, 1]]; diagonal guess d u = [[1, 1], [0, 2]], u d = [[1, 2], [0, 2]]
non-commuting split s' u' = [[2, 1], [0, 2]]: trace s' = 3, u' s' = [[1, 1], [-1, 3]]
a b = [[2, 1], [1, 1]], trace 3; unipotent: no; common fixed space dimension 0
over F_2, F_3, F_5, F_7: [[1, 1], [0, 1]] has order 2, 3, 5, 7
over F_3: g has order 6; g^3 = [[2, 0], [0, 2]], g^4 = [[1, 2], [0, 1]]
GL_2(F_3): 48 elements, 32 semisimple, 9 unipotent, 8 neither
exactly one split for each element: yes; semisimple = order prime to 3: yes
unipotent = order a power of 3: yes; unipotent members of B: 3 of 12
U_3(F_2): 8 elements, orders [1, 2, 2, 2, 2, 2, 4, 4], centre 2, commutator of I + E12 and I + E23 = [[1, 0, 1], [0, 1, 0], [0, 0, 1]]
conjugated group: fixed vectors [[0, 1, 1]], second flag vectors [[1, 0, 1], [1, 1, 0]]; basis v1, v2, v3 = [0, 1, 1], [1, 0, 1], [0, 0, 1]
in that basis every member is upper unitriangular: yes
log [[1, 1, 0], [0, 1, 1], [0, 0, 1]] = [[0, 1, -1/2], [0, 0, 1], [0, 0, 0]]; exp of it gives the matrix back: yes
ALL CHECKS PASS
```

### Lean

Lean proves Steps 1, 2, 3 and 6 for invertible matrices over any algebraically closed field k, and checks the worked numbers.

- Take an invertible n × n matrix g. Then g has exactly one split $`g = g_s g_u`$ with $`g_s`$ semisimple, $`g_u`$ unipotent and the two commuting.
- Take the same g. Then $`g_s = f(g)`$ for some polynomial f.
- Suppose y and z are invertible and L is linear with $`L y = z L`$. Then $`L y_s = z_s L`$ and $`L y_u = z_u L`$.
- Take $`n \ge 1`$ and a group G of n × n matrices, every one unipotent. Then some $`v \neq 0`$ has $`u v = v`$ for every $`u \in G`$.
- Take the same group G. Then one change of basis P makes every $`P^{-1} u P`$ upper unitriangular.
- The frame change g is the zoom `[[2, 0], [0, 2]]` times the boost `[[1, 1/2], [0, 1]]`, in either order.
- The boost minus I squares to 0, so the boost is unipotent.
- Ten frame changes give $`g^{10}`$ = `[[1024, 5120], [0, 1024]]`.
- Take p = 2, 3, 5 or 7. Then `[[1, 1], [0, 1]]` to the power p is I over $`\mathbb{F}_p`$.
- Take g over $`\mathbb{F}_3`$. Then g has order 6, $`g^3`$ = `[[2, 0], [0, 2]]` and $`g^4`$ = `[[1, 2], [0, 1]]`.
- Take $`f(t) = 2 + (t - 2)^2/2`$. Then $`f(\rho(g))`$ = `[[2, 0, 2], [0, 2, 2], [0, 0, 4]]`.
- Take $`\mathrm{Sym}^2(g)`$ = `[[4, 2, 1], [0, 4, 4], [0, 0, 4]]`. Then it is 4I times `[[1, 1/2, 1/4], [0, 1, 1], [0, 0, 1]]`.
- The unipotent a and b have product $`ab`$ = `[[2, 1], [1, 1]]`, of trace 3.
- $`U_3(\mathbb{F}_2)`$ has 8 members.
- Over $`\mathbb{F}_2`$, the commutator of $`I + E_{12}`$ and $`I + E_{23}`$ is $`I + E_{13}`$.
- $`\mathrm{GL}_2(\mathbb{F}_3)`$ has 48 members.

Newton's iteration, the semisimple and unipotent counts, and log and exp are left to the Python and Rust checks; Step 4 stays sketched.

```lean
-- Jordan decomposition in an algebraic group: every invertible matrix over an algebraically closed field is in exactly one way a commuting product of a diagonalisable and a unipotent matrix, linear maps that respect a matrix respect both factors, and a group of unipotent matrices fixes a nonzero vector and is conjugate into the upper unitriangular matrices.
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib

open Matrix Polynomial

section JordanHelpers

open Module

variable {k : Type*} [Field k]

lemma jd_aeval_conj {ι : Type*} [Fintype ι] [DecidableEq ι] (P Q A : Matrix ι ι k)
    (hQP : Q * P = 1) (hPQ : P * Q = 1) (p : k[X]) :
    aeval (P * A * Q) p = P * aeval A p * Q := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp [hp, hq, Matrix.mul_add, Matrix.add_mul]
  | monomial n a =>
    have h : (P * A * Q) ^ n = P * A ^ n * Q := by
      induction n with
      | zero => simp [hPQ]
      | succ n ih =>
        rw [pow_succ, ih, pow_succ]
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc Q P, hQP, Matrix.one_mul]
    simp only [aeval_monomial, h, Algebra.algebraMap_eq_smul_one]
    simp [Matrix.mul_assoc]

lemma jd_isSemisimple_conj_diagonal {ι : Type*} [Fintype ι] [DecidableEq ι] (P Q : Matrix ι ι k)
    (hQP : Q * P = 1) (hPQ : P * Q = 1) (d : ι → k) :
    End.IsSemisimple (toLin' (P * diagonal d * Q)) := by
  classical
  set p : k[X] := ∏ μ ∈ Finset.univ.image d, (X - C μ) with hp
  refine End.isSemisimple_of_squarefree_aeval_eq_zero (p := p) ?_ ?_
  · exact ((separable_prod_X_sub_C_iff' (f := id)).mpr (fun x _ y _ h => h)).squarefree
  · have h0 : aeval d p = 0 := by
      funext i
      simp only [hp, map_prod, map_sub, aeval_X, aeval_C, Finset.prod_apply, Pi.sub_apply,
        Pi.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, Pi.zero_apply]
      exact Finset.prod_eq_zero (Finset.mem_image_of_mem d (Finset.mem_univ i)) (sub_self _)
    have h1 : aeval (diagonal d) p = 0 := by
      have : diagonal d = diagonalAlgHom k d := rfl
      rw [this, aeval_algHom_apply, h0, map_zero]
    change aeval (toLinAlgEquiv' (P * diagonal d * Q)) p = 0
    rw [aeval_algHom_apply, jd_aeval_conj P Q _ hQP hPQ, h1]
    simp

lemma jd_exists_conj_diagonal [IsAlgClosed k] {n : ℕ} (s : Matrix (Fin n) (Fin n) k)
    (hs : End.IsSemisimple (toLin' s)) :
    ∃ P : GL (Fin n) k, ∃ d : Fin n → k, s = (P : Matrix (Fin n) (Fin n) k) * diagonal d *
      ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) := by
  classical
  set f := toLin' s with hf
  let T : Set (Fin n → k) := {v | ∃ μ : k, f v = μ • v}
  have hT : Submodule.span k T = ⊤ := by
    rw [eq_top_iff, ← hs.iSup_eigenspace_eq_top, iSup_le_iff]
    intro μ v hv
    exact Submodule.subset_span ⟨μ, End.mem_eigenspace_iff.mp hv⟩
  obtain ⟨B, hBT, hBspan, hBli⟩ := exists_linearIndependent k T
  let b0 : Basis B k (Fin n → k) := Basis.mk hBli (by rw [Subtype.range_coe, hBspan, hT])
  have : Fintype B := FiniteDimensional.fintypeBasisIndex b0
  have hcard : Fintype.card B = n := by
    have := Module.finrank_eq_card_basis b0; simpa using this.symm
  let b := b0.reindex (Fintype.equivFinOfCardEq hcard)
  have hb : ∀ j, ∃ μ : k, f (b j) = μ • b j := fun j => by
    apply hBT
    simp [b, b0]
  choose d hd using hb
  let E := Pi.basisFun k (Fin n)
  let P : GL (Fin n) k := ⟨E.toMatrix b, b.toMatrix E, E.toMatrix_mul_toMatrix_flip b,
    b.toMatrix_mul_toMatrix_flip E⟩
  refine ⟨P, d, ?_⟩
  have hsP : s * E.toMatrix b = E.toMatrix b * diagonal d := by
    ext i j
    have := congrFun (hd j) i
    simp only [hf, toLin'_apply, Pi.smul_apply, smul_eq_mul] at this
    simp only [Matrix.mul_apply, Basis.toMatrix_apply, E, Pi.basisFun_repr, diagonal_apply,
      mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [mul_comm]
    exact this
  change s = E.toMatrix b * diagonal d * b.toMatrix E
  calc s = s * (E.toMatrix b * b.toMatrix E) := by rw [E.toMatrix_mul_toMatrix_flip, Matrix.mul_one]
    _ = E.toMatrix b * diagonal d * b.toMatrix E := by rw [← Matrix.mul_assoc, hsP]


lemma jd_jc_matrix [PerfectField k] {ι : Type*} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι k) :
    ∃ F : k[X], End.IsSemisimple (toLin' (aeval A F)) ∧ IsNilpotent (A - aeval A F) ∧
      ∀ S : Matrix ι ι k, End.IsSemisimple (toLin' S) → Commute S A → IsNilpotent (A - S) →
        S = aeval A F := by
  set f := toLinAlgEquiv' A with hf
  obtain ⟨n₀, hn₀, s₀, hs₀, hn₀nil, hs₀ss, hfns⟩ := End.exists_isNilpotent_isSemisimple (f := f)
  obtain ⟨F, hF⟩ : ∃ F : k[X], aeval f F = s₀ := by
    rw [Algebra.adjoin_singleton_eq_range_aeval] at hs₀
    exact hs₀
  have hsF : toLinAlgEquiv' (aeval A F) = s₀ := by rw [← aeval_algHom_apply, ← hF]
  have hnF : toLinAlgEquiv' (A - aeval A F) = n₀ := by
    rw [map_sub, hsF, ← hf, hfns]; abel
  refine ⟨F, ?_, ?_, ?_⟩
  · change End.IsSemisimple (toLinAlgEquiv' (aeval A F))
    rw [hsF]; exact hs₀ss
  · have := hn₀nil.map (toLinAlgEquiv' (R := k) (n := ι)).symm
    rwa [← hnF, AlgEquiv.symm_apply_apply] at this
  · intro S hS hSA hAS
    have hc₀ : Commute n₀ s₀ := by
      have h1 : Commute f n₀ := Algebra.commute_of_mem_adjoin_singleton_of_commute hn₀ (Commute.refl f)
      exact Algebra.commute_of_mem_adjoin_singleton_of_commute hs₀ h1.symm
    have hc : Commute (toLinAlgEquiv' (A - S)) (toLinAlgEquiv' S) := by
      apply Commute.map
      exact (Commute.sub_left hSA.symm (Commute.refl S))
    have huniq := End.isNilpotent_isSemisimple_unique hn₀nil hs₀ss (hAS.map (toLinAlgEquiv' (R := k)))
      hS hc₀ hc (by
        change n₀ + s₀ = toLinAlgEquiv' (A - S) + toLinAlgEquiv' S
        rw [← hfns, ← map_add, sub_add_cancel])
    apply (toLinAlgEquiv' (R := k) (n := ι)).injective
    rw [hsF]; exact huniq.2.symm

set_option maxHeartbeats 1000000 in
lemma jd_kolchin_fixed [IsAlgClosed k] {V : Type*} [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] [Nontrivial V] (S : Submonoid (Module.End k V))
    (hS : ∀ s ∈ S, IsNilpotent (s - 1)) :
    ∃ v : V, v ≠ 0 ∧ ∀ s ∈ S, s v = v := by
  classical
  let B : Subalgebra k (Module.End k V) := Algebra.adjoin k (S : Set (Module.End k V))
  have hSB : ∀ s ∈ S, s ∈ B := fun s hs => Algebra.subset_adjoin hs
  have hBspan : ∀ x : Module.End k V, x ∈ B → x ∈ Submodule.span k (S : Set (Module.End k V)) := by
    intro x hx
    have : x ∈ Subalgebra.toSubmodule B := hx
    rwa [Algebra.adjoin_eq_span, Submonoid.closure_eq] at this
  have : IsArtinian B V := isArtinian_of_tower k inferInstance
  obtain ⟨W, hW, -⟩ := (eq_bot_or_exists_atom_le (⊤ : Submodule B V)).resolve_left top_ne_bot
  have : IsSimpleModule B W := (isSimpleModule_iff_isAtom).mpr hW
  have : FiniteDimensional k W :=
    LinearEquiv.finiteDimensional ((Submodule.restrictScalarsEquiv k B V W).restrictScalars k)
  have : Nontrivial W := IsSimpleModule.nontrivial B W
  let ρ : B →ₐ[k] Module.End k W := Algebra.lsmul k k W
  have hρ : ∀ (r : B) (w : W), ρ r w = r • w := fun r w => rfl
  -- density: every k-linear endomorphism of W is the action of some r
  have hdense : ∀ φ : Module.End k W, ∃ r : B, ρ r = φ := by
    intro φ
    have hcomm : ∀ (ψ : Module.End B W) (w : W), φ (ψ w) = ψ (φ w) := by
      intro ψ w
      obtain ⟨c, rfl⟩ :=
        (IsSimpleModule.algebraMap_end_bijective_of_isAlgClosed k (A := B) (V := W)).2 ψ
      simp [Module.algebraMap_end_apply]
    let f : Module.End (Module.End B W) W :=
      { toFun := φ, map_add' := φ.map_add, map_smul' := fun ψ w => hcomm ψ w }
    obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := k) (M := W)
    obtain ⟨r, hr⟩ := jacobson_density f s
    exact ⟨r, LinearMap.ext_on hs (fun w hw => (hr w hw).symm)⟩
  let W' : Submodule k V := W.restrictScalars k
  let e : W' ≃ₗ[k] W := (Submodule.restrictScalarsEquiv k B V W).restrictScalars k
  have : Nontrivial W' := e.toEquiv.nontrivial
  let c : Module.End k W ≃ₐ[k] Module.End k W' := LinearEquiv.conjAlgEquiv k e.symm
  let ρ' : B →ₐ[k] Module.End k W' := c.toAlgHom.comp ρ
  have hdense' : ∀ φ : Module.End k W', ∃ r : B, ρ' r = φ := by
    intro φ
    obtain ⟨r, hr⟩ := hdense (c.symm φ)
    refine ⟨r, ?_⟩
    change c (ρ r) = φ
    rw [hr, AlgEquiv.apply_symm_apply]
  have hρ' : ∀ (r : B) (w : W'), ((ρ' r w : W') : V) = (r : Module.End k V) w := fun r w => rfl
  clear_value ρ' c ρ
  -- traces
  have htr1 : ∀ h (hh : h ∈ S), LinearMap.trace k W' (ρ' ⟨h, hSB h ‹_›⟩) = Module.finrank k W' := by
    intro h hh
    obtain ⟨N, hN⟩ := hS h hh
    have hnil : IsNilpotent (ρ' ⟨h, hSB h hh⟩ - (1 : Module.End k W')) := by
      refine ⟨N, ?_⟩
      have e : ρ' ⟨h, hSB h hh⟩ - (1 : Module.End k W') = ρ' (⟨h, hSB h hh⟩ - 1) := by rw [map_sub, map_one]
      rw [e, ← map_pow]
      have : (⟨h, hSB h hh⟩ - 1 : B) ^ N = 0 := Subtype.ext (by simpa using hN)
      rw [this, map_zero]
    have h0 : LinearMap.trace k W' (ρ' ⟨h, hSB h hh⟩ - (1 : Module.End k W')) = 0 :=
      (LinearMap.isNilpotent_trace_of_isNilpotent hnil).eq_zero
    rw [map_sub, LinearMap.trace_one, sub_eq_zero] at h0
    exact h0
  have hspanB : ∀ x, x ∈ Submodule.span k (S : Set (Module.End k V)) → x ∈ B := fun x hx =>
    (Submodule.span_le (p := Subalgebra.toSubmodule B)).mpr (fun s hs => hSB s hs) hx
  have hfix : ∀ g (hg : g ∈ S) (w : W'), ρ' ⟨g, hSB g hg⟩ w = w := by
    intro g hg
    set T := ρ' ⟨g, hSB g hg⟩ - (1 : Module.End k W') with hT
    have hΦ : ∀ r : B, LinearMap.trace k W' (T * ρ' r) = 0 := by
      rintro ⟨x, hx⟩
      have hxs := hBspan x hx
      revert hx
      refine Submodule.span_induction
        (p := fun x _ => ∀ hx : x ∈ B, LinearMap.trace k W' (T * ρ' ⟨x, hx⟩) = 0)
        ?_ ?_ ?_ ?_ hxs
      · intro x hxS hx
        have e : ρ' ⟨g, hSB g hg⟩ * ρ' ⟨x, hx⟩ = ρ' ⟨g * x, hSB _ (S.mul_mem hg hxS)⟩ := by
          rw [← map_mul]; rfl
        rw [hT, sub_mul, e, one_mul, map_sub, htr1 _ (S.mul_mem hg hxS), htr1 _ hxS, sub_self]
      · intro hx
        have : (⟨0, hx⟩ : B) = 0 := rfl
        rw [this, map_zero, mul_zero, map_zero]
      · intro x y hx hy ihx ihy hxy
        have : (⟨x + y, hxy⟩ : B) = ⟨x, hspanB x hx⟩ + ⟨y, hspanB y hy⟩ := rfl
        rw [this, map_add, mul_add, map_add, ihx, ihy, add_zero]
      · intro a x hx ihx hax
        have : (⟨a • x, hax⟩ : B) = a • ⟨x, hspanB x hx⟩ := rfl
        rw [this, map_smul, mul_smul_comm, map_smul, ihx, smul_zero]
    intro w
    have hTw : T w = 0 := by
      rw [← Module.forall_dual_apply_eq_zero_iff k]
      intro f
      obtain ⟨r, hr⟩ := hdense' (f.smulRight w)
      have h := hΦ r
      rw [hr] at h
      have e : T * f.smulRight w = f.smulRight (T w) := by
        ext v; simp
      rwa [e, LinearMap.trace_smulRight] at h
    rw [hT, LinearMap.sub_apply, sub_eq_zero] at hTw
    exact hTw
  obtain ⟨w0, hw0⟩ := exists_ne (0 : W')
  refine ⟨(w0 : V), fun h => hw0 (Subtype.ext h), fun s hs => ?_⟩
  have := congrArg Subtype.val (hfix s hs w0)
  rwa [hρ'] at this

lemma jd_kolchin_flag [IsAlgClosed k] {V : Type*} [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] (S : Submonoid (Module.End k V))
    (hS : ∀ s ∈ S, IsNilpotent (s - 1)) :
    ∀ j ≤ Module.finrank k V, ∃ b : ℕ → V, LinearIndependent k (fun i : Fin j => b i) ∧
      ∀ i < j, ∀ s ∈ S, s (b i) - b i ∈ Submodule.span k (b '' Set.Iio i) := by
  intro j
  induction j with
  | zero =>
    intro _
    exact ⟨fun _ => 0, linearIndependent_empty_type, fun i hi => absurd hi (Nat.not_lt_zero _)⟩
  | succ j ih =>
    intro hj
    obtain ⟨b, hli, hb⟩ := ih (Nat.le_of_succ_le hj)
    set W : Submodule k V := Submodule.span k (Set.range (fun i : Fin j => b i)) with hW
    have hWeq : ∀ i ≤ j, Submodule.span k (b '' Set.Iio i) ≤ W := by
      intro i hi
      apply Submodule.span_mono
      rintro _ ⟨l, hl, rfl⟩
      exact ⟨⟨l, lt_of_lt_of_le hl hi⟩, rfl⟩
    have hWj : W = Submodule.span k (b '' Set.Iio j) := by
      rw [hW]
      congr 1
      ext x
      constructor
      · rintro ⟨l, rfl⟩; exact ⟨l, l.2, rfl⟩
      · rintro ⟨l, hl, rfl⟩; exact ⟨⟨l, hl⟩, rfl⟩
    have hinv : ∀ s ∈ S, W ≤ W.comap s := by
      intro s hs
      rw [hW, Submodule.span_le]
      rintro _ ⟨l, rfl⟩
      have h1 := hWeq l l.2.le (hb l l.2 s hs)
      have h2 : b l ∈ W := Submodule.subset_span ⟨l, rfl⟩
      show s (b l) ∈ W
      have := W.add_mem h1 h2
      simpa using this
    have hWne : W ≠ ⊤ := by
      intro h
      have h1 := finrank_span_eq_card hli
      rw [← hW, h, finrank_top, Fintype.card_fin] at h1
      omega
    have : Nontrivial (V ⧸ W) :=
      (Submodule.Quotient.nontrivial_iff (p := W)).mpr hWne
    let S' : Submonoid (Module.End k (V ⧸ W)) :=
      { carrier := {t | ∃ s ∈ S, t ∘ₗ W.mkQ = W.mkQ ∘ₗ s}
        one_mem' := ⟨1, S.one_mem, rfl⟩
        mul_mem' := by
          rintro t₁ t₂ ⟨s₁, hs₁, h₁⟩ ⟨s₂, hs₂, h₂⟩
          refine ⟨s₁ * s₂, S.mul_mem hs₁ hs₂, ?_⟩
          rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.comp_assoc, h₂,
            ← LinearMap.comp_assoc, h₁, LinearMap.comp_assoc] }
    have hS' : ∀ t ∈ S', IsNilpotent (t - 1) := by
      rintro t ⟨s, hs, hts⟩
      obtain ⟨N, hN⟩ := hS s hs
      refine ⟨N, ?_⟩
      have h1 : (t - 1) ∘ₗ W.mkQ = W.mkQ ∘ₗ (s - 1) := by
        rw [LinearMap.sub_comp, LinearMap.comp_sub, hts]; rfl
      have key : ∀ m : ℕ, ((t - 1) ^ m) ∘ₗ W.mkQ = W.mkQ ∘ₗ ((s - 1) ^ m) := by
        intro m
        induction m with
        | zero => rfl
        | succ m ihm =>
          rw [pow_succ, pow_succ, Module.End.mul_eq_comp, Module.End.mul_eq_comp,
            LinearMap.comp_assoc, h1, ← LinearMap.comp_assoc, ihm, LinearMap.comp_assoc]
      have h := key N
      rw [hN, LinearMap.comp_zero] at h
      exact LinearMap.ext fun q => by
        obtain ⟨v, rfl⟩ := W.mkQ_surjective q
        exact LinearMap.congr_fun h v
    obtain ⟨q, hq0, hq⟩ := jd_kolchin_fixed S' hS'
    obtain ⟨v, rfl⟩ := W.mkQ_surjective q
    have hvW : v ∉ W := fun h => hq0 ((Submodule.Quotient.mk_eq_zero W).mpr h)
    have hsv : ∀ s ∈ S, s v - v ∈ W := by
      intro s hs
      have ht : W.mapQ W s (hinv s hs) ∈ S' := ⟨s, hs, W.mapQ_mkQ W s⟩
      have h := hq _ ht
      rw [← LinearMap.comp_apply, W.mapQ_mkQ, LinearMap.comp_apply] at h
      rw [← Submodule.Quotient.mk_eq_zero W, Submodule.Quotient.mk_sub]
      exact sub_eq_zero.mpr h
    let b' : ℕ → V := fun i => if i < j then b i else v
    refine ⟨b', ?_, ?_⟩
    · have e : (fun i : Fin (j + 1) => b' i) = Fin.snoc (fun i : Fin j => b i) v := by
        funext i
        refine Fin.lastCases ?_ (fun i => ?_) i
        · simp [b']
        · simp [b', i.2]
      rw [e]
      exact hli.finSnoc hvW
    · intro i hi s hs
      have hij : i ≤ j := Nat.lt_succ_iff.mp hi
      have himg : b' '' Set.Iio i = b '' Set.Iio i := by
        ext x
        constructor
        · rintro ⟨l, hl, rfl⟩
          exact ⟨l, hl, by simp [b', lt_of_lt_of_le hl hij]⟩
        · rintro ⟨l, hl, rfl⟩
          exact ⟨l, hl, by simp [b', lt_of_lt_of_le hl hij]⟩
      rw [himg]
      rcases lt_or_eq_of_le hij with hij' | rfl
      · simp only [b', hij', ite_true]
        exact hb i hij' s hs
      · simp only [b', lt_irrefl, ite_false]
        rw [← hWj]
        exact hsv s hs

end JordanHelpers

#print axioms jd_aeval_conj
#print axioms jd_isSemisimple_conj_diagonal
#print axioms jd_exists_conj_diagonal
#print axioms jd_jc_matrix
#print axioms jd_kolchin_fixed
#print axioms jd_kolchin_flag

/-- **Multiplicative Jordan decomposition in `GL_n`.** Over an algebraically closed field `k`,
every invertible `n × n` matrix `g` is a product `g = g_s * g_u` with `g_s` semisimple
(some basis makes it diagonal: `g_s = P * diagonal d * P⁻¹`), `g_u` unipotent (`g_u - 1`
nilpotent) and `g_s`, `g_u` commuting; `g_s` is a polynomial in `g`; and any other such
commuting split `g = s * u` has `s = g_s` and `u = g_u`. (Mathlib has no linear algebraic
groups, so the card's claim is stated for the group of all invertible matrices.) -/
theorem jordan_decomposition_semisimple_mul_unipotent {k : Type*} [Field k] [IsAlgClosed k]
    {n : ℕ} (g : GL (Fin n) k) :
    ∃ s u : Matrix (Fin n) (Fin n) k,
      (∃ P : GL (Fin n) k, ∃ d : Fin n → k, s = (P : Matrix (Fin n) (Fin n) k) * diagonal d *
        ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k)) ∧
      IsNilpotent (u - 1) ∧ Commute s u ∧ (g : Matrix (Fin n) (Fin n) k) = s * u ∧
      (∃ f : k[X], s = aeval (g : Matrix (Fin n) (Fin n) k) f) ∧
      ∀ s' u' : Matrix (Fin n) (Fin n) k,
        (∃ P : GL (Fin n) k, ∃ d : Fin n → k, s' = (P : Matrix (Fin n) (Fin n) k) * diagonal d *
          ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k)) →
        IsNilpotent (u' - 1) → Commute s' u' → (g : Matrix (Fin n) (Fin n) k) = s' * u' →
        s' = s ∧ u' = u := by
  set G : Matrix (Fin n) (Fin n) k := (g : Matrix (Fin n) (Fin n) k) with hG
  obtain ⟨F, hFss, hFnil, hFuniq⟩ := jd_jc_matrix G
  set s := aeval G F with hs
  have hsG : Commute s G :=
    (Algebra.commute_of_mem_adjoin_singleton_of_commute (R := k)
      (by rw [Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨F, rfl⟩) (Commute.refl G)).symm
  have hsn : Commute (G - s) s := (hsG.symm.sub_left (Commute.refl s))
  have hsunit : IsUnit s := by
    have h := (hFnil.neg).isUnit_add_left_of_commute (Units.isUnit g)
      ((Commute.refl G).sub_left hsG).neg_left
    convert h using 1; rw [← hG]; abel
  obtain ⟨U, hU⟩ := hsunit
  set u := (↑U⁻¹ : Matrix (Fin n) (Fin n) k) * G with hu
  have hsU : Commute s (↑U⁻¹ : Matrix (Fin n) (Fin n) k) := by
    rw [← hU]; exact (Commute.refl (U : Matrix (Fin n) (Fin n) k)).units_inv_right
  have hGsu : G = s * u := by
    rw [hu, ← Matrix.mul_assoc, ← hU, Units.mul_inv, Matrix.one_mul]
  refine ⟨s, u, jd_exists_conj_diagonal s hFss, ?_, hsU.mul_right hsG, hGsu, ⟨F, rfl⟩, ?_⟩
  · have e : u - 1 = (↑U⁻¹ : Matrix (Fin n) (Fin n) k) * (G - s) := by
      rw [Matrix.mul_sub, ← hu, ← hU, Units.inv_mul]
    rw [e]
    have hUG : Commute (↑U⁻¹ : Matrix (Fin n) (Fin n) k) G := by
      have h := hsG; rw [← hU] at h; exact h.units_inv_left
    exact Commute.isNilpotent_mul_left (hUG.sub_right hsU.symm) hFnil
  · intro s' u' hs' hu' hc' hG'
    obtain ⟨P, d, hP⟩ := hs'
    have hss' : Module.End.IsSemisimple (toLin' s') := by
      rw [hP]
      exact jd_isSemisimple_conj_diagonal _ _ (by simp) (by simp) d
    have hs'G : Commute s' G := by rw [hG']; exact (Commute.refl s').mul_right hc'
    have hnil' : IsNilpotent (G - s') := by
      have : G - s' = s' * (u' - 1) := by rw [Matrix.mul_sub, Matrix.mul_one, hG']
      rw [this]
      exact Commute.isNilpotent_mul_left (hc'.sub_right (Commute.one_right _)) hu'
    have h1 : s' = s := hFuniq s' hss' hs'G hnil'
    refine ⟨h1, ?_⟩
    have : s * u' = s * u := by rw [← h1, ← hG', h1]; exact hGsu
    have := congrArg (fun M => (↑U⁻¹ : Matrix (Fin n) (Fin n) k) * M) this
    simpa [← Matrix.mul_assoc, ← hU] using this

/-- **Linear maps that respect `g` respect both parts.** Let `y` act on `k^n` and `z` on `k^m`,
both invertible, with commuting splits `y = s₁ * u₁` and `z = s₂ * u₂` (semisimple times
unipotent), and let `L : k^n → k^m` be linear with `L y = z L`. Then `L s₁ = s₂ L` and
`L u₁ = u₂ L`. -/
theorem jordan_parts_respect_intertwining_map {k : Type*} [Field k] [IsAlgClosed k]
    {n m : ℕ} (y : GL (Fin n) k) (z : GL (Fin m) k) (L : Matrix (Fin m) (Fin n) k)
    (hL : L * (y : Matrix (Fin n) (Fin n) k) = (z : Matrix (Fin m) (Fin m) k) * L)
    (s₁ u₁ : Matrix (Fin n) (Fin n) k)
    (hs₁ : ∃ P : GL (Fin n) k, ∃ d : Fin n → k, s₁ = (P : Matrix (Fin n) (Fin n) k) *
      diagonal d * ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k))
    (hu₁ : IsNilpotent (u₁ - 1)) (hc₁ : Commute s₁ u₁)
    (hy : (y : Matrix (Fin n) (Fin n) k) = s₁ * u₁)
    (s₂ u₂ : Matrix (Fin m) (Fin m) k)
    (hs₂ : ∃ P : GL (Fin m) k, ∃ d : Fin m → k, s₂ = (P : Matrix (Fin m) (Fin m) k) *
      diagonal d * ((P⁻¹ : GL (Fin m) k) : Matrix (Fin m) (Fin m) k))
    (hu₂ : IsNilpotent (u₂ - 1)) (hc₂ : Commute s₂ u₂)
    (hz : (z : Matrix (Fin m) (Fin m) k) = s₂ * u₂) :
    L * s₁ = s₂ * L ∧ L * u₁ = u₂ * L := by
  obtain ⟨P₁, d₁, rfl⟩ := hs₁
  obtain ⟨P₂, d₂, rfl⟩ := hs₂
  set s₁ := (P₁ : Matrix (Fin n) (Fin n) k) * diagonal d₁ * ((P₁⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) with hs₁
  set s₂ := (P₂ : Matrix (Fin m) (Fin m) k) * diagonal d₂ * ((P₂⁻¹ : GL (Fin m) k) : Matrix (Fin m) (Fin m) k) with hs₂
  set Y : Matrix (Fin n ⊕ Fin m) (Fin n ⊕ Fin m) k := fromBlocks (y : Matrix (Fin n) (Fin n) k) 0 0 (z : Matrix (Fin m) (Fin m) k)
  set S : Matrix (Fin n ⊕ Fin m) (Fin n ⊕ Fin m) k := fromBlocks s₁ 0 0 s₂ with hS
  have hSss : Module.End.IsSemisimple (toLin' S) := by
    have hconj : S = fromBlocks (P₁ : Matrix (Fin n) (Fin n) k) 0 0 (P₂ : Matrix (Fin m) (Fin m) k) *
        diagonal (Sum.elim d₁ d₂) * fromBlocks ((P₁⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) 0 0
          ((P₂⁻¹ : GL (Fin m) k) : Matrix (Fin m) (Fin m) k) := by
      rw [← fromBlocks_diagonal, fromBlocks_multiply, fromBlocks_multiply]; simp [hS, s₁, s₂]
    rw [hconj]
    apply jd_isSemisimple_conj_diagonal
    · rw [fromBlocks_multiply]; simp
    · rw [fromBlocks_multiply]; simp
  have hSY : Commute S Y := by
    have h1 : s₁ * (s₁ * u₁) = (s₁ * u₁) * s₁ := ((Commute.refl s₁).mul_right hc₁).eq
    have h2 : s₂ * (s₂ * u₂) = (s₂ * u₂) * s₂ := ((Commute.refl s₂).mul_right hc₂).eq
    show S * Y = Y * S
    simp only [S, Y, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
    rw [hy, hz, h1, h2]
  have hYS : IsNilpotent (Y - S) := by
    have e : Y - S = fromBlocks (s₁ * (u₁ - 1)) 0 0 (s₂ * (u₂ - 1)) := by
      ext (i|i) (j|j) <;> simp [Y, S, hy, hz, Matrix.mul_sub]
    obtain ⟨a, ha⟩ := (Commute.isNilpotent_mul_left (hc₁.sub_right (Commute.one_right _)) hu₁)
    obtain ⟨b, hb⟩ := (Commute.isNilpotent_mul_left (hc₂.sub_right (Commute.one_right _)) hu₂)
    refine ⟨a + b, ?_⟩
    rw [e, fromBlocks_diagonal_pow, pow_add, pow_add, ha, hb]; simp
  obtain ⟨F, -, -, huniq⟩ := jd_jc_matrix Y
  have hSF : S = aeval Y F := huniq S hSss hSY hYS
  set L' : Matrix (Fin n ⊕ Fin m) (Fin n ⊕ Fin m) k := fromBlocks 0 0 L 0 with hL'
  have hLY : Commute L' Y := by
    show L' * Y = Y * L'
    simp only [L', Y, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, hL]
  have hLS : Commute L' S := by
    rw [hSF]
    exact Algebra.commute_of_mem_adjoin_singleton_of_commute (R := k)
      (by rw [Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨F, rfl⟩) hLY
  have h1 : L * s₁ = s₂ * L := by
    have h := hLS.eq
    simp only [L', S, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero,
      zero_add] at h
    exact (fromBlocks_inj.mp h).2.2.1
  refine ⟨h1, ?_⟩
  have hs₂u : IsUnit s₂ := by
    rw [Matrix.isUnit_iff_isUnit_det]
    have hz' : IsUnit (z : Matrix (Fin m) (Fin m) k).det :=
      (Matrix.isUnit_iff_isUnit_det _).mp (Units.isUnit z)
    rw [hz, Matrix.det_mul] at hz'
    exact isUnit_of_mul_isUnit_left hz'
  obtain ⟨V, hV⟩ := hs₂u
  have h2 : s₂ * (L * u₁) = s₂ * (u₂ * L) := by
    rw [← Matrix.mul_assoc, ← h1, Matrix.mul_assoc, ← hy, hL, hz, Matrix.mul_assoc]
  have := congrArg (fun M => (↑V⁻¹ : Matrix (Fin m) (Fin m) k) * M) h2
  simpa [← Matrix.mul_assoc, ← hV] using this

/-- **Kolchin's theorem.** Over an algebraically closed field `k`, with `n ≥ 1`, a group `G` of
invertible `n × n` matrices, every one of them unipotent, fixes some nonzero vector `v`; and
one change of basis `P` makes every member upper unitriangular (1 on the diagonal, 0 below). -/
theorem kolchin_unipotent_group_fixes_vector_and_is_unitriangular {k : Type*} [Field k]
    [IsAlgClosed k] {n : ℕ} (hn : 1 ≤ n) (G : Subgroup (GL (Fin n) k))
    (hG : ∀ u ∈ G, IsNilpotent ((u : Matrix (Fin n) (Fin n) k) - 1)) :
    (∃ v : Fin n → k, v ≠ 0 ∧ ∀ u ∈ G, (u : Matrix (Fin n) (Fin n) k) *ᵥ v = v) ∧
    ∃ P : GL (Fin n) k, ∀ u ∈ G,
      (∀ i, (((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
          (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k)) i i = 1) ∧
      ∀ i j, j < i → (((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
          (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k)) i j = 0 := by
  classical
  let φ : GL (Fin n) k →* Module.End k (Fin n → k) :=
    (toLinAlgEquiv' (R := k) (n := Fin n)).toAlgHom.toRingHom.toMonoidHom.comp (Units.coeHom _)
  have hφ : ∀ u : GL (Fin n) k, φ u = toLin' (u : Matrix (Fin n) (Fin n) k) := fun u => rfl
  let S : Submonoid (Module.End k (Fin n → k)) := G.toSubmonoid.map φ
  have hS : ∀ s ∈ S, IsNilpotent (s - 1) := by
    rintro s ⟨u, hu, rfl⟩
    have h := (hG u hu).map (toLinAlgEquiv' (R := k) (n := Fin n))
    rw [map_sub, map_one] at h
    exact h
  have hmemS : ∀ u ∈ G, toLin' (u : Matrix (Fin n) (Fin n) k) ∈ S := fun u hu => ⟨u, hu, rfl⟩
  have : Nontrivial (Fin n → k) := by
    have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    infer_instance
  refine ⟨?_, ?_⟩
  · obtain ⟨v, hv0, hv⟩ := jd_kolchin_fixed S hS
    refine ⟨v, hv0, fun u hu => ?_⟩
    have := hv _ (hmemS u hu)
    rwa [toLin'_apply] at this
  · obtain ⟨b, hli, hb⟩ := jd_kolchin_flag S hS n (by simp)
    have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    let bb : Module.Basis (Fin n) k (Fin n → k) :=
      basisOfLinearIndependentOfCardEqFinrank hli (by simp)
    have hbb : ∀ i : Fin n, bb i = b i := fun i => by
      simp [bb]
    let E := Pi.basisFun k (Fin n)
    let P : GL (Fin n) k := ⟨E.toMatrix bb, bb.toMatrix E, E.toMatrix_mul_toMatrix_flip bb,
      bb.toMatrix_mul_toMatrix_flip E⟩
    refine ⟨P, fun u hu => ?_⟩
    have hconj : ((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
        (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k) =
        LinearMap.toMatrix bb bb (toLin' (u : Matrix (Fin n) (Fin n) k)) := by
      rw [← basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix bb E bb E,
        LinearMap.toMatrix_eq_toMatrix', LinearMap.toMatrix'_toLin']
      rfl
    have hentry : ∀ i j, (((P⁻¹ : GL (Fin n) k) : Matrix (Fin n) (Fin n) k) *
        (u : Matrix (Fin n) (Fin n) k) * (P : Matrix (Fin n) (Fin n) k)) i j =
        (if i = j then 1 else 0) +
          bb.repr (toLin' (u : Matrix (Fin n) (Fin n) k) (bb j) - bb j) i := by
      intro i j
      rw [hconj, LinearMap.toMatrix_apply, map_sub, Finsupp.sub_apply, bb.repr_self,
        Finsupp.single_apply]
      split_ifs with h1 h2 h2 <;> subst_vars <;> simp_all
    have hsupp : ∀ j, ↑(bb.repr (toLin' (u : Matrix (Fin n) (Fin n) k) (bb j) - bb j)).support ⊆
        {l : Fin n | l < j} := by
      intro j
      rw [← bb.mem_span_image]
      have h := hb j j.2 _ (hmemS u hu)
      rw [hbb]
      convert h using 2
      ext x
      constructor
      · rintro ⟨l, hl, rfl⟩; exact ⟨l, hl, (hbb l).symm⟩
      · rintro ⟨l, hl, rfl⟩
        exact ⟨⟨l, lt_trans hl j.2⟩, hl, hbb _⟩
    have hzero : ∀ i j, ¬ i < j →
        bb.repr (toLin' (u : Matrix (Fin n) (Fin n) k) (bb j) - bb j) i = 0 := by
      intro i j hij
      by_contra h
      exact hij (hsupp j (Finsupp.mem_support_iff.mpr h))
    refine ⟨fun i => ?_, fun i j hji => ?_⟩
    · rw [hentry, hzero i i (lt_irrefl _), add_zero]; simp
    · rw [hentry, hzero i j (not_lt.mpr hji.le), add_zero]; simp [ne_of_gt hji]

-- The frame change g = [[2, 1], [0, 2]] is the zoom [[2, 0], [0, 2]] times the boost
-- [[1, 1/2], [0, 1]], in either order, and the boost minus I squares to 0.
example :
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℚ) = !![2, 0; 0, 2] * !![1, 1/2; 0, 1] ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℚ) = !![1, 1/2; 0, 1] * !![2, 0; 0, 2] ∧
    (!![1, 1/2; 0, 1] - 1 : Matrix (Fin 2) (Fin 2) ℚ) ^ 2 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply, Fin.sum_univ_two, pow_two, Matrix.one_apply]

-- Ten frame changes: g^10 = [[1024, 5120], [0, 1024]].
example : (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) ℤ) ^ 10 = !![1024, 5120; 0, 1024] := by
  decide

-- In characteristic p, [[1, 1], [0, 1]]^p = I for p = 2, 3, 5, 7.
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 2)) ^ 2 = 1 := by decide
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 3 = 1 := by decide
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 5)) ^ 5 = 1 := by decide
example : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) (ZMod 7)) ^ 7 = 1 := by decide

-- Over F_3, g has order 6, g^3 = [[2, 0], [0, 2]] = g_s and g^4 = [[1, 2], [0, 1]] = g_u.
example :
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 3 = !![2, 0; 0, 2] ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 4 = !![1, 2; 0, 1] ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 6 = 1 ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 2 ≠ 1 ∧
    (!![2, 1; 0, 2] : Matrix (Fin 2) (Fin 2) (ZMod 3)) ^ 3 ≠ 1 := by
  decide

-- Step 2: for rho(g) = [[2, 1, 1], [0, 2, 2], [0, 0, 4]], f(t) = 2 + (t - 2)^2 / 2 gives
-- f(rho(g)) = [[2, 0, 2], [0, 2, 2], [0, 0, 4]].
example :
    let R : Matrix (Fin 3) (Fin 3) ℚ := !![2, 1, 1; 0, 2, 2; 0, 0, 4]
    2 + (1 / 2 : ℚ) • ((R - 2) * (R - 2)) = !![2, 0, 2; 0, 2, 2; 0, 0, 4] := by
  intro R
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [R, Matrix.mul_apply, Fin.sum_univ_three, Matrix.ofNat_apply, Matrix.one_apply]

-- Step 3: Sym^2(g) = [[4, 2, 1], [0, 4, 4], [0, 0, 4]] is 4I times [[1, 1/2, 1/4], [0, 1, 1], [0, 0, 1]].
example :
    (!![4, 2, 1; 0, 4, 4; 0, 0, 4] : Matrix (Fin 3) (Fin 3) ℚ) =
      !![4, 0, 0; 0, 4, 0; 0, 0, 4] * !![1, 1/2, 1/4; 0, 1, 1; 0, 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

-- What breaks: a = [[1, 1], [0, 1]] and b = [[1, 0], [1, 1]] are unipotent, but ab has trace 3.
example :
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 1, 1] = !![2, 1; 1, 1] ∧
    (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 3 := by
  decide

-- U_3 over F_2 has 8 members, and the commutator of I + E12 and I + E23 is I + E13.
example :
    (Finset.univ.filter (fun M : Matrix (Fin 3) (Fin 3) (ZMod 2) =>
      M 0 0 = 1 ∧ M 1 1 = 1 ∧ M 2 2 = 1 ∧ M 1 0 = 0 ∧ M 2 0 = 0 ∧ M 2 1 = 0)).card = 8 := by
  decide

example :
    let a : Matrix (Fin 3) (Fin 3) (ZMod 2) := !![1, 1, 0; 0, 1, 0; 0, 0, 1]
    let b : Matrix (Fin 3) (Fin 3) (ZMod 2) := !![1, 0, 0; 0, 1, 1; 0, 0, 1]
    a * a = 1 ∧ b * b = 1 ∧ a * b * a * b = !![1, 0, 1; 0, 1, 0; 0, 0, 1] := by
  decide

-- GL_2(F_3) has 48 members.
example :
    (Finset.univ.filter (fun M : Matrix (Fin 2) (Fin 2) (ZMod 3) =>
      M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0)).card = 48 := by
  decide

#print axioms jordan_decomposition_semisimple_mul_unipotent
#print axioms jordan_parts_respect_intertwining_map
#print axioms kolchin_unipotent_group_fixes_vector_and_is_unitriangular
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'jd_aeval_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
'jd_isSemisimple_conj_diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'jd_exists_conj_diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'jd_jc_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
'jd_kolchin_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'jd_kolchin_flag' depends on axioms: [propext, Classical.choice, Quot.sound]
'jordan_decomposition_semisimple_mul_unipotent' depends on axioms: [propext, Classical.choice, Quot.sound]
'jordan_parts_respect_intertwining_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'kolchin_unipotent_group_fixes_vector_and_is_unitriangular' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **A faster zoom.** Set `g` to `[[3, 1], [0, 3]]`. Guess first: what are the parts? The script prints $`g_s`$ = `[[3, 0], [0, 3]]` and $`g_u`$ = `[[1, 1/3], [0, 1]]`, and the first assert stops it.
> - **Another embedding.** In `rep`, change the basis matrix to `[[1, 1, 0], [0, 1, 0], [1, 0, 1]]`. Guess first: does anything fail? Nothing does: $`\rho(g)_s`$ becomes `[[2, 0, 0], [0, 2, 0], [-2, 2, 4]]`, still equal to $`\rho(g_s)`$ and to $`f(\rho(g))`$.
> - **Another prime.** In `o = order(g3, 3)`, use 5 for 3. Guess first: what is the order? The semisimple part $`2I`$ has order 4 and the unipotent part has order 5, so $`g`$ has order 20, and an assert stops the run.

---

## The usual mistake

> [!warning]
> **Reading the semisimple part off the diagonal.** For `h = [[1, 1], [0, 2]]`, diag(1, 2) times `[[1, 1], [0, 1]]` gives $`h`$ in one order only. The eigenvalues 1 and 2 differ, so $`h`$ is already diagonalisable: $`h_s = h`$ and $`h_u = I`$. The semisimple part comes from the eigenvalues, not from the printed entries.
>
> - **Forgetting that the factors must commute.** Then $`s'u'`$ is a second split of $`g`$, with a first factor of trace 3, not 4.
> - **Calling a group unipotent because its generators are.** $`a`$ and $`b`$ are unipotent; $`ab`$ has trace 3, and they fix no common nonzero vector.
> - **Expecting order exactly $`p`$.** $`U_3(\mathbb{F}_2)`$ has two members of order 4.
> - **Trusting log and exp in characteristic $`p`$.** $`\log`$ divides by 2, 3, …; over $`\mathbb{F}_2`$ the term $`(u - I)^2/2`$ is undefined.

---

## Where you meet it in real life

- **Physics: Galilean and Lorentz boosts.** A Galilean boost `[[1, v], [0, 1]]` is unipotent, and boosts at speeds $`v`$ and $`w`$ compose to a boost at $`v + w`$. A Lorentz boost has two different positive eigenvalues, a number and its reciprocal, so it is semisimple.
- **Linear recurrences and differential equations.** A step matrix's powers are $`g_s^n g_u^n`$. The semisimple part sets the growth $`2^n`$, and the unipotent part adds the polynomial factor, as in $`n \cdot 2^{n-1}`$. The additive split gives $`e^{gt} = e^{g_s t} e^{g_n t}`$ in [The matrix exponential](../../08-Differential%20equations%20and%20dynamics/04-Systems%20and%20the%20Matrix%20Exponential/04-the-matrix-exponential.md).
- **Finite groups of Lie type.** In $`\mathrm{GL}_n(\mathbb{F}_p)`$ the upper unitriangular group is a Sylow $`p`$-subgroup, a largest subgroup of $`p`$-power order. In $`\mathrm{GL}_2(\mathbb{F}_3)`$ it is the 3 unipotent members of $`B`$.

> **Say it back**
> An invertible matrix over an algebraically closed field is, in exactly one way, a semisimple matrix times a commuting unipotent matrix. Polynomial homomorphisms keep the split, and both parts of a member of a group lie in that group. In characteristic $`p`$ the unipotent part is the $`p`$-power part of the order: over $`\mathbb{F}_3`$, the frame change of order 6 has $`g^3 = g_s`$ and $`g^4 = g_u`$. Kolchin's theorem says a group of unipotent matrices fixes a nonzero vector, so a flag of fixed steps makes all its members upper unitriangular. Such groups are therefore nilpotent, like $`U_3(\mathbb{F}_2)`$, the dihedral group of order 8.

---

## What this builds on

- [The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md): the tangent space at the identity, where Step 8's $`\log`$ lands.
- [Linear algebraic groups](01-linear-algebraic-groups.md): closed subgroups of $`\mathrm{GL}_n`$ and the regular representation on $`k[G]`$, which carry the split to the whole group in Step 4.
- [Jordan form](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/10-jordan-canonical-form.md): blocks $`\lambda I + N`$, the additive split this card turns into a product.
- [Generalised eigenvectors](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/09-generalised-eigenvectors.md): the split of space into one piece per eigenvalue, on which $`f(g)`$ acts as $`\lambda`$ in Step 2.

## Where this goes next

- [Tori](06-tori-characters-and-cocharacters.md): the next card. It studies connected groups made only of semisimple elements, the commuting zooms such as the diagonal $`T`$ in $`\mathrm{GL}_2`$.
- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): the largest connected solvable subgroups (commutator subgroups of commutator subgroups end at $`I`$); each is a torus times its unipotent members, as the 12 members of $`B(\mathbb{F}_3)`$ include its 3 unipotent ones.
- [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md): how $`\mathrm{GL}_2(\mathbb{F}_3)`$ splits into $`B`$ and $`BsB`$.
- [Root data](09-root-data-and-reductive-groups.md): reductive groups, those with no nontrivial connected normal unipotent subgroup, classified by their tori.
- [Lie algebra](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md): the exponential map for all matrix groups over $`\mathbb{R}`$ and $`\mathbb{C}`$, where Step 8's finite series becomes a convergent one.

Kolchin triangularises a group whose members are all unipotent; which connected groups can be triangularised when the members are allowed a semisimple part is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Humphreys, James E. *Linear Algebraic Groups*. Springer, 1975 (Graduate Texts in Mathematics 21). [doi:10.1007/978-1-4684-9443-3](https://doi.org/10.1007/978-1-4684-9443-3). Chapter VI, section 15: the Jordan–Chevalley decomposition and its preservation by homomorphisms; Chapter VII, section 17: unipotent groups and Kolchin's theorem.
- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Section 2.4: the Jordan decomposition in an algebraic group, proved through the regular representation.
- Borel, Armand. *Linear Algebraic Groups*, 2nd ed. Springer, 1991 (Graduate Texts in Mathematics 126). [doi:10.1007/978-1-4612-0941-6](https://doi.org/10.1007/978-1-4612-0941-6). Chapter I, section 4: the Jordan decomposition, with $`G_s`$ and $`G_u`$ and the commutative case $`G = G_s \times G_u`$.
- Radjavi, Heydar, and Peter Rosenthal. *Simultaneous Triangularization*. Springer, 2000 (Universitext). [doi:10.1007/978-1-4612-1200-3](https://doi.org/10.1007/978-1-4612-1200-3). Chapter 1, "Algebras of Matrices": Burnside's theorem, the step Kolchin's proof uses.
