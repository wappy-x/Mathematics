# Ore localisation and Goldie's theorem: when a noncommutative ring can be given fractions, and why a semiprime left Noetherian ring has a semisimple ring of fractions

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Ore localisation and Goldie's theorem

---

## General Overview

The integers $`\mathbb{Z}`$ sit inside the rationals $`\mathbb{Q}`$: every rational number is a fraction of two integers. Matrices do the same. Every 2 by 2 matrix with rational entries is an integer matrix divided by one whole number: `[[1/2, 1/3], [0, 1]]` is `[[3, 2], [0, 6]]` divided by 6. Any integer matrix with nonzero determinant, such as s = `[[2, 1], [0, 3]]` with determinant 6, becomes invertible once fractions are allowed.

With matrices the order of multiplying matters, so "divide by s" has two meanings. Dividing on the left gives $`s^{-1}a`$; dividing on the right gives $`a s^{-1}`$. For a = `[[1, 0], [1, 2]]` these are different matrices. A ring of fractions written one way, say with every element as $`s^{-1}a`$, must still be able to write $`a s^{-1}`$ in that form. That rewriting is the **Ore condition**. Without it two fractions cannot even be multiplied.

Some rings fail it. In the free algebra $`\mathbb{Q}\langle x, y\rangle`$, the polynomials in two letters that do not commute, no nonzero polynomial is both a left multiple of $`x`$ and a left multiple of $`y`$. So the fraction $`y x^{-1}`$ can never be rewritten as $`s'^{-1}a'`$. Goldie's theorem says which rings get a **semisimple** ring of fractions, one that is a product of matrix rings over **division rings** (rings in which every nonzero element has an inverse): exactly the **semiprime** rings (no nonzero two-sided ideal whose square is zero) that meet two finiteness conditions, both defined in Why it works. Any semiprime left Noetherian ring qualifies.

**A noncommutative ring has a ring of left fractions exactly when every right-hand fraction can be rewritten as a left-hand one (the Ore condition), and Goldie's theorem says a semiprime ring with finite uniform dimension and the chain condition on annihilators passes, with fractions that form a semisimple ring: $`M_2(\mathbb{Z})`$ gives $`M_2(\mathbb{Q})`$.**

**What kind of fact this is:** the Ore condition and the ring of fractions are definitions. Goldie's theorem is a theorem, proved on this card in Why it works, with one lemma and the converse stated and their proofs left to the sources. Ore's construction is a theorem too, sketched in Step 1 with the full check in the sources.

### The picture: the road through Goldie's theorem

```mermaid
flowchart LR
    N["left Noetherian<br/>example: M_2(Z)"] --> G["left Goldie<br/>finite uniform dimension,<br/>chain condition on annihilators"]
    G --> SP["semiprime and left Goldie"]
    SP --> E["regular elements = elements<br/>whose left ideal is essential"]
    E --> O["Ore condition holds<br/>for all regular elements"]
    O --> Q["ring of fractions Q(R)<br/>example: M_2(Q)"]
    Q --> W["Q(R) semisimple:<br/>product of M_n(D)"]
    F["free algebra Q&lt;x, y&gt;<br/>infinite uniform dimension"] -.->|"fails"| G
    T["upper triangular T<br/>J squared is 0"] -.->|"fails"| SP
```

Solid arrows are implications proved or cited on this card. The dotted arrows mark the two rings in "What breaks": each fails one hypothesis, and each loses one conclusion.

---

## The formula

Notation first, in words.

- $`R`$ is a ring with 1 in which $`ab`$ and $`ba`$ may differ. Here $`R = M_2(\mathbb{Z})`$, the 2 by 2 integer matrices.
- An element $`s`$ is **regular** when it is not a zero divisor on either side: $`xs = 0`$ forces $`x = 0`$, and $`sx = 0`$ forces $`x = 0`$. In $`M_2(\mathbb{Z})`$ the regular elements are the matrices with nonzero determinant.
- $`S`$ is a set of regular elements that contains 1 and every product of its members.
- A **left fraction** is $`s^{-1}a`$ with $`s`$ in $`S`$ and $`a`$ in $`R`$: divide by $`s`$ on the left.

The condition that lets fractions exist is one sentence. It is the **left Ore condition**:

```math
\text{for every } a \in R \text{ and } s \in S \text{ there are } s' \in S,\ a' \in R \text{ with } s'a = a's
```

**Read it aloud:** whatever numerator a and denominator s are given, some denominator s′ times a equals some numerator a′ times s.

Multiply $`s'a = a's`$ by $`s'^{-1}`$ on the left and by $`s^{-1}`$ on the right. The result is $`a s^{-1} = s'^{-1}a'`$: a right-hand fraction rewritten as a left-hand one. In the example, s′ = `[[3, 1], [0, 2]]` and a′ = `[[2, 0], [1, 1]]` work, since both products are `[[4, 2], [2, 4]]`.

When the condition holds, the **classical left ring of fractions** $`S^{-1}R`$ exists. Every element of $`S`$ becomes invertible, and every element is one left fraction. Two left fractions multiply by one Ore rewrite in the middle:

```math
(s^{-1}a)(t^{-1}b) = (us)^{-1}(cb) \quad\text{where } ua = ct,\ u \in S,\ c \in R
```

**Read it aloud:** to multiply two left fractions, move the inner denominator t to the far left by the Ore condition, then multiply the denominators together and the numerators together.

When $`S`$ is all the regular elements, $`S^{-1}R`$ is written $`Q(R)`$, the classical left ring of fractions of $`R`$. Goldie's theorem says when it exists and what it looks like:

```math
R \text{ semiprime and left Goldie} \iff Q(R) \text{ exists and } Q(R) \cong M_{n_1}(D_1) \times \cdots \times M_{n_k}(D_k)
```

**Read it aloud:** a ring has no nonzero ideal squaring to zero and satisfies Goldie's two finiteness conditions exactly when its regular elements can all be inverted by left fractions and the result is a finite product of matrix rings over division rings.

The words in it, defined in Why it works Step 3:

- **semiprime:** $`aRa = 0`$ forces $`a = 0`$; equivalently, no nonzero two-sided ideal squares to zero ([Nil and prime radicals](08-nil-and-prime-radicals.md)).
- **left Goldie:** finite uniform dimension (no infinite family of nonzero left ideals whose sum is direct) and the ascending chain condition on left annihilators.
- **semisimple Artinian:** a finite product of matrix rings $`M_n(D)`$ over division rings $`D`$, rings where every nonzero element has a two-sided inverse ([Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md)).

If $`R`$ is also **prime** ($`aRb = 0`$ forces $`a = 0`$ or $`b = 0`$), there is one factor: $`Q(R) \cong M_n(D)`$, and $`n`$ is the uniform dimension of $`R`$. For $`M_2(\mathbb{Z})`$: $`n = 2`$ and $`D = \mathbb{Q}`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | the ring that gets fractions | $`M_2(\mathbb{Z})`$ | — |
| $`S`$ | the denominators: regular elements | integer matrices with nonzero determinant | more denominators, a bigger ring of fractions |
| $`s`$, $`t`$ | two denominators | `[[2, 1], [0, 3]]`, `[[1, 1], [-1, 1]]` | — |
| $`a`$, $`b`$ | two numerators | `[[1, 0], [1, 2]]`, `[[0, 1], [1, 0]]` | the fraction scales with them |
| $`s'`$, $`a'`$ | an Ore witness: $`s'a = a's`$ | `[[3, 1], [0, 2]]`, `[[2, 0], [1, 1]]` | not unique: `6I` and `[[3, -1], [3, 3]]` also work |
| $`u`$, $`c`$ | the witness used to multiply, $`ua = ct`$ | `2I`, `[[1, -1], [3, 1]]` | — |
| $`S^{-1}R`$, $`Q(R)`$ | the classical left ring of fractions | $`M_2(\mathbb{Q})`$ | — |
| $`M_n(D)`$ | n by n matrices over a division ring $`D`$ | $`n = 2`$, $`D = \mathbb{Q}`$ | larger n, more independent left ideals |
| $`\mathrm{udim}\, R`$ | uniform dimension: most nonzero left ideals with a direct sum | 2, the two columns | equals the sum of the $`n_i`$ |
| $`\mathbb{Q}\langle x, y\rangle`$ | the free algebra: polynomials in letters that do not commute | fails Ore: $`Rx \cap Ry = 0`$ | — |
| $`T`$, $`J`$ | upper triangular rational matrices, and its ideal of strictly upper ones | $`J`$ = `[[0, 1], [0, 0]]` | — |
| $`E`$, $`L`$, $`l(X)`$ | in the proof: an essential left ideal, any left ideal, the left annihilator of $`X`$; there $`s`$ names any regular element | $`E`$ = all of $`R`$, $`l(s) = 0`$ | — |

### When it holds

- **Denominators must be regular.** Invert a zero divisor and something dies. $`E_{11}`$ = `[[1, 0], [0, 0]]` has $`E_{22}E_{11} = 0`$, so an inverse of $`E_{11}`$ would force $`E_{22} = 0`$.
- **The Ore condition on the side used.** Left fractions need the left Ore condition. A ring can satisfy it on one side and not the other. A ring that is semiprime Goldie on both sides has fractions on both sides, and they agree.
- **Finite uniform dimension.** The free algebra is a domain but has infinitely many left ideals with a direct sum. Its nonzero elements fail the Ore condition, and it has no ring of fractions of this kind.
- **Semiprime.** Drop it and fractions may exist but are not semisimple. The upper triangular matrices $`T`$ are their own ring of fractions, yet keep the nilpotent ideal $`J`$.
- **Noetherian is more than needed.** Left Noetherian (every left ideal finitely generated) implies left Goldie, but many Goldie rings are not Noetherian.

---

## Why it works

### Step 0: fractions force the Ore condition, and the Ore condition is enough

Suppose a ring of fractions $`S^{-1}R`$ exists: it contains $`R`$, every $`s`$ in $`S`$ is invertible in it, and every element of it is a left fraction. Then $`a s^{-1}`$ is in $`S^{-1}R`$, so it equals some $`s'^{-1}a'`$. Multiply out: $`s'a = a's`$. So the Ore condition is **necessary**.

Ore proved in 1931, for domains, that it is also **sufficient**; the same construction works for any set $`S`$ of regular elements. The one obstacle to multiplying fractions is a denominator stuck in the middle, $`a t^{-1}`$. The Ore condition removes exactly that obstacle.

### Step 1: building the ring

Write down pairs $`(s, a)`$, standing for $`s^{-1}a`$. Two pairs name the same fraction when they agree after the denominators are made equal by one more Ore step. Multiply by the rule in The formula. Add by first giving both fractions a common denominator, again by the Ore condition.

<details>
<summary>Detailed proof: the fraction rule is consistent</summary>

Call $`(s, a)`$ and $`(t, b)`$ equivalent when some $`u, v`$ in $`R`$ give $`us = vt`$ in $`S`$ and $`ua = vb`$. In words: rescale both fractions on the left until the denominators match, and then the numerators match too.

The common denominator exists by the Ore condition: applied to $`s`$ and $`t`$ it gives $`u s = v t`$ with $`u`$ in $`S`$. Then $`us`$ is in $`S`$ because $`S`$ is closed under products.

Transitivity, and independence of the chosen witnesses, use the same move once more, plus regularity: if $`x s = 0`$ for $`s`$ in $`S`$ then $`x = 0`$. This is where a zero divisor in $`S`$ would break the construction.

The ring laws then follow by checking each on representatives. The map $`a \mapsto 1^{-1}a`$ is one-to-one because $`S`$ holds no zero divisors. The full check is section 10 of Lam's lectures and chapter 2 of McConnell and Robson.

</details>

In $`M_2(\mathbb{Z})`$ the witness can be written down at once. The **adjugate** of a 2 by 2 matrix swaps the diagonal and negates the other two entries; it satisfies $`\mathrm{adj}(s)\, s = \det(s)\, I`$. Put

```math
s' = \det(s)\, I, \qquad a' = a\, \mathrm{adj}(s)
```

**Read it aloud:** the new denominator is the determinant times the identity, and the new numerator is a times the adjugate of s.

Then $`a's = a \det(s) = s'a`$, because $`\det(s)\, I`$ commutes with everything. With $`\det s = 6`$: a′ = `[[3, -1], [3, 3]]` and both sides are `[[6, 0], [6, 12]]`. The search in the code finds the smaller witness s′ = `[[3, 1], [0, 2]]`, of determinant 6.

### Step 2: for a domain, the Ore condition says any two left ideals meet

A **domain** is a ring where $`ab = 0`$ forces $`a = 0`$ or $`b = 0`$. Take $`S`$ to be every nonzero element. Then $`s'a = a's \neq 0`$ is a nonzero element of $`Ra`$ and of $`Rs`$. So the left Ore condition says exactly this: **any two nonzero left ideals meet**.

The free algebra breaks it. Every word in $`Rx`$ ends in $`x`$, and every word in $`Ry`$ ends in $`y`$. A sum of words ending in $`x`$ equals a sum ending in $`y`$ only if both are 0. So $`Rx \cap Ry = 0`$, and $`y x^{-1}`$ has no left form. Reading first letters instead gives $`xR \cap yR = 0`$, so right fractions fail too.

It fails badly. The left ideals $`Ry`$, $`Ryx`$, $`Ryx^2`$, … have words ending in $`y`$ followed by exactly 0, 1, 2, … copies of $`x`$. No word lies in two of them, so their sum is direct. That is an infinite **uniform dimension**, the quantity Goldie's hypotheses keep finite.

In a commutative ring the condition is free: take $`s' = s`$ and $`a' = a`$. The code shows the contrast: with commuting $`x`$ and $`y`$, $`xa = yb`$ has the nonzero solution $`a = y`$, $`b = x`$.

<details>
<summary>The free algebra does embed in a division ring, just not by Ore fractions</summary>

The free algebra sits inside a division ring, Cohn's "free field", built by inverting matrices rather than single elements; its elements are not all of the form $`s^{-1}a`$. Some domains embed in no division ring at all: Malcev gave the first example in 1937.

</details>

### Step 3: Goldie's hypotheses, defined

Four definitions carry the proof.

- An **essential** left ideal $`E`$ meets every nonzero left ideal in a nonzero element. In $`\mathbb{Z}`$, the ideal $`6\mathbb{Z}`$ is essential: it meets every nonzero $`n\mathbb{Z}`$, for instance in $`6n`$.
- The **uniform dimension** $`\mathrm{udim}\, R`$ is the largest number of nonzero left ideals whose sum is direct, meaning no element has two ways of being written. For $`M_2(\mathbb{Z})`$ it is 2: the first-column matrices and the second-column matrices. A left ideal $`RA`$ holds the matrices whose rows are combinations of $`A`$'s rows, so three such ideals with rows (1, 0), (0, 1) and (1, 1) cannot sum directly in a plane of rows.
- The **left annihilator** of a set $`X`$ is $`l(X) = \{r : rx = 0 \text{ for all } x \in X\}`$, the elements that kill $`X`$ from the left.
- The **ascending chain condition on left annihilators**: every increasing chain $`l(X_1) \subseteq l(X_2) \subseteq \cdots`$ stops.

A ring is **left Goldie** when it has finite uniform dimension and the chain condition on left annihilators. A left Noetherian ring has the ascending chain condition on every left ideal, which gives both ([Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md)).

### Step 4: a regular element generates an essential left ideal

Let $`s`$ be regular and suppose a left ideal $`L`$ meets $`Rs`$ only in 0. Then $`L`$, $`Ls`$, $`Ls^2`$, … sum directly.

Here is why. Suppose $`l_0 + l_1 s + \cdots + l_n s^n = 0`$ with each $`l_i`$ in $`L`$. Then $`l_0 = -(l_1 + \cdots + l_n s^{n-1})s`$ lies in $`L \cap Rs = 0`$. Cancel one $`s`$ on the right, which regularity allows, and repeat.

Finite uniform dimension forbids an infinite direct sum, so $`L = 0`$. Hence **$`Rs`$ is essential.** In the free algebra this step is exactly what fails: $`Rx`$ misses $`Ry`$.

### Step 5: an essential left ideal contains a regular element

This is the converse, and it is where semiprime is used. The proof's shape:

1. A semiprime ring with the chain condition on left annihilators has no nonzero **nil** left ideal (one made only of nilpotent elements, elements with some power equal to 0). This is the lemma inside Levitzki's theorem ([Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md), Step 4). It only picks an element with a maximal left annihilator, so the chain condition on left annihilators is all it needs, and the nonzero a with $`aRa = 0`$ that it finds cannot exist in a semiprime ring.
2. For a non-nilpotent $`a`$, the chain $`l(a) \subseteq l(a^2) \subseteq \cdots`$ stops at some $`b = a^m`$. Then $`l(b) \cap Rb = 0`$.
3. Inside an essential $`E`$, pick such elements $`b_1, b_2, \ldots`$, each one killing all the earlier ones from the left. Their left ideals sum directly, so finite uniform dimension stops the list.
4. Their sum $`s`$ has $`l(s) = 0`$, and a second lemma upgrades this to full regularity.

<details>
<summary>Detailed proof of points 2 to 4</summary>

Point 2. If $`xb`$ lies in $`l(b)`$, then $`xb^2 = 0`$, so $`x`$ is in $`l(b^2) = l(b)`$, so $`xb = 0`$. Hence $`l(b) \cap Rb = 0`$.

Point 3. Pick $`b_1`$ in $`E`$ as in point 2; $`E`$ is not nil by point 1. While $`L_k = l(b_1) \cap \cdots \cap l(b_k) \cap E`$ is nonzero, it is not nil, so pick $`b_{k+1}`$ in it as in point 2. Suppose $`r_1 b_1 + \cdots + r_k b_k = 0`$. Multiply on the right by $`b_1`$. Every later $`b_j`$ kills $`b_1`$, so $`r_1 b_1^2 = 0`$. Then $`r_1 b_1`$ lies in $`l(b_1) \cap Rb_1 = 0`$. Repeat for $`b_2`$, and so on: the sum is direct.

Point 4. Finite uniform dimension stops the list at some $`n`$ with $`L_n = 0`$. Since $`E`$ is essential and $`l(b_1) \cap \cdots \cap l(b_n)`$ meets $`E`$ only in 0, that intersection is 0. Let $`s = b_1 + \cdots + b_n`$. If $`xs = 0`$, the direct sum forces every $`xb_i = 0`$, so $`x = 0`$. That $`l(s) = 0`$ also gives $`sx = 0 \Rightarrow x = 0`$ in a semiprime left Goldie ring is a lemma in all three books cited.

</details>

So in a semiprime left Goldie ring: **a left ideal is essential exactly when it contains a regular element.**

### Step 6: the Ore condition follows

Take $`a`$ in $`R`$ and $`s`$ regular. Collect the elements that carry $`a`$ into $`Rs`$:

```math
E = \{\, x \in R : xa \in Rs \,\}
```

**Read it aloud:** E is every x for which x times a is a multiple of s on the left.

$`E`$ is a left ideal, and it is essential. Take a nonzero left ideal $`L`$. If $`La = 0`$, then $`L`$ lies inside $`E`$. Otherwise $`La`$ is a nonzero left ideal, so it meets the essential $`Rs`$ (Step 4) in some nonzero $`xa`$, and that $`x`$ is in $`L \cap E`$.

By Step 5, $`E`$ contains a regular $`s'`$. Then $`s'a`$ lies in $`Rs`$: $`s'a = a's`$ for some $`a'`$. That is the left Ore condition, so $`Q(R)`$ exists.

### Step 7: the ring of fractions is semisimple

A ring is semisimple when every left ideal has a complement: another left ideal with which it sums directly to the whole ring. Take a left ideal $`I`$ of $`Q(R)`$ and set $`L = I \cap R`$.

1. Choose a left ideal $`K`$ of $`R`$ maximal with $`L \cap K = 0`$. Then $`L \oplus K`$ is essential in $`R`$.
2. By Step 5 it contains a regular $`s`$, which is invertible in $`Q(R)`$. So $`Q(R)L + Q(R)K`$ contains 1 and is all of $`Q(R)`$.
3. Clearing denominators by the Ore condition shows $`Q(R)L \cap Q(R)K = 0`$, and $`Q(R)L = I`$.

So $`I \oplus Q(R)K = Q(R)`$. Every left ideal of $`Q(R)`$ is a direct summand, and [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md) turns that into a product of matrix rings $`M_{n_i}(D_i)`$.

If $`R`$ is prime, $`Q(R)`$ is prime too, and a product of two or more rings is never prime. So $`Q(R) \cong M_n(D)`$, with $`n = \mathrm{udim}\, R`$. Conversely, if $`Q(R)`$ exists and is semisimple, $`R`$ is semiprime and left Goldie (Lam, section 11; not proved here), so the theorem is an "exactly when".

### Step 8: the example, start to finish

$`M_2(\mathbb{Z})`$ is left Noetherian, since its left ideals are subgroups of $`\mathbb{Z}^4`$. It is prime, because its ideals are $`M_2(n\mathbb{Z})`$ ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)). Its regular elements are the matrices with nonzero determinant: a matrix of determinant 0 is killed by its own adjugate.

Every rational matrix is a left fraction: clear its denominators with one whole number $`d`$, so $`q = (dI)^{-1}(dq)`$. So $`Q(M_2(\mathbb{Z})) = M_2(\mathbb{Q})`$, which is $`M_n(D)`$ with $`n = 2`$ and $`D = \mathbb{Q}`$, exactly as Goldie's theorem predicts.

---

## Worked numbers, by hand

The fraction $`(s^{-1}a)(t^{-1}b)`$ in $`M_2(\mathbb{Q})`$, computed inside $`M_2(\mathbb{Z})`$ by one Ore rewrite.

| Step | Arithmetic | Value |
| --- | --- | --- |
| denominator and numerator | s = `[[2, 1], [0, 3]]`, det 6; a = `[[1, 0], [1, 2]]` | given |
| the two quotients differ | $`a s^{-1}`$ against $`s^{-1}a`$ | `[[1/2, -1/6], [1/2, 1/2]]` against `[[1/3, -1/3], [1/3, 2/3]]` |
| Ore witness by formula | s′ = 6I, a′ = a adj(s) = `[[3, -1], [3, 3]]` | s′a = a′s = `[[6, 0], [6, 12]]` |
| Ore witness by search | s′ = `[[3, 1], [0, 2]]`, a′ = `[[2, 0], [1, 1]]` | s′a = a′s = `[[4, 2], [2, 4]]` |
| second fraction | t = `[[1, 1], [-1, 1]]`, b = `[[0, 1], [1, 0]]` | given |
| move t left | u = 2I, c = a adj(t) = `[[1, -1], [3, 1]]`, so ua = ct | witness found |
| multiply | $`(us)^{-1}(cb)`$ | **`[[-1/3, 0], [1/6, 1/2]]`** |
| check over Q | $`(s^{-1}a)(t^{-1}b)`$ directly | `[[-1/3, 0], [1/6, 1/2]]` |

The product of two left fractions is again one left fraction, and the Ore rewrite produced it using only integer matrices.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Put a zero divisor in $`S`$: invert $`E_{11}`$ | $`E_{22}E_{11}`$ = `[[0, 0], [0, 0]]`, so $`E_{22}`$ would become 0 | an inverse cancels, and cancelling a zero divisor kills elements |
| Drop finite uniform dimension: $`\mathbb{Q}\langle x, y\rangle`$ | of 729 pairs, only a = b = 0 solves xa = yb, or ax = by; $`Ryx^i`$, i = 0..4: 15 sample words, rank 15, no word shared | the domain fails Ore, so $`yx^{-1}`$ has no left form |
| Drop semiprime: the triangular ring $`T`$ | 80 regular, all 80 invertible in $`T`$; $`J^2`$ = `[[0, 0], [0, 0]]` | $`T`$ is its own ring of fractions, but $`J`$ survives, so it is not semisimple |
| Take s′ = s and a′ = a | sa = `[[3, 2], [3, 6]]`, as = `[[2, 1], [2, 7]]` | the commutative witness fails when order matters |

The code prints every row.

---

## Code, from first principles, and it actually runs

The programs use exact fractions and no imported algebra, and reach each claim by two independent roads:

- the Ore witness, by the adjugate formula and by brute-force search;
- the product of two fractions, by the Ore rewrite and by direct rational arithmetic;
- regular elements of $`M_2(\mathbb{Z})`$, by determinant and by searching for zero-divisor partners;
- the free algebra's failure, by exact rank and by brute force, with commuting letters as a control;
- regular elements of $`T`$, by search and by the diagonal.

### Python

```python
# Ore localisation and Goldie's theorem -- the check behind the card.
# Standard library only; Fraction is exact rational arithmetic, nothing more.
# Matrices are 2 by 2 lists of rows.  Free-algebra elements are dicts word -> coefficient.
from fractions import Fraction as Fr
from itertools import product

def mul(A, B):
    return [[A[i][0] * B[0][j] + A[i][1] * B[1][j] for j in range(2)] for i in range(2)]

def det(A):
    return A[0][0] * A[1][1] - A[0][1] * A[1][0]

def adj(A):                                        # adjugate: adj(A) A = A adj(A) = det(A) I
    return [[A[1][1], -A[0][1]], [-A[1][0], A[0][0]]]

def inv(A):                                        # inverse over Q, from the adjugate
    return [[Fr(x, det(A)) for x in row] for row in adj(A)]

def sc(c, A):
    return [[c * x for x in row] for row in A]

def show(A):
    return "[" + ", ".join("[" + ", ".join(str(x) for x in row) + "]" for row in A) + "]"

def rank(rows):                                    # Gaussian elimination over Q, exact
    rows, r = [[Fr(x) for x in row] for row in rows], 0
    for c in range(len(rows[0]) if rows else 0):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c] / rows[r][c]
                rows[i] = [u - f * v for u, v in zip(rows[i], rows[r])]
        r += 1
    return r

def pmul(f, g, commute=False):                     # multiply free-algebra elements
    out = {}
    for u, a in f.items():
        for v, b in g.items():
            w = "".join(sorted(u + v)) if commute else u + v
            out[w] = out.get(w, 0) + a * b
    return {w: c for w, c in out.items() if c != 0}

def words(n):                                      # all words in x, y of length <= n, shortest first
    out, layer = [""], [""]
    for _ in range(n):
        layer = [w + c for w in layer for c in "xy"]
        out += layer
    return out

def yn(claim):
    return "yes" if claim else "no"

# 1. M_2(Z) inside M_2(Q): move a denominator from the right to the left
s, a = [[2, 1], [0, 3]], [[1, 0], [1, 2]]
d = det(s)
s1, a1 = sc(d, [[1, 0], [0, 1]]), mul(a, adj(s))   # road one: s' = det(s) I, a' = a adj(s)
q = mul(a, inv(s))
print(f"s = {show(s)}, det s = {d}; a = {show(a)}")
print(f"a s^-1 = {show(q)};  s^-1 a = {show(mul(inv(s), a))}")
print(f"road one: s' = {show(s1)}, a' = {show(a1)}; s'a = {show(mul(s1, a))}, a's = {show(mul(a1, s))}")
key, best = None, None                             # road two: search s' with entries -6..6
for e in product(range(-6, 7), repeat=4):          # smallest |det|, then entries, then fewest signs
    t = [[e[0], e[1]], [e[2], e[3]]]
    if det(t) != 0 and all(x.denominator == 1 for row in mul(t, q) for x in row):
        k = (abs(det(t)), max(map(abs, e)), det(t) < 0, sum(x < 0 for x in e), e)
        if key is None or k < key:
            key, best = k, t
a2 = [[int(x) for x in row] for row in mul(best, q)]
print(f"road two, search: s' = {show(best)}, det {det(best)}, a' = {show(a2)}; s'a = {show(mul(best, a))}, a's = {show(mul(a2, s))}")
t, b = [[1, 1], [-1, 1]], [[0, 1], [1, 0]]         # product of two left fractions
u, c = sc(det(t), [[1, 0], [0, 1]]), mul(a, adj(t))
ore_prod = mul(inv(mul(u, s)), mul(c, b))
direct = mul(mul(inv(s), a), mul(inv(t), b))
print(f"(s^-1 a)(t^-1 b) with t = {show(t)}, b = {show(b)}: Ore rewrite u = {show(u)}, c = {show(c)}")
print(f"  (us)^-1 (cb) = {show(ore_prod)};  direct over Q = {show(direct)}")
qq = [[Fr(1, 2), Fr(1, 3)], [Fr(0), Fr(1)]]        # every rational matrix is a left fraction
print(f"{show(qq)} = (6I)^-1 {show(sc(6, qq))}")
box = [[[e[0], e[1]], [e[2], e[3]]] for e in product(range(-2, 3), repeat=4)]
zero = [[0, 0], [0, 0]]
zd = [m for m in box if any(x != zero and (mul(x, m) == zero or mul(m, x) == zero) for x in box)]
sing = [m for m in box if det(m) == 0]
print(f"M_2(Z), entries -2..2: {len(box)} matrices, {len(sing)} with det 0, {len(zd)} zero divisors in the box")
rows3 = [[1, 0], [0, 1], [1, 1]]                   # (1, 1) = (1, 0) + (0, 1)
print(f"left ideals R A, A with one row (1,0), (0,1), (1,1): rows have rank {rank(rows3)}, so these three do not sum directly")

# 2. The free algebra Q<x, y>: x R and y R meet only in 0
W2, W3 = words(2), words(3)
def matrix(cols):
    return [[col.get(w, 0) for col in cols] for w in W3]
right = [{"x" + w: 1} for w in W2] + [{"y" + w: -1} for w in W2]
left = [{w + "x": 1} for w in W2] + [{w + "y": -1} for w in W2]
print(f"(a, b) -> xa - yb on words of length <= 2: {2 * len(W2)} unknowns, rank {rank(matrix(right))}")
print(f"(a, b) -> ax - by on words of length <= 2: {2 * len(W2)} unknowns, rank {rank(matrix(left))}")
W1 = words(1)
coef = list(product((-1, 0, 1), repeat=3))
def solutions(commute, side):
    n = 0
    for ca, cb in product(coef, coef):
        f = {w: k for w, k in zip(W1, ca) if k}
        g = {w: k for w, k in zip(W1, cb) if k}
        lhs = pmul({"x": 1}, f, commute) if side == "R" else pmul(f, {"x": 1}, commute)
        rhs = pmul({"y": 1}, g, commute) if side == "R" else pmul(g, {"y": 1}, commute)
        n += lhs == rhs
    return n
sr, sl, sc_ = solutions(False, "R"), solutions(False, "L"), solutions(True, "R")
print(f"brute force, coefficients -1..1 on 1, x, y: {len(coef) ** 2} pairs; xa = yb {sr}, ax = by {sl}; commuting x, y: {sc_}")
chain = [{w + "y" + "x" * i: 1} for i in range(5) for w in W1]
W7 = words(6)
print(f"left ideals R y x^i, i = 0..4, sampled by w y x^i with w = 1, x, y: {len(chain)} words, rank {rank([[col.get(w, 0) for col in chain] for w in W7])}, no word shared")

# 3. The house example T: upper triangular, Artinian, not semiprime
tri = [[[e[0], e[1]], [0, e[2]]] for e in product(range(-2, 3), repeat=3)]
tzd = [m for m in tri if any(x != zero and (mul(x, m) == zero or mul(m, x) == zero) for x in tri)]
unit = [m for m in tri if m[0][0] * m[1][1] != 0]
J = [[0, 1], [0, 0]]
JTJ = [mul(mul(J, e), J) for e in ([[1, 0], [0, 0]], J, [[0, 0], [0, 1]])]
print(f"T, entries -2..2: {len(tri)} matrices, {len(tri) - len(tzd)} regular, {len(unit)} invertible in T")
print(f"J = {show(J)}: J^2 = {show(mul(J, J))}; J T J = 0 on the basis: {yn(all(m == zero for m in JTJ))}")
print(f"mistake, take s' = s and a' = a: s a = {show(mul(s, a))}, a s = {show(mul(a, s))}")
print(f"mistake, invert E11 = [[1, 0], [0, 0]]: E22 E11 = {show(mul([[0, 0], [0, 1]], [[1, 0], [0, 0]]))}, so E22 would be 0")

assert mul(s1, a) == mul(a1, s) and mul(best, a) == mul(a2, s)          # both witnesses satisfy s'a = a's
assert abs(det(best)) == abs(d)                                        # search finds |det s'| = |det s|
assert rank(rows3) == 2                                                # three rows in a plane: not direct
assert ore_prod == direct                                               # Ore product = rational product
assert sorted(map(str, zd)) == sorted(map(str, sing))                   # regular <=> det != 0
assert rank(matrix(right)) == 2 * len(W2) and rank(matrix(left)) == 2 * len(W2)
assert sr == 1 and sl == 1 and sc_ == 3                                 # free: only zero; commuting: 3
assert rank([[col.get(w, 0) for col in chain] for w in W7]) == len(chain)
assert len(tri) - len(tzd) == len(unit) == 80 and mul(J, J) == zero
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
s = [[2, 1], [0, 3]], det s = 6; a = [[1, 0], [1, 2]]
a s^-1 = [[1/2, -1/6], [1/2, 1/2]];  s^-1 a = [[1/3, -1/3], [1/3, 2/3]]
road one: s' = [[6, 0], [0, 6]], a' = [[3, -1], [3, 3]]; s'a = [[6, 0], [6, 12]], a's = [[6, 0], [6, 12]]
road two, search: s' = [[3, 1], [0, 2]], det 6, a' = [[2, 0], [1, 1]]; s'a = [[4, 2], [2, 4]], a's = [[4, 2], [2, 4]]
(s^-1 a)(t^-1 b) with t = [[1, 1], [-1, 1]], b = [[0, 1], [1, 0]]: Ore rewrite u = [[2, 0], [0, 2]], c = [[1, -1], [3, 1]]
  (us)^-1 (cb) = [[-1/3, 0], [1/6, 1/2]];  direct over Q = [[-1/3, 0], [1/6, 1/2]]
[[1/2, 1/3], [0, 1]] = (6I)^-1 [[3, 2], [0, 6]]
M_2(Z), entries -2..2: 625 matrices, 129 with det 0, 129 zero divisors in the box
left ideals R A, A with one row (1,0), (0,1), (1,1): rows have rank 2, so these three do not sum directly
(a, b) -> xa - yb on words of length <= 2: 14 unknowns, rank 14
(a, b) -> ax - by on words of length <= 2: 14 unknowns, rank 14
brute force, coefficients -1..1 on 1, x, y: 729 pairs; xa = yb 1, ax = by 1; commuting x, y: 3
left ideals R y x^i, i = 0..4, sampled by w y x^i with w = 1, x, y: 15 words, rank 15, no word shared
T, entries -2..2: 125 matrices, 80 regular, 80 invertible in T
J = [[0, 1], [0, 0]]: J^2 = [[0, 0], [0, 0]]; J T J = 0 on the basis: yes
mistake, take s' = s and a' = a: s a = [[3, 2], [3, 6]], a s = [[2, 1], [2, 7]]
mistake, invert E11 = [[1, 0], [0, 0]]: E22 E11 = [[0, 0], [0, 0]], so E22 would be 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Ore localisation and Goldie's theorem -- the same check as the Python, in Rust.
// No crates.  Fr is an exact fraction on i128 with checked arithmetic, so overflow stops the run.
// Matrices are 2 by 2 arrays of rows.  Free-algebra elements are maps word -> coefficient.
use std::collections::BTreeMap;

#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
impl Fr {
    fn new(n: i128, d: i128) -> Fr {
        let g = gcd(n, d) * d.signum();
        Fr { n: n / g, d: d / g }
    }
    fn i(n: i128) -> Fr { Fr { n, d: 1 } }
    fn add(self, o: Fr) -> Fr {
        Fr::new(self.n.checked_mul(o.d).unwrap() + o.n.checked_mul(self.d).unwrap(), self.d.checked_mul(o.d).unwrap())
    }
    fn mul(self, o: Fr) -> Fr { Fr::new(self.n.checked_mul(o.n).unwrap(), self.d.checked_mul(o.d).unwrap()) }
    fn neg(self) -> Fr { Fr { n: -self.n, d: self.d } }
    fn div(self, o: Fr) -> Fr { self.mul(Fr::new(o.d, o.n)) }
}
fn fs(x: Fr) -> String { if x.d == 1 { format!("{}", x.n) } else { format!("{}/{}", x.n, x.d) } }

type M = [[Fr; 2]; 2];
fn m(a: [[i128; 2]; 2]) -> M { [[Fr::i(a[0][0]), Fr::i(a[0][1])], [Fr::i(a[1][0]), Fr::i(a[1][1])]] }
fn mul(a: &M, b: &M) -> M {
    let e = |i: usize, j: usize| a[i][0].mul(b[0][j]).add(a[i][1].mul(b[1][j]));
    [[e(0, 0), e(0, 1)], [e(1, 0), e(1, 1)]]
}
fn det(a: &M) -> Fr { a[0][0].mul(a[1][1]).add(a[0][1].mul(a[1][0]).neg()) }
fn adj(a: &M) -> M { [[a[1][1], a[0][1].neg()], [a[1][0].neg(), a[0][0]]] }   // adj(A) A = det(A) I
fn sc(c: Fr, a: &M) -> M { [[c.mul(a[0][0]), c.mul(a[0][1])], [c.mul(a[1][0]), c.mul(a[1][1])]] }
fn inv(a: &M) -> M { sc(Fr::i(1).div(det(a)), &adj(a)) }
fn show(a: &M) -> String { format!("[[{}, {}], [{}, {}]]", fs(a[0][0]), fs(a[0][1]), fs(a[1][0]), fs(a[1][1])) }
fn integral(a: &M) -> bool { a.iter().flatten().all(|x| x.d == 1) }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }

fn rank(rows: Vec<Vec<i128>>) -> usize {                 // Gaussian elimination over Q, exact
    let mut rows: Vec<Vec<Fr>> = rows.iter().map(|r| r.iter().map(|&x| Fr::i(x)).collect()).collect();
    let mut r = 0;
    for c in 0..rows[0].len() {
        let p = match (r..rows.len()).find(|&i| rows[i][c].n != 0) { Some(p) => p, None => continue };
        rows.swap(r, p);
        for i in 0..rows.len() {
            if i != r && rows[i][c].n != 0 {
                let f = rows[i][c].div(rows[r][c]);
                let piv = rows[r].clone();
                for (u, v) in rows[i].iter_mut().zip(piv) { *u = u.add(f.mul(v).neg()) }
            }
        }
        r += 1;
    }
    r
}

type P = BTreeMap<String, i128>;
fn pmul(f: &P, g: &P, commute: bool) -> P {                // multiply free-algebra elements
    let mut out = P::new();
    for (u, a) in f {
        for (v, b) in g {
            let mut w = format!("{}{}", u, v);
            if commute { let mut cs: Vec<char> = w.chars().collect(); cs.sort(); w = cs.into_iter().collect() }
            *out.entry(w).or_insert(0) += a * b;
        }
    }
    out.retain(|_, c| *c != 0);
    out
}
fn words(n: usize) -> Vec<String> {                       // all words in x, y of length <= n, shortest first
    let (mut out, mut layer) = (vec![String::new()], vec![String::new()]);
    for _ in 0..n {
        layer = layer.iter().flat_map(|w| ["x", "y"].map(|c| format!("{}{}", w, c))).collect();
        out.extend(layer.clone());
    }
    out
}
fn one(w: String, c: i128) -> P { P::from([(w, c)]) }
fn matrix(cols: &[P], rows: &[String]) -> Vec<Vec<i128>> {
    rows.iter().map(|w| cols.iter().map(|c| *c.get(w).unwrap_or(&0)).collect()).collect()
}
fn solutions(w1: &[String], coef: &[[i128; 3]], commute: bool, right: bool) -> usize {
    let (x, y) = (one("x".into(), 1), one("y".into(), 1));
    let mut n = 0;
    for ca in coef {
        for cb in coef {
            let mk = |c: &[i128; 3]| -> P { w1.iter().cloned().zip(c.iter().copied()).filter(|p| p.1 != 0).collect() };
            let (f, g) = (mk(ca), mk(cb));
            let (l, r) = if right { (pmul(&x, &f, commute), pmul(&y, &g, commute)) } else { (pmul(&f, &x, commute), pmul(&g, &y, commute)) };
            if l == r { n += 1 }
        }
    }
    n
}

fn main() {
    // 1. M_2(Z) inside M_2(Q): move a denominator from the right to the left
    let (s, a) = (m([[2, 1], [0, 3]]), m([[1, 0], [1, 2]]));
    let d = det(&s);
    let (s1, a1) = (sc(d, &m([[1, 0], [0, 1]])), mul(&a, &adj(&s)));  // road one: s' = det(s) I, a' = a adj(s)
    let q = mul(&a, &inv(&s));
    println!("s = {}, det s = {}; a = {}", show(&s), fs(d), show(&a));
    println!("a s^-1 = {};  s^-1 a = {}", show(&q), show(&mul(&inv(&s), &a)));
    println!("road one: s' = {}, a' = {}; s'a = {}, a's = {}", show(&s1), show(&a1), show(&mul(&s1, &a)), show(&mul(&a1, &s)));
    let (mut key, mut best): (Option<(i128, i128, bool, usize, [i128; 4])>, M) = (None, s1);  // road two: search s' in -6..6
    for e0 in -6..7 { for e1 in -6..7 { for e2 in -6..7 { for e3 in -6..7 {
        let e = [e0, e1, e2, e3];
        let t = m([[e0, e1], [e2, e3]]);
        let dt = det(&t).n;
        if dt != 0 && integral(&mul(&t, &q)) {
            let k = (dt.abs(), e.iter().map(|x: &i128| x.abs()).max().unwrap(), dt < 0, e.iter().filter(|&&x| x < 0).count(), e);
            if key.map_or(true, |kk| k < kk) { key = Some(k); best = t }
        }
    }}}}
    let a2 = mul(&best, &q);
    println!("road two, search: s' = {}, det {}, a' = {}; s'a = {}, a's = {}", show(&best), fs(det(&best)), show(&a2), show(&mul(&best, &a)), show(&mul(&a2, &s)));
    let (t, b) = (m([[1, 1], [-1, 1]]), m([[0, 1], [1, 0]]));      // product of two left fractions
    let (u, c) = (sc(det(&t), &m([[1, 0], [0, 1]])), mul(&a, &adj(&t)));
    let ore_prod = mul(&inv(&mul(&u, &s)), &mul(&c, &b));
    let direct = mul(&mul(&inv(&s), &a), &mul(&inv(&t), &b));
    println!("(s^-1 a)(t^-1 b) with t = {}, b = {}: Ore rewrite u = {}, c = {}", show(&t), show(&b), show(&u), show(&c));
    println!("  (us)^-1 (cb) = {};  direct over Q = {}", show(&ore_prod), show(&direct));
    let qq = [[Fr::new(1, 2), Fr::new(1, 3)], [Fr::i(0), Fr::i(1)]];  // every rational matrix is a left fraction
    println!("{} = (6I)^-1 {}", show(&qq), show(&sc(Fr::i(6), &qq)));
    let mut bx: Vec<M> = Vec::new();
    for e0 in -2..3 { for e1 in -2..3 { for e2 in -2..3 { for e3 in -2..3 { bx.push(m([[e0, e1], [e2, e3]])) }}}}
    let zero = m([[0, 0], [0, 0]]);
    let is_zd = |mm: &M, set: &Vec<M>| set.iter().any(|x| *x != zero && (mul(x, mm) == zero || mul(mm, x) == zero));
    let zd: Vec<M> = bx.iter().filter(|mm| is_zd(mm, &bx)).cloned().collect();
    let sing: Vec<M> = bx.iter().filter(|mm| det(mm).n == 0).cloned().collect();
    println!("M_2(Z), entries -2..2: {} matrices, {} with det 0, {} zero divisors in the box", bx.len(), sing.len(), zd.len());
    let r3 = rank(vec![vec![1, 0], vec![0, 1], vec![1, 1]]);       // (1, 1) = (1, 0) + (0, 1)
    println!("left ideals R A, A with one row (1,0), (0,1), (1,1): rows have rank {}, so these three do not sum directly", r3);
    // 2. The free algebra Q<x, y>: x R and y R meet only in 0
    let (w2, w3) = (words(2), words(3));
    let right: Vec<P> = w2.iter().map(|w| one(format!("x{}", w), 1)).chain(w2.iter().map(|w| one(format!("y{}", w), -1))).collect();
    let left: Vec<P> = w2.iter().map(|w| one(format!("{}x", w), 1)).chain(w2.iter().map(|w| one(format!("{}y", w), -1))).collect();
    let (rr, rl) = (rank(matrix(&right, &w3)), rank(matrix(&left, &w3)));
    println!("(a, b) -> xa - yb on words of length <= 2: {} unknowns, rank {}", 2 * w2.len(), rr);
    println!("(a, b) -> ax - by on words of length <= 2: {} unknowns, rank {}", 2 * w2.len(), rl);
    let w1 = words(1);
    let mut coef: Vec<[i128; 3]> = Vec::new();
    for c0 in -1..2 { for c1 in -1..2 { for c2 in -1..2 { coef.push([c0, c1, c2]) }}}
    let (sr, sl, scm) = (solutions(&w1, &coef, false, true), solutions(&w1, &coef, false, false), solutions(&w1, &coef, true, true));
    println!("brute force, coefficients -1..1 on 1, x, y: {} pairs; xa = yb {}, ax = by {}; commuting x, y: {}", coef.len() * coef.len(), sr, sl, scm);
    let chain: Vec<P> = (0..5).flat_map(|i| w1.iter().map(move |w| one(format!("{}y{}", w, "x".repeat(i)), 1))).collect();
    let rc = rank(matrix(&chain, &words(6)));
    println!("left ideals R y x^i, i = 0..4, sampled by w y x^i with w = 1, x, y: {} words, rank {}, no word shared", chain.len(), rc);
    // 3. The house example T: upper triangular, Artinian, not semiprime
    let mut tri: Vec<M> = Vec::new();
    for e0 in -2..3 { for e1 in -2..3 { for e2 in -2..3 { tri.push(m([[e0, e1], [0, e2]])) }}}
    let regular = tri.iter().filter(|mm| !is_zd(mm, &tri)).count();
    let unit = tri.iter().filter(|mm| mm[0][0].n * mm[1][1].n != 0).count();
    let j = m([[0, 1], [0, 0]]);
    let jtj = [m([[1, 0], [0, 0]]), j, m([[0, 0], [0, 1]])].iter().all(|e| mul(&mul(&j, e), &j) == zero);
    println!("T, entries -2..2: {} matrices, {} regular, {} invertible in T", tri.len(), regular, unit);
    println!("J = {}: J^2 = {}; J T J = 0 on the basis: {}", show(&j), show(&mul(&j, &j)), yn(jtj));
    println!("mistake, take s' = s and a' = a: s a = {}, a s = {}", show(&mul(&s, &a)), show(&mul(&a, &s)));
    println!("mistake, invert E11 = [[1, 0], [0, 0]]: E22 E11 = {}, so E22 would be 0", show(&mul(&m([[0, 0], [0, 1]]), &m([[1, 0], [0, 0]]))));

    assert!(mul(&s1, &a) == mul(&a1, &s) && integral(&a2) && mul(&best, &a) == mul(&a2, &s));
    assert!(det(&best).n.abs() == d.n.abs());                                   // search finds |det s'| = |det s|
    assert!(r3 == 2);                                                           // three rows in a plane: not direct
    assert!(ore_prod == direct);                                                // Ore product = rational product
    assert!(zd == sing);                                                        // regular <=> det != 0
    assert!(rr == 2 * w2.len() && rl == 2 * w2.len());
    assert!(sr == 1 && sl == 1 && scm == 3);                                    // free: only zero; commuting: 3
    assert!(rc == chain.len());
    assert!(regular == unit && unit == 80 && mul(&j, &j) == zero);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
s = [[2, 1], [0, 3]], det s = 6; a = [[1, 0], [1, 2]]
a s^-1 = [[1/2, -1/6], [1/2, 1/2]];  s^-1 a = [[1/3, -1/3], [1/3, 2/3]]
road one: s' = [[6, 0], [0, 6]], a' = [[3, -1], [3, 3]]; s'a = [[6, 0], [6, 12]], a's = [[6, 0], [6, 12]]
road two, search: s' = [[3, 1], [0, 2]], det 6, a' = [[2, 0], [1, 1]]; s'a = [[4, 2], [2, 4]], a's = [[4, 2], [2, 4]]
(s^-1 a)(t^-1 b) with t = [[1, 1], [-1, 1]], b = [[0, 1], [1, 0]]: Ore rewrite u = [[2, 0], [0, 2]], c = [[1, -1], [3, 1]]
  (us)^-1 (cb) = [[-1/3, 0], [1/6, 1/2]];  direct over Q = [[-1/3, 0], [1/6, 1/2]]
[[1/2, 1/3], [0, 1]] = (6I)^-1 [[3, 2], [0, 6]]
M_2(Z), entries -2..2: 625 matrices, 129 with det 0, 129 zero divisors in the box
left ideals R A, A with one row (1,0), (0,1), (1,1): rows have rank 2, so these three do not sum directly
(a, b) -> xa - yb on words of length <= 2: 14 unknowns, rank 14
(a, b) -> ax - by on words of length <= 2: 14 unknowns, rank 14
brute force, coefficients -1..1 on 1, x, y: 729 pairs; xa = yb 1, ax = by 1; commuting x, y: 3
left ideals R y x^i, i = 0..4, sampled by w y x^i with w = 1, x, y: 15 words, rank 15, no word shared
T, entries -2..2: 125 matrices, 80 regular, 80 invertible in T
J = [[0, 1], [0, 0]]: J^2 = [[0, 0], [0, 0]]; J T J = 0 on the basis: yes
mistake, take s' = s and a' = a: s a = [[3, 2], [3, 6]], a s = [[2, 1], [2, 7]]
mistake, invert E11 = [[1, 0], [0, 0]]: E22 E11 = [[0, 0], [0, 0]], so E22 would be 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves Goldie's theorem from semiprime left Goldie to semisimple fractions, its prime case, the free algebra's failure, and the worked numbers.

- Take a semiprime left Goldie ring R. Then its regular elements satisfy the left Ore condition, and $`Q(R)`$ is semisimple.
- Take a prime left Goldie ring R. Then $`Q(R) \cong M_n(D)`$ for some n and some division ring D.
- Suppose ax = by in the free algebra $`\mathbb{Q}\langle x, y\rangle`$. Then a = b = 0, so its nonzero elements fail the left Ore condition.
- Take s = `[[2, 1], [0, 3]]` and a = `[[1, 0], [1, 2]]` in $`M_2(\mathbb{Z})`$. Then det s = 6, and both Ore witnesses in the worked table give s′a = a′s.
- Keep the same s and a. Then sa = `[[3, 2], [3, 6]]` but as = `[[2, 1], [2, 7]]`, so the commutative witness fails.
- Take t = `[[1, 1], [-1, 1]]` and b = `[[0, 1], [1, 0]]`. Then u = 2I and c = `[[1, -1], [3, 1]]` give ua = ct. The product $`(us)^{-1}(cb)`$ is `[[-1/3, 0], [1/6, 1/2]]`.
- Over $`\mathbb{Q}`$, `[[1/2, 1/3], [0, 1]]` is $`(6I)^{-1}`$ times `[[3, 2], [0, 6]]`, a left fraction.
- In $`M_2(\mathbb{Z})`$, $`E_{22}E_{11} = 0`$. In $`T`$, the matrix $`J`$ = `[[0, 1], [0, 0]]` has $`J^2 = 0`$.
- In the box with entries from −2 to 2, 129 matrices in $`M_2(\mathbb{Z})`$ have determinant 0. Of the triangular matrices there, 80 have a nonzero diagonal.

The rank counts and searches are left to the Python and Rust checks; the converse and $`n = \mathrm{udim}\, R`$ stay with the sources.

```lean
-- Ore localisation and Goldie's theorem: a semiprime left Goldie ring has a classical left ring of fractions that is semisimple, a matrix ring over a division ring when the ring is prime, and the free algebra on two letters has no such fractions.
import Mathlib.RingTheory.OreLocalization.Ring
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Int.Interval
import Mathlib.RingTheory.OreLocalization.OreSet
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.LinearAlgebra.DFinsupp
import Mathlib.Algebra.Field.ULift
import Mathlib.Data.Finset.Max
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Zorn

universe u

open OreLocalization

variable {R : Type u} [Ring R]

/-- `R` is semiprime: `a R a = 0` forces `a = 0` (no nonzero two-sided ideal squares to zero). -/
def IsSemiprimeRing (R : Type u) [Ring R] : Prop :=
  ∀ a : R, (∀ r : R, a * r * a = 0) → a = 0

/-- `R` is prime: `a R b = 0` forces `a = 0` or `b = 0`. -/
def IsPrimeRing (R : Type u) [Ring R] : Prop :=
  ∀ a b : R, (∀ r : R, a * r * b = 0) → a = 0 ∨ b = 0

/-- The left annihilator `l(X) = {r : r x = 0 for all x in X}`. -/
def leftAnnihilator (X : Set R) : Set R :=
  {r | ∀ x ∈ X, r * x = 0}

/-- Finite uniform dimension: no infinite family of nonzero left ideals has a direct sum.
Left ideals of `R` are the submodules of `R` as a left module over itself. -/
def HasFiniteUniformDim (R : Type u) [Ring R] : Prop :=
  ∀ L : ℕ → Submodule R R, iSupIndep L → ∃ n, L n = ⊥

/-- The ascending chain condition on left annihilators: every increasing chain
`l(X₀) ⊆ l(X₁) ⊆ ⋯` stops. -/
def HasACCLeftAnnihilators (R : Type u) [Ring R] : Prop :=
  ∀ X : ℕ → Set R, Monotone (fun n => leftAnnihilator (X n)) →
    ∃ N, ∀ n, N ≤ n → leftAnnihilator (X n) = leftAnnihilator (X N)

/-- `R` is left Goldie: finite uniform dimension and the ascending chain condition on left
annihilators. -/
def IsLeftGoldie (R : Type u) [Ring R] : Prop :=
  HasFiniteUniformDim R ∧ HasACCLeftAnnihilators R

theorem goldie_mul_pow_succ (x r : R) (n : ℕ) : (x * r) ^ (n + 1) = x * (r * x) ^ n * r := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, ih, pow_succ]; simp only [mul_assoc]

theorem goldie_acc_max (hacc : HasACCLeftAnnihilators R) (P : Set R → Prop) (h : ∃ X, P X) :
    ∃ X, P X ∧ ∀ Y, P Y → leftAnnihilator X ⊆ leftAnnihilator Y →
      leftAnnihilator Y = leftAnnihilator X := by
  let T := {S : Set R // ∃ X, P X ∧ S = leftAnnihilator X}
  have hwf : WellFoundedGT T := by
    rw [wellFoundedGT_iff_monotone_chain_condition]
    intro a
    choose X hX using fun n => (a n).2
    obtain ⟨N, hN⟩ := hacc X (fun m n hmn => by
      have h1 : (a m).1 ⊆ (a n).1 := a.mono hmn
      rw [(hX m).2, (hX n).2] at h1
      exact h1)
    refine ⟨N, fun m hm => Subtype.ext ?_⟩
    rw [(hX N).2, (hX m).2, hN m hm]
  obtain ⟨X, hX⟩ := h
  obtain ⟨m, -, hm⟩ := hwf.has_min Set.univ ⟨⟨_, X, hX, rfl⟩, trivial⟩
  obtain ⟨X0, hP0, h0⟩ := m.2
  refine ⟨X0, hP0, fun Y hY hsub => ?_⟩
  by_contra hne
  apply hm ⟨_, Y, hY, rfl⟩ trivial
  show m.1 ⊂ leftAnnihilator Y
  rw [h0]
  exact LE.le.ssubset_of_ne hsub (Ne.symm hne)

theorem goldie_no_nil_right (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R) (a : R)
    (ha : ∀ r, IsNilpotent (a * r)) : a = 0 := by
  classical
  by_contra ha0
  obtain ⟨X, ⟨x, rfl, hx0, t, rfl⟩, hmax⟩ := goldie_acc_max hacc
    (fun X => ∃ x, X = {x} ∧ x ≠ 0 ∧ ∃ t, x = a * t) ⟨{a}, a, rfl, ha0, 1, (mul_one a).symm⟩
  apply hx0
  apply hsp
  intro r
  have hyn : ∃ k, (a * t * r) ^ (k + 1) = 0 := by
    obtain ⟨n, hn⟩ := ha (t * r)
    exact ⟨n, by rw [pow_succ, mul_assoc a t r, hn, zero_mul]⟩
  have hk : (a * t * r) ^ (Nat.find hyn + 1) = 0 := Nat.find_spec hyn
  rcases Nat.eq_zero_or_pos (Nat.find hyn) with h0 | hpos
  · rw [h0, zero_add, pow_one] at hk
    rw [hk, zero_mul]
  · obtain ⟨j, hj⟩ : ∃ j, Nat.find hyn = j + 1 := ⟨Nat.find hyn - 1, by omega⟩
    have hz : (a * t * r) ^ (j + 1) ≠ 0 := Nat.find_min hyn (show j < Nat.find hyn by omega)
    have hzx : (a * t * r) ^ (j + 1) = a * t * (r * (a * t * r) ^ j) := by
      rw [pow_succ']; simp only [mul_assoc]
    have hl := hmax {(a * t * r) ^ (j + 1)}
      ⟨_, rfl, hz, t * (r * (a * t * r) ^ j), by rw [hzx]; simp only [mul_assoc]⟩ (by
        intro u hu
        simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq] at hu ⊢
        rw [hzx, ← mul_assoc, hu, zero_mul])
    have hy : a * t * r ∈ leftAnnihilator {(a * t * r) ^ (j + 1)} := by
      simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq]
      rw [← pow_succ', ← hj, hk]
    rw [hl] at hy
    simpa [leftAnnihilator] using hy

theorem goldie_exists_not_nilpotent (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R)
    (N : Submodule R R) (hN : N ≠ ⊥) : ∃ x ∈ N, ¬ IsNilpotent x := by
  by_contra h
  push Not at h
  apply hN
  rw [Submodule.eq_bot_iff]
  intro x hx
  apply goldie_no_nil_right hsp hacc x
  intro r
  obtain ⟨n, hn⟩ := h (r * x) (N.smul_mem r hx)
  exact ⟨n + 1, by rw [goldie_mul_pow_succ, hn, mul_zero, zero_mul]⟩

theorem goldie_stable_pow (hacc : HasACCLeftAnnihilators R) (a : R) :
    ∃ n, ∀ x : R, x * a ^ (n + 1) * a ^ (n + 1) = 0 → x * a ^ (n + 1) = 0 := by
  obtain ⟨N, hN⟩ := hacc (fun n => {a ^ n}) (by
    intro m n hmn x hx
    simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq] at hx ⊢
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
    rw [pow_add, ← mul_assoc, hx, zero_mul])
  refine ⟨N, fun x hx => ?_⟩
  have h1 := hN (N + 1 + (N + 1)) (by omega)
  have h2 := hN (N + 1) (by omega)
  have : x ∈ leftAnnihilator {a ^ (N + 1 + (N + 1))} := by
    simp only [leftAnnihilator, Set.mem_ofPred_eq, Set.mem_singleton_iff, forall_eq]
    rw [pow_add, ← mul_assoc, hx]
  rw [h1, ← h2] at this
  simpa [leftAnnihilator] using this

theorem goldie_exists_good (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R)
    (N : Submodule R R) (hN : N ≠ ⊥) :
    ∃ b ∈ N, b ≠ 0 ∧ ∀ x : R, x * b * b = 0 → x * b = 0 := by
  obtain ⟨a, haN, hna⟩ := goldie_exists_not_nilpotent hsp hacc N hN
  obtain ⟨n, hn⟩ := goldie_stable_pow hacc a
  refine ⟨a ^ (n + 1), ?_, fun h => hna ⟨n + 1, h⟩, hn⟩
  rw [pow_succ]
  exact N.smul_mem _ haN

theorem goldie_iSupIndep_of_disjoint_tail {M : Type*} [AddCommGroup M] [Module R M]
    (p : ℕ → Submodule R M) (h : ∀ n, Disjoint (p n) (⨆ m, ⨆ (_ : n < m), p m)) :
    iSupIndep p := by
  classical
  rw [iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero]
  intro s
  induction s using Finset.induction_on_min with
  | empty => simp
  | insert a s has ih =>
    intro v hv hsum i hi
    have ha_notin : a ∉ s := fun h' => lt_irrefl a (has a h')
    rw [Finset.sum_insert ha_notin] at hsum
    have hva : v a = 0 := by
      have h1 : v a ∈ ⨆ m, ⨆ (_ : a < m), p m := by
        have : v a = -∑ i ∈ s, v i := eq_neg_of_add_eq_zero_left hsum
        rw [this]
        refine Submodule.neg_mem _ (Submodule.sum_mem _ fun i hi => ?_)
        exact Submodule.mem_iSup_of_mem i
          (Submodule.mem_iSup_of_mem (has i hi) (hv i (Finset.mem_insert_of_mem hi)))
      exact (Submodule.disjoint_def.mp (h a)) _ (hv a (Finset.mem_insert_self a s)) h1
    rw [hva, zero_add] at hsum
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hva
    · exact ih v (fun j hj => hv j (Finset.mem_insert_of_mem hj)) hsum i hi

theorem goldie_iSupIndep_tri (b : ℕ → R) (htri : ∀ n m, n < m → b m * b n = 0)
    (hgood : ∀ n x, x * b n * b n = 0 → x * b n = 0) :
    iSupIndep (fun n => Submodule.span R {b n}) := by
  apply goldie_iSupIndep_of_disjoint_tail
  intro n
  have hle : (⨆ m, ⨆ (_ : n < m), Submodule.span R {b m}) ≤
      LinearMap.ker (LinearMap.toSpanSingleton R R (b n)) := by
    refine iSup₂_le fun m hm => ?_
    rw [Submodule.span_singleton_le_iff_mem, LinearMap.mem_ker, LinearMap.toSpanSingleton_apply,
      smul_eq_mul]
    exact htri n m hm
  refine Disjoint.mono_right hle ?_
  rw [Submodule.disjoint_def]
  intro y hy hk
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hy
  rw [LinearMap.mem_ker, LinearMap.toSpanSingleton_apply, smul_eq_mul, smul_eq_mul] at hk
  rw [smul_eq_mul]
  exact hgood n c hk

theorem goldie_span_essential (hu : HasFiniteUniformDim R) (c : R) (hc : ∀ x, x * c = 0 → x = 0)
    (N : Submodule R R) (hN : N ≠ ⊥) : Submodule.span R {c} ⊓ N ≠ ⊥ := by
  intro hdis
  obtain ⟨x, hxN, hx0⟩ := (Submodule.ne_bot_iff _).mp hN
  have hcn : ∀ n : ℕ, ∀ y : R, y * c ^ n = 0 → y = 0 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => intro y hy; rw [pow_succ, ← mul_assoc] at hy; exact ih y (hc _ hy)
  have hind : iSupIndep (fun n => Submodule.span R {x * c ^ n}) := by
    apply goldie_iSupIndep_of_disjoint_tail
    intro n
    have hle : (⨆ m, ⨆ (_ : n < m), Submodule.span R {x * c ^ m}) ≤
        Submodule.span R {c ^ (n + 1)} := by
      refine iSup₂_le fun m hm => ?_
      rw [Submodule.span_singleton_le_iff_mem, Submodule.mem_span_singleton]
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hm
      refine ⟨x * c ^ k, ?_⟩
      rw [smul_eq_mul, mul_assoc, ← pow_add, hk]
      congr 2
      omega
    refine Disjoint.mono_right hle ?_
    rw [Submodule.disjoint_def]
    intro y hy1 hy2
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hy1
    obtain ⟨b', hb'⟩ := Submodule.mem_span_singleton.mp hy2
    simp only [smul_eq_mul] at hb' ⊢
    have key : a * x = b' * c := by
      apply eq_of_sub_eq_zero
      apply hcn n
      rw [sub_mul, mul_assoc, mul_assoc, ← pow_succ', hb', sub_self]
    have hmem : a * x ∈ Submodule.span R {c} ⊓ N :=
      ⟨Submodule.mem_span_singleton.mpr ⟨b', key.symm⟩, N.smul_mem a hxN⟩
    rw [hdis, Submodule.mem_bot] at hmem
    rw [← mul_assoc, hmem, zero_mul]
  obtain ⟨n, hn⟩ := hu _ hind
  rw [Submodule.span_singleton_eq_bot] at hn
  exact hx0 (hcn n x hn)

theorem goldie_singular_zero (hsp : IsSemiprimeRing R) (hacc : HasACCLeftAnnihilators R) (y : R)
    (hy : ∀ N : Submodule R R, N ≠ ⊥ → ∃ z ∈ N, z ≠ 0 ∧ z * y = 0) : y = 0 := by
  apply goldie_no_nil_right hsp hacc y
  intro r
  obtain ⟨n, hn⟩ := goldie_stable_pow hacc (y * r)
  refine ⟨n + 1, ?_⟩
  by_contra hw
  have hne : Submodule.span R {(y * r) ^ (n + 1)} ≠ ⊥ := by
    rwa [Ne, Submodule.span_singleton_eq_bot]
  obtain ⟨z, hz, hz0, hzy⟩ := hy _ hne
  obtain ⟨x, rfl⟩ := Submodule.mem_span_singleton.mp hz
  apply hz0
  rw [smul_eq_mul] at hzy ⊢
  apply hn
  have : x * (y * r) ^ (n + 1) * (y * r) = 0 := by rw [← mul_assoc, hzy, zero_mul]
  have h2 : x * (y * r) ^ (n + 1) * (y * r) ^ (n + 1) =
      x * (y * r) ^ (n + 1) * (y * r) * (y * r) ^ n := by
    rw [mul_assoc (x * _) (y * r), ← pow_succ']
  rw [h2, this, zero_mul]

theorem goldie_exists_left_regular (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R)
    (E : Submodule R R) (hE : ∀ N : Submodule R R, N ≠ ⊥ → E ⊓ N ≠ ⊥) :
    ∃ c ∈ E, ∀ x, x * c = 0 → x = 0 := by
  classical
  obtain ⟨hu, hacc⟩ := hg
  by_contra H
  push Not at H
  let Ok : Finset R → Prop := fun F =>
    ∃ b ∈ E, b ≠ 0 ∧ (∀ x, x * b * b = 0 → x * b = 0) ∧ ∀ f ∈ F, b * f = 0
  let g : Finset R → R := fun F => if h : Ok F then h.choose else 0
  have hg_spec : ∀ F, Ok F → g F ∈ E ∧ g F ≠ 0 ∧ (∀ x, x * g F * g F = 0 → x * g F = 0) ∧
      ∀ f ∈ F, g F * f = 0 := by
    intro F hF
    simp only [g, hF, ↓reduceDIte]
    exact hF.choose_spec
  let Fs : ℕ → Finset R := fun n => Nat.rec (motive := fun _ => Finset R) ∅
    (fun _ F => insert (g F) F) n
  have hFs_succ : ∀ n, Fs (n + 1) = insert (g (Fs n)) (Fs n) := fun n => rfl
  let b : ℕ → R := fun n => g (Fs n)
  have hFs_eq : ∀ n, Fs n = (Finset.range n).image b := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [hFs_succ, Finset.range_add_one, Finset.image_insert, ← ih]
  have hmemF : ∀ k n, k < n → b k ∈ Fs n := fun k n hkn => by
    rw [hFs_eq]; exact Finset.mem_image_of_mem b (Finset.mem_range.mpr hkn)
  by_cases hall : ∀ n, Ok (Fs n)
  · have hind := goldie_iSupIndep_tri b
      (fun n m hnm => (hg_spec _ (hall m)).2.2.2 _ (hmemF n m hnm))
      (fun n => (hg_spec _ (hall n)).2.2.1)
    obtain ⟨n, hn⟩ := hu _ hind
    rw [Submodule.span_singleton_eq_bot] at hn
    exact (hg_spec _ (hall n)).2.1 hn
  · push Not at hall
    have hn : ¬ Ok (Fs (Nat.find hall)) := Nat.find_spec hall
    have hlt : ∀ k < Nat.find hall, Ok (Fs k) := fun k hk => not_not.mp (Nat.find_min hall hk)
    set n := Nat.find hall with hn_def
    let K : Submodule R R :=
      ⨅ k ∈ Finset.range n, LinearMap.ker (LinearMap.toSpanSingleton R R (b k))
    have hKmem : ∀ x, x ∈ K ↔ ∀ k < n, x * b k = 0 := by
      intro x
      simp only [K, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.toSpanSingleton_apply,
        smul_eq_mul, Finset.mem_range]
    have hK : K = ⊥ := by
      by_contra hK
      apply hn
      obtain ⟨b0, hb0, hb00, hgood⟩ := goldie_exists_good hsp hacc _ (hE K hK)
      refine ⟨b0, hb0.1, hb00, hgood, ?_⟩
      rw [hFs_eq]
      intro f hf
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hf
      exact (hKmem b0).mp hb0.2 k (Finset.mem_range.mp hk)
    let b' : ℕ → R := fun k => if k < n then b k else 0
    have hind := goldie_iSupIndep_tri b' (by
        intro i j hij
        simp only [b']
        split_ifs with h1 h2
        · exact (hg_spec _ (hlt j h1)).2.2.2 _ (hmemF i j hij)
        all_goals simp) (by
        intro k x hx
        simp only [b'] at hx ⊢
        split_ifs at hx ⊢ with h1
        · exact (hg_spec _ (hlt k h1)).2.2.1 x hx
        · simp)
    obtain ⟨x, hxc, hx0⟩ := H (∑ k ∈ Finset.range n, b k)
      (Submodule.sum_mem _ fun k hk => (hg_spec _ (hlt k (Finset.mem_range.mp hk))).1)
    apply hx0
    have hxK : x ∈ K := by
      rw [iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero] at hind
      have h0 := hind (Finset.range n) (fun k => x * b' k)
        (fun k _ => Submodule.mem_span_singleton.mpr ⟨x, rfl⟩) (by
          rw [← Finset.mul_sum, ← hxc]
          congr 1
          apply Finset.sum_congr rfl
          intro k hk
          simp [b', Finset.mem_range.mp hk])
      rw [hKmem]
      intro k hk
      simpa [b', hk] using h0 k (Finset.mem_range.mpr hk)
    rw [hK] at hxK
    exact hxK

theorem goldie_exists_regular (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R)
    (E : Submodule R R) (hE : ∀ N : Submodule R R, N ≠ ⊥ → E ⊓ N ≠ ⊥) :
    ∃ c ∈ E, c ∈ nonZeroDivisors R := by
  obtain ⟨c, hcE, hc⟩ := goldie_exists_left_regular hsp hg E hE
  refine ⟨c, hcE, mem_nonZeroDivisors_iff.mpr ⟨fun y hy => ?_, hc⟩⟩
  apply goldie_singular_zero hsp hg.2 y
  intro N hN
  obtain ⟨z, ⟨hz1, hz2⟩, hz0⟩ := (Submodule.ne_bot_iff _).mp (goldie_span_essential hg.1 c hc N hN)
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hz1
  exact ⟨_, hz2, hz0, by rw [smul_eq_mul, mul_assoc, hy, mul_zero]⟩

theorem goldie_ore (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R) (a s : R)
    (hs : s ∈ nonZeroDivisors R) :
    ∃ a' s', s' ∈ nonZeroDivisors R ∧ s' * a = a' * s := by
  let E : Submodule R R :=
    Submodule.comap (LinearMap.toSpanSingleton R R a) (Submodule.span R {s})
  have hEmem : ∀ x, x ∈ E ↔ ∃ a', a' * s = x * a := by
    intro x
    simp [E, Submodule.mem_span_singleton]
  have hE : ∀ N : Submodule R R, N ≠ ⊥ → E ⊓ N ≠ ⊥ := by
    intro N hN
    by_cases h : ∀ x ∈ N, x * a = 0
    · have hle : N ≤ E := fun x hx => (hEmem x).mpr ⟨0, by rw [h x hx, zero_mul]⟩
      rwa [inf_eq_right.mpr hle]
    · push Not at h
      obtain ⟨x, hxN, hxa⟩ := h
      have hne : Submodule.span R {x * a} ≠ ⊥ := by rwa [Ne, Submodule.span_singleton_eq_bot]
      obtain ⟨z, ⟨hz1, hz2⟩, hz0⟩ :=
        (Submodule.ne_bot_iff _).mp (goldie_span_essential hg.1 s hs.2 _ hne)
      obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.mp hz2
      obtain ⟨a', ha'⟩ := Submodule.mem_span_singleton.mp hz1
      refine (Submodule.ne_bot_iff _).mpr ⟨t * x, ⟨(hEmem _).mpr ⟨a', ?_⟩, N.smul_mem t hxN⟩, ?_⟩
      · simp only [smul_eq_mul] at ha'
        rw [ha', mul_assoc]
      · intro h0
        apply hz0
        rw [smul_eq_mul, ← mul_assoc, h0, zero_mul]
  obtain ⟨s', hs'E, hs'⟩ := goldie_exists_regular hsp hg E hE
  obtain ⟨a', ha'⟩ := (hEmem s').mp hs'E
  exact ⟨a', s', hs', ha'.symm⟩

theorem goldie_semisimple_of_essential {A : Type*} [Ring A]
    (h : ∀ J : Ideal A, (∀ N : Ideal A, N ≠ ⊥ → J ⊓ N ≠ ⊥) → J = ⊤) : IsSemisimpleRing A := by
  suffices hc : ComplementedLattice (Ideal A) from ⟨⟩
  refine ⟨fun J => ?_⟩
  obtain ⟨K, -, hK⟩ := zorn_le_nonempty₀ {K : Ideal A | Disjoint J K} (fun c hcs hc y hy => by
    refine ⟨sSup c, ?_, fun z hz => le_sSup hz⟩
    show Disjoint J (sSup c)
    rw [Submodule.disjoint_def]
    intro x hxJ hxc
    obtain ⟨K', hK'c, hxK'⟩ := (Submodule.mem_sSup_of_directed ⟨y, hy⟩ hc.directedOn).mp hxc
    exact Submodule.disjoint_def.mp (hcs hK'c) x hxJ hxK') ⊥ disjoint_bot_right
  refine ⟨K, hK.prop, ?_⟩
  rw [codisjoint_iff]
  apply h
  intro N hN hJN
  apply hN
  have hdis : Disjoint J (K ⊔ N) := by
    rw [Submodule.disjoint_def]
    intro j hj hkn
    obtain ⟨k, hk, n, hn, rfl⟩ := Submodule.mem_sup.mp hkn
    have hn0 : n = 0 := by
      have hmem : n ∈ (J ⊔ K) ⊓ N := by
        refine ⟨?_, hn⟩
        have : n = (k + n) - k := by abel
        rw [this]
        exact Submodule.sub_mem _ (Submodule.mem_sup_left hj) (Submodule.mem_sup_right hk)
      rw [hJN] at hmem
      exact hmem
    subst hn0
    rw [add_zero] at hj ⊢
    exact Submodule.disjoint_def.mp hK.prop k hj hk
  have hle : K ⊔ N ≤ K := hK.2 hdis le_sup_left
  rw [eq_bot_iff, ← hJN]
  exact le_inf ((le_sup_right.trans hle).trans le_sup_right) le_rfl

theorem goldie_ideal_eq_top [OreSet (nonZeroDivisors R)] (hsp : IsSemiprimeRing R)
    (hg : IsLeftGoldie R) (J : Ideal (OreLocalization (nonZeroDivisors R) R))
    (hJ : ∀ N : Submodule R R, N ≠ ⊥ → ∃ x ∈ N, x ≠ 0 ∧ x /ₒ (1 : nonZeroDivisors R) ∈ J) :
    J = ⊤ := by
  let L : Submodule R R :=
    { carrier := {x | x /ₒ (1 : nonZeroDivisors R) ∈ J}
      add_mem' := fun {x y} hx hy => by
        simp only [Set.mem_ofPred_eq, ← add_oreDiv] at hx hy ⊢
        exact J.add_mem hx hy
      zero_mem' := by simp
      smul_mem' := fun r x hx => by
        simp only [Set.mem_ofPred_eq, smul_eq_mul] at hx ⊢
        rw [← mul_div_one]
        exact J.mul_mem_left _ hx }
  obtain ⟨c, hcL, hc⟩ := goldie_exists_regular hsp hg L (fun N hN => by
    obtain ⟨x, hxN, hx0, hxJ⟩ := hJ N hN
    exact (Submodule.ne_bot_iff _).mpr ⟨x, ⟨hxJ, hxN⟩, hx0⟩)
  exact Ideal.eq_top_of_isUnit_mem J hcL (numerator_isUnit (⟨c, hc⟩ : nonZeroDivisors R))

theorem goldie_oreDiv_one_ne_zero [OreSet (nonZeroDivisors R)] (x : R) (hx : x ≠ 0) :
    x /ₒ (1 : nonZeroDivisors R) ≠ 0 := by
  intro h
  apply hx
  apply numeratorHom_inj (S := nonZeroDivisors R) (fun _ h => h.1)
  rw [numeratorHom_apply, numeratorHom_apply, h, zero_oreDiv']

theorem goldie_semisimple [OreSet (nonZeroDivisors R)] (hsp : IsSemiprimeRing R)
    (hg : IsLeftGoldie R) : IsSemisimpleRing (OreLocalization (nonZeroDivisors R) R) := by
  apply goldie_semisimple_of_essential
  intro J hJ
  apply goldie_ideal_eq_top hsp hg J
  intro N hN
  obtain ⟨x, hxN, hx0⟩ := (Submodule.ne_bot_iff _).mp hN
  have hspan : Ideal.span {x /ₒ (1 : nonZeroDivisors R)} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    exact goldie_oreDiv_one_ne_zero x hx0
  obtain ⟨z, ⟨hzJ, hzs⟩, hz0⟩ := (Submodule.ne_bot_iff _).mp (hJ _ hspan)
  obtain ⟨q, rfl⟩ := Ideal.mem_span_singleton'.mp hzs
  induction q using OreLocalization.ind with
  | c r s =>
  rw [mul_div_one] at hzJ hz0
  refine ⟨r * x, N.smul_mem r hxN, fun h => hz0 (by rw [h, zero_oreDiv']), ?_⟩
  have := J.mul_mem_left ((s : R) /ₒ (1 : nonZeroDivisors R)) hzJ
  rwa [OreLocalization.mul_cancel] at this

theorem goldie_simple [OreSet (nonZeroDivisors R)] [Nontrivial R] (hp : IsPrimeRing R)
    (hg : IsLeftGoldie R) : IsSimpleRing (OreLocalization (nonZeroDivisors R) R) := by
  have hsp : IsSemiprimeRing R := fun a ha => (hp a a ha).elim id id
  rw [isSimpleRing_iff_isTwoSided_imp]
  refine ⟨⟨0, 1, fun h => ?_⟩, fun I hI => ?_⟩
  · apply goldie_oreDiv_one_ne_zero (1 : R) one_ne_zero
    rw [← OreLocalization.one_def, h]
  · have := hI
    by_cases hI0 : I = ⊥
    · exact Or.inl hI0
    right
    apply goldie_ideal_eq_top hsp hg I
    intro N hN
    obtain ⟨q, hqI, hq0⟩ := (Submodule.ne_bot_iff _).mp hI0
    induction q using OreLocalization.ind with
    | c r s =>
    have hrI : r /ₒ (1 : nonZeroDivisors R) ∈ I := by
      have := I.mul_mem_left ((s : R) /ₒ (1 : nonZeroDivisors R)) hqI
      rwa [OreLocalization.mul_cancel] at this
    have hr0 : r ≠ 0 := fun h => hq0 (by rw [h, zero_oreDiv'])
    obtain ⟨n, hnN, hn0⟩ := (Submodule.ne_bot_iff _).mp hN
    obtain ⟨t, ht⟩ : ∃ t, r * t * n ≠ 0 := by
      by_contra h
      push Not at h
      rcases hp r n h with h | h
      · exact hr0 h
      · exact hn0 h
    refine ⟨r * t * n, N.smul_mem (r * t) hnN, ht, ?_⟩
    have := I.mul_mem_right ((t * n) /ₒ (1 : nonZeroDivisors R)) hrI
    rwa [mul_div_one, ← mul_assoc] at this

theorem goldie_oreSet_nonempty (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R) :
    Nonempty (OreSet (nonZeroDivisors R)) := by
  rw [nonempty_oreSet_iff]
  refine ⟨fun r₁ r₂ s h => ⟨1, ?_⟩, fun r s => ?_⟩
  · have h0 : (r₁ - r₂) * s = 0 := by rw [sub_mul, h, sub_self]
    rw [sub_eq_zero.mp (s.2.2 _ h0)]
  · obtain ⟨a', s', hs', h⟩ := goldie_ore hsp hg r s s.2
    exact ⟨a', ⟨s', hs'⟩, h⟩


theorem goldie_freeMonoid_ne (d w : FreeMonoid (Fin 2)) :
    d * FreeMonoid.of 0 ≠ w * FreeMonoid.of 1 := by
  intro h
  have h2 := congrArg (fun m => (FreeMonoid.toList m).getLast?) h
  simp at h2

theorem goldie_free_algebra_mul_eq (a b : FreeAlgebra ℚ (Fin 2))
    (h : a * FreeAlgebra.ι ℚ 0 = b * FreeAlgebra.ι ℚ 1) : a = 0 ∧ b = 0 := by
  classical
  let e := FreeAlgebra.equivMonoidAlgebraFreeMonoid (R := ℚ) (X := Fin 2)
  have hι : ∀ i, e (FreeAlgebra.ι ℚ i) = MonoidAlgebra.single (FreeMonoid.of i) (1 : ℚ) := by
    intro i
    simp [e, FreeAlgebra.equivMonoidAlgebraFreeMonoid]
  have h' : e a * MonoidAlgebra.single (FreeMonoid.of 0) 1 =
      e b * MonoidAlgebra.single (FreeMonoid.of 1) 1 := by
    rw [← hι, ← hι, ← map_mul, ← map_mul, h]
  have hb : e b = 0 := by
    rw [← MonoidAlgebra.coeff_inj]
    ext w
    have h1 := congrArg (fun x => MonoidAlgebra.coeff x (w * FreeMonoid.of 1)) h'
    rw [MonoidAlgebra.coeff_mul_single_of_forall_mul_ne _ _ (fun d => goldie_freeMonoid_ne d w),
      MonoidAlgebra.coeff_mul_single_eq_coeff_mul w (fun m' _ => mul_left_inj _), mul_one] at h1
    simpa using h1.symm
  rw [hb, zero_mul] at h'
  have ha : e a = 0 := by
    rw [← MonoidAlgebra.coeff_inj]
    ext w
    have h1 := congrArg (fun x => MonoidAlgebra.coeff x (w * FreeMonoid.of 0)) h'
    rw [MonoidAlgebra.coeff_mul_single_eq_coeff_mul w (fun m' _ => mul_left_inj _), mul_one] at h1
    simpa using h1
  exact ⟨e.injective (by rw [ha, map_zero]), e.injective (by rw [hb, map_zero])⟩

#print axioms goldie_mul_pow_succ
#print axioms goldie_acc_max
#print axioms goldie_no_nil_right
#print axioms goldie_exists_not_nilpotent
#print axioms goldie_stable_pow
#print axioms goldie_exists_good
#print axioms goldie_iSupIndep_of_disjoint_tail
#print axioms goldie_iSupIndep_tri
#print axioms goldie_span_essential
#print axioms goldie_singular_zero
#print axioms goldie_exists_left_regular
#print axioms goldie_exists_regular
#print axioms goldie_ore
#print axioms goldie_semisimple_of_essential
#print axioms goldie_ideal_eq_top
#print axioms goldie_oreDiv_one_ne_zero
#print axioms goldie_semisimple
#print axioms goldie_simple
#print axioms goldie_oreSet_nonempty
#print axioms goldie_freeMonoid_ne
#print axioms goldie_free_algebra_mul_eq

/-- Goldie's theorem: in a semiprime left Goldie ring the regular elements (those that are
zero divisors on neither side) satisfy the left Ore condition `s' a = a' s`, so the classical
left ring of fractions `Q(R)` of left fractions `s⁻¹ a` exists, and `Q(R)` is semisimple
(every left ideal is a direct summand, so it is a finite product of matrix rings over
division rings). -/
theorem goldie_semiprime_left_goldie_has_semisimple_ring_of_fractions
    (hsp : IsSemiprimeRing R) (hg : IsLeftGoldie R) :
    ∃ _ : OreSet (nonZeroDivisors R),
      IsSemisimpleRing (OreLocalization (nonZeroDivisors R) R) := by
  obtain ⟨inst⟩ := goldie_oreSet_nonempty hsp hg
  exact ⟨inst, goldie_semisimple hsp hg⟩

/-- The prime case of Goldie's theorem: a prime left Goldie ring has a classical left ring of
fractions, and it is a single matrix ring `M_n(D)` over a division ring `D`. -/
theorem goldie_prime_left_goldie_ring_of_fractions_is_matrix_ring
    (hp : IsPrimeRing R) (hg : IsLeftGoldie R) :
    ∃ _ : OreSet (nonZeroDivisors R), ∃ (n : ℕ) (D : Type u) (_ : DivisionRing D),
      Nonempty (OreLocalization (nonZeroDivisors R) R ≃+* Matrix (Fin n) (Fin n) D) := by
  have hsp : IsSemiprimeRing R := fun a ha => (hp a a ha).elim id id
  obtain ⟨inst⟩ := goldie_oreSet_nonempty hsp hg
  refine ⟨inst, ?_⟩
  rcases subsingleton_or_nontrivial R with hR | hR
  · have hQ : Subsingleton (OreLocalization (nonZeroDivisors R) R) := by
      refine ⟨fun p q => ?_⟩
      induction p using OreLocalization.ind with
      | c r s =>
      induction q using OreLocalization.ind with
      | c r' s' =>
      rw [Subsingleton.elim r 0, Subsingleton.elim r' 0, zero_oreDiv', zero_oreDiv']
    refine ⟨0, ULift.{u} ℚ, inferInstance, ⟨?_⟩⟩
    exact
      { toFun := fun _ => 0
        invFun := fun _ => 0
        left_inv := fun _ => Subsingleton.elim _ _
        right_inv := fun _ => Subsingleton.elim _ _
        map_mul' := fun _ _ => Subsingleton.elim _ _
        map_add' := fun _ _ => Subsingleton.elim _ _ }
  · have := goldie_simple hp hg
    have := goldie_semisimple hsp hg
    obtain ⟨n, _, D, hD, ⟨e⟩⟩ :=
      IsSimpleRing.exists_ringEquiv_matrix_divisionRing (OreLocalization (nonZeroDivisors R) R)
    exact ⟨n, D, hD, ⟨e⟩⟩

/-- The free algebra `ℚ⟨x, y⟩` fails the Ore condition: `R x` and `R y` meet only in 0
(`a x = b y` forces `a = b = 0`), so its nonzero elements form no left Ore set and the domain
has no ring of left fractions of Ore type. -/
theorem free_algebra_fails_left_ore :
    (∀ a b : FreeAlgebra ℚ (Fin 2),
      a * FreeAlgebra.ι ℚ 0 = b * FreeAlgebra.ι ℚ 1 → a = 0 ∧ b = 0) ∧
    IsEmpty (OreSet (nonZeroDivisors (FreeAlgebra ℚ (Fin 2)))) := by
  refine ⟨goldie_free_algebra_mul_eq, ⟨fun inst => ?_⟩⟩
  have hY : FreeAlgebra.ι ℚ (1 : Fin 2) ∈ nonZeroDivisors (FreeAlgebra ℚ (Fin 2)) :=
    mem_nonZeroDivisors_iff.mpr ⟨fun x hx => (mul_eq_zero.mp hx).resolve_left (by simp),
      fun x hx => (mul_eq_zero.mp hx).resolve_right (by simp)⟩
  have hore := inst.ore_eq (FreeAlgebra.ι ℚ 0) ⟨_, hY⟩
  have h0 := (goldie_free_algebra_mul_eq _ _ hore).1
  exact nonZeroDivisors.coe_ne_zero _ h0

-- The worked numbers in M_2(Z), with s = [[2, 1], [0, 3]] and a = [[1, 0], [1, 2]].
-- det s = 6, and adj(s) s = 6 I.
example : Matrix.det !![(2 : ℤ), 1; 0, 3] = 6 := by
  simp [Matrix.det_fin_two_of]
example : !![(3 : ℤ), -1; 0, 2] * !![2, 1; 0, 3] = !![6, 0; 0, 6] := by
  simp
-- Ore witness by formula: s' = 6 I, a' = a adj(s) = [[3, -1], [3, 3]]; both sides [[6, 0], [6, 12]].
example : !![(1 : ℤ), 0; 1, 2] * !![3, -1; 0, 2] = !![3, -1; 3, 3] := by
  simp
example : !![(6 : ℤ), 0; 0, 6] * !![1, 0; 1, 2] = !![6, 0; 6, 12] ∧
    !![(3 : ℤ), -1; 3, 3] * !![2, 1; 0, 3] = !![6, 0; 6, 12] := by
  simp
-- Ore witness by search: s' = [[3, 1], [0, 2]] (det 6), a' = [[2, 0], [1, 1]]; both sides [[4, 2], [2, 4]].
example : !![(3 : ℤ), 1; 0, 2] * !![1, 0; 1, 2] = !![4, 2; 2, 4] ∧
    !![(2 : ℤ), 0; 1, 1] * !![2, 1; 0, 3] = !![4, 2; 2, 4] ∧
    Matrix.det !![(3 : ℤ), 1; 0, 2] = 6 := by
  simp [Matrix.det_fin_two_of]
-- The commutative witness fails: s a = [[3, 2], [3, 6]] but a s = [[2, 1], [2, 7]].
example : !![(2 : ℤ), 1; 0, 3] * !![1, 0; 1, 2] = !![3, 2; 3, 6] ∧
    !![(1 : ℤ), 0; 1, 2] * !![2, 1; 0, 3] = !![2, 1; 2, 7] := by
  simp
-- Moving t = [[1, 1], [-1, 1]] left: u = 2 I and c = a adj(t) = [[1, -1], [3, 1]] give u a = c t.
example : !![(1 : ℤ), 0; 1, 2] * !![1, -1; 1, 1] = !![1, -1; 3, 1] ∧
    !![(2 : ℤ), 0; 0, 2] * !![1, 0; 1, 2] = !![1, -1; 3, 1] * !![1, 1; -1, 1] := by
  simp
-- The product (u s)⁻¹ (c b) is [[-1/3, 0], [1/6, 1/2]]: (u s) times it equals c b = [[-1, 1], [1, 3]].
example : !![(4 : ℚ), 2; 0, 6] * !![-1/3, 0; 1/6, 1/2] = !![-1, 1; 1, 3] ∧
    !![(1 : ℚ), -1; 3, 1] * !![0, 1; 1, 0] = !![-1, 1; 1, 3] := by
  constructor <;> (rw [Matrix.mul_fin_two]; norm_num)
-- Every rational matrix is a left fraction: [[1/2, 1/3], [0, 1]] = (6 I)⁻¹ [[3, 2], [0, 6]].
example : (6 : ℚ) • !![(1 : ℚ)/2, 1/3; 0, 1] = !![3, 2; 0, 6] := by
  rw [Matrix.smul_of]; norm_num
-- A zero divisor cannot be a denominator: E22 E11 = 0.
example : !![(0 : ℤ), 0; 0, 1] * !![1, 0; 0, 0] = 0 := by
  rw [Matrix.mul_fin_two]; ext i j; fin_cases i <;> fin_cases j <;> simp
-- In the triangular ring T, J = [[0, 1], [0, 0]] has J^2 = 0.
example : !![(0 : ℚ), 1; 0, 0] * !![0, 1; 0, 0] = 0 := by
  rw [Matrix.mul_fin_two]; ext i j; fin_cases i <;> fin_cases j <;> simp
-- The box of M_2(Z) with entries -2..2: 625 matrices, 129 of determinant 0.
example : ((Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ
    Finset.Icc (-2 : ℤ) 2).filter (fun e => e.1 * e.2.2.2 - e.2.1 * e.2.2.1 = 0)).card = 129 := by
  decide +kernel
-- The box of T with entries -2..2: 125 matrices, 80 with nonzero diagonal (the regular ones).
example : ((Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2 ×ˢ Finset.Icc (-2 : ℤ) 2).filter
    (fun e => e.1 * e.2.2 ≠ 0)).card = 80 := by
  decide +kernel

#print axioms goldie_semiprime_left_goldie_has_semisimple_ring_of_fractions
#print axioms goldie_prime_left_goldie_ring_of_fractions_is_matrix_ring
#print axioms free_algebra_fails_left_ore
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'goldie_mul_pow_succ' depends on axioms: [propext]
'goldie_acc_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_no_nil_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_exists_not_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_stable_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_exists_good' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_iSupIndep_of_disjoint_tail' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_iSupIndep_tri' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_span_essential' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_singular_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_exists_left_regular' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_exists_regular' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_ore' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_semisimple_of_essential' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_ideal_eq_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_oreDiv_one_ne_zero' depends on axioms: [propext, Quot.sound]
'goldie_semisimple' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_simple' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_oreSet_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_freeMonoid_ne' depends on axioms: [propext, Quot.sound]
'goldie_free_algebra_mul_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_semiprime_left_goldie_has_semisimple_ring_of_fractions' depends on axioms: [propext, Classical.choice, Quot.sound]
'goldie_prime_left_goldie_ring_of_fractions_is_matrix_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
'free_algebra_fails_left_ore' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A numerator invertible over Z.** Set `a` to `[[1, 0], [1, 1]]`, which has determinant 1. Guess what the search finds. Answer: s′ = `[[1, 1], [-3, 3]]` with a′ = I, because then s′ is $`s a^{-1}`$ and the rewrite is exact.
> - **A diagonal denominator.** Set `s` to `[[4, 0], [0, 1]]`. Guess the smallest determinant the search reaches. Answer: 4, with s′ = `[[1, -1], [2, 2]]`; the asserts still pass.
> - **More coefficients for the free algebra.** Change `coef` to use `(-2, -1, 0, 1, 2)`. Guess the counts. Answer: 15625 pairs, still 1 solution each way for the free algebra, but 5 for commuting letters, so the commuting assert stops the run.

---

## The usual mistake

> [!warning]
> **Treating $`a s^{-1}`$ and $`s^{-1}a`$ as the same fraction.** With s = `[[2, 1], [0, 3]]` and a = `[[1, 0], [1, 2]]`, they are `[[1/2, -1/6], [1/2, 1/2]]` and `[[1/3, -1/3], [1/3, 2/3]]`. Moving a denominator across a numerator changes both: that is what the Ore witness s′, a′ does, and why the condition is needed at all.
>
> - **Reusing the commutative witness.** s′ = s, a′ = a would need sa = as, but sa = `[[3, 2], [3, 6]]` and as = `[[2, 1], [2, 7]]`.
> - **Every domain has a division ring of fractions.** The free algebra is a domain, yet of 729 small pairs only a = b = 0 solves ax = by, the equation left fractions need, and the same holds for xa = yb on the right. It has no Ore fractions.
> - **Fractions always come out semisimple.** The triangular ring $`T`$ has 80 regular elements in the box, all 80 already invertible, so $`T`$ is its own ring of fractions; its ideal $`J`$ still squares to `[[0, 0], [0, 0]]`.
> - **Any non-unit can be a denominator.** $`E_{11}`$ is not a unit and not regular: $`E_{22}E_{11}`$ = `[[0, 0], [0, 0]]`, so inverting it would erase $`E_{22}`$.

---

## Where you meet it in real life

- **Exact matrix computation.** Integer and fraction-free linear algebra keeps a rational matrix as one integer matrix and one denominator, `[[1/2, 1/3], [0, 1]]` = $`(6I)^{-1}`$ `[[3, 2], [0, 6]]`. That is the left fraction form of $`M_2(\mathbb{Q})`$ over $`M_2(\mathbb{Z})`$.
- **Linear differential and difference equations.** Computer algebra systems treat operators like "differentiate, then multiply by x" as elements of a ring where order matters. That ring satisfies the Ore condition, so any two operators have a common left multiple, which annihilates the sum of their solutions. Weyl algebras and skew polynomial rings develops these rings.
- **Group algebras.** For an amenable group (one with finite sets that each group element moves only slightly) whose group algebra is a domain, the Ore condition holds, and invariants of spaces with that symmetry are computed in the ring of fractions. Free groups behave like the free algebra and fail.
- **Noncommutative geometry.** A commutative domain's fraction field plays the role of the function field $`k(V)`$ of a variety. For a noncommutative Ore domain, the division ring of fractions takes that role, and two such rings with the same division ring are treated as birationally alike.

> **Say it back**
> To give a noncommutative ring left fractions $`s^{-1}a`$, every right-hand fraction $`as^{-1}`$ must have a left form, and that is the Ore condition $`s'a = a's`$. In $`M_2(\mathbb{Z})`$ the witness $`s' = \det(s) I`$ always works, so its ring of fractions is $`M_2(\mathbb{Q})`$. The free algebra is a domain that fails, because $`Rx`$ and $`Ry`$ meet only in 0. Goldie's theorem says a semiprime ring with finite uniform dimension and the chain condition on annihilators always passes, because a left ideal is essential exactly when it holds a regular element. The fractions then form a product of matrix rings over division rings, one $`M_n(D)`$ when the ring is prime.

---

## What this builds on

- [Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md): left Noetherian rings, whose chain condition gives both of Goldie's hypotheses, and the lemma from Levitzki's theorem that gives point 1 of Step 5: it needs only the chain condition on left annihilators.
- [Nil and prime radicals](08-nil-and-prime-radicals.md): semiprime and prime rings, and nil ideals, used in Step 5.
- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): a ring whose left ideals all have complements is a product of $`M_n(D)`$, the shape of $`Q(R)`$.
- [Morita equivalence](05-morita-equivalence.md): $`M_n(D)`$ has the same modules as $`D`$, so the fractions of a prime Goldie ring have the modules of a division ring.
- [Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md): fractions $`S^{-1}R`$ in a commutative ring, where the Ore condition holds for free.

## Where this goes next

- [Gelfand-Kirillov dimension](13-gelfand-kirillov-dimension.md): the growth rate of a ring; a domain of polynomial growth is always an Ore domain, while the free algebra grows exponentially and fails.
- Weyl algebras and skew polynomial rings: the standard Ore domains, rings of differential operators, whose division rings of fractions this card's construction produces.
- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions.
- [Ore extensions](../13-Ring%20Constructions/01-ore-extensions-and-skew-polynomial-rings.md): polynomials whose variable moves past coefficients by a twist, x r = sigma(r) x + delta(r), which keep degree, domains and the Noetherian property.
- [The Weyl algebra](../13-Ring%20Constructions/02-weyl-algebras-and-differential-operators.md): polynomial differential operators, with d x - x d = 1, form a simple Noetherian domain that has no finite-dimensional representations over a field of characteristic 0.

Goldie's theorem names the division rings $`D_i`$ but does not compute them; for a given Ore domain, which division ring is its ring of fractions, and when are two of them the same?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *Lectures on Modules and Rings*. Graduate Texts in Mathematics 189, Springer, 1999. [doi:10.1007/978-1-4612-0525-8](https://doi.org/10.1007/978-1-4612-0525-8). Uniform dimension (section 6), classical rings of quotients and the Ore condition (section 10), Goldie's theorems (section 11).
- Goodearl, K. R., and R. B. Warfield, Jr. *An Introduction to Noncommutative Noetherian Rings*, 2nd ed. London Mathematical Society Student Texts 61, Cambridge University Press, 2004. [doi:10.1017/CBO9780511841699](https://doi.org/10.1017/CBO9780511841699). Rings of fractions and Goldie's theorem for Noetherian rings, with the free algebra as a non-example.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30, American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 2: quotient rings, essential ideals and the proof of Goldie's theorem.
- Ore, O. "Linear equations in non-commutative fields." *Annals of Mathematics* 32 (1931), 463–477. [doi:10.2307/1968245](https://doi.org/10.2307/1968245). The original fraction construction under the Ore condition.
- Goldie, A. W. "Semi-prime rings with maximum condition." *Proceedings of the London Mathematical Society* (3) 10 (1960), 201–220. [doi:10.1112/plms/s3-10.1.201](https://doi.org/10.1112/plms/s3-10.1.201). The semiprime theorem; the prime case is Goldie's 1958 paper in the same journal.
