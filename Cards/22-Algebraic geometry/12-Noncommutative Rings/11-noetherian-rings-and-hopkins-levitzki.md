# Noetherian rings without commutativity: left and right chain conditions differ, and a left Artinian ring is always left Noetherian (Hopkins-Levitzki)

[Syllabus](../../../SYLLABUS.md) → [Algebraic geometry](../README.md) → [Noncommutative Rings](../README.md#s12) → Noetherian rings without commutativity

---

## General Overview

Take the 2 by 2 matrices `[[a, b], [0, c]]` where the corner entry a is a whole number and b and c are fractions. Call this ring R. Write a member as (a, b, c). It is a ring because the product of two such matrices has the same shape: (a, b, c)(a′, b′, c′) = (aa′, ab′ + bc′, cc′), and aa′ is again whole.

Now look at the matrices (0, b, 0) that have only the top-right entry b. Multiply one of them on the **left** by (a′, b′, c′): the entry b becomes a′b. The multiplier a′ is a whole number. Multiply on the **right** instead: b becomes bc′, and c′ can be any fraction. So the top-right corner is the fractions acted on by the integers from the left, and by the fractions from the right.

That difference decides whether chains of ideals stop. A **left ideal** is a set that is closed under adding and under multiplying on the left by anything in the ring. From the left, the corner holds the growing chain (1/2)Z, (1/4)Z, (1/8)Z, ...: the whole-number multiples of 1/2, then of 1/4, then of 1/8. It never stops. A **right ideal** is the same with multiplying on the right. From the right, the corner holds nothing between 0 and all of it. So R is **right Noetherian** (every growing chain of right ideals stops) but not **left Noetherian** (some growing chain of left ideals never stops).

Two theorems hold one side at a time:

- **Hopkins-Levitzki:** if every *falling* chain of left ideals stops (left Artinian), then every *growing* chain stops too.
- **Levitzki:** in a left Noetherian ring, a one-sided ideal (a left or a right ideal) made only of nilpotent elements (some power is 0) is itself nilpotent: one power of the ideal is 0.

The card also extends [Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md) to polynomials over a left Noetherian ring.

**Chain conditions in a noncommutative ring are checked one side at a time; on each side, "falling chains stop" forces "growing chains stop", because the ring is then a finite stack of simple layers.**

**What kind of fact this is:** the Hopkins-Levitzki theorem, Levitzki's nil theorem and the basis theorem for R[x] are theorems, proved on this card in Why it works; the triangular ring is a counterexample, checked by exact arithmetic.

### The picture: which condition implies which

```mermaid
flowchart LR
    LA["left Artinian<br/>falling chains of left ideals stop"] -->|"Hopkins-Levitzki"| LN["left Noetherian<br/>growing chains of left ideals stop"]
    LN -->|"Levitzki"| NIL["nil one-sided ideals<br/>are nilpotent"]
    LN -->|"Hilbert"| POLY["R[x] is left Noetherian"]
    Z["Z: 2Z > 4Z > 8Z > ...<br/>Noetherian, not Artinian"] -.->|"no arrow back"| LA
    R["R = [[Z, Q], [0, Q]]<br/>right Noetherian only"] -.->|"sides differ"| LN
```

Solid arrows always hold. Dotted arrows mark rings that show an arrow cannot be reversed or a side cannot be swapped. The upper triangular rational matrices $`T_2(\mathbb{Q})`$ satisfy all four boxes on both sides.

---

## The formula

Notation first, in words.

- $`R`$ is a ring with a 1, where $`ab`$ and $`ba`$ may differ ([Ideals and quotient rings](../../03-Algebra/09-Rings%20and%20Fields/04-ideals-and-quotient-rings.md)). A **right ideal** absorbs multiplication on the right; a **two-sided ideal** absorbs both.
- $`R`$ is **left Noetherian** when every growing chain of left ideals stops, and **left Artinian** when every falling chain of left ideals stops. "Right" versions use right ideals.
- $`J`$ is the **Jacobson radical** of $`R`$: the elements that act as zero on every simple left module ([The Jacobson radical](07-jacobson-radical.md)). In $`T_2(\mathbb{Q})`$ it is the matrices `[[0, b], [0, 0]]`. $`J^k`$ is the set of sums of products of k elements of $`J`$.
- An element $`a`$ is **nilpotent** when some power $`a^m`$ is 0. A one-sided ideal is **nil** when every element is nilpotent, and **nilpotent** when $`I^m = 0`$: every product of m of its elements is 0.

The ascending chain condition, the definition of left Noetherian:

```math
I_1 \subseteq I_2 \subseteq I_3 \subseteq \cdots \text{ left ideals} \;\Longrightarrow\; I_N = I_{N+1} = I_{N+2} = \cdots \text{ for some } N
```

**Read it aloud:** in any growing chain of left ideals, from some point on every ideal is the same.

The Hopkins-Levitzki theorem, with $`\ell`$ the length of a module: the number of steps in a longest strict chain of submodules.

```math
R \text{ left Artinian} \;\Longrightarrow\; J^m = 0 \text{ for some } m, \quad \ell(R) = \sum_{k=0}^{m-1} \ell\big(J^k / J^{k+1}\big) < \infty \;\Longrightarrow\; R \text{ left Noetherian}
```

**Read it aloud:** if falling chains of left ideals stop, the radical dies after m powers, the ring is a stack of m layers of finite length, and so growing chains stop too.

The basis theorem for polynomials, with $`x`$ commuting with every element of $`R`$. For a left ideal $`I`$ of $`R[x]`$, $`L_n(I)`$ is the set of leading coefficients of its members of degree n, together with 0:

```math
R \text{ left Noetherian} \;\Longrightarrow\; R[x] \text{ left Noetherian}, \qquad L_0(I) \subseteq L_1(I) \subseteq L_2(I) \subseteq \cdots \text{ left ideals of } R
```

**Read it aloud:** polynomials over a left Noetherian ring are left Noetherian, because the leading coefficients of a left ideal form a growing chain of left ideals of the coefficient ring.

Levitzki's theorem:

```math
R \text{ left Noetherian}, \; I \text{ a nil left or right ideal} \;\Longrightarrow\; I^m = 0 \text{ for some } m
```

**Read it aloud:** in a left Noetherian ring, a one-sided ideal of nilpotent elements has a single power that kills all its products at once.

| Symbol | Plain meaning | In our example | Push it up and the answer… |
| --- | --- | --- | --- |
| $`R`$ | a ring with 1; ab and ba may differ | `[[Z, Q], [0, Q]]`, members (a, b, c) | — |
| $`I_k`$ | the left ideal of R with top-right entries in $`(1/2^k)\mathbb{Z}`$ | $`I_3`$ holds (0, 3/8, 0) | k up: a strictly bigger left ideal, forever |
| $`T`$, $`M_2(\mathbb{Q})`$ | $`T_2(\mathbb{Q})`$: upper triangular rational 2 by 2 matrices; $`M_2(\mathbb{Q})`$: all rational 2 by 2 matrices | `[[a, b], [0, c]]`; $`E_{12} + E_{21}`$ | size n of $`T_n`$ up: longest chain n(n + 1)/2 |
| $`J`$, $`J^k`$ | Jacobson radical; sums of products of k of its elements | `[[0, b], [0, 0]]`; $`J^2 = 0`$ | — |
| $`m`$ | the power that kills: $`J^m = 0`$ or $`I^m = 0`$ | 2 for $`T_2`$, 3 for $`T_3`$ | more layers in the stack |
| $`\ell`$ | length: steps in a longest strict chain of left ideals | 3 for $`T_2`$, 6 for $`T_3`$ | — |
| $`\mathbb{F}_p`$ | the field of p elements, where every ideal can be listed | $`\mathbb{F}_2`$, $`\mathbb{F}_3`$ | p up: more ideals, same length |
| $`x`$, $`R[x]`$; $`f`$, $`g`$ | a variable commuting with every coefficient; polynomials in it; two generators of a left ideal of $`T_2(\mathbb{F}_2)[x]`$ | $`f = E_{11} + E_{12}x`$, $`g = E_{22}x^2`$ | — |
| $`E_{ij}`$ | matrix unit: 1 in row i, column j, 0 elsewhere | $`E_{12}`$ = `[[0, 1], [0, 0]]` | — |
| $`L_n(I)`$ | leading coefficients of degree-n members of I, with 0 | dimensions 0, 2, 3, 3 | n up: the chain grows, then stops |
| $`N`$ | the largest nilpotent two-sided ideal | J, in T | — |
| $`\mathrm{lc}(p)`$, $`\mathrm{ann}(a)`$, $`C`$, $`K`$, $`G`$, $`D`$ | in the proofs: the leading coefficient of p; the r with ra = 0; the corner (0, b, 0) and the right ideal of all (0, b, c); a finite generating list; the least common multiple of some denominators | $`\mathrm{lc}(f) = E_{12}`$; D = 12 for 1/2, 3/4, 5/6 | — |

### When it holds

- **One side at a time.** R passes on the right and fails on the left. A proof that switches sides halfway proves nothing.
- **A ring with a 1, for Hopkins-Levitzki.** The theorem fails for modules. The fractions with denominator a power of 2, taken modulo the whole numbers, form a Z-module whose falling chains stop (every proper submodule is finite) but whose growing chain 1/2, 1/4, 1/8, ... never stops. With every product set to 0 it is a ring without 1, whose left ideals are its subgroups: left Artinian, not left Noetherian.
- **x commutes with the coefficients.** The proof of the basis theorem uses $`(r x^k) p = r\,\mathrm{lc}(p)\, x^{k+n} + \cdots`$, with $`\mathrm{lc}(p)`$ the leading coefficient of p. A ring where x moves past coefficients by a twist is a different ring, outside this card.
- **Noetherian, for Levitzki.** In $`\mathbb{F}_2[x_1, x_2, \dots]`$ with every $`x_i^2 = 0`$, the ideal of polynomials without constant term is nil, yet $`x_1 x_2 \cdots x_n \neq 0`$ for every n, so no power kills it.
- **An ideal, not a set of elements.** In $`M_2(\mathbb{Q})`$ both $`E_{12}`$ and $`E_{21}`$ are nilpotent, yet their sum squares to the identity. Levitzki says nothing about nilpotent elements that do not form a one-sided ideal.

---

## Why it works

### Step 0: a ring is a module over itself twice

A left ideal is a submodule of R viewed as a left module over itself: R acting on R by multiplying on the left. A right ideal is a submodule of the right module. So "left Noetherian" and "right Noetherian" ask about two different modules with the same elements.

In a commutative ring the two modules coincide. In R they differ because the top-right corner is acted on by Z from one side and by Q from the other.

### Step 1: the triangular ring, side by side

**The left side fails.** For each k, the matrices (0, b, 0) with b in $`(1/2^k)\mathbb{Z}`$ form a left ideal $`I_k`$. Multiplying on the left by (a, b′, c) gives (0, ab, 0), and ab is still in $`(1/2^k)\mathbb{Z}`$ because a is whole. The code checks (3, 5/7, −2/9) times (0, 1/8, 0): the result is (0, 3/8, 0), in $`I_3`$.

The chain $`I_1 \subset I_2 \subset I_3 \subset \cdots`$ is strict at every step: $`1/2^{k+1}`$ divided by $`1/2^k`$ is 1/2, which is not whole. So R is not left Noetherian.

A sharper reason: a growing chain stops exactly when every left ideal is **finitely generated** (built from a finite list). The corner, seen from the left, is Q as a Z-module, and no finite list of fractions builds it. The fractions 1/2, 3/4 and 5/6 build exactly $`(1/12)\mathbb{Z}`$, since 5/6 − 3/4 = 1/12, and they miss 1/24. Any finite list misses $`1/(2D)`$, where D is the least common multiple of its denominators.

**The right side works.** $`I_1`$ is not a right ideal: (0, 1/2, 0) times (0, 0, 1/3) is (0, 1/6, 0), outside it. A right ideal inside the corner that holds one nonzero b holds all of the corner. From 3/7, multiply on the right by (0, 0, 35/33) to reach 5/11.

<details>
<summary>Detailed proof: R is right Noetherian</summary>

Stack R as a right module in three layers: the corner $`C`$ = all (0, b, 0); then $`K`$ = all (0, b, c); then R itself. Each is a right ideal.

- $`C`$ is Q acted on by c from the right. Its only submodules are 0 and $`C`$.
- $`K / C`$ is Q again, acted on by c. Its only submodules are 0 and itself.
- $`R / K`$ is Z acted on by a. Its submodules are the ideals nZ of Z, and growing chains of those stop.

A module $`M`$ with a submodule $`N`$ is Noetherian when $`N`$ and $`M/N`$ are. Take a growing chain $`A_1 \subseteq A_2 \subseteq \cdots`$ in $`M`$. The chains $`A_i \cap N`$ and $`(A_i + N)/N`$ both stop, say by step s. For $`i \ge s`$, any $`a \in A_{i+1}`$ equals $`a' + n`$ with $`a' \in A_i`$ and $`n \in N`$. Then $`n = a - a'`$ lies in $`A_{i+1} \cap N = A_i \cap N`$. So $`a \in A_i`$, and the chain has stopped.

Apply this twice, to $`C \subseteq K`$ and to $`K \subseteq R`$. The same three layers seen from the left are Q over Z, Q over Q and Z over Z: the first is not Noetherian, which is Step 1's chain.

</details>

### Step 2: the basis theorem for R[x]

[Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md) proves that polynomials over a field have finitely generated ideals, using leading terms. Over a left Noetherian coefficient ring, leading **coefficients** take the place of leading terms.

The idea in words. For a left ideal $`I`$ of $`R[x]`$, the leading coefficients of its degree-n members, with 0, form a left ideal $`L_n(I)`$ of R. Multiplying by x moves a member up one degree without changing its leading coefficient, so the $`L_n`$ grow with n. Because R is left Noetherian, this chain stops, and each $`L_n`$ is finitely generated. Finitely many polynomials then account for every leading coefficient, and division cancels top terms until nothing is left.

<details>
<summary>Detailed proof: R[x] is left Noetherian when R is</summary>

**Each $`L_n(I)`$ is a left ideal.** If p and q in I have degree n with leading coefficients a and b, then p + q has leading coefficient a + b, or is of lower degree when a + b = 0, and 0 is in $`L_n`$ by definition. For r in R, rp is in I and has leading coefficient ra, or is 0. Here x commutes with r, so $`r(a x^n + \cdots) = ra\,x^n + \cdots`$.

**The chain grows.** If p in I has degree n and leading coefficient a, then xp is in I with degree n + 1 and the same leading coefficient. So $`L_n \subseteq L_{n+1}`$.

**Finitely many generators.** The chain stops at some $`L_d`$. Each of $`L_0, \dots, L_d`$ is finitely generated. For each generator of each $`L_n`$ with n ≤ d, choose one member of I of degree n with that leading coefficient. Call this finite list G.

**G generates I.** Take p in I of degree n and leading coefficient a, and argue by induction on n. Let $`m = \min(n, d)`$. Then a is in $`L_m`$, so $`a = \sum r_j a_j`$ with $`a_j`$ the leading coefficients of the members $`g_j`$ of G of degree m. The polynomial

$`\displaystyle p - \sum_j r_j\, x^{\,n - m}\, g_j`$

lies in I and has degree below n: its degree-n coefficient is $`a - \sum r_j a_j = 0`$. By induction it is a combination of G, so p is too. The base case is p = 0.

</details>

**A computed example.** In $`T_2(\mathbb{F}_2)[x]`$ take the left ideal generated by $`f = E_{11} + E_{12}x`$ and $`g = E_{22}x^2`$. The generators have leading coefficients $`E_{12}`$ and $`E_{22}`$. Yet the ideal contains more:

```math
x f - E_{12}\, g = E_{11}x + E_{12}x^2 - E_{12}x^2 = E_{11}x
```

So $`E_{11}`$ is a degree-1 leading coefficient that neither generator shows. The code finds the dimension of the degree ≤ n part of the ideal two ways: by row-reducing every product $`r x^i f`$ and $`r x^i g`$, and by a membership test. The test is that x² divides the bottom-right entry w and divides v − xu, where u and v are the top entries. Both give 0, 2, 5, 8 for n = 0 to 3. The leading coefficients therefore have dimensions 0, 2, 3, 3: the chain grows twice and stops. Over $`\mathbb{F}_2`$ minus is plus; nothing here depends on the field, so Q gives the same chain.

### Step 3: Hopkins-Levitzki, falling chains force growing chains

The idea in words: a left Artinian ring is a finite stack R ⊇ J ⊇ J² ⊇ ⋯ ⊇ Jᵐ = 0 of layers, each a finite sum of simple pieces. Finite length stops chains in both directions. The steps:

1. **J is nilpotent:** [The Jacobson radical](07-jacobson-radical.md) proves it in its Step 4.
2. **R/J is semisimple.** A left Artinian ring with zero radical is a finite product of matrix rings over division rings ([Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md)).
3. **Each layer $`J^k/J^{k+1}`$ is a semisimple module.** J kills it, so it is a module over R/J, and every module over a semisimple ring is a direct sum of simple modules.
4. **Each layer has finitely many simple pieces.** An infinite direct sum $`S_1 \oplus S_2 \oplus \cdots`$ has the falling chain "drop the first piece, drop the first two, ..." that never stops. The layer is Artinian because R is.
5. **Finite length means Noetherian.** A simple module is Noetherian, having no submodules but 0 and itself. The lemma in Step 1's fold (a module is Noetherian when a submodule and its quotient are) then makes each layer Noetherian, piece by piece, and R, layer by layer. The same argument caps every strict chain of left ideals, growing or falling, at the total piece count, which is therefore $`\ell(R)`$.

**The numbers.** In $`T_2(\mathbb{Q})`$ the radical is `[[0, b], [0, 0]]` and J² = 0. The layers are T/J, a copy of Q × Q with two simple pieces, and J, one piece. So ℓ(T) = 2 + 1 = 3. A direct check agrees: T contains the scalar matrices, so every left ideal is a Q-subspace of the 3-dimensional T.

Over a finite field every ideal can be listed. The code builds every left and right ideal of $`T_2(\mathbb{F}_2)`$, $`T_2(\mathbb{F}_3)`$ and $`T_3(\mathbb{F}_2)`$ and finds the longest chain by brute force. Adding the layer sizes, 2 + 1 and 3 + 2 + 1, gives the same 3, 3 and 6, on both sides.

The theorem runs one way only. Z is Noetherian, since every ideal is nZ for one n. It is not Artinian: 2Z ⊃ 4Z ⊃ 8Z ⊃ ⋯ never stops.

### Step 4: Levitzki, nil one-sided ideals are nilpotent

The idea in words. In a left Noetherian ring, a nonzero nil right ideal contains a nonzero element a with $`aRa = 0`$; a nonzero nil left ideal I gives such an element inside bR, for any nonzero b in I. That element generates a two-sided ideal whose square is 0. The ring also has a largest nilpotent two-sided ideal, $`N`$, and every nil one-sided ideal falls inside it.

<details>
<summary>Detailed proof: Levitzki's theorem</summary>

**Left annihilators.** For a in R, $`\mathrm{ann}(a)`$ is the set of r with $`ra = 0`$, a left ideal. In a left Noetherian ring every nonempty family of left ideals has a maximal member: otherwise one could build a growing chain that never stops.

**The lemma.** Let $`I \neq 0`$ be a nil right ideal. Choose $`a \neq 0`$ in I with $`\mathrm{ann}(a)`$ maximal among the $`\mathrm{ann}(b)`$, $`b \in I`$, $`b \neq 0`$. Take any x in R with $`ax \neq 0`$. Then $`ax`$ is in I, so it is nilpotent: let k be largest with $`(ax)^k \neq 0`$. The element $`(ax)^k`$ begins with a, so $`\mathrm{ann}(a) \subseteq \mathrm{ann}((ax)^k)`$, and maximality makes them equal. Now $`ax \cdot (ax)^k = 0`$, so ax is in $`\mathrm{ann}((ax)^k) = \mathrm{ann}(a)`$: that is, $`axa = 0`$. When $`ax = 0`$ this holds anyway. So $`aRa = 0`$, and the two-sided ideal $`RaR`$ has square $`RaRRaR \subseteq R(aRa)R = 0`$.

**Left ideals reduce to right ones.** If I is a nil left ideal and $`a \in I`$, then $`aR`$ is a nil right ideal: $`(ar)^{n+1} = a(ra)^n r`$, and $`ra \in I`$ is nilpotent.

**The largest nilpotent ideal.** A sum of two nilpotent two-sided ideals is nilpotent: if $`A^s = 0`$ and $`B^t = 0`$, then $`((A + B)/B)^s = 0`$ in R/B, so $`(A + B)^s \subseteq B`$ and $`(A + B)^{st} = 0`$. The sum of all nilpotent ideals is finitely generated, because R is left Noetherian. So it lies in a finite sum of nilpotent ideals, and it is itself a nilpotent ideal $`N`$.

**Finish.** R/N is left Noetherian and has no nonzero nilpotent ideal: a preimage K with $`K^s \subseteq N`$ would be nilpotent and so already inside N. Let I be a nil one-sided ideal of R. Its image in R/N is nil. If the image were nonzero, the lemma would give a nonzero nilpotent ideal of R/N. So $`I \subseteq N`$, and I is nilpotent.

</details>

**The numbers.** In $`T_2(\mathbb{F}_2)`$, $`T_2(\mathbb{F}_3)`$ and $`T_3(\mathbb{F}_2)`$ the code lists every left and right ideal, keeps the nil ones and checks that they are exactly the ideals inside J: 2 left and 2 right for $`T_2`$, 7 left and 7 right for $`T_3(\mathbb{F}_2)`$. There N = J, and J² = 0 or J³ = 0. In the simple ring $`M_2(\mathbb{Q})`$ the only nilpotent ideal is 0. So $`M_2(\mathbb{Q})`$ has no nonzero nil one-sided ideal, although it has many nilpotent elements ([Nil and prime radicals](08-nil-and-prime-radicals.md)).

---

## Worked numbers, by hand

| Step | Arithmetic | Value |
| --- | --- | --- |
| Left chain in R | $`(1/2^{k+1}) \div (1/2^k) = 1/2`$, not whole | $`I_1 \subset \cdots \subset I_7`$, strict at every step |
| A left multiple stays | (3, 5/7, −2/9)(0, 1/8, 0) = (0, 3 · 1/8, 0) | (0, 3/8, 0), in $`I_3`$ |
| A right multiple leaves | (0, 1/2, 0)(0, 0, 1/3) = (0, 1/2 · 1/3, 0) | (0, 1/6, 0), not in $`I_1`$ |
| The right ideal fills the corner | c = (5/11) ÷ (3/7) = 35/33 | (0, 5/11, 0) from (0, 3/7, 0) |
| A finite list of fractions | 1/2, 3/4, 5/6 over 12 are 6, 9, 10, with gcd 1 | (1/12)Z, missing 1/24 |
| Hopkins-Levitzki layers, $`T_3`$ | T/J, J/J², J² have sizes 3, 2, 1 | 6 = longest chain, left and right |
| Leading coefficients in $`T_2(\mathbb{F}_2)[x]`$ | degree ≤ n parts 0, 2, 5, 8; differences | 0, 2, 3, 3 |

**R is right Noetherian and not left Noetherian, while $`T_2`$ and $`T_3`$ have length 3 and 6 on both sides.** The corner of R decides everything: it is Q over Z from the left and Q over Q from the right.

### What breaks if you drop a piece

| Mistake | Comes out at | What went wrong |
| --- | --- | --- |
| Testing only right ideals of R | right ideals in the corner: 0 and all, since 3/7 reaches 5/11 | the left chain $`I_1 \subset \cdots \subset I_7`$ never stops |
| Expecting Noetherian to give Artinian | Z: 2Z > 4Z > ⋯ > 64Z, each step strict | Hopkins-Levitzki runs one way |
| Dropping "Noetherian" from Levitzki | f = x₁ + x₂ + x₁x₃ + x₂x₄x₅ has f² = 0, yet x₁x₂x₃x₄x₅x₆ ≠ 0 | a nil ideal need not be nilpotent |
| Treating nilpotent elements as a nil ideal | $`E_{12}^2 = 0`$ but $`(E_{12} + E_{21})^2`$ = `[[1, 0], [0, 1]]` | the nilpotent elements of $`M_2(\mathbb{Q})`$ do not add up to an ideal |

The code prints all four.

---

## Code, from first principles, and it actually runs

Both programs use exact arithmetic: fractions for R, integers modulo p for the finite rings. Each main claim gets two roads. The length of $`T_n(\mathbb{F}_p)`$ comes from listing every one-sided ideal and searching for the longest chain, and from adding the layer sizes. The leading-coefficient chain comes from row-reducing products of the generators, and from counting polynomials that pass the membership test. The span of the fractions comes from a gcd, and from the difference 5/6 − 3/4.

### Python

```python
# Noetherian rings and Hopkins-Levitzki -- the check behind the card.  Standard library only.
# Part 1: R = [[Z, Q], [0, Q]] in exact fractions, one side at a time.  Part 2: every one-sided
# ideal of T_2(F_2), T_2(F_3), T_3(F_2), listed, against the Hopkins-Levitzki layer count.
# Part 3: leading coefficients of a left ideal of T_2(F_2)[x], two roads.  Part 4: what breaks.
from fractions import Fraction as Fr
from math import gcd, lcm

def tmul(p, q):                                  # [[a, b], [0, c]] times [[a', b'], [0, c']]
    return (p[0] * q[0], p[0] * q[1] + p[1] * q[2], p[2] * q[2])
def in_zspan(q, g):                              # is q in the subgroup gZ of Q?
    return (q / g).denominator == 1
def show(v):
    return "(" + ", ".join(str(x) for x in v) + ")"
def yn(claim):
    return "yes" if claim else "no"

print("Part 1: R = [[Z, Q], [0, Q]], written (a, b, c), a in Z, b and c in Q")
strict = [not in_zspan(Fr(1, 2 ** (k + 1)), Fr(1, 2 ** k)) and in_zspan(Fr(1, 2 ** k), Fr(1, 2 ** (k + 1)))
          for k in range(1, 7)]
print(f"left chain I_1 < I_2 < ... < I_7, corners (1/2)Z ... (1/128)Z, every step strict: {yn(all(strict))}")
r, g3, half, third = (3, Fr(5, 7), Fr(-2, 9)), (0, Fr(1, 8), 0), (0, Fr(1, 2), 0), (0, 0, Fr(1, 3))
print(f"left multiple stays in I_3: {show(r)} * {show(g3)} = {show(tmul(r, g3))}")
side = tmul(half, third)
print(f"right multiple leaves I_1: {show(half)} * {show(third)} = {show(side)}, "
      f"in (1/2)Z: {yn(in_zspan(side[1], Fr(1, 2)))}")
reach = tmul((0, Fr(3, 7), 0), (0, 0, c := Fr(5, 11) / Fr(3, 7)))
print(f"right ideal from 3/7 reaches 5/11: (0, 3/7, 0) * (0, 0, {c}) = {show(reach)}")
fr = [Fr(1, 2), Fr(3, 4), Fr(5, 6)]
D = lcm(*(q.denominator for q in fr))
gen = Fr(gcd(*(nums := [int(q * D) for q in fr])), D)
print(f"Z-span of 1/2, 3/4, 5/6: over {D} they are {nums}, gcd {gcd(*nums)}, so the span is ({gen})Z; 5/6 - 3/4 = {fr[2] - fr[1]}")
print(f"1/{2 * D} in that span: {yn(in_zspan(Fr(1, 2 * D), gen))}")
assert all(strict) and tmul(r, g3) == (0, Fr(3, 8), 0) and not in_zspan(side[1], Fr(1, 2))
assert reach == (0, Fr(5, 11), 0) and gen == fr[2] - fr[1] == Fr(1, 12)
def ring(n, p):                                  # T_n(F_p): entries (i, j) with i <= j
    pos = [(i, j) for i in range(n) for j in range(i, n)]
    def mul(x, y):
        return tuple(sum(x[pos.index((i, k))] * y[pos.index((k, j))] for k in range(i, j + 1)) % p
                     for (i, j) in pos)
    return pos, mul, [tuple(int(q == s) for q in pos) for s in pos]
def span(vs, p, m):                              # every F_p-combination of the vectors vs
    cur = {tuple([0] * m)}
    for v in vs:
        cur = {tuple((x + c * y) % p for x, y in zip(w, v)) for w in cur for c in range(p)}
    return frozenset(cur)
def ideals(n, p, left):                          # grow ideals one element at a time
    pos, mul, basis = ring(n, p)
    def close(gens):
        return span([mul(b, s) if left else mul(s, b) for b in basis for s in gens], p, len(pos))
    elems, seen, todo = span(basis, p, len(pos)), {close([])}, [close([])]
    while todo:
        I = todo.pop()
        for e in elems - I:
            K = close(list(I) + [e])
            if K not in seen:
                seen.add(K)
                todo.append(K)
    return sorted(seen, key=len), mul, pos
def longest(ids):                                # longest strict chain 0 < ... < whole ring
    best = {}
    for I in ids:
        best[I] = max([best[K] + 1 for K in best if K < I], default=0)
    return best[ids[-1]]

print("Part 2: T_n(F_p), every one-sided ideal listed")
for n, p in [(2, 2), (2, 3), (3, 2)]:
    (L, mul, pos), Rt = ideals(n, p, True), ideals(n, p, False)[0]
    J = frozenset(x for x in L[-1] if all(x[pos.index((i, i))] == 0 for i in range(n)))
    def nilpotent(x):
        y = x
        for _ in range(n - 1):
            y = mul(y, x)
        return not any(y)
    nil = [[I for I in side if all(nilpotent(x) for x in I)] for side in (L, Rt)]
    Jk, layers = L[-1], []
    while len(Jk) > 1:                           # T, J, J^2, ... and the size of each step
        nxt = span([mul(a, b) for a in Jk for b in J], p, len(pos))
        layers.append(next(k for k in range(9) if p ** k * len(nxt) == len(Jk)))
        Jk = nxt
    chains, inside = (longest(L), longest(Rt)), nil[0] + nil[1] == [I for I in L + Rt if I <= J]
    print(f"T_{n}(F_{p}): {len(L)} left ideals, {len(Rt)} right ideals; longest chain {chains[0]} left, {chains[1]} right")
    print(f"  layers T/J, J/J^2, ...: {layers}, sum {sum(layers)}; J^{len(layers)} = 0; nil ideals "
          f"{len(nil[0])} left, {len(nil[1])} right, exactly those inside J: {yn(inside)}")
    assert chains[0] == chains[1] == sum(layers) == n * (n + 1) // 2 and inside
def pmul(a, b):                                  # polynomials over F_2 as bit masks
    out = 0
    while b:
        out, a, b = out ^ (a if b & 1 else 0), a << 1, b >> 1
    return out
def pstr(m):                                     # a mask written out, lowest power first
    terms = ["1" if d == 0 else "x" if d == 1 else f"x^{d}" for d in range(m.bit_length()) if m >> d & 1]
    return " + ".join(terms) or "0"
def tpoly(p, q):
    return (pmul(p[0], q[0]), pmul(p[0], q[1]) ^ pmul(p[1], q[2]), pmul(p[2], q[2]))

f, g, X, Dg = (1, 2, 0), (0, 0, 4), (2, 0, 2), 8  # f = E11 + E12 x, g = E22 x^2, x times the identity
print("Part 3: left ideal of T_2(F_2)[x] generated by f = E11 + E12 x and g = E22 x^2")
w = tuple(a ^ b for a, b in zip(tpoly(X, f), tpoly((0, 1, 0), g)))
print(f"x f - E12 g: entries (u, v, w) = ({pstr(w[0])}, {pstr(w[1])}, {pstr(w[2])}), so E11 x lies in the ideal")
rows = []                                        # road 1: echelon form of all r x^i f, r x^i g
for b in [(1, 0, 0), (0, 1, 0), (0, 0, 1)]:
    for h, dg in [(f, 1), (g, 2)]:
        for i in range(Dg - dg + 1):
            t = tpoly(tpoly(b, (1 << i, 0, 1 << i)), h)
            v = sum(((t[e] >> d) & 1) << (3 * d + e) for d in range(Dg + 1) for e in range(3))
            for row in rows:
                v = min(v, v ^ row)
            if v:
                rows.append(v)
span_dims = [sum(1 for row in rows if row.bit_length() <= 3 * (n + 1)) for n in range(4)]
def member(u, v, w_):                            # road 2: x^2 divides w and v - x u
    return w_ & 3 == 0 and (v ^ pmul(2, u)) & 3 == 0
enum_dims = [sum(member(t & (1 << n + 1) - 1, (t >> n + 1) & (1 << n + 1) - 1, t >> 2 * n + 2)
                 for t in range(1 << 3 * n + 3)).bit_length() - 1 for n in range(4)]
lead = [enum_dims[0]] + [enum_dims[n] - enum_dims[n - 1] for n in range(1, 4)]
print(f"dim of degree <= n part, n = 0..3: spans {span_dims}; divisibility test {enum_dims}")
print(f"dim of leading coefficients L_0, L_1, L_2, L_3: {lead}")
assert w == (2, 0, 0) and span_dims == enum_dims and lead == [0, 2, 3, 3]
print("Part 4: what breaks")
print(f"Z: 2Z > 4Z > ... > 64Z, each strict: {yn(zstep := all(2 ** k % 2 ** (k + 1) != 0 for k in range(1, 6)))}")
assert zstep                                     # 2^k is not a multiple of 2^(k+1): each step is strict
def bmul(P, Q):                                  # F_2[x_1, x_2, ...] / (x_i^2); a monomial is a bit set
    out = set()
    for s in P:
        for t in Q:
            if not s & t:
                out ^= {s | t}
    return out
fpoly, prod = {0b10, 0b100, 0b1010, 0b110100}, {0}   # f = x1 + x2 + x1x3 + x2x4x5
for i in range(1, 7):
    prod = bmul(prod, {1 << i})
print(f"f = x1 + x2 + x1x3 + x2x4x5: f^2 has {len(bmul(fpoly, fpoly))} terms; x1x2x3x4x5x6 has {len(prod)}")
def m2(A, B):                                    # 2 by 2 matrices as (a, b, c, d) = [[a, b], [c, d]]
    return (A[0] * B[0] + A[1] * B[2], A[0] * B[1] + A[1] * B[3], A[2] * B[0] + A[3] * B[2], A[2] * B[1] + A[3] * B[3])
def mat(A):
    return f"[[{A[0]}, {A[1]}], [{A[2]}, {A[3]}]]"
E12, E21, S = (0, 1, 0, 0), (0, 0, 1, 0), (0, 1, 1, 0)
print(f"M_2(Q): E12^2 = {mat(m2(E12, E12))}, (E12 + E21)^2 = {mat(m2(S, S))}, E21 E12 = {mat(m2(E21, E12))}")
assert not bmul(fpoly, fpoly) and len(prod) == 1 and m2(S, S) == (1, 0, 0, 1)
print("ALL CHECKS PASS")
```

**Ran 2026-11-30 on macOS, Python 3.14.10, standard library only. All checks passed. Output, pasted from the run:**

```
Part 1: R = [[Z, Q], [0, Q]], written (a, b, c), a in Z, b and c in Q
left chain I_1 < I_2 < ... < I_7, corners (1/2)Z ... (1/128)Z, every step strict: yes
left multiple stays in I_3: (3, 5/7, -2/9) * (0, 1/8, 0) = (0, 3/8, 0)
right multiple leaves I_1: (0, 1/2, 0) * (0, 0, 1/3) = (0, 1/6, 0), in (1/2)Z: no
right ideal from 3/7 reaches 5/11: (0, 3/7, 0) * (0, 0, 35/33) = (0, 5/11, 0)
Z-span of 1/2, 3/4, 5/6: over 12 they are [6, 9, 10], gcd 1, so the span is (1/12)Z; 5/6 - 3/4 = 1/12
1/24 in that span: no
Part 2: T_n(F_p), every one-sided ideal listed
T_2(F_2): 7 left ideals, 7 right ideals; longest chain 3 left, 3 right
  layers T/J, J/J^2, ...: [2, 1], sum 3; J^2 = 0; nil ideals 2 left, 2 right, exactly those inside J: yes
T_2(F_3): 8 left ideals, 8 right ideals; longest chain 3 left, 3 right
  layers T/J, J/J^2, ...: [2, 1], sum 3; J^2 = 0; nil ideals 2 left, 2 right, exactly those inside J: yes
T_3(F_2): 40 left ideals, 40 right ideals; longest chain 6 left, 6 right
  layers T/J, J/J^2, ...: [3, 2, 1], sum 6; J^3 = 0; nil ideals 7 left, 7 right, exactly those inside J: yes
Part 3: left ideal of T_2(F_2)[x] generated by f = E11 + E12 x and g = E22 x^2
x f - E12 g: entries (u, v, w) = (x, 0, 0), so E11 x lies in the ideal
dim of degree <= n part, n = 0..3: spans [0, 2, 5, 8]; divisibility test [0, 2, 5, 8]
dim of leading coefficients L_0, L_1, L_2, L_3: [0, 2, 3, 3]
Part 4: what breaks
Z: 2Z > 4Z > ... > 64Z, each strict: yes
f = x1 + x2 + x1x3 + x2x4x5: f^2 has 0 terms; x1x2x3x4x5x6 has 1
M_2(Q): E12^2 = [[0, 0], [0, 0]], (E12 + E21)^2 = [[1, 0], [0, 1]], E21 E12 = [[0, 0], [0, 1]]
ALL CHECKS PASS
```

### Rust

Same numbers, same labels, built with `rustc --edition 2021 -O`. Fractions are an i128 struct using `checked_mul`, so an overflow stops the run.

```rust
// Noetherian rings and Hopkins-Levitzki -- the same check as the Python, in Rust.  No crates.
// Part 1: R = [[Z, Q], [0, Q]] in exact fractions, one side at a time.  Part 2: every one-sided
// ideal of T_2(F_2), T_2(F_3), T_3(F_2), listed, against the Hopkins-Levitzki layer count.
// Part 3: leading coefficients of a left ideal of T_2(F_2)[x], two roads.  Part 4: what breaks.
#[derive(Clone, Copy, PartialEq)]
struct Fr { n: i128, d: i128 }
fn gcd(a: i128, b: i128) -> i128 { if b == 0 { a.abs() } else { gcd(b, a % b) } }
fn fr(n: i128, d: i128) -> Fr { let g = gcd(n, d) * d.signum(); Fr { n: n / g, d: d / g } }
fn add(a: Fr, b: Fr) -> Fr { fr(a.n.checked_mul(b.d).unwrap() + b.n.checked_mul(a.d).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn mul(a: Fr, b: Fr) -> Fr { fr(a.n.checked_mul(b.n).unwrap(), a.d.checked_mul(b.d).unwrap()) }
fn div(a: Fr, b: Fr) -> Fr { mul(a, fr(b.d, b.n)) }
impl std::fmt::Display for Fr { fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
    if self.d == 1 { write!(f, "{}", self.n) } else { write!(f, "{}/{}", self.n, self.d) } } }
type T = (Fr, Fr, Fr);                           // [[a, b], [0, c]]
fn tmul(p: T, q: T) -> T { (mul(p.0, q.0), add(mul(p.0, q.1), mul(p.1, q.2)), mul(p.2, q.2)) }
fn in_zspan(q: Fr, g: Fr) -> bool { div(q, g).d == 1 }   // is q in the subgroup gZ of Q?
fn show(v: T) -> String { format!("({}, {}, {})", v.0, v.1, v.2) }
fn yn(claim: bool) -> &'static str { if claim { "yes" } else { "no" } }
fn z(n: i128) -> Fr { fr(n, 1) }
struct Ring { n: usize, p: usize, pos: Vec<(usize, usize)> }
impl Ring {                                      // T_n(F_p); an element is coded in base p
    fn dec(&self, c: usize) -> Vec<usize> { (0..self.pos.len()).map(|k| c / self.p.pow(k as u32) % self.p).collect() }
    fn enc(&self, v: &[usize]) -> usize { v.iter().enumerate().map(|(k, x)| x * self.p.pow(k as u32)).sum() }
    fn at(&self, i: usize, j: usize) -> usize { self.pos.iter().position(|&q| q == (i, j)).unwrap() }
    fn mul(&self, x: usize, y: usize) -> usize {
        let (a, b) = (self.dec(x), self.dec(y));
        self.enc(&self.pos.iter().map(|&(i, j)| (i..=j).map(|k| a[self.at(i, k)] * b[self.at(k, j)]).sum::<usize>() % self.p).collect::<Vec<_>>())
    }
    fn span(&self, vs: &[usize]) -> u128 {       // every F_p-combination, as a bit set of codes
        let mut cur: u128 = 1;
        for &v in vs { for w in self.members(cur) { for c in 0..self.p {
            let (a, b) = (self.dec(w), self.dec(v));
            cur |= 1u128 << self.enc(&a.iter().zip(&b).map(|(x, y)| (x + c * y) % self.p).collect::<Vec<_>>());
        } } }
        cur
    }
    fn members(&self, m: u128) -> Vec<usize> { (0..128).filter(|c| m >> c & 1 == 1).collect() }
    fn ideals(&self, left: bool) -> Vec<u128> {  // grow ideals one element at a time
        let basis: Vec<usize> = (0..self.pos.len()).map(|k| self.p.pow(k as u32)).collect();
        let close = |gens: &[usize]| {
            let prods: Vec<usize> = basis.iter().flat_map(|&b| gens.iter().map(move |&s| (b, s)))
                .map(|(b, s)| if left { self.mul(b, s) } else { self.mul(s, b) }).collect();
            self.span(&prods)
        };
        let all = self.span(&basis);
        let (mut seen, mut todo) = (vec![close(&[])], vec![close(&[])]);
        while let Some(i) = todo.pop() { for e in self.members(all & !i) {
            let k = close(&[self.members(i), vec![e]].concat());
            if !seen.contains(&k) { seen.push(k); todo.push(k) }
        } }
        seen.sort_by_key(|m| m.count_ones());
        seen
    }
}
fn longest(ids: &[u128]) -> usize {              // longest strict chain 0 < ... < whole ring
    let mut best: Vec<usize> = Vec::new();
    for (a, &i) in ids.iter().enumerate() {
        best.push((0..a).filter(|&k| ids[k] & i == ids[k] && ids[k] != i).map(|k| best[k] + 1).max().unwrap_or(0));
    }
    best[ids.len() - 1]
}
fn pmul(mut a: u64, mut b: u64) -> u64 {         // polynomials over F_2 as bit masks
    let mut out = 0;
    while b != 0 { if b & 1 == 1 { out ^= a } a <<= 1; b >>= 1 }
    out
}
fn pstr(m: u64) -> String {                      // a mask written out, lowest power first
    let t: Vec<String> = (0..64 - m.leading_zeros()).filter(|d| m >> d & 1 == 1)
        .map(|d| match d { 0 => "1".to_string(), 1 => "x".to_string(), _ => format!("x^{}", d) }).collect();
    if t.is_empty() { "0".to_string() } else { t.join(" + ") }
}
type P = (u64, u64, u64);
fn tpoly(p: P, q: P) -> P { (pmul(p.0, q.0), pmul(p.0, q.1) ^ pmul(p.1, q.2), pmul(p.2, q.2)) }
fn bmul(a: &[u32], b: &[u32]) -> Vec<u32> {      // F_2[x_1, x_2, ...] / (x_i^2); a monomial is a bit set
    let mut out: Vec<u32> = Vec::new();
    for &s in a { for &t in b { if s & t == 0 {
        if let Some(k) = out.iter().position(|&u| u == s | t) { out.remove(k); } else { out.push(s | t) } } } }
    out
}
fn m2(a: [i64; 4], b: [i64; 4]) -> [i64; 4] {
    [a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3], a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3]]
}
fn mat(a: [i64; 4]) -> String { format!("[[{}, {}], [{}, {}]]", a[0], a[1], a[2], a[3]) }
fn main() {
    println!("Part 1: R = [[Z, Q], [0, Q]], written (a, b, c), a in Z, b and c in Q");
    let all_strict = (1..7).all(|k| !in_zspan(fr(1, 1 << (k + 1)), fr(1, 1 << k)) && in_zspan(fr(1, 1 << k), fr(1, 1 << (k + 1))));
    println!("left chain I_1 < I_2 < ... < I_7, corners (1/2)Z ... (1/128)Z, every step strict: {}", yn(all_strict));
    let (r, g3, half, third) = ((z(3), fr(5, 7), fr(-2, 9)), (z(0), fr(1, 8), z(0)), (z(0), fr(1, 2), z(0)), (z(0), z(0), fr(1, 3)));
    println!("left multiple stays in I_3: {} * {} = {}", show(r), show(g3), show(tmul(r, g3)));
    let side = tmul(half, third);
    println!("right multiple leaves I_1: {} * {} = {}, in (1/2)Z: {}", show(half), show(third), show(side), yn(in_zspan(side.1, fr(1, 2))));
    let c = div(fr(5, 11), fr(3, 7));
    let reach = tmul((z(0), fr(3, 7), z(0)), (z(0), z(0), c));
    println!("right ideal from 3/7 reaches 5/11: (0, 3/7, 0) * (0, 0, {}) = {}", c, show(reach));
    let frs = [fr(1, 2), fr(3, 4), fr(5, 6)];
    let d = frs.iter().fold(1, |l, q| l / gcd(l, q.d) * q.d);
    let nums: Vec<i128> = frs.iter().map(|q| q.n * (d / q.d)).collect();
    let gen = fr(nums.iter().fold(0, |g, &x| gcd(g, x)), d);
    let diff = add(frs[2], fr(-frs[1].n, frs[1].d));
    println!("Z-span of 1/2, 3/4, 5/6: over {} they are {:?}, gcd {}, so the span is ({})Z; 5/6 - 3/4 = {}", d, nums, nums.iter().fold(0, |g, &x| gcd(g, x)), gen, diff);
    println!("1/{} in that span: {}", 2 * d, yn(in_zspan(fr(1, 2 * d), gen)));
    assert!(all_strict && tmul(r, g3) == (z(0), fr(3, 8), z(0)) && !in_zspan(side.1, fr(1, 2)));
    assert!(reach == (z(0), fr(5, 11), z(0)) && gen == diff && gen == fr(1, 12));
    println!("Part 2: T_n(F_p), every one-sided ideal listed");
    for (n, p) in [(2usize, 2usize), (2, 3), (3, 2)] {
        let ring = Ring { n, p, pos: (0..n).flat_map(|i| (i..n).map(move |j| (i, j))).collect() };
        let (l, rt) = (ring.ideals(true), ring.ideals(false));
        let whole = l[l.len() - 1];
        let j = ring.members(whole).into_iter().filter(|&x| { let v = ring.dec(x); (0..ring.n).all(|i| v[ring.at(i, i)] == 0) })
            .fold(0u128, |m, c| m | 1u128 << c);
        let nilpotent = |x: usize| { let mut y = x; for _ in 0..n - 1 { y = ring.mul(y, x) } y == 0 };
        let nil: Vec<Vec<u128>> = [&l, &rt].iter().map(|side| side.iter().copied()
            .filter(|&i| ring.members(i).into_iter().all(|x| nilpotent(x))).collect()).collect();
        let (mut jk, mut layers) = (whole, Vec::<usize>::new());
        while jk.count_ones() > 1 {                  // T, J, J^2, ... and the size of each step
            let prods: Vec<usize> = ring.members(jk).iter().flat_map(|&a| ring.members(j).into_iter().map(move |b| (a, b)))
                .map(|(a, b)| ring.mul(a, b)).collect();
            let nxt = ring.span(&prods);
            layers.push((0..9).find(|&k| p.pow(k as u32) * nxt.count_ones() as usize == jk.count_ones() as usize).unwrap());
            jk = nxt;
        }
        let chains = (longest(&l), longest(&rt));
        let inside = [&l, &rt].iter().zip(&nil).all(|(side, n)| side.iter().copied().filter(|&i| i & j == i).collect::<Vec<_>>() == *n);
        let sum: usize = layers.iter().sum();
        println!("T_{}(F_{}): {} left ideals, {} right ideals; longest chain {} left, {} right", n, p, l.len(), rt.len(), chains.0, chains.1);
        println!("  layers T/J, J/J^2, ...: {:?}, sum {}; J^{} = 0; nil ideals {} left, {} right, exactly those inside J: {}",
                 layers, sum, layers.len(), nil[0].len(), nil[1].len(), yn(inside));
        assert!(chains.0 == chains.1 && chains.0 == sum && sum == n * (n + 1) / 2 && inside);
    }
    let (f, g, x, dg): (P, P, P, u64) = ((1, 2, 0), (0, 0, 4), (2, 0, 2), 8);
    println!("Part 3: left ideal of T_2(F_2)[x] generated by f = E11 + E12 x and g = E22 x^2");
    let (a, b) = (tpoly(x, f), tpoly((0, 1, 0), g));
    let w = (a.0 ^ b.0, a.1 ^ b.1, a.2 ^ b.2);
    println!("x f - E12 g: entries (u, v, w) = ({}, {}, {}), so E11 x lies in the ideal", pstr(w.0), pstr(w.1), pstr(w.2));
    let mut rows: Vec<u64> = Vec::new();             // road 1: echelon form of all r x^i f, r x^i g
    for bb in [(1, 0, 0), (0, 1, 0), (0, 0, 1)] {
        for (h, deg) in [(f, 1), (g, 2)] {
            for i in 0..=dg - deg {
                let t = tpoly(tpoly(bb, (1 << i, 0, 1 << i)), h);
                let mut v: u64 = (0..=dg).flat_map(|d| [t.0, t.1, t.2].into_iter().enumerate().map(move |(e, te)| ((te >> d) & 1) << (3 * d + e as u64))).sum();
                for &row in &rows { v = v.min(v ^ row) }
                if v != 0 { rows.push(v) }
            }
        }
    }
    let span_dims: Vec<u32> = (0..4).map(|n| rows.iter().filter(|r| 64 - r.leading_zeros() <= 3 * (n + 1)).count() as u32).collect();
    let member = |u: u64, v: u64, w: u64| w & 3 == 0 && (v ^ pmul(2, u)) & 3 == 0;   // road 2: x^2 divides w and v - x u
    let enum_dims: Vec<u32> = (0..4u64).map(|n| {
        let m = (1u64 << (n + 1)) - 1;
        let cnt = (0..1u64 << (3 * n + 3)).filter(|&t| member(t & m, (t >> (n + 1)) & m, t >> (2 * n + 2))).count() as u64;
        63 - cnt.leading_zeros()
    }).collect();
    let lead: Vec<u32> = (0..4).map(|n| if n == 0 { enum_dims[0] } else { enum_dims[n] - enum_dims[n - 1] }).collect();
    println!("dim of degree <= n part, n = 0..3: spans {:?}; divisibility test {:?}", span_dims, enum_dims);
    println!("dim of leading coefficients L_0, L_1, L_2, L_3: {:?}", lead);
    assert!(w == (2, 0, 0) && span_dims == enum_dims && lead == vec![0, 2, 3, 3]);
    println!("Part 4: what breaks");
    let zstep = (1..6).all(|k| (1i64 << k) % (1i64 << (k + 1)) != 0);
    println!("Z: 2Z > 4Z > ... > 64Z, each strict: {}", yn(zstep));
    assert!(zstep);                                  // 2^k is not a multiple of 2^(k+1): each step is strict
    let fpoly: Vec<u32> = vec![0b10, 0b100, 0b1010, 0b110100];      // f = x1 + x2 + x1x3 + x2x4x5
    let mut prod: Vec<u32> = vec![0];
    for i in 1..7 { prod = bmul(&prod, &[1 << i]) }
    let sq = bmul(&fpoly, &fpoly);
    println!("f = x1 + x2 + x1x3 + x2x4x5: f^2 has {} terms; x1x2x3x4x5x6 has {}", sq.len(), prod.len());
    let (e12, e21, s) = ([0, 1, 0, 0], [0, 0, 1, 0], [0, 1, 1, 0]);
    println!("M_2(Q): E12^2 = {}, (E12 + E21)^2 = {}, E21 E12 = {}", mat(m2(e12, e12)), mat(m2(s, s)), mat(m2(e21, e12)));
    assert!(sq.is_empty() && prod.len() == 1 && m2(s, s) == [1, 0, 0, 1]);
    println!("ALL CHECKS PASS");
}
```

**Ran 2026-11-30 on macOS, rustc 1.98.1, no crates. All checks passed. Output, pasted from the run:**

```
Part 1: R = [[Z, Q], [0, Q]], written (a, b, c), a in Z, b and c in Q
left chain I_1 < I_2 < ... < I_7, corners (1/2)Z ... (1/128)Z, every step strict: yes
left multiple stays in I_3: (3, 5/7, -2/9) * (0, 1/8, 0) = (0, 3/8, 0)
right multiple leaves I_1: (0, 1/2, 0) * (0, 0, 1/3) = (0, 1/6, 0), in (1/2)Z: no
right ideal from 3/7 reaches 5/11: (0, 3/7, 0) * (0, 0, 35/33) = (0, 5/11, 0)
Z-span of 1/2, 3/4, 5/6: over 12 they are [6, 9, 10], gcd 1, so the span is (1/12)Z; 5/6 - 3/4 = 1/12
1/24 in that span: no
Part 2: T_n(F_p), every one-sided ideal listed
T_2(F_2): 7 left ideals, 7 right ideals; longest chain 3 left, 3 right
  layers T/J, J/J^2, ...: [2, 1], sum 3; J^2 = 0; nil ideals 2 left, 2 right, exactly those inside J: yes
T_2(F_3): 8 left ideals, 8 right ideals; longest chain 3 left, 3 right
  layers T/J, J/J^2, ...: [2, 1], sum 3; J^2 = 0; nil ideals 2 left, 2 right, exactly those inside J: yes
T_3(F_2): 40 left ideals, 40 right ideals; longest chain 6 left, 6 right
  layers T/J, J/J^2, ...: [3, 2, 1], sum 6; J^3 = 0; nil ideals 7 left, 7 right, exactly those inside J: yes
Part 3: left ideal of T_2(F_2)[x] generated by f = E11 + E12 x and g = E22 x^2
x f - E12 g: entries (u, v, w) = (x, 0, 0), so E11 x lies in the ideal
dim of degree <= n part, n = 0..3: spans [0, 2, 5, 8]; divisibility test [0, 2, 5, 8]
dim of leading coefficients L_0, L_1, L_2, L_3: [0, 2, 3, 3]
Part 4: what breaks
Z: 2Z > 4Z > ... > 64Z, each strict: yes
f = x1 + x2 + x1x3 + x2x4x5: f^2 has 0 terms; x1x2x3x4x5x6 has 1
M_2(Q): E12^2 = [[0, 0], [0, 0]], (E12 + E21)^2 = [[1, 0], [0, 1]], E21 E12 = [[0, 0], [0, 1]]
ALL CHECKS PASS
```

The two outputs match line for line.

### Lean

Lean proves the card's three theorems for every ring with a 1, and checks the worked numbers exactly.

- Suppose R is left Artinian. Then $`J^m = 0`$ for some m, R has finite length, and R is left Noetherian.
- Suppose R is left Noetherian. Then $`R[x]`$ is left Noetherian, where x commutes with every coefficient.
- Suppose R is left Noetherian and I is a nil left or right ideal. Then some m makes every product of m elements of I equal 0.
- A left multiple stays in $`I_3`$: (3, 5/7, −2/9)(0, 1/8, 0) = (0, 3/8, 0).
- A right multiple leaves $`I_1`$: (0, 1/2, 0)(0, 0, 1/3) = (0, 1/6, 0), and 1/6 over 1/2 is 1/3.
- The right multiplier c = 35/33 takes (0, 3/7, 0) to (0, 5/11, 0).
- Over 12, the fractions 1/2, 3/4 and 5/6 become 6, 9 and 10, with gcd 1.
- The difference 5/6 − 3/4 is 1/12.
- Each step of the left chain is strict: $`1/2^{k+1}`$ over $`1/2^k`$ is 1/2, for k up to 6.
- The layer sizes add up to n(n + 1)/2: 2 + 1 = 3 for $`T_2`$, and 3 + 2 + 1 = 6 for $`T_3`$.
- The dimensions 0, 2, 5, 8 of the degree ≤ n parts have differences 2, 3, 3.
- In Z, $`2^k`$ is not a multiple of $`2^{k+1}`$ for k from 1 to 5, so 2Z > 4Z > ⋯ > 64Z.
- In $`M_2(\mathbb{Q})`$, $`E_{12}^2 = 0`$ and $`(E_{12} + E_{21})^2`$ is the identity, while $`E_{21}E_{12} = E_{22}`$.

The ideal lists of $`T_n(\mathbb{F}_p)`$, the row reduction in $`T_2(\mathbb{F}_2)[x]`$ and the nil polynomial f are left to the Python and Rust checks.

```lean
-- Noetherian rings without commutativity: a left Artinian ring has a nilpotent Jacobson radical, finite length and is left Noetherian, polynomials over a left Noetherian ring are left Noetherian, and in a left Noetherian ring every nil one-sided ideal is nilpotent.
import Mathlib.RingTheory.HopkinsLevitzki
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum.GCD

open Polynomial in
theorem ncMemLC {R : Type*} [Ring R] (I : Ideal R[X]) (n : ℕ) (x : R) :
    x ∈ I.leadingCoeffNth n ↔ ∃ p ∈ I, degree p ≤ n ∧ p.leadingCoeff = x := by
  simp only [Ideal.leadingCoeffNth, Ideal.degreeLE, Submodule.mem_map, lcoeff_apply, Submodule.mem_inf,
    mem_degreeLE]
  constructor
  · rintro ⟨p, ⟨hpdeg, hpI⟩, rfl⟩
    rcases lt_or_eq_of_le hpdeg with hpdeg | hpdeg
    · refine ⟨0, I.zero_mem, bot_le, ?_⟩
      rw [leadingCoeff_zero, eq_comm]
      exact coeff_eq_zero_of_degree_lt hpdeg
    · refine ⟨p, hpI, le_of_eq hpdeg, ?_⟩
      rw [Polynomial.leadingCoeff, natDegree, hpdeg, Nat.cast_withBot, WithBot.unbotD_coe]
  · rintro ⟨p, hpI, hpdeg, rfl⟩
    have : natDegree p + (n - natDegree p) = n :=
      add_tsub_cancel_of_le (natDegree_le_of_degree_le hpdeg)
    refine ⟨p * X ^ (n - natDegree p), ⟨?_, ?_⟩, ?_⟩
    · apply le_trans (degree_mul_le _ _) _
      apply le_trans (add_le_add degree_le_natDegree (degree_X_pow_le _)) _
      rw [← Nat.cast_add, this]
    · show p * X ^ (n - natDegree p) ∈ I
      rw [← X_pow_mul]; exact I.mul_mem_left _ hpI
    · rw [Polynomial.leadingCoeff, ← coeff_mul_X_pow p (n - natDegree p), this]

#print axioms ncMemLC

open Polynomial in
theorem ncLCMono {R : Type*} [Ring R] (I : Ideal R[X]) {m n : ℕ} (H : m ≤ n) :
    I.leadingCoeffNth m ≤ I.leadingCoeffNth n := by
  intro r hr
  simp only [ncMemLC] at hr ⊢
  rcases hr with ⟨p, hpI, hpdeg, rfl⟩
  refine ⟨p * X ^ (n - m), ?_, ?_, leadingCoeff_mul_X_pow⟩
  · rw [← X_pow_mul]; exact I.mul_mem_left _ hpI
  refine le_trans (degree_mul_le _ _) ?_
  grw [hpdeg, degree_X_pow_le]
  rw [← Nat.cast_add, add_tsub_cancel_of_le H]

#print axioms ncLCMono

open Polynomial in
theorem ncFGDegreeLE {R : Type*} [Ring R] [IsNoetherianRing R] (I : Ideal R[X]) (n : ℕ) :
    Submodule.FG (I.degreeLE n) :=
  letI := Classical.decEq R
  isNoetherian_submodule_left.1
    (isNoetherian_of_fg_of_noetherian _ ⟨_, degreeLE_eq_span_X_pow.symm⟩) _

#print axioms ncFGDegreeLE

theorem lvPairs {R : Type*} [Ring R] (T N : Set R) (hTN : ∀ x ∈ T, ∀ y ∈ T, x * y ∈ N) :
    ∀ (k : ℕ) (l : List R), (∀ x ∈ l, x ∈ T) → l.length = 2 * k →
      ∃ l' : List R, (∀ x ∈ l', x ∈ N) ∧ l'.length = k ∧ l'.prod = l.prod := by
  intro k
  induction k with
  | zero =>
    intro l _ hlen
    refine ⟨[], by simp, rfl, ?_⟩
    rw [List.length_eq_zero_iff.mp hlen]
  | succ k ih =>
    intro l hl hlen
    match l, hlen with
    | x :: y :: rest, hlen =>
      have hlen' : rest.length = 2 * k := by simp at hlen; omega
      obtain ⟨l', hl', hlen'', hprod⟩ :=
        ih rest (fun z hz => hl z (by simp [hz])) hlen'
      refine ⟨(x * y) :: l', ?_, by simp [hlen''], ?_⟩
      · intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · exact hTN _ (hl _ (by simp)) _ (hl _ (by simp))
        · exact hl' z hz
      · simp [hprod, mul_assoc]

#print axioms lvPairs

theorem lvPowSucc {R : Type*} [Ring R] (a b : R) (n : ℕ) :
    (a * b) ^ (n + 1) = a * (b * a) ^ n * b := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, ih, pow_succ]; simp only [mul_assoc]

#print axioms lvPowSucc

theorem lvKey {R : Type*} [Ring R] [IsNoetherianRing R] :
    ∃ N : Ideal R, (∀ x ∈ N, ∀ r : R, x * r ∈ N) ∧
      (∃ m, ∀ l : List R, (∀ x ∈ l, x ∈ N) → l.length = m → l.prod = 0) ∧
      (∀ a : R, (∀ r, a * r * a ∈ N) → a ∈ N) := by
  obtain ⟨N, ⟨hNr, m, hm⟩, hmax⟩ := set_has_maximal_iff_noetherian.mpr (inferInstance : IsNoetherian R R)
    {N : Ideal R | (∀ x ∈ N, ∀ r : R, x * r ∈ N) ∧
      ∃ m, ∀ l : List R, (∀ x ∈ l, x ∈ N) → l.length = m → l.prod = 0}
    ⟨⊥, fun x hx r => by simp [(Submodule.mem_bot R).1 hx], 1, fun l hl hlen => by
      obtain ⟨x, rfl⟩ := List.length_eq_one_iff.mp hlen
      simpa using (Submodule.mem_bot R).1 (hl x (by simp))⟩
  refine ⟨N, hNr, ⟨m, hm⟩, fun a ha => ?_⟩
  let T : Ideal R := Submodule.span R ((N : Set R) ∪ Set.range (a * ·))
  have hNT : N ≤ T := fun x hx => Submodule.subset_span (Or.inl hx)
  have hTr : ∀ x ∈ T, ∀ r : R, x * r ∈ T := by
    intro x hx r
    induction hx using Submodule.span_induction with
    | mem y hy =>
      rcases hy with hy | ⟨s, rfl⟩
      · exact Submodule.subset_span (Or.inl (hNr y hy r))
      · exact Submodule.subset_span (Or.inr ⟨s * r, by simp [mul_assoc]⟩)
    | zero => simp
    | add y z _ _ hy hz => rw [add_mul]; exact T.add_mem hy hz
    | smul c y _ hy => rw [smul_eq_mul, mul_assoc]; exact T.mul_mem_left c hy
  have hxa : ∀ x ∈ T, x * a ∈ N := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem y hy =>
      rcases hy with hy | ⟨s, rfl⟩
      · exact hNr y hy a
      · exact ha s
    | zero => simp
    | add y z _ _ hy hz => rw [add_mul]; exact N.add_mem hy hz
    | smul c y _ hy => rw [smul_eq_mul, mul_assoc]; exact Ideal.mul_mem_left N c hy
  have hTT' : ∀ y ∈ T, ∀ x ∈ T, x * y ∈ N := by
    intro y hy
    induction hy using Submodule.span_induction with
    | mem y hy =>
      intro x hx
      rcases hy with hy | ⟨s, rfl⟩
      · exact Ideal.mul_mem_left N x hy
      · show x * (a * s) ∈ N
        rw [← mul_assoc]; exact hNr _ (hxa x hx) s
    | zero => simp
    | add y z _ _ hy hz => intro x hx; rw [mul_add]; exact N.add_mem (hy x hx) (hz x hx)
    | smul c y _ hy =>
      intro x hx; rw [smul_eq_mul, ← mul_assoc]; exact hy (x * c) (hTr x hx c)
  have hTnil : ∀ l : List R, (∀ x ∈ l, x ∈ T) → l.length = 2 * m → l.prod = 0 := by
    intro l hl hlen
    obtain ⟨l', hl', hlen', hprod⟩ :=
      lvPairs (T : Set R) (N : Set R) (fun x hx y hy => hTT' y hy x hx) m l hl hlen
    rw [← hprod]; exact hm l' hl' hlen'
  have hTeq : N = T := by
    by_contra hne
    exact hmax T ⟨hTr, 2 * m, hTnil⟩ (lt_of_le_of_ne hNT hne)
  rw [hTeq]
  exact Submodule.subset_span (Or.inr ⟨1, mul_one a⟩)

#print axioms lvKey

theorem lvRight {R : Type*} [Ring R] [IsNoetherianRing R] (N : Ideal R)
    (hNr : ∀ x ∈ N, ∀ r : R, x * r ∈ N) (hsp : ∀ a : R, (∀ r, a * r * a ∈ N) → a ∈ N)
    (J : Set R) (hJr : ∀ x ∈ J, ∀ r : R, x * r ∈ J) (hJn : ∀ x ∈ J, IsNilpotent x) :
    J ⊆ N := by
  intro x0 hx0
  by_contra hx0N
  obtain ⟨L, ⟨a, ⟨haJ, haN⟩, rfl⟩, hLmax⟩ :=
    set_has_maximal_iff_noetherian.mpr (inferInstance : IsNoetherian R R)
      {L : Ideal R | ∃ a, (a ∈ J ∧ a ∉ N) ∧ Submodule.comap (LinearMap.toSpanSingleton R R a) N = L}
      ⟨_, x0, ⟨hx0, hx0N⟩, rfl⟩
  apply haN
  apply hsp
  intro r
  have hbJ : a * r ∈ J := hJr a haJ r
  obtain ⟨n, hn⟩ := hJn _ hbJ
  have hex : ∃ k, (a * r) ^ (k + 1) ∈ N := ⟨n, by rw [pow_succ, hn, zero_mul]; exact N.zero_mem⟩
  classical
  have hkN : (a * r) ^ (Nat.find hex + 1) ∈ N := Nat.find_spec hex
  rcases hkk : Nat.find hex with _ | i
  · rw [hkk] at hkN
    exact hNr _ (by simpa using hkN) a
  · rw [hkk] at hkN
    have hy : (a * r) ^ (i + 1) ∉ N := Nat.find_min hex (by omega)
    have hyeq : (a * r) ^ (i + 1) = a * (r * (a * r) ^ i) := by
      rw [pow_succ', mul_assoc]
    have hyJ : (a * r) ^ (i + 1) ∈ J := by rw [hyeq]; exact hJr a haJ _
    have hle : Submodule.comap (LinearMap.toSpanSingleton R R a) N ≤
        Submodule.comap (LinearMap.toSpanSingleton R R ((a * r) ^ (i + 1))) N := by
      intro z hz
      simp only [Submodule.mem_comap, LinearMap.toSpanSingleton_apply, smul_eq_mul] at hz ⊢
      rw [hyeq, ← mul_assoc]; exact hNr _ hz _
    have heq : Submodule.comap (LinearMap.toSpanSingleton R R a) N =
        Submodule.comap (LinearMap.toSpanSingleton R R ((a * r) ^ (i + 1))) N := by
      by_contra hne
      exact hLmax _ ⟨_, ⟨hyJ, hy⟩, rfl⟩ (lt_of_le_of_ne hle hne)
    have hb : a * r ∈ Submodule.comap (LinearMap.toSpanSingleton R R ((a * r) ^ (i + 1))) N := by
      simp only [Submodule.mem_comap, LinearMap.toSpanSingleton_apply, smul_eq_mul]
      rw [← pow_succ']; exact hkN
    rw [← heq] at hb
    simpa only [Submodule.mem_comap, LinearMap.toSpanSingleton_apply, smul_eq_mul] using hb

#print axioms lvRight

/-- **Hopkins-Levitzki.** In a ring with 1 where every falling chain of left ideals stops
(left Artinian), the Jacobson radical J is nilpotent, the ring has finite length as a left
module over itself (a finite stack of simple layers R ⊇ J ⊇ J² ⊇ ⋯ ⊇ Jᵐ = 0), and so every
growing chain of left ideals stops too (left Noetherian). Mathlib's `IsArtinianRing` and
`IsNoetherianRing` are the left-ideal conditions. -/
theorem left_artinian_ring_is_left_noetherian (R : Type*) [Ring R] [IsArtinianRing R] :
    IsNilpotent (Ring.jacobson R) ∧ IsFiniteLength R R ∧ IsNoetherianRing R := by
  exact ⟨IsSemiprimaryRing.isNilpotent, (isArtinianRing_iff_isFiniteLength R).mp ‹_›, inferInstance⟩

/-- **The basis theorem for R[x].** If R is a ring (not necessarily commutative) in which every
growing chain of left ideals stops, then the same holds for the polynomial ring R[x] in a
variable x that commutes with every coefficient. -/
theorem polynomial_over_left_noetherian_is_left_noetherian (R : Type*) [Ring R]
    [IsNoetherianRing R] : IsNoetherianRing (Polynomial R) := by
  have inst : IsNoetherianRing R := ‹_›
  exact isNoetherianRing_iff.2
    ⟨fun I : Ideal (Polynomial R) =>
      let M := inst.wf.min (Set.range I.leadingCoeffNth) ⟨_, ⟨0, rfl⟩⟩
      have hm : M ∈ Set.range I.leadingCoeffNth := WellFounded.min_mem _ _ _
      let ⟨N, HN⟩ := hm
      let ⟨s, hs⟩ := ncFGDegreeLE I N
      have hm2 : ∀ k, I.leadingCoeffNth k ≤ M := fun k =>
        Or.casesOn (le_or_gt k N) (fun h => HN ▸ ncLCMono I h) fun h _ hx =>
          Classical.by_contradiction fun hxm =>
            have : ¬M < I.leadingCoeffNth k := by
              refine WellFounded.not_lt_min inst.wf _ ?_; exact ⟨k, rfl⟩
            this ⟨HN ▸ ncLCMono I (le_of_lt h), fun H => hxm (H hx)⟩
      have hs2 : ∀ {x}, x ∈ I.degreeLE N → x ∈ Ideal.span (↑s : Set (Polynomial R)) :=
        hs ▸ fun hx =>
          Submodule.span_induction (hx := hx) (fun _ hx => Ideal.subset_span hx) (Ideal.zero_mem _)
            (fun _ _ _ _ => Ideal.add_mem _) fun c f _ hf => f.C_mul' c ▸ Ideal.mul_mem_left _ _ hf
      ⟨s, le_antisymm (Ideal.span_le.2 fun x hx =>
          have : x ∈ I.degreeLE N := hs ▸ Submodule.subset_span hx
          this.2) <| by
        have : Submodule.span (Polynomial R) ↑s = Ideal.span ↑s := rfl
        rw [this]
        intro p hp
        generalize hn : p.natDegree = k
        induction k using Nat.strong_induction_on generalizing p with | _ k ih
        rcases le_or_gt k N with h | h
        · subst k
          refine hs2 ⟨Polynomial.mem_degreeLE.2
            (le_trans Polynomial.degree_le_natDegree <| WithBot.coe_le_coe.2 h), hp⟩
        · have hp0 : p ≠ 0 := by
            rintro rfl
            cases hn
            exact Nat.not_lt_zero _ h
          have : (0 : R) ≠ 1 := by
            intro h
            apply hp0
            ext i
            refine (mul_one _).symm.trans ?_
            rw [← h, mul_zero]
            rfl
          have : Nontrivial R := ⟨⟨0, 1, this⟩⟩
          have : p.leadingCoeff ∈ I.leadingCoeffNth N := by
            rw [HN]
            exact hm2 k ((ncMemLC I _ _).2
              ⟨_, hp, hn ▸ Polynomial.degree_le_natDegree, rfl⟩)
          rw [ncMemLC] at this
          rcases this with ⟨q, hq, hdq, hlqp⟩
          have hq0 : q ≠ 0 := by
            intro H
            rw [← Polynomial.leadingCoeff_eq_zero] at H
            rw [hlqp, Polynomial.leadingCoeff_eq_zero] at H
            exact hp0 H
          have h1 : p.degree = (q * Polynomial.X ^ (k - q.natDegree)).degree := by
            rw [Polynomial.degree_mul', Polynomial.degree_X_pow]
            · rw [Polynomial.degree_eq_natDegree hp0, Polynomial.degree_eq_natDegree hq0]
              rw [← Nat.cast_add, add_tsub_cancel_of_le, hn]
              exact le_trans (Polynomial.natDegree_le_of_degree_le hdq) (le_of_lt h)
            rw [Polynomial.leadingCoeff_X_pow, mul_one]
            exact mt Polynomial.leadingCoeff_eq_zero.1 hq0
          have h2 : p.leadingCoeff = (q * Polynomial.X ^ (k - q.natDegree)).leadingCoeff := by
            rw [← hlqp, Polynomial.leadingCoeff_mul_X_pow]
          have := Polynomial.degree_sub_lt_left h1 hp0 h2
          rw [Polynomial.degree_eq_natDegree hp0] at this
          rw [← sub_add_cancel p (q * Polynomial.X ^ (k - q.natDegree)), ← Polynomial.X_pow_mul]
          rw [← Polynomial.X_pow_mul] at this
          have hqI : Polynomial.X ^ (k - q.natDegree) * q ∈ I := I.mul_mem_left _ hq
          refine Ideal.add_mem _ ?_ (Ideal.mul_mem_left _ _ ?_)
          · by_cases hpq : p - Polynomial.X ^ (k - q.natDegree) * q = 0
            · rw [hpq]
              exact Ideal.zero_mem _
            refine ih _ ?_ (I.sub_mem hp hqI) rfl
            rwa [Polynomial.degree_eq_natDegree hpq, Nat.cast_lt, hn] at this
          exact hs2 ⟨Polynomial.mem_degreeLE.2 hdq, hq⟩⟩⟩

/-- **Levitzki.** In a left Noetherian ring, a one-sided ideal I (an additive subgroup closed
under multiplying on the left by the ring, or closed under multiplying on the right) all of whose
elements are nilpotent is itself nilpotent: there is one m such that every product of m elements
of I is 0. -/
theorem nil_one_sided_ideal_of_left_noetherian_is_nilpotent (R : Type*) [Ring R]
    [IsNoetherianRing R] (I : AddSubgroup R)
    (hI : (∀ r x : R, x ∈ I → r * x ∈ I) ∨ (∀ r x : R, x ∈ I → x * r ∈ I))
    (hnil : ∀ x ∈ I, IsNilpotent x) :
    ∃ m : ℕ, ∀ x : Fin m → R, (∀ i, x i ∈ I) → (List.ofFn x).prod = 0 := by
  obtain ⟨N, hNr, ⟨m, hm⟩, hsp⟩ := lvKey (R := R)
  have hIN : ∀ x ∈ I, x ∈ N := by
    rcases hI with hl | hr
    · intro a ha
      refine lvRight N hNr hsp {x | ∃ s, x = a * s} ?_ ?_ ⟨1, (mul_one a).symm⟩
      · rintro x ⟨s, rfl⟩ r
        exact ⟨s * r, mul_assoc _ _ _⟩
      · rintro x ⟨s, rfl⟩
        obtain ⟨n, hn⟩ := hnil _ (hl s a ha)
        exact ⟨n + 1, by rw [lvPowSucc, hn, mul_zero, zero_mul]⟩
    · intro a ha
      exact lvRight N hNr hsp (I : Set R) (fun x hx r => hr r x hx) hnil ha
  refine ⟨m, fun x hx => hm _ ?_ List.length_ofFn⟩
  intro y hy
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hy
  exact hIN _ (hx i)

/-! The card's worked numbers. -/

-- A left multiple stays in I_3: (3, 5/7, -2/9)(0, 1/8, 0) = (0, 3/8, 0).
example : !![(3 : ℚ), 5/7; 0, -2/9] * !![0, 1/8; 0, 0] = !![0, 3/8; 0, 0] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

-- A right multiple leaves I_1: (0, 1/2, 0)(0, 0, 1/3) = (0, 1/6, 0), and (1/6) / (1/2) = 1/3.
example : !![(0 : ℚ), 1/2; 0, 0] * !![0, 0; 0, 1/3] = !![0, 1/6; 0, 0] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

example : ((1 : ℚ) / 6) / (1 / 2) = 1 / 3 := by norm_num

-- The right ideal from 3/7 reaches 5/11: c = (5/11) / (3/7) = 35/33.
example : !![(0 : ℚ), 3/7; 0, 0] * !![0, 0; 0, 35/33] = !![0, 5/11; 0, 0] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

-- 1/2, 3/4, 5/6 over 12 are 6, 9, 10 with gcd 1, so they span (1/12)Z; 5/6 - 3/4 = 1/12.
example : Nat.lcm (Nat.lcm 2 4) 6 = 12 := by norm_num
example : Nat.gcd (Nat.gcd 6 9) 10 = 1 := by norm_num
example : ((1 : ℚ) / 2) * 12 = 6 ∧ ((3 : ℚ) / 4) * 12 = 9 ∧ ((5 : ℚ) / 6) * 12 = 10 := by
  norm_num
example : (5 : ℚ) / 6 - 3 / 4 = 1 / 12 := by norm_num

-- Each step of the left chain (1/2)Z ⊂ (1/4)Z ⊂ ⋯ is strict: 1/2^(k+1) over 1/2^k is 1/2.
example : ∀ k ∈ Finset.range 7, ((1 : ℚ) / 2 ^ (k + 1)) / (1 / 2 ^ k) = 1 / 2 := by
  decide +kernel

-- Hopkins-Levitzki layer counts: T_2 has layers 2 + 1 = 3, T_3 has 3 + 2 + 1 = 6 = 3 · 4 / 2.
example : 2 + 1 = 2 * 3 / 2 ∧ 3 + 2 + 1 = 3 * 4 / 2 := by decide

-- Leading coefficients in T_2(F_2)[x]: degree ≤ n parts of dimension 0, 2, 5, 8 give 0, 2, 3, 3.
example : (2 - 0, 5 - 2, 8 - 5) = (2, 3, 3) := by decide

-- Z is not Artinian: 2Z > 4Z > ⋯ > 64Z, since 2^k is not a multiple of 2^(k+1).
example : ∀ k ∈ Finset.Icc 1 5, 2 ^ k % 2 ^ (k + 1) ≠ 0 := by decide

-- M_2(Q): E12² = 0, yet (E12 + E21)² is the identity, and E21 E12 = E22.
example : !![(0 : ℚ), 1; 0, 0] * !![0, 1; 0, 0] = 0 := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]
example : !![(0 : ℚ), 1; 1, 0] * !![0, 1; 1, 0] = 1 := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]
example : !![(0 : ℚ), 0; 1, 0] * !![0, 1; 0, 0] = !![0, 0; 0, 1] := by
  norm_num [← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_apply, Fin.sum_univ_two, funext_iff]

#print axioms left_artinian_ring_is_left_noetherian
#print axioms polynomial_over_left_noetherian_is_left_noetherian
#print axioms nil_one_sided_ideal_of_left_noetherian_is_nilpotent
```

**Checked 2026-11-30 on macOS, Lean 4.36.0-rc2, Mathlib v4.36.0-rc2. Every proof is complete and uses only Lean's standard axioms. Output, pasted from the run:**

```
'ncMemLC' depends on axioms: [propext, Classical.choice, Quot.sound]
'ncLCMono' depends on axioms: [propext, Classical.choice, Quot.sound]
'ncFGDegreeLE' depends on axioms: [propext, Classical.choice, Quot.sound]
'lvPairs' depends on axioms: [propext, Quot.sound]
'lvPowSucc' depends on axioms: [propext]
'lvKey' depends on axioms: [propext, Classical.choice, Quot.sound]
'lvRight' depends on axioms: [propext, Classical.choice, Quot.sound]
'left_artinian_ring_is_left_noetherian' depends on axioms: [propext, Classical.choice, Quot.sound]
'polynomial_over_left_noetherian_is_left_noetherian' depends on axioms: [propext, Classical.choice, Quot.sound]
'nil_one_sided_ideal_of_left_noetherian_is_nilpotent' depends on axioms: [propext, Classical.choice, Quot.sound]
```

> [!TIP]
> **Try changing**
> - Guess first: in the Rust check, replace the list of rings by `[(2usize, 5usize)]`, the triangular matrices over $`\mathbb{F}_5`$. Does the longest chain grow with p? No: still 3, with 10 left ideals against 7 for $`\mathbb{F}_2`$ and 8 for $`\mathbb{F}_3`$. The layers 2 + 1 fix the length.
> - Guess first: in Python, replace 3/4 by 1/3 in the list of fractions. Which corner do 1/2, 1/3, 5/6 build? (1/6)Z, which misses 1/12, and the assert tying the span to 5/6 − 3/4 fails.
> - Guess first: add a constant term 1 to f in Part 4, as `fpoly = {0, 0b10, ...}`. f is now outside the ideal, and f² has 1 term: the constant 1. The assert on f² fails, as it should.

---

## The usual mistake

> [!warning]
> **Calling a noncommutative ring "Noetherian" without naming a side.** R = `[[Z, Q], [0, Q]]` is right Noetherian, yet its left ideals $`I_1 \subset I_2 \subset \cdots`$ grow forever. Each side is a separate theorem to prove. This card states each theorem for the left side; the mirror versions hold for the right.
>
> Smaller traps, each with the number it produces:
> - **Reading Hopkins-Levitzki backwards.** Z is Noetherian, and its chain 2Z > 4Z > ⋯ > 64Z falls at every step without end.
> - **Trusting the generators' leading coefficients.** In $`T_2(\mathbb{F}_2)[x]`$ the generators show $`E_{12}`$ and $`E_{22}`$, yet $`xf - E_{12}g = E_{11}x`$. $`L_1`$ has dimension 2, not 1.
> - **Confusing nil with nilpotent.** In $`\mathbb{F}_2[x_1, x_2, \dots]`$ with $`x_i^2 = 0`$, every element without constant term squares to 0, yet $`x_1 \cdots x_6`$ is a nonzero product of six of them.

---

## Where you meet it in real life

- **Representations of quivers and finite-dimensional algebras.** Path algebras of finite quivers without cycles, such as $`T_n`$, are Artinian on both sides. Their module theory starts from the layers R ⊇ J ⊇ J² ⊇ ⋯ used in Step 3.
- **Rings of differential operators.** Weyl algebras, which encode $`\partial x - x \partial = 1`$, are Noetherian on both sides. So every system of linear differential equations with polynomial coefficients reduces to finitely many equations, which computer algebra handles by Gröbner-basis methods.
- **Group algebras.** The group algebra of a finite group over a field of characteristic p is finite-dimensional, so Artinian and Noetherian at once. Step 3 makes its radical nilpotent, and the layers R ⊇ J ⊇ J² ⊇ ⋯ organise its modules in modular representation theory.

> **Say it back**
> In a noncommutative ring, growing and falling chains of left ideals and of right ideals are four separate conditions. The ring `[[Z, Q], [0, Q]]` is right Noetherian but not left, because its corner is Q over Z from the left and Q over Q from the right. Polynomials in a commuting variable over a left Noetherian ring are left Noetherian, by the chain of leading-coefficient left ideals. A left Artinian ring has a nilpotent radical and semisimple layers, so it has finite length and is left Noetherian; Z shows the converse fails. In a left Noetherian ring every nil one-sided ideal lies in the largest nilpotent ideal, so it is nilpotent.

---

## What this builds on

- [Nil and prime radicals](08-nil-and-prime-radicals.md): nil and nilpotent ideals and the prime radical. By Levitzki's theorem, in a left Noetherian ring both radicals equal N, which is nilpotent.
- [The Jacobson radical](07-jacobson-radical.md): J, and its Step 4: J is nilpotent in a left Artinian ring, the first move of Step 3 here.
- [Semisimple rings and Artin-Wedderburn](03-semisimple-rings-and-artin-wedderburn.md): R/J is a product of matrix rings over division rings, so each layer of Step 3 splits into simple pieces.
- [Hilbert's basis theorem](../01-Polynomial%20Systems/08-hilbert-basis-theorem.md): the commutative version over a field, by leading terms; Step 2 replaces leading terms by leading coefficients.
- [Ideals and quotient rings](../../03-Algebra/09-Rings%20and%20Fields/04-ideals-and-quotient-rings.md): ideals and quotients such as R/J and R/N.

## Where this goes next

- [Ore localisation and Goldie's theorem](12-ore-localisation-and-goldies-theorem.md): a semiprime left Noetherian ring has a ring of fractions that is semisimple. Levitzki's theorem from this card is one of its inputs.
- [Gelfand-Kirillov dimension](13-gelfand-kirillov-dimension.md): measures the growth of a finitely generated algebra, a finer size than "Noetherian or not".
- [Units and idempotents](16-units-idempotents-and-dedekind-finite-rings.md): a one-sided inverse need not be two-sided, as for the shift on infinite sequences, and an idempotent splits a ring into four Peirce corners.
- [Ore extensions](../13-Ring%20Constructions/01-ore-extensions-and-skew-polynomial-rings.md): polynomials whose variable moves past coefficients by a twist, x r = sigma(r) x + delta(r), which keep degree, domains and the Noetherian property.
- [Graded and filtered rings](../13-Ring%20Constructions/04-graded-and-filtered-rings.md): split a noncommutative ring by degree, or by a growing chain of pieces, and the associated graded ring passes back being a domain and being Noetherian.

The question this card leaves open: a Noetherian domain need not be a division ring, so when can its elements be inverted to build a ring of fractions?

---

## Sources

Verified 2026-11-30: every link below resolves to the publisher's page.

- Hopkins, Charles. "Rings With Minimal Condition for Left Ideals." *Annals of Mathematics* 40 (1939): 712–730. [doi:10.2307/1968951](https://doi.org/10.2307/1968951). One of the two original papers: the nilpotent radical and the chain conditions for left Artinian rings.
- Levitzki, Jakob. "On rings which satisfy the minimum condition for the right-hand ideals." *Compositio Mathematica* 7 (1940): 214–222. [Numdam page](https://www.numdam.org/item/CM_1940__7__214_0/). The other original paper, on the right-hand side.
- Lam, T. Y. *A First Course in Noncommutative Rings*, 2nd ed. Graduate Texts in Mathematics 131. Springer, 2001. [doi:10.1007/978-1-4419-8616-0](https://doi.org/10.1007/978-1-4419-8616-0). Section 1 for triangular rings and one-sided chain conditions, section 4 for Hopkins-Levitzki, section 10 for Levitzki's nil theorem.
- Goodearl, K. R., and R. B. Warfield, Jr. *An Introduction to Noncommutative Noetherian Rings*, 2nd ed. Cambridge University Press, 2004. [doi:10.1017/CBO9780511841699](https://doi.org/10.1017/CBO9780511841699). Chapters 1 to 4: the basis theorem for R[x], one-sided Noetherian examples and nilpotent ideals.
- McConnell, J. C., and J. C. Robson. *Noncommutative Noetherian Rings*. Graduate Studies in Mathematics 30. American Mathematical Society, 2001. [doi:10.1090/gsm/030](https://doi.org/10.1090/gsm/030). Chapter 1: Noetherian rings and the polynomial extension.
