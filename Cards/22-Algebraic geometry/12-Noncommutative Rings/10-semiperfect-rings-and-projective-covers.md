# Semiperfect rings and projective covers: rings in which idempotents lift modulo the Jacobson radical, so every finitely generated module has a smallest projective mapping onto it

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Semiperfect rings and projective covers

---

## General Overview

Take the upper triangular matrices `[[a, b], [0, c]]` with rational entries, written $`T = T_2(\mathbb{Q})`$. It is a ring of dimension 3 over $`\mathbb{Q}`$, and the order of multiplying matters. Its **Jacobson radical** $`J`$ (the elements that act as zero on every simple module, a module with no submodules except 0 and itself) is the corner `[[0, b], [0, 0]]` ([The Jacobson radical](07-jacobson-radical.md)). Here $`J^2 = 0`$.

Remove the radical and the quotient $`T/J`$ keeps only the diagonal $`(a, c)`$: it is $`\mathbb{Q} \times \mathbb{Q}`$, a semisimple ring (every module over it splits into simple pieces). Its **idempotents** (elements equal to their own square) $`(1, 0)`$ and $`(0, 1)`$ cut it into two pieces. Do those pieces survive the trip back up to $`T`$?

They do. The matrix units $`e_{11}`$ = `[[1, 0], [0, 0]]` and $`e_{22}`$ = `[[0, 0], [0, 1]]` are idempotents of $`T`$ that reduce to $`(1, 0)`$ and $`(0, 1)`$. They split $`T`$ into its two columns: $`Te_{11}`$ (dimension 1) and $`Te_{22}`$ (dimension 2). Each column is a projective module (a direct summand of a free module, here of $`T`$ itself) that cannot be split further.

The columns do a second job. The simple module $`S_2 = \mathbb{Q}`$, on which `[[a, b], [0, c]]` acts as multiplication by $`c`$, is reached from $`Te_{22}`$ by reading the bottom-right entry. That map wastes only one dimension, and the waste cannot be trimmed. So $`Te_{22}`$ is the **projective cover** of $`S_2`$: the smallest projective module that maps onto it.

Rings that work like this are called **semiperfect**. The whole numbers $`\mathbb{Z}`$ are not one: $`J(\mathbb{Z}) = 0`$ and $`\mathbb{Z}`$ is not semisimple. The p-adic integers $`\mathbb{Z}_p`$ (limits of whole numbers read modulo $`p`$, $`p^2`$, $`p^3`$, …; [The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md)) are one. They are local (the non-units, the multiples of $`p`$, form an ideal) and complete (a sequence that settles modulo every power of $`p`$ has a limit). The matrix ring $`M_3(\mathbb{Z}_p)`$ is not local: $`E_{11}`$ (a single 1 in the top-left corner) and $`1 - E_{11}`$ are non-units that add to 1. But it is complete, and modulo its radical $`M_3(p\mathbb{Z}_p)`$ it is $`M_3(\mathbb{F}_p)`$, matrices over arithmetic mod $`p`$, which is semisimple. So idempotents lift (Step 2) and it is semiperfect too. Step 6 shows it is **Morita equivalent** to $`\mathbb{Z}_p`$: the two rings have matching modules ([Morita equivalence](05-morita-equivalence.md)).

**A ring is semiperfect when it is semisimple modulo its Jacobson radical and the idempotents there lift to the ring; then the ring splits into indecomposable projectives $`Re_i`$ with local endomorphism rings, every finitely generated module has a projective cover built from them, and keeping one $`Re_i`$ of each kind gives the basic ring, Morita equivalent to the original.**

**What kind of fact this is:** semiperfect, projective cover and basic ring are definitions; idempotent lifting, the decomposition, the existence of covers and the Morita equivalence with the basic ring are theorems, proved on this card in Why it works. Bass's description of perfect rings is stated with a source.

### The picture: lift, split, cover

```mermaid
flowchart LR
    Q["T/J = Q x Q<br/>idempotents (1, 0) and (0, 1)"] -->|"lift modulo J"| E["e11 and e22 in T"]
    E -->|"split T = T e11 + T e22"| P1["T e11: first column<br/>dimension 1"]
    E --> P2["T e22: second column<br/>dimension 2"]
    P1 -->|"already simple"| S1["S1 = Q, acted on by a"]
    P2 -->|"read the entry c"| S2["S2 = Q, acted on by c"]
```

Every arrow on the right is a projective cover. The kernel of the bottom one is the line `[[0, b], [0, 0]]`, which sits inside $`J`$.

---

## The formula

Notation first, in words.

- $`R`$ is a ring with a 1, where $`ab`$ and $`ba`$ may differ. Modules are left modules ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)).
- $`J = J(R)`$ is the Jacobson radical: the elements that act as zero on every simple module (a module with no submodules except 0 and itself).
- An **idempotent** is an element $`e`$ with $`e^2 = e`$. Two idempotents are **orthogonal** when $`e_i e_j = 0`$.
- $`Re`$ is the left ideal of all multiples $`re`$. The **corner ring** $`eRe`$ is all products $`ere`$; its 1 is $`e`$.
- A ring is **local** when its non-units form an ideal ([Local rings and Krull-Schmidt](09-noncommutative-local-rings-and-krull-schmidt.md)).
- $`E_{ij}`$ is the matrix unit: 1 in row i, column j, 0 elsewhere. On this card $`e_{ii} = E_{ii}`$.

The first formula is the lifting step. Start from an element $`e`$ that is idempotent only modulo $`J`$, so its error $`e^2 - e`$ lies in $`J`$. Replace it by

```math
e' = 3e^2 - 2e^3, \qquad e'^2 - e' = (e^2 - e)^2\,(4e^2 - 4e - 3)
```

**Read it aloud:** the new element is three times the square minus twice the cube, and its error is the old error squared, times something.

Squaring the error is the whole point. If $`J^2 = 0`$, one step gives an exact idempotent. If some power of $`J`$ is 0, a few steps do. If $`R`$ is complete, the steps converge.

A ring $`R`$ is **semiperfect** when $`R/J`$ is semisimple and every idempotent of $`R/J`$ lifts to an idempotent of $`R`$. Then

```math
1 = e_1 + e_2 + \dots + e_n, \qquad R = Re_1 \oplus Re_2 \oplus \dots \oplus Re_n, \qquad e_i R e_i \text{ local}
```

**Read it aloud:** the 1 of the ring breaks into orthogonal idempotents, the ring breaks into the matching column modules, and each corner ring is local.

The modules $`Re_i`$ are the **principal indecomposable modules**. A **projective cover** of a module $`M`$ is a surjective map $`P \to M`$ from a projective $`P`$ whose kernel $`K`$ is **superfluous**: $`K + L = P`$ forces $`L = P`$. For a semiperfect ring:

```math
P(Re_i/Je_i) = Re_i, \qquad P(M) = P(M/JM) = Re_{i_1} \oplus \dots \oplus Re_{i_k} \text{ when } M/JM \cong S_{i_1} \oplus \dots \oplus S_{i_k}
```

**Read it aloud:** the cover of the simple module $`S_i = Re_i/Je_i`$ is its column, and the cover of any finitely generated module is the sum of the columns of the simple pieces of its top, $`M/JM`$.

Last, pick one $`e_i`$ from each isomorphism class of $`Re_i`$ and add them to get $`e`$. The **basic ring** is $`eRe`$, and

```math
R\text{-modules} \;\simeq\; eRe\text{-modules}, \qquad M \mapsto eM
```

**Read it aloud:** modules over the ring and modules over its basic ring match one for one, by multiplying each module by $`e`$ ([Morita equivalence](05-morita-equivalence.md)).

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`T`$ | a ring where the order of multiplying matters; the house example | $`T = T_2(\mathbb{Q})`$, dimension 3 | — |
| $`J`$ | the Jacobson radical | `[[0, b], [0, 0]]`, with $`J^2 = 0`$ | a larger nilpotent index: more lifting steps |
| $`R/J`$, $`D_i`$, $`n_i`$ | the top of the ring: a product of $`n_i`$ by $`n_i`$ matrix rings over division rings $`D_i`$ | $`\mathbb{Q} \times \mathbb{Q}`$, both $`n_i = 1`$ | larger $`n_i`$: more copies of one column |
| $`e`$, $`e'`$, $`u`$ | an approximate idempotent, its improved version, a unit that conjugates one lift to another | 3 and 9 in $`\mathbb{Z}/36`$ | — |
| $`e_i`$, $`E_{ij}`$ | orthogonal idempotents adding to 1; matrix units | $`e_{11} = E_{11}`$, $`e_{22} = E_{22}`$ | more of them: more pieces |
| $`Re_i`$, $`\phi`$ | a principal indecomposable module (a column), and a map of it to itself | dimensions 1 and 2 | — |
| $`e_iRe_i`$, $`eRe`$ | a corner ring; the basic ring | $`\mathbb{Q}`$ and $`\mathbb{Q}`$; the basic ring of $`T`$ is $`T`$ | — |
| $`S_i`$ | the simple module $`Re_i/Je_i`$ | $`S_1`$ (acted on by a), $`S_2`$ (by c) | — |
| $`M`$, $`M/JM`$, $`N`$ | a finitely generated module, its top, and an image inside it | $`M = S_2`$, its own top | — |
| $`P(M)`$, $`P`$ | the projective cover of $`M`$; a projective module | $`P(S_2) = Te_{22}`$ | — |
| $`K`$, $`L`$ | the kernel of a cover, which is superfluous; a test submodule | $`K = \mathbb{Q}E_{12}`$, dimension 1 | a bigger kernel is no longer superfluous |
| $`\mathbb{Z}_p`$, $`\mathbb{F}_p`$, $`\mathbb{Z}_{(6)}`$, $`x`$, $`r_1`$, $`r_2`$ | the p-adic integers; arithmetic mod p; fractions with denominators prime to 6; a matrix idempotent mod 5; the roots of $`t^2 - t - 5`$ | $`x`$ = `[[1, 1], [5, 0]]` in $`M_2(\mathbb{Z}_5)`$ | — |

### When it holds

- **$`R/J`$ semisimple.** Without it the top of a module need not split into simples. $`\mathbb{Z}`$ has $`J = 0`$, and $`\mathbb{Z}/2`$ has no projective cover over $`\mathbb{Z}`$. The obvious map $`\mathbb{Z} \to \mathbb{Z}/2`$ fails: its kernel $`2\mathbb{Z}`$ is not superfluous, since $`2\mathbb{Z} + 3\mathbb{Z} = \mathbb{Z}`$.
- **Idempotents lift.** Semisimple modulo $`J`$ is not enough. The fractions with denominators prime to 6, written $`\mathbb{Z}_{(6)}`$, have $`R/J = \mathbb{Z}/6`$, which is semisimple. But $`\mathbb{Z}_{(6)}`$ is a domain (no two nonzero elements multiply to 0), so its only idempotents are 0 and 1, and 3 mod 6 has no lift.
- **$`J`$ nilpotent, or $`R`$ complete.** These are the two easy reasons lifting works. A nil radical (every element nilpotent) is also enough; a radical that is neither, as in $`\mathbb{Z}_{(6)}`$, can fail.
- **Finitely generated modules.** A semiperfect ring guarantees covers only for these. Covers of every module need a **left perfect** ring, as Step 6 says.

---

## Why it works

### Step 0: modulo the radical the ring is easy, and the radical is small

Semisimple rings are products of matrix rings over division rings ([Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md)). The radical is small in a precise sense, Nakayama's lemma: if $`M`$ is finitely generated and $`JM = M`$, then $`M = 0`$ ([The Jacobson radical](07-jacobson-radical.md)).

So the plan is: split everything in $`R/J`$, then pull the splitting back to $`R`$, paying only an error that lives in $`J`$.

### Step 1: lifting one idempotent

Let $`e`$ reduce to an idempotent of $`R/J`$, so the error $`e^2 - e`$ lies in $`J`$. Every element in the step is a polynomial in $`e`$, so these elements commute, and ordinary algebra works.

Two facts make the step work:

- $`e' - e = -(e^2 - e)(2e - 1)`$ lies in $`J`$, so $`e'`$ still lifts the same idempotent.
- $`e'^2 - e' = (e^2 - e)^2(4e^2 - 4e - 3)`$ lies in $`J^2`$.

So the error moves from $`J`$ to $`J^2`$, then $`J^4`$, then $`J^8`$, and stops once that power of $`J`$ is 0. In $`\mathbb{Z}/36`$, $`J = 6\mathbb{Z}/36`$ and $`J^2 = 0`$. The element 3 is idempotent modulo 6, since $`9 - 3 = 6`$. One step gives $`3 \cdot 9 - 2 \cdot 27 = -27`$, which is 9 mod 36, and $`9^2 = 81 = 9`$ mod 36.

<details>
<summary>Detailed proof: the error identity</summary>

Write $`f(t) = 3t^2 - 2t^3`$. Then $`f(t) - t = -t(2t - 1)(t - 1) = -(t^2 - t)(2t - 1)`$.

For the error, expand $`f(t)^2 - f(t) = f(t)(f(t) - 1)`$. Note $`f(t) - 1 = -(t - 1)^2(2t + 1)`$ and $`f(t) = t^2(3 - 2t)`$. So

$`\displaystyle f(t)^2 - f(t) = -t^2(t-1)^2(3 - 2t)(2t + 1) = (t^2 - t)^2(4t^2 - 4t - 3).`$

Both sides are polynomials of degree 6, so agreement at 7 points proves the identity; the code checks 11. Substituting $`t = e`$ is allowed because only powers of the single element $`e`$ appear.

</details>

### Step 2: complete rings, and Hensel's lemma again

If $`J`$ is not nilpotent but $`R`$ is complete (a sequence that settles modulo $`J`$, $`J^2`$, $`J^4`$, … has a limit), the steps converge. This is Hensel's lemma for the polynomial $`t^2 - t`$ ([The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md)).

Take $`x`$ = `[[1, 1], [5, 0]]` in $`M_2(\mathbb{Z}_5)`$. Then $`x^2 - x = 5I`$, so $`x`$ is idempotent modulo 5. The errors after 0 to 4 steps are divisible by $`5^1, 5^2, 5^4, 5^8, 5^{16}`$. Modulo $`5^4 = 625`$ the limit is `[[71, 141], [80, 555]]`.

A second road gives the same matrix. The idempotent is $`(x - r_2 I)/(r_1 - r_2)`$, where $`r_1 \equiv 1`$ and $`r_2 = 1 - r_1`$ are the roots of $`t^2 - t - 5`$ in $`\mathbb{Z}_5`$. Those roots are $`(1 \pm \sqrt{21})/2`$, and 21 is not a rational square. So this limit is not a rational matrix: the iteration needs the completion. (Other lifts, such as `[[1, 1], [0, 0]]`, are rational.)

<details>
<summary>Lifting a whole set of orthogonal idempotents</summary>

Lift $`\bar e_1`$ to $`e_1`$. Then work in the corner ring $`(1 - e_1)R(1 - e_1)`$, whose radical is $`(1 - e_1)J(1 - e_1)`$ and whose quotient contains $`\bar e_2, \dots, \bar e_n`$. Lift $`\bar e_2`$ there; it is automatically orthogonal to $`e_1`$. Repeat. The last idempotent is 1 minus the sum of the others, so the lifted set again adds up to 1.

Two lifts of the same idempotent are conjugate: if $`e - f`$ lies in $`J`$, there is a unit $`u`$ with $`f = ueu^{-1}`$. In $`T`$, the lift `[[1, 5], [0, 0]]` of $`(1, 0)`$ equals $`ue_{11}u^{-1}`$ with $`u`$ = `[[1, -5], [0, 1]]`.

</details>

### Step 3: the ring splits into columns with local corners

Cut $`R/J`$ into simple left ideals, one per column of each matrix block, and lift the idempotents that do the cutting. That gives $`1 = e_1 + \dots + e_n`$, orthogonal, and so $`R = Re_1 \oplus \dots \oplus Re_n`$: write $`r = re_1 + \dots + re_n`$.

The endomorphisms of $`Re`$ are right multiplications by elements of $`eRe`$. A map $`\phi`$ is fixed by $`\phi(e)`$, and $`\phi(e) = \phi(e \cdot e) = e\phi(e)`$ lies in $`eR`$ and in $`Re`$, hence in $`eRe`$. So $`\mathrm{End}_R(Re)`$ is $`eRe`$ with the order of multiplication reversed, with maps written on the left, as here; [Morita equivalence](05-morita-equivalence.md) writes them on the right and gets $`eRe`$ itself.

Modulo $`J`$, the corner $`e_iRe_i`$ becomes a division ring, because $`\bar e_i`$ picks one simple piece. A ring whose quotient by its radical is a division ring is local. A module with a local endomorphism ring cannot split, since a splitting would give an idempotent other than 0 and 1. So each $`Re_i`$ is indecomposable. A column can have infinite length, as over $`\mathbb{Z}_p`$, so uniqueness comes from Krull-Schmidt-Azumaya ([Local rings and Krull-Schmidt](09-noncommutative-local-rings-and-krull-schmidt.md), Step 5): pieces with local endomorphism rings make the decomposition unique up to isomorphism and order.

In $`T`$: the corners $`e_{11}Te_{11}`$ and $`e_{22}Te_{22}`$ are both $`\mathbb{Q}`$. The cross corners say how the columns map: $`e_{11}Te_{22}`$ has dimension 1, so there is a nonzero map $`Te_{11} \to Te_{22}`$; $`e_{22}Te_{11} = 0`$, so there is none the other way.

### Step 4: each column covers one simple module

$`Re_i/Je_i`$ is simple, because modulo $`J`$ it is $`(R/J)\bar e_i`$, one simple piece. The kernel $`Je_i = J \cdot Re_i`$ is superfluous: if $`Je_i + L = Re_i`$, then the quotient $`Re_i/L`$ equals $`J`$ times itself, so it is 0 by Nakayama, and $`L = Re_i`$.

In $`T`$ this can be checked by hand. A submodule of $`Te_{22}`$ is a subspace of the span of $`E_{12}`$ and $`E_{22}`$ that is closed under multiplying on the left by $`T`$. Of the lines $`uE_{12} + wE_{22}`$, only the line of $`E_{12}`$ is closed: multiplying on the left by $`E_{12}`$ gives $`wE_{12}`$, which lies on the line only when $`w = 0`$. So the submodules are 0, $`K = \mathbb{Q}E_{12}`$ and $`Te_{22}`$, and $`K + L = Te_{22}`$ forces $`L = Te_{22}`$. Over $`\mathbb{F}_5`$ the code tries every vector: 6 lines, one closed, and submodules of sizes 1, 5 and 25.

### Step 5: covers of every finitely generated module

Let $`M`$ be finitely generated. Its top $`M/JM`$ is a module over the semisimple ring $`R/J`$, so it is a sum of simples $`S_{i_1} \oplus \dots \oplus S_{i_k}`$. Put $`P = Re_{i_1} \oplus \dots \oplus Re_{i_k}`$.

- **A map.** $`P`$ maps onto $`M/JM`$, and $`P`$ is projective, so that map lifts to a map $`P \to M`$ ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)).
- **Onto.** Its image $`N`$ satisfies $`N + JM = M`$, so $`M/N = J(M/N)`$ and Nakayama gives $`N = M`$.
- **Superfluous kernel.** The kernel lies in $`JP`$, because the map is an isomorphism on tops. Any submodule of $`JP`$ is superfluous, again by Nakayama.

Covers are unique: two covers of $`M`$ are isomorphic by a map that respects the maps onto $`M`$. Bass proved the converse too: a ring is semiperfect exactly when every finitely generated module has a projective cover.

### Step 6: the basic ring, and the perfect rings beyond

When $`R/J = M_{n_1}(D_1) \times \dots \times M_{n_k}(D_k)`$, each type of column appears $`n_i`$ times in $`R`$. Take one idempotent of each type and add them to get $`e`$. Then $`ReR = R`$. Each $`Re_i`$ is isomorphic to a column kept in $`e`$, so each $`e_i`$ lies in the two-sided ideal $`ReR`$, and so does their sum 1. An idempotent with $`ReR = R`$ is **full**, and a full idempotent makes $`R`$ and $`eRe`$ Morita equivalent through $`M \mapsto eM`$. Here $`eM`$ is $`\mathrm{Hom}_R(Re, M)`$, and $`Re`$ is a finitely generated projective generator because $`e`$ is full. In $`eRe`$ each simple module appears once in the top of the ring: $`eRe/J(eRe)`$ is $`D_1 \times \dots \times D_k`$.

Example: the block ring $`R`$ of matrices `[[*, *, *], [*, *, *], [0, 0, *]]`, dimension 7. Its radical is the two entries $`(1, 3)`$ and $`(2, 3)`$, and $`R/J = M_2(\mathbb{Q}) \times \mathbb{Q}`$, dimension 5. The columns $`Re_{11}`$, $`Re_{22}`$, $`Re_{33}`$ have dimensions 2, 2, 3, and the first two are isomorphic through right multiplication by $`E_{12}`$. Keep $`e = E_{11} + E_{33}`$: then $`eRe`$ has dimension 3, and deleting the middle row and column turns it into $`T`$. The simple modules of $`R`$ have dimensions 2 and 1; after $`M \mapsto eM`$ both have dimension 1.

The same move on $`M_3(\mathbb{Z}_p)`$ keeps $`e = E_{11}`$: $`RE_{11}R`$ is all of $`M_3`$, and $`E_{11}RE_{11} = \mathbb{Z}_p`$. So $`M_3(\mathbb{Z}_p)`$ is Morita equivalent to $`\mathbb{Z}_p`$.

Bass (1960) found which rings give covers of *every* module. For left modules the answer is the **left perfect** rings: $`R/J`$ semisimple and $`J`$ left T-nilpotent, meaning that for any sequence $`a_1, a_2, \dots`$ in $`J`$ some product $`a_1 a_2 \cdots a_k`$ is 0. Left artinian rings are left perfect. $`\mathbb{Z}_p`$ is semiperfect but not perfect: $`p \cdot p \cdots p`$ is never 0.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| radical of $`T`$ | entries acting as zero on $`S_1`$ and $`S_2`$: a = c = 0 | $`J = \mathbb{Q}E_{12}`$, $`J^2 = 0`$ |
| top of $`T`$ | $`3 - 1`$ | $`\dim T/J = 2`$: $`\mathbb{Q} \times \mathbb{Q}`$ |
| the columns | $`Te_{11}`$, $`Te_{22}`$ | dimensions 1 and 2, sum 3 |
| corners | $`e_{11}Te_{11}`$, $`e_{22}Te_{22}`$, $`e_{11}Te_{22}`$, $`e_{22}Te_{11}`$ | dimensions 1, 1, 1, 0 |
| submodules of $`Te_{22}`$ | $`E_{12}(uE_{12} + wE_{22}) = wE_{12}`$; over $`\mathbb{F}_5`$ all 6 lines tested | only $`(u, w) = (1, 0)`$ is closed |
| cover of $`S_2`$ | read c from $`Te_{22}`$ | **kernel dimension 1, superfluous** |
| lift in $`\mathbb{Z}/36`$ | $`3 \cdot 3^2 - 2 \cdot 3^3 = -27`$ | 9, and $`9 = 1`$ mod 4, $`9 = 0`$ mod 9 |
| lift in $`M_2(\mathbb{Z}_5)`$ | four steps from $`x`$ | error divisible by $`5^{16}`$; mod 625 `[[71, 141], [80, 555]]` |
| block ring | columns 2, 2, 3; keep $`E_{11} + E_{33}`$ | **basic ring of dimension 3, equal to $`T`$** |

The cover of $`S_2`$ wastes one dimension, the line $`\mathbb{Q}E_{12}`$, and that waste cannot be trimmed. The 7-dimensional block ring has the same modules as the 3-dimensional $`T`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| The free module $`T`$ used as the cover of $`S_2`$ | kernel of dimension 2; $`Te_{22}`$ + kernel = $`T`$ | the kernel contains $`Te_{11}`$, a summand, so it is not superfluous |
| Lifting 3 mod 6 in $`\mathbb{Z}_{(6)}`$ | 3, −27, 41553, with errors divisible by $`6^1, 6^2, 6^4`$ but never 0 | the limit lives in $`\mathbb{Z}_2 \times \mathbb{Z}_3`$, not in the domain $`\mathbb{Z}_{(6)}`$ |
| Basic ring built from $`E_{11}`$ alone | $`RE_{11}R`$ has dimension 6 of 7 | $`E_{11}`$ is not full: the 1-dimensional simple module $`Re_{33}/Je_{33}`$ is lost |
| A cover of $`\mathbb{Z}/2`$ over $`\mathbb{Z}`$ | $`3 \cdot 1 - 2 \cdot 1 = 1`$, so $`2\mathbb{Z} + 3\mathbb{Z} = \mathbb{Z}`$ | $`\mathbb{Z}`$ is not semiperfect: $`J = 0`$ and $`\mathbb{Z}`$ is not semisimple |

The code prints all four.

---

## Code, from first principles, and it actually runs

The script uses exact integers only, and every dimension is a rank found by integer row reduction. It reaches the answers by four independent roads. The lifting step in $`\mathbb{Z}/36`$ is checked against a brute search of all 36 residues. The 5-adic idempotent is found by iterating the step and, separately, from Hensel roots of $`t^2 - t - 5`$ found digit by digit. The cover's kernel is tested over $`\mathbb{F}_5`$ in place of $`\mathbb{Q}`$, against every submodule of $`Te_{22}`$ and every $`L`$ with $`K + L = Te_{22}`$. The basic ring and the Morita condition come from ranks of products.

### Python

```python
# Semiperfect rings and projective covers -- the check behind the card.  Nothing is
# imported.  A ring is a span of integer matrices over Q; a dimension is a rank found by
# exact integer row reduction.  Roads: the lifting step against a brute search and against
# Hensel roots; a cover's kernel tested against every submodule over F_5; the basic ring by ranks.
def mul(a, b, m=0):
    n = len(a)
    c = [[sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    return [[x % m for x in row] for row in c] if m else c

def unit(n, i, j):
    return [[int((r, c) == (i, j)) for c in range(n)] for r in range(n)]

def add(a, b, s=1):
    return [[x + s * y for x, y in zip(p, q)] for p, q in zip(a, b)]

def rank(vecs):                                    # fraction-free elimination over Q
    rows, r = [list(v) for v in vecs if any(v)], 0
    for c in range(len(rows[0]) if rows else 0):
        p = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                a, b = rows[r][c], rows[i][c]
                rows[i] = [a * x - b * y for x, y in zip(rows[i], rows[r])]
        r += 1
    return r

def dim(mats):
    return rank([[x for row in m for x in row] for m in mats])

def prods(*lists):                                 # every product a b (c ...) of basis elements
    out = lists[0]
    for L in lists[1:]:
        out = [mul(a, b) for a in out for b in L]
    return out

def step(e, m):                                    # the lifting step e -> 3e^2 - 2e^3
    e2 = mul(e, e, m)
    return [[x % m for x in row] for row in add([[3 * x for x in r] for r in e2],
            [[2 * x for x in r] for r in mul(e2, e, m)], -1)]

def v(x, p, cap):                                  # how many times p divides x (cap for 0)
    k = 0
    while x and x % p == 0 and k < cap:
        x, k = x // p, k + 1
    return cap if x == 0 else k

yn = lambda c: "yes" if c else "no"
E11, E12, E22 = unit(2, 0, 0), unit(2, 0, 1), unit(2, 1, 1)
T, J = [E11, E12, E22], [E12]
print("T = T_2(Q), basis E11, E12, E22; J = span E12")
print(f"J^2 = 0: {yn(all(dim([mul(a, b)]) == 0 for a in J for b in J))}; dim T/J = {dim(T) - dim(J)}")
cols = [dim(prods(T, [E11])), dim(prods(T, [E22]))]
corners = [dim(prods([a], T, [b])) for a, b in [(E11, E11), (E22, E22), (E11, E22), (E22, E11)]]
print(f"dim T e11 = {cols[0]}, dim T e22 = {cols[1]}, sum = {sum(cols)}")
print(f"dim e11 T e11, e22 T e22, e11 T e22, e22 T e11 = {corners}")
p = 5                                              # over F_5 in place of Q: every submodule of T e22 = {u E12 + w E22}
act = lambda t, u, w: tuple(row[1] for row in mul(t, [[0, u], [0, w]], p))
def sub(S):                                        # the submodule generated by vectors (u, w)
    S, grow = set(S) | {(0, 0)}, True
    while grow:
        new = S | {act(t, u, w) for t in T for u, w in S} | {((a + c) % p, (b + d) % p) for a, b in S for c, d in S}
        grow, S = len(new) > len(S), new
    return frozenset(S)
vecs = [(u, w) for u in range(p) for w in range(p)]
cyc = {sub([v]) for v in vecs}                     # a submodule has a basis of at most 2 vectors: sums of two cyclic ones
subs, K, whole = {sub(A | B) for A in cyc for B in cyc}, sub([(1, 0)]), frozenset(vecs)
lines = {frozenset(((c * u) % p, (c * w) % p) for c in range(p)) for u, w in vecs[1:]}
closed, Ls = sorted(min(L - {(0, 0)}) for L in lines if L in subs), [L for L in subs if sub(K | L) == whole]
print(f"over F_5: T e22 has {len(vecs)} vectors, {len(lines)} lines u E12 + w E22; closed under T: {closed}")
print(f"submodules of sizes {sorted(map(len, subs))}; K = span E12 has size {len(K)}; L with K + L = T e22: sizes {[len(L) for L in Ls]}")
print(f"cover T e22 -> S2 (read c): kernel K = span E12, dim {cols[1] - 1}; only L = T e22 gives K + L = T e22: {yn(Ls == [whole])}")
free_ker = [E11, E12]
print(f"free T -> S2: kernel dim {dim(free_ker)}; T e22 + kernel has dim {dim(free_ker + [E22])} with T e22 != T")
f = [[1, 5], [0, 0]]
print(f"lift [[1, 5], [0, 0]] of (1, 0) is idempotent: {yn(mul(f, f) == f)}")
conj = mul(mul([[1, -5], [0, 1]], E11), [[1, 5], [0, 1]])
print(f"u e11 u^-1 with u = [[1, -5], [0, 1]]: {conj}")
poly = lambda t: (3 * t * t - 2 * t ** 3) ** 2 - (3 * t * t - 2 * t ** 3)
ident = all(poly(t) == (t * t - t) ** 2 * (4 * t * t - 4 * t - 3) for t in range(-5, 6))
print(f"error identity checked at t = -5..5: {yn(ident)}")
z36 = step([[3]], 36)[0][0]
idem36 = [x for x in range(36) if x * x % 36 == x]
print(f"Z/36: step from 3 gives {z36}; idempotents {idem36}; those = 3 mod 6: {[x for x in idem36 if x % 6 == 3]}")
print(f"Z/36 = Z/4 x Z/9: 9 mod 4 = {z36 % 4}, 9 mod 9 = {z36 % 9}")
seq = [3]
for _ in range(2):
    seq.append(3 * seq[-1] ** 2 - 2 * seq[-1] ** 3)
print(f"Z_(6), step in the integers: {seq}; errors divisible by 6^{[v(e * e - e, 6, 99) for e in seq]}, never 0")
M, x, I2 = 5 ** 16, [[1, 1], [5, 0]], add(E11, E22)
errs, e = [], x
for _ in range(5):
    errs.append(min(v(c, 5, 16) for row in add(mul(e, e, M), e, -1) for c in row))
    e = step(e, M)
print(f"5-adic: x = {x}, x^2 - x = {add(mul(x, x), x, -1)}, so x, x^2, I span dim {dim([x, mul(x, x), I2])}; error divisible by 5^{errs} after 0..4 steps")
r = 1                                              # road two: lift a root of t^2 - t - 5, digit by digit
for k in range(1, 16):
    r = next(r + d * 5 ** k for d in range(5) if ((r + d * 5 ** k) ** 2 - (r + d * 5 ** k) - 5) % 5 ** (k + 1) == 0)
a, b, s, t2 = 2 * r - 1, M, 1, 0                   # extended Euclid for the inverse of r1 - r2
while b:
    q = a // b
    a, b, s, t2 = b, a - q * b, t2, s - q * t2
inv = s % M
hens = [[(c - (1 - r) * (i == j)) * inv % M for j, c in enumerate(row)] for i, row in enumerate(x)]
disc = 1 * 1 + 4 * 5                               # the discriminant of t^2 - t - 5
print(f"root r1 = 1 mod 5 of t^2 - t - 5, mod 5^16: {r}; roots (1 +- sqrt({disc}))/2, {disc} a square: {yn(any(k * k == disc for k in range(disc)))}")
print(f"idempotent mod 5^16, both roads: {e}; equal: {yn(e == hens)}")
print(f"the same idempotent mod 625: {[[c % 625 for c in row] for row in e]}; mod 5: {[[c % 5 for c in row] for row in e]}")
R = [unit(3, i, j) for i in range(2) for j in range(3)] + [unit(3, 2, 2)]
JR = [unit(3, 0, 2), unit(3, 1, 2)]
e1, e2, e3 = unit(3, 0, 0), unit(3, 1, 1), unit(3, 2, 2)
print(f"R = [[M_2(Q), Q^2], [0, Q]]: dim R = {dim(R)}, dim J = {dim(JR)}, J^2 = 0: {yn(dim(prods(JR, JR)) == 0)}, dim R/J = {dim(R) - dim(JR)}")
rc = [dim(prods(R, [g])) for g in (e1, e2, e3)]
print(f"dim R e11, R e22, R e33 = {rc}; right times E12 maps R e11 onto R e22: {yn(dim(prods(prods(R, [e1]), [unit(3, 0, 1)])) == rc[1])}")
eb = add(e1, e3)
eRe = prods([eb], R, [eb])
sq = lambda m: [[m[0][0], m[0][2]], [m[2][0], m[2][2]]]
hom = all(sq(mul(a, b)) == mul(sq(a), sq(b)) for a in eRe for b in eRe)
print(f"basic ring e R e, e = E11 + E33: dim {dim(eRe)}; deleting row and column 2 is a ring map onto T: {yn(hom and dim([sq(m) for m in eRe]) == 3)}")
full, part = dim(prods(R, [eb], R)), dim(prods(R, [e1], R))
print(f"R e R has dim {full} of {dim(R)}; R e11 R has dim {part}: E11 alone is not full")
simp = [rc[0], rc[2] - dim(prods(JR, [e3]))]
esimp = [dim(prods([eb], R, [e1])), dim(prods([eb], R, [e3])) - dim(prods([eb], JR, [e3]))]
print(f"simple modules: dims over R {simp}; after M -> eM, dims over eRe {esimp}")
M3 = [unit(3, i, j) for i in range(3) for j in range(3)]
m3f, m3c = dim(prods(M3, [e1], M3)), dim(prods([e1], M3, [e1]))
print(f"M_3: R e11 R has dim {m3f} of 9; e11 R e11 has dim {m3c}")
print(f"Z -> Z/2: 3*1 - 2*1 = {3 * 1 - 2 * 1}, so 2Z + 3Z = Z although 3Z != Z: kernel 2Z is not superfluous")
assert dim(T) == 3 and cols == [1, 2] and corners == [1, 1, 1, 0]
assert closed == [(1, 0)] and len(lines) == p + 1 and conj == f and dim(free_ker + [E22]) == 3
assert sorted(map(len, subs)) == [1, p, p * p] and Ls == [whole]           # K is the only proper submodule
assert z36 == 9 and [x for x in idem36 if x % 6 == 3] == [9]   # formula against brute search
assert all(c != 0 for c in [s * s - s for s in seq])
assert errs == [1, 2, 4, 8, 16] and e == hens                  # iteration against Hensel roots
assert dim([x, mul(x, x), I2]) == 2 and disc == 21 and not any(k * k == disc for k in range(disc)) and (m3f, m3c) == (9, 1)
assert ident and hom and dim([sq(m) for m in eRe]) == 3          # identity; e R e maps onto T
assert rc == [2, 2, 3] and full == 7 and part == 6 and simp == [2, 1] and esimp == [1, 1]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
T = T_2(Q), basis E11, E12, E22; J = span E12
J^2 = 0: yes; dim T/J = 2
dim T e11 = 1, dim T e22 = 2, sum = 3
dim e11 T e11, e22 T e22, e11 T e22, e22 T e11 = [1, 1, 1, 0]
over F_5: T e22 has 25 vectors, 6 lines u E12 + w E22; closed under T: [(1, 0)]
submodules of sizes [1, 5, 25]; K = span E12 has size 5; L with K + L = T e22: sizes [25]
cover T e22 -> S2 (read c): kernel K = span E12, dim 1; only L = T e22 gives K + L = T e22: yes
free T -> S2: kernel dim 2; T e22 + kernel has dim 3 with T e22 != T
lift [[1, 5], [0, 0]] of (1, 0) is idempotent: yes
u e11 u^-1 with u = [[1, -5], [0, 1]]: [[1, 5], [0, 0]]
error identity checked at t = -5..5: yes
Z/36: step from 3 gives 9; idempotents [0, 1, 9, 28]; those = 3 mod 6: [9]
Z/36 = Z/4 x Z/9: 9 mod 4 = 1, 9 mod 9 = 0
Z_(6), step in the integers: [3, -27, 41553]; errors divisible by 6^[1, 2, 4], never 0
5-adic: x = [[1, 1], [5, 0]], x^2 - x = [[5, 0], [0, 5]], so x, x^2, I span dim 2; error divisible by 5^[1, 2, 4, 8, 16] after 0..4 steps
root r1 = 1 mod 5 of t^2 - t - 5, mod 5^16: 18191728356; roots (1 +- sqrt(21))/2, 21 a square: no
idempotent mod 5^16, both roads: [[102591533196, 52595175766], [110387988205, 49996357430]]; equal: yes
the same idempotent mod 625: [[71, 141], [80, 555]]; mod 5: [[1, 1], [0, 0]]
R = [[M_2(Q), Q^2], [0, Q]]: dim R = 7, dim J = 2, J^2 = 0: yes, dim R/J = 5
dim R e11, R e22, R e33 = [2, 2, 3]; right times E12 maps R e11 onto R e22: yes
basic ring e R e, e = E11 + E33: dim 3; deleting row and column 2 is a ring map onto T: yes
R e R has dim 7 of 7; R e11 R has dim 6: E11 alone is not full
simple modules: dims over R [2, 1]; after M -> eM, dims over eRe [1, 1]
M_3: R e11 R has dim 9 of 9; e11 R e11 has dim 1
Z -> Z/2: 3*1 - 2*1 = 1, so 2Z + 3Z = Z although 3Z != Z: kernel 2Z is not superfluous
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Semiperfect rings and projective covers -- the same check as the Python, in Rust.  No
// crates.  A ring is a span of integer matrices over Q; a dimension is a rank found by
// exact integer row reduction.  Roads: the lifting step against a brute search and against
// Hensel roots; a cover's kernel tested against every submodule over F_5; the basic ring by ranks.
type Mat = Vec<Vec<i128>>;
use std::collections::BTreeSet;
type Sub = BTreeSet<(i128, i128)>; // a set of vectors (u, w) = u E12 + w E22
fn mul(a: &Mat, b: &Mat, m: i128) -> Mat {
    let n = a.len();
    (0..n).map(|i| (0..n).map(|j| {
        let s: i128 = (0..n).map(|k| a[i][k] * b[k][j]).sum();
        if m != 0 { s.rem_euclid(m) } else { s }
    }).collect()).collect()
}
fn unit(n: usize, i: usize, j: usize) -> Mat {
    (0..n).map(|r| (0..n).map(|c| if (r, c) == (i, j) { 1 } else { 0 }).collect()).collect()
}
fn add(a: &Mat, b: &Mat, s: i128) -> Mat {
    a.iter().zip(b).map(|(p, q)| p.iter().zip(q).map(|(x, y)| x + s * y).collect()).collect()
}
fn rank(vecs: Vec<Vec<i128>>) -> usize {          // fraction-free elimination over Q
    let mut rows: Vec<Vec<i128>> = vecs.into_iter().filter(|v| v.iter().any(|&x| x != 0)).collect();
    let mut r = 0;
    let width = if rows.is_empty() { 0 } else { rows[0].len() };
    for c in 0..width {
        let p = match (r..rows.len()).find(|&i| rows[i][c] != 0) { Some(p) => p, None => continue };
        rows.swap(r, p);
        for i in 0..rows.len() {
            if i != r && rows[i][c] != 0 {
                let (a, b) = (rows[r][c], rows[i][c]);
                rows[i] = rows[i].iter().zip(&rows[r]).map(|(x, y)| a * x - b * y).collect();
            }
        }
        r += 1;
    }
    r
}
fn dim(mats: &[Mat]) -> usize { rank(mats.iter().map(|m| m.concat()).collect()) }
fn prods(lists: &[&[Mat]]) -> Vec<Mat> {          // every product a b (c ...) of basis elements
    let mut out: Vec<Mat> = lists[0].to_vec();
    for l in &lists[1..] {
        out = out.iter().flat_map(|a| l.iter().map(move |b| mul(a, b, 0))).collect();
    }
    out
}
fn step(e: &Mat, m: i128) -> Mat {                 // the lifting step e -> 3e^2 - 2e^3
    let e2 = mul(e, e, m);
    let e3 = mul(&e2, e, m);
    e2.iter().zip(&e3).map(|(p, q)| p.iter().zip(q).map(|(x, y)| (3 * x - 2 * y).rem_euclid(m)).collect()).collect()
}
fn v(mut x: i128, p: i128, cap: i128) -> i128 {    // how many times p divides x (cap for 0)
    if x == 0 { return cap }
    let mut k = 0;
    while x % p == 0 && k < cap { x /= p; k += 1 }
    k
}
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn main() {
    let (e11, e12, e22) = (unit(2, 0, 0), unit(2, 0, 1), unit(2, 1, 1));
    let t = vec![e11.clone(), e12.clone(), e22.clone()];
    let j = vec![e12.clone()];
    println!("T = T_2(Q), basis E11, E12, E22; J = span E12");
    println!("J^2 = 0: {}; dim T/J = {}", yn(dim(&prods(&[&j, &j])) == 0), dim(&t) - dim(&j));
    let cols = vec![dim(&prods(&[&t, &[e11.clone()]])), dim(&prods(&[&t, &[e22.clone()]]))];
    let pairs = [(&e11, &e11), (&e22, &e22), (&e11, &e22), (&e22, &e11)];
    let corners: Vec<usize> = pairs.iter().map(|(a, b)| dim(&prods(&[&[(*a).clone()], &t, &[(*b).clone()]]))).collect();
    println!("dim T e11 = {}, dim T e22 = {}, sum = {}", cols[0], cols[1], cols[0] + cols[1]);
    println!("dim e11 T e11, e22 T e22, e11 T e22, e22 T e11 = {:?}", corners);
    let p: i128 = 5;                               // over F_5 in place of Q: every submodule of T e22 = {u E12 + w E22}
    let act = |g: &Mat, u: i128, w: i128| { let m = mul(g, &vec![vec![0, u], vec![0, w]], p); (m[0][1], m[1][1]) };
    let sub = |s0: &Sub| -> Sub {                  // the submodule generated by vectors (u, w)
        let mut s = s0.clone(); s.insert((0, 0));
        loop { let mut new = s.clone();
            for &(u, w) in &s { for g in &t { new.insert(act(g, u, w)); } for &(c, d) in &s { new.insert(((u + c) % p, (w + d) % p)); } }
            if new.len() == s.len() { return s } s = new;
        }
    };
    let vecs: Vec<(i128, i128)> = (0..p).flat_map(|u| (0..p).map(move |w| (u, w))).collect();
    let cyc: BTreeSet<Sub> = vecs.iter().map(|&v| sub(&[v].into())).collect(); // a basis of at most 2 vectors: sums of two cyclic ones
    let subs: BTreeSet<Sub> = cyc.iter().flat_map(|a| cyc.iter().map(|b| sub(&a.union(b).cloned().collect()))).collect();
    let (kk, whole): (Sub, Sub) = (sub(&[(1, 0)].into()), vecs.iter().cloned().collect());
    let lines: BTreeSet<Sub> = vecs[1..].iter().map(|&(u, w)| (0..p).map(|c| (c * u % p, c * w % p)).collect()).collect();
    let mut closed: Vec<(i128, i128)> = lines.iter().filter(|l| subs.contains(*l)).map(|l| *l.iter().filter(|&&v| v != (0, 0)).min().unwrap()).collect(); closed.sort();
    let ls: Vec<&Sub> = subs.iter().filter(|l| sub(&kk.union(l).cloned().collect()) == whole).collect();
    let mut sizes: Vec<usize> = subs.iter().map(|s| s.len()).collect(); sizes.sort();
    println!("over F_5: T e22 has {} vectors, {} lines u E12 + w E22; closed under T: {:?}", vecs.len(), lines.len(), closed);
    println!("submodules of sizes {:?}; K = span E12 has size {}; L with K + L = T e22: sizes {:?}", sizes, kk.len(), ls.iter().map(|l| l.len()).collect::<Vec<_>>());
    println!("cover T e22 -> S2 (read c): kernel K = span E12, dim {}; only L = T e22 gives K + L = T e22: {}", cols[1] - 1, yn(ls == vec![&whole]));
    let free_ker = vec![e11.clone(), e12.clone()];
    let fk2 = vec![e11.clone(), e12.clone(), e22.clone()];
    println!("free T -> S2: kernel dim {}; T e22 + kernel has dim {} with T e22 != T", dim(&free_ker), dim(&fk2));
    let f: Mat = vec![vec![1, 5], vec![0, 0]];
    println!("lift [[1, 5], [0, 0]] of (1, 0) is idempotent: {}", yn(mul(&f, &f, 0) == f));
    let conj = mul(&mul(&vec![vec![1, -5], vec![0, 1]], &e11, 0), &vec![vec![1, 5], vec![0, 1]], 0);
    println!("u e11 u^-1 with u = [[1, -5], [0, 1]]: {:?}", conj);
    let poly = |t: i128| { let g = 3 * t * t - 2 * t * t * t; g * g - g };
    let ident = (-5..6i128).all(|t| poly(t) == (t * t - t) * (t * t - t) * (4 * t * t - 4 * t - 3));
    println!("error identity checked at t = -5..5: {}", yn(ident));
    let z36 = step(&vec![vec![3]], 36)[0][0];
    let idem36: Vec<i128> = (0..36).filter(|x| x * x % 36 == *x).collect();
    let lift36: Vec<i128> = idem36.iter().copied().filter(|x| x % 6 == 3).collect();
    println!("Z/36: step from 3 gives {}; idempotents {:?}; those = 3 mod 6: {:?}", z36, idem36, lift36);
    println!("Z/36 = Z/4 x Z/9: 9 mod 4 = {}, 9 mod 9 = {}", z36 % 4, z36 % 9);
    let mut seq: Vec<i128> = vec![3];
    for _ in 0..2 { let s = *seq.last().unwrap(); seq.push(3 * s * s - 2 * s * s * s) }
    let sv: Vec<i128> = seq.iter().map(|&s| v(s * s - s, 6, 99)).collect();
    println!("Z_(6), step in the integers: {:?}; errors divisible by 6^{:?}, never 0", seq, sv);
    let big_m: i128 = 5i128.pow(16);
    let x: Mat = vec![vec![1, 1], vec![5, 0]];
    let (mut errs, mut e): (Vec<i128>, Mat) = (Vec::new(), x.clone());
    for _ in 0..5 {
        errs.push(add(&mul(&e, &e, big_m), &e, -1).concat().iter().map(|&c| v(c, 5, 16)).min().unwrap());
        e = step(&e, big_m);
    }
    let span3 = dim(&[x.clone(), mul(&x, &x, 0), add(&e11, &e22, 1)]);
    println!("5-adic: x = {:?}, x^2 - x = {:?}, so x, x^2, I span dim {}; error divisible by 5^{:?} after 0..4 steps", x, add(&mul(&x, &x, 0), &x, -1), span3, errs);
    let mut r: i128 = 1;                           // road two: lift a root of t^2 - t - 5, digit by digit
    for k in 1..16u32 {
        let pk = 5i128.pow(k);
        r = (0..5).map(|d| r + d * pk).find(|&c| (c * c - c - 5).rem_euclid(pk * 5) == 0).unwrap();
    }
    let (mut a, mut b, mut s, mut t2) = (2 * r - 1, big_m, 1i128, 0i128);   // extended Euclid for 1/(r1 - r2)
    while b != 0 { let q = a.div_euclid(b); (a, b, s, t2) = (b, a - q * b, t2, s - q * t2) }
    let inv = s.rem_euclid(big_m);
    let hens: Mat = (0..2).map(|i| (0..2).map(|jj| ((x[i][jj] - if i == jj { 1 - r } else { 0 }) * inv).rem_euclid(big_m)).collect()).collect();
    let disc: i128 = 1 * 1 + 4 * 5; let disc_sq = (0..disc).any(|k| k * k == disc); // the discriminant of t^2 - t - 5
    println!("root r1 = 1 mod 5 of t^2 - t - 5, mod 5^16: {}; roots (1 +- sqrt({}))/2, {} a square: {}", r, disc, disc, yn(disc_sq));
    println!("idempotent mod 5^16, both roads: {:?}; equal: {}", e, yn(e == hens));
    let red = |m: i128| -> Mat { e.iter().map(|row| row.iter().map(|c| c % m).collect()).collect() };
    println!("the same idempotent mod 625: {:?}; mod 5: {:?}", red(625), red(5));
    let mut rr: Vec<Mat> = Vec::new();
    for i in 0..2 { for jj in 0..3 { rr.push(unit(3, i, jj)) } }
    rr.push(unit(3, 2, 2));
    let jr = vec![unit(3, 0, 2), unit(3, 1, 2)];
    let (f1, f2, f3) = (unit(3, 0, 0), unit(3, 1, 1), unit(3, 2, 2));
    println!("R = [[M_2(Q), Q^2], [0, Q]]: dim R = {}, dim J = {}, J^2 = 0: {}, dim R/J = {}",
             dim(&rr), dim(&jr), yn(dim(&prods(&[&jr, &jr])) == 0), dim(&rr) - dim(&jr));
    let rc: Vec<usize> = [&f1, &f2, &f3].iter().map(|g| dim(&prods(&[&rr, &[(*g).clone()]]))).collect();
    let onto = dim(&prods(&[&prods(&[&rr, &[f1.clone()]]), &[unit(3, 0, 1)]])) == rc[1];
    println!("dim R e11, R e22, R e33 = {:?}; right times E12 maps R e11 onto R e22: {}", rc, yn(onto));
    let eb = add(&f1, &f3, 1);
    let ere = prods(&[&[eb.clone()], &rr, &[eb.clone()]]);
    let sq = |m: &Mat| -> Mat { vec![vec![m[0][0], m[0][2]], vec![m[2][0], m[2][2]]] };
    let hom = ere.iter().all(|a| ere.iter().all(|b| sq(&mul(a, b, 0)) == mul(&sq(a), &sq(b), 0)));
    let sqs: Vec<Mat> = ere.iter().map(|m| sq(m)).collect();
    println!("basic ring e R e, e = E11 + E33: dim {}; deleting row and column 2 is a ring map onto T: {}",
             dim(&ere), yn(hom && dim(&sqs) == 3));
    let (full, part) = (dim(&prods(&[&rr, &[eb.clone()], &rr])), dim(&prods(&[&rr, &[f1.clone()], &rr])));
    println!("R e R has dim {} of {}; R e11 R has dim {}: E11 alone is not full", full, dim(&rr), part);
    let simp = vec![rc[0], rc[2] - dim(&prods(&[&jr, &[f3.clone()]]))];
    let esimp = vec![dim(&prods(&[&[eb.clone()], &rr, &[f1.clone()]])),
                     dim(&prods(&[&[eb.clone()], &rr, &[f3.clone()]])) - dim(&prods(&[&[eb.clone()], &jr, &[f3.clone()]]))];
    println!("simple modules: dims over R {:?}; after M -> eM, dims over eRe {:?}", simp, esimp);
    let mut m3: Vec<Mat> = Vec::new();
    for i in 0..3 { for jj in 0..3 { m3.push(unit(3, i, jj)) } }
    let (m3f, m3c) = (dim(&prods(&[&m3, &[f1.clone()], &m3])), dim(&prods(&[&[f1.clone()], &m3, &[f1.clone()]])));
    println!("M_3: R e11 R has dim {} of 9; e11 R e11 has dim {}", m3f, m3c);
    println!("Z -> Z/2: 3*1 - 2*1 = {}, so 2Z + 3Z = Z although 3Z != Z: kernel 2Z is not superfluous", 3 * 1 - 2 * 1);
    assert!(dim(&t) == 3 && cols == vec![1, 2] && corners == vec![1, 1, 1, 0]);
    assert!(closed == vec![(1, 0)] && lines.len() as i128 == p + 1 && conj == f && dim(&fk2) == 3);
    assert!(sizes == vec![1, p as usize, (p * p) as usize] && ls == vec![&whole]); // K is the only proper submodule
    assert!(z36 == 9 && lift36 == vec![9]);                               // formula against brute search
    assert!(seq.iter().all(|&s| s * s - s != 0));
    assert!(errs == vec![1, 2, 4, 8, 16] && e == hens);                   // iteration against Hensel roots
    assert!(span3 == 2 && disc == 21 && !disc_sq && (m3f, m3c) == (9, 1));
    assert!(ident && hom && dim(&sqs) == 3);                              // identity; e R e maps onto T
    assert!(rc == vec![2, 2, 3] && full == 7 && part == 6 && simp == vec![2, 1] && esimp == vec![1, 1]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
T = T_2(Q), basis E11, E12, E22; J = span E12
J^2 = 0: yes; dim T/J = 2
dim T e11 = 1, dim T e22 = 2, sum = 3
dim e11 T e11, e22 T e22, e11 T e22, e22 T e11 = [1, 1, 1, 0]
over F_5: T e22 has 25 vectors, 6 lines u E12 + w E22; closed under T: [(1, 0)]
submodules of sizes [1, 5, 25]; K = span E12 has size 5; L with K + L = T e22: sizes [25]
cover T e22 -> S2 (read c): kernel K = span E12, dim 1; only L = T e22 gives K + L = T e22: yes
free T -> S2: kernel dim 2; T e22 + kernel has dim 3 with T e22 != T
lift [[1, 5], [0, 0]] of (1, 0) is idempotent: yes
u e11 u^-1 with u = [[1, -5], [0, 1]]: [[1, 5], [0, 0]]
error identity checked at t = -5..5: yes
Z/36: step from 3 gives 9; idempotents [0, 1, 9, 28]; those = 3 mod 6: [9]
Z/36 = Z/4 x Z/9: 9 mod 4 = 1, 9 mod 9 = 0
Z_(6), step in the integers: [3, -27, 41553]; errors divisible by 6^[1, 2, 4], never 0
5-adic: x = [[1, 1], [5, 0]], x^2 - x = [[5, 0], [0, 5]], so x, x^2, I span dim 2; error divisible by 5^[1, 2, 4, 8, 16] after 0..4 steps
root r1 = 1 mod 5 of t^2 - t - 5, mod 5^16: 18191728356; roots (1 +- sqrt(21))/2, 21 a square: no
idempotent mod 5^16, both roads: [[102591533196, 52595175766], [110387988205, 49996357430]]; equal: yes
the same idempotent mod 625: [[71, 141], [80, 555]]; mod 5: [[1, 1], [0, 0]]
R = [[M_2(Q), Q^2], [0, Q]]: dim R = 7, dim J = 2, J^2 = 0: yes, dim R/J = 5
dim R e11, R e22, R e33 = [2, 2, 3]; right times E12 maps R e11 onto R e22: yes
basic ring e R e, e = E11 + E33: dim 3; deleting row and column 2 is a ring map onto T: yes
R e R has dim 7 of 7; R e11 R has dim 6: E11 alone is not full
simple modules: dims over R [2, 1]; after M -> eM, dims over eRe [1, 1]
M_3: R e11 R has dim 9 of 9; e11 R e11 has dim 1
Z -> Z/2: 3*1 - 2*1 = 1, so 2Z + 3Z = Z although 3Z != Z: kernel 2Z is not superfluous
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three general facts for every ring with a 1, and checks the hand computations exactly.

- Suppose some power of $`J`$ is 0. Then every set of orthogonal idempotents of $`R/J`$ adding up to 1 lifts to such a set in $`R`$.
- Take any element $`e`$ of any ring, and put $`e' = 3e^2 - 2e^3`$. Then $`e' - e = -(e^2 - e)(2e - 1)`$. Its error is $`e'^2 - e' = (e^2 - e)^2(4e^2 - 4e - 3)`$.
- Suppose $`P`$ is a finitely generated module and $`K`$ is a submodule inside $`JP`$. Then $`K`$ is superfluous: $`K + L = P`$ forces $`L = P`$.
- The hand computations hold in $`\mathbb{Z}/36`$, $`\mathbb{Z}_{(6)}`$, $`T`$ and $`M_2(\mathbb{Z}_5)`$, and for the map from $`\mathbb{Z}`$ onto $`\mathbb{Z}/2`$.

The Python and Rust checks keep the columns, the cover of $`S_2`$, the search over $`\mathbb{F}_5`$ and the basic ring.

```lean
-- Semiperfect rings and projective covers: idempotents lift modulo a nilpotent Jacobson radical, the step 3e^2 - 2e^3 squares the error, and a submodule inside J times a finitely generated module is superfluous.
import Mathlib.RingTheory.Idempotents
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NoncommRing

open Matrix

/-- Idempotents lift modulo a nilpotent Jacobson radical: if the Jacobson radical `J` of a ring
`R` (with a 1, multiplication not assumed commutative) is nilpotent, then every complete set of
orthogonal idempotents `ē₁, …, ēₙ` of `R/J` (idempotents with `ēᵢ ēⱼ = 0` for `i ≠ j` adding up
to 1) is the image of a complete set of orthogonal idempotents `e₁, …, eₙ` of `R`, so
`1 = e₁ + ⋯ + eₙ` in `R`. -/
theorem complete_orthogonal_idempotents_lift_mod_nilpotent_jacobson
    {R : Type*} [Ring R] (hJ : IsNilpotent (Ring.jacobson R))
    {ι : Type*} [Fintype ι] {ebar : ι → R ⧸ Ring.jacobson R}
    (he : CompleteOrthogonalIdempotents ebar) :
    ∃ e : ι → R, CompleteOrthogonalIdempotents e ∧
      ∀ i, Ideal.Quotient.mk (Ring.jacobson R) (e i) = ebar i := by
  have hnil : ∀ x ∈ RingHom.ker (Ideal.Quotient.mk (Ring.jacobson R)), IsNilpotent x := by
    intro x hx
    rw [Ideal.mk_ker] at hx
    obtain ⟨n, hn⟩ := hJ
    refine ⟨n, ?_⟩
    have : x ^ n ∈ Ring.jacobson R ^ n := Ideal.pow_mem_pow hx n
    rw [hn] at this
    simpa using this
  obtain ⟨e, h₁, h₂⟩ := CompleteOrthogonalIdempotents.lift_of_isNilpotent_ker
    (Ideal.Quotient.mk (Ring.jacobson R)) hnil he
    (fun i => Ideal.Quotient.mk_surjective (ebar i))
  exact ⟨e, h₁, fun i => congr_fun h₂ i⟩

/-- The lifting step squares the error: for any element `e` of any ring, the new element
`e' = 3e² - 2e³` satisfies `e' - e = -(e² - e)(2e - 1)` and
`e'² - e' = (e² - e)² (4e² - 4e - 3)`. -/
theorem lifting_step_squares_error {R : Type*} [Ring R] (e : R) :
    (3 * e ^ 2 - 2 * e ^ 3) - e = -((e ^ 2 - e) * (2 * e - 1)) ∧
    (3 * e ^ 2 - 2 * e ^ 3) ^ 2 - (3 * e ^ 2 - 2 * e ^ 3) =
      (e ^ 2 - e) ^ 2 * (4 * e ^ 2 - 4 * e - 3) := by
  constructor <;> noncomm_ring

/-- Nakayama's lemma for covers: if `P` is a finitely generated module over a ring `R` with
Jacobson radical `J`, then every submodule `K` of `J P` is superfluous: `K + L = P` forces
`L = P`. -/
theorem superfluous_of_le_jacobson_smul {R P : Type*} [Ring R] [AddCommGroup P] [Module R P]
    [Module.Finite R P] {K : Submodule R P}
    (hK : K ≤ Ring.jacobson R • (⊤ : Submodule R P)) :
    ∀ L : Submodule R P, K ⊔ L = ⊤ → L = ⊤ := by
  intro L hKL
  by_contra hL
  obtain ⟨L', hL', hLL'⟩ := (eq_top_or_exists_le_coatom L).resolve_left hL
  have hKJ : K ≤ Module.jacobson R P := hK.trans (Ring.jacobson_smul_top_le R P)
  have hK' : K ≤ L' := hKJ.trans (sInf_le hL')
  exact hL'.1 (top_le_iff.mp (hKL ▸ sup_le hK' hLL'))

/-! The card's whole-number worked examples. -/

-- In Z/36 (where J = 6Z/36 and J^2 = 0), one step from 3 gives 3*9 - 2*27 = -27 = 9, an idempotent.
example : (3 * 3 ^ 2 - 2 * 3 ^ 3 : ℤ) = -27 := by norm_num
example : (3 * 3 ^ 2 - 2 * 3 ^ 3 : ZMod 36) = 9 ∧ (9 * 9 : ZMod 36) = 9 := by decide

-- Brute search: the idempotents of Z/36 are 0, 1, 9, 28, and only 9 is 3 mod 6; 9 = 1 mod 4, 9 = 0 mod 9.
example : (Finset.univ.filter fun x : ZMod 36 => x * x = x) = {0, 1, 9, 28} := by decide
example : (Finset.univ.filter fun x : ZMod 36 => x * x = x ∧ x.val % 6 = 3) = {9} := by decide
example : 9 % 4 = 1 ∧ 9 % 9 = 0 := by decide

-- The error identity at t = -5, ..., 5, as the code checks it.
example : ∀ t ∈ Finset.Icc (-5 : ℤ) 5,
    (3 * t ^ 2 - 2 * t ^ 3) ^ 2 - (3 * t ^ 2 - 2 * t ^ 3) = (t ^ 2 - t) ^ 2 * (4 * t ^ 2 - 4 * t - 3) := by
  decide

-- In Z_(6), the step from 3 in the integers gives 3, -27, 41553, with errors divisible by 6, 6^2, 6^4, never 0.
example : (3 * (-27) ^ 2 - 2 * (-27) ^ 3 : ℤ) = 41553 := by norm_num
example : (3 ^ 2 - 3 : ℤ) = 6 ∧ (6 : ℤ) ^ 2 ∣ (-27) ^ 2 - (-27) ∧ (6 : ℤ) ^ 4 ∣ 41553 ^ 2 - 41553 ∧
    (41553 ^ 2 - 41553 : ℤ) ≠ 0 := by norm_num

-- In T_2(Q), [[1, 5], [0, 0]] is another idempotent lift of (1, 0), conjugate to e11 by u = [[1, -5], [0, 1]].
example : !![(1 : ℚ), 5; 0, 0] * !![1, 5; 0, 0] = !![1, 5; 0, 0] := by
  rw [Matrix.mul_fin_two]; norm_num
example : !![(1 : ℚ), -5; 0, 1] * !![1, 0; 0, 0] * !![1, 5; 0, 1] = !![1, 5; 0, 0] ∧
    !![(1 : ℚ), -5; 0, 1] * !![1, 5; 0, 1] = 1 := by
  rw [Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.one_fin_two]; norm_num

-- In M_2(Z_5): x = [[1, 1], [5, 0]] has x^2 - x = 5 I, so x is idempotent modulo 5.
example : !![(1 : ℤ), 1; 5, 0] * !![1, 1; 5, 0] - !![1, 1; 5, 0] = !![5, 0; 0, 5] := by
  decide

-- The 5-adic limit modulo 625 is [[71, 141], [80, 555]]: idempotent mod 625, and [[1, 1], [0, 0]] mod 5.
example : !![(71 : ZMod 625), 141; 80, 555] * !![71, 141; 80, 555] = !![71, 141; 80, 555] := by
  decide
example : (71 % 5, 141 % 5, 80 % 5, 555 % 5) = (1, 1, 0, 0) := by decide

-- The same idempotent modulo 5^16, and the Hensel root r1 = 18191728356 of t^2 - t - 5 modulo 5^16.
example : !![(102591533196 : ZMod (5 ^ 16)), 52595175766; 110387988205, 49996357430] *
    !![102591533196, 52595175766; 110387988205, 49996357430] =
    !![102591533196, 52595175766; 110387988205, 49996357430] := by
  decide
example : (18191728356 ^ 2 - 18191728356 - 5 : ℤ) % 5 ^ 16 = 0 := by norm_num

-- 21, the discriminant of t^2 - t - 5, is not a square, so the 5-adic idempotent is not rational.
example : ∀ k < 21, k * k ≠ 21 := by decide

-- Z -> Z/2 is no cover: 3 * 1 - 2 * 1 = 1, so 2Z + 3Z = Z although 3Z is not Z.
example : (3 * 1 - 2 * 1 : ℤ) = 1 := by norm_num

#print axioms complete_orthogonal_idempotents_lift_mod_nilpotent_jacobson
#print axioms lifting_step_squares_error
#print axioms superfluous_of_le_jacobson_smul
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'complete_orthogonal_idempotents_lift_mod_nilpotent_jacobson' depends on axioms: [propext, Classical.choice, Quot.sound]
'lifting_step_squares_error' depends on axioms: [propext, Quot.sound]
'superfluous_of_le_jacobson_smul' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's numbers, so expect one to stop the program.
> - **A radical with $`J^2 \neq 0`$.** In `step([[3]], 36)`, change 36 to 72, so $`J = 6\mathbb{Z}/72`$ and $`J^3 = 0`$. Guess first: does one step from 3 still land on an idempotent? It gives 45, and $`45^2 = 9`$ mod 72, so no; a second step reaches 9. The assert on `z36` stops the run.
> - **The other idempotent.** In `step([[3]], 36)`, start from 4, which is also idempotent mod 6. Guess first which idempotent of $`\mathbb{Z}/36`$ appears. It is 28, the lift of 4; the assert pinned to 9 stops the run.
> - **Too many idempotents.** Set `eb` to the identity matrix. Guess first: is $`R`$ basic? No. The corner is all 7 dimensions, the ring-map line prints "no", and the assert stops the run.

---

## The usual mistake

> [!warning]
> **Taking "semisimple modulo the radical" as enough.** It is half the definition. $`\mathbb{Z}_{(6)}`$ has $`R/J = \mathbb{Z}/6`$, which is semisimple, yet 3 mod 6 does not lift: the integers 3, −27, 41553 approach a lift only 6-adically. Without lifting, the ring does not split and covers fail.
>
> - **Using a free module as a cover.** $`T \to S_2`$ is onto with a projective source, but its kernel has dimension 2 and contains the summand $`Te_{11}`$. The cover is $`Te_{22}`$, with kernel dimension 1.
> - **Expecting the lifted idempotent to be unique.** `[[1, 5], [0, 0]]` and $`e_{11}`$ both lift $`(1, 0)`$. Lifts are unique only up to conjugation by a unit.
> - **Keeping one idempotent too few.** $`E_{11}`$ alone gives $`RE_{11}R`$ of dimension 6, not 7: the corner $`\mathbb{Q}`$ has lost the 1-dimensional simple module $`Re_{33}/Je_{33}`$ and is not Morita equivalent to $`R`$.
> - **Expecting covers of every module.** Over $`\mathbb{Z}_p`$, semiperfect but not left perfect, some modules that are not finitely generated have no projective cover.

---

## Where you meet it in real life

- **Representations of finite-dimensional algebras.** Every finite-dimensional algebra over a field is semiperfect. Its principal indecomposable modules and their covers build minimal projective resolutions, the input to Ext and Tor computations.
- **Modular representations of finite groups.** For a group algebra over a field of characteristic p, the projective covers of the simple modules are the projective indecomposable modules. How often each simple module appears in each of them is recorded in the Cartan matrix.
- **Integral representations and orders.** Matrix rings over $`\mathbb{Z}_p`$ and other orders (rings that are finitely generated and free as modules over a base ring) over complete local rings are semiperfect. Lifting idempotents from residue fields is the standard way to split their lattices.
- **Commutative algebra.** Every local ring is semiperfect, since $`R/J`$ is a field and the only idempotents are 0 and 1. Minimal free resolutions over a local ring are projective covers taken one step at a time.

> **Say it back**
> A semiperfect ring is semisimple after removing its Jacobson radical, and the idempotents there lift back to the ring. Lifting works by the step $`3e^2 - 2e^3`$, which squares the error, so it finishes when the radical is nilpotent and converges when the ring is complete. The lifted idempotents split the ring into indecomposable columns $`Re_i`$ with local corners, and each column is the projective cover of one simple module. Every finitely generated module then has a projective cover, the sum of the columns of its top. Keeping one column of each kind gives the basic ring, which has the same modules up to Morita equivalence.

---

## What this builds on

- [Local rings and Krull-Schmidt](09-noncommutative-local-rings-and-krull-schmidt.md): local corner rings, and why a decomposition into such pieces is unique.
- [The Jacobson radical](07-jacobson-radical.md): the radical $`J`$, Nakayama's lemma in noncommutative form, and the radical of $`T`$.
- [Morita equivalence](05-morita-equivalence.md): why a full idempotent $`e`$ makes $`R`$ and $`eRe`$ have the same modules.
- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): the structure of $`R/J`$ as a product of matrix rings over division rings.
- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): projective modules as summands of free ones, and the lifting property used in Step 5.
- [The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md): completeness and Hensel's lemma, the engine of lifting in $`\mathbb{Z}_p`$.

## Where this goes next

- [Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md): left artinian rings, which are left perfect and so semiperfect, are also left noetherian.
- [Quivers and path algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/01-quivers-and-path-algebras.md) and [Bound quiver algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): a basic finite-dimensional algebra is a quotient of a path algebra; $`T`$ is the path algebra of the arrow from vertex 1 to vertex 2.
- [Units and idempotents](16-units-idempotents-and-dedekind-finite-rings.md): a one-sided inverse need not be two-sided, as for the shift on infinite sequences, and an idempotent splits a ring into four Peirce corners.
- [Quivers and path algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/01-quivers-and-path-algebras.md): a directed graph's paths, multiplied by joining end to start, form an algebra whose modules are exactly the ways of placing a vector space at each vertex and a linear map on each arrow.
- [Bound quiver algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): every basic finite-dimensional algebra over an algebraically closed field is a path algebra divided by relations, with one arrow from i to j for each independent extension between the simple modules.

When idempotents do not lift, as in $`\mathbb{Z}_{(6)}`$, what structure is left to sort the modules?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131, Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Lifting idempotents (section 21), perfect and semiperfect rings (section 23), projective covers (section 24), principal indecomposables and basic rings (section 25).
- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Graduate Texts in Mathematics 13, Springer, 1992. [doi:10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). Projective covers and semiperfect rings (section 27).
- Bass, Hyman. "Finitistic dimension and a homological generalization of semi-primary rings." *Transactions of the American Mathematical Society* 95 (1960), 466–488. [doi:10.1090/S0002-9947-1960-0157984-8](https://doi.org/10.1090/S0002-9947-1960-0157984-8). Projective covers, semiperfect and perfect rings, and the T-nilpotent characterisation.
