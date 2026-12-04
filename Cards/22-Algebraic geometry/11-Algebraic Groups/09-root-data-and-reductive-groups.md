# Root data: the lattices, roots and coroots of a reductive group, which tell SL_2 from PGL_2 and classify connected reductive groups over an algebraically closed field

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Algebraic Groups](../README.md#s11) → Root data

---

## General Overview

Over $`\mathbb{F}_3`$ (the numbers 0, 1, 2, with arithmetic that wraps at 3) take two matrix groups. $`\mathrm{SL}_2(\mathbb{F}_3)`$ is the 2 × 2 matrices of determinant 1. $`\mathrm{PGL}_2(\mathbb{F}_3)`$ is the invertible 2 × 2 matrices, with two counted as one when they differ by a scalar factor. Each has 24 members.

Over $`\mathbb{C}`$ the two groups have the same Lie algebra, the 2 × 2 matrices of trace 0. Yet they differ. In $`\mathrm{SL}_2`$ the matrices 1 and −1 commute with everything, so the centre has 2 members. In $`\mathrm{PGL}_2`$ only the identity does.

A few whole numbers, read from the diagonal matrices, see the difference:

- In $`\mathrm{SL}_2`$, conjugating by $`\mathrm{diag}(t, 1/t)`$ scales the corner matrix `e = [[0, 1], [0, 0]]` by $`t^2`$. The exponent 2 is the **root**. The diagonal matrices are traced out by $`s \mapsto \mathrm{diag}(s^1, s^{-1})`$; the exponent 1 is the **coroot**.
- In $`\mathrm{PGL}_2`$ the same readings give root 1 and coroot 2.

Both products are 2. The two lists are mirror images, and these integers decide the group: its centre, its fundamental group and everything else. The field on this card is algebraically closed (every polynomial has a root), such as $`\mathbb{C}`$. Finite fields serve only as test cases whose points can be counted.

**A connected reductive group is determined up to isomorphism by its root datum: the character and cocharacter lattices of a maximal torus, the roots (the torus's weights on the Lie algebra) and the coroots (the tori of the copies of SL_2 attached to the roots), tied by $`\langle \alpha, \alpha^\vee \rangle = 2`$ and closed under reflections; every reduced root datum (no root twice another) comes from such a group, and the centre and fundamental group are read off as $`X^*/\mathbb{Z}R`$ and $`X_*/\mathbb{Z}R^\vee`$.**

**What kind of fact this is:** reductive group, root, root datum and reduced root datum are definitions. The root data of $`\mathrm{GL}_n`$, $`\mathrm{SL}_2`$ and $`\mathrm{PGL}_2`$, their axioms and the rank-1 list are computed and proved here. The coroot construction and the centre and fundamental-group formulas are stated with their key step. The isomorphism and existence theorems are stated with sources.

### The picture: from a group to its root datum, and back

```mermaid
flowchart LR
    G["connected reductive group G<br/>such as SL_2"] -->|"pick a maximal torus"| T["T = diag(t, 1/t)"]
    T -->|"characters"| X["X^*(T) = Z"]
    T -->|"cocharacters"| Xv["X_*(T) = Z"]
    G -->|"T acts on Lie(G)"| R["roots 2, -2"]
    G -->|"the SL_2 of each root"| Rv["coroots 1, -1"]
    X --> D["root datum<br/>(Z, {2, -2}, Z, {1, -1})"]
    Xv --> D
    R --> D
    Rv --> D
    D -->|"X^*/ZR"| Z["centre: Z/2, so 1 and -1"]
    D -->|"X_*/ZR^v"| P["fundamental group: 0"]
    D -.->|"existence theorem"| G
```

Solid arrows are computed on this card. The dashed arrow is the existence theorem: the datum alone rebuilds the group.

---

## The formula

Notation already in use ([Tori](06-tori-characters-and-cocharacters.md)): $`\mathbb{G}_m`$ is the multiplicative group (the nonzero numbers under multiplication), a **character** of a torus $`T`$ is a homomorphism $`\chi : T \to \mathbb{G}_m`$, a **cocharacter** is one $`\lambda : \mathbb{G}_m \to T`$, and they form the lattices $`X^*(T)`$ and $`X_*(T)`$, paired by $`\chi(\lambda(s)) = s^{\langle \chi, \lambda \rangle}`$. $`\mathrm{Lie}(G)`$ is the tangent space at the identity, and $`\mathrm{Ad}(g)`$ is conjugation by $`g`$ on it ([The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md)). $`W = N(T)/T`$ is the Weyl group ([The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md)).

**Reductive.** A matrix is unipotent when its only eigenvalue is 1, such as `[[1, x], [0, 1]]` ([Jordan decomposition in an algebraic group](05-jordan-decomposition-and-unipotent-groups.md)). The **unipotent radical** of $`G`$ is its largest connected normal subgroup of unipotent elements. A connected linear algebraic group over an algebraically closed field is **reductive** when that radical is trivial, and **semisimple** when, in addition, its centre is finite. $`\mathrm{GL}_n`$ is reductive with centre the scalars. $`\mathrm{SL}_2`$ and $`\mathrm{PGL}_2`$ are semisimple. The upper triangular group $`B`$ is not reductive.

**Roots and the datum.** Fix a maximal torus $`T`$. A **root** is a nonzero character $`\alpha`$ with $`\mathrm{Ad}(t)\, e_\alpha = \alpha(t)\, e_\alpha`$ for some nonzero $`e_\alpha`$ in $`\mathrm{Lie}(G)`$ and every $`t`$ in $`T`$. Each root has a **coroot** $`\alpha^\vee`$ in $`X_*(T)`$, built in Step 2. $`R`$ and $`R^\vee`$ are the sets of roots and coroots.

```math
\Psi(G, T) = \big(X^*(T),\ R,\ X_*(T),\ R^\vee\big), \qquad \langle \alpha, \alpha^\vee \rangle = 2, \qquad s_\alpha(x) = x - \langle x, \alpha^\vee \rangle\, \alpha \ \text{ maps } R \text{ to } R, \qquad s_{\alpha^\vee}(y) = y - \langle \alpha, y \rangle\, \alpha^\vee \ \text{ maps } R^\vee \text{ to } R^\vee
```

**Read it aloud:** a root datum is two dual lattices with roots in the first and matching coroots in the second; each root pairs with its coroot to give 2, and the reflection built from each pair carries roots to roots and coroots to coroots.

A root datum is **reduced** when no root is twice another: if $`\alpha`$ is a root, $`2\alpha`$ is not. Every $`\Psi(G, T)`$ is reduced (Springer, chapter 7). The two axioms alone do not force it: on $`\mathbb{Z}`$, the roots $`\pm 1, \pm 2`$ with coroots $`\pm 2, \pm 1`$ pass both, and no reductive group has that datum.

The centre $`Z(G)`$ and the fundamental group $`\pi_1(G)`$:

```math
X^*\big(Z(G)\big) \cong X^*(T) / \mathbb{Z}R, \qquad \pi_1(G) = X_*(T) / \mathbb{Z}R^\vee
```

**Read it aloud:** the centre's characters are the torus's characters modulo whole-number combinations of roots; the fundamental group is the cocharacters modulo combinations of coroots.

The classification, for connected reductive $`G, G'`$ over an algebraically closed field, in any characteristic:

```math
G \cong G' \iff \Psi(G) \cong \Psi(G'), \qquad \text{and every reduced root datum is } \Psi(G) \text{ for some } G
```

**Read it aloud:** two such groups are isomorphic exactly when their root data match, and every reduced root datum comes from a group.

| Symbol | Plain meaning | In our example ($`\mathrm{SL}_2`$) | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$, $`G`$, $`\mathbb{F}_q`$ | an algebraically closed field; a connected reductive group; the test field with $`q`$ members | $`\mathbb{C}`$; $`\mathrm{SL}_2`$; $`\mathbb{F}_3`$ | a larger $`q`$ gives larger centres for $`\mathrm{GL}_n`$ |
| $`T`$, $`\mathbb{G}_m`$ | a maximal torus: a largest subgroup that is a copy of $`\mathbb{G}_m^n`$; the nonzero numbers under multiplication | $`\mathrm{diag}(t, 1/t)`$ | — |
| $`\mathrm{Lie}(G)`$, $`\mathrm{Ad}(t)`$, $`E_{ij}`$ | the Lie algebra; conjugation on it; the matrix with one 1, in row $`i`$, column $`j`$ | trace-0 matrices; $`e \mapsto t^2 e`$; $`e = E_{12}`$, $`f = E_{21}`$ | — |
| $`X^*(T)`$, $`X_*(T)`$ | characters; cocharacters | $`\mathbb{Z}`$: $`t \mapsto t^m`$; $`\mathbb{Z}`$: $`s \mapsto \mathrm{diag}(s^{m'}, s^{-m'})`$ | rank = dimension of $`T`$ |
| $`\langle x, y \rangle`$ | the power of $`s`$ in $`x(y(s))`$ | $`m m'`$ | — |
| $`\alpha`$, $`R`$, $`e_\alpha`$ | a root; all roots; a root vector | $`2`$; $`\{\pm 2\}`$; $`e`$ | a larger root shrinks $`\mathbb{Z}R`$, so the centre grows |
| $`\alpha^\vee`$, $`R^\vee`$, $`\varphi_\alpha`$ | a coroot; all coroots; the map from $`\mathrm{SL}_2`$ of the root | $`1`$; $`\{\pm 1\}`$; the identity | a larger coroot makes $`\pi_1`$ grow |
| $`s_\alpha`$, $`n_\alpha`$, $`W`$ | a root's reflection; a matrix that performs it; the group they generate | $`x \mapsto -x`$; `[[0, 1], [-1, 0]]`; 2 members | $`n!`$ members for $`\mathrm{GL}_n`$ |
| $`\Psi`$, $`\Psi^\vee`$ | the root datum; its dual, halves swapped | $`(\mathbb{Z}, \{\pm 2\}, \mathbb{Z}, \{\pm 1\})`$; that of $`\mathrm{PGL}_2`$ | — |
| $`\mathbb{Z}R`$, $`Z(G)`$, $`\mu_2`$ | combinations of roots; the centre; the square roots of 1 | $`2\mathbb{Z}`$; $`\mu_2 = \{1, -1\}`$ | — |
| $`\mathbb{Z}R^\vee`$, $`\pi_1(G)`$ | combinations of coroots; the fundamental group | $`\mathbb{Z}`$; trivial | — |

### When it holds

- **An algebraically closed field.** Over $`\mathbb{F}_3`$ the map $`\mathrm{SL}_2 \to \mathrm{PGL}_2`$ hits only 12 of 24 members. Over $`\mathbb{R}`$, $`\mathrm{SU}(2)`$ and $`\mathrm{SL}_2(\mathbb{R})`$ both become $`\mathrm{SL}_2(\mathbb{C})`$ when the field is enlarged to $`\mathbb{C}`$, so they share its root datum, yet they are different groups.
- **A reductive group.** The upper triangular $`B`$ in $`\mathrm{GL}_2`$ has the single root $`(1, -1)`$; its reflection $`(-1, 1)`$ is not a root, so there is no root datum.
- **A connected group.** The datum sees only the identity component: $`\mathrm{O}_2`$ and $`\mathrm{SO}_2`$ would look alike.
- **A maximal torus.** A smaller torus misses weights. Maximal tori are all conjugate ([Borel subgroups](07-borel-subgroups-and-the-flag-variety.md)), so the choice does not matter.
- **Characteristic 2, read with care.** There −1 = 1, so the centre of $`\mathrm{SL}_2`$ has one point. The lattice still says $`\mathbb{Z}/2`$: it counts the centre as the group scheme $`\mu_2`$ ([Group schemes](02-group-schemes-and-the-functor-of-points.md)).

---

## Why it works

### Step 0: a torus plus one small group per root

A torus is described completely by its character lattice ([Tori](06-tori-characters-and-cocharacters.md)). A reductive group is generated by its torus and, for each pair of roots $`\pm\alpha`$, one copy of $`\mathrm{SL}_2`$ or $`\mathrm{PGL}_2`$. The roots record how the torus acts on the rest. The coroots record how each copy's own torus sits inside $`T`$. Everything else, the centre included, follows from those integers.

The Lie algebra sees the roots but not the lattice $`X^*(T)`$ they sit in. That is why it cannot tell $`\mathrm{SL}_2`$ from $`\mathrm{PGL}_2`$.

### Step 1: roots are the torus's weights on the Lie algebra

Conjugating the matrix unit $`E_{ij}`$ by a diagonal $`t`$ scales it by a ratio of entries:

```math
t\, E_{ij}\, t^{-1} = \frac{t_i}{t_j}\, E_{ij}
```

**Read it aloud:** conjugating by a diagonal matrix scales the entry in row i, column j by the i-th diagonal entry over the j-th.

- **$`\mathrm{GL}_n`$:** the character $`t_i / t_j`$ is $`e_i - e_j`$ in $`\mathbb{Z}^n`$, so $`R`$ is the $`n(n - 1)`$ vectors $`e_i - e_j`$, $`i \neq j`$. For $`\mathrm{GL}_2`$: $`\pm(1, -1)`$.
- **$`\mathrm{SL}_2`$:** $`e = E_{12}`$ is scaled by $`t / t^{-1} = t^2`$ and $`f = E_{21}`$ by $`t^{-2}`$, so $`R = \{2, -2\}`$.
- **$`\mathrm{PGL}_2`$:** every class contains some $`\mathrm{diag}(a, 1)`$, and the characters are the powers of $`[\mathrm{diag}(a, d)] \mapsto a/d`$. The corner is scaled by $`a`$, so $`R = \{1, -1\}`$.

### Step 2: each pair of roots spans a copy of SL_2, whose torus is the coroot

In a reductive group $`-\alpha`$ is a root with $`\alpha`$, and $`e_{\pm\alpha}`$ generate the image of a homomorphism with finite kernel:

```math
\varphi_\alpha : \mathrm{SL}_2 \to G, \qquad \alpha^\vee(s) = \varphi_\alpha\big(\mathrm{diag}(s, 1/s)\big)
```

**Read it aloud:** each root comes with a map from SL_2 into the group, and the coroot is where that map sends the diagonal torus of SL_2.

This is stated, not proved here. Its key step: the centraliser of the kernel of $`\alpha`$ is reductive of semisimple rank 1, and its subgroup generated by commutators is $`\mathrm{SL}_2`$ or $`\mathrm{PGL}_2`$ (Springer, chapter 7; Milne, chapter 20).

The pairing is then forced. Inside $`\mathrm{SL}_2`$, $`\mathrm{diag}(s, 1/s)`$ scales $`e`$ by $`s^2`$, and $`\varphi_\alpha`$ carries $`e`$ to $`e_\alpha`$. So $`\alpha(\alpha^\vee(s)) = s^2`$: the pairing is 2 in every reductive group.

| Group | $`\varphi_\alpha(\mathrm{diag}(s, 1/s))`$ | Coroot | Pairing |
| --- | --- | --- | --- |
| $`\mathrm{GL}_n`$, root $`e_i - e_j`$ | $`s`$ in place $`i`$, $`1/s`$ in place $`j`$ | $`e_i - e_j`$ | $`1 + 1 = 2`$ |
| $`\mathrm{SL}_2`$ | $`\mathrm{diag}(s, 1/s)`$ | $`1`$ | $`2 \times 1 = 2`$ |
| $`\mathrm{PGL}_2`$ | $`[\mathrm{diag}(s, 1/s)] = [\mathrm{diag}(s^2, 1)]`$ | $`2`$ | $`1 \times 2 = 2`$ |

In $`\mathrm{PGL}_2`$ the cocharacters are the powers of $`s \mapsto [\mathrm{diag}(s, 1)]`$. Multiplying $`\mathrm{diag}(s, 1/s)`$ by the scalar $`s`$ gives $`\mathrm{diag}(s^2, 1)`$, the same class, so the coroot doubles.

### Step 3: reflections keep the roots and generate the Weyl group

Let $`n_\alpha = \varphi_\alpha`$ of `[[0, 1], [-1, 0]]`. It normalises $`T`$, fixes the kernel of $`\alpha`$ and turns $`\alpha^\vee`$ into $`-\alpha^\vee`$. On characters it acts as $`s_\alpha(x) = x - \langle x, \alpha^\vee \rangle \alpha`$. Conjugation permutes the root spaces of $`\mathrm{Lie}(G)`$, so $`s_\alpha`$ carries roots to roots, and dually coroots to coroots. These reflections generate $`W`$ (Springer, chapter 8).

On the house example, $`\mathrm{GL}_2`$ with the swap matrix `s = [[0, 1], [1, 0]]` (a matrix here, not the variable $`s`$ of a cocharacter): conjugation sends $`\mathrm{diag}(a, d)`$ to $`\mathrm{diag}(d, a)`$, swapping the characters $`(1, 0)`$ and $`(0, 1)`$. The reflection in $`\alpha = (1, -1)`$ gives $`(1, 0) - 1 \cdot (1, -1) = (0, 1)`$: the same swap. For $`\mathrm{GL}_3`$ and $`\mathrm{GL}_4`$ the reflections generate 6 and 24 maps, $`3!`$ and $`4!`$.

### Step 4: the centre is what the roots cannot see

In a connected reductive group the centre lies in $`T`$:

```math
Z(G) = \bigcap_{\alpha \in R} \ker \alpha
```

**Read it aloud:** the centre is the set of torus elements on which every root takes the value 1.

The reason: $`G`$ is generated by $`T`$ and the root subgroups $`\varphi_\alpha`$ of `[[1, x], [0, 1]]`, and $`t`$ commutes with the root subgroup of $`\alpha`$ exactly when $`\alpha(t) = 1`$. A character is 1 on this intersection exactly when it is a whole-number combination of roots, so the centre's characters are $`X^*(T)/\mathbb{Z}R`$.

| Group | $`X^*/\mathbb{Z}R`$ | Centre | Points over $`\mathbb{F}_q`$ |
| --- | --- | --- | --- |
| $`\mathrm{SL}_2`$ | $`\mathbb{Z}/2`$ | $`\mu_2 = \{1, -1\}`$ | $`\gcd(2, q - 1)`$ |
| $`\mathrm{PGL}_2`$ | $`0`$ | trivial | 1 |
| $`\mathrm{GL}_n`$ | $`\mathbb{Z}`$, by the coordinate sum | scalars, $`\mathbb{G}_m`$ | $`q - 1`$ |
| $`\mathrm{SL}_2 \times \mathbb{G}_m`$ | $`\mathbb{Z} \oplus \mathbb{Z}/2`$ | $`\mu_2 \times \mathbb{G}_m`$ | $`2(q - 1)`$, $`q`$ odd |

In general $`\mathbb{Z}^f \oplus \mathbb{Z}/d`$ gives $`(q - 1)^f \gcd(d, q - 1)`$ points. The code counts the centres over $`\mathbb{F}_3`$ and $`\mathbb{F}_5`$ by brute force, and they match.

<details>
<summary>Why the centre's characters are the lattice modulo the roots</summary>

Diagonalisable groups match finitely generated abelian groups, with arrows reversed ([Tori](06-tori-characters-and-cocharacters.md)). A closed subgroup $`D`$ of $`T`$ matches the quotient of $`X^*(T)`$ by the characters that are 1 on $`D`$.

$`D = \bigcap \ker \alpha`$ is the largest subgroup on which every root is 1. So the characters that are 1 on $`D`$ form the smallest subgroup containing the roots, the lattice $`\mathbb{Z}R`$:

$`\displaystyle X^*(D) = X^*(T) / \mathbb{Z}R.`$

For $`\mathrm{SL}_2`$, $`t^2 = 1`$ cuts out $`\{1, -1\}`$, on which $`t \mapsto t^2`$ is 1: the character group is $`\mathbb{Z}/2`$.

</details>

### Step 5: the fundamental group is what the coroots cannot reach

Swap the lattices: $`X_*(T)/\mathbb{Z}R^\vee`$ is the **algebraic fundamental group** $`\pi_1(G)`$. Over $`\mathbb{C}`$ it equals the fundamental group of the space $`G(\mathbb{C})`$: its loops, up to deformation.

- $`\mathrm{SL}_2`$: $`\mathbb{Z}/\mathbb{Z} = 0`$. The group is **simply connected**: every loop shrinks to a point.
- $`\mathrm{PGL}_2`$: $`\mathbb{Z}/2`$. Over $`\mathbb{C}`$ it is $`\mathrm{SO}_3(\mathbb{C})`$, where one full turn does not shrink and two turns do.
- $`\mathrm{GL}_n`$: $`\mathbb{Z}`$, the winding number of the determinant.

The cover $`\mathrm{SL}_2 \to \mathrm{PGL}_2`$ has kernel $`\{1, -1\}`$, with $`\lvert \pi_1(\mathrm{PGL}_2) \rvert = 2`$ members; over $`\mathbb{F}_3`$ the code finds exactly two.

### Step 6: the isomorphism and existence theorems

**Isomorphism theorem:** two connected reductive groups over an algebraically closed field are isomorphic exactly when their root data are. **Existence theorem:** every reduced root datum comes from such a group. Both are stated, with sources: Springer, chapters 9 and 10; Milne, chapter 23.

<details>
<summary>The shape of the two proofs</summary>

**Isomorphism.** The group is generated by $`T`$ and the root subgroups. Products of root subgroups are rewritten by commutator formulas whose constants are fixed by the root datum, up to signs that can be normalised. An isomorphism of root data then extends to an isomorphism of groups, unique up to conjugation by an element of $`T`$.

**Existence.** First build the semisimple simply connected group for each root system, from an integral basis of its Lie algebra or from generators and relations. A general reductive group is then a quotient of that group times a torus by a finite central subgroup, chosen to give the requested lattices.

</details>

The payoff on the smallest case, $`X^* = X_* = \mathbb{Z}`$:

- **No roots:** the datum $`(\mathbb{Z}, \varnothing, \mathbb{Z}, \varnothing)`$ is $`\mathbb{G}_m`$.
- **Some roots:** a root $`a`$ and its coroot $`b`$ satisfy $`ab = 2`$, so every root is $`\pm 1`$ or $`\pm 2`$. Reduced forbids 1 and 2 together, so the roots are $`\pm a`$ with coroots $`\pm b`$, and $`(a, b)`$ is $`(2, 1)`$, $`(1, 2)`$, $`(-2, -1)`$ or $`(-1, -2)`$. Up to the sign change $`x \mapsto -x`$, that is $`\mathrm{SL}_2`$ or $`\mathrm{PGL}_2`$.

So a connected reductive group with a 1-dimensional maximal torus is $`\mathbb{G}_m`$, $`\mathrm{SL}_2`$ or $`\mathrm{PGL}_2`$. The code searches all pairs with entries up to 12 and finds exactly these four, and it checks that the non-reduced datum passes both axioms, so only reducedness rules it out.

### Step 7: the dual datum and the Langlands dual group

```math
\Psi^\vee = \big(X_*(T),\ R^\vee,\ X^*(T),\ R\big)
```

**Read it aloud:** the dual datum uses the cocharacters as characters and the coroots as roots.

The axioms are symmetric, so $`\Psi^\vee`$ is a root datum. Its group over $`\mathbb{C}`$ is the **Langlands dual group** $`G^\vee`$. The dual of $`\mathrm{SL}_2`$ is $`\mathrm{PGL}_2`$. $`\mathrm{GL}_n`$ is its own dual, since its roots and coroots are the same vectors. The dual of $`\mathrm{SL}_2 \times \mathbb{G}_m`$, with root $`(1, 0)`$ and coroot $`(2, 0)`$, is $`\mathrm{PGL}_2 \times \mathbb{G}_m`$.

---

## Worked numbers, by hand

Test points $`\mathrm{diag}(2, 1/2)`$ in $`\mathrm{SL}_2`$, $`[\mathrm{diag}(2, 1)]`$ in $`\mathrm{PGL}_2`$ and $`\mathrm{diag}(2, 3)`$ in $`\mathrm{GL}_2`$.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`\mathrm{SL}_2`$ root | $`\mathrm{Ad}(\mathrm{diag}(2, 1/2))\, e = 2 \cdot 2\, e = 2^2 e`$ | $`\alpha = 2`$ |
| $`\mathrm{SL}_2`$ coroot | $`\varphi_\alpha(\mathrm{diag}(s, 1/s)) = \mathrm{diag}(s^1, s^{-1})`$ | $`\alpha^\vee = 1`$ |
| pairing; reflection | $`2 \times 1`$; $`s_\alpha(2) = 2 - 2 \times 2`$ | 2; $`-2`$, a root |
| centre; $`\pi_1`$ | $`\mathbb{Z}/2\mathbb{Z}`$; $`\mathbb{Z}/\mathbb{Z}`$ | 2 members; 0 |
| $`\mathrm{PGL}_2`$ root | $`\mathrm{Ad}([\mathrm{diag}(2, 1)])\, e = 2^1 e`$ | $`\alpha = 1`$ |
| $`\mathrm{PGL}_2`$ coroot | $`[\mathrm{diag}(2, 1/2)] = [\mathrm{diag}(4, 1)]`$, $`4 = 2^2`$ | $`\alpha^\vee = 2`$ |
| pairing; centre; $`\pi_1`$ | $`1 \times 2`$; $`\mathbb{Z}/\mathbb{Z}`$; $`\mathbb{Z}/2\mathbb{Z}`$ | 2; 1 member; $`\mathbb{Z}/2`$ |
| $`\mathrm{GL}_2`$ roots = coroots | $`\mathrm{Ad}(\mathrm{diag}(2, 3))\, E_{12} = 2^1 3^{-1} E_{12}`$ | $`\pm(1, -1)`$ |
| $`\mathrm{GL}_2`$ pairing; centre | $`1 + 1`$; $`\mathbb{Z}^2/\mathbb{Z}(1, -1) \cong \mathbb{Z}`$ | 2; $`q - 1 = 2`$ members over $`\mathbb{F}_3`$ |
| **the two data** | swap roots and coroots | **$`(\mathbb{Z}, \{\pm 2\}, \mathbb{Z}, \{\pm 1\})`$ and $`(\mathbb{Z}, \{\pm 1\}, \mathbb{Z}, \{\pm 2\})`$: dual, not isomorphic** |

So $`\mathrm{SL}_2`$ and $`\mathrm{PGL}_2`$ share a Lie algebra and, over $`\mathbb{F}_3`$, a size of 24, but their root data differ, and so do their centres: 2 against 1.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Treat the Borel group $`B`$ as reductive | root $`(1, -1)`$ only; $`s_\alpha`$ gives $`(-1, 1)`$, not a root | $`B`$ has a unipotent radical, so $`-\alpha`$ is missing |
| Judge $`\mathrm{SL}_2`$, $`\mathrm{PGL}_2`$ by the Lie algebra | 24 members each over $`\mathbb{F}_3`$, centres 2 and 1 | the Lie algebra sees the roots, not their lattice |
| Treat $`\mathrm{GL}_2`$ and $`\mathrm{SL}_2 \times \mathbb{G}_m`$ as one | 48 members each over $`\mathbb{F}_3`$, centres 2 and 4 | $`X^*/\mathbb{Z}R`$ is $`\mathbb{Z}`$ against $`\mathbb{Z} \oplus \mathbb{Z}/2`$ |
| Give $`\mathrm{SL}_2`$'s root 2 the coroot 2 | pairing 4; $`s_\alpha(2) = -6`$, not a root | the coroot comes from $`\varphi_\alpha`$, not a guess |
| Drop "reduced" | roots $`\pm 1, \pm 2`$, coroots $`\pm 2, \pm 1`$: pairings 2, reflection-stable | 2 is twice the root 1; no reductive group has this datum |

---

## Code, from first principles, and it actually runs

Torus points are exact fractions; lattices and arithmetic mod $`q`$ use whole numbers. Nothing imported knows a root system. One consistency check comes first, then three independent roads:

1. **The readings:** roots and coroots are read from exact conjugation matrices, using distinct primes on the diagonal so that each exponent is readable. Each pairing is then checked as a dot product, by a second conjugation and against the Lie bracket $`[h, e]`$, with $`h = ef - fe`$. These three are not independent: the coroot point is the image of $`\mathrm{diag}(2, 1/2)`$ every time, so all three test that the integers were read correctly.
2. **The Weyl group, three ways:** the closure of the reflections, a brute-force count of 0/1 matrices normalising the torus (for $`\mathrm{GL}_2`$, $`\mathrm{GL}_3`$), and $`n!`$.
3. **The centre, two ways:** $`X^*/\mathbb{Z}R`$ from gcds of minors (determinants of square pieces of the root matrix), against brute-force centres over $`\mathbb{F}_3`$ and $`\mathbb{F}_5`$. For $`\mathrm{SL}_2 \times \mathbb{G}_m`$ the count is the brute-force $`\mathrm{SL}_2`$ centre times the $`q - 1`$ points of $`\mathbb{G}_m`$.
4. **The rank-1 list:** a search of every (root, coroot) pair with entries up to 12, matched to the data read from $`\mathrm{SL}_2`$ and $`\mathrm{PGL}_2`$.

### Python

```python
# Root data -- the check behind the card.  Standard library only.
# Exact arithmetic: fractions for torus points, whole numbers for the lattices,
# whole numbers mod q for the finite-field counts.  Nothing imported knows a root system.
from fractions import Fraction as Fr
from itertools import combinations, product
from math import gcd, factorial

def mmul(a, b): return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def unit(n, i, j): return [[int((r, c) == (i, j)) for c in range(n)] for r in range(n)]     # E_ij
def diag(d): return [[d[i] if i == j else 0 for j in range(len(d))] for i in range(len(d))]
def sub(a, b): return [[x - y for x, y in zip(r, s)] for r, s in zip(a, b)]
def expo(c, primes):                         # c = product of p^m over the primes: the m's
    out = []
    for p in primes:
        m, num, den = 0, c.numerator, c.denominator
        while num % p == 0: num, m = num // p, m + 1
        while den % p == 0: den, m = den // p, m - 1
        out.append(m)
    return tuple(out)
def e2(x): return expo(Fr(x), [2])[0]
def dot(x, y): return sum(a * b for a, b in zip(x, y))
def refl(x, a, av): return tuple(xi - dot(x, av) * ai for xi, ai in zip(x, a))   # s_a(x) = x - <x, a^v> a
def offdiag(n): return [(i, j) for i in range(n) for j in range(n) if i != j]
def fmt(v): return str(v[0]) if len(v) == 1 else "(" + ", ".join(map(str, v)) + ")"

# name: torus point t, primes that read characters, root-vector positions E_ij, reader of cocharacters
GROUPS = {"SL_2": ([Fr(2), Fr(1, 2)], [2], offdiag(2), lambda d: (e2(d[0]),)),
          "PGL_2": ([Fr(2), Fr(1)], [2], offdiag(2), lambda d: (e2(d[0] / d[1]),)),
          "SL_2 x G_m": ([Fr(2), Fr(1, 2), Fr(3)], [2, 3], offdiag(2), lambda d: (e2(d[0]), e2(d[2]))),
          "B in GL_2": ([Fr(2), Fr(3)], [2, 3], [(0, 1)], lambda d: tuple(map(e2, d)))}
for n in (2, 3, 4):
    GROUPS[f"GL_{n}"] = ([Fr(p) for p in [2, 3, 5, 7][:n]], [2, 3, 5, 7][:n], offdiag(n), lambda d: tuple(map(e2, d)))

def datum(name):                             # roots and coroots, read off matrices
    t, ps, pos, coread = GROUPS[name]
    n, R, Rv = len(t), [], []
    for i, j in pos:
        e, f = unit(n, i, j), unit(n, j, i)
        ad = mmul(mmul(diag(t), e), diag([1 / x for x in t]))      # Ad(t) E_ij = c E_ij
        c = ad[i][j]
        assert ad == [[c * u for u in r] for r in e]
        s = [Fr(1)] * n; s[i], s[j] = Fr(2), Fr(1, 2)             # the root's SL_2 sends diag(2, 1/2) here
        R.append(expo(c, ps)); Rv.append(coread(s))
        ad2 = mmul(mmul(diag(s), e), diag([1 / x for x in s]))
        assert ad2[i][j] == Fr(2) ** dot(R[-1], Rv[-1])           # the root on its own coroot, by conjugation
        h = sub(mmul(e, f), mmul(f, e))                           # Lie bracket road: h = [e, f], [h, e] = 2e
        assert sub(mmul(h, e), mmul(e, h)) == [[dot(R[-1], Rv[-1]) * x for x in r] for r in e]
    return R, Rv
def stable(R, Rv): return all(refl(b, a, av) in R and refl(bv, av, a) in Rv for a, av in zip(R, Rv) for b, bv in zip(R, Rv))
def weyl(R, Rv, n):                          # closure of the reflections; a map is the list of basis images
    basis = tuple(tuple(int(k == m) for k in range(n)) for m in range(n))
    gens = [tuple(refl(b, a, av) for b in basis) for a, av in zip(R, Rv)]
    seen, todo = {basis}, [basis]
    while todo:
        f = todo.pop()
        for g in gens:
            h = tuple(tuple(sum(f[m][k] * g[k][l] for k in range(n)) for l in range(n)) for m in range(n))
            if h not in seen: seen.add(h); todo.append(h)
    return len(seen)
def det(m): return m[0][0] if len(m) == 1 else sum((-1) ** j * m[0][j] * det([r[:j] + r[j + 1:] for r in m[1:]]) for j in range(len(m)))
def normaliser_count(n, t):                  # 0/1 invertible P with P t P^-1 diagonal: rows of P t parallel to rows of P
    cnt = 0
    for bits in product((0, 1), repeat=n * n):
        P = [list(bits[r * n:(r + 1) * n]) for r in range(n)]
        Pt = mmul(P, diag(t))
        cnt += bool(det(P)) and all(P[r][a] * Pt[r][b] == P[r][b] * Pt[r][a] for r in range(n) for a in range(n) for b in range(n))
    return cnt
def quotient(vecs, n):                       # Z^n / span(vecs) as (free rank, torsion size), by gcds of minors
    for r in range(min(n, len(vecs)), 0, -1):
        g = 0
        for rows, cols in product(combinations(vecs, r), combinations(range(n), r)):
            g = gcd(g, det([[v[c] for c in cols] for v in rows]))
        if g: return n - r, g
    return n, 1
def qfmt(fd): return " + ".join((["Z" if fd[0] == 1 else f"Z^{fd[0]}"] if fd[0] else []) + ([f"Z/{fd[1]}"] if fd[1] > 1 else [])) or "0"

D = {name: datum(name) for name in GROUPS}
for name in ["SL_2", "PGL_2", "GL_2", "GL_3", "GL_4", "SL_2 x G_m"]:
    R, Rv = D[name]; n = len(R[0])
    assert all(dot(a, av) == 2 for a, av in zip(R, Rv)) and stable(R, Rv) and all(tuple(2 * x for x in a) not in R for a in R)
    W = weyl(R, Rv, n)
    roots = ", ".join(map(fmt, R)) + "; coroots " + ", ".join(map(fmt, Rv)) if len(R) <= 2 else f"{len(R)}, e.g. {fmt(R[0])}; coroots equal to the roots"
    print(f"{name}: roots {roots}; pairings 2; reflection-stable; reduced; |W| = {W}")
    if name.startswith("GL"):
        assert W == factorial(n) == (normaliser_count(n, GROUPS[name][0]) if n <= 3 else W) and R == Rv
KEYS, inv = ["SL_2", "PGL_2", "GL_2", "SL_2 x G_m"], {}
for name in ["SL_2", "PGL_2", "GL_2", "GL_3", "SL_2 x G_m"]:
    R, Rv = D[name]
    inv[name] = (quotient(R, len(R[0])), quotient(Rv, len(R[0])))
    print(f"{name}: X/ZR = {qfmt(inv[name][0])} (centre), X_*/ZR^v = {qfmt(inv[name][1])} (fundamental group)")
assert [inv[k] for k in KEYS[:3]] == [((0, 2), (0, 1)), ((0, 1), (0, 2)), ((1, 1), (1, 1))]

# finite instances over F_q: brute-force centres against (q - 1)^f * gcd(d, q - 1) for X/ZR = Z^f + Z/d
def mul(g, h, q): a, b, c, d = g; e, f, u, v = h; return ((a * e + b * u) % q, (a * f + b * v) % q, (c * e + d * u) % q, (c * f + d * v) % q)
def pred(fd, q): return (q - 1) ** fd[0] * gcd(fd[1], q - 1)
for q in (3, 5):
    GL = [g for g in product(range(q), repeat=4) if (g[0] * g[3] - g[1] * g[2]) % q]
    SL = [g for g in GL if (g[0] * g[3] - g[1] * g[2]) % q == 1]
    zs = sum(all(mul(g, h, q) == mul(h, g, q) for h in SL) for g in SL)
    zg = sum(all(mul(g, h, q) == mul(h, g, q) for h in GL) for g in GL)
    zp = sum(all(any(mul(g, h, q) == tuple(c * x % q for x in mul(h, g, q)) for c in range(1, q)) for h in GL) for g in GL) // (q - 1)
    got, want = [zs, zp, zg, zs * (q - 1)], [pred(inv[k][0], q) for k in KEYS]
    assert got == want
    print(f"centres over F_{q}: SL_2 {got[0]}, PGL_2 {got[1]}, GL_2 {got[2]}, SL_2 x G_m {got[3]} (predicted {want})")
    if q == 3:
        c3, orders = got, [len(SL), len(GL) // (q - 1), len(GL), len(SL) * (q - 1)]
        kern = sum(g[1] == g[2] == 0 and g[0] == g[3] for g in SL)
        print(f"orders over F_3: SL_2 {orders[0]}, PGL_2 {orders[1]}, GL_2 {orders[2]}, SL_2 x G_m {orders[3]}")
        print(f"SL_2(F_3) -> PGL_2(F_3): kernel {kern}, image {len(SL) // kern} of {orders[1]}")
        assert kern == inv["PGL_2"][1][1] // inv["SL_2"][1][1] and orders == [24, 24, 48, 48]
print("predicted centres over F_7: SL_2 %d, PGL_2 %d, GL_2 %d, SL_2 x G_m %d" % tuple(pred(inv[k][0], 7) for k in KEYS))

# every rank-1 root datum with a root, by search: X = Z, root a, coroot b
rank1 = [(a, b) for a in range(-12, 13) for b in range(-12, 13) if a and b and a * b == 2
         and all(refl((x,), (a,), (b,)) in [(a,), (-a,)] for x in (a, -a))]
assert rank1 == [(-2, -1), (-1, -2), (1, 2), (2, 1)] and [(D[k][0][0][0], D[k][1][0][0]) for k in ["SL_2", "PGL_2"]] == [(2, 1), (1, 2)]
print("rank-1 data (root, coroot), entries up to 12: " + " ".join(fmt(p) for p in rank1))
print("up to sign: (2, 1) is SL_2, (1, 2) is PGL_2; with no root: G_m")
sw = lambda nm: (sorted(D[nm][1]), sorted(D[nm][0]))
assert sw("SL_2") == (sorted(D["PGL_2"][0]), sorted(D["PGL_2"][1])) and all(sw(f"GL_{n}")[0] == sorted(D[f"GL_{n}"][0]) for n in (2, 3, 4))
print(f"dual of SL_2 is PGL_2; GL_2, GL_3, GL_4 self-dual; dual of SL_2 x G_m: roots {fmt(D['SL_2 x G_m'][1][0])}, coroots {fmt(D['SL_2 x G_m'][0][0])}")

# the house example: the Weyl element s = [[0, 1], [1, 0]] of GL_2 acting on characters
s, t = [[0, 1], [1, 0]], GROUPS["GL_2"][0]
st = mmul(mmul(s, diag(t)), s)               # s^-1 t s, a diagonal matrix
for x in [(1, 0), (0, 1)]:
    conj = expo(st[0][0] ** x[0] * st[1][1] ** x[1], [2, 3])
    assert conj == refl(x, D["GL_2"][0][0], D["GL_2"][1][0])
    print(f"house, s on X(GL_2): {fmt(x)} -> {fmt(conj)} by conjugation and by the reflection")
R, Rv = D["B in GL_2"]; assert not stable(R, Rv)
print(f"mistake 1, Borel B: roots {fmt(R[0])} only; s_a sends it to {fmt(refl(R[0], R[0], Rv[0]))}, not a root")
print(f"mistake 2, SL_2 and PGL_2 over F_3: {orders[0]} and {orders[1]} members, centres {c3[0]} and {c3[1]}")
print(f"mistake 3, GL_2 and SL_2 x G_m over F_3: {orders[2]} and {orders[3]} members, centres {c3[2]} and {c3[3]}")
bad = refl((2,), (2,), (2,))
assert dot((2,), (2,)) != 2 and bad not in [(2,), (-2,)]
print(f"mistake 4, SL_2 root 2 with coroot 2: pairing {dot((2,), (2,))}, s_a(2) = {bad[0]}, not a root")
NR, NRv = [(1,), (-1,), (2,), (-2,)], [(2,), (-2,), (1,), (-1,)]   # roots 1 and 2 together, coroots 2 and 1
assert all(dot(a, av) == 2 for a, av in zip(NR, NRv)) and stable(NR, NRv) and any(tuple(2 * x for x in a) in NR for a in NR)
print(f"mistake 5, roots {', '.join(map(fmt, NR))}; coroots {', '.join(map(fmt, NRv))}: pairings 2, reflection-stable, but 2 = 2 x 1 is a root")
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
SL_2: roots 2, -2; coroots 1, -1; pairings 2; reflection-stable; reduced; |W| = 2
PGL_2: roots 1, -1; coroots 2, -2; pairings 2; reflection-stable; reduced; |W| = 2
GL_2: roots (1, -1), (-1, 1); coroots (1, -1), (-1, 1); pairings 2; reflection-stable; reduced; |W| = 2
GL_3: roots 6, e.g. (1, -1, 0); coroots equal to the roots; pairings 2; reflection-stable; reduced; |W| = 6
GL_4: roots 12, e.g. (1, -1, 0, 0); coroots equal to the roots; pairings 2; reflection-stable; reduced; |W| = 24
SL_2 x G_m: roots (2, 0), (-2, 0); coroots (1, 0), (-1, 0); pairings 2; reflection-stable; reduced; |W| = 2
SL_2: X/ZR = Z/2 (centre), X_*/ZR^v = 0 (fundamental group)
PGL_2: X/ZR = 0 (centre), X_*/ZR^v = Z/2 (fundamental group)
GL_2: X/ZR = Z (centre), X_*/ZR^v = Z (fundamental group)
GL_3: X/ZR = Z (centre), X_*/ZR^v = Z (fundamental group)
SL_2 x G_m: X/ZR = Z + Z/2 (centre), X_*/ZR^v = Z (fundamental group)
centres over F_3: SL_2 2, PGL_2 1, GL_2 2, SL_2 x G_m 4 (predicted [2, 1, 2, 4])
orders over F_3: SL_2 24, PGL_2 24, GL_2 48, SL_2 x G_m 48
SL_2(F_3) -> PGL_2(F_3): kernel 2, image 12 of 24
centres over F_5: SL_2 2, PGL_2 1, GL_2 4, SL_2 x G_m 8 (predicted [2, 1, 4, 8])
predicted centres over F_7: SL_2 2, PGL_2 1, GL_2 6, SL_2 x G_m 12
rank-1 data (root, coroot), entries up to 12: (-2, -1) (-1, -2) (1, 2) (2, 1)
up to sign: (2, 1) is SL_2, (1, 2) is PGL_2; with no root: G_m
dual of SL_2 is PGL_2; GL_2, GL_3, GL_4 self-dual; dual of SL_2 x G_m: roots (1, 0), coroots (2, 0)
house, s on X(GL_2): (1, 0) -> (0, 1) by conjugation and by the reflection
house, s on X(GL_2): (0, 1) -> (1, 0) by conjugation and by the reflection
mistake 1, Borel B: roots (1, -1) only; s_a sends it to (-1, 1), not a root
mistake 2, SL_2 and PGL_2 over F_3: 24 and 24 members, centres 2 and 1
mistake 3, GL_2 and SL_2 x G_m over F_3: 48 and 48 members, centres 2 and 4
mistake 4, SL_2 root 2 with coroot 2: pairing 4, s_a(2) = -6, not a root
mistake 5, roots 1, -1, 2, -2; coroots 2, -2, 1, -1: pairings 2, reflection-stable, but 2 = 2 x 1 is a root
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Root data -- the same check as the Python, in Rust.  No crates.
// Exact arithmetic: an i128 fraction for torus points (overflow stops the run),
// whole numbers for the lattices, whole numbers mod q for the finite-field counts.
use std::collections::HashSet;

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn g128(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { g128(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = g128(n, d) * d.signum(); Q { n: n / g, d: d / g } }
fn qi(n: i128) -> Q { Q { n, d: 1 } }  fn qinv(a: Q) -> Q { q(a.d, a.n) }
fn qmul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qadd(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn qpow(a: Q, e: i64) -> Q { let mut r = qi(1); for _ in 0..e.abs() { r = qmul(r, a); } if e < 0 { qinv(r) } else { r } }
type M = Vec<Vec<Q>>;
fn mmul(a: &M, b: &M) -> M {
    (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(qi(0), |s, k| qadd(s, qmul(a[i][k], b[k][j])))).collect()).collect()
}
fn unit(n: usize, i: usize, j: usize) -> M { (0..n).map(|r| (0..n).map(|c| qi(((r, c) == (i, j)) as i128)).collect()).collect() }
fn diag(d: &[Q]) -> M { (0..d.len()).map(|i| (0..d.len()).map(|j| if i == j { d[i] } else { qi(0) }).collect()).collect() }
fn sub(a: &M, b: &M) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| qadd(*x, qmul(qi(-1), *y))).collect()).collect() }
fn scale(a: &M, c: Q) -> M { a.iter().map(|r| r.iter().map(|x| qmul(*x, c)).collect()).collect() }
fn expo(c: Q, primes: &[i128]) -> Vec<i64> {
    primes.iter().map(|&p| { let (mut m, mut num, mut den) = (0i64, c.n, c.d);
        while num % p == 0 { num /= p; m += 1; } while den % p == 0 { den /= p; m -= 1; } m }).collect()
}
fn e2(x: Q) -> i64 { expo(x, &[2])[0] }  type V = Vec<i64>;
fn dot(x: &[i64], y: &[i64]) -> i64 { x.iter().zip(y).map(|(a, b)| a * b).sum() }
fn refl(x: &[i64], a: &[i64], av: &[i64]) -> V { let k = dot(x, av); x.iter().zip(a).map(|(xi, ai)| xi - k * ai).collect() } // s_a(x) = x - <x, a^v> a
fn offdiag(n: usize) -> Vec<(usize, usize)> { let mut v = vec![]; for i in 0..n { for j in 0..n { if i != j { v.push((i, j)); } } } v }
fn fmt(v: &[i64]) -> String { if v.len() == 1 { v[0].to_string() } else { format!("({})", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) } }
struct G { t: Vec<Q>, ps: Vec<i128>, pos: Vec<(usize, usize)>, coread: fn(&[Q]) -> V }
fn co_sl2(d: &[Q]) -> V { vec![e2(d[0])] }  fn co_pgl2(d: &[Q]) -> V { vec![e2(qmul(d[0], qinv(d[1])))] }
fn co_slgm(d: &[Q]) -> V { vec![e2(d[0]), e2(d[2])] }  fn co_gl(d: &[Q]) -> V { d.iter().map(|x| e2(*x)).collect() }
fn group(name: &str) -> G {
    match name {
        "SL_2" => G { t: vec![qi(2), q(1, 2)], ps: vec![2], pos: offdiag(2), coread: co_sl2 },
        "PGL_2" => G { t: vec![qi(2), qi(1)], ps: vec![2], pos: offdiag(2), coread: co_pgl2 },
        "SL_2 x G_m" => G { t: vec![qi(2), q(1, 2), qi(3)], ps: vec![2, 3], pos: offdiag(2), coread: co_slgm },
        "B in GL_2" => G { t: vec![qi(2), qi(3)], ps: vec![2, 3], pos: vec![(0, 1)], coread: co_gl },
        _ => { let n: usize = name[3..].parse().unwrap(); let p = [2i128, 3, 5, 7][..n].to_vec();
               G { t: p.iter().map(|&x| qi(x)).collect(), ps: p, pos: offdiag(n), coread: co_gl } }
    }
}
fn datum(name: &str) -> (Vec<V>, Vec<V>) { // roots and coroots, read off matrices
    let g = group(name); let n = g.t.len(); let (mut r, mut rv) = (vec![], vec![]);
    for &(i, j) in &g.pos {
        let (e, f) = (unit(n, i, j), unit(n, j, i));
        let ad = mmul(&mmul(&diag(&g.t), &e), &diag(&g.t.iter().map(|x| qinv(*x)).collect::<Vec<_>>())); // Ad(t) E_ij = c E_ij
        let c = ad[i][j];
        assert!(ad == scale(&e, c));
        let mut s = vec![qi(1); n]; s[i] = qi(2); s[j] = q(1, 2); // the root's SL_2 sends diag(2, 1/2) here
        r.push(expo(c, &g.ps)); rv.push((g.coread)(&s));
        let ad2 = mmul(&mmul(&diag(&s), &e), &diag(&s.iter().map(|x| qinv(*x)).collect::<Vec<_>>()));
        assert!(ad2[i][j] == qpow(qi(2), dot(r.last().unwrap(), rv.last().unwrap()))); // root on its coroot
        let h = sub(&mmul(&e, &f), &mmul(&f, &e)); // Lie bracket road: h = [e, f], [h, e] = 2e
        assert!(sub(&mmul(&h, &e), &mmul(&e, &h)) == scale(&e, qi(dot(r.last().unwrap(), rv.last().unwrap()) as i128)));
    }
    (r, rv) }
fn stable(r: &[V], rv: &[V]) -> bool { r.iter().zip(rv).all(|(a, av)| r.iter().zip(rv).all(|(b, bv)| r.contains(&refl(b, a, av)) && rv.contains(&refl(bv, av, a)))) }
fn weyl(r: &[V], rv: &[V], n: usize) -> usize { // closure of the reflections; a map is the list of basis images
    let basis: Vec<V> = (0..n).map(|m| (0..n).map(|k| (k == m) as i64).collect()).collect();
    let gens: Vec<Vec<V>> = r.iter().zip(rv).map(|(a, av)| basis.iter().map(|b| refl(b, a, av)).collect()).collect();
    let mut seen: HashSet<Vec<V>> = HashSet::new(); seen.insert(basis.clone()); let mut todo = vec![basis];
    while let Some(f) = todo.pop() {
        for g in &gens {
            let h: Vec<V> = (0..n).map(|m| (0..n).map(|l| (0..n).map(|k| f[m][k] * g[k][l]).sum()).collect()).collect();
            if seen.insert(h.clone()) { todo.push(h); }
        }
    }
    seen.len() }
fn det(m: &[V]) -> i64 {
    if m.len() == 1 { return m[0][0]; } (0..m.len()).map(|j| { let minor: Vec<V> = m[1..].iter().map(|r| [&r[..j], &r[j + 1..]].concat()).collect();
        (if j % 2 == 0 { 1 } else { -1 }) * m[0][j] * det(&minor) }).sum()
}
fn normaliser_count(n: usize, t: &[i64]) -> usize { // 0/1 invertible P with P t P^-1 diagonal
    (0..1u32 << (n * n)).filter(|bits| {
        let p: Vec<V> = (0..n).map(|r| (0..n).map(|c| ((bits >> (n * n - 1 - (r * n + c))) & 1) as i64).collect()).collect();
        det(&p) != 0 && (0..n).all(|r| (0..n).all(|a| (0..n).all(|b| p[r][a] * p[r][b] * t[b] == p[r][b] * p[r][a] * t[a])))
    }).count()
}
fn combos(m: usize, r: usize) -> Vec<Vec<usize>> {
    if r == 0 { return vec![vec![]]; } (r - 1..m).flat_map(|last| combos(last, r - 1).into_iter().map(move |mut c| { c.push(last); c })).collect()
}
fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn quotient(vecs: &[V], n: usize) -> (u32, i64) { // Z^n / span(vecs): (free rank, torsion size), by gcds of minors
    for r in (1..=n.min(vecs.len())).rev() {
        let mut g = 0;
        for rows in combos(vecs.len(), r) { for cols in combos(n, r) {
            g = gcd(g, det(&rows.iter().map(|&i| cols.iter().map(|&c| vecs[i][c]).collect()).collect::<Vec<V>>())); } }
        if g != 0 { return ((n - r) as u32, g); }
    } (n as u32, 1) }
fn qfmt(fd: (u32, i64)) -> String {
    let mut parts = vec![]; if fd.0 == 1 { parts.push("Z".to_string()) } else if fd.0 > 1 { parts.push(format!("Z^{}", fd.0)) }
    if fd.1 > 1 { parts.push(format!("Z/{}", fd.1)) } if parts.is_empty() { "0".to_string() } else { parts.join(" + ") }
}
type E = [i64; 4];  fn mul(g: &E, h: &E, q: i64) -> E { [(g[0] * h[0] + g[1] * h[2]) % q, (g[0] * h[1] + g[1] * h[3]) % q, (g[2] * h[0] + g[3] * h[2]) % q, (g[2] * h[1] + g[3] * h[3]) % q] }
fn pred(fd: (u32, i64), q: i64) -> i64 { (q - 1).pow(fd.0) * gcd(fd.1, q - 1) }
fn main() {
    let names = ["SL_2", "PGL_2", "GL_2", "GL_3", "GL_4", "SL_2 x G_m", "B in GL_2"];
    let d: std::collections::HashMap<&str, (Vec<V>, Vec<V>)> = names.iter().map(|&nm| (nm, datum(nm))).collect();
    for name in &names[..6] {
        let (r, rv) = &d[name]; let n = r[0].len();
        assert!(r.iter().zip(rv).all(|(a, av)| dot(a, av) == 2) && stable(r, rv) && r.iter().all(|a| !r.contains(&a.iter().map(|x| 2 * x).collect::<V>())));
        let w = weyl(r, rv, n);
        let roots = if r.len() <= 2 { format!("{}; coroots {}", r.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", "), rv.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", ")) }
                    else { format!("{}, e.g. {}; coroots equal to the roots", r.len(), fmt(&r[0])) };
        println!("{}: roots {}; pairings 2; reflection-stable; reduced; |W| = {}", name, roots, w);
        if name.starts_with("GL") {
            let fact: usize = (1..=n).product(); let t: Vec<i64> = [2, 3, 5, 7][..n].to_vec();
            assert!(w == fact && (n > 3 || normaliser_count(n, &t) == w) && r == rv);
        }
    }
    let keys = ["SL_2", "PGL_2", "GL_2", "SL_2 x G_m"]; let mut inv = std::collections::HashMap::new();
    for name in ["SL_2", "PGL_2", "GL_2", "GL_3", "SL_2 x G_m"] {
        let (r, rv) = &d[name]; let iv = (quotient(r, r[0].len()), quotient(rv, r[0].len())); inv.insert(name, iv);
        println!("{}: X/ZR = {} (centre), X_*/ZR^v = {} (fundamental group)", name, qfmt(iv.0), qfmt(iv.1));
    }
    assert!(inv["SL_2"] == ((0, 2), (0, 1)) && inv["PGL_2"] == ((0, 1), (0, 2)) && inv["GL_2"] == ((1, 1), (1, 1)));
    // finite instances over F_q: brute-force centres against (q - 1)^f * gcd(d, q - 1) for X/ZR = Z^f + Z/d
    let (mut c3, mut orders) = (vec![], vec![]);
    for q in [3i64, 5] {
        let mut gl: Vec<E> = vec![];
        for a in 0..q { for b in 0..q { for c in 0..q { for e in 0..q { if (a * e - b * c).rem_euclid(q) != 0 { gl.push([a, b, c, e]); } } } } }
        let sl: Vec<E> = gl.iter().cloned().filter(|g| (g[0] * g[3] - g[1] * g[2]).rem_euclid(q) == 1).collect();
        let zs = sl.iter().filter(|g| sl.iter().all(|h| mul(g, h, q) == mul(h, g, q))).count() as i64;
        let zg = gl.iter().filter(|g| gl.iter().all(|h| mul(g, h, q) == mul(h, g, q))).count() as i64;
        let zp = gl.iter().filter(|g| gl.iter().all(|h| (1..q).any(|c| mul(g, h, q) == mul(h, g, q).map(|x| c * x % q)))).count() as i64 / (q - 1);
        let got = vec![zs, zp, zg, zs * (q - 1)]; let want: Vec<i64> = keys.iter().map(|k| pred(inv[k].0, q)).collect();
        assert!(got == want);
        println!("centres over F_{}: SL_2 {}, PGL_2 {}, GL_2 {}, SL_2 x G_m {} (predicted {:?})", q, got[0], got[1], got[2], got[3], want);
        if q == 3 {
            orders = vec![sl.len() as i64, gl.len() as i64 / (q - 1), gl.len() as i64, sl.len() as i64 * (q - 1)]; c3 = got;
            let kern = sl.iter().filter(|g| g[1] == 0 && g[2] == 0 && g[0] == g[3]).count() as i64;
            println!("orders over F_3: SL_2 {}, PGL_2 {}, GL_2 {}, SL_2 x G_m {}", orders[0], orders[1], orders[2], orders[3]);
            println!("SL_2(F_3) -> PGL_2(F_3): kernel {}, image {} of {}", kern, sl.len() as i64 / kern, orders[1]);
            assert!(kern == (inv["PGL_2"].1).1 / (inv["SL_2"].1).1 && orders == vec![24, 24, 48, 48]);
        }
    }
    let p7: Vec<i64> = keys.iter().map(|k| pred(inv[k].0, 7)).collect();
    println!("predicted centres over F_7: SL_2 {}, PGL_2 {}, GL_2 {}, SL_2 x G_m {}", p7[0], p7[1], p7[2], p7[3]);
    // every rank-1 root datum with a root, by search: X = Z, root a, coroot b
    let mut rank1 = vec![];
    for a in -12i64..13 { for b in -12i64..13 { if a != 0 && b != 0 && a * b == 2 && [a, -a].iter().all(|&x| { let y = refl(&[x], &[a], &[b])[0]; y == a || y == -a }) { rank1.push(vec![a, b]); } } }
    assert!(rank1 == vec![vec![-2, -1], vec![-1, -2], vec![1, 2], vec![2, 1]] && (d["SL_2"].0[0][0], d["SL_2"].1[0][0], d["PGL_2"].0[0][0], d["PGL_2"].1[0][0]) == (2, 1, 1, 2));
    println!("rank-1 data (root, coroot), entries up to 12: {}", rank1.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(" "));
    println!("up to sign: (2, 1) is SL_2, (1, 2) is PGL_2; with no root: G_m");
    let srt = |v: &Vec<V>| { let mut w = v.clone(); w.sort(); w };
    assert!(srt(&d["SL_2"].1) == srt(&d["PGL_2"].0) && srt(&d["SL_2"].0) == srt(&d["PGL_2"].1));
    assert!(["GL_2", "GL_3", "GL_4"].iter().all(|k| srt(&d[k].1) == srt(&d[k].0)));
    println!("dual of SL_2 is PGL_2; GL_2, GL_3, GL_4 self-dual; dual of SL_2 x G_m: roots {}, coroots {}", fmt(&d["SL_2 x G_m"].1[0]), fmt(&d["SL_2 x G_m"].0[0]));
    // the house example: the Weyl element s = [[0, 1], [1, 0]] of GL_2 acting on characters
    let s = vec![vec![qi(0), qi(1)], vec![qi(1), qi(0)]];
    let st = mmul(&mmul(&s, &diag(&group("GL_2").t)), &s); // s^-1 t s, a diagonal matrix
    for x in [vec![1i64, 0], vec![0, 1]] {
        let conj = expo(qmul(qpow(st[0][0], x[0]), qpow(st[1][1], x[1])), &[2, 3]);
        assert!(conj == refl(&x, &d["GL_2"].0[0], &d["GL_2"].1[0]));
        println!("house, s on X(GL_2): {} -> {} by conjugation and by the reflection", fmt(&x), fmt(&conj));
    }
    let (r, rv) = &d["B in GL_2"]; assert!(!stable(r, rv));
    println!("mistake 1, Borel B: roots {} only; s_a sends it to {}, not a root", fmt(&r[0]), fmt(&refl(&r[0], &r[0], &rv[0])));
    println!("mistake 2, SL_2 and PGL_2 over F_3: {} and {} members, centres {} and {}", orders[0], orders[1], c3[0], c3[1]);
    println!("mistake 3, GL_2 and SL_2 x G_m over F_3: {} and {} members, centres {} and {}", orders[2], orders[3], c3[2], c3[3]);
    let bad = refl(&[2], &[2], &[2]);
    assert!(dot(&[2], &[2]) != 2 && bad[0] != 2 && bad[0] != -2);
    println!("mistake 4, SL_2 root 2 with coroot 2: pairing {}, s_a(2) = {}, not a root", dot(&[2], &[2]), bad[0]);
    let (nr, nrv): (Vec<V>, Vec<V>) = (vec![vec![1], vec![-1], vec![2], vec![-2]], vec![vec![2], vec![-2], vec![1], vec![-1]]); // roots 1 and 2 together, coroots 2 and 1
    assert!(nr.iter().zip(&nrv).all(|(a, av)| dot(a, av) == 2) && stable(&nr, &nrv) && nr.iter().any(|a| nr.contains(&a.iter().map(|x| 2 * x).collect::<V>())));
    println!("mistake 5, roots {}; coroots {}: pairings 2, reflection-stable, but 2 = 2 x 1 is a root", nr.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", "), nrv.iter().map(|v| fmt(v)).collect::<Vec<_>>().join(", "));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
SL_2: roots 2, -2; coroots 1, -1; pairings 2; reflection-stable; reduced; |W| = 2
PGL_2: roots 1, -1; coroots 2, -2; pairings 2; reflection-stable; reduced; |W| = 2
GL_2: roots (1, -1), (-1, 1); coroots (1, -1), (-1, 1); pairings 2; reflection-stable; reduced; |W| = 2
GL_3: roots 6, e.g. (1, -1, 0); coroots equal to the roots; pairings 2; reflection-stable; reduced; |W| = 6
GL_4: roots 12, e.g. (1, -1, 0, 0); coroots equal to the roots; pairings 2; reflection-stable; reduced; |W| = 24
SL_2 x G_m: roots (2, 0), (-2, 0); coroots (1, 0), (-1, 0); pairings 2; reflection-stable; reduced; |W| = 2
SL_2: X/ZR = Z/2 (centre), X_*/ZR^v = 0 (fundamental group)
PGL_2: X/ZR = 0 (centre), X_*/ZR^v = Z/2 (fundamental group)
GL_2: X/ZR = Z (centre), X_*/ZR^v = Z (fundamental group)
GL_3: X/ZR = Z (centre), X_*/ZR^v = Z (fundamental group)
SL_2 x G_m: X/ZR = Z + Z/2 (centre), X_*/ZR^v = Z (fundamental group)
centres over F_3: SL_2 2, PGL_2 1, GL_2 2, SL_2 x G_m 4 (predicted [2, 1, 2, 4])
orders over F_3: SL_2 24, PGL_2 24, GL_2 48, SL_2 x G_m 48
SL_2(F_3) -> PGL_2(F_3): kernel 2, image 12 of 24
centres over F_5: SL_2 2, PGL_2 1, GL_2 4, SL_2 x G_m 8 (predicted [2, 1, 4, 8])
predicted centres over F_7: SL_2 2, PGL_2 1, GL_2 6, SL_2 x G_m 12
rank-1 data (root, coroot), entries up to 12: (-2, -1) (-1, -2) (1, 2) (2, 1)
up to sign: (2, 1) is SL_2, (1, 2) is PGL_2; with no root: G_m
dual of SL_2 is PGL_2; GL_2, GL_3, GL_4 self-dual; dual of SL_2 x G_m: roots (1, 0), coroots (2, 0)
house, s on X(GL_2): (1, 0) -> (0, 1) by conjugation and by the reflection
house, s on X(GL_2): (0, 1) -> (1, 0) by conjugation and by the reflection
mistake 1, Borel B: roots (1, -1) only; s_a sends it to (-1, 1), not a root
mistake 2, SL_2 and PGL_2 over F_3: 24 and 24 members, centres 2 and 1
mistake 3, GL_2 and SL_2 x G_m over F_3: 48 and 48 members, centres 2 and 4
mistake 4, SL_2 root 2 with coroot 2: pairing 4, s_a(2) = -6, not a root
mistake 5, roots 1, -1, 2, -2; coroots 2, -2, 1, -1: pairings 2, reflection-stable, but 2 = 2 x 1 is a root
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the list of root data on $`\mathbb{Z}`$, and builds the data of $`\mathrm{SL}_2`$, $`\mathrm{PGL}_2`$ and every $`\mathrm{GL}_n`$.

- Take a reduced root datum on $`\mathbb{Z}`$, paired by $`xy`$, with at least one root. Then its roots are $`\pm a`$ with coroots $`\pm b`$, where $`(a, b)`$ is $`(2, 1)`$ or $`(1, 2)`$.
- On $`\mathbb{Z}`$, the roots $`\pm 2`$ with coroots $`\pm 1`$ pass both axioms. This is the datum of $`\mathrm{SL}_2`$.
- Its dual datum has roots $`\pm 1`$ and coroots $`\pm 2`$, the datum of $`\mathrm{PGL}_2`$.
- Take any $`n`$, and pair $`\mathbb{Z}^n`$ with itself by the dot product. Then the roots $`e_i - e_j`$, each its own coroot, pass both axioms.
- So the datum of $`\mathrm{GL}_n`$ is its own dual.
- The worked numbers check out: both pairings are 2, and the reflection in $`(1, -1)`$ sends $`(1, 0)`$ to $`(0, 1)`$.
- Giving the root 2 the coroot 2 pairs to 4, and the reflection sends 2 to −6.
- Over $`\mathbb{F}_3`$, $`\mathrm{SL}_2`$ has 24 members and $`\mathrm{GL}_2`$ has 48, counted one matrix at a time.

Reading the roots and coroots off each group, the Weyl groups and the centres are left to the Python and Rust checks.

```lean
-- Root data: a reduced root datum on the lattice ℤ with a root is that of SL_2 or PGL_2 up to sign, the SL_2 and PGL_2 data exist and are dual, and GL_n has a self-dual root datum with roots e_i - e_j.
import Mathlib.LinearAlgebra.RootSystem.Reduced
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Dual

theorem intMulEqTwo (a b : ℤ) (h : a * b = 2) :
    (a = 2 ∧ b = 1) ∨ (a = 1 ∧ b = 2) ∨ (a = -2 ∧ b = -1) ∨ (a = -1 ∧ b = -2) := by
  have hd : a ∣ 2 := ⟨b, h.symm⟩
  have h1 : a ≤ 2 := Int.le_of_dvd (by norm_num) hd
  have h2 : -a ≤ 2 := Int.le_of_dvd (by norm_num) (neg_dvd.mpr hd)
  have h3 : -2 ≤ a := by omega
  interval_cases a <;> omega

theorem mulPerf : (LinearMap.mul ℤ ℤ).IsPerfPair where
  bijective_left := by
    constructor
    · intro a b h
      have := LinearMap.congr_fun h 1
      simpa using this
    · intro f
      refine ⟨f 1, ?_⟩
      ext
      simp
  bijective_right := by
    constructor
    · intro a b h
      have := LinearMap.congr_fun h 1
      simpa using this
    · intro f
      refine ⟨f 1, ?_⟩
      ext
      simp [mul_comm]

theorem glRefl {n : ℕ} (i j : Fin n) (x : Fin n → ℤ) :
    x - (x ⬝ᵥ (Pi.single i 1 - Pi.single j 1)) • (Pi.single i 1 - Pi.single j 1) =
      fun m => x (Equiv.swap i j m) := by
  funext m
  simp only [dotProduct_sub, dotProduct_single, mul_one, Pi.sub_apply, Pi.smul_apply,
    smul_eq_mul, Pi.single_apply, Equiv.swap_apply_def]
  by_cases hmi : m = i <;> by_cases hmj : m = j <;> simp_all

theorem glSwapSingle {n : ℕ} (i j k : Fin n) :
    (fun m => (Pi.single k (1 : ℤ) : Fin n → ℤ) (Equiv.swap i j m)) =
      Pi.single (Equiv.swap i j k) 1 := by
  funext m
  simp only [Pi.single_apply, Equiv.swap_apply_eq_iff]

theorem glRootInj (n : ℕ) :
    Function.Injective (fun p : {p : Fin n × Fin n // p.1 ≠ p.2} =>
      (Pi.single p.1.1 1 - Pi.single p.1.2 1 : Fin n → ℤ)) := by
  rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨c, d⟩, hcd⟩ h
  simp only at h hab hcd
  have h1 := congr_fun h a
  have h2 := congr_fun h b
  simp only [Pi.sub_apply, Pi.single_apply] at h1 h2
  apply Subtype.ext
  simp only [Prod.mk.injEq]
  split_ifs at h1 h2 <;> omega

def glPerm {n : ℕ} (p : {p : Fin n × Fin n // p.1 ≠ p.2}) :
    {p : Fin n × Fin n // p.1 ≠ p.2} ≃ {p : Fin n × Fin n // p.1 ≠ p.2} :=
  (Equiv.prodCongr (Equiv.swap p.1.1 p.1.2) (Equiv.swap p.1.1 p.1.2)).subtypeEquiv
    (fun q => by simp)

/-- The rank-one list: a reduced root datum whose character and cocharacter lattices are both `ℤ`,
paired by `⟨x, y⟩ = x * y`, and which has at least one root, has roots `± a` with coroots `± b`
for a single pair `(a, b)` that is `(2, 1)` (the datum of `SL_2`) or `(1, 2)` (that of `PGL_2`). -/
theorem rank_one_reduced_root_datum_is_sl2_or_pgl2 {ι : Type*} [Nonempty ι]
    (P : RootDatum ι ℤ ℤ) (hP : ∀ x y : ℤ, P.toLinearMap x y = x * y) [P.IsReduced] :
    ∃ ab ∈ ({(2, 1), (1, 2)} : Set (ℤ × ℤ)), ∀ j,
      (P.root j, P.coroot j) = ab ∨ (P.root j, P.coroot j) = (-ab.1, -ab.2) := by
  obtain ⟨i0⟩ := ‹Nonempty ι›
  have hprod : ∀ j, P.root j * P.coroot j = 2 := fun j => by
    rw [← hP]; exact P.root_coroot_two j
  have hne : P.root i0 ≠ 0 := by
    intro h0; have := hprod i0; rw [h0] at this; simp at this
  have hdep : ∀ j, P.root j = P.root i0 ∨ P.root j = -P.root i0 := by
    intro j
    apply RootPairing.IsReduced.eq_or_eq_neg (P := P) j i0
    rw [LinearIndependent.pair_iff]
    intro h
    have := h (P.root i0) (-P.root j) (by simp only [smul_eq_mul]; ring)
    exact hne this.1
  have key : ∀ j, (P.root j = P.root i0 ∧ P.coroot j = P.coroot i0) ∨
      (P.root j = -P.root i0 ∧ P.coroot j = -P.coroot i0) := by
    intro j
    have h0 := hprod i0
    have hj := hprod j
    rcases hdep j with h | h
    · left
      refine ⟨h, ?_⟩
      rw [h, ← h0] at hj
      exact mul_left_cancel₀ hne hj
    · right
      refine ⟨h, ?_⟩
      rw [h, ← h0] at hj
      have : P.root i0 * (-P.coroot j) = P.root i0 * P.coroot i0 := by rw [← hj]; ring
      rw [← mul_left_cancel₀ hne this, neg_neg]
  rcases intMulEqTwo _ _ (hprod i0) with ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨ha, hb⟩
  · refine ⟨(2, 1), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  · refine ⟨(1, 2), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  · refine ⟨(2, 1), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega
  · refine ⟨(1, 2), by simp, fun j => ?_⟩
    simp only [Prod.mk.injEq]
    rcases key j with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> omega

/-- The data of `SL_2` and `PGL_2`: on `X^* = X_* = ℤ` with `⟨x, y⟩ = x * y`, the roots `2, -2` with
coroots `1, -1` satisfy the root-datum axioms (pairing 2, reflection-stable), and the dual datum,
with the two halves swapped, has roots `1, -1` and coroots `2, -2`, the datum of `PGL_2`. -/
theorem sl2_root_datum_with_dual_pgl2 :
    ∃ P : RootDatum (Fin 2) ℤ ℤ, (∀ x y : ℤ, P.toLinearMap x y = x * y) ∧
      P.root 0 = 2 ∧ P.root 1 = -2 ∧ P.coroot 0 = 1 ∧ P.coroot 1 = -1 ∧
      (∀ x y : ℤ, P.flip.toLinearMap x y = x * y) ∧
      P.flip.root 0 = 1 ∧ P.flip.root 1 = -1 ∧ P.flip.coroot 0 = 2 ∧ P.flip.coroot 1 = -2 := by
  have := mulPerf
  refine ⟨{ toLinearMap := LinearMap.mul ℤ ℤ
            root := ⟨![2, -2], by intro a b h; fin_cases a <;> fin_cases b <;> simp_all⟩
            coroot := ⟨![1, -1], by intro a b h; fin_cases a <;> fin_cases b <;> simp_all⟩
            root_coroot_two := by intro i; fin_cases i <;> rfl
            reflectionPerm := fun _ => Equiv.swap 0 1
            reflectionPerm_root := by
              intro i j; fin_cases i <;> fin_cases j <;> rfl
            reflectionPerm_coroot := by
              intro i j; fin_cases i <;> fin_cases j <;> rfl }, ?_⟩
  refine ⟨fun x y => rfl, rfl, rfl, rfl, rfl, fun x y => ?_, rfl, rfl, rfl, rfl⟩
  show y * x = x * y
  exact mul_comm _ _

/-- The datum of `GL_n`: on `X^* = X_* = ℤ^n` with the dot product, the vectors `e_i - e_j`
(`i ≠ j`) as roots, each with itself as coroot, satisfy the root-datum axioms; since roots and
coroots are the same vectors, the datum is its own dual. -/
theorem gl_n_root_datum_self_dual (n : ℕ) :
    ∃ P : RootDatum {p : Fin n × Fin n // p.1 ≠ p.2} (Fin n → ℤ) (Fin n → ℤ),
      (∀ x y : Fin n → ℤ, P.toLinearMap x y = x ⬝ᵥ y) ∧
      ∀ p, P.root p = Pi.single p.1.1 1 - Pi.single p.1.2 1 ∧ P.coroot p = P.root p := by
  let e : {p : Fin n × Fin n // p.1 ≠ p.2} ↪ (Fin n → ℤ) := ⟨_, glRootInj n⟩
  have key : ∀ i j, e j - (e j ⬝ᵥ e i) • e i = e (glPerm i j) := by
    intro i j
    simp only [e, Function.Embedding.coeFn_mk]
    rw [glRefl]
    funext m
    simp only [Pi.sub_apply]
    have h1 := congr_fun (glSwapSingle i.1.1 i.1.2 j.1.1) m
    have h2 := congr_fun (glSwapSingle i.1.1 i.1.2 j.1.2) m
    rw [h1, h2]
    rfl
  refine ⟨{ toLinearMap := (dotProductEquiv ℤ (Fin n)).toLinearMap
            root := e
            coroot := e
            root_coroot_two := ?_
            reflectionPerm := glPerm
            reflectionPerm_root := fun i j => key i j
            reflectionPerm_coroot := fun i j => ?_ }, fun x y => rfl, fun p => ⟨rfl, rfl⟩⟩
  · rintro ⟨⟨a, b⟩, hab⟩
    show (Pi.single a 1 - Pi.single b 1 : Fin n → ℤ) ⬝ᵥ (Pi.single a 1 - Pi.single b 1) = 2
    simp only [dotProduct_sub, dotProduct_single, mul_one, Pi.sub_apply, Pi.single_apply]
    simp [Ne.symm hab, hab]
  · show e j - (e i ⬝ᵥ e j) • e i = e (glPerm i j)
    rw [dotProduct_comm]
    exact key i j

-- SL_2: root 2, coroot 1, pairing 2; the reflection sends 2 to 2 - 2 * 2 = -2, a root.
example : (2 : ℤ) * 1 = 2 ∧ (2 : ℤ) - (2 * 1) * 2 = -2 := by norm_num
-- PGL_2: root 1, coroot 2, pairing 2; the reflection sends 1 to -1.
example : (1 : ℤ) * 2 = 2 ∧ (1 : ℤ) - (1 * 2) * 1 = -1 := by norm_num
-- Mistake 4: root 2 with coroot 2 pairs to 4, and the reflection sends 2 to -6.
example : (2 : ℤ) * 2 = 4 ∧ (2 : ℤ) - (2 * 2) * 2 = -6 := by norm_num
-- GL_2: the root (1, -1) pairs with its coroot (1, -1) to 1 + 1 = 2.
example : ![(1 : ℤ), -1] ⬝ᵥ ![1, -1] = 2 := by decide
-- House example: the reflection in (1, -1) sends (1, 0) to (1, 0) - 1 * (1, -1) = (0, 1).
example : ![(1 : ℤ), 0] - (![(1 : ℤ), 0] ⬝ᵥ ![1, -1]) • ![(1 : ℤ), -1] = ![0, 1] := by decide
-- Rank one: the only whole-number solutions of a * b = 2 with entries up to 12.
example : ∀ a b : Fin 25, ((a : ℤ) - 12) * ((b : ℤ) - 12) = 2 →
    (((a : ℤ) - 12, (b : ℤ) - 12) ∈ [((2 : ℤ), (1 : ℤ)), (1, 2), (-2, -1), (-1, -2)]) := by decide
-- Weyl groups of GL_3 and GL_4: 3! = 6 and 4! = 24 elements.
example : Nat.factorial 3 = 6 ∧ Nat.factorial 4 = 24 := by decide
-- Orders over F_3: |SL_2(F_3)| = 24 and |GL_2(F_3)| = 48.
example : (Finset.univ.filter (fun g : Fin 2 → Fin 2 → ZMod 3 =>
    g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1)).card = 24 := by decide
example : (Finset.univ.filter (fun g : Fin 2 → Fin 2 → ZMod 3 =>
    g 0 0 * g 1 1 - g 0 1 * g 1 0 ≠ 0)).card = 48 := by decide
-- Predicted centres (q - 1)^f * gcd(d, q - 1) over F_3 and F_5: SL_2 2, 2; PGL_2 1, 1; GL_2 2, 4;
-- SL_2 x G_m 4, 8.
example : Nat.gcd 2 2 = 2 ∧ Nat.gcd 2 4 = 2 ∧ Nat.gcd 1 2 = 1 ∧ Nat.gcd 1 4 = 1 ∧
    2 * Nat.gcd 1 2 = 2 ∧ 4 * Nat.gcd 1 4 = 4 ∧ 2 * Nat.gcd 2 2 = 4 ∧ 4 * Nat.gcd 2 4 = 8 := by
  decide

#print axioms intMulEqTwo
#print axioms mulPerf
#print axioms glRefl
#print axioms glSwapSingle
#print axioms glRootInj
#print axioms glPerm
#print axioms rank_one_reduced_root_datum_is_sl2_or_pgl2
#print axioms sl2_root_datum_with_dual_pgl2
#print axioms gl_n_root_datum_self_dual
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'intMulEqTwo' depends on axioms: [propext, Classical.choice, Quot.sound]
'mulPerf' depends on axioms: [propext, Quot.sound]
'glRefl' depends on axioms: [propext, Classical.choice, Quot.sound]
'glSwapSingle' depends on axioms: [propext, Classical.choice, Quot.sound]
'glRootInj' depends on axioms: [propext, Classical.choice, Quot.sound]
'glPerm' depends on axioms: [propext, Classical.choice, Quot.sound]
'rank_one_reduced_root_datum_is_sl2_or_pgl2' depends on axioms: [propext, Classical.choice, Quot.sound]
'sl2_root_datum_with_dual_pgl2' depends on axioms: [propext, Classical.choice, Quot.sound]
'gl_n_root_datum_self_dual' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how big are the four centres over $`\mathbb{F}_7`$? Change `for q in (3, 5):` to `for q in (3, 5, 7):`. The brute-force line reads SL_2 2, PGL_2 1, GL_2 6, SL_2 x G_m 12, as predicted.
> - Guess first: do larger entries find another rank-1 datum? Change both `range(-12, 13)` to `range(-100, 101)`. The same four pairs return: $`ab = 2`$ has no other whole-number solutions.
> - Guess first: what if $`\mathrm{PGL}_2`$ borrows the coroot reader of $`\mathrm{SL}_2`$? Replace `e2(d[0] / d[1])` by `e2(d[0])`. The coroot reads 1, and the conjugation assert stops the run: the root takes the value 4 on the coroot point, not $`2^1`$.

---

## The usual mistake

> [!warning]
> **Reading the group off its Lie algebra.** Over $`\mathbb{C}`$, $`\mathrm{SL}_2`$ and $`\mathrm{PGL}_2`$ have the same Lie algebra and the same roots up to scale, yet over $`\mathbb{F}_3`$ their 24 members have centres of 2 and 1. The root datum keeps the lattice the roots live in, and the lattice is the difference.
>
> - **Counting the roots without placing them.** $`\mathrm{GL}_2`$ and $`\mathrm{SL}_2 \times \mathbb{G}_m`$ each have one pair of roots in a rank-2 lattice, and over $`\mathbb{F}_3`$ both have 48 members. But the entries of $`(1, -1)`$ share no factor, while $`(2, 0)`$ is twice $`(1, 0)`$: $`X^*/\mathbb{Z}R`$ is $`\mathbb{Z}`$ against $`\mathbb{Z} \oplus \mathbb{Z}/2`$, and the centres have 2 and 4 members. The coroots give $`X_*/\mathbb{Z}R^\vee = \mathbb{Z}`$ for both.
> - **Guessing a coroot.** $`\mathrm{SL}_2`$'s root 2 with coroot 2 pairs to 4, and the reflection sends 2 to −6.
> - **A non-reductive group.** $`B`$ has the root $`(1, -1)`$ but not $`(-1, 1)`$.
> - **The wrong field.** Over $`\mathbb{F}_3`$, $`\mathrm{SL}_2(\mathbb{F}_3)`$ fills only 12 of the 24 members of $`\mathrm{PGL}_2(\mathbb{F}_3)`$, though the map is onto over the algebraic closure.

---

## Where you meet it in real life

- **Particle physics.** Spin-1/2 particles such as the electron need $`\mathrm{SU}(2)`$, the compact form of $`\mathrm{SL}_2`$, not $`\mathrm{SO}(3)`$, that of $`\mathrm{PGL}_2`$. One Lie algebra; the fundamental groups, 0 and $`\mathbb{Z}/2`$, separate them.
- **Gauge theory.** The Standard Model's Lie algebra leaves its gauge group open up to a central subgroup of order dividing 6. Choosing among them is choosing a root datum.
- **The Langlands program.** Automorphic forms on $`G`$ are matched with Galois representations into the dual group $`G^\vee`$: $`\mathrm{GL}_n`$ for $`\mathrm{GL}_n`$, $`\mathrm{PGL}_2`$ for $`\mathrm{SL}_2`$.
- **Finite simple groups.** From a root datum, Chevalley's construction builds a group over every field. $`\mathrm{SL}_2(\mathbb{F}_q)`$ and $`\mathrm{PGL}_2(\mathbb{F}_q)`$ both have $`q(q^2 - 1)`$ members, 24 for $`q = 3`$; the datum tells them apart.

> **Say it back**
> A reductive group is a connected matrix group with no normal unipotent part, such as $`\mathrm{GL}_n`$, $`\mathrm{SL}_2`$ or $`\mathrm{PGL}_2`$. Its maximal torus scales the Lie algebra by characters called roots, and each pair of roots carries a copy of $`\mathrm{SL}_2`$ whose torus gives the coroot. Each root pairs with its coroot to 2, and the reflections they build keep the roots and generate the Weyl group. The lattices modulo roots and coroots give the centre and the fundamental group: $`\mathbb{Z}/2`$ and 0 for $`\mathrm{SL}_2`$, 0 and $`\mathbb{Z}/2`$ for $`\mathrm{PGL}_2`$. Over an algebraically closed field the root datum determines the group, and every reduced root datum comes from one.

---

## What this builds on

- [The Weyl group and the Bruhat decomposition](08-weyl-group-and-bruhat-decomposition.md): $`W = N(T)/T`$ and the house example's swap $`s`$, which this card shows is the reflection in a root.
- [Tori](06-tori-characters-and-cocharacters.md): the character and cocharacter lattices, their pairing, and the match between diagonalisable groups and abelian groups behind Step 4.
- [The Lie algebra of an algebraic group](03-lie-algebra-of-an-algebraic-group.md): the tangent space at the identity, whose torus weights are the roots.
- [Borel subgroups](07-borel-subgroups-and-the-flag-variety.md): conjugacy of maximal tori, so the datum does not depend on the torus, and $`B`$, the standard non-reductive example.

## Where this goes next

- [Reductive groups and invariant theory](10-reductive-groups-and-invariant-theory.md): the next card. Reductive groups acting on polynomials, and why the polynomials they fix form a finitely generated ring.
- [Root systems and Dynkin diagrams](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/03-root-systems-and-dynkin-diagrams.md): the roots alone, as vectors in a real space, sorted by their diagrams into four infinite families and five exceptions.
- [Highest weights](../../23-Differential%20geometry%20and%20Lie%20groups/08-Roots%2C%20Weights%20and%20Representations/04-highest-weight-theorem-and-weyl-dimension-formula.md): the representations of a reductive group, labelled by characters in $`X^*(T)`$.
- [Lie's theorems](../../23-Differential%20geometry%20and%20Lie%20groups/06-Lie%20Groups/11-lies-theorems-and-covering-groups.md): the same lesson for Lie groups: the Lie algebra fixes the group only up to a covering, here $`\mathrm{SL}_2 \to \mathrm{PGL}_2`$.

This card classifies reductive groups over an algebraically closed field; which groups over $`\mathbb{R}`$ or $`\mathbb{F}_q`$ share one root datum, and how to tell them apart, is the question it leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Springer, T. A. *Linear Algebraic Groups*, 2nd ed. Birkhäuser, 1998. [doi:10.1007/978-0-8176-4840-4](https://doi.org/10.1007/978-0-8176-4840-4). Chapter 7: the Weyl group, roots and the root datum; chapter 8: reductive groups; chapters 9 and 10: the isomorphism and existence theorems.
- Humphreys, James E. *Linear Algebraic Groups*. Springer, 1975 (Graduate Texts in Mathematics 21). [doi:10.1007/978-1-4684-9443-3](https://doi.org/10.1007/978-1-4684-9443-3). Chapter X: the structure of reductive groups and their root systems.
- Milne, J. S. *Algebraic Groups: The Theory of Group Schemes of Finite Type over a Field*. Cambridge University Press, 2017. [doi:10.1017/9781316711736](https://doi.org/10.1017/9781316711736). Chapter 20: groups of semisimple rank one; chapter 21: split reductive groups and root data; chapter 23: the isogeny and existence theorems.
