# Torsion-free abelian groups: rank-one groups are classified by their types, and the group of all integer sequences is not free

[Syllabus](../../../SYLLABUS.md) → [Algebraic and analytic number theory](../README.md) → [Finite and Abelian Groups in Depth](../README.md#s10) → Torsion-free abelian groups

---

## General Overview

A computer stores fractions like 3/4 and 5/8 exactly, because their denominators are powers of 2. Call that set of fractions $`\mathbb{Z}[1/2]`$: every fraction whose denominator is 1, 2, 4, 8 and so on. Add two of them and the answer is another. Now take $`\mathbb{Z}[1/3]`$, the fractions whose denominators are powers of 3, such as 2/9.

Both are groups under addition. In both, any two members are whole-number multiples of one common member: 3/4 and 5/8 are 6 and 5 copies of 1/8. So each is "one direction wide": it has **rank one**. Neither has a member other than 0 that returns to 0 after being added to itself a few times, as hours on a clock do: both are **torsion-free**. The question is whether they are the same group with the members relabelled, an **isomorphism**.

They are not. In $`\mathbb{Z}[1/2]`$ the number 1 can be halved forever: 1/2, 1/4, 1/8, all inside. In $`\mathbb{Z}[1/3]`$ nothing but 0 can be halved forever: 2/9 halves once, to 1/9, and then 1/18 is outside. A relabelling that respects addition keeps halving, so no relabelling works.

This card turns that observation into a full classification. For a group "one direction wide", record for each prime how many times its members can be divided by it. That record, called the **type**, decides the group completely. The card then shows two ways infinite abelian groups break the rules finite ones obey. In a **mixed group** (one with members of finite order and members of infinite order), the members of finite order need not split off as a separate factor. And the group of all integer sequences has no basis.

**A torsion-free abelian group of rank one is fixed, up to isomorphism, by how often each prime divides its members, ignoring finitely many finite changes; yet the group of all integer sequences, though torsion-free and built from copies of the integers, has no basis.**

**What kind of fact this is:** theorems. Baer's classification of rank one, the non-splitting example and the Baer-Specker theorem are proved on this card in Why it works; the proof of Baer-Specker uses one stated theorem (subgroups of free abelian groups are free). Pontryagin's criterion, the difficulty of rank two and Shelah's independence result are stated with sources.

### The picture: the road through the subject

```mermaid
flowchart TD
    A["an abelian group<br/>with no elements of finite order except 0"] --> R["rank: how many independent directions<br/>dimension of A tensor Q"]
    R -->|"rank 1"| T["type: how often each prime divides<br/>decides the group (Baer)"]
    R -->|"rank 2 or more"| W["no invariant as simple as type<br/>classification gets harder with rank"]
    R -->|"countable, any rank"| P["free exactly when finite-rank subgroups<br/>are finitely generated (Pontryagin)"]
    R -->|"all integer sequences"| BS["not free (Baer-Specker)"]
```

---

## The formula

Notation, in words first.

- An **abelian group** $`A`$ is a set with an addition that does not care about order: $`a + b = b + a`$.
- $`A`$ is **torsion-free** when $`n x = 0`$ with a whole number $`n \ge 1`$ forces $`x = 0`$: no member except 0 comes back to 0 when added to itself. A clock group fails; $`\mathbb{Z}`$, $`\mathbb{Q}`$ and $`\mathbb{Z}[1/2]`$ pass.
- The **rank** $`r(A)`$ is the largest number of members with no whole-number relation among them. It equals the dimension of $`A \otimes \mathbb{Q}`$, the tensor product with the rationals: the group with fractions of its members allowed ([Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md)).
- $`p`$ is always a prime. The **p-height** $`h_p(x)`$ of a member $`x`$ is the largest $`k`$ with $`x = p^k y`$ for some $`y`$ in $`A`$, or $`\infty`$ when every power of $`p`$ divides $`x`$.
- The **characteristic** $`\chi(x)`$ (not shelf 03's character) lists the heights at 2, 3, 5, 7, and on: $`\chi(x) = (h_2(x), h_3(x), h_5(x), \dots)`$.
- Two characteristics are **equivalent** when they differ at only finitely many primes, and only between finite values there.
- The **type** $`t(A)`$ of a rank-one group is the equivalence class of $`\chi(x)`$ for any nonzero $`x`$.

The card's three claims:

```math
r(A) = \dim_{\mathbb{Q}} (A \otimes \mathbb{Q}), \qquad A \cong B \iff t(A) = t(B) \ \text{ when } r(A) = r(B) = 1, \qquad \mathbb{Z}^{\mathbb{N}} \text{ is not free}
```

**Read it aloud:** the rank counts directions once fractions are allowed; two rank-one groups are the same group exactly when their types match; and the group of all integer sequences has no basis.

Inside $`\mathbb{Q}`$ the heights follow one rule. Here $`v_p(x)`$ is the exponent of $`p`$ in the fraction $`x`$, as on [Chebyshev's bounds](../01-Arithmetic%20Functions%20Again/08-chebyshev-bounds.md): the power of $`p`$ in the top minus the power in the bottom.

```math
h_p(x) = h_p(1) + v_p(x) \qquad \text{for nonzero } x \text{ in a subgroup of } \mathbb{Q} \text{ that holds } 1
```

In $`\mathbb{Z}`$, the member 12 = 2² × 3 has $`h_2 = 0 + 2 = 2`$ and $`h_3 = 0 + 1 = 1`$.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`A`$, $`B`$, $`C`$ | torsion-free abelian groups being compared | $`\mathbb{Z}[1/2]`$ and $`\mathbb{Z}[1/3]`$ | — |
| $`x`$, $`y`$, $`a`$, $`z`$; $`m`$, $`n`$, $`k`$, $`K`$, $`u`$, $`w`$ | members of a group; whole numbers | $`x = 3/4`$; $`k = 2`$ | — |
| $`r(A)`$ | rank: independent directions | 1 for both | more room; from 2 up, no simple classification |
| $`A \otimes \mathbb{Q}`$ | the group with fractions of members allowed, a space over $`\mathbb{Q}`$ | $`\mathbb{Q}`$ for both | — |
| $`p`$, $`q`$; $`q_i`$ | primes; in the Step 4 proof, the prime powers exactly dividing $`n`$ | 2 and 3; $`12 = 4 \cdot 3`$ | — |
| $`h_p(x)`$ | how many times $`p`$ divides $`x`$ inside the group | $`h_2(1) = \infty`$ in $`\mathbb{Z}[1/2]`$, 0 in $`\mathbb{Z}[1/3]`$ | more division allowed |
| $`v_p(x)`$ | exponent of $`p`$ in the fraction $`x`$ | $`v_2(3/4) = -2`$ | heights shift by the same amount |
| $`\chi(x)`$, $`t(A)`$ | the list of heights; its class up to finitely many finite changes | $`(\infty, 0, 0, \dots)`$ for 1 in $`\mathbb{Z}[1/2]`$ | a bigger type means more divisible |
| $`f`$; $`c`$; $`e_p`$ | an isomorphism; the nonzero rational multiplier $`c = f(1)`$ it amounts to; the exponent of $`p`$ in $`c`$ | 1/2 carries $`\mathbb{Z}`$ onto $`(1/2)\mathbb{Z}`$; $`e_2 = -1`$ | shifts heights by $`v_p(c)`$ |
| $`S`$ | fractions whose denominator is squarefree (no square above 1 divides it) | height 1 at every prime | — |
| $`\mathbb{Z}^{\mathbb{N}}`$, $`P`$, $`T`$ | all integer sequences; the product of all $`\mathbb{Z}/p`$; its finite-order part | $`(1, 2, 6, 24, \dots)`$; $`(1, 1, 1, \dots)`$ | — |
| $`H`$, $`2H`$, $`s`$, $`\varepsilon`$, $`E`$ | Step 6: sequences where every power of 2 divides almost every entry; the doubles of its members; a finite part; a 0-1 sequence; a basis | the factorials lie in $`H`$, with $`s = (1, 0, 0, \dots)`$ | — |

### When it holds

- **Torsion-free.** Members of finite order have no direction, so rank cannot see them, and the group no longer sits inside a space over $`\mathbb{Q}`$. Worse, the finite-order part need not even split off: the product of all $`\mathbb{Z}/p`$ in Step 5 is the example.
- **Rank one.** From rank two on, types of single elements no longer decide the group. No invariant as simple as type is known, and classification provably gets harder as the rank grows (Thomas, 2003).
- **Equivalence, not equality.** $`(1/2)\mathbb{Z}`$ has $`h_2(1) = 1`$ and $`\mathbb{Z}`$ has 0, yet multiplying by 1/2 carries $`\mathbb{Z}`$ onto $`(1/2)\mathbb{Z}`$. Demand equal characteristics and two copies of one group look different.
- **Only finitely many changes.** $`S`$ has height 1 at every prime and $`\mathbb{Z}`$ has 0. They differ at infinitely many primes, so they are not isomorphic, though a check on primes up to 7 finds a fake multiplier, 1/210.
- **Countable, for Pontryagin's criterion.** Every finite-rank subgroup of $`\mathbb{Z}^{\mathbb{N}}`$ is finitely generated, yet $`\mathbb{Z}^{\mathbb{N}}`$ is not free: it is uncountable.

---

## Why it works

### Step 0: in rank one, an isomorphism is a multiplier

In a rank-one group, any two members are fractions of each other. So the group sits inside $`\mathbb{Q}`$, and any isomorphism between two such groups is "multiply by a fixed fraction $`c`$". Multiplying by $`c`$ changes the heights only at the primes in the top and bottom of $`c`$, and only by finite amounts. That is exactly the slack the type allows. So the type survives isomorphism, and the proof shows it determines the group.

### Step 1: rank, and why rank one means "inside the rationals"

Allowing fractions of members turns $`A`$ into a space over $`\mathbb{Q}`$, $`A \otimes \mathbb{Q}`$. Torsion-free means nothing is lost on the way. Independent members stay independent, so the rank is that space's dimension.

To compute it for members written as rational vectors, row-reduce over $`\mathbb{Q}`$, or find the largest square block with nonzero determinant. The checks do both:

- 1, 1/2, 1/4, 1/8 in $`\mathbb{Z}[1/2]`$: rank 1, since each is a fraction of 1.
- 1, √2 and 3 + 2√2 in $`\mathbb{Z}[\sqrt2]`$, written as (1, 0), (0, 1), (3, 2): rank 2.
- (1, 2, 3), (4, 5, 6), (7, 8, 9) in $`\mathbb{Z}^3`$: rank 2, since the first minus twice the second plus the third is zero.

If $`r(A) = 1`$, fix a nonzero $`x`$. Every member $`a`$ satisfies $`m a = n x`$ for some whole numbers with $`m \ne 0`$. Send $`a`$ to $`n/m`$. Torsion-free makes this well defined and one-to-one, so $`A`$ is a copy of a subgroup of $`\mathbb{Q}`$ holding 1.

### Step 2: heights inside the rationals

Let $`A`$ be a subgroup of $`\mathbb{Q}`$ holding 1. One key fact says which fractions it holds: $`m/n`$ in lowest terms lies in $`A`$ exactly when every prime power $`p^k`$ exactly dividing $`n`$ has $`k \le h_p(1)`$. Its proof is in the fold of Step 4. A member $`x`$ is divisible by $`p^k`$ when $`x / p^k`$ is still in $`A`$. That fraction has $`p`$-exponent $`v_p(x) - k`$, so, by the key fact, it fits exactly when $`k \le h_p(1) + v_p(x)`$. That is the formula $`h_p(x) = h_p(1) + v_p(x)`$.

Two members differ in characteristic only where $`v_p(x) \ne 0`$: at the finitely many primes in the top and bottom of $`x`$, by finite amounts, and never where the height is infinite. So all nonzero members carry equivalent characteristics, and the type is a property of the group. The check computes heights twice, by dividing until membership fails and by the formula, for 12 in $`\mathbb{Z}`$, 5/2 in $`(1/2)\mathbb{Z}`$, 3/4 in $`\mathbb{Z}[1/2]`$, 2/9 in $`\mathbb{Z}[1/3]`$ and 10/7 in $`S`$. They agree every time.

### Step 3: isomorphic groups have the same type

An isomorphism $`f`$ from $`A`$ to $`B`$ respects addition, so $`x = p^k y`$ in $`A`$ exactly when $`f(x) = p^k f(y)`$ in $`B`$. Heights carry over: $`\chi(f(x)) = \chi(x)`$. So $`B`$ has a member with the characteristic of $`x`$, and $`t(A) = t(B)`$.

Between subgroups of $`\mathbb{Q}`$, every isomorphism is a multiplier. Set $`c = f(1)`$. Adding $`m/n`$ to itself $`n`$ times gives $`m`$, so $`n f(m/n) = m c`$ and $`f(m/n) = c \cdot m/n`$.

### Step 4: the same type gives isomorphic groups

The key fact of Step 2: a subgroup $`A`$ of $`\mathbb{Q}`$ holding 1 is pinned down by the heights of 1. A fraction $`m/n`$ in lowest terms lies in $`A`$ exactly when every prime power $`p^k`$ exactly dividing $`n`$ has $`k \le h_p(1)`$.

Now let $`A`$ and $`B`$ have the same type. Multiply $`A`$ by $`1/x`$ and $`B`$ by $`1/y`$, for nonzero members $`x`$ and $`y`$, so both hold 1 and the characteristics of 1 are equivalent. They differ at finitely many primes, by finite amounts. Multiply $`B`$ by $`c = \prod p^{e_p}`$, with $`e_p`$ the height of 1 in $`B`$ minus its height in $`A`$ at each of those primes, and the characteristics of 1 become equal. By the key fact the two groups are then the same set.

<details>
<summary>Detailed proof: the heights of 1 pin down the group</summary>

Suppose $`m/n`$ is in lowest terms and lies in $`A`$. Since $`\gcd(m, n) = 1`$, pick integers $`u, w`$ with $`u m + w n = 1`$. Then $`1/n = u (m/n) + w`$ lies in $`A`$. For each $`p^k`$ exactly dividing $`n`$, $`1/p^k = (n / p^k)(1/n)`$ lies in $`A`$, so $`k \le h_p(1)`$.

Conversely, suppose $`1/p^k \in A`$ for each prime power $`p^k`$ exactly dividing $`n`$. Write $`n = q_1 q_2 \cdots q_s`$ as a product of such prime powers. The numbers $`n/q_i`$ share no common factor, so integers $`u_i`$ give $`\sum_i u_i (n / q_i) = 1`$. Divide by $`n`$:

$`\displaystyle \frac1n = \sum_i u_i \frac1{q_i}`$

Each $`1/q_i`$ is in $`A`$, so $`1/n`$ is, and so is $`m/n = m \cdot (1/n)`$.

Given any list $`(k_2, k_3, k_5, \dots)`$ of values in $`\{0, 1, 2, \dots, \infty\}`$, the fractions obeying "the power of each $`p`$ in the bottom is at most $`k_p`$" form a subgroup. So every characteristic occurs. There are uncountably many types ([Cantor's diagonal](../../01-Foundations/09-Sizes%20of%20Infinity/03-cantors-diagonal-argument.md)), so there are uncountably many rank-one groups, all different.

</details>

The checks run Baer's type test on all fifteen pairs of six groups. They compare it with a brute search for a multiplier $`c`$ built from 2, 3, 5 and 7 with exponents from −2 to 2. The search finds 1/2 for $`\mathbb{Z}`$ and $`(1/2)\mathbb{Z}`$, and nothing for $`\mathbb{Z}[1/2]`$ and $`\mathbb{Z}[1/3]`$. It disagrees with the type test on two pairs only, both involving $`S`$, and only because it looks at four primes. That disagreement is in What breaks.

### Step 5: the torsion part need not split off

A finitely generated abelian group is its torsion part plus a free part ([Smith normal form](../../17-Topology/05-Homology/03-computing-homology-by-smith-normal-form.md) states the structure theorem). Infinite groups can fail this.

Let $`P`$ be the product of $`\mathbb{Z}/p`$ over all primes: sequences with one entry for each prime, added place by place ([Direct products](../../03-Algebra/08-Groups/07-direct-products.md)). The **torsion part** $`T`$ is the set of members of finite order. A member has finite order exactly when finitely many entries are nonzero. Its order is then the product of those primes: (1, 1, 1, 1, 0, …) has order 210. So $`T`$ is the direct sum, the finitely supported sequences. $`T`$ **splits off**, or is a **direct summand**, when some subgroup $`C`$ gives $`P = T \oplus C`$: every member is one $`t + c`$, with $`t`$ in $`T`$ and $`c`$ in $`C`$, in one way only. The all-ones sequence is not in $`T`$: cut to the first ten primes, it already has order 6,469,693,230, and the order grows without bound.

Three facts finish the proof.

1. **$`P/T`$ is divisible**: every class can be divided by every $`n`$ ([Divisible abelian groups](07-divisible-abelian-groups.md)). For $`x = (1, 1, 1, \dots)`$ and $`n = 6`$, solve $`6 y_p = 1`$ in $`\mathbb{Z}/p`$ for each prime above 3. On primes 2 to 29, $`y = (0, 0, 1, 6, 2, 11, 3, 16, 4, 5)`$. Then $`6y - x`$ is nonzero only at 2 and 3, so it lies in $`T`$. In general, solve $`n y_p = x_p`$ at every prime not dividing $`n`$; what is left over sits at the finitely many primes that divide $`n`$.
2. **$`P`$ has no nonzero divisible subgroup.** If $`z \ne 0`$ has a nonzero entry at the prime $`q`$, then $`z = q y`$ is impossible: $`q`$ times anything in $`\mathbb{Z}/q`$ is 0.
3. **So $`T`$ is not a direct summand.** If $`P = T \oplus C`$, then $`C`$ is a copy of $`P/T`$, which is nonzero and divisible. Fact 2 rules that out.

### Step 6: the integer sequences have no basis (Baer-Specker)

A group is **free abelian** when it has a basis: members such that every member is one whole-number combination of finitely many of them, in one way only. The finitely supported sequences have the basis (1, 0, 0, …), (0, 1, 0, …) and so on. The full product $`\mathbb{Z}^{\mathbb{N}}`$ does not; (1, 1, 1, …) is no finite combination of those.

The proof needs one stated theorem: every subgroup of a free abelian group is free. For infinite rank its proof uses a well-ordering of the basis ([Zorn's lemma and the well-ordering theorem](../../01-Foundations/09-Sizes%20of%20Infinity/08-zorns-lemma-and-well-ordering.md); Fuchs gives it in full).

The idea is to find a subgroup $`H`$ that is too big to be free, yet looks small modulo 2. Here $`2H`$ is the set of doubles $`2h`$ of members of $`H`$. Two members are **congruent modulo $`2H`$** when their difference is such a double, and $`H/2H`$ is the set of these classes.

<details>
<summary>Detailed proof: the group of all integer sequences is not free</summary>

Let $`H`$ be the set of sequences $`x`$ such that, for every $`k`$, the power $`2^k`$ divides $`x_n`$ for all but finitely many $`n`$. Sums and negatives keep this, so $`H`$ is a subgroup. Suppose $`\mathbb{Z}^{\mathbb{N}}`$ were free. Then $`H`$ would be free, with some basis $`E`$.

**$`H`$ is uncountable.** For each 0-1 sequence $`\varepsilon`$, the sequence $`(\varepsilon_n 2^n)`$ lies in $`H`$, and different $`\varepsilon`$ give different sequences. A free group with a countable basis is countable, since each member is a finite combination ([Countable sets](../../01-Foundations/09-Sizes%20of%20Infinity/02-countable-sets.md)). So $`E`$ is uncountable.

**$`H/2H`$ is then uncountable.** In a free group, two different basis members are never congruent modulo $`2H`$: their difference has coefficients 1 and −1, not both even. So $`H/2H`$ has at least as many classes as $`E`$ has members.

**But $`H/2H`$ is countable.** Take $`x`$ in $`H`$. Some $`K`$ has $`x_n`$ even for all $`n \ge K`$. Let $`s`$ copy $`x`$ before place $`K`$ and be 0 from there. Then $`x - s`$ has even entries, and $`(x - s)/2`$ is still in $`H`$: every power of 2 divides almost all of its entries. So $`x \equiv s`$ modulo $`2H`$, and $`s`$ is finitely supported. There are only countably many finitely supported sequences.

The two counts contradict each other, so $`\mathbb{Z}^{\mathbb{N}}`$ is not free.

</details>

The checks trace this on the factorials $`x = (1, 2, 6, 24, 120, \dots)`$. Every entry from place 2 on is even, so $`s = (1, 0, 0, \dots)`$. Then $`(x - s)/2 = (0, 1, 3, 12, 60, 360, \dots)`$, whose 2-exponents 0, 0, 2, 2, 3, 3, 6, … climb without bound. They also confirm that all 1,024 patterns $`(\varepsilon_n 2^n)`$ on ten places halve into $`H`$: uncountably many members, all one class modulo $`2H`$.

### Step 7: what is stated, not proved here

- **Pontryagin's criterion (1934).** A countable torsion-free abelian group is free exactly when each of its finite-rank subgroups is finitely generated. $`\mathbb{Z}[1/2]`$ fails it at once: it is itself rank one and not finitely generated.
- **Every countable subgroup of $`\mathbb{Z}^{\mathbb{N}}`$ is free.** So the failure in Step 6 is a failure of size, invisible to any countable piece.
- **Rank two is already wild.** There are rank-two groups that are not sums of two rank-one groups, and Thomas (2003) proved that classifying rank $`n + 1`$ is strictly harder than rank $`n`$.
- **The Whitehead problem.** Call $`A`$ a Whitehead group when every group $`B`$ holding a copy of $`\mathbb{Z}`$ with $`B/\mathbb{Z} \cong A`$ splits as $`\mathbb{Z} \oplus A`$; free groups are Whitehead groups. Whether every Whitehead group is free cannot be decided from the standard axioms for sets, ZFC: Shelah proved this in 1974. For countable groups the answer is yes.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| height of 1 at 2 in $`\mathbb{Z}[1/2]`$ | 1/2, 1/4, 1/8, … all inside | ∞ |
| height of 2/9 at 2 in $`\mathbb{Z}[1/3]`$ | 2/9 ÷ 2 = 1/9 inside; 1/18 outside | 1 |
| $`\mathbb{Z}[1/2]`$ against $`\mathbb{Z}[1/3]`$ | infinite against finite at the prime 2 | **not isomorphic** |
| $`(1/2)\mathbb{Z}`$ against $`\mathbb{Z}`$ | heights of 1: (1, 0, 0, …) against (0, 0, 0, …), one finite change | **isomorphic**, by $`c = 1/2`$ |
| heights of 12 in $`\mathbb{Z}`$ at 2, 3, 5, 7 | 12 = 2² × 3 | 2, 1, 0, 0 |
| heights of 10/7 in $`S`$ at 2, 3, 5, 7 | 1 + 1, 1 + 0, 1 + 1, 1 − 1 | 2, 1, 2, 0 |
| rank of (1, 2, 3), (4, 5, 6), (7, 8, 9) | (1, 2, 3) − 2 × (4, 5, 6) + (7, 8, 9) = 0 | 2 |
| $`6y = 1`$ at the primes 5 and 7 | 6 × 1 = 6 ≡ 1 mod 5; 6 × 6 = 36 ≡ 1 mod 7 | 1 and 6 |
| $`6y - (1, 1, 1, \dots)`$ | nonzero only where 6 has no inverse | primes 2 and 3 only |
| factorials modulo $`2H`$ | $`s = (1, 0, 0, \dots)`$; halve the rest | (0, 1, 3, 12, 60, …) in $`H`$ |

The type alone separates the binary fractions from the base-3 fractions, while a single halving relabels $`\mathbb{Z}`$ as $`(1/2)\mathbb{Z}`$; and every integer sequence in $`H`$ collapses to a finite one modulo $`2H`$, which no free group of that size allows.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Compare types on primes 2, 3, 5, 7 only | $`S \cong \mathbb{Z}`$ by $`c = 1/210`$; on primes to 13 the search finds 1/30,030; on primes to 47, 1/614,889,782,588,491,410 passes | each finite check finds a multiplier, but no single one works for every prime |
| Classify by rank alone | $`\mathbb{Z}[1/2]`$ and $`\mathbb{Z}[1/3]`$ both rank 1 | rank counts directions, not divisibility |
| Demand equal characteristics | $`(1/2)\mathbb{Z}`$ and $`\mathbb{Z}`$ declared different | a multiplier changes finitely many heights by finite amounts |
| Run the mod-2 count on all of $`\mathbb{Z}^{\mathbb{N}}`$ | (1, 1, 1, …) minus its first 12 places is odd at places 13 to 24 | $`\mathbb{Z}^{\mathbb{N}}`$ modulo 2 is uncountable; the proof needs $`H`$ |

---

## Code, from first principles, and it actually runs

The script works with the six groups $`\mathbb{Z}`$, $`(1/2)\mathbb{Z}`$, $`\mathbb{Z}[1/2]`$, $`\mathbb{Z}[1/3]`$, $`\mathbb{Z}[1/6]`$ and $`S`$, each stored by the heights of 1. It takes independent roads to each claim. Heights come from dividing until membership fails and from the formula $`h_p(1) + v_p(x)`$. Isomorphism comes from Baer's type test and from a brute search over multipliers built from 2, 3, 5 and 7; for $`S`$ against $`\mathbb{Z}`$ the search also runs on the primes to 13, and the reciprocal of the product of the primes to 47 is tested as a multiplier on those primes. Rank comes from elimination and from minors. The product of $`\mathbb{Z}/p`$ and the factorial sequence are traced on their first places. The checks are evidence on finitely many primes and places; the proofs above cover all of them.

### Python

```python
# Torsion-free abelian groups and Baer-Specker -- the check behind the card.
# Standard library only; Fraction is a tool for exact rationals.  Roads:
# heights by brute division against the formula; isomorphism by Baer's type
# test against a brute search for a multiplier; rank by elimination against
# minors; then the product of Z/p and the sequences behind Baer-Specker.
from fractions import Fraction as F
from itertools import accumulate, combinations, product
INF, TOP = 10 ** 6, 40                      # INF: divisible by every power
PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]

def v(p, n):                                # exponent of p in a nonzero integer
    k = 0
    while n % p == 0:
        n, k = n // p, k + 1
    return k

# A subgroup of Q holding 1, given by the height of 1 at each prime as
# (value at every other prime, exceptions).  Members: m/n in lowest terms
# with v_p(n) <= cap(p) at every prime p.
G = {"Z": (0, {}), "(1/2)Z": (0, {2: 1}), "Z[1/2]": (0, {2: INF}),
     "Z[1/3]": (0, {3: INF}), "Z[1/6]": (0, {2: INF, 3: INF}), "S": (1, {})}
NAMES = list(G)
def cap(g, p): return G[g][1].get(p, G[g][0])
def show(h): return "inf" if h >= TOP else str(h)

def member(g, x):                           # read the denominator prime by prime
    n, p = x.denominator, 2
    while n > 1:
        if n % p == 0:
            if v(p, n) > cap(g, p): return False
            while n % p == 0: n //= p
        p += 1
    return True

def height_brute(g, x, p):                  # road one: divide by p until it fails
    k = 0
    while k < TOP and member(g, x / p ** (k + 1)): k += 1
    return k
def height_formula(g, x, p):                # road two: cap(p) + v_p(x)
    c = cap(g, p)
    return INF if c == INF else c + v(p, x.numerator) - v(p, x.denominator)

def same_type(a, b):                        # Baer: finitely many finite changes
    if G[a][0] != G[b][0]: return False     # then they differ at infinitely many primes
    return all((cap(a, p) == INF) == (cap(b, p) == INF) for p in set(G[a][1]) | set(G[b][1]))

def gens(g, P):                             # 1 and 1/p^k, k up to min(cap, 4)
    return [F(1)] + [F(1, p ** k) for p in P for k in range(1, min(cap(g, p), 4) + 1)]
def search(a, b, P):                        # smallest r with r*a = b on the sample
    best = None
    for es in product(range(-2, 3), repeat=len(P)):
        r = F(1)
        for p, e in zip(P, es): r *= F(p) ** e
        if all(member(b, r * x) for x in gens(a, P)) and all(member(a, x / r) for x in gens(b, P)):
            if best is None or (r.numerator + r.denominator, r.numerator) < (best.numerator + best.denominator, best.numerator):
                best = r
    return best

print("height of 1 at primes 2 3 5 7 11 13 (inf: divisible by every power)")
for g in NAMES: print(f"  {g:7} " + " ".join(f"{show(min(cap(g, p), TOP)):>3}" for p in PRIMES[:6]))
samples = [("Z", F(12)), ("(1/2)Z", F(5, 2)), ("Z[1/2]", F(3, 4)), ("Z[1/3]", F(2, 9)), ("S", F(10, 7))]
agree = True
for g, x in samples:
    hb = [height_brute(g, x, p) for p in PRIMES[:4]]
    hf = [height_formula(g, x, p) for p in PRIMES[:4]]
    agree &= all(b == f or (f == INF and b == TOP) for b, f in zip(hb, hf))
    print(f"heights of {x} in {g} at 2 3 5 7: {' '.join(show(h) for h in hb)}")
print(f"brute division agrees with cap + v_p(x) on every sample: {'yes' if agree else 'no'}")
print("pairs: Baer's type test | brute multiplier search on primes 2, 3, 5, 7")
clash = []
for a, b in combinations(NAMES, 2):
    t, r = same_type(a, b), search(a, b, PRIMES[:4])
    if t != (r is not None): clash.append((a, b))
    print(f"  {a} ~ {b}: type {'same' if t else 'different'} | multiplier {r if r is not None else 'none'}")
print(f"pairs where the two roads disagree: {clash}")
prim = [1, *accumulate(PRIMES, lambda a, b: a * b)]          # products of the first m primes
fake = [search("Z", "S", PRIMES[:6]), F(1, prim[15])]        # a search to 13; the candidate to 47, tested
ok47 = all(member("S", fake[1] * x) for x in gens("Z", PRIMES)) and all(member("Z", x / fake[1]) for x in gens("S", PRIMES))
print(f"multiplier faking S ~ Z: search on primes up to 13 finds {fake[0]}; {fake[1]} passes on primes up to 47: {'yes' if ok47 else 'no'}")

def rank_elim(rows):                        # Gaussian elimination over Q
    m, r = [list(map(F, row)) for row in rows], 0
    for c in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None: continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c] / m[r][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r
def det(m):                                 # Laplace expansion along the first row
    if len(m) == 1: return m[0][0]
    return sum((-1) ** j * m[0][j] * det([row[:j] + row[j + 1:] for row in m[1:]]) for j in range(len(m)))
def rank_minors(rows):                      # largest square block with nonzero determinant
    rows = [list(map(F, row)) for row in rows]
    for k in range(min(len(rows), len(rows[0])), 0, -1):
        for ri in combinations(range(len(rows)), k):
            for ci in combinations(range(len(rows[0])), k):
                if det([[rows[i][j] for j in ci] for i in ri]) != 0: return k
    return 0
EX = [("1, 1/2, 1/4, 1/8 in Z[1/2]", [[1], [F(1, 2)], [F(1, 4)], [F(1, 8)]]),
      ("1, sqrt2, 3+2sqrt2 in Z[sqrt2]", [[1, 0], [0, 1], [3, 2]]),
      ("(1,2,3), (4,5,6), (7,8,9) in Z^3", [[1, 2, 3], [4, 5, 6], [7, 8, 9]])]
ranks = [(rank_elim(m), rank_minors(m)) for _, m in EX]
for (name, _), (re_, rm) in zip(EX, ranks): print(f"rank of {name}: elimination {re_}, minors {rm}")

Q = PRIMES[:10]                             # first ten coordinates of the product of Z/p
y = [0 if 6 % p == 0 else next(t for t in range(p) if 6 * t % p == 1) for p in Q]
gap = [p for p, t in zip(Q, y) if (6 * t - 1) % p != 0]
print(f"y with 6y = (1,1,1,...) off a finite set, primes 2..29: {y}")
print(f"6y - (1,1,1,...) is nonzero only at primes {gap}")
print(f"order of (1,...,1) on the first m primes, m = 1..10: {prim[1:11]}")
print(f"q times every element of Z/q is 0, q up to 29: {'yes' if all(q * t % q == 0 for q in Q for t in range(q)) else 'no'}")

fac = [1]
for n in range(1, 13): fac.append(fac[-1] * n)
x = fac[1:]                                 # the sequence n!, n = 1..12
cut = next(n for n in range(12) if all(t % 2 == 0 for t in x[n:]))
s = x[:cut] + [0] * (12 - cut)
half = [(a - b) // 2 for a, b in zip(x, s)]
print(f"x = n!: {x}")
print(f"2-exponents of x: {[v(2, t) for t in x]}; finite part s = {s[:cut]}")
print(f"(x - s)/2 = {half}; its 2-exponents {[v(2, t) if t else 'inf' for t in half]}")
pats = {tuple(e << n for e, n in zip(bits, range(1, 11))) for bits in product((0, 1), repeat=10)}
inB2 = sum(all(t % 2 == 0 and (t == 0 or v(2, t // 2) >= n - 1) for t, n in zip(seq, range(1, 11))) for seq in pats)
print(f"sequences e_n 2^n, n = 1..10: {len(pats)} distinct, {inB2} of them in 2H")
odd = [n + 1 for n, (a, b) in enumerate(zip([1] * 24, [1] * 12 + [0] * 12)) if (a - b) % 2]
print(f"mistake, all of Z^N: (1,1,1,...) minus its first 12 places is odd at places {odd[0]}..{odd[-1]}")

assert agree                                                   # heights, two roads
assert clash == [("Z", "S"), ("(1/2)Z", "S")]                  # only the truncation fooled
assert same_type("Z", "(1/2)Z") and search("Z", "(1/2)Z", PRIMES[:4]) == F(1, 2)
assert fake[0] == F(1, prim[6]) and ok47                       # the search and the candidate agree
assert ranks == [(1, 1), (2, 2), (2, 2)]                       # elimination = minors
assert gap == [2, 3] and all(6 * t % p == 1 for p, t in zip(Q, y) if p > 3)
assert all((a - b) % 2 == 0 for a, b in zip(x, s)) and [v(2, t) for t in half[1:]] == sorted(v(2, t) for t in half[1:])
assert inB2 == len(pats) == 1024
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
height of 1 at primes 2 3 5 7 11 13 (inf: divisible by every power)
  Z         0   0   0   0   0   0
  (1/2)Z    1   0   0   0   0   0
  Z[1/2]  inf   0   0   0   0   0
  Z[1/3]    0 inf   0   0   0   0
  Z[1/6]  inf inf   0   0   0   0
  S         1   1   1   1   1   1
heights of 12 in Z at 2 3 5 7: 2 1 0 0
heights of 5/2 in (1/2)Z at 2 3 5 7: 0 0 1 0
heights of 3/4 in Z[1/2] at 2 3 5 7: inf 1 0 0
heights of 2/9 in Z[1/3] at 2 3 5 7: 1 inf 0 0
heights of 10/7 in S at 2 3 5 7: 2 1 2 0
brute division agrees with cap + v_p(x) on every sample: yes
pairs: Baer's type test | brute multiplier search on primes 2, 3, 5, 7
  Z ~ (1/2)Z: type same | multiplier 1/2
  Z ~ Z[1/2]: type different | multiplier none
  Z ~ Z[1/3]: type different | multiplier none
  Z ~ Z[1/6]: type different | multiplier none
  Z ~ S: type different | multiplier 1/210
  (1/2)Z ~ Z[1/2]: type different | multiplier none
  (1/2)Z ~ Z[1/3]: type different | multiplier none
  (1/2)Z ~ Z[1/6]: type different | multiplier none
  (1/2)Z ~ S: type different | multiplier 1/105
  Z[1/2] ~ Z[1/3]: type different | multiplier none
  Z[1/2] ~ Z[1/6]: type different | multiplier none
  Z[1/2] ~ S: type different | multiplier none
  Z[1/3] ~ Z[1/6]: type different | multiplier none
  Z[1/3] ~ S: type different | multiplier none
  Z[1/6] ~ S: type different | multiplier none
pairs where the two roads disagree: [('Z', 'S'), ('(1/2)Z', 'S')]
multiplier faking S ~ Z: search on primes up to 13 finds 1/30030; 1/614889782588491410 passes on primes up to 47: yes
rank of 1, 1/2, 1/4, 1/8 in Z[1/2]: elimination 1, minors 1
rank of 1, sqrt2, 3+2sqrt2 in Z[sqrt2]: elimination 2, minors 2
rank of (1,2,3), (4,5,6), (7,8,9) in Z^3: elimination 2, minors 2
y with 6y = (1,1,1,...) off a finite set, primes 2..29: [0, 0, 1, 6, 2, 11, 3, 16, 4, 5]
6y - (1,1,1,...) is nonzero only at primes [2, 3]
order of (1,...,1) on the first m primes, m = 1..10: [2, 6, 30, 210, 2310, 30030, 510510, 9699690, 223092870, 6469693230]
q times every element of Z/q is 0, q up to 29: yes
x = n!: [1, 2, 6, 24, 120, 720, 5040, 40320, 362880, 3628800, 39916800, 479001600]
2-exponents of x: [0, 1, 1, 3, 3, 4, 4, 7, 7, 8, 8, 10]; finite part s = [1]
(x - s)/2 = [0, 1, 3, 12, 60, 360, 2520, 20160, 181440, 1814400, 19958400, 239500800]; its 2-exponents ['inf', 0, 0, 2, 2, 3, 3, 6, 6, 7, 7, 9]
sequences e_n 2^n, n = 1..10: 1024 distinct, 1024 of them in 2H
mistake, all of Z^N: (1,1,1,...) minus its first 12 places is odd at places 13..24
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Torsion-free abelian groups and Baer-Specker -- the same check in Rust, std
// only, with a small exact fraction type.  Roads: heights by brute division
// against the formula; isomorphism by Baer's type test against a brute search
// for a multiplier; rank by elimination against minors; then the product of
// Z/p and the sequences behind Baer-Specker.
const INF: i64 = 1_000_000;
const TOP: i64 = 40;
const PRIMES: [i128; 15] = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47];

#[derive(Clone, Copy, PartialEq)]
struct Q { n: i128, d: i128 }               // lowest terms, d > 0
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn q(n: i128, d: i128) -> Q { let g = gcd(n, d).max(1) * d.signum(); Q { n: n / g, d: d / g } }
fn add(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.d).unwrap() + b.n * a.d, a.d.checked_mul(b.d).unwrap()) }
fn mul(a: Q, b: Q) -> Q { q(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Q, b: Q) -> Q { q(a.n * b.d, a.d * b.n) }
fn fs(a: Q) -> String { if a.d == 1 { format!("{}", a.n) } else { format!("{}/{}", a.n, a.d) } }

fn v(p: i128, mut n: i128) -> i64 { let mut k = 0; while n % p == 0 { n /= p; k += 1 } k }
// A subgroup of Q holding 1: (value at every other prime, exceptions).
fn group(g: usize) -> (i64, Vec<(i128, i64)>) { match g { 0 => (0, vec![]), 1 => (0, vec![(2, 1)]),
    2 => (0, vec![(2, INF)]), 3 => (0, vec![(3, INF)]), 4 => (0, vec![(2, INF), (3, INF)]), _ => (1, vec![]) } }
const NAMES: [&str; 6] = ["Z", "(1/2)Z", "Z[1/2]", "Z[1/3]", "Z[1/6]", "S"];
fn cap(g: usize, p: i128) -> i64 { let (d, ex) = group(g); ex.iter().find(|e| e.0 == p).map(|e| e.1).unwrap_or(d) }
fn show(h: i64) -> String { if h >= TOP { "inf".into() } else { h.to_string() } }

fn member(g: usize, x: Q) -> bool {         // read the denominator prime by prime
    let (mut n, mut p) = (x.d, 2);
    while n > 1 {
        if n % p == 0 { if v(p, n) > cap(g, p) { return false } while n % p == 0 { n /= p } }
        p += 1;
    }
    true
}
fn height_brute(g: usize, x: Q, p: i128) -> i64 {          // road one: divide until it fails
    let mut k = 0; while k < TOP && member(g, div(x, q(p.pow(k as u32 + 1), 1))) { k += 1 } k
}
fn height_formula(g: usize, x: Q, p: i128) -> i64 {        // road two: cap(p) + v_p(x)
    let c = cap(g, p); if c == INF { INF } else { c + v(p, x.n) - v(p, x.d) }
}
fn same_type(a: usize, b: usize) -> bool {
    let (da, ea) = group(a); let (db, eb) = group(b);
    if da != db { return false }              // then they differ at infinitely many primes
    ea.iter().chain(eb.iter()).all(|e| (cap(a, e.0) == INF) == (cap(b, e.0) == INF))
}
fn gens(g: usize, ps: &[i128]) -> Vec<Q> {
    let mut out = vec![q(1, 1)]; for &p in ps { for k in 1..=cap(g, p).min(4) { out.push(q(1, p.pow(k as u32))) } } out
}
fn search(a: usize, b: usize, ps: &[i128]) -> Option<Q> {
    let mut best: Option<Q> = None;
    for code in 0..5usize.pow(ps.len() as u32) {
        let (mut r, mut c) = (q(1, 1), code);
        for i in (0..ps.len()).rev() {
            let e = (c % 5) as i32 - 2; c /= 5;
            r = if e >= 0 { mul(r, q(ps[i].pow(e as u32), 1)) } else { mul(r, q(1, ps[i].pow((-e) as u32))) };
        }
        if gens(a, ps).iter().all(|&x| member(b, mul(r, x))) && gens(b, ps).iter().all(|&x| member(a, div(x, r))) {
            if best.map_or(true, |bb| (r.n + r.d, r.n) < (bb.n + bb.d, bb.n)) { best = Some(r) }
        }
    }
    best
}
fn rank_elim(rows: &Vec<Vec<Q>>) -> usize {
    let (mut m, mut r) = (rows.clone(), 0);    // Gaussian elimination over Q
    for c in 0..m[0].len() {
        let piv = match (r..m.len()).find(|&i| m[i][c].n != 0) { Some(i) => i, None => continue };
        m.swap(r, piv);
        for i in 0..m.len() {
            if i != r && m[i][c].n != 0 {
                let f = div(m[i][c], m[r][c]);
                m[i] = (0..m[i].len()).map(|j| add(m[i][j], mul(q(-1, 1), mul(f, m[r][j])))).collect();
            }
        }
        r += 1;
    }
    r
}
fn det(m: &Vec<Vec<Q>>) -> Q {
    if m.len() == 1 { return m[0][0] } let mut s = q(0, 1);
    for j in 0..m.len() {
        let minor: Vec<Vec<Q>> = m[1..].iter().map(|row| [&row[..j], &row[j + 1..]].concat()).collect();
        let t = mul(m[0][j], det(&minor));
        s = add(s, if j % 2 == 0 { t } else { mul(q(-1, 1), t) });
    }
    s
}
fn combos(n: usize, k: usize) -> Vec<Vec<usize>> {
    if k == 0 { return vec![vec![]] }
    let mut out = vec![]; for last in (k - 1)..n { for mut c in combos(last, k - 1) { c.push(last); out.push(c) } } out.sort(); out
}
fn rank_minors(rows: &Vec<Vec<Q>>) -> usize {
    for k in (1..=rows.len().min(rows[0].len())).rev() {
        for ri in combos(rows.len(), k) { for ci in combos(rows[0].len(), k) {
            let sub: Vec<Vec<Q>> = ri.iter().map(|&i| ci.iter().map(|&j| rows[i][j]).collect()).collect();
            if det(&sub).n != 0 { return k }
        } }
    }
    0
}
fn yn(b: bool) -> &'static str { if b { "yes" } else { "no" } }
fn main() {
    println!("height of 1 at primes 2 3 5 7 11 13 (inf: divisible by every power)");
    for g in 0..6 {
        let row: Vec<String> = PRIMES[..6].iter().map(|&p| format!("{:>3}", show(cap(g, p).min(TOP)))).collect();
        println!("  {:7} {}", NAMES[g], row.join(" "));
    }
    let samples = [(0, q(12, 1)), (1, q(5, 2)), (2, q(3, 4)), (3, q(2, 9)), (5, q(10, 7))];
    let mut agree = true;
    for &(g, x) in &samples {
        let hb: Vec<i64> = PRIMES[..4].iter().map(|&p| height_brute(g, x, p)).collect();
        let hf: Vec<i64> = PRIMES[..4].iter().map(|&p| height_formula(g, x, p)).collect();
        agree &= hb.iter().zip(&hf).all(|(&b, &f)| b == f || (f == INF && b == TOP));
        let hs: Vec<String> = hb.iter().map(|&h| show(h)).collect();
        println!("heights of {} in {} at 2 3 5 7: {}", fs(x), NAMES[g], hs.join(" "));
    }
    println!("brute division agrees with cap + v_p(x) on every sample: {}", yn(agree));
    println!("pairs: Baer's type test | brute multiplier search on primes 2, 3, 5, 7");
    let mut clash: Vec<(usize, usize)> = vec![];
    for a in 0..6 { for b in a + 1..6 {
        let (t, r) = (same_type(a, b), search(a, b, &PRIMES[..4]));
        if t != r.is_some() { clash.push((a, b)) }
        println!("  {} ~ {}: type {} | multiplier {}", NAMES[a], NAMES[b], if t { "same" } else { "different" },
                 r.map_or("none".to_string(), fs));
    } }
    let cs: Vec<String> = clash.iter().map(|&(a, b)| format!("('{}', '{}')", NAMES[a], NAMES[b])).collect();
    println!("pairs where the two roads disagree: [{}]", cs.join(", "));
    let prim: Vec<i128> = (0..16).map(|m| PRIMES[..m].iter().try_fold(1i128, |a, &p| a.checked_mul(p)).unwrap()).collect();
    let (fake13, r47) = (search(0, 5, &PRIMES[..6]), q(1, prim[15]));   // a search to 13; the candidate to 47, tested
    let ok47 = gens(0, &PRIMES).iter().all(|&x| member(5, mul(r47, x))) && gens(5, &PRIMES).iter().all(|&x| member(0, div(x, r47)));
    println!("multiplier faking S ~ Z: search on primes up to 13 finds {}; {} passes on primes up to 47: {}", fake13.map_or("none".to_string(), fs), fs(r47), yn(ok47));
    let qq = |rows: Vec<Vec<(i128, i128)>>| -> Vec<Vec<Q>> { rows.iter().map(|r| r.iter().map(|&(n, d)| q(n, d)).collect()).collect() };
    let ex = [("1, 1/2, 1/4, 1/8 in Z[1/2]", qq(vec![vec![(1, 1)], vec![(1, 2)], vec![(1, 4)], vec![(1, 8)]])),
              ("1, sqrt2, 3+2sqrt2 in Z[sqrt2]", qq(vec![vec![(1, 1), (0, 1)], vec![(0, 1), (1, 1)], vec![(3, 1), (2, 1)]])),
              ("(1,2,3), (4,5,6), (7,8,9) in Z^3", qq((0..3).map(|i| (1..4).map(|j| (3 * i + j, 1)).collect()).collect()))];
    let ranks: Vec<(usize, usize)> = ex.iter().map(|(_, m)| (rank_elim(m), rank_minors(m))).collect();
    for ((name, _), (re, rm)) in ex.iter().zip(&ranks) { println!("rank of {}: elimination {}, minors {}", name, re, rm) }
    let qs = &PRIMES[..10];
    let y: Vec<i128> = qs.iter().map(|&p| if 6 % p == 0 { 0 } else { (0..p).find(|t| 6 * t % p == 1).unwrap() }).collect();
    let gap: Vec<i128> = qs.iter().zip(&y).filter(|(&p, &t)| (6 * t - 1) % p != 0).map(|(&p, _)| p).collect();
    println!("y with 6y = (1,1,1,...) off a finite set, primes 2..29: {:?}", y);
    println!("6y - (1,1,1,...) is nonzero only at primes {:?}", gap);
    println!("order of (1,...,1) on the first m primes, m = 1..10: {:?}", &prim[1..11]);
    println!("q times every element of Z/q is 0, q up to 29: {}", yn(qs.iter().all(|&p| (0..p).all(|t| p * t % p == 0))));
    let mut x: Vec<i128> = vec![]; let mut f = 1; for n in 1..13 { f *= n; x.push(f) }          // the sequence n!
    let cut = (0..12).find(|&n| x[n..].iter().all(|t| t % 2 == 0)).unwrap();
    let s: Vec<i128> = (0..12).map(|n| if n < cut { x[n] } else { 0 }).collect();
    let half: Vec<i128> = x.iter().zip(&s).map(|(a, b)| (a - b) / 2).collect();
    let vx: Vec<i64> = x.iter().map(|&t| v(2, t)).collect();
    let vh: Vec<String> = half.iter().map(|&t| if t == 0 { "'inf'".into() } else { v(2, t).to_string() }).collect();
    println!("x = n!: {:?}", x);
    println!("2-exponents of x: {:?}; finite part s = {:?}", vx, &s[..cut]);
    println!("(x - s)/2 = {:?}; its 2-exponents [{}]", half, vh.join(", "));
    let mut pats: Vec<Vec<i128>> = (0..1024u32).map(|b| (1..11).map(|n| (((b >> (10 - n)) & 1) as i128) << n).collect()).collect();
    pats.sort(); pats.dedup();
    let in_b2 = pats.iter().filter(|seq| seq.iter().zip(1..11).all(|(&t, n)| t % 2 == 0 && (t == 0 || v(2, t / 2) >= n - 1))).count();
    println!("sequences e_n 2^n, n = 1..10: {} distinct, {} of them in 2H", pats.len(), in_b2);
    let odd: Vec<usize> = (0..24).filter(|&n| (1 - if n < 12 { 1 } else { 0 }) % 2 != 0).map(|n| n + 1).collect();
    println!("mistake, all of Z^N: (1,1,1,...) minus its first 12 places is odd at places {}..{}", odd[0], odd[odd.len() - 1]);

    assert!(agree);
    assert!(clash == vec![(0, 5), (1, 5)]);
    assert!(same_type(0, 1) && search(0, 1, &PRIMES[..4]) == Some(q(1, 2)));
    assert!(fake13 == Some(q(1, prim[6])) && ok47);
    assert!(ranks == vec![(1, 1), (2, 2), (2, 2)]);
    assert!(gap == vec![2, 3] && qs.iter().zip(&y).all(|(&p, &t)| p <= 3 || 6 * t % p == 1));
    assert!(x.iter().zip(&s).all(|(a, b)| (a - b) % 2 == 0) && half[1..].windows(2).all(|w| v(2, w[0]) <= v(2, w[1])));
    assert!(in_b2 == pats.len() && pats.len() == 1024);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
height of 1 at primes 2 3 5 7 11 13 (inf: divisible by every power)
  Z         0   0   0   0   0   0
  (1/2)Z    1   0   0   0   0   0
  Z[1/2]  inf   0   0   0   0   0
  Z[1/3]    0 inf   0   0   0   0
  Z[1/6]  inf inf   0   0   0   0
  S         1   1   1   1   1   1
heights of 12 in Z at 2 3 5 7: 2 1 0 0
heights of 5/2 in (1/2)Z at 2 3 5 7: 0 0 1 0
heights of 3/4 in Z[1/2] at 2 3 5 7: inf 1 0 0
heights of 2/9 in Z[1/3] at 2 3 5 7: 1 inf 0 0
heights of 10/7 in S at 2 3 5 7: 2 1 2 0
brute division agrees with cap + v_p(x) on every sample: yes
pairs: Baer's type test | brute multiplier search on primes 2, 3, 5, 7
  Z ~ (1/2)Z: type same | multiplier 1/2
  Z ~ Z[1/2]: type different | multiplier none
  Z ~ Z[1/3]: type different | multiplier none
  Z ~ Z[1/6]: type different | multiplier none
  Z ~ S: type different | multiplier 1/210
  (1/2)Z ~ Z[1/2]: type different | multiplier none
  (1/2)Z ~ Z[1/3]: type different | multiplier none
  (1/2)Z ~ Z[1/6]: type different | multiplier none
  (1/2)Z ~ S: type different | multiplier 1/105
  Z[1/2] ~ Z[1/3]: type different | multiplier none
  Z[1/2] ~ Z[1/6]: type different | multiplier none
  Z[1/2] ~ S: type different | multiplier none
  Z[1/3] ~ Z[1/6]: type different | multiplier none
  Z[1/3] ~ S: type different | multiplier none
  Z[1/6] ~ S: type different | multiplier none
pairs where the two roads disagree: [('Z', 'S'), ('(1/2)Z', 'S')]
multiplier faking S ~ Z: search on primes up to 13 finds 1/30030; 1/614889782588491410 passes on primes up to 47: yes
rank of 1, 1/2, 1/4, 1/8 in Z[1/2]: elimination 1, minors 1
rank of 1, sqrt2, 3+2sqrt2 in Z[sqrt2]: elimination 2, minors 2
rank of (1,2,3), (4,5,6), (7,8,9) in Z^3: elimination 2, minors 2
y with 6y = (1,1,1,...) off a finite set, primes 2..29: [0, 0, 1, 6, 2, 11, 3, 16, 4, 5]
6y - (1,1,1,...) is nonzero only at primes [2, 3]
order of (1,...,1) on the first m primes, m = 1..10: [2, 6, 30, 210, 2310, 30030, 510510, 9699690, 223092870, 6469693230]
q times every element of Z/q is 0, q up to 29: yes
x = n!: [1, 2, 6, 24, 120, 720, 5040, 40320, 362880, 3628800, 39916800, 479001600]
2-exponents of x: [0, 1, 1, 3, 3, 4, 4, 7, 7, 8, 8, 10]; finite part s = [1]
(x - s)/2 = [0, 1, 3, 12, 60, 360, 2520, 20160, 181440, 1814400, 19958400, 239500800]; its 2-exponents ['inf', 0, 0, 2, 2, 3, 3, 6, 6, 7, 7, 9]
sequences e_n 2^n, n = 1..10: 1024 distinct, 1024 of them in 2H
mistake, all of Z^N: (1,1,1,...) minus its first 12 places is odd at places 13..24
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three claims in full: the rank formula and Baer's theorem for every torsion-free abelian group, and Baer-Specker.

- Take any torsion-free abelian group $`A`$. Then $`r(A) = \dim_{\mathbb{Q}} (A \otimes \mathbb{Q})`$.
- Take torsion-free abelian groups $`A`$ and $`B`$ of rank one. Then $`A \cong B`$ exactly when $`t(A) = t(B)`$.
- Heights and characteristics are as on the card, with $`h_p(x) = \infty`$ when every power of $`p`$ divides $`x`$.
- The group $`\mathbb{Z}^{\mathbb{N}}`$ of all integer sequences is not free abelian: it has no basis.
- The worked numbers are checked too: the heights of 12 in $`\mathbb{Z}`$, and the relation giving rank 2.
- So are the solutions of $`6y = 1`$ at the primes 5 to 29, the order 210 and the halved factorials.

Step 5's non-splitting of $`P`$, the type tests and the multiplier search are left to the Python and Rust checks.

```lean
-- Torsion-free abelian groups: a torsion-free group's rank is the dimension of its tensor product with Q, a torsion-free group of rank one is fixed up to isomorphism by its type, and the group of all integer sequences is not free abelian.
import Mathlib.Algebra.Group.Monoid
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.Data.ENat.Lattice
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Tactic

open scoped TensorProduct

namespace TorsionFreeBaerSpecker

/-- The `p`-height of a member `x` of an abelian group `A`: the largest `k` with `x = p^k • y`
for some `y` in `A`, or `⊤` when every power of `p` divides `x`. -/
noncomputable def pHeight {A : Type*} [AddCommGroup A] (p : ℕ) (x : A) : ℕ∞ :=
  ⨆ (k : ℕ) (_ : ∃ y : A, x = (p ^ k) • y), (k : ℕ∞)

/-- The characteristic of `x`: its list of heights, one for each prime `p`. -/
noncomputable def characteristic {A : Type*} [AddCommGroup A] (x : A) : ℕ → ℕ∞ :=
  fun p => pHeight p x

/-- Two characteristics are equivalent when they differ at only finitely many primes, and only
between finite values there (an infinite height must match an infinite height). -/
def CharEquiv (χ ψ : ℕ → ℕ∞) : Prop :=
  {p : ℕ | p.Prime ∧ χ p ≠ ψ p}.Finite ∧ ∀ p : ℕ, p.Prime → (χ p = ⊤ ↔ ψ p = ⊤)

/-- Two groups have the same type: some nonzero member of `A` and some nonzero member of `B`
have equivalent characteristics. -/
def SameType (A B : Type*) [AddCommGroup A] [AddCommGroup B] : Prop :=
  ∃ x : A, x ≠ 0 ∧ ∃ y : B, y ≠ 0 ∧ CharEquiv (characteristic x) (characteristic y)

/-! Helper lemmas for the proofs below. -/

lemma tf_smul_eq_zero {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {n : ℤ} {a : A}
    (hn : n ≠ 0) (h : n • a = 0) : a = 0 :=
  (IsAddTorsionFree.zsmul_eq_zero_iff_right hn).1 h

lemma tf_cancel {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {n : ℤ} {a b : A}
    (hn : n ≠ 0) (h : n • a = n • b) : a = b := by
  have : n • (a - b) = 0 := by rw [smul_sub, h, sub_self]
  exact sub_eq_zero.1 (tf_smul_eq_zero hn this)

lemma dz_coprime_cancel {A : Type*} [AddCommGroup A] {c d : ℤ} (hcd : IsCoprime c d) {z : A}
    (h : ∃ w, c • z = d • w) : ∃ w, z = d • w := by
  obtain ⟨u, v, huv⟩ := hcd
  obtain ⟨w, hw⟩ := h
  refine ⟨u • w + v • z, ?_⟩
  calc z = (u * c + v * d) • z := by rw [huv, one_smul]
    _ = u • (c • z) + d • (v • z) := by rw [add_smul, mul_smul, mul_comm v d, mul_smul]
    _ = d • (u • w + v • z) := by rw [hw, smul_add, smul_comm u d w]

lemma dz_mul {A : Type*} [AddCommGroup A] {a b : ℤ} (hab : IsCoprime a b) {z : A}
    (ha : ∃ w, z = a • w) (hb : ∃ w, z = b • w) : ∃ w, z = (a * b) • w := by
  obtain ⟨u, v, huv⟩ := hab
  obtain ⟨w1, hw1⟩ := ha
  obtain ⟨w2, hw2⟩ := hb
  refine ⟨u • w2 + v • w1, ?_⟩
  calc z = (u * a + v * b) • z := by rw [huv, one_smul]
    _ = u • (a • z) + v • (b • z) := by rw [add_smul, mul_smul, mul_smul]
    _ = u • (a • (b • w2)) + v • (b • (a • w1)) := by
        conv_lhs => rw [show a • z = a • (b • w2) by rw [← hw2],
          show b • z = b • (a • w1) by rw [← hw1]]
    _ = (a * b) • (u • w2 + v • w1) := by
        simp only [smul_add, smul_smul]
        congr 1 <;> congr 1 <;> ring

lemma dz_neg_iff {A : Type*} [AddCommGroup A] (d : ℤ) (z : A) :
    (∃ w, z = (-d) • w) ↔ ∃ w, z = d • w := by
  constructor
  · rintro ⟨w, hw⟩; exact ⟨-w, by rw [hw, neg_smul, smul_neg]⟩
  · rintro ⟨w, hw⟩; exact ⟨-w, by rw [hw, neg_smul, smul_neg, neg_neg]⟩

lemma le_pHeight_iff {A : Type*} [AddCommGroup A] (p : ℕ) (x : A) (k : ℕ) :
    (k : ℕ∞) ≤ pHeight p x ↔ ∃ y : A, x = (p ^ k) • y := by
  constructor
  · intro h
    by_contra hk
    have hlt : ∀ j, (∃ y : A, x = (p ^ j) • y) → j < k := by
      rintro j ⟨y, hy⟩
      by_contra hjk
      push Not at hjk
      exact hk ⟨p ^ (j - k) • y, by rw [hy, smul_smul, ← pow_add, Nat.add_sub_cancel' hjk]⟩
    have hk0 : k ≠ 0 := by
      rintro rfl
      exact hk ⟨x, by simp⟩
    have hle : pHeight p x ≤ ((k - 1 : ℕ) : ℕ∞) := by
      unfold pHeight
      refine iSup₂_le fun j hj => ?_
      have := hlt j hj
      exact_mod_cast (by omega : j ≤ k - 1)
    have := h.trans hle
    norm_cast at this
    omega
  · intro h
    unfold pHeight
    exact le_iSup₂_of_le (f := fun (j : ℕ) (_ : ∃ y : A, x = (p ^ j) • y) => (j : ℕ∞)) k h le_rfl

lemma dz_iff_le_pHeight {A : Type*} [AddCommGroup A] (p : ℕ) (x : A) (k : ℕ) :
    (∃ w : A, x = ((p : ℤ) ^ k) • w) ↔ (k : ℕ∞) ≤ pHeight p x := by
  rw [le_pHeight_iff]
  simp only [← Nat.cast_pow, natCast_zsmul]

lemma pHeight_addEquiv {A B : Type*} [AddCommGroup A] [AddCommGroup B] (e : A ≃+ B) (p : ℕ)
    (x : A) : pHeight p (e x) = pHeight p x := by
  have h : ∀ k : ℕ, (∃ y : B, e x = (p ^ k) • y) ↔ (∃ y : A, x = (p ^ k) • y) := by
    intro k
    constructor
    · rintro ⟨y, hy⟩
      exact ⟨e.symm y, e.injective (by rw [map_nsmul, AddEquiv.apply_symm_apply, hy])⟩
    · rintro ⟨y, hy⟩
      exact ⟨e y, by rw [hy, map_nsmul]⟩
  unfold pHeight
  simp_rw [h]

/-- In a torsion-free group, dividing `p ^ e • x` by `p ^ k`. -/
lemma dz_pow_smul_iff {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {p : ℤ} (hp : p ≠ 0)
    (k e : ℕ) (x : A) :
    (∃ w, p ^ e • x = (p ^ k) • w) ↔ k ≤ e ∨ ∃ w, x = (p ^ (k - e)) • w := by
  constructor
  · rintro ⟨w, hw⟩
    by_cases hke : k ≤ e
    · exact Or.inl hke
    · right
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_ge hke)
      refine ⟨w, ?_⟩
      rw [Nat.add_sub_cancel_left]
      apply tf_cancel (pow_ne_zero e hp)
      rw [hw, pow_add, mul_smul]
  · rintro (h | ⟨w, hw⟩)
    · exact ⟨p ^ (e - k) • x, by rw [smul_smul, ← pow_add, Nat.add_sub_cancel' h]⟩
    · by_cases hke : k ≤ e
      · exact ⟨p ^ (e - k) • x, by rw [smul_smul, ← pow_add, Nat.add_sub_cancel' hke]⟩
      · exact ⟨w, by rw [hw, smul_smul, ← pow_add, show e + (k - e) = k by omega]⟩

/-- Multiplying by a number prime to `p` does not change divisibility by powers of `p`. -/
lemma dz_coprime_smul_iff {A : Type*} [AddCommGroup A] {p c : ℕ} (hpc : Nat.Coprime p c)
    (k : ℕ) (x : A) :
    (∃ w, (c : ℤ) • x = ((p : ℤ) ^ k) • w) ↔ ∃ w, x = ((p : ℤ) ^ k) • w := by
  have hcop : IsCoprime (c : ℤ) ((p : ℤ) ^ k) := by
    rw [← Nat.cast_pow, Nat.isCoprime_iff_coprime]
    exact (Nat.Coprime.pow_left k hpc).symm
  constructor
  · exact dz_coprime_cancel hcop
  · rintro ⟨w, hw⟩
    exact ⟨(c : ℤ) • w, by rw [hw, smul_comm]⟩

lemma dz_prime_finite {A : Type*} [AddCommGroup A] [IsAddTorsionFree A] {p : ℕ} (hp : p.Prime)
    {x : A} {a : ℕ} (ha : pHeight p x = a) {e c : ℕ} (hpc : Nat.Coprime p c) (k : ℕ) :
    (∃ w, (((p ^ e * c : ℕ)) : ℤ) • x = ((p : ℤ) ^ k) • w) ↔ k ≤ e + a := by
  have hcast : (((p ^ e * c : ℕ)) : ℤ) • x = (c : ℤ) • (((p : ℤ) ^ e) • x) := by
    push_cast
    rw [smul_smul, mul_comm]
  rw [hcast, dz_coprime_smul_iff hpc, dz_pow_smul_iff (by exact_mod_cast hp.ne_zero),
    dz_iff_le_pHeight, ha, Nat.cast_le]
  omega

lemma coprime_prod_of_notMem {S : Finset ℕ} (hS : ∀ q ∈ S, q.Prime) {p : ℕ} (hp : p.Prime)
    (hpS : p ∉ S) (f : ℕ → ℕ) : Nat.Coprime p (∏ q ∈ S, q ^ f q) := by
  refine Nat.Coprime.prod_right fun q hq => Nat.Coprime.pow_right _ ?_
  exact (Nat.coprime_primes hp (hS q hq)).2 (fun h => hpS (h ▸ hq))

/-- From equivalent characteristics, scale both members so that their divisibility by every
prime power agrees. -/
lemma exists_scale {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    [IsAddTorsionFree B] {x : A} {y : B} (h : CharEquiv (characteristic x) (characteristic y)) :
    ∃ u v : ℕ, u ≠ 0 ∧ v ≠ 0 ∧ ∀ p k : ℕ, p.Prime →
      ((∃ w, (u : ℤ) • x = ((p : ℤ) ^ k) • w) ↔ (∃ w, (v : ℤ) • y = ((p : ℤ) ^ k) • w)) := by
  obtain ⟨hfin, htop⟩ := h
  set S := hfin.toFinset with hSdef
  have hmem : ∀ q, q ∈ S ↔ q.Prime ∧ pHeight q x ≠ pHeight q y := by
    intro q
    rw [hSdef, Set.Finite.mem_toFinset]
    rfl
  have hSp : ∀ q ∈ S, q.Prime := fun q hq => ((hmem q).1 hq).1
  refine ⟨∏ q ∈ S, q ^ (pHeight q y).toNat, ∏ q ∈ S, q ^ (pHeight q x).toNat, ?_, ?_, ?_⟩
  · exact Finset.prod_ne_zero_iff.2 fun q hq => pow_ne_zero _ (hSp q hq).ne_zero
  · exact Finset.prod_ne_zero_iff.2 fun q hq => pow_ne_zero _ (hSp q hq).ne_zero
  intro p k hp
  by_cases hpS : p ∈ S
  · have hne : pHeight p x ≠ pHeight p y := ((hmem p).1 hpS).2
    have hxt : pHeight p x ≠ ⊤ := by
      intro hx
      exact hne (hx.trans ((htop p hp).1 hx).symm)
    have hyt : pHeight p y ≠ ⊤ := by
      intro hy
      exact hne (((htop p hp).2 hy).trans hy.symm)
    have hcop : ∀ f : ℕ → ℕ, Nat.Coprime p (∏ q ∈ S.erase p, q ^ f q) := fun f =>
      coprime_prod_of_notMem (fun q hq => hSp q (Finset.mem_of_mem_erase hq)) hp
        (Finset.notMem_erase p S) f
    rw [← Finset.mul_prod_erase S (fun q => q ^ (pHeight q y).toNat) hpS,
      ← Finset.mul_prod_erase S (fun q => q ^ (pHeight q x).toNat) hpS,
      dz_prime_finite hp (ENat.natCast_toNat hxt).symm (hcop _),
      dz_prime_finite hp (ENat.natCast_toNat hyt).symm (hcop _)]
    omega
  · have heq : pHeight p x = pHeight p y := by
      by_contra hne
      exact hpS ((hmem p).2 ⟨hp, hne⟩)
    rw [dz_coprime_smul_iff (coprime_prod_of_notMem hSp hp hpS _),
      dz_coprime_smul_iff (coprime_prod_of_notMem hSp hp hpS _),
      dz_iff_le_pHeight, dz_iff_le_pHeight, heq]

/-- Agreement on prime powers gives agreement on all divisors. -/
lemma dz_all_of_primePow {A B : Type*} [AddCommGroup A] [AddCommGroup B] {x : A} {y : B}
    (hx : x ≠ 0) (hy : y ≠ 0)
    (h : ∀ p k : ℕ, p.Prime → ((∃ w, x = ((p : ℤ) ^ k) • w) ↔ (∃ w, y = ((p : ℤ) ^ k) • w))) :
    ∀ d : ℤ, (∃ w, x = d • w) ↔ (∃ w, y = d • w) := by
  have hnat : ∀ n : ℕ, (∃ w, x = (n : ℤ) • w) ↔ (∃ w, y = (n : ℤ) • w) := by
    intro n
    induction n using Nat.recOnPrimeCoprime with
    | zero =>
      constructor
      · rintro ⟨w, hw⟩; simp at hw; exact absurd hw hx
      · rintro ⟨w, hw⟩; simp at hw; exact absurd hw hy
    | prime_pow p k hp =>
      push_cast
      exact h p k hp
    | coprime a b _ _ hab iha ihb =>
      have hc : IsCoprime (a : ℤ) (b : ℤ) := Nat.isCoprime_iff_coprime.2 hab
      push_cast
      constructor
      · rintro ⟨w, hw⟩
        exact dz_mul hc (iha.1 ⟨(b : ℤ) • w, by rw [hw, mul_smul]⟩)
          (ihb.1 ⟨(a : ℤ) • w, by rw [hw, mul_comm, mul_smul]⟩)
      · rintro ⟨w, hw⟩
        exact dz_mul hc (iha.2 ⟨(b : ℤ) • w, by rw [hw, mul_smul]⟩)
          (ihb.2 ⟨(a : ℤ) • w, by rw [hw, mul_comm, mul_smul]⟩)
  intro d
  rcases Int.natAbs_eq d with hd | hd
  · rw [hd]; exact hnat _
  · rw [hd, dz_neg_iff, dz_neg_iff]; exact hnat _

/-- In a rank-one torsion-free group, every member is a rational multiple of a nonzero one. -/
lemma rank_one_dep {A : Type*} [AddCommGroup A] [IsAddTorsionFree A]
    (hA : Module.rank ℤ A = 1) {x : A} (hx : x ≠ 0) (a : A) :
    ∃ n m : ℤ, n ≠ 0 ∧ n • a = m • x := by
  by_contra hcon
  push Not at hcon
  have li : LinearIndependent ℤ ![x, a] := by
    refine LinearIndependent.pair_iff.2 fun s t hst => ?_
    have ht : t = 0 := by
      by_contra ht
      apply hcon t (-s) ht
      rw [neg_smul, eq_neg_iff_add_eq_zero, add_comm, hst]
    subst ht
    simp only [zero_smul, add_zero] at hst
    refine ⟨?_, rfl⟩
    by_contra hs
    exact hx (tf_smul_eq_zero hs hst)
  have := li.cardinal_lift_le_rank
  rw [hA] at this
  simp at this

/-- The relation "`a` and `b` are the same rational multiple of `x` and `y`". -/
def RelMul {A B : Type*} [AddCommGroup A] [AddCommGroup B] (x : A) (y : B) (a : A) (b : B) :
    Prop :=
  ∃ n : ℤ, n ≠ 0 ∧ ∃ m : ℤ, n • a = m • x ∧ n • b = m • y

lemma relMul_symm {A B : Type*} [AddCommGroup A] [AddCommGroup B] {x : A} {y : B} {a : A}
    {b : B} (h : RelMul x y a b) : RelMul y x b a := by
  obtain ⟨n, hn, m, h1, h2⟩ := h
  exact ⟨n, hn, m, h2, h1⟩

lemma relMul_unique {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    [IsAddTorsionFree B] {x : A} {y : B} (hx : x ≠ 0) {a : A} {b b' : B}
    (h : RelMul x y a b) (h' : RelMul x y a b') : b = b' := by
  obtain ⟨n, hn, m, h1, h2⟩ := h
  obtain ⟨n', hn', m', h1', h2'⟩ := h'
  have key : n' * m = n * m' := by
    have : (n' * m - n * m') • x = 0 := by
      rw [sub_smul, mul_smul, mul_smul, ← h1, ← h1', smul_comm]
      exact sub_self _
    by_contra hne
    exact hx (tf_smul_eq_zero (sub_ne_zero.2 hne) this)
  apply tf_cancel (mul_ne_zero hn hn')
  calc (n * n') • b = n' • (n • b) := by rw [smul_smul, mul_comm]
    _ = (n' * m) • y := by rw [h2, smul_smul]
    _ = (n * m') • y := by rw [key]
    _ = n • (n' • b') := by rw [h2', smul_smul]
    _ = (n * n') • b' := by rw [smul_smul]

lemma relMul_add {A B : Type*} [AddCommGroup A] [AddCommGroup B] {x : A} {y : B} {a a' : A}
    {b b' : B} (h : RelMul x y a b) (h' : RelMul x y a' b') : RelMul x y (a + a') (b + b') := by
  obtain ⟨n, hn, m, h1, h2⟩ := h
  obtain ⟨n', hn', m', h1', h2'⟩ := h'
  refine ⟨n * n', mul_ne_zero hn hn', n' * m + n * m', ?_, ?_⟩
  · calc (n * n') • (a + a') = n' • (n • a) + n • (n' • a') := by
          rw [smul_add, smul_smul, smul_smul, mul_comm n' n]
      _ = (n' * m + n * m') • x := by rw [h1, h1', add_smul, smul_smul, smul_smul]
  · calc (n * n') • (b + b') = n' • (n • b) + n • (n' • b') := by
          rw [smul_add, smul_smul, smul_smul, mul_comm n' n]
      _ = (n' * m + n * m') • y := by rw [h2, h2', add_smul, smul_smul, smul_smul]

lemma relMul_total {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    (hA : Module.rank ℤ A = 1) {x : A} {y : B} (hx : x ≠ 0)
    (hdiv : ∀ d : ℤ, (∃ w, x = d • w) → (∃ w, y = d • w)) (a : A) : ∃ b, RelMul x y a b := by
  obtain ⟨n, m, hn, h⟩ := rank_one_dep hA hx a
  have hg : 0 < Int.gcd n m := Int.gcd_pos_of_ne_zero_left m hn
  set g := Int.gcd n m with hgdef
  have hn' : n = (g : ℤ) * (n / g) := (Int.mul_ediv_cancel' (Int.gcd_dvd_left n m)).symm
  have hm' : m = (g : ℤ) * (m / g) := (Int.mul_ediv_cancel' (Int.gcd_dvd_right n m)).symm
  set n₀ := n / (g : ℤ)
  set m₀ := m / (g : ℤ)
  have hcop : IsCoprime n₀ m₀ := Int.isCoprime_iff_gcd_eq_one.2 (Int.gcd_div_gcd_div_gcd hg)
  have hg0 : (g : ℤ) ≠ 0 := by exact_mod_cast hg.ne'
  have h₀ : n₀ • a = m₀ • x := by
    apply tf_cancel hg0
    rw [smul_smul, smul_smul, ← hn', ← hm', h]
  have hn₀ : n₀ ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at hn'
    exact hn hn'
  obtain ⟨w, hw⟩ := hdiv n₀ (dz_coprime_cancel hcop.symm ⟨a, h₀.symm⟩)
  exact ⟨m₀ • w, n₀, hn₀, m₀, h₀, by rw [hw, smul_comm]⟩

lemma iso_of_dz {A B : Type*} [AddCommGroup A] [AddCommGroup B] [IsAddTorsionFree A]
    [IsAddTorsionFree B] (hA : Module.rank ℤ A = 1) (hB : Module.rank ℤ B = 1) {x : A} {y : B}
    (hx : x ≠ 0) (hy : y ≠ 0) (hdiv : ∀ d : ℤ, (∃ w, x = d • w) ↔ (∃ w, y = d • w)) :
    Nonempty (A ≃+ B) := by
  choose f hf using relMul_total hA (y := y) hx (fun d => (hdiv d).1)
  choose g hg using relMul_total hB (y := x) hy (fun d => (hdiv d).2)
  exact ⟨{
    toFun := f
    invFun := g
    left_inv := fun a => relMul_unique hy (hg (f a)) (relMul_symm (hf a))
    right_inv := fun b => relMul_unique hx (hf (g b)) (relMul_symm (hg b))
    map_add' := fun a a' => relMul_unique hx (hf (a + a')) (relMul_add (hf a) (hf a')) }⟩

lemma int_eq_zero_of_forall_pow_dvd {q : ℕ} (hq : 2 ≤ q) {a : ℤ}
    (h : ∀ N : ℕ, (q : ℤ) ^ N ∣ a) : a = 0 := by
  by_contra ha
  have h1 := Int.natAbs_dvd_natAbs.2 (h a.natAbs)
  rw [Int.natAbs_pow, Int.natAbs_natCast] at h1
  have h2 := Nat.le_of_dvd (Int.natAbs_pos.2 ha) h1
  have h3 := Nat.lt_pow_self (n := a.natAbs) (by omega : 1 < q)
  omega

/-- A homomorphism from the integer sequences to `ℤ` that kills every unit sequence also kills
every sequence whose `n`-th entry is divisible by `q ^ n`. -/
lemma specker_aux (φ : (ℕ → ℤ) →ₗ[ℤ] ℤ) (hφ : ∀ n, φ (Pi.single n 1) = 0) {q : ℕ} (hq : 2 ≤ q)
    (y : ℕ → ℤ) (hy : ∀ n, (q : ℤ) ^ n ∣ y n) : φ y = 0 := by
  have htr : ∀ N : ℕ, φ y = φ (fun m => if m < N then 0 else y m) := by
    intro N
    induction N with
    | zero => simp
    | succ N ih =>
      rw [ih]
      have hsplit : (fun m => if m < N then 0 else y m) =
          (fun m => if m < N + 1 then 0 else y m) + y N • Pi.single N 1 := by
        funext m
        simp only [Pi.add_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul]
        by_cases h1 : m < N
        · simp [h1, show m < N + 1 by omega, show m ≠ N by omega]
        · by_cases h2 : m = N
          · subst h2; simp
          · simp [h1, h2, show ¬ m < N + 1 by omega]
      rw [hsplit, map_add, map_smul, hφ, smul_zero, add_zero]
  apply int_eq_zero_of_forall_pow_dvd hq
  intro N
  rw [htr N]
  have hfac : (fun m => if m < N then 0 else y m) =
      ((q : ℤ) ^ N) • (fun m => if m < N then 0 else y m / (q : ℤ) ^ N) := by
    funext m
    simp only [Pi.smul_apply, smul_eq_mul]
    by_cases hm : m < N
    · simp [hm]
    · simp only [hm, ↓reduceIte]
      exact (Int.mul_ediv_cancel' (dvd_trans (pow_dvd_pow _ (by omega)) (hy m))).symm
  rw [hfac, map_smul, smul_eq_mul]
  exact dvd_mul_right _ _

/-- Specker's lemma: a homomorphism from the integer sequences to `ℤ` that kills every unit
sequence is zero. -/
lemma specker (φ : (ℕ → ℤ) →ₗ[ℤ] ℤ) (hφ : ∀ n, φ (Pi.single n 1) = 0) (x : ℕ → ℤ) :
    φ x = 0 := by
  have h23 : IsCoprime (2 : ℤ) 3 := Int.isCoprime_iff_gcd_eq_one.2 (by norm_num)
  choose a b hab using fun n : ℕ => (IsCoprime.pow (m := n) (n := n) h23)
  have hx : x = (fun n => x n * a n * 2 ^ n) + (fun n => x n * b n * 3 ^ n) := by
    funext n
    simp only [Pi.add_apply]
    linear_combination (-(x n)) * hab n
  rw [hx, map_add,
    specker_aux φ hφ (q := 2) le_rfl _ (fun n => by push_cast; exact dvd_mul_left _ _),
    specker_aux φ hφ (q := 3) (by norm_num) _ (fun n => by push_cast; exact dvd_mul_left _ _),
    add_zero]


#print axioms tf_smul_eq_zero
#print axioms tf_cancel
#print axioms dz_coprime_cancel
#print axioms dz_mul
#print axioms dz_neg_iff
#print axioms le_pHeight_iff
#print axioms dz_iff_le_pHeight
#print axioms pHeight_addEquiv
#print axioms dz_pow_smul_iff
#print axioms dz_coprime_smul_iff
#print axioms dz_prime_finite
#print axioms coprime_prod_of_notMem
#print axioms exists_scale
#print axioms dz_all_of_primePow
#print axioms rank_one_dep
#print axioms relMul_symm
#print axioms relMul_unique
#print axioms relMul_add
#print axioms relMul_total
#print axioms iso_of_dz
#print axioms int_eq_zero_of_forall_pow_dvd
#print axioms specker_aux
#print axioms specker

/-- Baer's theorem: two torsion-free abelian groups of rank one are isomorphic exactly when
they have the same type, that is, when the heights of their members at each prime agree up to
finitely many finite changes. -/
theorem rank_one_iso_iff_same_type (A B : Type*) [AddCommGroup A] [AddCommGroup B]
    [IsAddTorsionFree A] [IsAddTorsionFree B]
    (hA : Module.rank ℤ A = 1) (hB : Module.rank ℤ B = 1) :
    Nonempty (A ≃+ B) ↔ SameType A B := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨x, hx⟩ : ∃ x : A, x ≠ 0 := by
      by_contra hcon
      push Not at hcon
      have : Subsingleton A := ⟨fun a b => (hcon a).trans (hcon b).symm⟩
      rw [rank_subsingleton'] at hA
      exact zero_ne_one hA
    refine ⟨x, hx, e x, by simpa using hx, ?_⟩
    have hc : characteristic x = characteristic (e x) := by
      funext p
      exact (pHeight_addEquiv e p x).symm
    rw [hc]
    refine ⟨by simp, fun _ _ => Iff.rfl⟩
  · rintro ⟨x, hx, y, hy, hce⟩
    obtain ⟨u, v, hu, hv, huv⟩ := exists_scale hce
    have hux : (u : ℤ) • x ≠ 0 := fun h => hx (tf_smul_eq_zero (by exact_mod_cast hu) h)
    have hvy : (v : ℤ) • y ≠ 0 := fun h => hy (tf_smul_eq_zero (by exact_mod_cast hv) h)
    exact iso_of_dz hA hB hux hvy (dz_all_of_primePow hux hvy huv)

/-- The rank of a torsion-free abelian group (the largest number of members with no
whole-number relation among them) equals the dimension over `ℚ` of `A ⊗ ℚ`. -/
theorem rank_eq_rank_tensor_rat (A : Type*) [AddCommGroup A] [IsAddTorsionFree A] :
    Module.rank ℚ (ℚ ⊗[ℤ] A) = Module.rank ℤ A := by
  exact (TensorProduct.isBaseChange ℤ A ℚ).rank_eq

/-- The Baer-Specker theorem: the group of all integer sequences is not free abelian. -/
theorem integer_sequences_not_free : ¬ Module.Free ℤ (ℕ → ℤ) := by
  intro hfree
  let b := Module.Free.chooseBasis ℤ (ℕ → ℤ)
  have hex : ∃ i, ∀ n : ℕ, i ∉ (b.repr (Pi.single n 1)).support := by
    by_contra hcon
    push Not at hcon
    have hcount : Countable (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ)) := by
      have hsub : (Set.univ : Set (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ))) ⊆
          ⋃ n : ℕ, ((b.repr (Pi.single n 1)).support : Set (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ))) :=
        fun i _ => Set.mem_iUnion.2 (hcon i)
      have hc : (⋃ n : ℕ, ((b.repr (Pi.single n 1)).support : Set (Module.Free.ChooseBasisIndex ℤ (ℕ → ℤ)))).Countable :=
        Set.countable_iUnion fun n => (b.repr (Pi.single n 1)).support.finite_toSet.countable
      exact Set.countable_univ_iff.1 (hc.mono hsub)
    have : Countable (ℕ → ℤ) := b.repr.injective.countable
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → ℤ)
    obtain ⟨n, hn⟩ := hf (fun n => f n n + 1)
    have := congrFun hn n
    simp at this
  obtain ⟨i, hi⟩ := hex
  have h0 := specker (b.coord i) (fun n => by
    rw [Module.Basis.coord_apply]
    exact Finsupp.notMem_support_iff.1 (hi n)) (b i)
  rw [Module.Basis.coord_apply, b.repr_self, Finsupp.single_eq_same] at h0
  exact one_ne_zero h0

/-! Worked numbers from the card. -/

-- 12 = 2² × 3, so in `ℤ` the member 12 has height 2 at 2 and height 1 at 3.
example : (12 : ℤ) = 2 ^ 2 * 3 := by norm_num
example : (2 : ℤ) ^ 2 ∣ 12 ∧ ¬ (2 : ℤ) ^ 3 ∣ 12 := by decide
example : (3 : ℤ) ∣ 12 ∧ ¬ (3 : ℤ) ^ 2 ∣ 12 := by decide

-- Rank 2: (1, 2, 3) − 2 × (4, 5, 6) + (7, 8, 9) = 0.
example : ![(1 : ℤ), 2, 3] - 2 • ![4, 5, 6] + ![7, 8, 9] = 0 := by decide

-- 6y = 1 at the primes 5 and 7: 6 × 1 ≡ 1 mod 5 and 6 × 6 ≡ 1 mod 7.
example : (6 * 1 : ZMod 5) = 1 ∧ (6 * 6 : ZMod 7) = 1 := by decide

-- The solutions y = 1, 6, 2, 11, 3, 16, 4, 5 of 6y = 1 at the primes 5 to 29.
example : (6 * 1 : ZMod 5) = 1 ∧ (6 * 6 : ZMod 7) = 1 ∧ (6 * 2 : ZMod 11) = 1 ∧
    (6 * 11 : ZMod 13) = 1 ∧ (6 * 3 : ZMod 17) = 1 ∧ (6 * 16 : ZMod 19) = 1 ∧
    (6 * 4 : ZMod 23) = 1 ∧ (6 * 5 : ZMod 29) = 1 := by decide

-- The order of (1, 1, 1, 1, 0, …) is 210; cut to the first ten primes, 6,469,693,230.
example : 2 * 3 * 5 * 7 = 210 := by norm_num
example : 2 * 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 = 6469693230 := by norm_num

-- The factorials minus s = (1, 0, 0, …), halved: (0, 1, 3, 12, 60, 360).
example : ((1 - 1) / 2, (2 - 0) / 2, (6 - 0) / 2, (24 - 0) / 2, (120 - 0) / 2, (720 - 0) / 2)
    = (0, 1, 3, 12, 60, 360) := by decide

-- The multiplier found on primes up to 13 is 1/30,030; on primes up to 47 it is
-- 1/614,889,782,588,491,410.
example : 2 * 3 * 5 * 7 * 11 * 13 = 30030 := by norm_num
example : 2 * 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 31 * 37 * 41 * 43 * 47
    = 614889782588491410 := by norm_num

#print axioms rank_one_iso_iff_same_type
#print axioms rank_eq_rank_tensor_rat
#print axioms integer_sequences_not_free

end TorsionFreeBaerSpecker
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'TorsionFreeBaerSpecker.tf_smul_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.tf_cancel' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.dz_coprime_cancel' depends on axioms: [propext]
'TorsionFreeBaerSpecker.dz_mul' depends on axioms: [propext]
'TorsionFreeBaerSpecker.dz_neg_iff' depends on axioms: [propext]
'TorsionFreeBaerSpecker.le_pHeight_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.dz_iff_le_pHeight' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.pHeight_addEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.dz_pow_smul_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.dz_coprime_smul_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.dz_prime_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.coprime_prod_of_notMem' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.exists_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.dz_all_of_primePow' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.rank_one_dep' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.relMul_symm' does not depend on any axioms
'TorsionFreeBaerSpecker.relMul_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.relMul_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.relMul_total' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.iso_of_dz' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.int_eq_zero_of_forall_pow_dvd' depends on axioms: [propext, Quot.sound]
'TorsionFreeBaerSpecker.specker_aux' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.specker' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.rank_one_iso_iff_same_type' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.rank_eq_rank_tensor_rat' depends on axioms: [propext, Classical.choice, Quot.sound]
'TorsionFreeBaerSpecker.integer_sequences_not_free' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - **Guess first: does allowing squares in the denominator fool the search more?** Change `"S": (1, {})` to `"S": (2, {})`. The search now finds fake multipliers for all five pairs with $`S`$, such as 4/11025 for $`\mathbb{Z}[1/2]`$, and the clash assert stops the run: its samples go only four powers deep.
> - **Guess first: with only the primes 2, 3, 5, is $`S`$ still mistaken for $`\mathbb{Z}`$?** In the pair loop, change `PRIMES[:4]` to `PRIMES[:3]`. Yes: the fake multiplier is now 1/30, and 1/15 for $`(1/2)\mathbb{Z}`$; the same two pairs disagree and the run passes.
> - **Guess first: what is the rank if (7, 8, 9) becomes (7, 8, 10)?** Both roads give 3, since the relation is gone, and the rank assert stops the run.

---

## The usual mistake

> [!warning]
> **Taking the integer sequences to be free because each coordinate is a copy of $`\mathbb{Z}`$.** The unit sequences (1, 0, 0, …), (0, 1, 0, …) span only the finitely supported sequences; (1, 1, 1, …) is no finite combination of them. Step 6 shows no other choice of basis works either.
>
> - **Rank as the whole story.** $`\mathbb{Z}[1/2]`$ and $`\mathbb{Z}[1/3]`$ both have rank 1 and are not isomorphic.
> - **Exact characteristics.** $`(1/2)\mathbb{Z}`$ and $`\mathbb{Z}`$ have characteristics (1, 0, 0, …) and (0, 0, 0, …), yet multiplying by 1/2 matches them.
> - **Finitely many primes as proof.** On primes up to 7, $`S`$ passes for $`\mathbb{Z}`$ with the multiplier 1/210; the type says no.
> - **Torsion always splits off.** True for finitely generated groups; false for the product of all $`\mathbb{Z}/p`$.

---

## Where you meet it in real life

- **Binary and decimal fractions.** Exact binary fractions form $`\mathbb{Z}[1/2]`$, and exact decimal ones (prices to the cent, 0.1) form $`\mathbb{Z}[1/10]`$. Their types differ at 5: infinite against 0. So they are different groups, not one group in two notations, and no single rescaling turns every exact decimal fraction (1/5, 1/25, 1/125, …) into an exact binary one.
- **Number fields.** The ring of integers of a number field, under addition, is free of rank equal to the field's degree: $`\mathbb{Z}[\sqrt2]`$ has rank 2, as the check computes. Allowing a prime in denominators, as in $`\mathbb{Z}[1/2]`$, keeps the rank and makes every member's height at that prime infinite.
- **Set theory.** The Whitehead problem was one of the first questions from ordinary algebra shown to be independent of the standard axioms for sets.

> **Say it back**
> A torsion-free abelian group has no member of finite order except 0. Its rank counts independent directions, the dimension after fractions are allowed. A rank-one group sits inside the rationals, its isomorphisms are multipliers, and its type, how often each prime divides up to finitely many finite changes, decides it. In infinite groups torsion can fail to split off, as in the product of all $`\mathbb{Z}/p`$. The group of all integer sequences has no basis, because a large subgroup of it collapses to a countable set modulo 2.

---

## What this builds on

- [Divisible abelian groups](07-divisible-abelian-groups.md): divisible groups, the quotient $`P/T`$ in Step 5, and $`\mathbb{Q}`$ as the home of every rank-one group.
- [Tensor products](../../03-Algebra/11-Duals%2C%20Quotients%20and%20Tensors/03-tensor-products.md): the construction $`A \otimes \mathbb{Q}`$ whose dimension is the rank.
- [Direct products](../../03-Algebra/08-Groups/07-direct-products.md): groups side by side, here infinitely many of them.
- [Countable sets](../../01-Foundations/09-Sizes%20of%20Infinity/02-countable-sets.md): the count that a free group with a countable basis is countable.
- [Cantor's diagonal](../../01-Foundations/09-Sizes%20of%20Infinity/03-cantors-diagonal-argument.md): why the 0-1 sequences, and so the types, are uncountable.
- [Zorn's lemma and the well-ordering theorem](../../01-Foundations/09-Sizes%20of%20Infinity/08-zorns-lemma-and-well-ordering.md): the well-ordering behind "subgroups of free abelian groups are free".
- [Smith normal form](../../17-Topology/05-Homology/03-computing-homology-by-smith-normal-form.md): the finitely generated case, where torsion does split off.

## Where this goes next

- [Commuting probability and random generation](09-commuting-probability-and-random-generation.md): the next card returns to finite groups and asks what random elements do.
- [Yoneda Ext](../../22-Algebraic%20geometry/10-Derived%20Functors%20and%20Derived%20Categories/07-yoneda-ext-and-the-yoneda-product.md): extensions of one group by another as a group of their own, the language of the Whitehead problem.
- [Godel's theorems](../../24-Computability%20and%20complexity/02-Computability%20and%20Logic/03-godels-incompleteness-in-outline.md): why some questions cannot be settled from a fixed set of axioms.
- [The continuum hypothesis](../../25-Frontier/06-Algebra%2C%20Logic%20and%20Computation/02-continuum-hypothesis-and-independence.md): the best-known independent statement, settled neither way by the standard axioms.

The open question this card leaves is how to describe torsion-free groups of rank two and above, where no list as simple as the type is enough.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Baer, Reinhold. "Abelian groups without elements of finite order." *Duke Mathematical Journal* 3, no. 1 (1937): 68–122. [doi:10.1215/S0012-7094-37-00308-9](https://doi.org/10.1215/S0012-7094-37-00308-9). Types, the classification of rank one, and the integer sequences.
- Shelah, Saharon. "Infinite abelian groups, Whitehead problem and some constructions." *Israel Journal of Mathematics* 18, no. 3 (1974): 243–256. [doi:10.1007/BF02757281](https://doi.org/10.1007/BF02757281). The independence of the Whitehead problem.
- Thomas, Simon. "The classification problem for torsion-free abelian groups of finite rank." *Journal of the American Mathematical Society* 16, no. 1 (2003): 233–258. [doi:10.1090/S0894-0347-02-00409-5](https://doi.org/10.1090/S0894-0347-02-00409-5). Classification grows strictly harder with the rank.
- Fuchs, László. *Abelian Groups*. Springer Monographs in Mathematics, Springer, 2015. [doi:10.1007/978-3-319-19422-6](https://doi.org/10.1007/978-3-319-19422-6). Rank, types, Pontryagin's criterion, subgroups of free groups, Baer-Specker and Whitehead groups.
- Rotman, Joseph J. *An Introduction to the Theory of Groups*, 4th ed. Graduate Texts in Mathematics 148, Springer, 1995. [doi:10.1007/978-1-4612-4176-8](https://doi.org/10.1007/978-1-4612-4176-8). Chapter 10: torsion-free abelian groups and the rank-one classification at textbook pace.
