# The Jacobson radical: the elements that every simple module ignores, why it is nilpotent for an Artinian ring, and Nakayama's lemma without commutativity

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → The Jacobson radical

---

## General Overview

Take the 2 by 2 upper triangular matrices with rational entries, $`\begin{pmatrix} a & b \\ 0 & d \end{pmatrix}`$. Call this ring $`T`$. Its members act on column vectors $`(u, v)`$ of $`\mathbb{Q}^2`$, and the order of a product matters.

A space that a ring acts on, compatibly with addition, is a **module** ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)). $`T`$ has exactly two smallest modules. One is the line of vectors $`(u, 0)`$, where a matrix acts by multiplying by $`a`$. The other is what is left after that line is crushed to zero, where a matrix acts by multiplying by $`d`$. A module with no smaller pieces inside it is called **simple** (defined in [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)).

Now take $`x = \begin{pmatrix} 0 & 5 \\ 0 & 0 \end{pmatrix}`$. It sends $`(u, v)`$ to $`(5v, 0)`$. On the line it gives 0, since $`v = 0`$ there. On the crushed piece it also gives 0, since its output lies on the line. So $`x`$ acts as zero on both simple modules. The matrices that do this, the ones with $`a = d = 0`$, form the **Jacobson radical** $`J(T)`$.

Cut the radical away and $`T`$ becomes two separate copies of $`\mathbb{Q}`$, the pair $`(a, d)`$. The radical also squares to zero: $`x`$ times any matrix with $`a = d = 0`$ gives 0.

**The Jacobson radical is the set of ring elements that act as zero on every simple module; an element is in it exactly when 1 minus any multiple of it is invertible, it makes Nakayama's lemma work over any ring, and for a left Artinian ring it is nilpotent with a semisimple quotient.**

**What kind of fact this is:** a definition with four theorems: the units test, left equals right, Nakayama's lemma, and the Artinian structure. All are proved on this card in Why it works, except Maschke's theorem, which is cited.

### The picture: two simple modules, one radical

```mermaid
flowchart LR
    T["T: matrices [a, b; 0, d]"] -->|"acts on the line (u, 0) by a"| S1["simple module S1"]
    T -->|"acts on Q^2 / line by d"| S2["simple module S2"]
    X["x = [0, 5; 0, 0]"] -->|"acts as 0"| S1
    X -->|"acts as 0"| S2
    X --> J["x lies in J(T)"]
```

Every simple module of $`T`$ is one of these two, so $`J(T)`$ is exactly the matrices that kill both.

---

## The formula

Notation first, in words. $`R`$ is a ring with 1, where $`ab`$ and $`ba`$ may differ. A **left ideal** is a subset closed under addition and under multiplying on the left by any member of $`R`$. A **maximal left ideal** $`\mathfrak{m}`$ is a left ideal other than $`R`$ with nothing strictly between it and $`R`$. For a module $`S`$, its **annihilator** $`\mathrm{ann}(S)`$ is the set of ring elements that send all of $`S`$ to 0. An ideal that is the annihilator of a simple module is called **primitive**.

```math
J(R) = \bigcap_{\mathfrak{m} \text{ maximal left ideal}} \mathfrak{m} = \bigcap_{S \text{ simple left module}} \mathrm{ann}(S)
```

**Read it aloud:** the radical is the overlap of all maximal left ideals, and also the overlap of the annihilators of all simple modules.

The working test needs no list of ideals:

```math
x \in J(R) \iff 1 - rx \text{ is invertible for every } r \in R
```

**Read it aloud:** x is in the radical exactly when one minus r times x has an inverse, whatever r is.

Two consequences carry the rest of the card. For a module $`M`$, $`JM`$ is the set of sums of products $`jm`$ with $`j`$ in $`J(R)`$ and $`m`$ in $`M`$.

```math
M \text{ finitely generated and } J(R)\,M = M \implies M = 0
```

**Read it aloud:** if the radical times a finitely generated module gives the whole module back, the module is zero. This is Nakayama's lemma, now for any ring.

```math
R \text{ left Artinian} \implies J(R)^t = 0 \text{ for some } t, \text{ and } R/J(R) \text{ is semisimple}
```

**Read it aloud:** if every falling chain of left ideals stops, some power of the radical is zero, and what is left after removing it splits into simple pieces.

In the example, $`T/J(T)`$ is $`\mathbb{Q} \times \mathbb{Q}`$, the diagonal pair $`(a, d)`$, and $`J(T)^2 = 0`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | a ring with 1, products in either order | $`T`$, the upper triangular 2 by 2 matrices over $`\mathbb{Q}`$ | — |
| $`J(R)`$, or $`J`$ | the Jacobson radical | matrices with $`a = d = 0`$ | a bigger radical, a smaller semisimple part |
| $`\mathfrak{m}`$ | a maximal left ideal | over $`\mathbb{F}_3`$, $`T`$ has 2 | more of them, a smaller overlap |
| $`S`$, $`\mathrm{ann}(S)`$ | a simple module; the elements that kill it | the line $`(u, 0)`$; matrices with $`a = 0`$ | — |
| $`x`$, $`r`$ | the element under test; any multiplier | $`x = \begin{pmatrix} 0 & 5 \\ 0 & 0 \end{pmatrix}`$ | — |
| $`M`$, $`JM`$, $`u_i`$, $`j_i`$ | a module; the radical times it; generators of $`M`$; coefficients from $`J`$ | $`\mathbb{Q}^2`$; the line $`(u, 0)`$ | — |
| $`t`$ | the nilpotency index, the first power of $`J`$ that is 0 | 2 | a longer chain of radical layers |
| $`T_2(\mathbb{F}_3)`$, $`M_2(\mathbb{F}_2)`$ | finite test rings: $`T`$ with entries mod 3; all 2 by 2 matrices mod 2 | 27 and 16 members | — |
| $`k[G]`$, $`N`$ | a group ring: sums of group elements with coefficients in a field $`k`$; the sum of all group elements | $`\mathbb{F}_2[C_2]`$ with $`g^2 = 1`$; $`N = 1 + g`$ | — |
| $`\lvert G\rvert`$, $`\mathrm{char}\, k`$ | the group's size; the prime $`p`$ with $`p \cdot 1 = 0`$ in $`k`$ | 2 and 2 | — |
| $`\mathbb{Q}[[x]]`$, $`\mathbb{Q}((x))`$ | power series in $`x`$ with rational coefficients; the same with finitely many negative powers allowed (Laurent series) | $`J = (x)`$, the series with constant term 0; $`x^{-6}`$ | — |
| $`C_n`$, $`S_3`$ | the cyclic group of size $`n`$; the 6 rearrangements of three things | $`C_2 = \{1, g\}`$ | a bigger group, a bigger ring to search |

In $`\mathbb{Q}[[x]]`$ and $`\mathbb{Q}((x))`$, $`x`$ is the series variable, not the element under test.

### When it holds

- **Any ring with 1, for the definition, the units test and Nakayama.** No commutativity or finiteness is needed. Without a 1, Jacobson 1945 restates the test with quasi-inverses: $`1 - rx`$ having an inverse $`1 - y`$ becomes $`rx + y - y\,rx = 0`$, an equation with no 1 in it.
- **Nakayama needs M finitely generated.** The Laurent series $`\mathbb{Q}((x))`$ satisfy $`x\,\mathbb{Q}((x)) = \mathbb{Q}((x))`$ and are not 0.
- **Nilpotency needs a left Artinian ring.** $`\mathbb{Q}[[x]]`$ has $`J = (x)`$, and no power of $`x`$ is 0.
- **A semisimple quotient needs Artinian too.** $`\mathbb{Z}`$ has $`J = 0`$, yet $`2\mathbb{Z}`$ has no complement.
- **The units test needs every r.** Trying only $`r = 1`$ lets in elements that are not in the radical; the example is in The usual mistake.

---

## Why it works

### Step 0: a simple module is a ring modulo a maximal left ideal

Pick a nonzero vector $`s`$ in a simple module $`S`$. The multiples $`rs`$ form a submodule that is not zero, so they fill all of $`S`$. The elements with $`rs = 0`$ form a left ideal, and $`S`$ is $`R`$ modulo that left ideal. It is maximal, because a bigger left ideal would give a smaller nonzero piece of $`S`$.

So "kills every simple module" and "lies in every maximal left ideal" are the same condition. If $`x`$ kills $`R/\mathfrak{m}`$, it kills the coset of 1, so $`x`$ is in $`\mathfrak{m}`$. If $`x`$ is in every maximal left ideal, it kills every nonzero $`s`$ in every simple module, since the elements killing $`s`$ form a maximal left ideal. An annihilator is a two-sided ideal, so $`J(R)`$ is two-sided.

On $`T`$: the line $`(u, 0)`$ is $`T`$ modulo the left ideal of matrices with $`a = 0`$. Over $`\mathbb{F}_3`$ the check finds 2 maximal left ideals, and their overlap has 3 members, the matrices with $`a = d = 0`$.

### Step 1: the units test

Suppose $`x`$ is in every maximal left ideal and $`1 - rx`$ has no left inverse. Then the multiples of $`1 - rx`$ form a proper left ideal. Every proper left ideal lies in a maximal one, $`\mathfrak{m}`$. Both $`rx`$ and $`1 - rx`$ are in $`\mathfrak{m}`$, so their sum 1 is too, which is impossible. So $`1 - rx`$ has a left inverse $`u`$.

The left inverse is two-sided. From $`u(1 - rx) = 1`$, $`u = 1 + urx`$, and $`urx`$ is in $`J`$, so $`u`$ itself has a left inverse $`v`$. Then $`v = v\,u\,(1 - rx) = 1 - rx`$, so $`u`$ and $`1 - rx`$ are inverse both ways.

Conversely, if $`x`$ misses some maximal $`\mathfrak{m}`$, then $`\mathfrak{m}`$ together with the multiples of $`x`$ is all of $`R`$. So $`1 = m + rx`$ for some $`m`$ in $`\mathfrak{m}`$, and $`1 - rx = m`$ lies in a proper left ideal, with no left inverse.

On $`T`$: for $`x`$ with $`a = d = 0`$ and any $`r`$, $`rx`$ also has zero diagonal. So $`1 - rx`$ has 1 on the diagonal and its inverse just flips the sign of the corner. A matrix with a nonzero diagonal, $`x = \begin{pmatrix} 1 & 5 \\ 0 & 3 \end{pmatrix}`$, fails with $`r = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}`$: $`1 - rx = \begin{pmatrix} 0 & -5 \\ 0 & 1 \end{pmatrix}`$, determinant 0.

### Step 2: left and right give the same radical

The same construction with right ideals gives a right radical. It is the same set, because of one identity: if $`1 - ab`$ has inverse $`c`$, then $`1 - ba`$ has inverse $`1 + bca`$.

<details>
<summary>Detailed proof: the 1 − ab identity, and why it makes left equal right</summary>

Multiply out, using $`c(1 - ab) = 1`$, which gives $`cab = c - 1`$:

$`\displaystyle (1 + bca)(1 - ba) = 1 - ba + bca - bcaba = 1 - ba + bca - b(c - 1)a = 1.`$

The product in the other order works the same way with $`(1 - ab)c = 1`$. So $`1 - ab`$ is invertible exactly when $`1 - ba`$ is.

Take $`a = r`$ and $`b = x`$. The left test asks that $`1 - rx`$ be invertible for every $`r`$; the right test asks the same of $`1 - xr`$. The identity makes the two tests the same, so the left and right radicals are the same set.

</details>

The checks confirm it on nine finite rings: left and right overlaps agree in each. In $`T_2(\mathbb{F}_3)`$ they agree although its left ideals and right ideals are different families: the matrices with only a top-left entry form a left ideal but not a right one.

### Step 3: Nakayama's lemma without commutativity

[Nakayama's lemma](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/03-nakayamas-lemma.md) proves the commutative local case with a determinant. Determinants need entries that commute. The units test gives a shorter proof that does not.

Suppose $`M`$ is finitely generated, $`JM = M`$, and $`M \neq 0`$. Choose a generating list $`u_1, \dots, u_n`$ that is as short as possible. Since $`u_n`$ is in $`JM`$, it equals $`j_1 u_1 + \dots + j_n u_n`$ with each $`j_i`$ in $`J`$. Move the last term over:

```math
(1 - j_n)\,u_n = j_1 u_1 + \dots + j_{n-1} u_{n-1}
```

By Step 1, $`1 - j_n`$ has an inverse. Multiply by it, and $`u_n`$ is a combination of the others. The list was not shortest, a contradiction. So $`M = 0`$.

As in the commutative case, elements generate $`M`$ exactly when their images generate $`M/JM`$. On $`T_2(\mathbb{F}_3)`$ acting on $`\mathbb{F}_3^2`$, $`JM`$ is the 3 vectors $`(u, 0)`$. A single vector generates the whole module exactly when it lies outside $`JM`$: 6 of the 9 vectors.

### Step 4: in a left Artinian ring the radical is nilpotent

A ring is **left Artinian** when every falling chain of left ideals stops; any finite ring is. The chain $`J \supseteq J^2 \supseteq J^3 \supseteq \dots`$ therefore stops at some $`I = J^t`$ with $`I^2 = I`$. The task is to show $`I = 0`$.

<details>
<summary>Detailed proof: a power of J that equals its own square is zero</summary>

Suppose $`I \neq 0`$. Among left ideals $`L`$ with $`IL \neq 0`$ (there is one: $`L = R`$), the Artinian condition gives a minimal one. Pick $`y`$ in $`L`$ with $`Iy \neq 0`$. Then $`Iy`$ is a left ideal inside $`L`$, and $`I(Iy) = I^2 y = Iy \neq 0`$. Minimality forces $`Iy = L`$.

So $`y = jy`$ for some $`j`$ in $`I`$, which is inside $`J`$. Then $`(1 - j)y = 0`$. By Step 1, $`1 - j`$ is invertible, so $`y = 0`$. That contradicts $`Iy \neq 0`$. Hence $`I = 0`$, and $`J^t = 0`$.

</details>

In the checks, $`T_2(\mathbb{F}_3)`$ has $`J^2 = 0`$, $`\mathbb{F}_3[C_3]`$ has $`J^3 = 0`$ and $`\mathbb{F}_2[C_4]`$ has $`J^4 = 0`$.

### Step 5: what is left is semisimple

In a left Artinian ring, the overlaps of finitely many maximal left ideals form a falling family, so a smallest one exists. It must equal $`J`$: any further maximal left ideal cannot cut it smaller. So $`J = \mathfrak{m}_1 \cap \dots \cap \mathfrak{m}_n`$.

Send $`r`$ to its list of cosets $`(r + \mathfrak{m}_1, \dots, r + \mathfrak{m}_n)`$. The elements sent to zero are exactly $`J`$, so $`R/J`$ sits inside a direct sum of the simple modules $`R/\mathfrak{m}_i`$. A submodule of such a sum is again a sum of simple modules. So $`R/J`$ is a **semisimple** ring: every left ideal has a complement ([Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md)).

The checks test this directly: in all nine rings, each left ideal containing $`J`$ has such a complement modulo $`J`$.

A ring with $`J = 0`$ is called **J-semisimple** (also semiprimitive). $`\mathbb{Z}`$ is one, though not semisimple; a left Artinian J-semisimple ring is semisimple, by this step.

### Step 6: group rings and Maschke's theorem

For a finite group $`G`$ and a field $`k`$, the group ring $`k[G]`$ is finite-dimensional, so it is Artinian. If $`\mathrm{char}\, k`$ does not divide $`\lvert G\rvert`$, Maschke's theorem says $`k[G]`$ is semisimple, so $`J = 0`$ ([Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md)).

If $`p = \mathrm{char}\, k`$ divides $`\lvert G\rvert`$, take $`N`$, the sum of all group elements. Each $`g`$ only reorders the sum, so $`gN = Ng = N`$. Then $`N^2 = \lvert G\rvert\, N = 0`$. The multiples of $`N`$ form a two-sided ideal $`I`$ with $`I^2 = 0`$. Any such ideal is inside $`J`$: for $`y`$ in $`I`$, $`(ry)^2 = 0`$, so $`1 - ry`$ has inverse $`1 + ry`$. So $`J \neq 0`$.

In $`\mathbb{F}_2[C_2]`$, with $`g^2 = 1`$, $`N = 1 + g`$ and $`(1 + g)^2 = 1 + 2g + g^2 = 0`$. The check finds $`J`$ has dimension 1, 0, 0, 2, 3, 1 for $`\mathbb{F}_2[C_2]`$, $`\mathbb{F}_3[C_2]`$, $`\mathbb{F}_2[C_3]`$, $`\mathbb{F}_3[C_3]`$, $`\mathbb{F}_2[C_4]`$ and $`\mathbb{F}_2[S_3]`$. It is nonzero exactly when the characteristic divides the group's size.

---

## Worked numbers, by hand

The ring is $`T`$ over $`\mathbb{Q}`$, with $`T_2(\mathbb{F}_3)`$ as its finite copy for brute force.

| Step | Arithmetic | Value |
| --- | --- | --- |
| $`x = \begin{pmatrix} 0 & 5 \\ 0 & 0 \end{pmatrix}`$ on $`(u, v)`$ | $`(0 \cdot u + 5v,\ 0 \cdot v)`$ | $`(5v, 0)`$: zero on the line and on the quotient |
| units test, any $`r`$ | $`rx`$ has zero diagonal, so $`1 - rx`$ has 1s on it | invertible in all 2401 sampled cases |
| a diagonal element fails | $`x = \begin{pmatrix} 1 & 5 \\ 0 & 3 \end{pmatrix}`$, $`r = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}`$ | $`1 - rx = \begin{pmatrix} 0 & -5 \\ 0 & 1 \end{pmatrix}`$, determinant 0 |
| $`J^2`$ | $`\begin{pmatrix} 0 & 5 \\ 0 & 0 \end{pmatrix}\begin{pmatrix} 0 & 7 \\ 0 & 0 \end{pmatrix}`$ | the zero matrix |
| $`T/J`$ | the diagonal map $`(a, b, d) \mapsto (a, d)`$ respects products, kernel $`J`$ | $`\mathbb{Q} \times \mathbb{Q}`$ |
| over $`\mathbb{F}_3`$ | 27 members, 2 maximal left ideals, 2 maximal right | $`\lvert J\rvert`$ = 3 |
| $`\mathbb{Z}/12`$ | maximal ideals $`(2)`$ and $`(3)`$ overlap in $`(6)`$; $`6 \cdot 6 \equiv 0`$ mod 12 | $`J = \{0, 6\}`$, quotient $`\mathbb{Z}/6 = \mathbb{Z}/2 \times \mathbb{Z}/3`$, semisimple |
| $`\mathbb{Z}`$ | the overlap of $`p\mathbb{Z}`$ for $`p \le 13`$ starts at 30030 | $`J(\mathbb{Z}) = 0`$ |
| $`\mathbb{Q}[[x]]`$ | $`(1 - x)(1 + x + \dots + x^8) = 1 - x^9`$ | $`1 - x`$ is a unit; $`J = (x)`$ |
| the radical of $`T`$ | the corner entry $`b`$, with $`J^2 = 0`$ | **$`J(T) = \{\text{corner matrices}\}`$, $`T/J(T) = \mathbb{Q} \times \mathbb{Q}`$** |

The corner links the two simple modules of $`T`$, and neither of them can see it.

For $`\mathbb{Q}[[x]]`$, any series with constant term 1 is a unit, by solving for one coefficient at a time. The units test with $`r = 2 - x`$ and $`x + 3x^2`$ gives $`1 - 2x - 5x^2 + 3x^3`$, whose inverse begins $`1 + 2x + 9x^2 + 25x^3 + 89x^4`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Take every nilpotent element as radical | $`x = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}`$ in $`M_2(\mathbb{F}_2)`$: $`x^2 = 0`$, yet $`1 - rx`$ has determinant 0, and $`\lvert J\rvert`$ = 1 | $`M_2(\mathbb{F}_2)`$ is simple; nilpotent elements need not form an ideal |
| Drop "Artinian" for nilpotency | $`\mathbb{Q}[[x]]`$: $`J = (x)`$, no power of $`x`$ is 0 | the chain $`(x) \supset (x^2) \supset \dots`$ never stops |
| Drop "Artinian" for the quotient | $`\mathbb{Z}`$: $`J = 0`$, yet $`2\mathbb{Z}`$ meets $`3\mathbb{Z}`$, $`5\mathbb{Z}`$, $`7\mathbb{Z}`$ at 6, 10, 14 | $`\mathbb{Z}`$ is not semisimple, though its radical is 0 |
| Drop "finitely generated" in Nakayama | $`x^{-5} = x \cdot x^{-6}`$, so $`x\,\mathbb{Q}((x)) = \mathbb{Q}((x)) \neq 0`$ | no shortest generating list to shorten |
| Let char k divide the group's size | $`\mathbb{F}_2[C_2]`$: $`J = \{0, 1 + g\}`$; $`\mathbb{F}_3[C_2]`$: $`J = 0`$ | Maschke's averaging divides by 2, impossible mod 2 |

The code prints all five.

---

## Code, from first principles, and it actually runs

Both programs build each finite ring as tables of sums and products and find $`J`$ by three independent roads, the maximal left ideals, the maximal right ideals and the units test, plus a fourth built from the first: the annihilators of the simple modules $`R/\mathfrak{m}`$. The left and right roads cannot agree by accident, since in $`T_2(\mathbb{F}_3)`$ the left ideals and the right ideals are checked to be different families. Powers of $`J`$ are multiplied out, and complements are searched for. Nakayama is checked by listing every submodule of $`\mathbb{F}_3^2`$. The infinite rings are tested in exact integers, a formula against a search or recursion.

### Python

```python
# The Jacobson radical -- the check behind the card.  Standard library only.
# A finite ring is its list of members with addition and multiplication tables.
# J(R) is found four ways: the maximal left ideals, the maximal right ideals,
# the annihilators of simple modules (primitive ideals), and the units test.

def ring(p, n, mul, one):
    el = [tuple(k // p**i % p for i in range(n)) for k in range(p**n)]
    ix = {e: i for i, e in enumerate(el)}
    add = [[ix[tuple((x + y) % p for x, y in zip(a, b))] for b in el] for a in el]
    mult = [[ix[tuple(c % p for c in mul(a, b))] for b in el] for a in el]
    neg = [ix[tuple(-x % p for x in a)] for a in el]
    return el, add, mult, neg, ix[one]
bits = lambda m: [i for i in range(m.bit_length()) if m >> i & 1]
mask = lambda s: sum(1 << i for i in set(s))
size, yn = lambda m: bin(m).count("1"), lambda c: "yes" if c else "no"
def subobjects(add, gen):                 # every submodule: sums of cyclic ones
    found, todo = {1}, [1]                # bit 0 is the zero member
    while todo:
        sub = todo.pop()
        for x in range(len(gen)):
            if not sub >> x & 1:
                k = mask(add[i][y] for i in bits(sub) for y in bits(gen[x]))
                if k not in found: found.add(k); todo.append(k)
    return found
def maximal(found, n):
    proper = [s for s in found if s != (1 << n) - 1]
    return [s for s in proper if not any(s != t and s & t == s for t in proper)]
def meet(masks, n):
    for m in masks: n &= m
    return n
def closure(add, s):                      # the additive group generated by s
    out = {0}
    while True:
        new = out | {add[a][b] for a in out for b in s}
        if new == out: return mask(out)
        out = new
def radical(R):
    el, add, mult, neg, one = R
    n = len(el)
    left = subobjects(add, [mask(mult[r][x] for r in range(n)) for x in range(n)])
    right = subobjects(add, [mask(mult[x][r] for r in range(n)) for x in range(n)])
    ml, mr = maximal(left, n), maximal(right, n)
    prim = [mask(x for x in range(n) if all(m >> mult[x][r] & 1 for r in range(n))) for m in ml]
    units = mask(x for x in range(n) if any(mult[x][y] == one == mult[y][x] for y in range(n)))
    test = mask(x for x in range(n) if all(units >> add[one][neg[mult[r][x]]] & 1 for r in range(n)))
    js = [meet(ml, (1 << n) - 1), meet(mr, (1 << n) - 1), meet(prim, (1 << n) - 1), test]
    J, k, P = js[0], 1, js[0]
    while P != 1 and k < 20:              # powers of J until they reach 0
        P, k = closure(add, {mult[a][b] for a in bits(P) for b in bits(J)}), k + 1
    def splits(base):                     # every left ideal over base has a complement
        over = [s for s in left if s & base == base]
        return all(any(s & t == base and size(s) * size(t) == n * size(base) for t in over) for s in over)
    return dict(n=n, ml=len(ml), mr=len(mr), agree=len(set(js)) == 1, J=J, k=k, ss=splits(1), ssq=splits(J), lr=left == right)
tri = lambda a, b: (a[0] * b[0], a[0] * b[1] + a[1] * b[2], a[2] * b[2])        # [[a, b], [0, d]] as (a, b, d)
m22 = lambda a, b: (a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3], a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3])
def grp(T):                               # group ring: coefficient lists over the group's table
    n = range(len(T))
    return lambda a, b: [sum(a[i] * b[j] for i in n for j in n if T[i][j] == k) for k in n]
cyc = lambda m: [[(i + j) % m for j in range(m)] for i in range(m)]
S3 = [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]
s3 = [[S3.index(tuple(g[h[k]] for k in range(3))) for h in S3] for g in S3]
e = lambda m: tuple(int(i == 0) for i in range(m))
rings = [("T_2(F_3)", 3, 3, tri, (1, 0, 1), 0), ("Z/12", 12, 1, lambda a, b: (a[0] * b[0],), (1,), 0),
         ("M_2(F_2)", 2, 4, m22, (1, 0, 0, 1), 0)] + [
        (f"F_{p}[{g}]", p, len(t), grp(t), e(len(t)), len(t)) for p, g, t in
        [(2, "C_2", cyc(2)), (3, "C_2", cyc(2)), (2, "C_3", cyc(3)), (3, "C_3", cyc(3)), (2, "C_4", cyc(4)), (2, "S_3", s3)]]
dims = []
for name, p, n, mul, one, order in rings:
    R = ring(p, n, mul, one)
    d = radical(R)
    print(f"{name}: {d['n']} members; maximal left ideals {d['ml']}, maximal right {d['mr']}; "
          f"J by left = right = primitive = units: {yn(d['agree'])}; |J| = {size(d['J'])}; J^{d['k']} = 0; "
          f"R semisimple: {yn(d['ss'])}; R/J semisimple: {yn(d['ssq'])}")
    assert d["agree"] and d["ssq"] and d["ss"] == (d["J"] == 1) and d["k"] < 20
    Jm = [R[0][i] for i in bits(d["J"])]
    if order:
        dims.append(dim := next(k for k in range(9) if p**k == len(Jm)))
        print(f"  char {p}, |G| = {order}: {p} divides |G|: {yn(order % p == 0)}; dim J = {dim}; "
              f"sum of the group in J: {yn(tuple([1] * order) in Jm)}")
        assert (dim > 0) == (order % p == 0) == (tuple([1] * order) in Jm)
    if name == "T_2(F_3)":
        T, JT = R, d["J"]
        print(f"  radical = [[0, b], [0, 0]] for b in {[m[1] for m in Jm]}"); assert Jm == [(0, b, 0) for b in range(3)]
        hom = all(tuple(mul(x, y)[i] % 3 for i in (0, 2)) == (x[0] * y[0] % 3, x[2] * y[2] % 3) for x in R[0] for y in R[0])
        ker = mask(i for i, x in enumerate(R[0]) if x[0] == x[2] == 0)
        print(f"  diagonal map to F_3 x F_3 respects products: {yn(hom)}; its kernel is J: {yn(ker == JT)}")
        print(f"  left ideals = right ideals: {yn(d['lr'])}"); assert hom and ker == JT and not d["lr"]
    if name == "Z/12":
        print(f"  radical = {[m[0] for m in Jm]}; 6 * 6 mod 12 = {36 % 12}"); assert Jm == [(0,), (6,)]
    if name == "M_2(F_2)":
        x, r, I = (0, 1, 0, 0), (0, 0, 1, 0), (1, 0, 0, 1)
        u = tuple((i - c) % 2 for i, c in zip(I, m22(r, x)))
        print(f"  x = [[0, 1], [0, 0]]: x^2 = {[c % 2 for c in m22(x, x)]}; 1 - x = {[(i - c) % 2 for i, c in zip(I, x)]} "
              f"is a unit; with r = [[0, 0], [1, 0]], 1 - rx = {list(u)}, determinant {(u[0] * u[3] - u[1] * u[2]) % 2}")
        assert size(d["J"]) == 1 and (u[0] * u[3] - u[1] * u[2]) % 2 == 0
print(f"group rings, dim J: {dims}")
assert dims == [1, 0, 0, 2, 3, 1]
# Nakayama on the column module M = F_3^2 of T_2(F_3): t . (u, v) = (a u + b v, d v)
el, add, mult, neg, one = T
col = [(u, v) for v in range(3) for u in range(3)]
act = lambda t, w: col.index(((t[0] * w[0] + t[1] * w[1]) % 3, t[2] * w[1] % 3))
addM = [[col.index(((a[0] + b[0]) % 3, (a[1] + b[1]) % 3)) for b in col] for a in col]
gen = [mask(act(t, w) for t in el) for w in col]
JM = closure(addM, {act(el[j], w) for j in bits(JT) for w in col})
whole = (1 << 9) - 1
gens = mask(w for w in range(9) if gen[w] == whole)
full = [s for s in subobjects(addM, gen) if size(mask(addM[a][b] for a in bits(s) for b in bits(JM))) == 9]
print(f"column module F_3^2: JM = {[col[w] for w in bits(JM)]}; single generators {size(gens)} of 9, "
      f"exactly those outside JM: {yn(gens == whole ^ JM)}")
print(f"submodules N with N + JM = M: {len(full)}, and N = M: {yn(full == [whole])}")
assert gens == whole ^ JM and full == [whole]
# Over Q and Z: integer arithmetic, exact
cases = [(p, q, s, b) for p in range(-3, 4) for q in range(-3, 4) for s in range(-3, 4) for b in range(-3, 4)]
ok = all(tri(u, (1, -u[1], 1)) == (1, 0, 1) == tri((1, -u[1], 1), u) for u in
         [tuple(i - c for i, c in zip((1, 0, 1), tri((p, q, s), (0, b, 0)))) for p, q, s, b in cases])
u = tuple(i - c for i, c in zip((1, 0, 1), tri((1, 0, 0), (1, 5, 3))))
print(f"T_2(Q): 1 - rx invertible for x = [[0, b], [0, 0]], all {len(cases)} cases with entries -3..3: {yn(ok)}")
print(f"T_2(Q): x = [[1, 5], [0, 3]], r = [[1, 0], [0, 0]]: 1 - rx = [[{u[0]}, {u[1]}], [0, {u[2]}]], determinant {u[0] * u[2]}")
z = tri((0, 5, 0), (0, 7, 0))
print(f"T_2(Q): [[0, 5], [0, 0]] times [[0, 7], [0, 0]] = [[{z[0]}, {z[1]}], [0, {z[2]}]]")
assert ok and u[0] * u[2] == 0
def pmul(f, g, n): return [sum(f[i] * g[k - i] for i in range(k + 1) if i < len(f) and k - i < len(g)) for k in range(n + 1)]
def inv(f, n):                            # power series inverse, f[0] = 1
    g = [1]
    for k in range(1, n + 1): g.append(-sum(f[i] * g[k - i] for i in range(1, min(k, len(f) - 1) + 1)))
    return g
geo, f = inv([1, -1], 8), [1] + [-c for c in pmul([2, -1], [0, 1, 3], 3)[1:]]
print(f"Q[[x]]: inverse of 1 - x to degree 8: {geo}; (1 - x) times it: {pmul([1, -1], geo, 9)}")
print(f"Q[[x]]: 1 - (2 - x)(x + 3x^2) = {f}; inverse to degree 8: {inv(f, 8)}")
assert geo == [1] * 9 and pmul(f, inv(f, 8), 8) == [1] + [0] * 8
zJ = [x for x in range(-20, 21) if all(1 - r * x in (1, -1) for r in range(-3, 4))]
primes = [2, 3, 5, 7, 11, 13]
low = next(m for m in range(1, 10**5) if all(m % q == 0 for q in primes))
meets = [next(m for m in range(1, 100) if m % 2 == 0 and m % q == 0) for q in (3, 5, 7)]
print(f"Z: x in -20..20 with 1 - rx = 1 or -1 for every r in -3..3: {zJ}")
print(f"Z: smallest positive member of pZ for every p in {primes}: {low}; product of the primes {2 * 3 * 5 * 7 * 11 * 13}")
print(f"Z: 2Z meets 3Z, 5Z, 7Z at {meets}, so 2Z has no complement")
print(f"Laurent series: x times x^-6 = x^{1 - 6}, so x Q((x)) = Q((x)), which is not 0")
assert zJ == [0] and low == 30030 and meets == [6, 10, 14]
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
T_2(F_3): 27 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 3; J^2 = 0; R semisimple: no; R/J semisimple: yes
  radical = [[0, b], [0, 0]] for b in [0, 1, 2]
  diagonal map to F_3 x F_3 respects products: yes; its kernel is J: yes
  left ideals = right ideals: no
Z/12: 12 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 2; J^2 = 0; R semisimple: no; R/J semisimple: yes
  radical = [0, 6]; 6 * 6 mod 12 = 0
M_2(F_2): 16 members; maximal left ideals 3, maximal right 3; J by left = right = primitive = units: yes; |J| = 1; J^1 = 0; R semisimple: yes; R/J semisimple: yes
  x = [[0, 1], [0, 0]]: x^2 = [0, 0, 0, 0]; 1 - x = [1, 1, 0, 1] is a unit; with r = [[0, 0], [1, 0]], 1 - rx = [1, 0, 0, 0], determinant 0
F_2[C_2]: 4 members; maximal left ideals 1, maximal right 1; J by left = right = primitive = units: yes; |J| = 2; J^2 = 0; R semisimple: no; R/J semisimple: yes
  char 2, |G| = 2: 2 divides |G|: yes; dim J = 1; sum of the group in J: yes
F_3[C_2]: 9 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 1; J^1 = 0; R semisimple: yes; R/J semisimple: yes
  char 3, |G| = 2: 3 divides |G|: no; dim J = 0; sum of the group in J: no
F_2[C_3]: 8 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 1; J^1 = 0; R semisimple: yes; R/J semisimple: yes
  char 2, |G| = 3: 2 divides |G|: no; dim J = 0; sum of the group in J: no
F_3[C_3]: 27 members; maximal left ideals 1, maximal right 1; J by left = right = primitive = units: yes; |J| = 9; J^3 = 0; R semisimple: no; R/J semisimple: yes
  char 3, |G| = 3: 3 divides |G|: yes; dim J = 2; sum of the group in J: yes
F_2[C_4]: 16 members; maximal left ideals 1, maximal right 1; J by left = right = primitive = units: yes; |J| = 8; J^4 = 0; R semisimple: no; R/J semisimple: yes
  char 2, |G| = 4: 2 divides |G|: yes; dim J = 3; sum of the group in J: yes
F_2[S_3]: 64 members; maximal left ideals 4, maximal right 4; J by left = right = primitive = units: yes; |J| = 2; J^2 = 0; R semisimple: no; R/J semisimple: yes
  char 2, |G| = 6: 2 divides |G|: yes; dim J = 1; sum of the group in J: yes
group rings, dim J: [1, 0, 0, 2, 3, 1]
column module F_3^2: JM = [(0, 0), (1, 0), (2, 0)]; single generators 6 of 9, exactly those outside JM: yes
submodules N with N + JM = M: 1, and N = M: yes
T_2(Q): 1 - rx invertible for x = [[0, b], [0, 0]], all 2401 cases with entries -3..3: yes
T_2(Q): x = [[1, 5], [0, 3]], r = [[1, 0], [0, 0]]: 1 - rx = [[0, -5], [0, 1]], determinant 0
T_2(Q): [[0, 5], [0, 0]] times [[0, 7], [0, 0]] = [[0, 0], [0, 0]]
Q[[x]]: inverse of 1 - x to degree 8: [1, 1, 1, 1, 1, 1, 1, 1, 1]; (1 - x) times it: [1, 0, 0, 0, 0, 0, 0, 0, 0, -1]
Q[[x]]: 1 - (2 - x)(x + 3x^2) = [1, -2, -5, 3]; inverse to degree 8: [1, 2, 9, 25, 89, 276, 922, 2957, 9696]
Z: x in -20..20 with 1 - rx = 1 or -1 for every r in -3..3: [0]
Z: smallest positive member of pZ for every p in [2, 3, 5, 7, 11, 13]: 30030; product of the primes 30030
Z: 2Z meets 3Z, 5Z, 7Z at [6, 10, 14], so 2Z has no complement
Laurent series: x times x^-6 = x^-5, so x Q((x)) = Q((x)), which is not 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// The Jacobson radical -- the same check as the Python, in Rust.  No crates.
// A finite ring is its list of members with addition and multiplication tables.
// J(R) is found four ways: the maximal left ideals, the maximal right ideals,
// the annihilators of simple modules (primitive ideals), and the units test.
use std::collections::HashSet;
type Mul = Box<dyn Fn(&[i64], &[i64]) -> Vec<i64>>;
struct Ring { el: Vec<Vec<i64>>, add: Vec<Vec<usize>>, mult: Vec<Vec<usize>>, neg: Vec<usize>, one: usize }

fn ring(p: i64, n: u32, mul: &Mul, one: &[i64]) -> Ring {
    let el: Vec<Vec<i64>> = (0..p.pow(n)).map(|k| (0..n).map(|i| k / p.pow(i) % p).collect()).collect();
    let ix = |v: Vec<i64>| el.iter().position(|e| *e == v.iter().map(|c| c.rem_euclid(p)).collect::<Vec<_>>()).unwrap();
    let add = el.iter().map(|a| el.iter().map(|b| ix(a.iter().zip(b).map(|(x, y)| x + y).collect())).collect()).collect();
    let mult = el.iter().map(|a| el.iter().map(|b| ix(mul(a, b))).collect()).collect();
    let (neg, one) = (el.iter().map(|a| ix(a.iter().map(|x| -x).collect())).collect(), ix(one.to_vec()));
    Ring { el, add, mult, neg, one }
}
fn bits(m: u128) -> Vec<usize> { (0..128).filter(|i| m >> i & 1 == 1).collect() }
fn mask<I: IntoIterator<Item = usize>>(s: I) -> u128 { s.into_iter().fold(0, |m, i| m | 1 << i) }
fn size(m: u128) -> u32 { m.count_ones() }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn subobjects(add: &[Vec<usize>], gen: &[u128]) -> Vec<u128> {   // every submodule: sums of cyclic ones
    let (mut found, mut todo) = (HashSet::from([1u128]), vec![1u128]); // bit 0 is the zero member
    while let Some(sub) = todo.pop() {
        for x in (0..gen.len()).filter(|&x| sub >> x & 1 == 0) {
            let k = mask(bits(sub).iter().flat_map(|&i| bits(gen[x]).into_iter().map(move |y| add[i][y])));
            if found.insert(k) { todo.push(k) }
        }
    }
    found.into_iter().collect()
}
fn maximal(found: &[u128], n: usize) -> Vec<u128> {
    let proper: Vec<u128> = found.iter().copied().filter(|&s| s != (1u128 << n) - 1).collect();
    proper.iter().copied().filter(|&s| !proper.iter().any(|&t| s != t && s & t == s)).collect()
}
fn meet(ms: &[u128], n: usize) -> u128 { ms.iter().fold((1u128 << n) - 1, |a, m| a & m) }
fn closure(add: &[Vec<usize>], s: &HashSet<usize>) -> u128 {   // the additive group generated by s
    let mut out: HashSet<usize> = HashSet::from([0]);
    loop {
        let mut new = out.clone(); new.extend(out.iter().flat_map(|&a| s.iter().map(move |&b| add[a][b])));
        if new == out { return mask(out) }
        out = new;
    }
}
struct Rad { n: usize, ml: usize, mr: usize, agree: bool, j: u128, k: usize, ss: bool, ssq: bool, lr: bool }
fn radical(r: &Ring) -> Rad {
    let n = r.el.len();
    let left = subobjects(&r.add, &(0..n).map(|x| mask((0..n).map(|s| r.mult[s][x]))).collect::<Vec<_>>());
    let right = subobjects(&r.add, &(0..n).map(|x| mask((0..n).map(|s| r.mult[x][s]))).collect::<Vec<_>>());
    let (ml, mr, lr) = (maximal(&left, n), maximal(&right, n), left.len() == right.len() && left.iter().all(|s| right.contains(s)));
    let prim: Vec<u128> = ml.iter().map(|&m| mask((0..n).filter(|&x| (0..n).all(|s| m >> r.mult[x][s] & 1 == 1)))).collect();
    let units = mask((0..n).filter(|&x| (0..n).any(|y| r.mult[x][y] == r.one && r.mult[y][x] == r.one)));
    let test = mask((0..n).filter(|&x| (0..n).all(|s| units >> r.add[r.one][r.neg[r.mult[s][x]]] & 1 == 1)));
    let js = [meet(&ml, n), meet(&mr, n), meet(&prim, n), test];
    let (j, mut k, mut p) = (js[0], 1, js[0]);
    while p != 1 && k < 20 {                                       // powers of J until they reach 0
        let prods: HashSet<usize> = bits(p).iter().flat_map(|&a| bits(j).into_iter().map(move |b| (a, b))).map(|(a, b)| r.mult[a][b]).collect();
        p = closure(&r.add, &prods); k += 1;
    }
    let splits = |base: u128| {                                    // every left ideal over base has a complement
        let over: Vec<u128> = left.iter().copied().filter(|&s| s & base == base).collect();
        over.iter().all(|&s| over.iter().any(|&t| s & t == base && size(s) * size(t) == n as u32 * size(base)))
    };
    Rad { n, ml: ml.len(), mr: mr.len(), agree: js.iter().all(|&x| x == js[0]), j, k, ss: splits(1), ssq: splits(j), lr }
}
fn tri(a: &[i64], b: &[i64]) -> Vec<i64> { vec![a[0] * b[0], a[0] * b[1] + a[1] * b[2], a[2] * b[2]] } // [[a, b], [0, d]]
fn m22(a: &[i64], b: &[i64]) -> Vec<i64> { vec![a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3], a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3]] }
fn grp(t: Vec<Vec<usize>>) -> Mul {                                // group ring: coefficient lists over the group's table
    Box::new(move |a, b| (0..t.len()).map(|k| { let mut c = 0;
        for i in 0..t.len() { for j in 0..t.len() { if t[i][j] == k { c += a[i] * b[j] } } } c }).collect())
}
fn cyc(m: usize) -> Vec<Vec<usize>> { (0..m).map(|i| (0..m).map(|j| (i + j) % m).collect()).collect() }
fn e(m: usize) -> Vec<i64> { (0..m).map(|i| (i == 0) as i64).collect() }
fn pmul(f: &[i64], g: &[i64], n: usize) -> Vec<i64> {
    (0..=n).map(|k| (0..=k).filter(|&i| i < f.len() && k - i < g.len()).map(|i| f[i] * g[k - i]).sum()).collect()
}
fn inv(f: &[i64], n: usize) -> Vec<i64> {                          // power series inverse, f[0] = 1
    let mut g = vec![1i64];
    for k in 1..=n { let s: i64 = (1..=k.min(f.len() - 1)).map(|i| f[i] * g[k - i]).sum(); g.push(-s) }
    g
}
fn main() {
    let s3p = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    let s3: Vec<Vec<usize>> = s3p.iter().map(|g| s3p.iter().map(|h| {
        let c = [g[h[0]], g[h[1]], g[h[2]]]; s3p.iter().position(|x| *x == c).unwrap() }).collect()).collect();
    let mut rings: Vec<(String, i64, u32, Mul, Vec<i64>, usize)> = vec![
        ("T_2(F_3)".into(), 3, 3, Box::new(|a, b| tri(a, b)), vec![1, 0, 1], 0),
        ("Z/12".into(), 12, 1, Box::new(|a, b| vec![a[0] * b[0]]), vec![1], 0),
        ("M_2(F_2)".into(), 2, 4, Box::new(|a, b| m22(a, b)), vec![1, 0, 0, 1], 0)];
    for (p, g, t) in [(2, "C_2", cyc(2)), (3, "C_2", cyc(2)), (2, "C_3", cyc(3)), (3, "C_3", cyc(3)), (2, "C_4", cyc(4)), (2, "S_3", s3)] {
        let m = t.len();
        rings.push((format!("F_{}[{}]", p, g), p, m as u32, grp(t), e(m), m));
    }
    let (mut dims, mut tring, mut jt) = (vec![], None, 0u128);
    for (name, p, n, mul, one, order) in rings {
        let r = ring(p, n, &mul, &one); let d = radical(&r);
        println!("{}: {} members; maximal left ideals {}, maximal right {}; J by left = right = primitive = units: {}; |J| = {}; J^{} = 0; R semisimple: {}; R/J semisimple: {}",
                 name, d.n, d.ml, d.mr, yn(d.agree), size(d.j), d.k, yn(d.ss), yn(d.ssq));
        assert!(d.agree && d.ssq && d.ss == (d.j == 1) && d.k < 20);
        let jm: Vec<Vec<i64>> = bits(d.j).iter().map(|&i| r.el[i].clone()).collect();
        if order > 0 {
            let (dim, in_j) = ((0..9).find(|&k| p.pow(k) == jm.len() as i64).unwrap(), jm.contains(&vec![1; order]));
            dims.push(dim);
            println!("  char {}, |G| = {}: {} divides |G|: {}; dim J = {}; sum of the group in J: {}", p, order, p, yn(order as i64 % p == 0), dim, yn(in_j));
            assert!((dim > 0) == (order as i64 % p == 0) && (dim > 0) == in_j);
        }
        if name == "T_2(F_3)" {
            println!("  radical = [[0, b], [0, 0]] for b in {:?}", jm.iter().map(|m| m[1]).collect::<Vec<_>>());
            assert!(jm == (0..3).map(|b| vec![0, b, 0]).collect::<Vec<_>>());
            let hom = r.el.iter().all(|x| r.el.iter().all(|y| { let z = tri(x, y); z[0] % 3 == x[0] * y[0] % 3 && z[2] % 3 == x[2] * y[2] % 3 }));
            let ker = mask((0..r.el.len()).filter(|&i| r.el[i][0] == 0 && r.el[i][2] == 0));
            println!("  diagonal map to F_3 x F_3 respects products: {}; its kernel is J: {}", yn(hom), yn(ker == d.j));
            println!("  left ideals = right ideals: {}", yn(d.lr)); assert!(hom && ker == d.j && !d.lr); jt = d.j; tring = Some(r);
        } else if name == "Z/12" {
            println!("  radical = {:?}; 6 * 6 mod 12 = {}", jm.iter().map(|m| m[0]).collect::<Vec<_>>(), 36 % 12); assert!(jm == vec![vec![0], vec![6]]);
        } else if name == "M_2(F_2)" {
            let (x, rr, id) = ([0i64, 1, 0, 0], [0i64, 0, 1, 0], [1i64, 0, 0, 1]);
            let rx = m22(&rr, &x);
            let u: Vec<i64> = (0..4).map(|i| (id[i] - rx[i]).rem_euclid(2)).collect();
            let det = (u[0] * u[3] - u[1] * u[2]).rem_euclid(2);
            println!("  x = [[0, 1], [0, 0]]: x^2 = {:?}; 1 - x = {:?} is a unit; with r = [[0, 0], [1, 0]], 1 - rx = {:?}, determinant {}",
                     m22(&x, &x).iter().map(|c| c % 2).collect::<Vec<_>>(), (0..4).map(|i| (id[i] - x[i]).rem_euclid(2)).collect::<Vec<_>>(), u, det);
            assert!(size(d.j) == 1 && det == 0);
        }
    }
    println!("group rings, dim J: {:?}", dims);
    assert!(dims == vec![1, 0, 0, 2, 3, 1]);
    // Nakayama on the column module M = F_3^2 of T_2(F_3): t . (u, v) = (a u + b v, d v)
    let t = tring.unwrap();
    let col: Vec<(i64, i64)> = (0..3).flat_map(|v| (0..3).map(move |u| (u, v))).collect();
    let at = |w: (i64, i64)| col.iter().position(|&c| c == w).unwrap();
    let act = |s: &[i64], w: (i64, i64)| at(((s[0] * w.0 + s[1] * w.1) % 3, s[2] * w.1 % 3));
    let add_m: Vec<Vec<usize>> = col.iter().map(|a| col.iter().map(|b| at(((a.0 + b.0) % 3, (a.1 + b.1) % 3))).collect()).collect();
    let gen: Vec<u128> = col.iter().map(|&w| mask(t.el.iter().map(|s| act(s, w)))).collect();
    let jm_set: HashSet<usize> = bits(jt).iter().flat_map(|&j| col.iter().map(|&w| act(&t.el[j], w)).collect::<Vec<_>>()).collect();
    let jmod = closure(&add_m, &jm_set);
    let whole = (1u128 << 9) - 1;
    let gens = mask((0..9).filter(|&w| gen[w] == whole));
    let full: Vec<u128> = subobjects(&add_m, &gen).into_iter()
        .filter(|&s| size(mask(bits(s).iter().flat_map(|&a| bits(jmod).into_iter().map(|b| add_m[a][b]).collect::<Vec<_>>()))) == 9).collect();
    println!("column module F_3^2: JM = {:?}; single generators {} of 9, exactly those outside JM: {}",
             bits(jmod).iter().map(|&w| col[w]).collect::<Vec<_>>(), size(gens), yn(gens == whole ^ jmod));
    println!("submodules N with N + JM = M: {}, and N = M: {}", full.len(), yn(full == vec![whole]));
    assert!(gens == whole ^ jmod && full == vec![whole]);
    // Over Q and Z: integer arithmetic, exact
    let cases: Vec<[i64; 4]> = (0..2401).map(|k| [k / 343 - 3, k / 49 % 7 - 3, k / 7 % 7 - 3, k % 7 - 3]).collect();
    let ok = cases.iter().all(|c| { let rx = tri(&c[..3], &[0, c[3], 0]); let u = [1 - rx[0], -rx[1], 1 - rx[2]];
        let w = [1, -u[1], 1]; tri(&u, &w) == vec![1, 0, 1] && tri(&w, &u) == vec![1, 0, 1] });
    let rx = tri(&[1, 0, 0], &[1, 5, 3]);
    let u = [1 - rx[0], -rx[1], 1 - rx[2]];
    println!("T_2(Q): 1 - rx invertible for x = [[0, b], [0, 0]], all {} cases with entries -3..3: {}", cases.len(), yn(ok));
    println!("T_2(Q): x = [[1, 5], [0, 3]], r = [[1, 0], [0, 0]]: 1 - rx = [[{}, {}], [0, {}]], determinant {}", u[0], u[1], u[2], u[0] * u[2]);
    let z = tri(&[0, 5, 0], &[0, 7, 0]);
    println!("T_2(Q): [[0, 5], [0, 0]] times [[0, 7], [0, 0]] = [[{}, {}], [0, {}]]", z[0], z[1], z[2]);
    assert!(ok && u[0] * u[2] == 0);
    let (geo, rf) = (inv(&[1, -1], 8), pmul(&[2, -1], &[0, 1, 3], 3));
    let f: Vec<i64> = std::iter::once(1).chain(rf[1..].iter().map(|c| -c)).collect();
    println!("Q[[x]]: inverse of 1 - x to degree 8: {:?}; (1 - x) times it: {:?}", geo, pmul(&[1, -1], &geo, 9));
    println!("Q[[x]]: 1 - (2 - x)(x + 3x^2) = {:?}; inverse to degree 8: {:?}", f, inv(&f, 8));
    assert!(geo == vec![1; 9] && pmul(&f, &inv(&f, 8), 8) == [vec![1], vec![0; 8]].concat());
    let zj: Vec<i64> = (-20..21).filter(|&x| (-3..4).all(|r: i64| (1 - r * x).abs() == 1)).collect();
    let primes = [2i64, 3, 5, 7, 11, 13];
    let low = (1..100000i64).find(|m| primes.iter().all(|q| m % q == 0)).unwrap();
    let meets: Vec<i64> = [3i64, 5, 7].iter().map(|q| (1..100i64).find(|m| m % 2 == 0 && m % q == 0).unwrap()).collect();
    println!("Z: x in -20..20 with 1 - rx = 1 or -1 for every r in -3..3: {:?}", zj);
    println!("Z: smallest positive member of pZ for every p in {:?}: {}; product of the primes {}", primes, low, primes.iter().product::<i64>());
    println!("Z: 2Z meets 3Z, 5Z, 7Z at {:?}, so 2Z has no complement", meets);
    println!("Laurent series: x times x^-6 = x^{}, so x Q((x)) = Q((x)), which is not 0", 1 - 6);
    assert!(zj == vec![0] && low == 30030 && meets == vec![6, 10, 14]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
T_2(F_3): 27 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 3; J^2 = 0; R semisimple: no; R/J semisimple: yes
  radical = [[0, b], [0, 0]] for b in [0, 1, 2]
  diagonal map to F_3 x F_3 respects products: yes; its kernel is J: yes
  left ideals = right ideals: no
Z/12: 12 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 2; J^2 = 0; R semisimple: no; R/J semisimple: yes
  radical = [0, 6]; 6 * 6 mod 12 = 0
M_2(F_2): 16 members; maximal left ideals 3, maximal right 3; J by left = right = primitive = units: yes; |J| = 1; J^1 = 0; R semisimple: yes; R/J semisimple: yes
  x = [[0, 1], [0, 0]]: x^2 = [0, 0, 0, 0]; 1 - x = [1, 1, 0, 1] is a unit; with r = [[0, 0], [1, 0]], 1 - rx = [1, 0, 0, 0], determinant 0
F_2[C_2]: 4 members; maximal left ideals 1, maximal right 1; J by left = right = primitive = units: yes; |J| = 2; J^2 = 0; R semisimple: no; R/J semisimple: yes
  char 2, |G| = 2: 2 divides |G|: yes; dim J = 1; sum of the group in J: yes
F_3[C_2]: 9 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 1; J^1 = 0; R semisimple: yes; R/J semisimple: yes
  char 3, |G| = 2: 3 divides |G|: no; dim J = 0; sum of the group in J: no
F_2[C_3]: 8 members; maximal left ideals 2, maximal right 2; J by left = right = primitive = units: yes; |J| = 1; J^1 = 0; R semisimple: yes; R/J semisimple: yes
  char 2, |G| = 3: 2 divides |G|: no; dim J = 0; sum of the group in J: no
F_3[C_3]: 27 members; maximal left ideals 1, maximal right 1; J by left = right = primitive = units: yes; |J| = 9; J^3 = 0; R semisimple: no; R/J semisimple: yes
  char 3, |G| = 3: 3 divides |G|: yes; dim J = 2; sum of the group in J: yes
F_2[C_4]: 16 members; maximal left ideals 1, maximal right 1; J by left = right = primitive = units: yes; |J| = 8; J^4 = 0; R semisimple: no; R/J semisimple: yes
  char 2, |G| = 4: 2 divides |G|: yes; dim J = 3; sum of the group in J: yes
F_2[S_3]: 64 members; maximal left ideals 4, maximal right 4; J by left = right = primitive = units: yes; |J| = 2; J^2 = 0; R semisimple: no; R/J semisimple: yes
  char 2, |G| = 6: 2 divides |G|: yes; dim J = 1; sum of the group in J: yes
group rings, dim J: [1, 0, 0, 2, 3, 1]
column module F_3^2: JM = [(0, 0), (1, 0), (2, 0)]; single generators 6 of 9, exactly those outside JM: yes
submodules N with N + JM = M: 1, and N = M: yes
T_2(Q): 1 - rx invertible for x = [[0, b], [0, 0]], all 2401 cases with entries -3..3: yes
T_2(Q): x = [[1, 5], [0, 3]], r = [[1, 0], [0, 0]]: 1 - rx = [[0, -5], [0, 1]], determinant 0
T_2(Q): [[0, 5], [0, 0]] times [[0, 7], [0, 0]] = [[0, 0], [0, 0]]
Q[[x]]: inverse of 1 - x to degree 8: [1, 1, 1, 1, 1, 1, 1, 1, 1]; (1 - x) times it: [1, 0, 0, 0, 0, 0, 0, 0, 0, -1]
Q[[x]]: 1 - (2 - x)(x + 3x^2) = [1, -2, -5, 3]; inverse to degree 8: [1, 2, 9, 25, 89, 276, 922, 2957, 9696]
Z: x in -20..20 with 1 - rx = 1 or -1 for every r in -3..3: [0]
Z: smallest positive member of pZ for every p in [2, 3, 5, 7, 11, 13]: 30030; product of the primes 30030
Z: 2Z meets 3Z, 5Z, 7Z at [6, 10, 14], so 2Z has no complement
Laurent series: x times x^-6 = x^-5, so x Q((x)) = Q((x)), which is not 0
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the units test and Nakayama for every ring with 1, the Artinian theorem for left Artinian rings, and some worked numbers.

- Take any ring R with 1. Then x lies in J(R) exactly when $`1 - rx`$ is invertible for every r.
- Take any ring R with 1, and a finitely generated left module M with $`J(R)\,M = M`$. Then M is zero.
- Take a left Artinian ring R. Then some power of J(R) is zero, and R/J(R) is semisimple.
- In $`\mathbb{Z}/12`$, 6 passes the units test and $`6 \cdot 6 = 0`$. The element 2 fails it, with $`r = 2`$.
- The product $`2 \cdot 3 \cdot 5 \cdot 7 \cdot 11 \cdot 13`$ is 30030.
- In T, the corner matrices with entries 5 and 7 multiply to zero.
- In T, take x with rows (1, 5), (0, 3) and r with rows (1, 0), (0, 0). Then $`1 - rx`$ has rows (0, −5), (0, 1), with determinant 0.
- In $`M_2(\mathbb{F}_2)`$, take x with rows (0, 1), (0, 0) and r with rows (0, 0), (1, 0). Then $`x^2 = 0`$, yet $`1 - rx`$ has determinant 0.
- In $`\mathbb{F}_2`$, $`1 + 1 = 0`$. That is the step that gives $`(1 + g)^2 = 0`$ in $`\mathbb{F}_2[C_2]`$.

Left equals right, the primitive ideals, group rings, power series and the finite-ring counts are left to the Python and Rust checks.

```lean
-- The Jacobson radical: an element lies in the radical exactly when 1 - r x is a unit for every r, Nakayama's lemma holds over any ring, and a left Artinian ring has a nilpotent radical with a semisimple quotient.
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.Jacobson.Semiprimary
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation

/-- The units test: in any ring with 1 (not necessarily commutative), an element `x` lies in the
Jacobson radical `J(R)`, the intersection of all maximal left ideals, exactly when `1 - r x` is
invertible for every `r` in `R`. -/
theorem mem_jacobson_iff_isUnit_one_sub_mul {R : Type*} [Ring R] (x : R) :
    x ∈ Ring.jacobson R ↔ ∀ r : R, IsUnit (1 - r * x) := by
  have left : x ∈ Ring.jacobson R → ∀ r : R, ∃ u : R, u * (1 - r * x) = 1 := by
    intro hx r
    rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_iff] at hx
    obtain ⟨z, hz⟩ := hx (-r)
    refine ⟨z, ?_⟩
    rw [Ideal.mem_bot] at hz
    have : z * (1 - r * x) = z * -r * x + z := by noncomm_ring
    rw [this, ← sub_eq_zero, hz]
  constructor
  · intro hx r
    obtain ⟨u, hu⟩ := left hx r
    obtain ⟨v, hv⟩ := left hx (-(u * r))
    have hu' : 1 - -(u * r) * x = u := by
      calc 1 - -(u * r) * x = u * (1 - r * x) + u * r * x := by rw [hu]; noncomm_ring
        _ = u := by noncomm_ring
    rw [hu'] at hv
    have hvx : v = 1 - r * x := by
      calc v = v * (u * (1 - r * x)) := by rw [hu, mul_one]
        _ = (v * u) * (1 - r * x) := by rw [mul_assoc]
        _ = 1 - r * x := by rw [hv, one_mul]
    refine isUnit_iff_exists.mpr ⟨u, ?_, hu⟩
    rw [← hvx, hv]
  · intro h
    rw [← Ideal.jacobson_bot, Ideal.mem_jacobson_iff]
    intro y
    obtain ⟨z, -, hz⟩ := isUnit_iff_exists.mp (h (-y))
    refine ⟨z, ?_⟩
    rw [Ideal.mem_bot]
    have : z * y * x + z - 1 = z * (1 - -y * x) - 1 := by noncomm_ring
    rw [this, hz, sub_self]

/-- Nakayama's lemma without commutativity: over any ring with 1, a finitely generated left
module `M` with `J(R) M = M` is zero. -/
theorem nakayama_jacobson_smul_eq_top {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    [Module.Finite R M] (h : Ring.jacobson R • (⊤ : Submodule R M) = ⊤) :
    Subsingleton M := by
  have h1 : (⊤ : Submodule R M) = ⊥ :=
    Submodule.FG.eq_bot_of_le_jacobson_smul (Module.Finite.fg_top) h.ge
  refine ⟨fun a b => ?_⟩
  have ha : a ∈ (⊤ : Submodule R M) := Submodule.mem_top
  have hb : b ∈ (⊤ : Submodule R M) := Submodule.mem_top
  rw [h1, Submodule.mem_bot] at ha hb
  rw [ha, hb]

/-- For a left Artinian ring, some power of the Jacobson radical is zero, and the quotient
`R / J(R)` is a semisimple ring. -/
theorem artinian_jacobson_nilpotent_and_quotient_semisimple {R : Type*} [Ring R]
    [IsArtinianRing R] :
    IsNilpotent (Ring.jacobson R) ∧ IsSemisimpleRing (R ⧸ Ring.jacobson R) := by
  exact ⟨IsSemiprimaryRing.isNilpotent, IsSemiprimaryRing.isSemisimpleRing⟩

/-! Whole-number checks of the card's worked examples. -/

-- Z/12: every 1 - 6r is a unit, so 6 passes the units test, and 6 * 6 = 0 mod 12.
example : ∀ r : ZMod 12, ∃ u : ZMod 12, (1 - r * 6) * u = 1 ∧ u * (1 - r * 6) = 1 := by decide
example : (6 : ZMod 12) * 6 = 0 := by decide
-- Z/12: 2 fails the units test (r = 2 gives 1 - 4 = -3, not a unit).
example : ∃ r : ZMod 12, ∀ u : ZMod 12, (1 - r * 2) * u ≠ 1 := by decide

-- Z: the overlap of pZ for p ≤ 13 starts at 30030.
example : 2 * 3 * 5 * 7 * 11 * 13 = 30030 := by norm_num

-- T_2(Q): [[0, 5], [0, 0]] times [[0, 7], [0, 0]] is zero, so J^2 = 0 on this pair.
example : (!![0, 5; 0, 0] * !![0, 7; 0, 0] : Matrix (Fin 2) (Fin 2) ℚ) = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

-- T_2(Q): x = [[1, 5], [0, 3]] with r = [[1, 0], [0, 0]] gives 1 - rx = [[0, -5], [0, 1]], determinant 0.
example : (1 - !![1, 0; 0, 0] * !![1, 5; 0, 3] : Matrix (Fin 2) (Fin 2) ℚ) = !![0, -5; 0, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp
example : Matrix.det (!![0, -5; 0, 1] : Matrix (Fin 2) (Fin 2) ℚ) = 0 := by
  simp [Matrix.det_fin_two]

-- M_2(F_2): x = [[0, 1], [0, 0]] has x^2 = 0, yet with r = [[0, 0], [1, 0]], 1 - rx is singular.
example : (!![0, 1; 0, 0] * !![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2)) = 0 := by decide
example : Matrix.det (1 - !![0, 0; 1, 0] * !![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2)) = 0 := by
  decide

-- F_2[C_2]: (1 + g)^2 = 1 + 2g + g^2 = 0 when g^2 = 1 and 2 = 0.
example : (1 + 1 : ZMod 2) = 0 := by decide

#print axioms mem_jacobson_iff_isUnit_one_sub_mul
#print axioms nakayama_jacobson_smul_eq_top
#print axioms artinian_jacobson_nilpotent_and_quotient_semisimple
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'mem_jacobson_iff_isUnit_one_sub_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'nakayama_jacobson_smul_eq_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'artinian_jacobson_nilpotent_and_quotient_semisimple' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: what is the radical of $`\mathbb{Z}/36`$? Change `("Z/12", 12, 1` to `("Z/12", 36, 1`. Answer: 36 members, $`\lvert J\rvert`$ = 6, the multiples of 6, and $`J^2 = 0`$; the label still reads Z/12, and the radical assert stops the run.
> - Guess first: is $`\mathbb{F}_2[C_6]`$ semisimple? Append `(2, "C_6", cyc(6))` to the group list. Answer: no, 2 divides 6; it has 64 members, $`\lvert J\rvert`$ = 8, dimension 3, $`J^2 = 0`$. The list of dimensions grows, so the dimension assert stops the run.
> - Guess first: is one multiplier enough for the units test? In the $`M_2(\mathbb{F}_2)`$ block, change `r` to `(1, 0, 0, 0)`. Answer: $`1 - rx`$ comes out `[1, 1, 0, 1]`, determinant 1, invertible; the assert stops the run, because the right $`r`$ was not tried.

---

## The usual mistake

> [!warning]
> **Taking the radical to be the nilpotent elements.** In a finite commutative ring the two agree. Without commutativity they do not. In $`M_2(\mathbb{F}_2)`$, $`x = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}`$ has $`x^2 = 0`$, yet $`J = 0`$: the ring is simple, and $`1 - rx`$ is singular for $`r = \begin{pmatrix} 0 & 0 \\ 1 & 0 \end{pmatrix}`$.
>
> - **Testing only $`1 - x`$.** For that same $`x`$, $`1 - x`$ is invertible, but $`x`$ is not in $`J`$.
> - **Expecting nilpotency in every ring.** In $`\mathbb{Q}[[x]]`$, $`J = (x)`$ and $`x^n \neq 0`$ for every $`n`$.
> - **Reading $`J = 0`$ as semisimple.** $`J(\mathbb{Z}) = 0`$, yet $`2\mathbb{Z}`$ meets $`3\mathbb{Z}`$ at 6 and has no complement.
> - **Using maximal two-sided ideals.** $`M_2(\mathbb{F}_2)`$ has 3 maximal left ideals but one maximal two-sided ideal, 0. For an Artinian ring the two overlaps agree, but not in general: for the linear maps of a space with a countably infinite basis, the maximal two-sided ideals overlap in the finite-rank maps, a nonzero ideal, while $`J = 0`$. The definition uses the left ones.

---

## Where you meet it in real life

- **Representations in characteristic p.** When a prime $`p`$ divides a finite group's size, representations over $`\mathbb{F}_p`$ no longer split into simple pieces. The radical of $`\mathbb{F}_p[G]`$ measures the glue; $`\mathbb{F}_2[S_3]`$ has a radical of dimension 1.
- **Cyclic error-correcting codes.** Binary cyclic codes of length $`n`$ are the ideals of $`\mathbb{F}_2[C_n]`$. For even $`n`$ the radical is nonzero, so the codes do not split into independent minimal codes; these are the repeated-root codes.
- **Two-stage linear systems.** A module over $`T`$ is two vector spaces with a linear map between them. The radical is that map: cut it, and the two spaces become unrelated. The same picture, with more stages and maps, describes quiver representations.

> **Say it back**
> The Jacobson radical is the overlap of all maximal left ideals, the elements that kill every simple module. An element is in it exactly when 1 minus any multiple of it is invertible, and that test is the same from the left and the right. The test proves Nakayama's lemma over any ring: a finitely generated module with $`JM = M`$ is zero. In a left Artinian ring some power of $`J`$ is zero and $`R/J`$ is semisimple. For upper triangular 2 by 2 matrices, $`J`$ is the corner, $`J^2 = 0`$, and $`T/J = \mathbb{Q} \times \mathbb{Q}`$.

---

## What this builds on

- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): what $`R/J`$ becomes, and Maschke's theorem for group rings.
- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): simple modules, primitive ideals and why $`M_2`$ has no two-sided ideals.
- [Nakayama's lemma](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/03-nakayamas-lemma.md): the commutative local version, proved by the determinant trick, which this card generalises.
- [Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md): local rings, where $`J`$ is the one maximal ideal.

## Where this goes next

- [Nil and prime radicals](08-nil-and-prime-radicals.md): smaller radicals built from nilpotent elements and prime ideals, and when they equal $`J`$.
- [Local rings and Krull-Schmidt](09-noncommutative-local-rings-and-krull-schmidt.md): rings with $`R/J`$ a division ring, and unique splitting of modules into indecomposable pieces.
- [Two algebra questions](../../25-Frontier/05-Analysis%20and%20Dynamics/05-sofic-groups-and-kothe.md): Köthe's problem on nil left ideals, with a 2026 claimed counterexample not yet refereed.
- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions.
- [Von Neumann regular rings](17-von-neumann-regular-rings.md): every element a has a weak inverse y with aya = a, as in a matrix ring over a field, and these are exactly the rings over which every module is flat.
- [Bound quiver algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/02-bound-quiver-algebras-and-the-quiver-of-an-algebra.md): every basic finite-dimensional algebra over an algebraically closed field is a path algebra divided by relations, with one arrow from i to j for each independent extension between the simple modules.

The radical is nilpotent for Artinian rings, and for a Noetherian ring it can fail to be; which ideals inside $`J`$ are nil, and whether two nil left ideals always add up to a nil one, is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Springer GTM 131, 2001. [DOI 10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Chapter 2: the radical, the units test, Nakayama, the Artinian case and group rings.
- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Springer GTM 13, 1992. [DOI 10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). Section 15: the radical of a ring and of a module.
- Jacobson, N. "The Radical and Semi-Simplicity for Arbitrary Rings." *American Journal of Mathematics* 67, no. 2 (1945). [DOI 10.2307/2371731](https://doi.org/10.2307/2371731). The paper that defined the radical for rings without finiteness conditions.
