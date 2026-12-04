# Product-free sets and quasirandom groups: the cyclic group of order n has a sum-free set of about n/3 members, but in PSL(2, p) every product-free set is a vanishing fraction of the group

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Product-free sets and quasirandom groups

---

## General Overview

Take the nine residues of Z mod 9 and keep the middle three: 3, 4 and 5. Add any two of them, repeats allowed: 3 + 3 = 6, 3 + 4 = 7, 3 + 5 = 8, 4 + 4 = 8, 4 + 5 = 0 and 5 + 5 = 1. No sum lands back in the set. A set with this property is **sum-free**: no a + b = c with a, b and c all inside it.

An exhaustive search over every subset of Z mod 9 finds nothing bigger: 3 of 9, a third of the group. In the same way, every cyclic group (a clock of n hours) has a sum-free set of about a third of its size.

Now change the group. In a group whose operation is a product, the same idea is a **product-free** set: no ab = c inside it. The group PSL(2, 101) is built from 2 by 2 matrices of residues mod 101 and has 515,100 elements. Here no product-free set can hold even 139,820 of them, 27.1 percent. As the prime p grows, the largest possible share in PSL(2, p) falls toward zero.

The reason is one number per group, m: the smallest size of matrices that copy the group's multiplication, not trivially and not splitting into smaller blocks. In a cyclic group m = 1. In PSL(2, 101) it is at least 50. A large m forces products to spread evenly over the group, so a set cannot avoid its own products. Such a group is called **quasirandom**.

**A cyclic group always has a sum-free set of about a third of its members, but a group with no small nontrivial representations has none bigger than n/m^(1/3), so PSL(2, p) has no product-free set of positive share as p grows.**

**What kind of fact this is:** three theorems, all proved on this card in Why it works: Erdős's bound for sets of integers (1965), Gowers's bound for groups (2008), and Frobenius's lower bound for m in PSL(2, p). The exact value m = 51 for PSL(2, 101) is quoted from Davidoff, Sarnak and Valette, and Kedlaya's larger product-free sets are stated, with his 2009 survey as the source.

### The picture: the largest share a sum-free or product-free set can take

```
Z mod 9, best set found          |█████████████                  33.3%
PSL(2,7), Gowers's cap           |████████████████████████████   69.3%
PSL(2,101), Gowers's cap         |███████████                    27.1%
PSL(2,1009), Gowers's cap        |█████                          12.6%
PSL(2,10007), Gowers's cap       |██                              5.8%
```

The first bar is a real set. The others are upper limits that no product-free set can reach. For small p the cap is weaker than a third. By p = 101 it is stronger, and it keeps falling like the cube root of 2/p.

---

## The formula

Notation first, in words.

- A **group** G has n elements, its **order**. In Z mod n the operation is addition; in other groups it is a product.
- A **representation** of G gives every element g an invertible matrix ρ(g), with products matching: ρ(gh) = ρ(g)ρ(h) ([Representations](../../03-Algebra/12-Group%20Representations/01-representations-and-maschkes-theorem.md)). Its **dimension** d is the matrix size. It is **irreducible** when no smaller set of directions is kept by every matrix.
- The **trivial** representation sends every element to the 1 by 1 matrix 1. The number m is the smallest dimension of a nontrivial irreducible representation. A group is **quasirandom** when m is large.
- For three sets A, B and C inside G, the number N counts pairs (a, b) with a in A, b in B and ab in C. This N, and the M and λ of Step 4, are local names here, not the wing's zero count, Mertens' function or Liouville's function.

Gowers's count says that N is close to what random sets would give:

```math
N \ge \frac{\lvert A\rvert\,\lvert B\rvert\,\lvert C\rvert}{n} - \sqrt{\frac{n\,\lvert A\rvert\,\lvert B\rvert\,\lvert C\rvert}{m}} \qquad\Longrightarrow\qquad \text{a product-free } A \text{ has } \lvert A\rvert < \frac{n}{m^{1/3}}
```

**Read it aloud:** the products of A with B land in C at least as often as chance predicts, minus an error that shrinks as m grows; so a set whose products never land in itself has fewer than n divided by the cube root of m members.

For PSL(2, 101): n = 515,100 and m is at least 50, so a product-free set has fewer than 515,100 / 50^(1/3), about 139,820 elements.

Erdős's count gives the opposite answer for sets of integers. Pick a prime p = 3k + 2 larger than the absolute value of every member of a set S of nonzero integers, so that p divides none of them. Let I be the middle block k + 1, …, 2k + 1 of residues mod p. Then:

```math
\frac{1}{p-1}\sum_{x=1}^{p-1} \#\{\,s \text{ in } S : xs \bmod p \text{ lies in } I\,\} = \frac{k+1}{3k+1}\,\lvert S\rvert > \frac{\lvert S\rvert}{3}
```

**Read it aloud:** multiply every member of S by a random multiplier x mod p; on average more than a third of them land in the middle block, so some multiplier does at least that well.

For the ten Fibonacci numbers 1, 2, 3, 5, 8, 13, 21, 34, 55, 89 with p = 101: k = 33, the block is 34 to 67, and the average is 34/100 × 10 = 3.4 members.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`n`$; $`g`$, $`h`$, $`x`$, $`y`$, $`z`$; $`H`$ | a finite group and its order (element count); its elements ($`g`$ is also a function on $`G`$ in Steps 3 and 4); a subgroup | PSL(2, 101), 515,100; $`H`$ the upper-triangular matrices | a bigger cap in elements |
| $`A`$, $`B`$, $`C`$; $`a`$, $`b`$, $`c`$ | subsets of $`G`$, product-free meaning $`A = B = C`$ with no $`ab = c`$; their members | a coset of 5,050 | more products to avoid |
| $`N`$ | pairs $`(a, b)`$ in $`A \times B`$ with $`ab`$ in $`C`$ | 0 for a product-free set | — |
| $`\rho`$, $`d`$ | a representation and its dimension (matrix size) | 3, 3, 4, 5 for $`A_5`$ | — |
| $`m`$ | smallest dimension of a nontrivial irreducible representation | at least 50 (exactly 51) | a smaller cap: products spread more evenly |
| $`p`$ | a prime: the residues behind PSL(2, p), or Erdős's modulus | 101 in both | PSL cap share falls like $`p^{-1/3}`$ |
| $`S`$, $`s`$; $`x`$ | Erdős's set of nonzero integers and a member of it; in Step 2, a multiplier mod $`p`$ | ten Fibonacci numbers; $`x = 12`$ | — |
| $`k`$, $`I`$ | $`p = 3k + 2`$; the middle block $`k+1, \dots, 2k+1`$ | 33; 34 to 67 | block share nears a third |
| $`1_A`$, $`f`$, $`\alpha`$ | 1 on $`A`$ and 0 off it; $`f = 1_A - \alpha`$, with the share $`\alpha = \lvert A\rvert/n`$ | $`\alpha = 21/168`$ in PSL(2, 7) | — |
| $`M`$, $`M^{T}`$, $`\lambda`$ | the operator "convolve with $`f`$", its transpose, and the largest eigenvalue of $`M^{T}M`$ | top/trace 0.1429 in PSL(2, 7) | bigger error term |
| $`R_h`$, $`E`$ | shifting a function on the right by $`h`$; one eigenspace of $`M^{T}M`$ | — | — |
| $`u`$, $`t_a`$, $`\zeta`$ | the matrix `[[1, 1], [0, 1]]`, the diagonal matrix with $`a`$ and $`a^{-1}`$, an eigenvalue of $`\rho(u)`$ | mod 101 | — |

### When it holds

- **Every nontrivial irreducible piece is big.** In an abelian group m = 1, and the cap on Z mod 9 is 9, the whole group: no information.
- **The prime divides no member of S.** A member divisible by p sits at residue 0 for every multiplier and never lands in the block.
- **The prime has the form 3k + 2.** With p = 97 = 3 × 32 + 1 the average is 320/96 = 3.3333, exactly a third.
- **The definition includes a = b.** The closed middle third 3, 4, 5, 6 of Z mod 9 fails on 3 + 3 = 6.

---

## Why it works

### Step 0: two ways for a set to avoid its own sums, and why one fails

In Z mod n, a set can sit in a "window" that addition pushes out of: the middle third adds into the outer thirds. Erdős moved any set of integers into such a window by a random multiplier.

In PSL(2, p) no window exists. Gowers counts products with linear algebra. An operator measures how far products stray from evenly spread. Its large eigenvalues must each repeat at least m times, and their total is fixed, so each one is small.

### Step 1: the middle third is sum-free

In Z mod n take the residues x with n/3 ≤ x < 2n/3. Two of them add to at least 2n/3 and less than 4n/3. After wrapping at n, the sum lies in [2n/3, n) or [0, n/3): outside the middle. For n = 9 that is the list 3, 4, 5 and the six sums in the overview.

The middle third is not always the best set. For even n the odd residues are sum-free, since odd plus odd is even: 5 in Z mod 10 against the middle third's 3. For n = 9 the exhaustive search confirms 3 is best.

### Step 2: Erdős's random multiplier

Mod p = 3k + 2, the middle block I = k + 1, …, 2k + 1 is sum-free by Step 1. It holds k + 1 of the p − 1 nonzero residues, a share (k + 1)/(3k + 1), just above a third.

Fix a member s of S. As x runs over 1 to p − 1, the product xs mod p runs over every nonzero residue once, because p does not divide s. So s lands in I for exactly k + 1 multipliers.

Add over all members of S: the total count is (k + 1)|S|, and the average over p − 1 multipliers is (k + 1)|S|/(3k + 1). Some x does at least this well ([The probabilistic method](../../09-Probability%20and%20statistics/14-Random%20Graphs%20and%20the%20Probabilistic%20Method/03-probabilistic-method.md)).

Keep the members s whose xs lands in I. They are sum-free as integers: if a + b = c among them, then xa + xb = xc mod p, a sum inside I. So every set of nonzero integers has a sum-free subset of more than a third of its size.

### Step 3: count products by convolution

Write $`1_A`$ for the function that is 1 on A and 0 elsewhere, and $`\alpha = \lvert A\rvert/n`$ for the share of A. **Convolution** combines two functions on G:

```math
(f * g)(x) = \sum_{y \text{ in } G} f(y)\, g(y^{-1}x)
```

Then $`(1_A * 1_B)(c)`$ counts the pairs with ab = c, and N adds that up over c in C.

Split $`1_A = \alpha + f`$. The constant part spreads evenly: it gives $`\alpha \lvert B\rvert`$ at every c, so it contributes exactly $`\lvert A\rvert\lvert B\rvert\lvert C\rvert/n`$. The rest, $`f`$, has average zero. Its contribution is the error term:

```math
N = \frac{\lvert A\rvert\,\lvert B\rvert\,\lvert C\rvert}{n} + \sum_{c \text{ in } C} (f * 1_B)(c)
```

**Read it aloud:** the number of hits is the evenly spread count plus a correction that depends only on how $`f`$ convolves.

The same split into an even part and an error drives [Roth's theorem](../08-Additive%20Combinatorics%20and%20Probabilistic%20Number%20Theory/11-roths-theorem-on-three-term-progressions.md) on three-term progressions in Z mod N; there the error is bounded with Fourier coefficients instead of representation dimensions.

### Step 4: big pieces force repeated eigenvalues

Let M be the operator $`g \mapsto f * g`$ on functions on G. By the Cauchy-Schwarz inequality, the error is at most $`\sqrt{\lambda}\,\sqrt{\lvert B\rvert}\,\sqrt{\lvert C\rvert}`$, where λ is the largest eigenvalue of $`M^{T}M`$. Two facts bound λ.

- **The total is fixed.** The trace of $`M^{T}M`$ (the sum of its eigenvalues) is the sum of the squares of M's matrix entries. Each row holds every value of f once, so the trace is $`n \sum f^2 = n\lvert A\rvert(1-\alpha)`$.
- **Each nonzero eigenvalue repeats at least m times.** Shifting functions on the right, $`g(x) \mapsto g(xh)`$, commutes with M and with $`M^{T}`$. So each eigenspace of $`M^{T}M`$ is a representation of G. It holds no constant function, because f has average zero and M sends constants to 0. Its irreducible pieces are therefore all nontrivial, of dimension at least m.

Together: $`m\lambda \le n\lvert A\rvert(1-\alpha)`$. This is the one step where the group's structure enters.

<details>
<summary>Detailed proof: the eigenvalue bound and Gowers's cap</summary>

Write M as a matrix with entry $`f(xz^{-1})`$ in row x, column z. Then $`(Mg)(x) = \sum_z f(xz^{-1})\,g(z)`$, which is $`(f*g)(x)`$ after the change $`y = xz^{-1}`$.

For a fixed h let $`R_h g(x) = g(xh)`$. Then $`(M R_h g)(x) = \sum_y f(y)\,g(y^{-1}xh) = (R_h Mg)(x)`$. Each $`R_h`$ permutes coordinates, so its transpose is $`R_{h^{-1}}`$, and $`M^{T}`$ commutes with every $`R_h`$ too. So $`M^{T}M`$ commutes with every $`R_h`$, and each of its eigenspaces $`E`$ is carried into itself by every $`R_h`$: it is a representation of G.

A function fixed by every $`R_h`$ is constant. The constant 1 satisfies $`M1 = \sum_y f(y) = 0`$, so it lies in the eigenspace of 0. For λ > 0, then, $`E`$ contains no copy of the trivial representation. By Maschke's theorem it splits into irreducible pieces, each nontrivial, each of dimension at least m. So λ appears at least m times among the eigenvalues.

All eigenvalues of $`M^{T}M`$ are at least 0, and they add to its trace:

$`\displaystyle m\lambda \le \mathrm{tr}(M^{T}M) = \sum_{x,z} f(xz^{-1})^2 = n\sum_y f(y)^2 = n\,\lvert A\rvert\,(1-\alpha)`$

The error term in Step 3 is $`\langle M 1_B, 1_C\rangle`$. Cauchy-Schwarz and $`\lVert Mg\rVert^2 \le \lambda \lVert g\rVert^2`$ give

$`\displaystyle \Bigl\lvert N - \frac{\lvert A\rvert\lvert B\rvert\lvert C\rvert}{n}\Bigr\rvert \le \sqrt{\lambda}\,\sqrt{\lvert B\rvert\,\lvert C\rvert} \le \sqrt{\frac{n\,\lvert A\rvert\,\lvert B\rvert\,\lvert C\rvert\,(1-\alpha)}{m}}`$

Now let A be product-free and set A = B = C, so N = 0. Then $`\lvert A\rvert^3/n \le \sqrt{n\lvert A\rvert^3(1-\alpha)/m}`$. Square and rearrange: $`\lvert A\rvert^3 \le n^3(1-\alpha)/m < n^3/m`$ for any nonempty A. Taking cube roots gives the cap.

</details>

### Step 5: Gowers's cap

Put N = 0 for a product-free A, with A = B = C. The evenly spread count $`\lvert A\rvert^3/n`$ must be cancelled by the error term. Step 4 says the error is at most $`\sqrt{n\lvert A\rvert^3/m}`$. That is possible only if $`\lvert A\rvert^3 < n^3/m`$, that is $`\lvert A\rvert < n/m^{1/3}`$.

### Step 6: why PSL(2, p) has m at least (p − 1)/2

SL(2, p) is the group of 2 by 2 matrices with determinant 1 and entries mod p. PSL(2, p) treats a matrix and its negative as one element, and has p(p² − 1)/2 elements. For p ≥ 5 it is simple: its only normal subgroups are itself and the identity ([Finite simple groups in outline](06-finite-simple-groups-in-outline.md)). This argument is due to Frobenius.

- Take a nontrivial irreducible ρ. Simplicity means only the identity element maps to the identity matrix. So for $`u`$ = `[[1, 1], [0, 1]]`, the matrix $`\rho(u)`$ is not the identity matrix.
- Since $`u^p`$ is the identity, $`\rho(u)`$ has an eigenvalue $`\zeta \ne 1`$ with $`\zeta^p = 1`$.
- The diagonal matrix $`t_a`$ with entries a and $`a^{-1}`$ satisfies $`t_a u t_a^{-1} = u^{a^2}`$. So $`\rho(u)^{a^2}`$ is a change of basis of $`\rho(u)`$, with the same eigenvalues. So $`\zeta^{a^2}`$ is an eigenvalue of $`\rho(u)`$ for every a.
- The squares $`a^2`$ mod p take (p − 1)/2 different values, and they give different powers of ζ. So ρ has at least (p − 1)/2 eigenvalues, and dimension at least (p − 1)/2.

For p = 101 the run checks $`t_a u t_a^{-1} = u^{a^2}`$ for all 100 values of a and finds 50 distinct squares. The true m is 51 when p leaves remainder 1 on division by 4, as 101 does. For $`A_5`$ = PSL(2, 5), the bound gives 2, but the true m is 3.

### Step 7: the abelian case, and the house example

In an abelian group every irreducible representation has dimension 1: these are the characters of [Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md). So m = 1 and Step 4 lets one eigenvalue carry about a third of the trace. In Z mod 9, for the middle third, the top eigenvalue is 0.3562 of the trace, by power iteration and by the Fourier formula alike.

The house example shows the same split.

- **S4, order 24, solvable.** It has the sign representation, of dimension 1, so m = 1. Its 12 odd permutations are product-free, since odd times odd is even: half the group.
- **$`A_5`$, order 60, simple.** It has 5 conjugacy classes, and its dimensions squared must add to 60 ([Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md)). Being simple and nonabelian, it has only one piece of dimension 1, the trivial one. The only list of four other dimensions, each 2 or more, whose squares add to 59 is 3, 3, 4, 5. So m = 3, and Gowers caps a product-free set at 41.6 of 60.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| Z mod 9 middle third | residues x with 3 ≤ x < 6 | 3, 4, 5 |
| its six sums | 6, 7, 8, 8, 0, 1 | none in the set |
| Erdős's block mod 101 | k = 33, so 34 to 67 | 34 residues of 100 |
| average for 10 Fibonacci numbers | 340 hits / 100 multipliers | 3.4 > 10/3 |
| best multiplier | x = 12 keeps 3, 5, 13, 21, 55, 89 | 6 members, sum-free |
| exhaustive search | every subset of the ten | 7: 1, 3, 5, 13, 21, 55, 89 |
| order of PSL(2, 101) | 101 × (101² − 1)/2 | 515,100 |
| Frobenius's m | (101 − 1)/2 | at least 50 |
| Gowers's cap | 515,100 / 50^(1/3) | **139,820 (27.1%)** |
| a product-free coset | 515,100 / 102 | 5,050 (0.98%) |

A product-free set in PSL(2, 101) holds fewer than 139,820 elements, 27.1 percent. With the exact m = 51 the cap falls to 138,900.

The coset row is a lower limit. For any subgroup H and any g outside it, the coset gH is product-free: if $`g h_1 g h_2 = g h_3`$, then $`h_1 g h_2 = h_3`$, so g = $`h_1^{-1} h_3 h_2^{-1}`$ lies in H. The upper-triangular matrices form a subgroup H of index p + 1, so the true maximum for p = 101 lies between 5,050 and 139,820. This card proves both ends and does not locate the truth between them. Larger sets than a coset are known, stated here with a source and not proved: Kedlaya (1997) showed that a group acting transitively on p + 1 points, as PSL(2, p) does on the cosets of H, has a product-free set of at least a constant times $`n/\sqrt{p+1}`$ members. For PSL(2, p) that grows like $`n^{5/6}`$, while Gowers's cap grows like $`n^{8/9}`$.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Close the middle third: 3, 4, 5, 6 in Z mod 9 | not sum-free: 3 + 3 = 6 | the definition includes a = b |
| Take the middle third as always best | 3 in Z mod 10, against 5 odd residues | even n has a bigger sum-free set |
| Apply Gowers to Z mod 9 | cap 9.0, the whole group | abelian groups have m = 1 |
| Use a prime 3k + 1, here 97 | average 3.3333, exactly a third | the block must hold more than a third |

The code prints all four.

---

## Code, from first principles, and it actually runs

The scripts take four independent roads. Exhaustive search over subsets checks the middle third and Erdős's multiplier. PSL(2, 5) and PSL(2, 7) are built from matrices mod p: their orders are counted against p(p² − 1)/2, their classes are counted, and the possible dimension lists are listed. Power iteration (repeatedly applying a matrix to a vector) finds the top eigenvalue of the convolution operator and tests Step 4, whose trace formula is checked against a sum over every matrix entry; in Z mod 9 it is matched against the Fourier formula. The code iterates $`MM^{T}`$, which has the same top eigenvalue as $`M^{T}M`$. The coset of upper-triangular matrices is checked product-free by multiplying every pair.

### Python

```python
# Product-free sets and quasirandom groups -- the check behind the card.  Standard
# library only.  Sum-free sets in Z mod n and among ten Fibonacci numbers are found
# by formula, by Erdos's dilation and by exhaustive search.  PSL(2, p) is built
# as 2 by 2 matrices mod p up to sign, and the operator bound behind Gowers's
# theorem is tested by power iteration.
import itertools, math

def yn(claim):
    return "yes" if claim else "no"

def sum_free(s, n=0):                    # no a + b = c inside s (a = b allowed)
    return all(((a + b) % n if n else a + b) not in s for a in s for b in s)

def best(universe, n=0):                 # exhaustive search over every subset
    u, top = list(universe), []
    for mask in range(1 << len(u)):
        s = [u[i] for i in range(len(u)) if mask >> i & 1]
        if len(s) > len(top) and sum_free(set(s), n):
            top = s
    return top

def middle(n):                           # residues x with n/3 <= x < 2n/3
    return [x for x in range(n) if n <= 3 * x < 2 * n]

def norm(m, p):                          # a matrix and its negative are one element
    return min(m, tuple(-v % p for v in m))

def mul(x, y, p):
    a, b, c, d = x; e, f, g, h = y
    return norm(((a*e + b*g) % p, (a*f + b*h) % p, (c*e + d*g) % p, (c*f + d*h) % p), p)

def psl(p):                              # every determinant-1 matrix mod p, up to sign
    return sorted({norm((a, b, c, d), p) for a in range(p) for b in range(p)
                   for c in range(p) for d in range(p) if (a*d - b*c) % p == 1})

def inv(x, p):
    a, b, c, d = x
    return norm((d, -b % p, -c % p, a), p)

def top_ratio(n, diff, ind):             # top eigenvalue of K K^T over its trace
    f = [n * ind[i] - sum(ind) for i in range(n)]          # f = n 1_A - |A|, mean 0
    k = [[f[diff[x][z]] for z in range(n)] for x in range(n)]
    v = [1.0 + (i * 37 % 101) for i in range(n)]
    for _ in range(200):                 # power iteration on v -> K (K^T v)
        w = [sum(k[x][z] * v[x] for x in range(n)) for z in range(n)]
        u = [sum(k[x][z] * w[z] for z in range(n)) for x in range(n)]
        lam = sum(a * a for a in w) / sum(a * a for a in v)
        s = math.sqrt(sum(a * a for a in u)); v = [a / s for a in u]
    return lam / (n * sum(a * a for a in f)), sum(e * e for row in k for e in row)   # trace of K^T K, entry by entry

z9 = middle(9)
print(f"Z mod 9 middle third {z9}: sums " + ", ".join(f"{a}+{b}={(a + b) % 9}"
      for a in z9 for b in z9 if a <= b) + f"; sum-free {yn(sum_free(set(z9), 9))}; 3/9 = {100 * len(z9) / 9:.1f}%")
rows = [(n, len(middle(n)), len(best(range(n), n))) for n in range(4, 13)]
print("n, middle third, exhaustive best: " + "; ".join(f"{n}: {a}, {b}" for n, a, b in rows))
B, p, k = [1, 2, 3, 5, 8, 13, 21, 34, 55, 89], 101, 33    # Erdos: p = 3k + 2 > max b
block = set(range(k + 1, 2 * k + 2))
counts = [sum(x * b % p in block for b in B) for x in range(1, p)]
xb = counts.index(max(counts)) + 1
A = [b for b in B if xb * b % p in block]
print(f"Erdos on {B} with p = {p}, block {k + 1}..{2 * k + 1}: counts for x = 1..100 total {sum(counts)}")
print(f"average {sum(counts)}/{p - 1} = {sum(counts) / (p - 1)} > 10/3; best count {max(counts)}, "
      f"first at x = {xb}, keeps {A}, sum-free {yn(sum_free(set(A)))}")
print(f"exhaustive best subset of the ten: {best(B)}, size {len(best(B))}")
perms = list(itertools.permutations(range(4)))         # S4, house example: odd half
odd = [q for q in perms if sum(q[b] > q[a] for a in range(4) for b in range(a)) % 2]
pf4 = all(tuple(x[i] for i in y) not in odd for x in odd for y in odd)
print(f"S4: {len(odd)} odd permutations of {len(perms)}, product-free {yn(pf4)}")
c97 = [sum(x * b % 97 in set(middle(97)) for b in B) for x in range(1, 97)]
for p in (5, 7):
    G = psl(p); n = len(G); idx = {g: i for i, g in enumerate(G)}
    classes = len({frozenset(mul(mul(g, x, p), inv(g, p), p) for g in G) for x in G})
    lo = max(2, (p - 1) // 2)
    sols = [list(c) for c in itertools.combinations_with_replacement(
        range(lo, math.isqrt(n - 1) + 1), classes - 1) if sum(d * d for d in c) == n - 1]
    borel = [g for g in G if g[2] == 0]
    coset = [mul((0, p - 1, 1, 0), b, p) for b in borel]
    cs = set(coset)
    pf = all(mul(x, y, p) not in cs for x in coset for y in coset)
    diff = [[idx[mul(G[x], inv(G[z], p), p)] for z in range(n)] for x in range(n)]
    ratio, tr = top_ratio(n, diff, [int(g in cs) for g in G])
    print(f"PSL(2,{p}): order {n} = p(p^2-1)/2 = {p * (p * p - 1) // 2}; {classes} classes; "
          f"degree lists {sols}")
    print(f"  coset of the upper-triangular subgroup: {len(coset)} = {n}/{p + 1}, "
          f"product-free {yn(pf)}; top/trace {ratio:.4f}, 1/m {1 / min(sols[0]):.4f}")
    assert n == p * (p * p - 1) // 2 and pf and len(coset) * (p + 1) == n
    assert tr == n * n * len(cs) * (n - len(cs))         # Step 4's trace n|A|(1 - alpha), f scaled by n
    assert ratio <= 1 / min(min(s) for s in sols) + 1e-9
    if p == 5:
        assert sols == [[3, 3, 4, 5]]                    # A5: m = 3
zdiff = [[(x - z) % 9 for z in range(9)] for x in range(9)]
zr, _ = top_ratio(9, zdiff, [int(x in z9) for x in range(9)])
four = 81 * (1 + 2 * math.cos(2 * math.pi / 9)) ** 2 / (9 * (3 * 36 + 6 * 9))
print(f"Z mod 9 middle third: top/trace {zr:.4f} by iteration, {four:.4f} by Fourier; m = 1")
p = 101
uni = all(mul(mul((a, 0, 0, pow(a, -1, p)), (1, 1, 0, 1), p), (pow(a, -1, p), 0, 0, a), p)
          == norm((1, a * a % p, 0, 1), p) for a in range(1, p))
sq = len({a * a % p for a in range(1, p)})
print(f"PSL(2,101): t u t^-1 = u^(a^2) for all a: {yn(uni)}; distinct a^2 mod 101: {sq}")
print("p, order, m >= (p-1)/2, cap n/m^(1/3), share; exact m (quoted) and cap; coset n/(p+1)")
for p in (5, 7, 101, 1009, 10007):
    n, m = p * (p * p - 1) // 2, (p - 1) // 2
    me = m + 1 if p % 4 == 1 else m
    print(f"{p}: {n:,}, {m}, {n / m ** (1 / 3):,.1f}, {100 / m ** (1 / 3):.1f}%; "
          f"{me}, {n / me ** (1 / 3):,.1f}; {n // (p + 1):,} ({100 / (p + 1):.2f}%)")
print(f"mistake 1, closed middle third [3, 4, 5, 6] in Z mod 9: sum-free {yn(sum_free({3, 4, 5, 6}, 9))}")
print(f"mistake 2, middle third of Z mod 10: {len(middle(10))}; odd residues {[1, 3, 5, 7, 9]} "
      f"sum-free {yn(sum_free({1, 3, 5, 7, 9}, 10))}")
print(f"mistake 3, Gowers on Z mod 9 with m = 1: cap 9 / 1 = {9 / 1 ** (1 / 3):.1f}, the whole group")
print(f"mistake 4, prime 97 = 3*32 + 1: average {sum(c97)}/96 = {sum(c97) / 96:.4f}, exactly a third")
assert len(best(range(9), 9)) == 3 and sum_free(set(z9), 9) and not sum_free({3, 4, 5, 6}, 9)
assert sum(counts) == len(B) * (k + 1) and sum_free(block, 101) and sum_free(set(A)) and 3 * len(A) > len(B)
assert len(best(B)) == 7 and rows[6] == (10, 3, 5)     # exhaustive search beats both
assert abs(zr - four) < 1e-9 and uni and sq == 50      # iteration meets Fourier exactly
assert pf4 and 2 * len(odd) == len(perms) == 24
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Z mod 9 middle third [3, 4, 5]: sums 3+3=6, 3+4=7, 3+5=8, 4+4=8, 4+5=0, 5+5=1; sum-free yes; 3/9 = 33.3%
n, middle third, exhaustive best: 4: 1, 2; 5: 2, 2; 6: 2, 3; 7: 2, 2; 8: 3, 4; 9: 3, 3; 10: 3, 5; 11: 4, 4; 12: 4, 6
Erdos on [1, 2, 3, 5, 8, 13, 21, 34, 55, 89] with p = 101, block 34..67: counts for x = 1..100 total 340
average 340/100 = 3.4 > 10/3; best count 6, first at x = 12, keeps [3, 5, 13, 21, 55, 89], sum-free yes
exhaustive best subset of the ten: [1, 3, 5, 13, 21, 55, 89], size 7
S4: 12 odd permutations of 24, product-free yes
PSL(2,5): order 60 = p(p^2-1)/2 = 60; 5 classes; degree lists [[3, 3, 4, 5]]
  coset of the upper-triangular subgroup: 10 = 60/6, product-free yes; top/trace 0.2000, 1/m 0.3333
PSL(2,7): order 168 = p(p^2-1)/2 = 168; 6 classes; degree lists [[3, 3, 6, 7, 8], [3, 4, 5, 6, 9]]
  coset of the upper-triangular subgroup: 21 = 168/8, product-free yes; top/trace 0.1429, 1/m 0.3333
Z mod 9 middle third: top/trace 0.3562 by iteration, 0.3562 by Fourier; m = 1
PSL(2,101): t u t^-1 = u^(a^2) for all a: yes; distinct a^2 mod 101: 50
p, order, m >= (p-1)/2, cap n/m^(1/3), share; exact m (quoted) and cap; coset n/(p+1)
5: 60, 2, 47.6, 79.4%; 3, 41.6; 10 (16.67%)
7: 168, 3, 116.5, 69.3%; 3, 116.5; 21 (12.50%)
101: 515,100, 50, 139,819.7, 27.1%; 51, 138,899.8; 5,050 (0.98%)
1009: 513,621,360, 504, 64,540,585.0, 12.6%; 505, 64,497,955.8; 508,536 (0.10%)
10007: 501,050,730,168, 5003, 29,295,766,473.3, 5.8%; 5003, 29,295,766,473.3; 50,065,021 (0.01%)
mistake 1, closed middle third [3, 4, 5, 6] in Z mod 9: sum-free no
mistake 2, middle third of Z mod 10: 3; odd residues [1, 3, 5, 7, 9] sum-free yes
mistake 3, Gowers on Z mod 9 with m = 1: cap 9 / 1 = 9.0, the whole group
mistake 4, prime 97 = 3*32 + 1: average 320/96 = 3.3333, exactly a third
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Product-free sets and quasirandom groups -- the same check as the Python, in
// Rust.  No crates.  Sum-free sets in Z mod n and among ten Fibonacci numbers are
// found by formula, by Erdos's dilation and by exhaustive search.  PSL(2, p) is
// built as 2 by 2 matrices mod p up to sign, and the operator bound behind
// Gowers's theorem is tested by power iteration.
use std::collections::{HashMap, HashSet};
type M = [i64; 4];

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn sum_free(s: &[i64], n: i64) -> bool {           // no a + b = c inside s (a = b allowed)
    s.iter().all(|&a| s.iter().all(|&b| !s.contains(&(if n > 0 { (a + b) % n } else { a + b }))))
}

fn best(u: &[i64], n: i64) -> Vec<i64> {           // exhaustive search over every subset
    let mut top: Vec<i64> = Vec::new();
    for mask in 0u32..(1 << u.len()) {
        let s: Vec<i64> = (0..u.len()).filter(|&i| mask >> i & 1 == 1).map(|i| u[i]).collect();
        if s.len() > top.len() && sum_free(&s, n) { top = s }
    }
    top
}

fn middle(n: i64) -> Vec<i64> { (0..n).filter(|&x| n <= 3 * x && 3 * x < 2 * n).collect() }

fn norm(m: M, p: i64) -> M {                       // a matrix and its negative are one element
    let neg = [(-m[0]).rem_euclid(p), (-m[1]).rem_euclid(p), (-m[2]).rem_euclid(p), (-m[3]).rem_euclid(p)];
    if m < neg { m } else { neg }
}

fn mul(x: M, y: M, p: i64) -> M {
    let [a, b, c, d] = x; let [e, f, g, h] = y;
    norm([(a*e + b*g) % p, (a*f + b*h) % p, (c*e + d*g) % p, (c*f + d*h) % p], p)
}

fn psl(p: i64) -> Vec<M> {                         // every determinant-1 matrix mod p, up to sign
    let mut s = HashSet::new();
    for a in 0..p { for b in 0..p { for c in 0..p { for d in 0..p {
        if (a*d - b*c).rem_euclid(p) == 1 { s.insert(norm([a, b, c, d], p)); }
    }}}}
    let mut v: Vec<M> = s.into_iter().collect();
    v.sort();
    v
}

fn inv(x: M, p: i64) -> M { norm([x[3], (-x[1]).rem_euclid(p), (-x[2]).rem_euclid(p), x[0]], p) }

fn top_ratio(n: usize, diff: &[Vec<usize>], ind: &[i64]) -> (f64, i64) {  // top eigenvalue of K K^T over its trace
    let size: i64 = ind.iter().sum();
    let f: Vec<i64> = (0..n).map(|i| n as i64 * ind[i] - size).collect();   // f = n 1_A - |A|, mean 0
    let k: Vec<Vec<f64>> = (0..n).map(|x| (0..n).map(|z| f[diff[x][z]] as f64).collect()).collect();
    let mut v: Vec<f64> = (0..n).map(|i| 1.0 + ((i * 37) % 101) as f64).collect();
    let mut lam = 0.0;
    for _ in 0..200 {                              // power iteration on v -> K (K^T v)
        let w: Vec<f64> = (0..n).map(|z| (0..n).map(|x| k[x][z] * v[x]).sum()).collect();
        let u: Vec<f64> = (0..n).map(|x| (0..n).map(|z| k[x][z] * w[z]).sum()).collect();
        lam = w.iter().map(|a| a * a).sum::<f64>() / v.iter().map(|a| a * a).sum::<f64>();
        let s = u.iter().map(|a| a * a).sum::<f64>().sqrt();
        v = u.iter().map(|a| a / s).collect();
    }
    let trace = n as f64 * f.iter().map(|a| (a * a) as f64).sum::<f64>();
    let tr = (0..n).map(|x| (0..n).map(|z| f[diff[x][z]] * f[diff[x][z]]).sum::<i64>()).sum::<i64>();  // trace of K^T K, entry by entry
    (lam / trace, tr)
}

fn combos(lo: i64, hi: i64, len: usize, target: i64, cur: &mut Vec<i64>, out: &mut Vec<Vec<i64>>) {
    if cur.len() == len { if target == 0 { out.push(cur.clone()) } return }
    for d in lo..hi { if d * d <= target { cur.push(d); combos(d, hi, len, target - d * d, cur, out); cur.pop(); } }
}

fn commas(x: f64, places: usize) -> String {       // thousands commas, as Python's {:,.1f}
    let s = format!("{:.*}", places, x);
    let (int, frac) = match s.find('.') { Some(i) => (&s[..i], &s[i..]), None => (&s[..], "") };
    let mut out = String::new();
    for (i, ch) in int.chars().enumerate() {
        if i > 0 && (int.len() - i) % 3 == 0 { out.push(',') }
        out.push(ch);
    }
    out + frac
}

fn modinv(a: i64, p: i64) -> i64 { (1..p).find(|&b| a * b % p == 1).unwrap() }

fn main() {
    let z9 = middle(9);
    let sums: Vec<String> = z9.iter().flat_map(|&a| z9.iter().filter(move |&&b| a <= b)
        .map(move |&b| format!("{}+{}={}", a, b, (a + b) % 9))).collect();
    println!("Z mod 9 middle third {:?}: sums {}; sum-free {}; 3/9 = {:.1}%", z9, sums.join(", "),
             yn(sum_free(&z9, 9)), 100.0 * z9.len() as f64 / 9.0);
    let rows: Vec<(i64, usize, usize)> = (4..13).map(|n| (n, middle(n).len(),
        best(&(0..n).collect::<Vec<i64>>(), n).len())).collect();
    let r: Vec<String> = rows.iter().map(|(n, a, b)| format!("{}: {}, {}", n, a, b)).collect();
    println!("n, middle third, exhaustive best: {}", r.join("; "));
    let (bset, p, k): (Vec<i64>, i64, i64) = (vec![1, 2, 3, 5, 8, 13, 21, 34, 55, 89], 101, 33);
    let in_block = |v: i64| k + 1 <= v && v <= 2 * k + 1;
    let counts: Vec<usize> = (1..p).map(|x| bset.iter().filter(|&&b| in_block(x * b % p)).count()).collect();
    let total: usize = counts.iter().sum();
    let top = *counts.iter().max().unwrap();
    let xb = counts.iter().position(|&c| c == top).unwrap() as i64 + 1;
    let a: Vec<i64> = bset.iter().copied().filter(|&b| in_block(xb * b % p)).collect();
    println!("Erdos on {:?} with p = {}, block {}..{}: counts for x = 1..100 total {}", bset, p, k + 1, 2 * k + 1, total);
    println!("average {}/{} = {} > 10/3; best count {}, first at x = {}, keeps {:?}, sum-free {}",
             total, p - 1, total as f64 / (p - 1) as f64, top, xb, a, yn(sum_free(&a, 0)));
    let bb = best(&bset, 0);
    println!("exhaustive best subset of the ten: {:?}, size {}", bb, bb.len());
    let perms: Vec<[usize; 4]> = (0..256).map(|i| [i & 3, i >> 2 & 3, i >> 4 & 3, i >> 6 & 3])
        .filter(|q| (0..4).all(|a| (0..a).all(|b| q[a] != q[b]))).collect();    // S4, house example
    let odd: Vec<[usize; 4]> = perms.iter().copied()
        .filter(|q| (0..4).map(|a| (0..a).filter(|&b| q[b] > q[a]).count()).sum::<usize>() % 2 == 1).collect();
    let pf4 = odd.iter().all(|x| odd.iter().all(|y| !odd.contains(&[x[y[0]], x[y[1]], x[y[2]], x[y[3]]])));
    println!("S4: {} odd permutations of {}, product-free {}", odd.len(), perms.len(), yn(pf4));
    let m97 = middle(97);
    let c97: usize = (1..97).map(|x| bset.iter().filter(|&&b| m97.contains(&(x * b % 97))).count()).sum();
    for p in [5i64, 7] {
        let g = psl(p); let n = g.len();
        let idx: HashMap<M, usize> = g.iter().enumerate().map(|(i, &x)| (x, i)).collect();
        let classes: HashSet<Vec<M>> = g.iter().map(|&x| {
            let mut c: Vec<M> = g.iter().map(|&h| mul(mul(h, x, p), inv(h, p), p)).collect();
            c.sort(); c.dedup(); c }).collect();
        let lo = std::cmp::max(2, (p - 1) / 2);
        let mut sols: Vec<Vec<i64>> = Vec::new();
        let hi = (1..).find(|&d: &i64| d * d > n as i64).unwrap();
        combos(lo, hi, classes.len() - 1, n as i64 - 1, &mut Vec::new(), &mut sols);
        let coset: Vec<M> = g.iter().filter(|x| x[2] == 0).map(|&b| mul([0, p - 1, 1, 0], b, p)).collect();
        let pf = coset.iter().all(|&x| coset.iter().all(|&y| !coset.contains(&mul(x, y, p))));
        let diff: Vec<Vec<usize>> = (0..n).map(|x| (0..n).map(|z| idx[&mul(g[x], inv(g[z], p), p)]).collect()).collect();
        let ind: Vec<i64> = g.iter().map(|x| coset.contains(x) as i64).collect();
        let (ratio, tr) = top_ratio(n, &diff, &ind);
        let m_min = *sols.iter().map(|s| s.iter().min().unwrap()).min().unwrap();
        println!("PSL(2,{}): order {} = p(p^2-1)/2 = {}; {} classes; degree lists {:?}",
                 p, n, p * (p * p - 1) / 2, classes.len(), sols);
        println!("  coset of the upper-triangular subgroup: {} = {}/{}, product-free {}; top/trace {:.4}, 1/m {:.4}",
                 coset.len(), n, p + 1, yn(pf), ratio, 1.0 / sols[0].iter().min().copied().unwrap() as f64);
        assert!(n as i64 == p * (p * p - 1) / 2 && pf && coset.len() as i64 * (p + 1) == n as i64);
        let a: i64 = ind.iter().sum(); assert!(tr == (n * n) as i64 * a * (n as i64 - a));   // Step 4's trace, f scaled by n
        assert!(ratio <= 1.0 / m_min as f64 + 1e-9);
        if p == 5 { assert!(sols == vec![vec![3, 3, 4, 5]]) }             // A5: m = 3
    }
    let zdiff: Vec<Vec<usize>> = (0..9).map(|x: i64| (0..9).map(|z: i64| (x - z).rem_euclid(9) as usize).collect()).collect();
    let (zr, _) = top_ratio(9, &zdiff, &(0..9).map(|x| z9.contains(&x) as i64).collect::<Vec<i64>>());
    let four = 81.0 * (1.0 + 2.0 * (2.0 * std::f64::consts::PI / 9.0).cos()).powi(2) / (9.0 * (3.0 * 36.0 + 6.0 * 9.0));
    println!("Z mod 9 middle third: top/trace {:.4} by iteration, {:.4} by Fourier; m = 1", zr, four);
    let p = 101;
    let uni = (1..p).all(|a| { let ai = modinv(a, p);
        mul(mul([a, 0, 0, ai], [1, 1, 0, 1], p), [ai, 0, 0, a], p) == norm([1, a * a % p, 0, 1], p) });
    let sq = (1..p).map(|a| a * a % p).collect::<HashSet<i64>>().len();
    println!("PSL(2,101): t u t^-1 = u^(a^2) for all a: {}; distinct a^2 mod 101: {}", yn(uni), sq);
    println!("p, order, m >= (p-1)/2, cap n/m^(1/3), share; exact m (quoted) and cap; coset n/(p+1)");
    for p in [5i64, 7, 101, 1009, 10007] {
        let (n, m) = (p * (p * p - 1) / 2, (p - 1) / 2);
        let me = if p % 4 == 1 { m + 1 } else { m };
        let cube = |x: i64| (x as f64).powf(1.0 / 3.0);
        println!("{}: {}, {}, {}, {:.1}%; {}, {}; {} ({:.2}%)", p, commas(n as f64, 0), m,
                 commas(n as f64 / cube(m), 1), 100.0 / cube(m), me, commas(n as f64 / cube(me), 1),
                 commas((n / (p + 1)) as f64, 0), 100.0 / (p + 1) as f64);
    }
    println!("mistake 1, closed middle third [3, 4, 5, 6] in Z mod 9: sum-free {}", yn(sum_free(&[3, 4, 5, 6], 9)));
    println!("mistake 2, middle third of Z mod 10: {}; odd residues [1, 3, 5, 7, 9] sum-free {}",
             middle(10).len(), yn(sum_free(&[1, 3, 5, 7, 9], 10)));
    println!("mistake 3, Gowers on Z mod 9 with m = 1: cap 9 / 1 = {:.1}, the whole group", 9.0 / 1f64.powf(1.0 / 3.0));
    println!("mistake 4, prime 97 = 3*32 + 1: average {}/96 = {:.4}, exactly a third", c97, c97 as f64 / 96.0);
    assert!(best(&(0..9).collect::<Vec<i64>>(), 9).len() == 3 && sum_free(&z9, 9) && !sum_free(&[3, 4, 5, 6], 9));
    assert!(total == bset.len() * (k as usize + 1) && sum_free(&(1..101).filter(|&v| in_block(v)).collect::<Vec<i64>>(), 101)
            && sum_free(&a, 0) && 3 * a.len() > bset.len());
    assert!(bb.len() == 7 && rows[6] == (10, 3, 5));    // exhaustive search beats both
    assert!((zr - four).abs() < 1e-9 && uni && sq == 50); // iteration meets Fourier exactly
    assert!(pf4 && 2 * odd.len() == perms.len() && perms.len() == 24);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Z mod 9 middle third [3, 4, 5]: sums 3+3=6, 3+4=7, 3+5=8, 4+4=8, 4+5=0, 5+5=1; sum-free yes; 3/9 = 33.3%
n, middle third, exhaustive best: 4: 1, 2; 5: 2, 2; 6: 2, 3; 7: 2, 2; 8: 3, 4; 9: 3, 3; 10: 3, 5; 11: 4, 4; 12: 4, 6
Erdos on [1, 2, 3, 5, 8, 13, 21, 34, 55, 89] with p = 101, block 34..67: counts for x = 1..100 total 340
average 340/100 = 3.4 > 10/3; best count 6, first at x = 12, keeps [3, 5, 13, 21, 55, 89], sum-free yes
exhaustive best subset of the ten: [1, 3, 5, 13, 21, 55, 89], size 7
S4: 12 odd permutations of 24, product-free yes
PSL(2,5): order 60 = p(p^2-1)/2 = 60; 5 classes; degree lists [[3, 3, 4, 5]]
  coset of the upper-triangular subgroup: 10 = 60/6, product-free yes; top/trace 0.2000, 1/m 0.3333
PSL(2,7): order 168 = p(p^2-1)/2 = 168; 6 classes; degree lists [[3, 3, 6, 7, 8], [3, 4, 5, 6, 9]]
  coset of the upper-triangular subgroup: 21 = 168/8, product-free yes; top/trace 0.1429, 1/m 0.3333
Z mod 9 middle third: top/trace 0.3562 by iteration, 0.3562 by Fourier; m = 1
PSL(2,101): t u t^-1 = u^(a^2) for all a: yes; distinct a^2 mod 101: 50
p, order, m >= (p-1)/2, cap n/m^(1/3), share; exact m (quoted) and cap; coset n/(p+1)
5: 60, 2, 47.6, 79.4%; 3, 41.6; 10 (16.67%)
7: 168, 3, 116.5, 69.3%; 3, 116.5; 21 (12.50%)
101: 515,100, 50, 139,819.7, 27.1%; 51, 138,899.8; 5,050 (0.98%)
1009: 513,621,360, 504, 64,540,585.0, 12.6%; 505, 64,497,955.8; 508,536 (0.10%)
10007: 501,050,730,168, 5003, 29,295,766,473.3, 5.8%; 5003, 29,295,766,473.3; 50,065,021 (0.01%)
mistake 1, closed middle third [3, 4, 5, 6] in Z mod 9: sum-free no
mistake 2, middle third of Z mod 10: 3; odd residues [1, 3, 5, 7, 9] sum-free yes
mistake 3, Gowers on Z mod 9 with m = 1: cap 9 / 1 = 9.0, the whole group
mistake 4, prime 97 = 3*32 + 1: average 320/96 = 3.3333, exactly a third
ALL CHECKS PASS
```

The two outputs match line for line. For PSL(2, 7) the search starts at Frobenius's floor of 3. Counting then leaves two dimension lists, and both contain 3, so m = 3 there.

### Lean

Lean proves Gowers's cap, Erdős's sum-free subset theorem and Frobenius's bound in every case, and checks the worked counts.

- Take a finite group of order n whose nontrivial irreducible representations all have dimension at least m, and a product-free set A. Then $`\lvert A\rvert^3 m < n^3`$, so A has fewer than $`n/m^{1/3}`$ members.
- Take any nonempty finite set S of nonzero integers. Then some sum-free subset of S holds more than a third of its members.
- Take any prime p and any nontrivial irreducible representation of PSL(2, p). Then its dimension is at least (p − 1)/2, rounded down.
- The middle third 3, 4, 5 of Z mod 9 is sum-free; the closed third 3, 4, 5, 6 is not.
- The five odd residues of Z mod 10 are sum-free.
- Erdős's block 34 to 67 mod 101 catches the ten Fibonacci numbers 340 times over the 100 multipliers.
- The multiplier 12 keeps 3, 5, 13, 21, 55 and 89, a sum-free set. So is the exhaustive search's best set, 1, 3, 5, 13, 21, 55, 89.
- The squares mod 101 take 50 distinct values, and PSL(2, 101) has 515,100 elements.
- Take m = 50 and n = 515,100. Then 139,819 passes the test $`\lvert A\rvert^3 m < n^3`$, and 139,820 fails it.
- And 515,100 divides exactly by 102, giving the coset's 5,050 elements.

Left to the Python and Rust checks: the exhaustive searches, the matrix groups PSL(2, 5) and PSL(2, 7), and the eigenvalue ratios.

```lean
-- Product-free sets and quasirandom groups: a product-free set in a finite group whose nontrivial irreducible complex representations all have dimension at least m has fewer than n / m^(1/3) members, every finite set of nonzero integers has a sum-free subset of more than a third of its size, and every nontrivial irreducible representation of PSL(2, p) has dimension at least (p - 1)/2.
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Data.ZMod.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Analysis.InnerProductSpace.Rayleigh
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

open scoped MatrixGroups

universe u

namespace PFHelp

open scoped InnerProductSpace

theorem finrank_ge_of_no_fixed {G : Type u} [Group G] (m : ℕ)
    (hm : ∀ (V : Type u) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ G V), ρ.IsIrreducible → ρ ≠ 1 → m ≤ Module.finrank ℂ V)
    {V : Type u} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (R : Representation ℂ G V) (E : Submodule ℂ V) (hE : E ≠ ⊥)
    (hinv : ∀ g, ∀ v ∈ E, R g v ∈ E) (hfix : ∀ v ∈ E, (∀ g, R g v = v) → v = 0) :
    m ≤ Module.finrank ℂ E := by
  classical
  have hex : ∃ k, ∃ W : Subrepresentation R, W.toSubmodule ≤ E ∧ W.toSubmodule ≠ ⊥ ∧
      Module.finrank ℂ W.toSubmodule = k :=
    ⟨_, ⟨E, fun g v hv => hinv g v hv⟩, le_rfl, hE, rfl⟩
  obtain ⟨W, hWE, hW0, hWk⟩ := Nat.find_spec hex
  have hirr : W.toRepresentation.IsIrreducible := by
    refine { exists_pair_ne := ⟨⊥, ⊤, ?_⟩, eq_bot_or_eq_top := ?_ }
    · intro h
      apply hW0
      have h' : (⊥ : Submodule ℂ W.toSubmodule) = ⊤ :=
        congrArg Subrepresentation.toSubmodule h
      rw [Submodule.eq_bot_iff]
      intro v hv
      have : (⟨v, hv⟩ : W.toSubmodule) ∈ (⊥ : Submodule ℂ W.toSubmodule) := by
        rw [h']; trivial
      rw [Submodule.mem_bot] at this
      exact congrArg Subtype.val this
    · intro τ
      by_cases hτ : τ.toSubmodule = ⊥
      · left; exact Subrepresentation.ext hτ
      · right
        let τ' : Subrepresentation R := ⟨τ.toSubmodule.map W.toSubmodule.subtype, by
          rintro g _ ⟨x, hx, rfl⟩
          exact ⟨W.toRepresentation g x, τ.apply_mem_toSubmodule g hx, rfl⟩⟩
        have hτ'E : τ'.toSubmodule ≤ E := le_trans (Submodule.map_subtype_le _ _) hWE
        have hτ'0 : τ'.toSubmodule ≠ ⊥ := by
          obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hτ
          intro h
          have : (x : V) ∈ τ'.toSubmodule := ⟨x, hx, rfl⟩
          rw [h, Submodule.mem_bot] at this
          exact hx0 (Subtype.ext this)
        have hfr : Module.finrank ℂ τ'.toSubmodule = Module.finrank ℂ τ.toSubmodule :=
          Submodule.finrank_map_subtype_eq _ _
        have h1 : Nat.find hex ≤ Module.finrank ℂ τ'.toSubmodule :=
          Nat.find_min' hex ⟨τ', hτ'E, hτ'0, rfl⟩
        have h2 : Module.finrank ℂ τ.toSubmodule ≤ Module.finrank ℂ W.toSubmodule :=
          Submodule.finrank_le _
        exact Subrepresentation.ext (Submodule.eq_top_of_finrank_eq (by omega))
  have hne : W.toRepresentation ≠ 1 := by
    intro h
    obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hW0
    apply hv0
    apply hfix v (hWE hv)
    intro g
    have h2 : W.toRepresentation g ⟨v, hv⟩ = ⟨v, hv⟩ := by rw [h]; rfl
    exact Subrepresentation.toRepresentation_apply_mk.mp h2
  calc m ≤ Module.finrank ℂ W.toSubmodule := hm _ W.toRepresentation hirr hne
    _ ≤ Module.finrank ℂ E := Submodule.finrank_mono hWE

theorem spectral_bound {G : Type u} [Group G] (m : ℕ)
    (hm : ∀ (V : Type u) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ G V), ρ.IsIrreducible → ρ ≠ 1 → m ≤ Module.finrank ℂ V)
    {V : Type u} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]
    (R : Representation ℂ G V) (hR : ∀ g x y, ⟪R g x, R g y⟫_ℂ = ⟪x, y⟫_ℂ)
    (T : V →ₗ[ℂ] V) (hT : ∀ g x, T (R g x) = R g (T x))
    (hfix : ∀ v, (∀ g, R g v = v) → T v = 0)
    (C : ℝ) (hC : ∀ (d : ℕ) (u : Fin d → V), Orthonormal ℂ u → ∑ j, ‖T (u j)‖ ^ 2 ≤ C)
    (x : V) : (m : ℝ) * ‖T x‖ ^ 2 ≤ C * ‖x‖ ^ 2 := by
  classical
  have hC0 : 0 ≤ C := by
    have := hC 0 Fin.elim0 (by rw [orthonormal_iff_ite]; intro i; exact Fin.elim0 i)
    simpa using this
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  have hnt : Nontrivial V := ⟨⟨x, 0, hx⟩⟩
  set S : V →ₗ[ℂ] V := LinearMap.adjoint T ∘ₗ T with hSdef
  have hS : S.IsSymmetric := by
    intro a b
    simp only [hSdef, LinearMap.comp_apply, LinearMap.adjoint_inner_left,
      LinearMap.adjoint_inner_right]
  have hSre : ∀ v, RCLike.re ⟪S v, v⟫_ℂ = ‖T v‖ ^ 2 := by
    intro v
    rw [hSdef, LinearMap.comp_apply, LinearMap.adjoint_inner_left]
    exact inner_self_eq_norm_sq _
  have hray : ∀ v : V, v ≠ 0 → ‖T v‖ ^ 2 / ‖v‖ ^ 2 ≤ C := by
    intro v hv
    have hvn : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
    let u : Fin 1 → V := fun _ => ((‖v‖ : ℂ)⁻¹) • v
    have hu : Orthonormal ℂ u := by
      rw [orthonormal_iff_ite]
      intro i j
      have hij : i = j := Subsingleton.elim _ _
      subst hij
      simp only [↓reduceIte]
      rw [inner_smul_left, inner_smul_right, inner_self_eq_norm_sq_to_K]
      simp only [map_inv₀, Complex.conj_ofReal]
      have : (‖v‖ : ℂ) ≠ 0 := by exact_mod_cast hvn
      field_simp
      rfl
    have := hC 1 u hu
    simp only [u, Fin.sum_univ_one, map_smul, norm_smul, norm_inv, Complex.norm_real,
      Real.norm_eq_abs, abs_norm] at this
    rw [mul_pow, inv_pow] at this
    rw [div_eq_inv_mul]
    exact this
  set lam : ℝ := ⨆ v : {v : V // v ≠ 0}, RCLike.re ⟪S v, v⟫_ℂ / ‖(v : V)‖ ^ 2 with hlam
  have hbdd : BddAbove (Set.range fun v : {v : V // v ≠ 0} =>
      RCLike.re ⟪S v, v⟫_ℂ / ‖(v : V)‖ ^ 2) := by
    refine ⟨C, ?_⟩
    rintro _ ⟨v, rfl⟩
    simp only
    rw [hSre]
    exact hray v v.2
  have hle : ∀ v : V, ‖T v‖ ^ 2 ≤ lam * ‖v‖ ^ 2 := by
    intro v
    rcases eq_or_ne v 0 with rfl | hv
    · simp
    have := le_ciSup hbdd ⟨v, hv⟩
    simp only at this
    rw [hSre, div_le_iff₀ (by positivity)] at this
    exact this
  have hev : Module.End.HasEigenvalue S (lam : ℂ) := hS.hasEigenvalue_iSup_of_finiteDimensional
  rcases le_or_gt lam 0 with hl0 | hl0
  · have h1 : ‖T x‖ ^ 2 ≤ 0 := by
      have := hle x
      nlinarith [sq_nonneg ‖x‖]
    have h2 : (m : ℝ) * ‖T x‖ ^ 2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) h1
    exact le_trans h2 (by positivity)
  set E := Module.End.eigenspace S (lam : ℂ) with hEdef
  have hE : E ≠ ⊥ := hev
  have hRinv : ∀ g a b, ⟪R g a, b⟫_ℂ = ⟪a, R g⁻¹ b⟫_ℂ := by
    intro g a b
    rw [← hR g a (R g⁻¹ b), ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one,
      Module.End.one_apply]
  have hTadj : ∀ g v, LinearMap.adjoint T (R g v) = R g (LinearMap.adjoint T v) := by
    intro g v
    apply ext_inner_right ℂ
    intro b
    rw [LinearMap.adjoint_inner_left, hRinv, hRinv, LinearMap.adjoint_inner_left, hT]
  have hSR : ∀ g v, S (R g v) = R g (S v) := by
    intro g v
    simp only [hSdef, LinearMap.comp_apply, hT, hTadj]
  have hinvE : ∀ g, ∀ v ∈ E, R g v ∈ E := by
    intro g v hv
    rw [Module.End.mem_eigenspace_iff] at hv ⊢
    rw [hSR, hv, map_smul]
  have hfixE : ∀ v ∈ E, (∀ g, R g v = v) → v = 0 := by
    intro v hv hg
    rw [Module.End.mem_eigenspace_iff] at hv
    have h1 : S v = 0 := by
      simp only [hSdef, LinearMap.comp_apply, hfix v hg, map_zero]
    rw [h1] at hv
    rcases smul_eq_zero.mp hv.symm with h | h
    · exact absurd (Complex.ofReal_eq_zero.mp h) hl0.ne'
    · exact h
  have hdim : m ≤ Module.finrank ℂ E := finrank_ge_of_no_fixed m hm R E hE hinvE hfixE
  let b := stdOrthonormalBasis ℂ E
  have hu : Orthonormal ℂ (fun j => ((b j : E) : V)) :=
    b.orthonormal.comp_linearIsometry E.subtypeₗᵢ
  have hsum : ∑ j, ‖T ((b j : E) : V)‖ ^ 2 = lam * Module.finrank ℂ E := by
    have h1 : ∀ j, ‖T ((b j : E) : V)‖ ^ 2 = lam := by
      intro j
      rw [← hSre]
      have hm1 : S ((b j : E) : V) = (lam : ℂ) • ((b j : E) : V) :=
        Module.End.mem_eigenspace_iff.mp (b j).2
      rw [hm1, inner_smul_left, Complex.conj_ofReal]
      have hn : ‖((b j : E) : V)‖ = 1 := hu.1 j
      rw [inner_self_eq_norm_sq_to_K, hn]
      simp
    simp only [h1, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  have hlamC : lam * m ≤ C := by
    calc lam * m ≤ lam * Module.finrank ℂ E := by
          apply mul_le_mul_of_nonneg_left _ hl0.le; exact_mod_cast hdim
      _ = _ := hsum.symm
      _ ≤ C := hC _ _ hu
  calc (m : ℝ) * ‖T x‖ ^ 2 ≤ m * (lam * ‖x‖ ^ 2) :=
        mul_le_mul_of_nonneg_left (hle x) (Nat.cast_nonneg _)
    _ = (lam * m) * ‖x‖ ^ 2 := by ring
    _ ≤ C * ‖x‖ ^ 2 := mul_le_mul_of_nonneg_right hlamC (sq_nonneg _)


/-- The right regular representation of `G` on `ℓ²(G)`. -/
noncomputable def rightReg (G : Type u) [Group G] [Fintype G] :
    Representation ℂ G (EuclideanSpace ℂ G) where
  toFun h :=
    { toFun := fun f => WithLp.toLp 2 (fun x => f (x * h))
      map_add' := fun f g => by ext x; simp
      map_smul' := fun c f => by ext x; simp }
  map_one' := by ext f x; simp
  map_mul' := fun h k => by ext f x; simp [mul_assoc]

theorem rightReg_apply {G : Type u} [Group G] [Fintype G] (h : G) (f : EuclideanSpace ℂ G)
    (x : G) : rightReg G h f x = f (x * h) := rfl

/-- The kernel of convolution by `A`, with its mean removed. -/
noncomputable def kern {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G)
    (x y : G) : ℝ :=
  (if x * y⁻¹ ∈ A then 1 else 0) - (A.card : ℝ) / Fintype.card G

/-- Convolution by `A` minus its average. -/
noncomputable def convOp {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) :
    EuclideanSpace ℂ G →ₗ[ℂ] EuclideanSpace ℂ G where
  toFun f := WithLp.toLp 2 (fun x => ∑ y, (kern A x y : ℂ) * f y)
  map_add' f g := by ext x; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    ext x; simp [Finset.mul_sum]; exact Finset.sum_congr rfl (fun y _ => by ring)

theorem convOp_apply {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G)
    (f : EuclideanSpace ℂ G) (x : G) : convOp A f x = ∑ y, (kern A x y : ℂ) * f y := rfl

theorem count_eq {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) (x : G) :
    ∑ y : G, (if x * y⁻¹ ∈ A then (1 : ℝ) else 0) = A.card := by
  have := Equiv.sum_comp ((Equiv.inv G).trans (Equiv.mulLeft x))
    (fun z => if z ∈ A then (1 : ℝ) else 0)
  simp only [Equiv.trans_apply, Equiv.inv_apply, Equiv.coe_mulLeft] at this
  rw [this, Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter]

theorem kern_sum {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) (x : G) :
    ∑ y, kern A x y = 0 := by
  have hn : (Fintype.card G : ℝ) ≠ 0 := by
    have := Fintype.card_pos (α := G); positivity
  simp only [kern, Finset.sum_sub_distrib, count_eq, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul]
  field_simp
  ring

theorem kern_sq_sum {G : Type u} [Group G] [Fintype G] [DecidableEq G] (A : Finset G) (x : G) :
    ∑ y, kern A x y ^ 2 = A.card - (A.card : ℝ) ^ 2 / Fintype.card G := by
  have hn : (Fintype.card G : ℝ) ≠ 0 := by
    have := Fintype.card_pos (α := G); positivity
  set α : ℝ := (A.card : ℝ) / Fintype.card G with hα
  have h1 : ∀ y, kern A x y ^ 2 =
      (1 - 2 * α) * (if x * y⁻¹ ∈ A then (1 : ℝ) else 0) + α ^ 2 := by
    intro y; simp only [kern, ← hα]; split_ifs <;> ring
  simp only [h1, Finset.sum_add_distrib, ← Finset.mul_sum, count_eq, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul]
  rw [hα]
  field_simp
  ring


variable {F : Type*} [Field F]

/-- The upper unipotent matrix with corner `t`. -/
def U (t : F) : SL(2, F) := ⟨!![1, t; 0, 1], by simp [Matrix.det_fin_two]⟩
/-- The lower unipotent matrix with corner `t`. -/
def L (t : F) : SL(2, F) := ⟨!![1, 0; t, 1], by simp [Matrix.det_fin_two]⟩
/-- The Weyl element. -/
def W : SL(2, F) := ⟨!![0, 1; -1, 0], by simp [Matrix.det_fin_two]⟩
/-- The diagonal matrix `diag(a, a⁻¹)`. -/
def D (a : F) (ha : a ≠ 0) : SL(2, F) := ⟨!![a, 0; 0, a⁻¹], by simp [Matrix.det_fin_two, ha]⟩

theorem U_coe (t : F) : ((U t : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![1, t; 0, 1] := rfl
theorem L_coe (t : F) : ((L t : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![1, 0; t, 1] := rfl
theorem W_coe : ((W : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![0, 1; -1, 0] := rfl
theorem D_coe (a : F) (ha : a ≠ 0) :
    ((D a ha : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) = !![a, 0; 0, a⁻¹] := rfl

theorem U_mul (s t : F) : U s * U t = U (s + t) := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem U_zero : U (0 : F) = 1 := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_one, U_coe]
  fin_cases i <;> fin_cases j <;> simp

theorem U_pow (n : ℕ) : U (1 : F) ^ n = U (n : F) := by
  induction n with
  | zero => simp [U_zero]
  | succ n ih => rw [pow_succ, ih, U_mul]; push_cast; rfl

theorem L_mul_W (t : F) : L t * W = W * U (-t) := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe, L_coe, W_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem D_mul_U (a : F) (ha : a ≠ 0) : D a ha * U 1 = U (a ^ 2) * D a ha := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe, D_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  field_simp

theorem decomp (g : SL(2, F)) (hc : g.1 1 0 ≠ 0) :
    g = U ((g.1 0 0 - 1) / g.1 1 0) * L (g.1 1 0) * U ((g.1 1 1 - 1) / g.1 1 0) := by
  have hdet : g.1 0 0 * g.1 1 1 - g.1 0 1 * g.1 1 0 = 1 := by
    have := g.2; rwa [Matrix.det_fin_two] at this
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, U_coe, L_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · field_simp; ring
  · field_simp; linear_combination -hdet
  · field_simp; ring

theorem L_one_mul (g : SL(2, F)) : (L 1 * g).1 1 0 = g.1 0 0 + g.1 1 0 := by
  rw [Matrix.SpecialLinearGroup.coe_mul, L_coe]
  simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem L_neg_mul_L : L (-1 : F) * L 1 = 1 := by
  ext i j
  simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_one, L_coe]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem hom_trivial {N : Type*} [Monoid N] (φ : SL(2, F) →* N) (hU : ∀ t, φ (U t) = 1) :
    ∀ g, φ g = 1 := by
  have hL : ∀ t, φ (L t) = 1 := by
    intro t
    have h1 : L t = W * U (-t) * W⁻¹ := by rw [← L_mul_W, mul_inv_cancel_right]
    rw [h1, map_mul, map_mul, hU, mul_one, ← map_mul, mul_inv_cancel, map_one]
  have hmain : ∀ g : SL(2, F), g.1 1 0 ≠ 0 → φ g = 1 := by
    intro g hc
    rw [decomp g hc, map_mul, map_mul, hU, hU, hL, one_mul, one_mul]
  intro g
  by_cases hc : g.1 1 0 = 0
  · have hdet : g.1 0 0 * g.1 1 1 - g.1 0 1 * g.1 1 0 = 1 := by
      have := g.2; rwa [Matrix.det_fin_two] at this
    have ha : g.1 0 0 ≠ 0 := by
      intro h; rw [h, hc] at hdet; simp at hdet
    have h1 : g = L (-1) * (L 1 * g) := by rw [← mul_assoc, L_neg_mul_L, one_mul]
    rw [h1, map_mul, hL, one_mul]
    apply hmain
    rw [L_one_mul, hc, add_zero]; exact ha
  · exact hmain g hc

#print axioms finrank_ge_of_no_fixed
#print axioms spectral_bound
#print axioms rightReg_apply
#print axioms convOp_apply
#print axioms count_eq
#print axioms kern_sum
#print axioms kern_sq_sum
#print axioms U_coe
#print axioms L_coe
#print axioms W_coe
#print axioms D_coe
#print axioms U_mul
#print axioms U_zero
#print axioms U_pow
#print axioms L_mul_W
#print axioms D_mul_U
#print axioms decomp
#print axioms L_one_mul
#print axioms L_neg_mul_L
#print axioms hom_trivial

end PFHelp

/-- Gowers's bound. Let `G` be a finite group of order `n` in which every nontrivial
irreducible complex representation has dimension at least `m`. If `A` is product-free
(no `a * b` with `a`, `b` in `A`, repeats allowed, lands back in `A`), then
`|A| < n / m^(1/3)`, stated here without roots as `|A|^3 * m < n^3`. -/
theorem product_free_card_cube_mul_min_dim_lt_card_cube
    {G : Type u} [Group G] [Fintype G] (m : ℕ)
    (hm : ∀ (V : Type u) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ G V), ρ.IsIrreducible → ρ ≠ 1 → m ≤ Module.finrank ℂ V)
    (A : Finset G) (hA : ∀ a ∈ A, ∀ b ∈ A, a * b ∉ A) :
    A.card ^ 3 * m < Fintype.card G ^ 3 := by
  classical
  have hnpos : 0 < Fintype.card G := Fintype.card_pos
  rcases Nat.eq_zero_or_pos A.card with hA0 | hApos
  · rw [hA0]; simp; positivity
  set n : ℝ := (Fintype.card G : ℝ) with hn
  set a : ℝ := (A.card : ℝ) with ha
  have hn0 : 0 < n := by rw [hn]; exact_mod_cast hnpos
  have ha0 : 0 < a := by rw [ha]; exact_mod_cast hApos
  -- the spectral bound
  have hR : ∀ g (x y : EuclideanSpace ℂ G), inner ℂ (PFHelp.rightReg G g x) (PFHelp.rightReg G g y) = inner ℂ (x) (y) := by
    intro g x y
    simp only [PiLp.inner_apply, PFHelp.rightReg_apply]
    exact Equiv.sum_comp (Equiv.mulRight g) (fun i => inner ℂ (x i) (y i))
  have hT : ∀ g x, PFHelp.convOp A (PFHelp.rightReg G g x) = PFHelp.rightReg G g (PFHelp.convOp A x) := by
    intro g x
    ext z
    simp only [PFHelp.convOp_apply, PFHelp.rightReg_apply]
    conv_rhs => rw [← Equiv.sum_comp (Equiv.mulRight g)]
    refine Finset.sum_congr rfl (fun y _ => ?_)
    simp only [Equiv.coe_mulRight, PFHelp.kern, mul_inv_rev, mul_assoc, mul_inv_cancel_left]
  have hfix : ∀ v, (∀ g, PFHelp.rightReg G g v = v) → PFHelp.convOp A v = 0 := by
    intro v hv
    have hc : ∀ y, v y = v 1 := by
      intro y
      have := congrArg (fun f : EuclideanSpace ℂ G => f 1) (hv y)
      simpa [PFHelp.rightReg_apply] using this
    ext z
    simp only [PFHelp.convOp_apply, hc, ← Finset.sum_mul]
    rw [← Complex.ofReal_sum, PFHelp.kern_sum]
    simp
  have hC : ∀ (d : ℕ) (u : Fin d → EuclideanSpace ℂ G), Orthonormal ℂ u →
      ∑ j, ‖PFHelp.convOp A (u j)‖ ^ 2 ≤ n * a - a ^ 2 := by
    intro d u hu
    let k : G → EuclideanSpace ℂ G := fun x => WithLp.toLp 2 (fun y => (PFHelp.kern A x y : ℂ))
    have hk : ∀ x f, PFHelp.convOp A f x = inner ℂ (k x) (f) := by
      intro x f
      simp only [PFHelp.convOp_apply, PiLp.inner_apply, k]
      refine Finset.sum_congr rfl (fun y _ => ?_)
      simp [inner, mul_comm]
    have hknorm : ∀ x, ‖k x‖ ^ 2 = a - a ^ 2 / n := by
      intro x
      rw [EuclideanSpace.norm_sq_eq, ha, hn, ← PFHelp.kern_sq_sum A x]
      refine Finset.sum_congr rfl (fun y _ => ?_)
      simp [k, Complex.norm_real]
    calc ∑ j, ‖PFHelp.convOp A (u j)‖ ^ 2 = ∑ x, ∑ j, ‖inner ℂ (u j) (k x)‖ ^ 2 := by
          simp only [EuclideanSpace.norm_sq_eq, hk]
          rw [Finset.sum_comm]
          simp only [norm_inner_symm]
      _ ≤ ∑ x : G, ‖k x‖ ^ 2 := Finset.sum_le_sum (fun x _ => Orthonormal.sum_inner_products_le (k x) hu)
      _ = n * a - a ^ 2 := by
          simp only [hknorm, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← hn]
          field_simp
  let ind : EuclideanSpace ℂ G := WithLp.toLp 2 (fun y => if y ∈ A then (1 : ℂ) else 0)
  have key := PFHelp.spectral_bound m hm (PFHelp.rightReg G) hR (PFHelp.convOp A) hT hfix _ hC ind
  have hind : ‖ind‖ ^ 2 = a := by
    rw [EuclideanSpace.norm_sq_eq]
    simp only [ind]
    rw [ha]
    simp [apply_ite (fun z : ℂ => ‖z‖ ^ 2), Finset.sum_ite_mem]
  have hval : ∀ x ∈ A, PFHelp.convOp A ind x = -((a / n * a : ℝ) : ℂ) := by
    intro x hx
    simp only [PFHelp.convOp_apply, ind, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_mem, Finset.univ_inter]
    have : ∀ y ∈ A, PFHelp.kern A x y = -(a / n) := by
      intro y hy
      have hxy : x * y⁻¹ ∉ A := by
        intro h
        have := hA _ h y hy
        rw [inv_mul_cancel_right] at this
        exact this hx
      simp only [PFHelp.kern, hxy, ↓reduceIte, zero_sub]
      rfl
    rw [Finset.sum_congr rfl (fun y hy => by rw [this y hy])]
    simp [ha]
    ring
  have hlow : a * (a / n * a) ^ 2 ≤ ‖PFHelp.convOp A ind‖ ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq]
    calc a * (a / n * a) ^ 2 = ∑ x ∈ A, ‖PFHelp.convOp A ind x‖ ^ 2 := by
          rw [Finset.sum_congr rfl (fun x hx => by rw [hval x hx])]
          simp only [norm_neg, Complex.norm_real, Real.norm_eq_abs, sq_abs, Finset.sum_const,
            nsmul_eq_mul, ← ha]
      _ ≤ ∑ x, ‖PFHelp.convOp A ind x‖ ^ 2 :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
            (fun _ _ _ => sq_nonneg _)
  rw [hind] at key
  have h1 : (m : ℝ) * (a * (a / n * a) ^ 2) ≤ (n * a - a ^ 2) * a :=
    le_trans (mul_le_mul_of_nonneg_left hlow (Nat.cast_nonneg _)) key
  have h2 : (m : ℝ) * a ^ 3 * a ^ 2 ≤ n ^ 2 * (n - a) * a ^ 2 := by
    have : (m : ℝ) * (a * (a / n * a) ^ 2) = (m : ℝ) * a ^ 3 * a ^ 2 / n ^ 2 := by
      field_simp
    rw [this, div_le_iff₀ (by positivity)] at h1
    nlinarith
  have h3 : (m : ℝ) * a ^ 3 ≤ n ^ 2 * (n - a) := le_of_mul_le_mul_right h2 (by positivity)
  have h6 : 0 < n ^ 2 * a := by positivity
  have h4 : (m : ℝ) * a ^ 3 < n ^ 3 := by nlinarith [h6]
  have h5 : ((A.card ^ 3 * m : ℕ) : ℝ) < ((Fintype.card G ^ 3 : ℕ) : ℝ) := by
    push_cast; rw [← ha, ← hn]; linarith
  exact_mod_cast h5

/-- Erdős's sum-free subset theorem. Every nonempty finite set `S` of nonzero integers
has a sum-free subset `T` (no `a + b` with `a`, `b` in `T`, repeats allowed, lies in `T`)
holding more than a third of the members of `S`. -/
theorem erdos_sum_free_subset_gt_third (S : Finset ℤ) (hS : S.Nonempty)
    (h0 : ∀ s ∈ S, s ≠ 0) :
    ∃ T ⊆ S, (∀ a ∈ T, ∀ b ∈ T, a + b ∉ T) ∧ S.card < 3 * T.card := by
  classical
  set M : ℕ := ∏ s ∈ S, s.natAbs with hM
  have hMpos : 0 < M := Finset.prod_pos (fun s hs => Int.natAbs_pos.mpr (h0 s hs))
  set k : ℕ := M - 1 with hk
  have hkM : k + 1 = M := by omega
  have : NeZero (3 * k + 2) := ⟨by omega⟩
  have hunit : ∀ s ∈ S, ∃ q : ZMod (3 * k + 2), (s : ZMod (3 * k + 2)) * q = 1 := by
    intro s hs
    have hdvd : (s.natAbs : ℤ) ∣ (M : ℤ) :=
      Int.natCast_dvd_natCast.mpr (Finset.dvd_prod_of_mem _ hs)
    obtain ⟨q, hq⟩ : s ∣ (M : ℤ) := Int.natAbs_dvd.mp hdvd
    refine ⟨((3 * q : ℤ) : ZMod (3 * k + 2)), ?_⟩
    have h1 : ((s * (3 * q) : ℤ) : ZMod (3 * k + 2)) = 1 := by
      rw [show s * (3 * q) = 3 * (M : ℤ) by rw [hq]; ring, ← hkM]
      have h2 : ((3 * k + 2 : ℕ) : ZMod (3 * k + 2)) = 0 := ZMod.natCast_self _
      push_cast at h2 ⊢
      linear_combination h2
    rw [← Int.cast_mul]; exact h1
  let I : Finset (ZMod (3 * k + 2)) := (Finset.Icc (k + 1) (2 * k + 1)).image (fun n : ℕ => (n : ZMod (3 * k + 2)))
  have hI : ∀ z : ZMod (3 * k + 2), z ∈ I ↔ k + 1 ≤ z.val ∧ z.val ≤ 2 * k + 1 := by
    intro z
    simp only [I, Finset.mem_image, Finset.mem_Icc]
    constructor
    · rintro ⟨n, ⟨h1, h2⟩, rfl⟩
      rw [ZMod.val_natCast_of_lt (by omega)]
      exact ⟨h1, h2⟩
    · rintro ⟨h1, h2⟩
      exact ⟨z.val, ⟨h1, h2⟩, ZMod.natCast_zmod_val z⟩
  have hIcard : I.card = k + 1 := by
    rw [Finset.card_image_of_injOn]
    · simp; omega
    · intro a ha b hb hab
      simp only [Finset.coe_Icc, Set.mem_Icc] at ha hb
      have := congrArg ZMod.val hab
      simp only at this
      rwa [ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega)] at this
  have hIfree : ∀ u ∈ I, ∀ v ∈ I, u + v ∉ I := by
    intro u hu v hv huv
    rw [hI] at hu hv huv
    rw [ZMod.val_add] at huv
    by_cases hlt : u.val + v.val < 3 * k + 2
    · rw [Nat.mod_eq_of_lt hlt] at huv; omega
    · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)] at huv; omega
  let T : ZMod (3 * k + 2) → Finset ℤ := fun x => S.filter (fun s => x * (s : ZMod (3 * k + 2)) ∈ I)
  have hsum : ∑ x, (T x).card = S.card * (k + 1) := by
    simp only [T, Finset.card_filter]
    rw [Finset.sum_comm]
    rw [Finset.card_eq_sum_ones, Finset.sum_mul]
    refine Finset.sum_congr rfl (fun s hs => ?_)
    obtain ⟨q, hq⟩ := hunit s hs
    have hbij : Function.Bijective (fun x : ZMod (3 * k + 2) => x * (s : ZMod (3 * k + 2))) := by
      constructor
      · intro x y hxy
        simp only at hxy
        calc x = x * s * q := by rw [mul_assoc, hq, mul_one]
          _ = y * s * q := by rw [hxy]
          _ = y := by rw [mul_assoc, hq, mul_one]
      · intro y
        exact ⟨y * q, by simp only; rw [mul_assoc, mul_comm q, hq, mul_one]⟩
    rw [Fintype.sum_bijective _ hbij (fun x => if x * (s : ZMod (3 * k + 2)) ∈ I then 1 else 0)
      (fun y => if y ∈ I then 1 else 0) (fun x => rfl)]
    rw [Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter, hIcard]
    simp
  by_contra hcon
  push Not at hcon
  have hle : ∀ x, 3 * (T x).card ≤ S.card := by
    intro x
    apply hcon (T x) (Finset.filter_subset _ _)
    intro a ha b hb hab
    simp only [T, Finset.mem_filter] at ha hb hab
    apply hIfree _ ha.2 _ hb.2
    have := hab.2
    push_cast at this
    rwa [mul_add] at this
  have h3 : 3 * ∑ x, (T x).card ≤ (3 * k + 2) * S.card := by
    rw [Finset.mul_sum]
    calc ∑ x, 3 * (T x).card ≤ ∑ _x : ZMod (3 * k + 2), S.card := Finset.sum_le_sum (fun x _ => hle x)
      _ = (3 * k + 2) * S.card := by simp [ZMod.card]
  rw [hsum] at h3
  have := hS.card_pos
  nlinarith

/-- Frobenius's bound. For a prime `p`, every nontrivial irreducible finite-dimensional
complex representation of `PSL(2, p)` has dimension at least `(p - 1)/2`. -/
theorem psl_two_irreducible_dim_ge_half_pred (p : ℕ) [Fact p.Prime]
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ PSL(2, ZMod p) V) (hirr : ρ.IsIrreducible) (hnt : ρ ≠ 1) :
    (p - 1) / 2 ≤ Module.finrank ℂ V := by
  classical
  have hp : p.Prime := Fact.out
  let ρ' : SL(2, ZMod p) →* Module.End ℂ V := ρ.comp (QuotientGroup.mk' _)
  have hUt : ∀ t : ZMod p, PFHelp.U t = PFHelp.U (1 : ZMod p) ^ t.val := by
    intro t; rw [PFHelp.U_pow, ZMod.natCast_zmod_val]
  set A := ρ' (PFHelp.U 1) with hAdef
  have hA : A ≠ 1 := by
    intro h
    apply hnt
    have htriv := PFHelp.hom_trivial ρ' (fun t => by rw [hUt, map_pow, ← hAdef, h, one_pow])
    refine MonoidHom.ext (fun q => ?_)
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    exact htriv g
  have hAp : A ^ p = 1 := by
    rw [hAdef, ← map_pow, PFHelp.U_pow, ZMod.natCast_self, PFHelp.U_zero, map_one]
  set Q : Module.End ℂ V := ∑ i ∈ Finset.range p, A ^ i with hQ
  have hQA : Q * (A - 1) = 0 := by rw [hQ, geom_sum_mul, hAp, sub_self]
  have hcomm : Q * A = A * Q := by
    rw [hQ, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => (pow_mul_comm' A i))
  obtain ⟨v, hv⟩ : ∃ v, A v ≠ v := by
    by_contra h
    push Not at h
    exact hA (LinearMap.ext (fun v => by simpa using h v))
  have hK : ∀ x ∈ LinearMap.ker Q, A x ∈ LinearMap.ker Q := by
    intro x hx
    rw [LinearMap.mem_ker] at hx ⊢
    rw [← Module.End.mul_apply, hcomm, Module.End.mul_apply, hx, map_zero]
  have hnontriv : Nontrivial (LinearMap.ker Q) := by
    refine ⟨⟨⟨A v - v, ?_⟩, 0, ?_⟩⟩
    · rw [LinearMap.mem_ker]
      have := congrArg (fun f : Module.End ℂ V => f v) hQA
      simpa [Module.End.mul_apply] using this
    · intro h
      apply hv
      have := congrArg Subtype.val h
      simpa [sub_eq_zero] using this
  obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue (A.restrict hK)
  obtain ⟨w, hw⟩ := hμ.exists_hasEigenvector
  have hAw : A (w : V) = μ • (w : V) := by
    have := congrArg Subtype.val hw.apply_eq_smul
    simpa using this
  have hw0 : (w : V) ≠ 0 := by
    intro h; exact hw.2 (Subtype.ext h)
  have hQw : Q (w : V) = 0 := w.2
  have hpow : ∀ n : ℕ, (A ^ n) (w : V) = μ ^ n • (w : V) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, hAw, smul_smul, pow_succ]
  have hμp : μ ^ p = 1 := by
    have h1 := hpow p
    rw [hAp, Module.End.one_apply] at h1
    have h2 : (μ ^ p - 1) • (w : V) = 0 := by rw [sub_smul, ← h1, one_smul, sub_self]
    rcases smul_eq_zero.mp h2 with h | h
    · exact sub_eq_zero.mp h
    · exact absurd h hw0
  have hμ1 : μ ≠ 1 := by
    intro h1
    have : Q (w : V) = (p : ℂ) • (w : V) := by
      show (∑ i ∈ Finset.range p, A ^ i) (w : V) = _
      rw [LinearMap.sum_apply]
      simp_rw [hpow, h1, one_pow, one_smul, Finset.sum_const, Finset.card_range]
      rw [Nat.cast_smul_eq_nsmul]
    rw [hQw] at this
    rcases smul_eq_zero.mp this.symm with h | h
    · exact hp.ne_zero (by exact_mod_cast h)
    · exact hw0 h
  have horder : orderOf μ = p := orderOf_eq_prime hμp hμ1
  have hinj : Function.Injective (fun c : ZMod p => μ ^ c.val) := by
    intro c d hcd
    simp only at hcd
    exact ZMod.val_injective _
      ((IsPrimitiveRoot.iff_orderOf.mpr horder).pow_inj (ZMod.val_lt c) (ZMod.val_lt d) hcd)
  have heig : ∀ (a : ZMod p) (ha : a ≠ 0),
      A.HasEigenvector (μ ^ (a ^ 2).val) (ρ' (PFHelp.D a ha)⁻¹ (w : V)) := by
    intro a ha
    have hgrp : PFHelp.U 1 * (PFHelp.D a ha)⁻¹ = (PFHelp.D a ha)⁻¹ * PFHelp.U (a ^ 2) := by
      rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, PFHelp.D_mul_U, mul_inv_cancel_right]
    rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
    refine ⟨?_, ?_⟩
    · rw [hAdef, ← Module.End.mul_apply, ← map_mul, hgrp, map_mul, Module.End.mul_apply,
        hUt (a ^ 2), map_pow, ← hAdef, hpow, map_smul]
    · intro h
      apply hw0
      have : ρ' (PFHelp.D a ha) (ρ' (PFHelp.D a ha)⁻¹ (w : V)) = (w : V) := by
        rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
      rw [← this, h, map_zero]
  set Sq : Finset (ZMod p) := (Finset.univ.filter (fun a : ZMod p => a ≠ 0)).image (fun a => a ^ 2)
    with hSq
  have hch : ∀ c : Sq, ∃ a : ZMod p, ∃ ha : a ≠ 0, a ^ 2 = c.1 := by
    intro c
    obtain ⟨a, ha, hac⟩ := Finset.mem_image.mp c.2
    exact ⟨a, (Finset.mem_filter.mp ha).2, hac⟩
  choose f hf hfc using hch
  have hli : LinearIndependent ℂ (fun c : Sq => ρ' (PFHelp.D (f c) (hf c))⁻¹ (w : V)) := by
    apply Module.End.eigenvectors_linearIndependent' A (fun c : Sq => μ ^ (c.1).val)
      (hinj.comp Subtype.val_injective)
    intro c
    have := heig (f c) (hf c)
    rwa [hfc c] at this
  have hcard : Sq.card ≤ Module.finrank ℂ V := by
    have := hli.fintype_card_le_finrank
    simpa using this
  have hsq : p - 1 ≤ 2 * Sq.card := by
    have h1 : (Finset.univ.filter (fun a : ZMod p => a ≠ 0)).card = p - 1 := by
      rw [Finset.filter_ne', Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
        ZMod.card]
    rw [← h1]
    apply Finset.card_le_mul_card_image
    intro b hb
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hb
    calc (Finset.filter (fun a => a ^ 2 = y ^ 2) (Finset.univ.filter (fun a : ZMod p => a ≠ 0))).card
        ≤ ({y, -y} : Finset (ZMod p)).card := by
          apply Finset.card_le_card
          intro a ha
          rw [Finset.mem_filter] at ha
          rcases sq_eq_sq_iff_eq_or_eq_neg.mp ha.2 with h | h <;> simp [h]
      _ ≤ 2 := Finset.card_le_two
  omega

-- The middle third {3, 4, 5} of Z mod 9 is sum-free.
example : ∀ a ∈ ({3, 4, 5} : Finset (ZMod 9)), ∀ b ∈ ({3, 4, 5} : Finset (ZMod 9)),
    a + b ∉ ({3, 4, 5} : Finset (ZMod 9)) := by decide

-- The closed middle third {3, 4, 5, 6} of Z mod 9 is not: 3 + 3 = 6.
example : ¬ ∀ a ∈ ({3, 4, 5, 6} : Finset (ZMod 9)), ∀ b ∈ ({3, 4, 5, 6} : Finset (ZMod 9)),
    a + b ∉ ({3, 4, 5, 6} : Finset (ZMod 9)) := by decide

-- The five odd residues of Z mod 10 are sum-free, beating the middle third's 3.
example : ∀ a ∈ ({1, 3, 5, 7, 9} : Finset (ZMod 10)), ∀ b ∈ ({1, 3, 5, 7, 9} : Finset (ZMod 10)),
    a + b ∉ ({1, 3, 5, 7, 9} : Finset (ZMod 10)) := by decide

-- Erdős with p = 101 on ten Fibonacci numbers: 340 hits in the block 34..67 over x = 1..100.
example : ((Finset.Ico 1 101).sum fun x =>
    (({1, 2, 3, 5, 8, 13, 21, 34, 55, 89} : Finset ℕ).filter
      fun b => x * b % 101 ∈ Finset.Icc 34 67).card) = 340 := by decide

-- The multiplier x = 12 keeps 3, 5, 13, 21, 55, 89, and they are sum-free.
example : (({1, 2, 3, 5, 8, 13, 21, 34, 55, 89} : Finset ℕ).filter
    fun b => 12 * b % 101 ∈ Finset.Icc 34 67) = {3, 5, 13, 21, 55, 89} := by decide
example : ∀ a ∈ ({3, 5, 13, 21, 55, 89} : Finset ℤ), ∀ b ∈ ({3, 5, 13, 21, 55, 89} : Finset ℤ),
    a + b ∉ ({3, 5, 13, 21, 55, 89} : Finset ℤ) := by decide

-- The exhaustive best subset of the ten, 1, 3, 5, 13, 21, 55, 89, is sum-free.
example : ∀ a ∈ ({1, 3, 5, 13, 21, 55, 89} : Finset ℤ),
    ∀ b ∈ ({1, 3, 5, 13, 21, 55, 89} : Finset ℤ),
    a + b ∉ ({1, 3, 5, 13, 21, 55, 89} : Finset ℤ) := by decide

-- PSL(2, 101) has 101 (101^2 - 1)/2 = 515,100 elements, and (101 - 1)/2 = 50.
example : 101 * (101 ^ 2 - 1) / 2 = 515100 ∧ (101 - 1) / 2 = 50 := by norm_num

-- The squares a^2 mod 101 for a = 1..100 take 50 distinct values.
set_option maxRecDepth 20000 in
example : ((Finset.Ico 1 101).image fun a => a * a % 101).card = 50 := by decide

-- Gowers's cap for PSL(2, 101) with m = 50: 139,819 fits under 515,100 / 50^(1/3), 139,820 does not.
example : 139819 ^ 3 * 50 < 515100 ^ 3 ∧ ¬ (139820 ^ 3 * 50 < 515100 ^ 3) := by norm_num

-- The coset of the upper-triangular subgroup has 515,100 / 102 = 5,050 elements.
example : 515100 / 102 = 5050 ∧ 515100 % 102 = 0 := by norm_num

#print axioms product_free_card_cube_mul_min_dim_lt_card_cube
#print axioms erdos_sum_free_subset_gt_third
#print axioms psl_two_irreducible_dim_ge_half_pred
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'PFHelp.finrank_ge_of_no_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.spectral_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.rightReg_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.convOp_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.count_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.kern_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.kern_sq_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.U_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.L_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.W_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.D_coe' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.U_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.U_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.U_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.L_mul_W' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.D_mul_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.decomp' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.L_one_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.L_neg_mul_L' depends on axioms: [propext, Classical.choice, Quot.sound]
'PFHelp.hom_trivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'product_free_card_cube_mul_min_dim_lt_card_cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'erdos_sum_free_subset_gt_third' depends on axioms: [propext, Classical.choice, Quot.sound]
'psl_two_irreducible_dim_ge_half_pred' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: a bigger PSL.** Change `for p in (5, 7):` to `for p in (5, 7, 11):`. The run takes about 8 seconds. PSL(2, 11) has order 660 and 8 classes. Counting alone now allows 46 dimension lists, so only Frobenius's bound fixes m at 5 or more. The coset holds 55 = 660/12 and is product-free; top/trace is 0.0909, under 1/m = 0.2000.
> - **Guess first: a set that fills the residues.** Set `B, p, k = list(range(1, 11)), 11, 3`. Every multiplier keeps exactly 4, because 1 to 10 are all the nonzero residues mod 11. The exhaustive best is 5, the odd numbers, so the assert expecting 7 stops the run.
> - **Guess first: a larger prime.** Add `100003` to the cap loop. The cap share falls to 2.7%, with m at least 50,001.
> - **Guess first: close the window.** Change `3 * x < 2 * n` to `3 * x <= 2 * n` in `middle`. Z mod 9 gets 3, 4, 5, 6, and the first assert stops the run.

---

## The usual mistake

> [!warning]
> **Reading Gowers's cap as the size of the largest product-free set.** It is only a ceiling. For PSL(2, 101) the cap is 139,820, but the best set this card can build, a coset, has 5,050. The truth lies somewhere between, and the cap proves only that the share tends to zero.
>
> - **Taking (p − 1)/2 as the exact m.** It is a lower bound. For $`A_5`$ = PSL(2, 5) it gives 2, but m = 3; the cap with 2 is 47.6, with 3 it is 41.6.
> - **Forgetting a = b.** The set 3, 4, 5, 6 in Z mod 9 looks like a middle third, but 3 + 3 = 6.
> - **Expecting Gowers to help in an abelian group.** With m = 1 the cap on Z mod 9 is 9.0: no information.
> - **Using any prime in Erdős's argument.** With 97 = 3 × 32 + 1 the average is 3.3333, exactly a third, so "more than a third" is lost.

---

## Where you meet it in real life

- **Schur's colouring theorem (1916).** Colour 1 to N with a fixed number of colours. For N large enough some colour holds x, y and x + y: the numbers cannot be split into few sum-free sets. Schur used this to show that Fermat's equation has solutions with x, y and z nonzero mod every large prime.
- **Expander networks.** A random walk on a quasirandom group spreads out fast, for the same reason as Step 4: no small piece can hold the walker's imbalance. Such groups are one source of the sparse, well-connected networks in [Expanders](../../14-Applied%20and%20computational/07-Network%20Science%20and%20Spectral%20Graphs/07-expanders-and-mixing.md).
- **A question about all finite groups.** Babai and Sós asked whether every finite group has a product-free set of some fixed positive share. Abelian groups do, by the middle third. Gowers's 2008 paper answered no, using PSL(2, p).
- **Mixing of products.** In PSL(2, 101), take any three sets of more than 139,820 elements each: some product of a member of the first and a member of the second lies in the third.

> **Say it back**
> A sum-free set never contains the sum of two of its members; a product-free set never contains the product. In Z mod n the middle third works, and Erdős's random multiplier moves more than a third of any set of nonzero integers into such a window. In other groups the number m, the smallest dimension of a nontrivial irreducible representation, controls products: each large eigenvalue of the convolution operator repeats m times, so products spread evenly. A product-free set then has fewer than n/m^(1/3) members. PSL(2, p) has m at least (p − 1)/2, so for p = 101 the cap is 139,820 of 515,100, and the share falls to zero as p grows.

---

## What this builds on

- [Finite simple groups in outline](06-finite-simple-groups-in-outline.md): PSL(2, p) is simple, which Step 6 needs to keep ρ(u) away from the identity.
- [Commuting probability and random generation](09-commuting-probability-and-random-generation.md): another count of how random elements behave, through the class count that Step 7 also uses.
- [Schur's lemma and orthogonality](../../03-Algebra/12-Group%20Representations/02-schurs-lemma-and-character-orthogonality.md): irreducible pieces and how a representation splits into them, used in Step 4.
- [Character tables](../../03-Algebra/12-Group%20Representations/03-character-tables.md): the class count and the sum of squared dimensions that pin down $`A_5`$'s m = 3.
- [The probabilistic method](../../09-Probability%20and%20statistics/14-Random%20Graphs%20and%20the%20Probabilistic%20Method/03-probabilistic-method.md): some choice beats the average, the engine of Erdős's multiplier.
- [Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md): the abelian case, where every piece has dimension 1 and m = 1.

## Where this goes next

- [Amenable groups](../../23-Differential%20geometry%20and%20Lie%20groups/10-Lie%20and%20Topological%20Groups%20in%20Depth/09-amenable-groups-folner-sets-and-kesten.md): infinite groups where an invariant average exists, and the free group, where random walks escape as fast as a quasirandom group mixes.
- [Growth of groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/07-growth-of-groups.md): counting how fast products of a generating set fill a group.

The question this card leaves open: how large is the largest product-free set in PSL(2, p)? Kedlaya's construction gives at least a constant times n/√(p + 1), about n^(5/6), and Gowers's cap allows at most n/m^(1/3), about n^(8/9); the gap between them is open as of 2026-11-30.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Gowers, W. T. "Quasirandom groups." *Combinatorics, Probability and Computing* 17 (2008), 363–387. [doi:10.1017/S0963548307008826](https://doi.org/10.1017/S0963548307008826). Defines quasirandom groups, proves the product-free bound and answers the question of Babai and Sós.
- Alon, Noga, and Joel H. Spencer. *The Probabilistic Method*, 4th ed. Wiley, 2016. [Publisher page](https://www.wiley.com/en-us/The+Probabilistic+Method%2C+4th+Edition-p-9781119061953). Chapter 1 proves Erdős's sum-free subset theorem by the random multiplier.
- Davidoff, Giuliana, Peter Sarnak and Alain Valette. *Elementary Number Theory, Group Theory and Ramanujan Graphs*. Cambridge University Press, 2003. [doi:10.1017/CBO9780511615825](https://doi.org/10.1017/CBO9780511615825). A chapter on the representation theory of PSL(2, q) gives the smallest dimensions, (q − 1)/2 or (q + 1)/2.
- Kedlaya, Kiran S. "Product-free subsets of groups, then and now." *Communicating Mathematics*, Contemporary Mathematics 479 (2009), 169–177. [doi:10.1090/conm/479/09350](https://doi.org/10.1090/conm/479/09350). Reviews the coset construction, the author's 1997 lower bound of a constant times n over the square root of a subgroup's index, and its gap to Gowers's bound: about n^(5/6) against n^(8/9) for PSL(2, p).
