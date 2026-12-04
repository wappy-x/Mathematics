# Global dimension: the longest projective resolution a module over a ring needs, 0 exactly for semisimple rings, 1 for hereditary rings such as Z, n for polynomials in n variables over a field, and infinite for Z/4

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Ring Constructions](../README.md#s13) → Global dimension

---

## General Overview

Take a clock with four hours, the ring $`\mathbb{Z}/4 = \{0, 1, 2, 3\}`$ with arithmetic that wraps at 4. It maps onto the parity of the hour: the module $`\mathbb{Z}/2`$, where the ring acts by ordinary multiplication followed by reduction mod 2.

Describe $`\mathbb{Z}/2`$ by generators and relations. One generator, the hour 1, covers it, and what dies is $`\{0, 2\}`$. That relation module is again a copy of $`\mathbb{Z}/2`$, covered by $`\mathbb{Z}/4`$ through "times 2", and what dies there is $`\{0, 2\}`$ once more. The chain of relations among relations

```math
\cdots \xrightarrow{\ \times 2\ } \mathbb{Z}/4 \xrightarrow{\ \times 2\ } \mathbb{Z}/4 \xrightarrow{\ \times 2\ } \mathbb{Z}/4 \longrightarrow \mathbb{Z}/2 \longrightarrow 0
```

never stops. Over the whole numbers $`\mathbb{Z}`$ the same module stops after one step, $`0 \to \mathbb{Z} \xrightarrow{\times 2} \mathbb{Z} \to \mathbb{Z}/2 \to 0`$, because "times 2" kills nothing in $`\mathbb{Z}`$.

The contrast belongs to the ring. The **global dimension** of a ring is the number of correction steps its worst module needs: 1 for $`\mathbb{Z}`$, infinite for $`\mathbb{Z}/4`$, 0 for a field and 3 for $`\mathbb{Q}[x, y, z]`$.

**The global dimension of a ring is the length of the longest projective resolution any of its modules needs; Auslander's theorem says the cyclic modules R/I already reach it, it is 0 exactly for semisimple rings, it is the same for Morita equivalent rings, and adding a polynomial variable raises it by exactly one.**

**What kind of fact this is:** projective, injective, flat, weak and global dimension are definitions. Auslander's theorem, "0 exactly for semisimple", Morita invariance, $`\mathrm{gldim}\, R[x] = \mathrm{gldim}\, R + 1`$ and the values for $`\mathbb{Z}/4`$, $`\mathbb{Z}`$, $`\mathbb{Z}[x]`$ and the triangular ring are theorems proved on this card. Small's one-sided example, the Weyl algebra's value 1, Dedekind domains, path algebras and Serre's theorem are stated with their sources.

### The picture: one module, two rings

```mermaid
flowchart RL
    M["Z/2"]
    A1["Z/4"] -->|"onto, kills {0, 2}"| M
    A2["Z/4"] -->|"times 2"| A1
    A3["Z/4"] -->|"times 2"| A2
    D["... forever"] -->|"times 2"| A3
    B1["Z"] -->|"onto, kills 2Z"| M
    B2["Z"] -->|"times 2, kills nothing"| B1
    Z0["0"] --> B2
```

Top: over $`\mathbb{Z}/4`$ every step leaves the kernel $`\{0, 2\}`$, so the chain never ends. Bottom: over $`\mathbb{Z}`$ the second map is one-to-one, so the chain ends after one step.

---

## The formula

Notation in use, each in one line. A ring R has a 1 and need not be commutative; "module" means left module. A **projective** module is a direct summand of a free module $`R^{(S)}`$ ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)). An **injective** module lets maps extend along one-to-one maps, and a **flat** module keeps one-to-one maps one-to-one under tensoring. $`\mathrm{Ext}^n_R(M, N)`$ and $`\mathrm{Tor}^R_n(M, N)`$ are the derived functors of Hom and tensor ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md), [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md)).

New on this card. The **projective dimension** $`\mathrm{pd}\, M`$ is the shortest length n of a projective resolution

```math
0 \to Q_n \to Q_{n-1} \to \cdots \to Q_1 \to Q_0 \to M \to 0
```

and is $`\infty`$ when no finite one exists. The **injective dimension** $`\mathrm{id}\, N`$ is the same with injective modules $`0 \to N \to E^0 \to \cdots \to E^n \to 0`$. The **flat dimension** $`\mathrm{fd}\, M`$ is the same with flat modules. Then:

```math
\mathrm{lgldim}\, R = \sup_M \mathrm{pd}\, M = \sup_N \mathrm{id}\, N = \sup_{I} \mathrm{pd}\,(R/I), \qquad \mathrm{gldim}\, R[x] = \mathrm{gldim}\, R + 1
```

**Read it aloud:** the left global dimension of R is the worst projective dimension of any left module; it equals the worst injective dimension, and the cyclic modules R mod a left ideal already reach it; adding one central variable adds exactly one.

The first equality is the definition. The other two are **Auslander's theorem**. When left and right global dimension agree, as for commutative rings, write $`\mathrm{gldim}\, R`$. The **weak global dimension** uses flat dimension instead:

```math
\mathrm{wgldim}\, R = \sup_M \mathrm{fd}\, M = \sup\{\, n : \mathrm{Tor}^R_n(M, N) \neq 0 \text{ for some } M, N \,\} \;\le\; \mathrm{lgldim}\, R
```

**Read it aloud:** the weak global dimension is the last degree in which Tor can be nonzero, and it never exceeds the global dimension.

The ladder of examples:

| Ring | gldim | Why |
| --- | --- | --- |
| $`\mathbb{Q}`$, $`M_n(\mathbb{Q})`$ | 0 | semisimple |
| $`\mathbb{Z}`$, $`\mathbb{Q}[x]`$, triangular T, Weyl algebra | 1 | hereditary; the Weyl algebra by a cited theorem |
| $`\mathbb{Z}[x]`$, $`\mathbb{Q}[x, y]`$ | 2 | one variable more |
| $`\mathbb{Q}[x, y, z]`$ | 3 | three variables over a field |
| $`\mathbb{Z}/4`$, $`\mathbb{Z}/4[x]`$ | $`\infty`$ | $`\mathbb{Z}/2`$ never stops |

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| R; I; k | a ring with 1; a left ideal of it; a field | $`\mathbb{Z}/4`$; $`\{0, 2\}`$; $`\mathbb{Q}`$ | more ideals to test |
| M, N, L; R/I | left modules; a cyclic module, one generator | $`\mathbb{Z}/2 = (\mathbb{Z}/4)/\{0, 2\}`$ | — |
| $`Q_i`$; $`E^i`$; $`K_n`$, C | projective modules of a resolution; injective modules of a coresolution; the n-th syzygy and cosyzygy | $`Q_i = \mathbb{Z}/4`$ for every i | longer chains |
| $`\mathrm{pd}`$, $`\mathrm{id}`$, $`\mathrm{fd}`$ | shortest projective, injective, flat resolution | $`\mathrm{pd}\, \mathbb{Z}/2`$: $`\infty`$ over $`\mathbb{Z}/4`$, 1 over $`\mathbb{Z}`$ | — |
| $`\mathrm{lgldim}`$, $`\mathrm{gldim}`$ | left global dimension; when both sides agree | $`\mathrm{gldim}\, \mathbb{Z} = 1`$ | — |
| $`\mathrm{wgldim}`$ | weak global dimension, by flat dimension | 0 for von Neumann regular rings | at most gldim |
| $`\mathrm{Ext}^n`$, $`\mathrm{Tor}_n`$ | derived Hom and tensor | 2 elements, every n, over $`\mathbb{Z}/4`$ | nonzero at n forces $`\mathrm{pd} \ge n`$ |
| R[x]; φ, μ | polynomials in one new letter that commutes with R; the two maps of the $`+1`$ sequence | $`\mathbb{Z}[x]`$ | one more |
| T; $`e_{ij}`$ | upper triangular 2 by 2 matrices; the matrix with one 1, in row i, column j | over $`\mathbb{Q}`$, $`\mathbb{F}_2`$, $`\mathbb{F}_3`$ | — |
| $`P_1`$, $`P_2`$, $`S_2`$ | the columns $`Te_{11}`$ and $`Te_{22}`$; the quotient $`P_2/P_1`$ | dimensions 1, 2, 1 | — |
| $`M_n(R)`$; F | n by n matrices over R; a Morita equivalence of module categories | $`M_2(\mathbb{Z}/4)`$ | same gldim as R |
| $`A_1`$; d | the Weyl algebra; differentiation in it | $`d x^3 = x^3 d + 3x^2`$ | — |

### When it holds

- **Projective, not free, in the resolutions.** Over $`\mathbb{Z}/6`$ the module $`\mathbb{Z}/2`$ is a summand, $`\{0, 3\}`$, so its projective dimension is 0, though it is not free. Insisting on finitely generated free modules would give it no finite resolution at all: the kernels alternate between copies of $`\mathbb{Z}/3`$ and $`\mathbb{Z}/2`$, never free.
- **"Shortest", not "some".** Any resolution can be padded with a copy of R mapped to itself, so one long resolution says nothing. A lower bound needs a nonzero Ext, as for $`\mathbb{Z}/4`$.
- **Left and right are separate.** Small's ring of matrices $`\begin{pmatrix} a & b \\ 0 & c \end{pmatrix}`$ with a in $`\mathbb{Z}`$ and b, c in $`\mathbb{Q}`$ has right global dimension 1 and left global dimension 2. For rings that are Noetherian on both sides the two agree (Auslander).
- **The new letter must commute with R.** The proof of $`+1`$ uses that x is central. A twisted letter can add less: the Weyl algebra $`A_1 = \mathbb{Q}[x][d; d/dx]`$ has global dimension 1, not 2.
- **Weak and global can differ without Noetherian.** For a left Noetherian ring they are equal. The linear maps of a space with a countable basis form a von Neumann regular ring: weak dimension 0, but not semisimple, so global dimension at least 1.

---

## Why it works

### Step 0: one test detects "at most n"

A module has projective dimension at most n exactly when $`\mathrm{Ext}^{n+1}(M, N) = 0`$ for every N. Ext can be computed from any resolution, so the test needs no search over resolutions. Auslander's theorem then says which M are enough to try.

### Step 1: Ext measures projective dimension

Map a projective onto M and keep the kernel: $`0 \to K \to Q_0 \to M \to 0`$. The kernel K is the **first syzygy**. Dimension shifting ([Derived functors](../10-Derived%20Functors%20and%20Derived%20Categories/06-derived-functors-and-delta-functors.md)) gives $`\mathrm{Ext}^{n+1}(M, N) \cong \mathrm{Ext}^n(K, N)`$ for $`n \ge 1`$. Repeat n times and $`\mathrm{Ext}^{n+1}(M, N) \cong \mathrm{Ext}^1(K_n, N)`$, where $`K_n`$ is the n-th syzygy.

A module X is projective exactly when $`\mathrm{Ext}^1(X, N) = 0`$ for every N: every short exact sequence ending in X then splits. So $`\mathrm{pd}\, M \le n`$ exactly when the n-th syzygy is projective, exactly when $`\mathrm{Ext}^{n+1}(M, -)`$ vanishes. Schanuel's lemma, which says two resolutions' syzygies differ only by projective summands, makes this independent of the resolution chosen.

Over $`\mathbb{Z}/4`$, apply $`\mathrm{Hom}(-, \mathbb{Z}/2)`$ to the resolution of $`\mathbb{Z}/2`$. A map $`\mathbb{Z}/4 \to \mathbb{Z}/2`$ is fixed by the image h of 1. Composing with "times 2" sends it to the map with $`1 \mapsto 2h = 0`$. Every map in the Hom complex is 0, so $`\mathrm{Ext}^n(\mathbb{Z}/2, \mathbb{Z}/2)`$ has 2 elements for every n. Tensoring with $`\mathbb{Z}/2`$ instead gives the same for Tor. So $`\mathrm{pd}\, \mathbb{Z}/2 = \infty`$, and also $`\mathrm{fd}\, \mathbb{Z}/2 = \infty`$.

### Step 2: Auslander's theorem

Injective dimension has the mirror test: $`\mathrm{id}\, N \le n`$ exactly when $`\mathrm{Ext}^{n+1}(M, N) = 0`$ for every M. Baer's criterion ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)) shrinks "every M" to "every cyclic $`R/I`$".

<details>
<summary>Detailed proof: Auslander's theorem</summary>

Take an injective coresolution of N and cut it after n steps: $`0 \to N \to E^0 \to \cdots \to E^{n-1} \to C \to 0`$, with C the n-th cosyzygy, the cokernel left at the end. Dimension shifting on the second slot gives

$`\displaystyle \mathrm{Ext}^{n+1}(R/I, N) \cong \mathrm{Ext}^1(R/I, C) \quad \text{for every left ideal } I.`$

From $`0 \to I \to R \to R/I \to 0`$, the long exact sequence reads $`\mathrm{Hom}(R, C) \to \mathrm{Hom}(I, C) \to \mathrm{Ext}^1(R/I, C) \to 0`$. So $`\mathrm{Ext}^1(R/I, C) = 0`$ says that every map $`I \to C`$ extends to R. That holding for every I is Baer's criterion, so C is injective and $`\mathrm{id}\, N \le n`$.

Now let $`g = \sup_I \mathrm{pd}\,(R/I)`$ and suppose g is finite. By Step 1, $`\mathrm{Ext}^{g+1}(R/I, N) = 0`$ for every I and N. By the argument above, every N has $`\mathrm{id}\, N \le g`$. Then $`\mathrm{Ext}^{g+1}(M, N) = 0`$ for every M and N, computed from the injective side. By Step 1 again, every M has $`\mathrm{pd}\, M \le g`$.

So $`\sup_M \mathrm{pd}\, M \le g`$, and the reverse inequality holds because the $`R/I`$ are modules. The same chain, read from "every Ext above g vanishes", gives $`\sup_N \mathrm{id}\, N = g`$. If g is infinite, all three suprema are infinite.

</details>

So the global dimension is the smallest n with $`\mathrm{Ext}^{n+1}`$ identically zero. Projective and injective dimension measure the same thing from two ends.

### Step 3: zero exactly for semisimple rings

Global dimension 0 means every module is projective. Then every short exact sequence splits, since it ends in a projective. So every submodule is a direct summand, which is the definition of semisimple ([Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md)). Conversely, over a semisimple ring every module is a sum of simple summands of R, hence projective.

By Auslander it is enough that every left ideal is a summand of R. Over $`\mathbb{Z}/6`$ the ideal $`\{0, 3\}`$ has partner $`\{0, 2, 4\}`$; over $`\mathbb{Z}/4`$ the ideal $`\{0, 2\}`$ has none.

The flat version: weak dimension 0 means every module is flat, which is exactly **von Neumann regular**, every a having some y with $`aya = a`$ ([Von Neumann regular rings](../12-Noncommutative%20Rings/17-von-neumann-regular-rings.md)).

### Step 4: one for hereditary rings, and the triangular example

A ring is **left hereditary** when every left ideal is projective. From $`0 \to I \to R \to R/I \to 0`$, the ideal I is the first syzygy of $`R/I`$, so Step 1 gives $`\mathrm{pd}\,(R/I) \le 1`$ exactly when I is projective. By Auslander, hereditary means global dimension at most 1.

- **Principal ideal domains.** A nonzero ideal Ra is isomorphic to R, so it is free. $`\mathbb{Z}`$ and $`\mathbb{Q}[x]`$ have global dimension 1.
- **Dedekind domains**, such as $`\mathbb{Z}[\sqrt{-5}]`$: nonzero ideals are invertible, hence projective (Lam, chapter 2).
- **Path algebras of quivers**: hereditary too, proved on the later card Quivers and path algebras.

Now the triangular ring T, matrices $`\begin{pmatrix} a & b \\ 0 & c \end{pmatrix}`$ over $`\mathbb{Q}`$, acting on column vectors from the left, so that left modules are columns. Its two columns are left ideals:

- $`P_1 = Te_{11}`$, the first column: dimension 1, with $`e_{11}`$ acting as 1. It is simple and projective.
- $`P_2 = Te_{22}`$, the second column: dimension 2, all of $`\mathbb{Q}^2`$. Its only line that is a submodule is the line of $`(1, 0)`$, a copy of $`P_1`$.
- $`S_2 = P_2 / P_1`$: dimension 1, with $`e_{22}`$ acting as 1 and $`e_{11}`$, $`e_{12}`$ as 0.

So $`0 \to P_1 \to P_2 \to S_2 \to 0`$ is a projective resolution of length 1. It does not split: a map $`S_2 \to P_2`$ would need its image fixed by $`e_{22}`$ and killed by $`e_{12}`$, so it is 0. So $`\mathrm{pd}\, S_2 = 1`$, and the code finds $`\dim \mathrm{Ext}^1(S_2, P_1) = 1`$.

Every left T-module M splits as a vector space into $`V_1 = e_{11}M`$ and $`V_2 = e_{22}M`$, with $`e_{12}`$ carrying $`V_2`$ to $`V_1`$. Choosing bases, M is copies of $`P_2`$ (where $`e_{12}`$ is one-to-one), copies of $`P_1`$ (the rest of $`V_1`$) and copies of $`S_2`$ (the kernel of $`e_{12}`$). So M is projective exactly when $`e_{12}`$ is one-to-one on $`V_2`$. In T itself it is. A left ideal sits inside T, so it stays one-to-one there. Every left ideal is projective, and $`\mathrm{gldim}\, T = 1`$.

The code runs this test over $`\mathbb{F}_2`$ and $`\mathbb{F}_3`$. Since $`e_{12}`$ carries $`V_2`$ onto $`e_{12}M`$, the test is whether $`e_{12}M`$ and $`e_{22}M`$ have the same size, found by multiplying. It rejects $`S_2`$. Over $`\mathbb{F}_3`$ all 8 left ideals pass, as the proof predicts, but only 6 are summands: not the line of $`e_{12}`$, nor the first row (c = 0). On the quotients T/I the test passes exactly for the 6 summands, so those two quotients have projective dimension exactly 1.

### Step 5: Morita equivalent rings have the same global dimension

A Morita equivalence F from R-modules to S-modules ([Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md)) keeps exact sequences and projective modules, since both are statements about arrows. So it sends a projective resolution to one of the same length: $`\mathrm{pd}\, F(M) = \mathrm{pd}\, M`$. Every S-module is some $`F(M)`$, so the suprema agree.

In particular $`\mathrm{gldim}\, M_n(R) = \mathrm{gldim}\, R`$: $`M_2(\mathbb{Z})`$ has global dimension 1, and $`M_2(\mathbb{Z}/4)`$ infinite.

### Step 6: a polynomial variable adds exactly one

**At most one more.** Let M be a left $`R[x]`$-module. There is a short exact sequence of $`R[x]`$-modules

```math
0 \to R[x] \otimes_R M \xrightarrow{\ \varphi\ } R[x] \otimes_R M \xrightarrow{\ \mu\ } M \to 0, \qquad \varphi(f \otimes m) = fx \otimes m - f \otimes xm, \quad \mu(f \otimes m) = fm
```

**Read it aloud:** M is the cokernel of "multiply by x on the polynomial side minus multiply by x on the module side".

$`R[x]`$ is free over R, so a projective R-resolution of M, tensored with $`R[x]`$, stays exact and projective. That gives $`\mathrm{pd}_{R[x]}(R[x] \otimes_R M) \le \mathrm{pd}_R M \le \mathrm{gldim}\, R`$. In a short exact sequence $`0 \to A \to B \to C \to 0`$, $`\mathrm{pd}\, C \le \max(\mathrm{pd}\, B, \mathrm{pd}\, A + 1)`$. So $`\mathrm{pd}_{R[x]} M \le \mathrm{gldim}\, R + 1`$.

**At least one more.** Take an R-module N with $`\mathrm{pd}_R N = n`$ and some L with $`\mathrm{Ext}^n_R(N, L) \neq 0`$. Let x act as 0 on N and on L. Then $`\mathrm{Ext}^{n+1}_{R[x]}(N, L) \neq 0`$, so $`\mathrm{pd}_{R[x]} N = n + 1`$.

<details>
<summary>Detailed proof: the sequence is exact, and the lower bound</summary>

**Exactness.** As an R-module, $`R[x] \otimes_R M`$ is the sums $`\sum_i x^i \otimes m_i`$. The map μ is onto, and $`\mu\varphi = 0`$ because $`fx\,m = f\,xm`$. φ is one-to-one: if $`m_d`$ is the top nonzero coefficient, $`\varphi`$ has top term $`x^{d+1} \otimes m_d \neq 0`$. Modulo the image of φ, $`x^{i+1} \otimes m \equiv x^i \otimes xm`$, so every element is congruent to some $`1 \otimes m'`$. If μ kills it, $`m' = 0`$. So the kernel of μ is the image of φ.

**Lower bound.** When $`xN = 0`$, φ is multiplication by the central element x. Write $`A = R[x] \otimes_R N`$. A projective R-resolution Q of N gives the projective $`R[x]`$-resolution $`R[x] \otimes_R Q`$ of A, and

$`\displaystyle \mathrm{Hom}_{R[x]}(R[x] \otimes_R Q, L) = \mathrm{Hom}_R(Q, L), \qquad \text{so} \qquad \mathrm{Ext}^k_{R[x]}(A, L) \cong \mathrm{Ext}^k_R(N, L).`$

On these groups φ induces multiplication by x on L, which is 0. The long exact Ext sequence of $`0 \to A \to A \to N \to 0`$ then contains

$`\displaystyle \mathrm{Ext}^n_{R[x]}(A, L) \xrightarrow{\ 0\ } \mathrm{Ext}^n_{R[x]}(A, L) \longrightarrow \mathrm{Ext}^{n+1}_{R[x]}(N, L),`$

so the second map is one-to-one. Its source is $`\mathrm{Ext}^n_R(N, L) \neq 0`$, so $`\mathrm{Ext}^{n+1}_{R[x]}(N, L) \neq 0`$. Weibel, section 4.3, proves the same through the change-of-rings theorems.

</details>

So $`\mathrm{gldim}\, R[x] = \mathrm{gldim}\, R + 1`$, with $`\infty + 1 = \infty`$, and $`\mathrm{gldim}\, k[x_1, \dots, x_n] = n`$ over a field. This is [Hilbert's syzygy theorem](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/06-hilbert-syzygy-theorem.md) made sharp: for $`\mathbb{Q}[x, y, z]`$, the field k reaches 3, with $`\dim \mathrm{Tor}_3(k, k) = 1`$ from the Koszul complex, the resolution of k built from the subsets of the variables.

For $`\mathbb{Z}[x]`$, the field $`\mathbb{F}_2 = \mathbb{Z}[x]/(2, x)`$ reaches 2. Its Koszul resolution has ranks 1, 2, 1, and its middle step says every relation $`2f + xg = 0`$ is a multiple of $`(-x, 2)`$. The code finds 9 relations with small coefficients, all multiples. Tensoring with $`\mathbb{F}_2`$ kills the entries 2 and x, so $`\mathrm{Tor}_2(\mathbb{F}_2, \mathbb{F}_2) \neq 0`$.

### Step 7: the Weyl algebra

The house example, $`A_1 = \mathbb{Q}\langle x, d \rangle / (dx - xd - 1)`$, acts on $`\mathbb{Q}[x]`$ ([The Weyl algebra](02-weyl-algebras-and-differential-operators.md)). Sending an operator a to $`a(1)`$ maps $`A_1`$ onto $`\mathbb{Q}[x]`$. A basis word $`x^i d^j`$ sends 1 to 0 exactly when $`j \ge 1`$, so the kernel is $`A_1 d`$. Right multiplication by d is one-to-one because $`A_1`$ is a domain. So

```math
0 \to A_1 \xrightarrow{\ \cdot d\ } A_1 \to \mathbb{Q}[x] \to 0
```

is a projective resolution of length 1. $`\mathbb{Q}[x]`$ is not projective: d kills the element 1, which cannot happen in a free module over a domain. So $`\mathrm{gldim}\, A_1 \ge 1`$.

Two bounds, both stated in McConnell and Robson, chapter 7, give $`\mathrm{gldim}\, A_1 \le 2`$: an Ore variable ([Ore extensions](01-ore-extensions-and-skew-polynomial-rings.md)) adds at most one, and a ring filtered like this one is bounded by its associated graded ring, $`\mathbb{Q}[x, y]`$ ([Graded and filtered rings](04-graded-and-filtered-rings.md)). The true value is 1, a theorem of Roos (same chapter). In characteristic 0, $`A_n`$ has global dimension n.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| kernel of $`\mathbb{Z}/4 \to \mathbb{Z}/2`$ | hours sent to 0 mod 2 | $`\{0, 2\}`$ |
| kernel of "times 2" on $`\mathbb{Z}/4`$ | $`2a \equiv 0 \pmod 4`$ | $`\{0, 2\}`$, the same again |
| a section $`\mathbb{Z}/2 \to \mathbb{Z}/4`$ | 1 must go to 0 or 2, both reduce to 0 | none: $`\mathbb{Z}/2`$ not projective |
| $`\mathrm{Ext}^n(\mathbb{Z}/2, \mathbb{Z}/2)`$ | every Hom map is $`h \mapsto 2h = 0`$ | 2 elements, every n |
| $`\mathrm{gldim}\, \mathbb{Z}/4`$ | Ext never vanishes | **$`\infty`$** |
| T: resolution of $`S_2`$ | $`0 \to P_1 \to P_2 \to S_2 \to 0`$, dimensions 1, 2, 1 | length 1 |
| T: $`\dim \mathrm{Ext}^1(S_2, P_1)`$ | $`\dim \mathrm{Hom}(P_1, P_1) - \mathrm{rank}`$ of the map from $`\mathrm{Hom}(P_2, P_1) = 0`$ | 1 − 0 = 1 |
| $`\mathrm{gldim}\, T`$ | every left ideal projective, $`S_2`$ not | **1** |
| $`\mathrm{gldim}\, \mathbb{Z}[x]`$ | $`1 + 1`$ | **2** |
| $`\mathrm{gldim}\, \mathbb{Q}[x, y, z]`$ | $`0 + 1 + 1 + 1`$ | **3** |

Over the four-hour clock, the parity module needs infinitely many corrections. Over the triangular matrices one correction always suffices, and over $`\mathbb{Q}[x, y, z]`$ three do.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Test only free modules | $`\mathrm{gldim}\, \mathbb{Z}/4 = 0`$ | $`\mathbb{Z}/2`$ has $`\mathrm{Ext}^n`$ with 2 elements for every n |
| Drop the $`+1`$ in $`R[x]`$ | $`\mathrm{gldim}\, \mathbb{Q}[x, y, z] = 0`$, not 3 | the Koszul complex gives $`\dim \mathrm{Tor}_3(k, k) = 1`$ |
| Call every simple module projective | $`\mathrm{pd}\, S_2 = 0`$ | $`\dim \mathrm{Hom}(S_2, P_2) = 0`$: no splitting, and $`\dim \mathrm{Ext}^1(S_2, P_1) = 1`$ |
| Use Krull dimension | 0 for $`\mathbb{Z}/4`$ | one prime ideal, $`\{0, 2\}`$, yet global dimension $`\infty`$ |

The code prints every row.

---

## Code, from first principles, and it actually runs

The code works exactly, with integers mod small numbers and fractions over $`\mathbb{Q}`$. It takes three independent roads: the resolutions written out; Ext and Tor computed from them, with every Hom space over T solved as an exact linear system; and brute force on finite cases. It builds the Koszul complexes of (2, x) and (x, y, z) with their signs, checks that consecutive maps compose to 0, and takes ranks with each generator set to its value in the field: Tor has dimensions 1, 2, 1 and 1, 3, 3, 1. Not computed: the exactness of the Koszul complex, proved in [Hilbert's syzygy theorem](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/06-hilbert-syzygy-theorem.md) and checked only for (2, x), and the ladder, which applies the $`+1`$ theorem and is only compared with the Tor lower bounds.

### Python

```python
# Global dimension -- the check behind the card.  Standard library only.
# Road 1: resolutions written out (Z/4, the triangular ring T, Z[x], the Weyl algebra).
# Road 2: Ext and Tor computed from them, Hom spaces solved as exact linear systems over Q, Koszul complexes by rank.
# Road 3: brute force on finite cases: Baer's test on Z/4, every left ideal of T over F_3, syzygies of (2, x).
from fractions import Fraction as Fr
from itertools import product, combinations

def show(xs): return "{" + ", ".join(str(x) for x in xs) + "}"

# Z/4: resolve Z/2 by multiplication by 2 again and again; over Z/6 the same idea stops at once
for n, m in ((4, 2), (6, 3)):
    ker = [a for a in range(n) if m * a % n == 0]
    im = sorted({m * a % n for a in range(n)})
    print(f"Z/{n}: kernel of times {m} =", show(ker), f" image of times {m} =", show(im))
    assert (ker == im) == (n == 4) and ker[1] * len(ker) == n   # Z/4: exact at every step, kernel Z/2 again
# every step is the same map: Hom(times 2, Z/2) sends phi(1) = h to phi(2) = 2h; tensor with Z/2 sends a to 2a
dstar = [2 * h % 2 for h in range(2)]
ext = sum(1 for v in dstar if v == 0) // len(set(dstar))
tor = sum(1 for a in range(2) if 2 * a % 2 == 0) // len({2 * a % 2 for a in range(2)})
print("Z/4: for every n >= 1, Ext^n(Z/2, Z/2) has", ext, "elements and Tor_n(Z/2, Z/2) has", tor)
assert ext == tor == 2
sections = [t for t in range(4) if 2 * t % 4 == 0 and t % 2 == 1]
print("Z/4: maps Z/2 -> Z/4 splitting Z/4 -> Z/2:", len(sections))
assert sections == []                             # Z/2 is not projective over Z/4
phis = [u for u in range(4) if 2 * u % 4 == 0]    # maps from the ideal {0, 2}: 2 -> u
ext_ok = [u for u in phis if any(2 * r % 4 == u for r in range(4))]
print("Z/4: Baer test, maps {0, 2} -> Z/4 that extend:", len(ext_ok), "of", len(phis))
assert len(ext_ok) == len(phis) == 2              # Z/4 is injective over itself
ideals = [{0}, {0, 2}, {0, 1, 2, 3}]
primes = [I for I in ideals if len(I) < 4 and all(a in I or b in I for a in range(4) for b in range(4) if a * b % 4 in I)]
print("Z/4: prime ideals:", len(primes), " Krull dimension 0, global dimension infinite")
assert primes == [{0, 2}]
def pd4(m, seen=()):                              # over Z/4: cover Z/m by Z/4, keep the kernel (a copy of Z/(4/m)), repeat
    if m == 4: return len(seen)                   # the cover is one-to-one: the resolution stops
    return "infinite" if m in seen else pd4(sum(1 for a in range(4) if a % m == 0), seen + (m,))   # a repeat cycles forever
print("Z/4: projective dimension by repeated covers: Z/4", pd4(4), " Z/2", pd4(2), f" so testing only free modules gives gldim Z/4 = {pd4(4)}")
assert pd4(4) == 0 and pd4(2) == "infinite"

# T = upper triangular 2 by 2 matrices over Q, left modules given by the actions of e11, e12, e22
P1 = [[[1]], [[0]], [[0]]]
P2 = [[[1, 0], [0, 0]], [[0, 1], [0, 0]], [[0, 0], [0, 1]]]
S2 = [[[0]], [[0]], [[1]]]
def nullspace(rows, n):
    rows = [[Fr(v) for v in r] for r in rows]; piv = []; r = 0
    for c in range(n):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]; rows[r] = [v / rows[r][c] for v in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0: rows[i] = [a - rows[i][c] * b for a, b in zip(rows[i], rows[r])]
        piv.append(c); r += 1
    basis = []
    for f in [c for c in range(n) if c not in piv]:
        v = [Fr(0)] * n; v[f] = Fr(1)
        for i, c in enumerate(piv): v[c] = -rows[i][f]
        basis.append(v)
    return basis
def rank(vs): return len(vs) - len(nullspace(list(map(list, zip(*vs))), len(vs))) if vs else 0
def hom(M, N):                                    # X (dim N by dim M) with N(t) X = X M(t)
    m, k = len(M[0]), len(N[0]); eqs = []
    for t in range(3):
        for i, j in product(range(k), range(m)):
            row = [Fr(0)] * (k * m)
            for l in range(k): row[l * m + j] += N[t][i][l]
            for l in range(m): row[i * m + l] -= M[t][l][j]
            eqs.append(row)
    return [[v[i * m:(i + 1) * m] for i in range(k)] for v in nullspace(eqs, k * m)]
def mul(A, B): return [[sum(A[i][l] * B[l][j] for l in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
mods = {"P1": P1, "P2": P2, "S2": S2}
for a in mods:
    print(f"T: dim Hom({a}, N) for N = P1, P2, S2:", " ".join(str(len(hom(mods[a], N))) for N in mods.values()))
iota, pi = hom(P1, P2)[0], hom(P2, S2)[0]
assert mul(pi, iota) == [[0]] and rank([sum(iota, [])]) + rank([sum(pi, [])]) == 2   # 0 -> P1 -> P2 -> S2 -> 0 exact
assert hom(S2, P2) == []                          # no section: S2 is not projective
ext1 = {b: len(hom(P1, N)) - rank([sum(mul(X, iota), []) for X in hom(P2, N)]) for b, N in mods.items()}
print("T: dim Ext^1(S2, N) for N = P1, P2, S2:", ext1["P1"], ext1["P2"], ext1["S2"])
assert (ext1["P1"], ext1["P2"], ext1["S2"]) == (1, 0, 0)

# T over F_p: every left ideal I, is it a summand of T, and is it projective?
left = lambda v: [(v[0], v[1], 0), (0, v[2], 0), (0, 0, v[2])]      # e11 v, e12 v, e22 v on (a, b, c) = [[a, b], [0, c]]
for p in (2, 3):
    vecs = list(product(range(p), repeat=3))
    def span(gs):                                 # all combinations of the vectors gs, mod p
        S = {(0, 0, 0)}
        for g in gs: S = {tuple((s[i] + c * g[i]) % p for i in range(3)) for s in S for c in range(p)}
        return frozenset(S)
    lideals = [I for I in {span(g) for k in range(4) for g in product(vecs, repeat=k)} if all(w in I for v in I for w in left(v))]
    summands = [I for I in lideals if any(len(I & J) == 1 and len(I) * len(J) == p ** 3 for J in lideals)]
    # M = U/W projective <=> e12 one-to-one on e22 M <=> e12 M and e22 M the same size, both computed by multiplying
    isproj = lambda U, W: len(span([left(v)[1] for v in U] + list(W))) == len(span([left(v)[2] for v in U] + list(W)))
    proj, quot = [I for I in lideals if isproj(I, [])], [I for I in lideals if isproj(vecs, I)]   # I itself, and T/I
    s2 = isproj([(0, 1, 0), (0, 0, 1)], [(0, 1, 0)])                 # S2 = P2 / (line of e12)
    print(f"T over F_{p}: left ideals", len(lideals), " summands", len(summands), " projective", len(proj), " T/I projective", len(quot), " S2 projective", "yes" if s2 else "no")
    assert len(proj) == len(lideals) == p + 5 and len(summands) == p + 3 and quot == summands and not s2    # hereditary, not semisimple

# Z[x]: syzygies of (2, x), coefficients -2..2 up to degree 2, all multiples h (-x, 2)
polys = list(product(range(-2, 3), repeat=3))
syz = [(f, g) for f in polys for g in polys if all(2 * f[i] + (g[i - 1] if i else 0) == 0 for i in range(3)) and g[2] == 0]
mults = [((0, -h0, -h1), (2 * h0, 2 * h1, 0)) for h0 in (-1, 0, 1) for h1 in (-1, 0, 1)]
assert sorted(syz) == sorted(mults)               # every relation is h (-x, 2): the Koszul complex is exact here
print("Z[x]: syzygies of (2, x) found:", len(syz), " all multiples of (-x, 2)")
# Koszul complex of n generators: basis e_S for subsets S, d(e_S) = sum over j in S of (-1)^(place of j in S) g_j e_(S - j)
def kd(n, i): return [(S[:t] + S[t + 1:], S, (-1) ** t, S[t]) for S in combinations(range(n), i) for t in range(i)]
kos = []
for label, n, vals in (("Z[x], Koszul complex of (2, x) tensored with F_2", 2, (2 % 2, 0)),
                       ("Q[x, y, z], Koszul complex of (x, y, z) tensored with k", 3, (0, 0, 0)), ("Q[x, y, z], the same at x = y = z = 1", 3, (1, 1, 1))):
    dd = {}                                       # d d on e_S, as a combination of g_j g_l e_U: every coefficient must cancel
    for i in range(2, n + 1):
        for T, S, a, j in kd(n, i):
            for U, T2, b, l in kd(n, i - 1):
                if T2 == T: dd[U, S, min(j, l), max(j, l)] = dd.get((U, S, min(j, l), max(j, l)), 0) + a * b
    sub = lambda i: list(combinations(range(n), i)) if i >= 0 else []
    mat = lambda i: [[sum(a * vals[j] for T, S2, a, j in kd(n, i) if (T, S2) == (U, S)) for U in sub(i - 1)] for S in sub(i)]
    rk = [rank(mat(i)) for i in range(n + 2)]     # each generator g_j replaced by its value in the field
    kos.append([len(sub(i)) - rk[i] - rk[i + 1] for i in range(n + 1)])
    print(f"{label}: maps compose to 0 {'yes' if not any(dd.values()) else 'no'}; map ranks {show(rk[1:n + 1])}; homology {show(kos[-1])}")
    assert not any(dd.values())
pascal = [[1]]                                    # binomials by Pascal's rule
for _ in range(3): pascal.append([a + b for a, b in zip([0] + pascal[-1], pascal[-1] + [0])])
assert kos[0] == pascal[2] and kos[1] == pascal[3] and kos[2] == [0] * 4
names = ["", "[x]", "[x, y]", "[x, y, z]"]      # gldim R[x] = gldim R + 1, from Q (a field: 0) and Z (a PID: 1): the theorem, not computed
ladder = {b + names[n]: g + n for b, g in (("Q", 0), ("Z", 1)) for n in range(4) if b == "Q" or n < 2}
print("gldim:", ", ".join(f"{r} {d}" for r, d in ladder.items()) + ", Z/4 infinite")
top = lambda h: max(i for i, r in enumerate(h) if r)   # last nonzero Tor_i(k, k): a lower bound for pd k
assert ladder["Z[x]"] == top(kos[0]) and ladder["Q[x, y, z]"] == top(kos[1])
print("forgetting the +1 gives Q[x, y, z] global dimension", ladder["Q"], "against Tor up to degree", top(kos[1]))

# Weyl algebra: A1 / A1 d is Q[x]; the words x^i d^j acting on 1
def act(i, j, p):                                 # x^i d^j on the polynomial p (coefficient list)
    for _ in range(j): p = [k * p[k] for k in range(1, len(p))] or [0]
    return [0] * i + p
dx3 = act(0, 1, act(3, 0, [1])); nf = [a + b for a, b in zip(act(3, 1, [1]) + [0] * 3, [0, 0, 3, 0])]
def poly(p): return " + ".join(f"{c}x^{k}" if k else str(c) for k, c in enumerate(p) if c) or "0"
print("Weyl: d x^3 on 1 =", poly(dx3), " (x^3 d + 3x^2) on 1 =", poly(nf))
assert poly(dx3) == poly(nf) == "3x^2"
killed = [(i, j) for i in range(4) for j in range(4) if not any(act(i, j, [1]))]
print("Weyl: words x^i d^j (i, j < 4) killing 1:", len(killed), "of 16, all with j >= 1")
assert all(j >= 1 for i, j in killed) and len(killed) == 12
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z/4: kernel of times 2 = {0, 2}  image of times 2 = {0, 2}
Z/6: kernel of times 3 = {0, 2, 4}  image of times 3 = {0, 3}
Z/4: for every n >= 1, Ext^n(Z/2, Z/2) has 2 elements and Tor_n(Z/2, Z/2) has 2
Z/4: maps Z/2 -> Z/4 splitting Z/4 -> Z/2: 0
Z/4: Baer test, maps {0, 2} -> Z/4 that extend: 2 of 2
Z/4: prime ideals: 1  Krull dimension 0, global dimension infinite
Z/4: projective dimension by repeated covers: Z/4 0  Z/2 infinite  so testing only free modules gives gldim Z/4 = 0
T: dim Hom(P1, N) for N = P1, P2, S2: 1 1 0
T: dim Hom(P2, N) for N = P1, P2, S2: 0 1 1
T: dim Hom(S2, N) for N = P1, P2, S2: 0 0 1
T: dim Ext^1(S2, N) for N = P1, P2, S2: 1 0 0
T over F_2: left ideals 7  summands 5  projective 7  T/I projective 5  S2 projective no
T over F_3: left ideals 8  summands 6  projective 8  T/I projective 6  S2 projective no
Z[x]: syzygies of (2, x) found: 9  all multiples of (-x, 2)
Z[x], Koszul complex of (2, x) tensored with F_2: maps compose to 0 yes; map ranks {0, 0}; homology {1, 2, 1}
Q[x, y, z], Koszul complex of (x, y, z) tensored with k: maps compose to 0 yes; map ranks {0, 0, 0}; homology {1, 3, 3, 1}
Q[x, y, z], the same at x = y = z = 1: maps compose to 0 yes; map ranks {1, 2, 1}; homology {0, 0, 0, 0}
gldim: Q 0, Q[x] 1, Q[x, y] 2, Q[x, y, z] 3, Z 1, Z[x] 2, Z/4 infinite
forgetting the +1 gives Q[x, y, z] global dimension 0 against Tor up to degree 3
Weyl: d x^3 on 1 = 3x^2  (x^3 d + 3x^2) on 1 = 3x^2
Weyl: words x^i d^j (i, j < 4) killing 1: 12 of 16, all with j >= 1
ALL CHECKS PASS
```

### Rust

```rust
// Global dimension -- the check behind the card.  Rust std only, no crates.
// Road 1: resolutions written out (Z/4, the triangular ring T, Z[x], the Weyl algebra).
// Road 2: Ext and Tor computed from them, Hom spaces solved as exact linear systems over Q, Koszul complexes by rank.
// Road 3: brute force on finite cases: Baer's test on Z/4, every left ideal of T over F_3, syzygies of (2, x).
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone, Copy, PartialEq, Debug)]
struct Q { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d).max(1); let s = if d < 0 { -1 } else { 1 }; Q { n: s * n / g, d: s * d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mulq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn divq(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap(), a.d.checked_mul(b.n).unwrap()) }
fn neg(a: Q) -> Q { Q { n: -a.n, d: a.d } }
const Z0: Q = Q { n: 0, d: 1 };
type Mat = Vec<Vec<Q>>;
type Module = Vec<Mat>;

fn nullspace(mut rows: Vec<Vec<Q>>, n: usize) -> Vec<Vec<Q>> {
    let mut piv = vec![]; let mut r = 0;
    for c in 0..n {
        let p = match (r..rows.len()).find(|&i| rows[i][c] != Z0) { Some(p) => p, None => continue };
        rows.swap(r, p); let lead = rows[r][c]; rows[r] = rows[r].iter().map(|&v| divq(v, lead)).collect();
        for i in 0..rows.len() {
            let f = rows[i][c];
            if i != r && f != Z0 { let rr = rows[r].clone(); for k in 0..n { rows[i][k] = add(rows[i][k], neg(mulq(f, rr[k]))); } }
        }
        piv.push(c); r += 1;
    }
    (0..n).filter(|c| !piv.contains(c)).map(|f| { let mut v = vec![Z0; n]; v[f] = q(1, 1); for (i, &c) in piv.iter().enumerate() { v[c] = neg(rows[i][f]); } v }).collect()
}
fn rank(vs: &Vec<Vec<Q>>) -> usize { if vs.is_empty() { 0 } else { vs.len() - nullspace((0..vs[0].len()).map(|i| vs.iter().map(|v| v[i]).collect()).collect(), vs.len()).len() } }
fn hom(m_: &Module, n_: &Module) -> Vec<Mat> { // X (dim N by dim M) with N(t) X = X M(t)
    let (m, k) = (m_[0].len(), n_[0].len()); let mut eqs = vec![];
    for t in 0..3 { for i in 0..k { for j in 0..m {
        let mut row = vec![Z0; k * m];
        for l in 0..k { row[l * m + j] = add(row[l * m + j], n_[t][i][l]); }
        for l in 0..m { row[i * m + l] = add(row[i * m + l], neg(m_[t][l][j])); }
        eqs.push(row);
    } } }
    nullspace(eqs, k * m).into_iter().map(|v| (0..k).map(|i| v[i * m..(i + 1) * m].to_vec()).collect()).collect()
}
fn mul(a: &Mat, b: &Mat) -> Mat { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).fold(Z0, |s, l| add(s, mulq(a[i][l], b[l][j])))).collect()).collect() }
fn flat(a: &Mat) -> Vec<Q> { a.iter().flatten().cloned().collect() }
fn md(rows: &[&[i128]]) -> Mat { rows.iter().map(|r| r.iter().map(|&v| q(v, 1)).collect()).collect() }
fn span(gens: &[[i64; 3]], p: i64) -> BTreeSet<[i64; 3]> { // all combinations of the vectors gens, mod p
    gens.iter().fold(BTreeSet::from([[0i64; 3]]), |s, g| s.iter().flat_map(|v| (0..p).map(move |c| [0, 1, 2].map(|i| (v[i] + c * g[i]) % p))).collect()) }
fn left(v: [i64; 3]) -> [[i64; 3]; 3] { [[v[0], v[1], 0], [0, v[2], 0], [0, 0, v[2]]] }
// M = U/W projective <=> e12 one-to-one on e22 M <=> e12 M and e22 M the same size, both computed by multiplying
fn isproj(u: &[[i64; 3]], w: &[[i64; 3]], p: i64) -> bool {
    let img = |t: usize| span(&u.iter().map(|&v| left(v)[t]).chain(w.iter().cloned()).collect::<Vec<_>>(), p).len(); img(1) == img(2) }
// Koszul complex of n generators: basis e_S for subsets S (bitmasks), d(e_S) = sum over j in S of (-1)^(place of j in S) g_j e_(S - j)
fn kd(n: u32, i: u32) -> Vec<(u32, u32, i128, usize)> { (0..1u32 << n).filter(|s| s.count_ones() == i).flat_map(|s| (0..n).filter(move |&j| s >> j & 1 == 1)
    .map(move |j| (s ^ 1 << j, s, if (s & ((1 << j) - 1)).count_ones() % 2 == 0 { 1 } else { -1 }, j as usize))).collect() }
fn act(i: usize, j: usize, mut p: Vec<i64>) -> Vec<i64> { // x^i d^j on the polynomial p (coefficient list)
    for _ in 0..j { p = (1..p.len()).map(|k| k as i64 * p[k]).collect(); if p.is_empty() { p = vec![0]; } }
    let mut out = vec![0; i]; out.extend(p); out
}
fn poly(p: &[i64]) -> String {
    let t: Vec<String> = p.iter().enumerate().filter(|(_, &c)| c != 0).map(|(k, c)| if k > 0 { format!("{}x^{}", c, k) } else { c.to_string() }).collect();
    if t.is_empty() { "0".to_string() } else { t.join(" + ") }
}
fn show(xs: &[usize]) -> String { format!("{{{}}}", xs.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ")) }

fn main() {
    // Z/4: resolve Z/2 by multiplication by 2 again and again; over Z/6 the same idea stops at once
    for (n, m) in [(4usize, 2usize), (6, 3)] {
        let ker: Vec<usize> = (0..n).filter(|a| m * a % n == 0).collect();
        let im: Vec<usize> = (0..n).map(|a| m * a % n).collect::<BTreeSet<_>>().into_iter().collect();
        println!("Z/{}: kernel of times {} = {}  image of times {} = {}", n, m, show(&ker), m, show(&im));
        assert!((ker == im) == (n == 4) && ker[1] * ker.len() == n);
    }
    // every step is the same map: Hom(times 2, Z/2) sends phi(1) = h to phi(2) = 2h; tensor with Z/2 sends a to 2a
    let dstar: Vec<usize> = (0..2).map(|h| 2 * h % 2).collect();
    let ext = dstar.iter().filter(|&&v| v == 0).count() / dstar.iter().collect::<BTreeSet<_>>().len();
    let tor = (0..2).filter(|a| 2 * a % 2 == 0).count() / (0..2).map(|a| 2 * a % 2).collect::<BTreeSet<_>>().len();
    println!("Z/4: for every n >= 1, Ext^n(Z/2, Z/2) has {} elements and Tor_n(Z/2, Z/2) has {}", ext, tor);
    assert!(ext == 2 && tor == 2);
    let sections: Vec<usize> = (0..4).filter(|t| 2 * t % 4 == 0 && t % 2 == 1).collect();
    println!("Z/4: maps Z/2 -> Z/4 splitting Z/4 -> Z/2: {}", sections.len());
    assert!(sections.is_empty());
    let phis: Vec<usize> = (0..4).filter(|u| 2 * u % 4 == 0).collect();
    let ext_ok = phis.iter().filter(|&&u| (0..4).any(|r| 2 * r % 4 == u)).count();
    println!("Z/4: Baer test, maps {{0, 2}} -> Z/4 that extend: {} of {}", ext_ok, phis.len());
    assert!(ext_ok == phis.len() && ext_ok == 2);
    let ideals: Vec<Vec<usize>> = vec![vec![0], vec![0, 2], vec![0, 1, 2, 3]];
    let primes: Vec<&Vec<usize>> = ideals.iter().filter(|i| i.len() < 4 && (0..4).all(|a| (0..4).all(|b|
        !i.contains(&(a * b % 4)) || i.contains(&a) || i.contains(&b)))).collect();
    println!("Z/4: prime ideals: {}  Krull dimension 0, global dimension infinite", primes.len());
    assert!(primes.len() == 1 && *primes[0] == vec![0, 2]);
    // over Z/4: cover Z/m by Z/4, keep the kernel (a copy of Z/(4/m)), repeat; stop when one-to-one, and a repeat cycles forever
    let pd4 = |mut m: usize| { let mut seen = vec![]; while m != 4 && !seen.contains(&m) { seen.push(m); m = (0..4).filter(|a| a % m == 0).count(); } if m == 4 { seen.len().to_string() } else { "infinite".to_string() } };
    println!("Z/4: projective dimension by repeated covers: Z/4 {}  Z/2 {}  so testing only free modules gives gldim Z/4 = {}", pd4(4), pd4(2), pd4(4));
    assert!(pd4(4) == "0" && pd4(2) == "infinite");

    // T = upper triangular 2 by 2 matrices over Q, left modules given by the actions of e11, e12, e22
    let p1: Module = vec![md(&[&[1]]), md(&[&[0]]), md(&[&[0]])];
    let p2: Module = vec![md(&[&[1, 0], &[0, 0]]), md(&[&[0, 1], &[0, 0]]), md(&[&[0, 0], &[0, 1]])];
    let s2: Module = vec![md(&[&[0]]), md(&[&[0]]), md(&[&[1]])];
    let mods = [("P1", &p1), ("P2", &p2), ("S2", &s2)];
    for (a, m) in mods.iter() {
        let d: Vec<String> = mods.iter().map(|(_, n)| hom(m, n).len().to_string()).collect();
        println!("T: dim Hom({}, N) for N = P1, P2, S2: {}", a, d.join(" "));
    }
    let (iota, pi) = (hom(&p1, &p2)[0].clone(), hom(&p2, &s2)[0].clone());
    assert!(mul(&pi, &iota) == md(&[&[0]]) && rank(&vec![flat(&iota)]) + rank(&vec![flat(&pi)]) == 2);
    assert!(hom(&s2, &p2).is_empty());
    let ext1: Vec<usize> = mods.iter().map(|(_, n)| hom(&p1, n).len() - rank(&hom(&p2, n).iter().map(|x| flat(&mul(x, &iota))).collect())).collect();
    println!("T: dim Ext^1(S2, N) for N = P1, P2, S2: {} {} {}", ext1[0], ext1[1], ext1[2]);
    assert!(ext1 == vec![1, 0, 0]);

    // T over F_p: every left ideal I, is it a summand of T, and is it projective?
    for p in [2i64, 3] {
        let vecs: Vec<[i64; 3]> = (0..p * p * p).map(|c| [c / (p * p), c / p % p, c % p]).collect(); // (a, b, c) = [[a, b], [0, c]]
        let mut spaces = BTreeSet::from([span(&[], p)]);
        for &a in &vecs { spaces.insert(span(&[a], p)); for &b in &vecs { spaces.insert(span(&[a, b], p)); for &c in &vecs { spaces.insert(span(&[a, b, c], p)); } } }
        let lideals: Vec<&BTreeSet<[i64; 3]>> = spaces.iter().filter(|i| i.iter().all(|&v| left(v).iter().all(|w| i.contains(w)))).collect();
        let summands: Vec<bool> = lideals.iter().map(|i| lideals.iter().any(|j| i.intersection(j).count() == 1 && (i.len() * j.len()) as i64 == p * p * p)).collect();
        let els = |i: &BTreeSet<[i64; 3]>| i.iter().cloned().collect::<Vec<_>>();
        let proj = lideals.iter().filter(|i| isproj(&els(i), &[], p)).count();
        let quot: Vec<bool> = lideals.iter().map(|i| isproj(&vecs, &els(i), p)).collect(); // T/I
        let s2 = isproj(&[[0, 1, 0], [0, 0, 1]], &[[0, 1, 0]], p); // S2 = P2 / (line of e12)
        let (ns, nq) = (summands.iter().filter(|&&b| b).count(), quot.iter().filter(|&&b| b).count());
        println!("T over F_{}: left ideals {}  summands {}  projective {}  T/I projective {}  S2 projective {}", p, lideals.len(), ns, proj, nq, if s2 { "yes" } else { "no" });
        assert!(proj == lideals.len() && lideals.len() as i64 == p + 5 && ns as i64 == p + 3 && quot == summands && !s2);
    }

    // Z[x]: syzygies of (2, x), coefficients -2..2 up to degree 2, all multiples h (-x, 2)
    let polys: Vec<[i64; 3]> = (0..125).map(|c| [c / 25 - 2, c / 5 % 5 - 2, c % 5 - 2]).collect();
    let mut syz: Vec<_> = polys.iter().flat_map(|&f| polys.iter().map(move |&g| (f, g))).filter(|(f, g)| (0..3).all(|i| 2 * f[i] + if i > 0 { g[i - 1] } else { 0 } == 0) && g[2] == 0).collect();
    let mut mults: Vec<_> = (-1..2).flat_map(|h0| (-1..2).map(move |h1| ([0, -h0, -h1], [2 * h0, 2 * h1, 0]))).collect();
    syz.sort(); mults.sort();
    assert!(syz == mults); // every relation is h (-x, 2): the Koszul complex is exact here
    println!("Z[x]: syzygies of (2, x) found: {}  all multiples of (-x, 2)", syz.len());
    let mut kos: Vec<Vec<usize>> = vec![];
    for (label, n, vals) in [("Z[x], Koszul complex of (2, x) tensored with F_2", 2u32, [2 % 2, 0, 0]),
                             ("Q[x, y, z], Koszul complex of (x, y, z) tensored with k", 3, [0, 0, 0]), ("Q[x, y, z], the same at x = y = z = 1", 3, [1, 1, 1])] {
        let mut dd: BTreeMap<(u32, u32, usize, usize), i128> = BTreeMap::new(); // d d on e_S, as a combination of g_j g_l e_U
        for i in 2..=n { for (t, s, a, j) in kd(n, i) { for (u, t2, b, l) in kd(n, i - 1) { if t2 == t { *dd.entry((u, s, j.min(l), j.max(l))).or_insert(0) += a * b; } } } }
        let sub = |i: i64| -> Vec<u32> { (0..1u32 << n).filter(|s| s.count_ones() as i64 == i).collect() };
        let mat = |i: i64| -> Vec<Vec<Q>> { sub(i).iter().map(|&s| sub(i - 1).iter().map(|&u|
            q(kd(n, i as u32).iter().filter(|e| (e.0, e.1) == (u, s)).map(|e| e.2 * vals[e.3]).sum(), 1)).collect()).collect() };
        let rk: Vec<usize> = (0..n as i64 + 2).map(|i| rank(&mat(i))).collect(); // each generator g_j replaced by its value in the field
        kos.push((0..=n as usize).map(|i| sub(i as i64).len() - rk[i] - rk[i + 1]).collect());
        println!("{}: maps compose to 0 {}; map ranks {}; homology {}", label, if dd.values().all(|&v| v == 0) { "yes" } else { "no" }, show(&rk[1..=n as usize]), show(&kos[kos.len() - 1]));
        assert!(dd.values().all(|&v| v == 0));
    }
    let mut pascal = vec![vec![1usize]]; // binomials by Pascal's rule
    for r in 0..3 { let p0 = pascal[r].clone(); pascal.push((0..=p0.len()).map(|i| if i == 0 || i == p0.len() { 1 } else { p0[i - 1] + p0[i] }).collect()); }
    assert!(kos[0] == pascal[2] && kos[1] == pascal[3] && kos[2] == vec![0; 4]);
    let names = ["", "[x]", "[x, y]", "[x, y, z]"]; // gldim R[x] = gldim R + 1, from Q (a field: 0) and Z (a PID: 1): the theorem, not computed
    let ladder: Vec<(String, usize)> = [("Q", 0), ("Z", 1)].iter().flat_map(|&(b, g)| (0..4).filter(move |&n| b == "Q" || n < 2).map(move |n| (format!("{}{}", b, names[n]), g + n))).collect();
    let get = |r: &str| ladder.iter().find(|(s, _)| s == r).unwrap().1;
    println!("gldim: {}, Z/4 infinite", ladder.iter().map(|(r, d)| format!("{} {}", r, d)).collect::<Vec<_>>().join(", "));
    let top = |h: &Vec<usize>| h.iter().rposition(|&r| r > 0).unwrap(); // last nonzero Tor_i(k, k): a lower bound for pd k
    assert!(get("Z[x]") == top(&kos[0]) && get("Q[x, y, z]") == top(&kos[1]));
    println!("forgetting the +1 gives Q[x, y, z] global dimension {} against Tor up to degree {}", get("Q"), top(&kos[1]));

    // Weyl algebra: A1 / A1 d is Q[x]; the words x^i d^j acting on 1
    let dx3 = act(0, 1, act(3, 0, vec![1]));
    let mut nf = act(3, 1, vec![1]); nf.resize(4, 0); nf[2] += 3;
    println!("Weyl: d x^3 on 1 = {}  (x^3 d + 3x^2) on 1 = {}", poly(&dx3), poly(&nf));
    assert!(poly(&dx3) == poly(&nf) && poly(&nf) == "3x^2");
    let killed: Vec<(usize, usize)> = (0..16).map(|c| (c / 4, c % 4)).filter(|&(i, j)| act(i, j, vec![1]).iter().all(|&c| c == 0)).collect();
    println!("Weyl: words x^i d^j (i, j < 4) killing 1: {} of 16, all with j >= 1", killed.len());
    assert!(killed.iter().all(|&(_, j)| j >= 1) && killed.len() == 12);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z/4: kernel of times 2 = {0, 2}  image of times 2 = {0, 2}
Z/6: kernel of times 3 = {0, 2, 4}  image of times 3 = {0, 3}
Z/4: for every n >= 1, Ext^n(Z/2, Z/2) has 2 elements and Tor_n(Z/2, Z/2) has 2
Z/4: maps Z/2 -> Z/4 splitting Z/4 -> Z/2: 0
Z/4: Baer test, maps {0, 2} -> Z/4 that extend: 2 of 2
Z/4: prime ideals: 1  Krull dimension 0, global dimension infinite
Z/4: projective dimension by repeated covers: Z/4 0  Z/2 infinite  so testing only free modules gives gldim Z/4 = 0
T: dim Hom(P1, N) for N = P1, P2, S2: 1 1 0
T: dim Hom(P2, N) for N = P1, P2, S2: 0 1 1
T: dim Hom(S2, N) for N = P1, P2, S2: 0 0 1
T: dim Ext^1(S2, N) for N = P1, P2, S2: 1 0 0
T over F_2: left ideals 7  summands 5  projective 7  T/I projective 5  S2 projective no
T over F_3: left ideals 8  summands 6  projective 8  T/I projective 6  S2 projective no
Z[x]: syzygies of (2, x) found: 9  all multiples of (-x, 2)
Z[x], Koszul complex of (2, x) tensored with F_2: maps compose to 0 yes; map ranks {0, 0}; homology {1, 2, 1}
Q[x, y, z], Koszul complex of (x, y, z) tensored with k: maps compose to 0 yes; map ranks {0, 0, 0}; homology {1, 3, 3, 1}
Q[x, y, z], the same at x = y = z = 1: maps compose to 0 yes; map ranks {1, 2, 1}; homology {0, 0, 0, 0}
gldim: Q 0, Q[x] 1, Q[x, y] 2, Q[x, y, z] 3, Z 1, Z[x] 2, Z/4 infinite
forgetting the +1 gives Q[x, y, z] global dimension 0 against Tor up to degree 3
Weyl: d x^3 on 1 = 3x^2  (x^3 d + 3x^2) on 1 = 3x^2
Weyl: words x^i d^j (i, j < 4) killing 1: 12 of 16, all with j >= 1
ALL CHECKS PASS
```

### Lean

Lean proves Auslander's theorem, the semisimple test and the $`+1`$ rule for every ring with 1, and checks the $`\mathbb{Z}/4`$ arithmetic.

- Take any ring R with 1. Then $`\mathrm{lgldim}\, R = \sup_I \mathrm{pd}\,(R/I)`$, over all left ideals I.
- Take the same R. Then $`\mathrm{lgldim}\, R = \sup_N \mathrm{id}\, N`$, over all left modules N.
- Take the same R. Then $`\mathrm{lgldim}\, R \le 0`$ exactly when R is semisimple.
- Take R[x], where the new letter x commutes with R. Then $`\mathrm{lgldim}\, R[x] = \mathrm{lgldim}\, R + 1`$, with $`\infty + 1 = \infty`$.
- Over $`\mathbb{Z}/4`$, "times 2" has kernel and image both $`\{0, 2\}`$, so the chain repeats.
- Over $`\mathbb{Z}/6`$, "times 3" has kernel $`\{0, 2, 4\}`$ but image $`\{0, 3\}`$.
- No map $`\mathbb{Z}/2 \to \mathbb{Z}/4`$ splits the reduction $`\mathbb{Z}/4 \to \mathbb{Z}/2`$.
- Both maps $`\{0, 2\} \to \mathbb{Z}/4`$ extend to $`\mathbb{Z}/4`$, as Baer's test asks.
- The ladder's sums hold: $`0 + 1 + 1 + 1 = 3`$ and $`1 + 1 = 2`$.

The ring T, Ext and Tor counts, Koszul complexes, syzygies of (2, x) and the Weyl algebra are left to Python and Rust.

```lean
-- Global dimension: the left global dimension of a ring is reached by the cyclic modules R/I and by injective dimension (Auslander), is at most 0 exactly for semisimple rings, and goes up by exactly one when a polynomial variable is added.
import Mathlib.Algebra.Category.ModuleCat.ProjectiveDimension
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.CategoryTheory.Abelian.Injective.Dimension
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Category.ModuleCat.Ext.Baer
import Mathlib.RingTheory.SimpleModule.InjectiveProjective
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs

open CategoryTheory

universe u

/-- The left global dimension of a ring `R`: the supremum of the projective dimensions of all
left `R`-modules (with values in `WithBot ℕ∞`, so it can be infinite). Mathlib has projective
dimension but no global dimension, so it is defined here from Mathlib's `projectiveDimension`. -/
noncomputable def leftGlobalDimension (R : Type u) [Ring R] : WithBot ℕ∞ :=
  ⨆ M : ModuleCat.{u} R, projectiveDimension M

section GDHelpers

open Polynomial

noncomputable section

namespace GDPoly

variable {R : Type u} [Ring R]

/-- `N[x]`: polynomials with coefficients in an `R`-module `N`. -/
def Pol (N : Type u) [AddCommGroup N] : Type u := ℕ →₀ N

variable (N : Type u) [AddCommGroup N] [Module R N]

instance : AddCommGroup (Pol N) := inferInstanceAs (AddCommGroup (ℕ →₀ N))
instance : Module R (Pol N) := inferInstanceAs (Module R (ℕ →₀ N))

/-- the shift `m x^k ↦ m x^(k+1)` -/
noncomputable def shift : AddMonoid.End (Pol N) :=
  (Finsupp.mapDomain.addMonoidHom Nat.succ : (ℕ →₀ N) →+ (ℕ →₀ N))

lemma shift_apply (f : Pol N) : shift N f = (Finsupp.mapDomain Nat.succ f : ℕ →₀ N) := rfl

lemma shift_commute (r : R) : Commute (Module.toAddMonoidEnd R (Pol N) r) (shift N) :=
  AddMonoidHom.ext fun f => by
    show r • shift N f = shift N (r • f)
    simp only [shift_apply]
    exact (Finsupp.mapDomain_smul r f).symm

noncomputable def polHom : R[X] →+* AddMonoid.End (Pol N) :=
  eval₂RingHom' (Module.toAddMonoidEnd R (Pol N)) (shift N) (shift_commute N)

noncomputable instance : Module R[X] (Pol N) := Module.compHom (Pol N) (polHom N)

lemma smul_def (p : R[X]) (f : Pol N) : p • f = polHom N p f := rfl

lemma C_smul (r : R) (f : Pol N) : (C r : R[X]) • f = r • f := by
  rw [smul_def, polHom, eval₂RingHom'_apply, eval₂_C]
  rfl

lemma X_smul (f : Pol N) : (X : R[X]) • f = shift N f := by
  rw [smul_def, polHom, eval₂RingHom'_apply, eval₂_X]

instance : IsScalarTower R R[X] (Pol N) where
  smul_assoc r p f := by
    rw [smul_eq_C_mul, mul_smul, C_smul]


instance : FunLike (Pol N) ℕ N := inferInstanceAs (FunLike (ℕ →₀ N) ℕ N)

variable {N}

/-- the monomial `m x^k` -/
def ps (k : ℕ) (m : N) : Pol N := Finsupp.single k m

@[ext] lemma pol_ext {f g : Pol N} (h : ∀ k, f k = g k) : f = g := Finsupp.ext h

lemma ps_apply (k : ℕ) (m : N) (j : ℕ) : ps k m j = if k = j then m else 0 :=
  Finsupp.single_apply

lemma ps_apply_same (k : ℕ) (m : N) : ps k m k = m := Finsupp.single_eq_same

lemma ps_apply_ne {k j : ℕ} (h : k ≠ j) (m : N) : ps k m j = 0 := Finsupp.single_eq_of_ne' h

lemma ps_add (k : ℕ) (m m' : N) : ps k (m + m') = ps k m + ps k m' := Finsupp.single_add k m m'

lemma ps_zero (k : ℕ) : ps k (0 : N) = 0 := Finsupp.single_zero k

lemma pol_add_apply (f g : Pol N) (k : ℕ) : (f + g) k = f k + g k := Finsupp.add_apply f g k
lemma pol_sub_apply (f g : Pol N) (k : ℕ) : (f - g) k = f k - g k := Finsupp.sub_apply f g k
lemma pol_zero_apply (k : ℕ) : (0 : Pol N) k = 0 := Finsupp.zero_apply
lemma pol_rsmul_apply (r : R) (f : Pol N) (k : ℕ) : (r • f) k = r • f k := Finsupp.smul_apply r f k

lemma pol_induction {P : Pol N → Prop} (f : Pol N) (h0 : P 0)
    (hadd : ∀ f g, P f → P g → P (f + g)) (hs : ∀ k m, P (ps k m)) : P f :=
  Finsupp.induction_linear f h0 hadd hs

lemma rsmul_ps (r : R) (k : ℕ) (m : N) : r • ps k m = ps k (r • m) := Finsupp.smul_single r k m

lemma X_smul_apply_zero (f : Pol N) : ((X : R[X]) • f) 0 = 0 := by
  rw [X_smul, shift_apply]
  exact Finsupp.mapDomain_of_notMem_range _ _ (by simp)

lemma X_smul_apply_succ (f : Pol N) (k : ℕ) : ((X : R[X]) • f) (k + 1) = f k := by
  rw [X_smul, shift_apply]
  exact Finsupp.mapDomain_apply_of_injective Nat.succ_injective f k

lemma X_smul_ps (k : ℕ) (m : N) : (X : R[X]) • ps k m = ps (k + 1) m := by
  rw [X_smul, shift_apply]
  exact Finsupp.mapDomain_single

lemma X_pow_smul_ps (k j : ℕ) (m : N) : (X ^ j : R[X]) • ps k m = ps (k + j) m := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', mul_smul, ih, X_smul_ps]; rfl

end GDPoly

section general

variable {R : Type u} [Ring R]

/-- An additive map commuting with constants and `X` is `R[X]`-linear. -/
def mkS {A B : Type u} [AddCommGroup A] [Module R[X] A] [AddCommGroup B] [Module R[X] B]
    (g : A →+ B) (hC : ∀ (r : R) a, g ((C r : R[X]) • a) = (C r : R[X]) • g a)
    (hX : ∀ a, g ((X : R[X]) • a) = (X : R[X]) • g a) : A →ₗ[R[X]] B where
  toFun := g
  map_add' := g.map_add
  map_smul' p a := by
    simp only [RingHom.id_apply]
    induction p using Polynomial.induction_on generalizing a with
    | C r => exact hC r a
    | add p q hp hq => rw [add_smul, add_smul, map_add, hp, hq]
    | monomial n r ih =>
      rw [pow_succ, ← mul_assoc, mul_smul, ih, hX, ← mul_smul]

lemma mkS_apply {A B : Type u} [AddCommGroup A] [Module R[X] A] [AddCommGroup B] [Module R[X] B]
    (g : A →+ B) hC hX (a : A) : mkS (R := R) g hC hX a = g a := rfl

lemma C_smul_eq {A : Type u} [AddCommGroup A] [Module R A] [Module R[X] A]
    [IsScalarTower R R[X] A] (r : R) (a : A) : (C r : R[X]) • a = r • a := by
  rw [← smul_one_smul R[X] r a, smul_eq_C_mul, mul_one]

/-- multiplication by `X`, which is central -/
def xmul (A : Type u) [AddCommGroup A] [Module R[X] A] : A →ₗ[R[X]] A where
  toFun a := (X : R[X]) • a
  map_add' := smul_add _
  map_smul' p a := by
    simp only [RingHom.id_apply, smul_smul, (commute_X p).eq]

lemma xmul_apply (A : Type u) [AddCommGroup A] [Module R[X] A] (a : A) :
    xmul (R := R) A a = (X : R[X]) • a := rfl

/-- multiplication by `X` as an `R`-linear map -/
def xmulR (A : Type u) [AddCommGroup A] [Module R A] [Module R[X] A]
    [IsScalarTower R R[X] A] : A →ₗ[R] A where
  toFun a := (X : R[X]) • a
  map_add' := smul_add _
  map_smul' r a := by
    simp only [RingHom.id_apply]
    rw [← C_smul_eq (R := R) r, ← C_smul_eq (R := R) r, smul_smul, smul_smul,
      (commute_X (C r)).eq]

end general

namespace GDPoly

variable {R : Type u} [Ring R]

/-- `N[x] → N'[x]` induced by an `R`-linear map -/
def mapS {N N' : Type u} [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N']
    (g : N →ₗ[R] N') : Pol N →ₗ[R[X]] Pol N' :=
  mkS (Finsupp.mapRange.addMonoidHom g.toAddMonoidHom : (ℕ →₀ N) →+ (ℕ →₀ N'))
    (fun r f => by
      rw [C_smul, C_smul]
      exact Finsupp.mapRange_smul' (hf := g.toAddMonoidHom.map_zero) r r f
        (fun m => g.map_smul r m))
    (fun f => by
      rw [X_smul, X_smul, shift_apply, shift_apply]
      exact (Finsupp.mapDomain_mapRange _ _ _ g.map_zero (fun _ _ => g.map_add _ _)).symm)

lemma mapS_apply {N N' : Type u} [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N']
    (g : N →ₗ[R] N') (f : Pol N) (k : ℕ) : mapS g f k = g (f k) :=
  Finsupp.mapRange_apply (hf := g.map_zero)

lemma mapS_ps {N N' : Type u} [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N']
    (g : N →ₗ[R] N') (k : ℕ) (m : N) : mapS g (ps k m) = ps k (g m) :=
  Finsupp.mapRange_single (hf := g.map_zero)

end GDPoly


namespace GDPoly

variable {R : Type u} [Ring R]

section eps

variable (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M] [IsScalarTower R R[X] M]

/-- `Σ m_k x^k ↦ Σ x^k m_k` -/
def epsAdd : Pol M →+ M :=
  (Finsupp.liftAddHom (fun k => AddMonoidHom.mk' (fun m : M => ((X : R[X]) ^ k) • m) (smul_add _)) :
    (ℕ →₀ M) →+ M)

omit [Module R M] [IsScalarTower R R[X] M] in
lemma epsAdd_ps (k : ℕ) (m : M) : epsAdd (R := R) M (ps k m) = ((X : R[X]) ^ k) • m :=
  Finsupp.liftAddHom_apply_single _ _ _

def eps : Pol M →ₗ[R[X]] M :=
  mkS (epsAdd M)
    (fun r f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
      rw [C_smul, rsmul_ps, epsAdd_ps (R := R), epsAdd_ps (R := R), ← C_smul_eq (R := R) r m, smul_smul, smul_smul,
        (commute_X_pow (C r) k).eq])
    (fun f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
      rw [X_smul_ps, epsAdd_ps (R := R), epsAdd_ps (R := R), pow_succ', mul_smul])

lemma eps_ps (k : ℕ) (m : M) : eps (R := R) M (ps k m) = ((X : R[X]) ^ k) • m := by
  rw [eps, mkS_apply]; exact epsAdd_ps (R := R) M k m

/-- `X ⊗ 1 - 1 ⊗ X` -/
def delta : Pol M →ₗ[R[X]] Pol M := xmul (R := R) (Pol M) - mapS (xmulR (R := R) M)

lemma delta_ps (k : ℕ) (m : M) :
    delta (R := R) M (ps k m) = ps (k + 1) m - ps k ((X : R[X]) • m) := by
  simp only [delta, LinearMap.sub_apply, xmul_apply, X_smul_ps, mapS_ps]
  rfl

lemma delta_apply_succ (f : Pol M) (k : ℕ) :
    delta (R := R) M f (k + 1) = f k - (X : R[X]) • f (k + 1) := by
  simp only [delta, LinearMap.sub_apply, xmul_apply, pol_sub_apply, X_smul_apply_succ, mapS_apply]
  rfl

lemma eps_surjective : Function.Surjective (eps (R := R) M) :=
  fun m => ⟨ps 0 m, by rw [eps_ps, pow_zero, one_smul]⟩

lemma eps_delta (f : Pol M) : eps (R := R) M (delta (R := R) M f) = 0 := by
  induction f using pol_induction with
  | h0 => rw [map_zero, map_zero]
  | hadd f g hf hg => rw [map_add, map_add, hf, hg, add_zero]
  | hs k m =>
  rw [delta_ps, map_sub, eps_ps, eps_ps, pow_succ, mul_smul, sub_self]

lemma sub_mem_range (f : Pol M) :
    f - ps 0 (eps (R := R) M f) ∈ LinearMap.range (delta (R := R) M) := by
  induction f using pol_induction with
  | h0 => rw [map_zero, ps_zero, sub_zero]; exact zero_mem _
  | hadd f g hf hg =>
    have : f + g - ps 0 (eps (R := R) M (f + g)) =
        (f - ps 0 (eps (R := R) M f)) + (g - ps 0 (eps (R := R) M g)) := by
      rw [map_add, ps_add]; abel
    rw [this]
    exact add_mem hf hg
  | hs k m =>
    induction k generalizing m with
    | zero => simp [eps_ps]
    | succ k ih =>
      have h := ih ((X : R[X]) • m)
      rw [eps_ps] at h ⊢
      have : ps (k + 1) m - ps 0 (((X : R[X]) ^ (k + 1)) • m) =
          delta (R := R) M (ps k m) + (ps k ((X : R[X]) • m) - ps 0 ((X : R[X]) ^ k • (X : R[X]) • m)) := by
        rw [delta_ps, pow_succ, mul_smul]; abel
      rw [this]
      exact add_mem (LinearMap.mem_range_self _ _) h

lemma delta_injective : Function.Injective (delta (R := R) M) := by
  rw [injective_iff_map_eq_zero]
  intro f hf
  by_contra hne
  have hsupp : (show ℕ →₀ M from f).support.Nonempty := by
    rw [Finsupp.support_nonempty_iff]; exact hne
  set d := (show ℕ →₀ M from f).support.max' hsupp with hd
  have hdmem : d ∈ (show ℕ →₀ M from f).support := Finset.max'_mem _ _
  have hd1 : f (d + 1) = 0 := by
    by_contra h1
    have : d + 1 ∈ (show ℕ →₀ M from f).support := Finsupp.mem_support_iff.2 h1
    have := Finset.le_max' _ _ this
    omega
  have := congrArg (fun g : Pol M => g (d + 1)) hf
  simp only [delta_apply_succ, hd1, smul_zero, sub_zero, pol_zero_apply] at this
  exact (Finsupp.mem_support_iff.1 hdmem) this

lemma exact_delta_eps : Function.Exact (delta (R := R) M) (eps (R := R) M) := by
  rw [LinearMap.exact_iff]
  apply le_antisymm
  · intro f hf
    rw [LinearMap.mem_ker] at hf
    have := sub_mem_range (R := R) M f
    rwa [hf, ps_zero, sub_zero] at this
  · rintro _ ⟨f, rfl⟩
    exact eps_delta (R := R) M f

end eps

lemma shortExact_of {T : Type u} [Ring T] {A B C : Type u} [AddCommGroup A] [Module T A]
    [AddCommGroup B] [Module T B] [AddCommGroup C] [Module T C] (f : A →ₗ[T] B) (g : B →ₗ[T] C)
    (hf : Function.Injective f) (hg : Function.Surjective g) (h : Function.Exact f g) :
    (ShortComplex.mk (ModuleCat.ofHom f) (ModuleCat.ofHom g)
      (by ext x; exact h.apply_apply_eq_zero x)).ShortExact where
  exact := (ShortComplex.ShortExact.moduleCat_exact_iff_function_exact _).2 h
  mono_f := (ModuleCat.mono_iff_injective _).2 hf
  epi_g := (ModuleCat.epi_iff_surjective _).2 hg


section proj

variable (N : Type u) [AddCommGroup N] [Module R N]

/-- the `R[X]`-linear map `(N →₀ R[X]) → N[x]`, `e_n ↦ n` -/
def pfin : (N →₀ R[X]) →ₗ[R[X]] Pol N := Finsupp.linearCombination R[X] (fun n => ps 0 n)

lemma C_smul_ps (r : R) (k : ℕ) (m : N) : (C r : R[X]) • ps k m = ps k (r • m) := by
  rw [C_smul, rsmul_ps]

lemma pfin_mapRange (v : N →₀ R) :
    pfin N (Finsupp.mapRange C (map_zero _) v) = ps 0 (Finsupp.linearCombination R id v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp [ps_zero]
  | add v w hv hw =>
    rw [Finsupp.mapRange_add (map_add _), map_add, hv, hw, map_add, ps_add]
  | single n r =>
    rw [Finsupp.mapRange_single, pfin, Finsupp.linearCombination_single,
      Finsupp.linearCombination_single, C_smul_ps]
    rfl

/-- additive part of `pinc` -/
def pincAdd (s : N →ₗ[R] (N →₀ R)) : Pol N →+ (N →₀ R[X]) :=
  (Finsupp.liftAddHom (fun k => AddMonoidHom.mk'
      (fun m : N => ((X : R[X]) ^ k) • Finsupp.mapRange C (map_zero _) (s m))
      (fun a b => by rw [map_add, Finsupp.mapRange_add (map_add _), smul_add])) :
      (ℕ →₀ N) →+ (N →₀ R[X]))

lemma pincAdd_ps (s : N →ₗ[R] (N →₀ R)) (k : ℕ) (m : N) :
    pincAdd N s (ps k m) = ((X : R[X]) ^ k) • Finsupp.mapRange C (map_zero _) (s m) :=
  Finsupp.liftAddHom_apply_single _ _ _

/-- the `R[X]`-linear map `N[x] → (N →₀ R[X])` built from a splitting `s` of `N` -/
def pinc (s : N →ₗ[R] (N →₀ R)) : Pol N →ₗ[R[X]] (N →₀ R[X]) :=
  mkS (pincAdd N s)
    (fun r f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
        rw [C_smul_ps, pincAdd_ps, pincAdd_ps, map_smul, smul_smul,
          ← (commute_X_pow (C r) k).eq, mul_smul]
        congr 1
        ext n
        simp [Finsupp.mapRange_apply])
    (fun f => by
      induction f using pol_induction with
      | h0 => rw [smul_zero, map_zero, smul_zero]
      | hadd f g hf hg => rw [smul_add, map_add, map_add, hf, hg, smul_add]
      | hs k m =>
        rw [X_smul_ps, pincAdd_ps, pincAdd_ps, pow_succ', mul_smul])

lemma pinc_ps (s : N →ₗ[R] (N →₀ R)) (k : ℕ) (m : N) :
    pinc N s (ps k m) = ((X : R[X]) ^ k) • Finsupp.mapRange C (map_zero _) (s m) := by
  rw [pinc, mkS_apply, pincAdd_ps]

lemma pol_projective [Module.Projective R N] : Module.Projective R[X] (Pol N) := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 (inferInstance : Module.Projective R N)
  refine Module.Projective.of_split (pinc N s) (pfin N) ?_
  refine LinearMap.ext fun f => ?_
  induction f using pol_induction with
  | h0 => simp
  | hadd f g hf hg =>
    simp only [LinearMap.comp_apply, LinearMap.id_apply, map_add] at hf hg ⊢; rw [hf, hg]
  | hs k m =>
    rw [LinearMap.comp_apply, pinc_ps, map_smul, pfin_mapRange, X_pow_smul_ps, zero_add,
      LinearMap.id_apply]
    have := LinearMap.congr_fun hs m
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at this
    rw [this]

end proj

/-- A projective `R[X]`-module killed by `X` is zero. -/
lemma subsingleton_of_projective_X {P : Type u} [AddCommGroup P] [Module R[X] P]
    [Module.Projective R[X] P] (h : ∀ p : P, (X : R[X]) • p = 0) : Subsingleton P := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 (inferInstance : Module.Projective R[X] P)
  refine ⟨fun a b => ?_⟩
  have key : ∀ p : P, p = 0 := by
    intro p
    have h1 : s p = 0 := by
      have h2 : (X : R[X]) • s p = 0 := by rw [← map_smul, h p, map_zero]
      refine Finsupp.ext fun i => ?_
      have := congrArg (fun v => v i) h2
      simp only [Finsupp.smul_apply, smul_eq_mul, Finsupp.coe_zero, Pi.zero_apply] at this
      rw [Finsupp.coe_zero, Pi.zero_apply]
      exact isRegular_X.left (show (X : R[X]) * (s p) i = X * 0 by rw [this, mul_zero])
    have := LinearMap.congr_fun hs p
    simp only [LinearMap.comp_apply, LinearMap.id_apply, h1, map_zero] at this
    exact this.symm
  rw [key a, key b]


lemma upper_zero (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M]
    [IsScalarTower R R[X] M] [Module.Projective R M] :
    HasProjectiveDimensionLT (ModuleCat.of R[X] M) 2 := by
  have hS := shortExact_of (delta (R := R) M) (eps (R := R) M) (delta_injective M)
    (eps_surjective M) (exact_delta_eps M)
  have : Module.Projective R[X] (Pol M) := pol_projective M
  have hP : Projective (ModuleCat.of R[X] (Pol M)) := (IsProjective.iff_projective (Pol M)).1 this
  exact hS.hasProjectiveDimensionLT_X₃ 1 inferInstance inferInstance

lemma upper (n : ℕ) : ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M]
    [IsScalarTower R R[X] M], HasProjectiveDimensionLT (ModuleCat.of R M) (n + 1) →
      HasProjectiveDimensionLT (ModuleCat.of R[X] M) (n + 2) := by
  induction n with
  | zero =>
    intro M _ _ _ _ h
    have : Projective (ModuleCat.of R M) := inferInstance
    have : Module.Projective R M := (IsProjective.iff_projective M).2 this
    exact upper_zero M
  | succ n ih =>
    intro M _ _ _ _ h
    let π : (M →₀ R) →ₗ[R] M := Finsupp.linearCombination R id
    let Φ : Pol (M →₀ R) →ₗ[R[X]] M := eps (R := R) M ∘ₗ mapS π
    have hΦ : Function.Surjective Φ := fun m => ⟨ps 0 (Finsupp.single m 1), by
      simp [Φ, π, mapS_ps, eps_ps]⟩
    have hS := LinearMap.shortExact_shortComplexKer hΦ
    have hR := shortExact_of ((LinearMap.ker Φ).subtype.restrictScalars R) (Φ.restrictScalars R)
      (LinearMap.ker Φ).injective_subtype hΦ (LinearMap.exact_subtype_ker_map Φ)
    have : Module.Projective R (Pol (M →₀ R)) :=
      inferInstanceAs (Module.Projective R (ℕ →₀ (M →₀ R)))
    have : Module.Projective R[X] (Pol (M →₀ R)) := pol_projective (M →₀ R)
    have hK : HasProjectiveDimensionLT (ModuleCat.of R (LinearMap.ker Φ)) (n + 1) :=
      (hR.hasProjectiveDimensionLT_X₃_iff n ((IsProjective.iff_projective _).1 inferInstance)).1 h
    have := ih (LinearMap.ker Φ) hK
    exact (hS.hasProjectiveDimensionLT_X₃_iff (n + 1)
      ((IsProjective.iff_projective _).1 inferInstance)).2 this


section zer

/-- an `R`-module viewed as an `R[X]`-module with `X` acting by zero -/
def Zer (N : Type u) : Type u := N

variable (N : Type u) [AddCommGroup N] [Module R N]

instance : AddCommGroup (Zer N) := inferInstanceAs (AddCommGroup N)
instance : Module R (Zer N) := inferInstanceAs (Module R N)
instance : Module R[X] (Zer N) := Module.compHom (Zer N) (constantCoeff : R[X] →+* R)

variable {N}

lemma zer_smul (p : R[X]) (n : Zer N) : p • n = (p.coeff 0) • n := rfl

instance : IsScalarTower R R[X] (Zer N) where
  smul_assoc r p n := by rw [zer_smul, zer_smul, coeff_smul, smul_eq_mul, mul_smul]

lemma zer_X_smul (n : Zer N) : (X : R[X]) • n = 0 := by rw [zer_smul, coeff_X_zero, zero_smul]

/-- the `R[X]`-linear map induced by an `R`-linear map -/
def zerMap {N' : Type u} [AddCommGroup N'] [Module R N'] (g : N →ₗ[R] N') :
    Zer N →ₗ[R[X]] Zer N' where
  toFun n := (g n : N')
  map_add' := g.map_add
  map_smul' p n := g.map_smul (p.coeff 0) n

end zer

lemma lower_zero (N : Type u) [AddCommGroup N] [Module R N]
    (h : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) 1) :
    HasProjectiveDimensionLT (ModuleCat.of R N) 0 := by
  have : Projective (ModuleCat.of R[X] (Zer N)) := inferInstance
  have : Module.Projective R[X] (Zer N) := (IsProjective.iff_projective _).2 this
  have hs : Subsingleton (Zer N) := subsingleton_of_projective_X (zer_X_smul (R := R))
  apply Limits.IsZero.hasProjectiveDimensionLT_zero
  rw [ModuleCat.isZero_iff_subsingleton]
  exact hs

lemma lower_step (d : ℕ) (ih : ∀ (N : Type u) [AddCommGroup N] [Module R N],
      HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) (d + 2) →
        HasProjectiveDimensionLT (ModuleCat.of R N) (d + 1))
    (N : Type u) [AddCommGroup N] [Module R N]
    (h : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) (d + 3)) :
    HasProjectiveDimensionLT (ModuleCat.of R N) (d + 2) := by
  let π : (N →₀ R) →ₗ[R] N := Finsupp.linearCombination R id
  have hπ : Function.Surjective π := fun n => ⟨Finsupp.single n 1, by simp [π]⟩
  have hR := LinearMap.shortExact_shortComplexKer hπ
  have hS := shortExact_of (zerMap (R := R) (N := LinearMap.ker π) (LinearMap.ker π).subtype) (zerMap π)
    (LinearMap.ker π).injective_subtype hπ (LinearMap.exact_subtype_ker_map π)
  have : Module.Projective R (Zer (N →₀ R)) := inferInstanceAs (Module.Projective R (N →₀ R))
  have hF : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer (N →₀ R))) 2 := upper_zero _
  have hF' : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer (N →₀ R))) (d + 2) :=
    hasProjectiveDimensionLT_of_ge _ 2 _ (by omega)
  have hK := hS.hasProjectiveDimensionLT_X₁ (d + 2) hF' h
  have hK' := ih (LinearMap.ker π) hK
  exact (hR.hasProjectiveDimensionLT_X₃_iff d ((IsProjective.iff_projective _).1 inferInstance)).2 hK'


section tail

variable {N : Type u} [AddCommGroup N] [Module R N]

/-- `Σ m_k x^k ↦ Σ m_(k+1) x^k` -/
def tail (f : Pol N) : Pol N :=
  Finsupp.comapDomain Nat.succ (show ℕ →₀ N from f) Nat.succ_injective.injOn

lemma tail_apply (f : Pol N) (k : ℕ) : tail f k = f (k + 1) :=
  Finsupp.comapDomain_apply _ _ _ _

lemma eq_ps_add_X_smul_tail (f : Pol N) : f = ps 0 (f 0) + (X : R[X]) • tail f := by
  refine pol_ext fun k => ?_
  rw [pol_add_apply]
  cases k with
  | zero => rw [X_smul_apply_zero, ps_apply_same, add_zero]
  | succ k => rw [X_smul_apply_succ, ps_apply_ne (by omega), zero_add, tail_apply]

end tail

/-- additive part of `f ↦ π (f 0)` -/
def psiAdd {F N : Type u} [AddCommGroup F] [AddCommGroup N] (π : F →+ N) : Pol F →+ Zer N where
  toFun f := (π (f 0) : N)
  map_zero' := by simp only [pol_zero_apply, map_zero]; rfl
  map_add' f g := by simp only [pol_add_apply, map_add]; rfl

lemma lower_one (N : Type u) [AddCommGroup N] [Module R N]
    (h : HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) 2) :
    HasProjectiveDimensionLT (ModuleCat.of R N) 1 := by
  let π : (N →₀ R) →ₗ[R] N := Finsupp.linearCombination R id
  have hπ : Function.Surjective π := fun n => ⟨Finsupp.single n 1, by simp [π]⟩
  let ψ : Pol (N →₀ R) →ₗ[R[X]] Zer N := mkS (psiAdd π.toAddMonoidHom)
    (fun r f => by
      show π ((C r • f) 0) = (C r : R[X]) • (show Zer N from π (f 0))
      rw [zer_smul, coeff_C_zero, C_smul, pol_rsmul_apply, map_smul]; rfl)
    (fun f => by
      show π (((X : R[X]) • f) 0) = (X : R[X]) • (show Zer N from π (f 0))
      rw [zer_X_smul, X_smul_apply_zero, map_zero]; rfl)
  have hψ_apply : ∀ f, (ψ f : N) = π (f 0) := fun f => rfl
  have hψ : Function.Surjective ψ := fun n => by
    obtain ⟨v, rfl⟩ := hπ n
    exact ⟨ps 0 v, by rw [hψ_apply, ps_apply_same]⟩
  set L := LinearMap.ker ψ with hL
  have hSL := LinearMap.shortExact_shortComplexKer hψ
  have : Module.Projective R[X] (Pol (N →₀ R)) := pol_projective (N →₀ R)
  have hP : Projective (ModuleCat.of R[X] (Pol (N →₀ R))) :=
    (IsProjective.iff_projective _).1 inferInstance
  have hL1 : HasProjectiveDimensionLT (ModuleCat.of R[X] L) 1 :=
    hSL.hasProjectiveDimensionLT_X₁ 1 inferInstance h
  have hLproj : Module.Projective R[X] L := (IsProjective.iff_projective _).2 inferInstance
  -- the surjection `K[x] × F[x] → L`, `(a, b) ↦ a + X b`
  set K := LinearMap.ker π with hK
  let Φ' : Pol K × Pol (N →₀ R) →ₗ[R[X]] Pol (N →₀ R) :=
    LinearMap.coprod (mapS K.subtype) (xmul (R := R) (Pol (N →₀ R)))
  have hΦ'_apply : ∀ x, Φ' x = mapS K.subtype x.1 + (X : R[X]) • x.2 := fun x => rfl
  have hrange : ∀ x, Φ' x ∈ L := fun x => by
    rw [hL, LinearMap.mem_ker, hΦ'_apply, map_add, map_smul, zer_X_smul, add_zero]
    show π ((mapS K.subtype x.1) 0) = 0
    rw [mapS_apply]
    exact (x.1 0).2
  let Φ : Pol K × Pol (N →₀ R) →ₗ[R[X]] L := Φ'.codRestrict L hrange
  have hΦ : Function.Surjective Φ := fun ℓ => by
    have h0 : (ℓ : Pol (N →₀ R)) 0 ∈ K := by
      have h' : ψ (ℓ : Pol (N →₀ R)) = 0 := LinearMap.mem_ker.1 ℓ.2
      exact LinearMap.mem_ker.2 ((hψ_apply _).symm.trans h')
    refine ⟨(ps 0 ⟨_, h0⟩, tail (ℓ : Pol (N →₀ R))), Subtype.ext ?_⟩
    rw [LinearMap.codRestrict_apply, hΦ'_apply, mapS_ps]
    exact (eq_ps_add_X_smul_tail (R := R) (ℓ : Pol (N →₀ R))).symm
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property Φ LinearMap.id hΦ
  have hσ' : ∀ ℓ, Φ (σ ℓ) = ℓ := fun ℓ => LinearMap.congr_fun hσ ℓ
  have memL : ∀ v : N →₀ R, (X : R[X]) • ps 0 v ∈ L := fun v => by
    rw [hL, LinearMap.mem_ker, map_smul, zer_X_smul]
  have xL : ∀ v w : N →₀ R, (⟨(X : R[X]) • ps 0 (v + w), memL _⟩ : L) =
      ⟨(X : R[X]) • ps 0 v, memL v⟩ + ⟨(X : R[X]) • ps 0 w, memL w⟩ :=
    fun v w => Subtype.ext (by simp only [ps_add, smul_add, Submodule.coe_add])
  have xLs : ∀ (r : R) (v : N →₀ R), (⟨(X : R[X]) • ps 0 (r • v), memL _⟩ : L) =
      (C r : R[X]) • ⟨(X : R[X]) • ps 0 v, memL v⟩ := fun r v => Subtype.ext (by
    show (X : R[X]) • ps 0 (r • v) = (C r : R[X]) • ((X : R[X]) • ps 0 v)
    rw [← C_smul_ps, smul_smul, smul_smul, (commute_X (C r)).eq])
  let τ : (N →₀ R) →ₗ[R] (N →₀ R) :=
    { toFun := fun v => (σ ⟨(X : R[X]) • ps 0 v, memL v⟩).2 0
      map_add' := fun v w => by
        simp only [xL, map_add, Prod.snd_add, pol_add_apply]
      map_smul' := fun r v => by
        simp only [xLs, map_smul, Prod.smul_snd, C_smul, pol_rsmul_apply, RingHom.id_apply] }
  have hτK : K ≤ LinearMap.ker τ := fun k hk => by
    rw [LinearMap.mem_ker]
    have hkL : ps 0 k ∈ L := by
      rw [hL, LinearMap.mem_ker]
      show π (ps 0 k 0) = 0
      rw [ps_apply_same]; exact hk
    have : (⟨(X : R[X]) • ps 0 k, memL k⟩ : L) = (X : R[X]) • ⟨ps 0 k, hkL⟩ := rfl
    show (σ ⟨(X : R[X]) • ps 0 k, memL k⟩).2 0 = 0
    rw [this, map_smul, Prod.smul_snd, X_smul_apply_zero]
  have hπτ : ∀ v, π (τ v) = π v := fun v => by
    have e := congrArg (fun ℓ : L => (ℓ : Pol (N →₀ R)) 1) (hσ' ⟨(X : R[X]) • ps 0 v, memL v⟩)
    simp only [Φ, LinearMap.codRestrict_apply, hΦ'_apply, pol_add_apply, mapS_apply,
      X_smul_apply_succ, ps_apply_same] at e
    have e' : (σ ⟨(X : R[X]) • ps 0 v, memL v⟩).2 0 =
        v - ((σ ⟨(X : R[X]) • ps 0 v, memL v⟩).1 1 : N →₀ R) := by
      rw [eq_sub_iff_add_eq, add_comm]; exact e
    show π ((σ ⟨(X : R[X]) • ps 0 v, memL v⟩).2 0) = π v
    rw [e', map_sub, ((σ ⟨(X : R[X]) • ps 0 v, memL v⟩).1 1).2, sub_zero]
  let e := π.quotKerEquivOfSurjective hπ
  let sec : N →ₗ[R] (N →₀ R) := (K.liftQ τ hτK) ∘ₗ e.symm.toLinearMap
  have hsec : π ∘ₗ sec = LinearMap.id := by
    refine LinearMap.ext fun n => ?_
    obtain ⟨v, rfl⟩ := hπ n
    have : e.symm (π v) = Submodule.Quotient.mk v := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    simp only [sec, LinearMap.comp_apply, LinearEquiv.coe_coe, this, Submodule.liftQ_apply,
      LinearMap.id_apply]
    exact hπτ v
  have : Module.Projective R N := Module.Projective.of_split sec π hsec
  have : Projective (ModuleCat.of R N) := (IsProjective.iff_projective N).1 this
  infer_instance


lemma lower (d : ℕ) : ∀ (N : Type u) [AddCommGroup N] [Module R N],
    HasProjectiveDimensionLT (ModuleCat.of R[X] (Zer N)) (d + 1) →
      HasProjectiveDimensionLT (ModuleCat.of R N) d := by
  induction d with
  | zero => intro N _ _ h; exact lower_zero N h
  | succ d ih =>
    cases d with
    | zero => intro N _ _ h; exact lower_one N h
    | succ d => intro N _ _ h; exact lower_step d ih N h

#print axioms shift_apply
#print axioms shift_commute
#print axioms smul_def
#print axioms C_smul
#print axioms X_smul
#print axioms ps_apply
#print axioms ps_apply_same
#print axioms ps_apply_ne
#print axioms ps_add
#print axioms ps_zero
#print axioms pol_add_apply
#print axioms pol_sub_apply
#print axioms pol_zero_apply
#print axioms pol_rsmul_apply
#print axioms pol_ext
#print axioms pol_induction
#print axioms rsmul_ps
#print axioms X_smul_apply_zero
#print axioms X_smul_apply_succ
#print axioms X_smul_ps
#print axioms X_pow_smul_ps
#print axioms mkS_apply
#print axioms C_smul_eq
#print axioms xmul_apply
#print axioms mapS_apply
#print axioms mapS_ps
#print axioms epsAdd_ps
#print axioms eps_ps
#print axioms delta_ps
#print axioms delta_apply_succ
#print axioms eps_surjective
#print axioms eps_delta
#print axioms sub_mem_range
#print axioms delta_injective
#print axioms exact_delta_eps
#print axioms shortExact_of
#print axioms C_smul_ps
#print axioms pfin_mapRange
#print axioms pincAdd_ps
#print axioms pinc_ps
#print axioms pol_projective
#print axioms subsingleton_of_projective_X
#print axioms upper_zero
#print axioms upper
#print axioms zer_smul
#print axioms zer_X_smul
#print axioms lower_zero
#print axioms lower_step
#print axioms tail_apply
#print axioms eq_ps_add_X_smul_tail
#print axioms lower_one
#print axioms lower

end GDPoly

end

end GDHelpers

lemma gd_iSup_le_iSup_of_lt {ι κ : Sort*} (a : ι → WithBot ℕ∞) (b : κ → WithBot ℕ∞)
    (h : ∀ n : ℕ, (∀ j, b j < n) → ∀ i, a i < n) : (⨆ i, a i) ≤ ⨆ j, b j := by
  generalize hB : (⨆ j, b j) = B
  induction B with
  | bot =>
    have hb : ∀ j, b j < (0 : ℕ) := fun j => by
      have : b j ≤ ⊥ := hB ▸ le_iSup b j
      rw [le_bot_iff] at this; rw [this]; exact WithBot.bot_lt_coe _
    refine iSup_le fun i => ?_
    have := h 0 hb i
    simpa [← WithBot.lt_coe_bot] using this
  | coe B =>
    induction B with
    | top => exact le_top
    | coe k =>
      have hb : ∀ j, b j < ((k + 1 : ℕ) : WithBot ℕ∞) := fun j => by
        have : b j ≤ ((k : ℕ∞) : WithBot ℕ∞) := hB ▸ le_iSup b j
        refine lt_of_le_of_lt this ?_
        exact_mod_cast (by exact_mod_cast Nat.lt_succ_self k : ((k : ℕ∞)) < ((k+1 : ℕ) : ℕ∞))
      refine iSup_le fun i => ?_
      have := h (k + 1) hb i
      exact (ENat.WithBot.lt_add_one_iff).1 (by simpa using this)

#print axioms gd_iSup_le_iSup_of_lt

lemma gd_iSup_le_iSup_add_one {ι κ : Sort*} (a : ι → WithBot ℕ∞) (b : κ → WithBot ℕ∞)
    (h0 : (∀ j, b j < (0 : ℕ)) → ∀ i, a i < (0 : ℕ))
    (h : ∀ n : ℕ, (∀ j, b j < n) → ∀ i, a i < (n + 1 : ℕ)) : (⨆ i, a i) ≤ (⨆ j, b j) + 1 := by
  generalize hB : (⨆ j, b j) = B
  induction B with
  | bot =>
    have hb : ∀ j, b j < (0 : ℕ) := fun j => by
      have : b j ≤ ⊥ := hB ▸ le_iSup b j
      rw [le_bot_iff] at this; rw [this]; exact WithBot.bot_lt_coe _
    refine (iSup_le fun i => ?_).trans bot_le
    have := h0 hb i
    simpa [← WithBot.lt_coe_bot] using this
  | coe B =>
    induction B with
    | top => simp
    | coe k =>
      have hb : ∀ j, b j < ((k + 1 : ℕ) : WithBot ℕ∞) := fun j => by
        have : b j ≤ ((k : ℕ∞) : WithBot ℕ∞) := hB ▸ le_iSup b j
        refine lt_of_le_of_lt this ?_
        exact_mod_cast (by exact_mod_cast Nat.lt_succ_self k : ((k : ℕ∞)) < ((k+1 : ℕ) : ℕ∞))
      refine iSup_le fun i => ?_
      have h' := h (k + 1) hb i
      rw [Nat.cast_succ] at h'
      have := ENat.WithBot.lt_add_one_iff.1 h'
      simpa using this

lemma gd_iSup_add_one_le_iSup {ι κ : Sort*} (a : ι → WithBot ℕ∞) (b : κ → WithBot ℕ∞)
    (h : ∀ n : ℕ, (∀ i, a i < (n + 1 : ℕ)) → ∀ j, b j < n) : (⨆ j, b j) + 1 ≤ ⨆ i, a i := by
  have hbot : (∀ j, b j < (0 : ℕ)) → (⨆ j, b j) + 1 ≤ ⨆ i, a i := fun hb => by
    have : (⨆ j, b j) = ⊥ := by
      rw [iSup_eq_bot]
      intro j
      simpa [← WithBot.lt_coe_bot] using hb j
    rw [this, WithBot.bot_add]
    exact bot_le
  generalize hA : (⨆ i, a i) = A
  induction A with
  | bot =>
    rw [← hA]
    apply hbot
    refine h 0 fun i => ?_
    have : a i ≤ ⊥ := hA ▸ le_iSup a i
    rw [le_bot_iff] at this; rw [this]; exact WithBot.bot_lt_coe _
  | coe A =>
    induction A with
    | top => exact le_top
    | coe k =>
      have ha : ∀ i, a i < ((k + 1 : ℕ) : WithBot ℕ∞) := fun i => by
        have : a i ≤ ((k : ℕ∞) : WithBot ℕ∞) := hA ▸ le_iSup a i
        refine lt_of_le_of_lt this ?_
        exact_mod_cast (by exact_mod_cast Nat.lt_succ_self k : ((k : ℕ∞)) < ((k+1 : ℕ) : ℕ∞))
      have hb := h k ha
      cases k with
      | zero => rw [← hA]; exact hbot hb
      | succ m =>
        have : (⨆ j, b j) ≤ (m : WithBot ℕ∞) :=
          iSup_le fun j => by
            have h' := hb j
            rw [Nat.cast_succ] at h'
            exact ENat.WithBot.lt_add_one_iff.1 h'
        have := (ENat.WithBot.add_le_add_one_right_iff (b := (m : WithBot ℕ∞))).2 this
        simpa using this

#print axioms gd_iSup_le_iSup_add_one
#print axioms gd_iSup_add_one_le_iSup

/-- Auslander's theorem: for any ring `R` with 1, the left global dimension (the supremum of
the projective dimensions of all left modules) equals the supremum of the projective dimensions
of the cyclic modules `R/I` over all left ideals `I`, and also equals the supremum of the
injective dimensions of all left modules. -/
theorem auslander_global_dimension_eq_iSup_cyclic (R : Type u) [Ring R] :
    leftGlobalDimension R =
        (⨆ I : Submodule R R, projectiveDimension (ModuleCat.of R (R ⧸ I))) ∧
      leftGlobalDimension R = (⨆ N : ModuleCat.{u} R, injectiveDimension N) := by
  have h1 : (⨆ I : Submodule R R, projectiveDimension (ModuleCat.of R (R ⧸ I))) ≤
      leftGlobalDimension R :=
    iSup_le fun I => le_iSup (fun M : ModuleCat.{u} R => projectiveDimension M) _
  have h2 : leftGlobalDimension R ≤ ⨆ N : ModuleCat.{u} R, injectiveDimension N := by
    refine gd_iSup_le_iSup_of_lt _ _ fun n hn M => ?_
    rw [projectiveDimension_lt_iff]
    refine HasProjectiveDimensionLT.mk fun i hi Y e => ?_
    have : HasInjectiveDimensionLT Y n := injectiveDimension_lt_iff.1 (hn Y)
    exact e.eq_zero_of_hasInjectiveDimensionLT n hi
  have h3 : (⨆ N : ModuleCat.{u} R, injectiveDimension N) ≤
      ⨆ I : Submodule R R, projectiveDimension (ModuleCat.of R (R ⧸ I)) := by
    refine gd_iSup_le_iSup_of_lt _ _ fun n hn N => ?_
    rw [injectiveDimension_lt_iff]
    refine ModuleCat.hasInjectiveDimensionLT_of_quotients N n fun I => ?_
    have h := projectiveDimension_lt_iff.1 (hn I)
    have : HasProjectiveDimensionLT (ModuleCat.of R (Shrink.{u} (R ⧸ I))) n :=
      hasProjectiveDimensionLT_of_iso (Shrink.linearEquiv R (R ⧸ I)).toModuleIso.symm n
    exact HasProjectiveDimensionLT.subsingleton _ n n le_rfl N
  exact ⟨le_antisymm (h2.trans h3) h1, le_antisymm h2 (h3.trans h1)⟩

/-- Global dimension 0 exactly for semisimple rings: every left module over `R` is projective
(global dimension at most 0, which is 0 for a nonzero ring) exactly when `R` is semisimple. -/
theorem global_dimension_le_zero_iff_isSemisimpleRing (R : Type u) [Ring R] :
    leftGlobalDimension R ≤ 0 ↔ IsSemisimpleRing R := by
  have key : leftGlobalDimension R ≤ 0 ↔ ∀ M : ModuleCat.{u} R, Projective M := by
    rw [leftGlobalDimension, iSup_le_iff]
    refine forall_congr' fun M => ?_
    rw [projective_iff_hasProjectiveDimensionLE_zero, ← projectiveDimension_le_iff]
    simp
  rw [key]
  constructor
  · intro h
    rw [IsSemisimpleRing, isSemisimpleModule_iff]
    refine ⟨fun I => ?_⟩
    have : Module.Projective R (R ⧸ I) := (IsProjective.iff_projective (R ⧸ I)).2 (h _)
    obtain ⟨s, hs⟩ := Module.projective_lifting_property I.mkQ LinearMap.id I.mkQ_surjective
    refine ⟨LinearMap.range s, ?_⟩
    constructor
    · rw [Submodule.disjoint_def]
      rintro x hx ⟨y, rfl⟩
      have : I.mkQ (s y) = y := LinearMap.congr_fun hs y
      rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero I).2 hx] at this
      rw [← this, map_zero]
    · rw [codisjoint_iff, eq_top_iff]
      intro x _
      have hx : x - s (I.mkQ x) ∈ I := by
        rw [← Submodule.Quotient.mk_eq_zero I, ← Submodule.mkQ_apply, map_sub]
        have : I.mkQ (s (I.mkQ x)) = I.mkQ x := LinearMap.congr_fun hs _
        rw [this, sub_self]
      have : x = (x - s (I.mkQ x)) + s (I.mkQ x) := by abel
      rw [this]
      exact Submodule.add_mem_sup hx (LinearMap.mem_range_self s _)
  · intro h M
    have := Module.projective_of_isSemisimpleRing R M
    exact (IsProjective.iff_projective M).1 this

/-- A polynomial variable adds exactly one: `gldim R[x] = gldim R + 1` for any ring `R`, where
the new letter `x` commutes with `R` (and `∞ + 1 = ∞`). -/
theorem global_dimension_polynomial (R : Type u) [Ring R] :
    leftGlobalDimension (Polynomial R) = leftGlobalDimension R + 1 := by
  apply le_antisymm
  · apply gd_iSup_le_iSup_add_one
    · intro hb M
      have h1 : HasProjectiveDimensionLT (ModuleCat.of R R) 0 :=
        projectiveDimension_lt_iff.1 (hb (ModuleCat.of R R))
      have : Subsingleton R := by
        have := (hasProjectiveDimensionLT_zero_iff_isZero _).1 h1
        rwa [ModuleCat.isZero_iff_subsingleton] at this
      have : Subsingleton (Polynomial R) := inferInstance
      have : Subsingleton M := Module.subsingleton (Polynomial R) M
      rw [projectiveDimension_lt_iff, hasProjectiveDimensionLT_zero_iff_isZero,
        ModuleCat.isZero_iff_subsingleton]
      exact this
    · intro n hb M
      letI : Module R M := Module.compHom M (Polynomial.C : R →+* (Polynomial R))
      haveI : IsScalarTower R (Polynomial R) M := ⟨fun r p m => by
        show (r • p) • m = (Polynomial.C r : Polynomial R) • (p • m)
        rw [Polynomial.smul_eq_C_mul, mul_smul]⟩
      have hR : HasProjectiveDimensionLT (ModuleCat.of R M) n :=
        projectiveDimension_lt_iff.1 (hb (ModuleCat.of R M))
      rw [projectiveDimension_lt_iff]
      cases n with
      | zero =>
        have : Subsingleton M := by
          have := (hasProjectiveDimensionLT_zero_iff_isZero _).1 hR
          rwa [ModuleCat.isZero_iff_subsingleton] at this
        have h0 : HasProjectiveDimensionLT M 0 := by
          rw [hasProjectiveDimensionLT_zero_iff_isZero, ModuleCat.isZero_iff_subsingleton]
          exact this
        exact hasProjectiveDimensionLT_of_ge _ 0 _ (by omega)
      | succ n => exact GDPoly.upper n M hR
  · apply gd_iSup_add_one_le_iSup
    intro n ha N
    rw [projectiveDimension_lt_iff]
    have := projectiveDimension_lt_iff.1 (ha (ModuleCat.of (Polynomial R) (GDPoly.Zer N)))
    exact GDPoly.lower n N this

-- Z/4: the kernel of "times 2" is {0, 2}, and it equals the image, so the resolution of Z/2 repeats forever
example : (Finset.univ.filter fun a : ZMod 4 => 2 * a = 0) = {0, 2} := by decide
example : (Finset.univ.filter fun a : ZMod 4 => 2 * a = 0) = Finset.univ.image fun a : ZMod 4 => 2 * a := by
  decide
-- Z/6: the kernel of "times 3" is {0, 2, 4} but the image is {0, 3}, so the chain does not repeat
example : (Finset.univ.filter fun a : ZMod 6 => 3 * a = 0) = {0, 2, 4} := by decide
example : (Finset.univ.image fun a : ZMod 6 => 3 * a) = {0, 3} := by decide
-- Z/4: no map Z/2 -> Z/4 splits the reduction Z/4 -> Z/2: 1 would go to t with 2t = 0 and t odd
example : ¬ ∃ t : ZMod 4, 2 * t = 0 ∧ t.val % 2 = 1 := by decide
-- Z/4: Baer's test, both maps {0, 2} -> Z/4 (2 ↦ u with 2u = 0) extend to Z/4 (u = 2r)
example : ∀ u : ZMod 4, 2 * u = 0 → ∃ r : ZMod 4, 2 * r = u := by decide
-- the ladder: gldim Q[x, y, z] = 0 + 1 + 1 + 1 and gldim Z[x] = 1 + 1
example : (0 + 1 + 1 + 1 : ℕ) = 3 ∧ (1 + 1 : ℕ) = 2 := by norm_num

#print axioms auslander_global_dimension_eq_iSup_cyclic
#print axioms global_dimension_le_zero_iff_isSemisimpleRing
#print axioms global_dimension_polynomial
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'GDPoly.shift_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.shift_commute' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.smul_def' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.C_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.X_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.ps_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.ps_apply_same' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.ps_apply_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.ps_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.ps_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_add_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_sub_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_zero_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_rsmul_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_ext' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_induction' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.rsmul_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.X_smul_apply_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.X_smul_apply_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.X_smul_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.X_pow_smul_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'mkS_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'C_smul_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'xmul_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.mapS_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.mapS_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.epsAdd_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.eps_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.delta_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.delta_apply_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.eps_surjective' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.eps_delta' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.sub_mem_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.delta_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.exact_delta_eps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.shortExact_of' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.C_smul_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pfin_mapRange' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pincAdd_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pinc_ps' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.pol_projective' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.subsingleton_of_projective_X' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.upper_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.zer_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.zer_X_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.lower_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.lower_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.tail_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.eq_ps_add_X_smul_tail' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.lower_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'GDPoly.lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'gd_iSup_le_iSup_of_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
'gd_iSup_le_iSup_add_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'gd_iSup_add_one_le_iSup' depends on axioms: [propext, Classical.choice, Quot.sound]
'auslander_global_dimension_eq_iSup_cyclic' depends on axioms: [propext, Classical.choice, Quot.sound]
'global_dimension_le_zero_iff_isSemisimpleRing' depends on axioms: [propext, Classical.choice, Quot.sound]
'global_dimension_polynomial' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: does $`\mathbb{Z}/2`$ repeat over $`\mathbb{Z}/6`$? The code's second line answers: "times 3" has kernel $`\{0, 2, 4\}`$ but image $`\{0, 3\}`$. $`\mathbb{Z}/6`$ is semisimple, global dimension 0.
> - Guess first: how many left ideals does T have over $`\mathbb{F}_2`$? The code prints 7: 5 summands, all 7 projective. Over $`\mathbb{F}_p`$ there are $`p + 5`$.
> - Guess first: set $`e_{12}`$ to zero in $`P_2`$. Then $`\dim \mathrm{Hom}(S_2, P_2) = 1`$, the sequence splits, and the no-section assert fails.
> - Guess first: is the origin special? Change `(1, 1, 1)` to `(1, 0, 0)`. Answer: homology {0, 0, 0, 0} still; one nonzero value makes the Koszul complex exact.

---

## The usual mistake

> [!warning]
> **One long resolution proves nothing; one short resolution proves an upper bound.** Projective dimension is a minimum. Pad $`0 \to \mathbb{Z} \xrightarrow{\times 2} \mathbb{Z} \to \mathbb{Z}/2 \to 0`$ with an extra copy of $`\mathbb{Z}`$ mapped to itself by 1 and it gets longer, but $`\mathrm{pd}\, \mathbb{Z}/2`$ stays 1. To show a dimension is large, exhibit a nonzero Ext, as $`\mathrm{Ext}^n_{\mathbb{Z}/4}(\mathbb{Z}/2, \mathbb{Z}/2)`$ with 2 elements at every n.
>
> - **Krull dimension is a different count.** Krull dimension is the longest chain of prime ideals. $`\mathbb{Z}/4`$ has one prime ideal and Krull dimension 0, like a field, yet infinite global dimension.
> - **Self-injective is not semisimple.** $`\mathbb{Z}/4`$ passes Baer's test, 2 maps out of 2 extend, so it is injective over itself. Its global dimension is still infinite.
> - **Assuming left equals right.** Small's triangular ring has 1 on one side and 2 on the other.
> - **Reading weak as global.** A von Neumann regular ring that is not semisimple has weak dimension 0 and global dimension at least 1.

---

## Where you meet it in real life

- **Smooth and singular points.** Serre's theorem (Weibel, section 4.4) says a point of a variety is smooth exactly when its local ring has finite global dimension ([Smooth and singular points](../02-Affine%20and%20Projective%20Varieties/08-smooth-and-singular-points.md)). At the cusp of $`y^2 = x^3`$ it is infinite.
- **Computer algebra.** Software that computes free resolutions over $`\mathbb{Q}[x_1, \dots, x_n]`$ is guaranteed to stop after n steps. Over $`\mathbb{Z}/4`$ or the cusp's ring it must be told where to stop.
- **Topology.** The universal coefficient theorem has only Hom and $`\mathrm{Ext}^1`$ terms because $`\mathrm{gldim}\, \mathbb{Z} = 1`$. Over a hereditary ring, every complex is isomorphic in the derived category to the sum of its shifted homology groups ([Derived categories](../10-Derived%20Functors%20and%20Derived%20Categories/09-derived-categories.md)).
- **Representations of algebras.** Over an algebraically closed field, a finite-dimensional hereditary algebra is, up to Morita equivalence, the path algebra of a quiver without cycles. T is the smallest: two dots, one arrow.
- **Differential equations.** A system of linear differential equations in one variable with polynomial coefficients is a module over the Weyl algebra, so it has a projective resolution of length at most 1. D-module theory starts here.

> **Say it back**
> The projective dimension of a module is the fewest correction steps its relations need. The global dimension of a ring is the worst case over all modules, and Auslander's theorem says the quotients R/I already reach it. It is 0 exactly for semisimple rings, 1 for hereditary rings such as $`\mathbb{Z}`$ and the triangular matrices, and it is unchanged by Morita equivalence. Each commuting polynomial variable adds exactly 1, so $`\mathbb{Z}[x]`$ has 2 and $`\mathbb{Q}[x, y, z]`$ has 3. Over $`\mathbb{Z}/4`$ the module $`\mathbb{Z}/2`$ repeats itself forever, so the global dimension is infinite.

---

## What this builds on

- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): the three kinds of module whose resolutions are measured here, and Baer's criterion.
- [Tor](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/04-free-resolutions-and-tor.md): free resolutions, and the Tor groups that measure flat dimension.
- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): the groups whose vanishing detects projective and injective dimension.
- [Hilbert's syzygy theorem](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/06-hilbert-syzygy-theorem.md): resolutions of length at most n over $`k[x_1, \dots, x_n]`$, which this card turns into $`\mathrm{gldim} = n`$.
- [Derived functors](../10-Derived%20Functors%20and%20Derived%20Categories/06-derived-functors-and-delta-functors.md): dimension shifting, the tool behind every step, and the first mention of infinite global dimension.
- [Semisimple rings and Artin-Wedderburn](../12-Noncommutative%20Rings/03-semisimple-rings-and-artin-wedderburn.md): the rings of global dimension 0.
- [Morita equivalence](../12-Noncommutative%20Rings/05-morita-equivalence.md): the equivalence of module categories that keeps global dimension.
- [Von Neumann regular rings](../12-Noncommutative%20Rings/17-von-neumann-regular-rings.md): the rings of weak dimension 0.
- [Ore extensions](01-ore-extensions-and-skew-polynomial-rings.md) and [The Weyl algebra](02-weyl-algebras-and-differential-operators.md): the twisted polynomial rings whose dimension is bounded here.

---

## Where this goes next

- [Hochschild cohomology](09-hochschild-cohomology.md): Ext over $`A \otimes A^{\mathrm{op}}`$, whose length bounds the global dimension of A.
- [Tilting in outline](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/06-tilting-modules-and-derived-equivalences-in-outline.md): modules of projective dimension at most 1 that change one algebra into another with the same derived category.
- [Quivers and path algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/01-quivers-and-path-algebras.md): the hereditary algebras, built from arrows, with T as the smallest example.

This card leaves open which rings of infinite global dimension still behave well, such as $`\mathbb{Z}/4`$, injective over itself, where the resolutions repeat with a period.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge Studies in Advanced Mathematics 38. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Chapter 4, Homological Dimension: the definitions, Auslander's theorem, $`\mathrm{gldim}\, R[x] = \mathrm{gldim}\, R + 1`$ by change of rings, and Serre's theorem on regular local rings.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30. American Mathematical Society, revised 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 7, Global dimension: Morita invariance, Ore extensions and filtered rings, and the Weyl algebra's value.
- Auslander, Maurice. "On the dimension of modules and algebras (III): Global dimension." *Nagoya Mathematical Journal* 9 (1955): 67–77. [doi:10.1017/S0027763000023291](https://doi.org/10.1017/S0027763000023291). The theorem that cyclic modules reach the global dimension.
- Small, Lance W. "Hereditary rings." *Proceedings of the National Academy of Sciences* 55 (1966): 25–27. [doi:10.1073/pnas.55.1.25](https://doi.org/10.1073/pnas.55.1.25). Rings hereditary on one side only.
- Lam, T. Y. *Lectures on Modules and Rings*. Graduate Texts in Mathematics 189. Springer, 1999. [doi:10.1007/978-1-4612-0525-8](https://doi.org/10.1007/978-1-4612-0525-8). Projective modules over Dedekind domains, hereditary rings and triangular matrix rings.
