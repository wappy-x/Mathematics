# Yoneda Ext: higher Ext groups as long exact sequences, added by Baer sum and multiplied by splicing

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Derived Functors and Derived Categories](../README.md#s10) → Yoneda Ext

---

## General Overview

Take the ring $`A = \mathbb{F}_2[x]/(x^2)`$: polynomials in x with coefficients 0 and 1, where $`x^2 = 0`$. It has exactly four members: 0, 1, x and 1 + x. Let $`k = \mathbb{F}_2`$ be the two-member module (a set that adds and can be multiplied by members of the ring) on which x acts as 0.

A contains a copy of k: the multiples of x, $`\{0, x\}`$. When that copy is counted as zero, what is left is k again. So A glues k under k. The gluing does not split: in A, x moves 1 to x, but in the side-by-side version $`k \oplus k`$, x kills everything. That gluing, an **extension** of k by k, is one member of $`\mathrm{Ext}^1(k, k)`$. Call it t.

[Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md) ended on a question: Ext¹ counts gluings of two pieces, so what do Ext², Ext³, … count? The answer is longer gluings. Join two copies of t end to end: $`0 \to k \to A \to A \to k \to 0`$, with "times x" in the middle. That chain of two middle modules is a member of Ext², and it is $`t \cdot t = t^2`$. Chaining n copies gives $`t^n`$ in $`\mathrm{Ext}^n`$, and none of them is 0. So the classes multiply like the powers of one letter: the Ext ring of k is the polynomial ring $`\mathbb{F}_2[t]`$.

Classes also add. Over the integers, $`\mathrm{Ext}^1(\mathbb{Z}/3, \mathbb{Z}/3) = \mathbb{Z}/3`$ has three members. Two of them use the 9-hour clock $`\mathbb{Z}/9`$, with $`\mathbb{Z}/3`$ inside as $`\{0, 3, 6\}`$. They differ in the end map: one reads $`1 \mapsto 1`$, the other $`1 \mapsto 2`$. The **Baer sum**, built below, adds the first to itself and returns the second: $`1 + 1 = 2`$.

**Ext of M and N in degree n is the set of exact sequences from N to M with n modules in between, counted up to equivalence; the Baer sum adds two of them by matching their ends, and splicing an n-step sequence to an m-step one multiplies them into an (n + m)-step one, which over F2[x]/(x²) makes the Ext ring of F2 the polynomial ring F2[t].**

**What kind of fact this is:** the Baer sum and the splice are constructions, shown well defined in Why it works. That n-step sequences give exactly the members of $`\mathrm{Ext}^n`$ is a theorem: its proof shape is on the card, the details are in a fold, and the full proof is in Mac Lane, chapter III. That the Ext ring of k over A is $`\mathbb{F}_2[t]`$ is a theorem proved on this card.

### The picture: splicing t to itself

```mermaid
flowchart LR
    N["k"] -->|"1 ↦ x"| E2["A"]
    E2 -->|"a + bx ↦ a"| J["k (the joint)"]
    J -->|"1 ↦ x"| E1["A"]
    E1 -->|"a + bx ↦ a"| M["k"]
    E2 -.->|"spliced map: times x"| E1
```

The top row is two copies of t. Splicing drops the joint and keeps the composite map $`A \to k \to A`$, which is "times x". The result, $`0 \to k \to A \xrightarrow{x} A \to k \to 0`$, is $`t^2`$.

---

## The formula

Carried over, each in one line:

- A sequence of module maps is **exact** when each map's image is the next map's kernel ([Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md)).
- A **projective resolution** $`\cdots \to P_1 \to P_0 \to M \to 0`$ is an exact sequence of projective modules (free ones, here), with maps $`d_i : P_i \to P_{i-1}`$. $`\mathrm{Ext}^n(M, N)`$ is the n-th gap after applying $`\mathrm{Hom}(-, N)`$, the module of linear maps into N ([Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md)).
- Ext is the derived functor of Hom: a **functor** sends modules to modules and maps to maps, and its **derived functors** measure how far it is from preserving exactness ([Derived functors](06-derived-functors-and-delta-functors.md)).
- A map $`f : P_n \to N`$ that dies on $`P_{n+1}`$ is a **cocycle**. One of the form $`g \circ d_n`$ is a **coboundary**. Ext is cocycles with coboundaries counted as zero.

New here. An **n-extension** of M by N is an exact sequence with n modules in between:

```math
\xi : \; 0 \to N \to E_n \to E_{n-1} \to \cdots \to E_1 \to M \to 0
```

A **map of n-extensions** is a map $`E_i \to E'_i`$ at each spot, with every square commuting and the identity on N and on M. Two n-extensions are **equivalent**, written $`\xi \sim \xi'`$, when a chain of such maps joins them, each map pointing either way.

```math
\mathrm{Ext}^n_R(M, N) \;\cong\; \{\, n\text{-extensions of } M \text{ by } N \,\} / \sim
```

**Read it aloud:** Ext n of M and N matches, one for one, the exact sequences from N to M with n modules in between, counted up to equivalence.

The **Baer sum** of two 1-extensions $`0 \to N \xrightarrow{\iota} E \xrightarrow{\pi} M \to 0`$ and $`0 \to N \xrightarrow{\iota'} E' \xrightarrow{\pi'} M \to 0`$:

```math
E +_B E' \;=\; \{\, (e, e') : \pi(e) = \pi'(e') \,\} \;/\; \{\, (\iota(a), -\iota'(a)) : a \in N \,\}
```

**Read it aloud:** take the pairs that lie over the same member of M (a **pullback**: matching over a shared target), then let a copy of N on the left cancel the same copy on the right.

N goes in as $`a \mapsto (\iota(a), 0)`$, and the end map is $`(e, e') \mapsto \pi(e)`$. For $`n \ge 2`$ the two steps happen at opposite ends. Put the sequences side by side, with $`E_i \oplus E'_i`$ at each spot. Keep only the pairs in $`E_1 \oplus E'_1`$ over the same member of M, and divide $`E_n \oplus E'_n`$ by $`\{(\iota(a), -\iota'(a))\}`$. For n = 1 both steps act on one module, which gives the formula above.

The **Yoneda product** splices. Take $`\xi`$ in $`\mathrm{Ext}^n(M, N)`$ ending $`E_1 \to M`$, and $`\eta`$ in $`\mathrm{Ext}^m(L, M)`$ starting $`M \to F_m`$:

```math
\xi \cdot \eta \;:\; 0 \to N \to E_n \to \cdots \to E_1 \longrightarrow F_m \to \cdots \to F_1 \to L \to 0, \qquad \mathrm{Ext}^n(M, N) \times \mathrm{Ext}^m(L, M) \to \mathrm{Ext}^{n+m}(L, N)
```

**Read it aloud:** to multiply, drop the shared M and join the two sequences by the map through M; an n-step class times an m-step class is an (n + m)-step class.

With $`M = N = L = k`$, every pair of classes can be multiplied. The **Ext ring** $`\mathrm{Ext}^*(k, k)`$ is all the degrees together, with the Baer sum as addition and splicing as multiplication. For the house example:

```math
\mathrm{Ext}^*_{A}(k, k) \;=\; \mathbb{F}_2[t], \qquad t = \big[\, 0 \to k \xrightarrow{1 \mapsto x} A \xrightarrow{a + bx \mapsto a} k \to 0 \,\big] \in \mathrm{Ext}^1
```

**Read it aloud:** the Ext ring of F2 over F2[x]/(x²) is the polynomial ring in one letter t, and t is the class of A glued over k.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | the ring of scalars | $`A = \mathbb{F}_2[x]/(x^2)`$, or $`\mathbb{Z}`$ | $`x^3`$ in place of $`x^2`$: $`t^2`$ becomes 0 |
| $`A`$, $`x`$, $`A_2`$ | the house ring, its letter with $`x^2 = 0`$, and the same four members seen over $`\mathbb{F}_2[x]/(x^3)`$ | members 0, 1, x, 1 + x | — |
| $`k`$ | the field $`\mathbb{F}_2`$, a module with x acting as 0 | $`\{0, 1\}`$ | — |
| $`M`$, $`N`$, $`L`$ | the end module, the start module, a third end for products | all k; or all $`\mathbb{Z}/3`$ | — |
| $`n`$, $`m`$ | the number of middle modules: the degree | t has 1, $`t^2`$ has 2 | each step up, one more middle module |
| $`E_i`$, $`F_i`$ | the middle modules | A each time; $`\mathbb{Z}/9`$ | — |
| $`\iota`$, $`\pi`$ (and $`\iota'`$, $`\pi'`$ for a second sequence) | the map in from N, the end map onto M | $`1 \mapsto x`$, $`a + bx \mapsto a`$; $`1 \mapsto 3`$, $`1 \mapsto 1`$ | — |
| $`\xi`$, $`\eta`$, $`\sim`$ | two n-extensions; equivalence by chains of maps | t and t | — |
| $`+_B`$, $`\xi \cdot \eta`$ | the Baer sum; the Yoneda product, by splicing | class 1 + class 1 = class 2; $`t \cdot t = t^2`$ | three copies of class 1: class 0 |
| $`t`$, $`u`$ | the class of A glued over k; over $`x^3`$, a new class in degree 2 | t generates $`\mathrm{Ext}^1_A(k, k)`$ | $`t^n \neq 0`$ for every n over A |
| $`P_i`$, $`d_i`$, $`f_i`$, $`h_i`$, $`g`$, $`K`$, $`\psi`$, $`\partial`$ | resolution pieces and their maps; a lift into a sequence; a chain homotopy; a map $`A \to k`$; in the fold, the image $`d_n(P_n)`$, a cocycle seen as a map $`K \to N`$, and a sequence's own map | $`P_i = A`$, $`d_i`$ is times x, $`f_i(1) = 1`$ | — |
| $`s`$, $`c`$ | a member of E over 1 in M; its carry, the class | in $`\mathbb{Z}/9`$ with $`1 \mapsto 2`$: s = 2, c = 2 | — |

### When it holds

- **Every spot is exact.** Drop exactness at one joint and the lift of Why it works can fail to exist, so the sequence has no class.
- **Equivalence is by chains of maps, not by isomorphic middles.** For $`n \ge 2`$ a map of sequences need not be one-to-one or onto in the middle. Over $`\mathbb{F}_2[x]/(x^3)`$ the spliced sequence $`0 \to k \to A_2 \to A_2 \to k \to 0`$ has class 0, the same as the trivial $`0 \to k \xrightarrow{1} k \xrightarrow{0} k \xrightarrow{1} k \to 0`$, though their middles differ. Here $`A_2 = \mathbb{F}_2[x]/(x^2)`$, viewed as a module over the larger ring.
- **The Baer sum needs the same two ends, and the splice needs a shared joint.** You can add t to t, but not to a sequence ending in another module.
- **The ring must not split everything.** Over the field $`\mathbb{F}_2`$ every exact sequence splits, $`\mathrm{Ext}^1 = 0`$ and the Ext ring is $`\mathbb{F}_2`$ alone. Over $`\mathbb{Z}`$, Ext stops at degree 1, so every splice of two integer extensions has class 0.
- **The product's order and sign matter in general.** Here every coefficient is 0 or 1, so signs vanish and $`\mathbb{F}_2[t]`$ is commutative. Over other rings, books differ on the sign attached to a splice; check the convention before comparing.

---

## Why it works

### Step 0: a resolution lifts into every exact sequence

A projective resolution of M is the most general way to reach M by exact steps. Free modules can send their basis anywhere, so the resolution can be mapped, step by step, into any n-extension. The last step of that map lands in N. It is a map $`P_n \to N`$, a cocycle, and so a member of $`\mathrm{Ext}^n`$.

Two different liftings differ by a **chain homotopy** (a family of maps $`P_i \to E_{i+2}`$, one step further left than the lifts, as on [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md)). That changes the last map only by a coboundary. So the class does not depend on the choices. Everything else on the card follows from this one move.

### Step 1: from a sequence to a class

Take an n-extension $`\xi`$ and the resolution of M. Choose $`f_0 : P_0 \to E_1`$ over the identity of M. This is possible because $`P_0`$ is free and $`E_1 \to M`$ is onto. Then $`f_0 \circ d_1`$ maps $`P_1`$ to the kernel of $`E_1 \to M`$, which by exactness is the image of $`E_2`$. So $`f_0 \circ d_1`$ lifts to $`f_1 : P_1 \to E_2`$, and so on. The last lift, $`f_n : P_n \to N`$, is the class.

On t over A: the resolution of k is $`\cdots \xrightarrow{x} A \xrightarrow{x} A \to k`$, every map "times x". A map out of A is fixed by where 1 goes.

- $`f_0(1)`$ must lie over 1 in k: it is 1 or 1 + x.
- $`f_1(1)`$ must satisfy $`\iota(f_1(1)) = f_0(x) = x\, f_0(1) = x`$. So $`f_1(1) = 1`$.

Both lifts give 1. The class of t is the nonzero member of $`\mathrm{Ext}^1`$.

### Step 2: from a class back to a sequence

Run Step 1 backwards. Given a cocycle $`f : P_n \to N`$, cut the resolution after $`P_{n-1}`$ and glue N onto it along f. The result is an n-extension whose lift returns f. Equivalent sequences give the same class, and every class comes from a sequence. That is Yoneda's identification of Ext with n-extensions. The fold has the details.

<details>
<summary>Detailed proof: classes and n-extensions match one for one</summary>

Write $`K = d_n(P_n)`$ inside $`P_{n-1}`$, so that $`0 \to K \to P_{n-1} \to \cdots \to P_0 \to M \to 0`$ is exact. Exactness at $`P_n`$ says a cocycle $`f`$, which vanishes on $`d_{n+1}(P_{n+1})`$, is the same as a map $`\psi : K \to N`$.

Class to sequence. Form the pushout (gluing along a shared part)

$`\displaystyle E_n = (N \oplus P_{n-1}) \,/\, \{(\psi(c), -c) : c \in K\}`$

and keep $`E_i = P_{i-1}`$ for $`i < n`$. The sequence $`0 \to N \to E_n \to P_{n-2} \to \cdots \to P_0 \to M \to 0`$ is exact, and lifting the resolution into it by identities returns $`\psi`$.

Sequence to class to sequence. Given $`\xi`$ with a lift $`(f_0, \ldots, f_n)`$, the maps $`f_i`$ and $`(a, p) \mapsto \iota(a) + f_{n-1}(p)`$ form a map of n-extensions from the glued sequence to $`\xi`$. Both ends are identities, so the two are equivalent.

Equivalent sequences give the same class. A map $`\xi \to \xi'`$ of n-extensions turns a lift into $`\xi`$ into a lift into $`\xi'`$ with the same last map, because the map is the identity on N. A chain of maps pointing either way keeps the class at each link.

Different lifts give the same class. If $`f`$ and $`f'`$ are two lifts, $`f - f'`$ lifts the zero map of M. Build $`h_i : P_i \to E_{i+2}`$ step by step with $`f_i - f'_i = h_{i-1} d_i + \partial h_i`$, where $`\partial`$ is the sequence's own map. At the end $`f_n - f'_n = h_{n-1} \circ d_n`$, a coboundary.

</details>

### Step 3: the Baer sum adds classes

For a 1-extension of a cyclic module, the class has a short name, the **carry**: lift the generator of M to some s in E, apply the resolution's first map to it, and read the result as $`\iota(c)`$. The member c of N is the carry.

Lift into the Baer sum by pairs: $`f_0(1) = (s, s')`$, where s and s′ are lifts into E and E′. The carry of the pair is the pair of carries. In the quotient, $`(\iota(a), \iota'(b))`$ equals $`(\iota(a + b), 0)`$, because $`(\iota(b), -\iota'(b))`$ counts as zero. So the class of the sum is $`a + b`$.

On the clocks: the resolution of $`\mathbb{Z}/3`$ is $`0 \to \mathbb{Z} \xrightarrow{3} \mathbb{Z} \to \mathbb{Z}/3`$, so the carry comes from lifting 1 of M to s in E and multiplying by 3.

- Z/9 with end map $`1 \mapsto 1`$: $`s = 1`$, $`3s = 3 = \iota(1)`$. Class 1.
- Z/9 with end map $`1 \mapsto 2`$: $`s = 2`$, $`3s = 6 = \iota(2)`$. Class 2.
- Their Baer sum with $`1 \mapsto 1`$ twice: $`s = (1, 1)`$, $`3s = (3, 3)`$. Subtract $`(6, 3) = (\iota(2), -\iota(2))`$ to get $`(6, 0) = \iota(2)`$. Class 2.

So the Baer sum of class 1 with itself is class 2: $`\mathbb{Z}/9`$ with end map $`1 \mapsto 2`$. The check finds 3 isomorphisms between them that fix both ends, and none to the $`1 \mapsto 1`$ version.

### Step 4: splicing is composition of lifts

Lift the resolution of L into the spliced sequence $`\xi \cdot \eta`$. The first m steps run through $`\eta`$ and end in a map $`P_m \to M`$: the cocycle of $`\eta`$. The next n steps run through $`\xi`$. They lift that cocycle along the resolution of M and then apply the comparison of $`\xi`$.

So the class of the splice is "lift the cocycle of $`\eta`$ along the resolution, then compose with the cocycle of $`\xi`$". That is the product written with resolutions alone. The check computes both ways and they agree.

The product is associative, because splicing three sequences gives the same sequence in either order. It has a unit: the identity of M, in degree 0.

### Step 5: the Ext ring of k over A is F2[t]

**The sizes.** The resolution of k is $`\cdots \xrightarrow{x} A \xrightarrow{x} A \xrightarrow{x} A \to k`$. A map $`g : A \to k`$ is fixed by $`g(1)`$, so $`\mathrm{Hom}(A, k)`$ has 2 members. Every induced map sends g to $`g \circ x`$, and $`g(x) = x\,g(1) = 0`$ since x acts as 0 on k. All the maps are zero, so every $`\mathrm{Ext}^n_A(k, k)`$ has exactly 2 members: 0 and one other.

**The powers.** Splicing n copies of t gives $`0 \to k \to A \xrightarrow{x} \cdots \xrightarrow{x} A \to k \to 0`$, with n copies of A. This is the resolution itself, cut off and capped by k. Lift by $`f_i(1) = 1`$ at every step. The last map is $`A \to k`$, $`1 \mapsto 1`$, which is not 0. So $`t^n`$ is the nonzero member of $`\mathrm{Ext}^n`$.

**The ring.** Each degree is $`\{0, t^n\}`$ and $`t^a \cdot t^b = t^{a+b}`$, because splicing $`t^a`$ to $`t^b`$ is literally $`t^{a+b}`$. That is the polynomial ring $`\mathbb{F}_2[t]`$, with t in degree 1.

$`t^2`$ is the two-step sequence $`0 \to k \to A \xrightarrow{x} A \to k \to 0`$. It does not split: its class is not 0, so no chain of maps joins it to the trivial sequence $`0 \to k \xrightarrow{1} k \xrightarrow{0} k \xrightarrow{1} k \to 0`$.

### Step 6: why x³ breaks the pattern

Over $`\mathbb{F}_2[x]/(x^3)`$, the module $`A_2 = \mathbb{F}_2[x]/(x^2)`$ still glues k under k, so t exists, with class 1. Now the resolution of k alternates: "times x", then "times x²", then x again. Lift into the spliced $`0 \to k \to A_2 \xrightarrow{x} A_2 \to k \to 0`$:

- $`f_0(1)`$ lies over 1: it is 1 or 1 + x.
- $`f_1(1)`$ must satisfy $`x \cdot f_1(1) = x \cdot f_0(1) = x`$: it is 1 or 1 + x.
- $`f_2(1)`$ must satisfy $`\iota(f_2(1)) = f_1(x^2) = x^2 f_1(1)`$, and $`x^2 = 0`$ on $`A_2`$. So $`f_2(1) = 0`$.

So $`t^2 = 0`$ there, though $`\mathrm{Ext}^2`$ still has 2 members. Its nonzero member is a new class, not a product of degree-1 classes. The ring is then $`\mathbb{F}_2[u] \otimes \Lambda(t)`$ (polynomials in a degree-2 letter u, times 1 and t with $`t^2 = 0`$), not $`\mathbb{F}_2[t]`$. The check confirms $`t^2 = 0`$ and the size of $`\mathrm{Ext}^2`$; the rest of that ring is stated, not checked.

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| the ring | $`A = \mathbb{F}_2[x]/(x^2)`$ | 4 members: 0, 1, x, 1 + x |
| t | $`0 \to k \xrightarrow{1 \mapsto x} A \xrightarrow{a + bx \mapsto a} k \to 0`$ | exact |
| resolution | $`\cdots \to A \xrightarrow{x} A \xrightarrow{x} A \to k`$ | every map times x |
| apply Hom into k | $`g \mapsto g \circ x`$, and $`g(x) = x\,g(1) = 0`$ | every map 0 |
| Ext sizes | 2 cocycles ÷ 1 coboundary | 2 in degrees 0 to 4 |
| lift into $`t^2`$ | $`f_0(1), f_1(1) \in \{1, 1 + x\}`$, $`f_2(1) = 1`$ | 4 lifts, all class 1 |
| $`t^n`$ | n copies of A, $`2^n`$ lifts | 2, 4, 8, 16 lifts, class 1 each |
| product | $`t^a \cdot t^b`$ for $`a + b \le 4`$ | **always $`t^{a+b} \neq 0`$: the ring is $`\mathbb{F}_2[t]`$** |
| clock classes | carry $`3s = \iota(c)`$ | $`1 \mapsto 1`$: c = 1; $`1 \mapsto 2`$: c = 2 |
| Baer pullback | pairs $`(e, e')`$ with $`e \equiv e' \pmod 3`$ | 27 members |
| divide | by $`\{(3a, -3a)\}`$, 3 members | 9 members |
| carry of the sum | $`3 \cdot (1, 1) = (3, 3) \sim (6, 0) = \iota(2)`$ | **class 2: $`\mathbb{Z}/9`$ with end map $`1 \mapsto 2`$** |

So the gluing of F2 under itself by A can be chained to any length without ever becoming trivial, and adding the 9-hour clock to itself as a gluing doubles its class.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Baer sum as the direct sum $`\mathbb{Z}/9 \oplus \mathbb{Z}/9`$ | 81 members, not 9 | no matching over M and no cancelling of N |
| Pull back, but skip the quotient | 27 members, not 9 | N sits inside twice |
| Divide by the diagonal $`\{(3a, 3a)\}`$ | class 0, the split $`\mathbb{Z}/3 \oplus \mathbb{Z}/3`$, not 2 | that computes 1 − 1 |
| Ring $`\mathbb{F}_2[x]/(x^3)`$ in place of $`x^2`$ | $`t \cdot t`$ has class 0, though $`\mathrm{Ext}^2`$ has 2 members | $`x^2 \neq 0`$ in the ring, and the lift dies; the Ext ring is not $`\mathbb{F}_2[t]`$ |
| The field $`\mathbb{F}_2`$ in place of A | $`\mathrm{Ext}^1`$ has 1 member | over a field every sequence splits |

The code prints all five.

---

## Code, from first principles, and it actually runs

Nothing is imported. A member of $`\mathbb{F}_2[x]/(x^j)`$ is a bitmask, and a map between such modules is fixed by the image of 1. On the house example the code takes three roads, each reaching the class its own way. Road 1 counts $`\mathrm{Ext}^n`$ from the resolution. Road 2 builds each spliced sequence, checks it is exact member by member, and tries every lift of the resolution into it. Road 3 multiplies cocycles on the resolution alone, by lifting and composing. All three must agree. Over the integers the Baer sum is built member by member. Its class comes from the carry and is confirmed by counting isomorphisms that fix both ends. In the output, a module list such as `[1, 2, 1]` means k, A, k: the number is j in $`\mathbb{F}_2[x]/(x^j)`$.

### Python

```python
# Yoneda Ext -- the check behind the card.  Standard library only, nothing imported.
# Part 1: the ring R = F2[x]/(x^m) and the module k = F2, on which x acts as 0.
# A member of the cyclic module A_j = F2[x]/(x^j) is a bitmask (bit r = coefficient
# of x^r), and a map between cyclic modules is fixed by the image u of 1.
# Three roads: Ext^n from the free resolution; the class of a spliced n-step
# sequence, by lifting the resolution into it; and the product of two cocycles,
# by lifting one along the resolution and composing.  All must agree.
# Part 2: over the integers, Ext^1(Z/3, Z/3) and the Baer sum, built member by member.

def mul(a, b, l):                        # product of two F2 polynomials, cut off at x^l
    r = 0
    for i in range(l):
        if a >> i & 1:
            r ^= b << i
    return r & ((1 << l) - 1)

def deg(m, i):                           # resolution of k over F2[x]/(x^m): d_i is x, x^(m-1), x, ...
    return 1 if i % 2 else m - 1

def ext_size(m, n):                      # road 1: |Ext^n(k, k)| = |ker d*_(n+1)| / |im d*_n|, Hom(R, k) = k
    ker = [g for g in (0, 1) if mul(1 << deg(m, n + 1), g, 1) == 0]
    img = {mul(1 << deg(m, n), g, 1) for g in (0, 1)} if n else {0}
    return len(ker) // len(img)

def exact(js, us):                       # A_js[0] -> A_js[1] -> ..., map k sends 1 to us[k]
    for k in range(len(js)):
        ker = {e for e in range(1 << js[k]) if k == len(us) or mul(e, us[k], js[k + 1]) == 0}
        img = {mul(e, us[k - 1], js[k]) for e in range(1 << js[k - 1])} if k else {0}
        if ker != img:
            return False
    return True

def splice(s1, s2):                      # glue N -> ... -> M to M -> ... -> L at M
    (j1, u1), (j2, u2) = s1, s2
    return j1[:-1] + j2[1:], u1[:-1] + [mul(u1[-1], u2[0], j2[1])] + u2[1:]

def seq_class(m, s):                     # road 2: every lift of the resolution into the sequence
    js, us = s
    n = len(us) - 1
    lifts = [[e] for e in range(1 << js[n]) if mul(e, us[n], js[n + 1]) == 1]
    for i in range(1, n + 1):
        t, new = n - i, []
        for f in lifts:
            want = mul(1 << deg(m, i), f[-1], js[t + 1])          # f_(i-1)(d_i(1))
            new += [f + [e] for e in range(1 << js[t]) if mul(e, us[t], js[t + 1]) == want]
        lifts = new
    return len(lifts), sorted({f[-1] for f in lifts})

def cocycle_product(m, a, b):            # road 3: lift the cocycle of t^b, then apply that of t^a
    lifts = [[g] for g in range(1 << m) if g & 1]
    for i in range(1, a + 1):
        new = []
        for g in lifts:
            want = mul(1 << deg(m, b + i), g[-1], m)
            new += [g + [h] for h in range(1 << m) if mul(1 << deg(m, i), h, m) == want]
        lifts = new
    return sorted({g[-1] & 1 for g in lifts})

t = ([1, 2, 1], [2, 1])                  # 0 -> k -> A -> k -> 0: 1 -> x, then a + bx -> a
print("A = F2[x]/(x^2) has 4 members 0, 1, x, 1+x; t is 0 -> k -> A -> k -> 0, exact:", exact(*t))
for m, name in ((2, "F2[x]/(x^2)"), (3, "F2[x]/(x^3)"), (1, "the field F2")):
    print(f"{name}: sizes of Ext^0..Ext^4(k, k) from the resolution:", [ext_size(m, n) for n in range(5)])
assert [ext_size(2, n) for n in range(5)] == [2] * 5 and ext_size(1, 1) == 1
pw = {1: t}
for n in range(1, 5):
    nl, cl = seq_class(2, pw[n])
    print(f"t^{n}: modules {pw[n][0]}, exact {exact(*pw[n])}, lifts tried {nl}, classes seen {cl}")
    assert exact(*pw[n]) and cl == [1] and nl == 2 ** n
    pw[n + 1] = splice(pw[n], t)
print("products t^a.t^b (a, b): spliced sequence class / cocycle product")
for a, b in ((1, 1), (1, 2), (2, 1), (1, 3), (2, 2), (3, 1)):
    sp, cp = seq_class(2, splice(pw[a], pw[b]))[1], cocycle_product(2, a, b)
    print(f"  ({a}, {b}) -> degree {a + b}: {sp} / {cp}")
    assert sp == cp == [1]
t2 = splice(t, t)
print("t^2 is 0 -> k -> A -> A -> k -> 0, middle map", t2[1][1], "= times x; over F2[x]/(x^2) class",
      seq_class(2, t2)[1])
c3 = seq_class(3, t2)[1]
print("same sequence over F2[x]/(x^3): t class", seq_class(3, t)[1], "but t.t class", c3,
      "and cocycle product", cocycle_product(3, 1, 1))
assert c3 == cocycle_product(3, 1, 1) == [0] and ext_size(3, 2) == 2

# ---- Part 2: over the integers, extensions 0 -> Z/3 -> E -> Z/3 -> 0 ----
def z9(a):                               # Z/9, N in by 1 -> 3, end map 1 -> a (mod 3)
    return dict(E=list(range(9)), add=lambda u, v: (u + v) % 9, i={n: 3 * n for n in range(3)},
                p={e: a * e % 3 for e in range(9)}, act=lambda e: 3 * e % 9)

def carry(X):                            # lift 1 of M to s; d_1 = (times 3) sends s to i(c); c is the class
    return sorted({c for s in X['E'] if X['p'][s] == 1 for c, v in X['i'].items() if v == X['act'](s)})

def baer(X, Y, anti=True):               # pull back over M, then divide by {(i n, -i n)}
    zero = Y['i'][0]
    neg = (lambda e: next(f for f in Y['E'] if Y['add'](e, f) == zero)) if anti else (lambda e: e)
    rel = [(X['i'][n], neg(Y['i'][n])) for n in X['i']]
    rep = lambda u, v: min((X['add'](u, r), Y['add'](v, q)) for r, q in rel)
    P = [(u, v) for u in X['E'] for v in Y['E'] if X['p'][u] == Y['p'][v]]
    E = sorted({rep(u, v) for u, v in P})
    return dict(E=E, add=lambda s, w: rep(X['add'](s[0], w[0]), Y['add'](s[1], w[1])), pull=len(P),
                i={n: rep(X['i'][n], zero) for n in X['i']}, p={e: X['p'][e[0]] for e in E},
                act=lambda s: rep(X['act'](s[0]), Y['act'](s[1])))

def times(X, k, e):
    r = X['i'][0]
    for _ in range(k): r = X['add'](r, e)
    return r

def equivalences(Y, X):                  # maps Y -> X, fixing N and M, sending a generator of Y anywhere
    g = next(e for e in Y['E'] if len({times(Y, k, e) for k in range(9)}) == 9)
    good = 0
    for h in X['E']:
        phi = {times(Y, k, g): times(X, k, h) for k in range(9)}
        good += len(set(phi.values())) == 9 and all(phi[Y['i'][n]] == X['i'][n] for n in range(3)) \
            and all(X['p'][phi[y]] == Y['p'][y] for y in Y['E'])
    return good

E1, E2 = z9(1), z9(2)
ext1 = len(E1['i']) // len({3 * u % len(E1['i']) for u in E1['i']})   # Hom(Z, N) = N, modulo (times 3)^*
print("Ext^1_Z(Z/3, Z/3) = N/3N has", ext1, "members")
print(f"class of Z/9, end map 1 -> 1: {carry(E1)}; end map 1 -> 2: {carry(E2)}")
S = baer(E1, E1)
print(f"Baer sum of Z/9 (1 -> 1) with itself: pullback {S['pull']} members, sum {len(S['E'])} members,"
      f" class {carry(S)}")
print(f"equivalences from it to Z/9 with end map 1 -> 2: {equivalences(S, E2)}; to 1 -> 1: {equivalences(S, E1)}")
assert carry(E1) == [1] and carry(E2) == [2] and carry(S) == [2] and equivalences(S, E2) == 3 and equivalences(S, E1) == 0
T = baer(S, E1)
print(f"Baer sum three times: {len(T['E'])} members, class {carry(T)}, every member times 3 is 0:",
      all(times(T, 3, e) == T['i'][0] for e in T['E']))
F = baer(E2, E2)
print("Baer sum of Z/9 (1 -> 2) with itself: class", carry(F))
A = dict(E=[0, 1, 2, 3], add=lambda u, v: u ^ v, i={0: 0, 1: 2}, p={e: e & 1 for e in range(4)},
         act=lambda e: e << 1 & 3)
B = baer(A, A)
print(f"over F2[x]/(x^2), t + t: {len(B['E'])} members, class {carry(B)}, x kills every member:",
      all(B['act'](e) == B['i'][0] for e in B['E']))
assert carry(T) == [0] and carry(F) == [1] and carry(B) == [0] and ext1 == len({*carry(E1), *carry(E2), *carry(T)}) == 3
D = baer(E1, E1, anti=False)
print(f"mistakes: Z/9 + Z/9 has {len(E1['E']) * len(E2['E'])} members; pullback alone {S['pull']};"
      f" dividing by the diagonal gives class {carry(D)} and {len(D['E'])} members")
assert carry(D) == [0] and len(S['E']) == 9
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
A = F2[x]/(x^2) has 4 members 0, 1, x, 1+x; t is 0 -> k -> A -> k -> 0, exact: True
F2[x]/(x^2): sizes of Ext^0..Ext^4(k, k) from the resolution: [2, 2, 2, 2, 2]
F2[x]/(x^3): sizes of Ext^0..Ext^4(k, k) from the resolution: [2, 2, 2, 2, 2]
the field F2: sizes of Ext^0..Ext^4(k, k) from the resolution: [2, 1, 1, 1, 1]
t^1: modules [1, 2, 1], exact True, lifts tried 2, classes seen [1]
t^2: modules [1, 2, 2, 1], exact True, lifts tried 4, classes seen [1]
t^3: modules [1, 2, 2, 2, 1], exact True, lifts tried 8, classes seen [1]
t^4: modules [1, 2, 2, 2, 2, 1], exact True, lifts tried 16, classes seen [1]
products t^a.t^b (a, b): spliced sequence class / cocycle product
  (1, 1) -> degree 2: [1] / [1]
  (1, 2) -> degree 3: [1] / [1]
  (2, 1) -> degree 3: [1] / [1]
  (1, 3) -> degree 4: [1] / [1]
  (2, 2) -> degree 4: [1] / [1]
  (3, 1) -> degree 4: [1] / [1]
t^2 is 0 -> k -> A -> A -> k -> 0, middle map 2 = times x; over F2[x]/(x^2) class [1]
same sequence over F2[x]/(x^3): t class [1] but t.t class [0] and cocycle product [0]
Ext^1_Z(Z/3, Z/3) = N/3N has 3 members
class of Z/9, end map 1 -> 1: [1]; end map 1 -> 2: [2]
Baer sum of Z/9 (1 -> 1) with itself: pullback 27 members, sum 9 members, class [2]
equivalences from it to Z/9 with end map 1 -> 2: 3; to 1 -> 1: 0
Baer sum three times: 9 members, class [0], every member times 3 is 0: True
Baer sum of Z/9 (1 -> 2) with itself: class [1]
over F2[x]/(x^2), t + t: 4 members, class [0], x kills every member: True
mistakes: Z/9 + Z/9 has 81 members; pullback alone 27; dividing by the diagonal gives class [0] and 9 members
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`.

```rust
// Yoneda Ext -- the same check as the Python, in Rust.  No crates.
// Part 1: the ring R = F2[x]/(x^m) and the module k = F2, on which x acts as 0.
// A member of the cyclic module A_j = F2[x]/(x^j) is a bitmask (bit r = coefficient
// of x^r), and a map between cyclic modules is fixed by the image u of 1.
// Three roads: Ext^n from the free resolution; the class of a spliced n-step
// sequence, by lifting the resolution into it; and the product of two cocycles,
// by lifting one along the resolution and composing.  All must agree.
// Part 2: over the integers, Ext^1(Z/3, Z/3) and the Baer sum, built member by member.
use std::collections::BTreeSet;

fn mul(a: u32, b: u32, l: u32) -> u32 { // product of two F2 polynomials, cut off at x^l
    let mut r = 0;
    for i in 0..l { if a >> i & 1 == 1 { r ^= b << i; } }
    r & ((1 << l) - 1)
}
fn deg(m: u32, i: usize) -> u32 { if i % 2 == 1 { 1 } else { m - 1 } }
fn ext_size(m: u32, n: usize) -> usize { // road 1: |ker d*_(n+1)| / |im d*_n|
    let ker = (0..2).filter(|&g| mul(1 << deg(m, n + 1), g, 1) == 0).count();
    let img: BTreeSet<u32> = if n > 0 { (0..2).map(|g| mul(1 << deg(m, n), g, 1)).collect() } else { [0].into() };
    ker / img.len()
}
type Seq = (Vec<u32>, Vec<u32>);
fn exact(s: &Seq) -> bool {
    let (js, us) = s;
    for k in 0..js.len() {
        let ker: BTreeSet<u32> = (0..1 << js[k]).filter(|&e| k == us.len() || mul(e, us[k], js[k + 1]) == 0).collect();
        let img: BTreeSet<u32> = if k > 0 { (0..1 << js[k - 1]).map(|e| mul(e, us[k - 1], js[k])).collect() } else { [0].into() };
        if ker != img { return false; }
    }
    true
}
fn splice(s1: &Seq, s2: &Seq) -> Seq {
    let mut js = s1.0[..s1.0.len() - 1].to_vec();
    js.extend_from_slice(&s2.0[1..]);
    let mut us = s1.1[..s1.1.len() - 1].to_vec();
    us.push(mul(s1.1[s1.1.len() - 1], s2.1[0], s2.0[1]));
    us.extend_from_slice(&s2.1[1..]);
    (js, us)
}
fn seq_class(m: u32, s: &Seq) -> (usize, Vec<u32>) { // road 2: every lift of the resolution
    let (js, us) = s;
    let n = us.len() - 1;
    let mut lifts: Vec<Vec<u32>> = (0..1 << js[n]).filter(|&e| mul(e, us[n], js[n + 1]) == 1).map(|e| vec![e]).collect();
    for i in 1..=n {
        let t = n - i;
        let mut new = vec![];
        for f in &lifts {
            let want = mul(1 << deg(m, i), *f.last().unwrap(), js[t + 1]);
            for e in 0..1 << js[t] {
                if mul(e, us[t], js[t + 1]) == want { let mut g = f.clone(); g.push(e); new.push(g); }
            }
        }
        lifts = new;
    }
    let cl: BTreeSet<u32> = lifts.iter().map(|f| *f.last().unwrap()).collect();
    (lifts.len(), cl.into_iter().collect())
}
fn cocycle_product(m: u32, a: usize, b: usize) -> Vec<u32> { // road 3: lift, then compose
    let mut lifts: Vec<Vec<u32>> = (0..1 << m).filter(|g| g & 1 == 1).map(|g| vec![g]).collect();
    for i in 1..=a {
        let mut new = vec![];
        for g in &lifts {
            let want = mul(1 << deg(m, b + i), *g.last().unwrap(), m);
            for h in 0..1 << m { if mul(1 << deg(m, i), h, m) == want { let mut q = g.clone(); q.push(h); new.push(q); } }
        }
        lifts = new;
    }
    let cl: BTreeSet<u32> = lifts.iter().map(|g| g.last().unwrap() & 1).collect();
    cl.into_iter().collect()
}
fn fv<T: std::fmt::Display>(v: &[T]) -> String {
    format!("[{}]", v.iter().map(|x| x.to_string()).collect::<Vec<_>>().join(", "))
}
fn tf(b: bool) -> &'static str { if b { "True" } else { "False" } }

// ---- Part 2: an extension 0 -> N -> E -> M -> 0 as tables on member numbers ----
struct Ext { add: Vec<Vec<usize>>, i: Vec<usize>, p: Vec<usize>, act: Vec<usize>, pull: usize }
fn z9(a: usize) -> Ext { // Z/9, N in by 1 -> 3, end map 1 -> a (mod 3)
    Ext { add: (0..9).map(|u| (0..9).map(|v| (u + v) % 9).collect()).collect(), i: (0..3).map(|n| 3 * n).collect(),
          p: (0..9).map(|e| a * e % 3).collect(), act: (0..9).map(|e| 3 * e % 9).collect(), pull: 0 }
}
fn carry(x: &Ext) -> Vec<usize> { // lift 1 of M to s; d_1 sends s to i(c); c is the class
    let mut cs = BTreeSet::new();
    for s in 0..x.p.len() { if x.p[s] == 1 { for (c, &v) in x.i.iter().enumerate() { if v == x.act[s] { cs.insert(c); } } } }
    cs.into_iter().collect()
}
fn baer(x: &Ext, y: &Ext, anti: bool) -> Ext { // pull back over M, then divide by {(i n, -i n)}
    let zero = y.i[0];
    let neg = |e: usize| if anti { (0..y.p.len()).find(|&f| y.add[e][f] == zero).unwrap() } else { e };
    let rel: Vec<(usize, usize)> = (0..x.i.len()).map(|n| (x.i[n], neg(y.i[n]))).collect();
    let rep = |u: usize, v: usize| rel.iter().map(|&(r, q)| (x.add[u][r], y.add[v][q])).min().unwrap();
    let mut pull = 0;
    let mut set = BTreeSet::new();
    for u in 0..x.p.len() { for v in 0..y.p.len() { if x.p[u] == y.p[v] { pull += 1; set.insert(rep(u, v)); } } }
    let els: Vec<(usize, usize)> = set.into_iter().collect();
    let idx = |e: (usize, usize)| els.binary_search(&e).unwrap();
    Ext { add: els.iter().map(|s| els.iter().map(|w| idx(rep(x.add[s.0][w.0], y.add[s.1][w.1]))).collect()).collect(),
          i: (0..x.i.len()).map(|n| idx(rep(x.i[n], zero))).collect(), p: els.iter().map(|e| x.p[e.0]).collect(),
          act: els.iter().map(|e| idx(rep(x.act[e.0], y.act[e.1]))).collect(), pull }
}
fn times(x: &Ext, k: usize, e: usize) -> usize { let mut r = x.i[0]; for _ in 0..k { r = x.add[r][e]; } r }
fn equivalences(y: &Ext, x: &Ext) -> usize { // maps Y -> X fixing N and M, a generator of Y sent anywhere
    let g = (0..y.p.len()).find(|&e| (0..9).map(|k| times(y, k, e)).collect::<BTreeSet<_>>().len() == 9).unwrap();
    let mut good = 0;
    for h in 0..x.p.len() {
        let mut phi = vec![0; 9];
        for k in 0..9 { phi[times(y, k, g)] = times(x, k, h); }
        let bij = phi.iter().collect::<BTreeSet<_>>().len() == 9;
        if bij && (0..3).all(|n| phi[y.i[n]] == x.i[n]) && (0..9).all(|e| x.p[phi[e]] == y.p[e]) { good += 1; }
    }
    good
}

fn main() {
    let t: Seq = (vec![1, 2, 1], vec![2, 1]); // 0 -> k -> A -> k -> 0: 1 -> x, then a + bx -> a
    println!("A = F2[x]/(x^2) has 4 members 0, 1, x, 1+x; t is 0 -> k -> A -> k -> 0, exact: {}", tf(exact(&t)));
    for (m, name) in [(2, "F2[x]/(x^2)"), (3, "F2[x]/(x^3)"), (1, "the field F2")] {
        let v: Vec<usize> = (0..5).map(|n| ext_size(m, n)).collect();
        println!("{}: sizes of Ext^0..Ext^4(k, k) from the resolution: {}", name, fv(&v));
    }
    assert!((0..5).all(|n| ext_size(2, n) == 2) && ext_size(1, 1) == 1);
    let mut pw: Vec<Seq> = vec![t.clone(), t.clone()];
    for n in 1..5 {
        let (nl, cl) = seq_class(2, &pw[n]);
        println!("t^{}: modules {}, exact {}, lifts tried {}, classes seen {}", n, fv(&pw[n].0), tf(exact(&pw[n])), nl, fv(&cl));
        assert!(exact(&pw[n]) && cl == vec![1] && nl == 1 << n);
        let next = splice(&pw[n], &t);
        pw.push(next);
    }
    println!("products t^a.t^b (a, b): spliced sequence class / cocycle product");
    for (a, b) in [(1, 1), (1, 2), (2, 1), (1, 3), (2, 2), (3, 1)] {
        let (sp, cp) = (seq_class(2, &splice(&pw[a], &pw[b])).1, cocycle_product(2, a, b));
        println!("  ({}, {}) -> degree {}: {} / {}", a, b, a + b, fv(&sp), fv(&cp));
        assert!(sp == vec![1] && cp == vec![1]);
    }
    let t2 = splice(&t, &t);
    println!("t^2 is 0 -> k -> A -> A -> k -> 0, middle map {} = times x; over F2[x]/(x^2) class {}", t2.1[1], fv(&seq_class(2, &t2).1));
    let c3 = seq_class(3, &t2).1;
    println!("same sequence over F2[x]/(x^3): t class {} but t.t class {} and cocycle product {}",
             fv(&seq_class(3, &t).1), fv(&c3), fv(&cocycle_product(3, 1, 1)));
    assert!(c3 == vec![0] && cocycle_product(3, 1, 1) == vec![0] && ext_size(3, 2) == 2);

    let (e1, e2) = (z9(1), z9(2));
    let image: BTreeSet<usize> = (0..e1.i.len()).map(|u| 3 * u % e1.i.len()).collect();   // Hom(Z, N) = N, modulo (times 3)^*
    let ext1 = e1.i.len() / image.len();
    println!("Ext^1_Z(Z/3, Z/3) = N/3N has {} members", ext1);
    println!("class of Z/9, end map 1 -> 1: {}; end map 1 -> 2: {}", fv(&carry(&e1)), fv(&carry(&e2)));
    let s = baer(&e1, &e1, true);
    println!("Baer sum of Z/9 (1 -> 1) with itself: pullback {} members, sum {} members, class {}", s.pull, s.p.len(), fv(&carry(&s)));
    println!("equivalences from it to Z/9 with end map 1 -> 2: {}; to 1 -> 1: {}", equivalences(&s, &e2), equivalences(&s, &e1));
    assert!(carry(&e1) == vec![1] && carry(&e2) == vec![2] && carry(&s) == vec![2] && equivalences(&s, &e2) == 3 && equivalences(&s, &e1) == 0);
    let tt = baer(&s, &e1, true);
    println!("Baer sum three times: {} members, class {}, every member times 3 is 0: {}", tt.p.len(), fv(&carry(&tt)),
             tf((0..tt.p.len()).all(|e| times(&tt, 3, e) == tt.i[0])));
    let f = baer(&e2, &e2, true);
    println!("Baer sum of Z/9 (1 -> 2) with itself: class {}", fv(&carry(&f)));
    let a = Ext { add: (0..4).map(|u| (0..4).map(|v| u ^ v).collect()).collect(), i: vec![0, 2],
                  p: (0..4).map(|e| e & 1).collect(), act: (0..4).map(|e| e << 1 & 3).collect(), pull: 0 };
    let b = baer(&a, &a, true);
    println!("over F2[x]/(x^2), t + t: {} members, class {}, x kills every member: {}", b.p.len(), fv(&carry(&b)),
             tf((0..b.p.len()).all(|e| b.act[e] == b.i[0])));
    let classes: BTreeSet<usize> = [carry(&e1), carry(&e2), carry(&tt)].concat().into_iter().collect();
    assert!(carry(&tt) == vec![0] && carry(&f) == vec![1] && carry(&b) == vec![0] && ext1 == classes.len() && ext1 == 3);
    let d = baer(&e1, &e1, false);
    println!("mistakes: Z/9 + Z/9 has {} members; pullback alone {}; dividing by the diagonal gives class {} and {} members",
             e1.p.len() * e2.p.len(), s.pull, fv(&carry(&d)), d.p.len());
    assert!(carry(&d) == vec![0] && s.p.len() == 9);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
A = F2[x]/(x^2) has 4 members 0, 1, x, 1+x; t is 0 -> k -> A -> k -> 0, exact: True
F2[x]/(x^2): sizes of Ext^0..Ext^4(k, k) from the resolution: [2, 2, 2, 2, 2]
F2[x]/(x^3): sizes of Ext^0..Ext^4(k, k) from the resolution: [2, 2, 2, 2, 2]
the field F2: sizes of Ext^0..Ext^4(k, k) from the resolution: [2, 1, 1, 1, 1]
t^1: modules [1, 2, 1], exact True, lifts tried 2, classes seen [1]
t^2: modules [1, 2, 2, 1], exact True, lifts tried 4, classes seen [1]
t^3: modules [1, 2, 2, 2, 1], exact True, lifts tried 8, classes seen [1]
t^4: modules [1, 2, 2, 2, 2, 1], exact True, lifts tried 16, classes seen [1]
products t^a.t^b (a, b): spliced sequence class / cocycle product
  (1, 1) -> degree 2: [1] / [1]
  (1, 2) -> degree 3: [1] / [1]
  (2, 1) -> degree 3: [1] / [1]
  (1, 3) -> degree 4: [1] / [1]
  (2, 2) -> degree 4: [1] / [1]
  (3, 1) -> degree 4: [1] / [1]
t^2 is 0 -> k -> A -> A -> k -> 0, middle map 2 = times x; over F2[x]/(x^2) class [1]
same sequence over F2[x]/(x^3): t class [1] but t.t class [0] and cocycle product [0]
Ext^1_Z(Z/3, Z/3) = N/3N has 3 members
class of Z/9, end map 1 -> 1: [1]; end map 1 -> 2: [2]
Baer sum of Z/9 (1 -> 1) with itself: pullback 27 members, sum 9 members, class [2]
equivalences from it to Z/9 with end map 1 -> 2: 3; to 1 -> 1: 0
Baer sum three times: 9 members, class [0], every member times 3 is 0: True
Baer sum of Z/9 (1 -> 2) with itself: class [1]
over F2[x]/(x^2), t + t: 4 members, class [0], x kills every member: True
mistakes: Z/9 + Z/9 has 81 members; pullback alone 27; dividing by the diagonal gives class [0] and 9 members
ALL CHECKS PASS
```

### Lean

Lean proves the house example's Ext ring in every degree, and one Baer sum over the integers.

- Take t, the class of A glued over k. Then $`t^n \neq 0`$ for every n, so splicing n copies of t never gives 0.
- Take any degree n. Then every member of $`\mathrm{Ext}^n(k, k)`$ is 0 or $`t^n`$, so each degree has exactly 2 members.
- Take any degrees a and b. Then splicing gives $`t^a \cdot t^b = t^{a+b}`$, so the Ext ring is $`\mathbb{F}_2[t]`$.
- Over the integers, take $`\mathbb{Z}/9`$ with end map $`1 \mapsto 1`$, and again with $`1 \mapsto 2`$. Then the Baer sum of the first with itself is the second.
- The same two clocks have different classes.
- In $`\mathbb{Z}/9`$ the carries are $`3 \cdot 1 = 3 = \iota(1)`$ and $`3 \cdot 2 = 6 = \iota(2)`$.
- For the Baer sum, $`(3, 3) - (6, 3) = (6, 0)`$ in $`\mathbb{Z}/9`$.
- The Baer pullback has 27 members out of 81 pairs. Dividing by 3 leaves 9.
- In $`\mathbb{Z}/3`$, $`1 + 1 + 1 = 0`$ and $`2 + 2 = 1`$.

The lifts, the $`x^3`$ ring and the isomorphism counts are left to the Python and Rust checks, on the printed cases only.

```lean
-- Yoneda Ext: over A = F2[x]/(x^2) the Ext groups of F2 under the Yoneda product form the polynomial ring F2[t], and over the integers the Baer sum of the Z/9 extension of Z/3 by Z/3 with itself is the Z/9 extension with end map 1 to 2.
import Mathlib.Algebra.Category.ModuleCat.Ext.HasExt
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExtClass
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Data.ZMod.Basic

open CategoryTheory Abelian Polynomial

noncomputable section

namespace YonedaExt

/-! ### The house example: A = F₂[x]/(x²) and the module k = F₂ -/

/-- The house ring `A = F₂[x]/(x²)`. -/
abbrev A : Type := (ZMod 2)[X] ⧸ Ideal.span {(X ^ 2 : (ZMod 2)[X])}

/-- The letter `x` in `A`, with `x² = 0`. -/
abbrev x : A := Ideal.Quotient.mk _ X

/-- The module `k = F₂` over `A`, on which `x` acts as `0`, realised as `A/(x)`. -/
abbrev k : ModuleCat.{0} A := ModuleCat.of A (A ⧸ Ideal.span {x})

/-- `A` as a module over itself. -/
abbrev Amod : ModuleCat.{0} A := ModuleCat.of A A

/-- The map `k → A`, `1 ↦ x`. -/
def ι : k ⟶ Amod :=
  ModuleCat.ofHom ((Ideal.span {x}).liftQ (LinearMap.mulLeft A x) (by
    rw [Ideal.span_le, Set.singleton_subset_iff]
    refine LinearMap.mem_ker.mpr ?_
    show x * x = 0
    rw [← map_mul, Ideal.Quotient.eq_zero_iff_mem, ← pow_two]
    exact Ideal.mem_span_singleton_self _))

/-- The end map `A → k`, `a + b x ↦ a`. -/
def π : Amod ⟶ k := ModuleCat.ofHom (Ideal.span {x}).mkQ

/-- The sequence `0 → k → A → k → 0` (maps `1 ↦ x` and `a + b x ↦ a`) whose class is `t`. -/
def S : ShortComplex (ModuleCat.{0} A) :=
  ShortComplex.mk ι π (by
    refine ModuleCat.hom_ext (Submodule.linearMap_qext _ (LinearMap.ext fun a => ?_))
    simp only [ι, π, ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp,
      Function.comp_apply, LinearMap.zero_apply, ModuleCat.hom_zero, Submodule.mkQ_apply,
      Submodule.liftQ_apply, LinearMap.mulLeft_apply]
    exact (Submodule.Quotient.mk_eq_zero _).mpr
      (Ideal.mul_mem_right a _ (Ideal.mem_span_singleton_self x)))

/-- The Yoneda powers `t^n ∈ Ext^n(k, k)`: `t^0` is the identity of `k`, and `t^(n+1)` splices
one more copy of `t` onto `t^n` (the Yoneda product, `Ext.comp`). -/
def tpow (t : Ext k k 1) : (n : ℕ) → Ext k k n
  | 0 => Ext.mk₀ (𝟙 k)
  | n + 1 => (tpow t n).comp t rfl

/-! ### Helper lemmas for the house example -/

lemma tpow_zero' (t : Ext k k 1) : tpow t 0 = Ext.mk₀ (𝟙 k) := rfl

lemma tpow_succ' (t : Ext k k 1) (n : ℕ) : tpow t (n + 1) = (tpow t n).comp t rfl := rfl

lemma tpow_one' (t : Ext k k 1) : tpow t 1 = t := Ext.mk₀_id_comp t

lemma tpow_comp_tpow (t : Ext k k 1) (a b : ℕ) : ∀ (c : ℕ) (h : a + b = c),
    (tpow t a).comp (tpow t b) h = tpow t c := by
  induction b with
  | zero => intro c h; subst h; exact Ext.comp_mk₀_id _
  | succ b ih =>
    intro c h
    subst h
    rw [tpow_succ' t b, ← Ext.comp_assoc (tpow t a) (tpow t b) t rfl rfl
      (show a + b + 1 = a + (b + 1) by omega), ih (a + b) rfl]
    rfl

lemma ext_comp_tpow (t : Ext k k 1) (n : ℕ) (h : 1 + n = n + 1) :
    t.comp (tpow t n) h = tpow t (n + 1) := by
  have := tpow_comp_tpow t 1 n (n + 1) h
  rwa [tpow_one'] at this

lemma x_mul_x : x * x = 0 := by
  rw [← map_mul, Ideal.Quotient.eq_zero_iff_mem, ← pow_two]
  exact Ideal.mem_span_singleton_self _

lemma A_nontrivial : Nontrivial A := by
  apply Ideal.Quotient.nontrivial_iff.mpr
  rw [Ne, Ideal.span_singleton_eq_top]
  intro h
  rw [pow_two] at h
  exact not_isUnit_X (isUnit_of_mul_isUnit_left h)

lemma x_not_isUnit : ¬ IsUnit x := by
  intro h
  have := A_nontrivial
  have h2 : IsUnit (x * x) := h.mul h
  rw [x_mul_x] at h2
  exact not_isUnit_zero h2

lemma one_ne_zero_k : (Submodule.Quotient.mk 1 : A ⧸ Ideal.span {x}) ≠ 0 := by
  rw [Ne, Submodule.Quotient.mk_eq_zero, ← Ideal.eq_top_iff_one, Ideal.span_singleton_eq_top]
  exact x_not_isUnit

lemma k_cases (q : A ⧸ Ideal.span {x}) : q = 0 ∨ q = Submodule.Quotient.mk 1 := by
  obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective q
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective a
  let φ := (Ideal.Quotient.mk (Ideal.span {x})).comp
    (Ideal.Quotient.mk (Ideal.span {(X ^ 2 : (ZMod 2)[X])}))
  have hX : φ X = φ 0 := by
    rw [map_zero]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _)
  have hp : φ p = φ (C (p.coeff 0)) := by
    conv_lhs => rw [← Polynomial.divX_mul_X_add p]
    rw [map_add, map_mul, hX, ← map_mul, mul_zero, map_zero, zero_add]
  change φ p = 0 ∨ φ p = Ideal.Quotient.mk _ (Ideal.Quotient.mk _ 1)
  rw [hp]
  rcases (by decide : ∀ c : ZMod 2, c = 0 ∨ c = 1) (p.coeff 0) with h | h <;> rw [h] <;> simp [φ]

lemma hom_k (f : k ⟶ k) : f = 0 ∨ f = 𝟙 k := by
  have key : ∀ a : A, f.hom (Submodule.Quotient.mk a) =
      a • f.hom (Submodule.Quotient.mk 1) := by
    intro a
    rw [← map_smul, ← Submodule.Quotient.mk_smul, smul_eq_mul, mul_one]
  rcases k_cases (f.hom (Submodule.Quotient.mk 1)) with h | h
  · left
    refine ModuleCat.hom_ext (LinearMap.ext fun q => ?_)
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [key, h, smul_zero]
    rfl
  · right
    refine ModuleCat.hom_ext (LinearMap.ext fun q => ?_)
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [key, h, ← Submodule.Quotient.mk_smul, smul_eq_mul, mul_one]
    rfl

lemma ι_comp_ne_id (g : Amod ⟶ k) : ι ≫ g ≠ 𝟙 k := by
  intro h
  have h1 := congrArg (fun f : k ⟶ k => f.hom (Submodule.Quotient.mk 1)) h
  have hι : ι.hom (Submodule.Quotient.mk 1) = x • (1 : A) := by
    show (Ideal.span {x}).liftQ _ _ (Submodule.Quotient.mk 1) = _
    rw [Submodule.liftQ_apply, LinearMap.mulLeft_apply, smul_eq_mul]
  have hx : ∀ q : k, x • q = 0 := by
    intro q
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, smul_eq_mul]
    exact Ideal.mul_mem_right a _ (Ideal.mem_span_singleton_self x)
  simp only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
    LinearMap.id_coe, id_eq] at h1
  rw [hι, map_smul, hx] at h1
  exact one_ne_zero_k h1.symm

/-- **The Ext ring of `F₂` over `F₂[x]/(x²)` is the polynomial ring `F₂[t]`.**
Let `t ∈ Ext¹(k, k)` be the class of the exact sequence `0 → k → A → k → 0`
(maps `1 ↦ x`, `a + b x ↦ a`). Then in every degree `n`, splicing `n` copies of `t`
gives a class `tⁿ` that is never `0`; every member of `Extⁿ(k, k)` is `0` or `tⁿ`
(so each degree has exactly two members); and the Yoneda product (splicing) multiplies
`tᵃ · tᵇ = tᵃ⁺ᵇ`. -/
theorem ext_ring_eq_polynomial_ring (hS : S.ShortExact) :
    (∀ n : ℕ, tpow hS.extClass n ≠ 0) ∧
    (∀ (n : ℕ) (e : Ext k k n), e = 0 ∨ e = tpow hS.extClass n) ∧
    (∀ a b : ℕ, (tpow hS.extClass a).comp (tpow hS.extClass b) rfl =
      tpow hS.extClass (a + b)) := by
  have : Projective S.X₂ := (inferInstance : Projective Amod)
  have hsucc : ∀ n : ℕ, hS.extClass.comp (tpow hS.extClass n) (by omega : 1 + n = n + 1) =
      tpow hS.extClass (n + 1) := fun n => ext_comp_tpow _ n _
  refine ⟨fun n => ?_, fun n => ?_, fun a b => tpow_comp_tpow _ a b _ rfl⟩
  · induction n with
    | zero =>
      show Ext.mk₀ (𝟙 k) ≠ 0
      rw [Ne, Ext.mk₀_eq_zero_iff]
      intro h
      apply one_ne_zero_k
      have h1 := congrArg (fun f : k ⟶ k => f.hom (Submodule.Quotient.mk 1)) h
      simpa using h1
    | succ n ih =>
      intro h0
      rw [← hsucc n] at h0
      obtain ⟨x₂, hx₂⟩ := Ext.contravariant_sequence_exact₁ hS k (tpow hS.extClass n) _ h0
      cases n with
      | zero =>
        obtain ⟨g, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₂
        rw [Ext.mk₀_comp_mk₀] at hx₂
        exact ι_comp_ne_id g ((Ext.mk₀_bijective _ _).1 hx₂)
      | succ m =>
        exact ih (by rw [← hx₂, Ext.eq_zero_of_projective x₂, Ext.comp_zero]; rfl)
  · induction n with
    | zero =>
      intro e
      obtain ⟨f, rfl⟩ := (Ext.mk₀_bijective _ _).2 e
      rcases hom_k f with rfl | rfl
      · left; exact Ext.mk₀_zero _ _
      · right; rfl
    | succ n ih =>
      intro e
      have h3 : (Ext.mk₀ S.g).comp e (zero_add _) = 0 := Ext.eq_zero_of_projective _
      obtain ⟨y, rfl⟩ := Ext.contravariant_sequence_exact₃ hS k e h3 (n₀ := n) (by omega)
      rcases ih y with rfl | rfl
      · left; exact Ext.comp_zero _ _ _ _ _
      · right; exact hsucc n

/-! ### Over the integers: the Baer sum of the 9-hour clock with itself -/

/-- `ℤ/3` as an abelian group (a `ℤ`-module). -/
abbrev Z3 : ModuleCat.{0} ℤ := ModuleCat.of ℤ (ZMod 3)

/-- `ℤ/9` as an abelian group (a `ℤ`-module). -/
abbrev Z9 : ModuleCat.{0} ℤ := ModuleCat.of ℤ (ZMod 9)

/-- The map `ℤ/3 → ℤ/9`, `1 ↦ 3`, onto `{0, 3, 6}`. -/
def ιZ : Z3 ⟶ Z9 :=
  ModuleCat.ofHom (ZMod.lift 3 ⟨zmultiplesHom (ZMod 9) 3, by decide⟩).toIntLinearMap

/-- The end map `ℤ/9 → ℤ/3`, `1 ↦ a`. -/
def πZ (a : ℤ) : Z9 ⟶ Z3 :=
  ModuleCat.ofHom
    (a • (ZMod.castHom (show 3 ∣ 9 by norm_num) (ZMod 3)).toAddMonoidHom.toIntLinearMap)

/-- The sequence `0 → ℤ/3 → ℤ/9 → ℤ/3 → 0` with maps `1 ↦ 3` and end map `1 ↦ a`. -/
def SZ (a : ℤ) : ShortComplex (ModuleCat.{0} ℤ) :=
  ShortComplex.mk ιZ (πZ a) (by
    have h : ∀ e : ZMod 3,
        ZMod.castHom (show 3 ∣ 9 by norm_num) (ZMod 3) (ιZ.hom e) = 0 := by
      decide
    refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
    simp [πZ, h])

/-! ### Helper lemma for the integer example -/

lemma ιZ_comp_ne_id (g : Z9 ⟶ Z3) : ιZ ≫ g ≠ 𝟙 Z3 := by
  intro hg
  have h1 := congrArg (fun f : Z3 ⟶ Z3 => f.hom (1 : ZMod 3)) hg
  have hι : ιZ.hom (1 : ZMod 3) = (3 : ℤ) • (1 : ZMod 9) := by decide
  simp only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
    LinearMap.id_coe, id_eq, hι, map_zsmul] at h1
  have h3' : ∀ y : ZMod 3, (3 : ℤ) • y ≠ 1 := by decide
  exact h3' _ h1

/-- **The Baer sum doubles the clock class.** In `Ext¹_ℤ(ℤ/3, ℤ/3)`, whose addition is the
Baer sum, the class of `ℤ/9` with end map `1 ↦ 1` added to itself is the class of `ℤ/9` with
end map `1 ↦ 2`, and the two classes are different. -/
theorem baer_sum_z9_self (h₁ : (SZ 1).ShortExact) (h₂ : (SZ 2).ShortExact) :
    h₁.extClass + h₁.extClass = h₂.extClass ∧ h₁.extClass ≠ h₂.extClass := by
  let φ : SZ 1 ⟶ SZ 2 :=
    { τ₁ := 𝟙 Z3
      τ₂ := 𝟙 Z9
      τ₃ := 𝟙 Z3 + 𝟙 Z3
      comm₁₂ := by
        refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
        rfl
      comm₂₃ := by
        refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
        simp [SZ, πZ, two_smul, ModuleCat.hom_add] }
  have hnat : h₁.extClass = h₂.extClass + h₂.extClass := by
    have hn := ShortComplex.ShortExact.extClass_naturality h₁ h₂ φ
    have e1 : h₁.extClass.comp (Ext.mk₀ φ.τ₁) (add_zero 1) = h₁.extClass := Ext.comp_mk₀_id _
    have e2 : (Ext.mk₀ φ.τ₃).comp h₂.extClass (zero_add 1) = h₂.extClass + h₂.extClass := by
      show (Ext.mk₀ (𝟙 (SZ 2).X₃ + 𝟙 (SZ 2).X₃)).comp h₂.extClass (zero_add 1) = _
      rw [Ext.mk₀_add, Ext.add_comp, Ext.mk₀_id_comp]
    rw [← e1, hn, e2]
  have h3 : (𝟙 (SZ 2).X₃ + 𝟙 (SZ 2).X₃ + 𝟙 (SZ 2).X₃ : (SZ 2).X₃ ⟶ (SZ 2).X₃) = 0 := by
    refine ModuleCat.hom_ext (LinearMap.ext fun e => ?_)
    simp only [ModuleCat.hom_add, ModuleCat.hom_id, LinearMap.add_apply, LinearMap.id_coe,
      id_eq, ModuleCat.hom_zero, LinearMap.zero_apply]
    have : ∀ y : ZMod 3, y + y + y = 0 := by decide
    exact this e
  have h3e : h₂.extClass + h₂.extClass + h₂.extClass = 0 := by
    have := congrArg (fun f => (Ext.mk₀ f).comp h₂.extClass (zero_add 1)) h3
    simpa only [Ext.mk₀_add, Ext.add_comp, Ext.mk₀_id_comp, Ext.mk₀_zero, Ext.zero_comp]
      using this
  have hne : h₂.extClass ≠ 0 := by
    intro he
    have hz : h₂.extClass.comp (Ext.mk₀ (𝟙 (SZ 2).X₁)) (add_zero 1) = 0 := by
      rw [Ext.comp_mk₀_id]; exact he
    obtain ⟨x₂, hx₂⟩ :=
      Ext.contravariant_sequence_exact₁ h₂ (SZ 2).X₁ (Ext.mk₀ (𝟙 (SZ 2).X₁)) _ hz
    obtain ⟨g, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₂
    rw [Ext.mk₀_comp_mk₀] at hx₂
    have hg := (Ext.mk₀_bijective _ _).1 hx₂
    exact ιZ_comp_ne_id g hg
  constructor
  · rw [hnat]
    calc h₂.extClass + h₂.extClass + (h₂.extClass + h₂.extClass)
        = (h₂.extClass + h₂.extClass + h₂.extClass) + h₂.extClass := by abel
      _ = h₂.extClass := by rw [h3e, zero_add]
  · intro heq
    rw [hnat] at heq
    exact hne (add_left_cancel (heq.trans (add_zero _).symm))

/-! ### The card's whole-number worked examples -/

-- the maps of the clock extensions: `1 ↦ 3` in, and end map `1 ↦ 2`
example : ιZ.hom 1 = 3 := by decide
example : (πZ 2).hom 1 = 2 := by decide
-- carries: lift 1 to s, multiply by 3, read as ι(c) = 3c: s = 1 gives 3 = ι(1), s = 2 gives 6 = ι(2)
example : (3 : ZMod 9) * 1 = ιZ.hom 1 ∧ (3 : ZMod 9) * 2 = ιZ.hom 2 := by decide
-- carry of the Baer sum: 3·(1, 1) = (3, 3), minus (ι 2, -ι 2) = (6, 3), leaves (6, 0) = ι(2)
example : ((3 : ZMod 9), (3 : ZMod 9)) - ((6 : ZMod 9), -(6 : ZMod 9)) = (6, 0) := by decide
-- the pullback over ℤ/3 has 27 members and the direct sum 81; dividing by {(3a, -3a)} leaves 9
example : (Finset.univ.filter
    (fun p : ZMod 9 × ZMod 9 => p.1.val % 3 = p.2.val % 3)).card = 27 := by decide
example : Fintype.card (ZMod 9 × ZMod 9) = 81 := by decide
example : 27 / 3 = 9 := by norm_num
-- adding class 1 three times gives class 0; class 2 plus class 2 is class 1
example : (1 + 1 + 1 : ZMod 3) = 0 ∧ (2 + 2 : ZMod 3) = 1 := by decide

#print axioms tpow_zero'
#print axioms tpow_succ'
#print axioms tpow_one'
#print axioms tpow_comp_tpow
#print axioms ext_comp_tpow
#print axioms x_mul_x
#print axioms A_nontrivial
#print axioms x_not_isUnit
#print axioms one_ne_zero_k
#print axioms k_cases
#print axioms hom_k
#print axioms ι_comp_ne_id
#print axioms ext_ring_eq_polynomial_ring
#print axioms ιZ_comp_ne_id
#print axioms baer_sum_z9_self

end YonedaExt

end
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'YonedaExt.tpow_zero'' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.tpow_succ'' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.tpow_one'' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.tpow_comp_tpow' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.ext_comp_tpow' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.x_mul_x' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.A_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.x_not_isUnit' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.one_ne_zero_k' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.k_cases' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.hom_k' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.ι_comp_ne_id' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.ext_ring_eq_polynomial_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.ιZ_comp_ne_id' depends on axioms: [propext, Classical.choice, Quot.sound]
'YonedaExt.baer_sum_z9_self' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> Guess first, then run the edit.
> - **Add the clock four times.** Change `T = baer(S, E1)` to `T = baer(S, S)`, so the line labelled "three times" adds class 2 to class 2. Guess the class. Answer: class 1, since 2 + 2 = 4 is 1 modulo 3. The sum is $`\mathbb{Z}/9`$ again, so 3 no longer kills every member, and the assert stops the run.
> - **Add the two clocks.** Change `F = baer(E2, E2)` to `F = baer(E1, E2)`. Guess the class of class 1 plus class 2. Answer: class 0, the split $`\mathbb{Z}/3 \oplus \mathbb{Z}/3`$, and the assert stops the run.
> - **Drop the minus sign over A.** Change `B = baer(A, A)` to `B = baer(A, A, anti=False)`, which divides by the diagonal. Guess whether $`t + t`$ changes. Answer: no. It still has 4 members and class 0, and the run passes, because −1 is 1 in $`\mathbb{F}_2`$.
> - **Change the ring.** In the loop over n, change `seq_class(2, pw[n])` to `seq_class(3, pw[n])`. Guess where it stops. Answer: at $`t^2`$, whose class is now 0, and the assert stops the run.

---

## The usual mistake

> [!warning]
> **Reading equivalence of n-extensions as "the middle modules match".** For n = 1 an equivalence is an isomorphism in the middle, by the five lemma. For $`n \ge 2`$ it is a chain of maps that need not be one-to-one or onto. Over $`\mathbb{F}_2[x]/(x^3)`$, the spliced $`0 \to k \to A_2 \to A_2 \to k \to 0`$ has middles of 4 members each, yet its class is 0, the class of the trivial sequence with middles of 2. Over A the same shape is $`t^2`$, which is not 0. Only the lift decides.
>
> - **Adding by direct sum.** $`\mathbb{Z}/9 \oplus \mathbb{Z}/9`$ has 81 members and is not an extension of $`\mathbb{Z}/3`$ by $`\mathbb{Z}/3`$; the Baer sum has 9.
> - **Losing the minus sign.** Dividing by $`\{(\iota(a), \iota'(a))\}`$ gives class 0 for $`1 + 1`$, not 2.
> - **Reading "Ext² is not 0" as "t² is not 0".** Over $`\mathbb{F}_2[x]/(x^3)`$, $`\mathrm{Ext}^2`$ has 2 members but $`t \cdot t = 0`$.
> - **Splicing at a mismatched joint.** $`\xi \cdot \eta`$ needs $`\xi`$ to end at the module where $`\eta`$ starts; otherwise there is no product.

---

## Where you meet it in real life

- **The cohomology of a coin flip.** In $`\mathbb{F}_2`$, $`(1 + g)^2 = 1 + g^2`$, so if $`g^2 = 1`$ then $`x = 1 + g`$ has $`x^2 = 0`$. So A is the group ring of the two-element group $`\{1, g\}`$, and its Ext ring is that group's cohomology with $`\mathbb{F}_2`$ coefficients: $`\mathbb{F}_2[t]`$, nonzero in every degree. The same ring is the cohomology of infinite real projective space, the space of lines through the origin in an infinite-dimensional real space.
- **Stable homotopy of spheres.** The Adams spectral sequence starts from Ext over the Steenrod algebra, a ring of operations on mod-2 cohomology. The Yoneda product makes that Ext a ring, and its products organize the calculation of the homotopy groups of spheres.
- **Koszul duality.** A is the exterior algebra on one letter. Over an exterior algebra on n letters, the Ext ring of the field is the polynomial ring in n letters. This swap of exterior and polynomial algebras links sheaves on projective space to modules over exterior algebras.
- **Deforming a sheaf or module.** In moduli problems of algebraic geometry, $`\mathrm{Ext}^1(F, F)`$ lists the first-order ways to deform F, and obstructions live in $`\mathrm{Ext}^2(F, F)`$. The first obstruction to extending a first-order deformation $`\xi`$ is built from the Yoneda square $`\xi \cdot \xi`$.

> **Say it back**
> Ext in degree n of M and N is the set of exact sequences from N to M with n modules in between, counted up to equivalence by chains of maps. A projective resolution lifts into any such sequence, and the last step of the lift is its class. Two sequences with the same ends add by the Baer sum: pull back over M, then cancel N against N. Two sequences with a shared joint multiply by splicing, and their classes compose. Over F2[x]/(x²), splicing the gluing of A over F2 to itself n times never gives 0, so the Ext ring of F2 is the polynomial ring F2[t].

---

## What this builds on

- [Ext](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/05-ext-and-extensions.md): Ext from a resolution, and the proof that Ext¹ classifies extensions; this card answers its open question about Ext², Ext³ and higher.
- [Exact sequences of modules](../07-Exact%20Sequences%2C%20Ext%20and%20Tor/01-exact-sequences-and-the-snake-lemma.md): exactness, splitting and the five lemma, the language of every n-extension.
- [Complexes in an abelian category](05-complexes-chain-homotopy-and-mapping-cones.md): chain maps and chain homotopies, which make the class of a sequence independent of the lift.
- [Derived functors](06-derived-functors-and-delta-functors.md): Ext as the derived functor of Hom, and the connecting maps that the Yoneda product with a 1-extension reproduces.
- [Cohomology and the cup product in outline](../../17-Topology/05-Homology/08-cohomology-and-cup-product-in-outline.md): another way a cohomology theory becomes a ring, which for the coin-flip group agrees with this one.

## Where this goes next

- [Derived categories](09-derived-categories.md): there an n-extension becomes a single arrow $`M \to N[n]`$, and the Yoneda product is composition of arrows.
- [Group cohomology](11-group-cohomology-and-the-bar-resolution.md): Ext over a group ring, with the coin-flip group's ring $`\mathbb{F}_2[t]`$ as a first case.
- [Group extensions](12-group-extensions-and-second-cohomology.md): the degree-2 classes of a group, read as extensions of groups.
- [Pullbacks and pushouts](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/05-pullbacks-pushouts-and-gluing.md): the two gluings inside the Baer sum, in the language of categories.
- [Natural transformations and Yoneda](../../24-Computability%20and%20complexity/07-Category%20Theory%20in%20Outline/03-natural-transformations-and-yoneda.md): the Yoneda lemma, a separate result by the same mathematician: an object is known by the arrows into it.
- [Hochschild cohomology](../13-Ring%20Constructions/09-hochschild-cohomology.md): Ext over A tensor A^op measures an algebra against itself, with HH^0 the centre, HH^1 the outer derivations and HH^2 the first-order deformations.

Left open: when the Ext ring is not generated in degree 1, as over $`\mathbb{F}_2[x]/(x^3)`$, what do its new classes, such as u in degree 2, glue?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Mac Lane, Saunders. *Homology*. Springer, 1963. [doi:10.1007/978-3-642-62029-4](https://doi.org/10.1007/978-3-642-62029-4). Chapter III: Ext in every degree as classes of long exact sequences, with the Baer sum and the composite of two sequences.
- Weibel, Charles A. *An Introduction to Homological Algebra*. Cambridge University Press, 1994. [doi:10.1017/CBO9781139644136](https://doi.org/10.1017/CBO9781139644136). Section 3.4: extensions, the Baer sum and Yoneda's description of higher Ext.
- Hilton, Peter J., and Urs Stammbach. *A Course in Homological Algebra*, 2nd ed. Springer, 1997. [doi:10.1007/978-1-4419-8566-8](https://doi.org/10.1007/978-1-4419-8566-8). Chapter III: extensions of modules and the Baer sum, built before general derived functors.
- Adem, Alejandro, and R. James Milgram. *Cohomology of Finite Groups*, 2nd ed. Springer, 2004. [doi:10.1007/978-3-662-06280-7](https://doi.org/10.1007/978-3-662-06280-7). The cohomology ring of a cyclic group, including the polynomial ring for the group of order 2.
