# Injective envelopes: the smallest injective module around a given one, and why sheaves always have injective resolutions

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Injective envelopes

---

## General Overview

Take the fractions between 0 and 1 on a dial, where 1 wraps round to 0. That dial is $`\mathbb{Q}/\mathbb{Z}`$: fractions with whole numbers ignored. Its quarter marks 0, 1/4, 1/2 and 3/4 form a four-hour clock, the group $`\mathbb{Z}/4`$.

The four-hour clock is not **injective**. A group is injective when every map into it from part of a bigger group extends to the whole bigger group. Over the whole numbers this means divisible: every equation $`n y = c`$ with $`n \neq 0`$ has a solution ([Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md)). On the clock, $`2y = 1/4`$ has none. To repair that, add 1/8. Then $`2y = 1/8`$ needs 1/16, and so on.

The repair ends at all fractions whose bottom is a power of 2: the **Prüfer 2-group** $`\mathbb{Z}(2^\infty)`$. Every new member was forced, and nothing else was added. The thirds 0, 1/3, 2/3 sit on the same dial, but no equation about quarters ever needs them.

The snug fit has a test: every nonzero subgroup of $`\mathbb{Z}(2^\infty)`$ contains 1/2, a quarter mark. No part floats free of the clock. The big group is the **injective envelope** of $`\mathbb{Z}/4`$.

Envelopes matter because cohomology is computed from injective resolutions: put a module in an injective, put the leftover in another, and repeat. [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md) assumed that every sheaf fits inside an injective sheaf. This card proves that assumption, with envelopes doing the work at each point.

**The injective envelope of a module is the one injective module that contains it with no part floating free: for $`\mathbb{Z}/4`$ it is the Prüfer group of fractions over powers of 2, for $`\mathbb{Z}`$ it is $`\mathbb{Q}`$, and the same idea, made categorical by Grothendieck, gives every sheaf of abelian groups an injective resolution.**

**What kind of fact this is:** two definitions (essential extension, injective envelope); theorems proved on this card in Why it works (the Prüfer computations, and existence and uniqueness of envelopes); Grothendieck's theorem on enough injectives, stated with a proof sketch and its 1957 source.

### The picture: the tower that builds the envelope of Z/4

```mermaid
flowchart BT
    H["{0, 1/2}<br/>in every nonzero subgroup"] --> Q4["Z/4: quarters<br/>0, 1/4, 1/2, 3/4"]
    Q4 -->|"solve 2y = 1/4"| Q8["eighths: 8 members"]
    Q8 -->|"solve 2y = 1/8"| Q16["sixteenths: 16 members"]
    Q16 -->|"and so on"| P["Z(2^inf): all a/2^k<br/>divisible, so injective"]
    T["thirds 0, 1/3, 2/3<br/>meet Z/4 only in 0"] -.->|"never added"| P
```

Solid arrows add only what a halving equation forces; the dotted arrow marks what is left out.

---

## The formula

Notation first, in words. R is a commutative ring with 1, and a module is as on the [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md) card. A submodule is a subset closed under addition and under multiplication by R. Here E names a module, not an elliptic curve.

A module E containing M is an **essential extension** of M when every nonzero submodule of E meets M:

```math
M \subseteq E \text{ is essential} \iff N \cap M \neq 0 \text{ for every submodule } N \neq 0 \text{ of } E
```

**Read it aloud:** M sits inside E so that every nonzero piece of E touches M somewhere other than 0.

It is enough to test the submodule $`Re`$ spanned by one member: every nonzero e has a multiple $`re`$ that is nonzero and lies in M.

An **injective envelope** $`E(M)`$ is an essential extension of M that is injective. It is also a maximal essential extension of M, since an injective splits off any larger module and the complement misses M. It is the smallest injective containing M (Step 4).

For a finite abelian group M, the envelope is read off one count per prime p:

```math
E(M) \cong \bigoplus_{p} \mathbb{Z}(p^\infty)^{r_p}, \qquad p^{\,r_p} = \#\{\, m \in M : pm = 0 \,\}
```

**Read it aloud:** for each prime p, count the members that p kills; that count is p to the power $`r_p`$, and the envelope holds $`r_p`$ copies of the Prüfer p-group.

The set $`M[p] = \{m : pm = 0\}`$ is the **socle** of M at p: its bottom layer. For $`\mathbb{Z}/4`$ at p = 2 it is {0, 1/2}, so $`r_2 = 1`$.

Grothendieck's theorem needs two words. A **generator** U is an object that detects maps: two different maps out of any object differ somewhere on a map from U. **Exact filtered colimits** means that all colimits exist, infinite sums among them, and that a growing union of subobjects behaves like a union of sets: taking it keeps one-to-one maps one-to-one.

```math
\text{abelian category} + \text{exact filtered colimits} + \text{a generator } U \implies \text{every object } M \text{ embeds in an injective object}
```

**Read it aloud:** in any abelian category with well-behaved unions and a generator, every object sits inside an injective one.

Such a category is a **Grothendieck abelian category**. Modules over any ring are one, with U = R. So are sheaves of abelian groups on any space.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`M`$, $`N`$; $`e`$, $`r`$; $`\mathfrak{p}`$ | the ring; the module to enclose; a submodule being tested; a member and a scalar; a prime ideal | $`\mathbb{Z}`$; $`\mathbb{Z}/4`$; $`\{0, 1/2\}`$ | — |
| $`E`$, $`E'`$; $`C`$; $`f`$, $`g`$ | modules containing M; a complement in a proof; maps in the proofs | $`\mathbb{Z}(2^\infty)`$ or $`\mathbb{Q}/\mathbb{Z}`$ | bigger E may stop being essential |
| $`E(M)`$ | the injective envelope of M | $`E(\mathbb{Z}/4) = \mathbb{Z}(2^\infty)`$ | — |
| $`I`$, $`I_P`$, $`D`$ | any injective module or object; the one chosen at a point P; a divisible group | $`\mathbb{Q}/\mathbb{Z}`$ | — |
| $`\mathbb{Q}`$, $`\mathbb{Q}/\mathbb{Z}`$, $`\mathbb{Z}/n`$; $`a/2^k`$, $`n = 2^j m`$, $`ny = c`$; $`\mathbb{Z}^{(S)}`$, $`K`$ | fractions; fractions mod 1; the n-hour clock; a member, a divisor and the equation it solves; a free group and its relations | 1/3 + 2/3 = 0 in $`\mathbb{Q}/\mathbb{Z}`$; $`2y = 1/4`$ | — |
| $`p`$; $`\mathbb{Z}(p^\infty)`$ | a prime; the Prüfer p-group, all $`a/p^k`$ in $`\mathbb{Q}/\mathbb{Z}`$ | p = 2: 1/2, 1/4, 1/8, … | — |
| $`M[p]`$; $`r_p`$ | the socle, members killed by p; the number of Prüfer copies | $`\mathbb{Z}/2 \times \mathbb{Z}/4`$: 4 members, $`r_2 = 2`$ | more copies |
| $`A`$, $`\mathbb{F}_2`$, $`x`$, $`t`$ | the house ring $`\mathbb{F}_2[x]/(x^2)`$; the two-element field; its variable, with $`x^2 = 0`$; the variable of the Ext ring | $`E(\mathbb{F}_2) = A`$ | — |
| $`U`$; $`J`$, $`J_\alpha`$; $`M_\alpha`$, $`\alpha`$, $`\kappa`$ | a generator; subobjects of it; the stages of the construction, their index and its length | $`U = R`$, J an ideal | — |
| $`X`$, $`V`$, $`P`$; $`\mathcal{F}`$, $`\mathcal{F}_P`$, $`\mathbb{Z}_V`$ | a space, an open set, a point; a sheaf, its stalk at P, the whole numbers on V | two points a, b; stalks $`\mathbb{Z}/2`$, $`\mathbb{Z}/4`$ | — |
| $`P_* I`$ | the skyscraper sheaf: I on each open set holding the point P, 0 elsewhere | $`b_*\mathbb{Z}(2^\infty)`$ | — |
| $`\mathrm{Hom}`$, $`\mathrm{Ext}^n`$, $`H^i`$ | maps between modules; the derived functors of Hom, computed by a resolution; sheaf cohomology | $`\mathrm{Ext}^1(\mathbb{Z}/4, \mathbb{Z})`$: 4 members | — |

### When it holds

- **Injective in the category at hand.** Among finite abelian groups no nonzero object is injective. Already $`\mathbb{Z}/2 \subset \mathbb{Z}/4`$ has no way back: any map $`r : \mathbb{Z}/4 \to \mathbb{Z}/2`$ has $`r(2) = 2r(1) = 0`$.
- **Unique, but not uniquely.** Two envelopes of M are isomorphic by a map that fixes M. That map is not unique: times 5 on $`\mathbb{Z}(2^\infty)`$ fixes every quarter, since 5/4 = 1/4 mod 1, yet sends 1/8 to 5/8.
- **The Prüfer formula is for finite groups.** A group with members of infinite order needs copies of $`\mathbb{Q}`$ too: $`E(\mathbb{Z}) = \mathbb{Q}`$, and $`E(\mathbb{Z} \oplus \mathbb{Z}/2) = \mathbb{Q} \oplus \mathbb{Z}(2^\infty)`$.
- **Grothendieck needs his hypotheses.** Finite abelian groups have no infinite direct sums, so the construction in Step 6 cannot start.
- **Injectives, not projectives.** The mirror statement fails for sheaves: quasi-coherent sheaves on the projective line $`\mathbb{P}^1`$ over an infinite field do not have enough projectives (Hartshorne, Exercise III.6.2). That is why sheaf cohomology resolves by injectives.

---

## Why it works

### Step 0: add only what an equation forces

A module fails to be injective because some extension problem has no answer; over $`\mathbb{Z}`$, an equation $`ny = c`$. The cheapest repair adds solutions and nothing else.

"Nothing else" is the essential condition. A nonzero piece of E that missed M was not forced by M. So the envelope is the injective module in which every piece is tied to M.

### Step 1: every nonzero subgroup of the Prüfer group contains 1/2

Take a nonzero member $`a/2^k`$ of $`\mathbb{Z}(2^\infty)`$ in lowest terms, so a is odd and $`k \geq 1`$. Multiply by $`2^{k-1}`$:

```math
2^{k-1} \cdot \frac{a}{2^k} = \frac{a}{2} = \frac{1}{2} \pmod 1
```

**Read it aloud:** doubling a 2-power fraction enough times always lands on one half.

So the subgroup spanned by any nonzero member holds 1/2, which lies in $`\mathbb{Z}/4`$. The extension $`\mathbb{Z}/4 \subseteq \mathbb{Z}(2^\infty)`$ is essential. The code checks all 1,023 nonzero members with denominator dividing 1024.

### Step 2: injective, and no smaller, and no larger

**Injective.** $`\mathbb{Z}(2^\infty)`$ is divisible: to divide $`a/2^k`$ by $`n = 2^j m`$ with m odd, divide by $`2^j`$ into $`a/2^{k+j}`$, then multiply by the inverse of m modulo $`2^{k+j}`$. Over $`\mathbb{Z}`$, divisible means injective, by Baer's criterion on the [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md) card.

**No smaller.** An injective group containing 1/4 must solve $`2y = 1/4`$. In $`\mathbb{Q}/\mathbb{Z}`$ the solutions are 1/8 and 5/8, and either one spans all the eighths. Repeating the halving forces every $`1/2^k`$.

**No larger.** $`\mathbb{Q}/\mathbb{Z}`$ is injective and contains $`\mathbb{Z}/4`$, but the subgroup {0, 1/3, 2/3} meets $`\mathbb{Z}/4`$ only in 0. So $`\mathbb{Q}/\mathbb{Z}`$ is not essential over $`\mathbb{Z}/4`$.

By brute force: of the 1,440 fractions with denominator dividing 1440, exactly 32 span only subgroups touching $`\mathbb{Z}/4`$. They are the fractions of 2-power order, the multiples of 1/32.

### Step 3: finite groups, one count per prime

An essential extension cannot add new members of order p. Such a member spans a subgroup of size p, whose only proper subgroup is 0. That subgroup must meet M, so it lies inside M. Hence the socle of the envelope equals the socle of M.

The socle of $`\mathbb{Z}(p^\infty)`$ is $`\{0, 1/p, \ldots, (p-1)/p\}`$, of size p. A direct sum of r copies has a socle of size $`p^r`$. So the number of Prüfer copies must be $`r_p`$.

To build the envelope, split M into cyclic pieces $`\mathbb{Z}/p^k`$ by the structure theorem on the [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md) card. Embed each piece as the multiples of $`1/p^k`$ in its own Prüfer group. Step 1, with p in place of 2, makes each piece essential, and a finite direct sum of essential extensions is essential.

| Group | Members killed by 2 | Killed by 3 | Envelope |
| --- | --- | --- | --- |
| $`\mathbb{Z}/4`$ | 2 | 1 | $`\mathbb{Z}(2^\infty)`$ |
| $`\mathbb{Z}/6`$ | 2 | 3 | $`\mathbb{Z}(2^\infty) \oplus \mathbb{Z}(3^\infty)`$ |
| $`\mathbb{Z}/2 \times \mathbb{Z}/4`$ | 4 | 1 | $`\mathbb{Z}(2^\infty)^2`$ |
| $`\mathbb{Z}/8`$ | 2 | 1 | $`\mathbb{Z}(2^\infty)`$ |
| $`\mathbb{Z}/12 \times \mathbb{Z}/18`$ | 4 | 9 | $`\mathbb{Z}(2^\infty)^2 \oplus \mathbb{Z}(3^\infty)^2`$ |

$`\mathbb{Z}/8`$ and $`\mathbb{Z}/4`$ share an envelope: it remembers the bottom layer, not the height. For $`\mathbb{Z}/6`$ the search of Step 2 returns 288 fractions, exactly those of order $`2^a 3^b`$.

For $`\mathbb{Z}`$ itself the envelope is $`\mathbb{Q}`$: a nonzero fraction $`a/b`$ times b is the nonzero whole number a. The quotient $`\mathbb{Q}/\mathbb{Z}`$ is already injective, so the resolution stops after one step:

```math
0 \to \mathbb{Z} \to \mathbb{Q} \to \mathbb{Q}/\mathbb{Z} \to 0
```

**Read it aloud:** the whole numbers sit inside the fractions, and what is left over is the injective dial.

Applying $`\mathrm{Hom}(\mathbb{Z}/4, -)`$ gives $`\mathrm{Hom}(\mathbb{Z}/4, \mathbb{Q}) = 0`$ and four maps into $`\mathbb{Q}/\mathbb{Z}`$. So $`\mathrm{Ext}^1(\mathbb{Z}/4, \mathbb{Z})`$ has 4 members, as the [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md) card finds by a projective resolution.

### Step 4: every module has an envelope, unique up to isomorphism

Existence takes two moves:

1. **Put M inside some injective I.** For abelian groups, write M as a free group $`\mathbb{Z}^{(S)}`$ modulo relations K. Then M sits in $`\mathbb{Q}^{(S)}/K`$, which is divisible. For R-modules, M sits in $`\mathrm{Hom}_{\mathbb{Z}}(R, D)`$ for a divisible group D containing M, which is injective over R.
2. **Take a maximal essential extension of M inside I.** Zorn's lemma supplies one, since a chain of essential extensions has its union as an upper bound. It is a direct summand of I (proof below), so it is injective.

Uniqueness is short. If E and E′ are two envelopes, injectivity of E′ extends the inclusion of M to a map $`f : E \to E'`$. Its kernel misses M, so it is 0, because E is essential. Then f(E) is injective, so it splits off E′ with a complement that misses M; that complement is 0, because E′ is essential.

<details>
<summary>Detailed proof: a maximal essential extension inside an injective is a summand</summary>

Let $`M \subseteq E \subseteq I`$ with E a maximal essential extension of M inside the injective I. By Zorn's lemma choose C, a submodule of I maximal among those with $`C \cap E = 0`$.

The image of E in I/C is a copy of E, and it is essential in I/C: a submodule of I/C missing it would pull back to a submodule larger than C still missing E.

Injectivity of I extends the map $`(E + C)/C \to E \subseteq I`$ to some $`g : I/C \to I`$. The kernel of g misses the essential submodule $`(E + C)/C`$, so g is one-to-one. Its image $`g(I/C)`$ contains E and is essential over E, hence over M.

By maximality, $`g(I/C) = E`$. So $`(E + C)/C`$ is all of I/C, and

$`\displaystyle I = E \oplus C.`$

A direct summand of an injective module is injective: extend into I, then project onto E. So E is injective, and it is an envelope.

</details>

Over a Noetherian ring, Matlis proved in 1958 that every injective module is a direct sum of envelopes $`E(R/\mathfrak{p})`$ of prime ideals $`\mathfrak{p}`$, uniquely. Over $`\mathbb{Z}`$ these are $`\mathbb{Z}(p^\infty)`$ and $`\mathbb{Q}`$.

### Step 5: the house example, a resolution that never stops

The shelf's house ring is $`A = \mathbb{F}_2[x]/(x^2)`$: four members 0, 1, x, 1 + x, with $`x^2 = 0`$. The module $`\mathbb{F}_2`$ is A with x acting as 0.

A has three submodules: 0, {0, x} and A. Both nonzero ones contain x. So sending 1 in $`\mathbb{F}_2`$ to x makes A an essential extension of $`\mathbb{F}_2`$. Baer's criterion passes too: all 7 maps from ideals of A into A extend to A. So A is injective over itself, and $`E(\mathbb{F}_2) = A`$.

The quotient $`A/(x)`$ is $`\mathbb{F}_2`$ again, so its envelope is A again. The minimal injective resolution repeats forever, every map being "times x":

```math
0 \to \mathbb{F}_2 \to A \xrightarrow{\;x\;} A \xrightarrow{\;x\;} A \xrightarrow{\;x\;} \cdots
```

**Read it aloud:** put $`\mathbb{F}_2`$ in A, take what is left, put it in A again, and never finish.

Apply $`\mathrm{Hom}(\mathbb{F}_2, -)`$. Each $`\mathrm{Hom}(\mathbb{F}_2, A)`$ has two maps, $`1 \mapsto 0`$ and $`1 \mapsto x`$. Composing with times x sends x to $`x^2 = 0`$, so every map in the new chain is zero. Therefore $`\mathrm{Ext}^n(\mathbb{F}_2, \mathbb{F}_2) = \mathbb{F}_2`$ in every degree n. The code reaches the same answer from the free resolution by copies of A.

[Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md) multiplies these classes into the polynomial ring $`\mathbb{F}_2[t]`$.

### Step 6: Grothendieck's theorem, by solving every extension problem at once

A general abelian category ([Abelian categories](01-abelian-categories.md)) has no members to divide. The plan stays: solve every extension problem, and repeat until nothing new is forced.

A **category** is a collection of objects with arrows between them that compose. A **functor** sends objects and arrows of one category to another, respecting composition. A **pushout** is the object obtained by gluing two objects along a common part, defined by the universal property that maps out of it are exactly compatible pairs of maps.

The theorem runs in three moves:

1. **Baer, with the generator.** I is injective exactly when every map $`J \to I`$ from a subobject J of U extends to U. The proof is Baer's, with exact filtered colimits making the union step work.
2. **One round.** For an object M, list every pair (J, f) with $`J \subseteq U`$ and $`f : J \to M`$. Glue a copy of U along each J by one pushout. The result $`M_1`$ contains M, and every such f now extends to $`U \to M_1`$.
3. **Repeat transfinitely.** Build $`M \subseteq M_1 \subseteq M_2 \subseteq \cdots`$, taking unions at limit steps. Stop at a stage longer than the number of subobjects of U. Every problem posed at that stage was already posed earlier, so it is already solved there.

<details>
<summary>Proof sketch: why the last stage is injective</summary>

Let $`\kappa`$ be the first ordinal with more members than U has subobjects, and let $`M_\kappa`$ be the union of the chain below it. Such a $`\kappa`$ is regular: no set of fewer than $`\kappa`$ earlier steps reaches all the way up to it. Each step $`M_\alpha \to M_{\alpha+1}`$ is one-to-one, because a pushout of a one-to-one map is one-to-one in an abelian category. Exact filtered colimits keep the unions one-to-one as well.

Take $`f : J \to M_\kappa`$ with $`J \subseteq U`$. Pull each $`M_\alpha`$ back along f to $`J_\alpha \subseteq J`$. By exactness of filtered colimits, J is the union of the $`J_\alpha`$. These are subobjects of U, so the chain of $`J_\alpha`$ can grow strictly fewer than $`\kappa`$ times. As $`\kappa`$ is regular, it stops growing at some $`\alpha`$ below $`\kappa`$, and then $`J = J_\alpha`$.

So f lands in $`M_\alpha`$, and by the construction it extends to $`U \to M_{\alpha+1} \subseteq M_\kappa`$. By the Baer step, $`M_\kappa`$ is injective, and it contains M.

</details>

This is Theorem 1.10.1 of Grothendieck's 1957 Tohoku paper. With it, Step 4 gives envelopes in every Grothendieck abelian category.

### Step 7: sheaves, one stalk at a time

Sheaves of abelian groups on a space X form a Grothendieck abelian category. Unions of subsheaves are computed point by point, which keeps them exact. A generator is the sum, over all open sets V, of the sheaf $`\mathbb{Z}_V`$ (the whole numbers on V, extended by 0 off V), because maps $`\mathbb{Z}_V \to \mathcal{F}`$ match sections $`\mathcal{F}(V)`$ one for one.

Godement's direct route, used in Hartshorne, needs two definitions:

- The **stalk** $`\mathcal{F}_P`$ is the group of germs at the point P: sections on small open sets around P, two being equal when they agree on a smaller one.
- The **skyscraper** $`P_* I`$ puts the group I on every open set containing P and 0 on the rest.

Maps of sheaves $`\mathcal{F} \to P_* I`$ match group maps $`\mathcal{F}_P \to I`$ one for one; such a natural match is called an **adjunction**. Taking stalks is exact, and Hom into an injective I is exact. So $`P_* I`$ is an injective sheaf whenever I is injective.

Now embed each stalk $`\mathcal{F}_P`$ in its envelope $`I_P`$, and send $`\mathcal{F}`$ into the product of all the skyscrapers $`P_* I_P`$. A section that is zero in every stalk is zero, so the map is one-to-one. A product of injectives is injective.

A two-point example: let X have points a and b, with open sets $`\varnothing`$, {a} and X. Let $`\mathcal{F}(X) = \mathbb{Z}/4`$ and $`\mathcal{F}(\{a\}) = \mathbb{Z}/2`$, with restriction "mod 2". The stalk at b is $`\mathbb{Z}/4`$ and the stalk at a is $`\mathbb{Z}/2`$. Both envelopes are $`\mathbb{Z}(2^\infty)`$.

| Section | In $`\mathcal{F}`$ | Image in the product of skyscrapers |
| --- | --- | --- |
| on X | 0, 1, 2, 3 | (0, 0), (1/4, 1/2), (1/2, 0), (3/4, 1/2) |
| on {a} | 0, 1 | 0, 1/2 |

Four distinct images on X and two on {a}: one-to-one. The second coordinate on X is the image of the restriction, so the map respects restriction.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| quarters in $`\mathbb{Q}/\mathbb{Z}`$ | multiples of 1/4 | 0, 1/4, 1/2, 3/4 |
| $`\mathbb{Z}/4`$ is not divisible | 2y = 1/4 among the quarters | no solution |
| halve 1/4 in $`\mathbb{Q}/\mathbb{Z}`$ | 2 × 1/8 = 1/4, 2 × 5/8 = 5/4 = 1/4 | 1/8 or 5/8 |
| halve 1/8 | 2 × 1/16, 2 × 9/16 | 1/16 or 9/16 |
| every nonzero member reaches 1/2 | 1,023 of 1,023 at denominator 1024 | essential |
| the thirds | 1/3 × 1, × 2, × 3 | 1/3, 2/3, 0: miss $`\mathbb{Z}/4`$ |
| socle of $`\mathbb{Z}/2 \times \mathbb{Z}/4`$ | 2 choices × 2 choices killed by 2 | 4 = $`2^2`$ |
| $`\mathrm{Hom}(\mathbb{Z}/4, \mathbb{Q}/\mathbb{Z})`$ | 4y = 0: y = 0, 1/4, 1/2, 3/4 | 4 maps |
| house: $`\mathrm{Hom}(\mathbb{F}_2, A)`$ | images z with xz = 0 | 0 and x: $`\mathrm{Ext}^n = \mathbb{F}_2`$ |
| **envelope of $`\mathbb{Z}/4`$** | **all $`a/2^k`$** | **$`\mathbb{Z}(2^\infty)`$** |

Quarters force eighths, eighths force sixteenths, and nothing forces a third.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Take $`\mathbb{Q}/\mathbb{Z}`$ as the envelope of $`\mathbb{Z}/4`$ | {0, 1/3, 2/3} meets $`\mathbb{Z}/4`$ in {0} | Injective but not essential: the thirds float free |
| Stop at a finite level | 2y = 1/4 has no solution inside $`\mathbb{Z}/4`$ | No nonzero finite group is divisible |
| Put $`\mathbb{Z}/2 \times \mathbb{Z}/4`$ in one Prüfer group | 2 members killed by 2, where 4 are needed | The socle is too small; it needs $`r_2 = 2`$ copies |
| Treat the isomorphism as unique | times 5 fixes the quarters and sends 1/8 to 5/8 | Only the isomorphism class is unique |
| Embed the sheaf using one stalk | a kernel of 2 members, on {a} for b alone or on X for a alone | Every point's stalk is needed |
| Look for injectives among finite groups | 0 maps $`\mathbb{Z}/4 \to \mathbb{Z}/2`$ undo $`1 \mapsto 2`$ | Finite abelian groups have no nonzero injectives |

---

## Code, from first principles, and it actually runs

Nothing is imported. A fraction $`c/N`$ in $`\mathbb{Q}/\mathbb{Z}`$ is stored as the whole number c modulo N = 1440 = $`2^5 \cdot 3^2 \cdot 5`$. Three pairs of independent roads must agree. A brute-force essential search, testing every subgroup, must match the Prüfer rule, which reads only orders. Socles counted member by member must match the cyclic factors divisible by p. Ext must agree from an injective and a projective resolution, for $`\mathbb{Z}/4`$ over $`\mathbb{Z}`$ and for the house ring. The house ring's lists for n = 1 to 4 repeat one computed step, as both resolutions do.

### Python

```python
# Injective envelopes -- the check behind the card.  Nothing is imported.
# A fraction x/N in Q/Z (fractions with whole numbers ignored) is stored as the
# integer x mod N.  Roads: a brute-force search for the essential part against
# the Prufer rule; socles counted member by member against invariant factors;
# Ext through an injective resolution against Ext through a projective one.
def gcd(a, b):
    while b:
        a, b = b, a % b
    return a

def fr(x, n):                                    # x/n in lowest terms, as text
    x %= n
    if x == 0:
        return "0"
    g = gcd(x, n)
    return f"{x // g}/{n // g}"

def show(items):                                 # a list as text, no quotes
    return "[" + ", ".join(items) + "]"

def yn(claim):
    return "yes" if claim else "no"

def two_three(k):                                # True when k = 2^a 3^b
    for p in (2, 3):
        while k % p == 0:
            k //= p
    return k == 1

N = 1440                                         # 2^5 * 3^2 * 5
def essential_part(M):                           # x whose every nonzero multiple
    meets = [any(k * y % N in M and k * y % N for k in range(1, N + 1))
             for y in range(N)]                  # ...spans a subgroup meeting M
    return [x for x in range(N) if all(meets[k * x % N] for k in range(1, N) if k * x % N)]

order = [N // gcd(x, N) for x in range(N)]
M4, M6 = {0, 360, 720, 1080}, set(range(0, N, 240))
E4, E6 = essential_part(M4), essential_part(M6)
two4 = [x for x in range(N) if order[x] & (order[x] - 1) == 0]
six = [x for x in range(N) if two_three(order[x])]
third = sorted({k * 480 % N for k in range(3)})
print(f"level N = {N}: Q/Z cut to fractions with denominator dividing {N}")
print(f"M = Z/4 = {show(fr(x, N) for x in sorted(M4))}")
print(f"essential search: {len(E4)} fractions keep every nonzero subgroup meeting Z/4")
print(f"fractions of 2-power order: {len(two4)}; the same set: {yn(E4 == two4)}; "
      f"smallest step {fr(min(x for x in E4 if x), N)}")
print(f"<1/3> = {show(fr(x, N) for x in third)} meets Z/4 in {show(fr(x, N) for x in third if x in M4)}")
print(f"Z/6: essential search {len(E6)}; order 2^a 3^b: {len(six)}; the same set: {yn(E6 == six)}")
L = 1024                                         # Z(2^inf) cut at denominator 1024
hits = [x for x in range(1, L) if any(k * x % L == 512 for k in range(L))]
solved = sum(any(n * y % 512 == 8 * x for y in range(512)) for x in range(64) for n in range(1, 13))
print(f"Prufer cut at 1/{L}: nonzero members {L - 1}, those whose subgroup holds 1/2: {len(hits)}")
print(f"divisible: {solved} of {64 * 12} equations n*y = c solved (c with denominator dividing 64, n = 1..12)")
print(f"inside Z/4 alone, 2y = 1/4 has solutions {show(fr(y, 4) for y in range(4) if 2 * y % 4 == 1)}")
for t in (8, 16):
    print(f"in Q/Z, 2y = {fr(2 * N // t, N)} -> {show(fr(y, N) for y in range(N) if 2 * y % N == 2 * N // t)}")
five = [5 * x % L for x in range(L)]
print(f"times 5 on Z(2^inf): one-to-one {yn(len(set(five)) == L)}; fixes Z/4 "
      f"{yn(all(five[x] == x for x in range(0, L, 256)))}; 1/8 -> {fr(five[128], L)}")

def members(factors):                            # every tuple of Z/n1 x Z/n2 x ...
    out = [()]
    for n in factors:
        out = [t + (i,) for t in out for i in range(n)]
    return out

ranks = {}
for g in ([4], [6], [2, 4], [8], [12, 18]):
    parts, socs, name = [], [], " x ".join(f"Z/{n}" for n in g)
    for p in (2, 3):
        soc = sum(all(p * t % n == 0 for t, n in zip(tup, g)) for tup in members(g))
        r = sum(n % p == 0 for n in g)           # road two: factors divisible by p
        assert soc == p ** r
        socs.append(soc)
        if r:
            parts.append(f"Z({p}^inf)" + (f"^{r}" if r > 1 else ""))
            ranks[(name, p)] = r
    print(f"{name}: killed by 2: {socs[0]}, by 3: {socs[1]}; envelope {' + '.join(parts)}")
soc1 = sum(2 * x % L == 0 for x in range(L))
print(f"one Prufer group has {soc1} members with 2y = 0; Z/2 x Z/4 has "
      f"{2 ** ranks[('Z/2 x Z/4', 2)]}: no room")
qs = {(a // gcd(a, b), b // gcd(a, b)) for a in range(-20, 21) for b in range(1, 21)}
homq = sum(4 * a == 0 for a, b in qs)
homqz = sum(4 * x % N == 0 for x in range(N))
coker = N // len({4 * x % N for x in range(N)})
print(f"Hom(Z/4, Q): {homq} map (searched {len(qs)} fractions); Hom(Z/4, Q/Z): {homqz} maps")
print(f"Ext^1(Z/4, Z): injective road {homqz // homq}; projective road (cokernel of times 4) {coker}")
mul = lambda r, s: ((r & 1) * (s & 1)) | ((((r >> 1) & (s & 1)) ^ ((r & 1) & (s >> 1))) << 1)
A, NAME = range(4), ["0", "1", "x", "1+x"]       # a + b*x stored as a + 2b, x^2 = 0
subs = [S for S in ([a for a in A if m >> a & 1] for m in range(16))
        if 0 in S and all(s ^ t in S and mul(r, s) in S for s in S for t in S for r in A)]
print(f"submodules of F2[x]/(x^2): {show(show(NAME[a] for a in S) for S in subs)}; "
      f"nonzero ones holding x: {sum(2 in S for S in subs if len(S) > 1)} of {len(subs) - 1}")
total = extend = 0
for J in subs:                                   # Baer: every map J -> A extends?
    for imgs in members([4] * len(J)):
        f = dict(zip(J, imgs))
        if all(f[s ^ t] == f[s] ^ f[t] and f[mul(r, s)] == mul(r, f[s]) for s in J for t in J for r in A):
            total += 1
            extend += any(all(f[j] == mul(j, w) for j in J) for w in A)
print(f"Baer: {extend} of {total} maps from ideals extend, so F2[x]/(x^2) is injective over itself")
homs = [z for z in A if mul(2, z) == 0]          # Hom(F2, A): images z with x*z = 0
ker = [z for z in homs if mul(2, z) == 0]
img = {mul(2, z) for z in homs}
inj_road = [(len(ker) // (len(img) if n else 1)).bit_length() - 1 for n in range(5)]
dual = [g for g in members([2] * 4) if all(g[a ^ b] == g[a] ^ g[b] and g[mul(r, a)] == (r & 1) * g[a]
        for a in A for b in A for r in A)]       # Hom(A, F2); then compose with times x
dker = [g for g in dual if all(g[mul(2, a)] == 0 for a in A)]
dimg = {tuple(g[mul(2, a)] for a in A) for g in dual}
proj_road = [(len(dker) // (len(dimg) if n else 1)).bit_length() - 1 for n in range(5)]
print(f"Ext^n(F2, F2), n = 0..4: injective road {inj_road}; projective road {proj_road}")
def embed(V, s, points):                         # section s on V -> its germ at each chosen point, 0 off V
    holds = "ab" if V == "X" else "a"
    return tuple(0 if P not in holds else 256 * s % L if P == "b" else 512 * (s % 2) for P in points)

sec_X = [embed("X", s, "ba") for s in range(4)]  # Z/4 -> Z(2^inf) x Z(2^inf)
sec_a = [embed("a", t, "a")[0] for t in range(2)]
print(f"sheaf: F(X) = Z/4 -> {show(f"({fr(u, L)}, {fr(v, L)})" for u, v in sec_X)}; F(a) = Z/2 -> {show(fr(u, L) for u in sec_a)}")
print(f"one-to-one on X {yn(len(set(sec_X)) == 4)}, on a {yn(len(set(sec_a)) == 2)}; restriction commutes "
      f"{yn(all(sec_X[s][1] == sec_a[s % 2] for s in range(4)))}")
print(f"stalk at b alone: kernel on a has {sum(embed('a', t, 'b') == (0,) for t in range(2))} members; stalk at a alone: "
      f"kernel on X has {sum(embed('X', s, 'a') == (0,) for s in range(4))} members")
print(f"finite groups: retractions Z/4 -> Z/2 of 1 -> 2: {sum(2 * r % 2 == 1 for r in range(2))}")
assert E4 == two4 and len(E4) == 32 and E6 == six and len(E6) == 288    # search = Prufer rule
assert len(hits) == L - 1 and solved == 768 and len(set(five)) == L
assert homqz // homq == coker == 4                                       # Ext, two roads
assert inj_road == proj_road == [1] * 5 and extend == total == 7
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
level N = 1440: Q/Z cut to fractions with denominator dividing 1440
M = Z/4 = [0, 1/4, 1/2, 3/4]
essential search: 32 fractions keep every nonzero subgroup meeting Z/4
fractions of 2-power order: 32; the same set: yes; smallest step 1/32
<1/3> = [0, 1/3, 2/3] meets Z/4 in [0]
Z/6: essential search 288; order 2^a 3^b: 288; the same set: yes
Prufer cut at 1/1024: nonzero members 1023, those whose subgroup holds 1/2: 1023
divisible: 768 of 768 equations n*y = c solved (c with denominator dividing 64, n = 1..12)
inside Z/4 alone, 2y = 1/4 has solutions []
in Q/Z, 2y = 1/4 -> [1/8, 5/8]
in Q/Z, 2y = 1/8 -> [1/16, 9/16]
times 5 on Z(2^inf): one-to-one yes; fixes Z/4 yes; 1/8 -> 5/8
Z/4: killed by 2: 2, by 3: 1; envelope Z(2^inf)
Z/6: killed by 2: 2, by 3: 3; envelope Z(2^inf) + Z(3^inf)
Z/2 x Z/4: killed by 2: 4, by 3: 1; envelope Z(2^inf)^2
Z/8: killed by 2: 2, by 3: 1; envelope Z(2^inf)
Z/12 x Z/18: killed by 2: 4, by 3: 9; envelope Z(2^inf)^2 + Z(3^inf)^2
one Prufer group has 2 members with 2y = 0; Z/2 x Z/4 has 4: no room
Hom(Z/4, Q): 1 map (searched 511 fractions); Hom(Z/4, Q/Z): 4 maps
Ext^1(Z/4, Z): injective road 4; projective road (cokernel of times 4) 4
submodules of F2[x]/(x^2): [[0], [0, x], [0, 1, x, 1+x]]; nonzero ones holding x: 2 of 2
Baer: 7 of 7 maps from ideals extend, so F2[x]/(x^2) is injective over itself
Ext^n(F2, F2), n = 0..4: injective road [1, 1, 1, 1, 1]; projective road [1, 1, 1, 1, 1]
sheaf: F(X) = Z/4 -> [(0, 0), (1/4, 1/2), (1/2, 0), (3/4, 1/2)]; F(a) = Z/2 -> [0, 1/2]
one-to-one on X yes, on a yes; restriction commutes yes
stalk at b alone: kernel on a has 2 members; stalk at a alone: kernel on X has 2 members
finite groups: retractions Z/4 -> Z/2 of 1 -> 2: 0
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Injective envelopes -- the same check as the Python, in Rust.  No crates.
// A fraction x/N in Q/Z (fractions with whole numbers ignored) is stored as the
// integer x mod N.  Roads: a brute-force search for the essential part against
// the Prufer rule; socles counted member by member against invariant factors;
// Ext through an injective resolution against Ext through a projective one.
use std::collections::HashSet;

fn gcd(mut a: i64, mut b: i64) -> i64 {
    while b != 0 { (a, b) = (b, a.rem_euclid(b)) }
    a
}

fn fr(x: i64, n: i64) -> String {                // x/n in lowest terms, as text
    let x = x.rem_euclid(n);
    if x == 0 { return "0".to_string() }
    let g = gcd(x, n);
    format!("{}/{}", x / g, n / g)
}

fn show(items: Vec<String>) -> String { format!("[{}]", items.join(", ")) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }

fn two_three(mut k: i64) -> bool {               // true when k = 2^a 3^b
    for p in [2, 3] { while k % p == 0 { k /= p } }
    k == 1
}

const N: i64 = 1440;                             // 2^5 * 3^2 * 5
fn essential_part(m: &HashSet<i64>) -> Vec<i64> { // x whose every nonzero multiple
    let meets: Vec<bool> = (0..N).map(|y| (1..=N).any(|k| m.contains(&(k * y % N)) && k * y % N != 0)).collect();
    (0..N).filter(|&x| (1..N).filter(|k| k * x % N != 0).all(|k| meets[(k * x % N) as usize])).collect()
}

// a section s on the open set v ("X" or "a"), sent to its germ at each chosen point; 0 off v
fn embed(v: &str, s: i64, points: &str) -> Vec<i64> {
    let holds = if v == "X" { "ab" } else { "a" };
    points.chars().map(|p| if !holds.contains(p) { 0 } else if p == 'b' { 256 * s % 1024 } else { 512 * (s % 2) }).collect()
}

fn members(factors: &[i64]) -> Vec<Vec<i64>> {   // every tuple of Z/n1 x Z/n2 x ...
    let mut out: Vec<Vec<i64>> = vec![vec![]];
    for &n in factors {
        out = out.iter().flat_map(|t| (0..n).map(move |i| { let mut u = t.clone(); u.push(i); u })).collect();
    }
    out
}

fn mul(r: usize, s: usize) -> usize {            // a + b*x stored as a + 2b, x^2 = 0
    ((r & 1) & (s & 1)) | ((((r >> 1) & (s & 1)) ^ ((r & 1) & (s >> 1))) << 1)
}

fn bits(k: usize) -> usize { (usize::BITS - k.leading_zeros()) as usize - 1 }

fn main() {
    let order: Vec<i64> = (0..N).map(|x| N / gcd(x, N)).collect();
    let m4: HashSet<i64> = [0, 360, 720, 1080].into_iter().collect();
    let m6: HashSet<i64> = (0..N).step_by(240).collect();
    let (e4, e6) = (essential_part(&m4), essential_part(&m6));
    let two4: Vec<i64> = (0..N).filter(|&x| order[x as usize] & (order[x as usize] - 1) == 0).collect();
    let six: Vec<i64> = (0..N).filter(|&x| two_three(order[x as usize])).collect();
    let mut third: Vec<i64> = (0..3).map(|k| k * 480 % N).collect();
    third.sort();
    let mut m4s: Vec<i64> = m4.iter().copied().collect();
    m4s.sort();
    println!("level N = {}: Q/Z cut to fractions with denominator dividing {}", N, N);
    println!("M = Z/4 = {}", show(m4s.iter().map(|&x| fr(x, N)).collect()));
    println!("essential search: {} fractions keep every nonzero subgroup meeting Z/4", e4.len());
    println!("fractions of 2-power order: {}; the same set: {}; smallest step {}", two4.len(), yn(e4 == two4),
             fr(*e4.iter().filter(|&&x| x != 0).min().unwrap(), N));
    println!("<1/3> = {} meets Z/4 in {}", show(third.iter().map(|&x| fr(x, N)).collect()),
             show(third.iter().filter(|x| m4.contains(x)).map(|&x| fr(x, N)).collect()));
    println!("Z/6: essential search {}; order 2^a 3^b: {}; the same set: {}", e6.len(), six.len(), yn(e6 == six));
    let l: i64 = 1024;                           // Z(2^inf) cut at denominator 1024
    let hits = (1..l).filter(|&x| (0..l).any(|k| k * x % l == 512)).count() as i64;
    let solved = (0..64).map(|x| (1..13).filter(|&n| (0..512).any(|y| n * y % 512 == 8 * x)).count()).sum::<usize>();
    println!("Prufer cut at 1/{}: nonzero members {}, those whose subgroup holds 1/2: {}", l, l - 1, hits);
    println!("divisible: {} of {} equations n*y = c solved (c with denominator dividing 64, n = 1..12)", solved, 64 * 12);
    println!("inside Z/4 alone, 2y = 1/4 has solutions {}", show((0..4).filter(|y| 2 * y % 4 == 1).map(|y| fr(y, 4)).collect()));
    for t in [8, 16] {
        println!("in Q/Z, 2y = {} -> {}", fr(2 * N / t, N),
                 show((0..N).filter(|y| 2 * y % N == 2 * N / t).map(|y| fr(y, N)).collect()));
    }
    let five: Vec<i64> = (0..l).map(|x| 5 * x % l).collect();
    let five_set: HashSet<i64> = five.iter().copied().collect();
    println!("times 5 on Z(2^inf): one-to-one {}; fixes Z/4 {}; 1/8 -> {}", yn(five_set.len() as i64 == l),
             yn((0..l).step_by(256).all(|x| five[x as usize] == x)), fr(five[128], l));
    let mut rank22 = 0;
    for g in [vec![4], vec![6], vec![2, 4], vec![8], vec![12, 18]] {
        let name: Vec<String> = g.iter().map(|n| format!("Z/{}", n)).collect();
        let (mut parts, mut socs): (Vec<String>, Vec<usize>) = (Vec::new(), Vec::new());
        for p in [2i64, 3] {
            let soc = members(&g).iter().filter(|t| t.iter().zip(&g).all(|(x, n)| p * x % n == 0)).count();
            let r = g.iter().filter(|&&n| n % p == 0).count() as u32;   // road two: factors divisible by p
            assert!(soc as i64 == p.pow(r));
            socs.push(soc);
            if r > 0 {
                parts.push(format!("Z({}^inf){}", p, if r > 1 { format!("^{}", r) } else { String::new() }));
                if g == vec![2, 4] && p == 2 { rank22 = r }
            }
        }
        println!("{}: killed by 2: {}, by 3: {}; envelope {}", name.join(" x "), socs[0], socs[1], parts.join(" + "));
    }
    let soc1 = (0..l).filter(|x| 2 * x % l == 0).count();
    println!("one Prufer group has {} members with 2y = 0; Z/2 x Z/4 has {}: no room", soc1, 2i64.pow(rank22));
    let mut qs: HashSet<(i64, i64)> = HashSet::new();
    for a in -20..21i64 { for b in 1..21i64 { let g = gcd(a, b); qs.insert((a / g, b / g)); } }
    let homq = qs.iter().filter(|(a, _)| 4 * a == 0).count() as i64;
    let homqz = (0..N).filter(|x| 4 * x % N == 0).count() as i64;
    let coker = N / (0..N).map(|x| 4 * x % N).collect::<HashSet<i64>>().len() as i64;
    println!("Hom(Z/4, Q): {} map (searched {} fractions); Hom(Z/4, Q/Z): {} maps", homq, qs.len(), homqz);
    println!("Ext^1(Z/4, Z): injective road {}; projective road (cokernel of times 4) {}", homqz / homq, coker);
    let names = ["0", "1", "x", "1+x"];
    let subs: Vec<Vec<usize>> = (0..16usize).map(|m| (0..4).filter(|a| m >> a & 1 == 1).collect::<Vec<usize>>())
        .filter(|s| s.contains(&0) && s.iter().all(|&a| s.iter().all(|&b| s.contains(&(a ^ b))
            && (0..4).all(|r| s.contains(&mul(r, a)))))).collect();
    let shown: Vec<String> = subs.iter().map(|s| show(s.iter().map(|&a| names[a].to_string()).collect())).collect();
    println!("submodules of F2[x]/(x^2): {}; nonzero ones holding x: {} of {}", show(shown),
             subs.iter().filter(|s| s.len() > 1 && s.contains(&2)).count(), subs.len() - 1);
    let (mut total, mut extend) = (0, 0);
    for j in &subs {                             // Baer: every map J -> A extends?
        for imgs in members(&vec![4; j.len()]) {
            let f = |s: usize| imgs[j.iter().position(|&t| t == s).unwrap()] as usize;
            if j.iter().all(|&s| j.iter().all(|&t| f(s ^ t) == f(s) ^ f(t)) && (0..4).all(|r| f(mul(r, s)) == mul(r, f(s)))) {
                total += 1;
                if (0..4).any(|w| j.iter().all(|&s| f(s) == mul(s, w))) { extend += 1 }
            }
        }
    }
    println!("Baer: {} of {} maps from ideals extend, so F2[x]/(x^2) is injective over itself", extend, total);
    let homs: Vec<usize> = (0..4).filter(|&z| mul(2, z) == 0).collect();   // Hom(F2, A)
    let ker = homs.iter().filter(|&&z| mul(2, z) == 0).count();
    let img = homs.iter().map(|&z| mul(2, z)).collect::<HashSet<usize>>().len();
    let inj_road: Vec<usize> = (0..5).map(|n| bits(ker / if n > 0 { img } else { 1 })).collect();
    let dual: Vec<Vec<i64>> = members(&[2, 2, 2, 2]).into_iter().filter(|g| (0..4).all(|a| (0..4).all(|b| (0..4).all(|r|
        g[a ^ b] == g[a] ^ g[b] && g[mul(r, a)] == (r as i64 & 1) * g[a])))).collect();   // Hom(A, F2)
    let dker = dual.iter().filter(|g| (0..4).all(|a| g[mul(2, a)] == 0)).count();
    let dimg = dual.iter().map(|g| (0..4).map(|a| g[mul(2, a)]).collect::<Vec<i64>>()).collect::<HashSet<_>>().len();
    let proj_road: Vec<usize> = (0..5).map(|n| bits(dker / if n > 0 { dimg } else { 1 })).collect();
    println!("Ext^n(F2, F2), n = 0..4: injective road {:?}; projective road {:?}", inj_road, proj_road);
    let sec_x: Vec<(i64, i64)> = (0..4).map(|s| { let e = embed("X", s, "ba"); (e[0], e[1]) }).collect();   // Z/4 -> Z(2^inf)^2
    let sec_a: Vec<i64> = (0..2).map(|t| embed("a", t, "a")[0]).collect();
    println!("sheaf: F(X) = Z/4 -> {}; F(a) = Z/2 -> {}",
             show(sec_x.iter().map(|&(u, v)| format!("({}, {})", fr(u, l), fr(v, l))).collect()),
             show(sec_a.iter().map(|&u| fr(u, l)).collect()));
    println!("one-to-one on X {}, on a {}; restriction commutes {}",
             yn(sec_x.iter().collect::<HashSet<_>>().len() == 4), yn(sec_a.iter().collect::<HashSet<_>>().len() == 2),
             yn((0..4).all(|s| sec_x[s].1 == sec_a[s % 2])));
    println!("stalk at b alone: kernel on a has {} members; stalk at a alone: kernel on X has {} members",
             (0..2).filter(|&t| embed("a", t, "b") == vec![0]).count(), (0..4).filter(|&s| embed("X", s, "a") == vec![0]).count());
    println!("finite groups: retractions Z/4 -> Z/2 of 1 -> 2: {}", (0..2).filter(|r| 2 * r % 2 == 1).count());
    assert!(e4 == two4 && e4.len() == 32 && e6 == six && e6.len() == 288);   // search = Prufer rule
    assert!(hits == l - 1 && solved == 768 && five_set.len() as i64 == l);
    assert!(homqz / homq == coker && coker == 4);                           // Ext, two roads
    assert!(inj_road == proj_road && inj_road == vec![1; 5] && extend == total && total == 7);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
level N = 1440: Q/Z cut to fractions with denominator dividing 1440
M = Z/4 = [0, 1/4, 1/2, 3/4]
essential search: 32 fractions keep every nonzero subgroup meeting Z/4
fractions of 2-power order: 32; the same set: yes; smallest step 1/32
<1/3> = [0, 1/3, 2/3] meets Z/4 in [0]
Z/6: essential search 288; order 2^a 3^b: 288; the same set: yes
Prufer cut at 1/1024: nonzero members 1023, those whose subgroup holds 1/2: 1023
divisible: 768 of 768 equations n*y = c solved (c with denominator dividing 64, n = 1..12)
inside Z/4 alone, 2y = 1/4 has solutions []
in Q/Z, 2y = 1/4 -> [1/8, 5/8]
in Q/Z, 2y = 1/8 -> [1/16, 9/16]
times 5 on Z(2^inf): one-to-one yes; fixes Z/4 yes; 1/8 -> 5/8
Z/4: killed by 2: 2, by 3: 1; envelope Z(2^inf)
Z/6: killed by 2: 2, by 3: 3; envelope Z(2^inf) + Z(3^inf)
Z/2 x Z/4: killed by 2: 4, by 3: 1; envelope Z(2^inf)^2
Z/8: killed by 2: 2, by 3: 1; envelope Z(2^inf)
Z/12 x Z/18: killed by 2: 4, by 3: 9; envelope Z(2^inf)^2 + Z(3^inf)^2
one Prufer group has 2 members with 2y = 0; Z/2 x Z/4 has 4: no room
Hom(Z/4, Q): 1 map (searched 511 fractions); Hom(Z/4, Q/Z): 4 maps
Ext^1(Z/4, Z): injective road 4; projective road (cokernel of times 4) 4
submodules of F2[x]/(x^2): [[0], [0, x], [0, 1, x, 1+x]]; nonzero ones holding x: 2 of 2
Baer: 7 of 7 maps from ideals extend, so F2[x]/(x^2) is injective over itself
Ext^n(F2, F2), n = 0..4: injective road [1, 1, 1, 1, 1]; projective road [1, 1, 1, 1, 1]
sheaf: F(X) = Z/4 -> [(0, 0), (1/4, 1/2), (1/2, 0), (3/4, 1/2)]; F(a) = Z/2 -> [0, 1/2]
one-to-one on X yes, on a yes; restriction commutes yes
stalk at b alone: kernel on a has 2 members; stalk at a alone: kernel on X has 2 members
finite groups: retractions Z/4 -> Z/2 of 1 -> 2: 0
ALL CHECKS PASS
```

The two outputs match line for line.

> [!TIP]
> **Try changing**
> Guess first, then run it.
> - **A taller clock.** Change `{0, 360, 720, 1080}` to `set(range(0, N, 180))`, which is $`\mathbb{Z}/8`$. Guess the size of its essential part. Answer: still 32, the same set; only the printed M line changes. The envelope sees the socle, not the height.
> - **A different prime.** Change `set(range(0, N, 240))` to `set(range(0, N, 144))`, which is $`\mathbb{Z}/10`$. Answer: the essential search returns 160 = 32 × 5, the line reads "the same set: no", and the first assert stops the run.
> - **One more group.** Add `[9, 27]` to the list of groups. Answer: a new line, `Z/9 x Z/27: killed by 2: 1, by 3: 9; envelope Z(3^inf)^2`.
> - **Another automorphism.** Change `5 * x` to `3 * x`. Answer: still one-to-one, but "fixes Z/4 no" and 1/8 goes to 3/8: times 3 swaps 1/4 and 3/4.

---

## The usual mistake

> [!warning]
> **Taking any injective that contains M as its envelope.** $`\mathbb{Q}/\mathbb{Z}`$ contains $`\mathbb{Z}/4`$ and is injective, but its thirds and fifths are not forced. At level 1440 the envelope keeps 32 fractions, not 1,440.
>
> - **Thinking a finite group can be its own envelope.** No nonzero finite abelian group is divisible: 2y = 1/4 has no solution inside $`\mathbb{Z}/4`$.
> - **Counting cyclic pieces by their size.** $`\mathbb{Z}/8`$ needs one Prüfer copy and $`\mathbb{Z}/2 \times \mathbb{Z}/4`$ needs two, though both have 8 members. The socle decides: 2 members killed by 2, against 4.
> - **Using only some stalks.** With the stalk at b alone, the two sections on {a} both go to 0; with the stalk at a alone, the section 2 on X dies.

---

## Where you meet it in real life

- **Sheaf cohomology in algebraic geometry.** Every $`H^i(X, \mathcal{F})`$ is defined through an injective resolution, which exists by Step 7.
- **Bass numbers in commutative algebra.** A minimal injective resolution of a module over a Noetherian ring counts how many copies of each $`E(R/\mathfrak{p})`$ appear in each degree. These counts, the Bass numbers, detect the Gorenstein condition: a local ring of this kind is Gorenstein when its own minimal injective resolution is finite.
- **Self-injective rings.** Over the house ring A, the envelope of $`\mathbb{F}_2`$ is A itself. Group algebras of finite groups over a field are injective over themselves in the same way. So Hom into the ring is exact, which modular representation theory uses constantly.

> **Say it back**
> An essential extension of M is a bigger module in which every nonzero piece touches M. The injective envelope is an essential extension that is injective: the smallest injective around M. For $`\mathbb{Z}/4`$ it is the Prüfer 2-group, for $`\mathbb{Z}`$ it is $`\mathbb{Q}`$, and for a finite group it has one Prüfer copy for each dimension of the socle at each prime. Grothendieck showed that any abelian category with exact unions and a generator has enough injectives. For sheaves, embedding every stalk in its envelope and using skyscrapers gives the injective sheaf that sheaf cohomology needs.

---

## What this builds on

- [Projective, injective and flat](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/02-projective-injective-and-flat-modules.md): Baer's criterion and "divisible means injective over $`\mathbb{Z}`$", used in Steps 2 and 6.
- [Abelian categories](01-abelian-categories.md): kernels, cokernels and one-to-one maps without members, the setting of Grothendieck's theorem.
- [Exact functors](02-exact-functors-limits-and-the-embedding-theorem.md): exact functors and filtered colimits, the hypothesis that makes the transfinite construction work.
- [Sheaf cohomology](../08-Sheaf%20Cohomology%20and%20Differentials/05-sheaf-cohomology-as-a-derived-functor.md): the definition that assumed enough injective sheaves, which Step 7 supplies.

## Where this goes next

- [Serre quotients](04-serre-subcategories-and-quotient-categories.md): dividing an abelian category by a class of objects; Gabriel's construction of these quotients for Grothendieck categories leans on injective envelopes.
- [Derived functors](06-derived-functors-and-delta-functors.md): the right derived functors built from the injective resolutions this card guarantees.
- [Yoneda Ext](07-yoneda-ext-and-the-yoneda-product.md): the classes $`\mathrm{Ext}^n(\mathbb{F}_2, \mathbb{F}_2)`$ of Step 5, multiplied into the polynomial ring $`\mathbb{F}_2[t]`$.
- [Derived categories](09-derived-categories.md): complexes of injectives standing in for every complex.
- [Categories and functors](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/01-categories-and-functors.md): the category language used here in one sentence each.
- [Universal properties](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/04-universal-properties-limits-and-colimits.md): pushouts and colimits, the gluing in Step 6.
- [Adjunctions](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/06-adjunctions.md): the stalk-and-skyscraper match of Step 7 as one instance of a general pattern.

Injective resolutions exist, but they are huge and rarely computed directly; which smaller resolutions, such as Čech complexes, give the same answers is the question this card leaves open.

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *Lectures on Modules and Rings*. Springer, Graduate Texts in Mathematics 189, 1999. [doi:10.1007/978-1-4612-0525-8](https://doi.org/10.1007/978-1-4612-0525-8). §3, injective modules: essential extensions and injective hulls (3D), and Matlis's theory of indecomposable injectives over Noetherian rings.
- Eckmann, Beno, and Andreas Schopf. "Über injektive Moduln." *Archiv der Mathematik* 4 (1953): 75–78. [doi:10.1007/BF01899665](https://doi.org/10.1007/BF01899665). The paper that introduced the injective envelope and proved it exists and is unique.
- Matlis, Eben. "Injective modules over Noetherian rings." *Pacific Journal of Mathematics* 8, no. 3 (1958): 511–528. [doi:10.2140/pjm.1958.8.511](https://doi.org/10.2140/pjm.1958.8.511). The decomposition of injectives into envelopes $`E(R/\mathfrak{p})`$.
- Grothendieck, Alexander. "Sur quelques points d'algèbre homologique, I." *Tohoku Mathematical Journal* 9, no. 2 (1957): 119–221. [doi:10.2748/tmj/1178244839](https://doi.org/10.2748/tmj/1178244839). Section 1.10: enough injectives in any abelian category with exact filtered colimits and a generator.
- Hartshorne, Robin. *Algebraic Geometry*. Springer, Graduate Texts in Mathematics 52, 1977. [doi:10.1007/978-1-4757-3849-0](https://doi.org/10.1007/978-1-4757-3849-0). Section III.2: enough injective sheaves by stalks and skyscrapers; Exercise III.6.2: not enough projectives.
