# Kaplansky's and Posner's theorems: a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Kaplansky's and Posner's theorems

---

## General Overview

Take two 2 by 2 matrices, $`e_{12}`$ = `[[0, 1], [0, 0]]` and $`e_{21}`$ = `[[0, 0], [1, 0]]`. Their **commutator** $`[e_{12}, e_{21}] = e_{12}e_{21} - e_{21}e_{12}`$ is `[[1, 0], [0, -1]]`. Square it and you get the identity matrix $`I`$.

That is no accident. For any 2 by 2 matrices x and y, $`[x, y]^2`$ is a multiple of $`I`$, so it commutes with every matrix: it is **central**. It is not always zero, so it is not a rule all 2 by 2 matrices obey. It is the next best thing.

A **polynomial identity** is a nonzero polynomial in letters that do not commute which gives 0 on every input from the ring ([Rings with a polynomial identity](14-polynomial-identity-rings-and-amitsur-levitzki.md)). A ring with one is a **PI ring**. The 2 by 2 matrices and the quaternions $`\mathbb{H}`$ both obey the **standard identity** $`s_4`$ of degree 4.

- **Kaplansky (1948).** A **primitive** ring (one with a **faithful simple module**: a module with no submodules but 0 and itself, on which only 0 acts as zero) that obeys an identity of degree d is a matrix ring over a **division ring** (every nonzero element invertible), of dimension at most $`(d/2)^2`$ over its centre. $`\mathbb{H}`$ has d = 4 and dimension 4 over the reals: the cap is reached.
- **Posner (1960), with Rowen's proof.** Invert the nonzero central elements of a **prime** PI ring (one where $`aRb = 0`$ forces $`a = 0`$ or $`b = 0`$) and you get a **central simple algebra**: a ring with no two-sided ideals but 0 and itself, finite-dimensional over its centre, which is a field. $`M_2(\mathbb{Z})`$ gives $`M_2(\mathbb{Q})`$.

Central polynomials like $`[x, y]^2`$ are the bridge: they put central elements in every nonzero ideal, and Posner inverts those. Together the two theorems place every PI algebra with no **nil ideals** (ideals made only of elements with some power 0) inside matrix rings over fields.

**An identity of degree d makes a primitive ring central simple of dimension at most (d/2)^2 over its centre (Kaplansky); central polynomials put nonzero central elements in every nonzero ideal of a prime PI ring (Rowen), and inverting them gives a central simple algebra (Posner); so a PI algebra with no nil ideals sits inside a product of matrix rings over fields.**

**What kind of fact this is:** theorems. Kaplansky's theorem, the centrality of Formanek's polynomial and Posner's theorem (from Rowen's) are proved on this card in Why it works; Rowen's theorem is sketched; Razmyslov's and Artin and Procesi's results are stated with sources, and Berele's is stated without proof.

### The picture: from one identity to matrix rings

```mermaid
flowchart LR
    PI["R obeys an identity<br/>of degree d"] --> PR{"R primitive?"}
    PR -->|"yes: density"| K["R = M_k(D),<br/>dim over centre n^2, n at most d/2<br/>Kaplansky"]
    PI --> P{"R prime?"}
    P -->|"yes: central polynomial"| RW["every ideal holds a nonzero<br/>central element<br/>Rowen"]
    RW --> L["invert central elements:<br/>Q(R) simple, so primitive"]
    L --> K
    PI --> N{"no nil ideals?"}
    N -->|"yes: product of prime images"| E["R inside a product of<br/>matrix rings over fields,<br/>sizes at most d/2"]
    K --> E
```

$`\mathbb{H}`$ takes the top road, $`M_2(\mathbb{Z})`$ the middle one.

---

## The formula

Notation in use. $`e_{ij}`$ is the **matrix unit** with 1 in row i, column j ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)). The **centre** $`Z(R)`$ is the set of elements that commute with all of R; blackboard $`\mathbb{Z}`$ stays the integers. A **central simple algebra** over a field F is a simple ring of finite dimension over F with centre exactly F ([Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md)).

**Kaplansky's theorem.** Let R be a primitive algebra over a field that obeys a polynomial identity of degree d. Then R is a central simple algebra over its centre, and

```math
\dim_{Z(R)} R \;=\; n^2 \quad\text{with}\quad n \le \frac{d}{2}, \qquad\text{so}\qquad \dim_{Z(R)} R \le \left(\frac{d}{2}\right)^2
```

**Read it aloud:** the dimension of R over its centre is a perfect square $`n^2`$, and n is at most half the degree of the identity.

**Posner's theorem.** Let R be a prime PI ring, let S be its nonzero central elements, and let F be the fraction field of $`Z(R)`$. Then

```math
Q(R) \;=\; S^{-1}R, \qquad \dim_F Q(R) = n^2, \qquad n \le \frac{d}{2}
```

**Read it aloud:** dividing R by its nonzero central elements gives its whole ring of fractions, a central simple algebra over F of dimension $`n^2`$.

For $`M_2(\mathbb{Z})`$: S is the nonzero integer multiples of $`I`$, F is $`\mathbb{Q}`$, and $`Q(R) = M_2(\mathbb{Q})`$ with $`n = 2`$. The number n is called the **PI degree** of R.

**Formanek's central polynomial for $`M_n`$.** Start from a commutative polynomial in $`n + 1`$ letters $`t_1, \dots, t_{n+1}`$:

```math
G = \prod_{i=2}^{n} (t_1 - t_i)(t_{n+1} - t_i) \prod_{2 \le i < j \le n} (t_i - t_j)^2
```

Turn each monomial $`t_1^{k_1} t_2^{k_2} \cdots t_{n+1}^{k_{n+1}}`$ into the word $`X^{k_1} Y_1 X^{k_2} Y_2 \cdots Y_n X^{k_{n+1}}`$ and add them up, with G's coefficients. Call the result $`W(X; Y_1, \dots, Y_n)`$. Then sum over the n rotations of the Y's:

```math
g(X; Y_1, \dots, Y_n) = \sum_{j=1}^{n} W(X;\, Y_j, Y_{j+1}, \dots, Y_n, Y_1, \dots, Y_{j-1})
```

**Read it aloud:** write G as words with the Y's between powers of X, then add the n rotations of the Y's.

For n = 2, $`G = (t_1 - t_2)(t_3 - t_2)`$ has 4 terms and g has degree 4. For n = 3, G has 31 terms and g has degree 9 = $`n^2`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | a ring obeying a polynomial identity | $`M_2(\mathbb{Q})`$, $`\mathbb{H}`$, $`M_2(\mathbb{Z})`$ | — |
| $`d`$ | the degree of the identity | 4 for $`s_4`$ | a looser cap $`(d/2)^2`$ |
| $`s_k`$; $`[x, y]`$ | signed sum of k letters in all orders; the commutator $`xy - yx`$ | $`s_4`$; $`[e_{12}, e_{21}]`$ | — |
| $`Z(R)`$; $`Z`$ | the centre: elements commuting with everything; the centre of D | $`\mathbb{Q}`$, $`\mathbb{R}`$, $`\mathbb{Z}`$ | — |
| $`n`$ | matrix size after enlarging the field | 2 | needs $`d \ge 2n`$ |
| $`M`$; $`D`$ | a faithful simple module; the division ring of its module maps | $`\mathbb{Q}^2`$; $`\mathbb{Q}`$ | — |
| $`k`$; $`m`$ | dimension of M over D; of D over K | 2 and 1 for $`M_2(\mathbb{Q})`$ | $`n = km`$ |
| $`K`$; $`\otimes_Z K`$ | a maximal subfield of D; enlarging the scalars to K | $`\mathbb{C}`$ inside $`\mathbb{H}`$ | — |
| $`G`$; $`W`$; $`g`$; $`\xi_i`$ | Formanek's polynomial in commuting $`t_i`$; its words in X and the $`Y_i`$; their rotation sum; the diagonal entries of X | $`(t_1 - t_2)(t_3 - t_2)`$ | degree $`n^2`$ |
| $`S`$; $`F`$; $`Q(R)`$ | nonzero central elements; fractions of the centre; ring of fractions | nonzero multiples of I; $`\mathbb{Q}`$; $`M_2(\mathbb{Q})`$ | — |
| $`e_{ij}`$; $`I`$ | matrix units; the identity matrix | $`e_{12}e_{21} = e_{11}`$ | — |
| $`E`$; $`L`$ | the Grassmann algebra; quaternions with integer coordinates | $`e_2e_1 = -e_1e_2`$; $`1 + i + j + k`$ | — |

### When it holds

- **Coefficients in a field, identity made multilinear.** Any identity can be traded for a **multilinear** one (each letter once in each term) of no larger degree. Multilinear identities always survive enlarging the field, and over an infinite field every identity does; others can fail over a finite field: the field with 2 elements obeys $`x^2 - x = 0`$, the field with 4 does not.
- **Primitive, for Kaplansky.** $`\mathbb{Z}`$ obeys $`xy - yx = 0`$ yet is not a field: it is prime, not primitive.
- **Dimension over the centre.** $`\mathbb{C}`$ has dimension 2 over $`\mathbb{R}`$, above the cap $`(2/2)^2 = 1`$; over its centre $`\mathbb{C}`$ it is 1.
- **Prime, for Posner.** In $`\mathbb{Z} \times M_2(\mathbb{Z})`$ the central elements $`(1, 0)`$ and $`(0, I)`$ multiply to 0, and the fractions are not simple.
- **No nonzero nil ideals, for the embedding.** A **nil** ideal is made of elements with some power 0. The **Grassmann algebra** E, on letters $`e_1, \dots, e_4`$ with $`e_ie_j = -e_je_i`$ and $`e_i^2 = 0`$, has one and sits in no product of fields.

---

## Why it works

### Step 0: a degree-d identity cannot live on matrices larger than d/2

The **staircase** of matrix units $`e_{11}, e_{12}, e_{22}, \dots, e_{nn}`$ multiplies to a nonzero product in one order only, so $`M_n`$ over a field obeys no identity of degree below $`2n`$ ([Rings with a polynomial identity](14-polynomial-identity-rings-and-amitsur-levitzki.md), Step 3).

Kaplansky's proof is this fact plus a way, the density theorem, to find a big matrix ring inside any primitive ring that is too large.

### Step 1: density finds a k by k matrix ring inside R

Let M be a faithful simple R-module and D its division ring of module maps. Then M is a vector space over D. Jacobson's density theorem says: for any k vectors $`x_1, \dots, x_k`$ independent over D, R can send them to any k targets ([Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md)).

Let V be the span of $`x_1, \dots, x_k`$. The elements of R that send V into V form a subring. Restricting them to V gives every D-linear map of V, by density. So the full matrix ring $`M_k(D)`$ is a quotient of a subring of R.

Identities pass to subrings and to quotients. So $`M_k(D)`$ obeys the multilinear identity of degree d. It contains $`M_k`$ over the centre of D, a field, and Step 0 gives $`2k \le d`$.

So no independent list in M is longer than d/2: M has finite dimension $`k \le d/2`$ over D. Taking V = M, density says R is all of $`M_k(D)`$.

### Step 2: the division ring is also small

D obeys the identity too, as the diagonal matrices $`aI`$ inside $`M_k(D)`$. The trick is to make D act on itself and run Step 1 again.

Let Z be the centre of D and K a **maximal subfield**: a field inside D, containing Z, inside no larger one. Then D is a module over the tensor product $`D \otimes_Z K`$ ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)): $`a \otimes c`$ sends x to $`axc`$. This module is simple and faithful, and its module maps are right multiplications by K. So $`D \otimes_Z K`$ is primitive with division ring K.

It still obeys the identity, because multilinear identities survive enlarging scalars. Step 1 then gives $`D \otimes_Z K \cong M_m(K)`$ with $`m = \dim_K D \le d/2`$. Counting dimensions over K: $`\dim_Z D = m^2`$.

<details>
<summary>Detailed proof: the module D over D ⊗ K is simple and faithful, and its maps are K</summary>

**Simple.** Any nonzero submodule is closed under left multiplication by D, so it contains $`D x = D`$ for some nonzero x.

**Faithful.** $`D \otimes_Z K`$ is a simple ring. In a nonzero ideal take $`w = \sum_{i=1}^{r} a_i \otimes c_i`$ with r smallest, and scale to $`a_1 = 1`$. For b in D, $`(b \otimes 1) w - w (b \otimes 1)`$ is shorter, so 0: every $`a_i`$ is central, and $`w = 1 \otimes c`$ is invertible. So the kernel of the action, an ideal, is 0.

**Module maps.** A map f that commutes with every left multiplication is $`f(x) = f(x \cdot 1) = x f(1)`$: a right multiplication by $`e = f(1)`$. It must also commute with right multiplication by K, so $`e`$ commutes with K.

**The centraliser of K is K.** Take e commuting with K. The ring $`K[e]`$ is commutative and has no zero divisors, so its fractions form a field inside D containing K. K is maximal, so that field is K, and e is in K.

**Scalars.** For multilinear f, expanding each slot reduces f on sums of $`a_i \otimes c_i`$ to terms $`f(a_1, \dots, a_d) \otimes c_1 \cdots c_d = 0`$.

</details>

### Step 3: putting the pieces together

R is $`M_k(D)`$ and D has dimension $`m^2`$ over its centre Z. The centre of $`M_k(D)`$ is Z again. So R has dimension $`k^2 m^2 = n^2`$ over Z, with $`n = km`$.

Enlarge the scalars once more: $`R \otimes_Z K = M_k(M_m(K)) = M_n(K)`$. It obeys the identity, so Step 0 gives $`2n \le d`$. That is the bound $`\dim_{Z(R)} R \le (d/2)^2`$. R is simple and finite-dimensional over its centre, so it is a central simple algebra.

**The quaternions.** $`\mathbb{H}`$ is a division ring, so primitive with $`k = 1`$; from here on i, j, k are the quaternion units. Its centre is $`\mathbb{R}`$: commuting with i and j imposes rank 3 on 4 coordinates. A maximal subfield is $`\mathbb{C} = \mathbb{R} + \mathbb{R}i`$, and $`\mathbb{H} \otimes_{\mathbb{R}} \mathbb{C} \cong M_2(\mathbb{C})`$ by

```math
1 \mapsto I, \quad i \mapsto \begin{pmatrix} i & 0 \\ 0 & -i \end{pmatrix}, \quad j \mapsto \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}, \quad k \mapsto \begin{pmatrix} 0 & i \\ i & 0 \end{pmatrix}
```

This respects all 16 products of basis quaternions. So $`\mathbb{H}`$ obeys $`s_4`$: all 256 basis 4-tuples give 0, computed directly and through the matrices. It obeys no identity of degree 3, as $`M_2(\mathbb{C})`$ obeys none; for instance $`s_3(i, j, k) = -6`$. In fact $`\mathbb{H}`$ sits inside $`M_2(\mathbb{C})`$ and spans it over $`\mathbb{C}`$, so it has exactly the identities of $`M_2(\mathbb{C})`$, which over the infinite field $`\mathbb{R}`$ are those of $`M_2(\mathbb{R})`$. So d = 4, m = 2, and the dimension $`4 = (4/2)^2`$ meets the cap.

### Step 4: central polynomials, the M_2 case

For 2 by 2 matrices, a commutator $`c = [x, y]`$ has trace 0. The Cayley-Hamilton theorem ([Cayley-Hamilton and the minimal polynomial](../../03-Algebra/07-Eigenvalues%20and%20Symmetric%20Matrices/08-cayley-hamilton-and-minimal-polynomial.md)) then says $`c^2 - 0 \cdot c + \det(c) I = 0`$, so

```math
[x, y]^2 = -\det([x, y])\, I
```

On 200 random integer pairs the code finds a scalar every time, equal to minus the determinant, and nonzero 169 times. At $`(e_{12}, e_{21})`$ the value is I, so $`[x, y]^2`$ is central but not an identity.

### Step 5: Formanek's polynomial is central for every n

Put in a diagonal $`X = \mathrm{diag}(\xi_1, \dots, \xi_n)`$ and matrix units for the Y's. A word $`X^{k_1} e_{i_1 i_2} X^{k_2} e_{i_2 i_3} \cdots e_{i_n i_{n+1}} X^{k_{n+1}}`$ is $`\xi_{i_1}^{k_1} \cdots \xi_{i_{n+1}}^{k_{n+1}} e_{i_1 i_{n+1}}`$. Summing with G's coefficients gives

$`G(\xi_{i_1}, \dots, \xi_{i_{n+1}})\, e_{i_1 i_{n+1}}`$, and 0 when the units do not chain.

G vanishes unless $`i_2, \dots, i_n`$ differ from each other and from $`i_1`$ and $`i_{n+1}`$. That leaves one index for both ends, $`i_{n+1} = i_1`$: the units form a cycle, and G becomes $`\prod_{a<b} (\xi_a - \xi_b)^2`$, the **discriminant** of X. The n rotations each give the discriminant times one diagonal unit, adding to the discriminant times I.

The code checks both cases: $`X = \mathrm{diag}(1, 3)`$ gives $`4I`$, and $`\mathrm{diag}(1, 2, 4)`$ gives $`36I = (1 \cdot 3 \cdot 2)^2 I`$.

g is linear in each Y, so for diagonal X with different entries $`g(X; Y)`$ is scalar for every Y. Conjugating X and the Y's conjugates the value, and a scalar stays put, so the value is scalar whenever X has n different eigenvalues. "The value is scalar" is a set of polynomial equations in the entries, true on this dense set, so true for all X.

On random inputs 100 of 100 values are scalar for n = 2, and 20 of 20 for n = 3. It is not an identity: $`g(e_{11}; e_{12}, e_{21}) = I`$.

Razmyslov found another central polynomial for $`M_n`$ in the same years, of degree $`3n^2 - 1`$, through traces (McConnell and Robson, chapter 13).

### Step 6: Rowen's theorem, every nonzero ideal meets the centre

Let R be a prime PI ring. Rowen's theorem says each nonzero two-sided ideal I contains a nonzero central element. The proof, in outline (Rowen 1973):

1. For some size n, R obeys exactly the multilinear identities of the n by n matrices over a large field; Posner's theorem will show that n is the PI degree. This comes from comparing the polynomial ring $`R[t]`$, whose Jacobson radical is 0, with its primitive images, each a matrix ring by Kaplansky.
2. So Formanek's g, central on $`M_n`$, takes only central values on R, and it is not an identity of R.
3. A nonzero ideal I of a prime ring obeys no identity that R does not obey. So g is not zero on inputs from I, and its values there are nonzero central elements of I.

In $`M_2(\mathbb{Z})`$ the ideal $`6M_2(\mathbb{Z})`$ holds $`[6e_{12}, 6e_{21}]^2 = 1296\, I`$ and $`g(6e_{11}; 6e_{12}, 6e_{21}) = 1296\, I`$. Both are $`6^4 I`$, since each polynomial has degree 4.

### Step 7: Posner's theorem, invert the centre

Now prove Posner's theorem for a prime PI ring R.

1. **The centre is a domain.** If central a and b have $`ab = 0`$, then $`aRb = abR = 0`$, so a or b is 0, since R is prime.
2. **Central elements are safe to invert.** If central s is nonzero and $`sr = 0`$, then $`sRr = Rsr = 0`$, so r is 0. So $`S^{-1}R`$, the fractions $`r/s`$, is a ring containing R, and its centre is F.
3. **The fractions are simple.** A nonzero ideal J of $`S^{-1}R`$ meets R in a nonzero ideal. By Rowen it contains a nonzero central s, which is invertible, so J is everything.
4. **Kaplansky applies.** The fractions obey the multilinear identity, since denominators are central. A simple ring is primitive: R modulo a maximal left ideal is a simple module, faithful because its annihilator is a proper ideal. So $`S^{-1}R`$ is central simple of dimension $`n^2`$ over F.
5. **It is the whole ring of fractions.** A **regular** element c of R (not a zero divisor) stays regular in $`S^{-1}R`$. Multiplying by c is then an injective linear map of a finite-dimensional F-space, so it is onto, and c is invertible. So $`S^{-1}R`$ is the classical ring of fractions $`Q(R)`$, and R is a prime Goldie ring ([Ore localisation and Goldie's theorem](12-ore-localisation-and-goldies-theorem.md)).

**In $`M_2(\mathbb{Z})`$.** $`s`$ = `[[2, 1], [0, 3]]` has determinant 6 and adjugate `[[3, -1], [0, 2]]` $`= \mathrm{tr}(s) I - s`$, with $`s \cdot \mathrm{adj}(s) = 6I`$. So $`s^{-1} = \mathrm{adj}(s)/6`$, a central denominator.

**In the Lipschitz quaternions L**, with centre $`\mathbb{Z}`$: $`q = 1 + i + j + k`$ has $`q \bar q = \bar q q = 4`$, where $`\bar q = 1 - i - j - k`$, so $`q^{-1} = \bar q / 4`$. Here $`Q(L)`$ is the rational quaternions $`(-1, -1)_{\mathbb{Q}}`$, a division algebra ([Division rings](04-division-rings-wedderburn-and-frobenius.md)): Posner's algebra need not be matrices over a field.

**Generic matrices.** Let $`m \ge 2`$ matrices of size n, whose entries are independent commuting variables, generate a ring over $`\mathbb{Q}`$. This **ring of generic matrices** obeys exactly the identities of $`M_n(\mathbb{Q})`$ and is a domain of PI degree n. Its Posner fractions are the **generic division algebra**.

### Step 8: PI algebras with no nil ideals live in matrix rings over fields

Let R be an algebra over a field, obeying an identity of degree d, with no nonzero nil ideal.

1. The **prime radical**, the intersection of all prime ideals, is a nil ideal ([Nil and prime radicals](08-nil-and-prime-radicals.md)). So it is 0, and R embeds in the product of its prime quotients $`R/P`$.
2. Each $`R/P`$ is a prime PI ring. By Posner it embeds in a central simple algebra $`Q_P`$ of dimension $`n_P^2`$ over a field $`F_P`$, with $`n_P \le d/2`$.
3. Over an algebraic closure $`\bar F_P`$, every central simple algebra becomes a full matrix ring: $`Q_P \otimes \bar F_P \cong M_{n_P}(\bar F_P)`$ ([Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md)).

So R embeds in a product of matrix rings $`M_{n_P}(\bar F_P)`$ over fields, every size at most d/2. The Lipschitz quaternions are an instance: the map in Step 3 sends L into $`M_2(\mathbb{Q}(i))`$.

### Step 9: results stated with their sources

- **Artin-Procesi.** R is an **Azumaya algebra** of rank $`n^2`$ (a family of $`n \times n`$ matrix algebras over its centre) exactly when it obeys every identity of $`M_n`$ and no nonzero quotient obeys every identity of $`M_{n-1}`$ (McConnell and Robson, chapter 13).
- **Growth.** A finitely generated PI algebra has finite Gelfand-Kirillov dimension (Berele, 1982; [Gelfand-Kirillov dimension](13-gelfand-kirillov-dimension.md)).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| Commutator of $`e_{12}`$, $`e_{21}`$ | $`e_{11} - e_{22}`$ | `[[1, 0], [0, -1]]` |
| Its square | $`e_{11} + e_{22}`$ | $`I`$ |
| Formanek's G for n = 2 | $`(t_1 - t_2)(t_3 - t_2) = t_1t_3 - t_1t_2 - t_2t_3 + t_2^2`$ | 4 terms |
| As words | $`XY_1Y_2X - XY_1XY_2 - Y_1XY_2X + Y_1X^2Y_2`$ | degree 4 |
| $`g(e_{11}; e_{12}, e_{21})`$ | $`W = e_{11}`$, rotated $`W = e_{22}`$ | $`I`$ |
| $`g(\mathrm{diag}(1, 2, 4); e_{12}, e_{23}, e_{31})`$ | $`((1 - 2)(1 - 4)(2 - 4))^2`$ | $`36I`$ |
| Kaplansky's cap for $`s_4`$ | $`(4/2)^2`$ | 4 = $`\dim_{\mathbb{R}} \mathbb{H}`$ |
| Central element of $`6M_2(\mathbb{Z})`$ | $`6^4`$ | $`1296\,I`$ |
| Inverse of `[[2, 1], [0, 3]]` | adjugate `[[3, -1], [0, 2]]` over determinant | **$`\tfrac{1}{6}`$ `[[3, -1], [0, 2]]`** |

Every element of $`M_2(\mathbb{Q})`$ is an integer matrix over a central denominator, so $`M_2(\mathbb{Z})`$ has the 4-dimensional central simple algebra $`M_2(\mathbb{Q})`$ as its fractions, exactly as Posner says.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Drop "no nonzero nil ideals" from Step 8 | Grassmann algebra: $`[[x, y], z]`$ is 0 on all 4096 basis triples, yet $`e_2e_1 = -e_1e_2`$ and $`s_4(e_1, e_2, e_3, e_4) = 24\, e_1e_2e_3e_4`$ | a degree-3 identity would put E inside fields ($`n \le 3/2`$), so E would commute; its nil ideal blocks the embedding |
| Read the central polynomial $`[x, y]^2`$ as an identity | I at $`(e_{12}, e_{21})`$ | central values are not zero values |
| Measure the dimension over a subfield, not the centre | $`\mathbb{C}`$: 2 over $`\mathbb{R}`$, above the cap 1 | the cap is over $`Z(R)`$, here $`\mathbb{C}`$, where the dimension is 1 |
| Drop "prime" from Posner | $`\mathbb{Z} \times M_2(\mathbb{Z})`$: $`(1, 0)\cdot(0, I) = (0, 0)`$ | the centre is not a domain; $`\mathbb{Q} \times 0`$ is a proper nonzero ideal, so the fractions $`\mathbb{Q} \times M_2(\mathbb{Q})`$ are not simple |

---

## Code, from first principles, and it actually runs

The scripts use exact integers for matrices, quaternions and a Grassmann algebra on four letters, with random inputs from SplitMix64 (seed 2026). They take **three independent roads**: random evaluation against closed forms (the discriminant of Step 5, and $`-\det`$ for commutator squares); quaternions from their table against their complex 2 by 2 matrices; and the adjugate against Cayley-Hamilton.

### Python

```python
# Kaplansky's and Posner's theorems -- the check behind the card.  Standard library only.  Exact integers, SplitMix64 inputs.
# Roads: random inputs vs a matrix-unit formula, quaternions vs complex 2 by 2 matrices, adjugate vs Cayley-Hamilton.
import itertools, math
M64, state = (1 << 64) - 1, 2026
def rnd():                                   # SplitMix64, mapped to -2..2
    global state
    state = (state + 0x9E3779B97F4A7C15) & M64
    z = ((state ^ (state >> 30)) * 0xBF58476D1CE4E5B9) & M64
    z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & M64
    return (z ^ (z >> 31)) % 5 - 2
def mm(a, b): return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def ad(a, b): return [[x + y for x, y in zip(r, s)] for r, s in zip(a, b)]
def sc(c, a): return [[c * x for x in r] for r in a]
def eye(n): return [[int(i == j) for j in range(n)] for i in range(n)]
def E(n, i, j): return [[int((r, c) == (i - 1, j - 1)) for c in range(n)] for r in range(n)]
def rmat(n): return [[rnd() for _ in range(n)] for _ in range(n)]
def scal(a): return a[0][0] if a == sc(a[0][0], eye(len(a))) else None
def show(a): return "[" + ", ".join("[" + ", ".join(map(str, r)) + "]" for r in a) + "]"
def sign(p): return (-1) ** sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p)))
def s_k(xs, mul, add, neg):                  # standard polynomial: signed sum over orders
    tot = None
    for p in itertools.permutations(range(len(xs))):
        t = xs[p[0]]
        for i in p[1:]: t = mul(t, xs[i])
        t = t if sign(p) > 0 else neg(t)
        tot = t if tot is None else add(tot, t)
    return tot
def com(x, y): return ad(mm(x, y), sc(-1, mm(y, x)))
MAT = (mm, ad, lambda a: sc(-1, a))
print("1. The commutator square in M_2(Q)")
c = com(E(2, 1, 2), E(2, 2, 1))
print(f"[e12, e21] = {show(c)}, its square = {show(mm(c, c))}")
assert mm(c, c) == eye(2)
cs = [com(rmat(2), rmat(2)) for _ in range(200)]
vals = [scal(mm(q, q)) for q in cs]
assert vals == [q[1][0] * q[0][1] - q[0][0] * q[1][1] for q in cs]   # Cayley-Hamilton: -det
print(f"[x, y]^2 on 200 random pairs: {sum(v is not None for v in vals)} scalar, {sum(v != 0 for v in vals)} nonzero")
def G(n):                                    # Formanek's polynomial in t_1..t_(n+1)
    fac = [(0, i) for i in range(1, n)] + [(n, i) for i in range(1, n)]
    fac += [(i, j) for i in range(1, n) for j in range(i + 1, n)] * 2
    poly = {(0,) * (n + 1): 1}
    for a, b in fac:                         # multiply by (t_a - t_b)
        new = {}
        for e, cf in poly.items():
            for v, s in ((a, 1), (b, -1)):
                f = tuple(x + (k == v) for k, x in enumerate(e))
                new[f] = new.get(f, 0) + s * cf
        poly = {e: cf for e, cf in new.items() if cf}
    return poly
def g(X, Ys, poly):                          # sum over cyclic shifts of the Y's
    n = len(X); P, tot = [eye(n)], sc(0, eye(n))
    for _ in range(2 * n): P.append(mm(P[-1], X))
    for j in range(n):
        Y = Ys[j:] + Ys[:j]
        for e, cf in poly.items():
            m = P[e[0]]
            for y, k in zip(Y, e[1:]): m = mm(mm(m, y), P[k])
            tot = ad(tot, sc(cf, m))
    return tot
print("2. Formanek's central polynomial")
for n, trials, diag, cyc in ((2, 100, [1, 3], [(1, 2), (2, 1)]), (3, 20, [1, 2, 4], [(1, 2), (2, 3), (3, 1)])):
    poly = G(n); deg = sum(next(iter(poly))) + n
    vals = [scal(g(rmat(n), [rmat(n) for _ in range(n)], poly)) for _ in range(trials)]
    print(f"n = {n}: G has {len(poly)} terms, g has degree {deg}; {trials} random inputs: "
          f"{sum(v is not None for v in vals)} scalar, {sum(bool(v) for v in vals)} nonzero")
    X = [[diag[i] if i == j else 0 for j in range(n)] for i in range(n)]
    val = g(X, [E(n, i, j) for i, j in cyc], poly)
    disc = math.prod((diag[i] - diag[j]) ** 2 for i in range(n) for j in range(i + 1, n))
    print(f"  X = diag{tuple(diag)}, cycle of matrix units: g = {scal(val)} I, discriminant {disc}")
    assert deg == n * n and None not in vals and val == sc(disc, eye(n))
P2 = G(2)
print(f"g(e11, e12, e21) = {show(g(E(2, 1, 1), [E(2, 1, 2), E(2, 2, 1)], P2))}")
print("3. Kaplansky's bound")
def qm(a, b):                                # quaternion product, basis 1, i, j, k
    (a0, a1, a2, a3), (b0, b1, b2, b3) = a, b
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3, a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1, a0*b3 + a1*b2 - a2*b1 + a3*b0)
QA = (qm, lambda a, b: tuple(x + y for x, y in zip(a, b)), lambda a: tuple(-x for x in a))
B = [tuple(int(i == j) for j in range(4)) for i in range(4)]
def cx(z): return [[z[0], -z[1]], [z[1], z[0]]]          # a + bi as a real 2 by 2 block
def phi(q):                                  # 1, i, j, k -> I, diag(i, -i), [[0,1],[-1,0]], [[0,i],[i,0]]
    z = [[(q[0], q[1]), (q[2], q[3])], [(-q[2], q[3]), (q[0], -q[1])]]
    return [[cx(z[r // 2][s // 2])[r % 2][s % 2] for s in range(4)] for r in range(4)]
hom = sum(phi(qm(x, y)) == mm(phi(x), phi(y)) for x in B for y in B)
tuples = [(a, b, c, d) for a in B for b in B for c in B for d in B]
nz_h = sum(any(s_k(t, *QA)) for t in tuples)
nz_m = sum(any(any(r) for r in s_k([phi(x) for x in t], *MAT)) for t in tuples)
print(f"complex matrices respect {hom} of {len(B) ** 2} basis products; s_4 on all 256 basis 4-tuples: {nz_h} nonzero, on the matrices: {nz_m}")
print(f"s_3(i, j, k) = {s_k(B[1:], *QA)[0]}")
def crows(us, xs): return [[qm(u, x)[t] - qm(x, u)[t] for x in xs] for u in us for t in range(4)]   # commuting with each u
rows, rc = crows((B[1], B[2]), B), crows(B[:2], B[:2])                   # rc: C = R + Ri inside H
def rank(m):                                 # fraction-free elimination on integers
    m, r = [row[:] for row in m], 0
    for col in range(len(m[0])):
        if (p := next((i for i in range(r, len(m)) if m[i][col]), None)) is None: continue
        m[r], m[p] = m[p], m[r]
        for i in range(len(m)):
            if i != r and m[i][col]: m[i] = [m[r][col] * x - m[i][col] * y for x, y in zip(m[i], m[r])]
        r += 1
    return r
print(f"centre of H: commuting with i and j has rank {rank(rows)}, so the centre has dimension {4 - rank(rows)}; "
      f"H has dimension {len(B) // (4 - rank(rows))} over it, the cap (4/2)^2 = {(4 // 2) ** 2}")
assert hom == 16 and nz_h == 0 and nz_m == 0 and s_k(B[1:], *QA) == (-6, 0, 0, 0) and rank(rows) == 3
print("4. Posner's fractions")
c6 = com(sc(6, E(2, 1, 2)), sc(6, E(2, 2, 1)))
g6 = g(sc(6, E(2, 1, 1)), [sc(6, E(2, 1, 2)), sc(6, E(2, 2, 1))], P2)
print(f"in 6M_2(Z): [6e12, 6e21]^2 = {scal(mm(c6, c6))} I, g(6e11, 6e12, 6e21) = {scal(g6)} I")
s = [[2, 1], [0, 3]]; det, tr = s[0][0] * s[1][1] - s[0][1] * s[1][0], s[0][0] + s[1][1]
adj = [[s[1][1], -s[0][1]], [-s[1][0], s[0][0]]]
print(f"s = {show(s)}: det {det}, adjugate {show(adj)}, s * adj = {scal(mm(s, adj))} I")
assert adj == ad(sc(tr, eye(2)), sc(-1, s)) and mm(s, adj) == sc(det, eye(2)) == mm(adj, s)
q, qb = (1, 1, 1, 1), (1, -1, -1, -1)
print(f"q = 1+i+j+k: q * conj(q) = {qm(q, qb)[0]}, conj(q) * q = {qm(qb, q)[0]}, as matrices {scal(mm(phi(q), phi(qb)))} I")
assert qm(q, qb) == qm(qb, q) == (4, 0, 0, 0) and mm(phi(q), phi(qb)) == sc(4, eye(4))
print("5. What breaks")
def gm(a, b):                                # Grassmann algebra on e1..e4, basis = bitmasks
    out = {}
    for (x, u), (y, v) in ((p, r) for p in a.items() for r in b.items() if not p[0] & r[0]):
        sg = (-1) ** sum(1 for i in range(4) for j in range(i) if x >> i & 1 and y >> j & 1)
        out[x | y] = out.get(x | y, 0) + sg * u * v
    return {k: v for k, v in out.items() if v}
def gs(a): return " + ".join({1: "", -1: "-"}.get(v, f"{v} ") + "e" + "e".join(str(i + 1) for i in range(4) if k >> i & 1) for k, v in sorted(a.items()))
GA = (gm, lambda a, b: {k: v for k in a.keys() | b.keys() if (v := a.get(k, 0) + b.get(k, 0))},
      lambda a: {k: -v for k, v in a.items()})
e, gc = [{1 << i: 1} for i in range(4)], lambda x, y: GA[1](gm(x, y), GA[2](gm(y, x)))
nz = sum(bool(gc(gc({a: 1}, {b: 1}), {c: 1})) for a in range(16) for b in range(16) for c in range(16))
print(f"Grassmann: [[x, y], z] nonzero on {nz} of 4096 basis triples; e1e2 = {gs(gm(e[0], e[1]))}, "
      f"e2e1 = {gs(gm(e[1], e[0]))}; s_4(e1, e2, e3, e4) = {gs(s_k(e, *GA))}")
assert nz == 0 and gm(e[1], e[0]) == {3: -1} and s_k(e, *GA) == {15: 24}
print(f"[x, y]^2 read as an identity: at (e12, e21) it gives {show(mm(c, c))}, not 0")
dC = rank(B[:2]); print(f"C over R: commuting with 1 and i has rank {rank(rc)}, so [x, y] vanishes; dimension {dC} over R "
                         f"exceeds (2/2)^2 = {(2 // 2) ** 2}; over its centre C, {dC // (dC - rank(rc))}")
e1, eI = E(3, 1, 1), ad(eye(3), sc(-1, E(3, 1, 1)))    # Z x M_2(Z) as block matrices diag(a, A): (1, 0) and (0, I)
ZB = [e1] + [E(3, i, j) for i in (2, 3) for j in (2, 3)]   # also a basis of the fractions Q x M_2(Q)
cen, pr = sum(all(mm(u, w) == mm(w, u) for u in (e1, eI)) for w in ZB), mm(e1, eI)
ideal = sum(mm(w, e1) == sc(w[0][0], e1) == mm(e1, w) for w in ZB)   # products with Q x 0 stay in Q x 0
print(f"Z x M_2(Z): (1, 0) and (0, I) commute with {cen} of {len(ZB)} basis elements; their product = ({pr[0][0]}, "
      f"{show([r[1:] for r in pr[1:]])}), not a domain; Q x 0 absorbs {ideal} of {len(ZB)}, a proper ideal of the fractions")
assert rank(rc) == 0 and dC == 2 and cen == ideal == 5 and pr == sc(0, eye(3)) and eI != sc(eI[0][0], e1)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
1. The commutator square in M_2(Q)
[e12, e21] = [[1, 0], [0, -1]], its square = [[1, 0], [0, 1]]
[x, y]^2 on 200 random pairs: 200 scalar, 169 nonzero
2. Formanek's central polynomial
n = 2: G has 4 terms, g has degree 4; 100 random inputs: 100 scalar, 91 nonzero
  X = diag(1, 3), cycle of matrix units: g = 4 I, discriminant 4
n = 3: G has 31 terms, g has degree 9; 20 random inputs: 20 scalar, 19 nonzero
  X = diag(1, 2, 4), cycle of matrix units: g = 36 I, discriminant 36
g(e11, e12, e21) = [[1, 0], [0, 1]]
3. Kaplansky's bound
complex matrices respect 16 of 16 basis products; s_4 on all 256 basis 4-tuples: 0 nonzero, on the matrices: 0
s_3(i, j, k) = -6
centre of H: commuting with i and j has rank 3, so the centre has dimension 1; H has dimension 4 over it, the cap (4/2)^2 = 4
4. Posner's fractions
in 6M_2(Z): [6e12, 6e21]^2 = 1296 I, g(6e11, 6e12, 6e21) = 1296 I
s = [[2, 1], [0, 3]]: det 6, adjugate [[3, -1], [0, 2]], s * adj = 6 I
q = 1+i+j+k: q * conj(q) = 4, conj(q) * q = 4, as matrices 4 I
5. What breaks
Grassmann: [[x, y], z] nonzero on 0 of 4096 basis triples; e1e2 = e1e2, e2e1 = -e1e2; s_4(e1, e2, e3, e4) = 24 e1e2e3e4
[x, y]^2 read as an identity: at (e12, e21) it gives [[1, 0], [0, 1]], not 0
C over R: commuting with 1 and i has rank 0, so [x, y] vanishes; dimension 2 over R exceeds (2/2)^2 = 1; over its centre C, 1
Z x M_2(Z): (1, 0) and (0, I) commute with 5 of 5 basis elements; their product = (0, [[0, 0], [0, 0]]), not a domain; Q x 0 absorbs 5 of 5, a proper ideal of the fractions
ALL CHECKS PASS
```

### Rust

```rust
// Kaplansky's and Posner's theorems -- the check behind the card.  std only, no crates.  Exact integers, SplitMix64 inputs.
// Roads: random inputs vs a matrix-unit formula, quaternions vs complex 2 by 2 matrices, adjugate vs Cayley-Hamilton.
use std::collections::BTreeMap;
type M = Vec<Vec<i128>>; type Q = [i128; 4]; type Gr = BTreeMap<u32, i128>;
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> i128 {                // SplitMix64, mapped to -2..2
        self.0 = self.0.wrapping_add(0x9E3779B97F4A7C15); let mut z = (self.0 ^ (self.0 >> 30)).wrapping_mul(0xBF58476D1CE4E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D049BB133111EB);
        ((z ^ (z >> 31)) % 5) as i128 - 2
    }
    fn mat(&mut self, n: usize) -> M { (0..n).map(|_| (0..n).map(|_| self.next()).collect()).collect() }
}
fn mm(a: &M, b: &M) -> M { (0..a.len()).map(|i| (0..b[0].len()).map(|j| (0..b.len()).map(|k| a[i][k] * b[k][j]).sum()).collect()).collect() }
fn ad(a: &M, b: &M) -> M { a.iter().zip(b).map(|(r, s)| r.iter().zip(s).map(|(x, y)| x + y).collect()).collect() }
fn sc(c: i128, a: &M) -> M { a.iter().map(|r| r.iter().map(|x| c * x).collect()).collect() }
fn eye(n: usize) -> M { (0..n).map(|i| (0..n).map(|j| (i == j) as i128).collect()).collect() }
fn e(n: usize, i: usize, j: usize) -> M { (0..n).map(|r| (0..n).map(|c| (r + 1 == i && c + 1 == j) as i128).collect()).collect() }
fn scal(a: &M) -> Option<i128> { if *a == sc(a[0][0], &eye(a.len())) { Some(a[0][0]) } else { None } }
fn join<T: ToString>(v: &[T]) -> String { v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", ") }
fn show(a: &M) -> String { format!("[{}]", join(&a.iter().map(|r| format!("[{}]", join(r))).collect::<Vec<_>>())) }
fn com(x: &M, y: &M) -> M { ad(&mm(x, y), &sc(-1, &mm(y, x))) }
fn perms(k: usize) -> Vec<(Vec<usize>, i128)> {
    if k == 0 { return vec![(vec![], 1)]; }
    perms(k - 1).into_iter().flat_map(|(p, s)| (0..k).map(move |pos| {  // insert k-1 at pos
        let mut q = p.clone(); q.insert(pos, k - 1); (q, if (k - 1 - pos) % 2 == 0 { s } else { -s }) })).collect()
}
fn s_k<T: Clone>(xs: &[T], mul: &dyn Fn(&T, &T) -> T, add: &dyn Fn(&T, &T) -> T, neg: &dyn Fn(&T) -> T) -> T {
    let mut tot: Option<T> = None;
    for (p, s) in perms(xs.len()) {
        let t = p[1..].iter().fold(xs[p[0]].clone(), |t, &i| mul(&t, &xs[i]));
        let t = if s < 0 { neg(&t) } else { t };
        tot = Some(match tot { None => t, Some(u) => add(&u, &t) });
    }
    tot.unwrap()
}
fn smat(xs: &[M]) -> M { s_k(xs, &|a, b| mm(a, b), &|a, b| ad(a, b), &|a| sc(-1, a)) }
fn gpoly(n: usize) -> BTreeMap<Vec<usize>, i128> {  // Formanek's polynomial in t_1..t_(n+1)
    let mut fac: Vec<(usize, usize)> = (1..n).map(|i| (0, i)).chain((1..n).map(|i| (n, i))).collect();
    for _ in 0..2 { for i in 1..n { for j in i + 1..n { fac.push((i, j)); } } }
    let mut poly = BTreeMap::from([(vec![0; n + 1], 1i128)]);
    for (a, b) in fac {
        let mut new = BTreeMap::new();             // multiply by (t_a - t_b)
        for (ex, cf) in &poly { for (v, s) in [(a, 1), (b, -1)] { let mut f = ex.clone(); f[v] += 1; *new.entry(f).or_insert(0) += s * cf; } }
        poly = new.into_iter().filter(|(_, c)| *c != 0).collect();
    }
    poly
}
fn g(x: &M, ys: &[M], poly: &BTreeMap<Vec<usize>, i128>) -> M {
    let n = x.len(); let (mut p, mut tot) = (vec![eye(n)], sc(0, &eye(n)));
    for _ in 0..2 * n { let nx = mm(p.last().unwrap(), x); p.push(nx); }
    for j in 0..n {
        let y: Vec<M> = ys[j..].iter().chain(ys[..j].iter()).cloned().collect();
        for (ex, cf) in poly {
            let mut m = p[ex[0]].clone();
            for (yy, &k) in y.iter().zip(&ex[1..]) { m = mm(&mm(&m, yy), &p[k]); }
            tot = ad(&tot, &sc(*cf, &m));
        }
    }
    tot
}
fn qm(a: &Q, b: &Q) -> Q {
    [a[0]*b[0] - a[1]*b[1] - a[2]*b[2] - a[3]*b[3], a[0]*b[1] + a[1]*b[0] + a[2]*b[3] - a[3]*b[2],
     a[0]*b[2] - a[1]*b[3] + a[2]*b[0] + a[3]*b[1], a[0]*b[3] + a[1]*b[2] - a[2]*b[1] + a[3]*b[0]]
}
fn phi(q: &Q) -> M {                           // a + bi becomes the real block [[a, -b], [b, a]]
    let z = [[(q[0], q[1]), (q[2], q[3])], [(-q[2], q[3]), (q[0], -q[1])]];
    (0..4).map(|r| (0..4).map(|s| { let (a, b) = z[r / 2][s / 2]; [[a, -b], [b, a]][r % 2][s % 2] }).collect()).collect()
}
fn crows(us: &[Q], xs: &[Q]) -> M { us.iter().flat_map(|u| (0..4).map(move |t| xs.iter().map(|x| qm(u, x)[t] - qm(x, u)[t]).collect())).collect() }
fn rank(m0: &M) -> usize {                     // fraction-free elimination on integers
    let (mut m, mut r) = (m0.clone(), 0);
    for col in 0..m[0].len() {
        let Some(p) = (r..m.len()).find(|&i| m[i][col] != 0) else { continue };
        m.swap(r, p);
        for i in (0..m.len()).filter(|&i| i != r) {
            let (a, b) = (m[r][col], m[i][col]);
            m[i] = m[i].iter().zip(&m[r]).map(|(x, y)| a * x - b * y).collect();
        }
        r += 1;
    }
    r
}
fn gm(a: &Gr, b: &Gr) -> Gr {                  // Grassmann algebra on e1..e4, basis = bitmasks
    let mut out = Gr::new(); for (&x, &u) in a { for (&y, &v) in b.iter().filter(|(y, _)| *y & x == 0) {
        let n = (0..4).flat_map(|i| (0..i).map(move |j| (i, j))).filter(|&(i, j)| x >> i & 1 == 1 && y >> j & 1 == 1).count();
        *out.entry(x | y).or_insert(0) += if n % 2 == 0 { u * v } else { -u * v };
    } }
    out.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn gadd(a: &Gr, b: &Gr) -> Gr {
    let mut out = a.clone(); for (k, v) in b { *out.entry(*k).or_insert(0) += v; }
    out.into_iter().filter(|(_, v)| *v != 0).collect()
}
fn gneg(a: &Gr) -> Gr { a.iter().map(|(k, v)| (*k, -v)).collect() }
fn gs(a: &Gr) -> String {
    a.iter().map(|(k, v)| format!("{}e{}", match v { 1 => String::new(), -1 => "-".into(), _ => format!("{} ", v) },
        (0..4).filter(|i| k >> i & 1 == 1).map(|i| (i + 1).to_string()).collect::<Vec<_>>().join("e"))).collect::<Vec<_>>().join(" + ")
}
fn main() {
    let mut rng = Rng(2026); println!("1. The commutator square in M_2(Q)");
    let c = com(&e(2, 1, 2), &e(2, 2, 1)); println!("[e12, e21] = {}, its square = {}", show(&c), show(&mm(&c, &c)));
    assert!(mm(&c, &c) == eye(2));
    let cs: Vec<M> = (0..200).map(|_| { let x = rng.mat(2); let y = rng.mat(2); com(&x, &y) }).collect();
    let vals: Vec<Option<i128>> = cs.iter().map(|q| scal(&mm(q, q))).collect();
    assert!(vals.iter().zip(&cs).all(|(v, q)| *v == Some(q[1][0] * q[0][1] - q[0][0] * q[1][1])));
    println!("[x, y]^2 on 200 random pairs: {} scalar, {} nonzero", vals.iter().filter(|v| v.is_some()).count(),
        vals.iter().filter(|v| **v != Some(0)).count());
    println!("2. Formanek's central polynomial");
    for (n, trials, diag, cyc) in [(2usize, 100, vec![1i128, 3], vec![(1, 2), (2, 1)]), (3, 20, vec![1, 2, 4], vec![(1, 2), (2, 3), (3, 1)])] {
        let poly = gpoly(n); let deg = poly.keys().next().unwrap().iter().sum::<usize>() + n;
        let vals: Vec<Option<i128>> = (0..trials).map(|_| { let x = rng.mat(n);
            let ys: Vec<M> = (0..n).map(|_| rng.mat(n)).collect(); scal(&g(&x, &ys, &poly)) }).collect();
        println!("n = {}: G has {} terms, g has degree {}; {} random inputs: {} scalar, {} nonzero", n, poly.len(), deg, trials,
            vals.iter().filter(|v| v.is_some()).count(), vals.iter().filter(|v| matches!(v, Some(c) if *c != 0)).count());
        let x: M = (0..n).map(|i| (0..n).map(|j| if i == j { diag[i] } else { 0 }).collect()).collect();
        let val = g(&x, &cyc.iter().map(|&(i, j)| e(n, i, j)).collect::<Vec<M>>(), &poly);
        let disc: i128 = (0..n).flat_map(|i| (i + 1..n).map(move |j| (i, j))).map(|(i, j)| (diag[i] - diag[j]).pow(2)).product();
        println!("  X = diag({}), cycle of matrix units: g = {} I, discriminant {}", join(&diag), scal(&val).unwrap(), disc);
        assert!(deg == n * n && vals.iter().all(|v| v.is_some()) && val == sc(disc, &eye(n)));
    }
    let p2 = gpoly(2);
    println!("g(e11, e12, e21) = {}", show(&g(&e(2, 1, 1), &[e(2, 1, 2), e(2, 2, 1)], &p2)));
    println!("3. Kaplansky's bound");
    let bq: Vec<Q> = (0..4).map(|i| { let mut q = [0; 4]; q[i] = 1; q }).collect();
    let sq = |xs: &[Q]| s_k(xs, &|a, b| qm(a, b), &|a, b| [a[0] + b[0], a[1] + b[1], a[2] + b[2], a[3] + b[3]], &|a| a.map(|x| -x));
    let hom = bq.iter().map(|x| bq.iter().filter(|y| phi(&qm(x, y)) == mm(&phi(x), &phi(y))).count()).sum::<usize>();
    let (mut nz_h, mut nz_m) = (0, 0);
    for t in 0..256usize {
        let xs: Vec<Q> = (0..4).map(|p| bq[t >> (2 * (3 - p)) & 3]).collect();
        if sq(&xs).iter().any(|v| *v != 0) { nz_h += 1; }
        if smat(&xs.iter().map(phi).collect::<Vec<M>>()).iter().flatten().any(|v| *v != 0) { nz_m += 1; }
    }
    println!("complex matrices respect {} of {} basis products; s_4 on all 256 basis 4-tuples: {} nonzero, on the matrices: {}", hom, bq.len().pow(2), nz_h, nz_m);
    println!("s_3(i, j, k) = {}", sq(&bq[1..])[0]);
    let (rows, rc) = (crows(&bq[1..3], &bq), crows(&bq[..2], &bq[..2]));   // rc: C = R + Ri inside H
    println!("centre of H: commuting with i and j has rank {}, so the centre has dimension {}; H has dimension {} over it, the cap (4/2)^2 = {}",
        rank(&rows), 4 - rank(&rows), bq.len() / (4 - rank(&rows)), (4 / 2) * (4 / 2));
    assert!(hom == 16 && nz_h == 0 && nz_m == 0 && sq(&bq[1..]) == [-6, 0, 0, 0] && rank(&rows) == 3);
    println!("4. Posner's fractions");
    let c6 = com(&sc(6, &e(2, 1, 2)), &sc(6, &e(2, 2, 1))); let g6 = g(&sc(6, &e(2, 1, 1)), &[sc(6, &e(2, 1, 2)), sc(6, &e(2, 2, 1))], &p2);
    println!("in 6M_2(Z): [6e12, 6e21]^2 = {} I, g(6e11, 6e12, 6e21) = {} I", scal(&mm(&c6, &c6)).unwrap(), scal(&g6).unwrap());
    let s: M = vec![vec![2, 1], vec![0, 3]]; let (det, tr) = (s[0][0] * s[1][1] - s[0][1] * s[1][0], s[0][0] + s[1][1]);
    let adj: M = vec![vec![s[1][1], -s[0][1]], vec![-s[1][0], s[0][0]]];
    println!("s = {}: det {}, adjugate {}, s * adj = {} I", show(&s), det, show(&adj), scal(&mm(&s, &adj)).unwrap());
    assert!(adj == ad(&sc(tr, &eye(2)), &sc(-1, &s)) && mm(&s, &adj) == sc(det, &eye(2)) && mm(&adj, &s) == sc(det, &eye(2)));
    let (q, qb): (Q, Q) = ([1, 1, 1, 1], [1, -1, -1, -1]);
    println!("q = 1+i+j+k: q * conj(q) = {}, conj(q) * q = {}, as matrices {} I", qm(&q, &qb)[0], qm(&qb, &q)[0],
        scal(&mm(&phi(&q), &phi(&qb))).unwrap());
    assert!(qm(&q, &qb) == [4, 0, 0, 0] && qm(&qb, &q) == [4, 0, 0, 0] && mm(&phi(&q), &phi(&qb)) == sc(4, &eye(4)));
    println!("5. What breaks");
    let ge: Vec<Gr> = (0..4).map(|i| Gr::from([(1u32 << i, 1)])).collect();
    let gc = |x: &Gr, y: &Gr| gadd(&gm(x, y), &gneg(&gm(y, x)));
    let nz = (0..4096u32).filter(|t| !gc(&gc(&Gr::from([(t >> 8, 1)]), &Gr::from([(t >> 4 & 15, 1)])), &Gr::from([(t & 15, 1)])).is_empty()).count();
    let s4 = s_k(&ge, &|a, b| gm(a, b), &|a, b| gadd(a, b), &|a| gneg(a));
    println!("Grassmann: [[x, y], z] nonzero on {} of 4096 basis triples; e1e2 = {}, e2e1 = {}; s_4(e1, e2, e3, e4) = {}",
        nz, gs(&gm(&ge[0], &ge[1])), gs(&gm(&ge[1], &ge[0])), gs(&s4));
    assert!(nz == 0 && gm(&ge[1], &ge[0]) == Gr::from([(3, -1)]) && s4 == Gr::from([(15, 24)]));
    println!("[x, y]^2 read as an identity: at (e12, e21) it gives {}, not 0", show(&mm(&c, &c)));
    let dc = rank(&bq[..2].iter().map(|q| q.to_vec()).collect()); println!("C over R: commuting with 1 and i has rank {}, so [x, y] vanishes; dimension {} over R exceeds (2/2)^2 = {}; over its centre C, {}",
        rank(&rc), dc, (2 / 2) * (2 / 2), dc / (dc - rank(&rc)));
    let (e1, ei) = (e(3, 1, 1), ad(&eye(3), &sc(-1, &e(3, 1, 1))));  // Z x M_2(Z) as block matrices diag(a, A): (1, 0) and (0, I)
    let zb: Vec<M> = std::iter::once(e1.clone()).chain((2..4).flat_map(|i| (2..4).map(move |j| e(3, i, j)))).collect();
    let (cen, pr) = (zb.iter().filter(|w| [&e1, &ei].iter().all(|u| mm(u, w) == mm(w, u))).count(), mm(&e1, &ei));
    let ideal = zb.iter().filter(|w| mm(w, &e1) == sc(w[0][0], &e1) && mm(&e1, w) == sc(w[0][0], &e1)).count();  // stays in Q x 0
    println!("Z x M_2(Z): (1, 0) and (0, I) commute with {} of {} basis elements; their product = ({}, {}), not a domain; Q x 0 absorbs {} of {}, a proper ideal of the fractions",
        cen, zb.len(), pr[0][0], show(&pr[1..].iter().map(|r| r[1..].to_vec()).collect()), ideal, zb.len());
    assert!(rank(&rc) == 0 && dc == 2 && cen == 5 && ideal == 5 && pr == sc(0, &eye(3)) && ei != sc(ei[0][0], &e1));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
1. The commutator square in M_2(Q)
[e12, e21] = [[1, 0], [0, -1]], its square = [[1, 0], [0, 1]]
[x, y]^2 on 200 random pairs: 200 scalar, 169 nonzero
2. Formanek's central polynomial
n = 2: G has 4 terms, g has degree 4; 100 random inputs: 100 scalar, 91 nonzero
  X = diag(1, 3), cycle of matrix units: g = 4 I, discriminant 4
n = 3: G has 31 terms, g has degree 9; 20 random inputs: 20 scalar, 19 nonzero
  X = diag(1, 2, 4), cycle of matrix units: g = 36 I, discriminant 36
g(e11, e12, e21) = [[1, 0], [0, 1]]
3. Kaplansky's bound
complex matrices respect 16 of 16 basis products; s_4 on all 256 basis 4-tuples: 0 nonzero, on the matrices: 0
s_3(i, j, k) = -6
centre of H: commuting with i and j has rank 3, so the centre has dimension 1; H has dimension 4 over it, the cap (4/2)^2 = 4
4. Posner's fractions
in 6M_2(Z): [6e12, 6e21]^2 = 1296 I, g(6e11, 6e12, 6e21) = 1296 I
s = [[2, 1], [0, 3]]: det 6, adjugate [[3, -1], [0, 2]], s * adj = 6 I
q = 1+i+j+k: q * conj(q) = 4, conj(q) * q = 4, as matrices 4 I
5. What breaks
Grassmann: [[x, y], z] nonzero on 0 of 4096 basis triples; e1e2 = e1e2, e2e1 = -e1e2; s_4(e1, e2, e3, e4) = 24 e1e2e3e4
[x, y]^2 read as an identity: at (e12, e21) it gives [[1, 0], [0, 1]], not 0
C over R: commuting with 1 and i has rank 0, so [x, y] vanishes; dimension 2 over R exceeds (2/2)^2 = 1; over its centre C, 1
Z x M_2(Z): (1, 0) and (0, I) commute with 5 of 5 basis elements; their product = (0, [[0, 0], [0, 0]]), not a domain; Q x 0 absorbs 5 of 5, a proper ideal of the fractions
ALL CHECKS PASS
```

> [!TIP]
> **Try changing**
> - Guess first: what does g give for $`X = \mathrm{diag}(1, 2, 3)`$ and the 3-cycle? Change `[1, 2, 4]` to `[1, 2, 3]`. Answer: $`4I`$, since $`((1 - 2)(1 - 3)(2 - 3))^2 = 4`$.
> - Guess first: what if two eigenvalues are equal? Use `[1, 1, 4]`. Answer: $`0I`$. The discriminant is 0, which is why the proof needs different eigenvalues and then a density argument.
> - Guess first: which central element sits in $`2M_2(\mathbb{Z})`$? Change every `sc(6, ` to `sc(2, `. Answer: $`16I = 2^4 I`$ from both polynomials.
> - Guess first: does a new seed break centrality? Change 2026 to 7. Answer: still 200 of 200, 100 of 100 and 20 of 20 scalar; only the nonzero counts move, to 171, 86 and 20.

---

## The usual mistake

> [!warning]
> **Applying Kaplansky's bound to a ring that is not primitive.** The bound needs a faithful simple module, because density is what finds the matrix ring inside. $`M_2(\mathbb{Z})`$ obeys $`s_4`$ but is not simple: $`6M_2(\mathbb{Z})`$ is a proper ideal. It reaches a central simple algebra only after inverting its centre, which is Posner's theorem, not Kaplansky's.
>
> Smaller traps:
> - **Calling a central polynomial an identity.** $`[x, y]^2`$ gives I at $`(e_{12}, e_{21})`$, not 0.
> - **Counting dimension over the wrong field.** $`\mathbb{C}`$ has dimension 2 over $`\mathbb{R}`$, but 1 over its centre, which is what the cap measures.
> - **Inverting every regular element one by one.** In a prime PI ring, central denominators already reach every fraction: $`s^{-1} = \mathrm{adj}(s)/6`$ for s = `[[2, 1], [0, 3]]`.

---

## Where you meet it in real life

- **Quantum algebras.** [The quantum plane](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/10-quantum-plane-and-q-binomial-coefficients.md), $`yx = qxy`$, is PI when q is a root of unity, and its PI degree caps the dimension of every irreducible representation.
- **Differential operators in characteristic p.** There the Weyl algebra is Azumaya of rank $`p^2`$ over its centre, and its fractions form a division algebra of dimension $`p^2`$.
- **Division algebras.** Amitsur used the generic division algebra of Step 7 to build division algebras that are not crossed products, an answer to a question about the Brauer group.
- **Invariants of matrices.** Functions of several matrices unchanged by simultaneous conjugation are built from traces, and central polynomials realise traces inside the ring.

> **Say it back**
> A polynomial identity of degree d rules out the staircase of matrix units in any matrix ring bigger than d/2. Density finds such a matrix ring inside any primitive ring that is too big, so a primitive PI ring is central simple of dimension at most $`(d/2)^2`$ over its centre. Central polynomials, such as $`[x, y]^2`$ for 2 by 2 matrices and Formanek's g for n by n, take nonzero central values in every nonzero ideal of a prime PI ring. Inverting those central values makes the ring simple, and Kaplansky then makes it central simple: $`M_2(\mathbb{Z})`$ becomes $`M_2(\mathbb{Q})`$. Gluing the prime pieces puts every PI algebra without nil ideals inside a product of matrix rings over fields.

---

## What this builds on

- [Rings with a polynomial identity](14-polynomial-identity-rings-and-amitsur-levitzki.md): identities, multilinearisation, $`s_k`$ and the staircase bound of Step 0.
- [Two-sided ideals and simple rings](02-two-sided-ideals-simple-rings-and-primitive-ideals.md): primitive and prime rings, and the density theorem of Steps 1 and 2.
- [Central simple algebras and the Brauer group](06-central-simple-algebras-and-the-brauer-group.md): central simple algebras and splitting, the targets of both theorems.
- [Ore localisation and Goldie's theorem](12-ore-localisation-and-goldies-theorem.md): rings of fractions, which Posner builds from central denominators.
- [Division rings](04-division-rings-wedderburn-and-frobenius.md): the quaternions, Kaplansky's D in the main example.
- [The Jacobson radical](07-jacobson-radical.md): a ring with zero radical is built from primitive rings, as in Rowen's step 1.
- [Nil and prime radicals](08-nil-and-prime-radicals.md): the prime radical is nil, used in Step 8.
- [Gelfand-Kirillov dimension](13-gelfand-kirillov-dimension.md): the growth that Berele's theorem bounds.

## Where this goes next

- [The Weyl algebra](../13-Ring%20Constructions/02-weyl-algebras-and-differential-operators.md): differential operators on a line; not PI in characteristic 0, but Azumaya over its centre in characteristic p.
- [The quantum group U_q(sl_2)](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/11-quantum-group-uq-sl2.md): at a root of unity it is finite over its centre, and the PI degree bounds its irreducible representations.

The question this card leaves open: which central simple algebras arise as Posner fractions of rings with good extra structure, and when is the generic division algebra a crossed product?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Kaplansky, Irving. "Rings with a polynomial identity." *Bulletin of the American Mathematical Society* 54 (1948): 575–580. [doi:10.1090/S0002-9904-1948-09049-8](https://doi.org/10.1090/S0002-9904-1948-09049-8). Kaplansky's theorem.
- Posner, Edward C. "Prime rings satisfying a polynomial identity." *Proceedings of the American Mathematical Society* 11 (1960): 180–183. [doi:10.1090/S0002-9939-1960-0111765-5](https://doi.org/10.1090/S0002-9939-1960-0111765-5). Posner's theorem.
- Formanek, Edward. "Central polynomials for matrix rings." *Journal of Algebra* 23 (1972): 129–132. [doi:10.1016/0021-8693(72)90050-6](https://doi.org/10.1016/0021-8693(72)90050-6). The central polynomial of Step 5.
- Rowen, Louis H. "Some results on the center of a ring with polynomial identity." *Bulletin of the American Mathematical Society* 79 (1973): 219–224. [doi:10.1090/S0002-9904-1973-13162-3](https://doi.org/10.1090/S0002-9904-1973-13162-3). Rowen's theorem and the short proof of Posner's theorem.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30, American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 13, "Polynomial identity rings": textbook proofs, central polynomials, Azumaya algebras and the Artin-Procesi theorem.
