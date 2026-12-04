# The quantum plane: when yx = qxy, (x + y)^n expands with q-binomial coefficients, which count subspaces of a vector space over a field with q elements, and O_q(SL_2) coacts on it

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Representations of Algebras and Hopf Algebras](../README.md#s14) → The quantum plane

---

## General Overview

A binary linear code of length 4 carrying 2 message bits is a set of four 4-bit words that is closed under bitwise XOR. One example is `{0000, 1100, 0011, 1111}`. In the language of linear algebra it is a 2-dimensional subspace of $`\mathbb{F}_2^4`$, the 4-bit strings over the field with two elements. A computer search finds exactly **35** such codes.

The count 35 is the value at $`q = 2`$ of one polynomial:

```math
1 + q + 2q^2 + q^3 + q^4 \;\Big|_{q = 2} = 1 + 2 + 8 + 8 + 16 = 35
```

At $`q = 1`$ the same polynomial gives 6, the ordinary count of ways to choose 2 positions out of 4. So the polynomial is a choice count with a dial on it.

The dial comes from algebra. Take two letters $`x`$ and $`y`$ that do not commute but obey one rule, $`yx = qxy`$: moving a $`y`$ to the right past an $`x`$ costs a factor $`q`$. Multiply out $`(x + y)^4`$ and sort every word into the form $`x^k y^{4-k}`$. The six words with two of each letter cost $`q^0, q^1, q^2, q^2, q^3, q^4`$, and their total is the polynomial above.

The algebra with this rule is the **quantum plane**. Its expansion coefficients are the **q-binomial coefficients**, also called Gaussian coefficients. When $`q`$ is a root of unity of the right order, all middle terms vanish: $`q = -1`$ squares to 1, and $`(x + y)^2 = x^2 + y^2`$. At the same $`q`$, $`(x + y)^4`$ keeps a middle term, because over the rationals the order must equal the power. A family of "quantum 2 by 2 matrices", $`O_q(SL_2)`$, acts on the plane the way ordinary matrices act on coordinates.

**In the quantum plane, where yx = qxy, the power (x + y)^n expands with q-binomial coefficients; the same polynomials count the k-dimensional subspaces of F_q^n when q is a prime power, all middle terms vanish when q is a primitive n-th root of unity, and the quantum matrices O_q(SL_2) form a Hopf algebra that coacts on the plane, all of it returning to the ordinary binomial theorem and ordinary matrices at q = 1.**

**What kind of fact this is:** the quantum plane and the quantum matrices are definitions. The q-binomial theorem, the subspace count and the root-of-unity collapse are theorems, proved on this card in Why it works. The relations of the quantum matrices are derived here. That the quantum determinant is central and group-like and that the antipode works are checked exactly by the code at $`q = 2`$; the proof for every $`q`$ is the same calculation with $`q`$ kept as a letter (Kassel, chapter IV).

### The picture: six words, one polynomial

```mermaid
flowchart TB
    W["(x + y)^4: the 6 words with two x and two y<br/>each y standing before an x costs one q"]
    W --> A["xxyy<br/>cost 1"]
    W --> B["xyxy<br/>cost q"]
    W --> C["xyyx<br/>cost q^2"]
    W --> D["yxxy<br/>cost q^2"]
    W --> E["yxyx<br/>cost q^3"]
    W --> F["yyxx<br/>cost q^4"]
    A & B & C & D & E & F --> S["coefficient of x^2 y^2<br/>1 + q + 2q^2 + q^3 + q^4"]
```

Each word sorts to $`x^2y^2`$ times its cost. At $`q = 1`$ the costs are all 1 and the six words give the ordinary binomial coefficient 6.

---

## The formula

Notation first, in words.

- $`k`$ is a field, and $`q`$ is a nonzero element of $`k`$. The code works over $`\mathbb{Q}`$, $`\mathbb{Q}(i)`$ and the finite field $`\mathbb{F}_7`$.
- The **quantum plane** $`k_q[x, y]`$ is the algebra of polynomials in two letters $`x`$ and $`y`$ with the single rule $`yx = qxy`$, and with $`q`$ commuting with both letters.
- The **q-integer** is $`[n]_q = 1 + q + q^2 + \cdots + q^{n-1}`$. At $`q = 1`$ it is $`n`$.
- The **q-factorial** is $`[n]_q! = [1]_q [2]_q \cdots [n]_q`$, with $`[0]_q! = 1`$.
- The **q-binomial coefficient** $`\binom{n}{k}_q`$ is defined by the q-Pascal rule below. The code prints it as `[n k]`.

The **q-binomial theorem**:

```math
(x + y)^n = \sum_{k=0}^{n} \binom{n}{k}_q x^k y^{n-k} \quad \text{in } k_q[x, y], \qquad \binom{n}{k}_q = \frac{[n]_q!}{[k]_q!\,[n-k]_q!}
```

**Read it aloud:** in the quantum plane, x plus y to the n is the sum over k of the q-binomial coefficient n choose k times x to the k times y to the n minus k, and that coefficient is a ratio of q-factorials.

The coefficient is a polynomial in $`q`$ with whole-number coefficients. The **q-Pascal rule** builds it, starting from $`\binom{0}{0}_q = 1`$ and with $`\binom{n}{k}_q = 0`$ when $`k < 0`$ or $`k > n`$:

```math
\binom{n}{k}_q = \binom{n-1}{k}_q + q^{\,n-k} \binom{n-1}{k-1}_q
```

**Read it aloud:** n choose k is n minus 1 choose k, plus q to the n minus k times n minus 1 choose k minus 1.

The **subspace count**. Let $`q`$ be a prime power and $`\mathbb{F}_q`$ the field with $`q`$ elements ([Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md)). Write $`\mathbb{F}_q^n`$ for the space of lists of $`n`$ elements of $`\mathbb{F}_q`$.

```math
\#\{k\text{-dimensional subspaces of } \mathbb{F}_q^n\} = \binom{n}{k}_q = \frac{(q^n - 1)(q^n - q)\cdots(q^n - q^{k-1})}{(q^k - 1)(q^k - q)\cdots(q^k - q^{k-1})}
```

**Read it aloud:** the number of k-dimensional subspaces of F q to the n is the q-binomial coefficient, which equals the number of ordered bases available in the big space divided by the number each subspace owns.

The **root-of-unity collapse**. A **primitive n-th root of unity** is a $`q`$ with $`q^n = 1`$ but $`q^j \neq 1`$ for $`0 < j < n`$. For such a $`q`$:

```math
(x + y)^n = x^n + y^n \quad \text{in } k_q[x, y]
```

**Read it aloud:** when q is a primitive n-th root of unity, x plus y to the n is just x to the n plus y to the n.

The **quantum matrices**. $`O_q(M_2)`$ is the algebra generated by four letters $`a, b, c, d`$, the entries of a matrix $`T`$, with six rules:

```math
ba = qab, \quad ca = qac, \quad db = qbd, \quad dc = qcd, \quad bc = cb, \quad da - ad = (q - q^{-1})\,bc
```

**Read it aloud:** b and c each move past a with a factor q, d moves past b and past c with a factor q, b and c commute, and d and a fail to commute by q minus its inverse times bc.

The **quantum determinant** is $`\det_q = ad - q^{-1}bc = da - q\,bc`$. The algebra $`O_q(SL_2)`$ is $`O_q(M_2)`$ with the extra rule $`\det_q = 1`$. It is a Hopf algebra with these maps on the entries:

```math
\Delta(T) = T \,\dot\otimes\, T, \qquad \varepsilon(T) = I, \qquad S(T) = \begin{pmatrix} d & -q\,b \\ -q^{-1}c & a \end{pmatrix}, \qquad \rho\begin{pmatrix} x \\ y \end{pmatrix} = T \,\dot\otimes \begin{pmatrix} x \\ y \end{pmatrix}
```

**Read it aloud:** Delta and the coaction rho multiply like matrices (the dot over the tensor sign means matrix product with $`\otimes`$ between the entries), so Delta of a is a tensor a plus b tensor c and rho of x is a tensor x plus b tensor y; epsilon sends T to the identity; S is a quantum adjugate.

Here $`A \otimes B`$, the **tensor product** of two algebras, holds sums of products $`u \otimes v`$ in which the letters of $`A`$ commute with the letters of $`B`$. A **Hopf algebra** is an algebra with a coproduct $`\Delta`$, a counit $`\varepsilon`$ and an antipode $`S`$ that obey the rules of a group's multiplication, unit and inverse ([Hopf algebras](07-hopf-algebras-from-groups.md)). A **coaction** $`\rho`$ is the Hopf-algebra form of a group acting on a space ([Modules, comodules and integrals](09-modules-comodules-and-integrals-of-hopf-algebras.md)).

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field the coefficients live in | $`\mathbb{Q}`$; $`\mathbb{F}_7`$ for roots of unity | — |
| $`x, y`$; $`q`$ | the plane's two letters; the factor paid when a y passes an x to the right | $`q = 2`$, and $`q = -1`$ | a bigger q, bigger middle coefficients |
| $`k_q[x, y]`$; $`\sigma`$ | the quantum plane: polynomials with the rule $`yx = qxy`$; the twist $`\sigma(x) = qx`$ that builds it as an Ore extension | basis $`x^iy^j`$ | — |
| $`n`$; $`k`$ (as an index) | the power of $`x + y`$, or the dimension of the big space; the number of x's, or the subspace dimension | $`n = 4`$, $`k = 2`$ | more terms and larger counts |
| $`[n]_q`$, $`[n]_q!`$ | q-integer $`1 + q + \cdots + q^{n-1}`$; q-factorial | $`[4]_2 = 15`$, $`[4]_2! = 315`$ | grows like $`q^{n-1}`$ |
| $`\binom{n}{k}_q`$ | the q-binomial (Gaussian) coefficient | $`1 + q + 2q^2 + q^3 + q^4`$, 35 at $`q = 2`$ | — |
| $`\mathrm{inv}(w)`$ | the number of pairs in a word w with a y before an x | $`\mathrm{inv}(yxyx) = 3`$ | the word costs more |
| $`\mathbb{F}_q`$, $`\mathbb{F}_q^n`$; $`p`$, $`d`$ | the field with q elements; lists of n of its elements; a field's characteristic; the order of a root of unity q | $`\mathbb{F}_2^4`$, the 4-bit strings; $`p = 7`$ | more subspaces |
| $`T`$; $`a, b, c, d`$; $`I`$ | the quantum matrix; its four entries; the 2 by 2 identity matrix | $`T = \begin{pmatrix} a & b \\ c & d \end{pmatrix}`$ | — |
| $`O_q(M_2)`$, $`O_q(SL_2)`$ | quantum 2 by 2 matrices; the same with $`\det_q = 1`$ | $`q = 2`$ | — |
| $`\det_q`$ | the quantum determinant | $`ad - \tfrac{1}{2}bc`$ | — |
| $`\Delta, \varepsilon, S, \rho, \otimes, \dot\otimes`$ | coproduct, counit, antipode, coaction, tensor product; matrix product with $`\otimes`$ between entries | $`\Delta(a) = a \otimes a + b \otimes c`$ | — |

### When it holds

- **$`q`$ commutes with $`x`$ and $`y`$, and $`q \neq 0`$.** The theorem uses only $`yx = qxy`$ with $`q`$ a scalar. At $`q = 0`$ the expansion still holds, but the rule $`yx = 0`$ kills every word with a y before an x: the algebra is no longer a domain, and the Ore-extension facts of Step 1 fail.
- **A prime power for the subspace count.** The polynomial can be evaluated anywhere: $`\binom{4}{2}_6 = 1591`$. But no field has 6 elements, so 1591 counts nothing.
- **A primitive root of unity for the collapse.** At $`q = -1`$, which has order 2, $`(x + y)^4 = x^4 + 2x^2y^2 + y^4`$: the middle term survives because $`-1`$ is not a primitive 4th root.
- **$`q^2 \neq -1`$ for the derivation of $`bc = cb`$.** Asking rows and columns of $`T`$ to move the plane forces $`bc = cb`$ only when $`q^2 + 1 \neq 0`$. Manin's full definition imposes it for every $`q`$.
- **$`\det_q = 1`$ for the antipode.** In $`O_q(M_2)`$, $`S(T)\,T = \det_q I`$, so $`S`$ is an inverse only once $`\det_q`$ is set to 1. Inverting $`\det_q`$ instead gives $`O_q(GL_2)`$.

---

## Why it works

### Step 0: sorting a word costs one q per crossing

Multiplying out $`(x + y)^n`$ gives $`2^n`$ words, one for each way of picking $`x`$ or $`y`$ from each bracket. In ordinary algebra each word equals $`x^k y^{n-k}`$ and the coefficient counts words. In the quantum plane each word must be sorted, and every time a $`y`$ jumps right over an $`x`$ the word picks up a factor $`q`$.

So the coefficient of $`x^k y^{n-k}`$ is a weighted count of words: each word counts $`q^{\mathrm{inv}(w)}`$ instead of 1. The same weights turn out to count subspaces over a finite field. That match is the whole card.

### Step 1: the plane has the basis x^i y^j

The rule $`yx \to qxy`$ rewrites any word into the form $`x^i y^j`$, and no two rules overlap. Bergman's diamond lemma then says these sorted words are a basis ([Noncommutative Groebner bases and Bergman's diamond lemma](../13-Ring%20Constructions/06-noncommutative-groebner-bases-and-the-diamond-lemma.md)). The plane is also the Ore extension $`k[x][y; \sigma]`$ with $`\sigma(x) = qx`$ ([Ore extensions](../13-Ring%20Constructions/01-ore-extensions-and-skew-polynomial-rings.md)), so it is a Noetherian domain for $`q \neq 0`$.

Moving a block of $`j`$ y's past a block of $`i`$ x's takes $`ij`$ single swaps:

```math
y^j x^i = q^{ij}\, x^i y^j
```

**Read it aloud:** moving j y's past i x's costs q to the power i j.

### Step 2: the q-binomial theorem

Write $`c(n, k)`$ for the coefficient of $`x^k y^{n-k}`$ in $`(x + y)^n`$. Multiply $`(x + y)^{n-1}`$ on the right by $`x + y`$:

- A term $`x^k y^{n-1-k}`$ times $`y`$ gives $`x^k y^{n-k}`$ at no cost.
- A term $`x^{k-1} y^{n-k}`$ times $`x`$ must carry the new $`x`$ left past $`n - k`$ y's, at cost $`q^{n-k}`$.

So $`c(n, k) = c(n-1, k) + q^{n-k} c(n-1, k-1)`$, with $`c(0, 0) = 1`$. That is the q-Pascal rule, so $`c(n, k) = \binom{n}{k}_q`$ by induction on $`n`$. At $`q = 1`$ it is Pascal's rule ([Pascal's rule](../../04-Combinatorics%20and%20graphs/03-Binomial%20Coefficients%20and%20Identities/01-pascals-rule-and-the-triangle.md)).

The ratio of q-factorials obeys the same rule from the same start, so it is the same polynomial.

<details>
<summary>Detailed proof: the q-factorial ratio satisfies the q-Pascal rule</summary>

Put $`F(n, k) = [n]_q! / ([k]_q!\,[n-k]_q!)`$ for $`0 \le k \le n`$. Then $`F(0, 0) = 1`$, and $`F(n, 0) = F(n, n) = 1`$ match the edges of the rule. For $`0 < k < n`$, pull out the common factor:

$`\displaystyle F(n-1, k) + q^{n-k} F(n-1, k-1) = \frac{[n-1]_q!}{[k]_q!\,[n-k]_q!}\Big([n-k]_q + q^{n-k}[k]_q\Big)`$

The bracket is $`(1 + \cdots + q^{n-k-1}) + (q^{n-k} + \cdots + q^{n-1}) = [n]_q`$. So the right side is $`[n]_q!/([k]_q!\,[n-k]_q!) = F(n, k)`$.

Both $`F`$ and $`\binom{n}{k}_q`$ satisfy one recurrence with one start, so they agree for every $`n`$ and $`k`$. In particular the ratio is a polynomial with whole-number coefficients.

</details>

### Step 3: the polynomial counts subspaces

Count **ordered bases**: lists of $`k`$ vectors in $`\mathbb{F}_q^n`$ that are independent (none is a combination of the others).

1. The first vector is any nonzero vector: $`q^n - 1`$ choices.
2. The second avoids the $`q`$ multiples of the first: $`q^n - q`$ choices.
3. The $`i`$-th avoids the $`q^{i-1}`$ combinations of the earlier ones: $`q^n - q^{i-1}`$ choices.

Each such list spans one $`k`$-dimensional subspace. Each subspace, being a copy of $`\mathbb{F}_q^k`$, is spanned by $`(q^k - 1)(q^k - q)\cdots(q^k - q^{k-1})`$ ordered lists. Dividing gives the count.

The ratio equals $`\binom{n}{k}_q`$. Pull $`q^i`$ out of the $`i`$-th factor above and below: the powers cancel, leaving $`(q^n - 1)\cdots(q^{n-k+1} - 1)`$ over $`(q^k - 1)\cdots(q - 1)`$. Divide each factor by $`q - 1`$ and this is the q-factorial ratio.

A second view explains the weights directly. Each $`k`$-dimensional subspace has exactly one basis in **row-reduced form**: a $`k`$ by $`n`$ matrix whose rows start with a 1 (the **pivot**), with zeros above and below each pivot. The entries that remain free are the ones right of a pivot in non-pivot columns, and each takes $`q`$ values. For $`k = 2`$, $`n = 4`$ the pivot columns 12, 13, 14, 23, 24, 34 leave 4, 3, 2, 2, 1, 0 free entries. That gives $`q^4 + q^3 + 2q^2 + q + 1`$ subspaces, the same polynomial again.

### Step 4: at a root of unity the middle terms vanish

From Step 2, $`\binom{n}{k}_q\,[k]_q!\,[n-k]_q! = [n]_q!`$ as polynomials. Now let $`q`$ be a primitive $`n`$-th root of unity.

- $`[n]_q = (q^n - 1)/(q - 1) = 0`$, since $`q^n = 1`$ and $`q \neq 1`$. So $`[n]_q! = 0`$.
- For $`0 < j < n`$, $`[j]_q = (q^j - 1)/(q - 1) \neq 0`$, since $`q^j \neq 1`$. So $`[k]_q!\,[n-k]_q! \neq 0`$ when $`0 < k < n`$.

A field has no zero divisors, so $`\binom{n}{k}_q = 0`$ for $`0 < k < n`$, and $`(x + y)^n = x^n + y^n`$. At $`q = -1`$, $`n = 2`$: $`(x + y)^2 = x^2 + xy + yx + y^2 = x^2 + xy - xy + y^2 = x^2 + y^2`$.

The same root makes $`x^n`$ and $`y^n`$ central: $`y x^n = q^n x^n y = x^n y`$. The plane is then a free module with basis $`x^iy^j`$, $`0 \le i, j < n`$, over the commutative central ring $`k[x^n, y^n]`$. An algebra that is a finite module over a commutative central subring satisfies a polynomial identity ([Rings with a polynomial identity](../12-Noncommutative%20Rings/14-polynomial-identity-rings-and-amitsur-levitzki.md)). When $`q`$ is not a root of unity the plane satisfies no polynomial identity, a standard fact not proved here.

Over $`\mathbb{Q}`$ or $`\mathbb{C}`$ the collapse needs order exactly $`n`$. In **characteristic** $`p`$ (where $`p \cdot 1 = 0`$) more powers collapse: $`q = 1`$, $`n = p`$ is the Frobenius identity $`(x + y)^p = x^p + y^p`$, and a $`q`$ of order $`d`$ also collapses at $`n = dp`$ (the q-Lucas theorem, not proved here). The code checks $`q = 1`$, $`n = 7`$ and $`q = -1`$, $`n = 14`$ in $`\mathbb{F}_7`$.

### Step 5: quantum matrices are the matrices that move the plane

Let $`a, b, c, d`$ commute with $`x`$ and $`y`$, and set $`x' = ax + by`$, $`y' = cx + dy`$ (the matrix $`T`$ acting on a column). Ask that the new pair is again a quantum-plane pair: $`y'x' = q\,x'y'`$. Expand both sides with $`yx = qxy`$ and compare the coefficients of $`x^2`$, $`xy`$ and $`y^2`$:

```math
ca = q\,ac, \qquad db = q\,bd, \qquad q(da - ad) = q^2\,bc - cb
```

**Read it aloud:** c a is q a c, d b is q b d, and q times d a minus a d is q squared b c minus c b.

Do the same with $`T`$ acting on a row, $`x'' = ax + cy`$ and $`y'' = bx + dy`$. This gives $`ba = qab`$, $`dc = qcd`$ and $`q(da - ad) = q^2\,cb - bc`$. Subtract the two $`xy`$ equations: $`(q^2 + 1)(bc - cb) = 0`$. So $`bc = cb`$ when $`q^2 \neq -1`$, and then $`da - ad = (q - q^{-1})bc`$. Those are the six rules.

<details>
<summary>The x^2, xy, y^2 coefficients, written out</summary>

With $`a, b, c, d`$ commuting with $`x, y`$ and $`yx = qxy`$:

$`\displaystyle y'x' = (cx + dy)(ax + by) = ca\,x^2 + (cb + q\,da)\,xy + db\,y^2`$

$`\displaystyle x'y' = (ax + by)(cx + dy) = ac\,x^2 + (ad + q\,bc)\,xy + bd\,y^2`$

Setting $`y'x' = q\,x'y'`$ coefficient by coefficient gives $`ca = q\,ac`$, $`cb + q\,da = q\,ad + q^2\,bc`$ and $`db = q\,bd`$. The row version swaps $`b`$ and $`c`$.

</details>

The six rules have four overlaps among the words $`dcb, dca, dba, cba`$. The code checks that each rewrites to one answer, so by the diamond lemma the sorted words $`a^ib^jc^kd^l`$ are a basis of $`O_q(M_2)`$.

### Step 6: the quantum determinant, the coproduct and the antipode

Three facts make $`O_q(SL_2)`$ a Hopf algebra. The code checks each at $`q = 2`$ by sorting both sides.

- **$`\Delta`$ is an algebra map.** The matrix-product formula $`\Delta(a) = a \otimes a + b \otimes c`$, and so on, sends each of the six rules to 0 in $`O_q(M_2) \otimes O_q(M_2)`$. So $`O_q(M_2)`$ is a **bialgebra**: an algebra with a compatible coproduct and counit.
- **$`\det_q`$ is central and group-like.** It commutes with $`a, b, c, d`$, $`\Delta(\det_q) = \det_q \otimes \det_q`$ (**group-like**) and $`\varepsilon(\det_q) = 1`$. So setting $`\det_q = 1`$ respects all the structure.
- **$`S`$ is an antipode.** $`S(T)\,T = T\,S(T) = \det_q I`$, which is the identity once $`\det_q = 1`$. For example, the top-left entry of $`S(T)\,T`$ is $`S(a)a + S(b)c = da - q\,bc = \det_q`$. Also $`S`$ reverses products and sends each rule to 0.

The coaction $`\rho(x) = a \otimes x + b \otimes y`$, $`\rho(y) = c \otimes x + d \otimes y`$ is Step 5's column computation. It respects $`yx = qxy`$, so it is an algebra map from the plane to $`O_q(SL_2) \otimes k_q[x, y]`$.

### Step 7: q = 1 is the classical case

At $`q = 1`$ every rule says two letters commute. The quantum plane becomes the polynomial ring $`k[x, y]`$, and the q-binomial theorem becomes the binomial theorem ([The binomial theorem](../../04-Combinatorics%20and%20graphs/03-Binomial%20Coefficients%20and%20Identities/02-binomial-theorem.md)). $`O_q(M_2)`$ becomes the polynomial functions on 2 by 2 matrices, $`\det_q = ad - bc`$, and $`S(T)`$ is the adjugate, the inverse of a determinant-1 matrix.

---

## Worked numbers, by hand

The 2-dimensional subspaces of $`\mathbb{F}_2^4`$, the binary codes of the overview, three ways.

| Step | Arithmetic | Value |
| --- | --- | --- |
| q-integers at $`q = 2`$ | $`1,\ 1 + 2,\ 1 + 2 + 4,\ 1 + 2 + 4 + 8`$ | 1, 3, 7, 15 |
| $`[4]_2!`$ | $`1 \times 3 \times 7 \times 15`$ | 315 |
| $`[2]_2!\,[2]_2!`$ | $`3 \times 3`$ | 9 |
| $`\binom{4}{2}_2`$ by the product formula | $`315 / 9`$ | 35 |
| the polynomial at $`q = 2`$ | $`1 + 2 + 8 + 8 + 16`$ | 35 |
| ordered pairs of independent vectors in $`\mathbb{F}_2^4`$ | $`15 \times 14`$ | 210 |
| ordered bases of one plane | $`3 \times 2`$ | 6 |
| subspaces | $`210 / 6`$ | **35** |
| search over all of $`\mathbb{F}_2^4`$ | span every 1-dimensional subspace with one more vector | 35 |

There are exactly 35 binary linear codes of length 4 carrying 2 message bits, and the q-binomial coefficient counts them without listing them.

The same arithmetic in the plane at $`q = 2`$ gives $`(x + y)^4 = x^4 + 15x^3y + 35x^2y^2 + 15xy^3 + y^4`$. The 15s count the 1-dimensional subspaces of $`\mathbb{F}_2^4`$ (from $`xy^3`$) and the 3-dimensional ones (from $`x^3y`$), one for each nonzero 4-bit string.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Use the ordinary binomial coefficient at $`q = 2`$ | 6, not 35 | The six words do not all cost 1 once letters fail to commute |
| Count ordered bases and stop | 210, not 35 | Each plane has 6 ordered bases, so it was counted 6 times |
| Expect the collapse at $`q = -1`$, $`n = 4`$ | $`x^4 + 2x^2y^2 + y^4`$ | $`-1`$ has order 2, not 4: $`\binom{4}{2}_{-1} = 2`$ |
| Let $`a, b, c, d`$ commute, on the $`q = 2`$ plane | $`y'x' - 2x'y' = -acx^2 - 3bcxy - bdy^2`$ | Ordinary matrices do not keep $`yx = 2xy`$ |
| Use $`ad - bc`$ as the determinant | $`(ad - bc)a - a(ad - bc) = -\tfrac{3}{2}abc`$ | Not central, so setting it to 1 is not compatible with the rules |
| Take $`S(b) = -b`$ | entry 1,2 of $`S(T)\,T`$ is $`bd`$ | $`S(T)\,T`$ is no longer $`\det_q I`$ |

The fourth row is Step 5's computation with $`q`$ set to 1 in the entries but 2 in the plane: the $`xy`$ coefficient becomes $`(1 - q^2)\,bc = -3bc`$.

---

## Code, from first principles, and it actually runs

The code builds Gaussian polynomials as lists of whole numbers and multiplies in the quantum plane and in $`O_q(M_2)`$ by rewriting words with their rules, in exact fractions. It takes **four independent roads**. Road 1 compares the q-Pascal rule, the sum of $`q^{\mathrm{inv}(w)}`$ over all $`2^n`$ words and exact division of q-factorials for every $`n \le 7`$. Road 2 expands $`(x + y)^n`$ in the plane by sorting words, at $`q = 2`$ and $`q = -1`$. Road 3 finds every subspace of $`\mathbb{F}_2^4`$ and $`\mathbb{F}_3^4`$ by search, against the ordered-basis count and the row-reduced count. Road 4 checks the quantum-matrix facts by normal forms, including the four overlaps of the diamond lemma. Then it prints each "What breaks" case.

### Python

```python
# The quantum plane and q-binomial coefficients -- the check behind the card.  Standard library only.
# A polynomial in q is a list of integer coefficients from q^0 up.  Roads: q-Pascal against word
# inversions against the product formula; normal ordering in the plane by the rule yx -> q xy; subspaces
# of F_2^4 and F_3^4 by search, against ordered bases and row-reduced forms; quantum matrices by rewriting.
from fractions import Fraction as Fr
from itertools import product, combinations
from math import prod
def trim(a): return trim(a[:-1]) if len(a) > 1 and a[-1] == 0 else a
def padd(a, b): return trim([(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(max(len(a), len(b)))])
def pmul(a, b): return trim([sum(a[i] * b[k - i] for i in range(len(a)) if 0 <= k - i < len(b)) for k in range(len(a) + len(b) - 1)])
def pdiv(a, b):                              # exact division by a polynomial with leading coefficient 1
    a, out = a[:], [0] * (len(a) - len(b) + 1)
    for i in range(len(out) - 1, -1, -1):
        out[i] = a[i + len(b) - 1]
        for j, y in enumerate(b): a[i + j] -= out[i] * y
    assert not any(a), "division left a remainder"
    return trim(out)
def qfact(n): return pmul(qfact(n - 1), [1] * n) if n else [1]  # [n]_q! = [1]_q [2]_q ... [n]_q
def ev(a, x, m=0): s = sum(c * x ** i for i, c in enumerate(a)); return s % m if m else s
def fp(a): return " + ".join(("" if c == 1 and i else str(c)) + ("" if i == 0 else "q" if i == 1 else f"q^{i}") for i, c in enumerate(a) if c)
# Road 1: the q-Pascal rule.  Road 2: words in x, y, one q per y standing before an x.  Road 3: product formula.
G = [[[1]]]
for n in range(1, 15):
    G.append([padd(G[n - 1][k] if k < n else [0], ([0] * (n - k) + G[n - 1][k - 1]) if k else [0]) for k in range(n + 1)])
for n in range(8):
    W = [[0] * (n * n + 1) for _ in range(n + 1)]
    for w in product("xy", repeat=n):
        W[w.count("x")][sum(1 for i in range(n) for j in range(i + 1, n) if w[i] == "y" and w[j] == "x")] += 1
    for k in range(n + 1):
        assert G[n][k] == trim(W[k]) == pdiv(qfact(n), pmul(qfact(k), qfact(n - k))), (n, k)
print("== Gaussian coefficients [n k]_q ==")
for k in range(5): print(f"[4 {k}] = {fp(G[4][k])}")
print("q-Pascal, word inversions and [n]!/([k]![n-k]!) agree for every n <= 7")
print("words with two x and two y, q to the number of y before x:", " ".join(w + ":" + str(sum(1 for i in range(4) for j in range(i + 1, 4) if w[i] == "y" and w[j] == "x")) for w in sorted({"".join(t) for t in product("xy", repeat=4) if t.count("x") == 2})))
print(f"q = 2: [1], [2], [3], [4] = {', '.join(str(ev([1] * j, 2)) for j in range(1, 5))}; [4]!/([2]! [2]!) = {ev(qfact(4), 2)}/({ev(qfact(2), 2)} x {ev(qfact(2), 2)}) = {ev(qfact(4), 2) // ev(qfact(2), 2) ** 2}")
print(f"at q = 1: [4 2] = {ev(G[4][2], 1)}; at q = 2: {' + '.join(str(c * 2 ** i) for i, c in enumerate(G[4][2]))} = {ev(G[4][2], 2)}")
def nf(el, R):                               # normal form: rewrite a pair that has a rule, until none is left
    out, todo = {}, list(el.items())
    while todo:
        w, c = todo.pop()
        i = next((i for i in range(len(w) - 1) if w[i:i + 2] in R), None)
        if i is None: out[w] = out.get(w, 0) + c; continue
        todo += [(w[:i] + v + w[i + 2:], c * c2) for c2, v in R[w[i:i + 2]]]
    return {w: c for w, c in sorted(out.items()) if c}
def mul(e, f, R): return nf({u + v: c * d for u, c in e.items() for v, d in f.items()}, R)
def comb(e, f, R, s=1): return nf({w: e.get(w, 0) + s * f.get(w, 0) for w in set(e) | set(f)}, R)
def lin(*t): return {w: Fr(c) for c, w in t}
def fe(e):                                   # print an element, x x x as x^3
    s = ""
    for w, c in e.items():
        r = "".join(ch + (f"^{n}" if n > 1 else "") for ch, n in
                    [(w[i], len(w[i:]) - len(w[i:].lstrip(w[i]))) for i in range(len(w)) if i == 0 or w[i] != w[i - 1]])
        t = ("" if abs(c) == 1 and w else str(abs(c))) + r
        s += (" - " if c < 0 else " + ") + t if s else ("-" if c < 0 else "") + t
    return s or "0"
def power(n, q): return mul(power(n - 1, q), lin((1, "x"), (1, "y")), {"yx": [(Fr(q), "xy")]}) if n else {"": Fr(1)}
print("== the quantum plane, yx = q xy ==")
e = power(4, 2); print("q = 2: (x + y)^4 =", fe(e))
assert all(e["x" * k + "y" * (4 - k)] == ev(G[4][k], 2) for k in range(5))
for n in (2, 4, 3): print(f"q = -1: (x + y)^{n} =", fe(power(n, -1)))
assert power(2, -1) == lin((1, "xx"), (1, "yy")) and power(4, -1)["xxyy"] == 2
assert mul(lin((1, "y")), lin((1, "xx")), {"yx": [(-1, "xy")]}) == lin((1, "xxy"))
print("q = -1: y x^2 = x^2 y, so x^2 commutes with both letters")
gi = lambda a: "%d + %di" % (sum(c * [1, 0, -1, 0][i % 4] for i, c in enumerate(a)), sum(c * [0, 1, 0, -1][i % 4] for i, c in enumerate(a)))
print("q = -1 (order 2): [4 1], [4 2], [4 3] =", ", ".join(str(ev(G[4][k], -1)) for k in (1, 2, 3)))
print("q = i (order 4): [4 1], [4 2], [4 3] =", ", ".join(gi(G[4][k]) for k in (1, 2, 3)))
assert all(gi(G[4][k]) == "0 + 0i" for k in (1, 2, 3)) and ev(G[4][2], -1) == 2
for q, n in [(2, 3), (3, 6), (1, 7), (-1, 14)]:
    r = [ev(G[n][k], q, 7) for k in range(1, n)]; assert r == [0] * (n - 1)
    print(f"q = {q} in F_7 (order {next(d for d in range(1, 7) if q ** d % 7 == 1)}): [{n} k] for 0 < k < {n} =", ", ".join(map(str, r)))
print("== subspaces of F_p^4 ==")
def subspaces(p, n):                         # dimension k + 1: span of a k-dimensional one and one more vector
    vecs, lev = list(product(range(p), repeat=n)), [{(tuple([0] * n),)}]
    for _ in range(n):
        lev.append({tuple(sorted({tuple((s[i] + t * v[i]) % p for i in range(n)) for s in S for t in range(p)}))
                    for S in lev[-1] for v in vecs if v not in S})
    return [len(L) for L in lev]
def bases(p, n, k):                          # ordered lists of k independent vectors, in F_p^n and in F_p^k
    return prod(p ** n - p ** i for i in range(k)), prod(p ** k - p ** i for i in range(k))
for p in (2, 3):
    cnt = subspaces(p, 4)
    assert cnt == [ev(G[4][k], p) for k in range(5)] == [bases(p, 4, k)[0] // bases(p, 4, k)[1] for k in range(5)]
    print(f"F_{p}^4: subspaces of dimension 0..4 = {', '.join(map(str, cnt))}; all {sum(cnt)}")
print("ordered bases: 15 x 14 = {} pairs, each plane has 3 x 2 = {}, so {} planes".format(*bases(2, 4, 2), bases(2, 4, 2)[0] // bases(2, 4, 2)[1]))
free = lambda n, piv: sum(n - 1 - c - sum(1 for d in piv if d > c) for c in piv)
for n in range(1, 7):
    for k in range(n + 1):
        f = [0] * (k * (n - k) + 1)
        for piv in combinations(range(n), k): f[free(n, piv)] += 1
        assert trim(f) == G[n][k]
print("row-reduced 2 x 4, free entries by pivot columns:", " ".join(f"{a + 1}{b + 1}:{free(4, (a, b))}" for a, b in combinations(range(4), 2)))
print(f"q = 6: [4 2]_6 = {ev(G[4][2], 6)}, but no field has 6 elements")
def qm(q, qp):                               # O_q(M_2) in a..d and a copy A..D; the plane x, y with its own qp
    R = {"yx": [(qp, "xy")]}
    for a, b, c, d in ("abcd", "ABCD"):
        R.update({b + a: [(q, a + b)], c + a: [(q, a + c)], c + b: [(1, b + c)], d + b: [(q, b + d)],
                  d + c: [(q, c + d)], d + a: [(1, a + d), (q - 1 / q, b + c)]})
    R.update({u + l: [(1, l + u)] for u in "ABCDxy" for l in "abcd"})   # the two tensor factors commute
    return R
def sub(rel, im, R, rev=False):              # put images in for letters; rev = an anti-map such as S
    out = {}
    for w, c in rel.items():
        t = {"": c}
        for ch in (reversed(w) if rev else w): t = mul(t, im[ch], R)
        out = comb(out, t, R)
    return out
q = Fr(2); R = qm(q, q); g = {ch: lin((1, ch)) for ch in "abcd"}
rels = [lin((1, "ba"), (-q, "ab")), lin((1, "ca"), (-q, "ac")), lin((1, "cb"), (-1, "bc")),
        lin((1, "db"), (-q, "bd")), lin((1, "dc"), (-q, "cd")), lin((1, "da"), (-1, "ad"), (1 / q - q, "bc"))]
print(f"== quantum matrices O_q(M_2), q = {q} ==")
rw = lambda w, i: {w[:i] + v + w[i + 2:]: c for c, v in R[w[i:i + 2]]}
assert all(nf(rw(t, 0), R) == nf(rw(t, 1), R) for t in ["dcb", "dca", "dba", "cba"])
print("overlaps dcb, dca, dba, cba each rewrite to one normal form: basis a^i b^j c^k d^l")
qmove = lambda X, Y, R: comb(mul(Y, X, R), mul(X, Y, R), R, -q)
X, Y, X2, Y2 = lin((1, "ax"), (1, "by")), lin((1, "cx"), (1, "dy")), lin((1, "ax"), (1, "cy")), lin((1, "bx"), (1, "dy"))
assert qmove(X, Y, R) == {} == qmove(X2, Y2, R)
print("columns and rows both keep yx = q xy: y'x' - q x'y' = 0")
D = {"a": lin((1, "aA"), (1, "bC")), "b": lin((1, "aB"), (1, "bD")), "c": lin((1, "cA"), (1, "dC")), "d": lin((1, "cB"), (1, "dD"))}
assert all(sub(r, D, R) == {} for r in rels); print("Delta respects all six relations")
det = lin((1, "ad"), (-1 / q, "bc")); assert nf(lin((1, "da"), (-q, "bc")), R) == det
assert all(comb(mul(det, g[z], R), mul(g[z], det, R), R, -1) == {} for z in "abcd")
print(f"det_q = {fe(det)} = da - {q}bc; it commutes with a, b, c, d")
assert sub(det, D, R) == mul(det, lin((1, "AD"), (-1 / q, "BC")), R)
assert sub(det, {"a": {"": 1}, "b": {}, "c": {}, "d": {"": 1}}, R) == {"": 1}
print("Delta(det_q) = det_q (x) det_q and eps(det_q) = 1")
def anti(sb):                                # S on the generators; the matrices S(T) T and T S(T)
    S, T = {"a": g["d"], "b": lin((sb, "b")), "c": lin((-1 / q, "c")), "d": g["a"]}, ["ab", "cd"]
    st = lambda i, j: comb(mul(S[T[i][0]], g[T[0][j]], R), mul(S[T[i][1]], g[T[1][j]], R), R)
    ts = lambda i, j: comb(mul(g[T[i][0]], S[T[0][j]], R), mul(g[T[i][1]], S[T[1][j]], R), R)
    return S, [[st(i, j) for j in (0, 1)] for i in (0, 1)], [[ts(i, j) for j in (0, 1)] for i in (0, 1)]
S, L, Rt = anti(-q)
assert L == Rt == [[det, {}], [{}, det]] and all(sub(r, S, R, rev=True) == {} for r in rels)
print("S(a) = d, S(b) = -qb, S(c) = -c/q, S(d) = a: S(T) T = T S(T) = det_q I; S reverses the relations")
print("q = 1: da =", fe(nf(lin((1, "da")), qm(Fr(1), 1))), "; det_q = ad - bc; S(T) = adjugate")
print("== what breaks ==")
print("commuting entries on the q = 2 plane: y'x' - 2x'y' =", fe(qmove(X, Y, qm(Fr(1), q))))
wd = lin((1, "ad"), (-1, "bc"))
print("ad - bc in place of det_q: (ad - bc)a - a(ad - bc) =", fe(comb(mul(wd, g["a"], R), mul(g["a"], wd, R), R, -1)))
print("S(b) = -b: entry 1,2 of S(T) T =", fe(anti(-1)[1][0][1]))
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
== Gaussian coefficients [n k]_q ==
[4 0] = 1
[4 1] = 1 + q + q^2 + q^3
[4 2] = 1 + q + 2q^2 + q^3 + q^4
[4 3] = 1 + q + q^2 + q^3
[4 4] = 1
q-Pascal, word inversions and [n]!/([k]![n-k]!) agree for every n <= 7
words with two x and two y, q to the number of y before x: xxyy:0 xyxy:1 xyyx:2 yxxy:2 yxyx:3 yyxx:4
q = 2: [1], [2], [3], [4] = 1, 3, 7, 15; [4]!/([2]! [2]!) = 315/(3 x 3) = 35
at q = 1: [4 2] = 6; at q = 2: 1 + 2 + 8 + 8 + 16 = 35
== the quantum plane, yx = q xy ==
q = 2: (x + y)^4 = x^4 + 15x^3y + 35x^2y^2 + 15xy^3 + y^4
q = -1: (x + y)^2 = x^2 + y^2
q = -1: (x + y)^4 = x^4 + 2x^2y^2 + y^4
q = -1: (x + y)^3 = x^3 + x^2y + xy^2 + y^3
q = -1: y x^2 = x^2 y, so x^2 commutes with both letters
q = -1 (order 2): [4 1], [4 2], [4 3] = 0, 2, 0
q = i (order 4): [4 1], [4 2], [4 3] = 0 + 0i, 0 + 0i, 0 + 0i
q = 2 in F_7 (order 3): [3 k] for 0 < k < 3 = 0, 0
q = 3 in F_7 (order 6): [6 k] for 0 < k < 6 = 0, 0, 0, 0, 0
q = 1 in F_7 (order 1): [7 k] for 0 < k < 7 = 0, 0, 0, 0, 0, 0
q = -1 in F_7 (order 2): [14 k] for 0 < k < 14 = 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
== subspaces of F_p^4 ==
F_2^4: subspaces of dimension 0..4 = 1, 15, 35, 15, 1; all 67
F_3^4: subspaces of dimension 0..4 = 1, 40, 130, 40, 1; all 212
ordered bases: 15 x 14 = 210 pairs, each plane has 3 x 2 = 6, so 35 planes
row-reduced 2 x 4, free entries by pivot columns: 12:4 13:3 14:2 23:2 24:1 34:0
q = 6: [4 2]_6 = 1591, but no field has 6 elements
== quantum matrices O_q(M_2), q = 2 ==
overlaps dcb, dca, dba, cba each rewrite to one normal form: basis a^i b^j c^k d^l
columns and rows both keep yx = q xy: y'x' - q x'y' = 0
Delta respects all six relations
det_q = ad - 1/2bc = da - 2bc; it commutes with a, b, c, d
Delta(det_q) = det_q (x) det_q and eps(det_q) = 1
S(a) = d, S(b) = -qb, S(c) = -c/q, S(d) = a: S(T) T = T S(T) = det_q I; S reverses the relations
q = 1: da = ad ; det_q = ad - bc; S(T) = adjugate
== what breaks ==
commuting entries on the q = 2 plane: y'x' - 2x'y' = -acx^2 - 3bcxy - bdy^2
ad - bc in place of det_q: (ad - bc)a - a(ad - bc) = -3/2abc
S(b) = -b: entry 1,2 of S(T) T = bd
ALL CHECKS PASS
```

### Rust

```rust
// The quantum plane and q-binomial coefficients -- the check behind the card.  std only.
// A polynomial in q is a Vec of integer coefficients from q^0 up.  Roads: q-Pascal against word
// inversions against the product formula; normal ordering in the plane by the rule yx -> q xy; subspaces
// of F_2^4 and F_3^4 by search, against ordered bases and row-reduced forms; quantum matrices by rewriting.
use std::collections::{BTreeMap, BTreeSet};
#[derive(Clone, Copy, PartialEq, Debug)]
struct Fr(i128, i128); // exact fraction in lowest terms; checked_mul stops the run on overflow
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr(n / g, d / g) }
fn fa(a: Fr, b: Fr) -> Fr { fr(a.0.checked_mul(b.1).unwrap() + b.0.checked_mul(a.1).unwrap(), a.1.checked_mul(b.1).unwrap()) }
fn fm(a: Fr, b: Fr) -> Fr { fr(a.0.checked_mul(b.0).unwrap(), a.1.checked_mul(b.1).unwrap()) }
fn fs(a: Fr) -> String { if a.1 == 1 { format!("{}", a.0) } else { format!("{}/{}", a.0, a.1) } }
type P = Vec<i128>;
fn trim(mut a: P) -> P { while a.len() > 1 && *a.last().unwrap() == 0 { a.pop(); } a }
fn padd(a: &P, b: &P) -> P { trim((0..a.len().max(b.len())).map(|i| a.get(i).unwrap_or(&0) + b.get(i).unwrap_or(&0)).collect()) }
fn pmul(a: &P, b: &P) -> P { trim((0..a.len() + b.len() - 1).map(|k| (0..a.len()).filter(|&i| k >= i && k - i < b.len()).map(|i| a[i] * b[k - i]).sum()).collect()) }
fn pdiv(a: &P, b: &P) -> P { let (mut a, mut out) = (a.clone(), vec![0; a.len() - b.len() + 1]); // exact: b has leading coefficient 1
    for i in (0..out.len()).rev() { out[i] = a[i + b.len() - 1]; for j in 0..b.len() { a[i + j] -= out[i] * b[j]; } }
    assert!(a.iter().all(|&x| x == 0), "division left a remainder"); trim(out)
}
fn qfact(n: usize) -> P { if n == 0 { vec![1] } else { pmul(&qfact(n - 1), &vec![1; n]) } }
fn ev(a: &P, x: i128, m: i128) -> i128 { let s = a.iter().rev().fold(0, |s, &c| s * x + c); if m > 0 { s.rem_euclid(m) } else { s } }
fn fp(a: &P) -> String {
    let t: Vec<String> = a.iter().enumerate().filter(|(_, &c)| c != 0).map(|(i, &c)| {
        let m = if i == 0 { String::new() } else if i == 1 { "q".to_string() } else { format!("q^{}", i) };
        if c == 1 && i > 0 { m } else { format!("{}{}", c, m) } }).collect(); t.join(" + ")
}
type El = BTreeMap<Vec<u8>, Fr>;
type Rules = BTreeMap<Vec<u8>, Vec<(Fr, Vec<u8>)>>;
fn nf(el: &El, r: &Rules) -> El { // normal form: rewrite a pair that has a rule, until none is left
    let (mut out, mut todo) = (El::new(), el.iter().map(|(w, c)| (w.clone(), *c)).collect::<Vec<_>>());
    while let Some((w, c)) = todo.pop() {
        match (0..w.len().saturating_sub(1)).find(|&i| r.contains_key(&w[i..i + 2])) {
            None => { let e = out.entry(w).or_insert(fr(0, 1)); *e = fa(*e, c); }
            Some(i) => for (c2, v) in &r[&w[i..i + 2]] { let mut n = w[..i].to_vec(); n.extend(v); n.extend(&w[i + 2..]); todo.push((n, fm(c, *c2))); },
        } }
    out.retain(|_, c| c.0 != 0); out
}
fn mul(e: &El, f: &El, r: &Rules) -> El { let mut m = El::new();
    for (u, c) in e { for (v, d) in f { let mut w = u.clone(); w.extend(v); let x = m.entry(w).or_insert(fr(0, 1)); *x = fa(*x, fm(*c, *d)); } } nf(&m, r) }
fn comb(e: &El, f: &El, r: &Rules, s: Fr) -> El { let mut m = e.clone();
    for (w, c) in f { let x = m.entry(w.clone()).or_insert(fr(0, 1)); *x = fa(*x, fm(s, *c)); } nf(&m, r) }
fn lin(t: &[(Fr, &str)]) -> El { t.iter().map(|(c, w)| (w.as_bytes().to_vec(), *c)).collect() }
fn fe(e: &El) -> String { // print an element, x x x as x^3
    let mut s = String::new();
    for (w, c) in e {
        let mut r = String::new(); let mut i = 0;
        while i < w.len() { let mut j = i; while j < w.len() && w[j] == w[i] { j += 1; }
            r.push(w[i] as char); if j - i > 1 { r += &format!("^{}", j - i); } i = j; }
        let a = Fr(c.0.abs(), c.1); let t = if a == fr(1, 1) && !w.is_empty() { r } else { fs(a) + &r };
        s += &if s.is_empty() { (if c.0 < 0 { "-" } else { "" }).to_string() + &t } else { (if c.0 < 0 { " - " } else { " + " }).to_string() + &t };
    } if s.is_empty() { "0".to_string() } else { s }
}
fn one(n: i128) -> Fr { fr(n, 1) }
fn power(n: usize, q: i128) -> El {
    let r: Rules = [(b"yx".to_vec(), vec![(one(q), b"xy".to_vec())])].into_iter().collect();
    if n == 0 { lin(&[(one(1), "")]) } else { mul(&power(n - 1, q), &lin(&[(one(1), "x"), (one(1), "y")]), &r) }
}
fn subspaces(p: u8, n: usize) -> Vec<usize> { // dimension k + 1: span of a k-dimensional one and one more vector
    let mut vecs: Vec<Vec<u8>> = vec![vec![]];
    for _ in 0..n { vecs = vecs.iter().flat_map(|v| (0..p).map(move |t| { let mut w = v.clone(); w.push(t); w })).collect(); }
    let mut lev: Vec<BTreeSet<Vec<Vec<u8>>>> = vec![[vec![vec![0u8; n]]].into_iter().collect()];
    for _ in 0..n {
        let mut nx = BTreeSet::new();
        for s in lev.last().unwrap() { for v in &vecs { if s.contains(v) { continue; }
            let sp: BTreeSet<Vec<u8>> = s.iter().flat_map(|x| (0..p).map(move |t| (0..n).map(|i| (x[i] + t * v[i]) % p).collect())).collect();
            nx.insert(sp.into_iter().collect::<Vec<_>>()); } }
        lev.push(nx); } lev.iter().map(|l| l.len()).collect()
}
fn bases(p: i128, n: u32, k: u32) -> (i128, i128) { // ordered lists of k independent vectors, in F_p^n and in F_p^k
    ((0..k).map(|i| p.pow(n) - p.pow(i)).product(), (0..k).map(|i| p.pow(k) - p.pow(i)).product())
}
fn free(n: usize, piv: &[usize]) -> usize { piv.iter().map(|&c| n - 1 - c - piv.iter().filter(|&&d| d > c).count()).sum() }
fn qm(q: Fr, qp: Fr) -> Rules { // O_q(M_2) in a..d and a copy A..D; the plane x, y with its own qp
    let mut r = Rules::new(); r.insert(b"yx".to_vec(), vec![(qp, b"xy".to_vec())]);
    for s in ["abcd", "ABCD"] { let g: Vec<char> = s.chars().collect(); let w = |i: usize, j: usize| format!("{}{}", g[i], g[j]).into_bytes();
        for (k, o, c) in [((1, 0), (0, 1), q), ((2, 0), (0, 2), q), ((2, 1), (1, 2), one(1)), ((3, 1), (1, 3), q), ((3, 2), (2, 3), q)] {
            r.insert(w(k.0, k.1), vec![(c, w(o.0, o.1))]); }
        r.insert(w(3, 0), vec![(one(1), w(0, 3)), (fa(q, fr(-q.1, q.0)), w(1, 2))]); }
    for u in "ABCDxy".chars() { for l in "abcd".chars() { r.insert(format!("{}{}", u, l).into_bytes(), vec![(one(1), format!("{}{}", l, u).into_bytes())]); } }
    r // the two tensor factors commute
}
fn sub(rel: &El, im: &BTreeMap<u8, El>, r: &Rules, rev: bool) -> El { // put images in for letters; rev = an anti-map such as S
    let mut out = El::new();
    for (w, c) in rel { let (mut t, mut ws): (El, Vec<u8>) = ([(vec![], *c)].into_iter().collect(), w.clone()); if rev { ws.reverse(); }
        for ch in ws { t = mul(&t, &im[&ch], r); } out = comb(&out, &t, r, one(1)); } out
}
fn main() {
    let mut g: Vec<Vec<P>> = vec![vec![vec![1]]]; // Road 1: q-Pascal.  Road 2: word inversions.  Road 3: product formula.
    for n in 1..15 { let row = (0..=n).map(|k| { let a = if k < n { g[n - 1][k].clone() } else { vec![0] };
        let mut b = vec![0; n - k]; if k > 0 { b.extend(&g[n - 1][k - 1]); } else { b = vec![0]; } padd(&a, &b) }).collect(); g.push(row); }
    for n in 0..8usize { let mut w = vec![vec![0i128; n * n + 1]; n + 1];
        for m in 0..1u32 << n { let y = |i: usize| m >> i & 1 == 1;
            let inv = (0..n).map(|i| (i + 1..n).filter(|&j| y(i) && !y(j)).count()).sum::<usize>();
            w[n - m.count_ones() as usize][inv] += 1; }
        for k in 0..=n { assert!(g[n][k] == trim(w[k].clone()) && g[n][k] == pdiv(&qfact(n), &pmul(&qfact(k), &qfact(n - k))), "{} {}", n, k); } }
    println!("== Gaussian coefficients [n k]_q ==");
    for k in 0..5 { println!("[4 {}] = {}", k, fp(&g[4][k])); }
    println!("q-Pascal, word inversions and [n]!/([k]![n-k]!) agree for every n <= 7");
    let ws: Vec<String> = (0..16u32).rev().filter(|m| m.count_ones() == 2).map(|m| { let w: Vec<char> = (0..4).map(|i| if m >> (3 - i) & 1 == 1 { 'x' } else { 'y' }).collect();
        format!("{}:{}", w.iter().collect::<String>(), (0..4).map(|i| (i + 1..4).filter(|&j| w[i] == 'y' && w[j] == 'x').count()).sum::<usize>()) }).collect();
    println!("words with two x and two y, q to the number of y before x: {}", ws.join(" "));
    let (f4, f2) = (ev(&qfact(4), 2, 0), ev(&qfact(2), 2, 0)); println!("q = 2: [1], [2], [3], [4] = {}; [4]!/([2]! [2]!) = {}/({} x {}) = {}", (1..5).map(|j| ev(&vec![1; j], 2, 0).to_string()).collect::<Vec<_>>().join(", "), f4, f2, f2, f4 / (f2 * f2));
    let t: Vec<String> = g[4][2].iter().enumerate().map(|(i, c)| (c * 2i128.pow(i as u32)).to_string()).collect();
    println!("at q = 1: [4 2] = {}; at q = 2: {} = {}", ev(&g[4][2], 1, 0), t.join(" + "), ev(&g[4][2], 2, 0));
    println!("== the quantum plane, yx = q xy ==");
    let e = power(4, 2); println!("q = 2: (x + y)^4 = {}", fe(&e));
    for k in 0..5 { assert!(e[&format!("{}{}", "x".repeat(k), "y".repeat(4 - k)).into_bytes()] == one(ev(&g[4][k], 2, 0))); }
    for n in [2, 4, 3] { println!("q = -1: (x + y)^{} = {}", n, fe(&power(n, -1))); }
    assert!(power(2, -1) == lin(&[(one(1), "xx"), (one(1), "yy")]) && power(4, -1)[&b"xxyy".to_vec()] == one(2));
    let rm: Rules = [(b"yx".to_vec(), vec![(one(-1), b"xy".to_vec())])].into_iter().collect();
    assert!(mul(&lin(&[(one(1), "y")]), &lin(&[(one(1), "xx")]), &rm) == lin(&[(one(1), "xxy")]));
    println!("q = -1: y x^2 = x^2 y, so x^2 commutes with both letters");
    let gi = |a: &P| { let (re, im) = a.iter().enumerate().fold((0, 0), |(r, s), (i, c)| (r + c * [1, 0, -1, 0][i % 4], s + c * [0, 1, 0, -1][i % 4])); format!("{} + {}i", re, im) };
    println!("q = -1 (order 2): [4 1], [4 2], [4 3] = {}", [1, 2, 3].map(|k| ev(&g[4][k], -1, 0).to_string()).join(", "));
    println!("q = i (order 4): [4 1], [4 2], [4 3] = {}", [1, 2, 3].map(|k| gi(&g[4][k])).join(", "));
    assert!([1, 2, 3].iter().all(|&k| gi(&g[4][k]) == "0 + 0i") && ev(&g[4][2], -1, 0) == 2);
    for (q, n) in [(2, 3), (3, 6), (1, 7), (-1, 14)] { let r: Vec<String> = (1..n).map(|k| ev(&g[n][k], q, 7).to_string()).collect();
        assert!(r.iter().all(|x| x == "0")); println!("q = {} in F_7 (order {}): [{} k] for 0 < k < {} = {}", q, (1..7).find(|&d| q.pow(d).rem_euclid(7) == 1).unwrap(), n, n, r.join(", ")); }
    println!("== subspaces of F_p^4 ==");
    for p in [2u8, 3] { let cnt = subspaces(p, 4);
        for k in 0..5 { let (a, b) = bases(p as i128, 4, k as u32); assert!(cnt[k] as i128 == ev(&g[4][k], p as i128, 0) && cnt[k] as i128 == a / b); }
        println!("F_{}^4: subspaces of dimension 0..4 = {}; all {}", p, cnt.iter().map(|c| c.to_string()).collect::<Vec<_>>().join(", "), cnt.iter().sum::<usize>()); }
    let (num, den) = bases(2, 4, 2); println!("ordered bases: 15 x 14 = {} pairs, each plane has 3 x 2 = {}, so {} planes", num, den, num / den);
    for n in 1..7usize { for k in 0..=n { let mut f = vec![0i128; k * (n - k) + 1];
        for m in 0..1u32 << n { if m.count_ones() as usize == k { let piv: Vec<usize> = (0..n).filter(|&i| m >> i & 1 == 1).collect(); f[free(n, &piv)] += 1; } }
        assert!(trim(f) == g[n][k]); } }
    let mut rr = vec![]; for a in 0..4 { for b in a + 1..4 { rr.push(format!("{}{}:{}", a + 1, b + 1, free(4, &[a, b]))); } }
    println!("row-reduced 2 x 4, free entries by pivot columns: {}", rr.join(" "));
    println!("q = 6: [4 2]_6 = {}, but no field has 6 elements", ev(&g[4][2], 6, 0));
    let q = one(2); let r = qm(q, q); let qi = fr(-1, 2);
    let gg: BTreeMap<u8, El> = "abcd".bytes().map(|c| (c, lin(&[(one(1), &(c as char).to_string())]))).collect();
    let rels = [lin(&[(one(1), "ba"), (one(-2), "ab")]), lin(&[(one(1), "ca"), (one(-2), "ac")]), lin(&[(one(1), "cb"), (one(-1), "bc")]),
        lin(&[(one(1), "db"), (one(-2), "bd")]), lin(&[(one(1), "dc"), (one(-2), "cd")]), lin(&[(one(1), "da"), (one(-1), "ad"), (fr(-3, 2), "bc")])];
    println!("== quantum matrices O_q(M_2), q = {} ==", fs(q));
    let rw = |w: &str, i: usize| -> El { let w = w.as_bytes(); r[&w[i..i + 2]].iter().map(|(c, v)| { let mut n = w[..i].to_vec(); n.extend(v); n.extend(&w[i + 2..]); (n, *c) }).collect() };
    assert!(["dcb", "dca", "dba", "cba"].iter().all(|t| nf(&rw(t, 0), &r) == nf(&rw(t, 1), &r)));
    println!("overlaps dcb, dca, dba, cba each rewrite to one normal form: basis a^i b^j c^k d^l");
    let qmove = |x: &El, y: &El, r: &Rules| comb(&mul(y, x, r), &mul(x, y, r), r, fr(-q.0, q.1));
    let (x, y) = (lin(&[(one(1), "ax"), (one(1), "by")]), lin(&[(one(1), "cx"), (one(1), "dy")]));
    let (x2, y2) = (lin(&[(one(1), "ax"), (one(1), "cy")]), lin(&[(one(1), "bx"), (one(1), "dy")]));
    assert!(qmove(&x, &y, &r).is_empty() && qmove(&x2, &y2, &r).is_empty());
    println!("columns and rows both keep yx = q xy: y'x' - q x'y' = 0");
    let dl: BTreeMap<u8, El> = [(b'a', lin(&[(one(1), "aA"), (one(1), "bC")])), (b'b', lin(&[(one(1), "aB"), (one(1), "bD")])),
        (b'c', lin(&[(one(1), "cA"), (one(1), "dC")])), (b'd', lin(&[(one(1), "cB"), (one(1), "dD")]))].into_iter().collect();
    assert!(rels.iter().all(|rl| sub(rl, &dl, &r, false).is_empty())); println!("Delta respects all six relations");
    let det = lin(&[(one(1), "ad"), (qi, "bc")]); assert!(nf(&lin(&[(one(1), "da"), (one(-2), "bc")]), &r) == det);
    assert!(gg.values().all(|z| comb(&mul(&det, z, &r), &mul(z, &det, &r), &r, one(-1)).is_empty()));
    println!("det_q = {} = da - {}bc; it commutes with a, b, c, d", fe(&det), fs(q));
    assert!(sub(&det, &dl, &r, false) == mul(&det, &lin(&[(one(1), "AD"), (qi, "BC")]), &r));
    let ep: BTreeMap<u8, El> = [(b'a', lin(&[(one(1), "")])), (b'b', El::new()), (b'c', El::new()), (b'd', lin(&[(one(1), "")]))].into_iter().collect();
    assert!(sub(&det, &ep, &r, false) == lin(&[(one(1), "")]));
    println!("Delta(det_q) = det_q (x) det_q and eps(det_q) = 1");
    let anti = |sb: Fr| { // S on the generators; the matrices S(T) T and T S(T)
        let s: BTreeMap<u8, El> = [(b'a', gg[&b'd'].clone()), (b'b', lin(&[(sb, "b")])), (b'c', lin(&[(qi, "c")])), (b'd', gg[&b'a'].clone())].into_iter().collect();
        let t = [[b'a', b'b'], [b'c', b'd']];
        let st = |i: usize, j: usize| comb(&mul(&s[&t[i][0]], &gg[&t[0][j]], &r), &mul(&s[&t[i][1]], &gg[&t[1][j]], &r), &r, one(1));
        let ts = |i: usize, j: usize| comb(&mul(&gg[&t[i][0]], &s[&t[0][j]], &r), &mul(&gg[&t[i][1]], &s[&t[1][j]], &r), &r, one(1));
        let (l, rt) = ([0, 1].map(|i| [0, 1].map(|j| st(i, j))), [0, 1].map(|i| [0, 1].map(|j| ts(i, j)))); (s, l, rt) };
    let (s, l, rt) = anti(one(-2)); let want = [[det.clone(), El::new()], [El::new(), det.clone()]];
    assert!(l == want && rt == want && rels.iter().all(|rl| sub(rl, &s, &r, true).is_empty()));
    println!("S(a) = d, S(b) = -qb, S(c) = -c/q, S(d) = a: S(T) T = T S(T) = det_q I; S reverses the relations");
    println!("q = 1: da = {} ; det_q = ad - bc; S(T) = adjugate", fe(&nf(&lin(&[(one(1), "da")]), &qm(one(1), one(1)))));
    println!("== what breaks ==");
    println!("commuting entries on the q = 2 plane: y'x' - 2x'y' = {}", fe(&qmove(&x, &y, &qm(one(1), q))));
    let wd = lin(&[(one(1), "ad"), (one(-1), "bc")]);
    println!("ad - bc in place of det_q: (ad - bc)a - a(ad - bc) = {}", fe(&comb(&mul(&wd, &gg[&b'a'], &r), &mul(&gg[&b'a'], &wd, &r), &r, one(-1))));
    println!("S(b) = -b: entry 1,2 of S(T) T = {}", fe(&anti(one(-1)).1[0][1]));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
== Gaussian coefficients [n k]_q ==
[4 0] = 1
[4 1] = 1 + q + q^2 + q^3
[4 2] = 1 + q + 2q^2 + q^3 + q^4
[4 3] = 1 + q + q^2 + q^3
[4 4] = 1
q-Pascal, word inversions and [n]!/([k]![n-k]!) agree for every n <= 7
words with two x and two y, q to the number of y before x: xxyy:0 xyxy:1 xyyx:2 yxxy:2 yxyx:3 yyxx:4
q = 2: [1], [2], [3], [4] = 1, 3, 7, 15; [4]!/([2]! [2]!) = 315/(3 x 3) = 35
at q = 1: [4 2] = 6; at q = 2: 1 + 2 + 8 + 8 + 16 = 35
== the quantum plane, yx = q xy ==
q = 2: (x + y)^4 = x^4 + 15x^3y + 35x^2y^2 + 15xy^3 + y^4
q = -1: (x + y)^2 = x^2 + y^2
q = -1: (x + y)^4 = x^4 + 2x^2y^2 + y^4
q = -1: (x + y)^3 = x^3 + x^2y + xy^2 + y^3
q = -1: y x^2 = x^2 y, so x^2 commutes with both letters
q = -1 (order 2): [4 1], [4 2], [4 3] = 0, 2, 0
q = i (order 4): [4 1], [4 2], [4 3] = 0 + 0i, 0 + 0i, 0 + 0i
q = 2 in F_7 (order 3): [3 k] for 0 < k < 3 = 0, 0
q = 3 in F_7 (order 6): [6 k] for 0 < k < 6 = 0, 0, 0, 0, 0
q = 1 in F_7 (order 1): [7 k] for 0 < k < 7 = 0, 0, 0, 0, 0, 0
q = -1 in F_7 (order 2): [14 k] for 0 < k < 14 = 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
== subspaces of F_p^4 ==
F_2^4: subspaces of dimension 0..4 = 1, 15, 35, 15, 1; all 67
F_3^4: subspaces of dimension 0..4 = 1, 40, 130, 40, 1; all 212
ordered bases: 15 x 14 = 210 pairs, each plane has 3 x 2 = 6, so 35 planes
row-reduced 2 x 4, free entries by pivot columns: 12:4 13:3 14:2 23:2 24:1 34:0
q = 6: [4 2]_6 = 1591, but no field has 6 elements
== quantum matrices O_q(M_2), q = 2 ==
overlaps dcb, dca, dba, cba each rewrite to one normal form: basis a^i b^j c^k d^l
columns and rows both keep yx = q xy: y'x' - q x'y' = 0
Delta respects all six relations
det_q = ad - 1/2bc = da - 2bc; it commutes with a, b, c, d
Delta(det_q) = det_q (x) det_q and eps(det_q) = 1
S(a) = d, S(b) = -qb, S(c) = -c/q, S(d) = a: S(T) T = T S(T) = det_q I; S reverses the relations
q = 1: da = ad ; det_q = ad - bc; S(T) = adjugate
== what breaks ==
commuting entries on the q = 2 plane: y'x' - 2x'y' = -acx^2 - 3bcxy - bdy^2
ad - bc in place of det_q: (ad - bc)a - a(ad - bc) = -3/2abc
S(b) = -b: entry 1,2 of S(T) T = bd
ALL CHECKS PASS
```

### Lean

Lean proves the card's three theorems for every $`n`$ and $`k`$, and checks the worked numbers.

- Take a field $`k`$, any $`q`$ in $`k`$, even 0, and two letters $`x`$, $`y`$ with $`yx = qxy`$. Then $`(x + y)^n = \sum_{k=0}^{n} \binom{n}{k}_q x^k y^{n-k}`$.
- Take a finite field with $`q`$ elements. Then $`\mathbb{F}_q^n`$ has exactly $`\binom{n}{k}_q`$ subspaces of dimension $`k`$, and none when $`k > n`$.
- Take $`q`$ a primitive $`n`$-th root of unity in $`k`$, and $`yx = qxy`$ as before. Then $`(x + y)^n = x^n + y^n`$.
- As a polynomial, $`\binom{4}{2}_q = 1 + q + 2q^2 + q^3 + q^4`$. At $`q = 1`$ it is 6, and at $`q = 2`$ it is 35.
- At $`q = 2`$ the row $`\binom{4}{k}_q`$ is 1, 15, 35, 15, 1. At $`q = 3`$ it is 1, 40, 130, 40, 1.
- At $`q = 2`$, $`[1]_q`$ to $`[4]_q`$ are 1, 3, 7, 15. Also $`[4]_q! = 315 = 35 \times 3 \times 3`$, with $`[2]_q! = 3`$.
- The ordered-basis count in $`\mathbb{F}_2^4`$: $`15 \times 14 = 210`$, $`3 \times 2 = 6`$, and $`210 / 6 = 35`$.
- At $`q = -1`$, $`\binom{2}{1}_q = 0`$. The row $`\binom{4}{k}_q`$ for $`k = 1, 2, 3`$ is 0, 2, 0.
- The polynomial gives $`\binom{4}{2}_6 = 1591`$, though no field has 6 elements.

The quantum matrices, $`\det_q`$, $`S`$, $`\rho`$ and the $`\mathbb{F}_7`$ cases are left to the Python and Rust checks.

```lean
-- The quantum plane: if yx = qxy then (x + y)^n expands with the q-binomial coefficients, which count the k-dimensional subspaces of F_q^n and whose middle terms vanish when q is a primitive n-th root of unity.
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

open Finset

/-- The q-integer [n]_q = 1 + q + q^2 + ... + q^(n-1). -/
def qInt {R : Type*} [CommSemiring R] (q : R) (n : ℕ) : R :=
  ∑ i ∈ range n, q ^ i

/-- The q-factorial [n]_q! = [1]_q [2]_q ... [n]_q, with [0]_q! = 1. -/
def qFact {R : Type*} [CommSemiring R] (q : R) : ℕ → R
  | 0 => 1
  | n + 1 => qFact q n * qInt q (n + 1)

/-- The q-binomial (Gaussian) coefficient [n choose k]_q, built by the card's q-Pascal rule
[n choose k]_q = [n-1 choose k]_q + q^(n-k) [n-1 choose k-1]_q from [0 choose 0]_q = 1,
and 0 when k > n. -/
def qBinom {R : Type*} [CommSemiring R] (q : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => qBinom q n (k + 1) + q ^ (n - k) * qBinom q n k

theorem qBinom_succ_succ {R : Type*} [CommSemiring R] (q : R) (n k : ℕ) :
    qBinom q (n + 1) (k + 1) = qBinom q n (k + 1) + q ^ (n - k) * qBinom q n k := rfl

#print axioms qBinom_succ_succ

theorem qBinom_zero_right {R : Type*} [CommSemiring R] (q : R) (n : ℕ) : qBinom q n 0 = 1 := by
  cases n <;> rfl

#print axioms qBinom_zero_right

theorem qBinom_eq_zero_of_lt {R : Type*} [CommSemiring R] (q : R) (n : ℕ) :
    ∀ k, n < k → qBinom q n k = 0 := by
  induction n with
  | zero => intro k hk; obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩; rfl
  | succ n ih =>
    intro k hk
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [qBinom_succ_succ, ih (k + 1) (by omega), ih k (by omega), mul_zero, add_zero]

#print axioms qBinom_eq_zero_of_lt

theorem qBinom_self {R : Type*} [CommSemiring R] (q : R) (n : ℕ) : qBinom q n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [qBinom_succ_succ, qBinom_eq_zero_of_lt q n (n + 1) (by omega), ih]; simp

#print axioms qBinom_self

theorem qInt_add {R : Type*} [CommSemiring R] (q : R) (a b : ℕ) :
    qInt q a + q ^ a * qInt q b = qInt q (a + b) := by
  unfold qInt
  rw [Finset.sum_range_add, Finset.mul_sum]
  simp [pow_add]

#print axioms qInt_add

theorem qBinom_mul_qFact {R : Type*} [CommSemiring R] (q : R) (b : ℕ) :
    ∀ a, qBinom q (a + b) b * qFact q b * qFact q a = qFact q (a + b) := by
  induction b with
  | zero => intro a; simp [qBinom_zero_right, qFact]
  | succ b ih =>
    intro a
    induction a with
    | zero => simp [qBinom_self, qFact]
    | succ a iha =>
      have h1 : qBinom q (a + b + 1) (b + 1) * (qFact q b * qInt q (b + 1)) * qFact q a
          = qFact q (a + b + 1) := by
        have := iha; rw [show a + (b + 1) = a + b + 1 by omega] at this; exact this
      have h2 : qBinom q (a + b + 1) b * qFact q b * (qFact q a * qInt q (a + 1))
          = qFact q (a + b + 1) := by
        have := ih (a + 1); rw [show a + 1 + b = a + b + 1 by omega] at this; exact this
      rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by omega, qBinom_succ_succ,
        show a + b + 1 - b = a + 1 by omega]
      show (qBinom q (a + b + 1) (b + 1) + q ^ (a + 1) * qBinom q (a + b + 1) b) *
          (qFact q b * qInt q (b + 1)) * (qFact q a * qInt q (a + 1)) =
          qFact q (a + b + 1) * qInt q (a + b + 1 + 1)
      calc (qBinom q (a + b + 1) (b + 1) + q ^ (a + 1) * qBinom q (a + b + 1) b) *
            (qFact q b * qInt q (b + 1)) * (qFact q a * qInt q (a + 1))
          = (qBinom q (a + b + 1) (b + 1) * (qFact q b * qInt q (b + 1)) * qFact q a)
              * qInt q (a + 1) + q ^ (a + 1) * (qBinom q (a + b + 1) b * qFact q b *
              (qFact q a * qInt q (a + 1))) * qInt q (b + 1) := by ring
        _ = qFact q (a + b + 1) * (qInt q (a + 1) + q ^ (a + 1) * qInt q (b + 1)) := by
              rw [h1, h2]; ring
        _ = qFact q (a + b + 1) * qInt q (a + b + 1 + 1) := by
              rw [qInt_add]; congr 2; omega

#print axioms qBinom_mul_qFact

theorem pow_mul_eq_smul {K A : Type*} [Field K] [Ring A] [Algebra K A]
    (q : K) (x y : A) (hyx : y * x = q • (x * y)) (m : ℕ) :
    y ^ m * x = q ^ m • (x * y ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    calc y ^ (m + 1) * x = y ^ m * (y * x) := by rw [pow_succ, mul_assoc]
      _ = q • (y ^ m * x * y) := by rw [hyx, mul_smul_comm, mul_assoc]
      _ = q • ((q ^ m • (x * y ^ m)) * y) := by rw [ih]
      _ = q ^ (m + 1) • (x * y ^ (m + 1)) := by
        rw [smul_mul_assoc, smul_smul, ← pow_succ', mul_assoc, ← pow_succ]

#print axioms pow_mul_eq_smul

theorem nat_pow_eq_one_add (p j : ℕ) : (p + 1) ^ j = 1 + p * qInt (p + 1) j := by
  induction j with
  | zero => simp [qInt]
  | succ j ih =>
    rw [show qInt (p + 1) (j + 1) = qInt (p + 1) j + (p + 1) ^ j from Finset.sum_range_succ _ _,
      pow_succ]
    nth_rw 1 [ih]
    rw [ih]; ring

#print axioms nat_pow_eq_one_add

theorem nat_pow_sub_pow (p i m : ℕ) (h : i ≤ m) :
    (p + 1) ^ m - (p + 1) ^ i = (p + 1) ^ i * p * qInt (p + 1) (m - i) := by
  have e : (p + 1) ^ m = (p + 1) ^ i + (p + 1) ^ i * p * qInt (p + 1) (m - i) := by
    rw [← Nat.add_sub_cancel' h, pow_add, nat_pow_eq_one_add p (m - i), Nat.add_sub_cancel' h]
    ring
  omega

#print axioms nat_pow_sub_pow

theorem prod_qInt_mul_qFact {R : Type*} [CommSemiring R] (q : R) (k : ℕ) :
    ∀ m, k ≤ m → (∏ i ∈ range k, qInt q (m - i)) * qFact q (m - k) = qFact q m := by
  induction k with
  | zero => intro m _; simp
  | succ k ih =>
    intro m hm
    rw [Finset.prod_range_succ, ← ih m (by omega),
      show m - k = (m - (k + 1)) + 1 by omega]
    rw [show qFact q (m - (k + 1) + 1) = qFact q (m - (k + 1)) * qInt q (m - (k + 1) + 1) from rfl]
    ring

#print axioms prod_qInt_mul_qFact

theorem qFact_nat_pos (p j : ℕ) : 0 < qFact (p + 1) j := by
  induction j with
  | zero => simp [qFact]
  | succ j ih =>
    show 0 < qFact (p + 1) j * qInt (p + 1) (j + 1)
    apply Nat.mul_pos ih
    rw [show qInt (p + 1) (j + 1) = qInt (p + 1) j + (p + 1) ^ j from Finset.sum_range_succ _ _]
    positivity

#print axioms qFact_nat_pos

theorem qBinom_mul_prod_nat (p n k : ℕ) (h : k ≤ n) :
    qBinom (p + 1) n k * ∏ i : Fin k, ((p + 1) ^ k - (p + 1) ^ i.val) =
      ∏ i : Fin k, ((p + 1) ^ n - (p + 1) ^ i.val) := by
  rw [Fin.prod_univ_eq_prod_range (fun i => (p + 1) ^ k - (p + 1) ^ i) k,
    Fin.prod_univ_eq_prod_range (fun i => (p + 1) ^ n - (p + 1) ^ i) k]
  have hm : ∀ m, k ≤ m → ∏ i ∈ range k, ((p + 1) ^ m - (p + 1) ^ i) =
      (∏ i ∈ range k, ((p + 1) ^ i * p)) * ∏ i ∈ range k, qInt (p + 1) (m - i) := by
    intro m hm
    rw [← Finset.prod_mul_distrib]
    apply Finset.prod_congr rfl
    intro i hi
    rw [Finset.mem_range] at hi
    exact nat_pow_sub_pow p i m (by omega)
  rw [hm k le_rfl, hm n h]
  have e1 : ∏ i ∈ range k, qInt (p + 1) (k - i) = qFact (p + 1) k := by
    have := prod_qInt_mul_qFact (p + 1) k k le_rfl
    rwa [Nat.sub_self, show qFact (p + 1) 0 = 1 from rfl, mul_one] at this
  have e2 := prod_qInt_mul_qFact (p + 1) k n h
  have e3 := qBinom_mul_qFact (p + 1) k (n - k)
  rw [Nat.sub_add_cancel h] at e3
  apply Nat.eq_of_mul_eq_mul_right (qFact_nat_pos p (n - k))
  rw [e1, mul_assoc _ (∏ i ∈ range k, qInt (p + 1) (n - i)), e2]
  calc qBinom (p + 1) n k * ((∏ i ∈ range k, ((p + 1) ^ i * p)) * qFact (p + 1) k) *
        qFact (p + 1) (n - k)
      = (∏ i ∈ range k, ((p + 1) ^ i * p)) *
          (qBinom (p + 1) n k * qFact (p + 1) k * qFact (p + 1) (n - k)) := by ring
    _ = _ := by rw [e3]

#print axioms qBinom_mul_prod_nat

theorem qInt_ne_zero_of_isPrimitiveRoot {K : Type*} [Field K] (q : K) (n : ℕ)
    (hq : IsPrimitiveRoot q n) (j : ℕ) (h0 : 0 < j) (hj : j < n) : qInt q j ≠ 0 := by
  intro h
  have e := geom_sum_mul q j
  unfold qInt at h
  rw [h, zero_mul] at e
  exact hq.pow_ne_one_of_pos_of_lt (by omega) hj (sub_eq_zero.mp e.symm)

#print axioms qInt_ne_zero_of_isPrimitiveRoot

theorem qFact_ne_zero_of_isPrimitiveRoot {K : Type*} [Field K] (q : K) (n : ℕ)
    (hq : IsPrimitiveRoot q n) (j : ℕ) (hj : j < n) : qFact q j ≠ 0 := by
  induction j with
  | zero => exact one_ne_zero
  | succ j ih =>
    exact mul_ne_zero (ih (by omega))
      (qInt_ne_zero_of_isPrimitiveRoot q n hq (j + 1) (by omega) hj)

#print axioms qFact_ne_zero_of_isPrimitiveRoot

theorem qBinom_eq_zero_of_isPrimitiveRoot {K : Type*} [Field K] (q : K) (n : ℕ)
    (hq : IsPrimitiveRoot q n) (k : ℕ) (h0 : 0 < k) (hk : k < n) : qBinom q n k = 0 := by
  have e3 := qBinom_mul_qFact q k (n - k)
  rw [Nat.sub_add_cancel hk.le] at e3
  have hqn : qInt q n = 0 := by
    have e := geom_sum_mul q n
    rw [hq.pow_eq_one, sub_self] at e
    have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (hq.ne_one (by omega))
    exact (mul_eq_zero.mp e).resolve_right hq1
  have hfn : qFact q n = 0 := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [show qFact q (m + 1) = qFact q m * qInt q (m + 1) from rfl, hqn, mul_zero]
  rw [hfn] at e3
  rcases mul_eq_zero.mp e3 with h | h
  · rcases mul_eq_zero.mp h with h | h
    · exact h
    · exact absurd h (qFact_ne_zero_of_isPrimitiveRoot q n hq k hk)
  · exact absurd h (qFact_ne_zero_of_isPrimitiveRoot q n hq (n - k) (by omega))

#print axioms qBinom_eq_zero_of_isPrimitiveRoot

/-- The q-binomial theorem: let k be a field, q an element of k (a scalar, so it commutes with
both letters), and x, y elements of a k-algebra A (the quantum plane k_q[x, y], or any algebra)
with yx = qxy. Then (x + y)^n is the sum over k from 0 to n of [n choose k]_q x^k y^(n-k).
The card notes the expansion still holds at q = 0, so q ≠ 0 is not needed here. -/
theorem q_binomial_theorem {K A : Type*} [Field K] [Ring A] [Algebra K A]
    (q : K) (x y : A) (hyx : y * x = q • (x * y)) (n : ℕ) :
    (x + y) ^ n = ∑ k ∈ range (n + 1), qBinom q n k • (x ^ k * y ^ (n - k)) := by
  induction n with
  | zero => simp [qBinom]
  | succ n ih =>
    have term : ∀ k ∈ range (n + 1), qBinom q n k • (x ^ k * y ^ (n - k)) * (x + y) =
        (q ^ (n - k) * qBinom q n k) • (x ^ (k + 1) * y ^ (n - k)) +
          qBinom q n k • (x ^ k * y ^ (n + 1 - k)) := by
      intro k hk
      rw [Finset.mem_range] at hk
      rw [mul_add, smul_mul_assoc, smul_mul_assoc, mul_assoc, pow_mul_eq_smul q x y hyx,
        mul_smul_comm, smul_smul, ← mul_assoc, ← pow_succ, mul_assoc, ← pow_succ,
        show n - k + 1 = n + 1 - k by omega, mul_comm (qBinom q n k)]
    rw [pow_succ, ih, Finset.sum_mul, Finset.sum_congr rfl term, Finset.sum_add_distrib,
      Finset.sum_range_succ' (fun k => qBinom q n k • (x ^ k * y ^ (n + 1 - k))),
      Finset.sum_range_succ' (fun k => qBinom q (n + 1) k • (x ^ k * y ^ (n + 1 - k)))]
    simp only [qBinom_succ_succ, add_smul, Finset.sum_add_distrib,
      Nat.add_sub_add_right]
    rw [Finset.sum_range_succ (fun k => qBinom q n (k + 1) • (x ^ (k + 1) * y ^ (n - k))),
      qBinom_eq_zero_of_lt q n (n + 1) (by omega), zero_smul, add_zero, qBinom_zero_right,
      qBinom_zero_right]
    abel

/-- The subspace count: if F is a finite field with q elements, the number of k-dimensional
subspaces of F^n is the q-binomial coefficient [n choose k]_q evaluated at q. -/
theorem card_subspaces_eq_qBinom {F : Type*} [Field F] [Fintype F] (n k : ℕ) :
    Nat.card {W : Submodule F (Fin n → F) // Module.finrank F W = k} =
      qBinom (Fintype.card F) n k := by
  classical
  rcases lt_or_ge n k with hnk | hkn
  · rw [qBinom_eq_zero_of_lt _ _ _ hnk]
    have : IsEmpty {W : Submodule F (Fin n → F) // Module.finrank F W = k} := by
      refine ⟨fun ⟨W, hW⟩ => ?_⟩
      have := Submodule.finrank_le W
      rw [Module.finrank_fin_fun] at this
      omega
    exact Nat.card_of_isEmpty
  · obtain ⟨p, hp⟩ : ∃ p, Fintype.card F = p + 1 := ⟨Fintype.card F - 1, by
      have := Fintype.one_lt_card (α := F); omega⟩
    have hL := card_linearIndependent (K := F) (V := Fin n → F) (k := k)
      (by rw [Module.finrank_fin_fun]; exact hkn)
    rw [Module.finrank_fin_fun] at hL
    let f : {s : Fin k → (Fin n → F) // LinearIndependent F s} →
        {W : Submodule F (Fin n → F) // Module.finrank F W = k} := fun s =>
      ⟨Submodule.span F (Set.range s.1), by rw [finrank_span_eq_card s.2, Fintype.card_fin]⟩
    have hfib : ∀ W : {W : Submodule F (Fin n → F) // Module.finrank F W = k},
        Nat.card {x // f x = W} = ∏ i : Fin k, (Fintype.card F ^ k - Fintype.card F ^ i.val) := by
      intro W
      have e : {x // f x = W} ≃ {t : Fin k → W.1 // LinearIndependent F t} :=
        { toFun := fun x => ⟨fun i => ⟨x.1.1 i, by
              rw [← congrArg Subtype.val x.2]; exact Submodule.subset_span ⟨i, rfl⟩⟩,
            LinearIndependent.of_comp W.1.subtype x.1.2⟩
          invFun := fun t => ⟨⟨fun i => (t.1 i : Fin n → F), t.2.map' W.1.subtype W.1.ker_subtype⟩,
            Subtype.ext (by
              show Submodule.span F (Set.range fun i => (t.1 i : Fin n → F)) = W.1
              apply Submodule.eq_of_le_of_finrank_eq
              · rw [Submodule.span_le]
                rintro _ ⟨i, rfl⟩
                exact (t.1 i).2
              · have hli : LinearIndependent F (fun i => (t.1 i : Fin n → F)) :=
                  t.2.map' W.1.subtype W.1.ker_subtype
                rw [finrank_span_eq_card hli, Fintype.card_fin, W.2])⟩
          left_inv := fun x => rfl
          right_inv := fun t => rfl }
      rw [Nat.card_congr e]
      have := card_linearIndependent (K := F) (V := W.1) (k := k) W.2.ge
      rw [W.2] at this
      exact this
    have hsplit : Nat.card {s : Fin k → (Fin n → F) // LinearIndependent F s} =
        Nat.card {W : Submodule F (Fin n → F) // Module.finrank F W = k} *
          ∏ i : Fin k, (Fintype.card F ^ k - Fintype.card F ^ i.val) := by
      rw [← Nat.card_congr (Equiv.sigmaFiberEquiv f), Nat.card_sigma]
      simp only [hfib, Finset.sum_const, Finset.card_univ, smul_eq_mul]
      rw [Nat.card_eq_fintype_card]
    have hpos : 0 < ∏ i : Fin k, (Fintype.card F ^ k - Fintype.card F ^ i.val) := by
      apply Finset.prod_pos
      intro i _
      have : Fintype.card F ^ i.val < Fintype.card F ^ k :=
        Nat.pow_lt_pow_right Fintype.one_lt_card i.2
      omega
    apply Nat.eq_of_mul_eq_mul_right hpos
    rw [← hsplit, hL, hp, qBinom_mul_prod_nat p n k hkn]

/-- The root-of-unity collapse: if q is a primitive n-th root of unity in the field k
(q^n = 1 but q^j ≠ 1 for 0 < j < n, so n ≥ 1) and yx = qxy in a k-algebra, then
(x + y)^n = x^n + y^n: every middle term vanishes. -/
theorem add_pow_eq_of_isPrimitiveRoot {K A : Type*} [Field K] [Ring A] [Algebra K A]
    (q : K) (x y : A) (hyx : y * x = q • (x * y)) (n : ℕ) (hn : 0 < n)
    (hq : IsPrimitiveRoot q n) :
    (x + y) ^ n = x ^ n + y ^ n := by
  rw [q_binomial_theorem q x y hyx n]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have hmid : ∑ i ∈ range m, qBinom q (m + 1) (i + 1) • (x ^ (i + 1) * y ^ (m + 1 - (i + 1))) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    rw [Finset.mem_range] at hi
    rw [qBinom_eq_zero_of_isPrimitiveRoot q (m + 1) hq (i + 1) (by omega) (by omega), zero_smul]
  rw [hmid, qBinom_self, qBinom_zero_right]
  simp [add_comm]

-- [4 choose 2]_q = 1 + q + 2q^2 + q^3 + q^4, the polynomial in q.
example : qBinom (Polynomial.X : Polynomial ℕ) 4 2 =
    1 + Polynomial.X + 2 * Polynomial.X ^ 2 + Polynomial.X ^ 3 + Polynomial.X ^ 4 := by
  simp [qBinom]; ring
-- The rows [4 k]_2 = 1, 15, 35, 15, 1: the subspace counts of F_2^4.
example : (List.range 5).map (qBinom (2 : ℕ) 4) = [1, 15, 35, 15, 1] := by decide
-- [4 k]_3 = 1, 40, 130, 40, 1: the subspace counts of F_3^4.
example : (List.range 5).map (qBinom (3 : ℕ) 4) = [1, 40, 130, 40, 1] := by decide
-- At q = 1 the coefficient is the ordinary binomial 6; at q = 2 it is 1 + 2 + 8 + 8 + 16 = 35.
example : qBinom (1 : ℕ) 4 2 = Nat.choose 4 2 ∧ Nat.choose 4 2 = 6 := by decide
example : (1 + 2 + 2 * 2 ^ 2 + 2 ^ 3 + 2 ^ 4 : ℕ) = 35 := by norm_num
-- q-integers 1, 3, 7, 15 at q = 2; [4]_2! = 315, [2]_2! = 3, and 315 / (3 x 3) = 35.
example : (List.range 4).map (fun j => qInt (2 : ℕ) (j + 1)) = [1, 3, 7, 15] := by decide
example : qFact (2 : ℕ) 4 = 315 ∧ qFact (2 : ℕ) 2 = 3 ∧
    qBinom (2 : ℕ) 4 2 * (qFact 2 2 * qFact 2 2) = qFact 2 4 := by decide
-- Ordered bases: 15 x 14 = 210 pairs in F_2^4, 3 x 2 = 6 per plane, 210 / 6 = 35 planes.
example : ((2 ^ 4 - 1) * (2 ^ 4 - 2) : ℕ) = 210 ∧ ((2 ^ 2 - 1) * (2 ^ 2 - 2) : ℕ) = 6 ∧
    (210 / 6 : ℕ) = 35 := by norm_num
-- At q = -1 (order 2): [2 1]_(-1) = 0, so (x + y)^2 = x^2 + y^2, but [4 1], [4 2], [4 3] = 0, 2, 0.
example : qBinom (-1 : ℤ) 2 1 = 0 ∧
    (List.range 3).map (fun j => qBinom (-1 : ℤ) 4 (j + 1)) = [0, 2, 0] := by decide
-- The polynomial evaluates at q = 6, though no field has 6 elements: [4 2]_6 = 1591.
example : qBinom (6 : ℕ) 4 2 = 1591 := by decide

#print axioms q_binomial_theorem
#print axioms card_subspaces_eq_qBinom
#print axioms add_pow_eq_of_isPrimitiveRoot
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'qBinom_succ_succ' does not depend on any axioms
'qBinom_zero_right' does not depend on any axioms
'qBinom_eq_zero_of_lt' depends on axioms: [propext, Quot.sound]
'qBinom_self' depends on axioms: [propext, Quot.sound]
'qInt_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'qBinom_mul_qFact' depends on axioms: [propext, Classical.choice, Quot.sound]
'pow_mul_eq_smul' depends on axioms: [propext, Quot.sound]
'nat_pow_eq_one_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'nat_pow_sub_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'prod_qInt_mul_qFact' depends on axioms: [propext, Classical.choice, Quot.sound]
'qFact_nat_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'qBinom_mul_prod_nat' depends on axioms: [propext, Classical.choice, Quot.sound]
'qInt_ne_zero_of_isPrimitiveRoot' depends on axioms: [propext, Classical.choice, Quot.sound]
'qFact_ne_zero_of_isPrimitiveRoot' depends on axioms: [propext, Classical.choice, Quot.sound]
'qBinom_eq_zero_of_isPrimitiveRoot' depends on axioms: [propext, Classical.choice, Quot.sound]
'q_binomial_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_subspaces_eq_qBinom' depends on axioms: [propext, Classical.choice, Quot.sound]
'add_pow_eq_of_isPrimitiveRoot' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: how many 2-dimensional subspaces does $`\mathbb{F}_5^4`$ have? Change `for p in (2, 3)` to `(2, 3, 5)`; the search takes about a minute. Answer: 806, in the line `1, 156, 806, 156, 1; all 1120`.
> - Guess first: what is $`(x + y)^4`$ in the plane at $`q = 3`$? Change `power(4, 2)` to `power(4, 3)` and the assert's `2` to `3`. Answer: $`x^4 + 40x^3y + 130x^2y^2 + 40xy^3 + y^4`$, the subspace counts of $`\mathbb{F}_3^4`$.
> - Guess first: does $`(x + y)^6`$ collapse at $`q = -1`$? Change `for n in (2, 4, 3)` to `(2, 4, 3, 6)`. Answer: no, $`x^6 + 3x^4y^2 + 3x^2y^4 + y^6`$, because over $`\mathbb{Q}`$ the order 2 is not 6.
> - Guess first: does $`(x + y)^{21}`$ collapse at $`q = 2`$ in $`\mathbb{F}_7`$ (order 3)? Add `(2, 21)` to the `for q, n in` list and change `range(1, 15)` to `range(1, 22)`. Answer: yes, twenty 0s, as $`21 = 3 \times 7`$.

---

## The usual mistake

> [!warning]
> **Mixing the two conventions for the plane.** This card uses $`yx = qxy`$. Many sources write $`xy = qyx`$, which is the same plane with $`q`$ replaced by $`q^{-1}`$. The swap changes $`\det_q`$ to $`ad - q\,bc`$ and moves $`q`$ to the other side in every rule. For example, [Ore extensions](../13-Ring%20Constructions/01-ore-extensions-and-skew-polynomial-rings.md) uses $`xy = 2yx`$, which is $`q = 1/2`$ here. Fix one convention and translate every quoted formula into it. Using $`ad - bc`$ with this card's rules gives a determinant that fails to be central by $`-\tfrac{3}{2}abc`$ at $`q = 2`$.
>
> Smaller traps:
> - **Using ordinary binomial coefficients.** At $`q = 2`$ the $`x^2y^2`$ coefficient is 35, not 6.
> - **Forgetting to divide by the bases of each subspace.** The 210 ordered pairs give only 35 planes.
> - **Using a root of the wrong order.** At $`q = -1`$, $`(x + y)^4`$ keeps $`2x^2y^2`$; over $`\mathbb{Q}`$ the collapse needs order exactly $`n`$, while characteristic $`p`$ allows more (Step 4).
> - **Plugging in a q that is no field size.** $`\binom{4}{2}_6 = 1591`$ is a number, but there is no field with 6 elements to have subspaces.

---

## Where you meet it in real life

- **Error-correcting codes.** A linear code of length $`n`$ carrying $`k`$ symbols over $`\mathbb{F}_q`$ is a $`k`$-dimensional subspace of $`\mathbb{F}_q^n`$, so $`\binom{n}{k}_q`$ counts the candidates. Subspace codes for network coding send whole subspaces as symbols, so these coefficients size their alphabets.
- **Counting partitions.** The coefficient of $`q^m`$ in $`\binom{n}{k}_q`$ counts the ways to split $`m`$ into at most $`k`$ parts, each at most $`n - k`$. For a 2 by 2 box the coefficients 1, 1, 2, 1, 1 match the row-reduced free-entry counts 0, 1, 2, 2, 3, 4.
- **Anticommuting variables.** At $`q = -1`$ the rule $`yx = -xy`$ is the sign rule of fermion variables in physics, which also have $`x^2 = 0`$. The cross terms of $`(x + y)^2`$ cancel the same way.
- **Quantum groups and knot invariants.** $`O_q(SL_2)`$ is dual to the quantum group $`U_q(\mathfrak{sl}_2)`$, whose representations give the Jones polynomial of knots. The quantum plane is the smallest space these groups act on.

> **Say it back**
> The quantum plane has two letters with one rule, yx = qxy. Sorting each word of (x + y)^n costs one q per y before an x, so the coefficients are the q-binomial coefficients, built by a q-Pascal rule. At a prime power q they count subspaces of F_q^n: 35 planes in F_2^4. At a primitive n-th root of unity the middle terms vanish, so (x + y)^n = x^n + y^n. The quantum matrices O_q(SL_2), with ad - q^(-1) bc set to 1, are a Hopf algebra that coacts on the plane, and q = 1 gives back the binomial theorem and ordinary matrices.

---

## What this builds on

- [Ore extensions](../13-Ring%20Constructions/01-ore-extensions-and-skew-polynomial-rings.md): the quantum plane is the Ore extension $`k[x][y; \sigma]`$ with $`\sigma(x) = qx`$, so it is a Noetherian domain.
- [Hopf algebras](07-hopf-algebras-from-groups.md): coproduct, counit, antipode and group-like elements, which Step 6 checks for $`O_q(SL_2)`$.
- [Noncommutative Groebner bases and Bergman's diamond lemma](../13-Ring%20Constructions/06-noncommutative-groebner-bases-and-the-diamond-lemma.md): why the sorted words $`x^iy^j`$ and $`a^ib^jc^kd^l`$ are bases.
- [Rings with a polynomial identity](../12-Noncommutative%20Rings/14-polynomial-identity-rings-and-amitsur-levitzki.md): why the plane at a root of unity, finite over its centre, satisfies a polynomial identity.
- [Pascal's rule](../../04-Combinatorics%20and%20graphs/03-Binomial%20Coefficients%20and%20Identities/01-pascals-rule-and-the-triangle.md): the $`q = 1`$ case of the q-Pascal rule, by the same in-or-out split.
- [The binomial theorem](../../04-Combinatorics%20and%20graphs/03-Binomial%20Coefficients%20and%20Identities/02-binomial-theorem.md): the $`q = 1`$ case of the expansion, with words counted instead of weighted.
- [Finite fields](../../03-Algebra/09-Rings%20and%20Fields/05-finite-fields.md): the fields $`\mathbb{F}_q`$ whose subspaces the coefficients count.

## Where this goes next

- [The quantum group U_q(sl_2)](11-quantum-group-uq-sl2.md): the next card. Its generators pair with $`a, b, c, d`$ in a Hopf duality with $`O_q(SL_2)`$, so every comodule of this card, the quantum plane first, becomes one of its modules.
- [Quasitriangular Hopf algebras](12-quasitriangular-hopf-algebras-and-the-drinfeld-double.md): the R-matrix that makes tensor products of these modules braid, the source of knot invariants.

The question this card leaves open: the quantum plane is a "space" with no points, so what replaces its geometry, and which of the classical theorems about $`k[x, y]`$ survive the twist?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Kassel, Christian. *Quantum Groups*. Graduate Texts in Mathematics 155, Springer, 1995. [doi:10.1007/978-1-4612-0783-2](https://doi.org/10.1007/978-1-4612-0783-2). Chapter IV, "The Quantum Plane and Its Symmetries": the plane with $`yx = qxy`$, the q-binomial formula, $`M_q(2)`$, the quantum determinant and $`SL_q(2)`$ with its antipode, in this card's convention.
- Kac, Victor, and Pokman Cheung. *Quantum Calculus*. Universitext, Springer, 2002. [doi:10.1007/978-1-4613-0071-7](https://doi.org/10.1007/978-1-4613-0071-7). Chapters 5 to 7: Gauss's binomial formula and the noncommutative binomial formula, properties of q-binomial coefficients, and their count of subspaces over finite fields.
- Manin, Yuri I. *Quantum Groups and Noncommutative Geometry*, 2nd ed. CRM Short Courses, Springer, 2018. [doi:10.1007/978-3-319-97987-8](https://doi.org/10.1007/978-3-319-97987-8). Chapter 2, "The Quantum Group $`GL_q(2)`$": quantum 2 by 2 matrices found as the symmetries of the quantum plane, the source of Step 5's idea.
- Andrews, George E. *The Theory of Partitions*. Cambridge University Press, 1984. [doi:10.1017/CBO9780511608650](https://doi.org/10.1017/CBO9780511608650). Chapter 3, "Restricted Partitions and Permutations": Gaussian polynomials as partitions in a box and as inversion counts of words.
