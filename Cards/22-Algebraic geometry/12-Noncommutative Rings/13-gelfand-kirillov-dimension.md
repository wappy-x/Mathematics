# Gelfand-Kirillov dimension: measuring a finitely generated algebra over a field by how fast its words grow, so a polynomial ring in n variables has dimension n

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Gelfand-Kirillov dimension

---

## General Overview

Take two letters, x and y, and write every word of length at most 10: the empty word, x, y, xx, xy, yx, yy, and so on. There are 2,047 of them. Now let the letters commute, so that xy and yx are the same thing. The words collapse to the monomials $`x^a y^b`$ with $`a + b \le 10`$, and only 66 are left.

Push the length from 10 to 20. The 2,047 roughly doubles with each extra letter. The 66 becomes 231: it grows like a square. The commuting letters live in a 2-dimensional world, the plane, and the count says so through its exponent.

This card turns that exponent into a measurement. It works for any algebra built from finitely many generators, commutative or not. For the polynomial ring $`k[x, y]`$ it gives 2, as the plane should. For the 2 by 2 matrices over $`k[x]`$ it gives 1: the matrix entries add a constant factor, 4, but no new direction. For the free algebra on two letters, where nothing commutes, it gives infinity.

**The Gelfand-Kirillov dimension of a finitely generated algebra is the exponent $`\gamma`$ in "the span of words of length at most n grows like $`n^\gamma`$": it does not depend on the generators chosen, it equals the usual dimension for commutative algebras, so a polynomial ring in N variables has dimension N, and by Bergman's gap theorem no algebra has a value strictly between 1 and 2.**

**What kind of fact this is:** a definition, with theorems. The three example values, the independence from the generators, and the gap between 0 and 1 are proved on this card in Why it works. Equality with Krull dimension, the rule for adding a variable, and Bergman's gap are stated with their source; the code shows evidence for the gap on 4,096 small cases.

### The picture: the exponent, read off as n grows

```mermaid
%%{init: {"theme": "base", "themeVariables": {"xyChart": {"backgroundColor": "#fffaf0", "titleColor": "#1d1d1d", "xAxisLabelColor": "#1d1d1d", "xAxisTitleColor": "#1d1d1d", "xAxisTickColor": "#1d1d1d", "xAxisLineColor": "#1d1d1d", "yAxisLabelColor": "#1d1d1d", "yAxisTitleColor": "#1d1d1d", "yAxisTickColor": "#1d1d1d", "yAxisLineColor": "#1d1d1d", "plotColorPalette": "#e76f51, #2a9d8f, #264653"}}}}%%
xychart-beta
    title "Estimates of the growth exponent"
    x-axis "n, the longest word length" [2, 4, 8, 16, 32, 64, 128, 256, 512, 1024]
    y-axis "estimated exponent (a pure number)" 1 --> 3.2
    line [2.5850, 1.9534, 1.8306, 1.8143, 1.8264, 1.8445, 1.8619, 1.8771, 1.8898, 1.9004]
    line [1.3219, 1.5850, 1.7655, 1.8745, 1.9349, 1.9668, 1.9833, 1.9916, 1.9958, 1.9979]
    line [3.1699, 2.0437, 1.6815, 1.5056, 1.4022, 1.3343, 1.2861, 1.2502, 1.2223, 1.2000]
```

Orange: $`\log \dim V^n / \log n`$ for $`k[x, y]`$, creeping toward 2. Green: the doubling slope for $`k[x, y]`$, $`\log_2`$ of $`\dim V^{2n} / \dim V^n`$, which reaches 2 much faster. Dark blue: $`\log \dim V^n / \log n`$ for $`M_2(k[x])`$, sliding down toward 1. Both checks print every point.

---

## The formula

Notation in use. The field $`k`$ is the number system of the coefficients; the counts on this card are the same for every field, and the code works over the field with 1,000,003 elements. An **algebra** $`A`$ over $`k`$ is a ring that is also a vector space over $`k`$, with multiplication linear in each factor. It need not be commutative: $`ab`$ and $`ba`$ may differ ([Modules over a noncommutative ring](01-bimodules-and-tensor-products-over-noncommutative-rings.md)). $`A`$ is **finitely generated** when finitely many members $`a_1, \dots, a_m`$, the **generators**, give every member by sums of products.

New on this card: the generating space $`V`$, its powers $`V^n`$, the growth function $`d_V(n)`$ and $`\mathrm{GKdim}\, A`$.

- $`V`$ is the span of 1 and the generators: all combinations $`c_0 + c_1 a_1 + \dots + c_m a_m`$ with $`c_i`$ in $`k`$.
- $`V^n`$ is the span of all products of n members of $`V`$. Because 1 is in $`V`$, it is the span of all words of length at most n in the generators.
- $`d_V(n) = \dim_k V^n`$ counts the independent words of length at most n.

```math
\mathrm{GKdim}\, A \;=\; \limsup_{n \to \infty} \frac{\log d_V(n)}{\log n}
```

**Read it aloud:** the Gelfand-Kirillov dimension is the eventual ceiling of the log of the word count divided by the log of the length.

The ratio $`\log d / \log n`$ answers "which power of n is d?": if $`d = n^2`$ exactly, the ratio is 2. The **limsup** (limit superior) is the largest value the ratio keeps returning to as n grows; when the ratio settles on a limit, the limsup is that limit. Log is the natural log, but any base gives the same ratio.

For the three examples, with n = 10:

```math
d(n) = \frac{(n+1)(n+2)}{2} = 66, \qquad d(n) = 4n + 1 = 41, \qquad d(n) = 2^{n+1} - 1 = 2047
```

for $`k[x, y]`$, $`M_2(k[x])`$ and the free algebra $`k\langle x, y\rangle`$, giving dimensions 2, 1 and $`\infty`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`k`$ | the field of coefficients | any field; the code uses the field with 1,000,003 elements | no change: the counts do not depend on $`k`$ |
| $`A`$ | a finitely generated algebra over $`k`$ | $`k[x, y]`$, $`M_2(k[x])`$, $`k\langle x, y\rangle`$ | — |
| $`a_1, \dots, a_m`$ | the generators | x, y; or the four matrix units and $`xI`$ | more generators change $`d_V`$, never the exponent |
| $`V`$; $`W`$ | the span of 1 and the generators; a second generating space | span of 1, x, y; $`W`$ adds xy | — |
| $`V^n`$ | span of all words of length at most n | polynomials of degree at most 10 | bigger as n grows |
| $`n`$; $`s`$; $`N`$ | the word length; a fixed length with $`W \subseteq V^s`$; a number of variables or letters | 10; 2; 2 | the ratio moves toward the exponent |
| $`d_V(n)`$; $`c(n)`$ | $`\dim_k V^n`$, the independent word count; in a monomial algebra, the nonzero words of length exactly n | 66, 41, 2047; 15 when yx = 0, n = 14 | — |
| $`\log`$, $`\limsup`$ | natural log; the eventual ceiling of a sequence | $`\log 66 / \log 10 = 1.8195`$ | — |
| $`\mathrm{GKdim}\, A`$; $`\gamma`$ | the Gelfand-Kirillov dimension; the exponent it measures, when $`d_V(n)`$ grows like $`n^\gamma`$ | 2, 1, $`\infty`$ | — |
| $`E_{ij}`$, $`I`$ | the matrix unit with 1 in row i, column j; the identity | $`E_{11} + E_{22} = I`$ | — |
| $`M_2(R)`$, $`T`$ | 2 by 2 matrices over a ring R; the upper triangular ones | $`M_2(k[x])`$; $`T[x]`$ | — |
| $`k\langle x, y\rangle`$ | the free algebra: words in x and y, nothing commutes | 2,047 words up to length 10 | — |

### When it holds

- **Finitely many generators.** The definition needs a finite-dimensional $`V`$. For an algebra with no finite generating set, such as the rational functions $`k(x)`$, the dimension is defined as the supremum (least upper bound) of the values of its finitely generated subalgebras.
- **1 belongs to $`V`$.** Without it, $`V^n`$ holds only words of length exactly n. For $`k[x, y]`$ that is 11 monomials at n = 10, and the ratio drifts to 1, not 2.
- **Count the span, not the words.** Words that are equal in $`A`$, or that are combinations of other words, count once or not at all. Counting raw words gives 2,047 for $`k[x, y]`$ and calls it infinite.
- **A limsup, not a value at one n.** At n = 10 the ratio for $`k[x, y]`$ is 1.8195; at a million it is still 1.9498. The exponent is where it heads, not where it is.
- **The limsup, not the limit.** For some algebras the ratio swings forever between two values; the definition takes the upper one. For every example on this card the ratio has a limit.

---

## Why it works

### Step 0: a power law does not care about a constant stretch

Changing the generators changes the counts. Using 1, x, y and xy for $`k[x, y]`$ gives $`(n+1)^2`$ words up to length n, 121 at n = 10, not 66. But both counts grow like $`n^2`$.

The reason is a stretch: every new generator is a word of bounded length in the old ones. So n new letters are at most a fixed multiple of n old ones. A power law $`n^\gamma`$ turns a stretch $`n \mapsto 2n`$ into a factor $`2^\gamma`$, and a constant factor vanishes from the ratio $`\log d / \log n`$ in the limit. The exponent survives; the constant does not.

### Step 1: the polynomial ring in two variables has dimension 2

Take $`V`$ spanned by 1, x and y. A word of length at most n multiplies to a monomial $`x^a y^b`$ with $`a + b \le n`$, because the letters commute. Every such monomial is a word. Distinct monomials are independent, since that is what a polynomial is.

So $`d_V(n)`$ counts pairs with $`a + b \le n`$. For $`a = 0`$ there are $`n + 1`$ choices of b, for $`a = 1`$ there are n, down to 1 for $`a = n`$. The sum is $`(n+1)(n+2)/2`$, which is 66 at n = 10.

Then $`\log d_V(n) = 2 \log n + \log\big((1 + 1/n)(1 + 2/n)/2\big)`$. The second term tends to $`\log(1/2)`$, a constant, so dividing by $`\log n`$ leaves 2 in the limit. The same count with N letters instead of 2 gives $`\binom{n + N}{N}`$ monomials of degree at most n, which grows like $`n^N / N!`$: a polynomial ring in N variables has dimension N.

### Step 2: matrices over k[x] have dimension 1

Generate $`M_2(k[x])`$ by the four matrix units $`E_{11}, E_{12}, E_{21}, E_{22}`$ and $`xI`$. The units multiply by a fixed rule: $`E_{ij} E_{jl} = E_{il}`$, and $`E_{ij} E_{kl} = 0`$ when $`j \ne k`$. The letter $`xI`$ commutes with everything.

So a word with at least one matrix unit collapses to $`x^e E_{il}`$ or to 0, and it spends one letter on the unit, so the power e is at most $`n - 1`$. A word with no unit is $`x^e I`$ with $`e \le n`$. That gives the 4 units times n powers $`1, x, \dots, x^{n-1}`$, plus the single extra $`x^n I`$:

```math
d_V(n) = 4n + 1, \qquad \frac{\log(4n + 1)}{\log n} \to 1
```

At n = 10 this is 41. The matrix size multiplies the count by 4 and leaves the exponent at 1, the dimension of $`k[x]`$. This fits [Morita equivalence](05-morita-equivalence.md): $`M_2(R)`$ and $`R`$ have the same modules, and they also have the same Gelfand-Kirillov dimension.

### Step 3: the free algebra has dimension infinity

In $`k\langle x, y\rangle`$ no two different words are equal, and different words are independent by definition of the free algebra. So $`d_V(n)`$ is the number of words of length at most n: $`1 + 2 + 4 + \dots + 2^n = 2^{n+1} - 1`$, which is 2,047 at n = 10.

Since $`d_V(n) > 2^n`$, the ratio is more than $`n \log 2 / \log n`$, which grows without limit. At n = 10, 20 and 40 it is 3.3111, 4.8589 and 7.7040. No power of n keeps up with $`2^n`$, so the dimension is $`\infty`$. Any algebra containing two members that generate a free subalgebra inherits this: its dimension is infinite too.

### Step 4: the answer does not depend on the generators

Let $`W`$ be a second finite-dimensional generating space containing 1. Each of its finitely many basis members is a word in $`V`$ of some length, so $`W \subseteq V^s`$ for one fixed length s. Then $`W^n \subseteq V^{sn}`$, and $`d_W(n) \le d_V(sn)`$.

For $`k[x, y]`$, $`W`$ spanned by 1, x, y and xy sits inside $`V^2`$, and the code confirms both containments exactly: $`V^{10} \subseteq W^{10} \subseteq V^{20}`$, with dimensions $`66 \le 121 \le 231`$.

<details>
<summary>Detailed proof: the limsup over W is at most the limsup over V</summary>

From $`d_W(n) \le d_V(sn)`$, take logs and divide by $`\log n`$:

$`\displaystyle \frac{\log d_W(n)}{\log n} \;\le\; \frac{\log d_V(sn)}{\log (sn)} \cdot \frac{\log (sn)}{\log n}`$

The second factor is $`1 + \log s / \log n`$, which tends to 1. The first factor runs over the lengths $`s, 2s, 3s, \dots`$, a subsequence of all lengths, so its limsup is at most the limsup over all lengths. Hence the dimension computed with $`W`$ is at most the one computed with $`V`$.

Swap the roles: $`V \subseteq W^{s'}`$ for some length $`s'`$, so the reverse inequality holds too. The two are equal.

</details>

### Step 5: nothing lies strictly between 0 and 1

If $`V^n = V^{n+1}`$ for some n, then $`V^n \cdot V = V^n`$, so $`V^n`$ is closed under multiplication by the generators. It holds 1, so it is all of $`A`$, and $`A`$ is finite-dimensional. Then $`d_V`$ is bounded and the dimension is 0. The matrix ring $`M_2(k)`$ is like this: $`d_V(n) = 4`$ for every $`n \ge 1`$. So is the shelf's triangular ring $`T`$, and so is every finite-dimensional algebra.

Otherwise every step adds at least one new independent word, so $`d_V(n) \ge n + 1`$, and the ratio is at least $`\log(n+1)/\log n`$, which tends to 1. So the dimension is 0 or at least 1, with nothing between.

### Step 6: Bergman's gap, nothing strictly between 1 and 2

Bergman's gap theorem says the same for the next interval: no algebra has dimension strictly between 1 and 2. Krause and Lenagan prove it in chapter 2 of their book. The proof has two moves:

1. **Pass to words.** Order the words by length, then alphabetically; keep only the leading words of members of $`A`$, and get a **monomial algebra**: one defined by declaring some words zero. This keeps every $`d_V(n)`$.
2. **Count words of each length.** Let $`c(n)`$ be the number of nonzero words of length exactly n. If $`c(n) \le n`$ for some n, the surviving words are forced into eventually periodic patterns and $`c`$ stays bounded, so $`d_V(n)`$ grows linearly: dimension at most 1. Otherwise $`c(n) \ge n + 1`$ for every n, so $`d_V(n) \ge (n+1)(n+2)/2`$: dimension at least 2.

The code tests the second move on all 4,096 monomial algebras in x and y defined by forbidding any set of words of length 2 or 3. At length 14, 3,895 of them have at most 6 nonzero words and 201 have at least 15. None has 7 to 14. Forbidding yx alone gives 15 words, $`x^a y^b`$ with $`a + b = 14`$: exactly the floor n + 1. This is evidence for the gap, not a proof of it.

Above 2 the gap closes. For every real number $`r \ge 2`$ some finitely generated algebra has dimension exactly r, and Krause and Lenagan give constructions. When r is not a whole number, such an algebra cannot be commutative (Step 7).

### Step 7: for commutative algebras it is the usual dimension

For a finitely generated commutative algebra, the Gelfand-Kirillov dimension equals the Krull dimension: the length of the longest chain of prime ideals ([Dimension and tangent space](../02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md)). This is stated here with its source. The reason in outline: such an algebra contains a polynomial ring in N variables, N its Krull dimension, over which finitely many members generate everything (Noether normalisation), and those finitely many members change the count only by a constant factor.

For a graded algebra generated in degree 1, $`V^n`$ is everything of degree at most n, so $`d_V(n)`$ is the running total of the Hilbert function ([Degree](../02-Affine%20and%20Projective%20Varieties/09-degree-and-the-hilbert-polynomial.md)). The twisted cubic has $`\mathrm{HF}(t) = 3t + 1`$. Its coordinate ring, spanned by the monomials of degree 3t in two letters a and b, gives

```math
d_V(n) = \sum_{t=0}^{n} (3t + 1) = \frac{(n+1)(3n+2)}{2} = 176 \ \text{ at } n = 10
```

so the dimension is 2. That is the projective curve's dimension 1 plus one for the cone of lines through the origin over it. A Hilbert polynomial of degree $`\gamma - 1`$ always sums to a running total of degree $`\gamma`$.

Adding a commuting variable adds exactly 1: $`\mathrm{GKdim}\, A[x] = \mathrm{GKdim}\, A + 1`$, for every algebra A (stated with its source). The code shows three cases: $`k[x]`$ to $`k[x, y]`$, 1 to 2; $`M_2(k)`$ to $`M_2(k[x])`$, 0 to 1 with $`4n + 1`$; and $`T`$ to $`T[x]`$, 0 to 1 with $`3n + 1`$, 31 at n = 10.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| Monomials of degree at most 10 in x, y | $`11 \times 12 / 2`$ | 66 |
| Ratio at n = 10 | $`\log 66 / \log 10`$ | 1.8195 |
| Ratio at n = 1,000,000 | $`\log\big((10^6 + 1)(10^6 + 2)/2\big) / \log 10^6`$ | 1.9498 |
| Doubling slope at n = 1024 | $`\log_2(\dim V^{2048} / \dim V^{1024})`$ | 1.9979 |
| $`M_2(k[x])`$ at n = 10 | $`4 \times 10 + 1`$ | 41 |
| Its ratio at n = 10 | $`\log 41 / \log 10`$ | 1.6128 |
| Free algebra at n = 10 | $`2^{11} - 1`$ | 2,047 |
| Its ratio at n = 10 | $`\log 2047 / \log 10`$ | 3.3111 |
| Exponents | the limits of the three ratios | **2, 1 and ∞** |

The polynomial ring grows like the plane it describes, the matrix ring like the line under its four entries, and the free algebra faster than any power.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Count words, not their span, in $`k[x, y]`$ | 2,047 at n = 10, "infinite" | xy and yx are one monomial; only independent elements count |
| Read the exponent off one length | 1.8195 | the constant $`1/2`$ in $`n^2/2`$ still weighs on $`\log d / \log n`$ at n = 10 |
| Leave 1 out of $`V`$: words of length exactly 10 | 11, ratio 1.0414, "dimension 1" | the count of one degree misses everything shorter; the exponent drops by 1 |

---

## Code, from first principles, and it actually runs

Each algebra is a set of monomial keys with a rule for multiplying two keys: add exponents, join words, or multiply matrix units. The code builds $`V^n`$ as $`V^{n-1}`$ times $`V`$ and finds its dimension by exact row reduction over the field with 1,000,003 elements; the counts do not depend on the field. It reaches the answers by **three independent roads**: the built spans against the closed-form counts of Why it works; a second generating space $`W`$ with a different count and the same exponent, both containments checked exactly; and a count of nonzero words in all 4,096 small monomial algebras, for the gap.

### Python

```python
# Gelfand-Kirillov dimension -- the check behind the card.  Standard library only.
# An algebra is given by monomial keys and a rule that multiplies two keys.  V^n is built
# as V^(n-1) times V, and dim V^n is a rank by exact elimination over the field k = F_P.
# Roads: the built span against closed-form counts, a second generating space W, and a
# count of every monomial algebra on two letters with relations of length 2 or 3.
import math
from itertools import product
P = 1_000_003

def insert(basis, vec):                      # echelon basis: pivot key -> vector; True if new
    vec = {k: c % P for k, c in vec.items() if c % P}
    while vec:
        k = min(vec)
        if k not in basis:
            inv = pow(vec[k], P - 2, P)
            basis[k] = {kk: c * inv % P for kk, c in vec.items()}
            return True
        c = vec[k]
        for kk, b in basis[k].items():
            vec[kk] = (vec.get(kk, 0) - c * b) % P
            if vec[kk] == 0:
                del vec[kk]
    return False

def mul(a, b, rule):
    out = {}
    for ka, ca in a.items():
        for kb, cb in b.items():
            k = rule(ka, kb)
            if k is not None:
                out[k] = (out.get(k, 0) + ca * cb) % P
    return out

def spans(one, gens, rule, N, keep_one=True):    # bases of V^0, V^1, ..., V^N
    basis = {}
    insert(basis, one)
    out = [dict(basis)]
    for n in range(1, N + 1):
        new = dict(basis) if keep_one else {}
        for v in list(basis.values()):
            for g in gens:
                insert(new, mul(v, g, rule))
        basis = new
        out.append(dict(basis))
    return out

comm = lambda a, b: (a[0] + b[0], a[1] + b[1])                 # k[x, y]: add exponents
free = lambda a, b: (a[0] + b[0], (a[1] << b[0]) | b[1])        # k<x, y>: (length, bits)
def mat(a, b):                                                  # M_2(k[x]): (2i + j, degree)
    i, j = divmod(a[0], 2)
    k, l = divmod(b[0], 2)
    return (2 * i + l, a[1] + b[1]) if j == k else None

N = 10
I1, X, Y = {(0, 0): 1}, {(1, 0): 1}, {(0, 1): 1}
E = [{(m, 0): 1} for m in range(4)]
ONE, XI = {(0, 0): 1, (3, 0): 1}, {(0, 1): 1, (3, 1): 1}
runs = [("k[x,y]", spans(I1, [X, Y], comm, 2 * N)),
        ("W", spans(I1, [X, Y, {(1, 1): 1}], comm, N)),
        ("M2(k[x])", spans(ONE, E + [XI], mat, N)),
        ("T[x]", spans(ONE, [E[0], E[1], E[3], XI], mat, N)),
        ("M2(k)", spans(ONE, E, mat, N)),
        ("k<x,y>", spans(I1, [{(1, 0): 1}, {(1, 1): 1}], free, N)),
        ("cubic cone", spans(I1, [{(3, 0): 1}, {(2, 1): 1}, {(1, 2): 1}, {(0, 3): 1}], comm, N))]
closed = [lambda n: (n + 1) * (n + 2) // 2, lambda n: (n + 1) ** 2,
          lambda n: 4 * n + 1, lambda n: 3 * n + 1, lambda n: 4 if n else 1,
          lambda n: 2 ** (n + 1) - 1, lambda n: (n + 1) * (3 * n + 2) // 2]
print("dim V^n, the span of words of length at most n")
print("n," + ",".join(name for name, _ in runs))
for n in range(N + 1):
    row = [len(r[n]) for _, r in runs]
    print(f"{n}," + ",".join(map(str, row)))
    for d, f in zip(row, closed):
        assert d == f(n), (n, d)
V, W = runs[0][1], runs[1][1]
assert not any(insert(dict(V[2 * N]), w) for w in W[N].values())      # W^10 inside V^20
assert not any(insert(dict(W[N]), v) for v in V[N].values())          # V^10 inside W^10
print(f"sandwich: V^10 in W^10 in V^20, {len(V[N])} <= {len(W[N])} <= {len(V[2 * N])}")

lg = lambda d, n: math.log(d) / math.log(n)
c = closed
print(f"log d / log n at n = 10: k[x,y] {lg(66, 10):.4f}, M2(k[x]) {lg(41, 10):.4f}, "
      f"k<x,y> {lg(2047, 10):.4f}")
print("k[x,y] log d / log n: " + ", ".join(f"n={n} {lg(c[0](n), n):.4f}" for n in (10, 1000, 10 ** 6)))
print("k<x,y> log d / log n: " + ", ".join(f"n={n} {lg(c[5](n), n):.4f}" for n in (10, 20, 40)))
print("chart: n, k[x,y] log d/log n, k[x,y] doubling slope, M2(k[x]) log d/log n")
for e in range(1, 11):
    n = 2 ** e
    slope = math.log(c[0](2 * n) / c[0](n)) / math.log(2)
    print(f"chart,{n},{lg(c[0](n), n):.4f},{slope:.4f},{lg(c[2](n), n):.4f}")
assert abs(math.log(c[0](2048) / c[0](1024)) / math.log(2) - 2) < 0.003
assert lg(c[5](40), 40) > lg(c[5](20), 20) > lg(c[5](10), 10) > 3

# Bergman's gap, seen in monomial algebras: forbid any set of words of length 2 or 3.
L = 14
words = ["".join(p) for m in (2, 3) for p in product("xy", repeat=m)]
def count(forb, m):                       # nonzero words of length exactly m
    cur = [""]
    for _ in range(m):
        cur = [w + a for w in cur for a in "xy" if not any((w + a).endswith(f) for f in forb)]
    return len(cur)
tally = [0, 0, 0]
for mask in range(1 << len(words)):
    k = count([w for i, w in enumerate(words) if mask >> i & 1], L)
    tally[0 if k <= 6 else 2 if k >= L + 1 else 1] += 1
print(f"monomial algebras: {sum(tally)}; words of length {L}: at most 6 in {tally[0]}, "
      f"7 to {L} in {tally[1]}, at least {L + 1} in {tally[2]}")
print(f"examples at length {L}: no relation {count([], L)}, yx = 0 {count(['yx'], L)}, "
      f"xy = yx = 0 {count(['xy', 'yx'], L)}")
assert tally[1] == 0 and count([], L) == 2 ** L and count(["yx"], L) == L + 1

exact = spans(I1, [X, Y], comm, N, keep_one=False)[N]
words10 = sum(2 ** i for i in range(N + 1))
print(f"mistake, count words not their span: {words10} instead of {len(V[N])}")
print(f"mistake, one n for the limit: {lg(66, 10):.4f} instead of 2")
print(f"mistake, words of length exactly 10: {len(exact)}, log/log {lg(len(exact), 10):.4f}")
assert words10 == len(runs[5][1][N]) and len(exact) == N + 1
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
dim V^n, the span of words of length at most n
n,k[x,y],W,M2(k[x]),T[x],M2(k),k<x,y>,cubic cone
0,1,1,1,1,1,1,1
1,3,4,5,4,4,3,5
2,6,9,9,7,4,7,12
3,10,16,13,10,4,15,22
4,15,25,17,13,4,31,35
5,21,36,21,16,4,63,51
6,28,49,25,19,4,127,70
7,36,64,29,22,4,255,92
8,45,81,33,25,4,511,117
9,55,100,37,28,4,1023,145
10,66,121,41,31,4,2047,176
sandwich: V^10 in W^10 in V^20, 66 <= 121 <= 231
log d / log n at n = 10: k[x,y] 1.8195, M2(k[x]) 1.6128, k<x,y> 3.3111
k[x,y] log d / log n: n=10 1.8195, n=1000 1.9001, n=1000000 1.9498
k<x,y> log d / log n: n=10 3.3111, n=20 4.8589, n=40 7.7040
chart: n, k[x,y] log d/log n, k[x,y] doubling slope, M2(k[x]) log d/log n
chart,2,2.5850,1.3219,3.1699
chart,4,1.9534,1.5850,2.0437
chart,8,1.8306,1.7655,1.6815
chart,16,1.8143,1.8745,1.5056
chart,32,1.8264,1.9349,1.4022
chart,64,1.8445,1.9668,1.3343
chart,128,1.8619,1.9833,1.2861
chart,256,1.8771,1.9916,1.2502
chart,512,1.8898,1.9958,1.2223
chart,1024,1.9004,1.9979,1.2000
monomial algebras: 4096; words of length 14: at most 6 in 3895, 7 to 14 in 0, at least 15 in 201
examples at length 14: no relation 16384, yx = 0 15, xy = yx = 0 2
mistake, count words not their span: 2047 instead of 66
mistake, one n for the limit: 1.8195 instead of 2
mistake, words of length exactly 10: 11, log/log 1.0414
ALL CHECKS PASS
```

### Rust

```rust
// Gelfand-Kirillov dimension -- the check behind the card.  std only, no crates.
// An algebra is given by monomial keys and a rule that multiplies two keys.  V^n is built
// as V^(n-1) times V, and dim V^n is a rank by exact elimination over the field k = F_P.
// Roads: the built span against closed-form counts, a second generating space W, and a
// count of every monomial algebra on two letters with relations of length 2 or 3.
use std::collections::BTreeMap;
type K = (u64, u64);
type Vector = BTreeMap<K, u64>;
type Basis = BTreeMap<K, Vector>;
type Rule = fn(K, K) -> Option<K>;
const P: u64 = 1_000_003;

fn pw(mut b: u64, mut e: u64) -> u64 {
    let mut r = 1;
    while e > 0 {
        if e & 1 == 1 { r = r * b % P; }
        (b, e) = (b * b % P, e >> 1);
    }
    r
}

fn insert(basis: &mut Basis, v: &Vector) -> bool {
    let mut vec: Vector = v.iter().filter(|(_, c)| **c % P != 0).map(|(k, c)| (*k, *c % P)).collect();
    while let Some((&k, &c)) = vec.iter().next() {
        match basis.get(&k) {
            None => {
                let inv = pw(c, P - 2);
                basis.insert(k, vec.iter().map(|(kk, x)| (*kk, x * inv % P)).collect());
                return true;
            }
            Some(b) => {
                for (kk, x) in b {
                    let e = vec.entry(*kk).or_insert(0);
                    *e = (*e + P - c * x % P) % P;
                    if *e == 0 { vec.remove(kk); }
                }
            }
        }
    }
    false
}

fn mul(a: &Vector, b: &Vector, rule: Rule) -> Vector {
    let mut out = Vector::new();
    for (ka, ca) in a {
        for (kb, cb) in b {
            if let Some(k) = rule(*ka, *kb) {
                let e = out.entry(k).or_insert(0);
                *e = (*e + ca * cb) % P;
            }
        }
    }
    out
}

fn spans(one: &Vector, gens: &[Vector], rule: Rule, n_max: usize, keep_one: bool) -> Vec<Basis> {
    let mut basis = Basis::new();
    insert(&mut basis, one);
    let mut out = vec![basis.clone()];
    for _ in 1..=n_max {
        let mut new = if keep_one { basis.clone() } else { Basis::new() };
        for v in basis.values() {
            for g in gens { insert(&mut new, &mul(v, g, rule)); }
        }
        basis = new;
        out.push(basis.clone());
    }
    out
}

fn comm(a: K, b: K) -> Option<K> { Some((a.0 + b.0, a.1 + b.1)) }
fn free(a: K, b: K) -> Option<K> { Some((a.0 + b.0, (a.1 << b.0) | b.1)) }
fn mat(a: K, b: K) -> Option<K> {
    let (i, j, k, l) = (a.0 / 2, a.0 % 2, b.0 / 2, b.0 % 2);
    if j == k { Some((2 * i + l, a.1 + b.1)) } else { None }
}
fn v(items: &[(K, u64)]) -> Vector { items.iter().cloned().collect() }
fn lg(d: f64, n: f64) -> f64 { d.ln() / n.ln() }
fn c0(n: u64) -> u64 { (n + 1) * (n + 2) / 2 }
fn c2(n: u64) -> u64 { 4 * n + 1 }
fn c5(n: u64) -> u64 { 2u64.pow(n as u32 + 1) - 1 }
fn closed(i: usize, n: u64) -> u64 {
    match i {
        0 => c0(n), 1 => (n + 1) * (n + 1), 2 => c2(n), 3 => 3 * n + 1,
        4 => if n > 0 { 4 } else { 1 }, 5 => c5(n), _ => (n + 1) * (3 * n + 2) / 2,
    }
}
fn count(forb: &[&str], m: usize) -> usize {
    let mut cur = vec![String::new()];
    for _ in 0..m {
        let mut nxt = Vec::new();
        for w in &cur {
            for a in ["x", "y"] { let s = format!("{}{}", w, a);
                if !forb.iter().any(|f| s.ends_with(f)) { nxt.push(s); } }
        }
        cur = nxt;
    }
    cur.len()
}

fn main() {
    let n = 10usize;
    let (i1, x, y) = (v(&[((0, 0), 1)]), v(&[((1, 0), 1)]), v(&[((0, 1), 1)]));
    let e: Vec<Vector> = (0..4).map(|m| v(&[((m, 0), 1)])).collect();
    let (one, xi) = (v(&[((0, 0), 1), ((3, 0), 1)]), v(&[((0, 1), 1), ((3, 1), 1)]));
    let gm: Vec<Vector> = e.iter().cloned().chain([xi.clone()]).collect();
    let runs: Vec<(&str, Vec<Basis>)> = vec![
        ("k[x,y]", spans(&i1, &[x.clone(), y.clone()], comm, 2 * n, true)),
        ("W", spans(&i1, &[x.clone(), y.clone(), v(&[((1, 1), 1)])], comm, n, true)),
        ("M2(k[x])", spans(&one, &gm, mat, n, true)),
        ("T[x]", spans(&one, &[e[0].clone(), e[1].clone(), e[3].clone(), xi.clone()], mat, n, true)),
        ("M2(k)", spans(&one, &e, mat, n, true)),
        ("k<x,y>", spans(&i1, &[v(&[((1, 0), 1)]), v(&[((1, 1), 1)])], free, n, true)),
        ("cubic cone", spans(&i1, &[v(&[((3, 0), 1)]), v(&[((2, 1), 1)]), v(&[((1, 2), 1)]), v(&[((0, 3), 1)])], comm, n, true)),
    ];
    println!("dim V^n, the span of words of length at most n");
    println!("n,{}", runs.iter().map(|r| r.0).collect::<Vec<_>>().join(","));
    for m in 0..=n {
        let row: Vec<usize> = runs.iter().map(|r| r.1[m].len()).collect();
        println!("{},{}", m, row.iter().map(|d| d.to_string()).collect::<Vec<_>>().join(","));
        for (i, d) in row.iter().enumerate() { assert_eq!(*d as u64, closed(i, m as u64)); } }
    let (vv, ww) = (&runs[0].1, &runs[1].1);
    assert!(!ww[n].values().any(|w| insert(&mut vv[2 * n].clone(), w)));
    assert!(!vv[n].values().any(|x| insert(&mut ww[n].clone(), x)));
    println!("sandwich: V^10 in W^10 in V^20, {} <= {} <= {}", vv[n].len(), ww[n].len(), vv[2 * n].len());

    println!("log d / log n at n = 10: k[x,y] {:.4}, M2(k[x]) {:.4}, k<x,y> {:.4}",
             lg(66.0, 10.0), lg(41.0, 10.0), lg(2047.0, 10.0));
    let s: Vec<String> = [10u64, 1000, 1_000_000].iter().map(|&m| format!("n={} {:.4}", m, lg(c0(m) as f64, m as f64))).collect();
    println!("k[x,y] log d / log n: {}", s.join(", "));
    let s: Vec<String> = [10u64, 20, 40].iter().map(|&m| format!("n={} {:.4}", m, lg(c5(m) as f64, m as f64))).collect();
    println!("k<x,y> log d / log n: {}", s.join(", "));
    println!("chart: n, k[x,y] log d/log n, k[x,y] doubling slope, M2(k[x]) log d/log n");
    for ex in 1..=10u32 {
        let m = 2u64.pow(ex);
        let slope = (c0(2 * m) as f64 / c0(m) as f64).ln() / 2f64.ln();
        println!("chart,{},{:.4},{:.4},{:.4}", m, lg(c0(m) as f64, m as f64), slope, lg(c2(m) as f64, m as f64));
    }
    assert!(((c0(2048) as f64 / c0(1024) as f64).ln() / 2f64.ln() - 2.0).abs() < 0.003);
    let l = |m: u64| lg(c5(m) as f64, m as f64);
    assert!(l(40) > l(20) && l(20) > l(10) && l(10) > 3.0);

    // Bergman's gap, seen in monomial algebras: forbid any set of words of length 2 or 3.
    let ll = 14usize;
    let mut words: Vec<String> = Vec::new();
    for m in [2u32, 3] { for code in 0..(1u32 << m) {
        words.push((0..m).map(|i| if code >> (m - 1 - i) & 1 == 1 { 'y' } else { 'x' }).collect()); } }
    let mut tally = [0usize; 3];
    for mask in 0u32..(1 << words.len()) {
        let forb: Vec<&str> = words.iter().enumerate().filter(|(i, _)| mask >> i & 1 == 1).map(|(_, w)| w.as_str()).collect();
        let k = count(&forb, ll);
        tally[if k <= 6 { 0 } else if k >= ll + 1 { 2 } else { 1 }] += 1;
    }
    println!("monomial algebras: {}; words of length {}: at most 6 in {}, 7 to {} in {}, at least {} in {}",
             tally.iter().sum::<usize>(), ll, tally[0], ll, tally[1], ll + 1, tally[2]);
    println!("examples at length {}: no relation {}, yx = 0 {}, xy = yx = 0 {}",
             ll, count(&[], ll), count(&["yx"], ll), count(&["xy", "yx"], ll));
    assert!(tally[1] == 0 && count(&[], ll) == 1 << ll && count(&["yx"], ll) == ll + 1);

    let exact = spans(&i1, &[x.clone(), y.clone()], comm, n, false)[n].len();
    let words10: usize = (0..=n).map(|i| 1usize << i).sum();
    println!("mistake, count words not their span: {} instead of {}", words10, vv[n].len());
    println!("mistake, one n for the limit: {:.4} instead of 2", lg(66.0, 10.0));
    println!("mistake, words of length exactly 10: {}, log/log {:.4}", exact, lg(exact as f64, 10.0));
    assert!(words10 == runs[5].1[n].len() && exact == n + 1);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
dim V^n, the span of words of length at most n
n,k[x,y],W,M2(k[x]),T[x],M2(k),k<x,y>,cubic cone
0,1,1,1,1,1,1,1
1,3,4,5,4,4,3,5
2,6,9,9,7,4,7,12
3,10,16,13,10,4,15,22
4,15,25,17,13,4,31,35
5,21,36,21,16,4,63,51
6,28,49,25,19,4,127,70
7,36,64,29,22,4,255,92
8,45,81,33,25,4,511,117
9,55,100,37,28,4,1023,145
10,66,121,41,31,4,2047,176
sandwich: V^10 in W^10 in V^20, 66 <= 121 <= 231
log d / log n at n = 10: k[x,y] 1.8195, M2(k[x]) 1.6128, k<x,y> 3.3111
k[x,y] log d / log n: n=10 1.8195, n=1000 1.9001, n=1000000 1.9498
k<x,y> log d / log n: n=10 3.3111, n=20 4.8589, n=40 7.7040
chart: n, k[x,y] log d/log n, k[x,y] doubling slope, M2(k[x]) log d/log n
chart,2,2.5850,1.3219,3.1699
chart,4,1.9534,1.5850,2.0437
chart,8,1.8306,1.7655,1.6815
chart,16,1.8143,1.8745,1.5056
chart,32,1.8264,1.9349,1.4022
chart,64,1.8445,1.9668,1.3343
chart,128,1.8619,1.9833,1.2861
chart,256,1.8771,1.9916,1.2502
chart,512,1.8898,1.9958,1.2223
chart,1024,1.9004,1.9979,1.2000
monomial algebras: 4096; words of length 14: at most 6 in 3895, 7 to 14 in 0, at least 15 in 201
examples at length 14: no relation 16384, yx = 0 15, xy = yx = 0 2
mistake, count words not their span: 2047 instead of 66
mistake, one n for the limit: 1.8195 instead of 2
mistake, words of length exactly 10: 11, log/log 1.0414
ALL CHECKS PASS
```

### Lean

Over any field, Lean proves that the dimension does not depend on the generators, and computes it for two examples.

- Take the polynomial ring in N variables, with $`V`$ spanned by 1 and the variables. Then the limsup of $`\log d_V(n) / \log n`$ is exactly N.
- Take two finite-dimensional generating spaces $`V`$ and $`W`$ of one algebra, each containing 1. Then the limsups over $`V`$ and over $`W`$ are equal.
- Take $`k\langle x, y\rangle`$, with $`V`$ spanned by 1, x and y. Then the limsup of $`\log d_V(n) / \log n`$ is $`\infty`$.
- Exact arithmetic gives the counts 66, 121, 41, 31, 2,047 and 176 at n = 10, and 231 at n = 20.

The matrix ring's value 1, the sandwich containments and the gap counts are left to the Python and Rust checks.

```lean
-- Gelfand-Kirillov dimension: the growth exponent of the span of words in the generators does not depend on the generators chosen, is N for the polynomial ring in N variables, and is infinite for the free algebra on two letters.
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.EReal.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Order.LiminfLimsup
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Topology.Instances.EReal.Lemmas
import Mathlib.RingTheory.Finiteness.Subalgebra
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

open Filter

variable {k : Type*} [Field k] {A : Type*} [Ring A] [Algebra k A]

/-- The growth function `d_V(n) = dim_k V^n`: the number of independent words of length at
most `n` in a generating space `V` (a subspace of `A` holding `1` and the generators). -/
noncomputable def growth (V : Submodule k A) (n : ℕ) : ℕ :=
  Module.finrank k ↥(V ^ n)

/-- The Gelfand-Kirillov dimension computed with the generating space `V`:
`limsup_{n → ∞} log d_V(n) / log n`, taken in the extended reals so that it may be `∞`. -/
noncomputable def gkdimWith (V : Submodule k A) : EReal :=
  limsup (fun n : ℕ => ((Real.log (growth V n) / Real.log n : ℝ) : EReal)) atTop

open Topology

theorem gk_pow_mono {V : Submodule k A} (h1 : (1 : A) ∈ V) {a b : ℕ} (h : a ≤ b) :
    V ^ a ≤ V ^ b :=
  pow_le_pow_right' (Submodule.one_le.mpr h1) h

#print axioms gk_pow_mono

theorem gk_finite_pow (V : Submodule k A) [FiniteDimensional k ↥V] (n : ℕ) :
    FiniteDimensional k ↥(V ^ n) := by
  have hV : V.FG := (Submodule.fg_iff_finiteDimensional V).mpr inferInstance
  exact (Submodule.fg_iff_finiteDimensional _).mp (hV.pow n)

#print axioms gk_finite_pow

theorem gk_exists_le_pow (V W : Submodule k A) [FiniteDimensional k ↥W]
    (hV1 : (1 : A) ∈ V) (hV : Algebra.adjoin k (V : Set A) = ⊤) :
    ∃ c : ℕ, 1 ≤ c ∧ W ≤ V ^ c := by
  -- every element lies in some power
  let S : Subalgebra k A := Submodule.toSubalgebra (⨆ n : ℕ, V ^ n)
    (Submodule.mem_iSup_of_mem 0 (by rw [pow_zero]; exact Submodule.one_le.mp le_rfl))
    (by
      intro x y hx hy
      have hdir : Directed (· ≤ ·) (fun n : ℕ => V ^ n) :=
        fun a b => ⟨max a b, gk_pow_mono hV1 (le_max_left a b), gk_pow_mono hV1 (le_max_right a b)⟩
      obtain ⟨a, ha⟩ := (Submodule.mem_iSup_of_directed _ hdir).mp hx
      obtain ⟨b, hb⟩ := (Submodule.mem_iSup_of_directed _ hdir).mp hy
      exact Submodule.mem_iSup_of_mem (a + b) (by rw [pow_add]; exact Submodule.mul_mem_mul ha hb))
  have hdir : Directed (· ≤ ·) (fun n : ℕ => V ^ n) :=
    fun a b => ⟨max a b, gk_pow_mono hV1 (le_max_left a b), gk_pow_mono hV1 (le_max_right a b)⟩
  have hall : ∀ x : A, ∃ n, x ∈ V ^ n := by
    intro x
    have hS : Algebra.adjoin k (V : Set A) ≤ S := by
      rw [Algebra.adjoin_le_iff]
      intro v hv
      exact Submodule.mem_iSup_of_mem 1 (by simpa using hv)
    rw [hV] at hS
    have hx : x ∈ S := hS Algebra.mem_top
    exact (Submodule.mem_iSup_of_directed _ hdir).mp hx
  obtain ⟨s, hs⟩ := (Submodule.fg_iff_finiteDimensional W).mpr inferInstance
  choose f hf using hall
  refine ⟨s.sup f + 1, le_add_self, ?_⟩
  rw [← hs, Submodule.span_le]
  intro x hx
  exact gk_pow_mono hV1 ((Finset.le_sup hx).trans (Nat.le_succ _)) (hf x)

#print axioms gk_exists_le_pow

theorem gk_limsup_le_of_le (dW dV : ℕ → ℕ) (c : ℕ) (hc : 1 ≤ c)
    (h : ∀ n, dW n ≤ dV (c * n)) :
    limsup (fun n : ℕ => ((Real.log (dW n) / Real.log n : ℝ) : EReal)) atTop ≤
      limsup (fun n : ℕ => ((Real.log (dV n) / Real.log n : ℝ) : EReal)) atTop := by
  apply le_of_forall_gt_imp_ge_of_dense
  intro t ht
  induction t using EReal.rec with
  | bot => exact absurd ht not_lt_bot
  | top => exact le_top
  | coe t =>
  obtain ⟨b, hLb, hbt⟩ := EReal.lt_iff_exists_real_btwn.mp ht
  have hbt' : b < t := EReal.coe_lt_coe_iff.mp hbt
  have hev : ∀ᶠ n in atTop, ((Real.log (dV n) / Real.log n : ℝ) : EReal) < b :=
    eventually_lt_of_limsup_lt hLb
  obtain ⟨M, hM⟩ := eventually_atTop.mp hev
  have hlog : Tendsto (fun n : ℕ => b * Real.log c / Real.log n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop)
  have hsmall := hlog.eventually (gt_mem_nhds (sub_pos.mpr hbt'))
  apply limsup_le_of_le (by isBoundedDefault)
  filter_upwards [hsmall, eventually_ge_atTop M, eventually_ge_atTop 2] with n hn hnM hn2
  rw [EReal.coe_le_coe_iff]
  have hcn : M ≤ c * n := le_trans hnM (Nat.le_mul_of_pos_left n hc)
  have h1 := EReal.coe_lt_coe_iff.mp (hM (c * n) hcn)
  have hn2' : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hlogn : 0 < Real.log n := Real.log_pos (by linarith)
  have hc' : (1 : ℝ) ≤ c := by exact_mod_cast hc
  have hlogcn : Real.log ((c * n : ℕ) : ℝ) = Real.log c + Real.log n := by
    rw [Nat.cast_mul, Real.log_mul (by positivity) (by positivity)]
  have hlogcn_pos : 0 < Real.log ((c * n : ℕ) : ℝ) := by
    rw [hlogcn]; have := Real.log_nonneg hc'; linarith
  rw [div_lt_iff₀ hlogcn_pos, hlogcn] at h1
  have hWV : Real.log (dW n) ≤ Real.log (dV (c * n)) := by
    rcases Nat.eq_zero_or_pos (dW n) with h0 | hpos
    · rw [h0, Nat.cast_zero, Real.log_zero]; exact Real.log_natCast_nonneg _
    · exact Real.log_le_log (by exact_mod_cast hpos) (by exact_mod_cast h n)
  rw [div_le_iff₀ hlogn]
  rw [div_lt_iff₀ hlogn] at hn
  nlinarith

#print axioms gk_limsup_le_of_le

theorem gk_growth_le (V W : Submodule k A) [FiniteDimensional k ↥W] (c : ℕ) (h : V ≤ W ^ c)
    (n : ℕ) : growth V n ≤ growth W (c * n) := by
  have := gk_finite_pow W (c * n)
  unfold growth
  apply Submodule.finrank_mono
  rw [pow_mul]
  exact pow_le_pow_left' h n

#print axioms gk_growth_le

theorem gk_free_basis (w : FreeMonoid (Fin 2)) :
    FreeAlgebra.basisFreeMonoid k (Fin 2) w = FreeMonoid.lift (FreeAlgebra.ι k) w := by
  simp [FreeAlgebra.basisFreeMonoid, FreeAlgebra.equivMonoidAlgebraFreeMonoid]

#print axioms gk_free_basis

theorem gk_free_word_mem (l : List (Fin 2)) :
    FreeMonoid.lift (FreeAlgebra.ι k) (FreeMonoid.ofList l) ∈
      (Submodule.span k (insert (1 : FreeAlgebra k (Fin 2))
        (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) ^ l.length := by
  rw [FreeMonoid.lift_ofList]
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons, List.prod_cons, List.length_cons, pow_succ']
    exact Submodule.mul_mem_mul (Submodule.subset_span (Set.mem_insert_of_mem _ ⟨a, rfl⟩)) ih

#print axioms gk_free_word_mem

theorem gk_free_growth (n : ℕ) :
    2 ^ n ≤ growth (Submodule.span k (insert (1 : FreeAlgebra k (Fin 2))
      (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) n := by
  set V := Submodule.span k (insert (1 : FreeAlgebra k (Fin 2))
      (Set.range (FreeAlgebra.ι k : Fin 2 → _))) with hVdef
  have hVf : FiniteDimensional k ↥V :=
    Module.Finite.span_of_finite k ((Set.finite_range _).insert _)
  have := gk_finite_pow V n
  let g : (Fin n → Fin 2) → FreeMonoid (Fin 2) := fun f => FreeMonoid.ofList (List.ofFn f)
  have hg : Function.Injective g := fun f₁ f₂ h =>
    List.ofFn_injective (FreeMonoid.ofList.injective h)
  let v : (Fin n → Fin 2) → ↥(V ^ n) := fun f =>
    ⟨FreeAlgebra.basisFreeMonoid k (Fin 2) (g f), by
      rw [gk_free_basis]
      simpa [g] using gk_free_word_mem (k := k) (List.ofFn f)⟩
  have hli : LinearIndependent k v := by
    apply LinearIndependent.of_comp (V ^ n).subtype
    exact (FreeAlgebra.basisFreeMonoid k (Fin 2)).linearIndependent.comp g hg
  have := LinearIndependent.fintype_card_le_finrank hli
  simpa [growth] using this

#print axioms gk_free_growth

theorem gk_mv_le_one (N : ℕ) :
    Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
      ≤ MvPolynomial.restrictTotalDegree (Fin N) k 1 := by
  rw [Submodule.span_le]
  rintro x (rfl | ⟨i, rfl⟩)
  · simp [MvPolynomial.mem_restrictTotalDegree]
  · simp [MvPolynomial.mem_restrictTotalDegree, MvPolynomial.totalDegree_X]

#print axioms gk_mv_le_one

theorem gk_mv_pow_le (N n : ℕ) :
    Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
      ^ n ≤ MvPolynomial.restrictTotalDegree (Fin N) k n := by
  induction n with
  | zero =>
    rw [pow_zero, Submodule.one_le]
    simp [MvPolynomial.mem_restrictTotalDegree]
  | succ n ih =>
    rw [pow_succ, Submodule.mul_le]
    intro p hp q hq
    have hp' := (MvPolynomial.mem_restrictTotalDegree _ _ _).mp (ih hp)
    have hq' := (MvPolynomial.mem_restrictTotalDegree _ _ _).mp (gk_mv_le_one N hq)
    exact (MvPolynomial.mem_restrictTotalDegree _ _ _).mpr
      ((MvPolynomial.totalDegree_mul p q).trans (by omega))

#print axioms gk_mv_pow_le

theorem gk_mv_restrictDegree (N m : ℕ) :
    Module.Finite k ↥(MvPolynomial.restrictDegree (Fin N) k m) ∧
      Module.finrank k ↥(MvPolynomial.restrictDegree (Fin N) k m) = (m + 1) ^ N := by
  let b := MvPolynomial.basisRestrictSupport k {s : Fin N →₀ ℕ | ∀ i, s i ≤ m}
  let e : ↥{s : Fin N →₀ ℕ | ∀ i, s i ≤ m} ≃ (Fin N → Fin (m + 1)) :=
    { toFun := fun s i => ⟨s.1 i, Nat.lt_succ_of_le (s.2 i)⟩
      invFun := fun f => ⟨Finsupp.equivFunOnFinite.symm (fun i => (f i : ℕ)),
        fun i => by simpa using Nat.le_of_lt_succ (f i).2⟩
      left_inv := fun s => by ext; simp
      right_inv := fun f => by ext; simp }
  have : Finite ↥{s : Fin N →₀ ℕ | ∀ i, s i ≤ m} := Finite.of_equiv _ e.symm
  refine ⟨Module.Finite.of_basis b, ?_⟩
  change Module.finrank k ↥(MvPolynomial.restrictSupport k {s : Fin N →₀ ℕ | ∀ i, s i ≤ m}) = _
  rw [Module.finrank_eq_nat_card_basis b, Nat.card_congr e]
  simp

#print axioms gk_mv_restrictDegree

theorem gk_mv_monomial_mem (N : ℕ) (s : Fin N →₀ ℕ) :
    MvPolynomial.monomial s (1 : k) ∈
      Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
        ^ (s.sum fun _ e => e) := by
  induction s using Finsupp.induction with
  | zero => simpa using ⟨1, map_one _⟩
  | single_add a b f ha hb ih =>
    rw [Finsupp.sum_add_index' (by simp) (by intros; rfl), Finsupp.sum_single_index rfl, pow_add]
    have : MvPolynomial.monomial (Finsupp.single a b + f) (1 : k) =
        MvPolynomial.X a ^ b * MvPolynomial.monomial f 1 := by
      rw [MvPolynomial.X_pow_eq_monomial, MvPolynomial.monomial_mul_monomial, one_mul]
    rw [this]
    refine Submodule.mul_mem_mul ?_ ih
    exact Submodule.pow_mem_pow _ (Submodule.subset_span (Set.mem_insert_of_mem _ (Set.mem_range_self a))) b

#print axioms gk_mv_monomial_mem

theorem gk_mv_restrictDegree_le (N m n : ℕ) (h : N * m ≤ n) :
    MvPolynomial.restrictDegree (Fin N) k m ≤
      Submodule.span k (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))
        ^ n := by
  rw [MvPolynomial.restrictDegree, MvPolynomial.restrictSupport_eq_span, Submodule.span_le]
  rintro _ ⟨s, hs, rfl⟩
  refine gk_pow_mono (Submodule.subset_span (Set.mem_insert _ _)) ?_ (gk_mv_monomial_mem N s)
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)]
  calc ∑ i, s i ≤ ∑ _i : Fin N, m := Finset.sum_le_sum fun i _ => hs i
    _ = N * m := by simp
    _ ≤ n := h

#print axioms gk_mv_restrictDegree_le

theorem gk_mv_growth_bounds (N n : ℕ) :
    (n / N + 1) ^ N ≤ growth (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n ∧
    growth (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n
        ≤ (n + 1) ^ N := by
  set V := Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _))) with hVdef
  have hVf : FiniteDimensional k ↥V :=
    Module.Finite.span_of_finite k ((Set.finite_range _).insert _)
  have := gk_finite_pow V n
  obtain ⟨hf1, hr1⟩ := gk_mv_restrictDegree (k := k) N (n / N)
  obtain ⟨hf2, hr2⟩ := gk_mv_restrictDegree (k := k) N n
  constructor
  · rw [← hr1]
    exact Submodule.finrank_mono (gk_mv_restrictDegree_le N (n / N) n (Nat.mul_div_le n N))
  · rw [← hr2]
    exact Submodule.finrank_mono ((gk_mv_pow_le N n).trans
      (MvPolynomial.restrictTotalDegree_le_restrictDegree _ _ n))

#print axioms gk_mv_growth_bounds

theorem gk_mv_log_bounds (N n : ℕ) (hn : 2 ≤ n) :
    (N : ℝ) - N * Real.log N / Real.log n ≤
      Real.log (growth (Submodule.span k
        (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n) /
        Real.log n ∧
    Real.log (growth (Submodule.span k
        (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n) /
        Real.log n ≤ (N : ℝ) + N * Real.log 2 / Real.log n := by
  obtain ⟨hlo, hhi⟩ := gk_mv_growth_bounds (k := k) N n
  set d := growth (Submodule.span k
        (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hlogn : 0 < Real.log n := Real.log_pos (by linarith)
  have hd : (0 : ℝ) < d := by
    have : 0 < (n / N + 1) ^ N := by positivity
    exact_mod_cast this.trans_le hlo
  have hlo' : (N : ℝ) * Real.log ((n / N : ℕ) + 1 : ℝ) ≤ Real.log d := by
    rw [← Real.log_pow]
    exact Real.log_le_log (by positivity) (by exact_mod_cast hlo)
  have hhi' : Real.log d ≤ (N : ℝ) * Real.log ((n : ℝ) + 1) := by
    rw [← Real.log_pow]
    exact Real.log_le_log hd (by exact_mod_cast hhi)
  constructor
  · rw [le_div_iff₀ hlogn, sub_mul, div_mul_cancel₀ _ hlogn.ne']
    rcases Nat.eq_zero_or_pos N with h0 | hN
    · subst h0; simp; exact Real.log_nonneg (by exact_mod_cast hd)
    · have hN' : (0 : ℝ) < N := by exact_mod_cast hN
      have hlt : (n : ℝ) / N ≤ ((n / N : ℕ) : ℝ) + 1 := by
        rw [div_le_iff₀ hN']
        have := Nat.lt_mul_div_succ n hN
        have : (n : ℝ) < N * ((n / N : ℕ) + 1 : ℕ) := by exact_mod_cast this
        push_cast at this; linarith
      have hlog : Real.log n - Real.log N ≤ Real.log (((n / N : ℕ) : ℝ) + 1) := by
        rw [← Real.log_div (by positivity) hN'.ne']
        exact Real.log_le_log (by positivity) hlt
      nlinarith
  · rw [div_le_iff₀ hlogn, add_mul, div_mul_cancel₀ _ hlogn.ne']
    have h2 : Real.log ((n : ℝ) + 1) ≤ Real.log 2 + Real.log n := by
      rw [← Real.log_mul (by norm_num) (by positivity)]
      exact Real.log_le_log (by positivity) (by linarith)
    have hN0 : (0 : ℝ) ≤ N := by positivity
    nlinarith

#print axioms gk_mv_log_bounds

/-- A polynomial ring in `N` variables has Gelfand-Kirillov dimension `N`: with `V` the span
of `1, X_0, ..., X_(N-1)`, the exponent `limsup log dim V^n / log n` equals `N`. -/
theorem gkdim_mvPolynomial_eq_card_vars (N : ℕ) :
    gkdimWith (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) =
      (N : EReal) := by
  unfold gkdimWith
  apply Tendsto.limsup_eq
  have hlog : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hreal : Tendsto (fun n : ℕ => Real.log (growth (Submodule.span k
      (insert (1 : MvPolynomial (Fin N) k) (Set.range (MvPolynomial.X : Fin N → _)))) n) /
        Real.log n) atTop (𝓝 (N : ℝ)) := by
    have h1 : Tendsto (fun n : ℕ => (N : ℝ) - N * Real.log N / Real.log n) atTop (𝓝 (N : ℝ)) := by
      simpa using tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop hlog)
    have h2 : Tendsto (fun n : ℕ => (N : ℝ) + N * Real.log 2 / Real.log n) atTop
        (𝓝 (N : ℝ)) := by
      simpa using tendsto_const_nhds.add (tendsto_const_nhds.div_atTop hlog)
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h1 h2 ?_ ?_
    · filter_upwards [eventually_ge_atTop 2] with n hn using (gk_mv_log_bounds N n hn).1
    · filter_upwards [eventually_ge_atTop 2] with n hn using (gk_mv_log_bounds N n hn).2
  have := EReal.tendsto_coe.mpr hreal
  simpa using this

/-- The Gelfand-Kirillov dimension does not depend on the generators chosen: two
finite-dimensional generating spaces `V` and `W`, each holding `1`, give the same exponent. -/
theorem gkdimWith_eq_of_generating (V W : Submodule k A)
    [FiniteDimensional k ↥V] [FiniteDimensional k ↥W]
    (hV1 : (1 : A) ∈ V) (hW1 : (1 : A) ∈ W)
    (hV : Algebra.adjoin k (V : Set A) = ⊤) (hW : Algebra.adjoin k (W : Set A) = ⊤) :
    gkdimWith V = gkdimWith W := by
  obtain ⟨c, hc, hWV⟩ := gk_exists_le_pow V W hV1 hV
  obtain ⟨d, hd, hVW⟩ := gk_exists_le_pow W V hW1 hW
  apply le_antisymm
  · exact gk_limsup_le_of_le _ _ d hd (gk_growth_le V W d hVW)
  · exact gk_limsup_le_of_le _ _ c hc (gk_growth_le W V c hWV)

/-- The free algebra `k⟨x, y⟩` on two letters has Gelfand-Kirillov dimension `∞`: with `V`
the span of `1, x, y`, the ratio `log dim V^n / log n` is unbounded. -/
theorem gkdim_freeAlgebra_two_eq_top :
    gkdimWith (Submodule.span k
      (insert (1 : FreeAlgebra k (Fin 2)) (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) = ⊤ := by
  unfold gkdimWith
  apply Tendsto.limsup_eq
  rw [EReal.tendsto_coe_nhds_top_iff, tendsto_atTop]
  intro M
  have hc : 0 < Real.log 2 / (|M| + 1) := by positivity
  have hb := (Real.isLittleO_log_id_atTop.bound hc)
  have hb' := tendsto_natCast_atTop_atTop.eventually hb
  filter_upwards [hb', eventually_ge_atTop 2] with n hn hn2
  have hn2' : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hlogn : 0 < Real.log n := Real.log_pos (by linarith)
  simp only [id, Real.norm_eq_abs, abs_of_pos hlogn, abs_of_pos (by linarith : (0:ℝ) < n)] at hn
  have hgrowth : (n : ℝ) * Real.log 2 ≤ Real.log (growth (Submodule.span k
      (insert (1 : FreeAlgebra k (Fin 2)) (Set.range (FreeAlgebra.ι k : Fin 2 → _)))) n) := by
    rw [← Real.log_pow]
    apply Real.log_le_log (by positivity)
    exact_mod_cast gk_free_growth n
  rw [le_div_iff₀ hlogn]
  have hM : M ≤ |M| := le_abs_self M
  have h1 : (|M| + 1) * Real.log n ≤ (n : ℝ) * Real.log 2 := by
    calc (|M| + 1) * Real.log n ≤ (|M| + 1) * (Real.log 2 / (|M| + 1) * n) := by
          apply mul_le_mul_of_nonneg_left hn (by positivity)
      _ = (n : ℝ) * Real.log 2 := by field_simp
  nlinarith

-- k[x, y]: monomials x^a y^b with a + b ≤ 10 number (10 + 1)(10 + 2)/2 = 66.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p => p.1 + p.2 ≤ 10)).card = 66 := by
  decide
example : (10 + 1) * (10 + 2) / 2 = 66 := by norm_num
-- At n = 20 the count is 231.
example : (20 + 1) * (20 + 2) / 2 = 231 := by norm_num
-- The second generating space W = span(1, x, y, xy): (n + 1)^2 = 121 at n = 10, and 66 ≤ 121 ≤ 231.
example : ((Finset.range 11 ×ˢ Finset.range 11).filter (fun p => p.1 ≤ 10 ∧ p.2 ≤ 10)).card = 121 := by
  decide
example : (66 : ℕ) ≤ 121 ∧ (121 : ℕ) ≤ 231 := by norm_num
-- M_2(k[x]): 4n + 1 = 41 at n = 10; T[x]: 3n + 1 = 31.
example : 4 * 10 + 1 = 41 := by norm_num
example : 3 * 10 + 1 = 31 := by norm_num
-- k⟨x, y⟩: 1 + 2 + 4 + ... + 2^10 = 2^11 - 1 = 2047 words of length at most 10.
example : ∑ i ∈ Finset.range 11, 2 ^ i = 2047 := by decide
example : 2 ^ (10 + 1) - 1 = 2047 := by norm_num
-- The twisted cubic's cone: Σ_{t=0}^{10} (3t + 1) = (10 + 1)(3·10 + 2)/2 = 176.
example : ∑ t ∈ Finset.range 11, (3 * t + 1) = 176 := by decide
example : (10 + 1) * (3 * 10 + 2) / 2 = 176 := by norm_num

#print axioms gkdim_mvPolynomial_eq_card_vars
#print axioms gkdimWith_eq_of_generating
#print axioms gkdim_freeAlgebra_two_eq_top
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'gk_pow_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_finite_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_exists_le_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_limsup_le_of_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_growth_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_free_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_free_word_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_free_growth' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_pow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_restrictDegree' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_monomial_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_restrictDegree_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_growth_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'gk_mv_log_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'gkdim_mvPolynomial_eq_card_vars' depends on axioms: [propext, Classical.choice, Quot.sound]
'gkdimWith_eq_of_generating' depends on axioms: [propext, Classical.choice, Quot.sound]
'gkdim_freeAlgebra_two_eq_top' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: give $`k[x, y]`$ the extra generators $`x^2`$ and $`y^2`$. Does the exponent change? In Python, add `{(2, 0): 1}` and `{(0, 2): 1}` to the generators of the `W` run, and change its closed form `(n + 1) ** 2` to `(n + 1) * (2 * n + 1)`. $`W^n`$ is now every monomial of degree at most 2n: 231 at n = 10, the same as $`V^{20}`$ in the sandwich line. The count grows faster, but the exponent is still 2.
> - Guess first: add a third letter to the free algebra. In Python, make the `free` rule shift two bits per letter, `(a[1] << 2 * b[0]) | b[1]`, add the generator `{(1, 2): 1}`, and change its closed form to `(3 ** (n + 1) - 1) // 2`. The count at n = 10 is 88,573 instead of 2,047, roughly tripling with each extra letter, and the dimension stays $`\infty`$. The last assert then stops the run, because it ties the free algebra to the 2,047 raw words of $`k[x, y]`$.
> - Guess first: drop $`E_{21}`$ from the generators of $`M_2(k[x])`$. The algebra shrinks to $`T[x]`$, the `T[x]` run: $`3n + 1`$, 31 at n = 10, still dimension 1.
> - Guess first: forbid xy and yx in the monomial count. The surviving words are the powers of x and the powers of y, 2 of each length: dimension 1.

---

## The usual mistake

> [!warning]
> **Counting words instead of the space they span.** Words in the generators are not independent in most algebras. In $`k[x, y]`$ there are 2,047 words of length at most 10 but only 66 independent ones, because xy equals yx. Counting words would put every algebra on two generators at dimension $`\infty`$. The definition always takes $`\dim_k V^n`$.
>
> Smaller traps:
> - **Trusting one length.** At n = 10 the ratio for $`k[x, y]`$ is 1.8195, and it is still 1.9498 at a million. Read the exponent from a limit, or from the doubling slope, 1.9979 at n = 1024.
> - **Dropping 1 from the generating space.** Words of length exactly 10 in $`k[x, y]`$ number 11, and the ratio heads to 1, one short of the truth.
> - **Confusing the dimension with the number of generators or the size over $`k`$.** $`M_2(k[x])`$ needs five generators and is infinite-dimensional over $`k`$, but its dimension is 1. $`M_2(k)`$ has size 4 over $`k`$ and dimension 0.
> - **Assuming it is always a whole number.** That is true for commutative algebras and below 2. Above 2, every real number occurs.

---

## Where you meet it in real life

- **Quantum mechanics.** Position q and momentum p satisfy $`qp - pq = i\hbar`$, with $`\hbar`$ the reduced Planck constant, which becomes $`qp - pq = 1`$ after rescaling $`i\hbar`$ to 1: the Weyl algebra, a noncommutative algebra of dimension 2 with a card of its own (The Weyl algebra, planned).
- **Lie algebras.** A Lie algebra is a vector space with a bracket $`[a, b]`$ modelled on $`ab - ba`$; its enveloping algebra is the associative algebra where the bracket becomes exactly $`ab - ba`$. The enveloping algebra of a Lie algebra of dimension m has Gelfand-Kirillov dimension m: 3 for the algebra behind spin. Gelfand and Kirillov introduced the measure in 1966 to compare the fraction fields of such algebras.
- **Linear differential equations.** A system of differential equations is a module over a Weyl algebra. The ones of smallest dimension, called **holonomic**, have finite-dimensional solution spaces, and computer algebra uses this to prove identities between sums and integrals automatically.
- **Group algebras.** The group algebra of a finitely generated group has the growth exponent of the group itself: the number of group elements reachable in n steps. The integer lattice $`\mathbb{Z}^2`$ gives 2; the free group gives $`\infty`$.
- **Noncommutative geometry.** Quantum planes, $`k\langle x, y\rangle`$ with $`yx = qxy`$ for a constant $`q`$, keep the basis $`x^a y^b`$ and dimension 2. Such algebras are studied as "noncommutative surfaces" because their growth matches.
- **Ore localisation.** A domain of finite Gelfand-Kirillov dimension contains no free subalgebra on two letters, and that forces the Ore condition. So it has a division ring of fractions ([Ore localisation and Goldie's theorem](12-ore-localisation-and-goldies-theorem.md)).

> **Say it back**
> Pick finitely many generators with 1, and count the independent words of length at most n. The Gelfand-Kirillov dimension is the power of n that this count grows like, read as a limsup of $`\log d / \log n`$. Changing the generators stretches n by a constant, which never changes the exponent. The polynomial ring $`k[x, y]`$ has 66 words up to length 10 and dimension 2, the matrices over $`k[x]`$ have $`4n + 1`$ and dimension 1, and the free algebra has $`2^{n+1} - 1`$ and dimension $`\infty`$. Values below 2 are only 0, 1 and nothing in between.

---

## What this builds on

- [Ore localisation and Goldie's theorem](12-ore-localisation-and-goldies-theorem.md): the Ore condition and rings of fractions, which every domain of finite Gelfand-Kirillov dimension gets.
- [Noetherian rings without commutativity](11-noetherian-rings-and-hopkins-levitzki.md): the finiteness conditions on noncommutative rings that sit beside growth as a measure of size.
- [Degree](../02-Affine%20and%20Projective%20Varieties/09-degree-and-the-hilbert-polynomial.md): the Hilbert function, whose running total is the growth function of a graded commutative algebra.
- [Dimension and tangent space](../02-Affine%20and%20Projective%20Varieties/07-dimension-and-tangent-spaces.md): Krull dimension and transcendence degree, which the Gelfand-Kirillov dimension matches on commutative algebras.
- [Big O and twiddle](../../21-Algebraic%20and%20analytic%20number%20theory/01-Arithmetic%20Functions%20Again/01-asymptotic-notation-and-error-terms.md): the language of growth up to constant factors that the definition relies on.
- [Morita equivalence](05-morita-equivalence.md): why $`M_2(R)`$ and $`R`$ agree on module questions, and here on growth too.

## Where this goes next

- [The Weyl algebra](../13-Ring%20Constructions/02-weyl-algebras-and-differential-operators.md): the differential operators on a line, dimension 2, and Bernstein's inequality for its modules.
- [Rings with a polynomial identity](14-polynomial-identity-rings-and-amitsur-levitzki.md): algebras satisfying a polynomial identity, such as $`xy - yx = 0`$ in a commutative ring; a finitely generated one has finite Gelfand-Kirillov dimension (Berele, 1982), a whole number when the algebra is prime, though values of 2 or more that are not whole numbers still occur (Borho and Kraft).
- [Growth of groups](../../23-Differential%20geometry%20and%20Lie%20groups/11-Geometric%20Group%20Theory/07-growth-of-groups.md): the same counting done on a group's elements, and Gromov's theorem that a finitely generated group has polynomial growth exactly when it has a nilpotent subgroup of finite index (nilpotent: commutators of commutators, taken deep enough, are all trivial).
- [Kaplansky's and Posner's theorems](15-kaplansky-and-posner-theorems-for-pi-rings.md): a primitive ring with a polynomial identity of degree d is a central simple algebra of dimension at most (d/2)^2 over its centre, and a prime PI ring has one as its ring of fractions.
- [The Weyl algebra](../13-Ring%20Constructions/02-weyl-algebras-and-differential-operators.md): polynomial differential operators, with d x - x d = 1, form a simple Noetherian domain that has no finite-dimensional representations over a field of characteristic 0.
- [Graded and filtered rings](../13-Ring%20Constructions/04-graded-and-filtered-rings.md): split a noncommutative ring by degree, or by a growing chain of pieces, and the associated graded ring passes back being a domain and being Noetherian.
- [Completing a noncommutative Groebner basis](../13-Ring%20Constructions/07-noncommutative-buchberger-and-infinite-groebner-bases.md): the Buchberger-Mora procedure, which can run forever, so that aba = bab in two letters needs infinitely many rules under the degree-lexicographic order.

The question this card leaves open: which real numbers above 2 occur for algebras with good structure, such as Noetherian domains, where every known example has a whole-number dimension?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Krause, Günter R., and Thomas H. Lenagan. *Growth of Algebras and Gelfand-Kirillov Dimension*, revised edition. Graduate Studies in Mathematics 22, American Mathematical Society, 2000. [doi:10.1090/gsm/022](https://doi.org/10.1090/gsm/022). Chapters 1 and 2: growth functions, independence from the generators, Bergman's gap theorem and the values above 2; later chapters for polynomial extensions, commutative algebras and the Ore condition.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30, American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 8: Gelfand-Kirillov dimension for Noetherian rings and their modules.
- Borho, Walter, and Hanspeter Kraft. "Über die Gelfand-Kirillov-Dimension." *Mathematische Annalen* 220 (1976): 1–24. [doi:10.1007/BF01354525](https://doi.org/10.1007/BF01354525). Finitely generated algebras of every real dimension of 2 or more, polynomial identity algebras among them.
- Gelfand, I. M., and A. A. Kirillov. "Sur les corps liés aux algèbres enveloppantes des algèbres de Lie." *Publications Mathématiques de l'IHÉS* 31 (1966): 5–19. [doi:10.1007/BF02684800](https://doi.org/10.1007/BF02684800). The paper that introduced the growth measure, to tell apart fraction fields of enveloping algebras.
