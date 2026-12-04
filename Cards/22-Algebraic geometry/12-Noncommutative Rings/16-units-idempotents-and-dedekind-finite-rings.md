# Units and idempotents: a one-sided inverse need not be two-sided, as for the shift on infinite sequences, and an idempotent splits a ring into four Peirce corners

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Units and idempotents

---

## General Overview

Take an endless stream of rational numbers, the squares $`x = (1, 4, 9, 16, 25, \dots)`$. Two moves act on such streams.

- The **left shift** $`L`$ drops the first entry: $`Lx = (4, 9, 16, 25, \dots)`$.
- The **right shift** $`S`$ pushes every entry one place right and puts 0 in front: $`Sx = (0, 1, 4, 9, \dots)`$.

Push right, then drop the front, and $`x`$ comes back: $`L(Sx) = (1, 4, 9, 16, \dots)`$. Drop the front first, then push right, and the 1 is gone for good: $`S(Lx) = (0, 4, 9, 16, \dots)`$. So $`S`$ undoes $`L`$ from one side only.

For square matrices of numbers this never happens: if $`AB = I`$, with $`I`$ the identity matrix, then $`BA = I`$. The stream is the infinite case, where room never runs out, and there it fails. A ring where one-sided undoing is always two-sided is called **Dedekind-finite**. This card proves that finite, Noetherian and Artinian rings and matrix rings over commutative rings are, and shows that a failure is never small: $`L`$ then has infinitely many one-sided inverses.

The trace of the failure is an **idempotent**: an element $`e`$ with $`e^2 = e`$. Here $`e = 1 - SL`$ keeps the first entry and zeroes the rest, $`ex = (1, 0, 0, \dots)`$. Any idempotent cuts a ring into four corners, like the four blocks of a 2 by 2 matrix. When $`e`$ commutes with everything, two corners vanish and the ring splits as a product of two rings: the integers mod 6 become the integers mod 2 beside the integers mod 3.

**When $`ab = 1`$ but $`ba \neq 1`$, the gap $`1 - ba`$ is a nonzero idempotent that generates infinitely many right inverses; finite, Noetherian and Artinian rings, and matrix rings over commutative rings, have no such gap, and an idempotent that commutes with everything splits a ring into a product.**

**What kind of fact this is:** units, Dedekind-finite rings, idempotents and the Peirce corners are definitions. Jacobson's theorem, the list of Dedekind-finite rings and the product splitting are theorems, proved on this card in Why it works. Kaplansky's conjecture on group algebras is stated with its status as of 2026-11-30.

### The picture: two orders, two answers

```mermaid
flowchart LR
    X["x = (1, 4, 9, 16, ...)"] -->|"S: push right"| SX["(0, 1, 4, 9, ...)"]
    SX -->|"L: drop the front"| X2["(1, 4, 9, 16, ...) = x"]
    X -->|"L: drop the front"| LX["(4, 9, 16, 25, ...)"]
    LX -->|"S: push right"| SLX["(0, 4, 9, 16, ...): the 1 is lost"]
```

The top path is $`LS = 1`$. The bottom path is $`SL = 1 - e`$, where $`e`$ keeps only the first entry.

---

## The formula

Notation first, in words.

- $`R`$ is a ring with a 1 in which $`ab`$ and $`ba`$ may differ ([Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md)). For maps, $`ab`$ means "do $`b`$ first, then $`a`$", so $`LS`$ is "push right, then drop the front".
- $`b`$ is a **right inverse** of $`a`$ when $`ab = 1`$, and a **left inverse** when $`ba = 1`$. A **unit** has both. Then they are equal, since $`b = (b'a)b = b'(ab) = b'`$ when $`b'a = 1`$.
- $`e`$ is an **idempotent** when $`e^2 = e`$. It is **central** when $`er = re`$ for every $`r`$ in $`R`$.

**Dedekind-finite**, the definition:

```math
ab = 1 \;\Longrightarrow\; ba = 1 \quad \text{for all } a, b \in R
```

**Read it aloud:** in this ring, a right inverse is automatically a left inverse.

**Jacobson's theorem.** If $`ab = 1`$ and $`ba \neq 1`$, put $`e = 1 - ba`$. Then

```math
b_k = b + e\,a^k, \qquad a\,b_k = 1 \quad (k = 0, 1, 2, \dots), \qquad b_j \neq b_k \text{ when } j \neq k
```

**Read it aloud:** add to $`b`$ the gap times any power of $`a`$, and each result is a different right inverse of $`a`$.

On the stream, $`b_2 = S + eL^2`$ sends $`x`$ to $`(9, 1, 4, 9, \dots)`$: the entry $`x_2 = 9`$ goes in front, the rest is $`Sx`$. Dropping the front returns $`x`$.

**The Peirce decomposition.** For any idempotent $`e`$, write $`f = 1 - e`$, also idempotent. Every element splits in one way into four corners:

```math
r = ere + erf + fre + frf, \qquad R = \begin{pmatrix} eRe & eRf \\ fRe & fRf \end{pmatrix}
```

**Read it aloud:** sandwich $`r`$ between $`e`$ or $`f`$ on each side; the four pieces add back to $`r`$, and they multiply like the blocks of a 2 by 2 matrix.

**Central idempotents.** If $`e`$ is central, the off-diagonal corners are 0, and

```math
R \cong eR \times (1 - e)R, \qquad r \mapsto (er,\, (1 - e)r)
```

**Read it aloud:** a central idempotent splits the ring into a product of two rings, with identities $`e`$ and $`1 - e`$; every splitting into a product comes from one.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`R_1`$, $`R_2`$; $`r`$, $`s`$, $`z`$ | a ring with 1 where order matters; two factor rings; members | linear maps on streams; $`T`$ below | — |
| $`a`$, $`b`$, $`b'`$, $`c`$ | elements with $`ab = 1`$; a left inverse $`b'`$; a second right inverse $`c`$ | $`a = L`$, $`b = S`$ | — |
| $`x`$, $`x_n`$ | a stream of rationals; its entry number n, counting from 0 | the squares, $`x_2 = 9`$ | — |
| $`L`$, $`S`$ | left shift, drops the front; right shift, pushes right and puts 0 in front | $`Lx = (4, 9, \dots)`$, $`Sx = (0, 1, \dots)`$ | — |
| $`e`$, $`f = 1 - e`$ | an idempotent and its complement | $`1 - SL`$, keeps $`x_0`$; `[[1, 3], [0, 0]]` in $`T`$ | — |
| $`b_k`$; $`i, j, k, l, m, n`$ | Jacobson's right inverse $`b + ea^k`$; whole numbers counting powers and positions | $`b_2x = (9, 1, 4, 9, \dots)`$ | k up: a later entry moves to the front |
| $`u_{ij}`$, $`E_{ij}`$, $`I_n`$ | the element $`b^i e a^j`$; the matrix with 1 in row i, column j; the left ideal $`Ru_{00} + \dots + Ru_{nn}`$ | $`S^i e L^j = E_{ij}`$ | n up: a strictly bigger left ideal |
| $`eRe`$, $`eRf`$, $`fRe`$, $`fRf`$ | the four Peirce corners | sizes 5, 5, 1, 5 in $`T_2(\mathbb{F}_5)`$ | — |
| $`T`$, $`T_2(\mathbb{F}_p)`$ | upper triangular 2 by 2 matrices `[[a, b], [0, c]]` over $`\mathbb{Q}`$, or over the field of p elements | 125 members, 12 idempotents | p up: $`2 + 2p`$ idempotents, still 2 central |
| $`A`$, $`B`$, $`I`$, $`\det`$, $`K`$ | square matrices over a commutative ring $`K`$; the identity matrix; the determinant | `[[1, 2], [3, 3]]` over $`\mathbb{Z}/4`$, det 1 | — |
| $`\mathbb{Z}/n`$ | the integers mod n | $`\mathbb{Z}/6`$: idempotents 0, 1, 3, 4 | more prime factors: more blocks |
| $`K[G]`$, $`g`$, $`C_2`$ | a group algebra: sums of group members with coefficients in a field K; a group member; the group of order 2 | $`\mathbb{Q}[C_2]`$, $`g^2 = 1`$ | — |

### When it holds

- **A finite, Noetherian or Artinian ring, or matrices over a commutative ring.** Drop all of these and $`ab = 1`$ no longer guarantees $`ba = 1`$. The maps on streams form none of them, and $`S(Lx) = (0, 4, 9, \dots) \neq x`$.
- **Commutative coefficients, for the determinant proof.** Over a noncommutative ring the determinant is not multiplicative, and the proof fails. Shepherdson (1951) built a Dedekind-finite ring whose 2 by 2 matrix ring is not Dedekind-finite.
- **A central idempotent, to split into a product.** A non-central one still gives the four corners, but the corners $`eRf`$ and $`fRe`$ need not be 0. In $`T`$ the idempotent $`E_{11}`$ leaves the corner $`E_{11}TE_{22}`$, the top-right entry, and $`T`$ is not $`\mathbb{Q} \times \mathbb{Q}`$.
- **Two distinct right inverses, for Jacobson's theorem.** One right inverse with $`ba = 1`$ is the inverse, and it is unique. The theorem says there is no middle case: one, or infinitely many.

---

## Why it works

### Step 0: a one-sided inverse leaves an idempotent behind

Suppose $`ab = 1`$. Then $`ba`$ is an idempotent, because $`(ba)(ba) = b(ab)a = ba`$. So is the gap $`e = 1 - ba`$. The gap is killed from two sides:

```math
ae = a - (ab)a = 0, \qquad eb = b - b(ab) = 0
```

**Read it aloud:** $`a`$ times the gap is 0, and the gap times $`b`$ is 0.

Everything on this card runs through $`e`$. The ring is Dedekind-finite exactly when this gap is always 0. On the stream, $`e = 1 - SL`$ keeps $`x_0`$: $`x - S(Lx) = (1, 0, 0, \dots)`$. Then $`Le = 0`$, since dropping the front of $`(1, 0, 0, \dots)`$ leaves only zeros.

### Step 1: Jacobson's theorem, infinitely many right inverses

Let $`ab = 1`$ with $`e = 1 - ba \neq 0`$, and put $`b_k = b + ea^k`$.

- **Each is a right inverse.** $`ab_k = ab + (ae)a^k = 1 + 0 = 1`$.
- **No two are equal.** Suppose $`ea^i = ea^j`$ with $`i < j`$. Multiply on the right by $`b^i`$. Since $`a^ib^i = 1`$, this gives $`e = ea^{m}`$ with $`m = j - i \geq 1`$. Multiply on the right by $`b^m`$: $`eb^m = e`$. But $`eb = 0`$, so $`eb^m = 0`$, and $`e = 0`$, a contradiction.

Two different right inverses $`b`$, $`c`$ force $`ba \neq 1`$: if $`ba = 1`$, then $`c = (ba)c = b(ac) = b`$. So two different right inverses force infinitely many. This is Jacobson's 1950 theorem.

On the stream, $`b_k = S + eL^k`$ sends $`x`$ to $`(x_k, x_0, x_1, \dots)`$. The front entry is $`x_k`$, and the rest is $`Sx`$. For the squares the front entries are 1, 4, 9 and 16 for $`k = 0`$ to 3. Dropping the front always gives back $`x`$.

<details>
<summary>The same gap builds infinitely many matrix units</summary>

Put $`u_{ij} = b^i e a^j`$ for $`i, j \geq 0`$. They multiply like the matrix units $`E_{ij}`$:

$`\displaystyle u_{ij}\, u_{kl} = \begin{cases} u_{il} & j = k \\ 0 & j \neq k \end{cases}`$

The middle of the product is $`e a^j b^k e`$. If $`j = k`$, then $`a^jb^k = 1`$ and $`e \cdot e = e`$. If $`j > k`$, then $`a^jb^k = a^{j-k}`$ and $`a^{j-k}e = a^{j-k-1}(ae) = 0`$. If $`j < k`$, then $`a^jb^k = b^{k-j}`$ and $`eb^{k-j} = 0`$.

None of them is 0, since $`a^i u_{ii} b^i = e`$. On the stream, $`S^i e L^j`$ is exactly the infinite matrix $`E_{ij}`$, with a single 1 in row i, column j; the code checks this for $`i, j < 4`$.

</details>

### Step 2: five kinds of ring with no gap

A nonzero gap e gives infinitely many idempotents $`u_{ii} = b^i e a^i`$, one for each $`i \geq 0`$, and they are orthogonal: $`u_{ii}u_{jj} = 0`$ when $`i \neq j`$ (Step 1's fold). These are what a "small" ring cannot hold.

- **Commutative rings.** $`ba = ab = 1`$.
- **Finite rings.** If $`ab = 1`$, the map $`r \mapsto br`$ is one-to-one: $`br = br'`$ gives $`r = abr = abr' = r'`$. A one-to-one map of a finite set to itself is onto, so $`bc = 1`$ for some $`c`$. Then $`a = a(bc) = (ab)c = c`$, and $`ba = 1`$.
- **Left Noetherian rings** (every growing chain of left ideals stops: [Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md)). If the gap were nonzero, the left ideals (subsets closed under addition and under multiplying on the left by any ring element) $`I_n = Ru_{00} + \dots + Ru_{nn}`$ would grow forever. Indeed $`u_{n+1,n+1}`$ is not in $`I_n`$: every member of $`I_n`$ times $`u_{n+1,n+1}`$ is 0, but $`u_{n+1,n+1}`$ times itself is not.
- **Left Artinian rings** (every falling chain stops). These are left Noetherian by the Hopkins-Levitzki theorem on that card. A direct proof uses the falling chain $`R(1 - u_{00} - \dots - u_{nn})`$.
- **Matrices over a commutative ring $`K`$.** If $`AB = I`$ in $`M_n(K)`$, then $`\det A \det B = 1`$, so $`\det A`$ is a unit of $`K`$ ([Determinants](../../03-Algebra/05-Solving%20Systems/04-determinants.md)). The adjugate formula then gives a two-sided inverse $`A^{-1}`$ ([The inverse matrix](../../03-Algebra/05-Solving%20Systems/03-inverse-matrix.md)), and $`B = A^{-1}(AB) = A^{-1}`$.

Over $`\mathbb{Z}/4`$, the code tries all $`256 \times 256`$ pairs of 2 by 2 matrices. Exactly 96 pairs have $`AB = I`$, and every one also has $`BA = I`$. The 96 matches a second count. A matrix mod 4 is invertible exactly when its determinant is odd, that is, when it is invertible mod 2. Mod 2, the first column is nonzero in 3 of 4 cases, and the second column then avoids the two multiples of the first in 2 of 4 cases, so $`256 \times \tfrac{1}{2} \times \tfrac{3}{4} = 96`$. One pair: $`A`$ = `[[1, 2], [3, 3]]` has determinant 1 mod 4, and its adjugate $`B`$ = `[[3, 2], [1, 1]]` gives $`AB = BA = I`$.

The stream maps escape every case above. They are infinite, noncommutative, and the chain $`I_n`$ above never stops in them.

### Step 3: an idempotent cuts the ring into four corners

Let $`e`$ be any idempotent and $`f = 1 - e`$. Then $`ef = e - e^2 = 0`$, $`fe = 0`$, and $`e + f = 1`$. So

```math
r = (e + f)\,r\,(e + f) = ere + erf + fre + frf
```

The split is unique: if $`r`$ is a sum of pieces from the four corners, sandwiching by $`e`$ and $`f`$ picks each piece out again. Products follow the block rule. A piece in $`eRf`$ times a piece in $`fRe`$ lands in $`eRe`$, and any product whose middle reads $`fe`$ or $`ef`$ is 0.

In $`T`$, take $`e`$ = `[[1, 3], [0, 0]]`, an idempotent that is not diagonal, and $`f`$ = `[[0, -3], [0, 1]]`. For $`r`$ = `[[2, 5], [0, 7]]`:

| Corner | Which entries survive | Value |
| --- | --- | --- |
| $`ere`$ | a multiple of $`e`$: twice $`e`$ | `[[2, 6], [0, 0]]` |
| $`erf`$ | the top row, then the top-right entry | `[[0, 20], [0, 0]]` |
| $`fre`$ | nothing: the bottom row of $`re`$ is 0 | `[[0, 0], [0, 0]]` |
| $`frf`$ | a multiple of $`f`$: 7 times $`f`$ | `[[0, -21], [0, 7]]` |

The four add to `[[2, 5], [0, 7]]`. Over $`\mathbb{F}_5`$ the corners hold 5, 5, 1 and 5 members, and $`5 \times 5 \times 1 \times 5 = 125`$, all of $`T_2(\mathbb{F}_5)`$. The corner $`fTe`$ is always 0 here: $`re`$ has a zero bottom row, and $`f`$ has a zero first column.

The corner $`eRe`$ is a ring of its own, with identity $`e`$. When $`e`$ is **full** ($`ReR = R`$), $`eRe`$ has the same modules as $`R`$; that is [Morita equivalence](05-morita-equivalence.md), not repeated here.

### Step 4: central idempotents are exactly the product splittings

If $`e`$ is central, then $`erf = r(ef) = 0`$ and $`fre = 0`$. Only the diagonal corners survive, and they no longer interact: $`(er)(fs) = r(ef)s = 0`$. So $`r \mapsto (er, fr)`$ is a ring isomorphism $`R \cong eR \times fR`$, where $`eR = eRe`$ has identity $`e`$.

Conversely, if $`R = R_1 \times R_2`$, then $`e = (1, 0)`$ is a central idempotent, and $`eR = R_1`$.

In $`\mathbb{Z}/6`$ the idempotents are 0, 1, 3 and 4: $`3 \times 3 = 3`$ and $`4 \times 4 = 4`$ mod 6. A second road finds the same four: an idempotent mod 6 is 0 or 1 mod 2 and 0 or 1 mod 3, and these four pairs of remainders name 0, 3, 4 and 1. The ring is commutative, so all four are central. The idempotent $`e = 3`$ splits it:

- $`3\,\mathbb{Z}/6 = \{0, 3\}`$, with identity 3, is a copy of $`\mathbb{Z}/2`$.
- $`4\,\mathbb{Z}/6 = \{0, 2, 4\}`$, with identity 4, is a copy of $`\mathbb{Z}/3`$.

The map $`r \mapsto (3r, 4r)`$ sends the 6 residues to 6 different pairs and keeps products. This is the Chinese remainder theorem, read off from idempotents.

$`T`$ is different. It has infinitely many idempotents: `[[1, b], [0, 0]]` squares to itself for every rational $`b`$. Yet its centre (the elements that commute with everything) is the scalar matrices, whose only idempotents are 0 and 1. So $`T`$ cannot be split as a product of rings. Over $`\mathbb{F}_5`$, brute force finds 12 idempotents, $`2 + 2 \times 5`$, and only the 2 trivial ones are central.

A ring that is a product of $`m`$ rings, none splitting further, has exactly $`2^m`$ central idempotents. The pieces are called **blocks**.

### Step 5: reduced and abelian rings are Dedekind-finite

A ring is **reduced** when it has no nonzero nilpotent elements (an element is nilpotent when some power is 0). A ring is **abelian** when every idempotent is central.

- **Reduced implies abelian.** For an idempotent $`e`$ and any $`r`$, the corner element $`z = er(1 - e)`$ satisfies $`z^2 = er\,(1 - e)e\,r(1 - e) = 0`$. A reduced ring forces $`z = 0`$, so $`er = ere`$. In the same way $`(1 - e)re = 0`$ gives $`re = ere`$. So $`er = re`$.
- **Abelian implies Dedekind-finite.** Let $`ab = 1`$ and $`e = 1 - ba`$. Then $`e`$ is central and $`ae = 0`$, so $`e = e(ab) = (ea)b = (ae)b = 0`$.

$`T`$ is neither: $`E_{12}`$ = `[[0, 1], [0, 0]]` squares to 0, and $`E_{11}E_{12} = E_{12}`$ while $`E_{12}E_{11} = 0`$. It is still Dedekind-finite, being finite-dimensional and so Artinian.

<details>
<summary>Kaplansky's direct-finiteness conjecture</summary>

For a field K and a group G, the group algebra $`K[G]`$ holds finite sums like $`3 + 2g`$ of group members with coefficients in K. Kaplansky asked whether every such algebra is Dedekind-finite.

- **Characteristic 0** (fields where $`1 + 1 + \dots + 1`$ is never 0, such as $`\mathbb{Q}`$ and $`\mathbb{C}`$): true, proved by Kaplansky with a trace from operator algebras.
- **Sofic groups**, a large class containing every amenable group and every residually finite group: true in every characteristic (Elek and Szabó, 2004).
- **Every group in characteristic p**: open, unproved as of 2026-11-30.

</details>

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the stream | squares $`(n + 1)^2`$ | $`x = (1, 4, 9, 16, \dots)`$ |
| push right, then drop | $`L(0, 1, 4, 9, \dots)`$ | $`(1, 4, 9, 16, \dots) = x`$ |
| drop, then push right | $`S(4, 9, 16, \dots)`$ | $`(0, 4, 9, 16, \dots)`$ |
| the gap | $`x - S(Lx)`$ | $`ex = (1, 0, 0, \dots)`$ |
| a second right inverse | $`Sx + e(L^2x) = (0, 1, 4, \dots) + (9, 0, 0, \dots)`$ | $`b_2x = (9, 1, 4, 9, \dots)`$ |
| it undoes $`L`$ | drop the 9 | $`x`$ again |
| fronts of $`b_0x`$ to $`b_3x`$ | $`x_0, x_1, x_2, x_3`$ | 1, 4, 9, 16: four different inverses |
| $`\mathbb{Z}/4`$ matrices | all $`256 \times 256`$ pairs tried | 96 with $`AB = I`$, all with $`BA = I`$ |
| Peirce corners of `[[2, 5], [0, 7]]` | sandwich by `[[1, 3], [0, 0]]` and `[[0, -3], [0, 1]]` | `[[2, 6], [0, 0]]` + `[[0, 20], [0, 0]]` + 0 + `[[0, -21], [0, 7]]` |
| $`\mathbb{Z}/6`$ | idempotents 3 and 4 | **$`\mathbb{Z}/6 \cong \{0, 3\} \times \{0, 2, 4\} = \mathbb{Z}/2 \times \mathbb{Z}/3`$** |

On streams, undoing a step from one side is not undoing it from the other, and the missing first entry is the idempotent that breeds every extra inverse. On finite and Noetherian rings the gap is always 0, and a central idempotent cuts a ring into a product.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Reading $`LS = 1`$ as $`SL = 1`$ | $`S(Lx) = (0, 4, 9, 16, \dots)`$, not $`x`$ | the stream maps are not finite or Noetherian; the 1 is lost |
| Treating a right inverse as unique | $`b_0x`$ starts 1, $`b_1x`$ starts 4 | uniqueness needs a left inverse too |
| Splitting $`T`$ by the non-central $`E_{11}`$ | `[[2, 5], [0, 7]]` and `[[2, 0], [0, 7]]` both go to (2, 7) | the corner $`E_{11}TE_{22}`$ is not 0, so the map forgets it |
| Counting blocks by all idempotents | $`T_2(\mathbb{F}_5)`$ has 12 idempotents but 2 central: 1 block | only central idempotents split a ring |

The code prints all four.

---

## Code, from first principles, and it actually runs

The script uses exact integers only. An operator on streams is an infinite matrix; the code keeps a 16 by 16 window and compares only its top 8 by 8 corner, which no product used here reaches past. It takes four independent roads. Jacobson's inverses are built as matrix products and checked against their action read straight from the definition, $`(x_k, x_0, x_1, \dots)`$. Dedekind-finiteness of $`M_2(\mathbb{Z}/4)`$ is checked by trying all pairs, against a count of odd determinants. The idempotents of $`T_2(\mathbb{F}_5)`$ are found by brute force, against the formula $`2 + 2p`$. The idempotents of $`\mathbb{Z}/6`$ are found by squaring, against remainders mod 2 and mod 3. A last check confirms the $`\mathbb{Q}[C_2]`$ splitting used under real life.

### Python

```python
# Units and idempotents -- the check behind the card.  Nothing is imported; every number
# is an exact integer.  An operator on sequences is an infinite matrix; the code keeps a
# 16 by 16 window and compares only its top 8 by 8 corner, which no product here reaches
# past.  Roads: matrix products against acting on a sequence directly; brute force over
# finite rings against the determinant and against counting formulas.
M, N, P = 16, 8, 5

def mat(f, n=M):
    return [[f(i, j) for j in range(n)] for i in range(n)]

def mul(a, b, m=0):                      # do b first, then a; reduce mod m if m > 0
    n = len(a)
    c = [[sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    return [[v % m for v in row] for row in c] if m else c

def add(a, b, s=1):
    return [[p + s * q for p, q in zip(r, t)] for r, t in zip(a, b)]

def top(a):
    return [row[:N] for row in a[:N]]

def power(a, k):
    out = I
    for _ in range(k):
        out = mul(out, a)
    return out

def act(a, v):                           # the first N entries of a applied to v
    return [sum(a[i][j] * v[j] for j in range(M)) for i in range(N)]

def yn(claim):
    return "yes" if claim else "no"

I = mat(lambda i, j: int(i == j))
L = mat(lambda i, j: int(j == i + 1))    # (Lx)_i = x_(i+1): drop the first entry
S = mat(lambda i, j: int(i == j + 1))    # (Sx)_0 = 0, (Sx)_i = x_(i-1): push right
E00 = mat(lambda i, j: int(i == j == 0)) # keeps x_0 only, written down directly
e = add(I, mul(S, L), -1)                # e = 1 - SL, computed
x = [(n + 1) ** 2 for n in range(M)]
print(f"x = {x[:N]}")
print(f"Lx = {act(L, x)}; Sx = {act(S, x)}")
print(f"L(Sx) = {act(mul(L, S), x)}; S(Lx) = {act(mul(S, L), x)}")
print(f"LS = 1: {yn(top(mul(L, S)) == top(I))}; SL = 1 - e with e keeping x_0 only: "
      f"{yn(top(e) == top(E00))}; Le = 0: {yn(top(mul(L, e)) == top(mat(lambda i, j: 0)))}")
inverses = []
for k in range(4):
    b = add(S, mul(e, power(L, k)))      # Jacobson's b_k = S + e L^k
    inverses.append(b)
    direct = [x[k]] + x[:N - 1]          # (x_k, x_0, x_1, ...), read off the definition
    assert act(b, x) == direct and top(mul(L, b)) == top(I)
    print(f"b_{k} = S + e L^{k}: b_{k} x = {act(b, x)}; L b_{k} = 1: yes")
distinct = len({str(top(b)) for b in inverses})
print(f"distinct right inverses among b_0..b_3: {distinct}")
units_ok = True
for i in range(4):
    for j in range(4):
        eij = mul(mul(power(S, i), e), power(L, j))
        units_ok &= top(eij) == top(mat(lambda r, c: int(r == i and c == j)))
print(f"S^i e L^j is the one-entry matrix E_ij for i, j < 4: {yn(units_ok)}")
# Matrices over the commutative ring Z/4: every one-sided inverse is two-sided.
mats = [[[a, b], [c, d]] for a in range(4) for b in range(4) for c in range(4) for d in range(4)]
one = [[1, 0], [0, 1]]
pairs = [(A, B) for A in mats for B in mats if mul(A, B, 4) == one]
two_sided = all(mul(B, A, 4) == one for A, B in pairs)
odd_det = sum((A[0][0] * A[1][1] - A[0][1] * A[1][0]) % 2 for A in mats)
print(f"M_2(Z/4): {len(mats)} matrices, {len(pairs)} pairs with AB = 1, all with BA = 1: {yn(two_sided)}")
print(f"matrices with odd determinant: {odd_det}; formula 256 x (1/2) x (3/4) = {256 * 3 // 8}")
A, B = [[1, 2], [3, 3]], [[3, 2], [1, 1]]
print(f"A = {A}, det {(A[0][0] * A[1][1] - A[0][1] * A[1][0]) % 4}, B = {B}: "
      f"AB = {mul(A, B, 4)}, BA = {mul(B, A, 4)}")
# The upper triangular ring T_2(F_5): members (a, b, c) mean [[a, b], [0, c]].
def tm(u, v):
    return (u[0] * v[0] % P, (u[0] * v[1] + u[1] * v[2]) % P, u[2] * v[2] % P)
T = [(a, b, c) for a in range(P) for b in range(P) for c in range(P)]
idem = [u for u in T if tm(u, u) == u]
central = [u for u in T if all(tm(u, v) == tm(v, u) for v in T)]
cent_idem = [u for u in idem if u in central]
print(f"T_2(F_{P}): {len(T)} members, {len(idem)} idempotents (formula 2 + 2 x {P} = {2 + 2 * P}), "
      f"central idempotents {cent_idem}")
f = (1, 3, 0)
g = ((1 - f[0]) % P, -f[1] % P, (1 - f[2]) % P)
corners = [len({tm(tm(p, r), q) for r in T}) for p in (f, g) for q in (f, g)]
print(f"Peirce corners for e = [[1, 3], [0, 0]] over F_{P}: sizes {corners}, product "
      f"{corners[0] * corners[1] * corners[2] * corners[3]}")
r, ez = [[2, 5], [0, 7]], [[1, 3], [0, 0]]
fz = add(one, ez, -1)
pieces = [mul(mul(p, r), q) for p in (ez, fz) for q in (ez, fz)]
total = add(add(pieces[0], pieces[1]), add(pieces[2], pieces[3]))
print(f"over Q, e = {ez}, 1 - e = {fz}, r = {r}")
print(f"ere = {pieces[0]}, er(1-e) = {pieces[1]}")
print(f"(1-e)re = {pieces[2]}, (1-e)r(1-e) = {pieces[3]}; the four add to {total}")
# Z/6 splits by its central idempotents 3 and 4.
z6 = [u for u in range(6) if u * u % 6 == u]
crt = sorted(u for s in (0, 1) for t in (0, 1) for u in range(6) if u % 2 == s and u % 3 == t)
image = {(3 * u % 6, 4 * u % 6) for u in range(6)}
hom = all((3 * u * v % 6, 4 * u * v % 6) == (3 * u * 3 * v % 6, 4 * u * 4 * v % 6)
          for u in range(6) for v in range(6))     # products go to products, part by part
print(f"Z/6 idempotents {z6}; by remainders mod 2 and mod 3: {crt}")
print(f"r -> (3r, 4r): {len(image)} distinct pairs in {{0, 3}} x {{0, 2, 4}}, products kept: {yn(hom)}")
# Q[C_2]: a + bg with g^2 = 1, stored as (a, b); e = (1 + g)/2 is handled as 2e = 1 + g.
def gm(u, v):
    return (u[0] * v[0] + u[1] * v[1], u[0] * v[1] + u[1] * v[0])
sq = gm((1, 1), (1, 1))
grid = [(a, b) for a in range(-3, 4) for b in range(-3, 4)]
split = all(((u[0] + u[1]) * (v[0] + v[1]), (u[0] - u[1]) * (v[0] - v[1]))
            == (gm(u, v)[0] + gm(u, v)[1], gm(u, v)[0] - gm(u, v)[1]) for u in grid for v in grid)
print(f"Q[C_2]: (1 + g)^2 = {sq[0]} + {sq[1]}g, twice 1 + g, so e = (1 + g)/2 is idempotent; "
      f"a + bg -> (a + b, a - b) keeps products: {yn(split)}")
# What breaks.
E11, E22 = [[1, 0], [0, 0]], [[0, 0], [0, 1]]   # splitting by E_11 keeps only the corners E_11 r E_11 and E_22 r E_22
naive = [(mul(mul(E11, m), E11)[0][0], mul(mul(E22, m), E22)[1][1]) for m in ([[2, 5], [0, 7]], [[2, 0], [0, 7]])]
print(f"mistake 1: S(Lx) = {act(mul(S, L), x)}, not x: the entry {x[0]} is lost")
print(f"mistake 2: b_0 x and b_1 x start {act(inverses[0], x)[0]} and {act(inverses[1], x)[0]}")
print(f"mistake 3: splitting T by E_11 sends [[2, 5], [0, 7]] and [[2, 0], [0, 7]] to {naive}")
print(f"mistake 4: E_12 squared = {tm((0, 1, 0), (0, 1, 0))}; E_11 E_12 = {tm((1, 0, 0), (0, 1, 0))}, "
      f"E_12 E_11 = {tm((0, 1, 0), (1, 0, 0))}")
assert top(mul(L, S)) == top(I) and top(e) == top(E00) and distinct == 4
assert units_ok and two_sided and len(pairs) == odd_det == 96
assert len(idem) == 2 + 2 * P and cent_idem == [(0, 0, 0), (1, 0, 1)]
assert corners == [5, 5, 1, 5] and total == r and naive[0] == naive[1] == (2, 7)
assert z6 == crt == [0, 1, 3, 4] and len(image) == 6 and hom
assert sq == (2, 2) and split
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
x = [1, 4, 9, 16, 25, 36, 49, 64]
Lx = [4, 9, 16, 25, 36, 49, 64, 81]; Sx = [0, 1, 4, 9, 16, 25, 36, 49]
L(Sx) = [1, 4, 9, 16, 25, 36, 49, 64]; S(Lx) = [0, 4, 9, 16, 25, 36, 49, 64]
LS = 1: yes; SL = 1 - e with e keeping x_0 only: yes; Le = 0: yes
b_0 = S + e L^0: b_0 x = [1, 1, 4, 9, 16, 25, 36, 49]; L b_0 = 1: yes
b_1 = S + e L^1: b_1 x = [4, 1, 4, 9, 16, 25, 36, 49]; L b_1 = 1: yes
b_2 = S + e L^2: b_2 x = [9, 1, 4, 9, 16, 25, 36, 49]; L b_2 = 1: yes
b_3 = S + e L^3: b_3 x = [16, 1, 4, 9, 16, 25, 36, 49]; L b_3 = 1: yes
distinct right inverses among b_0..b_3: 4
S^i e L^j is the one-entry matrix E_ij for i, j < 4: yes
M_2(Z/4): 256 matrices, 96 pairs with AB = 1, all with BA = 1: yes
matrices with odd determinant: 96; formula 256 x (1/2) x (3/4) = 96
A = [[1, 2], [3, 3]], det 1, B = [[3, 2], [1, 1]]: AB = [[1, 0], [0, 1]], BA = [[1, 0], [0, 1]]
T_2(F_5): 125 members, 12 idempotents (formula 2 + 2 x 5 = 12), central idempotents [(0, 0, 0), (1, 0, 1)]
Peirce corners for e = [[1, 3], [0, 0]] over F_5: sizes [5, 5, 1, 5], product 125
over Q, e = [[1, 3], [0, 0]], 1 - e = [[0, -3], [0, 1]], r = [[2, 5], [0, 7]]
ere = [[2, 6], [0, 0]], er(1-e) = [[0, 20], [0, 0]]
(1-e)re = [[0, 0], [0, 0]], (1-e)r(1-e) = [[0, -21], [0, 7]]; the four add to [[2, 5], [0, 7]]
Z/6 idempotents [0, 1, 3, 4]; by remainders mod 2 and mod 3: [0, 1, 3, 4]
r -> (3r, 4r): 6 distinct pairs in {0, 3} x {0, 2, 4}, products kept: yes
Q[C_2]: (1 + g)^2 = 2 + 2g, twice 1 + g, so e = (1 + g)/2 is idempotent; a + bg -> (a + b, a - b) keeps products: yes
mistake 1: S(Lx) = [0, 4, 9, 16, 25, 36, 49, 64], not x: the entry 1 is lost
mistake 2: b_0 x and b_1 x start 1 and 4
mistake 3: splitting T by E_11 sends [[2, 5], [0, 7]] and [[2, 0], [0, 7]] to [(2, 7), (2, 7)]
mistake 4: E_12 squared = (0, 0, 0); E_11 E_12 = (0, 1, 0), E_12 E_11 = (0, 0, 0)
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Units and idempotents -- the same check as the Python, in Rust.  No crates; every
// number is an exact integer.  An operator on sequences is an infinite matrix; the code
// keeps a 16 by 16 window and compares only its top 8 by 8 corner, which no product here
// reaches past.  Roads: matrix products against acting on a sequence directly; brute
// force over finite rings against the determinant and against counting formulas.
use std::collections::HashSet;
type Mat = Vec<Vec<i64>>;
type Tri = (i64, i64, i64);
const M: usize = 16;
const N: usize = 8;
const P: i64 = 5;

fn mat(n: usize, f: impl Fn(usize, usize) -> i64) -> Mat {
    (0..n).map(|i| (0..n).map(|j| f(i, j)).collect()).collect()
}
fn mul(a: &Mat, b: &Mat, m: i64) -> Mat {           // do b first, then a; mod m if m > 0
    let n = a.len();
    mat(n, |i, j| {
        let s: i64 = (0..n).map(|k| a[i][k] * b[k][j]).sum();
        if m > 0 { s.rem_euclid(m) } else { s }
    })
}
fn add(a: &Mat, b: &Mat, s: i64) -> Mat { mat(a.len(), |i, j| a[i][j] + s * b[i][j]) }
fn top(a: &Mat) -> Mat { mat(N, |i, j| a[i][j]) }
fn power(a: &Mat, k: usize) -> Mat {
    let mut out = mat(M, |i, j| (i == j) as i64);
    for _ in 0..k { out = mul(&out, a, 0) }
    out
}
fn act(a: &Mat, v: &[i64]) -> Vec<i64> {             // the first N entries of a applied to v
    (0..N).map(|i| (0..M).map(|j| a[i][j] * v[j]).sum()).collect()
}
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn tm(u: Tri, v: Tri) -> Tri {
    ((u.0 * v.0).rem_euclid(P), (u.0 * v.1 + u.1 * v.2).rem_euclid(P), (u.2 * v.2).rem_euclid(P))
}
fn det(a: &Mat) -> i64 { a[0][0] * a[1][1] - a[0][1] * a[1][0] }

fn main() {
    let i_m = mat(M, |i, j| (i == j) as i64);
    let l = mat(M, |i, j| (j == i + 1) as i64);      // (Lx)_i = x_(i+1): drop the first entry
    let s = mat(M, |i, j| (i == j + 1) as i64);      // (Sx)_0 = 0, (Sx)_i = x_(i-1): push right
    let e00 = mat(M, |i, j| (i == 0 && j == 0) as i64); // keeps x_0 only, written down directly
    let e = add(&i_m, &mul(&s, &l, 0), -1);          // e = 1 - SL, computed
    let x: Vec<i64> = (0..M as i64).map(|n| (n + 1) * (n + 1)).collect();
    let (ls, sl) = (mul(&l, &s, 0), mul(&s, &l, 0));
    println!("x = {:?}", &x[..N]);
    println!("Lx = {:?}; Sx = {:?}", act(&l, &x), act(&s, &x));
    println!("L(Sx) = {:?}; S(Lx) = {:?}", act(&ls, &x), act(&sl, &x));
    println!("LS = 1: {}; SL = 1 - e with e keeping x_0 only: {}; Le = 0: {}", yn(top(&ls) == top(&i_m)),
             yn(top(&e) == top(&e00)), yn(top(&mul(&l, &e, 0)) == mat(N, |_, _| 0)));
    let mut inverses: Vec<Mat> = Vec::new();
    for k in 0..4 {
        let b = add(&s, &mul(&e, &power(&l, k), 0), 1); // Jacobson's b_k = S + e L^k
        let mut direct = vec![x[k]];                    // (x_k, x_0, x_1, ...), from the definition
        direct.extend_from_slice(&x[..N - 1]);
        assert!(act(&b, &x) == direct && top(&mul(&l, &b, 0)) == top(&i_m));
        println!("b_{} = S + e L^{}: b_{} x = {:?}; L b_{} = 1: yes", k, k, k, act(&b, &x), k);
        inverses.push(b);
    }
    let distinct = inverses.iter().map(|b| format!("{:?}", top(b))).collect::<HashSet<_>>().len();
    println!("distinct right inverses among b_0..b_3: {}", distinct);
    let mut units_ok = true;
    for i in 0..4 {
        for j in 0..4 {
            let eij = mul(&mul(&power(&s, i), &e, 0), &power(&l, j), 0);
            units_ok &= top(&eij) == mat(N, |r, c| (r == i && c == j) as i64);
        }
    }
    println!("S^i e L^j is the one-entry matrix E_ij for i, j < 4: {}", yn(units_ok));
    // Matrices over the commutative ring Z/4: every one-sided inverse is two-sided.
    let mut mats: Vec<Mat> = Vec::new();
    for a in 0..4 { for b in 0..4 { for c in 0..4 { for d in 0..4 { mats.push(vec![vec![a, b], vec![c, d]]) } } } }
    let one: Mat = vec![vec![1, 0], vec![0, 1]];
    let mut pairs: Vec<(usize, usize)> = Vec::new();
    for (ia, a) in mats.iter().enumerate() {
        for (ib, b) in mats.iter().enumerate() { if mul(a, b, 4) == one { pairs.push((ia, ib)) } }
    }
    let two_sided = pairs.iter().all(|&(ia, ib)| mul(&mats[ib], &mats[ia], 4) == one);
    let odd_det = mats.iter().map(|a| det(a).rem_euclid(2)).sum::<i64>();
    println!("M_2(Z/4): {} matrices, {} pairs with AB = 1, all with BA = 1: {}", mats.len(), pairs.len(), yn(two_sided));
    println!("matrices with odd determinant: {}; formula 256 x (1/2) x (3/4) = {}", odd_det, 256 * 3 / 8);
    let (a, b): (Mat, Mat) = (vec![vec![1, 2], vec![3, 3]], vec![vec![3, 2], vec![1, 1]]);
    println!("A = {:?}, det {}, B = {:?}: AB = {:?}, BA = {:?}", a, det(&a).rem_euclid(4), b,
             mul(&a, &b, 4), mul(&b, &a, 4));
    // The upper triangular ring T_2(F_5): members (a, b, c) mean [[a, b], [0, c]].
    let mut t: Vec<Tri> = Vec::new();
    for a in 0..P { for b in 0..P { for c in 0..P { t.push((a, b, c)) } } }
    let idem: Vec<Tri> = t.iter().copied().filter(|&u| tm(u, u) == u).collect();
    let cent_idem: Vec<Tri> = idem.iter().copied()
        .filter(|&u| t.iter().all(|&v| tm(u, v) == tm(v, u))).collect();
    println!("T_2(F_{}): {} members, {} idempotents (formula 2 + 2 x {} = {}), central idempotents {:?}",
             P, t.len(), idem.len(), P, 2 + 2 * P, cent_idem);
    let f: Tri = (1, 3, 0);
    let g: Tri = ((1 - f.0).rem_euclid(P), (-f.1).rem_euclid(P), (1 - f.2).rem_euclid(P));
    let mut corners: Vec<usize> = Vec::new();
    for &p in &[f, g] {
        for &q in &[f, g] { corners.push(t.iter().map(|&r| tm(tm(p, r), q)).collect::<HashSet<_>>().len()) }
    }
    println!("Peirce corners for e = [[1, 3], [0, 0]] over F_{}: sizes {:?}, product {}", P, corners,
             corners.iter().product::<usize>());
    let (r, ez): (Mat, Mat) = (vec![vec![2, 5], vec![0, 7]], vec![vec![1, 3], vec![0, 0]]);
    let fz = add(&one, &ez, -1);
    let mut pieces: Vec<Mat> = Vec::new();
    for p in [&ez, &fz] { for q in [&ez, &fz] { pieces.push(mul(&mul(p, &r, 0), q, 0)) } }
    let total = add(&add(&pieces[0], &pieces[1], 1), &add(&pieces[2], &pieces[3], 1), 1);
    println!("over Q, e = {:?}, 1 - e = {:?}, r = {:?}", ez, fz, r);
    println!("ere = {:?}, er(1-e) = {:?}", pieces[0], pieces[1]);
    println!("(1-e)re = {:?}, (1-e)r(1-e) = {:?}; the four add to {:?}", pieces[2], pieces[3], total);
    // Z/6 splits by its central idempotents 3 and 4.
    let z6: Vec<i64> = (0..6).filter(|u| u * u % 6 == *u).collect();
    let mut crt: Vec<i64> = Vec::new();
    for sm in 0..2 { for tm3 in 0..2 { for u in 0..6 { if u % 2 == sm && u % 3 == tm3 { crt.push(u) } } } }
    crt.sort();
    let image: HashSet<(i64, i64)> = (0..6).map(|u| (3 * u % 6, 4 * u % 6)).collect();
    let hom = (0..6).all(|u: i64| (0..6).all(|v: i64|      // products go to products, part by part
        (3 * u * v % 6, 4 * u * v % 6) == (3 * u * 3 * v % 6, 4 * u * 4 * v % 6)));
    println!("Z/6 idempotents {:?}; by remainders mod 2 and mod 3: {:?}", z6, crt);
    println!("r -> (3r, 4r): {} distinct pairs in {{0, 3}} x {{0, 2, 4}}, products kept: {}", image.len(), yn(hom));
    // Q[C_2]: a + bg with g^2 = 1, stored as (a, b); e = (1 + g)/2 is handled as 2e = 1 + g.
    let gm = |u: (i64, i64), v: (i64, i64)| (u.0 * v.0 + u.1 * v.1, u.0 * v.1 + u.1 * v.0);
    let sq = gm((1, 1), (1, 1));
    let grid: Vec<(i64, i64)> = (-3..4).flat_map(|a| (-3..4).map(move |b| (a, b))).collect();
    let split = grid.iter().all(|&u| grid.iter().all(|&v| { let w = gm(u, v);
        ((u.0 + u.1) * (v.0 + v.1), (u.0 - u.1) * (v.0 - v.1)) == (w.0 + w.1, w.0 - w.1) }));
    println!("Q[C_2]: (1 + g)^2 = {} + {}g, twice 1 + g, so e = (1 + g)/2 is idempotent; \
              a + bg -> (a + b, a - b) keeps products: {}", sq.0, sq.1, yn(split));
    // What breaks.
    let (e11, e22): (Mat, Mat) = (vec![vec![1, 0], vec![0, 0]], vec![vec![0, 0], vec![0, 1]]); // keep only E_11 r E_11, E_22 r E_22
    let naive: Vec<(i64, i64)> = [vec![vec![2, 5], vec![0, 7]], vec![vec![2, 0], vec![0, 7]]].iter()
        .map(|m: &Mat| (mul(&mul(&e11, m, 0), &e11, 0)[0][0], mul(&mul(&e22, m, 0), &e22, 0)[1][1])).collect();
    println!("mistake 1: S(Lx) = {:?}, not x: the entry {} is lost", act(&sl, &x), x[0]);
    println!("mistake 2: b_0 x and b_1 x start {} and {}", act(&inverses[0], &x)[0], act(&inverses[1], &x)[0]);
    println!("mistake 3: splitting T by E_11 sends [[2, 5], [0, 7]] and [[2, 0], [0, 7]] to {:?}", naive);
    println!("mistake 4: E_12 squared = {:?}; E_11 E_12 = {:?}, E_12 E_11 = {:?}", tm((0, 1, 0), (0, 1, 0)),
             tm((1, 0, 0), (0, 1, 0)), tm((0, 1, 0), (1, 0, 0)));
    assert!(top(&ls) == top(&i_m) && top(&e) == top(&e00) && distinct == 4);
    assert!(units_ok && two_sided && pairs.len() as i64 == odd_det && odd_det == 96);
    assert!(idem.len() as i64 == 2 + 2 * P && cent_idem == vec![(0, 0, 0), (1, 0, 1)]);
    assert!(corners == vec![5, 5, 1, 5] && total == r && naive[0] == naive[1] && naive[0] == (2, 7));
    assert!(z6 == crt && crt == vec![0, 1, 3, 4] && image.len() == 6 && hom);
    assert!(sq == (2, 2) && split);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
x = [1, 4, 9, 16, 25, 36, 49, 64]
Lx = [4, 9, 16, 25, 36, 49, 64, 81]; Sx = [0, 1, 4, 9, 16, 25, 36, 49]
L(Sx) = [1, 4, 9, 16, 25, 36, 49, 64]; S(Lx) = [0, 4, 9, 16, 25, 36, 49, 64]
LS = 1: yes; SL = 1 - e with e keeping x_0 only: yes; Le = 0: yes
b_0 = S + e L^0: b_0 x = [1, 1, 4, 9, 16, 25, 36, 49]; L b_0 = 1: yes
b_1 = S + e L^1: b_1 x = [4, 1, 4, 9, 16, 25, 36, 49]; L b_1 = 1: yes
b_2 = S + e L^2: b_2 x = [9, 1, 4, 9, 16, 25, 36, 49]; L b_2 = 1: yes
b_3 = S + e L^3: b_3 x = [16, 1, 4, 9, 16, 25, 36, 49]; L b_3 = 1: yes
distinct right inverses among b_0..b_3: 4
S^i e L^j is the one-entry matrix E_ij for i, j < 4: yes
M_2(Z/4): 256 matrices, 96 pairs with AB = 1, all with BA = 1: yes
matrices with odd determinant: 96; formula 256 x (1/2) x (3/4) = 96
A = [[1, 2], [3, 3]], det 1, B = [[3, 2], [1, 1]]: AB = [[1, 0], [0, 1]], BA = [[1, 0], [0, 1]]
T_2(F_5): 125 members, 12 idempotents (formula 2 + 2 x 5 = 12), central idempotents [(0, 0, 0), (1, 0, 1)]
Peirce corners for e = [[1, 3], [0, 0]] over F_5: sizes [5, 5, 1, 5], product 125
over Q, e = [[1, 3], [0, 0]], 1 - e = [[0, -3], [0, 1]], r = [[2, 5], [0, 7]]
ere = [[2, 6], [0, 0]], er(1-e) = [[0, 20], [0, 0]]
(1-e)re = [[0, 0], [0, 0]], (1-e)r(1-e) = [[0, -21], [0, 7]]; the four add to [[2, 5], [0, 7]]
Z/6 idempotents [0, 1, 3, 4]; by remainders mod 2 and mod 3: [0, 1, 3, 4]
r -> (3r, 4r): 6 distinct pairs in {0, 3} x {0, 2, 4}, products kept: yes
Q[C_2]: (1 + g)^2 = 2 + 2g, twice 1 + g, so e = (1 + g)/2 is idempotent; a + bg -> (a + b, a - b) keeps products: yes
mistake 1: S(Lx) = [0, 4, 9, 16, 25, 36, 49, 64], not x: the entry 1 is lost
mistake 2: b_0 x and b_1 x start 1 and 4
mistake 3: splitting T by E_11 sends [[2, 5], [0, 7]] and [[2, 0], [0, 7]] to [(2, 7), (2, 7)]
mistake 4: E_12 squared = (0, 0, 0); E_11 E_12 = (0, 1, 0), E_12 E_11 = (0, 0, 0)
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Jacobson's theorem, the five kinds of Dedekind-finite ring and the central-idempotent splitting, for every ring with a 1.

- Suppose $`ab = 1`$ and $`ac = 1`$ with $`b \neq c`$. Then the gap $`e = 1 - ba`$ is a nonzero idempotent. Every $`b_k = b + ea^k`$ is a right inverse of $`a`$, and no two are equal. So $`a`$ has infinitely many right inverses.
- Take a ring that is finite, left Noetherian, left Artinian or commutative. Then $`ab = 1`$ forces $`ba = 1`$: the ring is Dedekind-finite.
- Take square matrices $`A`$, $`B`$ over a commutative ring $`K`$. Then $`AB = I`$ forces $`BA = I`$.
- Suppose $`e`$ is a central idempotent. Then $`r \mapsto (er, (1 - e)r)`$ is a ring isomorphism onto $`eRe \times (1 - e)R(1 - e)`$.
- Suppose $`R`$ is isomorphic to a product $`R_1 \times R_2`$. Then the element of $`R`$ matching $`(1, 0)`$ is a central idempotent $`e`$, and $`eR`$ matches $`R_1`$.
- The hand computations hold over $`\mathbb{Z}/4`$, in $`T`$, over $`\mathbb{F}_5`$ and in $`\mathbb{Z}/6`$. The first four stream entries of $`S(Lx)`$, $`ex`$ and $`b_2x`$ match the table.

The Python and Rust checks keep the stream windows, the search over all matrix pairs mod 4, and $`\mathbb{Q}[C_2]`$.

```lean
-- Units and idempotents: an element with two different right inverses has infinitely many, finite, Noetherian, Artinian and commutative rings and matrix rings over a commutative ring are Dedekind-finite, and central idempotents are exactly the splittings of a ring into a product of two rings.
import Mathlib.RingTheory.Idempotents
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.RingTheory.Noetherian.Orzech
import Mathlib.LinearAlgebra.Matrix.InvariantBasisNumber
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open Matrix

universe u

theorem pow_mul_pow_eq_one_of_mul_eq_one {R : Type*} [Ring R] {a b : R} (hb : a * b = 1) :
    ∀ n : ℕ, a ^ n * b ^ n = 1
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ, pow_succ', mul_assoc, ← mul_assoc a, hb, one_mul,
      pow_mul_pow_eq_one_of_mul_eq_one hb n]

#print axioms pow_mul_pow_eq_one_of_mul_eq_one

theorem gap_mul_pow_ne {R : Type*} [Ring R] {a b : R} (hb : a * b = 1)
    (he : 1 - b * a ≠ 0) {j k : ℕ} (hjk : j < k) :
    (1 - b * a) * a ^ j ≠ (1 - b * a) * a ^ k := by
  intro h
  obtain ⟨m, rfl⟩ : ∃ m, k = j + m + 1 := ⟨k - j - 1, by omega⟩
  have hae : a * (1 - b * a) = 0 := by
    rw [mul_sub, mul_one, ← mul_assoc, hb, one_mul, sub_self]
  have hidem : (1 - b * a) * (1 - b * a) = 1 - b * a := by
    have hbaba : b * a * (b * a) = b * a := by rw [mul_assoc, ← mul_assoc a, hb, one_mul]
    rw [sub_mul, one_mul, mul_sub, mul_one, hbaba, sub_self, sub_zero]
  have h1 : (1 - b * a) = (1 - b * a) * a ^ (m + 1) := by
    calc (1 - b * a) = (1 - b * a) * (a ^ j * b ^ j) := by
            rw [pow_mul_pow_eq_one_of_mul_eq_one hb, mul_one]
      _ = (1 - b * a) * a ^ (j + m + 1) * b ^ j := by rw [← mul_assoc, h]
      _ = (1 - b * a) * a ^ (m + 1) := by
            rw [show j + m + 1 = (m + 1) + j by omega, pow_add, mul_assoc, mul_assoc,
              pow_mul_pow_eq_one_of_mul_eq_one hb, mul_one]
  apply he
  calc (1 - b * a) = (1 - b * a) * (1 - b * a) := hidem.symm
    _ = (1 - b * a) * a ^ (m + 1) * (1 - b * a) := by rw [← h1]
    _ = 0 := by rw [pow_succ, mul_assoc, mul_assoc, hae, mul_zero, mul_zero]

#print axioms gap_mul_pow_ne

/-- Jacobson's theorem: in a ring `R`, if `a` has two different right inverses `b ≠ c`, then the
gap `e = 1 - ba` is a nonzero idempotent, every `b_k = b + e a^k` is a right inverse of `a`, no
two of the `b_k` are equal, and so `a` has infinitely many right inverses. -/
theorem two_right_inverses_force_infinitely_many {R : Type*} [Ring R] {a b c : R}
    (hb : a * b = 1) (hc : a * c = 1) (hbc : b ≠ c) :
    IsIdempotentElem (1 - b * a) ∧ 1 - b * a ≠ 0 ∧
      (∀ k : ℕ, a * (b + (1 - b * a) * a ^ k) = 1) ∧
      Function.Injective (fun k : ℕ => b + (1 - b * a) * a ^ k) ∧
      Set.Infinite {x : R | a * x = 1} := by
  have hidem : IsIdempotentElem (1 - b * a) := by
    have hbaba : b * a * (b * a) = b * a := by rw [mul_assoc, ← mul_assoc a, hb, one_mul]
    rw [IsIdempotentElem, sub_mul, one_mul, mul_sub, mul_one, hbaba, sub_self, sub_zero]
  have hne : 1 - b * a ≠ 0 := by
    intro h
    have hba : b * a = 1 := (sub_eq_zero.mp h).symm
    apply hbc
    calc b = b * (a * c) := by rw [hc, mul_one]
      _ = c := by rw [← mul_assoc, hba, one_mul]
  have hinv : ∀ k : ℕ, a * (b + (1 - b * a) * a ^ k) = 1 := by
    intro k
    rw [mul_add, hb, ← mul_assoc, mul_sub, mul_one, ← mul_assoc, hb, one_mul, sub_self,
      zero_mul, add_zero]
  have hinj : Function.Injective (fun k : ℕ => b + (1 - b * a) * a ^ k) := by
    intro j k h
    have h' : (1 - b * a) * a ^ j = (1 - b * a) * a ^ k := add_left_cancel h
    rcases lt_trichotomy j k with hjk | hjk | hjk
    · exact absurd h' (gap_mul_pow_ne hb hne hjk)
    · exact hjk
    · exact absurd h'.symm (gap_mul_pow_ne hb hne hjk)
  exact ⟨hidem, hne, hinv, hinj, Set.infinite_of_injective_forall_mem hinj hinv⟩

/-- Five kinds of Dedekind-finite ring, where `ab = 1` forces `ba = 1`: a ring that is finite,
left Noetherian, left Artinian or commutative, and the n by n matrices over any commutative
ring `K`. -/
theorem dedekind_finite_rings :
    (∀ (R : Type u) [Ring R],
      (Finite R ∨ IsNoetherianRing R ∨ IsArtinianRing R ∨ ∀ x y : R, x * y = y * x) →
        IsDedekindFiniteMonoid R) ∧
    (∀ (K : Type u) [CommRing K] (n : ℕ) (A B : Matrix (Fin n) (Fin n) K),
        A * B = 1 → B * A = 1) := by
  refine ⟨fun R _ h => ?_, fun K _ n A B h => mul_eq_one_comm.mp h⟩
  rcases h with h | h | h | h
  · infer_instance
  · infer_instance
  · infer_instance
  · exact ⟨fun {x y} hxy => by rwa [h] at hxy⟩

/-- Central idempotents are exactly the splittings of a ring as a product. If `e` is an
idempotent with `er = re` for every `r`, then `r ↦ (er, (1 - e)r)` is a ring isomorphism from `R`
onto the product of the corner rings `eRe` and `(1 - e)R(1 - e)`. Conversely, every ring
isomorphism `φ : R ≅ R₁ × R₂` comes from one: `e = φ⁻¹(1, 0)` is a central idempotent, and
`φ(er)` is the first part of `φ(r)` with 0 beside it. -/
theorem central_idempotents_split_ring {R : Type*} [Ring R] :
    (∀ (e : R) (he : IsIdempotentElem e), (∀ r : R, e * r = r * e) →
      ∃ φ : R ≃+* he.Corner × he.one_sub.Corner,
        ∀ r : R, (φ r).1.1 = e * r ∧ (φ r).2.1 = (1 - e) * r) ∧
    (∀ (R₁ R₂ : Type*) [Ring R₁] [Ring R₂] (φ : R ≃+* R₁ × R₂),
      IsIdempotentElem (φ.symm (1, 0)) ∧ (∀ r : R, φ.symm (1, 0) * r = r * φ.symm (1, 0)) ∧
        ∀ r : R, φ (φ.symm (1, 0) * r) = ((φ r).1, 0)) := by
  refine ⟨fun e he hc => ?_, fun R₁ R₂ _ _ φ => ?_⟩
  · have hc' : ∀ r : R, (1 - e) * r = r * (1 - e) := fun r => by
      rw [sub_mul, mul_sub, one_mul, mul_one, hc]
    have mem1 : ∀ r : R, e * r ∈ Subsemigroup.corner e := fun r =>
      (Subsemigroup.mem_corner_iff he).mpr
        ⟨by rw [← mul_assoc, he.eq], by rw [mul_assoc, ← hc, ← mul_assoc, he.eq]⟩
    have mem2 : ∀ r : R, (1 - e) * r ∈ Subsemigroup.corner (1 - e) := fun r =>
      (Subsemigroup.mem_corner_iff he.one_sub).mpr
        ⟨by rw [← mul_assoc, he.one_sub.eq], by
          rw [mul_assoc, ← hc', ← mul_assoc, he.one_sub.eq]⟩
    have hef : e * (1 - e) = 0 := by rw [mul_sub, mul_one, he.eq, sub_self]
    have hfe : (1 - e) * e = 0 := by rw [sub_mul, one_mul, he.eq, sub_self]
    let φ : R ≃+* he.Corner × he.one_sub.Corner :=
      { toFun := fun r => (⟨e * r, mem1 r⟩, ⟨(1 - e) * r, mem2 r⟩)
        invFun := fun p => p.1.1 + p.2.1
        left_inv := fun r => by
          show e * r + (1 - e) * r = r
          rw [← add_mul, add_sub_cancel, one_mul]
        right_inv := fun p => by
          obtain ⟨⟨x, hx⟩, ⟨y, hy⟩⟩ := p
          obtain ⟨hx1, -⟩ := (Subsemigroup.mem_corner_iff he).mp hx
          obtain ⟨hy1, -⟩ := (Subsemigroup.mem_corner_iff he.one_sub).mp hy
          have hey : e * y = 0 := by rw [← hy1, ← mul_assoc, hef, zero_mul]
          have hfx : (1 - e) * x = 0 := by rw [← hx1, ← mul_assoc, hfe, zero_mul]
          refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
          · show e * (x + y) = x
            rw [mul_add, hx1, hey, add_zero]
          · show (1 - e) * (x + y) = y
            rw [mul_add, hy1, hfx, zero_add]
        map_mul' := fun r s => by
          refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
          · show e * (r * s) = e * r * (e * s)
            exact (by rw [← mul_assoc, mul_assoc e r e, ← hc r, ← mul_assoc e e r, he.eq,
              mul_assoc] : e * r * (e * s) = e * (r * s)).symm
          · show (1 - e) * (r * s) = (1 - e) * r * ((1 - e) * s)
            exact (by rw [← mul_assoc, mul_assoc (1 - e) r (1 - e), ← hc' r,
              ← mul_assoc (1 - e) (1 - e) r, he.one_sub.eq, mul_assoc] :
              (1 - e) * r * ((1 - e) * s) = (1 - e) * (r * s)).symm
        map_add' := fun r s => by
          refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
          · show e * (r + s) = e * r + e * s
            rw [mul_add]
          · show (1 - e) * (r + s) = (1 - e) * r + (1 - e) * s
            rw [mul_add] }
    exact ⟨φ, fun r => ⟨rfl, rfl⟩⟩
  · have key : ∀ r : R, φ (φ.symm (1, 0) * r) = ((φ r).1, 0) := fun r => by
      rw [map_mul, RingEquiv.apply_symm_apply]
      ext <;> simp
    have key' : ∀ r : R, φ (r * φ.symm (1, 0)) = ((φ r).1, 0) := fun r => by
      rw [map_mul, RingEquiv.apply_symm_apply]
      ext <;> simp
    refine ⟨?_, fun r => φ.injective (by rw [key, key']), key⟩
    rw [IsIdempotentElem, ← map_mul]
    congr 1
    ext <;> simp

-- Matrices over Z/4: A = [[1, 2], [3, 3]] has determinant 1, and B = [[3, 2], [1, 1]] is a
-- two-sided inverse: AB = BA = I.
example : (!![1, 2; 3, 3] : Matrix (Fin 2) (Fin 2) (ZMod 4)).det = 1 := by
  decide
example : (!![1, 2; 3, 3] : Matrix (Fin 2) (Fin 2) (ZMod 4)) * !![3, 2; 1, 1] = 1 ∧
    (!![3, 2; 1, 1] : Matrix (Fin 2) (Fin 2) (ZMod 4)) * !![1, 2; 3, 3] = 1 := by
  decide

-- Peirce corners in T over Q: e = [[1, 3], [0, 0]] is idempotent, 1 - e = [[0, -3], [0, 1]], and
-- r = [[2, 5], [0, 7]] splits as ere + er(1 - e) + (1 - e)re + (1 - e)r(1 - e).
example : (!![1, 3; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) * !![1, 3; 0, 0] = !![1, 3; 0, 0] := by
  rw [Matrix.mul_fin_two]; norm_num
example : (1 : Matrix (Fin 2) (Fin 2) ℚ) - !![1, 3; 0, 0] = !![0, -3; 0, 1] := by
  rw [Matrix.one_fin_two, ← Matrix.ext_iff]; norm_num [Fin.forall_fin_two]
example :
    let e : Matrix (Fin 2) (Fin 2) ℚ := !![1, 3; 0, 0]
    let f : Matrix (Fin 2) (Fin 2) ℚ := !![0, -3; 0, 1]
    let r : Matrix (Fin 2) (Fin 2) ℚ := !![2, 5; 0, 7]
    e * r * e = !![2, 6; 0, 0] ∧ e * r * f = !![0, 20; 0, 0] ∧ f * r * e = !![0, 0; 0, 0] ∧
      f * r * f = !![0, -21; 0, 7] ∧ e * r * e + e * r * f + f * r * e + f * r * f = r := by
  intro e f r
  simp only [e, f, r, Matrix.mul_fin_two, Matrix.of_add_of, Matrix.cons_add_cons]; norm_num

-- In T every [[1, b], [0, 0]] is an idempotent.
example (b : ℚ) : IsIdempotentElem (!![1, b; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) := by
  rw [IsIdempotentElem, Matrix.mul_fin_two]; norm_num

-- T_2(F_5), with [[a, b], [0, c]] stored as (a, b, c): 12 = 2 + 2 x 5 idempotents, and only
-- 0 and 1 are central idempotents.
example : ((Finset.univ : Finset (ZMod 5 × ZMod 5 × ZMod 5)).filter
    fun u => (u.1 * u.1, u.1 * u.2.1 + u.2.1 * u.2.2, u.2.2 * u.2.2) = u).card = 12 := by
  decide
set_option maxRecDepth 100000 in
example : ((Finset.univ : Finset (ZMod 5 × ZMod 5 × ZMod 5)).filter
    fun u => (u.1 * u.1, u.1 * u.2.1 + u.2.1 * u.2.2, u.2.2 * u.2.2) = u ∧
      ∀ v : ZMod 5 × ZMod 5 × ZMod 5, (u.1 * v.1, u.1 * v.2.1 + u.2.1 * v.2.2, u.2.2 * v.2.2) =
        (v.1 * u.1, v.1 * u.2.1 + v.2.1 * u.2.2, v.2.2 * u.2.2)) = {(0, 0, 0), (1, 0, 1)} := by
  decide

-- M_2(Z/4), with [[a, b], [c, d]] stored as (a, b, c, d): 96 matrices have odd determinant ad - bc.
example : ((Finset.univ : Finset (ZMod 4 × ZMod 4 × ZMod 4 × ZMod 4)).filter
    fun u => (u.1 * u.2.2.2 - u.2.1 * u.2.2.1).val % 2 = 1).card = 96 := by
  decide

-- Z/6: the idempotents are 0, 1, 3 and 4, and r ↦ (3r, 4r) is one-to-one.
example : (Finset.univ.filter fun x : ZMod 6 => x * x = x) = {0, 1, 3, 4} := by
  decide
example : ∀ u v : ZMod 6, 3 * u = 3 * v → 4 * u = 4 * v → u = v := by
  decide

-- The stream x = (1, 4, 9, 16, ...) of squares, the left shift L (drop the front), the right shift
-- S (push right, 0 in front) and the gap e (keep only the first entry).
def squares (n : ℕ) : ℚ := ((n : ℚ) + 1) ^ 2
def leftShift (x : ℕ → ℚ) : ℕ → ℚ := fun n => x (n + 1)
def rightShift (x : ℕ → ℚ) : ℕ → ℚ := fun n => if n = 0 then 0 else x (n - 1)
def keepFirst (x : ℕ → ℚ) : ℕ → ℚ := fun n => if n = 0 then x 0 else 0

-- L(Sx) = x, but S(Lx) = (0, 4, 9, 16, ...) has lost x_0 = 1, which is exactly ex = (1, 0, 0, ...).
example : (List.range 4).map (leftShift (rightShift squares)) = [1, 4, 9, 16] := by
  norm_num [leftShift, rightShift, squares, List.range_succ]
example : (List.range 4).map (rightShift (leftShift squares)) = [0, 4, 9, 16] := by
  norm_num [leftShift, rightShift, squares, List.range_succ]
example : (List.range 4).map (fun n => squares n - rightShift (leftShift squares) n) = [1, 0, 0, 0] := by
  norm_num [leftShift, rightShift, squares, List.range_succ]

-- Jacobson's b_2 = S + e L^2 sends x to (9, 1, 4, 9, ...): x_2 = 9 in front, then Sx.
example : (List.range 4).map (fun n => rightShift squares n + keepFirst (leftShift (leftShift squares)) n)
    = [9, 1, 4, 9] := by
  norm_num [leftShift, rightShift, keepFirst, squares, List.range_succ]

#print axioms two_right_inverses_force_infinitely_many
#print axioms dedekind_finite_rings
#print axioms central_idempotents_split_ring
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'pow_mul_pow_eq_one_of_mul_eq_one' depends on axioms: [propext]
'gap_mul_pow_ne' depends on axioms: [propext, Quot.sound]
'two_right_inverses_force_infinitely_many' depends on axioms: [propext, Classical.choice, Quot.sound]
'dedekind_finite_rings' depends on axioms: [propext, Classical.choice, Quot.sound]
'central_idempotents_split_ring' depends on axioms: [propext, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: does order matter in the inverses?** Change `mul(e, power(L, k))` to `mul(power(L, k), e)`. Since $`Le = 0`$, every $`b_k`$ collapses to $`S`$ except $`b_0 = S + e`$; the first assert stops the run.
> - **Guess first: how many idempotents over $`\mathbb{F}_7`$?** Set `P = 7`. The formula says $`2 + 2 \times 7 = 16`$, still only 2 central; the Peirce sizes become 7, 7, 1, 7, and the asserts pinned to 5 stop the run.
> - **Guess first: does $`\mathbb{Z}/6`$ need both idempotents?** In the line that builds `image`, replace `3 * u % 6` by `2 * u % 6`. Since 2 is not idempotent, $`r`$ and $`r + 3`$ land on the same pair, and the $`\mathbb{Z}/6`$ assert stops the run.

---

## The usual mistake

> [!warning]
> **Assuming a one-sided inverse is an inverse.** For square matrices over a field, checking $`AB = I`$ is enough, and that habit is correct there. On the stream it fails: $`LS = 1`$, yet $`S(Lx) = (0, 4, 9, 16, \dots)`$ has lost the 1. Infinite room is what lets $`S`$ be one-to-one without being onto.
>
> - **A right inverse is not unique.** $`b_0`$ and $`b_1`$ both undo $`L`$, yet $`b_0x`$ starts with 1 and $`b_1x`$ with 4. Once there are two, there are infinitely many.
> - **A non-central idempotent does not split the ring.** Cutting $`T`$ by $`E_{11}`$ sends `[[2, 5], [0, 7]]` and `[[2, 0], [0, 7]]` both to (2, 7); the top-right corner is lost.
> - **Many idempotents, one block.** $`T_2(\mathbb{F}_5)`$ has 12 idempotents and 2 central ones, so it is a single block.
> - **Taking $`T`$ for a reduced ring.** $`E_{12}`$ squares to 0, and $`E_{11}E_{12} = E_{12}`$ while $`E_{12}E_{11} = 0`$: idempotents of a non-reduced ring need not be central.

---

## Where you meet it in real life

- **Signal processing.** A delay line is the right shift $`S`$ on a stream of samples, and an advance is the left shift $`L`$. Delay then advance restores the signal; advance then delay erases the first sample. The difference is the idempotent $`e`$ of this card.
- **Numerical linear algebra.** Because matrix rings over a field are Dedekind-finite, a solver that finds $`B`$ with $`AB = I`$ for a square $`A`$ has found the inverse. One product check is enough.
- **Operator theory.** In infinite-dimensional spaces the shift is the basic example of an isometry, a map that keeps lengths, that is not invertible. Von Neumann algebras where every isometry is invertible are called **finite**, the same idea as Dedekind-finite.
- **Representation theory.** Central idempotents split a group algebra into blocks. In $`\mathbb{Q}[C_2]`$, with $`g^2 = 1`$, the element $`e = (1 + g)/2`$ is a central idempotent, since $`(1 + g)^2 = 2 + 2g`$. Sending $`a + bg`$ to $`(a + b, a - b)`$ gives $`\mathbb{Q}[C_2] \cong \mathbb{Q} \times \mathbb{Q}`$; the code checks both.
- **Modular arithmetic.** The Chinese remainder theorem is the splitting of $`\mathbb{Z}/n`$ by its central idempotents, as $`\mathbb{Z}/6 = \mathbb{Z}/2 \times \mathbb{Z}/3`$ by 3 and 4.

> **Say it back**
> An element can have a right inverse without a left inverse: on streams, dropping the front undoes pushing right, but not the other way. If $`ab = 1`$ and $`ba \neq 1`$, the gap $`1 - ba`$ is a nonzero idempotent, and adding it times powers of $`a`$ gives infinitely many right inverses. Finite, Noetherian, Artinian and commutative rings, matrix rings over commutative rings, and reduced rings have no such gap: they are Dedekind-finite. Any idempotent $`e`$ cuts a ring into four corners $`eRe`$, $`eR(1 - e)`$, $`(1 - e)Re`$, $`(1 - e)R(1 - e)`$. When $`e`$ is central the off-diagonal corners vanish, and the ring is a product of two rings.

---

## What this builds on

- [Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md): idempotents in $`T`$, lifting them modulo the radical, and the columns $`TE_{11}`$ and $`TE_{22}`$ that the Peirce corners describe.
- [Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md): one-sided chain conditions, and Hopkins-Levitzki, which makes Artinian rings Noetherian in Step 2.
- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): matrix units $`E_{ij}`$ and their multiplication rule, which Jacobson's $`u_{ij}`$ copy.
- [Rings](../../03-Algebra/09-Rings%20and%20Fields/01-rings.md): rings, units and the integers mod n.
- [The inverse matrix](../../03-Algebra/05-Solving%20Systems/03-inverse-matrix.md): the adjugate formula for an inverse.
- [Determinants](../../03-Algebra/05-Solving%20Systems/04-determinants.md): $`\det(AB) = \det A \det B`$, the step that makes matrix rings Dedekind-finite.

## Where this goes next

- [Von Neumann regular rings](17-von-neumann-regular-rings.md): rings where every element $`a`$ has a weak inverse $`b`$ with $`aba = a`$. Both $`ab`$ and $`ba`$ are then idempotents. The rings where $`b`$ can always be chosen a unit, the unit-regular rings, are Dedekind-finite.

Kaplansky's question stays open: is every group algebra over a field of characteristic p free of one-sided inverses that are not two-sided?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131. Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Section 1 for Dedekind-finite rings and Jacobson's theorem, section 21 for idempotents and the Peirce decomposition.
- Jacobson, N. "Some remarks on one-sided inverses." *Proceedings of the American Mathematical Society* 1 (1950): 352–355. [doi:10.1090/S0002-9939-1950-0036223-1](https://doi.org/10.1090/S0002-9939-1950-0036223-1). The original theorem: two right inverses force infinitely many, through matrix units.
- Lam, T. Y. *Exercises in Classical Ring Theory*, 2nd ed. Problem Books in Mathematics. Springer, 2003. [doi:10.1007/b97448](https://doi.org/10.1007/b97448). Section 1: worked exercises on Dedekind-finite, reduced and abelian rings.
- Shepherdson, J. C. "Inverses and zero divisors in matrix rings." *Proceedings of the London Mathematical Society* (3) 1 (1951): 71–85. [doi:10.1112/plms/s3-1.1.71](https://doi.org/10.1112/plms/s3-1.1.71). A Dedekind-finite ring whose 2 by 2 matrix ring is not Dedekind-finite.
- Elek, G., and E. Szabó. "Sofic groups and direct finiteness." *Journal of Algebra* 280 (2004): 426–434. [doi:10.1016/j.jalgebra.2004.06.023](https://doi.org/10.1016/j.jalgebra.2004.06.023). Kaplansky's direct-finiteness conjecture, his characteristic 0 result, and the proof for sofic groups.
