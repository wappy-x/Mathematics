# Divisible abelian groups: each one is a direct sum of copies of Q and of Prufer groups, and it splits off from any abelian group that contains it

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Divisible abelian groups

---

## General Overview

Measure the hand of a clock in whole turns. Two o'clock is 1/6 of a turn. Add turns and forget the whole ones: 1/2 + 2/3 is 7/6 of a turn, and the hand stands at 1/6 again. The rational fractions of a turn, added this way, form the group $`\mathbb{Q}/\mathbb{Z}`$ ("Q mod Z"): the fractions with the whole numbers thrown away.

Every position in this group can be split into any number of equal steps: x/n, taken n times, gives x. No finite clock can do that. On a dial with 360 marks, only 180 marks are twice another mark. A group in which every member can be divided by every whole number is **divisible**.

Divisible groups are rare, and the ones that exist are all built from two kinds of brick:

- the rationals $`\mathbb{Q}`$ under addition;
- for each prime p, the **Prüfer group** $`\mathbb{Z}(p^\infty)`$: the fractions $`a/p^k`$ of a turn, whose denominators are powers of p.

The turn 1/6 shows the second kind at work. It is 1/2 + 2/3: a piece that returns to 0 after 2 repeats plus a piece that returns to 0 after 3. Every rational turn splits this way, one piece per prime, so $`\mathbb{Q}/\mathbb{Z} = \mathbb{Z}(2^\infty) \oplus \mathbb{Z}(3^\infty) \oplus \mathbb{Z}(5^\infty) \oplus \cdots`$.

Divisibility also matters for groups that are not divisible. A divisible subgroup always splits off from the group around it. So every abelian group is its divisible part plus a part with none, like the whole numbers $`\mathbb{Z}`$.

**A divisible abelian group is a sum of copies of Q and of Prüfer groups, counted by two invariants, and it splits off as a direct summand from every abelian group that contains it.**

**What kind of fact this is:** two theorems, proved on this card in Why it works: the splitting theorem, by Zorn's lemma, and the structure theorem. That divisible means injective over $`\mathbb{Z}`$ (Baer's criterion) is stated here and proved on a later card. The code checks finite windows of these groups; that is evidence for the formulas, not a proof.

### The picture: the circle, taken apart

```mermaid
flowchart TB
    C["the circle R/Z: all turns, rational or not"] -->|"members of finite order"| T["Q/Z: the rational turns"]
    C -->|"what is left: no member of finite order"| V["a rational vector space<br/>of continuum dimension"]
    T --> P2["Z(2^∞): 1/2, 1/4, 3/8, ..."]
    T --> P3["Z(3^∞): 1/3, 2/9, ..."]
    T --> P5["Z(5^∞): 1/5, 4/25, ..."]
    T --> PM["one Prüfer group for every prime"]
    X["the turn 1/6"] -.->|"2-part"| P2
    X -.->|"3-part"| P3
```

Solid arrows split a group into a direct sum. The dotted arrows send 1/6 to its pieces 1/2 and 2/3.

---

## The formula

Notation first, in words.

- An **abelian group** $`A`$ is a group whose operation does not depend on order, written as addition: $`a + b = b + a`$. The product $`nx`$ means x added to itself n times.
- A **direct sum** $`A = D \oplus C`$ means every member of $`A`$ is $`d + c`$, with $`d`$ in the subgroup $`D`$ and $`c`$ in the subgroup $`C`$, in exactly one way. The pair $`D`$, $`C`$ then meet only in 0. Each is a **direct summand**, and $`C`$ is a **complement** of $`D`$ ([Direct products](../../03-Algebra/08-Groups/07-direct-products.md) builds the two-factor case).
- The **torsion subgroup** $`T(A)`$ holds the members of finite order: those with $`nx = 0`$ for some $`n \ge 1`$. Its **p-part** $`A_p`$ holds the members whose order is a power of the prime p.
- $`A[p]`$ is the set of members with $`px = 0`$, read "A killed by p".
- A group is **reduced** when its only divisible subgroup is $`\{0\}`$.

The definition of divisible:

```math
A \text{ is divisible} \iff \text{for every } a \in A \text{ and every whole } n \ge 1, \text{ some } x \in A \text{ has } nx = a .
```

**Read it aloud:** every member can be cut into n equal steps, for every n.

The splitting theorem, where $`d(A)`$ is the largest divisible subgroup of $`A`$:

```math
D \subseteq A \text{ divisible} \implies A = D \oplus C \text{ for some } C, \qquad\text{so}\qquad A = d(A) \oplus R \text{ with } R \text{ reduced}.
```

**Read it aloud:** a divisible subgroup always has a complement, so every abelian group is its divisible part plus a reduced part.

The structure theorem, where $`V^{(\kappa)}`$ means the direct sum of $`\kappa`$ copies of $`V`$:

```math
D \text{ divisible} \implies D \cong \mathbb{Q}^{(\kappa)} \oplus \bigoplus_{p \text{ prime}} \mathbb{Z}(p^\infty)^{(r_p)}, \qquad \kappa = \dim_{\mathbb{Q}} D/T(D), \qquad r_p = \dim_{\mathbb{Z} \bmod p} D[p] .
```

**Read it aloud:** a divisible group is κ copies of the rationals plus $`r_p`$ copies of each Prüfer group; κ is the dimension left once the torsion is removed, and $`r_p`$ is the dimension of the members killed by p over the field Z mod p, so there are $`p^{r_p}`$ of them when $`r_p`$ is finite.

On the example: $`\mathbb{Q}/\mathbb{Z}`$ is all torsion, so $`\kappa = 0`$. It has exactly p − 1 members of order p, the fractions $`a/p`$, so $`\lvert D[p] \rvert = p`$ and $`r_p = 1`$ for every prime.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A`$; $`a, b, x, y`$, $`s_i`$ | an abelian group; its members | $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Z}`$; $`b = (0, 1)`$ | — |
| $`n`$; $`p`$; $`q = p^k`$; $`m`$, $`u`$ | a whole number at least 1; a prime; a prime power; the multipliers that cut out a p-part | n = 2; p = 2, 3, 5; q = 2 and 3 for 1/6; m = 3, u = 1 for the 2-part of 1/6 | — |
| $`D`$; $`d(A)`$ | a divisible subgroup; the largest one | $`\mathbb{Q}/\mathbb{Z} \oplus 0`$ | a bigger part splits off |
| $`C`$, $`M`$; $`R`$ | a complement (M in Step 5); a reduced complement of $`d(A)`$ | $`\langle (2/3, 1) \rangle`$, a copy of $`\mathbb{Z}`$ | — |
| $`\langle S \rangle`$ | the subgroup the members S generate | $`\langle 1/8, 1/9, 1/5 \rangle`$: 360 members | — |
| $`T(A)`$, $`T`$; $`A_p`$; $`x_p`$ | members of finite order (T for $`T(D)`$ in Step 5); those of p-power order; the p-part of x | $`\mathbb{Q}/\mathbb{Z}`$; $`\mathbb{Z}(3^\infty)`$; $`x_2 = 1/2`$ for x = 1/6 | — |
| $`\mathbb{Z}(p^\infty)`$; $`\mathbb{Z}_p`$ | the Prüfer group: turns $`a/p^k`$; the p-adic integers, its dual | 1/2, 1/4, 3/8 for p = 2 | — |
| $`A[p]`$; $`r_p`$; $`e`$, $`e_k`$ | members killed by p; Prüfer copies for p; a basis vector of $`D[p]`$ and its ladder, $`p e_{k+1} = e_k`$ | 3 members; $`r_3 = 1`$; e = 1/3 | more copies |
| $`\kappa`$; $`V`$, $`V^{(\kappa)}`$; $`\mathfrak{c}`$ | a dimension over $`\mathbb{Q}`$; a group (in Step 5, the complement of the torsion), and κ copies of it; the size of the real line | 0 for $`\mathbb{Q}/\mathbb{Z}`$; $`\mathfrak{c}`$ for the circle | more copies of $`\mathbb{Q}`$ |
| $`\mathbb{Q}/\mathbb{Z}`$; $`\mathbb{R}/\mathbb{Z}`$ | rational turns; all turns, the circle | 1/6 = 1/2 + 2/3 | — |
| $`z(x)`$ | the point $`e^{2\pi i x}`$ on the unit circle | z(1/6) = 0.5 + 0.866025403784i | — |
| $`\mathbb{Z}[1/2]`$ | fractions whose denominator is a power of 2 | 3/4, 5/8 | — |

### When it holds

- **Divisible by every n, not by one n.** The fractions $`\mathbb{Z}[1/2]`$ halve forever but do not split off from $`\mathbb{Q}`$. Any nonzero subgroup of $`\mathbb{Q}`$ meets them: if it holds a/b, it holds b × (a/b) = a, a whole number. So no complement exists; the subgroup generated by 1/3, for one, meets them at 1.
- **The subgroup itself must be divisible.** In Z mod 4, the subgroup {0, 2} is not, and a search of every subgroup finds 0 complements.
- **The complement exists but is not unique.** Only $`d(A)`$ is fixed; the reduced part is fixed only up to isomorphism (a matching of members that respects addition).
- **Zorn's lemma for big groups.** For a countable group, listing the members and running the correction step of Why it works one member at a time is enough. For an uncountable group, such as the circle, the proof needs Zorn's lemma, and so the axiom of choice.
- **Commutative groups only.** The proof needs D + C to be a subgroup and the sum to be direct as groups, and both use that addition commutes.

---

## Why it works

### Step 0: a divisible subgroup never blocks an extension

The splitting proof grows a complement C one member at a time. Trouble comes when a new member b has a multiple $`pb`$ that lands in $`D + C`$, partly inside D. Divisibility removes the trouble: divide the D-part by p inside D and subtract it from b. The corrected member now has its multiple $`pb'`$ entirely in C, so adding it to C never touches D.

### Step 1: what divisibility survives

Three facts follow straight from the definition.

- **Images.** If $`D`$ is divisible, so is every quotient of it ([Normal subgroups and quotient groups](../../03-Algebra/08-Groups/06-normal-subgroups-and-quotient-groups.md)): to divide a coset (a member of the quotient) by n, divide any one of its members.
- **Sums.** If $`D_1`$ and $`D_2`$ are divisible subgroups, so is $`D_1 + D_2`$: divide each part. The same works for any family, since a member of the sum uses finitely many parts. So the sum of all divisible subgroups is divisible: it is the largest one, $`d(A)`$.
- **Finite groups fail.** A finite group $`G`$ with $`m`$ members has $`mx = 0`$ for every x, by [Cosets and Lagrange's theorem](../../03-Algebra/08-Groups/04-cosets-and-lagranges-theorem.md). So $`mx = a`$ has no solution when $`a \ne 0`$: no nonzero finite group is divisible.

The whole numbers are **reduced**. A nonzero subgroup of $`\mathbb{Z}`$ is $`n\mathbb{Z}`$ for some $`n \ge 1`$, and $`2y = n`$ has no solution with $`y`$ in $`n\mathbb{Z}`$.

### Step 2: a torsion group splits into its p-parts

Take a member $`x`$ of order $`n = p_1^{k_1} \cdots p_s^{k_s}`$. For each prime power $`q = p^k`$ in that list (on this card q always means such a prime power), let $`m = n/q`$. Since $`m`$ shares no factor with $`q`$, it has an inverse $`u`$ mod $`q`$ by Euclid's algorithm. Then:

```math
x_p = (m u)\, x, \qquad x = \sum_{p \mid n} x_p .
```

**Read it aloud:** the p-part of x is x multiplied by a number that is 1 mod $`p^k`$ and 0 mod the rest of n; these numbers add to 1 mod n, so the parts add back to x.

For 1/6, with n = 6: the 2-part uses m = 3, u = 1 and gives 3 × 1/6 = 1/2. The 3-part uses m = 2, u = 2 and gives 4 × 1/6 = 2/3. Their sum is 7/6, which is 1/6 mod 1.

The split is unique, because $`A_p`$ and the sum of the other parts meet only in 0: a member of both has order a power of p and also prime to p, so order 1. So a torsion group is the direct sum of its p-parts. For $`\mathbb{Q}/\mathbb{Z}`$ the p-part is the Prüfer group.

### Step 3: a divisible subgroup is a direct summand

This is the splitting theorem. Let D be a divisible subgroup of A.

1. **A maximal partner.** Look at all subgroups C that meet D only in 0. A chain of them has its union as an upper bound, still meeting D only in 0. By [Zorn's lemma and the well-ordering theorem](../../01-Foundations/09-Sizes%20of%20Infinity/08-zorns-lemma-and-well-ordering.md), some C is maximal: no larger subgroup meets D only in 0.
2. **Suppose D + C misses something.** Then the quotient $`A/(D + C)`$ has a nonzero member. Take a multiple of it of prime order p, or, if every member there has infinite order, any nonzero one. Call a representative b. In the first case $`pb`$ lies in $`D + C`$.
3. **Correct b.** Write $`pb = d + c`$. Since D is divisible, $`d = p d'`$ for some $`d'`$ in D. Set $`b' = b - d'`$. Then $`pb' = c`$ lies in C, and $`b'`$ is still outside $`D + C`$.
4. **Contradiction.** The subgroup C plus the multiples of $`b'`$ still meets D only in 0. It is larger than C, which breaks maximality. So $`D + C = A`$, and the sum is direct.

<details>
<summary>Detailed proof of step 4, and the case of infinite order</summary>

Suppose $`d_0 = c_0 + k b'`$ lies in D, with $`c_0`$ in C and k a whole number.

If p divides k, write k = pj. Then $`k b' = j c`$ lies in C, so $`d_0`$ lies in C. Since C meets D only in 0, $`d_0 = 0`$.

If p does not divide k, Euclid gives whole numbers u and v with uk + vp = 1. Then:

$`\displaystyle b' = u (k b') + v (p b') = u (d_0 - c_0) + v c ,`$

which lies in D + C. That contradicts the choice of b'.

If instead no multiple $`kb`$ with $`k \ge 1`$ lies in D + C, take b' = b. A member $`d_0 = c_0 + k b`$ of D gives $`k b = d_0 - c_0`$ in D + C, so k = 0, and then $`d_0 = c_0`$ lies in C, so it is 0.

In every case the enlarged subgroup meets D only in 0, against the maximality of C.

</details>

The step with actual numbers. Take A = $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Z}`$ and D = $`\mathbb{Q}/\mathbb{Z} \oplus 0`$. Start from C generated by c = (1/3, 2). Every member of D + C has an even second entry, so b = (0, 1) lies outside. Then $`2b = (2/3, 0) + (1/3, 2)`$; halving 2/3 inside D gives 1/3, and $`b' = (2/3, 1)`$ has $`2b' = (1/3, 2) = c`$. Worked numbers, by hand, traces it.

The multiples of (2/3, 1) meet D only in 0, and every (x, k) is $`(x - 2k/3, 0) + k(2/3, 1)`$, so A = D ⊕ $`\langle (2/3, 1) \rangle`$. Without the correction, C plus the multiples of b holds $`(1/3, 2) - 2(0, 1) = (1/3, 0)`$, a nonzero member of D.

### Step 4: every abelian group is divisible plus reduced

Apply Step 3 to $`D = d(A)`$, the largest divisible subgroup from Step 1. Then $`A = d(A) \oplus R`$. The part R is reduced: a divisible subgroup of R would add to $`d(A)`$ to give a larger divisible subgroup. R is a copy of the quotient $`A/d(A)`$, so its isomorphism type is fixed, though as a set of members it is not.

### Step 5: the structure of a divisible group

Let D be divisible and T its torsion subgroup.

1. **T is divisible.** If $`a`$ has finite order m and $`nx = a`$, then $`nm\,x = 0`$, so x lies in T.
2. **Split off T.** By Step 3, $`D = T \oplus V`$, and V is a copy of $`D/T`$: divisible, by Step 1, and with no member of finite order.
3. **V is a rational vector space.** In V, $`nx = a`$ has exactly one solution: two solutions would differ by a member of order dividing n. So $`(m/n)\,a`$, the m-th multiple of that solution, is well defined, and V is a vector space over $`\mathbb{Q}`$. Choosing a basis makes $`V \cong \mathbb{Q}^{(\kappa)}`$.
4. **T splits by primes.** By Step 2, $`T = \bigoplus_p T_p`$, and each $`T_p`$ is divisible, as a summand of T.
5. **A divisible p-group is Prüfer copies.** $`T_p[p]`$ is a vector space over the field Z mod p. Each basis vector $`e`$ climbs a ladder: by divisibility pick $`e_1 = e`$, $`pe_2 = e_1`$, $`pe_3 = e_2`$, and so on. Sending $`e_k`$ to $`1/p^k`$ matches its multiples with one copy of $`\mathbb{Z}(p^\infty)`$. The copies, one per basis vector, form a direct sum P, which is divisible, so $`T_p = P \oplus M`$. But every vector of $`T_p[p]`$ lies in P, so M has no member of order p. A p-group with no member of order p is 0, so $`T_p = P`$.

<details>
<summary>Why the Prüfer copies form a direct sum, and why the counts are invariants</summary>

Suppose $`s_1 + \cdots + s_t = 0`$, with each $`s_i`$ in a different copy and not every $`s_i = 0`$. Let $`p^j`$ be the largest order among them, and multiply the relation by $`p^{j-1}`$. Each $`s_i`$ of order $`p^j`$ becomes a nonzero member of order p in its copy: a nonzero multiple of that copy's basis vector. Every other $`s_i`$ becomes 0. The result is a relation among the basis vectors of $`T_p[p]`$ with a nonzero coefficient, which is impossible, since they are independent over Z mod p.

The counts depend only on D. $`D[p]`$ lies in T, and the copy of $`\mathbb{Z}(p^\infty)`$ has exactly p members killed by p, the turns $`a/p`$. So $`r_p`$ copies give $`\lvert D[p] \rvert = p^{r_p}`$ when $`r_p`$ is finite, and $`r_p`$ is the dimension of $`D[p]`$ over Z mod p in general. And $`\kappa`$ is the dimension of $`D/T`$, a quotient that names no choices.

</details>

### Step 6: the examples, read off

- **$`\mathbb{Q}/\mathbb{Z}`$.** As read off under The formula, $`\kappa = 0`$ and $`r_p = 1`$: one Prüfer group per prime.
- **Roots of unity.** In the nonzero complex numbers under multiplication, the numbers $`z(x) = e^{2\pi i x}`$ for rational x are the roots of unity. The map $`x \mapsto z(x)`$ turns adding turns into multiplying, and it is one to one on $`\mathbb{Q}/\mathbb{Z}`$. So the roots of unity are a copy of $`\mathbb{Q}/\mathbb{Z}`$: z(1/6) = 0.5 + 0.866025403784i, and z(1/2) × z(2/3) gives the same point. On $`\mathbb{Z}(p^\infty)`$ the map runs over exactly the roots of unity of p-power order, so the Prüfer group is the group of p-power roots of unity.
- **The circle $`\mathbb{R}/\mathbb{Z}`$.** It is divisible: x/n divides x. Its torsion is $`\mathbb{Q}/\mathbb{Z}`$. What is left, a copy of $`\mathbb{R}/\mathbb{Q}`$, is a rational vector space. A space of countable dimension over $`\mathbb{Q}`$ is countable and $`\mathbb{R}/\mathbb{Q}`$ is not, so the dimension κ is infinite. A rational vector space of infinite dimension κ has exactly κ members, each a finite rational combination of basis vectors, so κ is $`\lvert \mathbb{R}/\mathbb{Q} \rvert = \mathfrak{c}`$: the real line is that many countable cosets of $`\mathbb{Q}`$. So $`\mathbb{R}/\mathbb{Z} = \mathbb{Q}/\mathbb{Z} \oplus \mathbb{Q}^{(\mathfrak{c})}`$, where $`\mathfrak{c}`$ is the size of the real line.

### Step 7: two links to the rest of the library

**Injective.** Step 3 is half of Baer's 1940 paper. A group is **injective** when every map into it from a subgroup extends to the whole group. Baer's criterion shows that over $`\mathbb{Z}`$ this is the same as divisible; [Projective, injective and flat](../../22-Algebraic%20geometry/07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md) proves it. It is also the same as splitting off from every containing group: a divisible group does, by Step 3, and every abelian group sits inside a divisible one (Where you meet it in real life), so a group that splits off from it is a quotient of a divisible group, divisible by Step 1.

**Duality.** A character of a discrete abelian group is a map to the circle that respects addition ([Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md)). A character of $`\mathbb{Z}(p^\infty)`$ picks a character of each finite layer $`(1/p^k)\mathbb{Z}/\mathbb{Z}`$, that is, a residue mod $`p^k`$, and the residues must agree as k grows. Such a compatible list is a p-adic integer ([The p-adic numbers](../06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md)). So the dual of $`\mathbb{Z}(p^\infty)`$ is $`\mathbb{Z}_p`$, and the dual of $`\mathbb{Q}/\mathbb{Z}`$ is the product of all the $`\mathbb{Z}_p`$.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| 1/6: the 2-part | m = 3, u = 1; 3 × 1/6 | 1/2 |
| 1/6: the 3-part | m = 2, u = 2; 4 × 1/6 | 2/3 |
| add back | 1/2 + 2/3 = 7/6, mod 1 | **1/6** |
| 7/12: the 2-part | m = 3, u = 3; 9 × 7/12 = 21/4, mod 1 | 1/4 |
| 7/12: the 3-part | m = 4, u = 1; 4 × 7/12 = 7/3, mod 1 | 1/3 |
| members of order p in $`\mathbb{Q}/\mathbb{Z}`$ | p = 2, 3, 5, 7: the a/p with a = 1..p−1 | 1, 2, 4, 6, so $`r_p = 1`$ |
| members of order 3 in two Prüfer 3-groups | pairs (a/3, b/3), not both 0: 3 × 3 − 1 | 8, so $`r_3 = 2`$ |
| Zorn step: the D-part of 2b | 2(0, 1) − (1/3, 2) = (−1/3, 0), mod 1 | (2/3, 0) |
| halve it in D | 2 × 1/3 = 2/3 | 1/3 |
| corrected member | (0, 1) − (1/3, 0) | **(2/3, 1)** |
| its double | (4/3, 2), mod 1 in the first entry | (1/3, 2) = c |

So 1/6 is a half turn plus two thirds of a turn, and $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Z}`$ splits as the divisible part plus the copy of $`\mathbb{Z}`$ generated by (2/3, 1).

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Adjoin b = (0, 1) without the correction | the new subgroup meets D at 1/3 and 2/3 | its multiple 2b had a D-part, and nothing removed it |
| Split off a subgroup that is not divisible | {0, 2} in Z mod 4: 0 complements | {0, 2} is not divisible: 2y = 2 needs y = 1 or 3, outside it |
| Count members of order p as Prüfer copies | 8 for two copies of $`\mathbb{Z}(3^\infty)`$ | the count is $`p^{r} - 1`$, so r = 2 |
| Treat $`\mathbb{Q}/\mathbb{Z}`$ as finitely generated | 1/8, 1/9, 1/5 make 360 members, and 1/7 is not among them | finitely many fractions share one denominator; no finite list reaches every prime |

The code prints all four; the second row drops the hypothesis "divisible".

---

## Code, from first principles, and it actually runs

The code works on finite windows of these groups, with exact fractions, and takes four roads. The p-parts of all 360 turns a/360 come from Bezout's formula and from a search over all 8 × 9 × 5 triples of 2-, 3- and 5-parts. Division by n comes from the formula x/n and from a search of every y = b/(360n): ny = x has exactly n solutions, which differ by the n turns k/n, and a search twice as fine finds no more. The Prüfer copies come from counting members of order p against $`p^{r} - 1`$. The Zorn step runs on $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Z}`$, and the failed hypothesis runs as a search of every subgroup of Z mod 4. Windows are evidence for the formulas; the proofs above cover every group.

### Python

```python
# Divisible abelian groups -- the check behind the card.  Standard library only;
# Fraction is a tool for exact rationals.  A member of Q/Z is a fraction in
# [0, 1), added mod 1.  Roads: Bezout's formula for the p-parts against a search
# over all triples; a division formula against a search for n-th parts; members of
# order p against p^r - 1; and the Zorn proof's one step, done on Q/Z + Z.
from fractions import Fraction as Fr
from math import cos, sin, pi

N = 360                                     # the window: a/360 for a = 0..359

def yn(claim):
    return "yes" if claim else "no"

def inverse(a, m):                          # a^-1 mod m, extended Euclid written out
    r0, r1, s0, s1 = a % m, m, 1, 0
    while r1:
        q = r0 // r1
        r0, r1, s0, s1 = r1, r0 - q * r1, s1, s0 - q * s1
    return s0 % m

def prime_powers(n):                        # n as a list of (p, p^k), trial division
    out, p = [], 2
    while n > 1:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n, q = n // p, q * p
            out.append((p, q))
        p += 1
    return out

def p_parts(x):                             # road one: x_p = (m u) x, m = n / p^k, m u = 1 mod p^k
    n = x.denominator
    d = {p: (n // q) * inverse(n // q, q) * x % 1 for p, q in prime_powers(n)}
    return tuple(d.get(p, Fr(0)) for p in (2, 3, 5))

def z(x):                                   # the root of unity e^(2 pi i x)
    return complex(cos(2 * pi * x), sin(2 * pi * x))

window = [Fr(a, N) for a in range(N)]
by_sum = {}                                 # road two: every triple of 2-, 3- and 5-parts
for y2 in (Fr(a, 8) for a in range(8)):
    for y3 in (Fr(a, 9) for a in range(9)):
        for y5 in (Fr(a, 5) for a in range(5)):
            by_sum.setdefault((y2 + y3 + y5) % 1, []).append((y2, y3, y5))
once = sorted(by_sum) == window and all(len(v) == 1 for v in by_sum.values())
same = all(by_sum.get(x, [None])[0] == p_parts(x) for x in window)
print(f"window a/{N}: 8 x 9 x 5 = {len(by_sum)} triples of 2-, 3-, 5-parts hit each member once: {yn(once)}")
print(f"Bezout's formula gives the same three parts for all {N}: {yn(same)}")
for x in (Fr(1, 6), Fr(7, 12)):
    n = x.denominator
    steps = "; ".join(f"{p}-part: m = {n // q}, u = {inverse(n // q, q)}, {n // q * inverse(n // q, q)} x {x}"
                      f" = {n // q * inverse(n // q, q) * x}" for p, q in prime_powers(n))
    print(f"{x} = {' + '.join(str(y) for y in p_parts(x) if y)} mod 1 (sum {sum(p_parts(x))}); {steps}")

hits = {}                                   # road two: search n y = x over y = b/(kNn), k = 1, 2
for k in (1, 2):
    for n in range(1, 7):
        for b in range(k * n * N):
            y = Fr(b, k * n * N)
            hits.setdefault((k, n, (n * y) % 1), []).append(y)
counts = all(len(hits.get((1, n, x), [])) == n for n in range(1, 7) for x in window)
formula = all(x / n in hits.get((1, n, x), []) for n in range(1, 7) for x in window)
no_more = all(hits.get((2, n, x)) == hits.get((1, n, x)) for n in range(1, 7) for x in window)
print(f"n y = x searched over y = b/({N}n): exactly n solutions for every member, n = 1..6: {yn(counts)};"
      f" x/n among them: {yn(formula)}")
print(f"the wider search over y = b/({2 * N}n) finds no other solution: {yn(no_more)}")
doubles = len({2 * a % N for a in range(N)})
print(f"inside Z mod {N} alone, members that are doubles: {doubles} of {N}")

order_p = {p: sum(1 for a in range(1, p * p) if p * a % (p * p) == 0) for p in (2, 3, 5, 7)}
print(f"members of order p in Q/Z, p = 2, 3, 5, 7: {list(order_p.values())}, so r_p = 1 each")
pairs = sum(1 for a in range(9) for b in range(9) if (a, b) != (0, 0) and 3 * a % 9 == 0 == 3 * b % 9)
print(f"members of order 3 in Z(3^inf) + Z(3^inf): {pairs} = 3^2 - 1, so r_3 = 2")

w12 = [Fr(a, 12) for a in range(12)]
hom = all(abs(z((x + y) % 1) - z(x) * z(y)) < 1e-12 for x in w12 for y in w12)
distinct = len({(round(z(x).real, 9), round(z(x).imag, 9)) for x in w12})
print(f"12th roots of unity: {distinct} distinct, z(x + y) = z(x) z(y) for all 144 pairs: {yn(hom)}")
w = z(Fr(1, 6))
near = abs(z(Fr(1, 2)) * z(Fr(2, 3)) - w) < 1e-12
print(f"z(1/6) = {w.real:.12f} + {w.imag:.12f}i, and z(1/2) z(2/3) agrees to 1e-12: {yn(near)}")

c, b = (Fr(1, 3), 2), (Fr(0), 1)            # A = Q/Z + Z, D = Q/Z + 0, C = <(1/3, 2)>
d = (2 * b[0] - c[0]) % 1                   # 2b = (d, 0) + c with (d, 0) in D
dh = d / 2                                  # D is divisible: 2 dh = d
b2 = ((b[0] - dh) % 1, b[1])
outside = b[1] % c[1] != 0                  # D + C holds only even second entries
print(f"Zorn step: b = (0, 1) outside D + C: {yn(outside)}; 2b - c = ({2 * b[0] - c[0]}, 0) = ({d}, 0) mod 1;"
      f" halve {d} to {dh}")
print(f"corrected b' = ({b2[0]}, {b2[1]}); 2b' = ({2 * b2[0]}, {2 * b2[1]}) = ({2 * b2[0] % 1}, {2 * b2[1]}) mod 1, in C")
hit_new = {(m * c[0] + k * b2[0]) % 1 for m in range(-6, 7) for k in range(-12, 13) if 2 * m + k == 0} - {0}
hit_old = sorted({(m * c[0]) % 1 for m in range(-6, 7) for j in range(-6, 7)
                  if 2 * m + j == 0 and (m * c[0]) % 1 != 0})
print(f"<C, b'> meets D in {len(hit_new)} nonzero members; <C, b> uncorrected meets D at {' and '.join(str(h) for h in hit_old)}")
split = any(((k * b2[0]) % 1, k * b2[1]) == c for k in range(-6, 7))
other = all(((k * b2[0]) % 1, k * b2[1]) != (0, 1) for k in range(-6, 7))
print(f"C lies in <(2/3, 1)>, so A = D + <(2/3, 1)> extends C: {yn(split)}; (0, 1) outside it, a second complement: {yn(other)}")

def complements(add, h):                    # subgroups C of a 4-member group with C & H = 0, C + H = all
    subs = [s for s in (frozenset(e for e in range(4) if m >> e & 1) for m in range(16))
            if 0 in s and all(add(u, v) in s for u in s for v in s)]
    return [s for s in subs if s & h == {0} and {add(u, v) for u in s for v in h} == set(range(4))]
mod4 = complements(lambda u, v: (u + v) % 4, frozenset({0, 2}))
klein = complements(lambda u, v: u ^ v, frozenset({0, 1}))
print(f"mistake, a subgroup that is not divisible: {{0, 2}} in Z mod 4 has {len(mod4)} complements"
      f" ({{0, 1}} in Z mod 2 + Z mod 2 has {len(klein)})")
s = ((Fr(1, 2) + 0) % 1, 1 + -1)
order_s = next(k for k in range(1, 100) if (k * s[0]) % 1 == 0 and k * s[1] == 0)
print(f"mistake, infinite order as a subgroup: (1/2, 1) + (0, -1) = ({s[0]}, {s[1]}), of order {order_s}")
print(f"mistake, 2-divisible taken for divisible: 3y = 1 needs y = 1/3, not dyadic;"
      f" <1/3> meets Z[1/2] at {3 * Fr(1, 3)}")
gen, frontier = {Fr(0)}, [Fr(0)]
while frontier:
    x = frontier.pop()
    for g in (Fr(1, 8), Fr(1, 9), Fr(1, 5)):
        y = (x + g) % 1
        if y not in gen:
            gen.add(y); frontier.append(y)
print(f"mistake, Q/Z taken as finitely generated: 1/8, 1/9, 1/5 generate {len(gen)} members;"
      f" 1/7 among them: {yn(Fr(1, 7) in gen)}")
print(f"mistake, order-3 count read as copies: {pairs} members of order 3, but 2 Prufer copies")

assert once and same and p_parts(Fr(1, 6)) == (Fr(1, 2), Fr(2, 3), 0)        # two roads, one split
assert counts and formula and no_more and doubles == N // 2                    # search against formula
assert list(order_p.values()) == [p - 1 for p in (2, 3, 5, 7)] and pairs == 3 ** 2 - 1
assert hom and distinct == 12 and near and outside
assert 2 * b2[0] % 1 == c[0] and not hit_new and hit_old == [Fr(1, 3), Fr(2, 3)] and split and other
assert mod4 == [] and len(klein) == 2 and order_s == 2 and len(gen) == N and Fr(1, 7) not in gen
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
window a/360: 8 x 9 x 5 = 360 triples of 2-, 3-, 5-parts hit each member once: yes
Bezout's formula gives the same three parts for all 360: yes
1/6 = 1/2 + 2/3 mod 1 (sum 7/6); 2-part: m = 3, u = 1, 3 x 1/6 = 1/2; 3-part: m = 2, u = 2, 4 x 1/6 = 2/3
7/12 = 1/4 + 1/3 mod 1 (sum 7/12); 2-part: m = 3, u = 3, 9 x 7/12 = 21/4; 3-part: m = 4, u = 1, 4 x 7/12 = 7/3
n y = x searched over y = b/(360n): exactly n solutions for every member, n = 1..6: yes; x/n among them: yes
the wider search over y = b/(720n) finds no other solution: yes
inside Z mod 360 alone, members that are doubles: 180 of 360
members of order p in Q/Z, p = 2, 3, 5, 7: [1, 2, 4, 6], so r_p = 1 each
members of order 3 in Z(3^inf) + Z(3^inf): 8 = 3^2 - 1, so r_3 = 2
12th roots of unity: 12 distinct, z(x + y) = z(x) z(y) for all 144 pairs: yes
z(1/6) = 0.500000000000 + 0.866025403784i, and z(1/2) z(2/3) agrees to 1e-12: yes
Zorn step: b = (0, 1) outside D + C: yes; 2b - c = (-1/3, 0) = (2/3, 0) mod 1; halve 2/3 to 1/3
corrected b' = (2/3, 1); 2b' = (4/3, 2) = (1/3, 2) mod 1, in C
<C, b'> meets D in 0 nonzero members; <C, b> uncorrected meets D at 1/3 and 2/3
C lies in <(2/3, 1)>, so A = D + <(2/3, 1)> extends C: yes; (0, 1) outside it, a second complement: yes
mistake, a subgroup that is not divisible: {0, 2} in Z mod 4 has 0 complements ({0, 1} in Z mod 2 + Z mod 2 has 2)
mistake, infinite order as a subgroup: (1/2, 1) + (0, -1) = (1/2, 0), of order 2
mistake, 2-divisible taken for divisible: 3y = 1 needs y = 1/3, not dyadic; <1/3> meets Z[1/2] at 1
mistake, Q/Z taken as finitely generated: 1/8, 1/9, 1/5 generate 360 members; 1/7 among them: no
mistake, order-3 count read as copies: 8 members of order 3, but 2 Prufer copies
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`. The fractions are a small exact struct, and the complex numbers are pairs of floats.

```rust
// Divisible abelian groups -- the same check as the Python, in Rust.  No crates.
// A member of Q/Z is an exact fraction (num, den) in [0, 1), added mod 1.
// Roads: Bezout's formula for the p-parts against a search over all triples; a
// division formula against a search for n-th parts; members of order p against
// p^r - 1; and the Zorn proof's one step, done on Q/Z + Z.
use std::collections::{HashMap, HashSet};
use std::f64::consts::PI;

type Q = (i64, i64);                        // (num, den), den > 0, lowest terms
const N: i64 = 360;                         // the window: a/360 for a = 0..359

fn gcd(a: i64, b: i64) -> i64 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i64, d: i64) -> Q { let g = gcd(n, d).max(1) * d.signum(); (n / g, d / g) }
fn m1(x: Q) -> Q { fr(x.0.rem_euclid(x.1), x.1) }                 // reduce mod 1
fn add(x: Q, y: Q) -> Q { fr(x.0 * y.1 + y.0 * x.1, x.1 * y.1) }
fn sub(x: Q, y: Q) -> Q { add(x, (-y.0, y.1)) }
fn mul(k: i64, x: Q) -> Q { fr(k * x.0, x.1) }
fn div(x: Q, k: i64) -> Q { fr(x.0, x.1 * k) }
fn show(x: Q) -> String { if x.1 == 1 { format!("{}", x.0) } else { format!("{}/{}", x.0, x.1) } }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn inverse(a: i64, m: i64) -> i64 {         // a^-1 mod m, extended Euclid written out
    let (mut r0, mut r1, mut s0, mut s1) = (a.rem_euclid(m), m, 1i64, 0i64);
    while r1 != 0 {
        let q = r0 / r1;
        (r0, r1, s0, s1) = (r1, r0 - q * r1, s1, s0 - q * s1);
    }
    s0.rem_euclid(m)
}

fn prime_powers(mut n: i64) -> Vec<(i64, i64)> {    // n as (p, p^k), trial division
    let (mut out, mut p) = (Vec::new(), 2);
    while n > 1 {
        if n % p == 0 {
            let mut q = 1;
            while n % p == 0 { n /= p; q *= p }
            out.push((p, q));
        }
        p += 1;
    }
    out
}

fn p_parts(x: Q) -> [Q; 3] {                // road one: x_p = (m u) x, m = n / p^k, m u = 1 mod p^k
    let mut out = [(0, 1); 3];
    for (p, q) in prime_powers(x.1) {
        let m = x.1 / q;
        let i = [2, 3, 5].iter().position(|&r| r == p).unwrap();
        out[i] = m1(mul(m * inverse(m, q), x));
    }
    out
}

fn z(x: Q) -> (f64, f64) {                  // the root of unity e^(2 pi i x)
    let t = 2.0 * PI * x.0 as f64 / x.1 as f64;
    (t.cos(), t.sin())
}
fn cmul(a: (f64, f64), b: (f64, f64)) -> (f64, f64) { (a.0 * b.0 - a.1 * b.1, a.0 * b.1 + a.1 * b.0) }
fn cdist(a: (f64, f64), b: (f64, f64)) -> f64 { ((a.0 - b.0).powi(2) + (a.1 - b.1).powi(2)).sqrt() }

fn complements(add4: fn(usize, usize) -> usize, h: &HashSet<usize>) -> usize {
    let all: HashSet<usize> = (0..4).collect();
    let subs: Vec<HashSet<usize>> = (0..16usize)
        .map(|m| (0..4).filter(|e| m >> e & 1 == 1).collect::<HashSet<usize>>())
        .filter(|s| s.contains(&0) && s.iter().all(|&u| s.iter().all(|&v| s.contains(&add4(u, v)))))
        .collect();
    subs.iter().filter(|s| s.intersection(h).count() == 1
        && s.iter().flat_map(|&u| h.iter().map(move |&v| add4(u, v))).collect::<HashSet<usize>>() == all).count()
}

fn main() {
    let window: Vec<Q> = (0..N).map(|a| fr(a, N)).collect();
    let mut by_sum: HashMap<Q, Vec<[Q; 3]>> = HashMap::new();       // road two: every triple
    for a2 in 0..8 { for a3 in 0..9 { for a5 in 0..5 {
        let t = [fr(a2, 8), fr(a3, 9), fr(a5, 5)];
        by_sum.entry(m1(add(add(t[0], t[1]), t[2]))).or_default().push(t);
    } } }
    let once = by_sum.len() == window.len() && window.iter().all(|x| by_sum.get(x).map_or(false, |v| v.len() == 1));
    let same = window.iter().all(|&x| by_sum.get(&x).map_or(false, |v| v[0] == p_parts(x)));
    println!("window a/{}: 8 x 9 x 5 = {} triples of 2-, 3-, 5-parts hit each member once: {}", N, by_sum.len(), yn(once));
    println!("Bezout's formula gives the same three parts for all {}: {}", N, yn(same));
    for x in [fr(1, 6), fr(7, 12)] {
        let parts: Vec<String> = p_parts(x).iter().filter(|y| y.0 != 0).map(|&y| show(y)).collect();
        let total = p_parts(x).iter().fold((0, 1), |s, &y| add(s, y));
        let steps: Vec<String> = prime_powers(x.1).iter().map(|&(p, q)| { let (m, u) = (x.1 / q, inverse(x.1 / q, q));
            format!("{}-part: m = {}, u = {}, {} x {} = {}", p, m, u, m * u, show(x), show(mul(m * u, x))) }).collect();
        println!("{} = {} mod 1 (sum {}); {}", show(x), parts.join(" + "), show(total), steps.join("; "));
    }
    let mut hits: HashMap<(i64, i64, Q), Vec<Q>> = HashMap::new();  // road two: search n y = x, y = b/(kNn)
    for k in 1..3i64 { for n in 1..7i64 { for b in 0..k * n * N {
        let y = fr(b, k * n * N);
        hits.entry((k, n, m1(mul(n, y)))).or_default().push(y);
    } } }
    let sols = |k: i64, n: i64, x: Q| hits.get(&(k, n, x)).cloned().unwrap_or_default();
    let counts = (1..7i64).all(|n| window.iter().all(|&x| sols(1, n, x).len() as i64 == n));
    let formula = (1..7i64).all(|n| window.iter().all(|&x| sols(1, n, x).contains(&div(x, n))));
    let no_more = (1..7i64).all(|n| window.iter().all(|&x| sols(2, n, x) == sols(1, n, x)));
    println!("n y = x searched over y = b/({}n): exactly n solutions for every member, n = 1..6: {}; x/n among them: {}", N, yn(counts), yn(formula));
    println!("the wider search over y = b/({}n) finds no other solution: {}", 2 * N, yn(no_more));
    let doubles = (0..N).map(|a| 2 * a % N).collect::<HashSet<i64>>().len() as i64;
    println!("inside Z mod {} alone, members that are doubles: {} of {}", N, doubles, N);
    let order_p: Vec<i64> = [2i64, 3, 5, 7].iter().map(|&p| (1..p * p).filter(|a| p * a % (p * p) == 0).count() as i64).collect();
    println!("members of order p in Q/Z, p = 2, 3, 5, 7: {:?}, so r_p = 1 each", order_p);
    let pairs = (0..9).flat_map(|a| (0..9).map(move |b| (a, b)))
        .filter(|&(a, b)| (a, b) != (0, 0) && 3 * a % 9 == 0 && 3 * b % 9 == 0).count() as i64;
    println!("members of order 3 in Z(3^inf) + Z(3^inf): {} = 3^2 - 1, so r_3 = 2", pairs);

    let w12: Vec<Q> = (0..12).map(|a| fr(a, 12)).collect();
    let hom = w12.iter().all(|&x| w12.iter().all(|&y| cdist(z(m1(add(x, y))), cmul(z(x), z(y))) < 1e-12));
    let distinct = w12.iter().map(|&x| { let (re, im) = z(x); ((re * 1e9).round() as i64, (im * 1e9).round() as i64) })
        .collect::<HashSet<(i64, i64)>>().len();
    println!("12th roots of unity: {} distinct, z(x + y) = z(x) z(y) for all 144 pairs: {}", distinct, yn(hom));
    let w = z(fr(1, 6));
    let near = cdist(cmul(z(fr(1, 2)), z(fr(2, 3))), w) < 1e-12;
    println!("z(1/6) = {:.12} + {:.12}i, and z(1/2) z(2/3) agrees to 1e-12: {}", w.0, w.1, yn(near));

    let (c, b): ((Q, i64), (Q, i64)) = ((fr(1, 3), 2), (fr(0, 1), 1));   // A = Q/Z + Z, D = Q/Z + 0
    let d = m1(sub(mul(2, b.0), c.0));      // 2b = (d, 0) + c with (d, 0) in D
    let dh = div(d, 2);                     // D is divisible: 2 dh = d
    let b2 = (m1(sub(b.0, dh)), b.1);
    let outside = b.1 % c.1 != 0;           // D + C holds only even second entries
    println!("Zorn step: b = (0, 1) outside D + C: {}; 2b - c = ({}, 0) = ({}, 0) mod 1; halve {} to {}",
        yn(outside), show(sub(mul(2, b.0), c.0)), show(d), show(d), show(dh));
    println!("corrected b' = ({}, {}); 2b' = ({}, {}) = ({}, {}) mod 1, in C", show(b2.0), b2.1, show(mul(2, b2.0)), 2 * b2.1, show(m1(mul(2, b2.0))), 2 * b2.1);
    let mut hit_new: HashSet<Q> = HashSet::new();
    for m in -6..7i64 { for k in -12..13i64 {
        let h = m1(add(mul(m, c.0), mul(k, b2.0)));
        if 2 * m + k == 0 && h.0 != 0 { hit_new.insert(h); }
    } }
    let mut hit_old: Vec<Q> = Vec::new();
    for m in -6..7i64 { for j in -6..7i64 {
        let h = m1(mul(m, c.0));
        if 2 * m + j == 0 && h.0 != 0 && !hit_old.contains(&h) { hit_old.push(h) }
    } }
    hit_old.sort_by(|x, y| (x.0 * y.1).cmp(&(y.0 * x.1)));
    let old_s: Vec<String> = hit_old.iter().map(|&h| show(h)).collect();
    println!("<C, b'> meets D in {} nonzero members; <C, b> uncorrected meets D at {}", hit_new.len(), old_s.join(" and "));
    let split = (-6..7i64).any(|k| (m1(mul(k, b2.0)), k * b2.1) == c);
    let other = (-6..7i64).all(|k| (m1(mul(k, b2.0)), k * b2.1) != (fr(0, 1), 1));
    println!("C lies in <(2/3, 1)>, so A = D + <(2/3, 1)> extends C: {}; (0, 1) outside it, a second complement: {}", yn(split), yn(other));

    let mod4 = complements(|u, v| (u + v) % 4, &[0, 2].into_iter().collect());
    let klein = complements(|u, v| u ^ v, &[0, 1].into_iter().collect());
    println!("mistake, a subgroup that is not divisible: {{0, 2}} in Z mod 4 has {} complements ({{0, 1}} in Z mod 2 + Z mod 2 has {})", mod4, klein);
    let s = (m1(add(fr(1, 2), fr(0, 1))), 1 + -1);
    let order_s = (1..100i64).find(|&k| m1(mul(k, s.0)).0 == 0 && k * s.1 == 0).unwrap();
    println!("mistake, infinite order as a subgroup: (1/2, 1) + (0, -1) = ({}, {}), of order {}", show(s.0), s.1, order_s);
    println!("mistake, 2-divisible taken for divisible: 3y = 1 needs y = 1/3, not dyadic; <1/3> meets Z[1/2] at {}", show(mul(3, fr(1, 3))));
    let (mut gen, mut frontier): (HashSet<Q>, Vec<Q>) = ([fr(0, 1)].into_iter().collect(), vec![fr(0, 1)]);
    while let Some(x) = frontier.pop() {
        for g in [fr(1, 8), fr(1, 9), fr(1, 5)] {
            let y = m1(add(x, g));
            if gen.insert(y) { frontier.push(y) }
        }
    }
    println!("mistake, Q/Z taken as finitely generated: 1/8, 1/9, 1/5 generate {} members; 1/7 among them: {}", gen.len(), yn(gen.contains(&fr(1, 7))));
    println!("mistake, order-3 count read as copies: {} members of order 3, but 2 Prufer copies", pairs);

    assert!(once && same && p_parts(fr(1, 6)) == [fr(1, 2), fr(2, 3), fr(0, 1)]);   // two roads, one split
    assert!(counts && formula && no_more && doubles == N / 2);                     // search against formula
    assert!(order_p == vec![1, 2, 4, 6] && pairs == 3 * 3 - 1);
    assert!(hom && distinct == 12 && near && outside);
    assert!(m1(mul(2, b2.0)) == c.0 && hit_new.is_empty() && hit_old == vec![fr(1, 3), fr(2, 3)] && split && other);
    assert!(mod4 == 0 && klein == 2 && order_s == 2 && gen.len() as i64 == N && !gen.contains(&fr(1, 7)));
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
window a/360: 8 x 9 x 5 = 360 triples of 2-, 3-, 5-parts hit each member once: yes
Bezout's formula gives the same three parts for all 360: yes
1/6 = 1/2 + 2/3 mod 1 (sum 7/6); 2-part: m = 3, u = 1, 3 x 1/6 = 1/2; 3-part: m = 2, u = 2, 4 x 1/6 = 2/3
7/12 = 1/4 + 1/3 mod 1 (sum 7/12); 2-part: m = 3, u = 3, 9 x 7/12 = 21/4; 3-part: m = 4, u = 1, 4 x 7/12 = 7/3
n y = x searched over y = b/(360n): exactly n solutions for every member, n = 1..6: yes; x/n among them: yes
the wider search over y = b/(720n) finds no other solution: yes
inside Z mod 360 alone, members that are doubles: 180 of 360
members of order p in Q/Z, p = 2, 3, 5, 7: [1, 2, 4, 6], so r_p = 1 each
members of order 3 in Z(3^inf) + Z(3^inf): 8 = 3^2 - 1, so r_3 = 2
12th roots of unity: 12 distinct, z(x + y) = z(x) z(y) for all 144 pairs: yes
z(1/6) = 0.500000000000 + 0.866025403784i, and z(1/2) z(2/3) agrees to 1e-12: yes
Zorn step: b = (0, 1) outside D + C: yes; 2b - c = (-1/3, 0) = (2/3, 0) mod 1; halve 2/3 to 1/3
corrected b' = (2/3, 1); 2b' = (4/3, 2) = (1/3, 2) mod 1, in C
<C, b'> meets D in 0 nonzero members; <C, b> uncorrected meets D at 1/3 and 2/3
C lies in <(2/3, 1)>, so A = D + <(2/3, 1)> extends C: yes; (0, 1) outside it, a second complement: yes
mistake, a subgroup that is not divisible: {0, 2} in Z mod 4 has 0 complements ({0, 1} in Z mod 2 + Z mod 2 has 2)
mistake, infinite order as a subgroup: (1/2, 1) + (0, -1) = (1/2, 0), of order 2
mistake, 2-divisible taken for divisible: 3y = 1 needs y = 1/3, not dyadic; <1/3> meets Z[1/2] at 1
mistake, Q/Z taken as finitely generated: 1/8, 1/9, 1/5 generate 360 members; 1/7 among them: no
mistake, order-3 count read as copies: 8 members of order 3, but 2 Prufer copies
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the splitting theorem, the split into divisible plus reduced, and the structure theorem, for every abelian group.

- Suppose D is divisible. Then D is κ copies of $`\mathbb{Q}`$ plus, for each prime p, $`r_p`$ copies of $`\mathbb{Z}(p^\infty)`$.
- Here κ is the dimension of D/T(D) over $`\mathbb{Q}`$, and $`r_p`$ that of D[p] over Z mod p.
- Suppose D is a divisible subgroup of an abelian group A. Then A = D ⊕ C for some subgroup C.
- Take any abelian group A. Then A = d(A) ⊕ R, where d(A) is divisible and holds every divisible subgroup, and R is reduced.
- Lean also redoes the worked numbers: the splits of 1/6 and 7/12, and the counts 1, 2, 4, 6 and 8.
- It checks the arithmetic of the Zorn step, and the 180 doubles in Z mod 360.
- It confirms that {0, 2} in Z mod 4 is not divisible and has 0 complements.
- It checks that 7 does not divide 360, the common denominator of 1/8, 1/9 and 1/5.

The window searches, the roots of unity, the second complement and the other broken cases are left to the Python and Rust checks.

```lean
-- Divisible abelian groups: every divisible abelian group is a direct sum of copies of Q and of Prüfer groups counted by two invariants, a divisible subgroup splits off from any abelian group that contains it, and so every abelian group is its largest divisible subgroup plus a reduced part.
import Mathlib.GroupTheory.Divisible
import Mathlib.GroupTheory.Torsion
import Mathlib.Algebra.DirectSum.Basic
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.Data.Finsupp.Defs
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Rat.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Dimension.Basic
import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

universe u

/-- The rational turns ℚ/ℤ: the fractions with the whole numbers thrown away. -/
abbrev QModZ : Type := ℚ ⧸ AddSubgroup.zmultiples (1 : ℚ)

/-- The Prüfer group Z(p^∞) inside ℚ/ℤ: the turns a/p^k, generated by the turns 1/p^k. -/
def pruferGroup (p : ℕ) : AddSubgroup QModZ :=
  AddSubgroup.closure (Set.range fun k : ℕ => ((1 / (p : ℚ) ^ k : ℚ) : QModZ))

theorem nat_coprime_kill {G : Type*} [AddCommGroup G] {x : G} {a b : ℕ} (h : Nat.Coprime a b)
    (ha : a • x = 0) (hb : b • x = 0) : x = 0 := by
  obtain ⟨u, v, huv⟩ := Nat.isCoprime_iff_coprime.mpr h
  calc x = (u * a + v * b) • x := by rw [huv, one_zsmul]
    _ = u • ((a : ℤ) • x) + v • ((b : ℤ) • x) := by rw [add_zsmul, mul_zsmul, mul_zsmul]
    _ = 0 := by simp [natCast_zsmul, ha, hb]

theorem prufer_mem_frac (p : ℕ) (a : ℤ) (k : ℕ) :
    ((a / (p : ℚ) ^ k : ℚ) : QModZ) ∈ pruferGroup p := by
  have : ((a / (p : ℚ) ^ k : ℚ) : QModZ) = a • ((1 / (p : ℚ) ^ k : ℚ) : QModZ) := by
    rw [← QuotientAddGroup.mk_zsmul]
    congr 1
    rw [zsmul_eq_mul]
    ring
  rw [this]
  exact zsmul_mem (AddSubgroup.subset_closure (Set.mem_range_self k)) a

theorem prufer_frac_of_mem {p : ℕ} (hp : p ≠ 0) {x : QModZ} (hx : x ∈ pruferGroup p) :
    ∃ (a : ℤ) (k : ℕ), x = ((a / (p : ℚ) ^ k : ℚ) : QModZ) := by
  have hp' : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp
  induction hx using AddSubgroup.closure_induction with
  | mem x hx =>
    obtain ⟨k, rfl⟩ := hx
    exact ⟨1, k, by simp⟩
  | zero => exact ⟨0, 0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨a, k, rfl⟩ := hx
    obtain ⟨b, l, rfl⟩ := hy
    refine ⟨a * p ^ l + b * p ^ k, k + l, ?_⟩
    rw [← QuotientAddGroup.mk_add]
    congr 1
    field_simp
    push_cast
    ring
  | neg x _ hx =>
    obtain ⟨a, k, rfl⟩ := hx
    refine ⟨-a, k, ?_⟩
    rw [← QuotientAddGroup.mk_neg]
    congr 1
    push_cast
    ring

theorem prufer_pow_kill {p : ℕ} (hp : p ≠ 0) (a : ℤ) (k : ℕ) :
    (p ^ k) • ((a / (p : ℚ) ^ k : ℚ) : QModZ) = 0 := by
  have hp' : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp
  rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples_iff]
  refine ⟨a, ?_⟩
  rw [nsmul_eq_mul]
  field_simp
  simp [mul_comm]

theorem prufer_torsion {p : ℕ} (hp : p ≠ 0) (x : pruferGroup p) : ∃ k : ℕ, (p ^ k) • x = 0 := by
  obtain ⟨a, k, hx⟩ := prufer_frac_of_mem hp x.2
  refine ⟨k, Subtype.ext ?_⟩
  simp only [AddSubgroup.coe_nsmul, AddSubgroup.coe_zero, hx]
  exact prufer_pow_kill hp a k

theorem prufer_div {p : ℕ} (hp : p.Prime) (x : pruferGroup p) {n : ℕ} (hn : n ≠ 0) :
    ∃ y : pruferGroup p, n • y = x := by
  have hp' : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
  obtain ⟨a, k, hx⟩ := prufer_frac_of_mem hp.ne_zero x.2
  obtain ⟨e, m, hm, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn p hp.ne_one
  have hcop : Nat.Coprime m (p ^ (k + e)) :=
    Nat.Coprime.pow_right _ (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hm))
  obtain ⟨u, v, huv⟩ := Nat.isCoprime_iff_coprime.mpr hcop
  refine ⟨⟨_, prufer_mem_frac p (u * a) (k + e)⟩, Subtype.ext ?_⟩
  simp only [AddSubgroup.coe_nsmul, hx]
  rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff]
  refine ⟨a * v * p ^ e, ?_⟩
  have huv' : (u : ℚ) * m + v * (p : ℚ) ^ (k + e) = 1 := by exact_mod_cast huv
  rw [nsmul_eq_mul, zsmul_eq_mul, mul_one]
  push_cast
  field_simp
  linear_combination ((a : ℚ) * (p : ℚ) ^ e * (p : ℚ) ^ k) * huv'

/-- the generator 1/p of the members of order p -/
def pruferGen (p : ℕ) : pruferGroup p :=
  ⟨((1 / (p : ℚ) : ℚ) : QModZ), by simpa using prufer_mem_frac p 1 1⟩

theorem pruferGen_kill {p : ℕ} (hp : p ≠ 0) : ((p : ℕ) : ℤ) • pruferGen p = 0 := by
  have := prufer_pow_kill hp 1 1
  refine Subtype.ext ?_
  simp only [AddSubgroup.coe_zero, natCast_zsmul]
  simpa [pruferGen] using this

/-- Z mod p onto the members of order p -/
def pruferIota (p : ℕ) [NeZero p] : ZMod p →+ pruferGroup p :=
  ZMod.lift p ⟨zmultiplesHom _ (pruferGen p), by simpa using pruferGen_kill (NeZero.ne p)⟩

theorem pruferIota_intCast (p : ℕ) [NeZero p] (c : ℤ) :
    pruferIota p (c : ZMod p) = c • pruferGen p := by
  simp [pruferIota, ZMod.lift_coe]

theorem pruferIota_injective (p : ℕ) [NeZero p] : Function.Injective (pruferIota p) := by
  have hp' : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne p)
  rw [injective_iff_map_eq_zero]
  intro k hk
  obtain ⟨c, rfl⟩ := ZMod.intCast_surjective k
  rw [pruferIota_intCast] at hk
  have hk' := congrArg Subtype.val hk
  simp only [AddSubgroup.coe_zsmul, AddSubgroup.coe_zero, pruferGen] at hk'
  rw [← QuotientAddGroup.mk_zsmul, QuotientAddGroup.eq_zero_iff,
    AddSubgroup.mem_zmultiples_iff] at hk'
  obtain ⟨z, hz⟩ := hk'
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  refine ⟨z, ?_⟩
  rw [zsmul_eq_mul, zsmul_eq_mul, mul_one] at hz
  have : (c : ℚ) = p * z := by
    field_simp at hz
    linarith
  exact_mod_cast this

theorem pruferIota_range {p : ℕ} [NeZero p] (x : pruferGroup p) (hx : p • x = 0) :
    ∃ k : ZMod p, pruferIota p k = x := by
  have hp' : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne p)
  obtain ⟨a, k, hxa⟩ := prufer_frac_of_mem (NeZero.ne p) x.2
  have hx' := congrArg Subtype.val hx
  simp only [AddSubgroup.coe_nsmul, AddSubgroup.coe_zero, hxa] at hx'
  rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff,
    AddSubgroup.mem_zmultiples_iff] at hx'
  obtain ⟨z, hz⟩ := hx'
  refine ⟨z, ?_⟩
  rw [pruferIota_intCast]
  refine Subtype.ext ?_
  simp only [AddSubgroup.coe_zsmul, pruferGen, hxa]
  rw [← QuotientAddGroup.mk_zsmul]
  congr 1
  rw [zsmul_eq_mul, mul_one] at hz
  rw [nsmul_eq_mul] at hz
  rw [zsmul_eq_mul, hz]
  field_simp

instance factPrimes (p : Nat.Primes) : Fact (p : ℕ).Prime := ⟨p.2⟩

theorem finsupp_prufer_torsion (p : Nat.Primes) {ι : Type u} (f : ι →₀ pruferGroup p) :
    IsOfFinAddOrder f := by
  refine Finsupp.induction f ?_ ?_
  · exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨1, one_pos, smul_zero _⟩
  · intro a b f _ _ hf
    refine IsOfFinAddOrder.add ?_ hf
    obtain ⟨k, hk⟩ := prufer_torsion p.2.ne_zero b
    rw [isOfFinAddOrder_iff_nsmul_eq_zero]
    exact ⟨(p : ℕ) ^ k, pow_pos p.2.pos k, by rw [Finsupp.smul_single, hk, Finsupp.single_zero]⟩

theorem sum_prufer_torsion {J : Nat.Primes → Type u}
    (y : DirectSum Nat.Primes (fun p => J p →₀ pruferGroup p)) : IsOfFinAddOrder y := by
  classical
  induction y using DirectSum.induction_on with
  | zero => exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨1, one_pos, smul_zero _⟩
  | of p f =>
    obtain ⟨n, hn, hf⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp (finsupp_prufer_torsion p f)
    exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, by rw [← map_nsmul, hf, map_zero]⟩
  | add x y hx hy => exact hx.add hy

theorem sum_prufer_div {J : Nat.Primes → Type u}
    (y : DirectSum Nat.Primes (fun p => J p →₀ pruferGroup p)) {n : ℕ} (hn : n ≠ 0) :
    ∃ z, n • z = y := by
  classical
  induction y using DirectSum.induction_on with
  | zero => exact ⟨0, smul_zero _⟩
  | of p f =>
    have : ∃ g : J p →₀ pruferGroup p, n • g = f := by
      refine Finsupp.induction f ?_ ?_
      · exact ⟨0, smul_zero _⟩
      · rintro a b f - - ⟨g, hg⟩
        obtain ⟨c, hc⟩ := prufer_div p.2 b hn
        exact ⟨Finsupp.single a c + g, by rw [smul_add, Finsupp.smul_single, hc, hg]⟩
    obtain ⟨g, hg⟩ := this
    exact ⟨DirectSum.of _ p g, by rw [← map_nsmul, hg]⟩
  | add x y hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨a + b, by rw [smul_add, ha, hb]⟩

theorem sum_prufer_socle {J : Nat.Primes → Type u} (p : Nat.Primes)
    (y : DirectSum Nat.Primes (fun q => J q →₀ pruferGroup q)) (hy : (p : ℕ) • y = 0) :
    ∃ t : J p →₀ ZMod p, y = DirectSum.of (fun q => J q →₀ pruferGroup q) p
      (Finsupp.mapRange.addMonoidHom (pruferIota p) t) := by
  classical
  have hcoord : ∀ q j, (p : ℕ) • (y q j) = 0 := by
    intro q j
    have := congrArg (fun z : DirectSum Nat.Primes (fun q => J q →₀ pruferGroup q) => z q j) hy
    simp only at this
    rw [DirectSum.smul_apply, Finsupp.smul_apply] at this
    exact this
  have hother : ∀ q, q ≠ p → y q = 0 := by
    intro q hq
    ext j
    obtain ⟨k, hk⟩ := prufer_torsion q.2.ne_zero (y q j)
    have hcop : Nat.Coprime (p : ℕ) ((q : ℕ) ^ k) :=
      Nat.Coprime.pow_right _ ((Nat.coprime_primes p.2 q.2).mpr
        (fun h => hq (Subtype.ext h).symm))
    simpa using nat_coprime_kill hcop (hcoord q j) hk
  have hy' : y = DirectSum.of _ p (y p) := by
    ext q : 1
    by_cases hq : q = p
    · subst hq
      simp [DirectSum.of_eq_same]
    · rw [hother q hq, DirectSum.of_eq_of_ne _ _ _ hq]
  have h0 : Function.invFun (pruferIota p) 0 = 0 := by
    have := Function.leftInverse_invFun (pruferIota_injective p) 0
    simpa using this
  refine ⟨Finsupp.mapRange (Function.invFun (pruferIota p)) h0 (y p), hy'.trans ?_⟩
  congr 1
  ext j
  simp only [Finsupp.mapRange.addMonoidHom_apply, Finsupp.mapRange_apply]
  rw [Function.invFun_eq (pruferIota_range _ (hcoord p j))]

/-- The splitting theorem, proved once here so that the structure theorem can use it: the
identity of D extends to a retraction r : A → D (D is injective, by Baer's criterion), and
C = ker r is the complement. -/
theorem divisible_summand_aux {A : Type u} [AddCommGroup A] (D : AddSubgroup A)
    [DivisibleBy D ℕ] : ∃ C : AddSubgroup A, IsCompl D C := by
  let _ : DivisibleBy D ℤ := AddGroup.divisibleByIntOfDivisibleByNat D
  obtain ⟨r, hr⟩ := (Module.Baer.of_divisible D).extension_property_addMonoidHom D.subtype
    Subtype.coe_injective (AddMonoidHom.id D)
  have hr' : ∀ y : D, r (y : A) = y := fun y => DFunLike.congr_fun hr y
  refine ⟨r.ker, ?_, ?_⟩
  · rw [AddSubgroup.disjoint_def]
    intro x hxD hxr
    rw [AddMonoidHom.mem_ker] at hxr
    have : (⟨x, hxD⟩ : D) = 0 := by rw [← hr' ⟨x, hxD⟩]; exact hxr
    exact congrArg Subtype.val this
  · rw [codisjoint_iff, eq_top_iff]
    intro a _
    rw [AddSubgroup.mem_sup]
    refine ⟨r a, (r a).2, a - r a, ?_, by abel⟩
    rw [AddMonoidHom.mem_ker, map_sub, hr' (r a), sub_self]

theorem quot_torsion_free (D : Type u) [AddCommGroup D] {n : ℕ} (hn : n ≠ 0)
    (x : D ⧸ AddCommGroup.torsion D) (hx : n • x = 0) : x = 0 := by
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective x
  rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff, AddCommGroup.mem_torsion] at hx
  rw [QuotientAddGroup.eq_zero_iff, AddCommGroup.mem_torsion]
  obtain ⟨m, hm, hma⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp hx
  exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr
    ⟨m * n, Nat.mul_pos hm (Nat.pos_of_ne_zero hn), by rw [← smul_smul, hma]⟩

/-- D/T(D) is a vector space over ℚ: it is divisible and has no torsion. -/
@[instance_reducible]
noncomputable def ratModuleQuot (D : Type u) [AddCommGroup D] [DivisibleBy D ℕ] :
    Module ℚ (D ⧸ AddCommGroup.torsion D) := by
  haveI : HasUniqueDiv (D ⧸ AddCommGroup.torsion D) :=
    ⟨fun n hn a b hab => by
      have hab' : n • a = n • b := hab
      have : n • (a - b) = 0 := by rw [smul_sub]; exact sub_eq_zero.mpr hab'
      exact sub_eq_zero.mp (quot_torsion_free D hn _ this)⟩
  let f := DivisibleHull.coeAddMonoidHom (D ⧸ AddCommGroup.torsion D)
  have hinj : Function.Injective f := DivisibleHull.coe_injective
  have hsurj : Function.Surjective f := by
    intro z
    induction z using DivisibleHull.ind with
    | mk m s =>
      refine ⟨DivisibleBy.div m (s : ℕ), ?_⟩
      show DivisibleHull.mk _ 1 = _
      rw [DivisibleHull.mk_eq_mk_iff_smul_eq_smul, DivisibleBy.div_cancel _ s.ne_zero]
      simp
  let e := AddEquiv.ofBijective f ⟨hinj, hsurj⟩
  letI : SMul ℚ (D ⧸ AddCommGroup.torsion D) := ⟨fun q x => e.symm (q • e x)⟩
  exact Function.Injective.module ℚ f hinj (fun c x => by
    show e (e.symm (c • e x)) = c • e x
    exact e.apply_symm_apply _)

/-- D[p], the members of D killed by p, is a vector space over Z mod p. -/
noncomputable instance killedModule (D : Type u) [AddCommGroup D] (p : Nat.Primes) :
    Module (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker :=
  AddCommGroup.zmodModule (fun x => Subtype.ext (by
    have := x.2
    rw [AddMonoidHom.mem_ker] at this
    simpa using this))

#print axioms nat_coprime_kill
#print axioms prufer_mem_frac
#print axioms prufer_frac_of_mem
#print axioms prufer_pow_kill
#print axioms prufer_torsion
#print axioms prufer_div
#print axioms pruferGen
#print axioms pruferGen_kill
#print axioms pruferIota
#print axioms pruferIota_intCast
#print axioms pruferIota_injective
#print axioms pruferIota_range
#print axioms factPrimes
#print axioms finsupp_prufer_torsion
#print axioms sum_prufer_torsion
#print axioms sum_prufer_div
#print axioms sum_prufer_socle
#print axioms divisible_summand_aux
#print axioms quot_torsion_free
#print axioms ratModuleQuot
#print axioms killedModule

/-- The structure theorem: a divisible abelian group D is a direct sum of κ copies of ℚ and,
for each prime p, of r_p copies of the Prüfer group Z(p^∞). Here κ is the dimension over ℚ of
D/T(D), D with its torsion subgroup removed, and r_p is the dimension over Z mod p of D[p], the
members of D killed by p. -/
theorem divisible_iso_sum_rat_and_prufer (D : Type u) [AddCommGroup D] [DivisibleBy D ℕ] :
    ∃ (ι : Type u) (J : Nat.Primes → Type u),
      Nonempty (D ≃+ ((ι →₀ ℚ) × DirectSum Nat.Primes (fun p => J p →₀ pruferGroup p))) ∧
      (∃ _ : Module ℚ (D ⧸ AddCommGroup.torsion D),
        Module.rank ℚ (D ⧸ AddCommGroup.torsion D) = Cardinal.mk ι) ∧
      ∀ p : Nat.Primes,
        ∃ _ : Module (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker,
          Module.rank (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker = Cardinal.mk (J p) := by
  classical
  let _ : DivisibleBy D ℤ := AddGroup.divisibleByIntOfDivisibleByNat D
  let _ := ratModuleQuot D
  refine ⟨↥(Module.Basis.ofVectorSpaceIndex ℚ (D ⧸ AddCommGroup.torsion D)),
    fun p => ↥(Module.Basis.ofVectorSpaceIndex (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker),
    ?_, ⟨ratModuleQuot D, ?_⟩, fun p => ⟨killedModule D p, ?_⟩⟩
  rotate_left
  · have := (Module.Basis.ofVectorSpace ℚ (D ⧸ AddCommGroup.torsion D)).mk_eq_rank
    rw [Cardinal.lift_id, Cardinal.lift_id] at this
    exact this.symm
  · have := (Module.Basis.ofVectorSpace (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker).mk_eq_rank
    rw [Cardinal.lift_id, Cardinal.lift_id] at this
    exact this.symm
  -- the isomorphism
  set J : Nat.Primes → Type u :=
    fun p => ↥(Module.Basis.ofVectorSpaceIndex (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker)
    with hJ
  let bP : ∀ p : Nat.Primes, Module.Basis (J p) (ZMod p) (nsmulAddMonoidHom (α := D) (p : ℕ)).ker :=
    fun p => Module.Basis.ofVectorSpace (ZMod p) _
  let i : DirectSum Nat.Primes (fun p => J p →₀ ZMod p) →+
      DirectSum Nat.Primes (fun p => J p →₀ pruferGroup p) :=
    DirectSum.map (fun p => Finsupp.mapRange.addMonoidHom (pruferIota p))
  have hi : Function.Injective i := (DirectSum.map_injective _).mpr
    (fun p => Finsupp.mapRange_injective _ (map_zero _) (pruferIota_injective p))
  let e : DirectSum Nat.Primes (fun p => J p →₀ ZMod p) →+ D :=
    DirectSum.toAddMonoid (fun p => (nsmulAddMonoidHom (α := D) (p : ℕ)).ker.subtype.comp
      (bP p).repr.symm.toLinearMap.toAddMonoidHom)
  obtain ⟨h, hh⟩ := (Module.Baer.of_divisible D).extension_property_addMonoidHom i hi e
  have hhi : ∀ p t, h (DirectSum.of _ p (Finsupp.mapRange.addMonoidHom (pruferIota p) t)) =
      ((bP p).repr.symm t : D) := by
    intro p t
    have h1 := DFunLike.congr_fun hh (DirectSum.of _ p t)
    simp only [AddMonoidHom.coe_comp, Function.comp_apply, i, e, DirectSum.map_of,
      DirectSum.toAddMonoid_of] at h1
    exact h1
  -- h is injective
  have key1 : ∀ n : ℕ, ∀ y, 0 < n → n • y = 0 → h y = 0 → y = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro y hn hny hy
      by_cases h1 : n = 1
      · subst h1
        simpa using hny
      have hp := Nat.minFac_prime h1
      obtain ⟨m, hm⟩ := Nat.minFac_dvd n
      have hm0 : 0 < m := by
        rcases Nat.eq_zero_or_pos m with h0 | h0
        · rw [h0, mul_zero] at hm; omega
        · exact h0
      have hmn : m < n := by
        rw [hm]
        exact lt_mul_left hm0 hp.one_lt
      obtain ⟨P, hP⟩ : ∃ P : Nat.Primes, (P : ℕ) = n.minFac := ⟨⟨n.minFac, hp⟩, rfl⟩
      have hw : (P : ℕ) • (m • y) = 0 := by
        rw [smul_smul, hP, ← hm, hny]
      obtain ⟨t, ht⟩ := sum_prufer_socle P (m • y) hw
      have h0 : h (m • y) = 0 := by rw [map_nsmul, hy, smul_zero]
      rw [ht, hhi] at h0
      have ht0 : t = 0 := by
        have : (bP P).repr.symm t = 0 := Subtype.ext h0
        exact (LinearEquiv.map_eq_zero_iff _).mp this
      have hmy : m • y = 0 := by rw [ht, ht0, map_zero, map_zero]
      exact ih m hmn y hm0 hmy hy
  have hinj : Function.Injective h := by
    rw [injective_iff_map_eq_zero]
    intro y hy
    obtain ⟨n, hn, hny⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp (sum_prufer_torsion y)
    exact key1 n y hn hny hy
  -- the torsion lies in the range of h
  have key2 : ∀ n : ℕ, ∀ x : D, 0 < n → n • x = 0 → x ∈ h.range := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro x hn hnx
      by_cases h1 : n = 1
      · subst h1
        rw [one_smul] at hnx
        rw [hnx]
        exact zero_mem _
      have hp := Nat.minFac_prime h1
      obtain ⟨m, hm⟩ := Nat.minFac_dvd n
      have hm0 : 0 < m := by
        rcases Nat.eq_zero_or_pos m with h0 | h0
        · rw [h0, mul_zero] at hm; omega
        · exact h0
      have hmn : m < n := by
        rw [hm]
        exact lt_mul_left hm0 hp.one_lt
      obtain ⟨P, hP⟩ : ∃ P : Nat.Primes, (P : ℕ) = n.minFac := ⟨⟨n.minFac, hp⟩, rfl⟩
      have hw : m • x ∈ (nsmulAddMonoidHom (α := D) (P : ℕ)).ker := by
        rw [AddMonoidHom.mem_ker, nsmulAddMonoidHom_apply, smul_smul, hP, ← hm, hnx]
      obtain ⟨z, hz⟩ := sum_prufer_div
        (DirectSum.of _ P (Finsupp.mapRange.addMonoidHom (pruferIota P) ((bP P).repr ⟨m • x, hw⟩)))
        hm0.ne'
      have h2 : h (DirectSum.of _ P (Finsupp.mapRange.addMonoidHom (pruferIota P)
          ((bP P).repr ⟨m • x, hw⟩))) = m • x := by
        rw [hhi]
        simp
      have h3 : m • (x - h z) = 0 := by rw [smul_sub, ← map_nsmul, hz, h2, sub_self]
      obtain ⟨w, hw'⟩ := AddMonoidHom.mem_range.mp (ih m hmn (x - h z) hm0 h3)
      exact AddMonoidHom.mem_range.mpr ⟨w + z, by rw [map_add, hw']; abel⟩
  have hrange : h.range = AddCommGroup.torsion D := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      rw [AddCommGroup.mem_torsion]
      obtain ⟨n, hn, hny⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp (sum_prufer_torsion y)
      exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, by rw [← map_nsmul, hny, map_zero]⟩
    · intro hx
      rw [AddCommGroup.mem_torsion] at hx
      obtain ⟨n, hn, hnx⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp hx
      exact key2 n x hn hnx
  let TB : DirectSum Nat.Primes (fun p => J p →₀ pruferGroup p) ≃+ AddCommGroup.torsion D :=
    (AddMonoidHom.ofInjective hinj).trans (AddEquiv.addSubgroupCongr hrange)
  -- the torsion splits off
  let _ : DivisibleBy (AddCommGroup.torsion D) ℕ :=
    divisibleByOfSMulRightSurj _ _ (fun {n} hn x => by
      obtain ⟨c, hc⟩ := sum_prufer_div (TB.symm x) hn
      exact ⟨TB c, by show n • TB c = x; rw [← map_nsmul, hc, AddEquiv.apply_symm_apply]⟩)
  obtain ⟨C, hC⟩ := divisible_summand_aux (AddCommGroup.torsion D)
  let φ : (AddCommGroup.torsion D) × C →+ D :=
    (AddCommGroup.torsion D).subtype.coprod C.subtype
  have hφ : Function.Bijective φ := by
    constructor
    · rw [injective_iff_map_eq_zero]
      rintro ⟨t, c⟩ htc
      have htc' : (t : D) + c = 0 := htc
      have hcT : (c : D) ∈ AddCommGroup.torsion D := by
        have : (c : D) = -t := by rw [← sub_eq_zero, sub_neg_eq_add, add_comm, htc']
        rw [this]
        exact neg_mem t.2
      have hc0 : (c : D) = 0 := AddSubgroup.disjoint_def.mp hC.disjoint hcT c.2
      have ht0 : (t : D) = 0 := by rw [hc0, add_zero] at htc'; exact htc'
      ext <;> simp [ht0, hc0]
    · intro x
      have : x ∈ AddCommGroup.torsion D ⊔ C := by rw [hC.sup_eq_top]; exact AddSubgroup.mem_top x
      obtain ⟨t, ht, c, hc, rfl⟩ := AddSubgroup.mem_sup.mp this
      exact ⟨(⟨t, ht⟩, ⟨c, hc⟩), rfl⟩
  let ψ : C →+ D ⧸ AddCommGroup.torsion D := (QuotientAddGroup.mk' _).comp C.subtype
  have hψ : Function.Bijective ψ := by
    constructor
    · rw [injective_iff_map_eq_zero]
      intro c hc
      have hc' : ((c : D) : D ⧸ AddCommGroup.torsion D) = 0 := hc
      rw [QuotientAddGroup.eq_zero_iff] at hc'
      exact Subtype.ext (AddSubgroup.disjoint_def.mp hC.disjoint hc' c.2)
    · intro q
      obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective q
      have : x ∈ AddCommGroup.torsion D ⊔ C := by rw [hC.sup_eq_top]; exact AddSubgroup.mem_top x
      obtain ⟨t, ht, c, hc, rfl⟩ := AddSubgroup.mem_sup.mp this
      refine ⟨⟨c, hc⟩, ?_⟩
      show ((c : D) : D ⧸ AddCommGroup.torsion D) = ((t + c : D) : D ⧸ AddCommGroup.torsion D)
      rw [QuotientAddGroup.eq]
      simpa using ht
  let VQ : (D ⧸ AddCommGroup.torsion D) ≃+
      (↥(Module.Basis.ofVectorSpaceIndex ℚ (D ⧸ AddCommGroup.torsion D)) →₀ ℚ) :=
    (Module.Basis.ofVectorSpace ℚ (D ⧸ AddCommGroup.torsion D)).repr.toAddEquiv
  exact ⟨(AddEquiv.ofBijective φ hφ).symm.trans
    ((AddEquiv.prodCongr TB.symm ((AddEquiv.ofBijective ψ hψ).trans VQ)).trans AddEquiv.prodComm)⟩

/-- The splitting theorem: a divisible subgroup D of an abelian group A is a direct summand,
that is, some subgroup C meets D only in 0 and D + C is all of A. -/
theorem divisible_subgroup_is_direct_summand {A : Type u} [AddCommGroup A] (D : AddSubgroup A)
    [DivisibleBy D ℕ] : ∃ C : AddSubgroup A, IsCompl D C := by
  exact divisible_summand_aux D

/-- Every abelian group A is its largest divisible subgroup d(A) plus a reduced part R: d(A) is
divisible and holds every divisible subgroup, A = d(A) ⊕ R, and the only divisible subgroup of
R is 0. -/
theorem eq_divisible_part_sum_reduced (A : Type u) [AddCommGroup A] :
    ∃ dA R : AddSubgroup A, Nonempty (DivisibleBy dA ℕ) ∧
      (∀ E : AddSubgroup A, Nonempty (DivisibleBy E ℕ) → E ≤ dA) ∧ IsCompl dA R ∧
      ∀ E : AddSubgroup A, E ≤ R → Nonempty (DivisibleBy E ℕ) → E = ⊥ := by
  let S : Set A := {x | ∃ E : AddSubgroup A, Nonempty (DivisibleBy E ℕ) ∧ x ∈ E}
  have hdiv : ∀ x ∈ AddSubgroup.closure S, ∀ n : ℕ, n ≠ 0 →
      ∃ y ∈ AddSubgroup.closure S, n • y = x := by
    intro x hx n hn
    induction hx using AddSubgroup.closure_induction with
    | mem x hx =>
      obtain ⟨E, ⟨hE⟩, hxE⟩ := hx
      refine ⟨(DivisibleBy.div (⟨x, hxE⟩ : E) n : E),
        AddSubgroup.subset_closure ⟨E, ⟨hE⟩, (DivisibleBy.div (⟨x, hxE⟩ : E) n).2⟩, ?_⟩
      have := DivisibleBy.div_cancel (⟨x, hxE⟩ : E) hn
      exact congrArg Subtype.val this
    | zero => exact ⟨0, zero_mem _, smul_zero _⟩
    | add x y _ _ hx hy =>
      obtain ⟨a, ha, rfl⟩ := hx
      obtain ⟨b, hb, rfl⟩ := hy
      exact ⟨a + b, add_mem ha hb, smul_add _ _ _⟩
    | neg x _ hx =>
      obtain ⟨a, ha, rfl⟩ := hx
      exact ⟨-a, neg_mem ha, smul_neg _ _⟩
  let hdA : DivisibleBy (AddSubgroup.closure S) ℕ :=
    divisibleByOfSMulRightSurj _ _ (fun {n} hn x => by
      obtain ⟨y, hy, hyx⟩ := hdiv x x.2 n hn
      exact ⟨⟨y, hy⟩, Subtype.ext (by simpa using hyx)⟩)
  obtain ⟨R, hR⟩ := divisible_subgroup_is_direct_summand (AddSubgroup.closure S)
  have hmax : ∀ E : AddSubgroup A, Nonempty (DivisibleBy E ℕ) → E ≤ AddSubgroup.closure S :=
    fun E hE x hx => AddSubgroup.subset_closure ⟨E, hE, hx⟩
  refine ⟨AddSubgroup.closure S, R, ⟨hdA⟩, hmax, hR, fun E hER hE => ?_⟩
  have := le_inf (hmax E hE) hER
  rw [hR.inf_eq_bot] at this
  exact le_bot_iff.mp this

/-! Worked numbers, by hand. -/

-- 1/6: the 2-part uses m = 3, u = 1 and the 3-part m = 2, u = 2; 3 + 4 = 7 is 1 mod 6.
example : 3 * 1 % 2 = 1 ∧ 3 * 1 % 3 = 0 ∧ 2 * 2 % 3 = 1 ∧ 2 * 2 % 2 = 0 ∧ (3 * 1 + 2 * 2) % 6 = 1 := by
  decide

-- 3 × 1/6 = 1/2, 4 × 1/6 = 2/3, and 1/2 + 2/3 = 7/6 is 1/6 mod 1.
example : (3 : ℚ) * (1 / 6) = 1 / 2 ∧ (4 : ℚ) * (1 / 6) = 2 / 3 ∧ (1 / 2 : ℚ) + 2 / 3 = 1 / 6 + 1 := by
  norm_num

-- the same split in ℚ/ℤ: 1/2 + 2/3 = 1/6
example : ((1 / 2 : ℚ) : QModZ) + ((2 / 3 : ℚ) : QModZ) = ((1 / 6 : ℚ) : QModZ) := by
  rw [← QuotientAddGroup.mk_add, QuotientAddGroup.eq]
  exact ⟨-1, by norm_num⟩

-- 7/12: m = 3, u = 3 gives 9 × 7/12 = 21/4, which is 1/4 mod 1; m = 4, u = 1 gives
-- 4 × 7/12 = 7/3, which is 1/3 mod 1; and 1/4 + 1/3 = 7/12.
example : 3 * 3 % 4 = 1 ∧ 4 * 1 % 3 = 1 ∧ (9 : ℚ) * (7 / 12) = 5 + 1 / 4 ∧
    (4 : ℚ) * (7 / 12) = 2 + 1 / 3 ∧ (1 / 4 : ℚ) + 1 / 3 = 7 / 12 := by
  norm_num

-- members of order p in the window a/p² of Z(p^∞): p − 1 of them, for p = 2, 3, 5, 7
example : (Finset.univ.filter (fun x : ZMod 4 => x ≠ 0 ∧ 2 • x = 0)).card = 1 ∧
    (Finset.univ.filter (fun x : ZMod 9 => x ≠ 0 ∧ 3 • x = 0)).card = 2 ∧
    (Finset.univ.filter (fun x : ZMod 25 => x ≠ 0 ∧ 5 • x = 0)).card = 4 ∧
    (Finset.univ.filter (fun x : ZMod 49 => x ≠ 0 ∧ 7 • x = 0)).card = 6 := by
  decide

-- two Prüfer 3-groups, windowed at a/9: 8 = 3² − 1 members of order 3, so r_3 = 2
example : (Finset.univ.filter (fun x : ZMod 9 × ZMod 9 => x ≠ 0 ∧ 3 • x = 0)).card = 8 := by
  decide

-- inside Z mod 360 alone, only 180 members are doubles
set_option maxRecDepth 100000 in
example : (Finset.univ.image (fun a : ZMod 360 => 2 * a)).card = 180 := by
  decide

-- the Zorn step on ℚ/ℤ ⊕ ℤ: 2b − c = (−1/3, 0), which is 2/3 mod 1; halve 2/3 to 1/3;
-- b' = (0 − 1/3, 1) = (2/3, 1) mod 1; and 2b' = (4/3, 2) = (1/3, 2) = c mod 1
example : (2 : ℚ) * 0 - 1 / 3 = 2 / 3 - 1 ∧ (2 : ℚ) * (1 / 3) = 2 / 3 ∧
    (0 : ℚ) - 1 / 3 = 2 / 3 - 1 ∧ (2 : ℚ) * (2 / 3) = 1 / 3 + 1 := by
  norm_num

-- {0, 2} in Z mod 4 is not divisible (2y = 2 needs y = 1 or 3), and no subgroup C meets it
-- only in 0 with C + {0, 2} everything: 0 complements
example : (∀ y : ZMod 4, 2 * y = 2 → y ∉ ({0, 2} : Finset (ZMod 4))) ∧
    ∀ C : Finset (ZMod 4), 0 ∈ C → (∀ a ∈ C, ∀ b ∈ C, a + b ∈ C) →
      C ∩ {0, 2} = {0} → ¬ ∀ x : ZMod 4, ∃ c ∈ C, ∃ h ∈ ({0, 2} : Finset (ZMod 4)), c + h = x := by
  decide

-- 1/8, 1/9, 1/5 have common denominator lcm(8, 9, 5) = 360, which 7 does not divide
example : Nat.lcm 8 (Nat.lcm 9 5) = 360 ∧ 360 % 7 ≠ 0 := by
  decide

#print axioms divisible_iso_sum_rat_and_prufer
#print axioms divisible_subgroup_is_direct_summand
#print axioms eq_divisible_part_sum_reduced
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'nat_coprime_kill' depends on axioms: [propext, Classical.choice, Quot.sound]
'prufer_mem_frac' depends on axioms: [propext, Classical.choice, Quot.sound]
'prufer_frac_of_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'prufer_pow_kill' depends on axioms: [propext, Classical.choice, Quot.sound]
'prufer_torsion' depends on axioms: [propext, Classical.choice, Quot.sound]
'prufer_div' depends on axioms: [propext, Classical.choice, Quot.sound]
'pruferGen' depends on axioms: [propext, Classical.choice, Quot.sound]
'pruferGen_kill' depends on axioms: [propext, Classical.choice, Quot.sound]
'pruferIota' depends on axioms: [propext, Classical.choice, Quot.sound]
'pruferIota_intCast' depends on axioms: [propext, Classical.choice, Quot.sound]
'pruferIota_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'pruferIota_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'factPrimes' depends on axioms: [propext]
'finsupp_prufer_torsion' depends on axioms: [propext, Classical.choice, Quot.sound]
'sum_prufer_torsion' depends on axioms: [propext, Classical.choice, Quot.sound]
'sum_prufer_div' depends on axioms: [propext, Classical.choice, Quot.sound]
'sum_prufer_socle' depends on axioms: [propext, Classical.choice, Quot.sound]
'divisible_summand_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'quot_torsion_free' depends on axioms: [propext, Classical.choice, Quot.sound]
'ratModuleQuot' depends on axioms: [propext, Classical.choice, Quot.sound]
'killedModule' depends on axioms: [propext, Classical.choice, Quot.sound]
'divisible_iso_sum_rat_and_prufer' depends on axioms: [propext, Classical.choice, Quot.sound]
'divisible_subgroup_is_direct_summand' depends on axioms: [propext, Classical.choice, Quot.sound]
'eq_divisible_part_sum_reduced' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **Drop a 5-part.** Change the 5-parts to `range(4)` in place of `range(5)`. Guess first: does the triple search still reach every member of the window? No: the turns with 4/5 as their 5-part are missed, and the first assert stops the run.
> - **Divide by the wrong number.** Set `dh = d / 3` in place of `d / 2`. Guess first: is 2b' still in C? No: the corrected member's double misses (1/3, 2), and the Zorn assert stops the run.
> - **Add a generator.** Put `Fr(1, 7)` in the generator list. Guess first: does the generated group stay at 360 members? No: it grows by a factor of 7 to hold 1/7, and the last assert stops the run.

---

## The usual mistake

> [!warning]
> **Treating the reduced part as a definite subgroup.** Only the divisible part $`d(A)`$ is fixed. In $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Z}`$, both the multiples of (0, 1) and the multiples of (2/3, 1) are complements, so "the reduced subgroup of A" names a choice, not a set.
>
> - **Members of infinite order as a subgroup.** In $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Z}`$, (1/2, 1) and (0, −1) both have infinite order, but their sum (1/2, 0) has order 2. The members of infinite order are not a subgroup; what splits off is a chosen complement of the torsion, here the multiples of (0, 1).
> - **Divisible by 2 taken for divisible.** $`\mathbb{Z}[1/2]`$ halves forever, but 3y = 1 needs y = 1/3, and When it holds shows it does not split off from $`\mathbb{Q}`$.
> - **Counting members of order p as copies.** Two Prüfer 3-groups hold 8 members of order 3: the count is $`p^{r_p} - 1`$.
> - **Reading $`\mathbb{Q}/\mathbb{Z}`$ through the finite structure theorem.** Finitely many fractions generate a finite group: 1/8, 1/9 and 1/5 make 360 members and miss 1/7. So $`\mathbb{Q}/\mathbb{Z}`$ is not finitely generated, and neither is $`\mathbb{Q}`$, which is not a direct sum of cyclic groups (groups generated by one member) at all.

---

## Where you meet it in real life

- **Phases.** A phase is a turn of the circle. The phases that return after finitely many repeats are the roots of unity, a copy of $`\mathbb{Q}/\mathbb{Z}`$, and every nonzero complex number has n-th roots: divisibility, written as multiplication.
- **Characters of finite groups.** A character of a finite abelian group takes values in the roots of unity, so it is a map into $`\mathbb{Q}/\mathbb{Z}`$ ([Fourier analysis on a finite abelian group](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/01-fourier-analysis-on-finite-abelian-groups.md)). Because $`\mathbb{Q}/\mathbb{Z}`$ is divisible, a character of a subgroup always extends to the whole group.
- **Elliptic curves.** Over the complex numbers an elliptic curve is a torus, the group $`\mathbb{R}/\mathbb{Z} \oplus \mathbb{R}/\mathbb{Z}`$, so its points of finite order form $`\mathbb{Q}/\mathbb{Z} \oplus \mathbb{Q}/\mathbb{Z}`$. The finite torsion of a curve over the rationals sits inside it ([Rational points on a cubic](../07-Diophantine%20and%20Modular/05-elliptic-curves-over-q-and-mordell-weil.md)).
- **Homological algebra.** Every abelian group sits inside a divisible one, since a quotient of a sum of copies of $`\mathbb{Z}`$ sits inside the same quotient of copies of $`\mathbb{Q}`$. That gives the injective resolutions that compute Ext, the groups that measure how extensions fail to split.

> **Say it back**
> A divisible abelian group lets every member be cut into n equal steps, for every n. Such a subgroup always splits off as a direct summand: Zorn's lemma gives a maximal partner, and divisibility corrects any member that would collide with the subgroup. So every abelian group is its divisible part plus a reduced part, which is fixed only up to isomorphism. A divisible group is copies of $`\mathbb{Q}`$, counted by a dimension, plus copies of each Prüfer group, counted by the members killed by p. The rational turns are one Prüfer group per prime, so 1/6 = 1/2 + 2/3; the circle adds a vast rational vector space; the whole numbers are reduced.

---

## What this builds on

- [Zorn's lemma and the well-ordering theorem](../../01-Foundations/09-Sizes%20of%20Infinity/08-zorns-lemma-and-well-ordering.md): the maximal partner C in the splitting proof.
- [Direct products](../../03-Algebra/08-Groups/07-direct-products.md): two groups side by side, the direct sum this card splits groups into.
- [Normal subgroups and quotient groups](../../03-Algebra/08-Groups/06-normal-subgroups-and-quotient-groups.md): quotients such as $`\mathbb{Q}/\mathbb{Z}`$ and $`A/d(A)`$, and why quotients of divisible groups are divisible.
- [Smith normal form](../../17-Topology/05-Homology/03-computing-homology-by-smith-normal-form.md): states the structure theorem for finitely generated abelian groups, the finite-type contrast to this card.
- [Pontryagin duality](../../20-Harmonic%20analysis/08-Harmonic%20Analysis%20on%20Groups/03-pontryagin-duality.md): characters and dual groups, which turn the Prüfer group into the p-adic integers.
- [The p-adic numbers](../06-Algebraic%20Numbers/10-p-adic-numbers-and-hensels-lemma.md): $`\mathbb{Z}_p`$, the dual of $`\mathbb{Z}(p^\infty)`$.

## Where this goes next

- [Torsion-free abelian groups](08-torsion-free-abelian-groups-and-baer-specker.md): the next card, on the groups with no torsion at all, where no classification like this one exists.
- [Projective, injective and flat](../../22-Algebraic%20geometry/07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): proves Baer's criterion and that injective means divisible over $`\mathbb{Z}`$.
- [Injective envelopes](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/03-injective-envelopes-and-enough-injectives.md): the smallest divisible group around a given one, built from the Prüfer groups counted here.
- [Modules](../../22-Algebraic%20geometry/06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md): proves the structure theorem for finitely generated abelian groups, the other end of the classification.

The question this card leaves open: once the divisible part is split off, the reduced part can be as wild as any abelian group without divisible pieces, so what can be said about the reduced and torsion-free groups that remain?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Baer, Reinhold. "Abelian groups that are direct summands of every containing abelian group." *Bulletin of the American Mathematical Society* 46 (1940): 800–806. [doi:10.1090/S0002-9904-1940-07306-9](https://doi.org/10.1090/S0002-9904-1940-07306-9). The splitting theorem and the criterion for injectivity.
- Rotman, Joseph J. *An Introduction to the Theory of Groups*, 4th ed. Graduate Texts in Mathematics 148. Springer, 1995. [doi:10.1007/978-1-4612-4176-8](https://doi.org/10.1007/978-1-4612-4176-8). Chapter 10 on abelian groups: divisible and reduced groups and the structure theorem.
- Robinson, Derek J. S. *A Course in the Theory of Groups*, 2nd ed. Graduate Texts in Mathematics 80. Springer, 1996. [doi:10.1007/978-1-4419-8594-1](https://doi.org/10.1007/978-1-4419-8594-1). Chapter 4: torsion groups, p-parts and divisible abelian groups.
- Fuchs, László. *Abelian Groups*. Springer Monographs in Mathematics. Springer, 2015. [doi:10.1007/978-3-319-19422-6](https://doi.org/10.1007/978-3-319-19422-6). The standard reference on divisibility, injectivity and the invariants $`\kappa`$ and $`r_p`$.
