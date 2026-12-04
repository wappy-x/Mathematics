# Locally compact groups: a totally disconnected one has a compact open subgroup (van Dantzig), and a connected one with no small subgroups is a Lie group (Gleason-Yamabe, stated)

[Syllabus](../../../SYLLABUS.md) → [Differential geometry and Lie groups](../README.md) → [Lie and Topological Groups in Depth](../README.md#s10) → Locally compact groups

---

## General Overview

Take the 2 by 2 matrix $`g`$ = `[[2, 1], [1, 1]]`, the shelf's house example; this card calls such a matrix a table. Its determinant is 2 · 1 − 1 · 1 = 1. In the real numbers it is a stretch of the hyperbolic plane ([SL(2, R) and the hyperbolic plane](05-sl2r-and-the-upper-half-plane.md)), and its powers grow without end. Its 12th power is `[[75025, 46368], [46368, 28657]]`.

Now read the same entries as 2-adic integers, where a number is small when a high power of 2 divides it ([The p-adic numbers](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md)). Subtract the identity table $`I`$ = `[[1, 0], [0, 1]]`: every entry of $`g^{12} - I`$ is divisible by 16. In the 2-adic world $`g^{12}`$ sits within 0.0625 of the identity, and its powers stay that close forever.

So the group SL(2, ℤ₂) of 2-adic tables with determinant 1 has whole subgroups crowded around the identity. The tables congruent to $`I`$ mod 4 (each entry differs from the identity's by a multiple of 4) form one, called $`K_2`$. It is open (it holds a whole 2-adic ball around each of its points) and compact (every cover of it by open sets has a finite subcover). It splits the group into exactly 48 cosets. Shrink to mod 8, mod 16, and the index grows by 8 each time.

A real matrix group cannot do this. Near the identity of SL(2, ℝ), every table other than $`I`$ has some power that walks away. That one difference, small subgroups or none, is what separates Lie groups from the rest.

This card proves van Dantzig's theorem: every locally compact group (one with a compact neighbourhood of the identity) that is totally disconnected (its only connected pieces are single points) has compact open subgroups as small as asked. Compact such groups are exactly the profinite ones, assembled from finite groups. It then states the solution of Hilbert's fifth problem: a locally compact group is a Lie group exactly when it has no small subgroups.

**A locally compact group that falls into single points has a compact open subgroup inside every neighbourhood of the identity, like the tables congruent to I mod 4 in SL(2, ℤ₂); one with no small subgroups is a Lie group; and every locally compact group is built from these two kinds.**

**What kind of fact this is:** van Dantzig's theorem (1936) and the profinite description are theorems, proved on this card in Why it works. The no-small-subgroups property of Lie groups is proved here too. The converse, Gleason-Yamabe and the solution of Hilbert's fifth problem (1952 to 1953), is stated with sources, not proved: its proof fills a book. The SL(2, ℤ/2ⁿ) counts are exact for n up to 4; the formula is proved for every n.

### The picture: every locally compact group in two layers

```mermaid
flowchart TB
    G["locally compact group G<br/>example: GL(2, ℝ), SL(2, ℤ₂), ℝ × ℤ₂"] --> C["G0, the identity's connected piece<br/>connected, locally compact"]
    G --> D["G / G0<br/>totally disconnected, locally compact"]
    C -->|"Gleason-Yamabe (stated)"| L["a Lie group after dividing by<br/>a compact normal subgroup as small as asked"]
    D -->|"van Dantzig (proved)"| K["compact open subgroups as small as asked<br/>SL(2, ℤ₂): K_n, index 3 · 2^(3n−2)"]
    K -->|"compact case"| P["profinite: a limit of finite groups<br/>SL(2, ℤ₂) from SL(2, ℤ/2ⁿ)"]
```

The left branch holds the smooth part, the right branch the arithmetic part. Each arrow names the theorem that tames that layer.

---

## The formula

Notation first, in words. A **locally compact group** is a topological group ([Topological groups](01-topological-groups.md)) that is Hausdorff and in which the identity $`e`$ has a compact neighbourhood. **Totally disconnected** means every connected piece is a single point. **Compact open subgroup**: a subgroup that is a compact set and an open set at once.

```math
G \text{ locally compact, totally disconnected} \;\Longrightarrow\; \text{every neighbourhood } U \text{ of } e \text{ contains a compact open subgroup } K
```

**Read it aloud:** in a locally compact group made of single points, any neighbourhood of the identity, however small, holds a whole subgroup that is both compact and open.

The example has a count attached. $`K_n`$ is the set of tables in SL(2, ℤ₂) congruent to $`I`$ mod $`2^n`$:

```math
[\mathrm{SL}(2, \mathbb{Z}_2) : K_n] = \lvert \mathrm{SL}(2, \mathbb{Z}/2^n) \rvert = 3 \cdot 2^{3n-2}, \qquad [K_n : K_{n+1}] = 8
```

**Read it aloud:** the number of cosets of $`K_n`$ is the number of determinant-1 tables mod 2 to the n, which is 3 times 2 to the 3n minus 2; each step down divides by 8 more. For n = 2 that is 3 · 16 = 48.

The test that separates Lie groups:

```math
G \text{ is a Lie group} \iff G \text{ is locally compact and some neighbourhood } U \text{ of } e \text{ contains no subgroup except } \{e\}
```

**Read it aloud:** a locally compact group is a Lie group exactly when, near the identity, there is room with no small subgroups in it. Lie groups pass ([Lie group](../06-Lie%20Groups/01-lie-groups-and-matrix-groups.md)); SL(2, ℤ₂) fails, since every $`K_n`$ is a subgroup.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`G`$, $`e`$, $`I`$ | a locally compact group, its identity, the identity table | SL(2, ℤ₂) and $`I`$ | — |
| $`G_0`$ | the identity's connected piece | $`\{I\}`$ in SL(2, ℤ₂) | — |
| $`U`$, $`V`$ | neighbourhoods of $`e`$; $`V`$ is shrunk so that $`UV \subseteq U`$ | $`U = K_2 \cup gK_3`$, $`V = K_3`$ | smaller $`U`$ forces smaller $`V`$ |
| $`A`$, $`C`$, $`H`$ | in the proof: a compact open set around $`e`$, a compact neighbourhood holding it, the subgroup $`V`$ generates | $`A = U`$, $`H = K_3`$ | — |
| $`K`$, $`K_n`$, $`N`$ | a compact open subgroup (in Step 6, a compact normal one); the tables $`\equiv I`$ mod $`2^n`$; an open normal subgroup | $`K_2`$: tables $`\equiv I`$ mod 4 | larger n, smaller $`K_n`$ |
| $`n`$, $`m`$ | the power of 2 in the congruence | 2 | index grows 8-fold per step |
| $`\mathbb{Z}_2`$, $`\lvert x\rvert_2`$, $`\mathbb{Z}/2^n`$ | 2-adic integers; 2-adic size $`2^{-v}`$ when $`2^v`$ exactly divides $`x`$; whole numbers mod $`2^n`$ | $`\lvert 16\rvert_2 = 0.0625`$; ℤ/4 | more 2s, smaller size |
| $`[G:K]`$ | index: the number of cosets | 48 for $`K_2`$ | — |
| $`g`$, $`h`$, $`k`$ | single tables; a count of powers or multiples | $`g`$ = `[[2, 1], [1, 1]]`, $`h`$ = `[[1, 0.01], [0, 1]]`; $`h^{50}`$ first leaves the open ball | — |
| $`\mu`$ | Haar measure with total 1 | $`\mu(K_2) = 1/48`$ | — |
| $`G'`$ | an open subgroup in Gleason-Yamabe | $`G' = G`$ when $`G`$ is connected | — |
| $`X`$, $`r`$ | a Lie algebra element and a radius where exp is one-to-one | $`h = \exp X`$ | — |

Here $`g`$ is the house table and $`h`$ a small shear; $`k`$ never means a curvature on this card.

### When it holds

- **Locally compact.** The rationals ℚ with the ordinary distance are totally disconnected but not locally compact. An open subgroup holds an interval around 0, and then every rational: 355/113 is 315 times a rational inside (−0.01, 0.01). The only open subgroup is ℚ, which is not compact.
- **Totally disconnected, for van Dantzig.** ℝ is locally compact, but its only open subgroup is ℝ, since a connected group has no other ([Topological groups](01-topological-groups.md), Step 1).
- **Hausdorff.** Locally compact groups are taken Hausdorff throughout. Without it, the closure of $`\{e\}`$ is a subgroup inside every neighbourhood, and the "no small subgroups" test fails for a trivial reason.
- **Locally compact, for Hilbert's fifth problem.** The Hilbert space ℓ², a space of infinite lists with finite sum of squares, has no small subgroups: a vector of length 0.001 leaves the unit ball by its 1000th multiple. It is still no Lie group, since its unit vectors lie 1.414214 apart and no closed ball is compact.
- **"Lie group" means real Lie group.** SL(2, ℤ₂) is smooth in a 2-adic sense, but it is not a real manifold, and the theorem counts it as not Lie.

---

## Why it works

### Step 0: compactness plus continuity squeezes a subgroup out of a set

A compact open set near $`e`$ is not yet a subgroup. Continuity of multiplication says that multiplying by something close enough to $`e`$ barely moves a point. Compactness says "close enough" can be one size for all points of the set at once. So some small neighbourhood $`V`$ keeps the set inside itself under multiplication, and the subgroup that $`V`$ generates is trapped inside the set too.

### Step 1: a compact open set around the identity

The first job is topological. Let $`U`$ be any neighbourhood of $`e`$. Local compactness gives a compact neighbourhood $`C`$ of $`e`$, which can be taken inside $`U`$. The claim is that $`C`$ holds a set $`A`$ that is compact, open in $`G`$ and contains $`e`$.

The tool is a fact about compact Hausdorff spaces: the points that no clopen set (open and closed at once) can separate from $`e`$ form a connected set. In a totally disconnected space that set is just $`\{e\}`$. So clopen sets of $`C`$ can cut $`e`$ away from every other point.

<details>
<summary>Detailed proof: clopen sets around e shrink inside any neighbourhood</summary>

**The fact.** In a compact Hausdorff space $`X`$, let $`Q`$ be the intersection of all clopen sets holding a point $`x`$. Suppose $`Q`$ splits into closed parts $`A_0 \ni x`$ and $`B_0`$ that do not overlap. A compact Hausdorff space is normal ([Compactness with no distances, and Tychonoff](../../17-Topology/02-Topological%20Spaces/06-compactness-and-tychonoff.md), Step 7), so open sets $`O_A \supseteq A_0`$ and $`O_B \supseteq B_0`$ do not overlap. The clopen sets around $`x`$ have intersection $`Q`$, which misses the compact set $`X \setminus (O_A \cup O_B)`$. So finitely many of them already have an intersection $`D`$ inside $`O_A \cup O_B`$. Then $`D \cap O_A`$ is open, and it equals $`D \setminus O_B`$, so it is closed. It is clopen and holds $`x`$, so $`Q \subseteq O_A`$, and $`B_0`$ is empty. So $`Q`$ is connected, and in a totally disconnected space $`Q = \{x\}`$.

**The set A.** Apply this in $`X = C`$ with $`x = e`$. Let $`W`$ be the interior of $`C`$. Each point of the compact set $`C \setminus W`$ lies outside some clopen set of $`C`$ holding $`e`$. Finitely many such sets cover $`C \setminus W`$ by their outsides, so their intersection $`A`$ is clopen in $`C`$, holds $`e`$, and lies inside $`W`$. $`A`$ is closed in compact $`C`$, so it is compact. $`A`$ is open in $`C`$ and sits inside the open set $`W`$, so it is open in $`G`$.

</details>

In SL(2, ℤ₂) this step is free: the 2-adic balls are already compact and open. The code takes $`U = K_2 \cup gK_3`$, a compact open set of 72 points mod 16 that is not a subgroup, since it holds $`g`$ but not $`g^2`$.

### Step 2: van Dantzig's theorem

Let $`A`$ be compact, open, and hold $`e`$. For each $`a`$ in $`A`$, the product $`a \cdot e = a`$ lies in the open set $`A`$. Continuity of multiplication gives open sets $`W_a \ni a`$ and $`V_a \ni e`$ with $`W_a V_a \subseteq A`$.

Finitely many $`W_{a_1}, \ldots, W_{a_m}`$ cover the compact $`A`$. Let $`V`$ be the intersection of all $`V_{a_i}`$ and their inverse sets $`V_{a_i}^{-1}`$. Then $`V`$ is open, holds $`e`$, equals its own inverse set, and

```math
A V \subseteq A
```

**Read it aloud:** multiplying any point of A on the right by any point of V lands back in A.

Repeat: $`AV^2 = (AV)V \subseteq AV \subseteq A`$, and so on. Since $`e`$ is in $`A`$, every product $`V^j`$ of $`j`$ members of $`V`$ lies in $`A`$. The union $`H`$ of all $`V^j`$ is closed under products and inverses, so it is a subgroup. It is open, as a union of open sets. An open subgroup is closed ([Topological groups](01-topological-groups.md), Step 1), so $`H`$ is a closed subset of the compact $`A`$, hence compact. And $`H \subseteq A \subseteq U`$.

**The run in SL(2, ℤ₂).** Try $`V = K_m`$ for m = 1, 2, 3:

| $`V`$ | size of $`U V`$ mod 16 | inside $`U`$? |
| --- | --- | --- |
| $`K_1`$ | 1024 | no |
| $`K_2`$ | 128 | no |
| $`K_3`$ | 72 | **yes** |

So $`V = K_3`$. Its powers generate a subgroup of 8 points mod 16, which is $`K_3`$ itself, inside $`U`$.

### Step 3: the count for SL(2, ℤ₂)

Reducing a table mod $`2^n`$ is a continuous map of groups onto SL(2, ℤ/2ⁿ), and $`K_n`$ is its kernel (the tables sent to $`I`$). So $`K_n`$ is a normal subgroup. It is open, since tables agreeing mod $`2^n`$ are within $`2^{-n}`$ of each other in every entry. It is compact, as a closed set in the compact SL(2, ℤ₂). Its cosets match the tables mod $`2^n`$ one for one, so its index is $`\lvert \mathrm{SL}(2, \mathbb{Z}/2^n) \rvert`$.

Why each step multiplies by 8. A table in $`K_n`$ is $`I + 2^n X`$ for a table $`X`$. Mod $`2^{n+1}`$, only $`X`$ mod 2 matters, so there are 16 choices of $`X`$. The determinant is

```math
\det(I + 2^n X) = 1 + 2^n\,\mathrm{tr}\, X + 2^{2n} \det X
```

**Read it aloud:** the determinant of I plus 2 to the n times X is 1, plus 2 to the n times the trace of X (the sum of its diagonal), plus a term divisible by 2 to the 2n.

For $`n \ge 1`$, $`2n \ge n + 1`$, so determinant 1 mod $`2^{n+1}`$ means trace 0 mod 2. Half the 16 choices pass: 8. That is the Lie algebra of SL(2), trace-zero tables, showing up mod 2.

Every table mod $`2^n`$ also lifts to a determinant-1 table mod $`2^{n+1}`$. Some entry of a determinant-1 table is odd. Changing the entry diagonally opposite it by $`2^n`$ changes the determinant by $`2^n`$ times an odd number, which fixes it mod $`2^{n+1}`$. So the counts are $`6, 6 \cdot 8, 6 \cdot 8^2, \ldots`$, which is $`3 \cdot 2^{3n-2}`$. The code counts 6, 48, 384 and 3072 by brute force, and finds every table has exactly 8 lifts.

**Haar measure.** The Haar measure $`\mu`$ with total 1 ([Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md)) gives all 48 cosets of $`K_2`$ the same size, so $`\mu(K_2) = 1/48`$. A compact open subgroup is the natural unit of size in such a group.

### Step 4: the compact case is profinite

Let $`G`$ be compact and totally disconnected. Then:

1. **Open subgroups have finite index.** The cosets of an open $`K`$ are an open cover of compact $`G`$ with no overlap, so there are finitely many.
2. **Open normal subgroups exist inside each one.** The conjugates $`xKx^{-1}`$ depend only on the coset $`xK`$, so there are finitely many. Their intersection $`N`$ is open and normal.
3. **G is the limit of its finite quotients.** Send $`x`$ to its list of cosets $`(xN)`$, one entry per open normal $`N`$. This map is continuous and one-to-one, because the $`N`$ shrink to $`\{e\}`$ by van Dantzig. Its image is compact and dense in the space of consistent lists, so it is all of it. A continuous bijection from a compact space to a Hausdorff one has a continuous inverse.

A group built this way, as the consistent lists from a system of finite groups, is **profinite**. The converse also holds: such lists form a closed set in a product of finite sets, which is compact by Tychonoff's theorem and totally disconnected.

SL(2, ℤ₂) is the consistent lists of tables mod 2, 4, 8, … ; ℤ₂ is the consistent lists of remainders. The Galois group of all algebraic numbers over a field is profinite too ([Infinite Galois theory](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/12-infinite-galois-theory-and-the-krull-topology.md)), and there the open subgroups match finite extensions.

### Step 5: a Lie group has no small subgroups

In a Lie group, the exponential map ([Lie algebra](../06-Lie%20Groups/02-lie-algebras-and-the-exponential-map.md)) is one-to-one from a ball $`\lvert X\rvert < 2r`$ of the Lie algebra onto a neighbourhood of $`e`$, for some radius $`r`$. Let $`U`$ be the image of the smaller ball $`\lvert X\rvert < r`$.

Take $`h = \exp X`$ in $`U`$ with $`X \ne 0`$. The multiples $`kX`$ grow in steps shorter than $`r`$, so some $`k`$ has $`r \le \lvert kX\rvert < 2r`$. Then $`h^k = \exp(kX)`$, and because exp is one-to-one on the larger ball, $`h^k`$ is not in $`U`$. So no subgroup other than $`\{e\}`$ fits inside $`U`$.

**With numbers.** In SL(2, ℝ), $`h`$ = `[[1, 0.01], [0, 1]]` has $`h^k`$ = `[[1, 0.01k], [0, 1]]`. Its corner reaches 0.5 at $`k = 50`$, so $`h^{50}`$ is the first power outside the open ball "every entry less than 0.5 from $`I`$". The simplest group that fails is ℤ₂ itself: the ball $`\lvert x\rvert_2 \le 2^{-n}`$ around 0 is the subgroup $`2^n\mathbb{Z}_2`$, so every neighbourhood of 0 holds a subgroup other than $`\{0\}`$, and ℤ₂ is not a Lie group. For n = 4 the ball of radius 0.0625, kept to 12 binary digits, is exactly the multiples of 16, 256 of 4096 points, and it is closed under subtraction. In SL(2, ℤ₂), `[[1, 8], [0, 1]]` has all its powers in $`K_3`$; the code checks the first 4096 of them. The house table does the same: $`g`$ has order 3 mod 4, so $`g^3`$ = `[[13, 8], [8, 5]]` lies in $`K_2`$. Its order mod 2, 4, 8, 16, 32 is 3, 3, 6, 12, 24, so $`g^{12}`$ lies in $`K_4`$.

### Step 6: Gleason-Yamabe and Hilbert's fifth problem, stated

In 1900 Hilbert asked whether a group that is a continuous manifold (a topological manifold) must be smooth. The answer is yes, and more:

- **Gleason; Montgomery and Zippin (1952).** Gleason proved that a finite-dimensional locally compact group with no small subgroups is a Lie group. Montgomery and Zippin, with it, showed that every group that is a topological manifold is a Lie group. That answered Hilbert.
- **Yamabe (1953).** He removed "finite-dimensional": every locally compact group with no small subgroups is a Lie group.
- **The Gleason-Yamabe theorem**, in the form Tao's book states and proves. For every locally compact group $`G`$ and every neighbourhood $`U`$ of $`e`$, there is an open subgroup $`G'`$ and a compact normal subgroup $`K \subseteq U`$ of $`G'`$ such that $`G'/K`$ is a Lie group.

If $`G`$ is connected, its only open subgroup is $`G`$ itself, so $`G' = G`$: a connected locally compact group is a Lie group up to compact normal subgroups as small as asked. If $`G`$ is totally disconnected, van Dantzig gives $`G'`$ compact open and $`K = G'`$, with the trivial Lie group as quotient. SL(2, ℤ₂) fits: $`K_n \subseteq U`$ is compact normal, and SL(2, ℤ₂)$`/K_n`$ = SL(2, ℤ/2ⁿ) is a finite group, a Lie group of dimension 0.

The proof is not given here. Its idea, in words: with no small subgroups, how many powers a small element needs to escape a fixed neighbourhood works like a size. Smoothed by averaging against Haar measure, that size lets one build one-parameter subgroups as limits of powers of ever smaller elements. They form a finite-dimensional vector space, which becomes the Lie algebra. Tao's book gives the full proof.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| tables mod 2, det 1 | 3 · 2^(3 − 2) | 6 |
| new choices per step | trace-zero tables mod 2: half of 16 | 8 |
| index of $`K_2`$ | 6 × 8 | **48** |
| index of $`K_3`$ | 48 × 8 | 384 |
| Haar measure of $`K_2`$ | 1 / 48 | 1/48 |
| van Dantzig run | $`U K_1`$, $`U K_2`$, $`U K_3`$ against $`\lvert U\rvert`$ = 72 | 1024, 128, **72** |
| $`g^3`$ | `[[2, 1], [1, 1]]` cubed | `[[13, 8], [8, 5]]`, in $`K_2`$ |
| $`g^{12} - I`$ | 75024, 46368, 46368, 28656 are each divisible by 16 | 2-adic size 0.0625 |
| a real shear escapes | 0.01 × k reaches 0.5 | k = **50** |

The index of $`K_2`$ is 48, so 48 cosets of tables congruent mod 4 cover SL(2, ℤ₂), each with Haar measure 1/48; the same table that grows without end in ℝ shrinks onto $`I`$ in ℤ₂, which is why SL(2, ℤ₂) is no Lie group.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Counting GL(2, ℤ/4) for the index of $`K_2`$ | 96 | determinant 1 is a condition; GL allows determinant 3 |
| 16 lifts per step instead of 8 | index of $`K_3`$ = 1536, not 384 | the determinant pins the trace of the new bit |
| ℚ with the real topology given a compact open subgroup | 355/113 = 315 × a rational in (−0.01, 0.01) | not locally compact: the only open subgroup is ℚ |
| ℓ² taken as a Lie group because it has no small subgroups | unit vectors 1.414214 apart | not locally compact, so Gleason-Montgomery-Zippin does not apply |

The code prints all four.

---

## Code, from first principles, and it actually runs

Nothing is imported. The code works in SL(2, ℤ/16): every set it builds is a union of cosets of $`K_4`$, so the finite model is exact. It reaches the index by three independent roads: a brute count of determinant-1 tables, the formula $`3 \cdot 2^{3n-2}`$, and the lifts of each table one level up, checked against the 8 trace-zero tables mod 2. It also reaches 48 a fourth way, by Lagrange's count mod 16, and runs van Dantzig's proof on one compact open set.

### Python

```python
# Locally compact groups -- the check behind the card.  Nothing is imported.
# SL(2, Z_2) is studied through its finite shadows SL(2, Z/2^n): every set
# used here is a union of cosets of K_4, so working mod 16 is exact.
def mul(a, b, m):                        # 2 by 2 tables as (a, b, c, d), product mod m
    return ((a[0] * b[0] + a[1] * b[2]) % m, (a[0] * b[1] + a[1] * b[3]) % m,
            (a[2] * b[0] + a[3] * b[2]) % m, (a[2] * b[1] + a[3] * b[3]) % m)

def inv(a, m):                           # inverse of a determinant-1 table
    return (a[3] % m, -a[1] % m, -a[2] % m, a[0] % m)

def sl2(m):                              # road one: every table mod m, keep det 1
    r = range(m)
    return [(a, b, c, d) for a in r for b in r for c in r for d in r if (a * d - b * c) % m == 1]

def in_k(a, n):                          # is the table congruent to I mod 2^n?
    q = 2 ** n
    return a[0] % q == 1 and a[1] % q == 0 and a[2] % q == 0 and a[3] % q == 1

def yn(claim):
    return "yes" if claim else "no"

def val2(x):                             # how many times 2 divides x (x not 0)
    v = 0
    while x % 2 == 0:
        x, v = x // 2, v + 1
    return v

I, g = (1, 0, 0, 1), (2, 1, 1, 1)
size = {n: len(sl2(2 ** n)) for n in range(1, 5)}
for n in range(1, 5):
    print(f"|SL(2, Z/{2 ** n})| by brute count {size[n]}, by 3 * 2^(3n-2) {3 * 2 ** (3 * n - 2)}")
trace0 = sum(1 for a in range(2) for b in range(2) for c in range(2) for e in range(2) if (a + e) % 2 == 0)
print(f"road three: tables mod 2 with trace 0 (the step K_n -> K_n+1): {trace0}")
fibres = set()                           # road two: lifts of each table one level up
for n in range(1, 4):
    count = {}
    for a in sl2(2 ** (n + 1)):
        key = tuple(x % 2 ** n for x in a)
        count[key] = count.get(key, 0) + 1
    fibres |= set(count.values())
    print(f"mod {2 ** n} -> mod {2 ** (n + 1)}: {len(count)} tables, each with {sorted(set(count.values()))} lifts")
G16 = sl2(16)
K = {n: [a for a in G16 if in_k(a, n)] for n in range(1, 4)}
closed = all(mul(a, inv(b, 16), 16) in set(K[n]) for n in (2, 3) for a in K[n] for b in K[n])
normal = all(in_k(mul(mul(x, k, 16), inv(x, 16), 16), 2) for x in G16 for k in K[2])
print(f"K_1, K_2, K_3 mod 16: {len(K[1])}, {len(K[2])}, {len(K[3])} points of {len(G16)}")
print(f"K_2, K_3 closed under a * b^-1: {yn(closed)}; K_2 normal: {yn(normal)}")
print(f"index of K_2 by Lagrange mod 16: {len(G16) // len(K[2])}; Haar measure of K_2: 1/{len(G16) // len(K[2])}")
print(f"index ratios K_1:K_2, K_2:K_3 = {len(K[1]) // len(K[2])}, {len(K[2]) // len(K[3])}")
# van Dantzig's proof run on U = K_2 together with the coset g K_3
U = set(K[2]) | {mul(g, k, 16) for k in K[3]}
grow = []
for m in (1, 2, 3):
    UV = {mul(u, k, 16) for u in U for k in K[m]}
    grow.append(len(UV))
    print(f"U has {len(U)} points; U * K_{m} has {len(UV)}; inside U: {yn(UV <= U)}")
H, frontier = {I}, set(K[3])
while not frontier <= H:                 # union of V, V^2, V^3, ... for V = K_3
    H |= frontier
    frontier = {mul(h, v, 16) for h in H for v in K[3]}
print(f"subgroup generated by V = K_3: {len(H)} points, inside U: {yn(H <= U)}")
# no small subgroups: the house example g, huge in the reals, tiny 2-adically
orders = []
for n in range(1, 6):
    x, k = g, 1
    while x != I:
        x, k = mul(x, g, 2 ** n), k + 1
    orders.append(k)
print(f"order of g mod 2, 4, 8, 16, 32: {orders}")
p = (1, 0, 0, 1)
for _ in range(12):
    p = mul(p, g, 10 ** 30)              # exact: entries stay far below 10^30
d = [p[0] - 1, p[1], p[2], p[3] - 1]
print(f"g^3 = {mul(mul(g, g, 10 ** 9), g, 10 ** 9)}; g^12 = {p}")
print(f"2s dividing each entry of g^12 - I: {[val2(x) for x in d]}; 2-adic size 2^-4 = {2 ** -4}")
h8, stays = (1, 8, 0, 1), True
x = I
for k in range(1, 4097):
    x = mul(x, h8, 2 ** 12)
    stays = stays and in_k(x, 3)
print(f"[[1, 8], [0, 1]]^k for k = 1..4096 stays in K_3: {yn(stays)}")
ball = {0} | {x for x in range(1, 4096) if val2(x) >= 4}   # Z_2 to 12 binary digits: |x|_2 <= 2^-4
zsub = all((a - b) % 4096 in ball for a in ball for b in ball)
print(f"Z_2 to 12 binary digits: the ball |x|_2 <= {2 ** -4} holds {len(ball)} of 4096 points, the multiples of 16; closed under a - b: {yn(zsub)}")
x, k = (100, 0, 0, 100), 0              # h = [[1, 0.01], [0, 1]], entries kept as hundredths
while 2 * x[1] < x[0]:                   # until the corner entry of h^k reaches 0.5
    x, k = tuple(e // 100 for e in mul(x, (100, 1, 0, 100), 10 ** 12)), k + 1
print(f"[[1, 0.01], [0, 1]]^k first leaves the open ball of radius 0.5 at k = {k}: corner {x[1]}/100")
escape = k
k = 1
while 355 * 100 >= 113 * k:              # Q, real topology: 355/113 = k * (355/(113 k))
    k += 1
print(f"Q: 355/113 is {k} times a rational inside (-0.01, 0.01)")
j = 0                                    # l2 vector v = (0.0006, 0.0008), length 0.001
while (6 * j) ** 2 + (8 * j) ** 2 < 10000 ** 2:   # until |j v| reaches 1, in units of 0.0001
    j += 1
r2, z = 2.0, 1.0
for _ in range(40):
    z = (z + r2 / z) / 2
print(f"l2: unit vectors e_i, e_j lie {z:.6f} apart; a vector of length 0.001 leaves the unit ball at k = {j}")
gl4 = sum(1 for a in range(4) for b in range(4) for c in range(4) for e in range(4) if (a * e - b * c) % 2 == 1)
print(f"mistake: GL(2, Z/4) has {gl4}; 16 lifts per step gives index of K_3 = {6 * 16 * 16}, not {size[3]}")
assert all(size[n] == 3 * 2 ** (3 * n - 2) for n in size) and fibres == {8} == {trace0}
assert size[2] == 48 == len(G16) // len(K[2]) and closed and normal
assert grow == [1024, 128, 72] and H == set(K[3]) and len(H) == 8
assert orders == [3, 3, 6, 12, 24] and min(val2(x) for x in d) == 4 and stays
assert ball == set(range(0, 4096, 16)) and zsub                      # 2-adic size against multiples of 16
assert escape == 50 and k == 315 and j == 1000 and abs(z * z - 2) < 1e-12 and gl4 == 96
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
|SL(2, Z/2)| by brute count 6, by 3 * 2^(3n-2) 6
|SL(2, Z/4)| by brute count 48, by 3 * 2^(3n-2) 48
|SL(2, Z/8)| by brute count 384, by 3 * 2^(3n-2) 384
|SL(2, Z/16)| by brute count 3072, by 3 * 2^(3n-2) 3072
road three: tables mod 2 with trace 0 (the step K_n -> K_n+1): 8
mod 2 -> mod 4: 6 tables, each with [8] lifts
mod 4 -> mod 8: 48 tables, each with [8] lifts
mod 8 -> mod 16: 384 tables, each with [8] lifts
K_1, K_2, K_3 mod 16: 512, 64, 8 points of 3072
K_2, K_3 closed under a * b^-1: yes; K_2 normal: yes
index of K_2 by Lagrange mod 16: 48; Haar measure of K_2: 1/48
index ratios K_1:K_2, K_2:K_3 = 8, 8
U has 72 points; U * K_1 has 1024; inside U: no
U has 72 points; U * K_2 has 128; inside U: no
U has 72 points; U * K_3 has 72; inside U: yes
subgroup generated by V = K_3: 8 points, inside U: yes
order of g mod 2, 4, 8, 16, 32: [3, 3, 6, 12, 24]
g^3 = (13, 8, 8, 5); g^12 = (75025, 46368, 46368, 28657)
2s dividing each entry of g^12 - I: [4, 5, 5, 4]; 2-adic size 2^-4 = 0.0625
[[1, 8], [0, 1]]^k for k = 1..4096 stays in K_3: yes
Z_2 to 12 binary digits: the ball |x|_2 <= 0.0625 holds 256 of 4096 points, the multiples of 16; closed under a - b: yes
[[1, 0.01], [0, 1]]^k first leaves the open ball of radius 0.5 at k = 50: corner 50/100
Q: 355/113 is 315 times a rational inside (-0.01, 0.01)
l2: unit vectors e_i, e_j lie 1.414214 apart; a vector of length 0.001 leaves the unit ball at k = 1000
mistake: GL(2, Z/4) has 96; 16 lifts per step gives index of K_3 = 1536, not 384
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Locally compact groups -- the same check as the Python, in Rust.  No crates.
// SL(2, Z_2) is studied through its finite shadows SL(2, Z/2^n): every set
// used here is a union of cosets of K_4, so working mod 16 is exact.
use std::collections::{BTreeSet, HashMap, HashSet};
type T = (i128, i128, i128, i128);              // a 2 by 2 table as (a, b, c, d)

fn mul(a: T, b: T, m: i128) -> T {              // product mod m
    ((a.0 * b.0 + a.1 * b.2) % m, (a.0 * b.1 + a.1 * b.3) % m,
     (a.2 * b.0 + a.3 * b.2) % m, (a.2 * b.1 + a.3 * b.3) % m)
}

fn inv(a: T, m: i128) -> T {                    // inverse of a determinant-1 table
    (a.3.rem_euclid(m), (-a.1).rem_euclid(m), (-a.2).rem_euclid(m), a.0.rem_euclid(m))
}

fn sl2(m: i128) -> Vec<T> {                     // road one: every table mod m, keep det 1
    let mut out = Vec::new();
    for a in 0..m { for b in 0..m { for c in 0..m { for d in 0..m {
        if (a * d - b * c).rem_euclid(m) == 1 { out.push((a, b, c, d)) }
    }}}}
    out
}

fn in_k(a: T, n: u32) -> bool {                 // is the table congruent to I mod 2^n?
    let q = 1i128 << n;
    a.0 % q == 1 && a.1 % q == 0 && a.2 % q == 0 && a.3 % q == 1
}

fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn val2(mut x: i128) -> u32 {                   // how many times 2 divides x (x not 0)
    let mut v = 0;
    while x % 2 == 0 { x /= 2; v += 1 }
    v
}

fn main() {
    let (id, g): (T, T) = ((1, 0, 0, 1), (2, 1, 1, 1));
    let size: Vec<usize> = (0..5).map(|n| if n == 0 { 0 } else { sl2(1 << n).len() }).collect();
    for n in 1..5u32 {
        println!("|SL(2, Z/{})| by brute count {}, by 3 * 2^(3n-2) {}", 1 << n, size[n as usize], 3 << (3 * n - 2));
    }
    let mut trace0 = 0;
    for a in 0..2 { for _b in 0..2 { for _c in 0..2 { for e in 0..2 { if (a + e) % 2 == 0 { trace0 += 1 } }}}}
    println!("road three: tables mod 2 with trace 0 (the step K_n -> K_n+1): {}", trace0);
    let mut fibres: BTreeSet<usize> = BTreeSet::new();     // road two: lifts one level up
    for n in 1..4u32 {
        let q = 1i128 << n;
        let mut count: HashMap<T, usize> = HashMap::new();
        for a in sl2(2 * q) { *count.entry((a.0 % q, a.1 % q, a.2 % q, a.3 % q)).or_insert(0) += 1 }
        let lifts: BTreeSet<usize> = count.values().copied().collect();
        fibres.extend(lifts.iter());
        println!("mod {} -> mod {}: {} tables, each with {:?} lifts", q, 2 * q, count.len(), lifts.iter().collect::<Vec<_>>());
    }
    let g16 = sl2(16);
    let k: Vec<Vec<T>> = (0..4).map(|n| g16.iter().copied().filter(|&a| n > 0 && in_k(a, n)).collect()).collect();
    let mut closed = true;
    for n in 2..4 {
        let set: HashSet<T> = k[n].iter().copied().collect();
        for &a in &k[n] { for &b in &k[n] { closed = closed && set.contains(&mul(a, inv(b, 16), 16)) } }
    }
    let normal = g16.iter().all(|&x| k[2].iter().all(|&y| in_k(mul(mul(x, y, 16), inv(x, 16), 16), 2)));
    println!("K_1, K_2, K_3 mod 16: {}, {}, {} points of {}", k[1].len(), k[2].len(), k[3].len(), g16.len());
    println!("K_2, K_3 closed under a * b^-1: {}; K_2 normal: {}", yn(closed), yn(normal));
    println!("index of K_2 by Lagrange mod 16: {}; Haar measure of K_2: 1/{}", g16.len() / k[2].len(), g16.len() / k[2].len());
    println!("index ratios K_1:K_2, K_2:K_3 = {}, {}", k[1].len() / k[2].len(), k[2].len() / k[3].len());
    // van Dantzig's proof run on U = K_2 together with the coset g K_3
    let mut u: HashSet<T> = k[2].iter().copied().collect();
    for &y in &k[3] { u.insert(mul(g, y, 16)); }
    let mut grow = Vec::new();
    for m in 1..4 {
        let uv: HashSet<T> = u.iter().flat_map(|&a| k[m].iter().map(move |&y| mul(a, y, 16))).collect();
        grow.push(uv.len());
        println!("U has {} points; U * K_{} has {}; inside U: {}", u.len(), m, uv.len(), yn(uv.is_subset(&u)));
    }
    let mut h: HashSet<T> = [id].into_iter().collect();
    let mut frontier: HashSet<T> = k[3].iter().copied().collect();
    while !frontier.is_subset(&h) {             // union of V, V^2, V^3, ... for V = K_3
        h.extend(frontier.iter());
        frontier = h.iter().flat_map(|&a| k[3].iter().map(move |&v| mul(a, v, 16))).collect();
    }
    let k3: HashSet<T> = k[3].iter().copied().collect();
    println!("subgroup generated by V = K_3: {} points, inside U: {}", h.len(), yn(h.is_subset(&u)));
    // no small subgroups: the house example g, huge in the reals, tiny 2-adically
    let mut orders = Vec::new();
    for n in 1..6 {
        let (mut x, mut c) = (g, 1);
        while x != id { x = mul(x, g, 1 << n); c += 1 }
        orders.push(c);
    }
    println!("order of g mod 2, 4, 8, 16, 32: {:?}", orders);
    let mut p = id;
    for _ in 0..12 { p = mul(p, g, 1_000_000_000_000_000_000_000_000_000_000) }
    let d = [p.0 - 1, p.1, p.2, p.3 - 1];
    println!("g^3 = {:?}; g^12 = {:?}", mul(mul(g, g, 1_000_000_000), g, 1_000_000_000), p);
    let vals: Vec<u32> = d.iter().map(|&x| val2(x)).collect();
    println!("2s dividing each entry of g^12 - I: {:?}; 2-adic size 2^-4 = {}", vals, 2f64.powi(-4));
    let (h8, mut stays, mut x) = ((1, 8, 0, 1), true, id);
    for _ in 1..4097 { x = mul(x, h8, 1 << 12); stays = stays && in_k(x, 3) }
    println!("[[1, 8], [0, 1]]^k for k = 1..4096 stays in K_3: {}", yn(stays));
    let ball: HashSet<i128> = (0..4096i128).filter(|&x| x == 0 || val2(x) >= 4).collect();   // Z_2, 12 digits: |x|_2 <= 2^-4
    let zsub = ball.iter().all(|&a| ball.iter().all(|&b| ball.contains(&(a - b).rem_euclid(4096))));
    println!("Z_2 to 12 binary digits: the ball |x|_2 <= {} holds {} of 4096 points, the multiples of 16; closed under a - b: {}", 2f64.powi(-4), ball.len(), yn(zsub));
    let (mut x, mut c): (T, i64) = ((100, 0, 0, 100), 0);   // h = [[1, 0.01], [0, 1]], in hundredths
    while 2 * x.1 < x.0 {                       // until the corner entry of h^k reaches 0.5
        let y = mul(x, (100, 1, 0, 100), 1_000_000_000_000);
        x = (y.0 / 100, y.1 / 100, y.2 / 100, y.3 / 100);
        c += 1;
    }
    println!("[[1, 0.01], [0, 1]]^k first leaves the open ball of radius 0.5 at k = {}: corner {}/100", c, x.1);
    let escape = c;
    let mut q = 1;
    while 355 * 100 >= 113 * q { q += 1 }       // Q, real topology: 355/113 = q * (355/(113 q))
    println!("Q: 355/113 is {} times a rational inside (-0.01, 0.01)", q);
    let mut j: i64 = 0;                         // l2 vector v = (0.0006, 0.0008), length 0.001
    while (6 * j).pow(2) + (8 * j).pow(2) < 10000 * 10000 { j += 1 }   // until |j v| reaches 1, units 0.0001
    let mut z = 1.0f64;
    for _ in 0..40 { z = (z + 2.0 / z) / 2.0 }
    println!("l2: unit vectors e_i, e_j lie {:.6} apart; a vector of length 0.001 leaves the unit ball at k = {}", z, j);
    let mut gl4 = 0;
    for a in 0..4 { for b in 0..4 { for c in 0..4 { for e in 0..4 { if (a * e - b * c) % 2 != 0 { gl4 += 1 } }}}}
    println!("mistake: GL(2, Z/4) has {}; 16 lifts per step gives index of K_3 = {}, not {}", gl4, 6 * 16 * 16, size[3]);
    assert!((1..5u32).all(|n| size[n as usize] == 3 << (3 * n - 2)) && fibres.iter().copied().collect::<Vec<_>>() == vec![trace0]);
    assert!(size[2] == 48 && g16.len() / k[2].len() == 48 && closed && normal);
    assert!(grow == vec![1024, 128, 72] && h == k3 && h.len() == 8);
    assert!(orders == vec![3, 3, 6, 12, 24] && vals.iter().min() == Some(&4) && stays);
    assert!(ball == (0..4096i128).step_by(16).collect::<HashSet<i128>>() && zsub);   // 2-adic size against multiples of 16
    assert!(escape == 50 && q == 315 && j == 1000 && (z * z - 2.0).abs() < 1e-12 && gl4 == 96);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
|SL(2, Z/2)| by brute count 6, by 3 * 2^(3n-2) 6
|SL(2, Z/4)| by brute count 48, by 3 * 2^(3n-2) 48
|SL(2, Z/8)| by brute count 384, by 3 * 2^(3n-2) 384
|SL(2, Z/16)| by brute count 3072, by 3 * 2^(3n-2) 3072
road three: tables mod 2 with trace 0 (the step K_n -> K_n+1): 8
mod 2 -> mod 4: 6 tables, each with [8] lifts
mod 4 -> mod 8: 48 tables, each with [8] lifts
mod 8 -> mod 16: 384 tables, each with [8] lifts
K_1, K_2, K_3 mod 16: 512, 64, 8 points of 3072
K_2, K_3 closed under a * b^-1: yes; K_2 normal: yes
index of K_2 by Lagrange mod 16: 48; Haar measure of K_2: 1/48
index ratios K_1:K_2, K_2:K_3 = 8, 8
U has 72 points; U * K_1 has 1024; inside U: no
U has 72 points; U * K_2 has 128; inside U: no
U has 72 points; U * K_3 has 72; inside U: yes
subgroup generated by V = K_3: 8 points, inside U: yes
order of g mod 2, 4, 8, 16, 32: [3, 3, 6, 12, 24]
g^3 = (13, 8, 8, 5); g^12 = (75025, 46368, 46368, 28657)
2s dividing each entry of g^12 - I: [4, 5, 5, 4]; 2-adic size 2^-4 = 0.0625
[[1, 8], [0, 1]]^k for k = 1..4096 stays in K_3: yes
Z_2 to 12 binary digits: the ball |x|_2 <= 0.0625 holds 256 of 4096 points, the multiples of 16; closed under a - b: yes
[[1, 0.01], [0, 1]]^k first leaves the open ball of radius 0.5 at k = 50: corner 50/100
Q: 355/113 is 315 times a rational inside (-0.01, 0.01)
l2: unit vectors e_i, e_j lie 1.414214 apart; a vector of length 0.001 leaves the unit ball at k = 1000
mistake: GL(2, Z/4) has 96; 16 lifts per step gives index of K_3 = 1536, not 384
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves van Dantzig's theorem for every such group, the count of SL(2, ℤ/2ⁿ) for every n, and the small subgroups of ℤ₂.

- Take a locally compact group that is totally disconnected, and any neighbourhood $`U`$ of $`e`$. Then $`U`$ contains a compact open subgroup.
- Take any $`n \ge 1`$. Then SL(2, ℤ/2ⁿ), the determinant-1 tables mod $`2^n`$, has exactly $`3 \cdot 2^{3n-2}`$ tables.
- Take any neighbourhood of 0 in ℤ₂. Then it holds a subgroup other than $`\{0\}`$, so ℤ₂ fails the no-small-subgroups test.
- Listing every table gives 6 for SL(2, ℤ/2), 48 for SL(2, ℤ/4) and 96 for GL(2, ℤ/4).
- Listing the 16 tables mod 2 finds 8 with trace 0, the factor per step.
- Take the house table $`g`$. Then $`g^3`$ = `[[13, 8], [8, 5]]`, and $`g`$ has order 3 mod 4, so $`g^3`$ lies in $`K_2`$.
- Take $`g^{12}`$ = `[[75025, 46368], [46368, 28657]]`. Then every entry of $`g^{12} - I`$ is divisible by 16, so $`g^{12}`$ lies in $`K_4`$.

The van Dantzig run mod 16, the real shear, and the ℚ and ℓ² failures are left to the Python and Rust checks.

```lean
-- Locally compact groups: every neighbourhood of the identity in a locally compact, Hausdorff, totally disconnected group holds a compact open subgroup, SL(2, Z/2^n) has 3 * 2^(3n-2) elements, and the 2-adic integers have small subgroups.
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Separation.Regular
import Mathlib.RingTheory.ZMod.LocalRing
import Mathlib.Data.Nat.Totient
import Mathlib.Tactic.LinearCombination

open scoped Topology

/-- `SL(2, R)` is in bijection with the quadruples `(a, b, c, d)` with `a d - b c = 1`. -/
def SL2EquivQuad (R : Type*) [CommRing R] :
    Matrix.SpecialLinearGroup (Fin 2) R ≃
      {x : R × R × R × R // x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} where
  toFun A := ⟨((A : Matrix (Fin 2) (Fin 2) R) 0 0, (A : Matrix (Fin 2) (Fin 2) R) 0 1,
      (A : Matrix (Fin 2) (Fin 2) R) 1 0, (A : Matrix (Fin 2) (Fin 2) R) 1 1), by
    have := A.2; rw [Matrix.det_fin_two] at this; exact this⟩
  invFun x := ⟨!![x.1.1, x.1.2.1; x.1.2.2.1, x.1.2.2.2], by
    rw [Matrix.det_fin_two_of]; exact x.2⟩
  left_inv A := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  right_inv x := rfl

/-- Quadruples with `a` a unit. -/
noncomputable def quadUnitEquiv (R : Type*) [CommRing R] :
    {x : {x : R × R × R × R // x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} // IsUnit x.1.1} ≃
      Rˣ × R × R where
  toFun x := (x.2.unit, x.1.1.2.1, x.1.1.2.2.1)
  invFun y := ⟨⟨((y.1 : R), y.2.1, y.2.2, (↑y.1⁻¹ : R) * (1 + y.2.1 * y.2.2)), by
    simp only; rw [← mul_assoc, Units.mul_inv, one_mul]; ring⟩, y.1.isUnit⟩
  left_inv x := by
    obtain ⟨⟨⟨a, b, c, d⟩, h⟩, ha⟩ := x
    simp only at h ha
    ext
    · simp
    · simp
    · simp
    · simp only
      rw [Units.inv_mul_eq_iff_eq_mul, IsUnit.unit_spec]
      linear_combination -h
  right_inv y := by
    obtain ⟨u, b, c⟩ := y
    ext <;> simp

/-- Over a local ring, if `a d - b c = 1` and `a` is not a unit, then `b` is a unit. -/
theorem isUnit_b_of_not_isUnit_a {R : Type*} [CommRing R] [IsLocalRing R] {a b c d : R}
    (h : a * d - b * c = 1) (ha : ¬ IsUnit a) : IsUnit b := by
  have had : ¬ IsUnit (a * d) := fun h' => ha (isUnit_of_mul_isUnit_left h')
  have h1 : IsUnit (1 - a * d) :=
    (IsLocalRing.isUnit_or_isUnit_one_sub_self (a * d)).resolve_left had
  have : b * c = -(1 - a * d) := by rw [← h]; ring
  exact isUnit_of_mul_isUnit_left (this ▸ h1.neg)

/-- Quadruples with `a` not a unit, over a local ring: then `b` is a unit. -/
noncomputable def quadNonunitEquiv (R : Type*) [CommRing R] [IsLocalRing R] :
    {x : {x : R × R × R × R // x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} // ¬ IsUnit x.1.1} ≃
      {a : R // ¬ IsUnit a} × Rˣ × R where
  toFun x := (⟨x.1.1.1, x.2⟩, (isUnit_b_of_not_isUnit_a x.1.2 x.2).unit, x.1.1.2.2.2)
  invFun y := ⟨⟨((y.1 : R), (y.2.1 : R), (↑y.2.1⁻¹ : R) * (y.1 * y.2.2 - 1), y.2.2), by
    simp only; rw [← mul_assoc, Units.mul_inv, one_mul]; ring⟩, y.1.2⟩
  left_inv x := by
    obtain ⟨⟨⟨a, b, c, d⟩, h⟩, ha⟩ := x
    simp only at h ha
    ext
    · simp
    · simp
    · simp only
      rw [Units.inv_mul_eq_iff_eq_mul, IsUnit.unit_spec]
      linear_combination h
    · simp
  right_inv y := by
    obtain ⟨a, u, d⟩ := y
    ext <;> simp

theorem card_SL2_local (R : Type*) [CommRing R] [IsLocalRing R] [Fintype R] [DecidableEq R] :
    Nat.card (Matrix.SpecialLinearGroup (Fin 2) R) =
      Nat.card Rˣ * Nat.card R ^ 2 + (Nat.card R - Nat.card Rˣ) * Nat.card Rˣ * Nat.card R := by
  classical
  rw [Nat.card_congr (SL2EquivQuad R),
    Nat.card_congr (Equiv.sumCompl (fun x : {x : R × R × R × R //
      x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} => IsUnit x.1.1)).symm,
    Nat.card_sum, Nat.card_congr (quadUnitEquiv R), Nat.card_congr (quadNonunitEquiv R)]
  simp only [Nat.card_prod]
  have hnu : Nat.card {a : R // ¬ IsUnit a} = Nat.card R - Nat.card Rˣ := by
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype_compl, Nat.card_eq_fintype_card,
      Nat.card_eq_fintype_card]
    congr 1
    exact (Fintype.card_congr
      { toFun := fun u : Rˣ => (⟨u, u.isUnit⟩ : {a : R // IsUnit a})
        invFun := fun a => a.2.unit
        left_inv := fun u => by ext; simp
        right_inv := fun a => by ext; simp }).symm
  rw [hnu]; ring

#print axioms SL2EquivQuad
#print axioms quadUnitEquiv
#print axioms isUnit_b_of_not_isUnit_a
#print axioms quadNonunitEquiv
#print axioms card_SL2_local

/-- **van Dantzig's theorem.** In a topological group that is Hausdorff, locally compact
(the identity has a compact neighbourhood) and totally disconnected (its only connected
pieces are single points), every neighbourhood `U` of the identity contains a subgroup
that is both compact and open. -/
theorem exists_compact_open_subgroup_subset_nhds_one
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [LocallyCompactSpace G] [TotallyDisconnectedSpace G]
    {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ K : OpenSubgroup G, IsCompact (K : Set G) ∧ (K : Set G) ⊆ U := by
  obtain ⟨C, hCc, hC⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds (1 : G)
  obtain ⟨W, ⟨hWc, hW1⟩, hWsub⟩ :=
    (nhds_basis_isClopen (1 : G)).mem_iff.mp (Filter.inter_mem hU hC)
  have hWcpt : IsCompact W := hCc.of_isClosed_subset hWc.isClosed (hWsub.trans Set.inter_subset_right)
  obtain ⟨V, hV, hWV⟩ := compact_open_separated_mul_right hWcpt hWc.isOpen subset_rfl
  let S : Subgroup G :=
    { carrier := {g | ∀ w ∈ W, w * g ∈ W ∧ w * g⁻¹ ∈ W}
      mul_mem' := by
        intro a b ha hb w hw
        refine ⟨?_, ?_⟩
        · rw [← mul_assoc]; exact (hb _ (ha w hw).1).1
        · rw [mul_inv_rev, ← mul_assoc]; exact (ha _ (hb w hw).2).2
      one_mem' := by intro w hw; simpa using hw
      inv_mem' := by
        intro a ha w hw
        simpa [and_comm] using ha w hw }
  have hVS : V ∩ V⁻¹ ⊆ (S : Set G) := by
    intro g hg w hw
    exact ⟨hWV (Set.mul_mem_mul hw hg.1), hWV (Set.mul_mem_mul hw hg.2)⟩
  have hSn : (S : Set G) ∈ 𝓝 (1 : G) :=
    Filter.mem_of_superset (Filter.inter_mem hV (inv_mem_nhds_one G hV)) hVS
  let K : OpenSubgroup G := ⟨S, Subgroup.isOpen_of_mem_nhds S hSn⟩
  have hKW : (K : Set G) ⊆ W := fun g hg => by simpa using (hg 1 hW1).1
  exact ⟨K, hWcpt.of_isClosed_subset K.isClosed hKW, hKW.trans (hWsub.trans Set.inter_subset_left)⟩

/-- **The index of `K_n`.** For every `n ≥ 1` the group `SL(2, ℤ/2ⁿ)` of 2 by 2 tables
mod `2ⁿ` with determinant 1, whose size is the index of `K_n` in `SL(2, ℤ₂)`, has
exactly `3 · 2^(3n − 2)` elements: 6, 48, 384, 3072, … , each step 8 times the last. -/
theorem card_SL_two_zmod_two_pow (n : ℕ) (hn : 1 ≤ n) :
    Nat.card (Matrix.SpecialLinearGroup (Fin 2) (ZMod (2 ^ n))) = 3 * 2 ^ (3 * n - 2) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : NeZero n := ⟨by omega⟩
  rw [card_SL2_local, Nat.card_zmod, Nat.card_eq_fintype_card (α := (ZMod (2 ^ n))ˣ),
    ZMod.card_units_eq_totient, Nat.totient_prime_pow Nat.prime_two (by omega)]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have e1 : m + 1 - 1 = m := by omega
  have e2 : 3 * (m + 1) - 2 = 3 * m + 1 := by omega
  rw [e1, e2, pow_succ 2 m]
  have e3 : 2 ^ m * 2 - 2 ^ m * (2 - 1) = 2 ^ m := by omega
  rw [e3]
  ring

/-- **ℤ₂ has small subgroups.** Every neighbourhood of 0 in the 2-adic integers contains
a subgroup other than `{0}` (a ball `2ᵏ ℤ₂`), so ℤ₂ fails the no-small-subgroups test
that every Lie group passes. -/
theorem padicInt_two_has_small_subgroups
    {U : Set ℤ_[2]} (hU : U ∈ 𝓝 (0 : ℤ_[2])) :
    ∃ H : AddSubgroup ℤ_[2], H ≠ ⊥ ∧ (H : Set ℤ_[2]) ⊆ U := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have h2 : ‖(2 : ℤ_[2])‖ < 1 := by
    have := PadicInt.norm_p (p := 2); push_cast at this; rw [this]; norm_num
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε h2
  refine ⟨AddSubgroup.zmultiples ((2 : ℤ_[2]) ^ k), ?_, ?_⟩
  · intro h
    have : (2 : ℤ_[2]) ^ k ∈ AddSubgroup.zmultiples ((2 : ℤ_[2]) ^ k) :=
      AddSubgroup.mem_zmultiples _
    rw [h, AddSubgroup.mem_bot] at this
    exact pow_ne_zero k two_ne_zero this
  · rintro x ⟨n, rfl⟩
    apply hball
    simp only [Metric.mem_ball, dist_zero_right]; rw [zsmul_eq_mul, norm_mul, norm_pow]
    calc ‖(n : ℤ_[2])‖ * ‖(2 : ℤ_[2])‖ ^ k ≤ 1 * ‖(2 : ℤ_[2])‖ ^ k := by
          gcongr; exact PadicInt.norm_le_one _
      _ < ε := by rw [one_mul]; exact hk

/-! Worked numbers from the card, checked exactly. -/

-- |SL(2, Z/2)| = 6 and |SL(2, Z/4)| = 48: the index of K_1 and of K_2.
example : ((Finset.univ : Finset (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2)).filter
    (fun x => x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1)).card = 6 := by decide
example : ((Finset.univ : Finset (ZMod 4 × ZMod 4 × ZMod 4 × ZMod 4)).filter
    (fun x => x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1)).card = 48 := by decide

-- The mistake: GL(2, Z/4) has 96 tables, not 48.
example : ((Finset.univ : Finset (ZMod 4 × ZMod 4 × ZMod 4 × ZMod 4)).filter
    (fun x => IsUnit (x.1 * x.2.2.2 - x.2.1 * x.2.2.1))).card = 96 := by decide

-- Trace-zero tables mod 2: 8 of the 16, the factor per step; 6 · 8 = 48, 48 · 8 = 384.
example : ((Finset.univ : Finset (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2)).filter
    (fun x => x.1 + x.2.2.2 = 0)).card = 8 := by decide
example : 3 * 2 ^ (3 * 2 - 2) = 6 * 8 ∧ 3 * 2 ^ (3 * 3 - 2) = 48 * 8 ∧
    3 * 2 ^ (3 * 4 - 2) = 3072 := by norm_num

-- The house table g = [[2, 1], [1, 1]]: g^3 and g^12 over the integers.
example : !![(2 : ℤ), 1; 1, 1] ^ 3 = !![13, 8; 8, 5] := by decide
example : !![(2 : ℤ), 1; 1, 1] ^ 12 = !![75025, 46368; 46368, 28657] := by decide

-- g^12 - I is divisible by 16 in every entry: g^12 lies in K_4.
example : (16 : ℤ) ∣ 75024 ∧ (16 : ℤ) ∣ 46368 ∧ (16 : ℤ) ∣ 28656 := by decide

-- g has order 3 mod 4, so g^3 lies in K_2.
example : !![(2 : ZMod 4), 1; 1, 1] ^ 3 = 1 ∧ !![(2 : ZMod 4), 1; 1, 1] ≠ 1 := by decide

#print axioms exists_compact_open_subgroup_subset_nhds_one
#print axioms card_SL_two_zmod_two_pow
#print axioms padicInt_two_has_small_subgroups
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'SL2EquivQuad' depends on axioms: [propext, Classical.choice, Quot.sound]
'quadUnitEquiv' depends on axioms: [propext, Classical.choice]
'isUnit_b_of_not_isUnit_a' depends on axioms: [propext]
'quadNonunitEquiv' depends on axioms: [propext, Classical.choice]
'card_SL2_local' depends on axioms: [propext, Classical.choice, Quot.sound]
'exists_compact_open_subgroup_subset_nhds_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'card_SL_two_zmod_two_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'padicInt_two_has_small_subgroups' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it. The asserts are pinned to the card's numbers, so expect one to stop the program.
> - **Another table.** Set `g` to `(3, 1, 2, 1)`, also determinant 1. Guess its order mod 2 first. The run prints orders 2, 4, 4, 8, 16, and the orders assert stops it. Its powers still fall into every $`K_n`$, so it too lies in small subgroups.
> - **Drop the extra coset.** Set `U = set(K[2])`, a subgroup already. Guess which `K_m` passes first: $`K_2`$, with $`U K_1`$ at 512 and $`U K_2`$ at 64. The van Dantzig assert stops the run.
> - **Coarser shear.** Change `(100, 1, 0, 100)` to `(100, 5, 0, 100)`, a shear by 0.05. Guess the escape power: 10, and the escape assert stops the run.

---

## The usual mistake

> [!warning]
> **Reading "totally disconnected" as "discrete" or "finite".** $`K_2`$ is compact and open, but it is not a finite set. Mod 16 it shows 64 tables, mod 32 it would show 512, and in SL(2, ℤ₂) it is uncountable. Only its index, 48, is finite. Van Dantzig gives a subgroup of finite index inside a compact group, not a finite subgroup.
>
> - **Counting all invertible tables.** GL(2, ℤ/4) has 96 tables; the index of $`K_2`$ in SL(2, ℤ₂) is 48.
> - **Sixteen choices per step.** Four entries each gain one new bit, but the determinant fixes the trace: 8 per step, so 384 for $`K_3`$, not 1536.
> - **Judging smallness with the real distance.** $`g^{12}`$ has entries up to 75025, yet in SL(2, ℤ₂) it lies within 0.0625 of $`I`$. The topology decides what "near the identity" means.
> - **Forgetting local compactness.** ℚ and ℓ² are both topological groups; neither has a compact open subgroup, and ℓ² has no small subgroups yet is no Lie group.

---

## Where you meet it in real life

- **Number theory.** $`K_n`$ meets the whole-number tables SL(2, ℤ) in the congruence subgroup Γ(2ⁿ) of modular forms, the tables $`\equiv I`$ mod $`2^n`$. The level of a modular form is chosen as a compact open subgroup exactly as in Step 3.
- **Galois groups.** The symmetries of all algebraic numbers form a profinite group, and Step 4 is why each finite extension matches an open subgroup ([Infinite Galois theory](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/12-infinite-galois-theory-and-the-krull-topology.md)).
- **Symmetries of trees and networks.** The automorphism group of an infinite regular tree is totally disconnected and locally compact. The symmetries fixing one vertex form a compact open subgroup, and current research on such groups starts from van Dantzig.
- **Additive combinatorics.** Tao, Breuillard and Green used Gleason-Yamabe to classify "approximate groups", finite sets that barely grow when multiplied by themselves, and to sharpen Gromov's theorem on groups of polynomial growth.

> **Say it back**
> A locally compact group that falls into single points has, inside every neighbourhood of the identity, a subgroup that is compact and open. The proof shrinks a compact open set's neighbourhood until multiplication keeps the set inside itself, then takes the subgroup it generates. In SL(2, ℤ₂) these are the tables congruent to I mod 2ⁿ, with index 6, 48, 384 and each step 8 times the last. Compact such groups are profinite, limits of finite groups. A locally compact group is a Lie group exactly when it has no small subgroups, which is how SL(2, ℤ₂) fails and SL(2, ℝ) passes.

---

## What this builds on

- [Topological groups](01-topological-groups.md): open subgroups are closed, the identity's piece $`G_0`$, and $`G/G_0`$ totally disconnected.
- [Lie's theorems](../06-Lie%20Groups/11-lies-theorems-and-covering-groups.md): a Lie group is fixed near the identity by its Lie algebra, the structure Gleason-Yamabe reaches.
- [Infinite Galois theory](../../21-Algebraic%20and%20analytic%20number%20theory/05-Fields%20and%20Galois%20Theory/12-infinite-galois-theory-and-the-krull-topology.md): the first profinite groups, with open subgroups matching finite extensions.
- [Haar measure](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/02-haar-measure.md): the fair size that gives a compact open subgroup measure one over its index.
- [Compactness with no distances, and Tychonoff](../../17-Topology/02-Topological%20Spaces/06-compactness-and-tychonoff.md): compact Hausdorff spaces are normal, and products of finite sets are compact.

## Where this goes next

- [Structure of locally compact abelian groups](03-structure-of-locally-compact-abelian-groups.md): the next card, where a compactly generated abelian group is built from $`\mathbb{R}^a`$, $`\mathbb{Z}^b`$ and a compact piece, and every locally compact abelian group has an open subgroup $`\mathbb{R}^a \times K`$ with K compact.
- [Pontryagin duality as a dictionary](04-duality-for-locally-compact-abelian-groups-and-the-solenoid.md): profinite abelian groups matched with torsion groups, and the solenoid as a limit of circles.
- [Unitary representations of a locally compact group](08-unitary-representations-and-group-c-star-algebras.md): how a locally compact group acts by unitary operators on a Hilbert space, and the group C\*-algebra whose representations are exactly those actions.
- [The Hilbert-Smith conjecture](../../25-Frontier/04-Geometry%20and%20Combinatorics/14-hilbert-smith-conjecture.md): whether ℤ_p, the standard group with small subgroups, can act faithfully on a manifold.

The question this card leaves open: Gleason-Yamabe settles which locally compact groups are Lie, but can a group with small subgroups, such as ℤ₂, act faithfully on a manifold (every element other than $`e`$ moving some point)? That is the Hilbert-Smith conjecture, open in general as of 2026-11-30.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- van Dantzig, David. "Zur topologischen Algebra. III. Brouwersche und Cantorsche Gruppen." *Compositio Mathematica* 3 (1936), 408–426. [Numdam](https://www.numdam.org/item/CM_1936__3__408_0/). The compact open subgroup theorem for totally disconnected locally compact groups.
- Gleason, Andrew M. "Groups without small subgroups." *Annals of Mathematics* 56 (1952), 193–212. [DOI](https://doi.org/10.2307/1969795). The key step: a finite-dimensional locally compact group with no small subgroups is a Lie group.
- Montgomery, Deane, and Leo Zippin. "Small subgroups of finite-dimensional groups." *Annals of Mathematics* 56 (1952), 213–241. [DOI](https://doi.org/10.2307/1969796). With Gleason, the solution of Hilbert's fifth problem.
- Yamabe, Hidehiko. "A generalization of a theorem of Gleason." *Annals of Mathematics* 58 (1953), 351–365. [DOI](https://doi.org/10.2307/1969792). Removes finite dimension from Gleason's theorem: every locally compact group with no small subgroups is a Lie group.
- Tao, Terence. *Hilbert's Fifth Problem and Related Topics*. Graduate Studies in Mathematics 153, American Mathematical Society, 2014. [DOI](https://doi.org/10.1090/gsm/153). The Gleason-Yamabe theorem in the form stated here, with a complete modern proof, van Dantzig's theorem, and the uses in approximate groups.
