# Local rings and Krull-Schmidt: a module of finite length splits into indecomposable pieces that are unique up to order, because each piece has a local endomorphism ring

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Local rings and Krull-Schmidt

---

## General Overview

A 12-hour clock is the group $`\mathbb{Z}/12`$: the hours 0 to 11, added with wrap-round. It is two smaller clocks side by side. The hours 0, 3, 6, 9 are a copy of $`\mathbb{Z}/4`$, the hours 0, 4, 8 a copy of $`\mathbb{Z}/3`$, and every hour is one from each list, added: 7 = 3 + 4.

Now double every hour, $`f(x) = 2x`$. On the four-hour clock this map dies out: 3 goes to 6, and 6 goes to 12 = 0. On the three-hour clock it shuffles: 4 goes to 8, and 8 goes to 16 = 4. Doubling twice is the identity there. So one map splits the clock into a part where it is **nilpotent** (some power of it is 0) and a part where it is **invertible** (it has an undo). That split is **Fitting's lemma**, and it works for every map of every module of finite length.

Now take a module that cannot be split at all. Every map of it must be nilpotent or invertible, so its maps form a **local ring**: the maps without an undo form an ideal. That fact makes splittings unique. The group $`\mathbb{Z}/4 \oplus \mathbb{Z}/2 \oplus \mathbb{Z}/2`$ can be cut into unsplittable pieces in 48 different ways, and every one of them has pieces of sizes 4, 2 and 2.

**A ring is local when its non-units form an ideal; Fitting's lemma splits a module of finite length into a part where a given map is nilpotent and a part where it is invertible, so an unsplittable module of finite length has a local endomorphism ring, and that makes its splitting into unsplittable pieces unique up to order and isomorphism (the Krull-Schmidt theorem).**

**What kind of fact this is:** local ring, length and indecomposable are definitions. Fitting's lemma, "indecomposable of finite length implies local endomorphism ring" and the Krull-Schmidt theorem are theorems, proved on this card in Why it works. The Krull-Schmidt-Azumaya theorem for infinite sums is stated with a source. The counts (48 splittings, 1024 maps) are exhaustive searches by the code. The rings are $`\mathbb{Z}/n`$, matrices over the two-element field $`\mathbb{F}_2`$, the rational numbers $`\mathbb{Q}`$ and $`\mathbb{Z}[\sqrt{-5}]`$.

### The picture: from one map to unique pieces

```mermaid
flowchart LR
    A["finite length<br/>chains of submodules stop"] --> B["Fitting's lemma<br/>M = nilpotent part + invertible part"]
    B --> C["M indecomposable:<br/>every map is nilpotent or invertible"]
    C --> D["End(M) is local:<br/>non-units add to non-units"]
    D --> E["Krull-Schmidt:<br/>pieces unique up to order"]
    F["Z[sqrt(-5)]: infinite length"] -.->|"End(R) = R is not local"| G["R + R = I + I<br/>uniqueness fails"]
```

The solid chain is the proof on this card. The dotted branch is the failure when the first box is missing.

---

## The formula

Notation first, in words. A **ring** R adds, subtracts and multiplies, with a 1, and $`ab`$ may differ from $`ba`$. A **unit** has a two-sided undo: $`ab = ba = 1`$ for some b. $`R^{\times}`$ is the set of units.

- A **module** M over R is a set that adds, with ring members multiplying it from the left ([Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md)). An abelian group is a module over $`\mathbb{Z}`$.
- An **endomorphism** of M is a map from M to itself that keeps sums and the ring action. They form a ring $`\mathrm{End}_R(M)`$, multiplied by composing, usually noncommutative.
- M is **indecomposable** when it is not 0 and is not $`A \oplus B`$ with both A and B nonzero.
- The **length** $`\ell(M)`$ is the number of steps in a composition series: a chain of submodules from 0 to M where no step can be refined. Jordan-Holder makes the number well defined ([Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md)). $`\mathbb{Z}/12`$ has length 3, because 12 = 2 × 2 × 3.

A ring is **local** when its non-units form an ideal:

```math
R \text{ is local} \iff R \setminus R^{\times} \text{ is closed under addition} \iff R \setminus R^{\times} = J(R), \text{ a two-sided ideal}
```

**Read it aloud:** R is local exactly when adding two non-units never gives a unit, and then the non-units are the Jacobson radical.

Here $`J(R)`$ is the **Jacobson radical**, the meet of all maximal left ideals ([The Jacobson radical](07-jacobson-radical.md)). Commutative local rings are on [Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md).

**Fitting's lemma.** For an endomorphism f of a module M of finite length, and every $`n \ge \ell(M)`$:

```math
M = \ker f^n \oplus \mathrm{im}\, f^n, \qquad f \text{ nilpotent on } \ker f^n, \qquad f \text{ invertible on } \mathrm{im}\, f^n
```

**Read it aloud:** after enough repeats, the things f kills and the things f still reaches split M in two; f dies out on the first part and shuffles the second.

For doubling on $`\mathbb{Z}/12`$: $`\ker f^2 = \{0, 3, 6, 9\}`$ and $`\mathrm{im}\, f^2 = \{0, 4, 8\}`$.

**Krull-Schmidt.** If M has finite length and

```math
M = M_1 \oplus \cdots \oplus M_m = N_1 \oplus \cdots \oplus N_n \quad \text{with every } M_i, N_j \text{ indecomposable},
```

then $`m = n`$ and there is a reordering $`\sigma`$ with $`M_i \cong N_{\sigma(i)}`$ for every i.

**Read it aloud:** two splittings into unsplittable pieces have the same number of pieces, and the pieces match in pairs, up to isomorphism.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$, $`R^{\times}`$, $`e`$ | a ring; its units; an idempotent, $`e^2 = e`$ | $`\mathbb{Z}/4`$, units 1 and 3 | — |
| $`J(R)`$ | Jacobson radical, the meet of the maximal left ideals | $`\{0, 2\}`$ in $`\mathbb{Z}/4`$ | — |
| $`M`$, $`\ell(M)`$ | a module; its length | $`\mathbb{Z}/12`$, length 3 | more length, more room to split |
| $`f`$, $`f^n`$, $`u`$ | an endomorphism; f applied n times; a unit of the endomorphism ring | doubling; $`f^2`$ is times 4 | n past $`\ell(M)`$ changes nothing |
| $`\ker`$, $`\mathrm{im}`$ | what a map sends to 0; what it reaches | $`\ker f^2 = \{0, 3, 6, 9\}`$, $`\mathrm{im}\, f^2 = \{0, 4, 8\}`$ | kernels grow and images shrink with n |
| $`\mathrm{End}_R(M)`$ | the ring of endomorphisms | $`\mathrm{End}(\mathbb{Z}/4) = \mathbb{Z}/4`$ | — |
| $`\oplus`$, $`\cong`$, $`\langle x \rangle`$ | direct sum; isomorphic, the same up to renaming; the subgroup made by x | $`\mathbb{Z}/12 \cong \mathbb{Z}/4 \oplus \mathbb{Z}/3`$ | — |
| $`M_i`$, $`N_j`$, $`\sigma`$ | pieces of two splittings; the reordering that matches them | sizes 4, 2, 2 both times | — |
| $`p_1`$, $`\pi_j`$, $`\alpha`$, $`\beta`$, $`\gamma`$ | projections onto $`M_1`$, $`N_j`$; maps $`M_1 \to N_j \to M_1`$; the undo of $`\beta\alpha`$ | — | — |
| $`G`$, $`G[2]`$, $`2G`$, $`4G`$ | $`\mathbb{Z}/4 \oplus \mathbb{Z}/2 \oplus \mathbb{Z}/2`$; members with $`2x = 0`$; doubles; doubles of doubles | 16, 8, 2, 1 members | — |
| $`E_{ij}`$, $`M_2(\mathbb{Q})`$, $`T`$, $`L`$ | a single 1 at row i, column j; 2 by 2 rational matrices; their upper triangular part; L as in Step 1 | T is not local, L is | — |
| $`\mathbb{Z}/n`$, $`\mathbb{F}_2`$, $`I`$ | whole numbers mod n; the field {0, 1}; an ideal of $`\mathbb{Z}[\sqrt{-5}]`$ (Step 6) | $`I^2 = (2)`$ | — |

### When it holds

- **Local needs the sum test, not "few units".** $`\mathbb{Z}/6`$ has non-units 2 and 3, and 2 + 3 = 5 is a unit, so it is not local. Then $`\mathbb{Z}/6 = \mathbb{Z}/2 \oplus \mathbb{Z}/3`$ splits.
- **Fitting needs finite length.** On the integers $`\mathbb{Z}`$, doubling is neither nilpotent nor invertible, and $`\ker f^n = 0`$ while $`\mathrm{im}\, f^n = 2^n\mathbb{Z}`$ never settles. No split appears.
- **Fitting needs n large enough.** At n = 1 the kernel $`\{0, 6\}`$ of doubling sits inside its image, so they do not split $`\mathbb{Z}/12`$.
- **Krull-Schmidt needs local endomorphism rings.** Finite length supplies them. Without it, $`\mathbb{Z}[\sqrt{-5}]^2 \cong I \oplus I`$ splits two ways into different pieces.

---

## Why it works

### Step 0: in a local ring, if a sum is a unit, one of its terms is a unit

That sentence is the whole engine. The identity map of a piece $`M_1`$ can be written as a sum of maps that pass through the pieces $`N_1, \dots, N_n`$ of another splitting. The identity is a unit. If the endomorphism ring of $`M_1`$ is local, one of those terms is a unit. That term shows $`M_1`$ is a copy of some $`N_j`$.

Finite length is what makes the endomorphism ring local. Fitting's lemma turns "cannot be split" into "every map is nilpotent or invertible", and Step 3 shows that the nilpotent maps then add to nilpotent maps.

### Step 1: local rings, and why one side is enough

In a noncommutative ring an element can have an undo on one side only. So "local" could mean a unique maximal left ideal, a unique maximal right ideal, non-units closed under addition, or non-units forming an ideal. All four agree.

The key fact is this. In a ring where non-units add to non-units, an element with a left undo is a unit. Suppose $`ba = 1`$ but $`ab \ne 1`$. Then $`e = ab`$ satisfies $`e^2 = abab = ab = e`$: it is an **idempotent**. Also $`e \ne 0`$, since $`ab = 0`$ would give $`b = (ba)b = b(ab) = 0`$. An invertible idempotent is 1, so neither e nor $`1 - e`$ is a unit. Yet $`e + (1 - e) = 1`$, which breaks the sum test.

From there the non-units are a left ideal and a right ideal, and they contain every proper left or right ideal. So the non-units are the unique maximal left ideal, the unique maximal right ideal and $`J(R)`$ at once.

<details>
<summary>Detailed proof: the four meanings of "local" agree</summary>

Let N be the set of non-units of R.

(a) Unique maximal left ideal m implies N is an ideal. J(R) is the intersection of the maximal left ideals, so J(R) = m. Take a outside m. The left ideal Ra is not inside m, and every proper left ideal lies in a maximal one, so Ra = R and ba = 1 for some b. Now b is not in m, or else 1 = ba would be in m, which is two-sided because it is J(R). So cb = 1 for some c. Then

$`\displaystyle c = c(ba) = (cb)a = a,`$

so ab = 1 too and a is a unit. Hence N = m, a left ideal. It is also a right ideal, because J(R) is two-sided.

(b) N closed under addition implies N is the unique maximal left ideal. A left undo makes a unit, by the idempotent argument above. Take a in N and r in R. If ra were a unit u, then (u⁻¹r)a = 1, and a would be a unit. So N is a left ideal, proper since 1 is not in it. Every proper left ideal holds no unit, so lies inside N.

An ideal is closed under addition, so (a) and (b) close the loop. The mirror image of the argument brings in the unique maximal right ideal.

</details>

Two examples from this shelf:

- **A division ring** is local: its only non-unit is 0 ([Division rings](04-division-rings-wedderburn-and-frobenius.md)).
- **The house example T**, the upper triangular rational 2 by 2 matrices, is not local: $`E_{11}`$ and $`E_{22}`$ are non-units, and $`E_{11} + E_{22} = 1`$. The code repeats this over $`\mathbb{F}_2`$: 2 units, 6 non-units.

A genuinely noncommutative local ring: L, the 3 by 3 upper triangular matrices over $`\mathbb{F}_2`$ with one value a on the whole diagonal. Its 16 members split into 8 units (a = 1) and 8 non-units (a = 0). The non-units are the strictly upper triangular matrices, a two-sided ideal, and each cubes to 0. Yet $`E_{12}E_{23} = E_{13}`$ while $`E_{23}E_{12} = 0`$.

### Step 2: Fitting's lemma

Take an endomorphism f of M, of finite length. The kernels $`\ker f \subseteq \ker f^2 \subseteq \cdots`$ grow, and the images $`\mathrm{im}\, f \supseteq \mathrm{im}\, f^2 \supseteq \cdots`$ shrink. Each strict step changes the length by at least 1, and once a step is an equality every later step is too. So both chains stop changing by $`n = \ell(M)`$.

Fix such an n. Two short arguments split M.

1. **The parts meet only in 0.** Let x be in both. Then $`x = f^n(y)`$ and $`f^n(x) = 0`$, so $`f^{2n}(y) = 0`$. The kernels have stopped growing, so $`f^n(y) = 0`$, which is x.
2. **The parts fill M.** Take any z in M. The images have stopped shrinking, so $`f^n(z) = f^{2n}(y)`$ for some y. Then $`z - f^n(y)`$ is in $`\ker f^n`$, and $`z = (z - f^n(y)) + f^n(y)`$.

On $`\ker f^n`$, f is nilpotent by definition. On $`\mathrm{im}\, f^n`$, f is onto, since $`\mathrm{im}\, f^{n+1} = \mathrm{im}\, f^n`$. It is one-to-one there, since its kernel there lies in $`\ker f^n \cap \mathrm{im}\, f^n = 0`$.

For doubling on $`\mathbb{Z}/12`$ the chains stop at n = 2, below the length 3. Every map $`x \mapsto kx`$ splits $`\mathbb{Z}/12`$, with a nilpotent part of size 12, 4, 3 or 1. All 1024 endomorphisms of $`G = \mathbb{Z}/4 \oplus \mathbb{Z}/2 \oplus \mathbb{Z}/2`$ split it too: 192 automorphisms, 128 nilpotent maps, and 704 maps with both parts nonzero.

### Step 3: an indecomposable module of finite length has a local endomorphism ring

Let M be indecomposable of finite length, and f an endomorphism. Fitting splits M into $`\ker f^n`$ and $`\mathrm{im}\, f^n`$. One part must be 0. So f is nilpotent or invertible, with nothing in between.

Now check the sum test. Let f and g be non-units, so both are nilpotent. Suppose $`f + g = u`$ is a unit. Then $`u^{-1}f + u^{-1}g = 1`$. The map $`u^{-1}f`$ is not one-to-one, because f is not, so it is nilpotent. Then $`u^{-1}g = 1 - u^{-1}f`$ has the undo $`1 + u^{-1}f + (u^{-1}f)^2 + \cdots`$, a finite sum. But $`u^{-1}g`$ is not one-to-one either. That contradiction shows f + g is a non-unit. So $`\mathrm{End}(M)`$ is local.

For $`\mathbb{Z}/4`$: $`\mathrm{End}(\mathbb{Z}/4) = \mathbb{Z}/4`$, the maps $`x \mapsto kx`$. The units are 1 and 3, the non-units 0 and 2, and these are exactly the nilpotents. 2 + 2 = 0 stays a non-unit.

The converse also holds: if M splits as $`A \oplus B`$, the projections onto A and onto B are non-units that add to 1. For $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$ the endomorphism ring is the 2 by 2 matrices over $`\mathbb{F}_2`$: 6 units, 10 non-units, and $`E_{11} + E_{22} = 1`$.

### Step 4: Krull-Schmidt, by exchanging one piece at a time

Some splitting into indecomposables always exists: split while possible, and the length drops each time. For uniqueness, take two splittings $`M = M_1 \oplus \cdots \oplus M_m = N_1 \oplus \cdots \oplus N_n`$.

Let $`p_1`$ project M onto $`M_1`$ and $`\pi_j`$ project it onto $`N_j`$. Because $`\pi_1 + \cdots + \pi_n`$ is the identity of M, the identity of $`M_1`$ is

```math
1_{M_1} = \sum_{j=1}^{n} p_1\, \pi_j \big|_{M_1}.
```

**Read it aloud:** send $`M_1`$ into each $`N_j`$ and back; the n round trips add up to doing nothing.

$`\mathrm{End}(M_1)`$ is local by Step 3, so by Step 0 one round trip $`\beta\alpha`$ is a unit, with $`\alpha = \pi_j|_{M_1}`$ from $`M_1`$ to $`N_j`$ and $`\beta = p_1|_{N_j}`$ back. That forces $`M_1 \cong N_j`$, and lets $`N_j`$ replace $`M_1`$ in the first splitting. Then cancel and repeat.

<details>
<summary>Detailed proof: the exchange and the induction on m</summary>

Since βα is an automorphism of M₁, α is one-to-one and splits: N_j = α(M₁) ⊕ ker(γβ), where γ is the inverse of βα. Indeed, for y in N_j,

$`\displaystyle y = \alpha\gamma\beta(y) + \big(y - \alpha\gamma\beta(y)\big),`$

the second term is killed by γβ, and the two parts meet only in 0. N_j is indecomposable and α(M₁) is not 0, so ker(γβ) = 0 and α is onto. So α is an isomorphism, and then β = (βα)α⁻¹ is one too.

Exchange: write M' = M₂ ⊕ ⋯ ⊕ M_m, the kernel of p₁. The restriction of p₁ to N_j is β, an isomorphism onto M₁. So N_j ∩ M' = 0, and N_j + M' = M, because p₁(N_j) = M₁. Hence

$`\displaystyle M = N_j \oplus M_2 \oplus \cdots \oplus M_m.`$

Cancel: dividing M by N_j gives two descriptions of one module,

$`\displaystyle M_2 \oplus \cdots \oplus M_m \;\cong\; M / N_j \;\cong\; \bigoplus_{k \ne j} N_k.`$

By induction on m (for m = 1, an indecomposable module has one piece), m − 1 = n − 1 and the remaining pieces match in pairs.

</details>

For $`G = \mathbb{Z}/4 \oplus \mathbb{Z}/2 \oplus \mathbb{Z}/2`$ the code takes two roads to the pieces:

- **Search every splitting.** G has 27 subgroups, and 11 are indecomposable; all 11 are cyclic. There are 48 sets of indecomposable subgroups that build G, and each has sizes 4, 2, 2. One of them is $`\langle(1,0,0)\rangle \oplus \langle(2,1,0)\rangle \oplus \langle(0,1,1)\rangle`$, where $`\langle x \rangle`$ is the subgroup made by x.
- **Read the sizes off two maps.** $`G[2]`$, the members with $`2x = 0`$, has 8 = 2³ members, so there are 3 cyclic pieces. $`2G`$, the doubles, has 2 members, so exactly one piece has size 4 or more. $`4G`$ has 1 member, so none has size 8.

### Step 5: infinite sums, and the same theorem for groups

**Krull-Schmidt-Azumaya** (stated, proof in Facchini, chapter 2): if $`M = \bigoplus_{i \in A} M_i = \bigoplus_{j \in B} N_j`$, possibly infinite sums, and every $`M_i`$ has a local endomorphism ring, and every $`N_j`$ is indecomposable, then there is a one-to-one match $`\sigma`$ from A onto B with $`M_i \cong N_{\sigma(i)}`$. Finite length is one way to get local endomorphism rings. Pieces of any size work, as long as each has a local endomorphism ring.

**Krull-Remak-Schmidt for finite groups.** A finite group is a direct product of indecomposable groups, in the sense of [Direct products](../../03-Algebra/08-Groups/07-direct-products.md), and the factors are unique up to order and isomorphism: stated here, not proved in full. The proof follows this card's, with normal endomorphisms (maps that commute with every inner automorphism) in place of module maps. But for two of them, f and g, the map $`x \mapsto f(x)g(x)`$ need not be an endomorphism, so they form no ring, and the sum test is applied only to sums that are endomorphisms. The group need not be commutative.

### Step 6: without finite length, uniqueness fails

Let $`R = \mathbb{Z}[\sqrt{-5}]`$ and $`I = (2, 1 + \sqrt{-5})`$, the prime over 2 from [Class groups](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/05-class-groups-and-the-minkowski-bound.md).

- **I is not R.** An isomorphism from R onto I would send 1 to a single generator of I. Such a generator would have norm $`a^2 + 5b^2 = 2`$, since R/I has 2 elements and a generator's norm counts the classes modulo its ideal. No whole numbers a, b give that.
- **Both are indecomposable.** In a domain, two nonzero ideals A and B always meet: a nonzero a in A and b in B give ab in both.
- **Yet $`R \oplus R \cong I \oplus I`$.** The matrix with rows $`(1 + \sqrt{-5}, 2)`$ and $`(2, 1 - \sqrt{-5})`$ has entries in I and determinant $`(1 + \sqrt{-5})(1 - \sqrt{-5}) - 2 \times 2 = 6 - 4 = 2`$. It sends $`(r, s)`$ to $`(r(1 + \sqrt{-5}) + 2s,\; 2r + s(1 - \sqrt{-5}))`$. Its inverse is the adjugate matrix divided by 2, and it lands back in $`R \oplus R`$ because $`I^2 = (2)`$.

This is one case of Steinitz's rule for ideals of a Dedekind domain, $`I \oplus J \cong R \oplus IJ`$, with $`J = I`$; stated here, not proved. The ideal arithmetic behind it, $`(2) = I^2`$, is on [Ideals factor uniquely even where numbers do not](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/04-ideals-and-unique-factorisation-in-dedekind-domains.md). What broke is Step 3. R has infinite length, as $`R \supset 2R \supset 4R \supset \cdots`$ never stops. And $`\mathrm{End}(R) = R`$ is not local: 3 and −2 are non-units, since their norms 9 and 4 are not 1 and a unit has norm 1, yet 3 + (−2) = 1.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the two clocks inside $`\mathbb{Z}/12`$ | multiples of 3; multiples of 4 | {0, 3, 6, 9} and {0, 4, 8} |
| $`f = `$ doubling, n = 1 | kernel: 2x = 0 mod 12; image: even hours | {0, 6} and {0, 2, 4, 6, 8, 10}, overlap {0, 6} |
| n = 2, $`f^2 = `$ times 4 | kernel: 4x = 0 mod 12; image: multiples of 4 | {0, 3, 6, 9} and {0, 4, 8}, overlap {0} |
| n = 3, $`f^3 = `$ times 8 | 8 = 2 × 4, same kernel and image | stable from n = 2 |
| f on the kernel | 3 → 6 → 12 = 0 | nilpotent |
| f on the image | 4 → 8 → 16 = 4 | invertible, $`f^2 = 1`$ there |
| Fitting's split | 4 × 3 = 12 members, meeting only in 0 | $`\mathbb{Z}/12 = \mathbb{Z}/4 \oplus \mathbb{Z}/3`$ |
| $`\mathrm{End}(\mathbb{Z}/4)`$ non-units | 0, 2; 2 + 2 = 4 = 0 | closed: **local** |
| pieces of G | $`\lvert G[2] \rvert = 8 = 2^3`$, $`\lvert 2G \rvert = 2`$, $`\lvert 4G \rvert = 1`$ | **sizes 4, 2, 2 in all 48 splittings** |

Doubling separates the hours it wipes out from the hours it only shuffles, and the same split, applied inside each piece, pins the pieces of G down to 4, 2 and 2.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Stop Fitting at n = 1 | kernel {0, 6} and image share {0, 6} | the chains had not settled; n must reach the length |
| Use a decomposable piece, $`\mathbb{Z}/2 \oplus \mathbb{Z}/2`$ | non-units $`E_{11}`$, $`E_{22}`$ add to the unit `[[1, 0], [0, 1]]` | its endomorphism ring is not local, so Step 0 fails |
| Drop finite length: $`\mathbb{Z}[\sqrt{-5}]`$ | $`R \oplus R \cong I \oplus I`$ with I not R; no element of norm 2 | $`\mathrm{End}(R) = R`$ is not local, 3 + (−2) = 1 |

The code prints all three.

---

## Code, from first principles, and it actually runs

The code searches everything in full, with nothing imported, on two independent roads to the pieces of G: every splitting into indecomposable subgroups by brute force, against the sizes of $`G[2]`$, $`2G`$ and $`4G`$. The 48 splittings are also counted by orbits: the 192 automorphisms carry any splitting to any other, and 2 × 2 of them fix each one, so 192 / 4 = 48. It also runs Fitting's split on all 1024 endomorphisms of G, lists units and non-units in five rings, and checks the $`\mathbb{Z}[\sqrt{-5}]`$ map by exact round trips on a basis.

### Python

```python
# Local rings and Krull-Schmidt -- the check behind the card.  Nothing is
# imported.  Every group, ring and map here is finite or exact, and is searched
# in full: Fitting's split on Z/12 and on all 1024 maps of G = Z/4 + Z/2 + Z/2,
# local and non-local endomorphism rings, every way to split G, and the
# failure over Z[sqrt(-5)], where modules have infinite length.
def fitting(f, elems, zero):         # f as a dict; returns n, kernel and image of f^n
    g, n = dict((x, x) for x in elems), 0
    while True:
        g, n = dict((x, f[g[x]]) for x in elems), n + 1
        g2 = dict((x, g[g[x]]) for x in elems)
        ker, im = sorted(x for x in elems if g[x] == zero), sorted(set(g.values()))
        if ker == sorted(x for x in elems if g2[x] == zero) and im == sorted(set(g2.values())):
            return n, ker, im
Z12 = list(range(12))
dbl = dict((x, 2 * x % 12) for x in Z12)
print("Fitting on Z/12 = Z/4 + Z/3, f(x) = 2x; Z/4 sits as [0, 3, 6, 9], Z/3 as [0, 4, 8]")
for k in (1, 2, 3):
    fk = dict((x, pow(2, k) * x % 12) for x in Z12)
    ker, im = sorted(x for x in Z12 if fk[x] == 0), sorted(set(fk.values()))
    print(f"f^{k} = {pow(2, k) % 12}x: kernel {ker}, image {im}, overlap {sorted(set(ker) & set(im))}")
n2, ker2, im2 = fitting(dbl, Z12, 0)
print(f"stable from n = {n2}: f on the kernel 3 -> {dbl[3]} -> {dbl[dbl[3]]}; on the image 4 -> {dbl[4]} -> {dbl[8]}")
sizes = [(k, len(fitting(dict((x, k * x % 12) for x in Z12), Z12, 0)[1])) for k in Z12]
print("all 12 maps x -> kx, size of the nilpotent part:", " ".join(f"{k}:{s}" for k, s in sizes))
chain = lambda n: max((1 + chain(d) for d in range(1, n) if n % d == 0), default=0)  # subgroups of Z/n <-> divisors
print(f"length of Z/12: the longest chain of subgroups 0 < ... < Z/12 has {chain(12)} steps (12 = 2 x 2 x 3)")
G = [(a, b, c) for a in range(4) for b in range(2) for c in range(2)]
O = (0, 0, 0)
def add(x, y):
    return ((x[0] + y[0]) % 4, (x[1] + y[1]) % 2, (x[2] + y[2]) % 2)
def span(gens):
    s, grow = {O}, True
    while grow:
        new = set(add(x, g) for x in s for g in gens) | s
        grow, s = len(new) > len(s), new
    return frozenset(s)
subs = sorted(set(span([x, y, z]) for x in G for y in G for z in G), key=len)
def splits(H):                       # H = A + B with A, B nonzero, A & B = 0
    return any(len(A) * len(B) == len(H) and A & B == {O} and A < H and B < H
               for A in subs for B in subs if len(A) > 1 and len(B) > 1)
indec = [H for H in subs if len(H) > 1 and not splits(H)]
cyclic = all(any(span([h]) == H for h in H) for H in indec)
yn = lambda c: "yes" if c else "no"
decs, k = [], len(indec)
def search(start, chosen, order):    # road one: every set of indecomposables that builds G
    if order == 16 and len(span([h for H in chosen for h in H])) == 16:
        decs.append(sorted((len(H) for H in chosen), reverse=True))
    for i in range(start, k):
        if order * len(indec[i]) <= 16:
            search(i + 1, chosen + [indec[i]], order * len(indec[i]))
search(0, [], 1)
print(f"G = Z/4 + Z/2 + Z/2: {len(G)} elements, {len(subs)} subgroups, {k} indecomposable, all cyclic: {yn(cyclic)}")
print(f"ways to split G into indecomposables: {len(decs)}; piece orders {decs[0]} in every one: {yn(all(d == decs[0] for d in decs))}")
alt = [span([(1, 0, 0)]), span([(2, 1, 0)]), span([(0, 1, 1)])]
print(f"one of them: <(1,0,0)> + <(2,1,0)> + <(0,1,1)>, orders {[len(H) for H in alt]}, "
      f"builds G: {yn(len(span([h for H in alt for h in H])) == 16)}")
two = lambda x: add(x, x)
g2, twoG = [x for x in G if two(x) == O], set(two(x) for x in G)
fourG = set(two(two(x)) for x in G)
print(f"road two, sizes: |G[2]| = {len(g2)} so 3 pieces; |2G| = {len(twoG)} so 1 piece of order 4 or more; |4G| = {len(fourG)}")
times = lambda n, x: ((n * x[0]) % 4, (n * x[1]) % 2, (n * x[2]) % 2)
count, allok = [0, 0, 0], True
for u in G:
    for v in g2:
        for w in g2:
            f = dict((x, add(add(times(x[0], u), times(x[1], v)), times(x[2], w))) for x in G)
            _, ker, im = fitting(f, G, O)
            fi = sorted(f[x] for x in im)
            allok &= len(ker) * len(im) == 16 and set(ker) & set(im) == {O} and fi == im
            count[0 if len(ker) == 1 else 1 if len(im) == 1 else 2] += 1
print(f"endomorphisms of G: {len(G) * len(g2) ** 2}; automorphisms {count[0]}, nilpotent {count[1]}, split both ways {count[2]}; "
      f"kernel + image = G every time: {yn(allok)}; splittings again, by orbits: {count[0]} / (2 x 2) = {count[0] // 4}")
units4 = [a for a in range(4) if any(a * b % 4 == 1 for b in range(4))]
non4 = [a for a in range(4) if a not in units4]
nilp4 = [a for a in range(4) if pow(a, 4, 4) == 0]
print(f"End(Z/4) = Z/4: units {units4}, non-units {non4} = nilpotents {nilp4}, 2 + 2 = {(2 + 2) % 4}, "
      f"closed: {yn(all((a + b) % 4 in non4 for a in non4 for b in non4))}")
non6 = [a for a in range(6) if all(a * b % 6 != 1 for b in range(6))]
print(f"Z/6: non-units {non6}; 2 + 3 = {(2 + 3) % 6}, a unit: {yn((2 + 3) % 6 not in non6)}, so Z/6 is not local")
def mm(X, Y, n):                     # n by n matrices over F_2, as tuples of rows
    return tuple(tuple(sum(X[i][t] * Y[t][j] for t in range(n)) % 2 for j in range(n)) for i in range(n))
def madd(X, Y):
    return tuple(tuple((a + b) % 2 for a, b in zip(r, s)) for r, s in zip(X, Y))
def local(ring, n):
    one = tuple(tuple(int(i == j) for j in range(n)) for i in range(n))
    units = [X for X in ring if any(mm(X, Y, n) == one for Y in ring)]
    non = [X for X in ring if X not in units]
    ideal = all(madd(X, Y) in non and mm(X, R, n) in non and mm(R, X, n) in non
                for X in non for Y in non for R in ring)
    return len(units), len(non), ideal
ml = lambda X: [list(r) for r in X]
lr = lambda t: f"units {t[0]}, non-units {t[1]}, non-units an ideal: {yn(t[2])}"
M2 = [((a, b), (c, d)) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
L = [((a, b, c), (0, a, d), (0, 0, a)) for a in range(2) for b in range(2) for c in range(2) for d in range(2)]
T2 = [X for X in M2 if X[1][0] == 0]
E11, E22 = ((1, 0), (0, 0)), ((0, 0), (0, 1))
print(f"End(Z/2 + Z/2) = 2 by 2 over F_2: {lr(local(M2, 2))}; E11 + E22 = {ml(madd(E11, E22))}")
print(f"T over F_2, upper triangular: {lr(local(T2, 2))}")
print(f"L, 3 by 3 over F_2 with equal diagonal: {lr(local(L, 3))}")
E12, E23 = ((0, 1, 0), (0, 0, 0), (0, 0, 0)), ((0, 0, 0), (0, 0, 1), (0, 0, 0))
nilL = all(mm(mm(X, X, 3), X, 3) == ((0,) * 3,) * 3 for X in L if X[0][0] == 0)
print(f"in L: E12 E23 = {ml(mm(E12, E23, 3))}, E23 E12 = {ml(mm(E23, E12, 3))}; every non-unit cubes to 0: {yn(nilL)}")
def qm(x, y):                        # (a, b) is a + b sqrt(-5)
    return (x[0] * y[0] - 5 * x[1] * y[1], x[0] * y[1] + x[1] * y[0])
def qa(*xs):
    return (sum(x[0] for x in xs), sum(x[1] for x in xs))
s, t, sb, two_ = (1, 1), (2, 0), (1, -1), (2, 0)
nrm = lambda x: x[0] ** 2 + 5 * x[1] ** 2           # the norm a^2 + 5b^2; a unit has norm 1
norm2 = [(a, b) for a in range(-3, 4) for b in range(-3, 4) if nrm((a, b)) == 2]
Imod2 = {tuple(c % 2 for c in qm(s, (a, b))) for a in range(2) for b in range(2)}   # I mod 2R, as R = Z + Z sqrt(-5)
sq = [qm(t, t), qm(t, s), qm(s, s)]
print(f"Z[sqrt(-5)], I = (2, 1 + sqrt(-5)): R/I has 4 / {len(Imod2)} = {4 // len(Imod2)} elements; elements of norm 2 = {norm2}, so I is not principal")
print(f"I^2 generators 4, 2 + 2sqrt(-5), -4 + 2sqrt(-5): {sq}; 2 = {qa(sq[1], qm((-1, 0), sq[2]), qm((-1, 0), sq[0]))}")
det = qa(qm(s, sb), qm((-1, 0), qm(t, t)))
print(f"matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]]: determinant {qm(s, sb)} - {qm(t, t)} = {det}")
def phi(r, u):                       # R + R -> I + I, matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]], det 2
    return qa(qm(r, s), qm(u, t)), qa(qm(r, two_), qm(u, sb))
def psi(x, y):                       # the inverse, halving at the end
    p, q = qa(qm(x, sb), qm(y, (-2, 0))), qa(qm(x, (-2, 0)), qm(y, s))
    assert all(c % 2 == 0 for c in p + q)
    return (p[0] // 2, p[1] // 2), (q[0] // 2, q[1] // 2)
Rb = [((1, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 0), (1, 0)), ((0, 0), (0, 1))]
Ib = [(t, (0, 0)), (s, (0, 0)), ((0, 0), t), ((0, 0), s)]
back = all(psi(*phi(*v)) == v for v in Rb) and all(phi(*psi(*v)) == v for v in Ib)
print(f"R + R -> I + I: (1, 0) -> {phi((1, 0), (0, 0))}, (0, 1) -> {phi((0, 0), (1, 0))}; "
      f"inverse lands in R + R, both round trips the identity: {yn(back)}")
print(f"End(R) = R is not local: 3 and -2 have norms {nrm((3, 0))} and {nrm((-2, 0))}, not 1, so are non-units; 3 + (-2) = {3 - 2}")
f1 = sorted(x for x in Z12 if dbl[x] == 0)
print(f"mistake 1, stop at n = 1: kernel {f1} and image share {sorted(set(f1) & set(dbl.values()))}, not a split")
print(f"mistake 2, a decomposable piece: Z/2 + Z/2 has non-units E11, E22 adding to the unit {ml(madd(E11, E22))}")
print(f"mistake 3, infinite length: R + R = I + I with I not R, since norm-2 elements = {norm2}")
assert ker2 == [0, 3, 6, 9] and im2 == [0, 4, 8] and n2 == 2                        # Fitting by hand
assert sorted(set(s for _, s in sizes)) == [1, 3, 4, 12] and allok                  # every map splits
assert decs and all(d == [4, 2, 2] for d in decs) and len(decs[0]) == len(g2).bit_length() - 1  # two roads
assert cyclic and len(twoG) == 2 and len(fourG) == 1 and non4 == nilp4 == [0, 2]
assert nilL and local(L, 3) == (8, 8, True) and not local(M2, 2)[2] and not local(T2, 2)[2]
assert det == (2, 0) and norm2 == [] and all(c % 2 == 0 for x in sq for c in x) and back
assert count == [192, 128, 704] and len(decs) == 48 == count[0] // 4   # orbit count: |Aut G| / (2 x 2)
assert chain(12) == 3 and non6 == [0, 2, 3, 4] and 4 // len(Imod2) == 2 and nrm((3, 0)) == 9 and nrm((-2, 0)) == 4
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Fitting on Z/12 = Z/4 + Z/3, f(x) = 2x; Z/4 sits as [0, 3, 6, 9], Z/3 as [0, 4, 8]
f^1 = 2x: kernel [0, 6], image [0, 2, 4, 6, 8, 10], overlap [0, 6]
f^2 = 4x: kernel [0, 3, 6, 9], image [0, 4, 8], overlap [0]
f^3 = 8x: kernel [0, 3, 6, 9], image [0, 4, 8], overlap [0]
stable from n = 2: f on the kernel 3 -> 6 -> 0; on the image 4 -> 8 -> 4
all 12 maps x -> kx, size of the nilpotent part: 0:12 1:1 2:4 3:3 4:4 5:1 6:12 7:1 8:4 9:3 10:4 11:1
length of Z/12: the longest chain of subgroups 0 < ... < Z/12 has 3 steps (12 = 2 x 2 x 3)
G = Z/4 + Z/2 + Z/2: 16 elements, 27 subgroups, 11 indecomposable, all cyclic: yes
ways to split G into indecomposables: 48; piece orders [4, 2, 2] in every one: yes
one of them: <(1,0,0)> + <(2,1,0)> + <(0,1,1)>, orders [4, 2, 2], builds G: yes
road two, sizes: |G[2]| = 8 so 3 pieces; |2G| = 2 so 1 piece of order 4 or more; |4G| = 1
endomorphisms of G: 1024; automorphisms 192, nilpotent 128, split both ways 704; kernel + image = G every time: yes; splittings again, by orbits: 192 / (2 x 2) = 48
End(Z/4) = Z/4: units [1, 3], non-units [0, 2] = nilpotents [0, 2], 2 + 2 = 0, closed: yes
Z/6: non-units [0, 2, 3, 4]; 2 + 3 = 5, a unit: yes, so Z/6 is not local
End(Z/2 + Z/2) = 2 by 2 over F_2: units 6, non-units 10, non-units an ideal: no; E11 + E22 = [[1, 0], [0, 1]]
T over F_2, upper triangular: units 2, non-units 6, non-units an ideal: no
L, 3 by 3 over F_2 with equal diagonal: units 8, non-units 8, non-units an ideal: yes
in L: E12 E23 = [[0, 0, 1], [0, 0, 0], [0, 0, 0]], E23 E12 = [[0, 0, 0], [0, 0, 0], [0, 0, 0]]; every non-unit cubes to 0: yes
Z[sqrt(-5)], I = (2, 1 + sqrt(-5)): R/I has 4 / 2 = 2 elements; elements of norm 2 = [], so I is not principal
I^2 generators 4, 2 + 2sqrt(-5), -4 + 2sqrt(-5): [(4, 0), (2, 2), (-4, 2)]; 2 = (2, 0)
matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]]: determinant (6, 0) - (4, 0) = (2, 0)
R + R -> I + I: (1, 0) -> ((1, 1), (2, 0)), (0, 1) -> ((2, 0), (1, -1)); inverse lands in R + R, both round trips the identity: yes
End(R) = R is not local: 3 and -2 have norms 9 and 4, not 1, so are non-units; 3 + (-2) = 1
mistake 1, stop at n = 1: kernel [0, 6] and image share [0, 6], not a split
mistake 2, a decomposable piece: Z/2 + Z/2 has non-units E11, E22 adding to the unit [[1, 0], [0, 1]]
mistake 3, infinite length: R + R = I + I with I not R, since norm-2 elements = []
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Local rings and Krull-Schmidt -- the same check as the Python, in Rust.  No
// crates.  Every group, ring and map is finite or exact and searched in full.
// G = Z/4 + Z/2 + Z/2 is stored as 0..16, element (a, b, c) at 4a + 2b + c, and
// a subgroup is a 16-bit mask of the elements it holds.
type Q = (i64, i64); // (a, b) is a + b sqrt(-5)
type M = Vec<Vec<i32>>; // a matrix over F_2
fn fitting(f: &[usize], zero: usize) -> (usize, Vec<usize>, Vec<usize>) {
    let all: Vec<usize> = (0..f.len()).collect();
    let (mut g, mut n) = (all.clone(), 0);
    let ki = |h: &Vec<usize>| -> (Vec<usize>, Vec<usize>) {
        let ker: Vec<usize> = all.iter().cloned().filter(|&x| h[x] == zero).collect();
        let mut im: Vec<usize> = h.clone(); im.sort(); im.dedup(); (ker, im) };
    loop {
        g = all.iter().map(|&x| f[g[x]]).collect(); n += 1;
        let g2: Vec<usize> = all.iter().map(|&x| g[g[x]]).collect();
        let (k1, i1) = ki(&g); if (k1.clone(), i1.clone()) == ki(&g2) { return (n, k1, i1); }
    }
}
fn add(x: usize, y: usize) -> usize { ((x / 4 + y / 4) % 4) * 4 + (((x / 2) % 2 + (y / 2) % 2) % 2) * 2 + (x % 2 + y % 2) % 2 }
fn times(n: usize, x: usize) -> usize { ((n * (x / 4)) % 4) * 4 + ((n * ((x / 2) % 2)) % 2) * 2 + (n * (x % 2)) % 2 }
fn span(gens: &[usize]) -> u32 {
    let mut s: u32 = 1;
    loop { let mut t = s;
        for x in 0..16 { if s >> x & 1 == 1 { for &g in gens { t |= 1 << add(x, g); } } }
        if t == s { return s; } s = t; }
}
fn sz(h: u32) -> usize { h.count_ones() as usize }
fn yn(c: bool) -> &'static str { if c { "yes" } else { "no" } }
fn search(indec: &[u32], start: usize, chosen: &mut Vec<u32>, order: usize, decs: &mut Vec<Vec<usize>>) {
    if order == 16 {
        let gens: Vec<usize> = (0..16).filter(|&x| chosen.iter().any(|&h| h >> x & 1 == 1)).collect();
        if sz(span(&gens)) == 16 { let mut d: Vec<usize> = chosen.iter().map(|&h| sz(h)).collect(); d.sort(); d.reverse(); decs.push(d); } }
    for i in start..indec.len() { if order * sz(indec[i]) <= 16 {
        chosen.push(indec[i]); search(indec, i + 1, chosen, order * sz(indec[i]), decs); chosen.pop(); } }
}
fn mm(x: &M, y: &M) -> M { let n = x.len();
    (0..n).map(|i| (0..n).map(|j| (0..n).map(|t| x[i][t] * y[t][j]).sum::<i32>() % 2).collect()).collect() }
fn madd(x: &M, y: &M) -> M { x.iter().zip(y).map(|(r, s)| r.iter().zip(s).map(|(a, b)| (a + b) % 2).collect()).collect() }
fn local(ring: &[M]) -> (usize, usize, bool) { let n = ring[0].len();
    let one: M = (0..n).map(|i| (0..n).map(|j| (i == j) as i32).collect()).collect();
    let units: Vec<&M> = ring.iter().filter(|x| ring.iter().any(|y| mm(x, y) == one)).collect();
    let non: Vec<&M> = ring.iter().filter(|x| !units.contains(x)).collect();
    let ideal = non.iter().all(|x| non.iter().all(|y| non.contains(&&madd(x, y)))
        && ring.iter().all(|r| non.contains(&&mm(x, r)) && non.contains(&&mm(r, x))));
    (units.len(), non.len(), ideal) }
fn lr(t: (usize, usize, bool)) -> String { format!("units {}, non-units {}, non-units an ideal: {}", t.0, t.1, yn(t.2)) }
fn qm(x: Q, y: Q) -> Q { (x.0 * y.0 - 5 * x.1 * y.1, x.0 * y.1 + x.1 * y.0) }
fn qa(xs: &[Q]) -> Q { (xs.iter().map(|x| x.0).sum(), xs.iter().map(|x| x.1).sum()) }
const S: Q = (1, 1); const T: Q = (2, 0); const SB: Q = (1, -1);
fn phi(r: Q, u: Q) -> (Q, Q) { (qa(&[qm(r, S), qm(u, T)]), qa(&[qm(r, T), qm(u, SB)])) }
fn psi(x: Q, y: Q) -> (Q, Q) { let p = qa(&[qm(x, SB), qm(y, (-2, 0))]); let q = qa(&[qm(x, (-2, 0)), qm(y, S)]);
    assert!([p.0, p.1, q.0, q.1].iter().all(|c| c % 2 == 0)); ((p.0 / 2, p.1 / 2), (q.0 / 2, q.1 / 2)) }
fn main() {
    let z12: Vec<usize> = (0..12).collect();
    let dbl: Vec<usize> = z12.iter().map(|x| 2 * x % 12).collect();
    println!("Fitting on Z/12 = Z/4 + Z/3, f(x) = 2x; Z/4 sits as [0, 3, 6, 9], Z/3 as [0, 4, 8]");
    for k in 1..4u32 { let m = 2usize.pow(k) % 12;
        let ker: Vec<usize> = z12.iter().cloned().filter(|x| m * x % 12 == 0).collect();
        let mut im: Vec<usize> = z12.iter().map(|x| m * x % 12).collect(); im.sort(); im.dedup();
        let ov: Vec<usize> = ker.iter().cloned().filter(|x| im.contains(x)).collect();
        println!("f^{} = {}x: kernel {:?}, image {:?}, overlap {:?}", k, m, ker, im, ov); }
    let (n2, ker2, im2) = fitting(&dbl, 0);
    println!("stable from n = {}: f on the kernel 3 -> {} -> {}; on the image 4 -> {} -> {}", n2, dbl[3], dbl[dbl[3]], dbl[4], dbl[8]);
    let sizes: Vec<(usize, usize)> = (0..12).map(|k| (k, fitting(&z12.iter().map(|x| k * x % 12).collect::<Vec<_>>(), 0).1.len())).collect();
    println!("all 12 maps x -> kx, size of the nilpotent part: {}", sizes.iter().map(|(k, s)| format!("{}:{}", k, s)).collect::<Vec<_>>().join(" "));
    fn chain(n: usize) -> usize { (1..n).filter(|d| n % d == 0).map(|d| 1 + chain(d)).max().unwrap_or(0) } // subgroups of Z/n <-> divisors
    println!("length of Z/12: the longest chain of subgroups 0 < ... < Z/12 has {} steps (12 = 2 x 2 x 3)", chain(12));
    let mut subs: Vec<u32> = Vec::new();
    for x in 0..16 { for y in 0..16 { for z in 0..16 { let h = span(&[x, y, z]); if !subs.contains(&h) { subs.push(h); } } } }
    subs.sort_by_key(|&h| sz(h));
    let splits = |h: u32| subs.iter().any(|&a| subs.iter().any(|&b| sz(a) > 1 && sz(b) > 1 && sz(a) * sz(b) == sz(h)
        && a & b == 1 && a & h == a && b & h == b && a != h && b != h));
    let indec: Vec<u32> = subs.iter().cloned().filter(|&h| sz(h) > 1 && !splits(h)).collect();
    let cyclic = indec.iter().all(|&h| (0..16).any(|x| h >> x & 1 == 1 && span(&[x]) == h));
    let mut decs: Vec<Vec<usize>> = Vec::new();
    search(&indec, 0, &mut Vec::new(), 1, &mut decs);
    println!("G = Z/4 + Z/2 + Z/2: 16 elements, {} subgroups, {} indecomposable, all cyclic: {}", subs.len(), indec.len(), yn(cyclic));
    println!("ways to split G into indecomposables: {}; piece orders {:?} in every one: {}", decs.len(), decs[0], yn(decs.iter().all(|d| *d == decs[0])));
    let alt = [span(&[4]), span(&[10]), span(&[3])];
    let ag: Vec<usize> = (0..16).filter(|&x| alt.iter().any(|&h| h >> x & 1 == 1)).collect();
    println!("one of them: <(1,0,0)> + <(2,1,0)> + <(0,1,1)>, orders {:?}, builds G: {}", alt.iter().map(|&h| sz(h)).collect::<Vec<_>>(), yn(sz(span(&ag)) == 16));
    let g2: Vec<usize> = (0..16).filter(|&x| add(x, x) == 0).collect();
    let mut two_g: Vec<usize> = (0..16).map(|x| add(x, x)).collect(); two_g.sort(); two_g.dedup();
    let mut four_g: Vec<usize> = (0..16).map(|x| add(add(x, x), add(x, x))).collect(); four_g.sort(); four_g.dedup();
    println!("road two, sizes: |G[2]| = {} so 3 pieces; |2G| = {} so 1 piece of order 4 or more; |4G| = {}", g2.len(), two_g.len(), four_g.len());
    let (mut count, mut allok) = ([0usize; 3], true);
    for u in 0..16 { for &v in &g2 { for &w in &g2 {
        let f: Vec<usize> = (0..16).map(|x| add(add(times(x / 4, u), times((x / 2) % 2, v)), times(x % 2, w))).collect();
        let (_, ker, im) = fitting(&f, 0);
        let mut fi: Vec<usize> = im.iter().map(|&x| f[x]).collect(); fi.sort();
        allok &= ker.len() * im.len() == 16 && ker.iter().filter(|x| im.contains(x)).count() == 1 && fi == im;
        count[if ker.len() == 1 { 0 } else if im.len() == 1 { 1 } else { 2 }] += 1; } } }
    println!("endomorphisms of G: {}; automorphisms {}, nilpotent {}, split both ways {}; kernel + image = G every time: {}; splittings again, by orbits: {} / (2 x 2) = {}",
        16 * g2.len() * g2.len(), count[0], count[1], count[2], yn(allok), count[0], count[0] / 4);
    let units4: Vec<i32> = (0..4).filter(|a| (0..4).any(|b| a * b % 4 == 1)).collect();
    let non4: Vec<i32> = (0..4).filter(|a| !units4.contains(a)).collect();
    let nilp4: Vec<i32> = (0..4).filter(|&a: &i32| a.pow(4) % 4 == 0).collect();
    println!("End(Z/4) = Z/4: units {:?}, non-units {:?} = nilpotents {:?}, 2 + 2 = {}, closed: {}", units4, non4, nilp4, (2 + 2) % 4,
        yn(non4.iter().all(|a| non4.iter().all(|b| non4.contains(&((a + b) % 4))))));
    let non6: Vec<usize> = (0..6).filter(|a| (0..6).all(|b| a * b % 6 != 1)).collect();
    println!("Z/6: non-units {:?}; 2 + 3 = {}, a unit: {}, so Z/6 is not local", non6, (2 + 3) % 6, yn(!non6.contains(&((2 + 3) % 6))));
    let mut m2: Vec<M> = Vec::new(); let mut l3: Vec<M> = Vec::new();
    for a in 0..2 { for b in 0..2 { for c in 0..2 { for d in 0..2 {
        m2.push(vec![vec![a, b], vec![c, d]]); l3.push(vec![vec![a, b, c], vec![0, a, d], vec![0, 0, a]]); } } } }
    let t2: Vec<M> = m2.iter().filter(|x| x[1][0] == 0).cloned().collect();
    let (e11, e22): (M, M) = (vec![vec![1, 0], vec![0, 0]], vec![vec![0, 0], vec![0, 1]]);
    println!("End(Z/2 + Z/2) = 2 by 2 over F_2: {}; E11 + E22 = {:?}", lr(local(&m2)), madd(&e11, &e22));
    println!("T over F_2, upper triangular: {}", lr(local(&t2)));
    println!("L, 3 by 3 over F_2 with equal diagonal: {}", lr(local(&l3)));
    let e12: M = vec![vec![0, 1, 0], vec![0, 0, 0], vec![0, 0, 0]]; let e23: M = vec![vec![0, 0, 0], vec![0, 0, 1], vec![0, 0, 0]];
    let nil_l = l3.iter().filter(|x| x[0][0] == 0).all(|x| mm(&mm(x, x), x).iter().all(|r| r.iter().all(|&e| e == 0)));
    println!("in L: E12 E23 = {:?}, E23 E12 = {:?}; every non-unit cubes to 0: {}", mm(&e12, &e23), mm(&e23, &e12), yn(nil_l));
    let nrm = |x: Q| x.0 * x.0 + 5 * x.1 * x.1; // the norm a^2 + 5b^2; a unit has norm 1
    let norm2: Vec<Q> = (-3..4).flat_map(|a| (-3..4).map(move |b| (a, b))).filter(|&ab| nrm(ab) == 2).collect();
    let imod2: std::collections::BTreeSet<Q> = (0..2).flat_map(|a| (0..2).map(move |b| (a, b))) // I mod 2R, as R = Z + Z sqrt(-5)
        .map(|ab| { let p = qm(S, ab); (p.0.rem_euclid(2), p.1.rem_euclid(2)) }).collect();
    let sq: Vec<Q> = vec![qm(T, T), qm(T, S), qm(S, S)];
    println!("Z[sqrt(-5)], I = (2, 1 + sqrt(-5)): R/I has 4 / {} = {} elements; elements of norm 2 = {:?}, so I is not principal", imod2.len(), 4 / imod2.len(), norm2);
    println!("I^2 generators 4, 2 + 2sqrt(-5), -4 + 2sqrt(-5): {:?}; 2 = {:?}", sq, qa(&[sq[1], qm((-1, 0), sq[2]), qm((-1, 0), sq[0])]));
    let det = qa(&[qm(S, SB), qm((-1, 0), qm(T, T))]);
    println!("matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]]: determinant {:?} - {:?} = {:?}", qm(S, SB), qm(T, T), det);
    let rb: [(Q, Q); 4] = [((1, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 0), (1, 0)), ((0, 0), (0, 1))];
    let ib: [(Q, Q); 4] = [(T, (0, 0)), (S, (0, 0)), ((0, 0), T), ((0, 0), S)];
    let back = rb.iter().all(|&(r, u)| { let (x, y) = phi(r, u); psi(x, y) == (r, u) })
        && ib.iter().all(|&(x, y)| { let (r, u) = psi(x, y); phi(r, u) == (x, y) });
    println!("R + R -> I + I: (1, 0) -> {:?}, (0, 1) -> {:?}; inverse lands in R + R, both round trips the identity: {}",
        phi((1, 0), (0, 0)), phi((0, 0), (1, 0)), yn(back));
    println!("End(R) = R is not local: 3 and -2 have norms {} and {}, not 1, so are non-units; 3 + (-2) = {}", nrm((3, 0)), nrm((-2, 0)), 3 - 2);
    let f1: Vec<usize> = z12.iter().cloned().filter(|&x| dbl[x] == 0).collect();
    let sh: Vec<usize> = f1.iter().cloned().filter(|x| dbl.contains(x)).collect();
    println!("mistake 1, stop at n = 1: kernel {:?} and image share {:?}, not a split", f1, sh);
    println!("mistake 2, a decomposable piece: Z/2 + Z/2 has non-units E11, E22 adding to the unit {:?}", madd(&e11, &e22));
    println!("mistake 3, infinite length: R + R = I + I with I not R, since norm-2 elements = {:?}", norm2);
    assert!(ker2 == vec![0, 3, 6, 9] && im2 == vec![0, 4, 8] && n2 == 2);
    let mut ss: Vec<usize> = sizes.iter().map(|p| p.1).collect(); ss.sort(); ss.dedup();
    assert!(ss == vec![1, 3, 4, 12] && allok);
    assert!(!decs.is_empty() && decs.iter().all(|d| *d == vec![4, 2, 2]) && 1usize << decs[0].len() == g2.len());
    assert!(cyclic && two_g.len() == 2 && four_g.len() == 1 && non4 == nilp4 && non4 == vec![0, 2]);
    assert!(nil_l && local(&l3) == (8, 8, true) && !local(&m2).2 && !local(&t2).2);
    assert!(det == (2, 0) && norm2.is_empty() && sq.iter().all(|x| x.0 % 2 == 0 && x.1 % 2 == 0) && back);
    assert!(count == [192, 128, 704] && decs.len() == 48 && decs.len() == count[0] / 4); // orbit count: |Aut G| / (2 x 2)
    assert!(chain(12) == 3 && non6 == vec![0, 2, 3, 4] && 4 / imod2.len() == 2 && nrm((3, 0)) == 9 && nrm((-2, 0)) == 4);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Fitting on Z/12 = Z/4 + Z/3, f(x) = 2x; Z/4 sits as [0, 3, 6, 9], Z/3 as [0, 4, 8]
f^1 = 2x: kernel [0, 6], image [0, 2, 4, 6, 8, 10], overlap [0, 6]
f^2 = 4x: kernel [0, 3, 6, 9], image [0, 4, 8], overlap [0]
f^3 = 8x: kernel [0, 3, 6, 9], image [0, 4, 8], overlap [0]
stable from n = 2: f on the kernel 3 -> 6 -> 0; on the image 4 -> 8 -> 4
all 12 maps x -> kx, size of the nilpotent part: 0:12 1:1 2:4 3:3 4:4 5:1 6:12 7:1 8:4 9:3 10:4 11:1
length of Z/12: the longest chain of subgroups 0 < ... < Z/12 has 3 steps (12 = 2 x 2 x 3)
G = Z/4 + Z/2 + Z/2: 16 elements, 27 subgroups, 11 indecomposable, all cyclic: yes
ways to split G into indecomposables: 48; piece orders [4, 2, 2] in every one: yes
one of them: <(1,0,0)> + <(2,1,0)> + <(0,1,1)>, orders [4, 2, 2], builds G: yes
road two, sizes: |G[2]| = 8 so 3 pieces; |2G| = 2 so 1 piece of order 4 or more; |4G| = 1
endomorphisms of G: 1024; automorphisms 192, nilpotent 128, split both ways 704; kernel + image = G every time: yes; splittings again, by orbits: 192 / (2 x 2) = 48
End(Z/4) = Z/4: units [1, 3], non-units [0, 2] = nilpotents [0, 2], 2 + 2 = 0, closed: yes
Z/6: non-units [0, 2, 3, 4]; 2 + 3 = 5, a unit: yes, so Z/6 is not local
End(Z/2 + Z/2) = 2 by 2 over F_2: units 6, non-units 10, non-units an ideal: no; E11 + E22 = [[1, 0], [0, 1]]
T over F_2, upper triangular: units 2, non-units 6, non-units an ideal: no
L, 3 by 3 over F_2 with equal diagonal: units 8, non-units 8, non-units an ideal: yes
in L: E12 E23 = [[0, 0, 1], [0, 0, 0], [0, 0, 0]], E23 E12 = [[0, 0, 0], [0, 0, 0], [0, 0, 0]]; every non-unit cubes to 0: yes
Z[sqrt(-5)], I = (2, 1 + sqrt(-5)): R/I has 4 / 2 = 2 elements; elements of norm 2 = [], so I is not principal
I^2 generators 4, 2 + 2sqrt(-5), -4 + 2sqrt(-5): [(4, 0), (2, 2), (-4, 2)]; 2 = (2, 0)
matrix [[1 + sqrt(-5), 2], [2, 1 - sqrt(-5)]]: determinant (6, 0) - (4, 0) = (2, 0)
R + R -> I + I: (1, 0) -> ((1, 1), (2, 0)), (0, 1) -> ((2, 0), (1, -1)); inverse lands in R + R, both round trips the identity: yes
End(R) = R is not local: 3 and -2 have norms 9 and 4, not 1, so are non-units; 3 + (-2) = 1
mistake 1, stop at n = 1: kernel [0, 6] and image share [0, 6], not a split
mistake 2, a decomposable piece: Z/2 + Z/2 has non-units E11, E22 adding to the unit [[1, 0], [0, 1]]
mistake 3, infinite length: R + R = I + I with I not R, since norm-2 elements = []
ALL CHECKS PASS
```

### Lean

Lean proves Fitting's lemma, the local endomorphism ring and Krull-Schmidt for modules of finite length over any ring, and checks the worked numbers.

- Take an endomorphism f of a module M of finite length, and $`n \ge \ell(M)`$. Then $`M = \ker f^n \oplus \mathrm{im}\, f^n`$.
- In that split, f is nilpotent on $`\ker f^n`$ and invertible on $`\mathrm{im}\, f^n`$.
- Take M indecomposable, of finite length. Then $`\mathrm{End}_R(M)`$ is local: adding two non-units never gives a unit.
- Suppose M has finite length and two splittings into indecomposable pieces, $`M_1, \dots, M_m`$ and $`N_1, \dots, N_n`$.
- Then $`m = n`$, and a reordering $`\sigma`$ gives $`M_i \cong N_{\sigma(i)}`$ for every i.
- For doubling on $`\mathbb{Z}/12`$, $`f^2`$ and $`f^3`$ both have kernel {0, 3, 6, 9} and image {0, 4, 8}.
- At n = 1 the kernel {0, 6} meets the image in 6, so there is no split.
- In $`\mathbb{Z}/4`$ the units are 1 and 3, and non-units add to non-units. In $`\mathbb{Z}/6`$, 2 + 3 = 5 is a unit.
- For G, $`\lvert G[2] \rvert = 8`$, $`\lvert 2G \rvert = 2`$ and $`\lvert 4G \rvert = 1`$.
- Over $`\mathbb{Z}[\sqrt{-5}]`$ the matrix of Step 6 has determinant 2. There 3 and −2 have norms 9 and 4, yet add to 1.

The 48 splittings of G, the rings T and L, and the round trips over $`\mathbb{Z}[\sqrt{-5}]`$ are left to the Python and Rust checks.

```lean
-- Local rings and Krull-Schmidt: Fitting's lemma, the local endomorphism ring of an indecomposable module of finite length, and the uniqueness of its splitting into indecomposable pieces up to order and isomorphism.
import Mathlib.RingTheory.FiniteLength
import Mathlib.RingTheory.Length
import Mathlib.RingTheory.LocalRing.Defs
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Data.ZMod.Basic
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.RingTheory.LocalRing.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Set.Function
import Mathlib.Tactic.NoncommRing

/-- A module is indecomposable when it is not 0 and is not `A ⊕ B` with both `A` and `B` nonzero:
whenever two submodules `A` and `B` split it (`IsCompl A B`), one of them is 0. Mathlib has no
module version of this notion, so the card's definition is written out here. -/
def IsIndecomposableModule (R M : Type*) [Ring R] [AddCommGroup M] [Module R M] : Prop :=
  Nontrivial M ∧ ∀ A B : Submodule R M, IsCompl A B → A = ⊥ ∨ B = ⊥

theorem ks_chain_stops {α : Type*} (g : ℕ → α) (h : α → ℕ∞) (L : ℕ) (hb : ∀ k, h (g k) ≤ L)
    (hs : ∀ k, g k = g (k + 1) ∨ h (g k) + 1 ≤ h (g (k + 1))) : ∃ k ≤ L, g k = g (k + 1) := by
  by_contra H
  push Not at H
  have key : ∀ k ≤ L + 1, (k : ℕ∞) ≤ h (g k) := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      have h1 := ih (by omega)
      rcases hs k with h2 | h2
      · exact absurd h2 (H k (by omega))
      · calc ((k + 1 : ℕ) : ℕ∞) = (k : ℕ∞) + 1 := by push_cast; rfl
          _ ≤ h (g k) + 1 := by gcongr
          _ ≤ _ := h2
  have := (key (L + 1) le_rfl).trans (hb (L + 1))
  norm_cast at this
  omega

theorem ks_ker_stable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M] (f : Module.End R M)
    (k : ℕ) (h : LinearMap.ker (f ^ k) = LinearMap.ker (f ^ (k + 1))) :
    ∀ m, k ≤ m → LinearMap.ker (f ^ m) = LinearMap.ker (f ^ k) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    apply le_antisymm
    · intro x hx
      rw [LinearMap.mem_ker] at hx
      have : f x ∈ LinearMap.ker (f ^ k) := by
        rw [← ih, LinearMap.mem_ker, ← Module.End.mul_apply, ← pow_succ]; exact hx
      rw [LinearMap.mem_ker, ← Module.End.mul_apply, ← pow_succ] at this
      rw [h]; exact this
    · intro x hx
      rw [LinearMap.mem_ker] at hx ⊢
      rw [pow_succ', Module.End.mul_apply]
      have : x ∈ LinearMap.ker (f ^ m) := by rw [ih]; exact hx
      rw [LinearMap.mem_ker] at this
      rw [this, map_zero]

theorem ks_range_stable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M] (f : Module.End R M)
    (k : ℕ) (h : LinearMap.range (f ^ k) = LinearMap.range (f ^ (k + 1))) :
    ∀ m, k ≤ m → LinearMap.range (f ^ m) = LinearMap.range (f ^ k) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    apply le_antisymm
    · rintro _ ⟨y, rfl⟩
      rw [← ih, pow_succ, Module.End.mul_apply]
      exact LinearMap.mem_range_self _ _
    · intro x hx
      rw [h] at hx
      obtain ⟨y, rfl⟩ := hx
      have : (f ^ k) y ∈ LinearMap.range (f ^ m) := by rw [ih]; exact LinearMap.mem_range_self _ _
      obtain ⟨z, hz⟩ := this
      refine ⟨z, ?_⟩
      rw [pow_succ', Module.End.mul_apply, hz, ← Module.End.mul_apply, ← pow_succ']

theorem ks_stable_of_length {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (f : Module.End R M) (n : ℕ) (hn : Module.length R M ≤ n) :
    ∀ m, n ≤ m → LinearMap.ker (f ^ m) = LinearMap.ker (f ^ n) ∧
      LinearMap.range (f ^ m) = LinearMap.range (f ^ n) := by
  obtain ⟨k1, hk1, hk1'⟩ := ks_chain_stops (fun k => LinearMap.ker (f ^ k)) Order.height n
    (fun k => (Order.height_mono le_top).trans (by rw [← Module.length_eq_height]; exact hn))
    (fun k => by
      by_cases hk : LinearMap.ker (f ^ k) = LinearMap.ker (f ^ (k + 1))
      · exact Or.inl hk
      · right
        apply Order.height_add_one_le
        refine lt_of_le_of_ne ?_ hk
        intro x hx
        rw [LinearMap.mem_ker] at hx ⊢
        rw [pow_succ', Module.End.mul_apply, hx, map_zero])
  obtain ⟨k2, hk2, hk2'⟩ := ks_chain_stops (fun k => LinearMap.range (f ^ k)) Order.coheight n
    (fun k => (Order.coheight_anti bot_le).trans (by rw [← Module.length_eq_coheight]; exact hn))
    (fun k => by
      by_cases hk : LinearMap.range (f ^ k) = LinearMap.range (f ^ (k + 1))
      · exact Or.inl hk
      · right
        apply Order.coheight_add_one_le
        refine lt_of_le_of_ne ?_ (Ne.symm hk)
        rintro _ ⟨y, rfl⟩
        rw [pow_succ, Module.End.mul_apply]
        exact LinearMap.mem_range_self _ _)
  intro m hm
  exact ⟨(ks_ker_stable f k1 hk1' m (by omega)).trans (ks_ker_stable f k1 hk1' n hk1).symm,
    (ks_range_stable f k2 hk2' m (by omega)).trans (ks_range_stable f k2 hk2' n hk2).symm⟩

theorem ks_fitting {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) (f : Module.End R M) (n : ℕ) (hn : Module.length R M ≤ n) :
    IsCompl (LinearMap.ker (f ^ n)) (LinearMap.range (f ^ n)) ∧
    (∃ h : ∀ x ∈ LinearMap.ker (f ^ n), f x ∈ LinearMap.ker (f ^ n), IsNilpotent (f.restrict h)) ∧
    (∃ h : ∀ x ∈ LinearMap.range (f ^ n), f x ∈ LinearMap.range (f ^ n), IsUnit (f.restrict h)) := by
  obtain ⟨hN, hA⟩ := isFiniteLength_iff_isNoetherian_isArtinian.mp hM
  have hst := ks_stable_of_length f n hn
  have hc : IsCompl (LinearMap.ker (f ^ n)) (LinearMap.range (f ^ n)) := by
    obtain ⟨N, hN'⟩ := Filter.eventually_atTop.mp f.eventually_isCompl_ker_pow_range_pow
    have := hN' (max N n) (le_max_left _ _)
    rwa [(hst _ (le_max_right _ _)).1, (hst _ (le_max_right _ _)).2] at this
  have hk : ∀ x ∈ LinearMap.ker (f ^ n), f x ∈ LinearMap.ker (f ^ n) := by
    intro x hx
    rw [LinearMap.mem_ker] at hx ⊢
    rw [← Module.End.mul_apply, ← pow_succ, pow_succ', Module.End.mul_apply, hx, map_zero]
  have hr : ∀ x ∈ LinearMap.range (f ^ n), f x ∈ LinearMap.range (f ^ n) := by
    rintro _ ⟨y, rfl⟩
    rw [← Module.End.mul_apply, ← pow_succ', pow_succ, Module.End.mul_apply]
    exact LinearMap.mem_range_self _ _
  refine ⟨hc, ⟨hk, ⟨n, ?_⟩⟩, ⟨hr, ?_⟩⟩
  · ext ⟨x, hx⟩
    rw [Module.End.pow_restrict]
    simpa using hx
  · rw [Module.End.isUnit_iff]
    constructor
    · rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
      have hxy' : f x = f y := congrArg Subtype.val hxy
      have h1 : x - y ∈ LinearMap.ker (f ^ n) := by
        rw [← (hst (n + 1) (by omega)).1, LinearMap.mem_ker, pow_succ, Module.End.mul_apply,
          map_sub, hxy', sub_self, map_zero]
      have h2 : x - y ∈ LinearMap.range (f ^ n) := Submodule.sub_mem _ hx hy
      have := hc.disjoint.le_bot ⟨h1, h2⟩
      rw [Submodule.mem_bot, sub_eq_zero] at this
      exact Subtype.ext this
    · rintro ⟨x, hx⟩
      rw [← (hst (n + 1) (by omega)).2] at hx
      obtain ⟨y, rfl⟩ := hx
      refine ⟨⟨(f ^ n) y, LinearMap.mem_range_self _ _⟩, ?_⟩
      apply Subtype.ext
      simp only [LinearMap.restrict_apply]
      rw [pow_succ', Module.End.mul_apply]


theorem ks_unit_or_nilpotent {R M : Type*} [Ring R] [AddCommGroup M]
    [Module R M] (hM : IsFiniteLength R M) (hind : IsIndecomposableModule R M)
    (f : Module.End R M) : IsUnit f ∨ IsNilpotent f := by
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp (Module.length_ne_top_iff.mpr hM)
  have hn' : Module.length R M ≤ ((n + 1 : ℕ) : ℕ∞) := by
    rw [← hn]; exact_mod_cast Nat.le_succ n
  obtain ⟨hc, -, -⟩ := ks_fitting hM f (n + 1) hn'
  rcases hind.2 _ _ hc with h | h
  · left
    rw [← isUnit_pow_iff (n := n + 1) (by omega), Module.End.isUnit_iff]
    refine ⟨LinearMap.ker_eq_bot.mp h, LinearMap.range_eq_top.mp ?_⟩
    have := hc.codisjoint.eq_top
    rwa [h, bot_sup_eq] at this
  · right
    exact ⟨n + 1, LinearMap.range_eq_bot.mp h⟩

theorem ks_end_local {R M : Type*} [Ring R] [AddCommGroup M]
    [Module R M] (hM : IsFiniteLength R M) (hind : IsIndecomposableModule R M) :
    IsLocalRing (Module.End R M) ∧
    ∀ f g : Module.End R M, ¬ IsUnit f → ¬ IsUnit g → ¬ IsUnit (f + g) := by
  have := hind.1
  have hloc : IsLocalRing (Module.End R M) := by
    apply IsLocalRing.of_isUnit_or_isUnit_one_sub_self
    intro f
    rcases ks_unit_or_nilpotent hM hind f with h | h
    · exact Or.inl h
    · exact Or.inr h.isUnit_one_sub
  exact ⟨hloc, fun f g hf hg => IsLocalRing.nonunits_add hf hg⟩

set_option linter.unusedSimpArgs false in
theorem ks_conj_identities {E : Type*} [Ring E] (e c f u z z' : E)
    (hee : e * e = e) (hcc : c * c = c) (hec : e * c = 0) (hce : c * e = 0)
    (hff : f * f = f) (hfc : f * c = f - f * e) (hcf : c * f = f - e * f)
    (hue : u * e = u) (heu : e * u = u) (hufe : u * (f * e) = e) (hefu : e * (f * u) = e)
    (hfuf : f * (u * f) = f)
    (hz : z = u * f + (c - c * f * u) * (e + c - f)) (hz' : z' = f * e + (e + c - f) * c) :
    z' * z = e + c ∧ z * z' = e + c ∧ z * f = e * z ∧ z * (e + c) = z ∧ (e + c) * z' = z' ∧
      z' * (e + c) = z' ∧ (e + c) * z = z := by
  have huc : u * c = 0 := by rw [← hue, mul_assoc, hec, mul_zero]
  have hcu : c * u = 0 := by rw [← heu, ← mul_assoc, hce, zero_mul]
  have hufu : u * (f * u) = u := by
    calc u * (f * u) = u * (f * (e * u)) := by rw [heu]
      _ = (u * (f * e)) * u := by simp only [mul_assoc]
      _ = u := by rw [hufe, heu]
  have x1 : ∀ x, e * (e * x) = e * x := fun x => by rw [← mul_assoc, hee]
  have x2 : ∀ x, c * (c * x) = c * x := fun x => by rw [← mul_assoc, hcc]
  have x3 : ∀ x, e * (c * x) = 0 := fun x => by rw [← mul_assoc, hec, zero_mul]
  have x4 : ∀ x, c * (e * x) = 0 := fun x => by rw [← mul_assoc, hce, zero_mul]
  have x5 : ∀ x, f * (f * x) = f * x := fun x => by rw [← mul_assoc, hff]
  have x6 : ∀ x, f * (c * x) = f * x - f * (e * x) := fun x => by
    rw [← mul_assoc, hfc, sub_mul, mul_assoc]
  have x7 : ∀ x, c * (f * x) = f * x - e * (f * x) := fun x => by
    rw [← mul_assoc, hcf, sub_mul, mul_assoc]
  have x8 : ∀ x, u * (e * x) = u * x := fun x => by rw [← mul_assoc, hue]
  have x9 : ∀ x, e * (u * x) = u * x := fun x => by rw [← mul_assoc, heu]
  have x10 : ∀ x, u * (f * (e * x)) = e * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc u, hufe]
  have x11 : ∀ x, e * (f * (u * x)) = e * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc e, hefu]
  have x12 : ∀ x, f * (u * (f * x)) = f * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc f, hfuf]
  have x13 : ∀ x, u * (c * x) = 0 := fun x => by rw [← mul_assoc, huc, zero_mul]
  have x14 : ∀ x, c * (u * x) = 0 := fun x => by rw [← mul_assoc, hcu, zero_mul]
  have x15 : ∀ x, u * (f * (u * x)) = u * x := fun x => by
    rw [← mul_assoc, ← mul_assoc, mul_assoc u, hufu]
  subst hz hz'
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp only [mul_add, add_mul, mul_sub, sub_mul, mul_assoc, hee, hcc, hec, hce, hff, hfc, hcf,
      hue, heu, hufe, hefu, hfuf, huc, hcu, hufu, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12,
      x13, x14, x15, mul_zero, zero_mul]
    try abel

/-- `x` is a unit of the corner ring `e E e`. -/
def KSCU {E : Type*} [Ring E] (e x : E) : Prop :=
  ∃ v, e * v = v ∧ v * e = v ∧ v * x = e ∧ x * v = e

/-- The corner ring `e E e` is nonzero and its non-units are closed under addition. -/
def KSLoc {E : Type*} [Ring E] (e : E) : Prop :=
  e ≠ 0 ∧ ∀ x y, e * x = x → x * e = x → e * y = y → y * e = y →
    ¬ KSCU e x → ¬ KSCU e y → ¬ KSCU e (x + y)

/-- `f` is nonzero and `f E f` has no idempotent besides `0` and `f`. -/
def KSPrim {E : Type*} [Ring E] (f : E) : Prop :=
  f ≠ 0 ∧ ∀ g, g * g = g → f * g = g → g * f = g → g = 0 ∨ g = f

/-- Isomorphic idempotents. -/
def KSIso {E : Type*} [Ring E] (e f : E) : Prop :=
  ∃ a b, f * a = a ∧ a * e = a ∧ e * b = b ∧ b * f = b ∧ b * a = e ∧ a * b = f

theorem ks_iso_trans {E : Type*} [Ring E] {e f g : E} (h1 : KSIso e f) (h2 : KSIso f g) :
    KSIso e g := by
  obtain ⟨a, b, h1a, h2a, h1b, h2b, hba, hab⟩ := h1
  obtain ⟨a', b', h1a', h2a', h1b', h2b', hba', hab'⟩ := h2
  refine ⟨a' * a, b * b', ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← mul_assoc, h1a']
  · rw [mul_assoc, h2a]
  · rw [← mul_assoc, h1b]
  · rw [mul_assoc, h2b']
  · rw [mul_assoc, ← mul_assoc b' a' a, hba', ← mul_assoc, h2b, hba]
  · rw [mul_assoc, ← mul_assoc a b b', hab, ← mul_assoc, h2a', hab']

theorem ks_loc_sum {E : Type*} [Ring E] {κ : Type*} [DecidableEq κ] (e : E) (he : e * e = e)
    (hL : KSLoc e) (s : Finset κ) (x : κ → E) (hx1 : ∀ k ∈ s, e * x k = x k)
    (hx2 : ∀ k ∈ s, x k * e = x k) (hs : ∑ k ∈ s, x k = e) : ∃ k ∈ s, KSCU e (x k) := by
  by_contra H
  push Not at H
  have key : ∀ t ⊆ s, e * (∑ k ∈ t, x k) = ∑ k ∈ t, x k ∧ (∑ k ∈ t, x k) * e = ∑ k ∈ t, x k ∧
      ¬ KSCU e (∑ k ∈ t, x k) := by
    intro t
    induction t using Finset.induction_on with
    | empty =>
      intro _
      simp only [Finset.sum_empty, mul_zero, zero_mul, true_and]
      rintro ⟨v, -, -, hv, -⟩
      rw [mul_zero] at hv
      exact hL.1 hv.symm
    | insert k t hk ih =>
      intro hts
      rw [Finset.insert_subset_iff] at hts
      obtain ⟨h1, h2, h3⟩ := ih hts.2
      rw [Finset.sum_insert hk]
      exact ⟨by rw [mul_add, hx1 k hts.1, h1], by rw [add_mul, hx2 k hts.1, h2],
        hL.2 _ _ (hx1 k hts.1) (hx2 k hts.1) h1 h2 (H k hts.1) h3⟩
  have := (key s le_rfl).2.2
  rw [hs] at this
  exact this ⟨e, he, he, he, he⟩

theorem ks_sum_mul_mem {E : Type*} [Ring E] {ι : Type*} (e : ι → E) (s : Finset ι)
    (hid : ∀ i ∈ s, e i * e i = e i) (horth : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0)
    (k : ι) (hk : k ∈ s) : e k * (∑ i ∈ s, e i) = e k ∧ (∑ i ∈ s, e i) * e k = e k := by
  constructor
  · rw [Finset.mul_sum, Finset.sum_eq_single k (fun i hi hik => horth k hk i hi (Ne.symm hik))
      (fun h => absurd hk h), hid k hk]
  · rw [Finset.sum_mul, Finset.sum_eq_single k (fun i hi hik => horth i hi k hk hik)
      (fun h => absurd hk h), hid k hk]

theorem ks_sum_idem {E : Type*} [Ring E] {ι : Type*} (e : ι → E) (s : Finset ι)
    (hid : ∀ i ∈ s, e i * e i = e i) (horth : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0) :
    (∑ i ∈ s, e i) * (∑ i ∈ s, e i) = ∑ i ∈ s, e i := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k hk => (ks_sum_mul_mem e s hid horth k hk).2

theorem ks_ring {E : Type*} [Ring E] {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] [Nonempty κ]
    (e : ι → E) (s : Finset ι) :
    ∀ (f : κ → E) (s' : Finset κ),
    (∀ i ∈ s, e i * e i = e i) → (∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0) →
    (∀ i ∈ s, KSLoc (e i)) →
    (∀ k ∈ s', f k * f k = f k) → (∀ k ∈ s', ∀ l ∈ s', k ≠ l → f k * f l = 0) →
    (∀ k ∈ s', KSPrim (f k)) →
    ∑ i ∈ s, e i = ∑ k ∈ s', f k →
    ∃ σ : ι → κ, Set.BijOn σ s s' ∧ ∀ i ∈ s, KSIso (e i) (f (σ i)) := by
  induction s using Finset.induction_on with
  | empty =>
    intro f s' _ _ _ hfi hfo hfp hsum
    have hs' : s' = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro k hk
      apply (hfp k hk).1
      rw [← (ks_sum_mul_mem f s' hfi hfo k hk).1, ← hsum, Finset.sum_empty, mul_zero]
    subst hs'
    exact ⟨fun _ => Classical.arbitrary κ, by simp, by simp⟩
  | insert i₀ s hi₀ ih =>
    intro f s' hei heo hel hfi hfo hfp hsum
    have hi₀m : i₀ ∈ insert i₀ s := Finset.mem_insert_self _ _
    have hei' : ∀ i ∈ s, e i * e i = e i := fun i hi => hei i (Finset.mem_insert_of_mem hi)
    have heo' : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → e i * e j = 0 := fun i hi j hj =>
      heo i (Finset.mem_insert_of_mem hi) j (Finset.mem_insert_of_mem hj)
    have hel' : ∀ i ∈ s, KSLoc (e i) := fun i hi => hel i (Finset.mem_insert_of_mem hi)
    set e₀ := e i₀ with he₀def
    set c := ∑ i ∈ s, e i with hcdef
    have hee : e₀ * e₀ = e₀ := hei i₀ hi₀m
    have hcc : c * c = c := ks_sum_idem e s hei' heo'
    have hec : e₀ * c = 0 := by
      rw [Finset.mul_sum]
      exact Finset.sum_eq_zero fun i hi =>
        heo i₀ hi₀m i (Finset.mem_insert_of_mem hi) (by rintro rfl; exact hi₀ hi)
    have hce : c * e₀ = 0 := by
      rw [Finset.sum_mul]
      exact Finset.sum_eq_zero fun i hi =>
        heo i (Finset.mem_insert_of_mem hi) i₀ hi₀m (by rintro rfl; exact hi₀ hi)
    rw [Finset.sum_insert hi₀] at hsum
    have hsplit : ∑ k ∈ s', e₀ * f k * e₀ = e₀ := by
      rw [← Finset.sum_mul, ← Finset.mul_sum, ← hsum, mul_add, hee, hec, add_zero, hee]
    obtain ⟨j, hj, v, heu, hue, hv3, hv4⟩ := ks_loc_sum e₀ hee (hel i₀ hi₀m) s'
      (fun k => e₀ * f k * e₀) (fun k _ => by rw [← mul_assoc, ← mul_assoc, hee])
      (fun k _ => by rw [mul_assoc, hee]) hsplit
    set F := f j with hFdef
    set d := ∑ k ∈ s'.erase j, f k with hddef
    have htF : F + d = e₀ + c := by rw [hsum, Finset.add_sum_erase _ _ hj]
    have hFF : F * F = F := hfi j hj
    have hFd : F * d = 0 := by
      rw [Finset.mul_sum]
      exact Finset.sum_eq_zero fun k hk =>
        hfo j hj k (Finset.mem_of_mem_erase hk) (Finset.ne_of_mem_erase hk).symm
    have hdF : d * F = 0 := by
      rw [Finset.sum_mul]
      exact Finset.sum_eq_zero fun k hk =>
        hfo k (Finset.mem_of_mem_erase hk) j hj (Finset.ne_of_mem_erase hk)
    have hfc : F * c = F - F * e₀ := by
      have : F * (F + d) = F := by rw [mul_add, hFF, hFd, add_zero]
      rw [htF, mul_add] at this
      rw [eq_sub_iff_add_eq, add_comm]; exact this
    have hcf : c * F = F - e₀ * F := by
      have : (F + d) * F = F := by rw [add_mul, hFF, hdF, add_zero]
      rw [htF, add_mul] at this
      rw [eq_sub_iff_add_eq, add_comm]; exact this
    have hufe : v * (F * e₀) = e₀ := by
      have := hv3
      rwa [mul_assoc e₀, ← mul_assoc v e₀, hue] at this
    have hefu : e₀ * (F * v) = e₀ := by
      have := hv4
      rwa [mul_assoc (e₀ * F) e₀ v, heu, mul_assoc] at this
    have hufu : v * (F * v) = v := by
      calc v * (F * v) = v * (F * (e₀ * v)) := by rw [heu]
        _ = (v * (F * e₀)) * v := by simp only [mul_assoc]
        _ = v := by rw [hufe, heu]
    have hfuf : F * (v * F) = F := by
      have hgg : F * v * F * (F * v * F) = F * v * F := by
        calc F * v * F * (F * v * F) = F * (v * (F * F) * v) * F := by simp only [mul_assoc]
          _ = F * v * F := by rw [hFF, mul_assoc v F v, hufu]
      have hg1 : F * (F * v * F) = F * v * F := by rw [← mul_assoc, ← mul_assoc, hFF]
      have hg2 : F * v * F * F = F * v * F := by rw [mul_assoc, hFF]
      rcases (hfp j hj).2 _ hgg hg1 hg2 with h | h
      · exfalso
        apply (hel i₀ hi₀m).1
        calc e₀ = v * (F * v * F) * e₀ := by
              calc e₀ = v * (F * e₀) := hufe.symm
                _ = v * (F * v) * (F * e₀) := by rw [hufu]
                _ = v * (F * v * F) * e₀ := by simp only [mul_assoc]
          _ = 0 := by rw [h, mul_zero, zero_mul]
      · rw [← mul_assoc, h]
    set t := e₀ + c with htdef
    set z := v * F + (c - c * F * v) * (e₀ + c - F) with hzdef
    set z' := F * e₀ + (e₀ + c - F) * c with hz'def
    obtain ⟨hz'z, hzz', hzF, hzt, htz', hz't, htz⟩ := ks_conj_identities e₀ c F v z z' hee hcc
      hec hce hFF hfc hcf hue heu hufe hefu hfuf rfl rfl
    have hft : ∀ k ∈ s', f k * t = f k ∧ t * f k = f k := by
      intro k hk; rw [hsum]; exact ks_sum_mul_mem f s' hfi hfo k hk
    have het : e₀ * t = e₀ := by rw [htdef, mul_add, hee, hec, add_zero]
    set f' : κ → E := fun k => z * f k * z' with hf'def
    have hf'i : ∀ k ∈ s'.erase j, f' k * f' k = f' k := by
      intro k hk
      have hk' := Finset.mem_of_mem_erase hk
      calc f' k * f' k = z * (f k * ((z' * z) * f k)) * z' := by simp only [hf'def, mul_assoc]
        _ = f' k := by rw [hz'z, (hft k hk').2, hfi k hk']
    have hf'o : ∀ k ∈ s'.erase j, ∀ l ∈ s'.erase j, k ≠ l → f' k * f' l = 0 := by
      intro k hk l hl hkl
      have hk' := Finset.mem_of_mem_erase hk
      have hl' := Finset.mem_of_mem_erase hl
      calc f' k * f' l = z * (f k * ((z' * z) * f l)) * z' := by simp only [hf'def, mul_assoc]
        _ = 0 := by rw [hz'z, (hft l hl').2, hfo k hk' l hl' hkl, mul_zero, zero_mul]
    have hf'p : ∀ k ∈ s'.erase j, KSPrim (f' k) := by
      intro k hk
      have hk' := Finset.mem_of_mem_erase hk
      obtain ⟨hft1, hft2⟩ := hft k hk'
      refine ⟨fun h0 => (hfp k hk').1 ?_, fun g hgg hg1 hg2 => ?_⟩
      · calc f k = (z' * z) * f k * (z' * z) := by rw [hz'z, hft2, hft1]
          _ = z' * (z * f k * z') * z := by simp only [mul_assoc]
          _ = 0 := by
            have h0' : z * f k * z' = 0 := h0
            rw [h0', mul_zero, zero_mul]
      · set h := z' * g * z with hhdef
        have hgt : g * t = g := by
          have hz't' : z' * t = z' := hz't
          rw [← hg2]
          simp only [hf'def, mul_assoc, hz't']
        have hh : h * h = h := by
          calc h * h = z' * (g * ((z * z') * g)) * z := by simp only [hhdef, mul_assoc]
            _ = h := by rw [hzz', ← htdef, ← mul_assoc g t g, hgt, hgg, hhdef, mul_assoc]
        have hfh : f k * h = h := by
          symm
          calc h = z' * (f' k * g) * z := by rw [hg1]
            _ = (z' * z) * f k * (z' * g * z) := by simp only [hf'def, mul_assoc]
            _ = f k * h := by rw [hz'z, hft2]
        have hhf : h * f k = h := by
          symm
          calc h = z' * (g * f' k) * z := by rw [hg2]
            _ = (z' * g * z) * f k * (z' * z) := by simp only [hf'def, mul_assoc]
            _ = h * f k := by rw [hz'z, mul_assoc, hft1]
        have hg : g = z * f k * h * f k * z' := by
          calc g = f' k * g * f' k := by rw [mul_assoc, hg2, hg1]
            _ = z * f k * h * f k * z' := by simp only [hf'def, hhdef, mul_assoc]
        rcases (hfp k hk').2 h hh hfh hhf with h0 | h0
        · left; rw [hg, h0]; simp
        · right
          rw [hg, h0, mul_assoc z (f k) (f k), hfi k hk', mul_assoc z (f k) (f k), hfi k hk']
    have hf'iso : ∀ k ∈ s'.erase j, KSIso (f' k) (f k) := by
      intro k hk
      have hk' := Finset.mem_of_mem_erase hk
      obtain ⟨hft1, hft2⟩ := hft k hk'
      have hff := hfi k hk'
      refine ⟨f k * z', z * f k, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [← mul_assoc, hff]
      · calc f k * z' * f' k = f k * ((z' * z) * f k) * z' := by simp only [hf'def, mul_assoc]
          _ = f k * z' := by rw [hz'z, hft2, hff]
      · calc f' k * (z * f k) = z * (f k * ((z' * z) * f k)) := by simp only [hf'def, mul_assoc]
          _ = z * f k := by rw [hz'z, hft2, hff]
      · rw [mul_assoc, hff]
      · calc z * f k * (f k * z') = z * (f k * f k) * z' := by simp only [mul_assoc]
          _ = f' k := by rw [hff]
      · calc f k * z' * (z * f k) = f k * ((z' * z) * f k) := by simp only [mul_assoc]
          _ = f k := by rw [hz'z, hft2, hff]
    have hsum' : ∑ i ∈ s, e i = ∑ k ∈ s'.erase j, f' k := by
      have hd : d = t - F := by rw [← htF]; abel
      calc ∑ i ∈ s, e i = t - e₀ := by rw [htdef]; abel
        _ = z * z' - e₀ * (z * z') := by rw [hzz', het]
        _ = z * d * z' := by rw [hd, mul_sub, sub_mul, hzt, ← mul_assoc, hzF]
        _ = ∑ k ∈ s'.erase j, f' k := by
          rw [hddef, Finset.mul_sum, Finset.sum_mul]
    obtain ⟨σ₀, hσ₀, hσ₀iso⟩ := ih f' (s'.erase j) hei' heo' hel' hf'i hf'o hf'p hsum'
    have hiso₀ : KSIso e₀ F := by
      refine ⟨F * e₀, v * F, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [← mul_assoc, hFF]
      · rw [mul_assoc, hee]
      · rw [← mul_assoc, heu]
      · rw [mul_assoc, hFF]
      · rw [mul_assoc, ← mul_assoc F F e₀, hFF, hufe]
      · rw [mul_assoc, ← mul_assoc e₀ v F, heu, hfuf]
    refine ⟨Function.update σ₀ i₀ j, ?_, ?_⟩
    · have h1 : Set.BijOn (Function.update σ₀ i₀ j) s (s'.erase j) := by
        refine hσ₀.congr fun i hi => ?_
        rw [Function.update_of_ne (by rintro rfl; exact hi₀ hi)]
      have h2 := h1.insert (a := i₀) (by rw [Function.update_self]; simp)
      rw [Function.update_self] at h2
      rw [Finset.coe_insert, ← Finset.insert_erase hj, Finset.coe_insert]
      exact h2
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi'
      · rw [Function.update_self]; exact hiso₀
      · rw [Function.update_of_ne (by intro h; subst h; exact hi₀ hi')]
        have hm := hσ₀.mapsTo hi'
        exact ks_iso_trans (hσ₀iso i hi') (hf'iso _ hm)

/-- The projection onto the `i`-th piece of an internal direct sum. -/
noncomputable def ksProj {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) : Module.End R M :=
  (A i).subtype ∘ₗ (DirectSum.component R ι (fun i => A i) i) ∘ₗ
    (LinearEquiv.ofBijective (DirectSum.coeLinearMap A) hA).symm.toLinearMap

theorem ksProj_apply {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) (x : M) :
    ksProj A hA i x = (((LinearEquiv.ofBijective (DirectSum.coeLinearMap A) hA).symm x) i : M) :=
  rfl

theorem ksProj_mem {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) (x : M) :
    ksProj A hA i x ∈ A i := by
  rw [ksProj_apply]; exact Subtype.property _

theorem ksProj_of_mem {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) {x : M} (hx : x ∈ A i) :
    ksProj A hA i x = x := by
  rw [ksProj_apply, hA.ofBijective_coeLinearMap_of_mem hx]

theorem ksProj_of_mem_ne {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) {i j : ι} (hij : j ≠ i) {x : M}
    (hx : x ∈ A j) : ksProj A hA i x = 0 := by
  rw [ksProj_apply, hA.ofBijective_coeLinearMap_of_mem_ne hij hx]; rfl

theorem ksProj_idem {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i : ι) :
    ksProj A hA i * ksProj A hA i = ksProj A hA i := by
  ext x
  exact ksProj_of_mem A hA i (ksProj_mem A hA i x)

theorem ksProj_orth {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) (i j : ι) (hij : i ≠ j) :
    ksProj A hA i * ksProj A hA j = 0 := by
  ext x
  exact ksProj_of_mem_ne A hA (Ne.symm hij) (ksProj_mem A hA j x)

theorem ksProj_sum {R M ι : Type*} [Ring R] [AddCommGroup M] [Module R M] [DecidableEq ι]
    [Fintype ι] (A : ι → Submodule R M) (hA : DirectSum.IsInternal A) :
    ∑ i, ksProj A hA i = 1 := by
  ext x
  rw [LinearMap.sum_apply, Module.End.one_apply]
  have hx : x ∈ ⨆ i, A i := by rw [hA.submodule_iSup_eq_top]; trivial
  refine Submodule.iSup_induction A (motive := fun x => ∑ i, ksProj A hA i x = x) hx ?_ ?_ ?_
  · intro j y hy
    rw [Finset.sum_eq_single j (fun i _ hij => ksProj_of_mem_ne A hA (Ne.symm hij) hy)
      (fun h => absurd (Finset.mem_univ j) h), ksProj_of_mem A hA j hy]
  · simp
  · intro y z hy hz
    simp only [map_add, Finset.sum_add_distrib, hy, hz]

theorem ks_iso_of_proj {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (N N' : Submodule R M) (e f a b : Module.End R M)
    (hfm : ∀ x, f x ∈ N') (hb : ∀ x, e x ∈ N) (heN : ∀ x ∈ N, e x = x) (hfN : ∀ x ∈ N', f x = x)
    (h1a : f * a = a) (h1b : e * b = b) (hba : b * a = e) (hab : a * b = f) :
    Nonempty (N ≃ₗ[R] N') := by
  have ha : ∀ x, a x ∈ N' := fun x => by rw [← h1a, Module.End.mul_apply]; exact hfm _
  have hb' : ∀ x, b x ∈ N := fun x => by rw [← h1b, Module.End.mul_apply]; exact hb _
  refine ⟨LinearEquiv.ofLinearMap (LinearMap.codRestrict N' (a ∘ₗ N.subtype) fun x => ha _)
    (LinearMap.codRestrict N (b ∘ₗ N'.subtype) fun x => hb' _) ?_ ?_⟩
  · ext ⟨x, hx⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.codRestrict_apply,
      Submodule.coe_subtype, LinearMap.id_coe, id_eq]
    rw [← Module.End.mul_apply, hab, hfN x hx]
  · ext ⟨x, hx⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.codRestrict_apply,
      Submodule.coe_subtype, LinearMap.id_coe, id_eq]
    rw [← Module.End.mul_apply, hba, heN x hx]

theorem ks_loc_of_proj {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (N : Submodule R M) (e : Module.End R M) (hem : ∀ x, e x ∈ N) (heN : ∀ x ∈ N, e x = x)
    (hnt : Nontrivial N)
    (hadd : ∀ φ ψ : Module.End R N, ¬ IsUnit φ → ¬ IsUnit ψ → ¬ IsUnit (φ + ψ)) : KSLoc e := by
  set π : M →ₗ[R] N := LinearMap.codRestrict N e hem with hπdef
  set ι : N →ₗ[R] M := N.subtype with hιdef
  have hιπ : ∀ z, ι (π z) = e z := fun _ => rfl
  have hπι : ∀ n, π (ι n) = n := fun n => Subtype.ext (heN n n.2)
  have hee : ∀ z, e (e z) = e z := fun z => heN _ (hem z)
  set Ψ : Module.End R M → Module.End R N := fun p => π ∘ₗ p ∘ₗ ι with hΨdef
  have hΨapp : ∀ p n, Ψ p n = π (p (ι n)) := fun _ _ => rfl
  have hΨmul : ∀ p q : Module.End R M, p * e = p → Ψ p * Ψ q = Ψ (p * q) := by
    intro p q hp
    refine LinearMap.ext fun n => ?_
    rw [Module.End.mul_apply, hΨapp, hΨapp, hΨapp, hιπ, ← Module.End.mul_apply p e, hp,
      Module.End.mul_apply]
  have hΨe : Ψ e = 1 := by
    refine LinearMap.ext fun n => ?_
    rw [hΨapp, Module.End.one_apply, ← hιπ, hπι, hπι]
  have hΨadd : ∀ p q, Ψ (p + q) = Ψ p + Ψ q := by
    intro p q
    refine LinearMap.ext fun n => ?_
    rw [LinearMap.add_apply, hΨapp, hΨapp, hΨapp, LinearMap.add_apply, map_add]
  have hcu : ∀ p : Module.End R M, e * p = p → p * e = p → IsUnit (Ψ p) → KSCU e p := by
    intro p hp1 hp2 hu
    set φ := (↑hu.unit⁻¹ : Module.End R N) with hφdef
    have hφ1 : φ * Ψ p = 1 := hu.val_inv_mul
    have hφ2 : Ψ p * φ = 1 := hu.mul_val_inv
    refine ⟨ι ∘ₗ φ ∘ₗ π, ?_, ?_, ?_, ?_⟩
    · refine LinearMap.ext fun z => ?_
      exact heN _ (φ (π z)).2
    · refine LinearMap.ext fun z => ?_
      show ι (φ (π (e z))) = ι (φ (π z))
      congr 2
      exact Subtype.ext (hee z)
    · refine LinearMap.ext fun z => ?_
      show ι (φ (π (p z))) = e z
      have : p z = p (ι (π z)) := by rw [hιπ, ← Module.End.mul_apply, hp2]
      rw [this, ← hΨapp, ← Module.End.mul_apply φ, hφ1, Module.End.one_apply, hιπ]
    · refine LinearMap.ext fun z => ?_
      show p (ι (φ (π z))) = e z
      rw [← hp1, Module.End.mul_apply, ← hιπ, ← hΨapp, ← Module.End.mul_apply (Ψ p), hφ2,
        Module.End.one_apply, hιπ]
  refine ⟨?_, ?_⟩
  · intro h0
    obtain ⟨n, hn⟩ := exists_ne (0 : N)
    apply hn
    apply Subtype.ext
    rw [← heN n n.2, h0, LinearMap.zero_apply]
    rfl
  · intro x y hx1 hx2 hy1 hy2 hx hy hxy
    obtain ⟨w, hw1, hw2, hw3, hw4⟩ := hxy
    have hxy2 : (x + y) * e = x + y := by rw [add_mul, hx2, hy2]
    have hunit : IsUnit (Ψ x + Ψ y) := by
      rw [← hΨadd]
      exact ⟨⟨Ψ (x + y), Ψ w, by rw [hΨmul _ _ hxy2, hw4, hΨe],
        by rw [hΨmul _ _ hw2, hw3, hΨe]⟩, rfl⟩
    by_cases hux : IsUnit (Ψ x)
    · exact hx (hcu x hx1 hx2 hux)
    by_cases huy : IsUnit (Ψ y)
    · exact hy (hcu y hy1 hy2 huy)
    exact hadd _ _ hux huy hunit

theorem ks_prim_of_loc {E : Type*} [Ring E] (f : E) (hf : f * f = f) (hL : KSLoc f) :
    KSPrim f := by
  refine ⟨hL.1, fun g hgg hg1 hg2 => ?_⟩
  have hfg1 : f * (f - g) = f - g := by rw [mul_sub, hf, hg1]
  have hfg2 : (f - g) * f = f - g := by rw [sub_mul, hf, hg2]
  by_cases hu : KSCU f g
  · right
    obtain ⟨v, -, -, -, hv⟩ := hu
    calc g = g * f := hg2.symm
      _ = g * (g * v) := by rw [hv]
      _ = f := by rw [← mul_assoc, hgg, hv]
  by_cases hu' : KSCU f (f - g)
  · left
    obtain ⟨v, -, -, hv, -⟩ := hu'
    calc g = f * g := hg1.symm
      _ = v * ((f - g) * g) := by rw [← mul_assoc, hv]
      _ = 0 := by rw [sub_mul, hg1, hgg, sub_self, mul_zero]
  exfalso
  have := hL.2 g (f - g) hg1 hg2 hfg1 hfg2 hu hu'
  rw [add_sub_cancel] at this
  exact this ⟨f, hf, hf, hf, hf⟩

theorem ks_main {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) {m n : ℕ}
    (A : Fin m → Submodule R M) (B : Fin n → Submodule R M)
    (hA : DirectSum.IsInternal A) (hB : DirectSum.IsInternal B)
    (hAi : ∀ i, IsIndecomposableModule R (A i)) (hBj : ∀ j, IsIndecomposableModule R (B j)) :
    m = n ∧ ∃ σ : Fin m ≃ Fin n, ∀ i, Nonempty (A i ≃ₗ[R] B (σ i)) := by
  rcases isEmpty_or_nonempty (Fin n) with hn | hn
  · have hn0 : n = 0 := Fin.isEmpty_iff.mp hn
    subst hn0
    have htop : (⊤ : Submodule R M) = ⊥ := by
      rw [← hB.submodule_iSup_eq_top, iSup_of_empty]
    have hm0 : m = 0 := by
      by_contra hm
      obtain ⟨i⟩ : Nonempty (Fin m) := ⟨⟨0, Nat.pos_of_ne_zero hm⟩⟩
      have := (hAi i).1
      obtain ⟨⟨x, hx⟩, hx0⟩ := exists_ne (0 : A i)
      apply hx0
      have : x ∈ (⊥ : Submodule R M) := by rw [← htop]; trivial
      exact Subtype.ext ((Submodule.mem_bot R).mp this)
    subst hm0
    exact ⟨rfl, Equiv.refl _, fun i => i.elim0⟩
  have hloc : ∀ (N : Submodule R M), IsIndecomposableModule R N →
      ∀ φ ψ : Module.End R N, ¬ IsUnit φ → ¬ IsUnit ψ → ¬ IsUnit (φ + ψ) := fun N hN =>
    (ks_end_local (hM.of_injective N.injective_subtype) hN).2
  obtain ⟨σ, hσ, hiso⟩ := ks_ring (ksProj A hA) Finset.univ (ksProj B hB) Finset.univ
    (fun i _ => ksProj_idem A hA i) (fun i _ j _ hij => ksProj_orth A hA i j hij)
    (fun i _ => ks_loc_of_proj (A i) _ (ksProj_mem A hA i) (fun x hx => ksProj_of_mem A hA i hx)
      (hAi i).1 (hloc _ (hAi i)))
    (fun j _ => ksProj_idem B hB j) (fun i _ j _ hij => ksProj_orth B hB i j hij)
    (fun j _ => ks_prim_of_loc _ (ksProj_idem B hB j)
      (ks_loc_of_proj (B j) _ (ksProj_mem B hB j) (fun x hx => ksProj_of_mem B hB j hx)
      (hBj j).1 (hloc _ (hBj j))))
    (by rw [ksProj_sum A hA, ksProj_sum B hB])
  rw [Finset.coe_univ, Finset.coe_univ, Set.bijOn_univ] at hσ
  set τ := Equiv.ofBijective σ hσ with hτdef
  refine ⟨by simpa using Fintype.card_congr τ, τ, fun i => ?_⟩
  obtain ⟨a, b, h1a, -, h1b, -, hba, hab⟩ := hiso i (Finset.mem_univ i)
  exact ks_iso_of_proj (A i) (B (σ i)) _ _ a b (ksProj_mem B hB _) (ksProj_mem A hA i)
    (fun x hx => ksProj_of_mem A hA i hx) (fun x hx => ksProj_of_mem B hB _ hx) h1a h1b hba hab

/-- Krull-Schmidt. If a module `M` (over any ring, possibly noncommutative) has finite length and
`M = M₁ ⊕ ⋯ ⊕ Mₘ = N₁ ⊕ ⋯ ⊕ Nₙ` with every `Mᵢ` and every `Nⱼ` indecomposable, then `m = n`
and there is a reordering `σ` with `Mᵢ ≅ N_σ(i)` for every `i`. -/
theorem krull_schmidt {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) {m n : ℕ}
    (A : Fin m → Submodule R M) (B : Fin n → Submodule R M)
    (hA : DirectSum.IsInternal A) (hB : DirectSum.IsInternal B)
    (hAi : ∀ i, IsIndecomposableModule R (A i)) (hBj : ∀ j, IsIndecomposableModule R (B j)) :
    m = n ∧ ∃ σ : Fin m ≃ Fin n, ∀ i, Nonempty (A i ≃ₗ[R] B (σ i)) := by
  exact ks_main hM A B hA hB hAi hBj

/-- Fitting's lemma. For an endomorphism `f` of a module `M` of finite length and every
`n ≥ ℓ(M)`, `M = ker fⁿ ⊕ im fⁿ`; `f` maps `ker fⁿ` into itself and is nilpotent there, and `f`
maps `im fⁿ` into itself and is invertible there. -/
theorem fitting_lemma {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
    (hM : IsFiniteLength R M) (f : Module.End R M) (n : ℕ) (hn : Module.length R M ≤ n) :
    IsCompl (LinearMap.ker (f ^ n)) (LinearMap.range (f ^ n)) ∧
    (∃ h : ∀ x ∈ LinearMap.ker (f ^ n), f x ∈ LinearMap.ker (f ^ n), IsNilpotent (f.restrict h)) ∧
    (∃ h : ∀ x ∈ LinearMap.range (f ^ n), f x ∈ LinearMap.range (f ^ n), IsUnit (f.restrict h)) := by
  exact ks_fitting hM f n hn

/-- An indecomposable module of finite length has a local endomorphism ring: `End_R(M)` is local
(in Mathlib's sense), and its non-units are closed under addition. -/
theorem end_local_of_indecomposable_finite_length {R M : Type*} [Ring R] [AddCommGroup M]
    [Module R M] (hM : IsFiniteLength R M) (hind : IsIndecomposableModule R M) :
    IsLocalRing (Module.End R M) ∧
    ∀ f g : Module.End R M, ¬ IsUnit f → ¬ IsUnit g → ¬ IsUnit (f + g) := by
  exact ks_end_local hM hind

-- Doubling on Z/12: f² = times 4 has kernel {0, 3, 6, 9} and image {0, 4, 8}, meeting only in 0.
example : (Finset.univ.filter fun x : ZMod 12 => 4 * x = 0) = {0, 3, 6, 9} := by decide
example : (Finset.univ.image fun x : ZMod 12 => 4 * x) = {0, 4, 8} := by decide
-- f³ = times 8 has the same kernel and image: the chains are stable from n = 2.
example : (Finset.univ.filter fun x : ZMod 12 => 8 * x = 0) = {0, 3, 6, 9} := by decide
example : (Finset.univ.image fun x : ZMod 12 => 8 * x) = {0, 4, 8} := by decide
-- f is nilpotent on the kernel (3 -> 6 -> 0) and invertible on the image (4 -> 8 -> 4).
example : (2 : ZMod 12) * 3 = 6 ∧ (2 : ZMod 12) * 6 = 0 ∧ (2 : ZMod 12) * 4 = 8 ∧
    (2 : ZMod 12) * 8 = 4 := by decide
-- Stopping at n = 1 fails: kernel {0, 6} and image (the even hours) share 6.
example : (Finset.univ.filter fun x : ZMod 12 => 2 * x = 0) = {0, 6} ∧
    (6 : ZMod 12) = 2 * 3 := by decide
-- End(Z/4) = Z/4: units 1 and 3, non-units 0 and 2, and non-units add to non-units.
example : (Finset.univ.filter fun a : ZMod 4 => ∃ b, a * b = 1) = {1, 3} := by decide
example : ∀ a b : ZMod 4, (∀ c, a * c ≠ 1) → (∀ c, b * c ≠ 1) → ∀ c, (a + b) * c ≠ 1 := by
  decide
-- Z/6 is not local: 2 and 3 are non-units, but 2 + 3 = 5 is a unit.
example : (∀ c : ZMod 6, 2 * c ≠ 1) ∧ (∀ c : ZMod 6, 3 * c ≠ 1) ∧ (2 + 3 : ZMod 6) * 5 = 1 := by
  decide
-- G = Z/4 + Z/2 + Z/2: |G[2]| = 8, |2G| = 2, |4G| = 1, so the pieces have sizes 4, 2, 2.
example : (Finset.univ.filter fun x : ZMod 4 × ZMod 2 × ZMod 2 => x + x = 0).card = 8 := by
  decide
example : (Finset.univ.image fun x : ZMod 4 × ZMod 2 × ZMod 2 => x + x).card = 2 := by decide
example : (Finset.univ.image fun x : ZMod 4 × ZMod 2 × ZMod 2 => (x + x) + (x + x)).card = 1 := by
  decide
-- Z[√-5]: the matrix [[1 + √-5, 2], [2, 1 - √-5]] has determinant 2.
example : (⟨1, 1⟩ * ⟨1, -1⟩ - 2 * 2 : ℤ√(-5)) = 2 := by decide
-- End(R) = R is not local: 3 and -2 have norms 9 and 4, not 1, yet 3 + (-2) = 1.
example : Zsqrtd.norm (3 : ℤ√(-5)) = 9 ∧ Zsqrtd.norm (-2 : ℤ√(-5)) = 4 ∧
    (3 + -2 : ℤ√(-5)) = 1 := by decide

#print axioms krull_schmidt
#print axioms fitting_lemma
#print axioms end_local_of_indecomposable_finite_length
#print axioms ks_chain_stops
#print axioms ks_ker_stable
#print axioms ks_range_stable
#print axioms ks_stable_of_length
#print axioms ks_fitting
#print axioms ks_unit_or_nilpotent
#print axioms ks_end_local
#print axioms ks_conj_identities
#print axioms ks_iso_trans
#print axioms ks_loc_sum
#print axioms ks_sum_mul_mem
#print axioms ks_sum_idem
#print axioms ks_ring
#print axioms ksProj_apply
#print axioms ksProj_mem
#print axioms ksProj_of_mem
#print axioms ksProj_of_mem_ne
#print axioms ksProj_idem
#print axioms ksProj_orth
#print axioms ksProj_sum
#print axioms ks_iso_of_proj
#print axioms ks_loc_of_proj
#print axioms ks_prim_of_loc
#print axioms ks_main
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'krull_schmidt' depends on axioms: [propext, Classical.choice, Quot.sound]
'fitting_lemma' depends on axioms: [propext, Classical.choice, Quot.sound]
'end_local_of_indecomposable_finite_length' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_chain_stops' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_ker_stable' depends on axioms: [propext, Quot.sound]
'ks_range_stable' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_stable_of_length' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_fitting' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_unit_or_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_end_local' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_conj_identities' depends on axioms: [propext]
'ks_iso_trans' does not depend on any axioms
'ks_loc_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_sum_mul_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_sum_idem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_of_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_of_mem_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_idem' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_orth' depends on axioms: [propext, Classical.choice, Quot.sound]
'ksProj_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_iso_of_proj' depends on axioms: [propext, Quot.sound]
'ks_loc_of_proj' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_prim_of_loc' depends on axioms: [propext, Classical.choice, Quot.sound]
'ks_main' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: tripling, $`x \mapsto 3x`$ on $`\mathbb{Z}/12`$. Which part is nilpotent? Read k = 3 in the line of all 12 maps. Answer: the nilpotent part has size 3, the copy of $`\mathbb{Z}/3`$, since 3 × 4 = 12 = 0 there, while tripling is invertible on $`\mathbb{Z}/4`$.
> - Guess first: $`x \mapsto 6x`$ on $`\mathbb{Z}/12`$. Is any part invertible? Read k = 6 in the same line. Answer: no. The nilpotent part has size 12, since 6 × 6 = 36 = 0 mod 12.
> - Guess first: in `local`, test only that non-units add to non-units, and drop the two products. Do any verdicts change? Answer: no. L still passes and the 2 by 2 rings still fail, as Step 1 predicts: closure under addition already makes the non-units an ideal.
> - Guess first: in `phi` only, replace $`1 - \sqrt{-5}`$ by $`3 - \sqrt{-5}`$. Answer: the new matrix has determinant $`4 + 2\sqrt{-5}`$, not 2, so `psi` no longer undoes it: the round-trip line prints no and an assert fails.

---

## The usual mistake

> [!warning]
> **Thinking the pieces themselves are unique.** Krull-Schmidt matches pieces up to isomorphism, not as subsets. G has 48 different splittings. The obvious one uses (1, 0, 0), (0, 1, 0) and (0, 0, 1); another uses (1, 0, 0), (2, 1, 0) and (0, 1, 1). Only the shapes 4, 2, 2 are fixed, as a vector space fixes its dimension but not a basis.
>
> Smaller traps:
> - **Calling a ring local because it has one maximal two-sided ideal.** $`M_2(\mathbb{Q})`$ has only 0 as a proper two-sided ideal, yet $`E_{11} + E_{22} = 1`$ with both non-units. The test is on left ideals, or on non-units.
> - **Taking a one-sided undo for a unit.** In a local ring they agree (Step 1). In general they do not: on infinite sequences, deleting the first entry undoes shifting right, but not the other way round.
> - **Expecting uniqueness over any ring.** Over $`\mathbb{Z}[\sqrt{-5}]`$, $`R \oplus R \cong I \oplus I`$ with I not isomorphic to R. Uniqueness needs local endomorphism rings.

---

## Where you meet it in real life

- **Jordan normal form.** A square complex matrix A makes $`\mathbb{C}^n`$ a module of finite length over the polynomials. Its Jordan blocks are the indecomposable pieces, so their sizes are unique, and Fitting's split of $`A - \lambda`$ cuts off the generalised eigenspace of $`\lambda`$.
- **Representations in characteristic p.** Over $`\mathbb{F}_2`$ a representation of a finite group need not split into irreducible parts. It still splits into indecomposable ones, uniquely.
- **Splitting modules by computer.** Programs that decompose matrix representations over finite fields look for a map that is neither nilpotent nor invertible, and split by Fitting's lemma.
- **Finite abelian groups.** The structure theorem writes such a group as a sum of cyclic groups of prime-power size. Krull-Schmidt is the uniqueness half: $`\mathbb{Z}/4 \oplus \mathbb{Z}/2 \oplus \mathbb{Z}/2`$ is never $`\mathbb{Z}/8 \oplus \mathbb{Z}/2`$.
- **Projective modules of algebras.** The house example T splits as its two columns, each with local endomorphism ring $`\mathbb{Q}`$, so every splitting of T has one copy of each.

> **Say it back**
> A ring is local when its non-units form an ideal, and in a noncommutative ring the left, right and two-sided versions of this agree. Fitting's lemma splits a module of finite length, for any one map, into a part where the map dies out and a part where it is invertible; doubling splits the 12-hour clock into {0, 3, 6, 9} and {0, 4, 8}. So every map of an unsplittable module of finite length is nilpotent or invertible, and its endomorphism ring is local. In a local ring a sum that is a unit has a unit term, and that lets pieces of two splittings be exchanged one at a time, which proves the Krull-Schmidt theorem. Without finite length it fails: over the integers with the square root of −5 adjoined, two copies of the ring equal two copies of an ideal that is not the ring.

---

## What this builds on

- [The Jacobson radical](07-jacobson-radical.md): the meet of the maximal left ideals, which in a local ring is exactly the set of non-units.
- [Localisation](../06-Schemes%20and%20Modern%20Language/03-localisation-and-local-rings.md): local rings in the commutative case, with the same sum test for non-units.
- [Modules](../06-Schemes%20and%20Modern%20Language/05-modules-and-the-structure-theorem.md): modules, direct sums, and the cyclic pieces of a finite abelian group.
- [Composition series](../../03-Algebra/08-Groups/14-composition-series-and-jordan-holder.md): chains that cannot be refined, and Jordan-Holder, which makes the length well defined.
- [Direct products](../../03-Algebra/08-Groups/07-direct-products.md): splitting a group into factors, here $`\mathbb{Z}/12 \cong \mathbb{Z}/4 \times \mathbb{Z}/3`$.
- [Ideals factor uniquely even where numbers do not](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/04-ideals-and-unique-factorisation-in-dedekind-domains.md): ideals of $`\mathbb{Z}[\sqrt{-5}]`$ and the product $`I^2 = (2)`$.
- [Class groups](../../21-Algebraic%20and%20analytic%20number%20theory/06-Algebraic%20Numbers/05-class-groups-and-the-minkowski-bound.md): why I is not principal, the class of order 2 that makes Step 6 work.

## Where this goes next

- [Semiperfect rings and projective covers](10-semiperfect-rings-and-projective-covers.md): the next card. Rings whose identity splits into idempotents with local corners, so their projective modules obey Krull-Schmidt.
- [Quivers and path algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/01-quivers-and-path-algebras.md): representations of a directed graph by matrices, sorted into indecomposables that Krull-Schmidt makes well defined.
- [Orders in quaternion algebras](../13-Ring%20Constructions/11-quaternion-orders-and-the-hurwitz-integers.md): the Hurwitz integers, with 24 units and a division algorithm, form a maximal order in Hamilton's quaternions over Q, and the Lipschitz quaternions with 8 units do not.
- [Quivers and path algebras](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/01-quivers-and-path-algebras.md): a directed graph's paths, multiplied by joining end to start, form an algebra whose modules are exactly the ways of placing a vector space at each vertex and a linear map on each arrow.
- [Gabriel's theorem](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/03-gabriels-theorem-and-finite-representation-type.md): a connected quiver has only finitely many indecomposable representations exactly when its underlying graph is one of the simply laced Dynkin diagrams A_n, D_n, E_6, E_7, E_8, and then they match the positive roots.
- [Auslander-Reiten theory](../14-Representations%20of%20Algebras%20and%20Hopf%20Algebras/05-auslander-reiten-sequences-and-the-ar-quiver.md): almost split sequences 0 -> tau M -> E -> M -> 0 exist over a finite-dimensional algebra and record its irreducible maps in a quiver of indecomposables, which for A_3 can be built by knitting.

The question this card leaves open: Krull-Schmidt says the indecomposable pieces are unique, but which indecomposable modules does a given ring have, and are there finitely many?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131. Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Chapter 7, "Local Rings, Semilocal Rings, and Idempotents": the equivalent definitions of a local ring, Fitting's lemma and the Krull-Schmidt theorem.
- Anderson, Frank W., and Kent R. Fuller. *Rings and Categories of Modules*, 2nd ed. Graduate Texts in Mathematics 13. Springer, 1992. [doi:10.1007/978-1-4612-4418-9](https://doi.org/10.1007/978-1-4612-4418-9). The chapter "Finiteness Conditions for Modules": modules of finite length and the Krull-Schmidt-Azumaya theorem.
- Facchini, Alberto. *Module Theory: Endomorphism Rings and Direct Sum Decompositions in Some Classes of Modules*. Progress in Mathematics 167. Birkhäuser, 1998. [doi:10.1007/978-3-0348-8774-8](https://doi.org/10.1007/978-3-0348-8774-8). Chapter 2, "The Krull-Schmidt-Remak-Azumaya Theorem": the statement for infinite direct sums used in Step 5.
- Azumaya, Gorô. "Corrections and Supplementaries to My Paper concerning Krull-Remak-Schmidt's Theorem." *Nagoya Mathematical Journal* 1 (1950): 117–124. [doi:10.1017/S002776300002290X](https://doi.org/10.1017/S002776300002290X). The original theorem for sums of modules with local endomorphism rings.
